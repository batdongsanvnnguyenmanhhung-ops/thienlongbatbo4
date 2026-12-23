--bí t¸ch h® th¯ng
--Tiêu Dao TØ  2019-10-6 20: 33: 55 
local g_COMBO_BOOK = {}
local g_COMBO_BOOK_TEXT = {}
local g_SKILL_ACTION = {}
local g_Rate_Skill = {}
local g_BOOK_NAME = {}
local g_BOOK_EMPTY_TEST = {}
local g_LEVELUP_BUTTON = {}
local g_DELETE_BUTTON = {}
local g_LEVELUP_TIPS={}
local g_DELETE_TIPS={}
local g_delete_index = -1
local g_Last_selectAction = -1 --???????????
local g_First_valid = 0
local g_bFirstLogin_Combo = 1
local g_old_xiuweiLevel = nil

local g_AutoClick_BtnFlag = -1 -- ????????????????
local g_AutoClickTimer_Step = 1000		-- ????(??)???? Click ??
local g_AutoClick_Going = -1  --????????????
local g_AutoClick_FunList = {}

local g_MiJiBook = {0,0,0}
local g_LILIAN = 0

local g_SelfMiji_Frame_UnifiedPosition = nil;
function SelfMiji_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("OPEN_MIJI_PAGE");
	this:RegisterEvent("OPERATION_COMBO_BOOK");
	this:RegisterEvent("UPDATA_MIJI");
	this:RegisterEvent("ADJEST_UI_POS",false);
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("DELETE_COMBOBOOK_SENDMSG");
	-- phän h°i ð± bµ m£t biên
	this:RegisterEvent("QUEST_SERVER_LOGIN")
	this:RegisterEvent("OPEN_UP_BAR_2")
	this:RegisterEvent("GAMELOGIN_SELECTCHARACTER");
	this:RegisterEvent("FINISH_MISSION");
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)

end

function SelfMiji_OnLoad()
	g_delete_index = -1
	g_AutoClick_BtnFlag = -1
	g_AutoClick_FunList[1] = SelfMiji_
    g_SelfMiji_Frame_UnifiedPosition = SelfMiji_Frame:GetProperty("UnifiedPosition")
	g_COMBO_BOOK[1] = SelfMiji_Miji1_Skill
	g_COMBO_BOOK[2] = SelfMiji_Miji2_Skill
	g_COMBO_BOOK[3] = SelfMiji_Miji3_Skill


	g_COMBO_BOOK_TEXT[1] =SelfMiji_Miji1_level
	g_COMBO_BOOK_TEXT[2] =SelfMiji_Miji2_level
	g_COMBO_BOOK_TEXT[3] =SelfMiji_Miji3_level


	g_SKILL_ACTION[1] =SelfMiji_InfoFrame_Icon1
	g_SKILL_ACTION[2] =SelfMiji_InfoFrame_Icon2
	g_SKILL_ACTION[3] =SelfMiji_InfoFrame_Icon3

	g_BOOK_NAME[1] = SelfMiji_Miji1_name
	g_BOOK_NAME[2] = SelfMiji_Miji2_name
	g_BOOK_NAME[3] = SelfMiji_Miji3_name
	g_BOOK_EMPTY_TEST[1] = SelfMiji_Miji1_text
	g_BOOK_EMPTY_TEST[2] = SelfMiji_Miji2_text
	g_BOOK_EMPTY_TEST[3] = SelfMiji_Miji3_text
	g_LEVELUP_BUTTON[1] = SelfMiji_Miji1_up
	g_LEVELUP_BUTTON[2] = SelfMiji_Miji2_up
	g_LEVELUP_BUTTON[3] = SelfMiji_Miji3_up
	g_DELETE_BUTTON[1] = SelfMiji_Miji1_del
	g_DELETE_BUTTON[2] = SelfMiji_Miji2_del
	g_DELETE_BUTTON[3] = SelfMiji_Miji3_del
	g_LEVELUP_TIPS[1] =SelfMiji_Miji1_up_tips
	g_LEVELUP_TIPS[2] =SelfMiji_Miji2_up_tips
	g_LEVELUP_TIPS[3] =SelfMiji_Miji3_up_tips
	g_DELETE_TIPS[1] = SelfMiji_Miji1_del_tips
	g_DELETE_TIPS[2] = SelfMiji_Miji2_del_tips
	g_DELETE_TIPS[3] = SelfMiji_Miji3_del_tips
	g_Rate_Skill[1]   =SelfMiji_InfoFrame_pro1to2
	g_Rate_Skill[2]	  =SelfMiji_InfoFrame_pro2to3

end


function SelfMiji_OnEvent(event)

	if( event == "UI_COMMAND" and tonumber( arg0 ) == 20130402 ) then
		local bookindex =  Get_XParam_INT(0)
		if bookindex ~= nil and bookindex >= 0 and bookindex < 3 then
			PushEvent("DELETE_COMBOBOOK_CONFIRM",bookindex);
		end

	elseif(event == "UI_COMMAND" and (tonumber( arg0 ) == 2019041101 or arg0 == "1000000121")) then
		SelfMiji_CleanAll()
		SelfMiji_SetTabState()
		SelfMiji_RefreshMijiBookInfo()
		for i = 1, 3 do
			if g_MiJiBook[i] ~= 0 then
				local theAction = DataPool:CreateActionItemForShow(g_MiJiBook[i],1)--GemCarve:UpdateProductAction(g_MiJiBook[i])
				if (theAction:GetID() ~= 0 ) then
					g_COMBO_BOOK[i] : SetActionItem(theAction:GetID())
					g_LEVELUP_BUTTON[i]:SetProperty("Disabled", "False");
					g_DELETE_BUTTON[i]:SetProperty("Disabled", "False");
					SelfMiji_Updata_Book(i-1);
					if(g_First_valid == 0) then
						g_First_valid = i;
					end
				else
					g_BOOK_EMPTY_TEST[i]:SetText("#{WLMJ_130121_12}")
					g_LEVELUP_BUTTON[i]:SetProperty("Disabled", "True");
					g_LEVELUP_TIPS[i]:SetToolTip("#{WLMJ_130121_21}");
					g_DELETE_BUTTON[i]:SetProperty("Disabled", "True");
					g_DELETE_TIPS[i]:SetToolTip("#{WLMJ_130121_25}");
				end
			else
				g_BOOK_EMPTY_TEST[i]:SetText("#{WLMJ_130121_12}")
				g_LEVELUP_BUTTON[i]:SetProperty("Disabled", "True");
				g_LEVELUP_TIPS[i]:SetToolTip("#{WLMJ_130121_21}");
				g_DELETE_BUTTON[i]:SetProperty("Disabled", "True");
				g_DELETE_TIPS[i]:SetToolTip("#{WLMJ_130121_25}");
			end
		end
		SelfMiji_InfoFrame_detailtext:ClearAllElement()
		SelfMiji_InfoFrame_detailtext:AddTextElement("#{WLMJ_130121_20}")
		--/////
		local lilianvalue =  DataPool:GetDataLILIAN();
		local xiuweivalue =  DataPool:GetDataXIUWEI();
		local tilte,level = SelfMiji_GetXiuWeiLevel(xiuweivalue)
		if(lilianvalue > 999999 ) then--?????????????????……
			lilianvalue = "#cff0000"..lilianvalue
		end
		local str_Temp_lilian = "#GVõ H÷c Tâm Ð¡c: "..lilianvalue.."#G/999999"
		local str_Temp_xiuwei = "#GTu vi cänh gi¾i: "..tilte.."#G"
		SelfMiji_textFrame_lilian_text:SetText(str_Temp_lilian)
		SelfMiji_textFrame_xiuwei_text:SetText(str_Temp_xiuwei)
		--/////
		if(g_Last_selectAction >= 0 and g_MiJiBook[g_Last_selectAction + 1] ~= 0) then
			SelfMiji_Updata_Book(g_Last_selectAction)
		elseif( g_First_valid > 0) then
			g_Last_selectAction = g_First_valid - 1
			SelfMiji_Updata_Book(g_First_valid - 1)
		end
		local xiuweivalue = DataPool:GetDataXIUWEI();
		local tilte,level = SelfMiji_GetXiuWeiLevel(xiuweivalue)
		local nextlevelneed = GetXiuweiNextNeed(xiuweivalue)
		local str_Temp_tips = string.format("Trß¾c m£t tu vi: #G%s#cffff00, tång lên t¾i tiªp theo tu vi cänh gi¾i còn nhu tu vi: #G%s#cffff00. Tu vi gia tång t¾i nh¤t ð¸nh giá tr¸ sau, tu vi cänh gi¾i tång lên, tu vi cänh gi¾i khä änh hß·ng bí t¸ch chiêu thÑc #Gkh¯ng chª hi®u quä #cffff00ho£c #Gthß½ng t±n hi®u quä #cffff00.", xiuweivalue ,nextlevelneed)
		if level == 10 then
			SelfMiji_textFrame_xiuwei_text:SetToolTip("#{WLMJ_130121_78}")
		else
			SelfMiji_textFrame_xiuwei_text:SetToolTip(str_Temp_tips)
		end
		--n½i này loÕi bö mµt l¥n không nên có bi¬u hi®n  2019-10-9 19: 37: 45  Tiêu Dao TØ
		if arg0 ~= "1000000121" then
			SelfMiji_OnOpen()
			this:Show();
			local nLevel =Player:GetData("LEVEL")
			SelfMiji_Refresh_Page_Button(nLevel)
		end
	elseif(event == "OPERATION_COMBO_BOOK") then
		
	elseif(event == "ADJEST_UI_POS") then
		SelfMiji_ResetPos()
	elseif(event == "VIEW_RESOLUTION_CHANGED") then
		SelfMiji_ResetPos()
	elseif(event == "HIDE_ON_SCENE_TRANSED") then
		SelfMiji_Close()
	elseif(event == "UI_COMMAND" and arg0 == "1000000119") then
		SelfMiji_AskDeleteBook(g_delete_index)
	elseif(event == "QUEST_SERVER_LOGIN") then

	elseif(event == "OPEN_UP_BAR_2") then

	elseif(event == "GAMELOGIN_SELECTCHARACTER") then
		g_Last_selectAction = -1;
		g_bFirstLogin_Combo = 1;
		g_old_xiuweiLevel = nil;
	elseif(event == "MARTIAL_UPDATE" or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		SelfMiji_RefreshWuYiTip()
	end

end
function SelfMiji_GetXiuWeiLevel(xiuweivalue)
	if xiuweivalue < 0 then
		return "#{WLMJ_130121_59}",0
	elseif xiuweivalue >= 0 and xiuweivalue < 200000 then
		return "#{WLMJ_130121_59}",0
	elseif xiuweivalue >= 200000 and xiuweivalue < 500000 then
		return "#{WLMJ_130121_60}",1
	elseif xiuweivalue >= 500000 and xiuweivalue < 800000 then
		return "#{WLMJ_130121_61}",2
	elseif xiuweivalue >= 800000 and xiuweivalue < 1200000 then
		return "#{WLMJ_130121_62}",3
	elseif xiuweivalue >= 1200000 and xiuweivalue < 1600000 then
		return "#{WLMJ_130121_63}",4
	elseif xiuweivalue >= 1600000 and xiuweivalue < 2000000 then
		return "#{WLMJ_130121_64}",5
	elseif xiuweivalue >= 2000000 and xiuweivalue < 2400000 then
		return "#{WLMJ_130121_65}",6
	elseif xiuweivalue >= 2400000 and xiuweivalue < 2900000 then
		return "#{WLMJ_130121_66}",7
	elseif xiuweivalue >= 2900000 and xiuweivalue < 3400000 then
		return "#{WLMJ_130121_67}",8
	elseif xiuweivalue >= 3400000 and xiuweivalue < 3900000 then
		return "#{WLMJ_130121_68}",9
	elseif xiuweivalue >= 3900000 and xiuweivalue < 4400000 then
		return "#{WLMJ_130121_69}",10
	else
		return "#{WLMJ_130121_69}",10
	end
end
function SelfMiji_CleanAll()
	for i=1,3 do
		g_COMBO_BOOK[i]:SetActionItem(-1);
		g_COMBO_BOOK_TEXT[i]:SetText("")
		g_SKILL_ACTION[i]:SetActionItem(-1)
		g_BOOK_NAME[i]:SetText("")
		g_BOOK_EMPTY_TEST[i]:SetText("")
	end
	g_Rate_Skill[1]:SetText("#{WLMJ_130121_19}".."#{WLMJ_130121_29}")
	g_Rate_Skill[2]:SetText("#{WLMJ_130121_19}".."#{WLMJ_130121_29}")
	g_Rate_Skill[1]:SetToolTip("#{WLMJ_130121_30}")
	g_Rate_Skill[2]:SetToolTip("#{WLMJ_130121_34}")
	g_First_valid = 0;
	g_MiJiBook = {0,0,0}
end

function SelfMiji_AskDeleteBook(Index)
	for i=1,3 do
		g_SKILL_ACTION[i]:SetActionItem(-1);
	end
	g_COMBO_BOOK_TEXT[Index+1]:SetText("")
	g_BOOK_NAME[Index+1]:SetText("")
	g_BOOK_EMPTY_TEST[Index+1]:SetText("#{WLMJ_130121_12}")
	g_LEVELUP_BUTTON[Index+1]:SetProperty("Disabled", "True");
	g_LEVELUP_TIPS[Index+1]:SetToolTip("#{WLMJ_130121_21}");
	g_DELETE_BUTTON[Index+1]:SetProperty("Disabled", "True");
	g_DELETE_TIPS[Index+1]:SetToolTip("#{WLMJ_130121_25}");
	g_Rate_Skill[1]:SetText("#{WLMJ_130121_19}".."#{WLMJ_130121_29}")
	g_Rate_Skill[2]:SetText("#{WLMJ_130121_19}".."#{WLMJ_130121_29}")
	g_Rate_Skill[1]:SetToolTip("#{WLMJ_130121_30}")
	g_Rate_Skill[2]:SetToolTip("#{WLMJ_130121_34}")
	--!!!!
	g_Last_selectAction = Index  --????????
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("CheckDeleteBook");
		Set_XSCRIPT_ScriptID(990023);
		Set_XSCRIPT_Parameter(0,Index);
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
end


--***************************************************
-- thanh Không thØ tiêu dài ¤n d¤u hi®u
--***************************************************
function SelfMiji_AutoClick_Clear(Index)
	Index = tonumber(Index)
	if (Index == g_AutoClick_BtnFlag) then
		g_AutoClick_BtnFlag = -1
	end
end

function SelfMiji_AutoClick_SetTimer(Index)
	Index = tonumber(Index)
	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = Index
end

function SelfMiji_ResetPos()
	SelfMiji_Frame:SetProperty("UnifiedPosition",g_SelfMiji_Frame_UnifiedPosition)
end
function SelfMiji_del_Clicked(Index)
	g_delete_index = Index;
	PushEvent("UI_COMMAND",1000000118,g_delete_index)
end

function SelfMiji_Updata_All_Book()
	for i =1, 3 do
		SelfMiji_Updata_Book(i-1);
	end
end

function SelfMiji_Updata_All_BookLevel()
	for i =1, 3 do
		SelfMiji_Updata_BookLevel(i-1);
	end
end

function MathCilCompute_4_In(nData)
	local nTab = {}
	for i = 1,4 do
		nTab[i] = math.mod(math.floor(nData/math.pow(10,(2 * (i - 1)))),100)
	end
	return nTab
end

function SelfMiji_RefreshMijiBookInfo()
	for i = 1,3 do
		g_MiJiBook[i] = DataPool:LuaFnGetMiJiInfo(i);
	end
end

function GetXiuweiNextNeed(xiuweivalue)
	local nextneed = 0
	if xiuweivalue < 0 then
		return 200000
	elseif xiuweivalue >= 0 and xiuweivalue < 200000 then
		return 200000 - xiuweivalue
	elseif xiuweivalue >= 200000 and xiuweivalue < 500000 then
		return 500000 - xiuweivalue
	elseif xiuweivalue >= 500000 and xiuweivalue < 800000 then
		return 800000 - xiuweivalue
	elseif xiuweivalue >= 800000 and xiuweivalue < 1200000 then
		return 1200000 - xiuweivalue
	elseif xiuweivalue >= 1200000 and xiuweivalue < 1600000 then
		return 1600000 - xiuweivalue
	elseif xiuweivalue >= 1600000 and xiuweivalue < 2000000 then
		return 2000000 - xiuweivalue
	elseif xiuweivalue >= 2000000 and xiuweivalue < 2400000 then
		return 2400000 - xiuweivalue
	elseif xiuweivalue >= 2400000 and xiuweivalue < 2900000 then
		return 2900000 - xiuweivalue
	elseif xiuweivalue >= 2900000 and xiuweivalue < 3400000 then
		return 3400000 - xiuweivalue
	elseif xiuweivalue >= 3400000 and xiuweivalue < 3900000 then
		return 3900000 - xiuweivalue
	elseif xiuweivalue >= 3900000 and xiuweivalue < 4400000 then
		return 4400000 - xiuweivalue
	else
		return 0
	end
	return nextneed
end
--con ð±i m¾i thß c¤p b§c, không ð±i m¾i kÛ nång ð° tiêu
function SelfMiji_Updata_BookLevel(Index)
	if g_MiJiBook[Index + 1] ~= 0 then
		local theAction = DataPool:CreateActionItemForShow(g_MiJiBook[Index + 1],1)--GemCarve:UpdateProductAction(g_MiJiBook[Index + 1])--EnumAction(Index, "combobook")
		if (theAction:GetID() ~= 0 ) then
			g_COMBO_BOOK[Index+1] : SetActionItem(theAction:GetID())
			local nSumSkill = GetActionNum("skill");
			local nLevel = DataPool:GetComboBookInfo(Index, "level");
			
			
			local skill1, skill2, skill3 = DataPool:GetComboBookInfo(Index, "comboskill");
			local rate1, rate2 = DataPool:GetComboBookInfo(Index, "rate");
			local bookname = DataPool:GetComboBookInfo(Index, "bookname");
			local bookitemid = DataPool:GetComboBookInfo(Index, "bookitemId");
			g_BOOK_NAME[Index+1]:SetText("#cfff263"..bookname)
			local boookdesc = DataPool:GetComboBookInfo(Index, "bookdesc");
			g_COMBO_BOOK_TEXT[Index+1]:SetText("#{WLMJ_130121_13}"..nLevel)
			local lilianvalue =  DataPool:GetDataLILIAN();
			local levelupneed =  DataPool:GetComboBookInfo(Index, "nextlevelexp");
			--thiªt trí thång c¤p cái nút
			if(lilianvalue >= levelupneed) then
				g_LEVELUP_BUTTON[Index+1]:SetProperty("Disabled", "False");
				local strtemp = "Tång lên t¾i tiªp theo t¥ng lînh ngµ cänh gi¾i c¥n tiêu hao #G"..levelupneed.."#cffff00ði¬m Võ H÷c Tâm Ð¡c, ð°ng th¶i các hÕ tu vi s¨ tång lên #G"..levelupneed.."#cffff00ði¬m, ði¬m ðánh sau có th¬ tiªn hành tång lên." --???????????tips= =
				g_LEVELUP_BUTTON[Index+1]:SetToolTip(strtemp)
			else
				g_LEVELUP_BUTTON[Index+1]:SetProperty("Disabled", "True");
				local strtemp = "Tång lên t¾i tiªp theo t¥ng lînh ngµ cänh gi¾i c¥n tiêu hao #G"..levelupneed.."#cffff00ði¬m Võ H÷c Tâm Ð¡c, ð°ng th¶i các hÕ tu vi s¨ tång lên #G"..levelupneed.."#cffff00ði¬m. Các hÕ trß¾c m£t Võ H÷c Tâm Ð¡c không ðü, khä thông qua tham gia Hß Không äo cänh nh§n ðßþc nhi«u h½n Võ H÷c Tâm Ð¡c."--?????tips
				g_LEVELUP_TIPS[Index+1]:SetToolTip(strtemp)
			end
			if( nLevel == 99 ) then
				g_LEVELUP_BUTTON[Index+1]:SetProperty("Disabled", "True");  --??????
				g_LEVELUP_TIPS[Index+1]:SetToolTip("#{WLMJ_130121_22}")
			end
			g_DELETE_BUTTON[Index+1]:SetProperty("Disabled", "False");
			if (bookitemid ~= 30311205 and bookitemid ~= 30311210) then
				g_DELETE_BUTTON[Index+1]:SetToolTip("#{WLMJ_130121_26}");
			else
				g_DELETE_BUTTON[Index+1]:SetToolTip("#{WLMJ_130121_26}".."#{WLMJ_130121_77}");
			end
			local nextrate1, nextrage2 = DataPool:GetComboBookInfo(Index, "nextlevelrate");
			local nextrate1str = string.format("%d",nextrate1/100);
			local nextrate2str = string.format("%d",nextrage2/100);
			local rate1tips = bookname.."#cffff00lînh ngµ cänh gi¾i tång lên t¾i tiªp theo t¥ng khi, kích hoÕt tÖ l® tång lên t¾i "..nextrate1str.."#cffff00%."
			local rate2tips = bookname.."#cffff00lînh ngµ cänh gi¾i tång lên t¾i tiªp theo t¥ng khi, kích hoÕt tÖ l® tång lên t¾i "..nextrate2str.."#cffff00%."
			g_Rate_Skill[1]:SetToolTip(rate1tips)
			g_Rate_Skill[2]:SetToolTip(rate2tips)
			if( nLevel == 99 ) then
				local ratetips = bookname.."#cffff00lînh ngµ cänh gi¾i ðã ðÕt hÕn mÑc cao nh¤t, kích hoÕt tÖ l® không th¬ tiªp tøc tång lên."
				g_Rate_Skill[1]:SetToolTip(ratetips)
				g_Rate_Skill[2]:SetToolTip(ratetips)
			end
			SelfMiji_SetSelectState()
		end
	end
end
function GetXinSubXinjueLevel(Lvevl)
	local SubLevel = math.ceil(Lvevl/10)-1 --floor
	if SubLevel > 12 then
		return 12
	end
	return SubLevel
end
function SelfMiji_SetSelectState()
	for i=1, 3 do
		if( i == g_Last_selectAction+1) then
			g_COMBO_BOOK[i]:SetPushed(1)
		else
			g_COMBO_BOOK[i]:SetPushed(0)
		end
	end
end
function SelfMiji_Updata_Book(Index)
	SelfMiji_InfoFrame_detailtext:ClearAllElement()
	if g_MiJiBook[Index + 1] ~= 0 then
		local theAction = DataPool:CreateActionItemForShow(g_MiJiBook[Index + 1],1)--GemCarve:UpdateProductAction(g_MiJiBook[Index + 1])--EnumAction(Index, "combobook")
		if (theAction:GetID() ~= 0 ) then
			g_COMBO_BOOK[Index+1] : SetActionItem(theAction:GetID())
			local nSumSkill = GetActionNum("skill");
			local nLevel = DataPool:GetComboBookInfo(Index, "level");
			local skill1, skill2, skill3 = DataPool:GetComboBookInfo(Index, "comboskill");
			local rate1, rate2 = DataPool:GetComboBookInfo(Index, "rate");
			local bookitemid = DataPool:GetComboBookInfo(Index, "bookitemId");
			for i = 1, nSumSkill do
				local thetempAction = EnumAction(i, "skill");
				local temp = thetempAction:GetID();
				local nCommonId = LifeAbility : GetLifeAbility_Number(temp);
				if nCommonId ~=nil and nCommonId > 0 then
					if nCommonId == skill1 then
						SelfMiji_InfoFrame_Icon1 : SetActionItem(thetempAction : GetID())
					end
					if nCommonId == skill2 then
						SelfMiji_InfoFrame_Icon2 : SetActionItem(thetempAction : GetID())
					end
					if nCommonId == skill3 then
						SelfMiji_InfoFrame_Icon3 : SetActionItem(thetempAction : GetID())
					end
				end
			end
			local lilianvalue =  DataPool:GetDataLILIAN();
			local levelupneed =  DataPool:GetComboBookInfo(Index, "nextlevelexp");
			--thiªt trí thång c¤p cái nút
			if(lilianvalue >= levelupneed) then
				g_LEVELUP_BUTTON[Index+1]:SetProperty("Disabled", "False");
				local strtemp = "Tång lên t¾i tiªp theo t¥ng lînh ngµ cänh gi¾i c¥n tiêu hao #G"..levelupneed.."#cffff00ði¬m Võ H÷c Tâm Ð¡c, ð°ng th¶i các hÕ tu vi s¨ tång lên #G"..levelupneed.."#cffff00ði¬m, ði¬m ðánh sau có th¬ tiªn hành tång lên."--???????????tips= =
				g_LEVELUP_BUTTON[Index+1]:SetToolTip(strtemp)
			else
				g_LEVELUP_BUTTON[Index+1]:SetProperty("Disabled", "True");
				local strtemp = "Tång lên t¾i tiªp theo t¥ng lînh ngµ cänh gi¾i c¥n tiêu hao #G"..levelupneed.."#cffff00ði¬m Võ H÷c Tâm Ð¡c, ð°ng th¶i các hÕ tu vi s¨ tång lên #G"..levelupneed.."#cffff00ði¬m. Các hÕ trß¾c m£t Võ H÷c Tâm Ð¡c không ðü, khä thông qua tham gia Hß Không äo cänh nh§n ðßþc nhi«u h½n Võ H÷c Tâm Ð¡c." --?????tips
				g_LEVELUP_TIPS[Index+1]:SetToolTip(strtemp)
			end
			if( nLevel == 99 ) then
				g_LEVELUP_BUTTON[Index+1]:SetProperty("Disabled", "True");  --??????
				g_LEVELUP_TIPS[Index+1]:SetToolTip("#{WLMJ_130121_22}")
			end
			g_DELETE_BUTTON[Index+1]:SetProperty("Disabled", "False");
			if (bookitemid ~= 30311205 and bookitemid ~= 30311210) then
				g_DELETE_BUTTON[Index+1]:SetToolTip("#{WLMJ_130121_26}");
			else
				g_DELETE_BUTTON[Index+1]:SetToolTip("#{WLMJ_130121_26}".."#{WLMJ_130121_77}");
			end
			local bookname = DataPool:GetComboBookInfo(Index, "bookname");
			g_BOOK_NAME[Index+1]:SetText("#cfff263"..bookname)
			local boookdesc = DataPool:GetComboBookInfo(Index, "bookdesc");
			SelfMiji_InfoFrame_detailtext:AddTextElement(boookdesc);
			local rate1str = string.format("%d",rate1/100);
			local rate2str = string.format("%d",rate2/100);
			g_Rate_Skill[1]:SetText("#{WLMJ_130121_19}"..rate1str.."%")
			g_Rate_Skill[2]:SetText("#{WLMJ_130121_19}"..rate2str.."%")

			g_COMBO_BOOK_TEXT[Index+1]:SetText("#{WLMJ_130121_13}"..nLevel)
			local nextrate1, nextrage2 = DataPool:GetComboBookInfo(Index, "nextlevelrate");
			local nextrate1str = string.format("%d",nextrate1/100);
			local nextrate2str = string.format("%d",nextrage2/100);
			--PushDebugMessage("bookname "..bookname.." nextrate1str "..nextrate1str.." nextrate2str "..nextrate2str)
			local rate1tips = bookname.."#cffff00lînh ngµ cänh gi¾i tång lên t¾i tiªp theo t¥ng khi, kích hoÕt tÖ l® tång lên t¾i "..nextrate1str.."#cffff00%."
			local rate2tips = bookname.."#cffff00lînh ngµ cänh gi¾i tång lên t¾i tiªp theo t¥ng khi, kích hoÕt tÖ l® tång lên t¾i "..nextrate2str.."#cffff00%."
			g_Rate_Skill[1]:SetToolTip(rate1tips)
			g_Rate_Skill[2]:SetToolTip(rate2tips)
			if( nLevel == 99 ) then
				local ratetips = bookname.."#cffff00lînh ngµ cänh gi¾i ðã ðÕt hÕn mÑc cao nh¤t, kích hoÕt tÖ l® không th¬ tiªp tøc tång lên."
				g_Rate_Skill[1]:SetToolTip(ratetips)
				g_Rate_Skill[2]:SetToolTip(ratetips)
			end
			SelfMiji_SetSelectState()
		else
			SelfMiji_InfoFrame_detailtext:AddTextElement("#{WLMJ_130121_20}")
			SelfMiji_InfoFrame_Icon1 : SetActionItem(-1)
			SelfMiji_InfoFrame_Icon2 : SetActionItem(-1)
			SelfMiji_InfoFrame_Icon3 : SetActionItem(-1)
			g_Rate_Skill[1]:SetText("#{WLMJ_130121_19}".."#{WLMJ_130121_29}")
			g_Rate_Skill[2]:SetText("#{WLMJ_130121_19}".."#{WLMJ_130121_29}")
			g_Rate_Skill[1]:SetToolTip("#{WLMJ_130121_30}")
			g_Rate_Skill[2]:SetToolTip("#{WLMJ_130121_34}")
		end
	else
		SelfMiji_InfoFrame_detailtext:AddTextElement("#{WLMJ_130121_20}")
		SelfMiji_InfoFrame_Icon1 : SetActionItem(-1)
		SelfMiji_InfoFrame_Icon2 : SetActionItem(-1)
		SelfMiji_InfoFrame_Icon3 : SetActionItem(-1)
		g_Rate_Skill[1]:SetText("#{WLMJ_130121_19}".."#{WLMJ_130121_29}")
		g_Rate_Skill[2]:SetText("#{WLMJ_130121_19}".."#{WLMJ_130121_29}")
		g_Rate_Skill[1]:SetToolTip("#{WLMJ_130121_30}")
		g_Rate_Skill[2]:SetToolTip("#{WLMJ_130121_34}")
	end
end
function SelfMiji_Book_Clicked(Index)
	if(g_MiJiBook[Index + 1] ~= nil and g_MiJiBook[Index + 1] > 0 ) then
		g_Last_selectAction = Index  --????????
		SelfMiji_Updata_Book(Index)
	end
end

function SelfMiji_UpdataSkill(Index)
	local nSumSkill = GetActionNum("skill");
	local skill1, skill2, skill3 = DataPool:GetComboBookInfo(Index, "comboskill");
	local nLevel = DataPool:GetComboBookInfo(Index, "level");
	local rate1, rate2 = DataPool:GetComboBookInfo(Index, "rate");
	for i = 1, nSumSkill do
		local thetempAction = EnumAction(i, "skill");
		local temp = thetempAction:GetID();
		local nCommonId = LifeAbility : GetLifeAbility_Number(temp);
		if nCommonId ~=nil and nCommonId > 0 then
			if nCommonId == skill1 then
				SelfMiji_InfoFrame_Icon1 : SetActionItem(thetempAction : GetID())
			end
			if nCommonId == skill2 then
				SelfMiji_InfoFrame_Icon2 : SetActionItem(thetempAction : GetID())
			end
			if nCommonId == skill3 then
				SelfMiji_InfoFrame_Icon3 : SetActionItem(thetempAction : GetID())
			end
		end
	end
	local rate1, rate2 = DataPool:GetComboBookInfo(Index, "rate");
	local rate1str = string.format("%d",rate1/100);
	local rate2str = string.format("%d",rate2/100);
	g_Rate_Skill[1]:SetText("#{WLMJ_130121_19}"..rate1str.."%")
	g_Rate_Skill[2]:SetText("#{WLMJ_130121_19}"..rate2str.."%")
end

function SelfMiji_levelup_Clicked(Index)
	g_Last_selectAction = Index  --????????
	SelfMiji_AutoClick_Clear(Index);
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("AskLevelupComboBook");
		Set_XSCRIPT_ScriptID(990023);
		Set_XSCRIPT_Parameter(0,Index);
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
end

function SelfMiji_SelfEquip_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);

	OpenEquip(1);
	SelfMiji_Close()
end

function SelfMiji_SelfData_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("self");
	SelfMiji_Close()
end

function SelfMiji_Pet_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);

	TogglePetPage();
	SelfMiji_Close()
end

function SelfMiji_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
	this:Hide()
end

function SelfMiji_Xiulian_Switch()
	nLevel = Player:GetData("LEVEL")
	if(nLevel >= 70) then
		Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);
		XiuLianPage()
		SelfMiji_Close()
	else
	    SelfMiji_Xiulian : SetCheck(0)
	    PushDebugMessage("#{XL_090707_62}")
	end
end

function SelfMiji_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

function SelfMiji_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

--Th¥n Mµc Vß½ng Ðïnh
function SelfMiji_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

function SelfMiji_Armor_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end

function SelfMiji_OtherInfo_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);

	OtherInfoPage();
	SelfMiji_Close()
end

function SelfMiji_OnHide()
	SelfMiji_OnClose()
end

function SelfMiji_Close()
	SelfMiji_OnClose()
	this:Hide()
end

function SelfMiji_SetTabState()
	SelfMiji_SelfEquip:SetCheck(0)
	SelfMiji_SelfData:SetCheck(0)
	SelfMiji_Pet:SetCheck(0)
	SelfMiji_Wuhun:SetCheck(0)
	SelfMiji_Xiulian:SetCheck(0)
	SelfMiji_Miji:SetCheck(1)
	SelfMiji_ZhenYuan:SetCheck(0)
	SelfMiji_JingMai:SetCheck(0)
	SelfMiji_Ride:SetCheck(0)
	SelfMiji_OtherInfo:SetCheck(0)


end

-- này hàm s¯ c¥n XMLbên trong ðång kí sñ ki®n
function SelfMiji_OnMoved()
	
end

function SelfMiji_OnOpen()
	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = -1
	--SetTimer("SelfMiji", "SelfMiji_AutoClick_Timer()", g_AutoClickTimer_Step)
end

function SelfMiji_OnClose()
	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = -1
	--KillTimer("SelfMiji_AutoClick_Timer()")
end

--***************************************************
-- ðúng gi¶ khí H°i công hàm thuyên chuy¬n công tác s±
--    thñc hi®n ch§m kh·i ðµng, v« sau có th¬ lo l¡ng gia t¯c (sñ t¤t yªu không l¾n)
--***************************************************
function SelfMiji_AutoClick_Timer()

	-- if (g_AutoClick_BtnFlag ~= -1) then
		-- -- l¥n ð¥u tiên LButtonsau träi qua Xcái Timerm¾i tính b¡t ð¥u, nói cách khác là  g_AutoClickTimer_Step * X th¶i ði¬m b¡t ð¥u tiªn hành tñ ðµng thêm, nhß v§y vì phòng ng×a v¯n yªu ði¬m ðánh mµt chút kªt quä ði¬m thi®t nhi«u hÕ
		-- if (g_AutoClick_Going < 3) then
			-- g_AutoClick_Going = g_AutoClick_Going + 1

		-- else
			-- g_Last_selectAction = g_AutoClick_BtnFlag  --bän ghi chép cu¯i cùng mµt l¥n lña ch÷n
			-- AskLevelupComboBook(g_AutoClick_BtnFlag)
		-- end
	-- end
end

function SelfMiji_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);
   if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		this:Hide()
	else
		PushDebugMessage("Chßa kích hoÕt ðÑa con")
	end
end

function SelfMiji_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetData("LEVEL") < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();
end

function SelfMiji_OpenBaoJian()

	local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();

end

function SelfMiji_Refresh_Page_Button( nLevel)

	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		SelfMiji_ShenDing:Disable()
		SelfMiji_ShenDing_tips:Show()
	--	SelfMiji_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		SelfMiji_ShenDing:Enable()
		SelfMiji_ShenDing_tips:Hide()
	end
	--võ h°n
--	if ( nLevel < 65 ) then
--		SelfMiji_Wuhun:Disable()
--		SelfMiji_Wuhun_tips:Show()
	--	SelfMiji_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		SelfMiji_Wuhun:Enable()
		SelfMiji_Wuhun_tips:Hide()
--	end
	--tu luy®n
	if ( nLevel < 70 ) then
		SelfMiji_Xiulian:Disable()
		SelfMiji_Xiulian_tips:Show()
	--	SelfMiji_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		SelfMiji_Xiulian:Enable()
		SelfMiji_Xiulian_tips:Hide()
	end
	--bí t¸ch
	if ( nLevel < 75 ) then
		SelfMiji_Miji:Disable()
		SelfMiji_Miji_tips:Show()
--		SelfMiji_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		SelfMiji_Miji:Enable()
		SelfMiji_Miji_tips:Hide()
	end
	--hi®p ¤n
	if ( nLevel < 85 ) then
		SelfMiji_JueWei:Disable()
		SelfMiji_JueWei_tips:Show()
	--	SelfMiji_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		SelfMiji_JueWei:Enable()
		SelfMiji_JueWei_tips:Hide()
	end
	--chân nguyên
	if ( nLevel < 80 ) then
		SelfMiji_ZhenYuan:Disable()
		SelfMiji_ZhenYuan_tips:Show()
	--	SelfMiji_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		SelfMiji_ZhenYuan:Enable()
		SelfMiji_ZhenYuan_tips:Hide()
	end
	--kinh mÕch
	if ( nLevel < 90 ) then
		SelfMiji_JingMai:Disable()
		SelfMiji_JingMai_tips:Show()
	--	SelfMiji_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		SelfMiji_JingMai:Enable()
		SelfMiji_JingMai_tips:Hide()
	end

	if ( nLevel < 85 ) then
		SelfMiji_BaoJian:Disable()
		SelfMiji_BaoJian_tips:Show()
	else
		SelfMiji_BaoJian:Enable()
		SelfMiji_BaoJian_tips:Hide()
	end

		--võ ý
	if(nLevel >= 85) then
		SelfMiji_WuYi:Enable()
		SelfMiji_WuYi_tips:Hide()
	else
		SelfMiji_WuYi:Disable()
		SelfMiji_WuYi_tips:Show()
	end
	SelfMiji_RefreshWuYiTip()
	--chín tinh th¥n khí DIYkÛ nång
	if(nLevel >= 85) then
		SelfMiji_ShenQi:Enable()
		SelfMiji_ShenQi_tips:Hide()
	else
		SelfMiji_ShenQi:Disable()
		SelfMiji_ShenQi_tips:Show()
	end

end

function SelfMiji_OpenWuYi()
	local nLevel =Player:GetData("LEVEL")
	if(nLevel < 85) then
		PushDebugMessage("Chßa m· ra võ ý h® th¯ng")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

-- chín tinh th¥n khí DIYkÛ nång
function SelfMiji_OpenShenQi()
	local nLevel =Player:GetData("LEVEL")
	Variable:SetVariable("SelfUnionPos", SelfMiji_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

function SelfMiji_RefreshWuYiTip()
--	local nMonsterNum,nReward = MaritialSys:GetLastDayMonster()
--	local nLastTip = MaritialSys:GetLastDayMonsterTip()
--	if(MaritialSys:HasFinishWuYiMisson() == 1 and nMonsterNum > 0 and nLastTip == 1) then
--		SelfMiji_WuYi_Buttontips:Show()
--	else
--		SelfMiji_WuYi_Buttontips:Hide()
--	end
end
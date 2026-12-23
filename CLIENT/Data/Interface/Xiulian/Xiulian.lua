--tu luy®n h® th¯ng
--Author: Tiêu Dao TØ
--QQ:857904341
--tiêu tß½ng chæa tr¸ không thêm thuµc tính QQ1400003003
---===================================================
local SELFEQUIP_TAB_TEXT = {}
local XIULIAN_BOOKS = {}
local XIULIAN_MIJI = {}
local XIULIAN_MIJI_TEXT = {}

local XIULIAN_BOOK_SELECT = 1;
local XIULIAN_MIJI_SELECT = -1;

local MIJI_CAN_SELECT = false;

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_Xiulian_Frame_UnifiedXPosition;
local g_Xiulian_Frame_UnifiedYPosition;

local strZhiyeTip = {}
strZhiyeTip[1] = "#{XLZY_120330_02}" --??
strZhiyeTip[2] = "#{XLZY_120330_04}" --??
strZhiyeTip[3] = "#{XLZY_120330_03}" --??
strZhiyeTip[4] = "#{XLZY_120330_05}" --??
strZhiyeTip[5] = "#{XLZY_120330_08}" --??
strZhiyeTip[6] = "#{XLZY_120330_09}" --??
strZhiyeTip[7] = "#{XLZY_120330_06}" --??
strZhiyeTip[8] = "#{XLZY_120330_10}" --??
strZhiyeTip[9] = "#{XLZY_120330_07}" --??
strZhiyeTip[10] = " " --???
strZhiyeTip[11] = "#{XLZY_120330_11}" --??
strZhiyeTip[12] = "#{XMPTM_130123_08}" --??
strZhiyeTip[13] = "#{XMPTM_130123_08}" --??
strZhiyeTip[14] = "#{XMPTM_130123_08}" --??
strZhiyeTip[15] = "#{XMPTM_130123_08}" --??

local g_Xiulian_Book = {49000001,49000002,49000003}
local g_Xiulian_MijiBook = {49000004,49000005,49000006,49000007,49000008,49000009,49000010,49000011,49000012,49000013,49000014,49000015,49000016,49000017,49000018}

function Xiulian_PreLoad()

	-- Tá Khai m£t biên
	-- Tá Khai m£t biên
	this:RegisterEvent("OPEN_XIULIAN_PAGE");

	--r¶i ði trß¶ng cänh, tñ ðµng ðóng cØa
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED");
	this:RegisterEvent("UNIT_XIULIAN");
	this:RegisterEvent("UINT_POWER");

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK");		--??

	this:RegisterEvent("TOGGLE_UPDATE_INFANT"); --????? ??????

	this:RegisterEvent("FINISH_MISSION");

end

function Xiulian_OnLoad()
	Xiulian_NpcName:SetText("Tu luy®n")

	XIULIAN_BOOKS[1] = Xiulian_XinfaSkill_1
	XIULIAN_BOOKS[2] = Xiulian_XinfaSkill_2
	XIULIAN_BOOKS[3] = Xiulian_XinfaSkill_3
	XIULIAN_BOOKS[4] = Xiulian_XinfaSkill_4

	XIULIAN_MIJI[1] = Xiulian_ZhaoshiSkill_1
	XIULIAN_MIJI[2] = Xiulian_ZhaoshiSkill_2
	XIULIAN_MIJI[3] = Xiulian_ZhaoshiSkill_3
	XIULIAN_MIJI[4] = Xiulian_ZhaoshiSkill_4
	XIULIAN_MIJI[5] = Xiulian_ZhaoshiSkill_5
	XIULIAN_MIJI[6] = Xiulian_ZhaoshiSkill_6

	XIULIAN_MIJI_TEXT[1] = Xiulian_ZhaoshiSkill_level1
	XIULIAN_MIJI_TEXT[2] = Xiulian_ZhaoshiSkill_level2
	XIULIAN_MIJI_TEXT[3] = Xiulian_ZhaoshiSkill_level3
	XIULIAN_MIJI_TEXT[4] = Xiulian_ZhaoshiSkill_level4
	XIULIAN_MIJI_TEXT[5] = Xiulian_ZhaoshiSkill_level5
	XIULIAN_MIJI_TEXT[6] = Xiulian_ZhaoshiSkill_level6

	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_Xiulian_Frame_UnifiedXPosition	= Xiulian_Frame : GetProperty("UnifiedXPosition");
	g_Xiulian_Frame_UnifiedYPosition	= Xiulian_Frame : GetProperty("UnifiedYPosition");

end

-- OnEvent
function Xiulian_OnEvent(event)

	if ( event == "UPDATE_WILLGET_MISSION_TRACK" )  or (event=="TOGGLE_UPDATE_INFANT")  or (event == "FINISH_MISSION") then
		local nLevel =Player:GetData("LEVEL")
		Xiulian_Refresh_Page_Button(nLevel)
	end

	if ( event == "OPEN_XIULIAN_PAGE" ) then
	    if(this:IsVisible()) then
			this:Hide();
			return;
		end
	    local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	    if(selfUnionPos ~= nil) then
		    Xiulian_Frame:SetProperty("UnifiedPosition", selfUnionPos);
    	end
	    XIULIAN_BOOK_SELECT = 1;
		XIULIAN_MIJI_SELECT = -1;
		this:Show();
		Xiulian_Update()
		Xiulian_SetTabState()
		local nLevel =Player:GetData("LEVEL")
		Xiulian_Refresh_Page_Button(nLevel)
	end

	if( event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide();
		return;
	end

	if( event == "UNIT_XIULIAN" ) then
	    for i = 1, 3 do
			local theAction = DataPool:LuaFnXiuLianEnumAction(i,g_Xiulian_Book[i])
			if(theAction:GetID() ~= 0) then
				XIULIAN_BOOKS[i] : SetActionItem(theAction:GetID())
			end
		end
		Xiulian_JingJie_Selected_Update()
		Xiulian_Skill_Clicked_Update()
		Xiulian_SetSelectState()
	end

	if(event == "UINT_POWER" ) then
        --thiªt trí công lñc
        Xiulian_Gongli_Text:SetText("#{XL_XML_87}")
        local nPower =  DataPool:GetPlayerMission_DataRound(319)	
		local attch =""
		Xiulian_Gongli_Text:SetProperty("UnifiedSize","{{0.000000,278.000000},{0.000000,20.000000}}");
		Xiulian_Gongli_Text:SetProperty("UnifiedPosition","{{0.500000,-139.000000},{1.000000,-22.000000}}");
	    Xiulian_Vigor:SetText(nPower.."/100")
	end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		Xiulian_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		Xiulian_Frame_On_ResetPos()
	end

end

function Xiulian_SelfEquip_Page_Switch()

	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);

	OpenEquip(1);
	this:Hide();
end

function Xiulian_Pet_Switch()
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);
	TogglePetPage();
	this:Hide();
end

--Th¥n Mµc Vß½ng Ðïnh
function Xiulian_ShenDing_Switch()
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

function Xiulian_Armor_Page_Switch()
	local nLevel = Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{NJBZ_220816_13}")
		return
	end
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022110701)
	this:Hide()
end

function Xiulian_SelfData_Switch()
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);

	SystemSetup:OpenPrivatePage("self");
	this:Hide();
end

function Xiulian_Blog_Switch()

	local strCharName =  Player:GetName();
	local strAccount =  Player:GetData("ACCOUNTNAME")
	Blog:OpenBlogPage(strAccount,strCharName,true);

end

function Xiulian_Xiulian_Switch()
    Xiulian_Xiulian:SetCheck(1)
end

function Xiulian_Other_Info_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);

	OtherInfoPage();
	this:Hide();
end

function Xiulian_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
	this:Hide();
end

function Xiulian_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

function Xiulian_OpenWuYi()
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

function Xiulian_ShenDing_Switch()
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

function Xiulian_OpenShenQi()
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

function Xiulian_SetTabState()
	Xiulian_SelfEquip:SetCheck(0)
	Xiulian_SelfData:SetCheck(0)
	Xiulian_Miji:SetCheck(0)
	Xiulian_Pet:SetCheck(0)
	Xiulian_Xiulian:SetCheck(1)
	Xiulian_Armor:SetCheck(0)
	Xiulian_OtherInfo:SetCheck(0)
	Xiulian_JingMai:SetCheck(0)
end


function Xiulian_Xinfa_Clicked(nIndex)
	if(nIndex < 4 and nIndex > 0) then
		XIULIAN_BOOK_SELECT = nIndex
		XIULIAN_MIJI_SELECT = -1
		Xiulian_JingJie_Selected_Update()
	else
	    --PushDebugMessage("#{XL_090707_50}")
	end
end
--===============================================
-- ð±i m¾i
--===============================================
function Xiulian_Update()
	for i = 1, 3 do
		local theAction = DataPool:LuaFnXiuLianEnumAction(i,g_Xiulian_Book[i])
		if(theAction:GetID() ~= 0) then
			XIULIAN_BOOKS[i] : SetActionItem(theAction:GetID())
		end
	end
    Xiulian_JingJie_Selected_Update()
    --thiªt trí công lñc
    Xiulian_Gongli_Text:SetText("#{XL_XML_87}")
    local nPower =  DataPool:GetPlayerMission_DataRound(319)	
	local attch =""
	Xiulian_Gongli_Text:SetProperty("UnifiedSize","{{0.000000,278.000000},{0.000000,20.000000}}");
	Xiulian_Gongli_Text:SetProperty("UnifiedPosition","{{0.500000,-139.000000},{1.000000,-22.000000}}");
	Xiulian_Gongli_Tooltip:SetText(attch)
	Xiulian_Vigor:SetText(nPower.."/100")
end

--===============================================
-- ðóng cØa
--===============================================
function Xiulian_Close_Cilcked()
		this:Hide()
end

function Xiulian_Skill_Clicked(nIndex)
	if MIJI_CAN_SELECT == false then
		return
	end
	if(XIULIAN_BOOK_SELECT == 1) then
	   if (nIndex ~= 6)  then
         XIULIAN_MIJI_SELECT  = nIndex
	   else
	     XIULIAN_MIJI_SELECT  = -1
	   end
	elseif(XIULIAN_BOOK_SELECT == 2)  then
	     XIULIAN_MIJI_SELECT  = nIndex + 5
	--add by kaibin for m· ra ð® 3 bän tu luy®n
	elseif XIULIAN_BOOK_SELECT == 3 then
		if nIndex >= 1 and nIndex <= 4 then
			XIULIAN_MIJI_SELECT = nIndex + 11
		else
			XIULIAN_MIJI_SELECT = -1
		end
	else
         XIULIAN_MIJI_SELECT = -1
	end
	Xiulian_Skill_Clicked_Update()
end


function GetXiuLianBookInfo(nIndex,DataType)
	local XiuLianBookData = {"#{XYJ_XLBOOK_01}","#{XYJ_XLBOOK_02}","#{XYJ_XLBOOK_03}"}
	nIndex = nIndex + 1
	if DataType == "Level" then--??????????
		--ð¦y nhanh t¯c ðµ, tÕm th¶i nhß v§y viªt, v« sau · ßu hoá
		if nIndex == 1 then
			local nMaxJingJie = 0
			for i = 0,4 do
				local tempJingJie,_,_,_,_ = DataPool:GetXiuLianMiJiInfo(i,1)
				if tempJingJie > nMaxJingJie then
					nMaxJingJie = tempJingJie
				end
			end
			return nMaxJingJie
		end
		if nIndex == 2 then
			local nMaxJingJie = 0
			for i = 5,10 do
				local tempJingJie,_,_,_,_ = DataPool:GetXiuLianMiJiInfo(i,1)
				if tempJingJie > nMaxJingJie then
					nMaxJingJie = tempJingJie
				end
			end
			return nMaxJingJie
		end
		if nIndex == 3 then
			local nMaxJingJie = 0
			for i = 11,14 do
				local tempJingJie,_,_,_,_ = DataPool:GetXiuLianMiJiInfo(i,1)
				if tempJingJie > nMaxJingJie then
					nMaxJingJie = tempJingJie
				end
			end
			return nMaxJingJie
		end
		return 1
	end
	if DataType == "HasActived" then
		return 1
	end
	if DataType == "Name" then
		local nIndex_Real = g_Xiulian_Book[nIndex]
		local nName = PlayerPackage:GetItemName(nIndex_Real)
		if nName ~= nil then
			return nName
		else
			return ""
		end
	end
	if DataType == "Explain" then
		local nExplain = XiuLianBookData[nIndex]
		if nExplain ~= nil then
			return nExplain
		else
			return ""
		end
	end
end

function  Xiulian_Skill_Clicked_Update()
	Xiulian_SetSelectState()
    	--näy sinh cái m¾i trung gian ð° tiêu
	if (XIULIAN_MIJI_SELECT ~= -1)   then
		local	theAction = DataPool:LuaFnXiuLianEnumAction(XIULIAN_MIJI_SELECT,g_Xiulian_MijiBook[XIULIAN_MIJI_SELECT])
		Xiulian_SkillIcon : SetActionItem(theAction:GetID())
		
		local XiuLianMiJiName,XiuLianMiJiExplain = DataPool:GetXiuLianMiJiInfo(XIULIAN_MIJI_SELECT,2);
		local XiuLianMiJiJingJie,XiuLianMiJiLevel,CurMaxLevel,nNeedMoney,nNeedExp = DataPool:GetXiuLianMiJiInfo(XIULIAN_MIJI_SELECT,1)

		local StrJingJie = "#{XL_XML_32}".."#cfff263T¥ng thÑ "..tostring(XiuLianMiJiJingJie)
		local StrDengJi = "#{XL_XML_33}"..XiuLianMiJiLevel.."/"..CurMaxLevel
		
		
		local StrExp =  "#{XFXL_151203_01}"..nNeedExp
		
		if (XiuLianMiJiLevel == 105	) then
			StrExp ="#{XFXL_151203_01}".. "#{XFXL_151203_04}"
	
		end
		 
		
		Xiulian_SkillName:SetText(XiuLianMiJiName);
		Xiulian_SkillJingjie:SetText(StrJingJie);
		Xiulian_SkillLevel:SetText(StrDengJi);
		
		Xiulian_LearnExp:SetText(StrExp);
		Xiulian_LearnDemand_Jiaozi:Show()
		Xiulian_LearnDemand_Jiaozi_Text:SetText("#{XFXL_151203_02}")
		
		if (XiuLianMiJiLevel == 105	) then
			Xiulian_LearnDemand_Jiaozi:Hide()
			Xiulian_LearnDemand_Jiaozi_Text:SetText("#{XFXL_151203_02}".."#{XFXL_151203_04}")
		else
			Xiulian_LearnDemand_Jiaozi:Show()
			Xiulian_LearnDemand_Jiaozi:SetProperty("MoneyNumber", tostring(nNeedMoney))
			Xiulian_LearnDemand_Jiaozi_Text:SetText("#{XFXL_151203_02}")
		end
		
		local strCondition = ""
		if(XIULIAN_BOOK_SELECT == 1) then
			if(Player:GetData("LEVEL") >= 70) then
				strCondition = "\n#G#{XL_XML_30}"
			else
				strCondition = "\n#cff0000#{XL_XML_30}"
			end
		elseif XIULIAN_BOOK_SELECT == 2 then
			local XiuLianBook1Level = GetXiuLianBookInfo(0,"Level")
			if (XiuLianBook1Level >= 3) then
				strCondition = "\n#G#{XL_XML_34}"
			else
				strCondition = "\n#cff0000#{XL_XML_34}"
			end
		--m· ra ð® 3 bän tu luy®n
		elseif XIULIAN_BOOK_SELECT == 3 then
	        if XIULIAN_MIJI_SELECT == 11 then
	            --c¤p b§c hÕn chª
				if(Player:GetData("LEVEL") >= 90) then
					strCondition = "\n#{XLZY_120330_12}"
				else
					strCondition = "\n#{XLZY_120330_01}"
				end
				--hoàn thành tiªn giai nhi®m vø
				if GetXiuLianBookInfo(2,"HasActived") == 1 then
					strCondition = strCondition.."\n#{XLZY_120330_23}"
				else
					strCondition = strCondition.."\n#{XLZY_120330_22}"
				end

				--môn phái tin tÑc
				local nZhiye = Player:GetData("MEMPAI")
				nZhiye = nZhiye + 1
				if nZhiye >= 1 and nZhiye <= 12 then
					strCondition = strCondition..strZhiyeTip[nZhiye]
				end

			elseif  XIULIAN_MIJI_SELECT == 12 then
				local _,level,_,_,_ = DataPool:GetXiuLianMiJiInfo(11,1)
				if tonumber(level) >= 10 then
					strCondition = "\n#{XLZY_120330_14}"
				else
					strCondition = "\n#{XLZY_120330_13}"
				end
	        elseif  XIULIAN_MIJI_SELECT == 13 or XIULIAN_MIJI_SELECT == 14 then
	            local _,level_11,_,_,_ = DataPool:GetXiuLianMiJiInfo(11,1)
				local _,level_12,_,_,_ = DataPool:GetXiuLianMiJiInfo(12,1)
	            if tonumber(level_11) >= 20 and tonumber(level_12) >= 20 then
					strCondition = "\n#{XLZY_120330_16}"
				else
					strCondition = "\n#{XLZY_120330_15}"
				end
	        end
		end
		Xiulian_SkillInfo:SetText(XiuLianMiJiExplain.."\n#{XL_XML_31}"..strCondition);

	else
		if(XIULIAN_BOOK_SELECT == -1)	then
			Xiulian_SkillIcon : SetActionItem(-1)
		end
	end
end

--===============================================
-- lña ch÷n tu luy®n cänh gi¾i sau näy sinh cái m¾i
--===============================================
function  Xiulian_JingJie_Selected_Update()
    if XIULIAN_BOOK_SELECT == 1  then
		for i = 1, 5 do
			local theAction = DataPool:LuaFnXiuLianEnumAction(i,g_Xiulian_MijiBook[i])
			if theAction ~= 0 then
				XIULIAN_MIJI[i] : SetActionItem(theAction:GetID())
				local XiuLianMiJiJingJie,XiuLianMiJiLevel,CurMaxLevel,nNeedMoney,nNeedExp = DataPool:GetXiuLianMiJiInfo(i,1)
				if (CurMaxLevel == nil) or (XiuLianMiJiLevel == nil) then
					MIJI_CAN_SELECT =false
					return
				else
					MIJI_CAN_SELECT =true
				end
				XIULIAN_MIJI_TEXT[i]:SetText(XiuLianMiJiLevel.."/"..CurMaxLevel);
			end
		end
		XIULIAN_MIJI[6] : SetActionItem(-1)
		XIULIAN_MIJI_TEXT[6]:SetText("");
	elseif XIULIAN_BOOK_SELECT == 2  then
	    for i = 1, 6 do
			local theAction = DataPool:LuaFnXiuLianEnumAction(i+5,g_Xiulian_MijiBook[i+5])
			if theAction ~= 0 then
		        XIULIAN_MIJI[i] : SetActionItem(theAction:GetID())
		       local XiuLianMiJiJingJie,XiuLianMiJiLevel,CurMaxLevel,nNeedMoney,nNeedExp = DataPool:GetXiuLianMiJiInfo(i + 5,1)
		        if (CurMaxLevel == nil) or (XiuLianMiJiLevel == nil) then
		        	MIJI_CAN_SELECT =false
					return
		        else
		        	MIJI_CAN_SELECT =true
				end
		        XIULIAN_MIJI_TEXT[i]:SetText(XiuLianMiJiLevel.."/"..CurMaxLevel);
			end
		end
	--add by kaibin for ð® 3 bän tu luy®n
	elseif XIULIAN_BOOK_SELECT == 3 then
		for i = 1, 4 do
			local theAction = DataPool:LuaFnXiuLianEnumAction(i+11,g_Xiulian_MijiBook[i+11])
			if theAction ~= 0 then
		        XIULIAN_MIJI[i] : SetActionItem(theAction:GetID())
		        local XiuLianMiJiJingJie,XiuLianMiJiLevel,CurMaxLevel,nNeedMoney,nNeedExp = DataPool:GetXiuLianMiJiInfo(i + 11,1)
		        if (CurMaxLevel == nil) or (XiuLianMiJiLevel == nil) then
		        	MIJI_CAN_SELECT =false
					return
		        else
		        	MIJI_CAN_SELECT =true
				end
		        XIULIAN_MIJI_TEXT[i]:SetText(XiuLianMiJiLevel.."/"..CurMaxLevel);
			end
		end
		XIULIAN_MIJI[5] : SetActionItem(-1)
		XIULIAN_MIJI_TEXT[5]:SetText("");
		XIULIAN_MIJI[6] : SetActionItem(-1)
		XIULIAN_MIJI_TEXT[6]:SetText("");
	--end by kaibin for ð® 3 bän tu luy®n
	else
		for i=1, 6 do
	        XIULIAN_MIJI[i] : SetActionItem(-1)
	        XIULIAN_MIJI_TEXT[i]:SetText("")
		end
	end
	Xiulian_SetSelectState()
    	--näy sinh cái m¾i trung gian ð° tiêu
	if (XIULIAN_BOOK_SELECT ~= -1)   then
		local theAction = DataPool:LuaFnXiuLianEnumAction(XIULIAN_BOOK_SELECT,g_Xiulian_Book[XIULIAN_BOOK_SELECT])
		Xiulian_SkillIcon : SetActionItem(theAction:GetID())
		local XiuLianBookName = GetXiuLianBookInfo(XIULIAN_BOOK_SELECT-1,"Name");
		
		local XiuLianBookLevel = GetXiuLianBookInfo(XIULIAN_BOOK_SELECT-1,"Level")
		
		local XiuLianBookExplain = GetXiuLianBookInfo(XIULIAN_BOOK_SELECT-1,"Explain")


		local StrJingJie = "#{XL_XML_29}".."#cfff263T¥ng thÑ "..tostring(XiuLianBookLevel)

		Xiulian_SkillName:SetText(XiuLianBookName);
		Xiulian_SkillJingjie:SetText(StrJingJie);
		Xiulian_SkillLevel:SetText("");
		Xiulian_LearnDemand_Jiaozi_Text:SetText("")
		--add: Lby 2015 m¾i b¡t ð¥u hoá ti«n tài cùng kinh nghi®m m¾i b¡t ð¥u giá tr¸
	
		Xiulian_LearnExp:SetText("");
		Xiulian_LearnDemand_Jiaozi:Hide()
		
		
		local strCondition = ""
		if(XIULIAN_BOOK_SELECT == 1) then
			if(Player:GetData("LEVEL") >= 70) then
				strCondition = "\n#G#{XL_XML_30}"
			else
				strCondition = "\n#cff0000#{XL_XML_30}"
			end
		elseif XIULIAN_BOOK_SELECT == 2 then
			local XiuLianBook1Level = GetXiuLianBookInfo(0,"Level")
			if (XiuLianBook1Level >= 3) then
				strCondition = "\n#G#{XL_XML_34}"
			else
				strCondition = "\n#cff0000#{XL_XML_34}"
			end
		--m· ra ð® 3ð® 4 bän tu luy®n
		elseif XIULIAN_BOOK_SELECT == 3 then
			----------------------------------------------------n½i này c¥n phán ðoán hay không hoàn thành môn phái tiªn giai
			--c¤p b§c hÕn chª
			if(Player:GetData("LEVEL") >= 90) then
				strCondition = "\n#{XLZY_120330_12}"
			else
				strCondition = "\n#{XLZY_120330_01}"
			end
			--hoàn thành tiªn giai nhi®m vø
			if GetXiuLianBookInfo(2,"HasActived") == 1 then
			    strCondition = strCondition.."\n#{XLZY_120330_23}"
			else
				strCondition = strCondition.."\n#{XLZY_120330_22}"
			end

			--môn phái tin tÑc
			local nZhiye = Player:GetData("MEMPAI")
			nZhiye = nZhiye + 1
			--PushDebugMessage(tostring(nZhiye))
			if nZhiye >= 1 and nZhiye <= 12 then
				strCondition = strCondition..strZhiyeTip[nZhiye]
			end

		end
		Xiulian_SkillInfo:SetText(XiuLianBookExplain.."\n#{XL_XML_31}"..strCondition);
	else
	    Xiulian_SkillIcon : SetActionItem(-1)
	end

end
--===============================================
-- thiªt trí lña ch÷n trÕng thái
--===============================================
function Xiulian_SetSelectState()

  	for i=1, 3 do
  	  if(i == XIULIAN_BOOK_SELECT) then
  	       XIULIAN_BOOKS[i]:SetPushed(1)
  	  else
  	       XIULIAN_BOOKS[i]:SetPushed(0)
  	  end
	end
	for i=1, 6 do
		if((XIULIAN_MIJI_SELECT <= 5 and i==XIULIAN_MIJI_SELECT) or
		   (XIULIAN_MIJI_SELECT > 5 and XIULIAN_MIJI_SELECT <= 11 and i == XIULIAN_MIJI_SELECT - 5) or
		   (XIULIAN_MIJI_SELECT > 11 and XIULIAN_MIJI_SELECT <= 15 and i == XIULIAN_MIJI_SELECT - 11)) then
		    XIULIAN_MIJI[i]:SetPushed(1);
		else
			XIULIAN_MIJI[i]:SetPushed(0);
		end
	end
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Xiulian_Frame_On_ResetPos()

	Xiulian_Frame : SetProperty("UnifiedXPosition", g_Xiulian_Frame_UnifiedXPosition);
	Xiulian_Frame : SetProperty("UnifiedYPosition", g_Xiulian_Frame_UnifiedYPosition);

end

function Xiulian_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

function Xiulian_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

function Xiulian_OpenBaoJian()
	local nLevel =Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();
end

function Xiulian_JueWei_Page_Switch()
	if ( Player:GetLevel() < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();
end

function Xiulian_Refresh_Page_Button( nLevel)
	--võ h°n
	if ( nLevel < 65 ) then
		Xiulian_Wuhun:Disable()
		Xiulian_Wuhun_tips:Show()
		--Xiulian_Wuhun: SetToolTip("#cfff263c¤p b§c ðÕt t¾i #G65c¤p #cfff263sau khä m· ra thØ m£t biên. ")
	else
		Xiulian_Wuhun:Enable()
		Xiulian_Wuhun_tips:Hide()
	end
	--tu luy®n
	if ( nLevel < 70 ) then
		Xiulian_Xiulian:Disable()
		Xiulian_Xiulian_tips:Show()
	else
		Xiulian_Xiulian:Enable()
		Xiulian_Xiulian_tips:Hide()
	end

	--kinh mÕch
	if ( nLevel < 90 )  then
		Xiulian_JingMai:Disable()
		Xiulian_JingMai_tips:Show()
	else
		Xiulian_JingMai:Enable()
		Xiulian_JingMai_tips:Hide()
	end
	
	--bí t¸ch
	if ( nLevel < 75 ) then
		Xiulian_Miji:Disable()
		Xiulian_Miji_tips:Show()
	--	Xiulian_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		Xiulian_Miji:Enable()
		Xiulian_Miji_tips:Hide()
	end
	--chân nguyên
	if ( nLevel < 80 ) then
		Xiulian_ZhenYuan:Disable()
		Xiulian_ZhenYuan_tips:Show()
	--	Xiulian_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		Xiulian_ZhenYuan:Enable()
		Xiulian_ZhenYuan_tips:Hide()
	end
	
	--hi®p ¤n
	if ( nLevel < 85 ) then
		Xiulian_JueWei:Disable()
		Xiulian_JueWei_tips:Show()
	--	Xiulian_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		Xiulian_JueWei:Enable()
		Xiulian_JueWei_tips:Hide()
	end

	--võ ý
	if ( nLevel < 85 ) then
		Xiulian_WuYi:Disable()
		Xiulian_WuYi_tips:Show()
	else
		Xiulian_WuYi:Enable()
		Xiulian_WuYi_tips:Hide()
	end
	
	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		Xiulian_ShenDing:Disable()
		Xiulian_ShenDing_tips:Show()
	--	Xiulian_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		Xiulian_ShenDing:Enable()
		Xiulian_ShenDing_tips:Hide()
	end
	
	--chín tinh th¥n khí DIYkÛ nång
	if (nLevel >= 85) then
		Xiulian_ShenQi:Enable()
		Xiulian_ShenQi_tips:Hide()
	else
		Xiulian_ShenQi:Disable()
		Xiulian_ShenQi_tips:Show()
	end
	
	if ( nLevel < 85 ) then
		Xiulian_BaoJian:Disable()
		Xiulian_BaoJian_tips:Show()
	else
		Xiulian_BaoJian:Enable()
		Xiulian_BaoJian_tips:Hide()
	end

	--tinh ban
	if ( nLevel < 85 ) then
		Xiulian_Armor:Disable()
		Xiulian_Armor_tips:Show()
	else
		Xiulian_Armor:Enable()
		Xiulian_Armor_tips:Hide()
	end
end
function Xiulian_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", Xiulian_Frame:GetProperty("UnifiedPosition"), 1);
	if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		this:Hide()
	else
		PushDebugMessage("Chßa kích hoÕt ðÑa con")
	end
end
--lçn nhau NPC

local XIULIAN_BOOKS = {}
local XIULIAN_MIJI = {}
local XIULIAN_MIJI_TEXT = {}

local g_clientNpcId =-1
local g_ServerNpcId =-1

local g_IsSpecialState = -1

local XIULIAN_BOOK_SELECT = 1
local XIULIAN_MIJI_SELECT = -1

local XIULIAN_STUDY_TYPE = 0

local MIJI_CAN_SELECT = false;
local g_Xiulian_Book = {49000001,49000002,49000003}
local g_Xiulian_MijiBook = {49000004,49000005,49000006,49000007,49000008,49000009,49000010,49000011,49000012,49000013,49000014,49000015,49000016,49000017,49000018}

local g_XiulianStudy_Frame_UnifiedPosition;

local strZhiyeTip_study = {}
strZhiyeTip_study[1] = "#{XLZY_120330_02}" --??
strZhiyeTip_study[2] = "#{XLZY_120330_04}" --??
strZhiyeTip_study[3] = "#{XLZY_120330_03}" --??
strZhiyeTip_study[4] = "#{XLZY_120330_05}" --??
strZhiyeTip_study[5] = "#{XLZY_120330_08}" --??
strZhiyeTip_study[6] = "#{XLZY_120330_09}" --??
strZhiyeTip_study[7] = "#{XLZY_120330_06}" --??
strZhiyeTip_study[8] = "#{XLZY_120330_10}" --??
strZhiyeTip_study[9] = "#{XLZY_120330_07}" --??
strZhiyeTip_study[10] = " " --???
strZhiyeTip_study[11] = "#{XLZY_120330_11}" --??
strZhiyeTip_study[12] = "#{XMPTM_130123_08}" --??
strZhiyeTip_study[13] = "#{XMPTM_130123_08}" --??
strZhiyeTip_study[14] = "#{XMPTM_130123_08}" --??
strZhiyeTip_study[15] = "#{XMPTM_130123_08}" --??


function XiulianStudy_PreLoad()

	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("UNIT_XIULIAN");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("UNIT_MONEY");
	this:RegisterEvent("UNIT_EXP");
	this:RegisterEvent("MONEYJZ_CHANGE");
	this:RegisterEvent("UINT_POWER");
	--this: RegisterEvent("UNIT_GUILDPOINT"); --giúp c¯ng m£t biên không có thñc khi näy sinh cái m¾i làm b¢ng máy, nhân v§t thuµc tính hoà hµi viên quän lý m£t biên ð«u không có

	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

	this:RegisterEvent("UPDATE_MISSION_DATA") -- "Chäy tr· v« chuyên thuµc kinh nghi®m"?"Chäy tr· v« b°i thß¶ng công lñc giá tr¸"

end

function XiulianStudy_OnLoad()

	XIULIAN_BOOKS[1] = XiulianStudy_XinfaSkill_1
	XIULIAN_BOOKS[2] = XiulianStudy_XinfaSkill_2
	XIULIAN_BOOKS[3] = XiulianStudy_XinfaSkill_3
	XIULIAN_BOOKS[4] = XiulianStudy_XinfaSkill_4

	XIULIAN_MIJI[1] = XiulianStudy_ZhaoshiSkill_1
	XIULIAN_MIJI[2] = XiulianStudy_ZhaoshiSkill_2
	XIULIAN_MIJI[3] = XiulianStudy_ZhaoshiSkill_3
	XIULIAN_MIJI[4] = XiulianStudy_ZhaoshiSkill_4
	XIULIAN_MIJI[5] = XiulianStudy_ZhaoshiSkill_5
	XIULIAN_MIJI[6] = XiulianStudy_ZhaoshiSkill_6

	XIULIAN_MIJI_TEXT[1] = XiulianStudy_ZhaoshiSkill_level1
	XIULIAN_MIJI_TEXT[2] = XiulianStudy_ZhaoshiSkill_level2
	XIULIAN_MIJI_TEXT[3] = XiulianStudy_ZhaoshiSkill_level3
	XIULIAN_MIJI_TEXT[4] = XiulianStudy_ZhaoshiSkill_level4
	XIULIAN_MIJI_TEXT[5] = XiulianStudy_ZhaoshiSkill_level5
	XIULIAN_MIJI_TEXT[6] = XiulianStudy_ZhaoshiSkill_level6

	g_XiulianStudy_Frame_UnifiedPosition=XiulianStudy_Frame:GetProperty("UnifiedPosition");

end

function XiulianStudy_OnEvent(event)

	if(event == "UI_COMMAND" and tonumber(arg0) == 171717) then
		g_IsSpecialState = -1
		g_ServerNpcId = Get_XParam_INT(0);
		local nStudyType = Get_XParam_INT(1);
		g_IsSpecialState = Get_XParam_INT(2)
		g_clientNpcId = DataPool : GetNPCIDByServerID(g_ServerNpcId)
		if g_clientNpcId == -1 then
			XiulianStudy_Close()
			return
		end

		if this : IsVisible() then									-- ???????????
			if XIULIAN_STUDY_TYPE ~= nStudyType then
				XiulianStudy_Frame:SetProperty("UnifiedPosition", "{{0.5,-310.000000},{0.03,0.0}}");
			else
				return
			end
		end

		XIULIAN_STUDY_TYPE = nStudyType

		--m¾i b¡t ð¥u hoá lña ch÷n trÕng thái
		XIULIAN_BOOK_SELECT = 1
		XIULIAN_MIJI_SELECT = -1

		if g_IsSpecialState == 1 then
			XIULIAN_BOOK_SELECT = 3
		end

		XiuLianStudy_UpdateFrame(nStudyType);
		--Tân tìm mµng t® thuµc tính
		local nHuiLiuExp = 0
		XiulianStudy_huiliuExperience_TXT : SetText( "#{HLJYBC_120813_32}"..nHuiLiuExp );
		--Tân tìm mµng t® thuµc tính
		this : Show()
		this : CareObject( g_clientNpcId, 1, "XiulianStudy" )
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 2019042003) then
		for i = 1, 3 do
			local theAction = DataPool:LuaFnXiuLianEnumAction(i,g_Xiulian_Book[i])
			if(theAction:GetID() ~= 0) then
				XIULIAN_BOOKS[i] : SetActionItem(theAction:GetID())
			end
		end
		local nPower =  DataPool:GetPlayerMission_DataRound(319)	
		XiulianStudy_CurrentlyGongli_Character_Text:SetText("#{XL_XML_65}"..tostring(nPower).."/9999999");
		XiulianStudy_JingJie_Selected_Update()
		XiulianStudy_Skill_Selected_Update()
		XiulianStudy_SetSelectState()

	elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= g_clientNpcId) then
			return;
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE or arg1=="destroy" then
			XiulianStudy_Close()
		end
	elseif (event == "UNIT_MONEY") then
	     --ngß¶i ch½i trên ngß¶i ti«n tài
		local nMoneyNow,nGold,nSilverCoin,nCopperCoin = Player:GetData("MONEY");
		XiulianStudy_Currently_Money:SetProperty("MoneyNumber", tostring(nMoneyNow));
	elseif (event == "UNIT_EXP") then
		--ngß¶i ch½i ðã l¤y ðßþc kinh nghi®m
		local nExpNow = Player:GetData("EXP");
		XiulianStudy_CurrentlyExp_Character_Text:SetText("#{XL_XML_67}" .. tostring(nExpNow));
	elseif (event == "MONEYJZ_CHANGE") then
		XiulianStudy_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	elseif (event == "UINT_POWER") then
		local nPower =  DataPool:GetPlayerMission_DataRound(319)		
		local attch =""

		XiulianStudy_CurrentlyGongli_Tooltip:SetText(attch)
		XiulianStudy_CurrentlyGongli_Character_Text:SetText("#{XL_XML_65}"..tostring(nPower).."/9999999");
	elseif (event == "ADJEST_UI_POS" ) then
		XiulianStudy_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		XiulianStudy_Frame_On_ResetPos()

	elseif ( event == "UPDATE_MISSION_DATA" ) then
		local nHuiLiuExp = Player : GetData( "HUILIUEXP" );			-- ??????
		XiulianStudy_huiliuExperience_TXT : SetText( "#{HLJYBC_120813_32}"..nHuiLiuExp );
		local nHuiLiuGongLi = Player : GetData( "HUILIUGONGLI" );	-- ???????
		XiulianStudy_huiliuGongLI_TXT : SetText( "#{HLJYBC_120813_33}"..nHuiLiuGongLi );
	end

end

--===============================================
-- ðóng cØa sñ ki®n
--===============================================
function XiulianStudy_Close()
    --PushDebugMessage("XiulianStudy_Close is Call")
	this:Hide()
	this:CareObject(g_clientNpcId, 0, "XiulianStudy")
	g_clientNpcId = -1
end

--===============================================
--H÷c trang m£t näy sinh cái m¾i
--===============================================
function XiuLianStudy_UpdateFrame(nStudyType)
	if(nStudyType == 1) then
        XiulianStudy_NpcName:SetText("Tu luy®n")

        XiulianStudy_UpLevel_Frame:Show()
        XiulianStudy_UpJingJie_Frame:Hide()
	elseif(nStudyType == 2) then
        XiulianStudy_NpcName:SetText("Tång cänh gi¾i tu luy®n")

        XiulianStudy_UpLevel_Frame:Hide()
        XiulianStudy_UpJingJie_Frame:Show()
	else
		return
	end

	XiulianStudy_UpdateFrameDynamic()

end

--===============================================
-- näy sinh cái m¾i tr× tång lên cái nút ngoÕi t¤t cä ðµng thái kh±ng ki®n
--===============================================
function XiulianStudy_UpdateFrameDynamic()

	for i = 1, 3 do
		local theAction = DataPool:LuaFnXiuLianEnumAction(i,g_Xiulian_Book[i])--EnumAction(i - 1, "xiulianbook")
		if(theAction:GetID() ~= 0) then
			XIULIAN_BOOKS[i] : SetActionItem(theAction:GetID())
		end
	end

	XiulianStudy_JingJie_Selected_Update()
	XiulianStudy_Skill_Selected_Update()

     --ngß¶i ch½i trên ngß¶i ti«n tài
	local nMoneyNow,nGold,nSilverCoin,nCopperCoin = Player:GetData("MONEY");

	XiulianStudy_Currently_Money:SetProperty("MoneyNumber", tostring(nMoneyNow));
	XiulianStudy_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));


	--ngß¶i ch½i ðã l¤y ðßþc kinh nghi®m
	local nExpNow = Player:GetData("EXP");
	XiulianStudy_CurrentlyExp_Character_Text:SetText("#{XL_XML_67}" .. tostring(nExpNow));


	local nPower =  DataPool:GetPlayerMission_DataRound(319)
	local attch =""
	XiulianStudy_CurrentlyGongli_Tooltip:SetText(attch)
	XiulianStudy_CurrentlyGongli_Character_Text:SetText("#{XL_XML_65}"..tostring(nPower).."/999999");		
	--thiªt kª cái nút
	XiulianStudy_SetSelectState();
end

--===============================================
-- ði¬m ðánh tång lên tu luy®n c¤p b§c
--===============================================
function XiulianStudy_UpLevel_Clicked()

	if XIULIAN_BOOK_SELECT == 3 then
		--phán ðoán c¤p b§c
		if(Player:GetData("LEVEL") < 90) then
			PushDebugMessage("#{XLZY_120330_17}")
			return
		end
		--phán ðoán tiªn giai nhi®m vø
		if GetXiuLianBookInfo(2,"HasActived") ~= 1 then
			PushDebugMessage("#{XLZY_120330_18}")
			return
		end
	end
	
	-- xin lña ch÷n các hÕ phäi tu luy®n tu luy®n bí t¸ch.
    if  XIULIAN_MIJI_SELECT == -1 then
		PushDebugMessage("#{XL_090707_03}")
		return
    end

	-- nên bí t¸ch tu luy®n c¤p b§c ðã t¾i hÕn mÑc cao nh¤t, các hÕ c¥n tång lên tu luy®n cänh gi¾i m¾i có th¬ tiªp tøc tu luy®n nên bí t¸ch.
	local XiuLianMiJiJingJie,nXiulianLvl,nXiulianMaxLvl,nNeedMoney,nNeedExp = DataPool:GetXiuLianMiJiInfo(XIULIAN_MIJI_SELECT,1)
	
	if nXiulianLvl==120 then
		PushDebugMessage("Nên bí t¸ch ðã tu luy®n ðªn cñc hÕn ")
		return
	end
	
	if ( nXiulianLvl >= nXiulianMaxLvl ) then
		PushDebugMessage("#{XL_090707_04}")
		return
	end

	local nCurExp = Player : GetData( "EXP" );	-- ????
	local nHuiLiuExp = 0--Player : GetData( "HUILIUEXP" );	-- ??????
	if ( nHuiLiuExp > 0 and nCurExp + nHuiLiuExp >= nNeedExp ) then	-- ??????????
		if ( nHuiLiuExp < nNeedExp ) then	-- ???????, ?????????????
			-- messagebox
			PushEvent( "STUDY_XIULIAN", "AskXiuLianLevelUp", 002099, g_ServerNpcId, XIULIAN_MIJI_SELECT );
			return
		end
	end

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("AskXiuLianLevelUp");
		Set_XSCRIPT_ScriptID(002099);
		Set_XSCRIPT_Parameter(0,tonumber(g_ServerNpcId));
		Set_XSCRIPT_Parameter(1,tonumber(XIULIAN_MIJI_SELECT));
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();
	XiulianStudy_SetSelectState(); 

end

--===============================================
-- ði¬m ðánh tång lên tu luy®n cänh gi¾i
--===============================================
function XiulianStudy_UpJingJie_Clicked()

	if XIULIAN_BOOK_SELECT == 3 then
		--phán ðoán c¤p b§c
		if(Player:GetData("LEVEL") < 90) then
			PushDebugMessage("#{XLZY_120330_17}")
			return
		end
	end
	
	if  XIULIAN_MIJI_SELECT == -1 then
		PushDebugMessage("#{XL_090707_03}")
		return
    end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("AskXiuLianAdvanceJingJie");
		Set_XSCRIPT_ScriptID(002099);
		Set_XSCRIPT_Parameter(0,tonumber(g_ServerNpcId));
		Set_XSCRIPT_Parameter(1,tonumber(XIULIAN_MIJI_SELECT));
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();
	XiulianStudy_SetSelectState();
end

--===============================================
-- ði¬m ðánh tu luy®n thß
--===============================================
function XiulianStudy_Xinfa_Clicked(nIndex)
		
    if(nIndex < 4) then --???3?4?
	    XIULIAN_BOOK_SELECT = nIndex
	    XIULIAN_MIJI_SELECT = -1
	    XiulianStudy_JingJie_Selected_Update()
	    XiulianStudy_SetSelectState()
	else
		--PushDebugMessage("#{XL_090707_50}")
    end
end

--===============================================
-- ði¬m ðánh tu luy®n bí t¸ch
--===============================================
function XiulianStudy_Skill_Clicked(nIndex)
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
	elseif XIULIAN_BOOK_SELECT == 3 then --???3? add by kaibin for
		if nIndex >= 1 and nIndex <= 4 then
			XIULIAN_MIJI_SELECT = nIndex + 11
		else
			XIULIAN_MIJI_SELECT = -1
		end
	else
         XIULIAN_MIJI_SELECT = -1
	end
	XiulianStudy_Skill_Selected_Update()
	XiulianStudy_SetSelectState()
end

--===============================================
-- lña ch÷n tu luy®n bí t¸ch sau näy sinh cái m¾i
--===============================================
function  XiulianStudy_Skill_Selected_Update()

	
    	--näy sinh cái m¾i trung gian ð° tiêu
	if (XIULIAN_MIJI_SELECT ~= -1)   then
		local theAction = DataPool:LuaFnXiuLianEnumAction(XIULIAN_MIJI_SELECT,g_Xiulian_MijiBook[XIULIAN_MIJI_SELECT])--EnumAction(XIULIAN_MIJI_SELECT - 1, "xiulianmiji")
		XiulianStudy_SkillIcon : SetActionItem(theAction:GetID())

		local XiuLianMiJiName,XiuLianMiJiExplain = DataPool:GetXiuLianMiJiInfo(XIULIAN_MIJI_SELECT,2);
		local XiuLianMiJiJingJie,XiuLianMiJiLevel,CurMaxLevel,nNeedMoney,nNeedExp = DataPool:GetXiuLianMiJiInfo(XIULIAN_MIJI_SELECT,1)
		local StrJingJie = "#{XL_XML_32}".."#cfff263T¥ng thÑ "..tostring(XiuLianMiJiJingJie)
		local StrDengJi = "#{XL_XML_33}"..XiuLianMiJiLevel.."/"..CurMaxLevel
		
		XiulianStudy_SkillName:SetText(XiuLianMiJiName);
		XiulianStudy_SkillJingjie:SetText(StrJingJie);
		XiulianStudy_SkillLevel:SetText(StrDengJi);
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
		elseif XIULIAN_BOOK_SELECT == 3 then  --?4???????90????????
			---------------------------------------------n½i này c¥n h½n næa phán ðoán hay không hoàn thành nhi®m vø
			
			if XIULIAN_MIJI_SELECT == 11 then
	            --c¤p b§c hÕn chª
				if(Player:GetData("LEVEL") >= 90) then
					strCondition = "\n#{XLZY_120330_12}"
				else
					strCondition = "\n#{XLZY_120330_01}"
				end
				
				--môn phái tin tÑc
				local nZhiye = Player:GetData("MEMPAI")
				nZhiye = nZhiye + 1
				if nZhiye >= 1 and nZhiye <= 12 then
					strCondition = strCondition..strZhiyeTip_study[nZhiye]    
				end
			
	        elseif XIULIAN_MIJI_SELECT == 12 then
				local _,level_11,_,_,_ = DataPool:GetXiuLianMiJiInfo(11,1)
				if tonumber(level_11) >= 10 then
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
		XiulianStudy_SkillInfo:SetText(XiuLianMiJiExplain..strCondition);

		if(XIULIAN_STUDY_TYPE == 1) then
			XiulianStudy_Demand_Jiaozi:SetProperty("MoneyNumber", tostring(nNeedMoney));
			XiulianStudy_DemandExp_Character_Text:SetText("#{XL_XML_68}" .. tostring(nNeedExp));

			--tính toán c¥n công lñc
			local nXiulianNeedPower = 0;
			if (XiuLianMiJiLevel >= 0 and XiuLianMiJiLevel < 30)  then
				  nXiulianNeedPower = 33
			elseif(XiuLianMiJiLevel >= 30 and XiuLianMiJiLevel < 60 )  then
				  nXiulianNeedPower = 50
			elseif(XiuLianMiJiLevel >= 60 and XiuLianMiJiLevel <= 150)  then
			      nXiulianNeedPower = 100
			end
			XiulianStudy_DemandGongli_Character_Text:SetText("#{XL_XML_66}"..tostring(nXiulianNeedPower))

		elseif (XIULIAN_STUDY_TYPE ==2) then
		    	--nh§n ðßþc trùng s±, tính toán ti­n dùng
			XiulianStudy_Demand_Jiaozi:SetProperty("MoneyNumber", tostring(nNeedMoney));  --?????????
		end

	else
        if(XIULIAN_BOOK_SELECT == -1)	then
	    	XiulianStudy_SkillIcon : SetActionItem(-1)
	    end
	end

end

--===============================================
-- lña ch÷n tu luy®n cänh gi¾i sau näy sinh cái m¾i
--===============================================
function  XiulianStudy_JingJie_Selected_Update()

    if XIULIAN_BOOK_SELECT == 1  then
		for i = 1, 5 do
			local	theAction = DataPool:LuaFnXiuLianEnumAction(i,g_Xiulian_MijiBook[i])--EnumAction(i - 1, "xiulianmiji")
			if theAction ~= 0 then
				XIULIAN_MIJI[i] : SetActionItem(theAction:GetID())
				local XiuLianMiJiJingJie,XiuLianMiJiLevel,CurMaxLevel,nNeedMoney,nNeedExp = DataPool:GetXiuLianMiJiInfo(i,1)
		        if (CurMaxLevel == nil) or (XiuLianMiJiLevel == nil) then
					MIJI_CAN_SELECT =false
					return
				else
					MIJI_CAN_SELECT =true
				end
		        local strTemp = XiuLianMiJiLevel.."/"..CurMaxLevel
		        XIULIAN_MIJI_TEXT[i]:SetText(XiuLianMiJiLevel.."/"..CurMaxLevel);
			end
		end
		XIULIAN_MIJI[6] : SetActionItem(-1)
		XIULIAN_MIJI_TEXT[6]:SetText("");
	elseif XIULIAN_BOOK_SELECT == 2  then
		for i = 1, 6 do
			theAction = DataPool:LuaFnXiuLianEnumAction(i+5,g_Xiulian_MijiBook[i+5])--EnumAction(i + 5 - 1, "xiulianmiji")
			if theAction ~= 0 then
		        XIULIAN_MIJI[i] : SetActionItem(theAction:GetID())
				local XiuLianMiJiJingJie,XiuLianMiJiLevel,CurMaxLevel,nNeedMoney,nNeedExp = DataPool:GetXiuLianMiJiInfo(i + 5,1)
		        if (CurMaxLevel == nil) or (XiuLianMiJiLevel == nil) then
		        	MIJI_CAN_SELECT =false
					return
		        else
		        	MIJI_CAN_SELECT =true
				end
		        local strTemp = XiuLianMiJiLevel.."/"..CurMaxLevel
		        XIULIAN_MIJI_TEXT[i]:SetText(XiuLianMiJiLevel.."/"..CurMaxLevel);
			end
		end
	elseif XIULIAN_BOOK_SELECT == 3 then
		for i = 1, 4 do
			
			local	theAction = DataPool:LuaFnXiuLianEnumAction(i+11,g_Xiulian_MijiBook[i+11])--EnumAction(i + 11 - 1, "xiulianmiji")
			if theAction ~= 0 then
				XIULIAN_MIJI[i] : SetActionItem(theAction:GetID())

				local XiuLianMiJiJingJie,XiuLianMiJiLevel,CurMaxLevel,nNeedMoney,nNeedExp = DataPool:GetXiuLianMiJiInfo(i + 11,1)
				
				if (CurMaxLevel == nil) or (XiuLianMiJiLevel == nil) then
					MIJI_CAN_SELECT =false
					return
				else
					MIJI_CAN_SELECT =true
				end
				local strTemp = XiuLianMiJiLevel.."/"..CurMaxLevel
				XIULIAN_MIJI_TEXT[i]:SetText(strTemp);
			end
		end
	
		XIULIAN_MIJI[5] : SetActionItem(-1)
		XIULIAN_MIJI_TEXT[5]:SetText("");
		XIULIAN_MIJI[6] : SetActionItem(-1)
		XIULIAN_MIJI_TEXT[6]:SetText("");
	else
		for i=1, 6 do
	        XIULIAN_MIJI[i] : SetActionItem(-1)
	        XIULIAN_MIJI_TEXT[i]:SetText("")
		end
	end

    	--näy sinh cái m¾i trung gian ð° tiêu
	if (XIULIAN_BOOK_SELECT ~= -1)   then
		theAction = DataPool:LuaFnXiuLianEnumAction(XIULIAN_BOOK_SELECT,g_Xiulian_Book[XIULIAN_BOOK_SELECT])--EnumAction(XIULIAN_BOOK_SELECT-1, "xiulianbook")
		XiulianStudy_SkillIcon : SetActionItem(theAction:GetID())
		
		local XiuLianBookName,XiuLianBookExplain = DataPool:GetXiuLianMiJiInfo(XIULIAN_BOOK_SELECT,2);
		local XiuLianMiJiJingJie,XiuLianMiJiLevel,CurMaxLevel,nNeedMoney,nNeedExp = DataPool:GetXiuLianMiJiInfo(XIULIAN_BOOK_SELECT,1)
		
		

		local StrJingJie = "#{XL_XML_29}".."#cfff263T¥ng thÑ "..tostring(XiuLianMiJiLevel)

		XiulianStudy_SkillName:SetText(XiuLianBookName);
		XiulianStudy_SkillJingjie:SetText(StrJingJie);
		XiulianStudy_SkillLevel:SetText("");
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
		--ð® 3 bän tu luy®n
		elseif XIULIAN_BOOK_SELECT == 3 then
			--------------------------------------c¥n phán ðoán hoàn thành môn phái tiªn giai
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
				strCondition = strCondition..strZhiyeTip_study[nZhiye]    
			end		
		end
		XiulianStudy_SkillInfo:SetText(XiuLianBookExplain..strCondition);


		XiulianStudy_Demand_Jiaozi:SetProperty("MoneyNumber", tostring(0));

		XiulianStudy_DemandExp_Character_Text:SetText("");
		XiulianStudy_DemandGongli_Character_Text:SetText("")
	else
	    XiulianStudy_SkillIcon : SetActionItem(-1)
	end
end

--===============================================
-- thiªt trí lña ch÷n trÕng thái
--===============================================
function XiulianStudy_SetSelectState()
	
  	for i=1, 3 do
  	  if(i == XIULIAN_BOOK_SELECT) then
  	       XIULIAN_BOOKS[i]:SetPushed(1)
  	  else
  	       XIULIAN_BOOKS[i]:SetPushed(0)
  	  end
	end
	local nIndex = XIULIAN_MIJI_SELECT
	for i=1, 6 do
		if((nIndex <= 5 and i==nIndex) or
		   (nIndex > 5 and nIndex <= 11 and i == nIndex - 5) or
		   (nIndex > 11 and nIndex <= 15 and i == nIndex - 11)) then
		   
		   
			XIULIAN_MIJI[i]:SetPushed(1);
		else
			XIULIAN_MIJI[i]:SetPushed(0);
		end
	end
end

function XiulianStudy_Frame_On_ResetPos()
  XiulianStudy_Frame:SetProperty("UnifiedPosition", g_XiulianStudy_Frame_UnifiedPosition);
end
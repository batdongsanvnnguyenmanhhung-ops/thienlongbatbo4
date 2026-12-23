local Current_Xinfa_Name,Current_Xinfa_Level;

local Current_Xinfa = 1;
local Current_Skill = -1;
local Current_Nuqi = -1;

--local XINFA_LEVEL = {};
local XINFA_INDEX = {};
local XINFA_BUTTONS_NUM = 8;
local XINFA_BUTTONS = {};

local SKILL_INDEX = {};
local SKILL_BUTTONS_NUM = 5;
local SKILL_BUTTONS = {};

local g_CurGuide = -1;
--local NUQI_INDEX = {};
--local NUQI_BUTTONS_NUM = 3;
--local NUQI_BUTTONS = {};

--√≈≈…÷˜ Ù–‘±Ì
local MenPai_MainAttr = {
[1] = {image = "set:UIIcons image:Ice_Repellency_Normal", Tooltip = "MPZSX_20071221_11" },
[2] = {image = "set:UIIcons image:Fire_Repellency_Normal", Tooltip = "MPZSX_20071221_12" },
[3] = {image = "set:UIIcons image:Thunder_Repellency_Normal", Tooltip = "MPZSX_20071221_13" },
[4] = {image = "set:UIIcons image:Poison_Repellency_Normal", Tooltip = "MPZSX_20071221_14" } };

local MenPai_UsedAttr = {
[0] = {image = "set:Menpaishuxing image:Shuxing_Dark", Tooltip = "MPZSX_20071221_13", },			--??
[1] = {image = "set:Menpaishuxing image:Shuxing_Fire", Tooltip = "MPZSX_20071221_12",},				--??
[2] = {image = "set:Menpaishuxing image:Shuxing_PoisonFire", Tooltip = "MPZSX_20071221_15",},		--??
[3] = {image = "set:Menpaishuxing image:Shuxing_DarkIce", Tooltip = "MPZSX_20071221_16",},			--??
[4] = {image = "set:Menpaishuxing image:Shuxing_IceDark", Tooltip = "MPZSX_20071221_17",},			--??
[5] = {image = "set:Menpaishuxing image:Shuxing_Poison", Tooltip = "MPZSX_20071221_14",},			--??
[6] = {image = "set:Menpaishuxing image:Shuxing_FIPD", Tooltip = "MPZSX_20071221_18",},				--??
[7] = {image = "set:Menpaishuxing image:Shuxing_Ice", Tooltip = "MPZSX_20071221_11",},				--??
[8] = {image = "set:Menpaishuxing image:Shuxing_FirePoison", Tooltip = "MPZSX_20071221_19",},		--??
[9] = {image = "", Tooltip = "TÒ do",},															--???
[10]= {image = "set:Menpaishuxing image:Shuxing_Dark", Tooltip = "MPZSX_20071221_13", },			--??
[11]= {image = "set:Menpaishuxing image:Shuxing_DarkPoison", Tooltip = "XMPTM_130123_36",},				--??
[12]= {image = "set:Menpaishuxing image:Shuxing_DarkFire", Tooltip = "XMPGG_160524_01",},				--??
[13]= {image = "set:Menpaishuxing image:Shuxing_KunLun", Tooltip = "THDXG_190705_02",},				--???
[14]= {image = "set:Menpaishuxing image:Shuxing_CongRen", Tooltip = "XMPHM_210604_25",},				--??
[15]= {image = "set:Menpaishuxing image:Shuxing_PoisonIce", Tooltip = "XMPHM_210604_38",},				--menpai15
[16]= {image = "set:Menpaishuxing image:Shuxing_KunLun", Tooltip = "#cfff263CÙn LÙn",},				--menpai16 Con Lon
};

local g_MenPaiCount = 16;--menpai15 mptodo
-- ΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
local g_ActionSkill_Frame_UnifiedXPosition;
local g_ActionSkill_Frame_UnifiedYPosition;

local g_actionskill_zdzdskill = {
	_start = 4742,
	_end = 4746,
}

function ActionSkill_PreLoad()
	this:RegisterEvent("TOGLE_SKILL_BOOK",true);
	this:RegisterEvent("TOGLE_COMMONSKILL_PAGE",false);
	this:RegisterEvent("TOGLE_LIFE_PAGE",false);
	this:RegisterEvent("SKILL_UPDATE",false);
	this:RegisterEvent("CLOSE_SKILL_BOOK",false);
	this:RegisterEvent("EQUIPGEM_XIULIAN_SCORE_CHANGE",false);

	-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("NOTIFY_POP_UITIP",false)
	this:RegisterEvent("UI_COMMAND", true)

end

function ActionSkill_OnLoad()
	XINFA_BUTTONS[1] = ActionSkill_Xinfa1;
	XINFA_BUTTONS[2] = ActionSkill_Xinfa2;
	XINFA_BUTTONS[3] = ActionSkill_Xinfa3;
	XINFA_BUTTONS[4] = ActionSkill_Xinfa4;
	XINFA_BUTTONS[5] = ActionSkill_Xinfa5;
	XINFA_BUTTONS[6] = ActionSkill_Xinfa6;
	XINFA_BUTTONS[7] = ActionSkill_Xinfa7;
	XINFA_BUTTONS[8] = ActionSkill_Xinfa8;

	SKILL_BUTTONS[1] = ActionSkill_Zhaoshi1;
	SKILL_BUTTONS[2] = ActionSkill_Zhaoshi2;
	SKILL_BUTTONS[3] = ActionSkill_Zhaoshi3;
	SKILL_BUTTONS[4] = ActionSkill_Zhaoshi4;
	SKILL_BUTTONS[5] = ActionSkill_Zhaoshi5;

--	NUQI_BUTTONS[1] = ActionSkill_Nuqi1;
--	NUQI_BUTTONS[2] = ActionSkill_Nuqi2;
--	NUQI_BUTTONS[3] = ActionSkill_Nuqi3;

--	XINFA_LEVEL[1] = ActionSkill_Xinfa1_Level;
--	XINFA_LEVEL[2] = ActionSkill_Xinfa2_Level;
--	XINFA_LEVEL[3] = ActionSkill_Xinfa3_Level;
--	XINFA_LEVEL[4] = ActionSkill_Xinfa4_Level;
--	XINFA_LEVEL[5] = ActionSkill_Xinfa5_Level;
--	XINFA_LEVEL[6] = ActionSkill_Xinfa6_Level;
	ActionSkill_SetTabColor();

	-- ±£¥ÊΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
	g_ActionSkill_Frame_UnifiedXPosition	= ActionSkill_Frame : GetProperty("UnifiedXPosition");
	g_ActionSkill_Frame_UnifiedYPosition	= ActionSkill_Frame : GetProperty("UnifiedYPosition");

end
-- OnEvent
function ActionSkill_OnEvent(event)

	if ( event == "TOGLE_SKILL_BOOK" ) then
			local selfUnionPos = Variable:GetVariable("SkillUnionPos");
			if(selfUnionPos ~= nil) then
				ActionSkill_Frame:SetProperty("UnifiedPosition", selfUnionPos);
			end
			ActionSkill_Open();
			ActionSkill_Update();
	elseif( event == "SKILL_UPDATE" and this:IsVisible()) then
		ActionSkill_Update();
	elseif ( event == "TOGLE_LIFE_PAGE" ) then
		ActionSkill_Close();
	elseif ( event == "TOGLE_COMMONSKILL_PAGE" ) then
		ActionSkill_Close();
	elseif ( event == "CLOSE_SKILL_BOOK" ) then
		
		ActionSkill_Close();
	elseif( event == "ACTION_UPDATE" ) then
		ActionSkill_NewSkillStudy();

	-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	elseif (event == "ADJEST_UI_POS" ) then
		-- ∏¸–¬±≥∞¸ΩÁ√ÊŒª÷√
		ActionSkill_Frame_On_ResetPos()

	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ∏¸–¬±≥∞¸ΩÁ√ÊŒª÷√
		ActionSkill_Frame_On_ResetPos()
	elseif (event == "NOTIFY_POP_UITIP") then
        if "ActionSkill" == arg0 and this:IsVisible() and Player:GetData("LEVEL") <= 20 then
            ActionSkill_FreshManGuide(1, tonumber(arg1), tonumber(arg2))
        end	
	elseif (event == "EQUIPGEM_XIULIAN_SCORE_CHANGE") then
		if this:IsVisible() then
			ActionSkill_ShowGemScore()
		end
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 998633007) then	--??????
	
		local bIsShowHotPoint = Get_XParam_INT(0)	
		if bIsShowHotPoint == 1 then
			ActionSkill_ZongMenSkill_Tips:Show()	
		else
			ActionSkill_ZongMenSkill_Tips:Hide()		
		end
	end
end
--—ßª·¡À–¬ººƒ‹¡À
function ActionSkill_NewSkillStudy()
	for i=1,6 do
		XINFA_BUTTONS[i]:SetNewFlash();
	end
	for i=1,5 do
		SKILL_BUTTONS[i]:SetNewFlash();
	end
end

function ActionSkill_OnShown()
	ActionSkill_Update();
end

function ActionSkill_Clear()
	Current_Xinfa = -1;

	for i=1, XINFA_BUTTONS_NUM do
		XINFA_BUTTONS[i]:SetActionItem(-1);
		XINFA_INDEX[i] = -1;
--		XINFA_LEVEL[i] : SetText("");
	end

--	for i=1, NUQI_BUTTONS_NUM do
--		NUQI_BUTTONS[i]:SetActionItem(-1);
--		NUQI_INDEX[i] = -1;
--	end

	for i=1, SKILL_BUTTONS_NUM do
		SKILL_BUTTONS[i]:SetActionItem(-1);
		SKILL_INDEX[i] = -1;
	end

end

function ActionSkill_Update()

	local i;
	--ActionSkill_Xinfa_Frame : Hide();
	--ActionSkill_Zhaoshi_Frame : Hide();
	ActionSkill_Use : Hide();
	ActionSkill_Explain : SetText("");
	ActionSkill_Name : SetText("");
	ActionSkill_LifeSkill : SetCheck(0);
	ActionSkill_CommonlySkill : SetCheck(0);
	ActionSkill_ActionSkill : SetCheck(1);
	
	ActionSkill_XiulianNotice : SetText("#{DBXF_XML_2}" .. DataPool:GetPlayerMission_DataRound(730));
	ActionSkill_ShowGemScore()
	
--œ‘ æ–ƒ∑®
	for i=1, XINFA_BUTTONS_NUM do
		local theAction = EnumAction(i-1, "xinfa");

		if theAction:GetID() ~= 0 then
			XINFA_BUTTONS[i]:SetActionItem(theAction:GetID());


			XINFA_INDEX[i] = theAction:GetID();
			local nXinfaId = LifeAbility : GetLifeAbility_Number(XINFA_INDEX[i]);
			local nXinfa_level = Player:GetXinfaInfo(nXinfaId,"level");

			local str = "BotRight "..tostring(nXinfa_level);

			--XINFA_BUTTONS[i]:SetProperty("CornerChar",str);


		else
			XINFA_BUTTONS[i]:SetActionItem(-1);
			XINFA_INDEX[i] = -1;
--			XINFA_LEVEL[i] : SetText("√ª”–");
		end
	end
	local Data_ACTION_ADD = {2,6,6,3,3,6,8,3}
	local Data_ACTION_GRADE,Data_EVERY_XF = 0,0
	for i = 1,8 do
		if XINFA_INDEX[i] ~= -1 then
			Data_EVERY_XF = Player:GetXinfaInfo( LifeAbility : GetLifeAbility_Number(XINFA_INDEX[i]) ,"level")*Data_ACTION_ADD[i]
		else
			Data_EVERY_XF = 0
		end
		Data_ACTION_GRADE = Data_ACTION_GRADE + Data_EVERY_XF
	end
	Data_ACTION_GRADE = Data_ACTION_GRADE +10
	ActionSkill_XinfaNotice : SetText("#{DBXF_XML_1}" .. Data_ACTION_GRADE);
	if(Current_Xinfa ~= -1 and XINFA_BUTTONS[Current_Xinfa] ~= -1) then
		ActionSkill_Update_Cliecked(Current_Xinfa,1);
	elseif(Current_Skill ~= -1 and SKILL_BUTTONS[Current_Skill] ~= -1) then
		ActionSkill_Update_Cliecked(Current_Skill,2);
	end
	ActionSkill_UpdateMenPaiText();		--????????????????
end

function ActionSkill_Update_Cliecked(nIndex, Actiontype)
	local i;
	local theAction;
	local strName,strName2;

	if(Actiontype == 1) then

		if(XINFA_INDEX[nIndex] == -1) then
			return;
		end;

		--ActionSkill_Zhaoshi_Frame:Hide();
		ActionSkill_ZhaoshiTarget:Hide();
		--ActionSkill_Xinfa_Frame:Show();
		ActionSkill_XinfaTarget:Show();
		ActionSkill_Use : Hide();

		ActionSkill_XinfaTarget:SetActionItem(XINFA_INDEX[nIndex]);

		local nXinfaId = LifeAbility : GetLifeAbility_Number(XINFA_INDEX[nIndex]);

		strName = Player:GetXinfaInfo(nXinfaId,"name");
		Current_Xinfa_Name = strName;
	 	strName2= Player:GetXinfaInfo(nXinfaId,"level");
	 	Current_Xinfa_Level = strName2;

		ActionSkill_Name : SetText( strName .."\n" .. "T‚m ph·p: " .. strName2);
		ActionSkill_Name : SetProperty("TextColours","tl:FFEFEFEF tr:FFEFEFEF bl:FFEFEFEF br:FFEFEFEF");
		ActionSkill_Name : SetProperty("VertFormatting","VertCentred")
		ActionSkill_XinfaTarget : Enable();
--		XINFA_LEVEL[nIndex] : SetText(tostring(strName2));

--add:lby2015 start
	--PushDebugMessage("1111111")
--ªÒµ√œ÷‘⁄µƒ–ƒ∑®µ»º∂
	local nXinfaLevel = GetXinfaLevel( nXinfaId );
--ªÒµ√…˝º∂–ƒ∑®–Ë“™µƒΩ«Æ
	local nMoneyNow,nGold,nSilverCoin,nCopperCoin = GetUplevelXinfaSpendMoney(nXinfaId,nXinfaLevel + 1);
	--ªÒµ√…˝º∂–ƒ∑®–Ë“™µƒæ≠—È
	local nExp = GetUplevelXinfaSpendExp(nXinfaId,nXinfaLevel + 1);
	local nPlayerLevel = Player:GetData("LEVEL");
	--PushDebugMessage(nPlayerLevel);

	if nMoneyNow < 0 then
		nMoneyNow = 0
	end

	if nExp < 0 then
		nExp = 0
	end
	local strExp = "#{XFXL_151203_05}"..nExp
	
	if(nXinfaLevel == 119 and nIndex < 8 or nXinfaLevel == 250) then
		 strExp = "#{XFXL_151203_05}".."#{XFXL_151203_07}"
		 nMoneyNow = 0
		  --PushDebugMessage("333")
	end
	
	
	ActionSkill_LearnExp : SetText(strExp)
	
	if(nXinfaLevel == 119 and nIndex < 8 or nXinfaLevel == 250) then
		ActionSkill_LearnDemand_Jiaozi:Hide()
		ActionSkill_LearnDemand_Jiaozi_Text:SetText("#{XFXL_151203_06}".."#{XFXL_151203_07}")
	else
		ActionSkill_LearnDemand_Jiaozi_Text:SetText("#{XFXL_151203_06}")
		ActionSkill_LearnDemand_Jiaozi:Show()
		ActionSkill_LearnDemand_Jiaozi:SetProperty("MoneyNumber", tostring(nMoneyNow));
		ActionSkill_LearnDemand_Jiaozi_Text:SetText("#{XFXL_151203_06}")
	end
	;
	
--add:lby2015 end


	 	strName = Player:GetXinfaInfo(nXinfaId,"explain");
	 	ActionSkill_Explain : SetText(strName);

		for i=1, XINFA_BUTTONS_NUM do
			local theAction = EnumAction(i-1, "xinfa");

			if theAction:GetID() ~= 0 then
				XINFA_BUTTONS[i]:SetActionItem(theAction:GetID());
				XINFA_INDEX[i] = theAction:GetID();
				local nXinfaId = LifeAbility : GetLifeAbility_Number(XINFA_INDEX[i]);
				local nXinfa_level = Player:GetXinfaInfo(nXinfaId,"level");

--				XINFA_LEVEL[i] : SetText(tostring(nXinfa_level));
--				XINFA_LEVEL[i] : Show();

			else
				XINFA_BUTTONS[i]:SetActionItem(-1);
				XINFA_INDEX[i] = -1;
--				XINFA_LEVEL[i] : SetText("√ª”–");
			end
		end

		for i=1, SKILL_BUTTONS_NUM do
			SKILL_BUTTONS[i]:SetActionItem(-1);
			SKILL_INDEX[i] = -1;
		end

		local nSumSkill = GetActionNum("skill");
		local nSkillIndex = 1;
		for i=1, nSumSkill do
			theAction = EnumAction(i-1, "skill");
			local defid = theAction:GetDefineID()
			-- if ((defid < 4533 or defid > 4536) and (defid < 4528 or defid > 4529) and (defid < g_actionskill_zdzdskill._start or defid > g_actionskill_zdzdskill._end) 
				-- and (defid < 5189 or defid > 5193)  )then	--º”“ª≤„≈–∂œ£¨≤ªœ‘¥‘»–œ‡πÿººƒ‹ 
				local all = 0
				-- Kunlun combo forms are selected by the server, not learned separately.
				if defid == 3004 or defid == 3005 or defid == 3007 or defid == 3011 or defid == 3013 or defid == 3014 or defid == 3016 or defid == 3017 or defid == 3167 or defid == 3168 or defid == 3172 or defid == 3173 or defid == 3174 or defid == 3175 then all = 1 end
				for a = 820,834 do
					if defid == a then
						all = 1
					end
				end
				if defid == 3841 or defid == 3842 or defid == 3846 or defid == 3847 then
					all  = 1
				end
				if defid == 2926 then
					all  = 1
				end
				if theAction:GetOwnerXinfa() == XINFA_INDEX[nIndex] and all ~= 1 and SKILL_BUTTONS[nSkillIndex] ~= nil then	-- 06/12/2026 chan tran
					SKILL_BUTTONS[nSkillIndex]:SetActionItem(theAction:GetID());
					SKILL_INDEX[nSkillIndex] = theAction:GetID();
					nSkillIndex = nSkillIndex+1;
				end
			-- end
		end

		if(Current_Xinfa ~= -1) then
			XINFA_BUTTONS[Current_Xinfa] : SetPushed(0);
		elseif(Current_Skill ~= -1) then
			SKILL_BUTTONS[Current_Skill] : SetPushed(0);
		elseif(Current_Nuqi ~= -1) then
			NUQI_BUTTONS[Current_Nuqi] : SetPushed(0);
		end;

		Current_Xinfa = nIndex;
		Current_Skill = -1;
		Current_Nuqi = -1;

		XINFA_BUTTONS[Current_Xinfa]:SetPushed(1);

		--±Íº«
	elseif(Actiontype == 2) then

		if(SKILL_INDEX[nIndex] == -1) then
			return;
		end;

		if(Current_Skill ~= -1) then
			SKILL_BUTTONS[Current_Skill] : SetPushed(0);
		end

		Current_Skill = nIndex;
--		Current_Xinfa = -1;
		Current_Nuqi = -1;

		SKILL_BUTTONS[Current_Skill]:SetPushed(1);

		--ActionSkill_Xinfa_Frame:Hide();
		ActionSkill_XinfaTarget:Hide();
		--ActionSkill_Zhaoshi_Frame:Show();
		ActionSkill_ZhaoshiTarget:Show();

		ActionSkill_ZhaoshiTarget:SetActionItem(SKILL_INDEX[nIndex]);
		local nSkillId = LifeAbility : GetLifeAbility_Number(SKILL_INDEX[nIndex]);

		if( Player:GetSkillInfo(nSkillId,"passivity") == 1) then
	 		ActionSkill_Use : Hide();
	 	else
		 	ActionSkill_Use : Show();
		end

		strName = Player:GetSkillInfo(nSkillId,"name");

	 	if( Player:GetSkillInfo(nSkillId,"learn") ) then
--	 		strName2 = "“—æ≠—ßª·";
	 		ActionSkill_Name : SetProperty("TextColours","tl:FFEFEFEF tr:FFEFEFEF bl:FFEFEFEF br:FFEFEFEF");
	 		ActionSkill_Name : SetProperty("VertFormatting","TopAligned")
	 		ActionSkill_ZhaoshiTarget : Enable();
	 	else
--		 	strName2 = "…–Œ¥—ßª·";
		 	ActionSkill_Name : SetProperty("TextColours","tl:FFFF0000 tr:FFFF0000 bl:FFFF0000 br:FFFF0000");
		 	ActionSkill_Name : SetProperty("VertFormatting","TopAligned")
		 	ActionSkill_ZhaoshiTarget : Disable();
		end

		if nil ~= strName then
--			ActionSkill_Name : SetText( strName .."\n" .. "" .. Current_Xinfa_Name .. "  " .. Current_Xinfa_Level .. "º∂");
--–°∂˛Àµ∏ƒµƒ£¨—Ó“´◊ˆ÷§°£
			ActionSkill_Name : SetText( strName );

	 	end
	 	strName = Player:GetSkillInfo(nSkillId,"explain");
	 	strName2 = Player:GetSkillInfo(nSkillId,"skilldata");
	 	if nil~=strName or nil~=strName2 then
	 		ActionSkill_Explain : SetText(strName.."\n"..strName2);
	 	end

	elseif(Actiontype == 3) then

		if(NUQI_INDEX[nIndex] == -1) then
			return;
		end;

		if(Current_Xinfa ~= -1) then
			XINFA_BUTTONS[Current_Xinfa] : SetPushed(0);
		elseif(Current_Skill ~= -1) then
			SKILL_BUTTONS[Current_Skill] : SetPushed(0);
		elseif(Current_Nuqi ~= -1) then
			NUQI_BUTTONS[Current_Nuqi] : SetPushed(0);
		end;

		Current_Nuqi = nIndex;
		Current_Xinfa = -1;
		Current_Skill = -1;

		NUQI_BUTTONS[Current_Nuqi]:SetPushed(1);

		--ActionSkill_Xinfa_Frame:Hide();
		ActionSkill_XinfaTarget:Hide();
		--ActionSkill_Zhaoshi_Frame:Show();
		ActionSkill_ZhaoshiTarget:Show();

		ActionSkill_ZhaoshiTarget:SetActionItem(NUQI_INDEX[nIndex]);
		local nNuqiId = LifeAbility : GetLifeAbility_Number(NUQI_INDEX[nIndex]);

		if( Player:GetSkillInfo(nSkillId,"passivity") == 1) then
	 		ActionSkill_Use : Hide();
	 	else
		 	ActionSkill_Use : Show();
		end

		strName = Player:GetSkillInfo(nNuqiId,"name");

	 	if( Player:GetSkillInfo(nNuqiId,"learn") ) then
--	 		strName2 = "“—æ≠—ßª·";
	 		ActionSkill_Name : SetProperty("TextColor","FFEFEFEF");
	 		ActionSkill_ZhaoshiTarget : Enable();
	 	else
--		 	strName2 = "…–Œ¥—ßª·";
		 	ActionSkiActionSkill_Name : SetProperty("TextColor","FFFF0000");
		 	ActionSkill_ZhaoshiTarget : Disable();
		end

	 	ActionSkill_Name : SetText( strName .."\n" .. "K€ nÂng Nµ");

	 	strName = Player:GetSkillInfo(nNuqiId,"explain");
	 	strName2 = Player:GetSkillInfo(nNuqiId,"skilldata");
	 	ActionSkill_Explain : SetText(strName.."\n"..strName2);
	end

end

function ActionSkill_Button_Clicked()

--	if (Current_Skill ~= -1) or (Current_Nuqi ~= -1) then
	if (Current_Skill ~= -1) then
		ActionSkill_ZhaoshiTarget:DoAction();
	end

end

--function Skill_Page_Switch()
--	OpenLifePage();
--	ActionSkill_Close();
--	ActionSkill_LifeSkill : SetCheck(0);
--	ActionSkill_ActionSkill : SetCheck(1);
--end

function Action_Common_Page_Switch()
	OpenCommonSkillPage();
	ActionSkill_OnClose();
	ActionSkill_CommonlySkill : SetCheck(0);
	ActionSkill_LifeSkill : SetCheck(0);
	ActionSkill_ActionSkill : SetCheck(1);
	ActionSkill_ZhenfaSkill : SetCheck(0)
	ActionSkill_AutoAttack:SetCheck(0)
	ActionSkill_ZongMenSkill:SetCheck(0)
end

function Action_Life_Page_Switch()
	OpenLifePage();
	ActionSkill_OnClose();
	ActionSkill_CommonlySkill : SetCheck(0);
	ActionSkill_LifeSkill : SetCheck(0);
	ActionSkill_ActionSkill : SetCheck(1);
	ActionSkill_ZhenfaSkill : SetCheck(0)
	ActionSkill_AutoAttack:SetCheck(0)
	ActionSkill_ZongMenSkill:SetCheck(0)
end

function Action_Zhenfa_Page_Switch()
	OpenZhenfaFream();
	ActionSkill_OnClose();
	ActionSkill_CommonlySkill : SetCheck(0);
	ActionSkill_LifeSkill : SetCheck(0);
	ActionSkill_ActionSkill : SetCheck(1);
	ActionSkill_ZhenfaSkill : SetCheck(0)
	ActionSkill_AutoAttack:SetCheck(0)
	ActionSkill_ZongMenSkill:SetCheck(0)
end



function Action_AutoAttack_Page_Switch()
	local myLevel = Player:GetData("LEVEL")
	local nMenpai = Player:GetData("MEMPAI")
	if myLevel >= 50 and nMenpai ~= 9 then
		PushEvent("TRIGGER_ZIDONGZHANDOU","config")
		ActionSkill_OnClose()
	elseif myLevel < 50 then
		PushDebugMessage("#{ZDZD_200724_62}")
	else
		PushDebugMessage("#{ZDZD_200724_63}")
	end
	ActionSkill_CommonlySkill : SetCheck(0);
	ActionSkill_LifeSkill : SetCheck(0)
	ActionSkill_ActionSkill : SetCheck(1)
	ActionSkill_ZhenfaSkill : SetCheck(0)
	ActionSkill_AutoAttack:SetCheck(0)
	ActionSkill_ZongMenSkill:SetCheck(0)
end

function Action_ZongMen_Page_Switch()
	ToggleTalentPage()
		ActionSkill_OnClose();
	ActionSkill_CommonlySkill : SetCheck(0);
	ActionSkill_LifeSkill : SetCheck(0);
	ActionSkill_ActionSkill : SetCheck(1);
	ActionSkill_ZhenfaSkill : SetCheck(0)
	ActionSkill_AutoAttack:SetCheck(0)
	ActionSkill_ZongMenSkill:SetCheck(0)
end

function ActionSkill_SetTabColor()


	local selColor = "#e010101#Y";
	local noselColor = "#e010101";
	local tab = {
								[0] = ActionSkill_CommonlySkill,
								ActionSkill_ActionSkill,
								ActionSkill_LifeSkill,
								ActionSkill_ZhenfaSkill,
								ActionSkill_AutoAttack,
								ActionSkill_ZongMenSkill,
							};

	local TAB_TEXT = {
		[0] = "SΩ C§p",
		"Ph·i",
		"SØng",
		"#{JBGXW_150526_215}",
		"#{ZDZD_200724_08}",
		"#{ZMTF_230628_20}",
	};

	tab[0]:SetText(noselColor..TAB_TEXT[0]);
	tab[1]:SetText(selColor..TAB_TEXT[1]);
	tab[2]:SetText(noselColor..TAB_TEXT[2]);
	tab[3]:SetText(noselColor..TAB_TEXT[3]);
	tab[4]:SetText(noselColor..TAB_TEXT[4]);
	tab[5]:SetText(noselColor..TAB_TEXT[5]);
end

function ActionSkill_OnClose()
	Variable:SetVariable("SkillUnionPos", ActionSkill_Frame:GetProperty("UnifiedPosition"), 1);
	ActionSkill_Close();
end

function ActionSkill_ClearStaticImage()
	ActionSkill_MenPai_ICON : SetProperty("Tooltip", "");
	ActionSkill_MenPai_ICON : SetProperty("Image","");
end

function ActionSkill_UpdateMenPaiText()
	local menpaiID = Player : GetData("MEMPAI");		--??????ID
	if menpaiID ~= nil and menpaiID >=0 and menpaiID <=g_MenPaiCount then
		if (menpaiID == 9) then
			ActionSkill_ClearStaticImage();
			ActionSkill_MenPai_Attr_Intro : SetText(""); --???????????
			return;
		end
		-- 09/12/2026 sua: truoc day "local str" trong if che bien ngoai -> phai nao cung hien Con Lon
		local str = GetDictionaryString( "MPZSX_20071221_0" .. (menpaiID +1) );
		if menpaiID == 10 then
			str = "Mµ Dung"
		elseif menpaiID == 11 then
			str = "–ﬂ∂ng MÙn"
		elseif menpaiID == 12 then
			str = "Qu÷ CØc"
		elseif menpaiID == 13 then
			str = "–‡o Hoa –‰o"
		elseif menpaiID == 14 then
			str = "TuyÆt TÏnh CØc"
		elseif menpaiID == 15 then
			str = "¡c Nh‚n CØc"
		elseif menpaiID == 16 then
			str = "CÙn LÙn"
		end
		ActionSkill_MenPai_Attr_Intro : SetText("#Y" .. str);
		--ActionSkill_ClearStaticImage();

		if menpaiID == 16 then
			ActionSkill_MenPai_ICON : SetToolTip(MenPai_UsedAttr[menpaiID].Tooltip);
		else
			ActionSkill_MenPai_ICON : SetToolTip(GetDictionaryString(MenPai_UsedAttr[menpaiID].Tooltip));
		end
		ActionSkill_MenPai_ICON : SetProperty("Image",MenPai_UsedAttr[menpaiID].image);
	end
end

function ActionSkill_ShowGemScore()
	local nGemScore = DataPool:GetXiuLianBaoShi()
	local nGemScoreNextLevel = 0
	local nGemScoreLevel = 0
	local nGemEffect = "0"
	local nGemEffectNextLevel = "0"
	if nGemScore < 960 then
		nGemScoreLevel = 0
		nGemScoreNextLevel = 960
		nGemEffect = "0"
		nGemEffectNextLevel = "2"
	elseif nGemScore < 1280 then
		nGemScoreLevel = 1
		nGemScoreNextLevel = 1280
		nGemEffect = "2"
		nGemEffectNextLevel = "4"
	elseif nGemScore < 1920 then
		nGemScoreLevel = 2
		nGemScoreNextLevel = 1920
		nGemEffect = "4"
		nGemEffectNextLevel = "7"
	elseif nGemScore < 3200 then
		nGemScoreLevel = 3
		nGemScoreNextLevel = 3200
		nGemEffect = "7"
		nGemEffectNextLevel = "10"
	else
		nGemScoreLevel = 4
		nGemScoreNextLevel = 5120
		nGemEffect = "10"
		nGemEffectNextLevel = "10"
	end
	ActionSkill_shuzhi02:SetText("#cfff263"..tostring(nGemScore).."/"..tostring(nGemScoreNextLevel))
	ActionSkill_shuzhi01:SetText("#cfff263"..tostring(nGemScoreLevel))
	nGemEffectStr = ScriptGlobal_Format("#{BSZJPF_130311_10}",nGemEffect,nGemEffect)
	ActionSkill_EffectNotice:SetText(nGemEffectStr)
	
	ActionSkill_shuzhi02:SetToolTip("#{BSZJPF_130311_11}");
	if nGemScoreLevel < 3 then
		local strTemp = ScriptGlobal_Format("#{BSZJPF_130311_12}",tostring(nGemScoreNextLevel - nGemScore))
		ActionSkill_GemXiulianLevel:SetToolTip(strTemp)
		ActionSkill_shuzhi01:SetToolTip(strTemp)
		strTemp = ScriptGlobal_Format("#{BSZJPF_130311_14}",nGemEffectNextLevel,nGemEffectNextLevel)
		ActionSkill_EffectNotice:SetToolTip(strTemp)
	else
		ActionSkill_GemXiulianLevel:SetToolTip("#{BSZJPF_130311_13}")
		ActionSkill_shuzhi01:SetToolTip("#{BSZJPF_130311_13}")
		local strTemp = ScriptGlobal_Format("#{BSZJPF_130311_15}",nGemEffect,nGemEffect)
		ActionSkill_EffectNotice:SetToolTip(strTemp)
	end
end

function ActionSkill_Open()
	--ActionSkill_UpdateMenPaiText();
	this:Show();
end
function ActionSkill_Close()
	this:Hide();
end

--================================================
-- ª÷∏¥ΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
--================================================
function ActionSkill_Frame_On_ResetPos()

	ActionSkill_Frame : SetProperty("UnifiedXPosition", g_ActionSkill_Frame_UnifiedXPosition);
	ActionSkill_Frame : SetProperty("UnifiedYPosition", g_ActionSkill_Frame_UnifiedYPosition);

end

function ActionSkill_FreshManGuide(nType, nTextID, nPosID)
    if nType ~= 1 and      --1 is reset and open
        nType ~= 2 then    --2 is modify
        return
    end
	
	local fX = 0
	local fY = 0
	fX, fY = this:GetChildOffset("ActionSkill_Xinfa_BK")
	local fH = tonumber(ActionSkill_Xinfa_BK:GetProperty("AbsoluteHeight"))
	local fW = tonumber(ActionSkill_Xinfa_BK:GetProperty("AbsoluteWidth"))
	local PosX = tonumber(ActionSkill_Frame:GetProperty("AbsoluteXPosition"))
	local PosY = tonumber(ActionSkill_Frame:GetProperty("AbsoluteYPosition"))		
	
	if 1 == nPosID then	
		fX = math.floor(tonumber(fX + PosX + fW / 2  ))
        fY = math.floor(tonumber(fY + PosY + fH ))
		--fY = fY+178
		OpenFreshManGuideNew(nType, fX, fY, fW, fH, 25, 0, "ActionSkill")
	elseif 2 == nPosID then
		fX = math.floor(tonumber(fX + PosX + fW / 2 -45))
        fY = math.floor(tonumber(fY + PosY + fH +45))
		if(SystemSetup:IsClassic() == 0) then  --???????????????
			fY = fY+ 10
		end
		OpenFreshManGuideNew(nType, fX, fY, fW, fH, 26, 0, "ActionSkill")	
	end
	
	g_CurGuide = nPosID
end

function ActionSkill_OnMoved()
	if "ActionSkill" == GetFreshManGuideOwner() then --????show????ui?????,?????
		ActionSkill_FreshManGuide(2,-1,g_CurGuide)
	end
end

function ActionSkill_OnHidden()
    if "ActionSkill" == GetFreshManGuideOwner() then
		PushEvent("CLOSE_NEWNPCCHAT")
        CloseFreshManGuide()      --???ui?????,?????
    end
end
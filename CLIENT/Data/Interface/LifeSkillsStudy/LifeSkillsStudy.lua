local g_nAbilityID = -1;

local MAX_OBJ_DISTANCE = 3.0;
local g_Object = -1;

--===============================================
-- OnLoad()
--===============================================
function LifeSkillsStudy_PreLoad()

	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("TOGLE_ABILITY_STUDY");
	this:RegisterEvent("UNIT_MONEY");
	this:RegisterEvent("MONEYJZ_CHANGE");
	this:RegisterEvent("UNIT_EXP");
	this:RegisterEvent("UNIT_LEVEL");
	this:RegisterEvent("OBJECT_CARED_EVENT");

end

function LifeSkillsStudy_OnLoad()
	
end										

--===============================================
-- LifeSkillsStudy_OnEvent
--===============================================
function LifeSkillsStudy_OnEvent(event)
	if(event == "TOGLE_ABILITY_STUDY") then
		this:Show();
		
		--thiªt trí quan tâm NPC
		objCared = LifeAbility:GetNpcId();
		this:CareObject(objCared, 1, "AbilityStudy");
	
		LifeSkillsStudy_UpdateFrame();
		LifeSkillsStudy_UpLevel:Enable();
		
	elseif( event == "UI_COMMAND" and tonumber(arg0) == 713587 ) then
		if g_nAbilityID ~= -1 then
			local nLevel = Player:GetAbilityInfo(g_nAbilityID, "level");
			local nMaxLevel = Player:GetAbilityInfo(g_nAbilityID, "maxlevel");
			LifeSkillsStudy_SkillLevel:SetText("C¤p: ".. tostring(nLevel).."/"..tostring(nMaxLevel));
		end
				
	elseif(event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			this:Hide();
			Bank:Close();

			--hüy bö quan tâm
			this:CareObject(objCared, 0, "AbilityStudy");
		end
		
	elseif(event == "UNIT_MONEY" and this:IsVisible()) then
		local nMoneyNow = Player:GetData("MONEY");
		LifeSkillsStudy_Currently_Money:SetProperty("MoneyNumber", tostring(nMoneyNow));
		
	elseif(event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		
		LifeSkillsStudy_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		
	elseif(event == "UNIT_LEVEL" and this:IsVisible()) then 
		
		
	elseif(event == "UNIT_EXP" and this:IsVisible()) then
		local nExpNow = Player:GetData("EXP");
		LifeSkillsStudy_CurrentlyExp_Character_Text:SetText("EXP có: " .. tostring(nExpNow));
		
	end
	
end

--===============================================
-- LifeSkillsStudy_UpdateFrame
--===============================================
function LifeSkillsStudy_UpdateFrame()

	--kÛ nång ID
	g_nAbilityID = AbilityTeacher:GetAbilityID();
	
	
	--trß¾c m£t ti«n tài
	local nMoneyNow = Player:GetData("MONEY");
	LifeSkillsStudy_Currently_Money:SetProperty("MoneyNumber", tostring(nMoneyNow));
	
	--trß¾c m£t giao tØ
	LifeSkillsStudy_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));

	--c¥n ti«n tài
	nMoneyNow,nGold,nSilverCoin,nCopperCoin = AbilityTeacher:GetNeedMoney();
	LifeSkillsStudy_Demand_Money:SetProperty("MoneyNumber", tostring(nMoneyNow));

	--trß¾c m£t kinh nghi®m
	local nExpNow = Player:GetData("EXP");
	LifeSkillsStudy_CurrentlyExp_Character_Text:SetText("EXP có: " .. tostring(nExpNow));
	
	--c¥n kinh nghi®m
	local nNeedExp = AbilityTeacher:GetNeedExp();
	LifeSkillsStudy_DemandExp_Character_Text:SetText("EXP c¥n: " .. tostring(nNeedExp));

	ActionSkillsStudy_UpdateAbility(g_nAbilityID);
end


--===============================================
-- ð±i m¾i cuµc s¯ng kÛ nång
--===============================================
function ActionSkillsStudy_UpdateAbility(nAbilityID)

	local nAbilityNum = GetActionNum("life");
	
	for i=0, nAbilityNum do
	
		local theAction = EnumAction(i, "life");
		if theAction:GetDefineID() == nAbilityID then
		
			if theAction:GetID() == 0 then
				LifeSkillsStudy_Icon:SetActionItem(-1);
			else
				LifeSkillsStudy_Icon:SetActionItem(theAction:GetID());
				
				-- cuµc s¯ng kÛ nång tên
				local szName = theAction:GetName();
				-- cuµc s¯ng kÛ nång c¤p b§c
				local nLevel = Player:GetAbilityInfo(nAbilityID, "level");
				-- cuµc s¯ng kÛ nång l¾n nh¤t c¤p b§c
				local nMaxLevel = Player:GetAbilityInfo(nAbilityID, "maxlevel");
				-- cuµc s¯ng kÛ nång thu¥n thøc ðµ
				local nSkillExp = Player:GetAbilityInfo(nAbilityID, "skillexp");
				-- cuµc s¯ng kÛ nång giäi thích
				local szExplain = Player:GetAbilityInfo(nAbilityID, "explain");			
				
				local nNeedLevel    = AbilityTeacher:GetNeedLevel();
				-- local nLevel        = Player:GetData("LEVEL");
				
				local nNeedSkillExp = AbilityTeacher:GetNeedSkillExp();
				
				LifeSkillsStudy_SkillName:SetText(szName);
				LifeSkillsStudy_SkillLevel:SetText("C¤p: ".. tostring(nLevel).."/"..tostring(nMaxLevel));
				LifeSkillsStudy_skilledDegree:SetText("Thành thÕo: "..tostring(nSkillExp) .. "/" .. tostring(nNeedSkillExp) );
				LifeSkillsStudy_PlayerLevel:SetText("C¤p: " .. tostring(nNeedLevel));
				
				LifeSkillsStudy_Explain_Desc:SetText("  "..szExplain);
			end
		end
	end

end

function LifeSkillsStudy_UpLevel_Click()


	-- nh§n ðßþc phøc vø khí k¸ch bän g¯c mµt ít s¯ li®u, sau ðó lÕi ði thuyên chuy¬n phøc vø khí này ðó s¯ li®u
	local ScriptId = AbilityTeacher:GetServerData("scriptid");
	local NpcId    = AbilityTeacher:GetServerData("npcid");

	Player:AskLeanAbility(g_nAbilityID, NpcId);
	
	--không liên quan bª cØa s±, con s¨ cØa s± H÷c cái nút Disable
	LifeSkillsStudy_UpLevel:Disable();
	--this:Hide()
		
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnDefaultEvent");
		Set_XSCRIPT_ScriptID(ScriptId);
		Set_XSCRIPT_Parameter(0,NpcId);
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
	
	--this:CareObject(objCared, 0, "AbilityStudy");

end 


function LifeSkillsStudy_Close()
	this:Hide()
	this:CareObject(objCared, 0, "AbilityStudy");

	
end
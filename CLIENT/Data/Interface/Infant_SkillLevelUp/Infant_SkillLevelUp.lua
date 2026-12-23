local g_targetId=-1
local g_CurSelInfantIndex= 0
local g_MaxInfantCount = 0;
local g_TotalSex = 2;
local NEEDMONEY = 50000
local g_CurSelSkill = -1;

local Infant_Skill_Icon = {};
local Infant_Skill_CheckBtn = {};
local Infant_Skill_Name_Text = {};
local Infant_Skill_Value_Text = {};
local g_InfantData = {}
local g_Infant_SkillLevelUp_YuanBaoPay = 1
local g_Infant_SKDATE = {} --"set:FightSkillInfant image:"
g_Infant_SKDATE [1] = { " set:FightSkillInfant image:FightSkillInfant_1 " , " #cfff263Kháng Bång  " }
g_Infant_SKDATE [2] = { " set:FightSkillInfant image:FightSkillInfant_3 " , " #cfff263Kháng Höa  " }
g_Infant_SKDATE [3] = { " set:FightSkillInfant image:FightSkillInfant_5 " , " #cfff263Kháng Huy«n  " }
g_Infant_SKDATE [4] = { " set:FightSkillInfant image:FightSkillInfant_7 " , " #cfff263Kháng Ðµc  " }
g_Infant_SKDATE [5] = { " set:FightSkillInfant image:FightSkillInfant_2 " , " #cfff263giäm Kháng Bång  " }
g_Infant_SKDATE [6] = { " set:FightSkillInfant image:FightSkillInfant_4 " , " #cfff263giäm Kháng Höa  " }
g_Infant_SKDATE [7] = { " set:FightSkillInfant image:FightSkillInfant_6 " , " #cfff263giäm Kháng Huy«n  " }
g_Infant_SKDATE [8] = { " set:FightSkillInfant image:FightSkillInfant_8 " , " #cfff263giäm Kháng Ðµc  " }

local g_Infant_Head_Image = {
		"set:InfantHeader image:InfantHeader_2",		--??? ?
		"set:InfantHeader image:InfantHeader_1",		--??? ?
		"set:InfantHeader image:InfantHeader_4",		--??? ?
		"set:InfantHeader image:InfantHeader_3",		--??? ?
		"set:InfantHeader image:InfantHeader_6",		--??? ?
		"set:InfantHeader image:InfantHeader_5",		--??? ?
		"set:InfantHeader image:InfantHeader_8",		--??? ?
		"set:InfantHeader image:InfantHeader_7",		--??? ?
};

function Infant_SkillLevelUp_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("TOGGLE_UPDATE_INFANT");
	this : RegisterEvent("UNIT_MONEY");
	this : RegisterEvent("MONEYJZ_CHANGE")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
end

function Infant_SkillLevelUp_OnLoad()
	Infant_Skill_Icon[1] = Infant_SkillLevelUp_Skill_1_Image
	Infant_Skill_Icon[2] = Infant_SkillLevelUp_Skill_2_Image
	Infant_Skill_Icon[3] = Infant_SkillLevelUp_Skill_3_Image
	Infant_Skill_Icon[4] = Infant_SkillLevelUp_Skill_4_Image

	Infant_Skill_CheckBtn[1] = Infant_SkillLevelUp_Skill_1_ButtonCheck
	Infant_Skill_CheckBtn[2] = Infant_SkillLevelUp_Skill_2_ButtonCheck
	Infant_Skill_CheckBtn[3] = Infant_SkillLevelUp_Skill_3_ButtonCheck
	Infant_Skill_CheckBtn[4] = Infant_SkillLevelUp_Skill_4_ButtonCheck

	Infant_Skill_Name_Text[1] = Infant_SkillLevelUp_SkillNameText1
	Infant_Skill_Name_Text[2] = Infant_SkillLevelUp_SkillNameText2
	Infant_Skill_Name_Text[3] = Infant_SkillLevelUp_SkillNameText3
	Infant_Skill_Name_Text[4] = Infant_SkillLevelUp_SkillNameText4

	Infant_Skill_Value_Text[1] = Infant_SkillLevelUp_SkillNumText1
	Infant_Skill_Value_Text[2] = Infant_SkillLevelUp_SkillNumText2
	Infant_Skill_Value_Text[3] = Infant_SkillLevelUp_SkillNumText3
	Infant_Skill_Value_Text[4] = Infant_SkillLevelUp_SkillNumText4
	
	g_Infant_SkillLevelUp_YuanBaoPay = 1;
	Infant_SkillLevelUp_YuanBaoPay:SetCheck(g_Infant_SkillLevelUp_YuanBaoPay)
	Infant_SkillLevelUp_YuanBaoPay:Hide()
	Infant_SkillLevelUp_YuanBaoPay_TXT:Hide()
end

function Infant_SkillLevelUp_OnEvent( event )
	if ( event=="UI_COMMAND" and tonumber(arg0) == 89062 ) then
		local xx = Get_XParam_INT(0);
		local nData = Get_XParam_STR(0)
		g_InfantData = Split(nData,",")	
		g_targetId = DataPool : GetNPCIDByServerID(xx);
		if g_targetId == -1 then
			return
		end
		g_CurSelSkill = -1
		for i = 1,4 do
			Infant_Skill_CheckBtn[i]:SetCheck(0)
		end
		Infant_SkillLevelUp_UpdateInfo();
		Infant_SkillLevelUp_BeginCareObject()

		if g_Infant_SkillLevelUp_YuanBaoPay == 1 or g_Infant_SkillLevelUp_YuanBaoPay == 0 then
			Infant_SkillLevelUp_YuanBaoPay:SetCheck(g_Infant_SkillLevelUp_YuanBaoPay)
		end					
		this:Show()
		return
	elseif ( event=="UI_COMMAND" and tonumber(arg0) == 100089062 ) then
		Infant_SkillLevelUp_UpdateInfo();
	elseif event == "HIDE_ON_SCENE_TRANSED"  then
		Infant_SkillRest_Close()
	elseif (event == "UNIT_MONEY") then
		Infant_SkillLevelUp_Demand_Jiaozi:SetProperty("MoneyNumber", NEEDMONEY)
		Infant_SkillLevelUp_Currently_Money:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));

	elseif (event == "MONEYJZ_CHANGE") then
		Infant_SkillLevelUp_Demand_Jiaozi:SetProperty("MoneyNumber", NEEDMONEY)
		Infant_SkillLevelUp_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	end
end

function Infant_SkillLevelUp_UpdateInfo()
	Infant_SkillLevelUp_Demand_Jiaozi:SetProperty("MoneyNumber", NEEDMONEY)
	--- 4 cái kÛ nång, giai ðoÕn, tên, tính   g_InfantData
	local szName = g_InfantData[6]
	Infant_SkillLevelUp_BabyName_Text:SetText(szName);
	local nStage = tonumber(g_InfantData[5])
	local nSex = tonumber(g_InfantData[7])
	local nSkillIDEx = {}
	local nSkillLevelEx = {}
	for i = 1,4 do
	   nSkillIDEx[i] = string.sub(g_InfantData[i],1,1)
	   nSkillLevelEx[i] = tonumber(string.sub(g_InfantData[i],2,3))
	end
	--kÛ nång
	local nSkillCount = 4
	for i = 1, nSkillCount do
		local nSkillID, nSkillLevel, nSkillEffect, nSkillUpRate, szSkillName, szIcon = DataPool:GetInfantSkillInfo(i)
			if szIcon ~= nil then
				Infant_Skill_Icon[i]:SetProperty("Image", szIcon)
				Infant_Skill_Name_Text[i]:SetText(szSkillName.."("..nSkillLevel.."#{WH_090729_12}"..")")
				Infant_Skill_Value_Text[i]:SetText("+"..nSkillEffect)
			end
	end
	-- hình cái ð¥u
	if nSex == 1 then
	   Infant_SkillLevelUp_BabyFace_Image:SetProperty("Image", g_Infant_Head_Image[nStage*2])
	else
	   Infant_SkillLevelUp_BabyFace_Image:SetProperty("Image", g_Infant_Head_Image[(nStage*2)-1])
    end
	if g_CurSelSkill < 0 or g_CurSelSkill >= 4 then
		Infant_SkillLevelUp_SkillLevelupLaceText:SetText("#{ZNJCS_130825_85}");
	else
		local nSkillID, nSkillLevel, nSkillEffect, nSkillUpRate, szSkillName, szIcon = DataPool:GetInfantSkillInfo(i)
		if nSkillLevel >= 9 then
			Infant_SkillLevelUp_SkillLevelupLaceText:SetText("Ðã tång lên t¾i cao nh¤t c¤p");
			--thanh Không tiêu phí
			Infant_SkillLevelUp_Demand_Jiaozi:SetProperty("MoneyNumber", 0)
		else
			Infant_SkillLevelUp_SkillLevelupLaceText:SetText("#{ZNJCS_130825_85}"..":"..nSkillUpRate.."%");
			Infant_SkillLevelUp_Demand_Jiaozi:SetProperty("MoneyNumber", NEEDMONEY)
		end
	end
end

function Infant_SkillLevelUp_UpLevel_Clicked()
	if g_CurSelSkill < 1 or g_CurSelSkill > 4 then
		PushDebugMessage("#{ZNJCS_130825_86}")
		return;
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("InfantSystem");
		Set_XSCRIPT_ScriptID(229027);
		Set_XSCRIPT_Parameter(0,7);
		Set_XSCRIPT_Parameter(1,g_CurSelSkill);
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();
end

function Infant_SkillLevelUp_CheckSkill_BtnDown( index )
	for i = 1,4 do
		Infant_Skill_CheckBtn[i]:SetCheck(0)
	end
	g_CurSelSkill = index
	local skill = {g_InfantData[1],g_InfantData[2],g_InfantData[3],g_InfantData[4]}
	   local nSkillID = string.sub(skill[index],1,1)
	   local nSkillLevel = tonumber(string.sub(skill[index],2,3))	
	   PushDebugMessage(""..nSkillLevel)
	if nSkillLevel >= 9 then
		Infant_SkillLevelUp_SkillLevelupLaceText:SetText("Ðã tång lên t¾i cao nh¤t c¤p");
		--thanh Không tiêu phí
		Infant_SkillLevelUp_Demand_Jiaozi:SetProperty("MoneyNumber", 0)
	else
	    local nSkillUpRate = {50,30,20,15,10,7,5,3,1}
		Infant_SkillLevelUp_SkillLevelupLaceText:SetText("#{ZNJCS_130825_85}"..":"..nSkillUpRate[nSkillLevel].."%");
		Infant_SkillLevelUp_Demand_Jiaozi:SetProperty("MoneyNumber", NEEDMONEY)
	end
end

function Infant_SkillLevelUp_Set_MouseLeave()
	PushEvent("UI_COMMAND",100002021)
end

function Infant_SkillLevelUp_MouseEnter( index )
	    -- local skill = {g_InfantData[1],g_InfantData[2],g_InfantData[3],g_InfantData[4]}
        -- local CurSelSkill = 0
		-- local SetX = Infant_Skill_Icon[index]:GetProperty("AbsoluteXPosition") + Infant_SkillLevelUp_Skill_1:GetProperty("AbsoluteXPosition") + Infant_SkillLevelUp_Back:GetProperty("AbsoluteXPosition") + Infant_SkillLevelUp_Frame:GetProperty("AbsoluteXPosition") + Infant_SkillLevelUp_Frame_Client:GetProperty("AbsoluteXPosition");
		-- local SetY = Infant_Skill_Icon[index]:GetProperty("AbsoluteYPosition") + Infant_SkillLevelUp_Skill_1:GetProperty("AbsoluteYPosition") + Infant_SkillLevelUp_Back:GetProperty("AbsoluteYPosition") + Infant_SkillLevelUp_Frame:GetProperty("AbsoluteYPosition") + Infant_SkillLevelUp_Frame_Client:GetProperty("AbsoluteYPosition");
		-- local SetWidth = Infant_Skill_Icon[index]:GetProperty("AbsoluteWidth")
		-- local SetHeight = Infant_Skill_Icon[index]:GetProperty("AbsoluteHeight")
		-- PushEvent("UI_COMMAND",100002020,SetX,SetY,SetWidth,SetHeight,skill[index])	
end
--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function Infant_SkillLevelUp_BeginCareObject()
	this:CareObject(g_targetId, 1, "Infant_SkillLevelUp")
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function Infant_SkillLevelUp_StopCareObject()
	this:CareObject(g_targetId, 0, "Infant_SkillLevelUp")
end

--hüy bö ho£c là ðóng cØa m£t biên
function Infant_SkillRest_Close()
	Infant_SkillLevelUp_StopCareObject()
	g_Infant_SkillLevelUp_YuanBaoPay = Infant_SkillLevelUp_YuanBaoPay:GetCheck();
	this:Hide()
end
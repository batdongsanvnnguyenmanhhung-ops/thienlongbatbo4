--kim lan tr§n pháp
--2019-8-28 09: 31: 47  Tiêu Dao TØ
local g_SKillAction = {}
local g_ZhenfaSkill_Skill = {}
local g_ZhenfaSkill_Skill_Show = {}
local g_ZhenfaActionID = {}
local g_ZhenfaName = {}
local g_ZhenfaCurSel = 1
local g_ZhenfaSkillStr = {}

local g_ZhenfaSkill_Frame_UnifiedXPosition = nil
local g_ZhenfaSkill_Frame_UnifiedYPosition = nil
function ZhenfaSkill_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("UPDATE_BROTHERSHIP");
	this:RegisterEvent("SKILL_UPDATE")
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	
	this:RegisterEvent("CLOSE_SKILL_BOOK")

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end


function ZhenfaSkill_OnLoad()
	g_SKillAction[1] = ZhenfaSkill_Zhen1
	g_SKillAction[2] = ZhenfaSkill_Zhen2
	g_SKillAction[3] = ZhenfaSkill_Zhen3
	g_SKillAction[4] = ZhenfaSkill_Zhen4
	
	g_ZhenfaSkill_Skill[1] = 3229
	g_ZhenfaSkill_Skill[2] = 3250
	g_ZhenfaSkill_Skill[3] = 3251
	g_ZhenfaSkill_Skill[4] = 3252
	
	g_ZhenfaSkill_Skill_Show[1] = 49000019
	g_ZhenfaSkill_Skill_Show[2] = 49000020
	g_ZhenfaSkill_Skill_Show[3] = 49000021
	g_ZhenfaSkill_Skill_Show[4] = 49000022
	
	g_ZhenfaName[1] = "#{JBGXW_150526_138}"
	g_ZhenfaName[2] = "#{JBGXW_150526_139}"
	g_ZhenfaName[3] = "#{JBGXW_150526_140}"
	g_ZhenfaName[4] = "#{JBGXW_150526_141}"
	
	g_ZhenfaSkillStr[1] = "#{JBGXW_150526_134}"
	g_ZhenfaSkillStr[2] = "#{JBGXW_150526_135}"
	g_ZhenfaSkillStr[3] = "#{JBGXW_150526_136}"
	g_ZhenfaSkillStr[4] = "#{JBGXW_150526_137}"
	
	
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_ZhenfaSkill_Frame_UnifiedXPosition	= ZhenfaSkill_Frame : GetProperty("UnifiedXPosition");
	g_ZhenfaSkill_Frame_UnifiedYPosition	= ZhenfaSkill_Frame : GetProperty("UnifiedYPosition");
	
end


function ZhenfaSkill_OnEvent(event)
	if event == "UI_COMMAND" and arg0 == "1000000097" then
		local selfUnionPos = Variable:GetVariable("SkillUnionPos");
		if(selfUnionPos ~= nil) then
			ZhenfaSkill_Frame:SetProperty("UnifiedPosition", selfUnionPos);
		end
		ZhenfaSkill_UpdataSkill()
		ZhenfaSkill_SetData()
		this:Show()
	elseif (event == "ADJEST_UI_POS")  then
		ZhenfaSkill_Frame_OnResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ZhenfaSkill_Frame_OnResetPos()
	elseif (event == "UPDATE_BROTHERSHIP" and this:IsVisible() ) then
		ZhenfaSkill_Updataqingyi()
	elseif (event == "SKILL_UPDATE" and this:IsVisible()) then
		ZhenfaSkill_UpdataSkill()
	elseif (event == "CLOSE_SKILL_BOOK") then
		ZhenfaSkill_OnClose()
	elseif event == "UI_COMMAND" and arg0 == "1000000100" then
		ZhenfaSkill_UpdataSkill()
		ZhenfaSkill_SetData()
	end
end

function ZhenfaSkill_Frame_OnResetPos()
	ZhenfaSkill_Frame : SetProperty("UnifiedXPosition", g_ZhenfaSkill_Frame_UnifiedXPosition);
	ZhenfaSkill_Frame : SetProperty("UnifiedYPosition", g_ZhenfaSkill_Frame_UnifiedYPosition);

end

function ZhenfaSkill_OnClose()
	Variable:SetVariable("SkillUnionPos", ZhenfaSkill_Frame:GetProperty("UnifiedPosition"), 1);
	this:Hide()
end

function ZhenfaSkill_OnHidden()

end

function ZhenfaSkill_Updataqingyi()
	local bsNum = DataPool:GetPlayerMission_DataRound(326)
	ZhenfaSkill_QingyiNum_All:SetText("#{JBGXW_150526_10}"..bsNum)
	ZhenfaSkill_QingyiNum_Have:SetText("#{JBGXW_150526_12}0/1500")
end
function ZhenfaSkill_SetData()

	ZhenfaSkill_Updataqingyi()
	ZhenfaSkill_SetSelectSkillInfo(1)
end


function ZhenfaSkill_Update_Cliecked(nIndex)
	ZhenfaSkill_SetSelectSkillInfo(nIndex)
end
function ZhenfaSkill_SetSelectSkillInfo(Index)

	for i=1,4 do
		g_SKillAction[i]:SetPushed(0)
	end
	local zhenfainfo = {0,0,0,0}
	local zhenfainfo_index = {321,322,323,324}
	for i = 1,4 do
		zhenfainfo[i] = DataPool:GetPlayerMission_DataRound(zhenfainfo_index[i])
	end
	g_SKillAction[Index]:SetPushed(1);
	ZhenfaSkill_ZhenfaTarget:SetActionItem(g_ZhenfaActionID[Index])
	ZhenfaSkill_Info_Name:SetText(g_ZhenfaName[Index])
	ZhenfaSkill_Info_Level:SetText(ZhenfaSkill_DecoZhenFaDesc(zhenfainfo[Index]))
	ZhenfaSkill_Explain:SetText(Lua_GetZhenFaDecStr(Index))
end

function ZhenfaSkill_DecoZhenFaDesc(info)
	advance  = math.floor(tonumber(info)/1000)
	level	 = math.mod(tonumber(info),1000)
	if level == 100 then
		return "#{JBGXW_150526_145}"
	else
		return advance.."Giai"..(level-advance*10).." c¤p"
	end
end

function ZhenfaSkill_UpdataSkill()

	local zhenfainfo = {0,0,0,0}
	local zhenfainfo_index = {321,322,323,324}
	for i = 1,4 do
		zhenfainfo[i] = DataPool:GetPlayerMission_DataRound(zhenfainfo_index[i])
	end
	for i = 1, 4 do
		local thetempAction = DataPool:CreateActionItemForShow(g_ZhenfaSkill_Skill_Show[i],1)
		if thetempAction ~= nil then
			g_SKillAction[i]:SetActionItem(thetempAction : GetID())
			g_ZhenfaActionID[i] = thetempAction : GetID()
			g_SKillAction[i]:SetProperty("Disabled", "True");
		end		
	end
	local nSumSkill = GetActionNum("skill");
	for i = 1, nSumSkill do
		local thetempAction = EnumAction(i, "skill");
		local temp = thetempAction:GetID();
		local nCommonId = LifeAbility : GetLifeAbility_Number(temp);
		if nCommonId ~=nil and nCommonId > 0 then
			for i = 1, 4 do
				if g_ZhenfaSkill_Skill[i] == nCommonId then
					g_SKillAction[i] : SetActionItem(thetempAction : GetID())
					g_ZhenfaActionID[i] = thetempAction : GetID()
					g_SKillAction[i]:SetProperty("Disabled", "False");
				end
			end			
		end
	end
end

function ZhenfaSkill_DecoZhenFaInfo(info)
	advance = math.floor(info/1000)
	level = math.mod(info,1000)
	return level, advance
end


function ZhenfaSkill_OnMoved()

end

function Zhenfa_Common_Page_Switch()
	OpenCommonSkillPage();
	ZhenfaSkill_OnClose();
	ZhenfaSkill_CommonlySkill : SetCheck(0);
	ZhenfaSkill_LifeSkill : SetCheck(0);
	ZhenfaSkill_ActionSkill : SetCheck(0);
	ZhenfaSkill_ZhenfaSkill : SetCheck(1)
end

function Zhenfa_Life_Page_Switch()
	OpenLifePage();
	ZhenfaSkill_OnClose();
	ZhenfaSkill_CommonlySkill : SetCheck(0);
	ZhenfaSkill_LifeSkill : SetCheck(0);
	ZhenfaSkill_ActionSkill : SetCheck(0);
	ZhenfaSkill_ZhenfaSkill : SetCheck(1)
end

function Zhenfa_Action_Page_Switch()
	local menpai = Player:GetData("MEMPAI");
	if(menpai == 9) then 
		ZhenfaSkill_CommonlySkill : SetCheck(0);
		ZhenfaSkill_LifeSkill : SetCheck(0);
		ZhenfaSkill_ActionSkill : SetCheck(0);
		ZhenfaSkill_ZhenfaSkill : SetCheck(1)
		PushDebugMessage("Chßa gia nh§p môn phái.");
		return; 
	end;
	OpenSkillBook();
	ZhenfaSkill_OnClose();
	ZhenfaSkill_CommonlySkill : SetCheck(0);
	ZhenfaSkill_LifeSkill : SetCheck(0);
	ZhenfaSkill_ActionSkill : SetCheck(0);
	ZhenfaSkill_ZhenfaSkill : SetCheck(1)
end
function Common_Action_NG_Switch()
	 ToggleTalentPage()
	this:Hide()
   
end
function ZhenfaSkill_AutoAttack_Page_Switch()
	local myLevel = Player:GetData("LEVEL")
	local nMenpai = Player:GetData("MEMPAI")
	if myLevel >= 10 and nMenpai ~= 9 then
		PushEvent("TRIGGER_ZIDONGZHANDOU","config")
		CommonSkill_OnClose()
	elseif myLevel < 10 then
		PushDebugMessage("#{ZDZD_200724_62}")
	else
		PushDebugMessage("#{ZDZD_200724_63}")
	end
	this:Hide()
end

function ZhenfaSkill_Use_Clicked()
	ZhenfaSkill_ZhenfaTarget:DoAction()
end

function ZhenfaSkill_Button_Clicked()
	PushEvent("UI_COMMAND",20150608)
end
function OpenZhenfaFream()
	PushEvent("UI_COMMAND",1000000097)
end
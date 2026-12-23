--võ ý kinh nghi®m tìm v« m£t biên

local g_Martial_ZhaoHui_Frame_UnifiedXPosition
local g_Martial_ZhaoHui_Frame_UnifiedYPosition
local g_Martial_ZhaoHui_CurPage = 0
local g_Martial_ZhaoHui_MaxMartialLevel = 150
local g_Martial_LastDayMonster = 0



local g_Martial_ZhaoHui_ScriptId = 507010

local g_Martial_ZhaoHui_ExpTable = 
{
	[1] = {[1] = 1450,[2] = 2900},
	[2] = {[1] = 1500,[2] = 3000},
	[3] = {[1] = 1550,[2] = 3100},
	[4] = {[1] = 1600,[2] = 3200},
}

local g_Martial_ZhaoHui_MaxMonsterNum = 3000
local g_Martial_ZhaoHui_MartialZhaoHuiJiaozi = 600000
local g_Martial_ZhaoHui_YuanBao = 360

local g_Martial_ZhaoHui_MaxLevelExp = 0
local g_Martial_ZhaoHui_ZhaoHuiBeginDay = 20171120
--===============================================
-- OnLoad()
--===============================================
function Martial_ZhaoHui_PreLoad()

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("SHOW_MARTIAL_ZHAOHUI")
	this:RegisterEvent("ADJEST_UI_POS")

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
    this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("MARTIAL_UPDATE")
	this:RegisterEvent("UNIT_MONEY")
	this:RegisterEvent("MONEYJZ_CHANGE")
	this:RegisterEvent("UPDATE_YUANBAO")
	this:RegisterEvent("PLAYER_ENTERING_WORLD")
	this:RegisterEvent("MARTIAL_ZHAOHUI_SUCCESS")
	

end

function Martial_ZhaoHui_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_Martial_ZhaoHui_Frame_UnifiedXPosition	= Martial_ZhaoHui_Frame : GetProperty("UnifiedXPosition");
	g_Martial_ZhaoHui_Frame_UnifiedYPosition	= Martial_ZhaoHui_Frame : GetProperty("UnifiedYPosition");
end


--===============================================
-- OnEvent()
--===============================================
function Martial_ZhaoHui_OnEvent(event)

	if(event == "UI_COMMAND" and tonumber(arg0) == 2019032102) then
		this:Hide()
		g_Martial_ZhaoHui_MaxLevelExp = tonumber(arg1)
		g_Martial_LastDayMonster = tonumber(arg2)
		Maritial_ZhaoHui_Refresh()
	elseif(event == "UNIT_MONEY" or event == "MONEYJZ_CHANGE" or event == "UPDATE_YUANBAO") then
		Maritial_ZhaoHui_RefreshMyMoney()
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		Martial_ZhaoHui_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		Martial_ZhaoHui_Frame_On_ResetPos()
	elseif (event == "PLAYER_ENTERING_WORLD" or event == "MARTIAL_ZHAOHUI_SUCCESS") then
		Martial_ZhaoHui_Frame_OnHiden()
	end
end

--===============================================
-- OnHiden
--===============================================
function Martial_ZhaoHui_Frame_OnHiden()
	this:Hide()
end


--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Martial_ZhaoHui_Frame_On_ResetPos()

	Martial_ZhaoHui_Frame : SetProperty("UnifiedXPosition", g_Martial_ZhaoHui_Frame_UnifiedXPosition);
	Martial_ZhaoHui_Frame : SetProperty("UnifiedYPosition", g_Martial_ZhaoHui_Frame_UnifiedYPosition);

end
function Martial_ZhaoHui_OnMoved()
	return
end

function Martial_ZhaoHui_OnClosed()
	Martial_ZhaoHui_Frame_OnHiden()
end

function Maritial_ZhaoHui_BaseCheck()
	--an toàn th¶i gian nµi không th¬ thao tác
	if(DataPool:GetLeftProtectTime() > 0 ) then
		PushDebugMessage("#{BYFUR_160531_48}")
		return 0
	end

	--hay không hoàn thành võ ý ðµt phá
--	if(MaritialSys:HasFinishWuYiMisson() ~= 1) then
--		PushDebugMessage("#{WYXT_20170803_21}")
--		return 0
--	end
	return 1
end

function Martial_ZhaoHui_ZhaoHuiClick(nType)
	if(Maritial_ZhaoHui_BaseCheck() ~= 1 ) then
		return
	end
	--ki¬m tra hay không ð¥y c¤p
	local lvl = math.mod(DataPool:GetPlayerMission_DataRound(263),10000)
	if(lvl >= g_Martial_ZhaoHui_MaxMartialLevel) then
		PushDebugMessage("#{WYXT_20170907_420}")
		return
	end
	--ki¬m tra hay không có th¬ tìm v«
	local nMonsterNum = g_Martial_LastDayMonster
	if(nMonsterNum <= 0) then
		PushDebugMessage("#{WYXT_20170907_398}")
		return
	end
	local nLevelIndex = Maritial_ZhaoHui_PlayerLevel2Index()
	local RealMonsterNum1 = nMonsterNum
	local RealMonsterNum2 = nMonsterNum
	local nMonsterRealNum = nMonsterNum
	local nCostNum = 0
	local nRewardExp = 0
	local RewardExp1 = g_Martial_ZhaoHui_ExpTable[nLevelIndex][1] * nMonsterNum;
	local RewardExp2 = g_Martial_ZhaoHui_ExpTable[nLevelIndex][2] * nMonsterNum;
	if(lvl + 1 == g_Martial_ZhaoHui_MaxMartialLevel and g_Martial_ZhaoHui_MaxLevelExp > 0) then
		local nCurExp = DataPool:GetPlayerMission_DataRound(264)--MaritialSys:GetMaritiaExp()
		local nMaxNeedExp = g_Martial_ZhaoHui_MaxLevelExp - nCurExp
		if(nMaxNeedExp > 0) then
			if(RewardExp1 > nMaxNeedExp) then
				RealMonsterNum1 =  math.ceil(nMaxNeedExp / g_Martial_ZhaoHui_ExpTable[nLevelIndex][1])
				RewardExp1 = nMaxNeedExp
			end
			if(RewardExp2 > nMaxNeedExp) then
				RealMonsterNum2 =  math.ceil(nMaxNeedExp / g_Martial_ZhaoHui_ExpTable[nLevelIndex][2])
				RewardExp2 = nMaxNeedExp
			end
		end
	end
	--ki¬m tra ti«n tài
	if(1 == nType ) then
		local money = Player:GetData("MONEY")+Player:GetData("MONEY_JZ");
		local nNeedMoney = math.ceil((g_Martial_ZhaoHui_MartialZhaoHuiJiaozi / g_Martial_ZhaoHui_MaxMonsterNum) * RealMonsterNum1)
		if money < nNeedMoney then
			PushDebugMessage(string.format("#HBän thÑ nµi tÑc tìm v« c¥n tiêu hao #{_EXCHG%s}, các hÕ ti«n tài không ðü, không th¬ tiªn hành nµi tÑc tìm v«!",nNeedMoney))
			return
		end
		nCostNum = nNeedMoney
		nMonsterRealNum = RealMonsterNum1
		nRewardExp = RewardExp1
	elseif(2 == nType) then
		local nYuanBao = Player:GetData("YUANBAO");
		local nNeedYuanBao = math.ceil((g_Martial_ZhaoHui_YuanBao / g_Martial_ZhaoHui_MaxMonsterNum) * RealMonsterNum2)
		if(nYuanBao < nNeedYuanBao) then
			PushDebugMessage(string.format("#HBän thÑ nµi tÑc tìm v« c¥n tiêu hao %s nguyên bäo, các hÕ nguyên bäo không ðü, không th¬ tiªn hành nµi tÑc tìm v«!",nNeedYuanBao))
			return
		end
		nCostNum = nNeedYuanBao
		nMonsterRealNum = RealMonsterNum2
		nRewardExp = RewardExp2
	else
		return
	end
	--gia tång l¥n thÑ hai xác nh§n [ð¬ ð£t nh§p phøc vø khí]
	--PushEvent("MARTIAL_ZHAOHUI_COMFIRM",nType,nMonsterRealNum,nCostNum,nRewardExp,nMonsterNum)
		-- Clear_XSCRIPT();
			-- Set_XSCRIPT_Function_Name("XYJCall");
			-- Set_XSCRIPT_ScriptID(990000);
			-- Set_XSCRIPT_Parameter(0, 59)-- võ ý: Nµi tÑc tìm v«
			-- Set_XSCRIPT_Parameter(1,nType)
			-- Set_XSCRIPT_ParamCount(2)
		-- Send_XSCRIPT();
		
		--võ ý: Nµi tÑc tìm v«
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("FindOutNeiXi");
			Set_XSCRIPT_ScriptID(900002);
			Set_XSCRIPT_Parameter(0,nType)
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT();
		this:Hide()
	return
	-- Clear_XSCRIPT()
		-- Set_XSCRIPT_Function_Name( "MartialLastDayMonsterReward" )
		-- Set_XSCRIPT_ScriptID( g_Martial_ZhaoHui_ScriptId )
		-- Set_XSCRIPT_Parameter(0,nType)
		-- Set_XSCRIPT_ParamCount(1)
	-- Send_XSCRIPT()
end

function Maritial_ZhaoHui_RefreshText()
	local nMonsterNum = g_Martial_LastDayMonster--MaritialSys:GetLastDayMonster()
	local nExpalain = string.format("#cfff263    hôm qua còn th×a võ ý giªt quái s±: #G%s#cfff263con. #G#r    ti¬u nêu lên: Chï có th¬ cån cÑ ti«n mµt ngày còn th×a võ ý giªt quái s±, tìm v« nh¤t ð¸nh s¯ lßþng nµi tÑc.",nMonsterNum)
	local nLevelIndex = Maritial_ZhaoHui_PlayerLevel2Index()
	local lvl = math.mod(DataPool:GetPlayerMission_DataRound(263),10000)
	local RealMonsterNum1 = nMonsterNum
	local RealMonsterNum2 = nMonsterNum
	local RewardExp1 = g_Martial_ZhaoHui_ExpTable[nLevelIndex][1] * nMonsterNum;
	local RewardExp2 = g_Martial_ZhaoHui_ExpTable[nLevelIndex][2] * nMonsterNum;
	
	if(lvl + 1 == g_Martial_ZhaoHui_MaxMartialLevel and g_Martial_ZhaoHui_MaxLevelExp > 0) then
		local nCurExp = DataPool:GetPlayerMission_DataRound(264)--MaritialSys:GetMaritiaExp()
		local nMaxNeedExp = g_Martial_ZhaoHui_MaxLevelExp - nCurExp
		if(nMaxNeedExp > 0) then
			if(RewardExp1 > nMaxNeedExp) then
				RealMonsterNum1 =  math.ceil(nMaxNeedExp / g_Martial_ZhaoHui_ExpTable[nLevelIndex][1])
				RewardExp1 = nMaxNeedExp
			end
			if(RewardExp2 > nMaxNeedExp) then
				RealMonsterNum2 =  math.ceil(nMaxNeedExp / g_Martial_ZhaoHui_ExpTable[nLevelIndex][2])
				RewardExp2 = nMaxNeedExp
			end
		end
	end
	
	local RightText = ""
	Martial_ZhaoHuiBasicInfo_Explain:SetText(nExpalain)
	
	--c¥n ti«n tài
	local nNeedMoney = math.ceil((g_Martial_ZhaoHui_MartialZhaoHuiJiaozi / g_Martial_ZhaoHui_MaxMonsterNum) * RealMonsterNum1)
	RightText = RightText..string.format("#cfff263c¥n tiêu phí: #G#{_EXCHG%s}",nNeedMoney)

	--ti«n tài nµi tÑc
	RightText = RightText.."#r"..string.format("#cfff263khä tìm v« nµi tÑc: #G%s",RewardExp1)
	Martial_ZhaoHuiContent2_Right:SetText(RightText)
	local LeftText = ""
	--c¥n nguyên bäo
	local nNeedYuanBao = math.ceil((g_Martial_ZhaoHui_YuanBao / g_Martial_ZhaoHui_MaxMonsterNum) * RealMonsterNum2)
	LeftText = LeftText .. string.format("#cfff263c¥n tiêu phí: #G%s nguyên bäo",nNeedYuanBao)

	--nguyên bäo nµi tÑc
	LeftText = LeftText .."#r".. string.format("#cfff263khä tìm v« nµi tÑc: #G%s",RewardExp2)
	Martial_ZhaoHuiContent2_Left:SetText(LeftText)
end

function Maritial_ZhaoHui_RefreshMyMoney()
	--giao tØ
	local nJiaozi = tostring(Player:GetData("MONEY_JZ"))
	Martial_ZhaoHui_SelfJiaozi:SetProperty("MoneyNumber",""..nJiaozi)
	--Kim T®
	local nGold = tostring(Player:GetData("MONEY"))
	Martial_ZhaoHui_SelfMoney:SetProperty("MoneyNumber",""..nGold)
	--nguyên bäo
	Martial_ZhaoHui_SelfYuanbao:SetText(tostring(Player:GetData("YUANBAO")))
end

function Maritial_ZhaoHui_Refresh()
	Maritial_ZhaoHui_RefreshText()
	Maritial_ZhaoHui_RefreshMyMoney()
	this:Show()
end

function Maritial_ZhaoHui_PlayerLevel2Index()
	local nLevel = Player:GetData("LEVEL")
	if(nLevel >= 85 and nLevel < 90) then
		return 1;
	elseif (nLevel >= 90 and nLevel < 100) then
		return 2;
	elseif (nLevel >= 100 and nLevel < 110) then
		return 3;
	elseif (nLevel >= 110 and nLevel < 120) then
		return 4;
	else
		return 1;
	end
end
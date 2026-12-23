--ÊÔ½£ÌìÏÂÕ½¶·
local m_Frame_UnifiedXPosition
local m_Frame_UnifiedYPosition
local m_MenPaiNameList =
{
	[0]  ={Name="#{SCGZ_180816_30}" , Color="#cff6600", }, --ÉÙÁÖ
	[1]  ={Name="#{SCGZ_180816_36}" , Color="#cffcc00", }, --Ã÷½Ì
	[2]  ={Name="#{SCGZ_180816_37}" , Color="#c00ff00", }, --Ø¤°ï
	[3]  ={Name="#{SCGZ_180816_31}" , Color="#c0000ff", }, --Îäµ±
	[4]  ={Name="#{SCGZ_180816_33}" , Color="#cff99cc", }, --¶ëáÒ
	[5]  ={Name="#{SCGZ_180816_32}" , Color="#c007700", }, --ÐÇËÞ
	[6]  ={Name="#{SCGZ_180816_41}" , Color="#cffff00", }, --ÌìÁú
	[7]  ={Name="#{SCGZ_180816_35}" , Color="#cffffff", }, --ÌìÉ½
	[8]  ={Name="#{SCGZ_180816_34}" , Color="#c7700ff", }, --åÐÒ£
	[9]  ={Name="Tñ do"     , Color="#c999999", },	
	[10] ={Name="#{SCGZ_180816_40}", Color="#c007fff", }, --Ä½ÈÝ
	[11] ={Name="#{SCGZ_180816_38}", Color="#ccc00ff", }, --ÌÆÃÅ
	[12] ={Name="#{SCGZ_180816_39}", Color="#c24dec6", },   --¹í¹È
	[13] ={Name="#{SCGZ_180816_119}", Color="#ca1d6da", },   --ÌÒ»¨µº
	[14] ={Name="#{XMPHM_210604_01}", Color="#cd61313", },
	[15] ={Name="#{GMGameInterface_Script_DataPool_Info_ERenGu}", Color="#c656ab4", },--menpai15
}

local g_DieColor = "#cff0000"
local g_DiaoXianColoer = "#ccccccc"

local m_teamAList = {}
local m_teamBList = {}

local m_IsTimerSet = 0
local m_isCanCloseUI = 1
--Ô¤¼ÓÔØº¯Êý£¬¿ÉÒÔ¶øÇÒÖ»ÄÜÔÚÕâÀï×¢²á½Å±¾¹ØÐÄµÄÊÂ¼þ
function BT_SeaMatch_Fight_Jx_PreLoad()
	this:RegisterEvent("DFS_FIGHTUI_OP")
	this:RegisterEvent("DFS_JIESUAN", false)
	this:RegisterEvent("DFS_FIGHTDATAUPDATE", false)
	this:RegisterEvent("DFS_CLOSEUI", false)
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
end

--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function BT_SeaMatch_Fight_Jx_ResetPos()
	BT_SeaMatch_Fight_Jx_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	BT_SeaMatch_Fight_Jx_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end

--¼ÓÔØ´°¿ÚµÄÊ±ºòµ÷ÓÃµÄº¯Êý£¬¼ÓÔØ´°¿ÚÊ±µ÷ÓÃÒ»´Î
function BT_SeaMatch_Fight_Jx_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	m_Frame_UnifiedXPosition	= BT_SeaMatch_Fight_Jx_Frame:GetProperty("UnifiedXPosition");
	m_Frame_UnifiedXPosition	= BT_SeaMatch_Fight_Jx_Frame:GetProperty("UnifiedYPosition");
	m_teamAList[1] = {Hp=BT_SeaMatch_Fight_Jx_Left_PlayerHP1,Name=BT_SeaMatch_Fight_Jx_Left_1_name,MenPai=BT_SeaMatch_Fight_Jx_Left_1_Career,Level=BT_SeaMatch_Fight_Jx_Left_1_Level}
	m_teamAList[2] = {Hp=BT_SeaMatch_Fight_Jx_Left_PlayerHP2,Name=BT_SeaMatch_Fight_Jx_Left_2_name,MenPai=BT_SeaMatch_Fight_Jx_Left_2_Career,Level=BT_SeaMatch_Fight_Jx_Left_2_Level}
	m_teamAList[3] = {Hp=BT_SeaMatch_Fight_Jx_Left_PlayerHP3,Name=BT_SeaMatch_Fight_Jx_Left_3_name,MenPai=BT_SeaMatch_Fight_Jx_Left_3_Career,Level=BT_SeaMatch_Fight_Jx_Left_3_Level}
	m_teamAList[4] = {Hp=BT_SeaMatch_Fight_Jx_Left_PlayerHP4,Name=BT_SeaMatch_Fight_Jx_Left_4_name,MenPai=BT_SeaMatch_Fight_Jx_Left_4_Career,Level=BT_SeaMatch_Fight_Jx_Left_4_Level}
	m_teamAList[5] = {Hp=BT_SeaMatch_Fight_Jx_Left_PlayerHP5,Name=BT_SeaMatch_Fight_Jx_Left_5_name,MenPai=BT_SeaMatch_Fight_Jx_Left_5_Career,Level=BT_SeaMatch_Fight_Jx_Left_5_Level}
	m_teamAList[6] = {Hp=BT_SeaMatch_Fight_Jx_Left_PlayerHP6,Name=BT_SeaMatch_Fight_Jx_Left_6_name,MenPai=BT_SeaMatch_Fight_Jx_Left_6_Career,Level=BT_SeaMatch_Fight_Jx_Left_6_Level}

	m_teamBList[1] = {Hp=BT_SeaMatch_Fight_Jx_Right_PlayerHP1,Name=BT_SeaMatch_Fight_Jx_Right_1_name,MenPai=BT_SeaMatch_Fight_Jx_Right_1_Career,Level=BT_SeaMatch_Fight_Jx_Right_1_Level}
	m_teamBList[2] = {Hp=BT_SeaMatch_Fight_Jx_Right_PlayerHP2,Name=BT_SeaMatch_Fight_Jx_Right_2_name,MenPai=BT_SeaMatch_Fight_Jx_Right_2_Career,Level=BT_SeaMatch_Fight_Jx_Right_2_Level}
	m_teamBList[3] = {Hp=BT_SeaMatch_Fight_Jx_Right_PlayerHP3,Name=BT_SeaMatch_Fight_Jx_Right_3_name,MenPai=BT_SeaMatch_Fight_Jx_Right_3_Career,Level=BT_SeaMatch_Fight_Jx_Right_3_Level}
	m_teamBList[4] = {Hp=BT_SeaMatch_Fight_Jx_Right_PlayerHP4,Name=BT_SeaMatch_Fight_Jx_Right_4_name,MenPai=BT_SeaMatch_Fight_Jx_Right_4_Career,Level=BT_SeaMatch_Fight_Jx_Right_4_Level}
	m_teamBList[5] = {Hp=BT_SeaMatch_Fight_Jx_Right_PlayerHP5,Name=BT_SeaMatch_Fight_Jx_Right_5_name,MenPai=BT_SeaMatch_Fight_Jx_Right_5_Career,Level=BT_SeaMatch_Fight_Jx_Right_5_Level}
	m_teamBList[6] = {Hp=BT_SeaMatch_Fight_Jx_Right_PlayerHP6,Name=BT_SeaMatch_Fight_Jx_Right_6_name,MenPai=BT_SeaMatch_Fight_Jx_Right_6_Career,Level=BT_SeaMatch_Fight_Jx_Right_6_Level}
end


--ÏìÓ¦ÊÂ¼þµÄº¯Êý£¬µ±×¢²áµÄÊÂ¼þ·¢ÉúÊ±»áµ÷ÓÃµÄº¯Êý
function BT_SeaMatch_Fight_Jx_OnEvent(event)
	if DataPool:LuaFnGetGMVisibleType() ~= 0 then
		return
	end
	
	if event == "DFS_FIGHTUI_OP" then
		local  opType = tonumber(arg0)
		if opType == 7 or opType == 9 then --´ò¿ª½çÃæ
			if opType == 9 then
				local sceneState = DFS:LuaFnGetDfsSceneSceneState()
				if sceneState ~= 2 then
					return
				end
			end
			if (this:IsVisible()) then
				BT_SeaMatch_Fight_Jx_Update()
				return
			end
			if opType == 9 then
				m_isCanCloseUI = 0
			end
			m_IsTimerSet = 0
			BT_SeaMatch_Fight_Jx_Show()
			BT_SeaMatch_Fight_Jx_Update()

		elseif opType == 8 then --¹Ø±Õ½çÃæ
			BT_SeaMatch_Fight_Jx_Hide()
		end
	elseif event == "DFS_FIGHTDATAUPDATE" then
		local opType = tonumber(arg0)
		if opType == 1 then --¸üÐÂÑªÁ¿
			BT_SeaMatch_Fight_Jx_Update()
		elseif opType == 2 then --¸üÐÂÊ×É±
			BT_SeaMatch_Fight_Jx_UpdateFirstKiller()
		elseif opType == 3 then --¸üÐÂÊ±¼ä
			m_IsTimerSet = 0
			BT_SeaMatch_Fight_Jx_UpdateTime()
		elseif opType == 4 then --¸üÐÂÍæ¼Ò×´Ì¬
			BT_SeaMatch_Fight_Jx_Update()
		end
	elseif (event == "DFS_JIESUAN") then
		BT_SeaMatch_Fight_Jx_Hide()
	elseif (event == "DFS_CLOSEUI") then
		BT_SeaMatch_Fight_Jx_Hide()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		if m_isCanCloseUI == 0 then
			m_isCanCloseUI = 1
			return
		end
		BT_SeaMatch_Fight_Jx_Hide()
	elseif event == "ADJEST_UI_POS" then
		BT_SeaMatch_Fight_Jx_ResetPos()
	end
end

--ÏÔÊ¾UI
function BT_SeaMatch_Fight_Jx_Show()
	BT_SeaMatch_Fight_Jx_ClearData()

	this:Show()


	
end
--Òþ²ØUI
function BT_SeaMatch_Fight_Jx_Hide()
	BT_SeaMatch_Fight_Jx_ClearData()
	m_isCanCloseUI = 1
	this:Hide()
end


--Çå³ýÊý¾Ý
function BT_SeaMatch_Fight_Jx_ClearData()

end
--¸üÐÂ
function BT_SeaMatch_Fight_Jx_Update()
	local teamAName, teamBName = DFS:LuaFnGetDfsTeamName()
	if "" == teamAName or "" == teamBName then
		BT_SeaMatch_Fight_Jx_Hide()
		return
	end

	local teamAZoneWorldID, teamBZoneWorldID = DFS:LuaFnGetDfsTeamZoneWorldID()
	local teamAServerName = DataPool:GetServerName(teamAZoneWorldID)
	local teamBTerverName = DataPool:GetServerName(teamBZoneWorldID)
	if teamAServerName == nil then
		teamAServerName = ""
	end
	if teamBTerverName == nil then
		teamBTerverName = ""
	end

	local selfSuoShu = DFS:LuaFnGetDfsSceneSelfSuoShu()
	local otherSuoShu = 1
	if selfSuoShu ~= 1 and selfSuoShu ~= 2 then
		selfSuoShu = 1
	end
	if selfSuoShu == 1 then
		otherSuoShu = 2
	end 
	if teamAServerName ~= "" then
		teamAName = teamAName.."@"..teamAServerName
	end
	if teamBTerverName ~= "" then
		teamBName = teamBName.."@"..teamBTerverName
	end
	if selfSuoShu == 1 then
		BT_SeaMatch_Fight_Jx_LeftList_TitleBK:SetText(teamAName)
		BT_SeaMatch_Fight_Jx_RightList_TitleBK:SetText(teamBName)
	else
		BT_SeaMatch_Fight_Jx_LeftList_TitleBK:SetText(teamBName)
		BT_SeaMatch_Fight_Jx_RightList_TitleBK:SetText(teamAName)
	end

	BT_SeaMatch_Fight_Jx_UpdateTime()

	BT_SeaMatch_Fight_Jx_UpdateFirstKiller()


	--A¶ÔÐÅÏ¢
	for index=1, 6 do
		m_teamAList[index].Hp:SetProgress(0, 100)
		m_teamAList[index].Name:SetText("")
		m_teamAList[index].MenPai:SetText("")
		m_teamAList[index].Level:SetText("")
		local menPai, level, name, hp, state, score= DFS:LuaFnGetDfsScenePlayerData(selfSuoShu, index - 1 )
		if nil ~= name and ""~=name and nil ~= m_MenPaiNameList[menPai] then
			-- PushDebugMessage("A "..menPai.." "..level.." "..name.." "..hp.." "..state.." "..score)
			if state == 0 then      --0-Õý³£
				m_teamAList[index].Hp:SetProgress(hp, 100)
				m_teamAList[index].Name:SetText(m_MenPaiNameList[menPai].Color..name)
				m_teamAList[index].MenPai:SetText(m_MenPaiNameList[menPai].Color..m_MenPaiNameList[menPai].Name)
				m_teamAList[index].Level:SetText(m_MenPaiNameList[menPai].Color..level)
			elseif state == 1 then --ËÀÍö
				m_teamAList[index].Hp:SetProgress(hp, 100)
				m_teamAList[index].Name:SetText(g_DieColor..name)
				m_teamAList[index].MenPai:SetText(g_DieColor..m_MenPaiNameList[menPai].Name)
				m_teamAList[index].Level:SetText(g_DieColor..level)
			elseif state == 2 then --µôÏß
				m_teamAList[index].Hp:SetProgress(0, 100)
				-- m_teamAList[index].Name:SetText("")
				-- m_teamAList[index].MenPai:SetText("")
				-- m_teamAList[index].Level:SetText("")
				m_teamAList[index].Name:SetText(name)
				m_teamAList[index].MenPai:SetText(m_MenPaiNameList[menPai].Name)
				m_teamAList[index].Level:SetText(level)
			end
		end
	end

	--B¶ÔÐÅÏ¢
	for index=1, 6 do
		
		m_teamBList[index].Hp:SetProgress(0, 100)
		m_teamBList[index].Name:SetText("")
		m_teamBList[index].MenPai:SetText("")
		m_teamBList[index].Level:SetText("")
		local menPai, level, name, hp, state, score = DFS:LuaFnGetDfsScenePlayerData(otherSuoShu, index - 1)
		if nil ~= name and ""~=name and nil ~= m_MenPaiNameList[menPai] then
			-- PushDebugMessage("B "..menPai.." "..level.." "..name.." "..hp.." "..state.." "..score)
			if state == 0 then      --0-Õý³£
				m_teamBList[index].Hp:SetProgress(hp, 100)
				m_teamBList[index].Name:SetText(m_MenPaiNameList[menPai].Color..name)
				m_teamBList[index].MenPai:SetText(m_MenPaiNameList[menPai].Color..m_MenPaiNameList[menPai].Name)
				m_teamBList[index].Level:SetText(m_MenPaiNameList[menPai].Color..level)
			elseif state == 1 then --ËÀÍö
				m_teamBList[index].Hp:SetProgress(hp, 100)
				m_teamBList[index].Name:SetText(g_DieColor..name)
				m_teamBList[index].MenPai:SetText(g_DieColor..m_MenPaiNameList[menPai].Name)
				m_teamBList[index].Level:SetText(g_DieColor..level)
			elseif state == 2 then --µôÏß
				m_teamBList[index].Hp:SetProgress(0, 100)
				-- m_teamBList[index].Name:SetText("")
				-- m_teamBList[index].MenPai:SetText("")
				-- m_teamBList[index].Level:SetText("")
				m_teamBList[index].Name:SetText(name)
				m_teamBList[index].MenPai:SetText(m_MenPaiNameList[menPai].Name)
				m_teamBList[index].Level:SetText(level)
			end
		end
	end
end

--¸üÐÂÊ±¼ä
function BT_SeaMatch_Fight_Jx_UpdateTime()
	BT_SeaMatch_Fight_Jx_WatchText:Hide()
	-- if m_IsTimerSet == 0 then
	-- 	m_IsTimerSet = 1
		local remainTime = DFS:LuaFnGetDfsSceneRemainTime()
		if remainTime < 0 then
			remainTime = 0
		end
		BT_SeaMatch_Fight_Jx_TimeWatch:SetProperty("Timer", remainTime)
	-- end
end
--¸üÐÂÊ×É±
function BT_SeaMatch_Fight_Jx_UpdateFirstKiller()
	BT_SeaMatch_Fight_Jx_Team1FirstKill:Hide()
	BT_SeaMatch_Fight_Jx_Team2FirstKill:Hide()
	local firstKillerResult = DFS:LuaFnGetDfsSceneFirstKillerResult()

	local selfSuoShu = DFS:LuaFnGetDfsSceneSelfSuoShu()
	local otherSuoShu = 1
	if selfSuoShu ~= 1 and selfSuoShu ~= 2 then
		selfSuoShu = 1
	end
	if selfSuoShu == 1 then
		otherSuoShu = 2
	end 
	if selfSuoShu == 1 then
		if firstKillerResult == 1 then
			BT_SeaMatch_Fight_Jx_Team1FirstKill:Show()
		elseif firstKillerResult == 2 then
			BT_SeaMatch_Fight_Jx_Team2FirstKill:Show()
		end
	else
		if firstKillerResult == 1 then
			BT_SeaMatch_Fight_Jx_Team2FirstKill:Show()
		elseif firstKillerResult == 2 then
			BT_SeaMatch_Fight_Jx_Team1FirstKill:Show()
		end
	end
end
--##############µã»÷ÊÂ¼þ##############
function BT_SeaMatch_Fight_JxFrame_CloseWindow()
	PushEvent("DFS_FIGHTUI_OP", 8)
end
function BT_SeaMatch_Fight_Jx_OnTimer()
	
end
function BT_SeaMatch_Fight_Jx_Raid_Left_Click(idx)
	local selfSuoShu = DFS:LuaFnGetDfsSceneSelfSuoShu()
	if selfSuoShu ~= 1 and selfSuoShu ~= 2 then
		selfSuoShu = 1
	end
	if selfSuoShu == 1 then
		DFS:LuaFnSetDfsMainTargetByUIIdx(1, idx)
	else
		DFS:LuaFnSetDfsMainTargetByUIIdx(2, idx)
	end
end
function BT_SeaMatch_Fight_Jx_Raid_Right_Click(idx)
	local selfSuoShu = DFS:LuaFnGetDfsSceneSelfSuoShu()
	if selfSuoShu ~= 1 and selfSuoShu ~= 2 then
		selfSuoShu = 1
	end
	if selfSuoShu == 1 then
		DFS:LuaFnSetDfsMainTargetByUIIdx(2, idx)
	else
		DFS:LuaFnSetDfsMainTargetByUIIdx(1, idx)
	end
end
--####################################
-- ÅÅÐÐ°ñ½çÃæ
local CampPVP2023_Progress_ServerScriptId = 998429

local CampPVP2023_Progress_Camp_Red = 1               -- red ??ID
local CampPVP2023_Progress_Camp_Blue = 2               -- blue ??ID
local g_RankListCD = 3
local g_LastSyncRankListTime = 0
local g_PreTime = 30
local g_EndTime = 1830
local g_ScoreLimit = 30
local g_Timer = -1
-- ±£´æUIÄ¬ÈÏÎ»ÖÃ
local CampPVP2023_Progress_UnifiedPosition = nil

local g_FightAnimList = {}
local g_FightAList = {}
local g_FightBList = {}
local g_FightImage = {}

local g_FlagPos = {
	[1] = {x=255, z=93}, --??
	[2] = {x=196, z=92}, --?1
	[3] = {x=140, z=92}, --?2
	[4] = {x=314, z=92}, --?1
	[5] = {x=362, z=92}, --?2
}

function CampPVP2023_Progress_PreLoad()
    this:RegisterEvent("ZYPVP_UPDATA_RANKLIST", true)
	this:RegisterEvent("SCENE_TRANSED", true)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)     -- ?????????
    this:RegisterEvent("ADJEST_UI_POS",false)               -- ????????
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("PLAYER_ENTERING_WORLD")
end -- end func CampPVP2023_Progress_PreLoad()

function CampPVP2023_Progress_OnLoad()
    CampPVP2023_Progress_UnifiedPosition = CampPVP2023_Progress_Frame:GetProperty("UnifiedPosition")
	g_FightAnimList[1] = CampPVP2023_Progress_Page_Lace1_Text
	g_FightAnimList[2] = CampPVP2023_Progress_Page_Lace2_Text
	g_FightAnimList[3] = CampPVP2023_Progress_Page_Lace3_Text
	g_FightAnimList[4] = CampPVP2023_Progress_Page_Lace4_Text
	g_FightAnimList[5] = CampPVP2023_Progress_Page_Lace5_Text
	
	g_FightImage[1] = CampPVP2023_Progress_Page_Lace1Item
	g_FightImage[2] = CampPVP2023_Progress_Page_Lace2Item
	g_FightImage[3] = CampPVP2023_Progress_Page_Lace3Item
	g_FightImage[4] = CampPVP2023_Progress_Page_Lace4Item
	g_FightImage[5] = CampPVP2023_Progress_Page_Lace5Item
	
end -- end func CampPVP2023_Progress_OnLoad()

function CampPVP2023_Progress_OnEvent(event)
	if (event == "SCENE_TRANSED") then
        CampPVP2023_Progress_Hide() --?????????...
		KillTimer("CampPVP2023_Progress_Timer()")
	elseif (event == "PLAYER_ENTERING_WORLD") then
		if GetCurrentSceneName() == "D¸ch quyªt núi sông" then
			if this:IsVisible() then else
				-- SetTimer("CampPVP2023_Progress","CampPVP2023_Progress_Timer2()", 2*1000)
			end
		end
    elseif (event == "VIEW_RESOLUTION_CHANGED") then
        CampPVP2023_Progress_UnifiedPos()
    elseif (event == "ADJEST_UI_POS") then
        CampPVP2023_Progress_UnifiedPos()
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 20230627) then
		--¿ªÊ¼£¡
		KillTimer("CampPVP2023_Progress_Timer()")
		g_Timer = SetTimer("CampPVP2023_Progress","CampPVP2023_Progress_Timer()", 1*1000)
		
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 20230616) then
        this:Show()
		KillTimer("CampPVP2023_Progress_Timer()")
		g_Timer = SetTimer("CampPVP2023_Progress","CampPVP2023_Progress_Timer()", 1*1000)
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 998429004) then	--??????
		this:Show()
		if g_Timer == -1 then
			g_Timer = SetTimer("CampPVP2023_Progress","CampPVP2023_Progress_Timer()", 1*1000)
		end
		local nLeaveTime = Get_XParam_INT(0) -- ????
		local nCurRand  = Get_XParam_INT(1) --???
		local nRound1WinerCamp  = Get_XParam_INT(2) -- 1????2???
		local nRound2WinerCamp  = Get_XParam_INT(3) 
		local nRound3WinerCamp  = Get_XParam_INT(4) 
		local nRound4WinerCamp  = Get_XParam_INT(5) 
		local nRound5WinerCamp  = Get_XParam_INT(6) 
		local nTickTime = Get_XParam_INT(7) -- ???????
		local nNowGameState = Get_XParam_INT(8)-- ???1??????2?????3????
		local nLastPos = Get_XParam_INT(9)-- ??????
		local nCoolDownTime = 60--?????
		if nNowGameState == 1 then
			CampPVP2023_Progress_NowTimeText:Show()
			CampPVP2023_Progress_NowTime:Show()
			CampPVP2023_Progress_NowTimeText:SetText(string.format("#cfffae8trân lung kÏ s¨ · (%s, %s) näy sinh cái m¾i, th§t th¶i trß¾c: #G",g_FlagPos[nLastPos].x, g_FlagPos[nLastPos].z))
			CampPVP2023_Progress_NowTime:SetProperty("Timer", tostring(nCoolDownTime))
			CampPVP2023_Progress_TimeText3:Hide()
		elseif nNowGameState == 2 then
			CampPVP2023_Progress_TimeText3:Show()
			CampPVP2023_Progress_TimeText3:SetText(string.format("#cfffae8ð® #G%s#cfffae8cái trân lung kÏ ðã näy sinh cái m¾i.",nCurRand))
			CampPVP2023_Progress_NowTimeText:Hide()
			CampPVP2023_Progress_NowTime:Hide()
		else
			CampPVP2023_Progress_NowTimeText:Hide()
			CampPVP2023_Progress_NowTime:Hide()
			CampPVP2023_Progress_TimeText3:Hide()
		end
		-- CampPVP2023_Progress_Show()
		CampPVP2023_Progress_Updata(nLeaveTime, nCurRand, nRound1WinerCamp, nRound2WinerCamp, nRound3WinerCamp, nRound4WinerCamp, nRound5WinerCamp, nTickTime)
    elseif event == "UI_COMMAND" and (tonumber(arg0) == 998429006) then	--????
		KillTimer("CampPVP2023_Progress_Timer()")
		this:Hide()
	end
end -- end func CampPVP2023_Progress_OnEvent()


function CampPVP2023_Progress_Timer()
	local nRank  = DataPool:GetPlayer_IntData(107) --????
	local nMySocre  = DataPool:GetPlayer_IntData(108) --????
	if nMySocre < g_ScoreLimit and nRank == 1000 then
		CampPVP2023_Progress_InfoText2:SetText("#{ZYZC_220213_275}")
	else
		CampPVP2023_Progress_InfoText2:SetText(string.format("#G%s",nRank))
	end
	CampPVP2023_Progress_InfoText3:Hide()
	CampPVP2023_Progress_InfoText4:SetText(string.format("#cfffae8trß¾c m£t vi tích phân: #G%s",nMySocre))
	
	-- ³ÖÓÐÆå×ÓÎÞ·¨×Ô¶¯¸úËæ ÒÔ·ÀÍòÒ» À´¸öË«ÖØ±£Ï 
	if DataPool:GetPlayer_IntData(109) == 1 then
		-- Player:StopFollow();
	end
end
function CampPVP2023_Progress_Timer2()
	KillTimer("CampPVP2023_Progress_Timer2()")
	PushDebugMessage("Gây ra?")
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnPlayerEnter")
		Set_XSCRIPT_ScriptID(980003)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
function CampPVP2023_Progress_Updata(nLeaveTime, nCurRand, nRound1WinerCamp, nRound2WinerCamp, nRound3WinerCamp, nRound4WinerCamp, nRound5WinerCamp, nTickTime)
    
	if nTickTime >= g_EndTime then
		CampPVP2023_Progress_TimeText:Hide()
		CampPVP2023_Progress_Time:Hide()
		--CampPVP2023_Progress_Time:SetProperty("Timer", tostring(0))
		CampPVP2023_Progress_TimeText2:SetText("#{ZYZC_220213_274}")--#cfffae8????????	
		CampPVP2023_Progress_TimeText2:Show()
	elseif nTickTime >= g_PreTime then
		CampPVP2023_Progress_TimeText:SetText("#{ZYZC_220213_50}")--?????
		CampPVP2023_Progress_Time:SetProperty("Timer", tostring(nLeaveTime))
		CampPVP2023_Progress_TimeText:Show()
		CampPVP2023_Progress_Time:Show()
		CampPVP2023_Progress_TimeText2:Hide()
	else
		CampPVP2023_Progress_TimeText:SetText("#{ZYZC_220213_170}") --#cfffae8?????
		CampPVP2023_Progress_Time:SetProperty("Timer", tostring(g_PreTime-nTickTime))
		CampPVP2023_Progress_TimeText:Show()
		CampPVP2023_Progress_Time:Show()
		CampPVP2023_Progress_TimeText2:Hide()
	end
	local nRondWiner = {}
	nRondWiner[1] = nRound1WinerCamp
	nRondWiner[2] = nRound2WinerCamp
	nRondWiner[3] = nRound3WinerCamp
	nRondWiner[4] = nRound4WinerCamp
	nRondWiner[5] = nRound5WinerCamp
	for i = 1, table.getn(nRondWiner) do
		if i < nCurRand then
			if nRondWiner[i] == 1 then
				g_FightImage[i]:SetProperty("Image", "set:CampPVP2023_2 image:CampPVP2023_Progress_White")
			elseif nRondWiner[i] == 2 then
				g_FightImage[i]:SetProperty("Image", "set:CampPVP2023_2 image:CampPVP2023_Progress_Black")
			end
			g_FightAnimList[i]:SetText("#{ZYZC_220213_280}")
			--g_FightImage[i]:SetProperty("Image", "set:KVKLeague_UI19 image:MengYinSmash_Gray_Normal")
		elseif i == nCurRand then
			g_FightAnimList[i]:SetText("#{ZYZC_220213_51}")
			g_FightImage[i]:SetProperty("Image", "set:CampPVP2023_2 image:CampPVP2023_Progress_Fighting")
		else
			g_FightAnimList[i]:SetText("#{ZYZC_220213_52}")
			g_FightImage[i]:SetProperty("Image", "set:CampPVP2023_2 image:CampPVP2023_Progress_Normal")
		end
	end
	
	
end -- end func CampPVP2023_Progress_Updata()


-- ½çÃæÄ¬ÈÏÎ»ÖÃ
function CampPVP2023_Progress_UnifiedPos()
    if (this:IsVisible()) then
        if (CampPVP2023_Progress_UnifiedPosition ~= nil) then
            CampPVP2023_Progress_Frame:SetProperty("UnifiedPosition", CampPVP2023_Progress_UnifiedPosition)
        end
    end
end -- end func CampPVP2023_Progress_UnifiedPos()

function CampPVP2023_Progress_Show()
	-- if IsWindowShow("CampPVP2023_Progress_Mini") then
	
	-- else
		this:Show()
	-- end
    
end -- end func CampPVP2023_Progress_Show()

function CampPVP2023_Progress_Hide()
    this:Hide()
	g_Timer = -1
end -- end func CampPVP2023_Progress_Hide()

-- ¹Ø± °´Å¥µã»÷ÊÂ¼þ
function CampPVP2023_Progress_Close_Clicked()
    PushEvent("UI_COMMAND",20230617) --??mini?
	CampPVP2023_Progress_Hide()
end  -- end func CampPVP2023_Progress_Close_Clicked()

function CampPVP2023_Progress_Help()
    -- PushEvent("CCSHOP_HELP", 181)
end -- end func CampPVP2023_Progress_Help()

-- ¹Ø± °´Å¥µã»÷ÊÂ¼þ
function CampPVP2023_Progress_RankList_Clicked()
	-- PushDebugMessage("ÅÅÐÐ°ñ")
    Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SyncRankList")
		Set_XSCRIPT_ScriptID(980003)
		Set_XSCRIPT_Parameter(0, 1)
		Set_XSCRIPT_Parameter(1, ZYPVP_RankList:Lua_ZYPVPVGetMyCamp())
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end  -- end func CampPVP2023_Progress_RankList_Clicked()
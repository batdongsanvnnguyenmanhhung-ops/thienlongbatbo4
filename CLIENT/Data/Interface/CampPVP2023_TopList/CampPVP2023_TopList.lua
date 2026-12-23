-- ðÑng hàng thÑ bäng m£t biên
local CampPVP2023_TopList_ServerScriptId = 980003

local CampPVP2023_TopList_Camp_Red = 1               -- red ??ID
local CampPVP2023_TopList_Camp_Blue = 2               -- blue ??ID
local CampPVP2023_TopList_CampPlayerNum_Max = 99        -- ??????
local CampPVP2023_TopList_CurCamp = 0                   -- ??????????
local CampPVP2023_TopList_Ranklist_ScoreLimit = 30   -- ????????
-- bäo t°n UIcam ch¸u v¸ trí
local CampPVP2023_TopList_UnifiedPosition = nil
local g_RedFlagList = {}
local g_BlueFlagList = {}
local g_CampPVP2023_TopList_AItem = {
	All = {},Rank = {},RankImg = {},Name = {},Kill = {},Damage = {},Treat = {},Hurt = {},AvoidInjury = {},OtherScore = {},AllScore = {}
}
local g_NowRedFlagList = {}
local g_NowBlueFlagList = {}
local g_Pages = 1
local g_RankImage =
{ 
	[1] = "set:CampPVP2023_1 image:CampPVP2023_No1",
	[2] = "set:CampPVP2023_1 image:CampPVP2023_No2",
	[3] = "set:CampPVP2023_1 image:CampPVP2023_No3",		
}

local g_ResultImage =
{ 
	[1] = "set:CampPVP2023_1 image:CampPVP2023_Win",
	[2] = "set:CampPVP2023_1 image:CampPVP2023_Fail",
	[3] = "set:CampPVP2023_1 image:CampPVP2023_Ping",		
}

local g_RedScoreImage =
{ 
	[0] = "set:CampPVP2023_1 image:CampPVP2023_TopList_White_0",
	[1] = "set:CampPVP2023_1 image:CampPVP2023_TopList_White_1",
	[2] = "set:CampPVP2023_1 image:CampPVP2023_TopList_White_2",
	[3] = "set:CampPVP2023_1 image:CampPVP2023_TopList_White_3",
	[4] = "set:CampPVP2023_1 image:CampPVP2023_TopList_White_4",
	[5] = "set:CampPVP2023_1 image:CampPVP2023_TopList_White_5",		
}

local g_BlueScoreImage =
{ 
	[0] = "set:CampPVP2023_1 image:CampPVP2023_TopList_Black_0",
	[1] = "set:CampPVP2023_1 image:CampPVP2023_TopList_Black_1",
	[2] = "set:CampPVP2023_1 image:CampPVP2023_TopList_Black_2",
	[3] = "set:CampPVP2023_1 image:CampPVP2023_TopList_Black_3",
	[4] = "set:CampPVP2023_1 image:CampPVP2023_TopList_Black_4",
	[5] = "set:CampPVP2023_1 image:CampPVP2023_TopList_Black_5",		
}

local g_NameList = {
}

function CampPVP2023_TopList_PreLoad()
    this:RegisterEvent("ZYPVP_UPDATA_RANKLIST", true)
	this:RegisterEvent("SCENE_TRANSED", true)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)     -- ?????????
    this:RegisterEvent("ADJEST_UI_POS",false)               -- ????????
	this:RegisterEvent("UI_COMMAND")
end -- end func CampPVP2023_TopList_PreLoad()

function CampPVP2023_TopList_OnLoad()
    CampPVP2023_TopList_UnifiedPosition = CampPVP2023_TopList_Frame:GetProperty("UnifiedPosition")

	for i=1,5 do
		g_RedFlagList[i] = _G[string.format("CampPVP2023_TopList_PlayerA_Flag%d",i)]
		g_BlueFlagList[i] = _G[string.format("CampPVP2023_TopList_PlayerB_Flag%d",i)]
		g_NowRedFlagList[i] = _G[string.format("CampPVP2023_TopList_PlayerA_GetFlag%d",i)]
		g_NowBlueFlagList[i] = _G[string.format("CampPVP2023_TopList_PlayerB_GetFlag%d",i)]
		
		g_CampPVP2023_TopList_AItem.All[i] = _G[string.format("CampPVP2023_TopList_AItem_%d",i)]
		g_CampPVP2023_TopList_AItem.Rank[i] = _G[string.format("CampPVP2023_TopList_AItem_Rank_%d",i)]
		g_CampPVP2023_TopList_AItem.RankImg[i] = _G[string.format("CampPVP2023_TopList_AItem_RankImg_%d",i)]
		g_CampPVP2023_TopList_AItem.Name[i] = _G[string.format("CampPVP2023_TopList_AItem_Name_%d",i)]
		g_CampPVP2023_TopList_AItem.Kill[i] = _G[string.format("CampPVP2023_TopList_AItem_Kill_%d",i)]
		g_CampPVP2023_TopList_AItem.Damage[i] = _G[string.format("CampPVP2023_TopList_AItem_Damage_%d",i)]
		g_CampPVP2023_TopList_AItem.Treat[i] = _G[string.format("CampPVP2023_TopList_AItem_Treat_%d",i)]
		g_CampPVP2023_TopList_AItem.Hurt[i] = _G[string.format("CampPVP2023_TopList_AItem_Hurt_%d",i)]
		g_CampPVP2023_TopList_AItem.AvoidInjury[i] = _G[string.format("CampPVP2023_TopList_AItem_AvoidInjury_%d",i)]
		g_CampPVP2023_TopList_AItem.OtherScore[i] = _G[string.format("CampPVP2023_TopList_AItem_OtherScore_%d",i)]
		g_CampPVP2023_TopList_AItem.AllScore[i] = _G[string.format("CampPVP2023_TopList_AItem_AllScore_%d",i)]
		
		g_RedFlagList[i]:Hide()
		g_BlueFlagList[i]:Hide()
		g_NowRedFlagList[i]:Hide()
		g_NowBlueFlagList[i]:Hide()
	end
	CampPVP2023_TopList_PlayerA_Win:Hide()
	CampPVP2023_TopList_PlayerB_Win:Hide()
	CampPVP2023_TopList_Quit:Hide()
	CampPVP2023_White_IsEnemy:Hide()
	CampPVP2023_Black_IsEnemy:Hide()
	CampPVP2023_White_IsMe:Hide()
	CampPVP2023_Black_IsMe:Hide()
	CampPVP2023_TopList_Prize:Hide()
	
end -- end func CampPVP2023_TopList_OnLoad()

function CampPVP2023_TopList_OnEvent(event)
	if event == "UI_COMMAND" and tonumber(arg0) == 20240327 then
		g_NameList = {}
		g_Pages = 1
		CampPVP2023_TopList_List:SetPosition(0)
		local nData = Get_XParam_STR(0)..Get_XParam_STR(1)..Get_XParam_STR(2)..Get_XParam_STR(3)..Get_XParam_STR(4)
		local nMaxNum = Get_XParam_INT(0)	
		CampPVP2023_TopList_List:SetProperty("DocumentSize",tostring(math.ceil((nMaxNum - 5 )/1) + 1))
		local TempData = Split( nData,",")
		for i=1,50 do
			if TempData[i] then
				table.insert(g_NameList,TempData[i])
			else
				table.insert(g_NameList,"")
			end
		end
		-- PushDebugMessage("nData "..nData)
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("SyncRankList")
			Set_XSCRIPT_ScriptID(CampPVP2023_TopList_ServerScriptId)
			Set_XSCRIPT_Parameter(0, 2)
			Set_XSCRIPT_Parameter(1, CampPVP2023_TopList_CurCamp)
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
    elseif event == "UI_COMMAND" and tonumber(arg0) == 20240328 then
		local nData = Get_XParam_STR(0)..Get_XParam_STR(1)..Get_XParam_STR(2)..Get_XParam_STR(3)..Get_XParam_STR(4)
		local TempData = Split(nData,",")
		for i=1,49 do
			if TempData[i] then
				table.insert(g_NameList,TempData[i])
			else
				table.insert(g_NameList,"")
			end
		end
        CampPVP2023_TopList_Show()
        CampPVP2023_TopList_ShowRankList()
		
	elseif event == "UI_COMMAND" and tonumber(arg0) == 20240329 then
		if CampPVP2023_TopList_CurCamp == 1 then
			CampPVP2023_TopList_CurCamp = 2
		else
			CampPVP2023_TopList_CurCamp = 1
		end
		if (CampPVP2023_TopList_CurCamp == 1) then
			CampPVP2023_TopList_PlayerA_Icon:SetCheck(1)
			CampPVP2023_TopList_PlayerB_Icon:SetCheck(0)

		elseif (CampPVP2023_TopList_CurCamp == 2) then
			CampPVP2023_TopList_PlayerB_Icon:SetCheck(1)
			CampPVP2023_TopList_PlayerA_Icon:SetCheck(0)
		end
    elseif (event == "SCENE_TRANSED") then
        CampPVP2023_TopList_Hide()
		for i = 1, 5 do 
			g_RedFlagList[i]:Hide()
			g_BlueFlagList[i]:Hide()
			g_NowRedFlagList[i]:Hide()
			g_NowBlueFlagList[i]:Hide()
		end
		CampPVP2023_TopList_PlayerA_Win:Hide()
		CampPVP2023_TopList_PlayerB_Win:Hide()
		CampPVP2023_TopList_Quit:Hide()
		CampPVP2023_White_IsEnemy:Hide()
		CampPVP2023_Black_IsEnemy:Hide()
		CampPVP2023_White_IsMe:Hide()
		CampPVP2023_Black_IsMe:Hide()
		CampPVP2023_TopList_Close:Show()
    elseif (event == "VIEW_RESOLUTION_CHANGED") then
        CampPVP2023_TopList_UnifiedPos()
    elseif (event == "ADJEST_UI_POS") then
        CampPVP2023_TopList_UnifiedPos()

	elseif event == "UI_COMMAND" and (tonumber(arg0) == 998429006) and this:IsVisible() then	--??????
		local nRedScore = DataPool:GetPlayer_IntData(111)
		local nBlueScore = DataPool:GetPlayer_IntData(112)
		local nGameOverHaveFlagCamp = 1
		if nBlueScore > nRedScore then
			nGameOverHaveFlagCamp = 2
		end
		for i = 1, nRedScore do 
			g_RedFlagList[i]:Show()
		end
		for i = 1, nBlueScore do 
			g_BlueFlagList[i]:Show()
		end
		CampPVP2023_TopList_ResultA:SetProperty("Image", g_RedScoreImage[nRedScore])
		CampPVP2023_TopList_ResultB:SetProperty("Image", g_BlueScoreImage[nBlueScore])
		if nRedScore > nBlueScore then
			CampPVP2023_TopList_PlayerA_Win:Show()
			CampPVP2023_TopList_PlayerB_Win:Show()
			CampPVP2023_TopList_PlayerA_Win:SetProperty("Image", g_ResultImage[1])
			CampPVP2023_TopList_PlayerB_Win:SetProperty("Image", g_ResultImage[2])
		elseif nBlueScore > nRedScore then
			CampPVP2023_TopList_PlayerA_Win:Show()
			CampPVP2023_TopList_PlayerB_Win:Show()
			CampPVP2023_TopList_PlayerA_Win:SetProperty("Image", g_ResultImage[2])
			CampPVP2023_TopList_PlayerB_Win:SetProperty("Image", g_ResultImage[1])
		elseif nRedScore == nBlueScore and (nGameOverHaveFlagCamp == 1 or nGameOverHaveFlagCamp == 2) then
			if nGameOverHaveFlagCamp == 1 then
				CampPVP2023_TopList_PlayerA_Win:Show()
				CampPVP2023_TopList_PlayerB_Win:Show()
				CampPVP2023_TopList_PlayerA_Win:SetProperty("Image", g_ResultImage[1])
				CampPVP2023_TopList_PlayerB_Win:SetProperty("Image", g_ResultImage[2])
				g_NowRedFlagList[nRedScore+1]:Show()
			else
				CampPVP2023_TopList_PlayerA_Win:Show()
				CampPVP2023_TopList_PlayerB_Win:Show()
				CampPVP2023_TopList_PlayerA_Win:SetProperty("Image", g_ResultImage[2])
				CampPVP2023_TopList_PlayerB_Win:SetProperty("Image", g_ResultImage[1])
				g_NowBlueFlagList[nBlueScore+1]:Show()
			end
		else
			CampPVP2023_TopList_PlayerA_Win:Show()
			CampPVP2023_TopList_PlayerB_Win:Show()
			CampPVP2023_TopList_PlayerA_Win:SetProperty("Image", g_ResultImage[3])
			CampPVP2023_TopList_PlayerB_Win:SetProperty("Image", g_ResultImage[3])
		end
		CampPVP2023_TopList_Quit:Show()
		CampPVP2023_TopList_Show()
		CampPVP2023_TopList_Close:Hide()
    end
end -- end func CampPVP2023_TopList_OnEvent()

-- m£t biên cam ch¸u v¸ trí
function CampPVP2023_TopList_UnifiedPos()
    if (this:IsVisible()) then
        if (CampPVP2023_TopList_UnifiedPosition ~= nil) then
            CampPVP2023_TopList_Frame:SetProperty("UnifiedPosition", CampPVP2023_TopList_UnifiedPosition)
        end
    end
end -- end func CampPVP2023_TopList_UnifiedPos()

function CampPVP2023_TopList_Show()
    if (not this:IsVisible()) then
        this:Show()
    end
end -- end func CampPVP2023_TopList_Show()

function CampPVP2023_TopList_Hide()
	CampPVP2023_TopList_CurCamp = 0
	g_Pages = 1
    this:Hide()
end -- end func CampPVP2023_TopList_Hide()

-- ðóng cØa cái nút ði¬m ðánh sñ ki®n
function CampPVP2023_TopList_Close_Clicked()
    CampPVP2023_TopList_Hide()
end  -- end func CampPVP2023_TopList_Close_Clicked()

-- t¯ng, liêu tr§n doanh cái nút ði¬m ðánh sñ ki®n
-- tham s¯: 1: T¯ng  2: Liêu
function CampPVP2023_TopList_Icon_Clicked(songliaoCamp)
	CampPVP2023_TopList_CurCamp = songliaoCamp
    if (songliaoCamp == 1) then
        CampPVP2023_TopList_PlayerA_Icon:SetCheck(1)
        CampPVP2023_TopList_PlayerB_Icon:SetCheck(0)

    elseif (songliaoCamp == 2) then
        CampPVP2023_TopList_PlayerB_Icon:SetCheck(1)
        CampPVP2023_TopList_PlayerA_Icon:SetCheck(0)

    else
        CampPVP2023_TopList_PlayerA_Icon:SetCheck(0)
        CampPVP2023_TopList_PlayerB_Icon:SetCheck(0)

        -- tham s¯ tr§n doanh không ðúng
        return
    end
	CampPVP2023_TopList_FreshButtonClicked()

end -- end func CampPVP2023_TopList_Icon_Clicked()

-- ðÑng hàng thÑ bäng näy sinh cái m¾i cái nút sñ ki®n
function CampPVP2023_TopList_FreshButtonClicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SyncRankList")
		Set_XSCRIPT_ScriptID(CampPVP2023_TopList_ServerScriptId)
		Set_XSCRIPT_Parameter(0, 1)
		Set_XSCRIPT_Parameter(1, CampPVP2023_TopList_CurCamp)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end -- end func CampPVP2023_TopList_FreshButtonClicked()

-- r¶i ði cái nút sñ ki®n
function CampPVP2023_TopList_LeaveButtonClicked()

    Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnGoBackToRestRoom")
		Set_XSCRIPT_ScriptID(CampPVP2023_TopList_ServerScriptId)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end -- end func CampPVP2023_TopList_FreshButtonClicked()

-- thß·ng cho tri¬n lãm cái nút
function CampPVP2023_TopList_Prize_Clicked()
    -- PushEvent("ZYPVP_SHOW_AWARD")
end -- end func CampPVP2023_TopList_Prize_Clicked()

-- bi¬u hi®n ðÑng hàng thÑ bäng
function CampPVP2023_TopList_ShowRankList()
	-- PushDebugMessage("!!!")
	local myCamp = ZYPVP_RankList:Lua_ZYPVPVGetMyCamp()
	if CampPVP2023_TopList_CurCamp == 0 then
		CampPVP2023_TopList_CurCamp = myCamp
	else
		myCamp = CampPVP2023_TopList_CurCamp
	end
    
    if (myCamp <= 0) then
        return
    end
    if (myCamp ~= CampPVP2023_TopList_Camp_Red and myCamp ~= CampPVP2023_TopList_Camp_Blue) then
        return
    end
	
	

    if (myCamp == CampPVP2023_TopList_Camp_Red) then
        CampPVP2023_TopList_PlayerA_Icon:SetCheck(1)
        CampPVP2023_TopList_PlayerB_Icon:SetCheck(0)
		
		CampPVP2023_White_IsEnemy:Hide()
		CampPVP2023_Black_IsEnemy:Show()
		CampPVP2023_White_IsMe:Show()
		CampPVP2023_Black_IsMe:Hide()
		
    elseif (myCamp == CampPVP2023_TopList_Camp_Blue) then
        CampPVP2023_TopList_PlayerA_Icon:SetCheck(0)
        CampPVP2023_TopList_PlayerB_Icon:SetCheck(1)
		CampPVP2023_White_IsEnemy:Show()
		CampPVP2023_Black_IsEnemy:Hide()
		CampPVP2023_White_IsMe:Hide()
		CampPVP2023_Black_IsMe:Show()
    end

    CampPVP2023_TopList_UpdateRankList(myCamp)
end -- end CampPVP2023_TopList_ShowRankList()

-- näy sinh cái m¾i ðÑng hàng thÑ bäng
function CampPVP2023_TopList_UpdateRankList(campId)
    if (not this:IsVisible()) then
        return
    end
	
    if (campId == CampPVP2023_TopList_Camp_Red) then
        CampPVP2023_TopList_PlayerA_Icon:SetCheck(1)
        CampPVP2023_TopList_PlayerB_Icon:SetCheck(0)
    elseif (campId == CampPVP2023_TopList_Camp_Blue) then
        CampPVP2023_TopList_PlayerB_Icon:SetCheck(1)
        CampPVP2023_TopList_PlayerA_Icon:SetCheck(0)
    else
        CampPVP2023_TopList_PlayerA_Icon:SetCheck(0)
        CampPVP2023_TopList_PlayerB_Icon:SetCheck(0)

        -- tham s¯ tr§n doanh không ðúng
        return
    end
	for i=1,5 do
		g_RedFlagList[i]:Hide()
	end
	local nRedScore = DataPool:GetPlayer_IntData(111)
	local nBlueScore = DataPool:GetPlayer_IntData(112)
	for i = 1, nRedScore do 
		g_RedFlagList[i]:Show()
	end
	for i = 1, nBlueScore do 
		g_BlueFlagList[i]:Show()
	end
	CampPVP2023_TopList_ResultA:SetProperty("Image", g_RedScoreImage[nRedScore])
	CampPVP2023_TopList_ResultB:SetProperty("Image", g_BlueScoreImage[nBlueScore])

    -- bän ghi chép trß¾c m£t bi¬u hi®n tr§n doanh
    CampPVP2023_TopList_CurCamp = campId

    local myGuid = Player:GetGUID()
    local myRank = -1

    -- thu hoÕch tr§n doanh ðÑng hàng thÑ bäng
    local listCount = 0
    local rankList = {}
    for i=1, CampPVP2023_TopList_CampPlayerNum_Max, 1 do
        local ret, guid, _, score, damage, damageAfford, damageDefend, cure, kill, maxkill, continuityKillNum, flagNum = ZYPVP_RankList:ZYPVPGetScoreData(campId, i-1)
        if (ret > 0) then
            listCount = listCount + 1
            rankList[listCount] = {}
			rankList[listCount].guid = guid
            rankList[listCount].name = g_NameList[i]
            rankList[listCount].score = score
            rankList[listCount].damage = damage
            rankList[listCount].damageafford = damageAfford
            rankList[listCount].damagedefend = damageDefend
            rankList[listCount].cure = cure
            rankList[listCount].kill = kill
			rankList[listCount].continuityKillNum = continuityKillNum
            rankList[listCount].maxkill = maxkill
			rankList[listCount].flagNum = flagNum
        end
    end -- end for
	-- PushDebugMessage("!DataPool:GetPlayer_IntData(iNum + 200)!       " ..tostring(DataPool:GetPlayer_IntData(200)))

	-- ð±i m¾i ðÑng hàng thÑ bäng
	for i=1,5 do
		g_CampPVP2023_TopList_AItem.All[i]:Hide()
		local nIndex = (g_Pages - 1) + i
		if listCount >= nIndex and rankList[nIndex].score >= CampPVP2023_TopList_Ranklist_ScoreLimit then
			g_CampPVP2023_TopList_AItem.All[i]:Show()
			-- tång thêm ðÑng hàng thÑ bäng bi¬u hÕng
			if nIndex >= 1 and nIndex <= 3 then
				g_CampPVP2023_TopList_AItem.Rank[i]:Hide()              -- ??
				g_CampPVP2023_TopList_AItem.RankImg[i]:Show()                  -- ??
				g_CampPVP2023_TopList_AItem.RankImg[i]:SetProperty("Image", g_RankImage[nIndex])
			else
				g_CampPVP2023_TopList_AItem.Rank[i]:Show()                -- ??
				g_CampPVP2023_TopList_AItem.Rank[i]:SetText(nIndex)                  -- ??
				g_CampPVP2023_TopList_AItem.RankImg[i]:Hide()                  -- ??
			end
			g_CampPVP2023_TopList_AItem.Name[i]:SetText(rankList[nIndex].name)                            -- ???
			g_CampPVP2023_TopList_AItem.Kill[i]:SetText(tostring(rankList[nIndex].kill))                  -- ??
			g_CampPVP2023_TopList_AItem.Damage[i]:SetText(tostring(rankList[nIndex].continuityKillNum))              -- ??
			g_CampPVP2023_TopList_AItem.Treat[i]:SetText(tostring(rankList[nIndex].maxkill))                 -- ??
			g_CampPVP2023_TopList_AItem.Hurt[i]:SetText(tostring(rankList[nIndex].damage))          -- ??
			g_CampPVP2023_TopList_AItem.AvoidInjury[i]:SetText(tostring(rankList[nIndex].cure))   -- ????
			g_CampPVP2023_TopList_AItem.OtherScore[i]:SetText(tostring(rankList[nIndex].flagNum))   -- 
			g_CampPVP2023_TopList_AItem.AllScore[i]:SetText(tostring(rankList[nIndex].score))                    -- ???
		end
	end
    
	local myCamp = ZYPVP_RankList:Lua_ZYPVPVGetMyCamp()
	
	local ret, myrank, myname, myscore, mydamage, mydamageAfford, mydamageDefend, mycure, mykill, maxkill, myContinuityKillNum, myflagNum = ZYPVP_RankList:ZYPVPGetMyScoreData()

    -- chính mình vi tích phân s¯ li®u
    if (myCamp ~= campId) then
        -- không phäi chính mình tr§n doanh  không hi®n th¸ chính mình s¯ li®u
        CampPVP2023_TopList_AItem_MyClient:Hide()
    else
        -- là chính mình tr§n doanh  bi¬u hi®n chính mình s¯ li®u
        CampPVP2023_TopList_AItem_MyClient:Show()

        if (myrank > 0 and myscore >= CampPVP2023_TopList_Ranklist_ScoreLimit ) then
			if myrank > 3 then
				CampPVP2023_TopList_AItem_MyRank:SetText(tostring(myrank))
				CampPVP2023_TopList_AItem_MyRank:Show()
				CampPVP2023_TopList_AItem_MyRankImg:Hide()
			else
				CampPVP2023_TopList_AItem_MyRankImg:SetProperty("Image", g_RankImage[myrank])
				CampPVP2023_TopList_AItem_MyRank:Hide()
				CampPVP2023_TopList_AItem_MyRankImg:Show()
			end
        else
            CampPVP2023_TopList_AItem_MyRank:SetText("-")
			CampPVP2023_TopList_AItem_MyRank:Show()
			CampPVP2023_TopList_AItem_MyRankImg:Hide()
        end
        CampPVP2023_TopList_AItem_MyName:SetText(myname)
        CampPVP2023_TopList_AItem_MyKill:SetText(tostring(mykill))
        CampPVP2023_TopList_AItem_MyDamage:SetText(tostring(myContinuityKillNum))
        CampPVP2023_TopList_AItem_MyTreat:SetText(tostring(maxkill))
        CampPVP2023_TopList_AItem_MyHurt:SetText(tostring(mydamage))
        CampPVP2023_TopList_AItem_MyAvoidInjury:SetText(tostring(mycure))
        CampPVP2023_TopList_AItem_MyOtherScore:SetText(tostring(myflagNum))
        CampPVP2023_TopList_AItem_MyAllScore:SetText(tostring(myscore))
    end
end -- end func CampPVP2023_TopList_UpdateRankList()

function CampPVP2023_TopList_SliderChanged()
	local tmp
	tmp = CampPVP2023_TopList_List:GetPosition() + 1
	tmp = math.floor(tmp + 0.5)
	if tmp ~= g_Pages then
		g_Pages = tmp
		CampPVP2023_TopList_UpdateRankList(CampPVP2023_TopList_CurCamp)
	end
end
--ZongMenPata.lua
--Prizedùng ðªn ðÕi lßþng không ð±i
local g_MAX_LEVEL = 100 --?da??
local g_MyLevel = -1 --
local g_MyZMLevel = -1 --

--Prizedùng toàn cøc lßþng biªn ð±i
local g_ZongMenPata_Frame_UnifiedPosition;

local g_IconButton ={}

local g_LevelPrizeinfo = {}

local g_TitleShowItemId = {
	[40] = 39924488,
	[50] = 39924502,
	[60] = 39924503,
	[70] = 39924504,
	[80] = 39924489,
	[90] = 39924489,
	[100] = 39924489,
}

local g_ShengMingShowItemId = {
	[80] = 39924492,
	[100] = 39924493,
}


--===============================================
-- PreLoad()
--===============================================
function ZongMenPata_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)		--????
	this:RegisterEvent("ADJEST_UI_POS",false)				-- ???????????
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	-- ??????????
end

--===============================================
-- OnEvent()
--===============================================
function ZongMenPata_OnEvent(event)
	if event == "HIDE_ON_SCENE_TRANSED" then
		ZongMenPata_OnClose()
	elseif event == "ADJEST_UI_POS" then
		ZongMenPata_OnResetPos()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		ZongMenPata_OnResetPos()	
	
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 2023093012) then	--??????
	
		local nMyLevel = DataPool:LuaFnGetZongMenData("ZONEMENMYLEVEL") --??Level
		local nMyZMLevel =  DataPool:LuaFnGetZongMenData("ZONGMENLEVEL") --??Level
		ZongMenPata_Updata(nMyLevel,nMyZMLevel)
		g_MyZMLevel = nMyZMLevel
		g_MyLevel = nMyLevel + 1
		if g_MyLevel > g_MAX_LEVEL then
			g_MyLevel = g_MAX_LEVEL
		end

	elseif event == "UI_COMMAND" and (tonumber(arg0) == 998633007) then	--??????
	
		local bIsShowHotPoint = Get_XParam_INT(0)	
		if bIsShowHotPoint == 1 then
			ZongMenPata_Btn1_BtnTips:Show()
		else
			ZongMenPata_Btn1_BtnTips:Hide()
		end
		
	end
end



function ZongMenPata_OnLoad()
	g_ZongMenPata_Frame_UnifiedPosition = ZongMenPata_Frame:GetProperty("UnifiedPosition")
	g_IconButton[1] = ZongMenPata_Item1
	g_IconButton[2] = ZongMenPata_Item2
	g_IconButton[3] = ZongMenPata_Item3
	g_IconButton[4] = ZongMenPata_Item4
	g_IconButton[5] = ZongMenPata_Item5
	-- g_IconButton[6] = ZongMenPata_Item6
	-- g_IconButton[7] = ZongMenPata_Item7
end


function ZongMenPata_Updata(nMyLevel, nMyZMLevel)
	if nMyLevel < g_MAX_LEVEL then
		nMyLevel = nMyLevel + 1
	end
	if nMyLevel >= 100 then
		nMyLevel = 100
	end
	local nReward = {-1,-1,-1,-1,-1}
	local nRewardNum = {-1,-1,-1,-1,-1}
	local szBossImage, szSceneImage, szChallengeInfo
	szBossImage, szSceneImage, szChallengeInfo, nReward[1], nReward[2], nReward[3], nReward[4], nReward[5], nRewardNum[1], nRewardNum[2], nRewardNum[3], nRewardNum[4], nRewardNum[5] =  DataPool:GetZMPTUiInfo(nMyLevel)
	ZongMenPata_BossImg:SetProperty("Image", szBossImage)
	ZongMenPata_SceneImg:SetProperty("Image", szSceneImage)
	local bIsShowZMTitle = 0
	local bIsShowTitle = 0
	local bIsShowShengMingTitle = 0
	for i = 1, 5 do
		if i <= 5 and nReward[i] ~= nil and nReward[i] ~= -1 then
			local theAction = nil
			theAction = DataPool:CreateBindActionItemForShow(nReward[i],nRewardNum[i])
			if theAction:GetID() ~= 0  then
				g_IconButton[i]:SetActionItem(theAction:GetID())
				g_IconButton[i]:Show()
			else
				g_IconButton[i]:Hide()
			end
		-- elseif g_TitleShowItemId[nMyLevel] ~= nil and bIsShowTitle == 0 then
			-- local theAction = nil
			-- theAction = DataPool:CreateBindActionItemForShow(g_TitleShowItemId[nMyLevel],1)
			-- bIsShowTitle = 1
			-- if theAction:GetID() ~= 0  then
				-- g_IconButton[i]:SetActionItem(theAction:GetID())
				-- g_IconButton[i]:Show()
			-- else
				-- g_IconButton[i]:Hide()
			-- end
		-- elseif g_ShengMingShowItemId[nMyLevel] ~= nil and bIsShowShengMingTitle == 0 then
			-- local theAction = nil
			-- theAction = DataPool:CreateBindActionItemForShow(g_ShengMingShowItemId[nMyLevel],1)
			-- bIsShowShengMingTitle = 1
			-- if theAction:GetID() ~= 0  then
				-- g_IconButton[i]:SetActionItem(theAction:GetID())
				-- g_IconButton[i]:Show()
			-- else
				-- g_IconButton[i]:Hide()
			-- end
		else
			g_IconButton[i]:Hide()
		end
	end
	local szNPCName, nSceneId, PosX, PosZ, nLimitZMLevel = DataPool:GetZMPTUiGoToInfo(nMyLevel)
	ZongMenPata_Level:SetText("#cfff263"..szChallengeInfo.." (Äi "..nMyLevel..")")
	if nMyZMLevel < nLimitZMLevel then
		ZongMenPata_Btn2_Text:SetText("#cfff263C¥n c¤p ð® tØ "..nLimitZMLevel)
		ZongMenPata_Btn2_Text:Show()
	else
		ZongMenPata_Btn2_Text:Hide()
	end
	this:Show()
end


function ZongMenPata_Help_Clicked()
	-- mßþn mµt chút ngß¶i khác thông ðÕo
	PushEvent("CCSHOP_HELP", 201)
end

--ti¬u ði¬m ðö
function ZongMenPata_UpdateRedPointUI()

end


function ZongMenPata_GoTo()
	if g_MyLevel == -1 then
		return 
	end
	
	local nLevel = Player:GetData("LEVEL")
    if nLevel < 60  then        
		PushDebugMessage("#{ZMPT_230629_10}")
		return
    end

	
	local szNPCName, nSceneId, PosX, PosZ, nLimitZMLevel = DataPool:GetZMPTUiGoToInfo(g_MyLevel)
	if g_MyZMLevel < nLimitZMLevel then
		PushDebugMessage("#{ZMPT_230629_12}")
		return 
	end
	AutoRuntoTargetExWithName(PosX, PosZ, nSceneId, szNPCName)
	--PushDebugMessage("xin ði trß¾c #{SERVER_SCENE_". . NSceneId. . "}(". . PosX. . ", ". . PosZ. . ")ch² tiªn hành khiêu chiªn")
end

function ZongMenPata_OnHide()
	
end

function ZongMenPata_OpenAward()
	if IsWindowShow("ZongMenPata_Award") then
		CloseWindow("ZongMenPata_Award", true)
		return
	end
	PushEvent("UI_COMMAND",998633005)
end


function ZongMenPata_OnClose()
	this:Hide()
	-- if IsWindowShow("ZongMenPata_Award") then
		-- CloseWindow("ZongMenPata_Award", true)
	-- end
end


function ZongMenPata_CloseClicked()
	ZongMenPata_OnClose()
	
end

function ZongMenPata_OnResetPos()
	ZongMenPata_Frame:SetProperty("UnifiedPosition", g_ZongMenPata_Frame_UnifiedPosition)
end

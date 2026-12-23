-- ZNQ_ChouJiang_Btn ð¥y nåm Khánh ±n · tuyªn  ti¬u bän ð° m£t biên  2022-7-4 lishilong
-- !!!reloadscript =ZNQ_ChouJiang_Btn
--

local g_ZNQ_ChouJiang_Btn_Frame_UnifiedPosition
local MAX_OBJ_DISTANCE 		= 3.0
local g_nObjCaredIDClient 	= -1
local g_nServerObjID 		= -1
local bCaredItem 			= 0
local bCaredObj 			= 0
local bCaredMoney 			= 0
local bCaredYuanBao			= 0
local g_nComfirmParam1		= 0

-- tr×u thß·ng ba thÑ
local g_nMaxRewardWave		= 3
-- thß·ng cho c¤p b§c
local g_nMaxRewardLevel		= 3

local g_nCurPageIndex		= 1

local g_nHuoDongDayStep		= 0
local g_nStartFlag			= 0
local g_nGetedFlag			= 0
local g_nDownTick			= 0
local g_nServerHourToSecond	= 0
local g_tJoinRewardInfo		= {0, 0, 0}
local g_tHaveRewardInfo		= {0, 0, 0}
local g_tGetedRewardInfo	= {0, 0, 0}
-- ¤n 10 tiªn chª v¸ t°n  th¤p v¸ b¡t ð¥u  1  lînh khoán ði¬m ðö; 2-4  tham dñ ði¬m ðö; 5-7  lînh thß·ng ði¬m ðö  
local g_tHotPointInfo		= {0, 0, 0, 0, 0, 0, 0}

local g_nLastSyncServerTime	= 0

-- ðúng gi¶ khí  ð½n v¸ ms
local g_nTimerTickTime		= 1 * 1000

-- tñ ðµng näy sinh cái m¾i
local g_nAutoRefreshStep	= 0
local g_nLastRefreshTime	= 0
-- local g_tabAutoRefreshInfo	= 
-- {
-- 	[1] = 180000,
-- 	[2] = 210000,
-- 	[3] = 210900,
-- 	[4] = 211006,
-- 	[5] = 211900,
-- 	[6] = 212006,
-- 	[7] = 212900,
-- 	[8] = 213006,
-- }

-- tñ ðµng näy sinh cái m¾i th¶i gian  ð½n v¸ s
local g_nAutoRefreshTime 	= 60

-- · tuyªn Tickth§t th¶i trß¾c th¶i gian ðoÕn  [g_nDownTickStart, g_nDownTickEnd)
local g_nDownTickStart		= 180000
local g_nDownTickEnd		= 210000

-- tr×u thß·ng lúc nào cûng gian ðoÕn  [g_nRewardTimeStart, g_nRewardTimeEnd]
local g_nRewardTimeStart	= 210000
local g_nRewardTimeEnd		= 223000

local g_tabRewardStepInfo	= 
{
	[1] = {nCanTicketStartTime = 210000, nCanTicketEndTime = 212900, nWaitEndTime = 213006, nRewardTimeMinute = 30, },
	[2] = {nCanTicketStartTime = 213000, nCanTicketEndTime = 215900, nWaitEndTime = 220006, nRewardTimeMinute = 60, },
	[3] = {nCanTicketStartTime = 220000, nCanTicketEndTime = 222900, nWaitEndTime = 223006, nRewardTimeMinute = 30, },
}

--=========================================================
-- PreLoad
--=========================================================
function ZNQ_ChouJiang_Btn_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")
	if 1 == bCaredItem then
		this:RegisterEvent("PACKAGE_ITEM_CHANGED")
	end
	if 1 == bCaredMoney then
		this:RegisterEvent("UNIT_MONEY")
		this:RegisterEvent("MONEYJZ_CHANGE")
	end
	if 1 == bCaredYuanBao then
		this:RegisterEvent("UPDATE_YUANBAO")
	end
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

	this:RegisterEvent("ANN_ONLINE_MINIMAP_UI_OPEN")
    this:RegisterEvent("ANN_ONLINE_MINIMAP_UI_REFRESH")
    this:RegisterEvent("ANN_ONLINE_MINIMAP_UI_CLOSE")
end

--=========================================================
-- OnLoad
--=========================================================
function ZNQ_ChouJiang_Btn_OnLoad()
	g_ZNQ_ChouJiang_Btn_Frame_UnifiedPosition = ZNQ_ChouJiang_Btn_Frame:GetProperty("UnifiedPosition")

	-- ZNQ_ChouJiang_Btn_OK_Button : SetEvent("Clicked", "ZNQ_ChouJiang_Btn_ConfirmClick()")
end

--=========================================================
-- OnEvent
--=========================================================
function ZNQ_ChouJiang_Btn_OnEvent(event)
	if event == "ANN_ONLINE_MINIMAP_UI_CLOSE" then

		-- PushDebugMessage("ANN_ONLINE_MINIMAP_UI_CLOSE")

		if this:IsVisible() then
			ZNQ_ChouJiang_Btn_OnClose()
		end

	elseif ( event == "ANN_ONLINE_MINIMAP_UI_OPEN" ) then
		-- bi¬u hi®n m£t biên
		-- vì giäi quyªt m£t biên b¸ che v¤n ð«, trß¾c ðem m£t biên ðóng
		-- if this:IsVisible() then
		-- 	ZNQ_ChouJiang_Btn_OnClose()
		-- end

		-- PushDebugMessage("ANN_ONLINE_MINIMAP_UI_OPEN")

		ZNQ_ChouJiang_Btn_Reset()
		ZNQ_ChouJiang_Btn_Frame_On_ResetPos()
		this:Show()
		-- ZNQ_ChouJiang_Btn_InitTimer()
		ZNQ_ChouJiang_Btn_ParamInit()
		ZNQ_ChouJiang_Btn_MoneyUpdate()
		ZNQ_ChouJiang_Btn_YuanBaoUpdate()
		ZNQ_ChouJiang_Btn_Update(1)

	elseif ( event == "ANN_ONLINE_MINIMAP_UI_REFRESH" ) then

		-- PushDebugMessage("ANN_ONLINE_MINIMAP_UI_REFRESH")

		if this:IsVisible() then
			ZNQ_ChouJiang_Btn_ParamInit()
			ZNQ_ChouJiang_Btn_Update(0)
		end

	-- ============================================
	-- thông døng ån kh¾p
	elseif ( event == "OBJECT_CARED_EVENT" ) and 1 == bCaredObj then
		if(tonumber(arg0) ~= g_nObjCaredIDClient) then
			return
		end
		-- nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			-- ðóng cØa m£t biên
			ZNQ_ChouJiang_Btn_OnClose()
		end	

	-- v§t ph¦m thay ð±i
	elseif ( event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() and 1 == bCaredItem ) then
		-- näy sinh cái m¾i m£t biên
		if this:IsVisible() then
			ZNQ_ChouJiang_Btn_Update(0)
		end

	-- ti«n tài thay ð±i
	elseif (event == "UNIT_MONEY" or event == "MONEYJZ_CHANGE") and 1 == bCaredMoney then
		ZNQ_ChouJiang_Btn_MoneyUpdate()

	-- nguyên bäo thay ð±i
	elseif event == "UPDATE_YUANBAO" and 1 == bCaredYuanBao then
		ZNQ_ChouJiang_Btn_YuanBaoUpdate()

	elseif event == "HIDE_ON_SCENE_TRANSED" then
		if DataPool:Lua_IsInTServer() == 1 then		
			ZNQ_ChouJiang_Btn_OnClose()
		end
	
	elseif (event == "ADJEST_UI_POS" ) then
		ZNQ_ChouJiang_Btn_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ZNQ_ChouJiang_Btn_Frame_On_ResetPos()
	end
end

--=========================================================
-- m¾i b¡t ð¥u hoá ðúng gi¶ khí
--=========================================================
-- function ZNQ_ChouJiang_Btn_InitTimer()
-- 	if this:IsVisible() then
-- 		KillTimer( "ZNQ_ChouJiang_Btn_OnTimer()" )
-- 		SetTimer("ZNQ_ChouJiang_Btn", "ZNQ_ChouJiang_Btn_OnTimer()", g_nTimerTickTime)
-- 	end
-- end

--=========================================================
-- ðúng gi¶ khí ån kh¾p
--=========================================================
-- function ZNQ_ChouJiang_Btn_OnTimer()
-- 	if this:IsVisible() then
-- 		-- hoÕt ðµng cùng ngày
-- 		if 2 == g_nHuoDongDayStep then
-- 			-- träi qua hµ khách ðoan tñ ki¬m tra phøc vø khí giây cách thÑc th¶i gian  = khi  * 10000 + phân  * 100 +  giây
-- 			local nCurServerSecondTime = tonumber(DataPool:GetServerMinuteTime())
-- 			-- träi qua hµ khách ðoan tñ ki¬m tra phøc vø khí ANSIth¶i gian
-- 			local nCurServerANSITime = tonumber(DataPool:LuaGetCurrentServerTime())

-- 			local bNeedRefresh = 0

-- 			-- m¾i b¡t ð¥u hoá l¥n trß¾c näy sinh cái m¾i th¶i gian
-- 			if 0 == g_nLastRefreshTime then
-- 				g_nLastRefreshTime = nCurServerANSITime
-- 			end

-- 			-- tính toán ð£c thù näy sinh cái m¾i step
-- 			local nCurAutoRefreshStep = 0
-- 			local nTotalStep = table.getn(g_tabAutoRefreshInfo)
-- 			for i = 1, nTotalStep do
-- 				if nCurServerSecondTime > g_tabAutoRefreshInfo[i] then
-- 					nCurAutoRefreshStep = i
-- 				end
-- 			end

-- 			-- ki¬m tra ðo lß¶ng hay không gây ra ð£c thù näy sinh cái m¾i
-- 			if nCurAutoRefreshStep > g_nAutoRefreshStep then
-- 				bNeedRefresh = 1
-- 				g_nAutoRefreshStep = nCurAutoRefreshStep
-- 				g_nLastRefreshTime = nCurServerANSITime
-- 			end

-- 			-- ki¬m tra ðo lß¶ng hay không gây ra m²i phút tñ ðµng näy sinh cái m¾i
-- 			if nCurServerANSITime - g_nLastRefreshTime >= g_nAutoRefreshTime then
-- 				bNeedRefresh = 1
-- 				g_nLastRefreshTime = nCurServerANSITime
-- 			end

-- 			if 1 == bNeedRefresh then
-- 				-- ZNQ_ChouJiang_Btn_Update(0)
-- 				-- 1 AskOpenMainUI  thïnh c¥u Tá Khai chü m£t biên; 2 AskRefreshAllUI  thïnh c¥u näy sinh cái m¾i t¤t cä m£t biên; 3 OnGetTicket  lînh hoÕt ðµng khoán; 
-- 				-- 4 OnSubmitTicket(nSelectedStep)  ð® trình hoÕt ðµng khoán; 5 OnGetReward(nSelectedStep)  lînh thß·ng cho; 
-- 				-- 6 OnClickHelp  trþ giúp; 7 OnHotPointClicked(nSelectedStep)  tiêu tr× ði¬m ðö sñ ki®n (tham dñ tr×u thß·ng ði¬m ðánh phân trang ký)
-- 				-- PushDebugMessage("ZNQ_ChouJiang_Btn_OnTimer 1 == bNeedRefresh")

-- 				Clear_XSCRIPT()
-- 					Set_XSCRIPT_Function_Name( "OnUIEvent" )
-- 					Set_XSCRIPT_ScriptID(791050)
-- 					Set_XSCRIPT_Parameter(0, 2)								
-- 					Set_XSCRIPT_ParamCount(1)
-- 				Send_XSCRIPT()
-- 			end
-- 		end
		
-- 	else
-- 		KillTimer( "ZNQ_ChouJiang_Btn_OnTimer()" )
-- 	end
-- end

--=========================================================
-- m£t biên tham s¯ m¾i b¡t ð¥u hoá
--=========================================================
function ZNQ_ChouJiang_Btn_ParamInit()

	-- ti«n ba tham s¯ phøc vø khí døng, hµ khách ðoan theo ð® 4 cái tham s¯ b¡t ð¥u hoãn t°n
	-- LuaFnOperateAnnOnlineUI(sceneId, selfId, x791050_g_nHuoDongRewardDay, nMainUIOpType, bShowMiniMapUI, nHuoDongDayStep, nStartFlag, nGetedFlag, nDownTick, nJoinRewardInfo, nHaveRewardInfo, nGetedRewardInfo, nSimpleHotPointInfo, 0, 0)

	-- PushDebugMessage("ZNQ_ChouJiang_Btn_ParamInit")

	g_nHuoDongDayStep			= DataPool:Lua_GetAnnINTParamByIndex(3)
	g_nStartFlag				= DataPool:Lua_GetAnnINTParamByIndex(4)
	g_nGetedFlag				= DataPool:Lua_GetAnnINTParamByIndex(5)
	g_nDownTick					= DataPool:Lua_GetAnnINTParamByIndex(6) 
	local nJoinRewardInfo		= DataPool:Lua_GetAnnINTParamByIndex(7)
	local nHaveRewardInfo		= DataPool:Lua_GetAnnINTParamByIndex(8)
	local nGetedRewardInfo		= DataPool:Lua_GetAnnINTParamByIndex(9)
	local nSimpleHotPointInfo	= DataPool:Lua_GetAnnINTParamByIndex(10)
	g_nServerHourToSecond		= DataPool:Lua_GetAnnINTParamByIndex(11)

	local nTempValue = 0

	nTempValue = nJoinRewardInfo
	for i = 1, g_nMaxRewardWave do
		g_tJoinRewardInfo[i] = math.mod(nTempValue, 10)
		nTempValue = math.floor(nTempValue / 10)
	end

	nTempValue = nHaveRewardInfo
	for i = 1, g_nMaxRewardWave do
		g_tHaveRewardInfo[i] = math.mod(nTempValue, 10)
		nTempValue = math.floor(nTempValue / 10)
	end

	nTempValue = nGetedRewardInfo
	for i = 1, g_nMaxRewardWave do
		g_tGetedRewardInfo[i] = math.mod(nTempValue, 10)
		nTempValue = math.floor(nTempValue / 10)	
	end

	-- ¤n 10 tiªn chª v¸ t°n  th¤p v¸ b¡t ð¥u  1  lînh khoán ði¬m ðö; 2-4  tham dñ ði¬m ðö; 5-7  lînh thß·ng ði¬m ðö  
	nTempValue = nSimpleHotPointInfo
	for i = 1, table.getn(g_tHotPointInfo) do
		g_tHotPointInfo[i] = math.mod(nTempValue, 10)
		nTempValue = math.floor(nTempValue / 10)	
	end

	-- träi qua hµ khách ðoan tñ ki¬m tra phøc vø khí ANSIth¶i gian
	g_nLastSyncServerTime = tonumber(DataPool:LuaGetCurrentServerTime())

end

--=========================================================
-- m£t biên ð±i m¾i
--=========================================================
-- !!!reloadscript =ZNQ_ChouJiang_Btn
function ZNQ_ChouJiang_Btn_Update(bOpen)

	-- PushDebugMessage("ZNQ_ChouJiang_Btn_Update")

	-- nh§n ðßþc hoÕt ðµng giai ðoÕn tin tÑc  1 c¦n  tri¬n lãm m£t biên giai ðoÕn; 2  tr×u thß·ng cùng ngày; 3  tr×u thß·ng qua ði khä lînh thß·ng giai ðoÕn; -1  chßa m· ra hoÕt ðµng; -2  hoÕt ðµng kªt thúc ngày ð¥u tiên; -3  hoÕt ðµng ðã kªt thúc;
	-- tñ ki¬m tra ðóng cØa
	if g_nHuoDongDayStep < 0 then
		-- PushDebugMessage("g_nHuoDongDayStep < 0")
		ZNQ_ChouJiang_Btn_OnClose()	
	end

	-- phª kh±ng ki®n che d¤u
	-- ZNQ_ChouJiang_Btn_Animate : Hide()

	-- ði¬m ðö ån kh¾p
	local nSimpleHotPointInfo	= DataPool:Lua_GetAnnINTParamByIndex(10)
	if nSimpleHotPointInfo > 0 then
		ZNQ_ChouJiang_Btn_Tips : Show()
		ZNQ_ChouJiang_Btn_Animate : Show()
	else
		ZNQ_ChouJiang_Btn_Tips : Hide()
		ZNQ_ChouJiang_Btn_Animate : Hide()
	end
	
	-- thu hoÕch lßÞng chüng phøc vø khí th¶i trß¾c th¶i gian
	-- träi qua hµ khách ðoan tñ ki¬m tra phøc vø khí ANSIth¶i gian
	local nCurServerANSITime = tonumber(DataPool:LuaGetCurrentServerTime())
	-- träi qua hµ khách ðoan tñ ki¬m tra phøc vø khí giây cách thÑc th¶i gian  = khi  * 10000 + phân  * 100 +  giây
	-- local nCurServerSecondTime = tonumber(DataPool:GetServerMinuteTime())
	local nCurServerSecondTime = g_nServerHourToSecond

	local nCurSecond = math.mod(nCurServerSecondTime, 100 )
	local nTempValueTime = math.floor(nCurServerSecondTime / 100 )

	local nCurMinute= math.mod(nTempValueTime, 100 )
	local nCurHour = math.floor(nTempValueTime / 100 )

	-- bên trái lînh khoán âu th§t th¶i trß¾c  th§t th¶i trß¾c nêu lên cùng cái nút biªn hóa

	-- x/3  d¤u mû cam ch¸u che d¤u
	-- ZNQ_ChouJiang_Btn_123_Text : Hide()

	-- cam ch¸u sØ døng ti¬u BK, nªu ZNQ_ChouJiang_Btn_123_Text sØ døng th¶i ði¬m, ð±i dùng ÐÕi BK
	-- ZNQ_ChouJiang_Btn_Time_Text_BK_Small	: Show()
	-- ZNQ_ChouJiang_Btn_Time_Text_BK_Big		: Hide()

	-- cam ch¸u bi¬u hi®n hai hàng 
	ZNQ_ChouJiang_Btn_123_Text : Show()
	-- ZNQ_ChouJiang_Btn_Time_Text_BK_Small	: Hide()
	-- ZNQ_ChouJiang_Btn_Time_Text_BK_Big		: Show()

	-- th§t th¶i trß¾c chßa b¡t ð¥u
	if g_nHuoDongDayStep < 2 or (2 == g_nHuoDongDayStep and nCurServerSecondTime < g_nDownTickStart) then
		ZNQ_ChouJiang_Btn_Time_Text : SetText( "#{ZNQCJ_20220616_58}" )
		ZNQ_ChouJiang_Btn_123_Text 	: SetText( "#{ZNQCJ_20220616_94}" )
		ZNQ_ChouJiang_Btn_BK 		: SetToolTip( "#{ZNQCJ_20220616_59}" )
	end

	-- hoÕt ðµng toàn bµ kªt thúc
	if g_nHuoDongDayStep > 2 or (2 == g_nHuoDongDayStep and nCurServerSecondTime >= g_nRewardTimeEnd) then
		ZNQ_ChouJiang_Btn_Time_Text : SetText( "#{ZNQCJ_20220616_90}" )
		ZNQ_ChouJiang_Btn_123_Text 	: SetText( "#{ZNQCJ_20220616_64}" )
		ZNQ_ChouJiang_Btn_BK 		: SetToolTip( "#{ZNQCJ_20220616_65}" )
	end

	-- hoÕt ðµng cùng ngày
	if 2 == g_nHuoDongDayStep then

		-- th§t th¶i trß¾c Tiªn Hành Trung
		if nCurServerSecondTime >= g_nDownTickStart and nCurServerSecondTime < g_nDownTickEnd then
			
			if g_nGetedFlag >= 3 then
				-- toàn bµ lînh xong r°i
				ZNQ_ChouJiang_Btn_Time_Text : SetText( "#{ZNQCJ_20220616_09}" )
				ZNQ_ChouJiang_Btn_123_Text 	: SetText( "#{ZNQCJ_20220616_95}" )
				ZNQ_ChouJiang_Btn_BK 		: SetToolTip( "#{ZNQCJ_20220616_59}" )
			else
				-- còn không có lînh hoàn
				local nFixTime = nCurServerANSITime - g_nLastSyncServerTime
				local nLeftTime = g_nDownTick - nFixTime
				if nLeftTime < 0 then
					nLeftTime = 0
				end
				local nLeftMinute = math.ceil(nLeftTime / 60)
				local nLeftSecond = math.mod(nLeftTime, 60)
				ZNQ_ChouJiang_Btn_Time_Text : SetText( ScriptGlobal_Format("#{ZNQCJ_20220616_10}", g_nGetedFlag ) )
				ZNQ_ChouJiang_Btn_123_Text 	: SetText( ScriptGlobal_Format("#{ZNQCJ_20220616_11}", nLeftMinute, nLeftSecond ) )
				ZNQ_ChouJiang_Btn_BK 		: SetToolTip( "#{ZNQCJ_20220616_59}" )

				if nLeftMinute <= 0  then
					ZNQ_ChouJiang_Btn_Time_Text : SetText( ScriptGlobal_Format("#{ZNQCJ_20220616_10}", g_nGetedFlag ) )
					ZNQ_ChouJiang_Btn_123_Text 	: SetText( "#{ZNQCJ_20220616_84}" )
				end
			end
		end

		-- tr×u thß·ng trung
		for nPage = 1, g_nMaxRewardWave do
			if 1 == ZNQ_ChouJiang_Btn_GetCurPageChouJiangProcess(nPage) then

				ZNQ_ChouJiang_Btn_BK : SetToolTip( "#{ZNQCJ_20220616_14}" )

				local tStepInfoCurPage = g_tabRewardStepInfo[nPage]
				local nShowCountMinute = tStepInfoCurPage.nRewardTimeMinute - nCurMinute

				-- vòng thÑ nh¤t
				if 1 == nPage then
					ZNQ_ChouJiang_Btn_Time_Text : SetText( "#{ZNQCJ_20220616_91}" )
					local strShowMsg02 	= ScriptGlobal_Format("#{ZNQCJ_20220616_11}", nShowCountMinute )
					ZNQ_ChouJiang_Btn_123_Text 	: SetText( strShowMsg02 )
				end

				-- ðþt thÑ hai
				if 2 == nPage then
					ZNQ_ChouJiang_Btn_Time_Text : SetText( "#{ZNQCJ_20220616_88}" )
					local strShowMsg02 = ScriptGlobal_Format("#{ZNQCJ_20220616_89}", nShowCountMinute )
					ZNQ_ChouJiang_Btn_123_Text 	: SetText( strShowMsg02 )
				end

				-- vòng thÑ ba
				if 3 == nPage then
					ZNQ_ChouJiang_Btn_Time_Text : SetText( "#{ZNQCJ_20220616_97}" )
					local strShowMsg02 = ScriptGlobal_Format("#{ZNQCJ_20220616_89}", nShowCountMinute )
					ZNQ_ChouJiang_Btn_123_Text 	: SetText( strShowMsg02 )
				end

			end

			-- ch¶ ðþi th¶i gian có 5 giây lùi lÕi  hµi cùng cái khác th¶i gian ðoÕn xung ðµt, ð£t · toàn bµ ån kh¾p cu¯i cùng  cam ðoan ßu tiên bi¬u hi®n ch¶ ðþi nêu lên
			if 2 == ZNQ_ChouJiang_Btn_GetCurPageChouJiangProcess(nPage) then
				ZNQ_ChouJiang_Btn_BK : SetToolTip( "#{ZNQCJ_20220616_14}" )

				-- vòng thÑ nh¤t
				if 1 == nPage then
					ZNQ_ChouJiang_Btn_Time_Text : SetText( "#{ZNQCJ_20220616_91}" )
					ZNQ_ChouJiang_Btn_123_Text 	: SetText( "#{ZNQCJ_20220616_55}" )
				end

				-- ðþt thÑ hai
				if 2 == nPage then
					ZNQ_ChouJiang_Btn_Time_Text : SetText( "#{ZNQCJ_20220616_96}" )
					ZNQ_ChouJiang_Btn_123_Text 	: SetText( "#{ZNQCJ_20220616_55}" )
				end

				-- vòng thÑ ba
				if 3 == nPage then
					ZNQ_ChouJiang_Btn_Time_Text : SetText( "#{ZNQCJ_20220616_98}" )
					ZNQ_ChouJiang_Btn_123_Text 	: SetText( "#{ZNQCJ_20220616_55}" )
				end
			end
		end
		
	end

end

--=========================================================
-- bên trong công nång hàm s¯  thu hoÕch trß¾c m£t trang m£t tr×u thß·ng tiªn trình  0  chßa b¡t ð¥u  1  khä ð¥u Tß·ng Khoán  2  ch¶ ðþi m· thß·ng  3  khä lînh thß·ng
--=========================================================
function ZNQ_ChouJiang_Btn_GetCurPageChouJiangProcess(nPage)

	-- träi qua hµ khách ðoan tñ ki¬m tra phøc vø khí giây cách thÑc th¶i gian  = khi  * 10000 + phân  * 100 +  giây
	-- local nCurServerSecondTime = tonumber(DataPool:GetServerMinuteTime())
	local nCurServerSecondTime = g_nServerHourToSecond

	local tStepInfoCurPage = g_tabRewardStepInfo[nPage]
	
	-- bän trang tr×u thß·ng chßa b¡t ð¥u
	if g_nHuoDongDayStep < 2 or (2 == g_nHuoDongDayStep and nCurServerSecondTime < tStepInfoCurPage.nCanTicketStartTime) then
		return 0
	end

	-- khä ð¥u Tß·ng Khoán
	if 2 == g_nHuoDongDayStep and nCurServerSecondTime >= tStepInfoCurPage.nCanTicketStartTime and nCurServerSecondTime < tStepInfoCurPage.nCanTicketEndTime then
		return 1
	end

	-- ch¶ ðþi m· thß·ng
	if 2 == g_nHuoDongDayStep and nCurServerSecondTime >= tStepInfoCurPage.nCanTicketEndTime and nCurServerSecondTime < tStepInfoCurPage.nWaitEndTime then
		return 2
	end

	-- khä lînh thß·ng
	if g_nHuoDongDayStep > 2 or (2 == g_nHuoDongDayStep and nCurServerSecondTime >= tStepInfoCurPage.nWaitEndTime) then
		return 3
	end
end

--=========================================================
-- m£t biên ði¬m ðánh thao tác
--=========================================================
function ZNQ_ChouJiang_Btn_OnClickEvent()
	if( IsWindowShow("ZNQ_ChouJiang") ) then
		CloseWindow("ZNQ_ChouJiang", true)
	else
		-- 1 AskOpenMainUI  thïnh c¥u Tá Khai chü m£t biên; 2 AskRefreshAllUI  thïnh c¥u näy sinh cái m¾i t¤t cä m£t biên; 3 OnGetTicket  lînh hoÕt ðµng khoán; 
		-- 4 OnSubmitTicket(nSelectedStep)  ð® trình hoÕt ðµng khoán; 5 OnGetReward(nSelectedStep)  lînh thß·ng cho; 
		-- 6 OnClickHelp  trþ giúp; 7 OnHotPointClicked(nSelectedStep)  tiêu tr× ði¬m ðö sñ ki®n (tham dñ tr×u thß·ng ði¬m ðánh phân trang ký)

		-- PushDebugMessage("ZNQ_ChouJiang_Btn_OnClickEvent")

		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OnUIEvent" )
			Set_XSCRIPT_ScriptID(791050)
			Set_XSCRIPT_Parameter(0, 1)								
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
	end
end

--=========================================================
-- trùng trí m£t biên
--=========================================================
function ZNQ_ChouJiang_Btn_Reset()
	g_nCurPageIndex 		= 1
	g_nHuoDongDayStep		= 0
	g_nStartFlag			= 0
	g_nGetedFlag			= 0
	g_nDownTick				= 0
	g_nLastSyncServerTime	= 0
	g_nServerHourToSecond	= 0
	g_nAutoRefreshStep		= 0
	g_nLastRefreshTime		= 0

	for i = 1, g_nMaxRewardWave do
		g_tJoinRewardInfo[i] = 0
	end
	for i = 1, g_nMaxRewardWave do
		g_tHaveRewardInfo[i] = 0
	end
	for i = 1, g_nMaxRewardWave do
		g_tGetedRewardInfo[i] = 0
	end

	-- KillTimer( "ZNQ_ChouJiang_Btn_OnTimer()" )
end

--=========================================================
-- ðóng cØa m£t biên
--=========================================================
function ZNQ_ChouJiang_Btn_OnClose()	

	-- PushDebugMessage("ZNQ_ChouJiang_Btn_OnClose")

	this:Hide()
	StopCareObject_ZNQ_ChouJiang_Btn()
	-- trùng trí
	ZNQ_ChouJiang_Btn_Reset()
end

--=========================================================
-- m£t biên che d¤u
-- <Event Name="Hidden" Function="ZNQ_ChouJiang_Btn_OnHiden();" />
--=========================================================
function ZNQ_ChouJiang_Btn_OnHiden()

	-- PushDebugMessage("ZNQ_ChouJiang_Btn_OnHiden")

	StopCareObject_ZNQ_ChouJiang_Btn()
	-- trùng trí
	ZNQ_ChouJiang_Btn_Reset()
end

--=========================================================
-- quan tâm thao tác
--=========================================================
function BeginCareObject_ZNQ_ChouJiang_Btn()
	-- quan tâm
	this:CareObject(g_nObjCaredIDClient, 1, "ZNQ_ChouJiang_Btn")
end

function StopCareObject_ZNQ_ChouJiang_Btn()
	-- hüy bö quan tâm
	if nil ~= g_nObjCaredIDClient and g_nObjCaredIDClient > 0 then
		this:CareObject(g_nObjCaredIDClient, 0, "ZNQ_ChouJiang_Btn")
	end
	g_nServerObjID = -1
end

--=========================================================
-- ti«n tài näy sinh cái m¾i: M£t biên ð±i m¾i thuyên chuy¬n mµt l¥n  ti«n tài sñ ki®n thuyên chuy¬n mµt l¥n
--=========================================================
function ZNQ_ChouJiang_Btn_MoneyUpdate()
	-- ZNQ_ChouJiang_Btn_HaveJiaoZiNum : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )
	-- ZNQ_ChouJiang_Btn_HaveGoldNum : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY")) )
end

--=========================================================
-- nguyên bäo näy sinh cái m¾i: M£t biên ð±i m¾i thuyên chuy¬n mµt l¥n  nguyên bäo sñ ki®n thuyên chuy¬n mµt l¥n
--=========================================================
function ZNQ_ChouJiang_Btn_YuanBaoUpdate()
	-- ZNQ_ChouJiang_Btn_HaveYuanBaoNum : SetText (tostring(Player:GetData("YUANBAO")))
end

--=========================================================
-- m£t biên v¸ trí
--=========================================================
function ZNQ_ChouJiang_Btn_Frame_On_ResetPos()
	ZNQ_ChouJiang_Btn_Frame:SetProperty("UnifiedPosition", g_ZNQ_ChouJiang_Btn_Frame_UnifiedPosition)
end
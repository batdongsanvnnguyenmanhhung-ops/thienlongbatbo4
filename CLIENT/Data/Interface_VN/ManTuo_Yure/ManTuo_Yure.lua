-- ManTuo_Yure man ðà s½n trang Tân môn phái dñ nhi®t nhi®m vø  2022-7-13 lishilong
-- !!!reloadscript =ManTuo_Yure
--

local g_ManTuo_Yure_Frame_UnifiedPosition
local MAX_OBJ_DISTANCE 		= 3.0
local g_nObjCaredIDClient 	= -1
local g_nServerObjID 		= -1
local bCaredItem 			= 0
local bCaredObj 			= 0
local bCaredMoney 			= 0
local bCaredYuanBao			= 0
local g_nComfirmParam1		= 0

local g_nMainUICommandID	= 79106001
local g_nAutoGoUICommandID	= 79106002
local g_nMaxHuoDongStep		= 3
local g_nMaxProcessNum		= 4

local g_tStrTitle			= {"#{MTYR_220617_05}", "#{MTYR_220617_17}", "#{MTYR_220617_19}",}
local g_nRewardItemID		= 38002654
local g_nRewardItemNum		= 1

local g_nHuoDongStep		= 0
local g_nFinishMissionNum	= 0
local g_bShowHotPoint		= 0
local g_bRewardGeted		= 0

local g_nCurPageIndex		= 1

local g_hPageBk				= {}
local g_hProcessHover		= {}
local g_hProcessDis			= {}
local g_hMissionReward		= {}

local g_tableAutoRunInfo	= 
{
	[1] = { nClientSceneID = 1, nPosX = 194, nPosZ = 132, 	strNPCName = "Vß½ng cùng linh", },
	[2] = { nClientSceneID = 1, nPosX = 194, nPosZ = 132, 	strNPCName = "Vß½ng cùng linh", },
	[3] = { nClientSceneID = 1, nPosX = 194, nPosZ = 132, 	strNPCName = "Vß½ng cùng linh", },
}

-- 10 nguy®t 13 ngày	Tài phú thông trong bäo kh¯ *20	38002625	
-- 10 nguy®t 14 ngày	Kim Tàm Ti *25	20310168	Tài li®u lan
-- 10 nguy®t 15 ngày	Th¥n thú h°n ng÷c l­ hÕp	38002675	
-- 10 nguy®t 16 ngày	H°ng Di®u ThÕch *5	30503140	
-- 10 nguy®t 17 ngày	Tinh thÕch C¤p 3 l­ hÕp *2	38002221	
-- 10 nguy®t 18 ngày	Hoang thú h°n ng÷c l­ hÕp *2	38002676	
-- 10 nguy®t 19 ngày	C¤p 3 ru-bi *2		
-- 10 nguy®t 20 ngày		50313004	Tài li®u lan
local g_tabMissionRewardInfo		= 
{
	[1] = {nItemID = 38002625, nItemNum = 20, 	nNeedBagSpace = 1, nNeedMatSpce = 0, },
	[2] = {nItemID = 20310168, nItemNum = 25, 	nNeedBagSpace = 0, nNeedMatSpce = 1, },
	[3] = {nItemID = 38002675, nItemNum = 1, 	nNeedBagSpace = 1, nNeedMatSpce = 0, },
	[4] = {nItemID = 30503140, nItemNum = 5, 	nNeedBagSpace = 1, nNeedMatSpce = 0, },
	[5] = {nItemID = 38002221, nItemNum = 2, 	nNeedBagSpace = 1, nNeedMatSpce = 0, },
	[6] = {nItemID = 38002676, nItemNum = 2, 	nNeedBagSpace = 1, nNeedMatSpce = 0, },
	[7] = {nItemID = 50313004, nItemNum = 2, 	nNeedBagSpace = 0, nNeedMatSpce = 1, },
}

--=========================================================
-- PreLoad
--=========================================================
function ManTuo_Yure_PreLoad()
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
end

--=========================================================
-- OnLoad
--=========================================================
function ManTuo_Yure_OnLoad()
	g_ManTuo_Yure_Frame_UnifiedPosition = ManTuo_Yure_FrameBK:GetProperty("UnifiedPosition")

	-- ManTuo_Yure_OK_Button : SetEvent("Clicked", "ManTuo_Yure_ConfirmClick()")

	g_hPageBk[1] = ManTuo_Yure_ManTuo1
	g_hPageBk[2] = ManTuo_Yure_ManTuo2
	g_hPageBk[3] = ManTuo_Yure_ManTuo3

	g_hProcessHover[1] = ManTuo_Yure_Progress_Hover1
	g_hProcessHover[2] = ManTuo_Yure_Progress_Hover2
	g_hProcessHover[3] = ManTuo_Yure_Progress_Hover3
	g_hProcessHover[4] = ManTuo_Yure_Progress_Hover4
	-- g_hProcessHover[5] = ManTuo_Yure_Progress_Hover5

	g_hProcessDis[1] = ManTuo_Yure_Progress_Dis1
	g_hProcessDis[2] = ManTuo_Yure_Progress_Dis2
	g_hProcessDis[3] = ManTuo_Yure_Progress_Dis3
	g_hProcessDis[4] = ManTuo_Yure_Progress_Dis4
	-- g_hProcessDis[5] = ManTuo_Yure_Progress_Dis5

	g_hMissionReward[1] = ManTuo_Yure_ManTuo1_Gift1
	g_hMissionReward[2] = ManTuo_Yure_ManTuo1_Gift2
	g_hMissionReward[3] = ManTuo_Yure_ManTuo1_Gift3
	g_hMissionReward[4] = ManTuo_Yure_ManTuo2_Gift1
	g_hMissionReward[5] = ManTuo_Yure_ManTuo2_Gift2
	g_hMissionReward[6] = ManTuo_Yure_ManTuo2_Gift3
	g_hMissionReward[7] = ManTuo_Yure_ManTuo3_Gift1

end

--=========================================================
-- OnEvent
--=========================================================
function ManTuo_Yure_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == g_nMainUICommandID ) then
		-- 0  ðóng cØa, 1  Tá Khai, 2  näy sinh cái m¾i, 3  l¥n thÑ hai xác nh§n khuông
		local nOpType 	= Get_XParam_INT(0)

		-- ðóng cØa m£t biên
		if 0 == nOpType then	
			if this:IsVisible() then
				ManTuo_Yure_OnClose()
			end
		end

		-- Tá Khai m£t biên
		if 1 == nOpType then
			-- chú ý npc
			if 1 == bCaredObj then
				local nServerObjID 	= Get_XParam_INT(1)
				if nServerObjID == nil or nServerObjID < 0 then
					if this:IsVisible() then
						ManTuo_Yure_OnClose()
					end
				end
				g_nServerObjID = nServerObjID
				g_nObjCaredIDClient = DataPool : GetNPCIDByServerID(tonumber(nServerObjID))
				BeginCareObject_ManTuo_Yure()
			end

			-- bi¬u hi®n m£t biên
			-- vì giäi quyªt m£t biên b¸ che v¤n ð«, trß¾c ðem m£t biên ðóng
			-- if this:IsVisible() then
			-- 	ManTuo_Yure_OnClose()
			-- end
			ManTuo_Yure_Reset()
			ManTuo_Yure_Frame_On_ResetPos()
			this:Show()
			ManTuo_Yure_ParamInit()
			ManTuo_Yure_MoneyUpdate()
			ManTuo_Yure_YuanBaoUpdate()
			ManTuo_Yure_Update(1)
		end
			
		-- näy sinh cái m¾i m£t biên
		if 2 == nOpType then
			-- chú ý npc
			if 1 == bCaredObj then
				local nServerObjID 	= Get_XParam_INT(1)
				if nServerObjID == nil or nServerObjID < 0 then
					if this:IsVisible() then
						ManTuo_Yure_OnClose()
					end
				end
			end
			if this:IsVisible() then
				ManTuo_Yure_ParamInit()
				ManTuo_Yure_Update(0)
			end
		end

		-- l¥n thÑ hai xác nh§n khuông
		if 3 == nOpType then
			local strMsg = Get_XParam_STR(0)
			-- g_nComfirmParam1 = Get_XParam_INT(1)
			-- ["Type"] "Ok" "YesNo"
			MessageBoxSelf3("ManTuo_Yure_OnComfirmedBack", {["Content"] = strMsg,["Type"] = "YesNo", })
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
			ManTuo_Yure_OnClose()
		end	

	-- v§t ph¦m thay ð±i
	elseif ( event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() and 1 == bCaredItem ) then
		-- näy sinh cái m¾i m£t biên
		if this:IsVisible() then
			ManTuo_Yure_Update(0)
		end

	-- ti«n tài thay ð±i
	elseif (event == "UNIT_MONEY" or event == "MONEYJZ_CHANGE") and 1 == bCaredMoney then
		ManTuo_Yure_MoneyUpdate()

	-- nguyên bäo thay ð±i
	elseif event == "UPDATE_YUANBAO" and 1 == bCaredYuanBao then
		ManTuo_Yure_YuanBaoUpdate()

	elseif event == "HIDE_ON_SCENE_TRANSED" then
		ManTuo_Yure_OnClose()
	
	elseif (event == "ADJEST_UI_POS" ) then
		ManTuo_Yure_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ManTuo_Yure_Frame_On_ResetPos()

	elseif ( event == "UI_COMMAND" and tonumber(arg0) == g_nAutoGoUICommandID ) then
		local nParam = Get_XParam_INT(0)
		ManTuo_Yure_DoAutoGo(nParam)
	end
end

--=========================================================
-- m£t biên tham s¯ m¾i b¡t ð¥u hoá
--=========================================================
function ManTuo_Yure_ParamInit()
	g_nHuoDongStep 		= Get_XParam_INT(1)
	g_nFinishMissionNum = Get_XParam_INT(2)
	g_bShowHotPoint 	= Get_XParam_INT(3)
	g_bRewardGeted 		= Get_XParam_INT(4)

	if (g_nHuoDongStep <= 0 or g_nHuoDongStep > g_nMaxHuoDongStep) and this:IsVisible() then
		ManTuo_Yure_OnClose()
	end

	g_nCurPageIndex = g_nHuoDongStep
end

--=========================================================
-- m£t biên ð±i m¾i
--=========================================================
-- !!!reloadscript =ManTuo_Yure
function ManTuo_Yure_Update(bOpen)

	-- ki¬m tra hoÕt ðµng th¶i gian  tñ ðµng ðóng cØa m£t biên
	if (g_nHuoDongStep <= 0 or g_nHuoDongStep > g_nMaxHuoDongStep) and this:IsVisible() then
		ManTuo_Yure_OnClose()
	end

	-- ki¬m tra trß¾c m£t trang ký hay không hþp pháp
	if (g_nCurPageIndex <= 0 or g_nCurPageIndex > g_nMaxHuoDongStep) and this:IsVisible() then
		ManTuo_Yure_OnClose()
	end

	-- nhi®m vø trang m£t bi¬u hi®n
	for i = 1, g_nMaxHuoDongStep do
		if i == g_nCurPageIndex then
			g_hPageBk[i] : Show()	
		else
			g_hPageBk[i] : Hide()
		end
	end

	-- tr· mình trang cái nút ån kh¾p
	ManTuo_Yure_Pre 	: Show()
	ManTuo_Yure_Next 	: Show()
	if 1 == g_nCurPageIndex then
		ManTuo_Yure_Pre : Hide()
	end
	if g_nMaxHuoDongStep == g_nCurPageIndex then
		ManTuo_Yure_Next : Hide()
	end

	-- m£t biên tiêu ð«
	ManTuo_Yure_DragTitle : SetText( g_tStrTitle[g_nCurPageIndex] )

	-- thß·ng cho tiªn ðµ bi¬u hi®n
	for i = 1, g_nMaxProcessNum do
		if g_nFinishMissionNum >= i then
			g_hProcessHover[i] 	: Show()
			g_hProcessDis[i] 	: Hide()
		else
			g_hProcessHover[i] 	: Hide()
			g_hProcessDis[i] 	: Show()
		end
	end
	-- ManTuo_Yure_Progress_Bar_EXP : SetProgress(g_nFinishMissionNum, g_nMaxProcessNum)	

	-- có ðßþc bi¬u hi®n
	local nHaveNum = g_nFinishMissionNum
	if nHaveNum > g_nMaxProcessNum then
		nHaveNum = g_nMaxProcessNum
	end
	ManTuo_Yure_Progress_BarButIocn_Text : SetText( ScriptGlobal_Format("#{MTYR_220617_145}", nHaveNum) )

	-- thß·ng cho cái nút ðµng bÑc tranh ð£c hi®u
	if 1 == g_bShowHotPoint then
		ManTuo_Yure_Progress_BarBut_Tips : Show()
		-- ManTuo_Yure_Progress_BarButAnimate : Play(true)
	else
		ManTuo_Yure_Progress_BarBut_Tips : Hide()
		-- ManTuo_Yure_Progress_BarButAnimate : Play(false)
	end

	-- thß·ng cho cái nút thiªt trí
	-- local theAction = DataPool:CreateActionItemForShow(g_nRewardItemID, g_nRewardItemNum)
	-- local theAction = DataPool:CreateBindActionItemForShow(g_nRewardItemID, g_nRewardItemNum)
	-- ManTuo_Yure_Progress_BarBut : SetActionItem(theAction:GetID())

	-- ðã lînh ån kh¾p
	if 1 == g_bRewardGeted then
		ManTuo_Yure_Progress_BarBut_Icon_Mask 	: Show()
		ManTuo_Yure_Progress_BarBut				: Hide()
	else
		ManTuo_Yure_Progress_BarBut_Icon_Mask 	: Hide()
		ManTuo_Yure_Progress_BarBut				: Show()
	end

	-- nhi®m vø thß·ng cho tri¬n lãm
	for i = 1, table.getn(g_tabMissionRewardInfo) do
		local tRewardInfo = g_tabMissionRewardInfo[i]
		if nil == tRewardInfo then
			return
		end
		-- local theAction = DataPool:CreateActionItemForShow(tRewardInfo.nItemID, tRewardInfo.nItemNum)
		local theAction = DataPool:CreateBindActionItemForShow(tRewardInfo.nItemID, tRewardInfo.nItemNum)
		g_hMissionReward[i] : SetActionItem(theAction:GetID())
	end

end

--=========================================================
-- trùng trí m£t biên
--=========================================================
function ManTuo_Yure_Reset()
	g_nHuoDongStep 		= 0
	g_nFinishMissionNum = 0
	g_bShowHotPoint		= 0
	g_bRewardGeted		= 0
end

--=========================================================
-- thßþng tr· mình trang
--=========================================================
function ManTuo_Yure_Pre_Clicked()
	local nNewPageIndex = g_nCurPageIndex - 1

	if (nNewPageIndex <= 0 or nNewPageIndex > g_nMaxHuoDongStep) then
		-- PushDebugMessage("phi pháp tham s¯")
		return
	end

	g_nCurPageIndex = nNewPageIndex
	ManTuo_Yure_Update(0)
end

--=========================================================
-- hÕ tr· mình trang
--=========================================================
function ManTuo_Yure_Next_Clicked()

	local nNewPageIndex = g_nCurPageIndex + 1

	if (nNewPageIndex <= 0 or nNewPageIndex > g_nMaxHuoDongStep) then
		-- PushDebugMessage("phi pháp tham s¯")
		return
	end

	-- PushDebugMessage("ManTuo_Yure_Next_Clicked"..",nNewPageIndex:"..nNewPageIndex..",g_nHuoDongStep:"..g_nHuoDongStep)

	if nNewPageIndex > g_nHuoDongStep then
		PushDebugMessage("#{MTYR_220617_16}")
		return
	end

	g_nCurPageIndex = nNewPageIndex
	ManTuo_Yure_Update(0)
end

--=========================================================
-- lînh thß·ng cho
--=========================================================
function ManTuo_Yure_GetProcessReward()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnUIEvent" )
		Set_XSCRIPT_ScriptID(791060)
		-- 1, lînh thß·ng cho  2, tñ ðµng tìm ðß¶ng  3, trþ giúp
		Set_XSCRIPT_Parameter(0, 1)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

--=========================================================
-- ch¤p hành tñ ðµng tìm ðß¶ng ån kh¾p
--=========================================================
function ManTuo_Yure_DoAutoGo(nParam)
	
	local tAutoRunInfo = g_tableAutoRunInfo[nParam]
	if nil == tAutoRunInfo then
		return
	end
	AutoRuntoTargetExWithName(tAutoRunInfo.nPosX, tAutoRunInfo.nPosZ, tAutoRunInfo.nClientSceneID, tAutoRunInfo.strNPCName)
end

--=========================================================
-- tham dñ cái nút
--=========================================================
function ManTuo_Yure_GoToButtonClicked(nPageIndex)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnUIEvent" )
		Set_XSCRIPT_ScriptID(791060)
		-- 1, lînh thß·ng cho  2, tñ ðµng tìm ðß¶ng  3, trþ giúp
		Set_XSCRIPT_Parameter(0, 2)
		Set_XSCRIPT_Parameter(1, nPageIndex)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

--=========================================================
-- trþ giúp
--=========================================================
function ManTuo_Yure_OnHelpClicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnUIEvent" )
		Set_XSCRIPT_ScriptID(791060)
		-- 1, lînh thß·ng cho  2, tñ ðµng tìm ðß¶ng  3, trþ giúp
		Set_XSCRIPT_Parameter(0, 3)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

--=========================================================
-- ðóng cØa m£t biên
--=========================================================
function ManTuo_Yure_OnClose()	
	this:Hide()
	StopCareObject_ManTuo_Yure()
	-- trùng trí
	ManTuo_Yure_Reset()
end

--=========================================================
-- m£t biên che d¤u
-- <Event Name="Hidden" Function="ManTuo_Yure_OnHiden();" />
--=========================================================
function ManTuo_Yure_OnHiden()
	StopCareObject_ManTuo_Yure()
	-- trùng trí
	ManTuo_Yure_Reset()
end

--=========================================================
-- quan tâm thao tác
--=========================================================
function BeginCareObject_ManTuo_Yure()
	-- quan tâm
	this:CareObject(g_nObjCaredIDClient, 1, "ManTuo_Yure")
end

function StopCareObject_ManTuo_Yure()
	-- hüy bö quan tâm
	if nil ~= g_nObjCaredIDClient and g_nObjCaredIDClient > 0 then
		this:CareObject(g_nObjCaredIDClient, 0, "ManTuo_Yure")
	end
	g_nServerObjID = -1
end

--=========================================================
-- ti«n tài näy sinh cái m¾i: M£t biên ð±i m¾i thuyên chuy¬n mµt l¥n  ti«n tài sñ ki®n thuyên chuy¬n mµt l¥n
--=========================================================
function ManTuo_Yure_MoneyUpdate()
	-- ManTuo_Yure_HaveJiaoZiNum : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )
	-- ManTuo_Yure_HaveGoldNum : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY")) )
end

--=========================================================
-- nguyên bäo näy sinh cái m¾i: M£t biên ð±i m¾i thuyên chuy¬n mµt l¥n  nguyên bäo sñ ki®n thuyên chuy¬n mµt l¥n
--=========================================================
function ManTuo_Yure_YuanBaoUpdate()
	-- ManTuo_Yure_HaveYuanBaoNum : SetText (tostring(Player:GetData("YUANBAO")))
end

--=========================================================
-- m£t biên v¸ trí
--=========================================================
function ManTuo_Yure_Frame_On_ResetPos()
	ManTuo_Yure_FrameBK:SetProperty("UnifiedPosition", g_ManTuo_Yure_Frame_UnifiedPosition)
end
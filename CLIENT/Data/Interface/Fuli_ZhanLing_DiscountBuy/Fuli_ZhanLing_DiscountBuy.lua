-- Fuli_ZhanLing_DiscountBuy Chiªn l®nh ðánh gäy khoán  2020-7-2 lishilong
-- !!!reloadscript =Fuli_ZhanLing_DiscountBuy
--

local g_Fuli_ZhanLing_DiscountBuy_Frame_UnifiedPosition
local MAX_OBJ_DISTANCE 		= 3.0
local g_nObjCaredIDClient 	= -1
local g_nServerObjID 		= -1
local bCaredItem 			= 0
local bCaredObj 			= 0
local bCaredMoney 			= 0
local bCaredYuanBao			= 0
local g_nComfirmParam1		= 0

local g_nMainUICommandID	= 79003501

-- tham s¯
local g_nUsedItemBagIndex	= -1
local g_nOriginalYuanBao	= -1
local g_nDisCountRate		= -1
local g_nLifeYear			= -1
local g_nLifeMonth			= -1
local g_nLifeDaysofMonth	= -1

local g_tShowInfo			= 
{
	[38004812] = { strTitle = "#{TLZL_190802_123}", 	nGetItemID = 38004834, },
	[38006610] = { strTitle = "#{TLZL_231107_43}", 		nGetItemID = 38006607, },
	[38006611] = { strTitle = "#{TLZL_231107_48}", 		nGetItemID = 38006609, },
}

--=========================================================
-- PreLoad
--=========================================================
function Fuli_ZhanLing_DiscountBuy_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT", false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", false)
	if 1 == bCaredItem then
		this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX", false)
	end
	if 1 == bCaredMoney then
		this:RegisterEvent("MONEY_CHANGE_EX", false)
		this:RegisterEvent("MONEYJZ_CHANGE_EX", false)
	end
	if 1 == bCaredYuanBao then
		this:RegisterEvent("UPDATE_YUANBAO", false)
	end
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

--=========================================================
-- OnLoad
--=========================================================
function Fuli_ZhanLing_DiscountBuy_OnLoad()
	g_Fuli_ZhanLing_DiscountBuy_Frame_UnifiedPosition = Fuli_ZhanLing_DiscountBuy_Frame : GetProperty("UnifiedPosition")

	-- Fuli_ZhanLing_DiscountBuy_OK_Button : SetEvent("Clicked", "Fuli_ZhanLing_DiscountBuy_ConfirmClick()")
end

--=========================================================
-- OnEvent
--=========================================================
function Fuli_ZhanLing_DiscountBuy_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == g_nMainUICommandID ) then
		-- 0  ðóng cØa, 1  Tá Khai, 2  näy sinh cái m¾i, 3  l¥n thÑ hai xác nh§n khuông
		local nOpType 	= Get_XParam_INT(0)

		-- ðóng cØa m£t biên
		if 0 == nOpType then	
			if this:IsVisible() then
				Fuli_ZhanLing_DiscountBuy_OnClose()
			end
		end

		-- Tá Khai m£t biên
		if 1 == nOpType then
			-- chú ý npc
			if 1 == bCaredObj then
				local nServerObjID 	= Get_XParam_INT(1)
				if nServerObjID == nil or nServerObjID < 0 then
					if this:IsVisible() then
						Fuli_ZhanLing_DiscountBuy_OnClose()
					end
				end
				g_nServerObjID = nServerObjID
				g_nObjCaredIDClient = DataPool : GetNPCIDByServerID(tonumber(nServerObjID))
				BeginCareObject_Fuli_ZhanLing_DiscountBuy()
			end

			-- bi¬u hi®n m£t biên
			-- vì giäi quyªt m£t biên b¸ che v¤n ð«, trß¾c ðem m£t biên ðóng
			-- if this:IsVisible() then
			-- 	Fuli_ZhanLing_DiscountBuy_OnClose()
			-- end
			Fuli_ZhanLing_DiscountBuy_Reset()
			Fuli_ZhanLing_DiscountBuy_Frame_On_ResetPos()
			this:Show()
			Fuli_ZhanLing_DiscountBuy_ParamInit()
			Fuli_ZhanLing_DiscountBuy_MoneyUpdate()
			Fuli_ZhanLing_DiscountBuy_YuanBaoUpdate()
			Fuli_ZhanLing_DiscountBuy_Update(1)
		
		end

		-- näy sinh cái m¾i m£t biên
		if 2 == nOpType then
			-- chú ý npc
			if 1 == bCaredObj then
				local nServerObjID 	= Get_XParam_INT(1)
				if nServerObjID == nil or nServerObjID < 0 then
					if this:IsVisible() then
						Fuli_ZhanLing_DiscountBuy_OnClose()
					end
				end
			end
			if this:IsVisible() then
				Fuli_ZhanLing_DiscountBuy_ParamInit()
				Fuli_ZhanLing_DiscountBuy_Update(0)
			end
		end

		-- l¥n thÑ hai xác nh§n khuông
		if 3 == nOpType then
			local strMsg = Get_XParam_STR(0)
			-- g_nComfirmParam1 = Get_XParam_INT(1)
			-- ["Type"] "Ok" "YesNo"
			MessageBoxSelf3("Fuli_ZhanLing_DiscountBuy_OnComfirmedBack", {["Content"] = strMsg,["Type"] = "YesNo", })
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
			Fuli_ZhanLing_DiscountBuy_OnClose()
		end	

	-- v§t ph¦m thay ð±i
	elseif ( event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible() and 1 == bCaredItem ) then
		-- näy sinh cái m¾i m£t biên
		if this:IsVisible() then
			Fuli_ZhanLing_DiscountBuy_Update(0)
		end

	-- ti«n tài thay ð±i
	elseif (event == "MONEY_CHANGE_EX" or event == "MONEYJZ_CHANGE_EX") and 1 == bCaredMoney then
		Fuli_ZhanLing_DiscountBuy_MoneyUpdate()

	-- nguyên bäo thay ð±i
	elseif event == "UPDATE_YUANBAO" and 1 == bCaredYuanBao then
		Fuli_ZhanLing_DiscountBuy_YuanBaoUpdate()

	elseif event == "HIDE_ON_SCENE_TRANSED" then
		Fuli_ZhanLing_DiscountBuy_OnClose()
	
	elseif (event == "ADJEST_UI_POS" ) then
		Fuli_ZhanLing_DiscountBuy_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Fuli_ZhanLing_DiscountBuy_Frame_On_ResetPos()
	end
end

--=========================================================
-- m£t biên tham s¯ m¾i b¡t ð¥u hoá
--=========================================================
function Fuli_ZhanLing_DiscountBuy_ParamInit()

	g_nUsedItemBagIndex = Get_XParam_INT(1)
	g_nOriginalYuanBao 	= Get_XParam_INT(2)
	g_nDisCountRate 	= Get_XParam_INT(3)
	g_nLifeYear 		= Get_XParam_INT(4)
	g_nLifeMonth 		= Get_XParam_INT(5)
	g_nLifeDaysofMonth 	= Get_XParam_INT(6)
	
end

--=========================================================
-- l¥n thÑ hai xác nh§n khuông H°i ði®u  ["Type"]"Ok"phän h°i giá tr¸ có"Ok"; ["Type"]"YesNo"phän h°i giá tr¸ có "Yes""No"
--=========================================================
function Fuli_ZhanLing_DiscountBuy_OnComfirmedBack(strRet)
	if nil == strRet then
		return
	end

	if "Yes" == strRet or "Ok" == strRet then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OnBuy" )
			Set_XSCRIPT_ScriptID(790035)
			Set_XSCRIPT_Parameter(0, g_nUsedItemBagIndex)
			Set_XSCRIPT_Parameter(1, 1)
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	end
end

--=========================================================
-- m£t biên ð±i m¾i
--=========================================================
-- !!!reloadscript =Fuli_ZhanLing_DiscountBuy
function Fuli_ZhanLing_DiscountBuy_Update(bOpen)
	
	local nUseItemTableId = PlayerPackage:GetItemTableIndex(g_nUsedItemBagIndex)
	local tSubInfo = g_tShowInfo[nUseItemTableId]
	if nil ~= tSubInfo then

		-- thiªt trí tiêu ð«
		Fuli_ZhanLing_DiscountBuy_DragTitle : SetText(tSubInfo.strTitle)

		-- thiªt trí ActionButton
		local theAction = DataPool:CreateActionItemForShow(tSubInfo.nGetItemID, 1)
		if 0 ~= theAction:GetID() then
			Fuli_ZhanLing_DiscountBuy_Page_Lace1Item : SetActionItem(theAction:GetID())
		end
	end
	
	-- nguyên thüy giá cä
	Fuli_ZhanLing_DiscountBuy_Original 	: SetText(ScriptGlobal_Format("#{TLZL_190802_126}", g_nOriginalYuanBao))

	-- chiªt kh¤u giá cä
	local nCurYB = math.ceil(g_nOriginalYuanBao * g_nDisCountRate / 100)

	-- PushDebugMessage("g_nOriginalYuanBao"..g_nOriginalYuanBao.."nCurYB"..nCurYB.."g_nDisCountRate"..g_nDisCountRate)

	Fuli_ZhanLing_DiscountBuy_Current 	: SetText(ScriptGlobal_Format("#{TLZL_190802_127}", nCurYB))

	-- th¶i hÕn có hi®u lñc thuyªt minh
	Fuli_ZhanLing_DiscountBuy_ItemTips 	: SetText(ScriptGlobal_Format("#{TLZL_190802_125}", g_nLifeYear, g_nLifeMonth, g_nLifeDaysofMonth))

	-- tay nãi ô vuông mông h°ng b¸ khóa
	LifeAbility : Lock_Packet_Item( g_nUsedItemBagIndex, 1 )



end

--=========================================================
-- trùng trí m£t biên
--=========================================================
function Fuli_ZhanLing_DiscountBuy_Reset()

	-- giäi tr× tay nãi ô vuông mông h°ng b¸ khóa
	if g_nUsedItemBagIndex >= 0 then
		LifeAbility : Lock_Packet_Item( g_nUsedItemBagIndex, 0 )
	end
	
	g_nUsedItemBagIndex = -1
	g_nOriginalYuanBao 	= -1
	g_nDisCountRate 	= -1
	g_nLifeYear 		= -1
	g_nLifeMonth 		= -1
	g_nLifeDaysofMonth 	= -1
end

--=========================================================
-- m£t biên xác nh§n cái nút
--=========================================================
function Fuli_ZhanLing_DiscountBuy_OK_Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnBuy" )
		Set_XSCRIPT_ScriptID(790035)
		Set_XSCRIPT_Parameter(0, g_nUsedItemBagIndex)
		Set_XSCRIPT_Parameter(1, 0)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

--=========================================================
-- ðóng cØa m£t biên
--=========================================================
function Fuli_ZhanLing_DiscountBuy_OnClose()	
	this:Hide()
	StopCareObject_Fuli_ZhanLing_DiscountBuy()
	-- trùng trí
	Fuli_ZhanLing_DiscountBuy_Reset()
end

--=========================================================
-- m£t biên che d¤u
--=========================================================
function Fuli_ZhanLing_DiscountBuy_OnHiden()
	StopCareObject_Fuli_ZhanLing_DiscountBuy()
	-- trùng trí
	Fuli_ZhanLing_DiscountBuy_Reset()
end

--=========================================================
-- quan tâm thao tác
--=========================================================
function BeginCareObject_Fuli_ZhanLing_DiscountBuy()
	-- quan tâm
	this:CareObject(g_nObjCaredIDClient, 1, "Fuli_ZhanLing_DiscountBuy")
end

function StopCareObject_Fuli_ZhanLing_DiscountBuy()
	-- hüy bö quan tâm
	if nil ~= g_nObjCaredIDClient and g_nObjCaredIDClient > 0 then
		this:CareObject(g_nObjCaredIDClient, 0, "Fuli_ZhanLing_DiscountBuy")
	end
	g_nServerObjID = -1
end

--=========================================================
-- ti«n tài näy sinh cái m¾i: M£t biên ð±i m¾i thuyên chuy¬n mµt l¥n  ti«n tài sñ ki®n thuyên chuy¬n mµt l¥n
--=========================================================
function Fuli_ZhanLing_DiscountBuy_MoneyUpdate()
	-- Fuli_ZhanLing_DiscountBuy_HaveJiaoZiNum : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )
	-- Fuli_ZhanLing_DiscountBuy_HaveGoldNum : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY")) )
end

--=========================================================
-- nguyên bäo näy sinh cái m¾i: M£t biên ð±i m¾i thuyên chuy¬n mµt l¥n  nguyên bäo sñ ki®n thuyên chuy¬n mµt l¥n
--=========================================================
function Fuli_ZhanLing_DiscountBuy_YuanBaoUpdate()
	-- Fuli_ZhanLing_DiscountBuy_HaveYuanBaoNum : SetText (tostring(Player:GetData("YUANBAO")))
end

--=========================================================
-- m£t biên v¸ trí
--=========================================================
function Fuli_ZhanLing_DiscountBuy_Frame_On_ResetPos()
	Fuli_ZhanLing_DiscountBuy_Frame:SetProperty("UnifiedPosition", g_Fuli_ZhanLing_DiscountBuy_Frame_UnifiedPosition)
end
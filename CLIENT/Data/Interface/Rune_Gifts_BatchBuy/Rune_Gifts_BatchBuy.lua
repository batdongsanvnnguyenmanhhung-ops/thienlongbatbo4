--l­ v§t ð±i cØa hàng phê lßþng ð±i
-- !!!reloadscript =Rune_Gifts_BatchBuy
local m_Frame_UnifiedXPosition
local m_Frame_UnifiedYPosition
local m_targetId = 0
local m_ObjCareID = 0
local ButtonType = 0
local m_ButtonType = 
{
	LiangPinGift=1, --????
	JingPinGift=2, --????
	ZhenPinGift=3, --????
	ShenPinGift=4, --????
}
local m_haveItemList =
{
	[m_ButtonType.LiangPinGift] = {Str="#{TYLW_200616_13}", Str1="#{TYLW_200616_20}"},
	[m_ButtonType.JingPinGift] = {Str="#{TYLW_200616_14}", Str1="#{TYLW_200616_21}"},
	[m_ButtonType.ZhenPinGift] = {Str="#{TYLW_200616_15}", Str1="#{TYLW_200616_22}"},
	[m_ButtonType.ShenPinGift] = {Str="#{TYLW_200616_16}", Str1="#{TYLW_200616_23}"},
}
local m_curButtonType = 0
local m_realIndex = 0

local m_CurNum = 1

--dñ thêm täi hàm s¯, có th¬ h½n næa chï có th¬ · trong này ðång kí k¸ch bän g¯c quan tâm chuy®n ki®n
function Rune_Gifts_BatchBuy_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("GIFTEXCHANGESHOP")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX", false);
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
end

--thêm täi cØa s± th¶i ði¬m thuyên chuy¬n hàm s¯, thêm täi cØa s± ði®u hát th¸nh hành dùng mµt l¥n
function Rune_Gifts_BatchBuy_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	m_Frame_UnifiedXPosition	= Rune_Gifts_BatchBuy_Frame:GetProperty("UnifiedXPosition");
	m_Frame_UnifiedYPosition	= Rune_Gifts_BatchBuy_Frame:GetProperty("UnifiedYPosition");
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Rune_Gifts_BatchBuy_ResetPos()
	Rune_Gifts_BatchBuy_Frame:SetProperty("UnifiedXPosition", m_Frame_UnifiedXPosition);
	Rune_Gifts_BatchBuy_Frame:SetProperty("UnifiedYPosition", m_Frame_UnifiedYPosition);
end
--hß·ng Ñng sñ ki®n hàm s¯, ðß½ng ðång kí chuy®n ki®n phát sinh tình hình ð£c bi®t lúc ¤y thuyên chuy¬n hàm s¯
function Rune_Gifts_BatchBuy_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 2022112311 then
		local nType = tonumber(arg1)
		if nType == 2 then --????????
			if (this:IsVisible()) then
				return
			end
			ButtonType = tonumber(arg2)
			m_realIndex = tonumber(arg3)
			m_curButtonType = tonumber(arg4)
			Rune_Gifts_BatchBuy_Show()
		elseif nType == 3 then
			if (this:IsVisible()) then
				Rune_Gifts_BatchBuy_Hide()
				return
			end
		end
	elseif event == "PACKAGE_ITEM_CHANGED_EX" then
		Rune_Gifts_BatchBuy_UpdateHaveItem()
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		Rune_Gifts_BatchBuy_Hide()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		Rune_Gifts_BatchBuy_ResetPos()
	elseif event == "ADJEST_UI_POS" then
		Rune_Gifts_BatchBuy_ResetPos()
	elseif event == "OBJECT_CARED_EVENT" then
		Rune_Gifts_BatchBuy_CareEvent(arg0,arg1,arg2)
	end

end
--bi¬u hi®n UI
function Rune_Gifts_BatchBuy_Show()
	Rune_Gifts_BatchBuy_ClearData()
	this:Show()
	Rune_Gifts_BatchBuy_Updata()
end
--che d¤u UI
function Rune_Gifts_BatchBuy_Hide()
	Rune_Gifts_BatchBuy_ClearData()
	Rune_Gifts_BatchBuy_NumberInput:SetProperty("DefaultEditBox", "False");
	this:Hide()
end

--rõ ràng s¯ li®u
function Rune_Gifts_BatchBuy_ClearData()
	m_CurNum = 1
end

function Rune_Gifts_BatchBuy_Updata()
	local nType , itemId, showItemId, needItemId, needItemNum,itemName = PlayerPackage:LuaFnGetCommonGiftDuiHuanShopGoodsInfo(ButtonType,m_realIndex)
	if nil == nType then
		Rune_Gifts_BatchBuy_OnHidden()
		return
	end
	if m_curButtonType < m_ButtonType.LiangPinGift or 
		m_curButtonType > m_ButtonType.ShenPinGift then
		Rune_Gifts_BatchBuy_OnHidden()
		return
	end
	if showItemId <= 0 then
		showItemId = itemId
	end
	local theAction = DataPool:CreateActionItemForShow(showItemId, 1)
	if theAction:GetID() ~= 0 then
		Rune_Gifts_BatchBuy_Item:SetActionItem(theAction:GetID())
		-- Rune_Gifts_BatchBuy_Item:ActionEnable()
		Rune_Gifts_BatchBuyBtnNumberBK:Hide()
		-- Rune_Gifts_BatchBuyBtnNumber:SetText("1")

		Rune_Gifts_BatchBuy_ItemName:SetText("#c614e30"..itemName)
		Rune_Gifts_BatchBuy_ItemPrice:SetText(ScriptGlobal_Format(m_haveItemList[m_curButtonType].Str, needItemNum))
	end
	Rune_Gifts_BatchBuy_UpdateHaveItem()

	Rune_Gifts_BatchBuy_NumberInput:SetProperty("DefaultEditBox", "True");
	Rune_Gifts_BatchBuy_NumberInput:SetText(tostring(1));
	Rune_Gifts_BatchBuy_NumberInput:SetSelected( 0, -1 );
end
function Rune_Gifts_BatchBuy_UpdateHaveItem()
	if m_curButtonType < m_ButtonType.LiangPinGift or 
		m_curButtonType > m_ButtonType.ShenPinGift then
		return
	end
	local nType , itemId, showItemId, needItemId, needItemNum,itemName = PlayerPackage:LuaFnGetCommonGiftDuiHuanShopGoodsInfo(ButtonType,m_realIndex)
	if nil == nType then
		Rune_Gifts_BatchBuy_OnHidden()
		return
	end
	local itemcount = PlayerPackage:CountAvailableItemByIDTable(needItemId)
	local canBuyNum = math.ceil(itemcount/needItemNum)
	-- local num = tonumber(Rune_Gifts_BatchBuy_NumberInput:GetText())
	Rune_Gifts_BatchBuy_TextNeed:SetText(ScriptGlobal_Format("#{TYLW_200616_36}", m_haveItemList[m_curButtonType].Str1))
	Rune_Gifts_BatchBuy_TextNeedNum:SetText("#L"..m_CurNum*needItemNum)
	Rune_Gifts_BatchBuy_TextHave:SetText(ScriptGlobal_Format("#{TYLW_200616_37}", m_haveItemList[m_curButtonType].Str1))
	if m_CurNum > canBuyNum then
		Rune_Gifts_BatchBuy_TextHaveNum:SetText("#cff0000"..itemcount)
	else
		Rune_Gifts_BatchBuy_TextHaveNum:SetText("#M"..itemcount)
	end
end

--##############ði¬m ðánh sñ ki®n ##############
function Rune_Gifts_BatchBuy_OnHidden()
	Rune_Gifts_BatchBuy_Hide()
end
function Rune_Gifts_BatchBuy_TextChanged()
	local nString = Rune_Gifts_BatchBuy_NumberInput:GetText()
	
	local num = 1
	
	if nString == nil or nString == "" then
		m_CurNum = 0
		Rune_Gifts_BatchBuy_UpdateHaveItem()
		return
	else
		num = tonumber(nString)
	end
	local nType , itemId, showItemId, needItemId, needItemNum,itemName = PlayerPackage:LuaFnGetCommonGiftDuiHuanShopGoodsInfo(ButtonType,m_realIndex)
	if nil == nType then
		Rune_Gifts_BatchBuy_OnHidden()
		return
	end
	local itemcount = PlayerPackage:CountAvailableItemByIDTable(needItemId)

	local canBuyNum = math.floor(itemcount/needItemNum)
	if(num > canBuyNum) then
		num = canBuyNum
	end
	if num <= 0 then
		num = 1
	end
	if m_CurNum ~= tonumber(nString) then
		m_CurNum = num
		Rune_Gifts_BatchBuy_NumberInput:SetText(tostring(m_CurNum))
		Rune_Gifts_BatchBuy_UpdateHaveItem()
	end
end
function Rune_Gifts_BatchBuy_CalMax()
	local nType , itemId, showItemId, needItemId, needItemNum,itemName = PlayerPackage:LuaFnGetCommonGiftDuiHuanShopGoodsInfo(ButtonType,m_realIndex)
	if nil == nType then
		Rune_Gifts_BatchBuy_OnHidden()
		return
	end
	local num = tonumber(Rune_Gifts_BatchBuy_NumberInput:GetText())
	local itemcount = PlayerPackage:CountAvailableItemByIDTable(needItemId)

	local canBuyNum = math.floor(itemcount/needItemNum)
	if canBuyNum < 1 then
		canBuyNum = 1
	end
	m_CurNum = canBuyNum
	Rune_Gifts_BatchBuy_NumberInput:SetText(tostring(canBuyNum))
	Rune_Gifts_BatchBuy_UpdateHaveItem()
end

function Rune_Gifts_BatchBuy_OKClick()
	-- local num = tonumber(Rune_Gifts_BatchBuy_NumberInput:GetText())
	if m_CurNum <= 0 then
		PushDebugMessage("#{TYLW_200616_40}")
		return
	end
	local nType , itemId, showItemId, needItemId, needItemNum,itemName = PlayerPackage:LuaFnGetCommonGiftDuiHuanShopGoodsInfo(ButtonType,m_realIndex)
	if nil == nType then
		Rune_Gifts_BatchBuy_OnHidden()
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("BatchExchangeItem")
		Set_XSCRIPT_ScriptID( 888089 )
		Set_XSCRIPT_Parameter(0, m_targetId)
		Set_XSCRIPT_Parameter(1, nType)
		Set_XSCRIPT_Parameter(2, itemId)
		Set_XSCRIPT_Parameter(3, m_CurNum)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
	Rune_Gifts_BatchBuy_OnHidden()
end
function Rune_Gifts_BatchBuy_CancelClick()
	Rune_Gifts_BatchBuy_OnHidden()
end
--####################################

function Rune_Gifts_BatchBuy_CareEvent(arg0,arg1,arg2)
	local ObjCaredID = tonumber(arg0)
	if( ObjCaredID ~= m_ObjCareID) then
		return
	end
	local ObjDistance = tonumber(arg2)
	if( (arg1 == "distance" and ObjDistance>MAX_OBJ_DISTANCE) or arg1=="destroy") then
		Rune_Gifts_BatchBuy_Hide()
	end
end
--PvP∂“ªª…ÃµÍ
-- !!!reloadscript =CampPVP2023_Shop
local m_Frame_UnifiedXPosition
local m_Frame_UnifiedYPosition

local ItemIDList = {}
local ItemNumList = {}
local ItemMoneyList = {}
local ShopID = 1
local Ys = 1
local MaxYS = 1
local g_Shop_PiLiangBuy = false --??????
local ItemType = {
	"Huy´n gi·p lÆnh: %s",
	"Gi·o ph˘: %s",
}
local nHaveMoney = 0
local m_itemListUI = {}

--‘§º”‘ÿ∫Ø ˝£¨ø…“‘∂¯«“÷ªƒ‹‘⁄†‚¿Ô◊¢≤·Ω≈±æπÿ–ƒµƒ ¬º˛
function CampPVP2023_Shop_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
end

--º”‘ÿ¥∞ø⁄µƒ ±∫Úµ˜”√µƒ∫Ø ˝£¨º”‘ÿ¥∞ø⁄ ±µ˜”√“ª¥Œ
function CampPVP2023_Shop_OnLoad()
	-- ±£¥ÊΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
	m_Frame_UnifiedXPosition	= CampPVP2023_Shop_Frame:GetProperty("UnifiedXPosition")
	m_Frame_UnifiedYPosition	= CampPVP2023_Shop_Frame:GetProperty("UnifiedYPosition")



	m_itemListUI = {
		{Buttn = CampPVP2023_Shop_Item1BK , ItemAction = CampPVP2023_Shop_Item1 , ItemPrice = CampPVP2023_Shop_ItemInfo1_GB, ItemLimit = CampPVP2023_Shop_Item1LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo1_Text },
		{Buttn = CampPVP2023_Shop_Item6BK , ItemAction = CampPVP2023_Shop_Item6 , ItemPrice = CampPVP2023_Shop_ItemInfo6_GB, ItemLimit = CampPVP2023_Shop_Item6LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo6_Text },
		{Buttn = CampPVP2023_Shop_Item11BK , ItemAction = CampPVP2023_Shop_Item11 , ItemPrice = CampPVP2023_Shop_ItemInfo11_GB, ItemLimit = CampPVP2023_Shop_Item11LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo11_Text },
		{Buttn = CampPVP2023_Shop_Item2BK , ItemAction = CampPVP2023_Shop_Item2 , ItemPrice = CampPVP2023_Shop_ItemInfo2_GB, ItemLimit = CampPVP2023_Shop_Item2LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo2_Text },
		{Buttn = CampPVP2023_Shop_Item7BK , ItemAction = CampPVP2023_Shop_Item7 , ItemPrice = CampPVP2023_Shop_ItemInfo7_GB, ItemLimit = CampPVP2023_Shop_Item7LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo7_Text },
		{Buttn = CampPVP2023_Shop_Item12BK , ItemAction = CampPVP2023_Shop_Item12 , ItemPrice = CampPVP2023_Shop_ItemInfo12_GB, ItemLimit = CampPVP2023_Shop_Item12LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo12_Text },
		{Buttn = CampPVP2023_Shop_Item3BK , ItemAction = CampPVP2023_Shop_Item3 , ItemPrice = CampPVP2023_Shop_ItemInfo3_GB, ItemLimit = CampPVP2023_Shop_Item3LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo3_Text },
		{Buttn = CampPVP2023_Shop_Item8BK , ItemAction = CampPVP2023_Shop_Item8 , ItemPrice = CampPVP2023_Shop_ItemInfo8_GB, ItemLimit = CampPVP2023_Shop_Item8LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo8_Text },
		{Buttn = CampPVP2023_Shop_Item13BK , ItemAction = CampPVP2023_Shop_Item13 , ItemPrice = CampPVP2023_Shop_ItemInfo13_GB, ItemLimit = CampPVP2023_Shop_Item13LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo13_Text },
		{Buttn = CampPVP2023_Shop_Item4BK , ItemAction = CampPVP2023_Shop_Item4 , ItemPrice = CampPVP2023_Shop_ItemInfo4_GB, ItemLimit = CampPVP2023_Shop_Item4LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo4_Text },
		{Buttn = CampPVP2023_Shop_Item9BK , ItemAction = CampPVP2023_Shop_Item9 , ItemPrice = CampPVP2023_Shop_ItemInfo9_GB, ItemLimit = CampPVP2023_Shop_Item9LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo9_Text },
		{Buttn = CampPVP2023_Shop_Item14BK , ItemAction = CampPVP2023_Shop_Item14 , ItemPrice = CampPVP2023_Shop_ItemInfo14_GB, ItemLimit = CampPVP2023_Shop_Item14LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo14_Text },
		{Buttn = CampPVP2023_Shop_Item5BK , ItemAction = CampPVP2023_Shop_Item5 , ItemPrice = CampPVP2023_Shop_ItemInfo5_GB, ItemLimit = CampPVP2023_Shop_Item5LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo5_Text },
		{Buttn = CampPVP2023_Shop_Item10BK , ItemAction = CampPVP2023_Shop_Item10 , ItemPrice = CampPVP2023_Shop_ItemInfo10_GB, ItemLimit = CampPVP2023_Shop_Item10LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo10_Text },
		{Buttn = CampPVP2023_Shop_Item15BK , ItemAction = CampPVP2023_Shop_Item15 , ItemPrice = CampPVP2023_Shop_ItemInfo15_GB, ItemLimit = CampPVP2023_Shop_Item15LimitNumber , ItemName = CampPVP2023_Shop_ItemInfo15_Text },
	}
	
	
	
	
end

--================================================
-- ª÷∏¥ΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
--================================================
function CampPVP2023_Shop_ResetPos()
	CampPVP2023_Shop_Frame:SetProperty("UnifiedXPosition", m_Frame_UnifiedXPosition);
	CampPVP2023_Shop_Frame:SetProperty("UnifiedYPosition", m_Frame_UnifiedYPosition);
end
--œÏ”¶ ¬º˛µƒ∫Ø ˝£¨µ±◊¢≤·µƒ ¬º˛∑¢…˙ ±ª·µ˜”√µƒ∫Ø ˝
function CampPVP2023_Shop_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 2024040618 then
		CampPVP2023_Shop_UpdateData()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 2024040619 then
		--	π∫¬Ú∫ÛÀ¢–¬
		local nHaveMoney = ZYPVP_RankList:Lua_ZYPVPVGetMoney(ShopID)
		CampPVP2023_Shop_Text1:SetText("#K"..ScriptGlobal_Format(ItemType[ShopID],tostring(nHaveMoney)))
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		CampPVP2023_Shop_OnHidden()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		CampPVP2023_Shop_ResetPos()
	elseif event == "ADJEST_UI_POS" then
		CampPVP2023_Shop_ResetPos()
	end

end
function CampPVP2023_Shop_UpdateData()
	this:Show()
	MaxYS = ZYPVP_RankList:Lua_ZYPVPVGetShopMaxCount()
	local nHaveMoney = ZYPVP_RankList:Lua_ZYPVPVGetMoney(ShopID)
	CampPVP2023_Shop_Text1:SetText("#K"..ScriptGlobal_Format(ItemType[ShopID],tostring(nHaveMoney)))
	CampPVP2023_Shop_CurrentlyPage:SetText("#K"..tostring(Ys).."/"..tostring(MaxYS))
	for i=1,15 do
		local nIndex = (Ys - 1)*15 + i
		local nItemID,nMoney,nNum = ZYPVP_RankList:Lua_ZYPVPVGetShopData(nIndex)
		m_itemListUI[i].Buttn:Hide()
		if nItemID > 0 then
			m_itemListUI[i].Buttn:Show()
			local theAction = GemMelting:UpdateProductAction(nItemID)
			m_itemListUI[i].ItemAction:SetActionItem(theAction:GetID())
			m_itemListUI[i].ItemPrice:SetText("#K"..ScriptGlobal_Format(ItemType[ShopID],tostring(nMoney)))
			if nNum < 1 then
				nNum = 1
			end
			m_itemListUI[i].ItemLimit:SetText(tostring(nNum))
			m_itemListUI[i].ItemName:SetText("#e6600ff#gFF00FF"..theAction:GetName())	
		end
	end
	if MaxYS == 1 then
		CampPVP2023_Shop_UpPage:Disable()
		CampPVP2023_Shop_DownPage:Disable()
	else
		CampPVP2023_Shop_UpPage:Enable()
		CampPVP2023_Shop_DownPage:Enable()	
	end
	
	
	if Ys == 1 then
		CampPVP2023_Shop_UpPage:Disable()
	end
	
	if Ys == MaxYS then
		CampPVP2023_Shop_DownPage:Disable()
	end
	if ShopID == 1 then
		CampPVP2023_Shop_Page1:SetCheck(1)
		CampPVP2023_Shop_Page2:SetCheck(0)
	else
		CampPVP2023_Shop_Page1:SetCheck(0)
		CampPVP2023_Shop_Page2:SetCheck(1)
	end
end
-- …œ“ª“≥
function CampPVP2023_Shop_UpPageClick()
	Ys = Ys - 1
	if Ys <= 0 then
		Ys = 1
	end
	CampPVP2023_Shop_UpdateData()
end
--œ¬“ª“≥
function CampPVP2023_Shop_DownPageClick()
	Ys = Ys + 1
	CampPVP2023_Shop_UpdateData()
end
-- π∫¬Ú
function CampPVP2023_Shop_ItemClicked(idx)
	if idx < 1 or idx > 15 then
		return
	end
	local nIndex = (Ys - 1)*15 + idx
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name( "PVP_ShopBuy" );
		Set_XSCRIPT_ScriptID( 980001 );				-- ????
		Set_XSCRIPT_Parameter( 0,ShopID);		-- ???
		Set_XSCRIPT_Parameter( 1,nIndex);		-- ???
		Set_XSCRIPT_ParamCount( 2 );				-- ????
	Send_XSCRIPT()	
end


-- ◊”…ÃµÍ«–ªª ????!!!!
function CampPVP2023_Shop_PageClick(idx)
	if idx < 1 or idx > 2 then
		return
	end
	ShopID = idx
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name( "OpenPVPShop" );
		Set_XSCRIPT_ScriptID( 980001 );				-- ????
		Set_XSCRIPT_Parameter( 0,ShopID);		-- ???
		Set_XSCRIPT_ParamCount( 1 );				-- ????
	Send_XSCRIPT()
end




function CampPVP2023_Shop_OnHidden()
	ShopID = 1
	Ys = 1	
	nHaveMoney = 0
	this:Hide()
end
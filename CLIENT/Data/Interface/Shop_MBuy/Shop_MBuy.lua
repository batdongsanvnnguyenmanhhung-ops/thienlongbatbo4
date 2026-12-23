--phó phí cØa hàng cäi tÕo, nguyên bäo cØa hàng phê lßþng mua  by liuyong
-- !!!reloadscript =Shop_MBuy

local CU_YUANBAO			= 5	-- ?
local g_MaxBuyNum_PerTime = 7500		-- ????????????????????????????7500
local g_ItemMax = 0;
local g_ItemIdx = -1;
local g_ItemTableIdx = -1;
local g_ItemDefaultNum = 1;
local g_Friendgroup = 0
local g_Friendindex = -1
local g_Friendguid = ""
local g_FriendName = ""
local g_bFromRecentBooth = 0
local g_MaxInt = 2147483647
local ShopUnitID = {
		YuanBao = 5,			--??
		Bind = 9,					--????
		-- GiftToken = 10,		--phän khoán
}


function Shop_MBuy_PreLoad()
	this:RegisterEvent("OPEN_YUANBAOSHOP_MULTI_BUYWND");
	this:RegisterEvent("UPDATE_YUANBAO");
	this:RegisterEvent("CLOSE_BOOTH");
	-- this:RegisterEvent("OPEN_GIVEGIFT_COMPLETE_CHOOSE");
	-- this:RegisterEvent("OPEN_YUANBAOSHOP_RECENTLY")
end

function Shop_MBuy_OnLoad()

end
function Shop_MBuy_OnEvent(event)
	if(event == "OPEN_YUANBAOSHOP_MULTI_BUYWND") then
		-- g_bFromRecentBooth = tonumber(arg1)
		--Shop_MBuy_Open phäi ·  g_bFromRecentBooth phú giá tr¸ m£t sau
		Shop_MBuy_Open(tonumber(arg0));

		-- này shopthân mình hÕn chª trß¾c không bö thêm  v« sau nªu c¥n Tái thêm  2022-9-15  nh± tr°ng  
		-- local nCurShopLimit = GetMultiUpperLimit()
		-- g_MaxBuyNum_PerTime = nCurShopLimit
		if g_MaxBuyNum_PerTime > 7500 then
			g_MaxBuyNum_PerTime = 7500
		end
	elseif(event == "CLOSE_BOOTH") then
		this:Hide();
	elseif( (event == "UPDATE_YUANBAO" or event == "UPDATE_ZENGDIAN" or event == "UPDATE_BIND_YUANBAO") and this:IsVisible() ) then
		--c¥n tiêu phí
		local num = tonumber(Shop_MBuy_InputNum:GetText());
		if(nil == num or(num and num < 0)) then
			Shop_MBuy_Price_Yuanbao:SetText("0")
			return;
		end

		if(num > g_MaxBuyNum_PerTime) then
			num = g_MaxBuyNum_PerTime;
		end

		Shop_MBuy_UpdateCurMoneyInfo(num)
	-- elseif ( event == "OPEN_YUANBAOSHOP_RECENTLY" ) then
	-- 	if g_bFromRecentBooth > 0 then
	-- 		Shop_MBuy_Close_Clicked()
	-- 	end
	end
end

function Shop_MBuy_Open( idx )

	-- nh¸ c¤p m§t mã  ði®n thoÕi m§t bäo ki¬m tra
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end

	--cØa hàng là tiêu hao nguyên bäo
	local i = 0;
	--v¸ trí này v§t ph¦m ch°ng s¯ lßþng là l¾n h½n 1 Ðích
	g_ItemMax = NpcShop:EnumItemMaxOverlay(idx);

	g_ItemIdx = idx;
	local	nPrice	= NpcShop:EnumItemPrice(g_ItemIdx);
	local theAction = EnumAction(idx, "boothitem");
	-- if g_bFromRecentBooth > 0 then
	-- 	theAction = EnumAction(idx, "yuanbaorecently");
	-- 	nPrice = NpcShop:EnumItemPriceRecently(g_ItemIdx);
	-- end
	g_ItemTableIdx = theAction:GetItemTableIndex()
	if theAction:GetID() ~= 0 then
		Shop_MBuy_Item:SetActionItem(theAction:GetID());
		if(theAction:GetItemColorInShop() ~= "") then
			Shop_MBuy_ItemInfo_Text:SetText( theAction:GetItemColorInShop()..theAction:GetName() );
		else
			Shop_MBuy_ItemInfo_Text:SetText( theAction:GetName() );
		end

		if (NpcShop:GetShopType("unit") == ShopUnitID.YuanBao) then
			Shop_MBuy_ItemInfo_GB:SetText("#cfff263".."#{YBSD_081225_101}" .. tostring(nPrice))
		elseif (NpcShop:GetShopType("unit") == ShopUnitID.Bind) then
			Shop_MBuy_ItemInfo_GB:SetText("#cfff263".."#{FQ_101210_17}" .. tostring(nPrice))
		-- elseif (NpcShop:GetShopType("unit") == ShopUnitID.GiftToken) then
			-- Shop_MBuy_ItemInfo_GB:SetText("#cfff263".."#{YBFQ_XML_1}" .. tostring(nPrice))
		end
	else
		Shop_MBuy_Item:SetActionItem(-1);
		Shop_MBuy_ItemInfo_Text:SetText("");
		Shop_MBuy_ItemInfo_GB:SetText("");
	end
	Shop_MBuy_InputNum:SetProperty("DefaultEditBox", "True");
	Shop_MBuy_InputNum:SetText(tostring(g_ItemDefaultNum));
	Shop_MBuy_InputNum:SetSelected( 0, -1 );

	Shop_MBuy_UpdateCurMoneyInfo(g_ItemDefaultNum)

	-- che d¤u l¾n nh¤t cái nút  nh± tr°ng không ra phóng này công nång
	-- Shop_MBuy_MAX : Hide()

	this:Show();

end

function Shop_MBuy_UpdateCurMoneyInfo(num)
	local	nPrice	= NpcShop:EnumItemPrice(g_ItemIdx);
	-- if g_bFromRecentBooth > 0 then
	-- 	nPrice = NpcShop:EnumItemPriceRecently(g_ItemIdx);
	-- end
	if nPrice > 0 and Division(g_MaxInt, nPrice) < num then
		Shop_MBuy_Price_Yuanbao:SetText("0")
		PushDebugMessage("#{FFSDGZ_120615_127}")
		return
	end
	if (NpcShop:GetShopType("unit") == ShopUnitID.YuanBao) then
		local playerCoin_yuanbao = Player:GetData("YUANBAO");
		Shop_MBuy_Price:SetText("#{FFSDGZ_120615_24}")
		Shop_MBuy_Cash:SetText("#{FFSDGZ_120615_25}")
		--c¥n tiêu phí
		local needYuanBaoColor = ""
		local nNeedMoney = Lua_Multiply(num, nPrice)
		if playerCoin_yuanbao >= nNeedMoney then
			needYuanBaoColor="#cfff263"
			Shop_MBuy_Buy:Enable()
		else
			needYuanBaoColor="#cff0000"
			Shop_MBuy_Buy:Disable()
		end
		Shop_MBuy_Price_Yuanbao:SetText(needYuanBaoColor..tostring( nNeedMoney ))
		--thân th¬ mang theo
		Shop_MBuy_Cash_Yuanbao:SetText("#cfff263"..tostring(playerCoin_yuanbao))
		--s¯ lßþng

	elseif (NpcShop:GetShopType("unit") == ShopUnitID.Bind) then
		local playerCoin_bindyuanbao = Player:GetData("BIND_YUANBAO");
		local playerCoin_yuanbao = Player:GetData("YUANBAO");
		Shop_MBuy_Price:SetText("C¥n vòng lÕi:")
		Shop_MBuy_Cash:SetText("Có ðßþc vòng lÕi:")

		--c¥n tiêu phí
		local needYuanBaoColor = ""
		local nNeedMoney = Lua_Multiply(num, nPrice)
		if playerCoin_bindyuanbao + playerCoin_yuanbao >= nNeedMoney then
			needYuanBaoColor="#cfff263"
			Shop_MBuy_Buy:Enable()
		else
			needYuanBaoColor="#cff0000"
			Shop_MBuy_Buy:Disable()
		end
		Shop_MBuy_Price_Yuanbao:SetText(needYuanBaoColor..tostring( nNeedMoney))
		--thân th¬ mang theo
		--Shop_MBuy_Cash_Yuanbao:SetText("#cfff263"..playerCoin_bindyuanbao.."/"..playerCoin_yuanbao)
		Shop_MBuy_Cash_Yuanbao:SetText("#cfff263"..Player:GetData("BIND_YUANBAO"))
		--s¯ lßþng
	-- elseif (NpcShop:GetShopType("unit") == ShopUnitID.GiftToken) then
	-- 	local playerCoin_Token = Player:GetData("GIFTTOKEN");
	-- 	Shop_MBuy_Price:SetText("#{FFSDGZ_120615_69}")
	-- 	Shop_MBuy_Cash:SetText("#{FFSDGZ_120615_70}")

	-- 	--c¥n tiêu phí
	-- 	local needYuanBaoColor = ""
	-- 	local nNeedMoney = Lua_Multiply(num, nPrice)
	-- 	if playerCoin_Token >= nNeedMoney then
	-- 		needYuanBaoColor="#cfff263"
	-- 		Shop_MBuy_Buy:Enable()
	-- 	else
	-- 		needYuanBaoColor="#cff0000"
	-- 		Shop_MBuy_Buy:Disable()
	-- 	end
	-- 	Shop_MBuy_Price_Yuanbao:SetText(needYuanBaoColor..tostring( nNeedMoney))
	-- 	--thân th¬ mang theo
	-- 	Shop_MBuy_Cash_Yuanbao:SetText("#cfff263"..tostring(playerCoin_Token))
	-- 	--s¯ lßþng
	end
end

function Shop_MBuy_CalMax()

	if g_ItemIdx == nil or g_ItemIdx < 0 then
		return
	end
	local theAction = EnumAction(g_ItemIdx, "boothitem");
	
	
	local 	nMaxCount = CalcItemSpace_BindProperty(theAction:GetItemTableIndex()) --????????????????
	--s¯ lßþng Vi linh  ô vuông không ðü
	if nMaxCount == 0 then
		local SpaceType = CalcItemSpaceType(theAction:GetItemTableIndex())
		if SpaceType == 1 then
			PushDebugMessage("#{PLYH_171128_01}")
		end
		if SpaceType == 2 then
			PushDebugMessage("#{PLYH_171128_02}")
		end		
		Shop_MBuy_InputNum:SetText("0");
		return;
	end
	
	local	nPrice	= NpcShop:EnumItemPrice(g_ItemIdx);
	-- if g_bFromRecentBooth > 0 then
	-- 	theAction = EnumAction(g_ItemIdx, "yuanbaorecently");
	-- 	nPrice = NpcShop:EnumItemPriceRecently(g_ItemIdx);
	-- end
	local	nPileNum = theAction:GetNum();
	nMaxCount = math.floor(nMaxCount/nPileNum);
	local	nTotalMoney = 0
	if (NpcShop:GetShopType("unit") == ShopUnitID.YuanBao) then
		nTotalMoney = Player:GetData("YUANBAO");
		--Tân tång phán ðoán, hay không có cûng ðü ti«n mua 1 cái ðÕo cø
		if math.floor(nTotalMoney/nPrice) == 0 then
			PushDebugMessage("#{PLYH_171128_03}")
		end
	elseif (NpcShop:GetShopType("unit") == ShopUnitID.Bind) then
		nTotalMoney = Player:GetData("YUANBAO") + Player:GetData("BIND_YUANBAO");
		if math.floor(nTotalMoney/nPrice) == 0 then
			PushDebugMessage("#{PLYH_171128_05}")
		end
	elseif (NpcShop:GetShopType("unit") == ShopUnitID.GiftToken) then
		nTotalMoney = Player:GetData("GIFTTOKEN");
		if math.floor(nTotalMoney/nPrice) == 0 then
			PushDebugMessage("#{PLYH_171128_06}")
		end
	end
	
	local	nMaxCanBuyByMoney = math.floor(nTotalMoney/nPrice)
	if nMaxCount > nMaxCanBuyByMoney then
		nMaxCount = nMaxCanBuyByMoney
	end
	if nMaxCount > g_MaxBuyNum_PerTime then
		nMaxCount = g_MaxBuyNum_PerTime
	end
	Shop_MBuy_InputNum:SetText(tostring(nMaxCount));
end

function Shop_MBuy_TextChanged()
	local num = tonumber(Shop_MBuy_InputNum:GetText());
	if(nil == num or(num and num < 0)) then
		Shop_MBuy_Price_Yuanbao:SetText("0")
		return;
	end
	if(num > g_MaxBuyNum_PerTime) then
		num = g_MaxBuyNum_PerTime;
		Shop_MBuy_InputNum:SetText(tostring(num))
	end

	Shop_MBuy_UpdateCurMoneyInfo(num)
end
function Shop_MBuy_Close_Clicked()
	this:Hide()
end
--quay ð¥u lÕi cùng bày ra xác nh§n hay không phäi l¥n thÑ hai xác nh§n
function Shop_MBuy_BuyMulti_Clicked()
	local num = tonumber(Shop_MBuy_InputNum:GetText());
	if num ~= nil and num > 0 then
		NpcShop:BulkBuyItem(g_ItemIdx,num, g_bFromRecentBooth);
		Shop_MBuy_Close_Clicked()
	else
		PushDebugMessage("#{FFSDGZ_120615_47}")
	end
end
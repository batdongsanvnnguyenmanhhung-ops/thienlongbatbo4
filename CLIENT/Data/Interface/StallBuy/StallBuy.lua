--mua v§t ph¦m cùng trân thú m£t biên
local STALL_BUTTONS_NUM = 20;
local STALL_BUTTON = {};

-- dß¾i ðây hai cái giá tr¸ c¥n bäo trì ð°ng bµ (v§t ph¦m ID, v§t ph¦m v¸ trí)
local g_nCurSelectItemID = -1;
local g_nCurSelectItem = -1;

local g_CurrentPage = -1;
local g_DefaultPage = -1;

local PAGE_ITEM  =0;
local PAGE_PET   =1;

local objCared = -1;
local MAX_OBJ_DISTANCE = 6.0;

local g_nCutSelectPet = -1;

local g_nPetID = {};				--??ID?

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_StallBuy_Frame_UnifiedXPosition;
local g_StallBuy_Frame_UnifiedYPosition;

--===============================================
-- OnLoad()
--===============================================
function StallBuy_PreLoad()

	this:RegisterEvent("OPEN_STALL_BUY");
	this:RegisterEvent("CLOSE_STALL_BUY");
	this:RegisterEvent("STALL_BUY_SELECT");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("UPDATE_STALL_BUY");
	this:RegisterEvent("UNIT_MONEY");
	this:RegisterEvent("UPDATE_YUANBAO");

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

end

function StallBuy_OnLoad()

	STALL_BUTTON[1] 	= StallBuy_Item1;
	STALL_BUTTON[2] 	= StallBuy_Item2;
	STALL_BUTTON[3] 	= StallBuy_Item3;
	STALL_BUTTON[4] 	= StallBuy_Item4;
	STALL_BUTTON[5] 	= StallBuy_Item5;
	STALL_BUTTON[6] 	= StallBuy_Item6;
	STALL_BUTTON[7] 	= StallBuy_Item7;
	STALL_BUTTON[8] 	= StallBuy_Item8;
	STALL_BUTTON[9] 	= StallBuy_Item9;
	STALL_BUTTON[10] 	= StallBuy_Item10;
	STALL_BUTTON[11] 	= StallBuy_Item11;
	STALL_BUTTON[12] 	= StallBuy_Item12;
	STALL_BUTTON[13] 	= StallBuy_Item13;
	STALL_BUTTON[14]	= StallBuy_Item14;
	STALL_BUTTON[15]	= StallBuy_Item15;
	STALL_BUTTON[16]	= StallBuy_Item16;
	STALL_BUTTON[17]	= StallBuy_Item17;
	STALL_BUTTON[18]	= StallBuy_Item18;
	STALL_BUTTON[19]	= StallBuy_Item19;
	STALL_BUTTON[20]	= StallBuy_Item20;

	for i=0, 20  do
		g_nPetID[i] = -1;
	end

	--tÕm th¶i che ch¡n tha ðµng công nång
	for i=1 ,STALL_BUTTONS_NUM     do
		STALL_BUTTON[i]:SetProperty("DraggingEnabled","False");
	end

	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_StallBuy_Frame_UnifiedXPosition	= StallBuy_Frame : GetProperty("UnifiedXPosition");
	g_StallBuy_Frame_UnifiedYPosition	= StallBuy_Frame : GetProperty("UnifiedYPosition");

end

--===============================================
-- OnEvent()
--===============================================
function StallBuy_OnEvent(event)

	--PushDebugMessage ("StallBuy : "..event)

	if(event == "OPEN_STALL_BUY") then
		StallBuy_OnStallBuyOpen()

	elseif(event == "UPDATE_STALL_BUY") then
		g_nCurSelectItemID = -1;
		g_nCurSelectItem = -1;
		--StallBuy_Buy:Disable();
		--thanh Không yªt giá
		StallBuy_TargetPrice_Money:SetProperty("MoneyNumber","");
		--thanh Không nguyên bäo yªt giá
		StallBuy_TargetPrice_Yuanbao:SetText("#cff99000 #WNguyên bäo")
		-- ði«n quán chü tên
		StallBuy_Master_Text:SetText("Quán chü: " .. StallBuy:GetStallerName());
		-- ði«n quán chü GUID
		StallBuy_ID_Text:SetText("ID:" .. StallBuy:GetGuid());
		--Tá Khai c¥n trang m£t
		StallBuy_ChangePage(g_CurrentPage);

	elseif(event == "STALL_BUY_SELECT") then
		StallBuy_TargetPrice_Money:SetProperty("MoneyNumber","");
		StallBuy_SelectUpdate();

	elseif(event == "CLOSE_STALL_BUY") then
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "StallBuy");
		this:Hide();

	elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			StallBuy:CloseStallMessage();
			this:Hide();
			--hüy bö quan tâm
			this:CareObject(objCared, 0, "StallBuy");
		end

	elseif (event == "UNIT_MONEY") then
		StallBuy_modifymoney();

	elseif (event == "UPDATE_YUANBAO") then
		local nCoinType = StallBuy:GetStallType()
		if(nCoinType == 1) then
			local nYuanbao = Player:GetData("YUANBAO");
			if(nYuanbao ~= nil) then
				StallBuy_Cash_Yuanbao:SetText("#Y"..nYuanbao.." Nguyên bäo")
			end
		end

	end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		StallBuy_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí	
		StallBuy_Frame_On_ResetPos()
	end

end

--===============================================
-- SelectUpdate
--===============================================
function StallBuy_OnStallBuyOpen()
	this:Show();

  --Tá Khai nh¡n lÕi hãy
	StallBuy:OpenMessageFrame()

	--quan tâm giao d¸ch ð¯i tßþng
	objCared = tonumber(arg0);
	this:CareObject(objCared, 1, "StallBuy");

	--theo s¯ li®u trong ao nh§n ðßþc thiªu tïnh trang m£t
	--g_DefaultPage = StallBuy:GetDefaultPage();
	g_DefaultPage = StallBuy_GetDefalutPage();

	g_CurrentPage = g_DefaultPage;

	if(g_CurrentPage == PAGE_ITEM)  then
		StallBuy_Item:SetCheck(1);
		StallBuy_Pet:SetCheck(0);
	else
		StallBuy_Item:SetCheck(0);
		StallBuy_Pet:SetCheck(1);
	end

	g_nCurSelectItemID = -1;
	g_nCurSelectItem = -1;

	--thanh Không yªt giá
	StallBuy_TargetPrice_Money:SetProperty("MoneyNumber","");

	--thanh Không nguyên bäo yªt giá
	StallBuy_TargetPrice_Yuanbao:SetText("#cff99000 #WNguyên bäo")
	-- ði«n quán chü tên
	StallBuy_Master_Text:SetText("Quán chü: " .. StallBuy:GetStallerName());
	-- ði«n quán chü GUID
	StallBuy_ID_Text:SetText("ID:" .. StallBuy:GetGuid());

	--Tá Khai c¥n trang m£t
	StallBuy_ChangePage(g_CurrentPage);


	StallBuy_Cash_Money:Hide();
	StallBuy_Cash_Yuanbao:Hide();
	StallBuy_TargetPrice_Yuanbao:Hide();
	StallBuy_TargetPrice_Money:Hide();

	local nCoinType = StallBuy:GetStallType()

	-- nªu là Kim T® bãi quán
	if (nCoinType == 0) then
		StallBuy_Cash_Money:Show();
		StallBuy_Cash_Yuanbao:Hide();
		StallBuy_TargetPrice_Money:Show();
		StallBuy_Pet:Show();
		StallBuy_Cash:SetText("#{INTERFACE_XML_761}");

	-- Nguyên Bäo Bài Than
	elseif( nCoinType == 1 ) then
		StallBuy_Cash_Yuanbao:Show();
		StallBuy_Cash_Money:Hide();
		StallBuy_TargetPrice_Yuanbao:Show();
		StallBuy_Pet:Show();
		StallBuy_Cash:SetText("#{YBBT_81021_06}");
	else
		PushDebugMessage("Bãi quán loÕi hình sai l¥m");
	end
end

--===============================================
-- thu hoÕch cam ch¸u trang m£t
--===============================================
function StallBuy_GetDefalutPage()

	--local nCoinType = StallBuy:GetStallType()

	--if( nCoinType == 1 ) then
	--	return  PAGE_ITEM;
	--end

	return StallBuy:GetDefaultPage();

end

--===============================================
-- SelectUpdate
--===============================================
function StallBuy_SelectUpdate()

	local theAction = EnumAction(arg0+0, "st_other");

	g_nCurSelectItemID = theAction:GetID();
	g_nCurSelectItem = 0+arg0;

	for i=1, STALL_BUTTONS_NUM do
		if(i==arg0+1) then
			STALL_BUTTON[i]:SetPushed(1);
			--StallBuy_Buy:Enable();

		else
			STALL_BUTTON[i]:SetPushed(0);
		end
	end

	--ðóng cØa lúc trß¾c b¡n ra hay không mua nêu lên khuông
	CloseMessageBoxCommon()

	--bi¬u hi®n yªt giá
	local nMoney;
	local nGoldCoin;
	local nSilverCoin;
	local nCopperCoin;

	nMoney = StallBuy:GetPrice("item",arg0+0);

	local nCoinType = StallBuy:GetStallType()

	-- nªu là Kim T® bãi quán
	if (nCoinType == 0) then
		StallBuy_SetItemOrPetPrice(0, nMoney);
		--StallBuy_TargetPrice_Money:SetProperty("MoneyNumber",tostring(nMoney));

	-- Nguyên Bäo Bài Than
	elseif( nCoinType == 1 ) then
		StallBuy_SetItemOrPetPrice(1, nMoney);
		--StallBuy_TargetPrice_Yuanbao: SetText("#Y". . Tostring(nMoney). . " Nguyên bäo");
	else
		PushDebugMessage("Bãi quán loÕi hình sai l¥m");
	end
end


--===============================================
-- StallBuy_UpdateFrame
--===============================================
function StallBuy_UpdateFrame()

	StallBuy_ClearSelect();

	--ði«n chính mình ti«n tài s±
	local nMoney;
	local nGoldCoin;
	local nSilverCoin;
	local nCopperCoin;

	nMoney,nGoldCoin,nSilverCoin,nCopperCoin = Player:GetData("MONEY");
	local nYuanbao = Player:GetData("YUANBAO")
	local nCoinType = StallBuy:GetStallType()
	-- nªu là Kim T® bãi quán
	if (nCoinType == 0) then
		StallBuy_Cash_Money:SetProperty("MoneyNumber",tostring(nMoney));
	-- Nguyên Bäo Bài Than
	elseif( nCoinType == 1 ) then
		StallBuy_Cash_Yuanbao:SetText("#Y"..tostring(nYuanbao).." Nguyên bäo");
	else
		PushDebugMessage("Bãi quán loÕi hình sai l¥m");
	end

	StallBuy_Name_Text:SetText("Qu¥y hàng danh: " .. StallBuy:GetStallName());

	if(g_CurrentPage == PAGE_ITEM)     then
		StallBuy_UpdateItem();
	elseif (g_CurrentPage == PAGE_PET) then
		StallBuy_UpdatePet();
	end

	StallBuy_SetTabColor();

end

--===============================================
-- ði¬m ðánh mua
--===============================================
function StallBuy_Buy_Clicked()

	local nCoinType = StallBuy:GetStallType();

	if (nCoinType == 1) then
		local nSelfYuanbao = Player:GetData("YUANBAO");

		--local nPriceYuanbao = StallBuy:GetPrice("item", g_nCurSelectItem);
		--local nItemName = StallBuy:GetItemName(g_nCurSelectItemID);
		local nPriceYuanbao = 0;
		local nItemName = "";

		if(g_CurrentPage == PAGE_ITEM) then
			nPriceYuanbao = StallBuy:GetPrice("item", g_nCurSelectItem);
			nItemName = StallBuy:GetItemName(g_nCurSelectItemID);
			if( nItemName == nil or nPriceYuanbao == nil) then
				PushDebugMessage("Xin lña ch÷n các hÕ c¥n v§t ph¦m");
				return
			end
		else
			local nMyPetName = "";
			if(g_nCutSelectPet == -1)  then
				PushDebugMessage("Xin lña ch÷n các hÕ c¥n trân thú");
				return;
			end
			nItemName, nMyPetName = StallBuy:EnumPet(g_nCutSelectPet);
			nPriceYuanbao = StallBuy:GetPrice("pet",g_nPetID[g_nCutSelectPet]);
			if( nItemName == nil or nPriceYuanbao == nil) then
				PushDebugMessage("Xin lña ch÷n các hÕ c¥n trân thú");
				return
			end
		end

		if (nPriceYuanbao > nSelfYuanbao) then
			if(g_CurrentPage == PAGE_ITEM) then
				PushDebugMessage("#{YBBT_81021_07}");
			else
				PushDebugMessage("#{YBBT_90211_1}");
			end
			return
		else
			local nRet,nPrice = StallBuy:CheckItemPrice(g_nCurSelectItemID,g_nCurSelectItem)
			--nªu phän h°i 1  ðÕi bi¬u vßþt qua phía trß¾c mua 100%   nêu lên  
			if nRet == 1 then
				StallBuy_OnBtnBuyOK()
			else
				MessageBoxCommon("#{YBBT_081023_3}", "#{YBBT_081023_4}"..nItemName.."#{YBBT_081023_5}"..nPriceYuanbao.."#{YBBT_081023_6}", "StallBuy", "OnBtnBuyOK()", "OnBtnBuyCancel()");
			end
		end

	else
		StallBuy_OnBtnBuyOK()
	end
end

function StallBuy_OnBtnBuyOK()
	local nRet,nPrePrice = StallBuy:CheckItemPrice(g_nCurSelectItemID,g_nCurSelectItem) 
	--nªu phän h°i 1  ðÕi bi¬u vßþt qua phía trß¾c mua 100%   nêu lên  
	if nRet == 1 then
		local nCoinType = StallBuy:GetStallType();
		local nItemName = StallBuy:GetItemName(g_nCurSelectItemID);
		local nItemNum  = StallBuy:GetItemNum(g_nCurSelectItemID);
		if nItemNum <= 0 then
			return
		end
		nPriceYuanbao = StallBuy:GetPrice("item", g_nCurSelectItem);
		local MsgBox;
		-- nªu là Kim T® bãi quán
		local nPriceYuanbao  =  nPriceYuanbao/nItemNum;
		local strMoney = string.format("%.2f", nPriceYuanbao)
		if (nCoinType == 0) then 
			MsgBox = ScriptGlobal_Format("#{BTDB_141021_02}",nItemName,strMoney,nPrePrice)
		-- Nguyên Bäo Bài Than
		elseif( nCoinType == 1 ) then  
			MsgBox = ScriptGlobal_Format("#{BTDB_141021_01}",nItemName,strMoney,nPrePrice)
		else
			PushDebugMessage("Bãi quán loÕi hình sai l¥m");
			return
		end 
		MessageBoxCommon("#{YBBT_081023_3}", MsgBox, "StallBuy", "OnBtnConfirmOK()", "OnBtnConfirmCancel()");
		return 
	end 
	if( g_CurrentPage == PAGE_ITEM )  then
		StallBuy:BuyItem(g_nCurSelectItemID,g_nCurSelectItem);
	else
		if(g_nCutSelectPet == -1)  then
			return;
		end
		StallBuy:BuyPet(g_nPetID[g_nCutSelectPet]);
	end
end

function StallBuy_OnBtnConfirmOK() 
	if( g_CurrentPage == PAGE_ITEM )  then
		StallBuy:BuyItem(g_nCurSelectItemID,g_nCurSelectItem);
	else
		if(g_nCutSelectPet == -1)  then
			return;
		end
		StallBuy:BuyPet(g_nPetID[g_nCutSelectPet]);
	end
end

function StallBuy_OnBtnConfirmCancel()
end
function StallBuy_OnBtnBuyCancel()
end

--===============================================
-- ði¬m giã khai qu¥y hàng tin tÑc
--===============================================
function StallBuy_Message_Clicked()

	StallBuy:OpenMessageBuy();

end

--===============================================
-- ðóng cØa cái nút
--===============================================
function StallBuy_Close_Clicked()

	--hüy bö quan tâm
	this:CareObject(objCared, 0, "StallBuy");
	StallBuy:CloseStallMessage();
	CloseMessageBoxCommon();
	CloseInputYuanbao();

	this:Hide();

end

--===============================================
-- bi¬u hi®n v§t ph¦m
--===============================================
function StallBuy_UpdateItem()
	local nItemNum = GetActionNum("st_other");
	for i=0, STALL_BUTTONS_NUM - 1  do
		local theAction = EnumAction(i, "st_other");
		if theAction:GetID() ~= 0 then
			STALL_BUTTON[i+1]:SetActionItem(theAction:GetID());
		else
			STALL_BUTTON[i+1]:SetActionItem(-1);
		end
	end
end

--===============================================
-- bi¬u hi®n trân thú
--===============================================
function StallBuy_UpdatePet()
	StallBuy_PetList:ClearListBox();

	local nPetNum = StallBuy:GetPetNum();
	local nIndex =0;
	for i=1 ,STALL_BUTTONS_NUM  do
		local szPetName, szType = StallBuy:EnumPet(i-1);
		if(szPetName ~= "")    then
			StallBuy_PetList:AddItem(szPetName .. "#cffff00 (" .. szType .. ")" , nIndex);
			g_nPetID[nIndex] = i-1;
			nIndex = nIndex + 1;
		end
	end
end

--===============================================
-- ð±i trang
--===============================================
function StallBuy_ChangeTabIndex(nIndex)
	--ðóng cØa lúc trß¾c b¡n ra hay không mua nêu lên khuông
	CloseMessageBoxCommon()

	if( nIndex == 1 )    then
		StallBuy_ChangePage(PAGE_ITEM)
	else
		StallBuy_ChangePage(PAGE_PET)
	end
end


--===============================================
-- ð±i trang näy sinh cái m¾i
--===============================================
function StallBuy_ChangePage(nPage)
	g_CurrentPage = nPage;
	if(g_CurrentPage == PAGE_ITEM) then
		StallBuy_PetList:Hide();
		StallBuy_Item_Set:Show();
		for i=1, STALL_BUTTONS_NUM   do
			STALL_BUTTON[i]:Show();
		end
		StallBuy_ViewPets:Hide();
	else
		StallBuy_Item_Set:Hide();
		StallBuy_PetList:Show();
		for i=1, STALL_BUTTONS_NUM   do
			STALL_BUTTON[i]:Hide();
		end
		StallBuy_ViewPets:Show();
	end

	StallBuy_UpdateFrame();
end


--===============================================
-- ði¬m ðánh trân thú li®t bi¬u
--===============================================
function StallBuy_PetList_Selected()

	g_nCutSelectPet = StallBuy_PetList:GetFirstSelectItem();

	--StallBuy_Buy:Enable();

	--nh§n ðßþc này v§t ph¦m giá cä
	if (g_nCutSelectPet == -1)   then
		return;
	end
	nMoney = StallBuy:GetPrice("pet",g_nPetID[g_nCutSelectPet]);

	--ðóng cØa lúc trß¾c b¡n ra hay không mua nêu lên khuông
	CloseMessageBoxCommon()

	-- nªu là Kim T® bãi quán
	local nCoinType = StallBuy:GetStallType()
	if (nCoinType == 0) then
		StallBuy_SetItemOrPetPrice(0, nMoney);
		--StallBuy_TargetPrice_Money:SetProperty("MoneyNumber",tostring(nMoney));
	-- Nguyên Bäo Bài Than
	elseif( nCoinType == 1 ) then
		StallBuy_SetItemOrPetPrice(1, nMoney);
		--StallBuy_TargetPrice_Yuanbao: SetText("#Y". . Tostring(nMoney). . " Nguyên bäo");
	else
		PushDebugMessage("Bãi quán loÕi hình sai l¥m");
	end
end

--===============================================
-- hæu ki®n ði¬m ðánh
--===============================================
function StallBuy_PetList_RClick()
	g_nCutSelectPet = StallBuy_PetList:GetFirstSelectItem();

	if(g_nCutSelectPet == -1)  then
		PushDebugMessage("Hãy ch÷n mµt con Trân Thú sau ðó nh¤n ki¬m tra")
		return;
	end

	--bi¬u hi®n trân thú
	StallSale:ViewPetDesc("other", g_nPetID[g_nCutSelectPet]);
end

--===============================================
-- bi¬u hi®n Tabthßþng tñ th¬ nhan s¡c
--===============================================
function StallBuy_SetTabColor()

	local selColor = "#e010101#Y";
	local noselColor = "#e010101";

	local newColor = "#e010101#c888888"

	if( PAGE_ITEM == g_CurrentPage ) then
		StallBuy_Item:SetText(selColor .. "V§t ph¦m");
		StallBuy_Pet:SetText(noselColor .. "Trân thú");

		-- xem mµt khác trang, nªu không có ð° v§t này n÷, li«n thiªt trí Vi màu xám
		-- Tabthßþng tñ th¬ nhan s¡c
		local nObjNum = StallBuy:IsHaveObject("pet")
		if nObjNum == 0    then
			StallBuy_Pet:SetText(newColor .. "Trân thú");
		end

	else
		StallBuy_Item:SetText(noselColor .. "V§t ph¦m");
		StallBuy_Pet:SetText(selColor .. "Trân thú");

		local nItemNum = StallBuy:IsHaveObject("item")
		if nItemNum == 0    then
			StallBuy_Item:SetText(newColor .. "V§t ph¦m");
		end
	end

end

--===============================================
-- tr¸ li®u lña ch÷n trÕng thái (thanh Không lña ch÷n)
--===============================================
function StallBuy_ClearSelect()
	g_nCutSelectPet = -1;
	g_nCurSelectItemID = -1;
	g_nCurSelectItem = -1;
end


--===============================================
-- nªu hoàn gia ti«n tài thay ð±i
--===============================================
function StallBuy_modifymoney()
	--ð±i m¾i hoàn gia ti«n tài
	--ði«n chính mình ti«n tài s±
	local nMoney;
	local nGoldCoin;
	local nSilverCoin;
	local nCopperCoin;

	nMoney,nGoldCoin,nSilverCoin,nCopperCoin = Player:GetData("MONEY");
	StallBuy_Cash_Money:SetProperty("MoneyNumber",tostring(nMoney));
end


function StallBuy_SetItemOrPetPrice(nCoinType, nMoney)

	local nMoneyEnd = 0;
	local nMoneyBegin = 0
	local nMoneyMid = 0;
	local strMoney = "";

	-- nªu là Kim T® bãi quán
	if (nCoinType == 0) then
		StallBuy_TargetPrice_Money:SetProperty("MoneyNumber",tostring(nMoney));
			-- Nguyên Bäo Bài Than
	elseif( nCoinType == 1 ) then
		if (nMoney <100 ) then
			strMoney = string.format("#cff9900%s", nMoney);
		elseif (nMoney < 10000) then
			nMoneyEnd = nMoney - math.floor(nMoney/100)*100;
			nMoneyMid = math.floor(nMoney/100) - math.floor((math.floor(nMoney/100))/100)*100;
			local strEnd = "00";
			if (nMoneyEnd < 10) then
				strEnd = string.format("0%d", nMoneyEnd);
			else
				strEnd = tostring(nMoneyEnd);
			end
			strMoney = string.format("#W%d#cff9900%s", nMoneyMid, strEnd);
		else
			nMoneyEnd = nMoney - math.floor(nMoney/100)*100;
			nMoneyMid = math.floor(nMoney/100) - math.floor((math.floor(nMoney/100))/100)*100;
			nMoneyBegin = math.floor(nMoney/10000);
			local strEnd = "00";
			if (nMoneyEnd < 10) then
				strEnd = string.format("0%d", nMoneyEnd);
			else
				strEnd = tostring(nMoneyEnd);
			end
			local strMid = "00";
			if (nMoneyMid < 10) then
				strMid = string.format("0%d", nMoneyMid);
			else
				strMid = tostring(nMoneyMid);
			end
			strMoney = string.format("#Y%d#W%s#cff9900%s", nMoneyBegin, strMid, strEnd);
		end
		StallBuy_TargetPrice_Yuanbao:SetText("#Y"..strMoney.." #WNguyên bäo");
	else
		PushDebugMessage("Bãi quán loÕi hình sai l¥m");
	end
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function StallBuy_Frame_On_ResetPos()

	StallBuy_Frame : SetProperty("UnifiedXPosition", g_StallBuy_Frame_UnifiedXPosition);
	StallBuy_Frame : SetProperty("UnifiedYPosition", g_StallBuy_Frame_UnifiedYPosition);

end
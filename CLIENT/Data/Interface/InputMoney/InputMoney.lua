
local g_nSaveOrGetMoney;
local SAVE_MONEY				= 1;
local GET_MONEY					= 2;
local EXCHANGE_MONEY 		= 3;
local STALLSALE_PRICE		= 4;
local STALLSALE_REPRICE	= 5;
local PS_PRICE_ITEM		  = 6;
local PS_IMMITBASE			= 7;
local PS_IMMIT					= 8;
local PS_DRAW						= 9;
local STALL_PET_UP			= 10;
local STALL_PRICE_PET		= 11;
local PS_PRICE_PET			= 12;
--local PS_TRANSFER				= 13;
local SAFEBOX_GET_MONEY = 14;
local SAFEBOX_SAVE_MONEY= 15;

--sØa chæa qu¥y hàng v§t ph¦m giá cä c¥n Ðích
local nStallItemID = -1;
local nStallItemIndex = -1;

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_InputMoney_Frame_UnifiedXPosition;
local g_InputMoney_Frame_UnifiedYPosition;

--===============================================
-- OnLoad()
--===============================================
function InputMoney_PreLoad()
	this:RegisterEvent("TOGLE_INPUT_MONEY");
	
	this:RegisterEvent("BEING_MONEY");
	this:RegisterEvent("CLOSE_INPUT_MONEY");

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

end

function InputMoney_OnLoad()

	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_InputMoney_Frame_UnifiedXPosition	= InputMoney_Frame : GetProperty("UnifiedXPosition");
	g_InputMoney_Frame_UnifiedYPosition	= InputMoney_Frame : GetProperty("UnifiedYPosition");

end

--===============================================
-- OnEvent
--===============================================
function InputMoney_OnEvent(event)

	if(event == "TOGLE_INPUT_MONEY") then
		if(arg0~="price")then
			StallSale:UnlockSelItem();
		end
		if (arg0 == "get") then
			this:TogleShow();
			
			
			g_nSaveOrGetMoney = GET_MONEY;
			InputMoney_Title:SetText("#gFF0FA0Rút ti«n");
			InputMoney_Accept_Button:SetText("Ð°ng ý");
			
		elseif (arg0 == "save") then
			this:TogleShow();
			
			g_nSaveOrGetMoney = SAVE_MONEY;
			InputMoney_Title:SetText("#gFF0FA0GØi ti«n");
			InputMoney_Accept_Button:SetText("Ð°ng ý");
			
		elseif (arg0 == "exch") then
			this:TogleShow();
		
			g_nSaveOrGetMoney = EXCHANGE_MONEY;
			InputMoney_Title:SetText("#gFF0FA0Nh§p ngân lßþng giao d¸ch vào");
			InputMoney_Accept_Button:SetText("Ð°ng ý");
			
		elseif (arg0 == "get_safebox") then
			this:TogleShow();
		
			g_nSaveOrGetMoney = SAFEBOX_GET_MONEY;
			InputMoney_Title:SetText("#gFF0FA0 Ði«n vào s¯ lßþng ti«n vàng c¥n rút");
			InputMoney_Accept_Button:SetText("Ð°ng ý");
		
		elseif (arg0 == "save_safebox") then
			this:TogleShow();
		
			g_nSaveOrGetMoney = SAFEBOX_SAVE_MONEY;
			InputMoney_Title:SetText("#gFF0FA0 Ði«n vào s¯ lßþng ti«n vàng c¥n c¤t");
			InputMoney_Accept_Button:SetText("Ð°ng ý");
		
		elseif (arg0 == "price") then
			this:Show();
			
			g_nSaveOrGetMoney = STALLSALE_PRICE;
			InputMoney_Title:SetText("#gFF0FA0Giá");
			InputMoney_Accept_Button:SetText("Bán");
			
		elseif (arg0 == "reprice") then
			this:TogleShow();
			
			g_nSaveOrGetMoney = STALLSALE_REPRICE;
			InputMoney_Title:SetText("#gFF0FA0SØa giá");
			InputMoney_Accept_Button:SetText("Ð±i ");
			
		--ngß¶i ch½i cØa hàng thßþng cái (v§t ph¦m)
		elseif (arg0 == "ps_upitem" ) then
			this:Show();
			g_nSaveOrGetMoney = PS_PRICE_ITEM;
			InputMoney_Title:SetText("#gFF0FA0Giá");
			InputMoney_Accept_Button:SetText("Bán");
			
		elseif (arg0 == "ps_uppet" ) then
			this:Show();
			g_nSaveOrGetMoney = PS_PRICE_PET;
			InputMoney_Title:SetText("#gFF0FA0Giá Trân Thú");
			InputMoney_Accept_Button:SetText("Bán");
		
--		--ngß¶i ch½i cØa hàng nhäy vào ti«n v¯n
--		elseif (arg0 == "immitbase") then
--			this:Show();
--			g_nSaveOrGetMoney = PS_IMMITBASE;
--			InputMoney_Title: SetText("#gFF0FA0sung nh§p ti«n v¯n");
--			InputMoney_Accept_Button: SetText("xác ð¸nh");
--		
--		--ngß¶i ch½i cØa hàng nhäy vào
--		elseif (arg0 == "immit") then
--			this:Show();
--			g_nSaveOrGetMoney = PS_IMMIT;
--			InputMoney_Title: SetText("#gFF0FA0sung nh§p");
--			InputMoney_Accept_Button: SetText("xác ð¸nh");
--		
--		--ngß¶i ch½i cØa hàng l¤y ra
--		elseif (arg0 == "draw") then
--			this:Show();
--			g_nSaveOrGetMoney = PS_DRAW;
--			InputMoney_Title: SetText("#gFF0FA0lãnh");
--			InputMoney_Accept_Button: SetText("xác ð¸nh");
			
		elseif (arg0 == "st_pet") then
			this:Show();
			g_nSaveOrGetMoney = STALL_PET_UP;
			InputMoney_Title:SetText("#gFF0FA0Giá Trân Thú");
			InputMoney_Accept_Button:SetText("Bán");
		
		elseif (arg0 == "petrepice") then
			this:Show();
			g_nSaveOrGetMoney = STALL_PRICE_PET;
			InputMoney_Title:SetText("#gFF0FA0trân thú giá cä");
			InputMoney_Accept_Button:SetText("Xác nh§n");
			
		elseif (arg0 == "transfershop") then
			-- this:Show();
			-- g_nSaveOrGetMoney = PS_TRANSFER;
			-- InputMoney_Title: SetText("#gFF0FA0ðßa vào cØa hàng ð¸nh giá");
			-- InputMoney_Accept_Button: SetText("xác ð¸nh");
			
		end
		
		InputMoney_Gold:SetText("");
		InputMoney_Silver:SetText("");
		InputMoney_CopperCoin:SetText("");
		InputMoney_Accept_Button:Disable();
		
		if (g_nSaveOrGetMoney == GET_MONEY) then
			local nMoney,nGold,nSilver,nCopper = Bank:GetBankMoney();
			if nGold>99999 then nGold = 99999; nSilver = 99; nCopper = 99; end
			if (nGold == 0) then 
				if (nSilver == 0) then
					InputMoney_Gold:SetText(tostring(nGold));
					InputMoney_Silver:SetText(tostring(nSilver));
					InputMoney_CopperCoin:SetText(tostring(nCopper));
					InputMoney_CopperCoin:SetSelected(0,-1);
					InputMoney_CopperCoin:SetProperty("DefaultEditBox", "True");
				else
					InputMoney_Gold:SetText(tostring(nGold));
					InputMoney_Silver:SetText(tostring(nSilver));
					InputMoney_Silver:SetSelected(0,-1);
					InputMoney_Silver:SetProperty("DefaultEditBox", "True");
					InputMoney_CopperCoin:SetText("0");
				end
			else
				InputMoney_Gold:SetText(tostring(nGold));
				InputMoney_Gold:SetSelected(0,-1);
				InputMoney_Gold:SetProperty("DefaultEditBox", "True");
				InputMoney_Silver:SetText("0");
				InputMoney_CopperCoin:SetText("0");
			end
			
		elseif (g_nSaveOrGetMoney == SAVE_MONEY) then
			local nGold,nSilver,nCopper = Bank:GetBagMoney();
			if nGold>99999 then nGold = 99999; nSilver = 99; nCopper = 99; end
			if (nGold == 0) then 
				if (nSilver == 0) then
					InputMoney_Gold:SetText(tostring(nGold));
					InputMoney_Silver:SetText(tostring(nSilver));
					InputMoney_CopperCoin:SetText(tostring(nCopper));
					InputMoney_CopperCoin:SetSelected(0,-1);
					InputMoney_CopperCoin:SetProperty("DefaultEditBox", "True");
				else
					InputMoney_Gold:SetText(tostring(nGold));
					InputMoney_Silver:SetText(tostring(nSilver));
					InputMoney_Silver:SetSelected(0,-1);
					InputMoney_Silver:SetProperty("DefaultEditBox", "True");
					InputMoney_CopperCoin:SetText("0");
				end
			else
				InputMoney_Gold:SetText(tostring(nGold));
				InputMoney_Gold:SetSelected(0,-1);
				InputMoney_Gold:SetProperty("DefaultEditBox", "True");
				InputMoney_Silver:SetText("0");
				InputMoney_CopperCoin:SetText("0");
			end			
		end

		
		if( (this:IsVisible() == true) and (g_nSaveOrGetMoney ~= GET_MONEY) and (g_nSaveOrGetMoney ~= SAVE_MONEY) )  then 
			InputMoney_Gold:SetProperty("DefaultEditBox", "True");
			
			--xác ð¸nh này cØa s± ð¬ ð£t v¸ trí
			--local nPosX ;
			--local nPosY ;
			--nPosX,nPosY = GetCurMousePos();
			--AxTrace(0,0,"nPosX =" .. tostring(nPosX) "   nPosY =" .. tostring(nPosY));
			--InputMoney_Frame:AutoMousePosition(nPosX, nPosY);

		end
		
	elseif( event == "CLOSE_INPUT_MONEY")	 then
		this:Hide();
	
	end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		InputMoney_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí	
		InputMoney_Frame_On_ResetPos()
	end

end


--===============================================
-- ðßa vào ti«n tài sau xác ð¸nh
--===============================================
function InputMoneyAccept_Clicked()

	local szGold = InputMoney_Gold:GetText();
	local szSilver = InputMoney_Silver:GetText();
	local szCopperCoin = InputMoney_CopperCoin:GetText();
	
	--· trình tñ bên trong Tái ki¬m tra ðo lß¶ng ðßa vào tñ phù hæu hi®u tính t±ng s¯ giá tr¸
	local bAvailability,nMoney = Bank:GetInputMoney(szGold,szSilver,szCopperCoin);
	
	--? ? ? Cái gì dß¾i tình hu¯ng th¤t bÕi c¥n Tái ð¸nh
	if(bAvailability == true) then
		
		if( g_nSaveOrGetMoney == SAVE_MONEY ) then
			--ch¤p hành t°n ti­n thao tác
			Bank:SaveMoneyToBank(nMoney);
			this:Hide();
			
		elseif( g_nSaveOrGetMoney == GET_MONEY ) then
			--ch¤p hành l¤y ti«n thao tác
			Bank:GetMoneyFromBank(nMoney);
			this:Hide();
			
		elseif( g_nSaveOrGetMoney == EXCHANGE_MONEY ) then
			--ch¤p hành Exchangtrung ti«n tài ðßa vào
			Exchange:GetMoneyFromInput(nMoney);
			this:Hide();
			
		elseif( g_nSaveOrGetMoney == SAFEBOX_GET_MONEY ) then
			--ch¤p hành tü s¡t trung ti«n tài ðßa vào
			SafeBox("realgetmoney", nMoney);
			this:Hide();
			
		elseif( g_nSaveOrGetMoney == SAFEBOX_SAVE_MONEY ) then
			--ch¤p hành tü s¡t trung ti«n tài ðßa vào
			SafeBox("realsavemoney", nMoney);
			this:Hide();
			
		elseif( g_nSaveOrGetMoney == STALLSALE_PRICE ) then
			--ch¤p hành StallSaletrung thß½ng ph¦m yªt giá (ð® trình thß½ng ph¦m giá cä)
			StallSale:ReferItemPrice(nMoney);
			this:Hide();
			
		elseif( g_nSaveOrGetMoney == STALLSALE_REPRICE ) then
			--ch¤p hành StallSaletrung thß½ng ph¦m sØa ð±i giá cä

			--theo toàn cøc lßþng biªn ð±i trung l¤y ra s¯ li®u
			nStallItemID		= GetGlobalInteger("StallSale_ItemID");
			nStallItemIndex = GetGlobalInteger("StallSale_Item");

			if nMoney==0 then 
				PushDebugMessage("#{GMGameInterface_Script_StallSale_Info_Pet_Price_Is_0_re}")
				this:Hide();
				return
			end
			StallSale:ItemReprice(nMoney,nStallItemID,nStallItemIndex);
			this:Hide();
			
		elseif( g_nSaveOrGetMoney == PS_PRICE_ITEM ) then
			--ch¤p hành ngß¶i ch½i cØa hàng giá cä ðßa vào (v§t ph¦m)
			if nMoney < 10000 * 10000 then		-- ???????1W???????? hjj 09/08/11 #53038	
				PlayerShop:UpStall("item",nMoney);
				if nMoney >=50 then             -- ??50????????  fsy 09/10/10 #57798
					this:Hide();
				end
			else
				PushDebugMessage("#{WJSD_090810_01}");
			end
			
--		elseif( g_nSaveOrGetMoney == PS_IMMITBASE ) then
--			--sung nh§p ti«n v¯n
--			PlayerShop:DealMoney("immitbase",nMoney);
--			this:Hide();
--		
--		elseif( g_nSaveOrGetMoney == PS_IMMIT ) then
--			--sung nh§p
--			PlayerShop:DealMoney("immit",nMoney);
--			this:Hide();
--		
--		elseif( g_nSaveOrGetMoney == PS_DRAW ) then
--			--lãnh
--			PlayerShop:DealMoney("draw",nMoney);
--			this:Hide();
			
		elseif( g_nSaveOrGetMoney == STALL_PET_UP ) then
			--trân thú thßþng cái
			StallSale:PetUpStall(nMoney);
			this:Hide();
			
		elseif( g_nSaveOrGetMoney == STALL_PRICE_PET ) then
			StallSale:PetReprice(nMoney);
			this:Hide();
		
		elseif( g_nSaveOrGetMoney == PS_PRICE_PET ) then
			--ch¤p hành ngß¶i ch½i cØa hàng giá cä ðßa vào (trân thú)
			if nMoney < 10000 * 10000 then		-- ???????1W???????? hjj 09/08/11 #53038	
				PlayerShop:UpStall("pet",nMoney);
				if nMoney >=50 then             -- ??50????????  fsy 09/10/10 #57798
					this:Hide();
				end
			else
				PushDebugMessage("#{WJSD_090810_01}");
			end
			
		elseif( g_nSaveOrGetMoney == PS_TRANSFER )  then
			-- --ra giá chuy¬n nhßþng cØa hi®u
			-- -- add by zchw
			-- if (tonumber(nMoney) > 100000000) then
			-- 	InputMoney_Gold:SetText("");
			-- 	InputMoney_Silver:SetText("");
			-- 	InputMoney_CopperCoin:SetText("");
			-- 	PushDebugMessage("bàn ra cØa hàng giá cä không th¬ vßþt qua 10000 Kim, xin mµt l¥n næa ðßa vào");
			-- 	return;
			-- end
			-- PlayerShop:Transfer("info", "sale", nMoney);
			-- this:Hide();
			
		end
		
	end
end


--===============================================
-- hüy bö
--===============================================
function InputMoneyRefuse_Clicked()
	StallSale:UnlockSelItem();
	this:Hide();
	InputMoney_CopperCoin:SetProperty("DefaultEditBox", "False");
	InputMoney_Gold:SetProperty("DefaultEditBox", "False");
	InputMoney_Silver:SetProperty("DefaultEditBox", "False");
end


--===============================================
-- ðßa vào thay ð±i
--===============================================
function InputMoney_ChangeMoney()
	
	local szGold = InputMoney_Gold:GetText();
	local szSilver = InputMoney_Silver:GetText();
	local szCopperCoin = InputMoney_CopperCoin:GetText();
	
	if(szGold=="" and szSilver=="" and szCopperCoin=="")then
		InputMoney_Accept_Button:Disable();
	else
		InputMoney_Accept_Button:Enable();
	end

end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function InputMoney_Frame_On_ResetPos()

	InputMoney_Frame : SetProperty("UnifiedXPosition", g_InputMoney_Frame_UnifiedXPosition);
	InputMoney_Frame : SetProperty("UnifiedYPosition", g_InputMoney_Frame_UnifiedYPosition);

end
local PS_BUTTON_NUM = 20;
local PS_BUTTON = {};

local PS_STALL_NUM = 10;
local PS_STALL_BOTTON = {};

local g_nCurSelectItem = -1;
local g_nCurStallIndex = -1;

local g_StallNum = 0;
local g_bCurStallOpen = 0;

--d¤u hi®u trß¾c m£t là trân thú m£t biên vçn là v§t ph¦m m£t biên
local STALL_NONE = 0
local STALL_ITEM = 1;
local STALL_PET  = 2;
local g_CurStallObj = STALL_NONE;

local g_SaleOuting = 0;
 
local g_PetIndex  = {};

local STATUS_LOCKED = 0;
local STATUS_UNLOCKED = 1;
local STATUS_UNLOCKING = 2;

--d¤u hi®u chính mình thân ph§n (ðiªm chü vçn là ti¬u nh¸)
local g_SelfPlace  = "";

local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;

local g_lastIndex = -1;
--===============================================
-- PreLoad
--===============================================
function PS_ShopMag_PreLoad()
	this:RegisterEvent("PS_OPEN_MY_SHOP");
	this:RegisterEvent("PS_UPDATE_MY_SHOP");
	this:RegisterEvent("PS_SELF_ITEM_CHANGED");
	this:RegisterEvent("PS_SELF_SELECT");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("PS_SHOP_RENAME");
	this:RegisterEvent("PS_CLOSE_ALL_SHOP");
    this:RegisterEvent("UI_COMMAND");
	
end

--===============================================
-- OnLoad
--===============================================
function PS_ShopMag_OnLoad()
	
	PS_BUTTON[1]  = PS_ShopMag_Item1; 
	PS_BUTTON[2]  = PS_ShopMag_Item2; 
	PS_BUTTON[3]  = PS_ShopMag_Item3; 
	PS_BUTTON[4]  = PS_ShopMag_Item4; 
	PS_BUTTON[5]  = PS_ShopMag_Item5; 
	PS_BUTTON[6]  = PS_ShopMag_Item6; 
	PS_BUTTON[7]  = PS_ShopMag_Item7; 
	PS_BUTTON[8]  = PS_ShopMag_Item8; 
	PS_BUTTON[9]  = PS_ShopMag_Item9; 
	PS_BUTTON[10] = PS_ShopMag_Item10;
	PS_BUTTON[11] = PS_ShopMag_Item11;
	PS_BUTTON[12] = PS_ShopMag_Item12;
	PS_BUTTON[13] = PS_ShopMag_Item13;
	PS_BUTTON[14] = PS_ShopMag_Item14;
	PS_BUTTON[15] = PS_ShopMag_Item15;
	PS_BUTTON[16] = PS_ShopMag_Item16;
	PS_BUTTON[17] = PS_ShopMag_Item17;
	PS_BUTTON[18] = PS_ShopMag_Item18;
	PS_BUTTON[19] = PS_ShopMag_Item19;
	PS_BUTTON[20] = PS_ShopMag_Item20;
	
	PS_STALL_BOTTON[1]   = PS_ShopMag_Page1;
	PS_STALL_BOTTON[2]   = PS_ShopMag_Page2;
	PS_STALL_BOTTON[3]   = PS_ShopMag_Page3;
	PS_STALL_BOTTON[4]   = PS_ShopMag_Page4;
	PS_STALL_BOTTON[5]   = PS_ShopMag_Page5;
	PS_STALL_BOTTON[6]   = PS_ShopMag_Page6;
	PS_STALL_BOTTON[7]   = PS_ShopMag_Page7;
	PS_STALL_BOTTON[8]   = PS_ShopMag_Page8;
	PS_STALL_BOTTON[9]   = PS_ShopMag_Page9;
	PS_STALL_BOTTON[10]  = PS_ShopMag_Page10;
	
	for i=1 ,20   do
		g_PetIndex[i] = -1;
	end
	
end

--===============================================
-- OnEvent
--===============================================
function PS_ShopMag_OnEvent(event)
	if ( event == "PS_OPEN_MY_SHOP" )   then
	
		this:Show();
		--objCared = tonumber(arg0);
		objCared = PlayerShop:GetNpcId();
		this:CareObject(objCared, 1, "PS_ShopMag");	
		PS_ShopMag_FriendID:SetText( "" );


		--tu¥n tra có phäi hay không b¸ vây bàn ra trÕng thái
		g_SaleOuting = PlayerShop:IsSaleOut("self");

		--c¡t là trân thú vçn là v§t ph¦m
		if( tonumber(arg1) == 1 ) then
			g_CurStallObj = STALL_ITEM;
			PS_ShopMag_PetList:Hide();
			PS_ShopMag_Item_Frame:Show();
			PS_ShopMag_OpenRecycleShop_Btn:Show();
		else
			g_CurStallObj = STALL_PET;
			PS_ShopMag_PetList:Show();
			PS_ShopMag_Item_Frame:Hide();
			PS_ShopMag_OpenRecycleShop_Btn:Hide();
		end
		
		g_nCurStallIndex = 1;

		local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
		PlayerShop:SetCurSelectPage("self", actIndex);
		g_StallNum = PlayerShop:GetStallNum("self");
		
		PS_ShopMag_UpdateFrame();
		
	--thay tên cØa hàng
	elseif(event == "PS_SHOP_RENAME")      then
		--ðiªm danh
		local szShopName = PS_ShopMag_MerchantName:GetText();
		PS_ShopMag_MerchantName:SetText(szShopName);
		PS_ShopMag_PageHeader:SetText("#gFF0FA0"..szShopName);
		
		
	--ð±i m¾i cØa hàng
	elseif(event == "PS_UPDATE_MY_SHOP")      then
		if(this:IsVisible() == false)  then
			return;
		end
		
		-- xóa bö trß¾c m£t qu¥y thành công th¶i ði¬m, phäi mµt l¥n næa thïnh c¥u ngß¶i thÑ nh¤t qu¥y
		if ( arg0 ~= nil ) and ( tonumber(arg0) == 12 ) then
			g_nCurStallIndex = 1;
			local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
			PlayerShop:AskStallData("self",actIndex);
			return;
		end
		
		--tu¥n tra có phäi hay không b¸ vây bàn ra trÕng thái
		g_SaleOuting = PlayerShop:IsSaleOut("self");
		PlayerShop:ClearSelectPos("self");
		g_StallNum = PlayerShop:GetStallNum("self");
		PS_ShopMag_UpdateFrame();
		
	elseif(event == "PS_SELF_ITEM_CHANGED")   then
		--tu¥n tra có phäi hay không b¸ vây bàn ra trÕng thái
		g_SaleOuting = PlayerShop:IsSaleOut("self");
		PS_ShopMag_UpdateFrame();
		
	--lña ch÷n v§t ph¦m thao tác
	elseif(event == "PS_SELF_SELECT")   then
		--tu¥n tra có phäi hay không b¸ vây bàn ra trÕng thái
		g_SaleOuting = PlayerShop:IsSaleOut("self");
		g_nCurSelectItem = PlayerShop:GetSelectIndex("self");
		PS_ShopMag_UpdateFrame();
		
		local nOnSale = PlayerShop:IsSelectOnSale("item");
	 	
	 	if nOnSale == 0  then
	 		PS_ShopMag_DownStall:SetText("Bán");
	 	else
	 		PS_ShopMag_DownStall:SetText("Xu¯ng");
	 	end

	elseif( event == "OBJECT_CARED_EVENT" )  then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			g_InitiativeClose = 1;
			this:Hide();

			--hüy bö quan tâm
			this:CareObject(objCared, 0, "PS_ShopMag");
		end	
		
	elseif( event == "PS_CLOSE_ALL_SHOP" )    then
		this:Hide();
		
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "PS_ShopMag");
		
	elseif( event == "UI_COMMAND" )    then
	
	    if( tonumber(arg0) == 19810222 ) then
    	    this:Hide();
		
		    --hüy bö quan tâm
		    this:CareObject(objCared, 0, "PS_ShopMag");
    	
    	elseif( tonumber(arg0) == 701800 ) then
				-- ð±i m¾i b¸ khóa trÕng thái
				local lockStatus = Get_XParam_INT( 0 );
				local leftTime = Get_XParam_INT( 1 );
				PlayerShop : SetLockStatus( lockStatus );
				PlayerShop : SetUnlockTime( leftTime );
				PS_ShopMag_UpdateFrame( );
	 			
	 		end
	end
end

--===============================================
-- lña ch÷n trân thú thao tác
--===============================================
function PS_ShopMag_PetList_Selected()
	
	local nIndex = PS_ShopMag_PetList:GetFirstSelectItem();
	
	if(nIndex == -1)  then
		return;
	end
	
	PlayerShop:SetSelectPet( g_PetIndex[nIndex] );
	local nOnSale = PlayerShop:IsSelectOnSale("pet",g_PetIndex[nIndex]);

 	if nOnSale == 0  then
 		PS_ShopMag_DownStall:SetText("Bán");
 	else
 		PS_ShopMag_DownStall:SetText("Xu¯ng");
 	end
 	
 	--thông tri C??
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
	PlayerShop:SetCurSelectPetIndex("self", actIndex,g_PetIndex[nIndex]);
	
	--thông tri m£t biên näy sinh cái m¾i"tên"cùng"giá cä"
	-- bi¬u hi®n hi®n tÕi lña ch÷n v§t ph¦m ho£c là trân thú giá cä
	if( g_CurStallObj == STALL_PET )then
		local nMoney = PlayerShop:GetObjPrice("self","pet");
		PS_ShopMag_PriceTag:SetProperty("MoneyNumber", tostring(nMoney));
		local szPetName = PlayerShop:GetObjName("self","pet");
		PS_ShopMag_TradeName:SetText(szPetName);
		
	end	
	
end

--===============================================
-- UpdateFrame()
--===============================================
function PS_ShopMag_UpdateFrame()
	
	if( g_nCurStallIndex > g_StallNum )   then 
		g_nCurStallIndex = 1;
		local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
		PlayerShop:AskStallData("self",actIndex);
		return;
	end
	
	--ðiªm chü   --sØa Vi siêu li®m tiªp  by wangdw
	local szName = PlayerShop:GetShopInfo("self","ownername");
	PS_ShopMag_Shopkeeper_Name:SetChatString("#YÐiªm chü: #{_INFOUSR".. szName .. "}");
	
	--ðiªm chü ID
	local szID = PlayerShop:GetShopInfo("self","ownerid");
	PS_ShopMag_Shopkeeper_ID:SetText("Ðiªm chü ID: ".. szID);
	
	--ðiªm danh
	local szShopName = PlayerShop:GetShopInfo("self","shopname");
	PS_ShopMag_MerchantName:SetText(szShopName);
	PS_ShopMag_PageHeader:SetText("#gFF0FA0"..szShopName);

	--miêu tä
	local szShopDesc = PlayerShop:GetShopInfo("self","desc");
	PS_ShopMag_Bewrite:SetText(szShopDesc);
	
	--ðiªm chü ti«n v¯n
	local nBaseMoney = PlayerShop:GetMoney("base","self");
	PS_ShopMag_ShopCorpus:SetProperty("MoneyNumber", tostring(nBaseMoney));
	
	--lþi nhu§n tài chính
	local nProfitMoney = PlayerShop:GetMoney("profit","self");
	PS_ShopMag_ShopProfit:SetProperty("MoneyNumber", tostring(nProfitMoney));
	
	--buôn bán luÛ th×a
	local szCommercialFactor = PlayerShop:GetCommercialFactor();
	PS_ShopMag_CommerceExponential:SetText("Ði¬m thß½ng nghi®p: " .. szCommercialFactor);
	
	--xây dñng thêm cùng giäm b¾t
	PS_ShopMag_Curtail:Enable();
	PS_ShopMag_Continuation:Enable();
	if ( g_StallNum == 1 )   then
		PS_ShopMag_Curtail:Disable();					--??
	end
	
	if(g_StallNum == 10)  then
		PS_ShopMag_Continuation:Disable();			--??
	end
	
	--thông tri C??
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
	PlayerShop:SetCurSelectPage("self",actIndex);
	
	--näy sinh cái m¾i m£t biên tß½ng quan kh±ng ki®n
	if( g_nCurStallIndex == 1 )  then
		PS_ShopMag_Last:Disable();
	else
		PS_ShopMag_Last:Enable();
	end
	
	if( g_nCurStallIndex == g_StallNum )   then
		PS_ShopMag_Next:Disable();
	else
		PS_ShopMag_Next:Enable();
	end
	
	PS_ShopMag_CurrentlyPageNumber:SetText(tostring(g_nCurStallIndex).."/".. tostring(g_StallNum));
	for i=1 ,PS_STALL_NUM  do
		PS_STALL_BOTTON[i]:Disable();
	end
	for i=1 ,g_StallNum  do
		PS_STALL_BOTTON[i]:Enable();
	end
	
	if( g_CurStallObj == STALL_ITEM )then
		PS_ShopMag_UpdateItem();
	else
		PS_ShopMag_UpdatePet();
	end
	

	--cØa hàng ID
	local shopIndex = PlayerShop:GetShopInfo("self","shopindex")
	if (tonumber(shopIndex) <= 0) then
		PS_ShopMag_DPID:SetText("ID cØa ti®m:")
	else
		PS_ShopMag_DPID:SetText("ID cØa ti®m:" .. shopIndex)
	end

	--nêu lên này qu¥y trß¾c m£t trÕng thái là Openvçn là Close
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
	g_bCurStallOpen = PlayerShop:IsOpenStall("self",actIndex);
	
	if (g_bCurStallOpen == 2)  then 
		PS_ShopMag_Open:SetText("Ðóng cØa");
		PS_ShopMag_DownStall:Enable();
		PS_ShopMag_Stall_State:SetText("TrÕng thái qu¥y hàng: #GKhai trß½ng");
	else
		PS_ShopMag_Open:SetText("Khai trß½ng");
		PS_ShopMag_DownStall:Disable();
		PS_ShopMag_Stall_State:SetText("TrÕng thái qu¥y hàng: #RÐóng cØa");
	end
	
	-- bi¬u hi®n hi®n tÕi lña ch÷n v§t ph¦m ho£c là trân thú giá cä
	if( g_CurStallObj == STALL_ITEM )then
		local nMoney = PlayerShop:GetObjPrice("self","item");
		PS_ShopMag_PriceTag:SetProperty("MoneyNumber", tostring(nMoney));
		local szItemName = PlayerShop:GetObjName("self","item");
		PS_ShopMag_TradeName:SetText(szItemName);
		
	else
		local nMoney = PlayerShop:GetObjPrice("self","pet");
		PS_ShopMag_PriceTag:SetProperty("MoneyNumber", tostring(nMoney));
		local szPetName = PlayerShop:GetObjName("self","pet");
		PS_ShopMag_TradeName:SetText(szPetName);
		 
	end	
	
	PS_ShopMag_ShowHide_Windows();

	--phía ð¯i tác quän lý bµ ph§n
	PS_ShopMag_FriendList:ClearListBox();
	local nNum = PlayerShop:GetFriendNum();
	for i=0 ,nNum-1  do
		local szFriendName = PlayerShop:EnumFriend(i);
		PS_ShopMag_FriendList:AddItem(szFriendName, i);
	
	end
	PS_STALL_BOTTON[g_nCurStallIndex]:SetCheck(1);
		

	-- ð±i m¾i b¸ khóa trÕng thái
	PS_Update_LockStatus( );
	
end

--===============================================
-- ð±i m¾i v§t ph¦m, trß¾c Showt¤t cä Window, sau ðó cån cÑ c¥n Hidetß½ng quan
--===============================================
function PS_ShopMag_ShowHide_Windows()

	PS_ShopMag_NameAmend:Show();			-- ????
	PS_ShopMag_BewriteAmend:Show();		-- ??????
	PS_ShopMag_SortAmend:Show();			-- ????

	PS_ShopMag_DrawMoney:Show();			-- ??
	
	PS_ShopMag_AccountBook:Show();		-- ??
	PS_ShopMag_Open:Show();						-- ??
	PS_ShopMag_DownStall:Show();			-- ?(?)?
	PS_ShopMag_TakeBack:Show();				-- ??
	PS_ShopMag_DisposeOf:Show();			-- ??
	PS_ShopMag_Curtail:Show();				-- ??
	PS_ShopMag_Continuation:Show();		-- ??
	
	PS_ShopMag_Add:Show();						-- ??????
	PS_ShopMag_FriendID:Show();				-- ??ID???
	PS_ShopMag_Del:Show();						-- ??????
	PS_ShopMag_ViewLog:Show();				-- ??????
	
	-- [xh 2009--05-22  ngß¶i ch½i cØa hàng bäo hµ]
	PS_ShopMag_Stall_StateSuo2 : Show( );					-- ????
	PS_ShopMag_Stall_StateSuo2 : Enable( );
	PS_ShopMag_OpenRecycleShop_BtnSuo2 : Show( );	-- ???????
	PS_ShopMag_OpenRecycleShop_BtnSuo2 : Enable( );
	PS_ShopMag_DisposeOf : Show( );								-- ????
	PS_ShopMag_DisposeOf : Enable( );
	-- [xh]
	
	if( g_CurStallObj == STALL_ITEM ) then
			PS_ShopMag_OpenRecycleShop_Btn:Show();
	else
			PS_ShopMag_OpenRecycleShop_Btn:Hide();
	end
	--PS_ShopMag_OpenRecycleShop_Btn:Show();			--thu mua
	
		
	if( g_SaleOuting == 1) then --??????
		PS_ShopMag_DisposeOf:SetText("Trä lÕi");
		--trí bøi không th¬ sØ døng công nång						
		PS_ShopMag_SortAmend:Hide();		-- ????
		PS_ShopMag_Open:Hide();         -- ??
		PS_ShopMag_DownStall:Hide();    -- ?(?)?
		PS_ShopMag_TakeBack:Hide();     -- ??
		PS_ShopMag_NameAmend:Hide();    -- ????
		PS_ShopMag_BewriteAmend:Hide(); -- ??????
		PS_ShopMag_DrawMoney:Hide();    -- ??
		PS_ShopMag_AccountBook:Hide();	-- ??
		PS_ShopMag_Curtail:Hide();			-- ??
		PS_ShopMag_Continuation:Hide();	-- ??
			
		-- [xh 2009--05-22  ngß¶i ch½i cØa hàng bäo hµ]
		PS_ShopMag_Stall_StateSuo2 : Hide( );							-- ??????
		PS_ShopMag_OpenRecycleShop_BtnSuo2 : Disable( );	-- ?????????
		-- [xh]
			
		--ðiªm danh
		local szShopName = PlayerShop:GetShopInfo("self","shopname");
		szShopName = szShopName .. "(bàn ra trung)"
		PS_ShopMag_PageHeader:SetText("#gFF0FA0"..szShopName);
		
		--v§t ph¦m s¨ không th¬ tha ðµng
		for i=1 , 20   do
			PS_BUTTON[i]:SetProperty("DraggingEnabled", "False");
		end
		
		PS_ShopMag_OpenRecycleShop_Btn:Hide();	--??
			
		PS_ShopMag_ImmitCorpus : Disable();
		PS_ShopMag_Immit : Disable();
		PS_ShopMag_Add : Disable();
		PS_ShopMag_Del : Disable();
		PS_ShopMag_ViewLog : Disable();
	else
		PS_ShopMag_DisposeOf:SetText("Sang ti®m");
		--h°i phøc v§t ph¦m tha ðµng
		for i=1 , 20   do
			PS_BUTTON[i]:SetProperty("DraggingEnabled", "True");
		end
		
		-- [xh 2009--05-22  ngß¶i ch½i cØa hàng bäo hµ]
		-- nªu là chßa bàn ra trÕng thái, thä là giäi khóa trung, li«n màu xám bàn ra cái nút, nªu là b¸ khóa trÕng thái li«n màu xám b¸ khóa cái nút
		local lockStatus = PlayerShop : GetLockStatus( );
		if( lockStatus == STATUS_UNLOCKING ) then
			PS_ShopMag_DisposeOf : Disable( );
		elseif( lockStatus == STATUS_LOCKED ) then
			PS_ShopMag_OpenRecycleShop_BtnSuo2 : Disable( );
		end
		-- [xh]
		
		PS_ShopMag_ImmitCorpus : Enable();
		PS_ShopMag_Immit : Enable();
		PS_ShopMag_Add : Enable();
		PS_ShopMag_Del : Enable();
		PS_ShopMag_ViewLog : Enable();
	end

	-- nh§n ðßþc chính mình thân ph§n
	g_SelfPlace = PlayerShop:GetSelfPlace();
	if(g_SelfPlace ~= "boss")   then
		PS_ShopMag_NameAmend:Hide();
		PS_ShopMag_BewriteAmend:Hide();
		PS_ShopMag_SortAmend:Hide();
		PS_ShopMag_DisposeOf:Hide();
		PS_ShopMag_Curtail:Hide();
		PS_ShopMag_Continuation:Hide();
		PS_ShopMag_Add:Hide();
		PS_ShopMag_FriendID:Hide();
		PS_ShopMag_DrawMoney:Hide();
		PS_ShopMag_Del:Hide();
		PS_ShopMag_OpenRecycleShop_BtnSuo2:Hide();
	end
		
end
--thu mua cái nút
function PS_ShopMag_OpenRecycleShop_Click()
	local SelfPlace = PlayerShop:GetSelfPlace();
	PlayerShop:OpenRecycleShopDLG(SelfPlace);
end

--===============================================
-- ð±i m¾i v§t ph¦m
--===============================================
function PS_ShopMag_UpdateItem()

	-- ð±i m¾i tØ loÕi li®t bi¬u
	PS_ShopMag_SelectSort:ResetList();
	PS_ShopMag_SelectSort:ComboBoxAddItem("V§t ph¦m ðiªm",0);
	PS_ShopMag_SelectSort:ComboBoxAddItem("Ti®m Bäo ThÕch",1);
	PS_ShopMag_SelectSort:ComboBoxAddItem("Ti®m Vû khí",2);
	PS_ShopMag_SelectSort:ComboBoxAddItem("Ti®m Hµ Giáp",3);
	PS_ShopMag_SelectSort:ComboBoxAddItem("Ti®m Nguyên Li®u",4);

	--cØa hàng tØ loÕi
	local nShopSubType = PlayerShop:GetCurShopType("self");
	PS_ShopMag_SelectSort:SetCurrentSelect(nShopSubType - 1);
	-- chú ý trß¾c m£t v¨ chính là ð® g_nCurStallIndexcái qu¥y thßþng v§t ph¦m
	g_nCurSelectItem = PlayerShop:GetSelectIndex("self");
	
	for i=1, PS_BUTTON_NUM    do
		local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
		local theAction, bLocked = PlayerShop:EnumItem(actIndex, i-1, "self");

		if theAction:GetID() ~= 0 then
			PS_BUTTON[i]:SetActionItem(theAction:GetID());
			if g_nCurSelectItem == i   then
				PS_BUTTON[i]:SetPushed(1);
			else
				PS_BUTTON[i]:SetPushed(0);
			end
		else
			PS_BUTTON[i]:SetActionItem(-1);
		end
	end

end

--===============================================
-- ð±i m¾i trân thú li®t bi¬u
--===============================================
function PS_ShopMag_UpdatePet()

	-- ð±i m¾i tØ loÕi li®t bi¬u
	PS_ShopMag_SelectSort:ResetList();
	PS_ShopMag_SelectSort:ComboBoxAddItem("CØa hàng Trân Thú",0);

	--cØa hàng tØ loÕi
	local nShopSubType = PlayerShop:GetCurShopType("self");
	PS_ShopMag_SelectSort:SetCurrentSelect(nShopSubType - 6);
	
	PS_ShopMag_PetList:ClearListBox();
	
	local PetInListIndex = 0
	for i=1,  20  do
		local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
		local szPetName,bOnSale,szType = PlayerShop:EnumPet("self",actIndex, i-1);
		if (szPetName ~= "")   then
			if(bOnSale ~= 0)  then
				-- màu ðö tö vë hi®n tÕi v§t ph¦m th¸ xØ vu thßþng cái trÕng thái
				szPetName = "#c808080" .. szPetName;
			end
			PS_ShopMag_PetList:AddItem(szPetName .. "#cffff00 (" .. szType .. ")", PetInListIndex);
			g_PetIndex[PetInListIndex] = i-1;
			PetInListIndex = PetInListIndex + 1 ;
		end
	end
	
end

--===============================================
-- thu h°i
--===============================================
function PS_ShopMag_Retake_Click()
	
	if( g_CurStallObj == STALL_ITEM )    then
		PlayerShop:RetackItem("item");
	else
		--ki¬m tra ðo lß¶ng có phäi hay không có trân thú b¸ lña ch÷n
		local nIndex = PS_ShopMag_PetList:GetFirstSelectItem();
		
		if(nIndex == -1)  then
			PushDebugMessage("Xin trß¾c lña ch÷n mµt cái trân thú.")
			return;
		end
		
		PlayerShop:RetackItem("pet");
	end
end

--===============================================
-- thßþng cái (hÕ cái)
--===============================================
function PS_ShopMag_UpDownStall_Click()

	if( g_CurStallObj == STALL_ITEM )     then
		if(PS_ShopMag_DownStall:GetText() == "Thßþng cái")  then
			PlayerShop:InputMoney("ps_upitem");
		else
			PlayerShop:DownSale("item");
		end
		
	elseif( g_CurStallObj == STALL_PET )  then
		
		--ki¬m tra ðo lß¶ng có phäi hay không có trân thú b¸ lña ch÷n
		local nIndex = PS_ShopMag_PetList:GetFirstSelectItem();
		
		if(nIndex == -1)  then
			return;
		end
		
		if(PS_ShopMag_DownStall:GetText() == "Thßþng cái")  then
			PlayerShop:InputMoney("ps_uppet");
		else
			PlayerShop:DownSale("pet");
		end
	end
	
end

--===============================================
-- thßþng mµt gian
--===============================================
function PS_ShopMag_Last_Click()
	if(g_nCurStallIndex == 1) then
		return;
	end
	
	g_nCurStallIndex = g_nCurStallIndex - 1;
	
	--hß¾ng phøc vø khí thïnh c¥u s¯ li®u
	PS_ShopMag_Last:Disable();
	PS_ShopMag_Next:Disable();
	local i;
	for  i = 1 ,PS_STALL_NUM  do  
		PS_STALL_BOTTON[i]:Disable();
	end
	
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
	PlayerShop:AskStallData("self",actIndex);

end

--===============================================
-- tiªp theo gian
--===============================================
function PS_ShopMag_Next_Click()
	if(g_nCurStallIndex == g_StallNum) then
		return;
	end
	
	g_nCurStallIndex = g_nCurStallIndex + 1;
	
	--hß¾ng phøc vø khí thïnh c¥u s¯ li®u
	PS_ShopMag_Last:Disable();
	PS_ShopMag_Next:Disable();
	local i;
	for  i = 1 ,PS_STALL_NUM  do  
		PS_STALL_BOTTON[i]:Disable();
	end
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
	PlayerShop:AskStallData("self",actIndex);

end

--===============================================
-- 1 2 3 4 5 6 7 8 9 10
--===============================================
function PS_ShopMag_Page_Click(nIndex)
	g_nCurStallIndex = nIndex;

	--hß¾ng phøc vø khí thïnh c¥u s¯ li®u
	PS_ShopMag_Last:Disable();
	PS_ShopMag_Next:Disable();
	local i;
	for  i = 1 ,PS_STALL_NUM  do  
		PS_STALL_BOTTON[i]:Disable();
	end
	
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
	PlayerShop:AskStallData("self",actIndex);

end

--===============================================
-- nhäy vào ti«n v¯n
--===============================================
function PS_ShopMag_ImmitCorpus_Click()
	PlayerShop:InputMoney("immitbase");
end

--===============================================
-- nhäy vào
--===============================================
function PS_ShopMag_Immit_Click()
	PlayerShop:InputMoney("immit");
end

--===============================================
-- lãnh
--===============================================
function PS_ShopMag_DrawMoney_Click()
	PlayerShop:InputMoney("draw");
end

--===============================================
-- khai trß½ng (ðóng cØa)          "PS_ShopMag_Open"
--===============================================
function PS_ShopMag_OpenCloseStall_Click()
	if(g_nCurStallIndex ~= -1)  then
		if ( g_bCurStallOpen == 1 )  then
			local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
			PlayerShop:OpenStall(actIndex, 1);
		else
			local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
			PlayerShop:OpenStall(actIndex, 0);
		end		
	end
	
end

--===============================================
-- sØa chæa quäng cáo ngôn ngæ
--===============================================
function PS_ShopMag_ModifyShopAD()

	local szAd = PS_ShopMag_Bewrite:GetText();
	PlayerShop:Modify("ad",szAd);

end

--===============================================
-- sØa chæa cØa hàng tên
--===============================================
function PS_ShopMag_ModifyShopName()

	local szName = PS_ShopMag_MerchantName:GetText();
	PlayerShop:Modify("name",szName);

end

--===============================================
-- hæu ki®n lña ch÷n trân thú (xem xét trân thú)
--===============================================
function PS_ShopMag_PetList_RClick()
	local nIndex = PS_ShopMag_PetList:GetFirstSelectItem();
	
	if(nIndex == -1)  then
		return;
	end
	
	PlayerShop:ViewPetDesc("self",g_PetIndex[nIndex]);
end

--===============================================
-- bàn ra (bàn H°i)
--===============================================
function PS_ShopMag_DisposeOf_Click()
				
	if(g_SaleOuting == 0)   then
		-- nªu b¸ khóa ho£c là giäi khóa trung, li«n b¡n ra nêu lên
		local lockStatus = PlayerShop : GetLockStatus();
		if ( lockStatus ~= STATUS_UNLOCKED ) then
			PS_ShopMag_DoLock( 0 );	-- ??
			-- PushDebugMessage("click panchu, excute unlock!");
		else
			PlayerShop:Transfer("sale");
		end
	else
		PlayerShop:Transfer("info","back",0);
	end
end

--===============================================
-- hay không b¸ vây bàn ra trÕng thái m£t biên ð±i m¾i, 1=bàn  ra trÕng thái,
--===============================================
function PS_ShopMag_Close()
	PlayerShop:CloseShop("self");
end

--===============================================
-- Tá Khai ðóng cØa s± sách
--===============================================
function PS_ShopMag_AccountBook_Clicked()
	PlayerShop:OpenMessage("exchange",0);
end

--===============================================
-- xóa bö hþp tác ð°ng b÷n
--===============================================
function PS_ShopMag_Del_Click()

	local nIndex = PS_ShopMag_FriendList:GetFirstSelectItem();
	
	if(nIndex == -1)  then
		return;
	end

	PlayerShop:DealFriend("del", nIndex);
end

--===============================================
-- xem xét ð°ng b÷n bän ghi chép
--===============================================
function PS_ShopMag_ViewLog_Click()
	PlayerShop:OpenMessage("manager",0);
end

--===============================================
-- tång thêm hþp tác ð°ng b÷n
--===============================================
function PS_ShopMag_Add_Click()
	PlayerShop:DealFriend("add", PS_ShopMag_FriendID:GetText());
end

--===============================================
-- lña ch÷n phía ð¯i tác
--===============================================
function PS_ShopMag_FriendList_Selected()
	
end

--===============================================
-- giäm b¾t
--===============================================
function PS_ShopMag_Curtail_Click()
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, true)
	if( actIndex ~= -1 ) then
		PlayerShop:ChangeShopNum("del", actIndex);
	end
end

--===============================================
-- xây dñng thêm
--===============================================
function PS_ShopMag_Continuation_Click()
	PlayerShop:ChangeShopNum("add");
end

function PS_ShopMag_SelectSort_Selected()
	
	local szName, nIndex = PS_ShopMag_SelectSort:GetCurrentSelect();
	if(nIndex == -1)  then
		return;
	end
	
	if(g_lastIndex ~= nIndex)then
		--ðóng cØa b¡n ra khuông
		PlayerShop:CloseChangeTypeMsgBox();
	end
end
--===============================================
-- sØa chæa cØa hàng loÕi hình
--===============================================
function PS_ShopMag_SortAmend_Click()
	local szName, nIndex = PS_ShopMag_SelectSort:GetCurrentSelect();
	if(nIndex == -1)then
		PushDebugMessage("Các hÕ lña ch÷n mµt cái không có hi®u quä giá tr¸, xin mµt l¥n næa lña ch÷n");
		return;
	end
	if( g_CurStallObj == STALL_ITEM )     then
		local nShopSubType = PlayerShop:GetCurShopType("self");		
		if(nIndex+1 == nShopSubType)then
			PushDebugMessage("Xin lña ch÷n mµt cái khác nhau cØa hàng loÕi hình Tái sØa chæa!");
			return;
		end
		g_lastIndex = nIndex;
		PlayerShop:ModifySubType("ps_type", nIndex+1);
	else
		PushDebugMessage("Xin lña ch÷n mµt cái khác nhau cØa hàng loÕi hình Tái sØa chæa!");
		return;		
	end	
end

--===============================================
-- OnHiden
--===============================================
function PS_ShopMag_Frame_OnHiden()
	-- thông tri tß½ng quan m£t biên ðóng cØa, (PetList, PS_Input, )
	PlayerShop:CloseShopMag();
end

function PS_Update_LockStatus( )
	
	local lockStatus = PlayerShop : GetLockStatus();
	local leftTime = PlayerShop : GetUnlockTime();
		
	if ( lockStatus == STATUS_LOCKED ) then				-- ??
		PS_ShopMag_Stall_StateSuo2 : SetText( "#{SDS_90511_22}#{SDS_90511_4}" );
	elseif ( lockStatus == STATUS_UNLOCKED ) then		-- ???
		PS_ShopMag_Stall_StateSuo2 : SetText( "#{SDS_90511_22}#{SDS_90511_5}" );
	elseif ( lockStatus == STATUS_UNLOCKING ) then		-- ????
		local leftHour = math.floor( leftTime / 3600 );
		local leftDay = math.floor( leftHour / 24 );
		local lastDayLeftHour = math.mod( leftHour , 24 );
		PS_ShopMag_Stall_StateSuo2 : SetText( "#{SDS_90511_22}"..leftDay.."#{SDS_90511_6}"..lastDayLeftHour.."#{SDS_90511_25}" );
	end
	
end

function PS_ShopMag_Suo_Click( )

	PS_ShopMag_DoLock( 1 );	--??
	
end

function PS_ShopMag_DoLock( isLock )
	
	-- c¤p phøc vø khí ðoan gæi ði k¸ch bän g¯c ch¤p hành m®nh l®nh
	Clear_XSCRIPT( )
		Set_XSCRIPT_Function_Name( "SetLock" )
		Set_XSCRIPT_ScriptID( 701800 )
		Set_XSCRIPT_Parameter( 0, g_CurStallObj - 1 )
		Set_XSCRIPT_Parameter( 1, isLock )
		Set_XSCRIPT_ParamCount( 2 )
	Send_XSCRIPT( )
	
end
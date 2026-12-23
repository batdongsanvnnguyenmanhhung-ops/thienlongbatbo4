local PS_BUTTON_NUM = 20;
local PS_BUTTON = {};

-- dß¾i ðây hai cái giá tr¸ c¥n bäo trì ð°ng bµ (v§t ph¦m ID, v§t ph¦m v¸ trí)
local g_nCurSelectItemID = -1;
local g_nCurSelectItem = -1;
local g_nCurStallIndex = -1;
local g_StallNum = 0;

--d¤u hi®u trß¾c m£t là trân thú m£t biên vçn là v§t ph¦m m£t biên
local STALL_NONE = 0
local STALL_ITEM = 1;
local STALL_PET  = 2;
local g_CurStallObj = STALL_NONE;
local g_PetIndex = {};

local PS_STALL_NUM = 10;
local PS_STALL_BOTTON = {};

local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;

--===============================================
-- OnLoad
--===============================================
function PS_Shop_PreLoad()
	this:RegisterEvent("PS_OPEN_OTHER_SHOP");
	this:RegisterEvent("PS_OTHER_SELECT");
	this:RegisterEvent("PS_UPDATE_OTHER_SHOP");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("PS_CLOSE_ALL_SHOP");
	
end

function PS_Shop_OnLoad()
	PS_BUTTON[1] = PS_Shop_Item1;
	PS_BUTTON[2] = PS_Shop_Item2;
	PS_BUTTON[3] = PS_Shop_Item3;
	PS_BUTTON[4] = PS_Shop_Item4;
	PS_BUTTON[5] = PS_Shop_Item5;
	PS_BUTTON[6] = PS_Shop_Item6;
	PS_BUTTON[7] = PS_Shop_Item7;
	PS_BUTTON[8] = PS_Shop_Item8;
	PS_BUTTON[9] = PS_Shop_Item9;
	PS_BUTTON[10] = PS_Shop_Item10;
	PS_BUTTON[11] = PS_Shop_Item11;
	PS_BUTTON[12] = PS_Shop_Item12;
	PS_BUTTON[13] = PS_Shop_Item13;
	PS_BUTTON[14] = PS_Shop_Item14;
	PS_BUTTON[15] = PS_Shop_Item15;
	PS_BUTTON[16] = PS_Shop_Item16;
	PS_BUTTON[17] = PS_Shop_Item17;
	PS_BUTTON[18] = PS_Shop_Item18;
	PS_BUTTON[19] = PS_Shop_Item19;
	PS_BUTTON[20] = PS_Shop_Item20;
	
	PS_STALL_BOTTON[1]   = PS_Shop_Page1;
	PS_STALL_BOTTON[2]   = PS_Shop_Page2;
	PS_STALL_BOTTON[3]   = PS_Shop_Page3;
	PS_STALL_BOTTON[4]   = PS_Shop_Page4;
	PS_STALL_BOTTON[5]   = PS_Shop_Page5;
	PS_STALL_BOTTON[6]   = PS_Shop_Page6;
	PS_STALL_BOTTON[7]   = PS_Shop_Page7;
	PS_STALL_BOTTON[8]   = PS_Shop_Page8;
	PS_STALL_BOTTON[9]   = PS_Shop_Page9;
	PS_STALL_BOTTON[10]  = PS_Shop_Page10;


	for i=1 ,20   do
		g_PetIndex[i] = -1;
	end
	
end

--===============================================
-- OnEvent
--===============================================
function PS_Shop_OnEvent(event)
	if ( event == "PS_OPEN_OTHER_SHOP" )   then

		this:Show();
		objCared = PlayerShop:GetNpcId();
		this:CareObject(objCared, 1, "PS_Shop");	
		
		--c¡t là trân thú vçn là v§t ph¦m
		if( tonumber(arg1) == 1 ) then
			g_CurStallObj = STALL_ITEM;
			PS_Shop_PetList:Hide();
			for  i=1, PS_BUTTON_NUM   do
				PS_BUTTON[i]:Show();
			end
		else
			g_CurStallObj = STALL_PET;
			PS_Shop_PetList:Show();
			for  i=1, PS_BUTTON_NUM   do
				PS_BUTTON[i]:Hide();
			end
		end
		
		g_nCurStallIndex = 1;
		g_StallNum = PlayerShop:GetStallNum("other");
		
		PS_Shop_UpdateFrame();
		
	elseif( event == "PS_OTHER_SELECT" ) then
		if(this:IsVisible() and g_nCurStallIndex ~=-1) then
			g_nCurSelectItem = PlayerShop:GetSelectIndex("other");
			--g_nCurStallIndex = PlayerShop:GetCurSelectPage("other");

			PS_Shop_UpdateFrame();
		end
	elseif( event == "PS_UPDATE_OTHER_SHOP" ) then 
		PS_Shop_UpdateFrame();
	
	elseif( event == "OBJECT_CARED_EVENT" )  then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			g_InitiativeClose = 1;
			this:Hide();

			--hüy bö quan tâm
			this:CareObject(objCared, 0, "PS_Shop");
		end	
	
	elseif( event == "PS_CLOSE_ALL_SHOP" )    then
		
		this:Hide();
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "PS_Shop");
	
	end

end

--===============================================
-- UpdateFrame()
--===============================================
function PS_Shop_UpdateFrame()
	
	--thông tri C ++
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, false)
	PlayerShop:SetCurSelectPage("other",actIndex);
	
	--ðiªm chü	--sØa Vi siêu li®m tiªp  by wangdw 2008. 05. 27
	local szName = PlayerShop:GetShopInfo("other","ownername");
	PS_Shop_Master_Text:SetChatString("#YÐiªm chü: #{_INFOUSR" .. szName .. "}");
	--PS_Shop_Master_Text: SetText("#YÐiªm chü: #{_INFOUSR". . SzName. . "}");
	--ðiªm chü ID
	local szID = PlayerShop:GetShopInfo("other","ownerid");
	PS_Shop_ID_Text:SetText("Ðiªm chü ID: " .. szID);

	--cØa hàng ID
	local shopIndex = PlayerShop:GetShopInfo("other", "shopindex")
	if (tonumber(shopIndex) <= 0) then
		PS_Shop_DPID_Text:SetText("CØa hàng ID:")
	else
		PS_Shop_DPID_Text:SetText("CØa hàng ID: " .. shopIndex)
	end
	
	--ðiªm danh
	local szShopName = PlayerShop:GetShopInfo("other","shopname");
	PS_Shop_Name_Text:SetText("CØa hàng danh: " .. szShopName);
	PS_Shop_DragTitle:SetText("#gFF0FA0" ..szShopName);

	--m£t biên kh±ng ki®n mµt ít ð±i m¾i
	if( g_nCurStallIndex == 1 )  then
		PS_Shop_Last:Disable();
	else
		PS_Shop_Last:Enable();
	end
	if( g_nCurStallIndex == g_StallNum )   then
		PS_Shop_Next:Disable();
	else
		PS_Shop_Next:Enable();
	end
	PS_Shop_PageNum:SetText( tostring(g_nCurStallIndex).."/".. tostring(g_StallNum));


	--nêu lên này qu¥y trß¾c m£t trÕng thái là Openvçn là Close
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, false)
	g_bCurStallOpen = PlayerShop:IsOpenStall("other",actIndex);
	
	if (g_bCurStallOpen == 2)  then 
		PS_Shop_State:SetText("#GKhai trß½ng");
	else
		PS_Shop_State:SetText("#RÐóng cØa");
	end

	--có th¬ ði¬m ðánh 1234567890
	for i=1 ,PS_STALL_NUM  do
		PS_STALL_BOTTON[i]:Disable();
	end
	for i=1 ,g_StallNum  do
		PS_STALL_BOTTON[i]:Enable();
	end

	
	if( g_CurStallObj == STALL_ITEM )then
		PS_Shop_UpdateItem();
	else
		PS_Shop_UpdatePet();
	end
	
	--bi¬u hi®n lña ch÷n nµi dung giá cä
	if( g_CurStallObj == STALL_ITEM )then
		--v§t ph¦m
		local nMoney = PlayerShop:GetObjPrice("other","item");
		PS_Shop_TargetItem_Money:SetProperty("MoneyNumber", tostring(nMoney));
		
		local szItemName;
		local szNum;
		szItemName,szNum = PlayerShop:GetObjName("other","item");
		
		PS_Shop_TargetItem_Name:SetText(szItemName);
		PS_Shop_Item_Num:SetText(szNum);
		
	else
		--trân thú
		local nMoney = PlayerShop:GetObjPrice("other","pet");
		PS_Shop_TargetItem_Money:SetProperty("MoneyNumber", tostring(nMoney));
		
		local szPetName;
		local szNum;
		szPetName,szNum = PlayerShop:GetObjName("other","pet");
		PS_Shop_TargetItem_Name:SetText(szPetName);
		PS_Shop_Item_Num:SetText(szNum);

	end
	PS_STALL_BOTTON[g_nCurStallIndex]:SetCheck(1);
end

--===============================================
-- PS_Shop_UpdatePet()
--===============================================
function PS_Shop_UpdatePet()

	PS_Shop_PetList:ClearListBox();
	
	local PetInListIndex = 0
	for i=1,  20  do
		local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, false)
		local szPetName, szType = PlayerShop:EnumPet("other",actIndex, i-1);
		if (szPetName ~= "")   then

			PS_Shop_PetList:AddItem(szPetName .. "#cffff00 (" .. szType .. ")", PetInListIndex);
			g_PetIndex[PetInListIndex] = i-1;
			
			PetInListIndex = PetInListIndex + 1 ;
		end
	end

end

--===============================================
-- UpdateFrame()
--===============================================
function PS_Shop_UpdateItem()
	
	--chú ý trß¾c m£t v¨ chính là ð® g_nCurStallIndexcái qu¥y thßþng v§t ph¦m
	g_nCurSelectItem = PlayerShop:GetSelectIndex("other");

	for i=1, PS_BUTTON_NUM    do
		local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, false)
		local theAction, bLocked = PlayerShop:EnumItem(actIndex, i-1, "other");

		if theAction:GetID() ~= 0 then
			PS_BUTTON[i]:SetActionItem(theAction:GetID());
			
			if (g_nCurSelectItem == i )   then 
				PS_BUTTON[i]:SetPushed(1);
			else
				PS_BUTTON[i]:SetPushed(0);
			end
			if(bLocked == true) then 
				PS_BUTTON[i]:Disable();
			else
				PS_BUTTON[i]:Enable();
			end
		else
			PS_BUTTON[i]:SetActionItem(-1);
		end
	end
end

--===============================================
-- lña ch÷n trân thú li®t bi¬u
--===============================================
function PS_Shop_PetList_Selected()

	local nIndex = PS_Shop_PetList:GetFirstSelectItem();
	
	if( nIndex == -1 )  then 
		return;
	end
	
	--thông tri C??
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, false)
	PlayerShop:SetCurSelectPetIndex("other",actIndex,g_PetIndex[nIndex]);
	--PS_Shop_UpdateFrame();
	
	--thông tri m£t biên näy sinh cái m¾i"tên"cùng"giá cä"
	-- bi¬u hi®n hi®n tÕi lña ch÷n v§t ph¦m ho£c là trân thú giá cä
		--trân thú
	local nMoney = PlayerShop:GetObjPrice("other","pet");
	--giá cä
	PS_Shop_TargetItem_Money:SetProperty("MoneyNumber", tostring(nMoney));
	--tên
	local szPetName = PlayerShop:GetObjName("other","pet");
	PS_Shop_TargetItem_Name:SetText(szPetName);
		

end

--===============================================
-- ði¬m ðánh mua
--===============================================
function PS_Shop_BuyClick()
	if( g_CurStallObj == STALL_ITEM )  then
		PlayerShop:BuyItem("item");
	else
	
		local nIndex = PS_Shop_PetList:GetFirstSelectItem();
		
		if( nIndex == -1 )  then 
			PushDebugMessage("Xin trß¾c lña ch÷n mµt cái trân thú.");
			return;
		end
		
		PlayerShop:BuyItem("pet");
	end
	
end

--===============================================
-- ði¬m ðánh r¶i ði
--===============================================
function PS_Shop_ExitClick()
	this:Hide()
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "PS_Shop");
	
	--ðóng cØa trân thú li®t bi¬u m£t biên
	PlayerShop:CloseShop("other");

end

--===============================================
-- thßþng mµt gian
--===============================================
function PS_Shop_Last_Click()
	if(g_nCurStallIndex == 1) then
		return;
	end
	
	g_nCurStallIndex = g_nCurStallIndex - 1;

	--hß¾ng phøc vø khí thïnh c¥u s¯ li®u
	PS_Shop_Last:Disable();	
	PS_Shop_Next:Disable();
	local i;
	for  i = 1 ,PS_STALL_NUM  do  
		PS_STALL_BOTTON[i]:Disable();
	end
	
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, false)
	PlayerShop:AskStallData("other",actIndex);

end

--===============================================
-- tiªp theo gian
--===============================================
function PS_Shop_Next_Click()
	if(g_nCurStallIndex == g_StallNum) then
		return;
	end
	
	g_nCurStallIndex = g_nCurStallIndex + 1;

	--hß¾ng phøc vø khí thïnh c¥u s¯ li®u
	PS_Shop_Last:Disable();	
	PS_Shop_Next:Disable();
	local i;
	for  i = 1 ,PS_STALL_NUM  do  
		PS_STALL_BOTTON[i]:Disable();
	end
	
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, false)
	PlayerShop:AskStallData("other",actIndex);

end

--===============================================
-- 1 2 3 4 5 6 7 8 9 10
--===============================================
function PS_Shop_Page_Click(nIndex)

	g_nCurStallIndex = nIndex;

	--hß¾ng phøc vø khí thïnh c¥u s¯ li®u
	PS_Shop_Last:Disable();	
	PS_Shop_Next:Disable();
	local i;
	for  i = 1 ,PS_STALL_NUM  do  
		PS_STALL_BOTTON[i]:Disable();
	end
	
	local actIndex = PlayerShop:UIIndexToLogicIndex(g_nCurStallIndex-1, false)
	PlayerShop:AskStallData("other",actIndex);

end

--===============================================
-- RClick
--===============================================
function PS_Shop_PetList_RClick()
	local nIndex = PS_Shop_PetList:GetFirstSelectItem();
	
	if( nIndex == -1 )   then
		return;
	end
	
	PlayerShop:ViewPetDesc("other",g_PetIndex[nIndex]);
	
end
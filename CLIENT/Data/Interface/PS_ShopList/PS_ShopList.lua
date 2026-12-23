
local g_Selectindex = -1;
local g_nShopIndex = {};
local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;
local OpenType =0; --0:???? 1:??????
local g_LastSelect_NormalShop =""
local g_LastSelect_RecycleShop =""
--===============================================
-- OnLoad
--===============================================
function PS_ShopList_PreLoad()
	this:RegisterEvent("PS_OPEN_SHOPLIST");						-- ?????????
	this:RegisterEvent("PS_UPDATE_SEARCH_SHOPLIST");	-- ??????????
	this:RegisterEvent("PS_OPEN_RECYCLESHOPLIST");	-- ??????????
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("PS_UPDATE_SEARCH_RECYCLESHOPLIST");
	
end

function PS_ShopList_OnLoad()
end

--===============================================
-- OnEvent
--===============================================
function PS_ShopList_OnEvent(event)
	if ( event == "PS_OPEN_SHOPLIST" ) then
		OpenType = 0;
		this:Show();
		--objCared = tonumber(arg0);
		objCared = PlayerShop:GetNpcId();
		this:CareObject(objCared, 1, "PS_Shoplist");
	
		g_Selectindex = -1;

		PS_ShopList_Search_UpdateFrame();
		
	elseif( event == "PS_UPDATE_SEARCH_SHOPLIST" )  then
		g_Selectindex = -1;
		OpenType = 0;
		PS_ShopList_Search_UpdateFrame();
		
	elseif( event == "OBJECT_CARED_EVENT" )  then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			g_InitiativeClose = 1;
			this:Hide();

			--hüy bö quan tâm
			this:CareObject(objCared, 0, "PS_Shoplist");
		end	
	elseif(event == "PS_UPDATE_SEARCH_RECYCLESHOPLIST")then
		OpenType = 1;
		g_Selectindex = -1;
		PS_ShopList_Search_UpdateFrame();
	end

end

--===============================================
-- UpdateFrame()   ðã không có sØ døng này hàm s¯ 
--===============================================
function PS_ShopList_UpdateFrame()
	
	--buôn bán luÛ th×a
	local szTemp = PlayerShop:GetCommercialFactor();
	PS_ShopList_Commerce:SetText("Buôn bán luÛ th×a;" .. szTemp);
	
	PS_ShopList_ShopList:RemoveAllItem();
	
	local nNum = PlayerShop:GetShopNum("all");
	
	for i=0 , nNum-1 do
		g_nShopIndex[i] = -1;
		--	    Tên,     t±ng s¯ lßþng, khai trß½ng s±, loÕi hình
		local szShopName,OpenNum,SaleNum,szType = PlayerShop:EnumShop(i);
		local szState = SaleNum.."/"..OpenNum;
		PS_ShopList_ShopList:AddNewItem(szShopName, 0, i);
		PS_ShopList_ShopList:AddNewItem(szState, 1, i);
		PS_ShopList_ShopList:AddNewItem(szType, 2, i);	
		
		g_nShopIndex[i] = i;
	end
	
	UpdateShopInfo();	
	
end

--===============================================
-- bi¬u hi®n phân loÕi tu¥n tra kªt quä
--===============================================
function PS_ShopList_Search_UpdateFrame()
	PS_ShopList_Check_Item:Show();
	PS_ShopList_Check_Item2:Show();
	local ListCtr ;
	if(OpenType == 0) then
		PS_ShopList_Check_Item2:SetCheck(1);
		PS_ShopList_Check_Item:SetCheck(0);
		PS_ShopList_RecycleShopList:Hide();
		PS_ShopList_ShopList:Show();
		PS_ShopList_Button_Accept:SetProperty("Text", "Mua s¡m");
		ListCtr = PS_ShopList_ShopList;
		PS_ShopList_Find:Show();
		PS_ShopList_Button_Remove:Show();
		PS_ShopList_Button_Manage:Show();
	else
		PS_ShopList_Check_Item2:SetCheck(0);
		PS_ShopList_Check_Item:SetCheck(1);
		PS_ShopList_RecycleShopList:Show();
		PS_ShopList_ShopList:Hide();
		PS_ShopList_Button_Accept:SetProperty("Text", "Bán ra");
		ListCtr = PS_ShopList_RecycleShopList;
		PS_ShopList_Find:Hide();
		PS_ShopList_Button_Manage:Show();
		PS_ShopList_Button_Remove:Hide();
	end


	

	PS_ShopList_DragTitle:SetText("#gFF0FA0thß½ng hµi cØa hàng");

	local szType = PlayerShop:GetShopListType();
	if(szType == "panchu" and OpenType==0)  then
		PS_ShopList_Find:Hide()
		PS_ShopList_Check_Item:Hide();
		PS_ShopList_Check_Item2:Hide();
		PS_ShopList_Button_Remove:Hide();
		PS_ShopList_Button_Manage:Hide();
		PS_ShopList_Button_Accept:SetText("Xem xét");
		PS_ShopList_DragTitle:SetText("#gFF0FA0chu¦n b¸ bàn ra cØa hàng");

	end


	--thanh Không thuyªt minh nµi dung
	PS_ShopList_Since:SetText("");				-- ????
	PS_ShopList_ShopOwner:SetText("");		-- ????
	PS_ShopList_ShopOwnerID:SetText("");	-- ??ID
	PS_ShopList_ShopInfo:SetText("");			-- ??
	PS_ShopList_DPID:SetText("")

	g_Selectindex = -1;

	--buôn bán luÛ th×a
	local szTemp = PlayerShop:GetCommercialFactor();
	PS_ShopList_Commerce:SetText("Buôn bán luÛ th×a: " .. szTemp);
	ListCtr:RemoveAllItem();
	
	local nNum = PlayerShop:GetShopNum("search");

	ListCtr:SetProperty("SortDirection", "None")
	
	for i=0 , nNum-1 do
		g_nShopIndex[i] = -1;
		local nIndex = PlayerShop:EnumSearchShopIndex(i);
		
		local szShopName,OpenNum,SaleNum,szType,nIsFavor,nRecItemnum, nFrezeType, nShopIndex = PlayerShop:EnumShop(nIndex);
		--local szState = SaleNum.."/"..OpenNum;

		-- vì duy trì s¡p xªp tñ, ð±i thành  00/00  th¯ng nh¤t cách thÑc, chú ý nh§n ðßþc  SaleNum cùng  OpenNum là tñ phù xuyªn
		local strSaleNum = SaleNum
		local strOpenNum = OpenNum
		if (tonumber(SaleNum) < 10) then
			strSaleNum = "0" .. tostring(SaleNum)
		end
		if (tonumber(OpenNum) < 10) then
			strOpenNum = "0" .. tostring(OpenNum)
		end
		local szState = strSaleNum.."/"..strOpenNum

		if OpenType ==0 and szShopName == g_LastSelect_NormalShop then
			g_Selectindex = i;
		end
		
		if OpenType ==1 and szShopName == g_LastSelect_RecycleShop then
			g_Selectindex = i;
		end

		-- vì làm cho s¡p xªp tñ có th¬ bình thß¶ng dña theo tñ phù xuyªn có ði«u, so sánh, th¯ng nh¤t  shopindex chi«u dài
		local strShopIndex = nShopIndex
		if (tonumber(nShopIndex) < 10) then
			strShopIndex = "00" .. strShopIndex
		elseif (tonumber(nShopIndex) < 100) then
			strShopIndex = "0" .. strShopIndex
		end

		if nFrezeType == 1 then
			strShopIndex = "#cCCCCCC" .. strShopIndex
			szShopName = "#cCCCCCC" .. szShopName
			szState    = "#cCCCCCC" .. szState
			szType     = "#cCCCCCC" .. szType
			nRecItemnum =  "#cCCCCCC" .. nRecItemnum
		elseif nIsFavor == 1 then
			strShopIndex = "#B" .. strShopIndex
			szShopName = "#B" .. szShopName;
			szState    = "#B" .. szState;
			szType     = "#B" .. szType;
			nRecItemnum =  "#B" .. nRecItemnum;
		end

		if(OpenType == 0) then
			-- cØa hàng li®t bi¬u
			ListCtr:AddNewItem(strShopIndex, 0, i)
			ListCtr:AddNewItem(szShopName, 1, i);
			ListCtr:AddNewItem(szState, 2, i);
			ListCtr:AddNewItem(szType, 3, i);
		else
			-- tài li®u thu mua
			ListCtr:AddNewItem(strShopIndex, 0, i)
			ListCtr:AddNewItem(szShopName, 1, i);
			ListCtr:AddNewItem(nRecItemnum, 2, i);
		end
		
		g_nShopIndex[i] = nIndex;
	end

	if (g_Selectindex >= 0) then
		ListCtr:SetSelectItem(g_Selectindex)
		ListCtr:SetVertScollPosition(g_Selectindex)
	end
end

--===============================================
-- Refuse
--===============================================
function PS_ShopListRefuse_Clicked()
	this:Hide();
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "PS_Shoplist");

end

--===============================================
-- Accept
--===============================================
function PS_ShopListAccept_Clicked(szType)
	--ði Tá Khai lña ch÷n li®t bi¬u
	if( g_Selectindex >= 0 )      then
		if OpenType ==1 then
			--thu mua cØa hàng, mua s¡m
			PlayerShop:OpenRecycleShopDLG2(g_nShopIndex[g_Selectindex],szType);
			return
		else
			if( szType == "buy" )    then
				PlayerShop:AskOpenShop("buy",g_nShopIndex[g_Selectindex]);
			else
				PlayerShop:AskOpenShop("manage",g_nShopIndex[g_Selectindex]);
			end
		end
	else 
		PushDebugMessage("Xin lña ch÷n mµt cái cØa hàng");
		return;
	end
	
--	this:Hide();
	--hüy bö quan tâm
--	this:CareObject(objCared, 0, "PS_Shoplist");
	
end

--===============================================
-- ði¬m ðánh li®t bi¬u
--===============================================
function PS_ShopList_SelectChanged()
	
	local nIndex = PS_ShopList_ShopList:GetSelectItem();

	g_Selectindex = nIndex;
	
	if(g_Selectindex == -1)  then
		return;
	end
	PlayerShop:SetCurSelShopIdx(g_nShopIndex[nIndex]);
	
	local szShopName,OpenNum,SaleNum,szType,nIsFavor,nRecItemnum, nFrezeType = PlayerShop:EnumShop(g_nShopIndex[nIndex]);
	
	g_LastSelect_NormalShop = szShopName;
	
	--ð±i m¾i bi¬u hi®n tin tÑc
	UpdateShopInfo()
	
end

function PS_RecycleShopList_SelectChanged()
	
	local nIndex = PS_ShopList_RecycleShopList:GetSelectItem();
	
	g_Selectindex = nIndex;
	
	if(g_Selectindex == -1)  then
		return;
	end
	PlayerShop:SetCurSelShopIdx(g_nShopIndex[nIndex]);
	
	local szShopName,OpenNum,SaleNum,szType,nIsFavor,nRecItemnum, nFrezeType = PlayerShop:EnumShop(g_nShopIndex[nIndex]);
	
	g_LastSelect_RecycleShop = szShopName;
	
	--ð±i m¾i bi¬u hi®n tin tÑc
	UpdateShopInfo()
	
end

--===============================================
-- ð±i m¾i cØa hàng tin tÑc
--===============================================
function UpdateShopInfo()

	if g_Selectindex == -1    then
		return;
	end
	
	--ð±i m¾i tin tÑc
	-- khai ðiªm th¶i gian
	local szSince = PlayerShop:EnumShopInfo("since",g_nShopIndex[g_Selectindex]);
	PS_ShopList_Since:SetText("Sáng tÕo th¶i gian: ".. szSince);
	
	-- ðiªm chü tên  --sØa Vi siêu li®m tiªp  by wangdw
	local szName = PlayerShop:EnumShopInfo("ownername",g_nShopIndex[g_Selectindex]);
	PS_ShopList_ShopOwner:SetChatString("#YChü: #{_INFOUSR".. szName .. "}");
	
	-- cØa hàng ID
	local shopIndex = PlayerShop:EnumShopInfo("shopindex", g_nShopIndex[g_Selectindex])
	if (tonumber(shopIndex) <= 0) then
		PS_ShopList_DPID:SetText("#YCØa hàng ID:")
	else
		PS_ShopList_DPID:SetText("#YID sÕp: " .. shopIndex)
	end

	-- ðiªm chü ID
	local szID = PlayerShop:EnumShopInfo("ownerid",g_nShopIndex[g_Selectindex]);
	PS_ShopList_ShopOwnerID:SetText("Ðiªm chü ID: ".. szID);
	
	-- gi¾i thi®u
	local szInfo = "";
	if(OpenType == 0)then
		 szInfo = PlayerShop:EnumShopInfo("desc",g_nShopIndex[g_Selectindex]);
	else
		 szInfo = PlayerShop:EnumShopInfo("recdesc",g_nShopIndex[g_Selectindex]);
	end
		
	PS_ShopList_ShopInfo:SetText(szInfo);
	
	-- gia nh§p /ði tr×  danh ðiªm
	if( g_Selectindex == -1 )   then 
		return;
	end
	local szShopName,OpenNum,SaleNum,szType,nIsFavor = PlayerShop:EnumShop(g_nShopIndex[g_Selectindex]);
	if(nIsFavor == 1)   then
		PS_ShopList_Button_Remove:SetText("Ði xoá tên ðiªm");
	else
		PS_ShopList_Button_Remove:SetText("#{INTERFACE_XML_353}");
	end
	
end


--===============================================
-- Close
--===============================================
function PS_CreateShopClose_Clicked()
	this:Hide();
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "PS_Shoplist");
end

--===============================================
-- tra tìm
--===============================================
function PS_ShopList_Find_Clicked()
	PlayerShop:OpenFindShop();
end

--===============================================
-- gia nh§p /ði tr×  danh ðiªm
--===============================================
function PS_ShopList_Favor_Clicked()
	local selectIndex = PS_ShopList_ShopList:GetSelectItem();
	if(selectIndex < 0)     then
		return;
	end
	PlayerShop:AddFavor(g_nShopIndex[selectIndex]);
	
	local totalCount = PS_ShopList_ShopList:GetItemCount();
	
	--gia nh§p danh ðiªm sau, tñ ðµng lña ch÷n kª tiªp ðiªm, nªu ðã là cu¯i cùng mµt cái ðiªm, t¡c lña ch÷n ti«n mµt cái, nªu chï có mµt ðiªm, t¡c lña ch÷n chính mình
	if(selectIndex + 1 < totalCount) then
		local szShopName,OpenNum,SaleNum,szType,nIsFavor,nRecItemnum, nFrezeType = PlayerShop:EnumShop(g_nShopIndex[selectIndex + 1]);
		g_LastSelect_NormalShop = szShopName;
	elseif(selectIndex - 1 >= 0) then
		local szShopName,OpenNum,SaleNum,szType,nIsFavor,nRecItemnum, nFrezeType = PlayerShop:EnumShop(g_nShopIndex[selectIndex - 1]);
		g_LastSelect_NormalShop = szShopName;
	else
		local szShopName,OpenNum,SaleNum,szType,nIsFavor,nRecItemnum, nFrezeType = PlayerShop:EnumShop(g_nShopIndex[selectIndex]);
		g_LastSelect_NormalShop = szShopName;
	end
end

--===============================================
-- OnHiden
--===============================================
function PS_ShopList_Frame_OnHiden()
	PlayerShop:CloseSearchFrame();

end

function PS_ShopList_ChangeTabIndex(idx)
	
	if(idx==0)then
		if(PS_ShopList_Check_Item2:GetCheck()~=1)then
			PlayerShop:FindShop("all",0);
		end
	else
		if(PS_ShopList_Check_Item:GetCheck()~=1)then
			PlayerShop:FindShop("recycleshop",0);
		end
	end
end
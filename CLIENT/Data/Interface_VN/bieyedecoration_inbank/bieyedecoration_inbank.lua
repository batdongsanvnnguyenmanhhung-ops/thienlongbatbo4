local g_BieYeDecoration_InBank_Frame_UnifiedXPosition;
local g_BieYeDecoration_InBank_Frame_UnifiedYPosition;
local g_FurnitureListImage = "Ach_AchIcon_Cup"
local g_FurnitureListImageSet = "Ach"

local g_nFurnitureLeftButton = {}			--×ó²àÁÐ±í
local g_nFurnitureTypeID = {}			--¼Ò¾ßID
local g_FurnitureListScrollbarPos = 0.0
local g_nCurSelectListIndex = 1	--µ±Ç°Ñ¡ÖÐµÄÁÐ±íÏî
local g_nCurSelectMBF = 0
local g_nCurSelectJDId = 0
local g_nCurSelectJDIdXiYou = 0
local g_BIEYE_OBJ_DISTANCE = 3.0
local g_nSecType = 1  --¼Ò¾ß°ó¶¨¶þ´ÎÈ·ÈÏ
local g_nTableIndex = 0
local g_nFurnitureConfirm = 1  --¼Ò¾ßºÏ³ÉÈ·ÈÏ
local g_FurnitureInnerType =
{
	[0] = {Name="Màn"  ,Pos=1 ,Type=1},
	[1] = {Name="Bàn Trong Nhà"    ,Pos=1 ,Type=2},
	[2] = {Name="Bàn Dài"  ,Pos=1 ,Type=3},
	[3] = {Name="Bàn Trà"  ,Pos=1 ,Type=4},
	[4] = {Name="Ghª"    ,Pos=1 ,Type=5},
	[5] = {Name="Ghª Trong Nhà"    ,Pos=1 ,Type=6},
	[6] = {Name="K® Tü"  ,Pos=1 ,Type=7},
	[7] = {Name="Bình Phong"  ,Pos=1 ,Type=8},
	[8] = {Name="Nªn"  ,Pos=1 ,Type=9},
	[9] = {Name="Trang SÑc"  ,Pos=1 ,Type=10},
	[10] = {Name="Vách Ngån"   ,Pos=1 ,Type=11},	
	[11] = {Name="Thäm" ,Pos=1 ,Type=12},		
}
local g_FurnitureOuterType =
{
	[0]  = {Name="Bàn Ngoài Sân"    ,Pos=0 ,Type=1},
	[1]  = {Name="Ghª Ngoài Sân"    ,Pos=0 ,Type=2},
	[2]  = {Name="Su¯i Phun"  ,Pos=0 ,Type=3},
	[3]  = {Name="Tß¶ng Bình Phong"  ,Pos=0 ,Type=4},
	[4]  = {Name="Ðèn Bão"  ,Pos=0 ,Type=5},
	[5]  = {Name="Ðïnh"    ,Pos=0 ,Type=6},
	[6]  = {Name="KÏ ThÕch"  ,Pos=0 ,Type=7},
	[7]  = {Name="Cây"  ,Pos=0 ,Type=8},
	[8]  = {Name="Tr°ng tr÷t"  ,Pos=0 ,Type=9},
	[9]  = {Name="Ð° ch½i"  ,Pos=0 ,Type=10},
	[10] = {Name="Lan Can"  ,Pos=0 ,Type=11},
	[11] = {Name="Hoa Cö"  ,Pos=0 ,Type=12},
}


local g_FurnitureMBF =
{
	[0] = {ID=38001858,isBind=0},
	[1] = {ID=38001828,isBind=1},

}

local g_FurnitureMaxLevel = 5    --¼Ò¾ß×î¸ßµÈ¼¶5
local g_CostMoney = 200000 --×°äêÐèÒª»¨·ÑµÄ½ðÇ®


function BieYeDecoration_InBank_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("UPDATE_DECORATION_BAG")
	this:RegisterEvent("UPDATE_FURNITUREBAG_SEC")	
	this:RegisterEvent("MONEY_CHANGE_EX",false);
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false);
	this:RegisterEvent("OBJECT_CARED_EVENT",false)	
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("SHOWFURNITURE_CKZH")
	this:RegisterEvent("BIEYE_OPEN_FURNITURE_BANK")	
	this:RegisterEvent("UPDATE_BIEYEFURNITURE_CK_LIST")
end


function BieYeDecoration_InBank_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_BieYeDecoration_InBank_Frame_UnifiedXPosition	= BieYeDecoration_InBankFrame : GetProperty("UnifiedXPosition");
	g_BieYeDecoration_InBank_Frame_UnifiedYPosition	= BieYeDecoration_InBankFrame : GetProperty("UnifiedYPosition");
end		
		
		
				
function BieYeDecoration_InBank_OnEvent(event)
	if event == "UI_COMMAND" and tonumber(arg0) == 20160707 then
		local nType = Get_XParam_INT(0)
		if nType == 1 then --¸üÐÂ½çÃæ
			if(IsWindowShow("BieYeDecoration_InBank")) then
				BieYeDecoration_InBank_UpdateMoneyDisp()
				
				BieYeDecoration_InBank_IconUpdate()
				BieYeDecoration_InBank_Enable()
			end
		end

	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		BieYeDecoration_InBank_Close()
	elseif (event == "BIEYE_OPEN_FURNITURE_BANK") and this:IsVisible() then
		if tonumber(arg0) == 0 then 
			BieYeDecoration_InBank_Close()
		end
	elseif event == "UPDATE_BIEYEFURNITURE_CK_LIST" then
			
		if(IsWindowShow("BieYeDecoration_InBank")) then
			
			BieYeDecoration_InBank_UpdateMoneyDisp()
			BieYeDecoration_InBank_IconUpdate()
			BieYeDecoration_InBank_Enable()
			BieYeDecoration_InBank_Fresh()
		end

	elseif event == "SHOWFURNITURE_CKZH" then	

			BieYeFurniture:AcquireListWithCangKuHC()	
			if(IsWindowShow("BieYeFuniture")) then
				CloseWindow("BieYeFuniture",true)
			end
			if(IsWindowShow("BieYeWarehome")) then
				CloseWindow("BieYeWarehome",true)
			end
			if(IsWindowShow("BieYeFurnitureTransfer")) then
				CloseWindow("BieYeFurnitureTransfer")
			end
			
			this:Show()	
			
			local posX, posY = Player:GetPos();
			--local bIsInner = BieYeUI:GetBieYeAreaType(posX,posY)
			
			local bIsInner = BieYeFurniture:GetCurInner() 
			if bIsInner == 1 then
				g_nTableIndex = 1
			else
				g_nTableIndex = 0
			end

			if g_nTableIndex == 0 then
					BieYeDecoration_InBank_Button01:SetCheck(1)
					BieYeDecoration_InBank_Button02:SetCheck(0)
			else 
					BieYeDecoration_InBank_Button01:SetCheck(0)
					BieYeDecoration_InBank_Button02:SetCheck(1)
			end
			
			BieYeDecoration_InBank_Title:SetText("#{JJHC_160620_131}")
			
			if g_nTableIndex == 1 then 
				BieYeDecoration_InBank_Explain:SetText("#{JJHC_160620_121}")
			else
				BieYeDecoration_InBank_Explain:SetText("#{JJHC_160620_121}")			
			end


			local Confirm = tonumber(NpcShop:GetFurnitureBankComfirmDirectly())
			if Confirm == 1 then
				BieYeDecoration_InBank2_Check:SetCheck(0)
				g_nFurnitureConfirm = 0
			else
				BieYeDecoration_InBank2_Check:SetCheck(1)
				g_nFurnitureConfirm = 1
			end
			BieYeDecoration_InBank_LeftLoad()
			BieYeDecoration_InBank_UpdateMoneyDisp()
			BieYeDecoration_InBank_SetLeftButtonSelected(1)		--ÉèÖÃÑ¡ÖÐµÄÀàÐÍ¸ßÁÁ
			BieYeDecoration_InBank_ShowIcon(1)
			g_nSecType = 0
			BieYeDecoration_InBank_ButtownShow()

	elseif event == "MONEY_CHANGE_EX" and this:IsVisible() then
			BieYeDecoration_InBank_UpdateMoneyDisp()
	elseif (event == "UI_COMMAND") and tonumber(arg0) == 20160620 then
		local nType = Get_XParam_INT(0)
		
		if nType == 30 then --´ò¿ª½çÃæ
			BieYeDecoration_InBank_Close()
		end
	
	elseif event == "MONEYJZ_CHANGE_EX" and this:IsVisible() then
			BieYeDecoration_InBank_UpdateMoneyDisp()
	elseif event == "UPDATE_DECORATION_BAG" and this:IsVisible() then


	elseif event == "UPDATE_FURNITUREBAG_SEC" then
		local nType = tonumber(arg0)
		if nType == 1 then
			g_nSecType = 1
		elseif nType == 2 then	
			g_nSecType = 1		
		end
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	elseif (event == "ADJEST_UI_POS" ) then
		BieYeDecoration_InBank_Frame_On_ResetPos();
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯		
	elseif (event == "VIEW_RESOLUTION_CHANGED" ) then
		BieYeDecoration_InBank_Frame_On_ResetPos();

	end
end
--¸üÐÂÖ÷½çÃæÎ»ÖÃ
function BieYeDecoration_InBank_Frame_On_ResetPos()

	BieYeDecoration_InBankFrame : SetProperty("UnifiedXPosition", g_BieYeDecoration_InBank_Frame_UnifiedXPosition);
	BieYeDecoration_InBankFrame : SetProperty("UnifiedYPosition", g_BieYeDecoration_InBank_Frame_UnifiedYPosition);

end		
--×ó²à¼Ò¾ßÀàÐÍ¼ÓÔØ		
function BieYeDecoration_InBank_LeftLoad()
		BieYeDecoration_InBank_ListContent:CleanAllElement("BieYeDecoration_InBank")
		--BieYeDecoration_InBank_ListContent:SetVertScrollbarHide()
		g_nFurnitureLeftButton = {}
		g_nFurnitureTypeID = {}
		if g_nTableIndex == 0 then
			for i=0,table.getn(g_FurnitureOuterType) do

				BieYeDecoration_InBank_AddCatalog("#e010101#cFDEACA"..g_FurnitureOuterType[i].Name)
				BieYeDecoration_InBank_AddID(i*5,5,g_FurnitureOuterType[i].Type,g_FurnitureOuterType[i].Pos,0)
				local nXiYouCount = BieYeFurniture:GetFurTypeCntQulityInTbl(5,g_FurnitureOuterType[i].Type,g_FurnitureOuterType[i].Pos,1)

				for j=1,nXiYouCount do
					local nQuality =  BieYeFurniture:GetFurQulityInTbl(5,g_FurnitureOuterType[i].Type,g_FurnitureOuterType[i].Pos,1,j)
					local nName =  BieYeFurniture:GetFurNamenTbl(5,g_FurnitureOuterType[i].Type,g_FurnitureOuterType[i].Pos,1,j)
					local nname = string.format("#e010101#cFDEACA%s",nName)
					BieYeDecoration_InBank_AddText(nname)
					BieYeDecoration_InBank_AddID(i*5+j,5,g_FurnitureOuterType[i].Type,g_FurnitureOuterType[i].Pos,nQuality)
				end			
			end
		end
		
		if g_nTableIndex == 1 then
			for i=0,table.getn(g_FurnitureInnerType) do

				BieYeDecoration_InBank_AddCatalog("#e010101#cFDEACA"..g_FurnitureInnerType[i].Name)
				BieYeDecoration_InBank_AddID(i*5,5,g_FurnitureInnerType[i].Type,g_FurnitureInnerType[i].Pos,0)
				local nXiYouCount = BieYeFurniture:GetFurTypeCntQulityInTbl(5,g_FurnitureInnerType[i].Type,g_FurnitureInnerType[i].Pos,1)
				
				for j=1,nXiYouCount do
					local nQuality =  BieYeFurniture:GetFurQulityInTbl(5,g_FurnitureInnerType[i].Type,g_FurnitureInnerType[i].Pos,1,j)
					local nName =  BieYeFurniture:GetFurNamenTbl(5,g_FurnitureInnerType[i].Type,g_FurnitureInnerType[i].Pos,1,j)				
					local nname = string.format("#e010101#cFDEACA%s", nName)
					BieYeDecoration_InBank_AddText(nname)
					BieYeDecoration_InBank_AddID(i*5+j,5,g_FurnitureInnerType[i].Type,g_FurnitureInnerType[i].Pos,nQuality)
				end			
			end			
		end

		
		BieYeDecoration_InBank_ListContent:SetVertScrollbarPosition(g_FurnitureListScrollbarPos)
		--BieYeDecoration_InBank_ListContent:SetVertScrollbarHide()
		BieYeDecoration_InBank_ListContent:Flash()		
end
		
function BieYeDecoration_InBank_Close()
	BieYeDecoration_InBank_ListContent:CleanAllElement("BieYeDecoration_InBank")
	--BieYeDecoration_InBank_ListContent:SetVertScrollbarHide()
	g_nFurnitureLeftButton = {}
	g_nFurnitureTypeID = {}	
	BieYeDecoration_InBank_Resume(0)
	this:Hide()
end


--Ôö¼ÓÀàÐÍ¿Ø¼þ
function BieYeDecoration_InBank_AddCatalog(nText)
	local FurnitureCatalog = BieYeDecoration_InBank_ListContent:AddItemElement( "BieYeFurniture", "LEFT", "BieYeDecoration_InBank","" ,"")
	FurnitureCatalog:SetProperty("AchievementWindowCatalogButtonHover","AchievementHoverSection")
	FurnitureCatalog:AddTextCatalogTextAndImage(nText,g_FurnitureListImage,g_FurnitureListImageSet)
	table.insert(g_nFurnitureLeftButton,FurnitureCatalog)
end

--Ôö¼Ó×ÓÀàÐÍ¿Ø¼þ
function BieYeDecoration_InBank_AddText(nText)
	local FurnitureText = BieYeDecoration_InBank_ListContent:AddItemElement("BieYeFurnitureText","LEFT","BieYeDecoration_InBank","","")
	FurnitureText:SetProperty("AchievementWindowButtonTextHover","AchievementHoverSection")
	FurnitureText:AddTextTextAndImage(nText,"","")
	FurnitureText:Hide()		--¸Õ¿ªÊ¼×Ó¿Ø¼þ²»¿É¼û
	table.insert(g_nFurnitureLeftButton,FurnitureText)
end

--Ôö¼ÓÀàÐÍIDºÍ×ÓÀàÐÍIDÊý¾Ý
function BieYeDecoration_InBank_AddID(num,Level,TypeID,nPos,nQuality)
	local nItem = {}
	nItem.num = num
	nItem.Level = Level
	nItem.TypeID = TypeID
	nItem.Pos = nPos
	nItem.nQuality = nQuality
	table.insert(g_nFurnitureTypeID,nItem)
end

--µã»÷×ó²àÑ¡Ïî
function BieYeDecoration_InBank_ListContentItemClick()
	local sPos,ePos = string.find(arg0, "_auto_element")
	local CurClickIndex = tonumber(string.sub(arg0, ePos + 1, -1))
	if CurClickIndex + 1 > 0 and CurClickIndex + 1~=g_nCurSelectListIndex then
		BieYeDecoration_InBank_Resume(0)
		g_nCurSelectMBF = 0 -- µã»÷ÁË×óÃæµÄ ¾ÍÐèÒª¸üÐÂÏÂÃâ±¬·ûµÄ³õÊ¼×´Ì¬
		g_nCurSelectListIndex =	CurClickIndex + 1
		BieYeDecoration_InBank_SetLeftButtonSelected(g_nCurSelectListIndex)		--ÉèÖÃÑ¡ÖÐµÄÀàÐÍ¸ßÁÁ

		BieYeDecoration_InBank_ShowIcon(g_nCurSelectListIndex)	
		BieYeDecoration_InBank_ButtownShow()	
	else
		return
	end
end
--ÏÔÊ¾ÎÄ×Ö¸ü¸Ä
function BieYeDecoration_InBank_Fresh()

	local bCanHC = {}
	local bCanHCCount = -1
	

	--¶Ô¶þ¼¶²Ëµ¥½øÐÐ´¦Àí
	for i=1,table.getn(g_nFurnitureTypeID) do
		local num = g_nFurnitureTypeID[i].num
		local nType = g_nFurnitureTypeID[i].TypeID
		local nPos = g_nFurnitureTypeID[i].Pos				
		local nLevel = g_nFurnitureTypeID[i].Level
		local nQuality = g_nFurnitureTypeID[i].nQuality		
		local ItemID = 0
		local nNeed = 0
		local nCount = 0

		local FurnitureText
		if nQuality == 0 then
			bCanHCCount = bCanHCCount +1 
			bCanHC[bCanHCCount] = 0
		else

			FurnitureText = g_nFurnitureLeftButton[i];

			ItemID = BieYeUI:GetFurnitureIDByTypePosAndQuality(nLevel,nType,nPos,0,1) --5¼¶¼Ò¾ßID

			nNeed = BieYeUI:GetFurnitureNeedByTypePosAndQuality(nLevel,nType,nPos,nQuality,1) --ÐèÒªµÄ5¼¶¼Ò¾ßÊýÁ¿

			nCount = BieYeFurniture:GetFurCntInCangkuHC(ItemID) --5¼¶¼Ò¾ßÊýÁ¿


			local nname
			if g_nTableIndex == 1 then --ÊÒÄÚÒ³Ç©
					nname = BieYeFurniture:GetFurNameByLevelAndTypeTbl(5,nType,1,1,nQuality)
			else 
					nname = BieYeFurniture:GetFurNameByLevelAndTypeTbl(5,nType,0,1,nQuality)
			end



			if nCount >= nNeed then 
				nname = nname.."(Ðßþc trang hoàng)"
				bCanHC[bCanHCCount] = 1
			end
			
			nname = string.format("#e010101#cFDEACA%s",nname)
			FurnitureText:AddTextTextAndImage(nname,"","")			
		end
	end
		
	--¶ÔÒ»¼¶²Ëµ¥½øÐÐ´¦Àí 
	bCanHCCount = -1
	local nname
	for i=1,table.getn(g_nFurnitureTypeID) do
		local FurnitureCatalog
		if g_nFurnitureTypeID[i].nQuality == 0 then
			bCanHCCount = bCanHCCount + 1
			if bCanHC[bCanHCCount] > 0 then --¿É×°äê
				if g_nTableIndex == 1 then --ÊÒÄÚ
					nname = g_FurnitureInnerType[bCanHCCount].Name.. "(Ðßþc trang hoàng)"
				else --ÊÒÍâ
					nname = g_FurnitureOuterType[bCanHCCount].Name.. "(Ðßþc trang hoàng)"
				end
				nname = string.format("#e010101#cFDEACA%s",nname)
				g_nFurnitureLeftButton[i]:AddTextCatalogText(nname)
			else							--²»¿ÉºÏ³É
				if g_nTableIndex == 1 then --ÊÒÄÚ
					nname = g_FurnitureInnerType[bCanHCCount].Name
				else --ÊÒÍâ
					nname = g_FurnitureOuterType[bCanHCCount].Name
				end
				nname = string.format("#e010101#cFDEACA%s",nname)
				g_nFurnitureLeftButton[i]:AddTextCatalogText(nname)				
			end
		end
	end
end

--ÉèÖÃ×ó²àÁÐ±íÖÐÑ¡ÖÐµÄÄ¿Â¼
function BieYeDecoration_InBank_SetLeftButtonSelected(nIndex)
	
	if nIndex <= 0 then return end
	for BtnIndex = 0,table.getn(g_nFurnitureLeftButton) do
		if nil ~= g_nFurnitureTypeID[BtnIndex] and nil ~= g_nFurnitureLeftButton[BtnIndex] then
			if g_nFurnitureTypeID[BtnIndex].nQuality == 0 then		--Èç¹ûÊÇÒ»¼¶Ä¿Â¼
				if g_nFurnitureTypeID[nIndex].TypeID == g_nFurnitureTypeID[BtnIndex].TypeID and g_nFurnitureTypeID[nIndex].Pos == g_nFurnitureTypeID[BtnIndex].Pos then
					g_nFurnitureLeftButton[BtnIndex]:SetCatalogButtonSelect(true);
				else
					g_nFurnitureLeftButton[BtnIndex]:SetCatalogButtonSelect(false);
				end
			elseif g_nFurnitureTypeID[BtnIndex].nQuality > 0 then	--Èç¹ûÊÇ¶þ¼¶Ä¿Â¼
				if nIndex == BtnIndex then
					g_nFurnitureLeftButton[BtnIndex]:SetTextCatalogSelected(true)
				else
					g_nFurnitureLeftButton[BtnIndex]:SetTextCatalogSelected(false)
					if g_nFurnitureTypeID[BtnIndex].TypeID ~= g_nFurnitureTypeID[nIndex].TypeID then
						g_nFurnitureLeftButton[BtnIndex]:Hide()
					end					
				end
			end
		end
	end
	--BieYeDecoration_InBank_ListContent:SetVertScrollbarHide()
	BieYeDecoration_InBank_ListContent:Flash()
end

--ÏÔÊ¾Í¼±ê
function BieYeDecoration_InBank_ShowIcon(nIndex)
	if nIndex <= 0 then 
		return 
	end
	if nil == g_nFurnitureTypeID[nIndex] then
		return
	end
	

	local nLevel = g_nFurnitureTypeID[nIndex].Level
	local nType = g_nFurnitureTypeID[nIndex].TypeID
	local nPos = g_nFurnitureTypeID[nIndex].Pos
	local nQuality = g_nFurnitureTypeID[nIndex].nQuality
	

	
	if nQuality == 0 then
		BieYeDecoration_InBank1_Item:SetActionItem(-1);
		BieYeDecoration_InBank1_Item1:SetActionItem(-1);
		BieYeDecoration_InBank1_Item2:SetActionItem(-1);
		BieYeDecoration_InBank1_Item3:SetText("");
		BieYeDecoration_InBank1_Amount1:SetText("")
		BieYeDecoration_InBank1_Amount2:SetText("")
		g_nCurSelectJDId = 0
		g_nCurSelectJDIdXiYou = 0
		return
	end



	local ItemID = BieYeUI:GetFurnitureIDByTypePosAndQuality(nLevel,nType,nPos,nQuality,0)

	local ItemID1 = BieYeUI:GetFurnitureIDByTypePosAndQuality(nLevel,nType,nPos,0,0)

	
	-------------	
	DataPool:Lua_SetBieYeOperateActionItem(0,ItemID);
	DataPool:Lua_UpdateBieYeOperateActionItem()
	local theAction2 = EnumAction(0, "bieye_operate");
	if theAction2:GetID() ~= 0 then	
		local ItemID = BieYeUI:GetFurnitureIDByTypePosAndQuality(nLevel,nType,nPos,nQuality,1)
		g_nCurSelectJDIdXiYou = ItemID
		BieYeDecoration_InBank1_Item:SetActionItem(theAction2:GetID());
	end	
	-------------

	
		
	DataPool:Lua_SetBieYeOperateActionItem(1,ItemID1);
	DataPool:Lua_UpdateBieYeOperateActionItem()
	local theAction3 = EnumAction(1, "bieye_operate");
	if theAction3:GetID() ~= 0 then	
		local ItemID1 = BieYeUI:GetFurnitureIDByTypePosAndQuality(nLevel,nType,nPos,0,1)
		g_nCurSelectJDId = ItemID1
		BieYeDecoration_InBank1_Item1:SetActionItem(theAction3:GetID());
		local itemcount = BieYeFurniture:GetFurCntInCangkuHC(ItemID1)
		if itemcount == 0 then
			BieYeDecoration_InBank1_Amount1:SetText("#W#e0000010")				
		elseif itemcount < 2 then
			BieYeDecoration_InBank1_Amount1:SetText("#W#e000001"..itemcount)	
		else
			BieYeDecoration_InBank1_Amount1:SetText("#W#e000001"..itemcount)
		end
	end	
	-------------	

	
	local  nCount =0
	----¼ÓËø¡¢ÃÉºì
	for BtnIndex = 0,table.getn(g_FurnitureMBF) do
		local itemcount = PlayerPackage:CountAvailableItemByIDTable(g_FurnitureMBF[BtnIndex].ID)
		nCount = nCount + itemcount
	end


	if nCount == 0 then
		BieYeDecoration_InBank1_Amount2:SetText("#W#e0000010")				
	elseif nCount < 2 then
		BieYeDecoration_InBank1_Amount2:SetText("#W#e000001"..nCount)	
	else
		BieYeDecoration_InBank1_Amount2:SetText("#W#e000001"..nCount)
	end


	DataPool:Lua_SetBieYeOperateActionItem(2,g_FurnitureMBF[1].ID);
	DataPool:Lua_UpdateBieYeOperateActionItem()
	local theAction1 = EnumAction(2, "bieye_operate");
	BieYeDecoration_InBank1_Item2:SetActionItem(theAction1:GetID());

	local nCost= BieYeUI:GetFurnitureCostZH(ItemID)
	local strCount = ScriptGlobal_Format("#{JJHC_160620_180}", nCost)
	
	BieYeDecoration_InBank1_Item3:SetText(strCount)

end

--¸üÐÂ½ðÇ® 
function BieYeDecoration_InBank_UpdateMoneyDisp()
		local playerMoney = Player:GetData("MONEY");
		local playerMoneyJZ = Player:GetData("MONEY_JZ");
		BieYeDecoration_InBank_DemandMoney:SetProperty("MoneyNumber", g_CostMoney);
		BieYeDecoration_InBank_CurrentlyJiaozi:SetProperty("MoneyNumber", playerMoneyJZ);
		BieYeDecoration_InBank_CurrentlyMoney:SetProperty("MoneyNumber", playerMoney);
end


function BieYeDecoration_InBank_Resume(MBF)

	BieYeDecoration_InBank_Enable()

	BieYeDecoration_InBank1_Item2:SetActionItem(-1);
	BieYeDecoration_InBank1_Amount2:SetText("")
	--BieYeDecoration_InBank1_Amount1:SetProperty("Visible","False")
		
	if MBF == 0 then
		g_nCurSelectListIndex = 1
	end

end

function BieYeDecoration_InBank_HeCheng()

	--local itemcount = BieYeFurniture:GetFurCntInCangkuHC(g_nCurSelectJDId)
	--if itemcount <= 0 then 

	--	return 
	--end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "InCangkuOnDecoration" )
		Set_XSCRIPT_ScriptID( 891837 )
		Set_XSCRIPT_Parameter(0,g_nCurSelectJDIdXiYou);
		Set_XSCRIPT_Parameter(1,g_nCurSelectJDId);
		Set_XSCRIPT_Parameter(2,g_nFurnitureConfirm);		
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()	

	BieYeDecoration_InBank_OK:Disable()
	
	SetTimer("BieYeDecoration_InBank","BieYeDecoration_InBank_Enable()", 2000)		


end
function BieYeDecoration_InBank_Enable()
	KillTimer("BieYeDecoration_InBank_Enable()")
	BieYeDecoration_InBank_OK:Enable()
end
function BieYeDecoration_InBank_IconUpdate()


	if g_nCurSelectJDId > 0 then 
		DataPool:Lua_SetBieYeOperateActionItem(1,g_nCurSelectJDId);
		DataPool:Lua_UpdateBieYeOperateActionItem()
		local theAction3 = EnumAction(1, "bieye_operate");
		if theAction3:GetID() ~= 0 then	
			g_nCurSelectJDId = g_nCurSelectJDId
			BieYeDecoration_InBank1_Item1:SetActionItem(theAction3:GetID());
			local itemcount = BieYeFurniture:GetFurCntInCangkuHC(g_nCurSelectJDId)
			if itemcount == 0 then
				BieYeDecoration_InBank1_Amount1:SetText("#W#e0000010")				
			elseif itemcount < 2 then
				BieYeDecoration_InBank1_Amount1:SetText("#W#e000001"..itemcount)	
			else
				BieYeDecoration_InBank1_Amount1:SetText("#W#e000001"..itemcount)
			end
		end	



		if theAction3:GetID() ~= 0 then		
			local nCount = 0
			----¼ÓËø¡¢ÃÉºì
			for BtnIndex = 0,table.getn(g_FurnitureMBF) do

				local itemcount = PlayerPackage:CountAvailableItemByIDTable(g_FurnitureMBF[BtnIndex].ID)
				nCount = nCount + itemcount
			end	
			
			if nCount == 0 then
				BieYeDecoration_InBank1_Amount2:SetText("#W#e0000010")				
			elseif nCount < 2 then
				BieYeDecoration_InBank1_Amount2:SetText("#W#e000001"..nCount)	
			else
				BieYeDecoration_InBank1_Amount2:SetText("#W#e000001"..nCount)
			end

			DataPool:Lua_SetBieYeOperateActionItem(2,g_FurnitureMBF[1].ID);
			DataPool:Lua_UpdateBieYeOperateActionItem()
			local theAction1 = EnumAction(2, "bieye_operate");
			BieYeDecoration_InBank1_Item2:SetActionItem(theAction1:GetID());
		end
	end

		
end



function BieYeDecoration_InBank_OnChoice(index)

	BieYeDecoration_InBank_ListContent:CleanAllElement("BieYeDecoration_InBank")
	--BieYeDecoration_InBank_ListContent:SetVertScrollbarHide()
	g_nFurnitureLeftButton = {}
	g_nFurnitureTypeID = {}	
	BieYeDecoration_InBank_Resume(0)


	g_nTableIndex = index
	if g_nTableIndex == 0 then
			BieYeDecoration_InBank_Button01:SetCheck(1)
			BieYeDecoration_InBank_Button02:SetCheck(0)
	else 
			BieYeDecoration_InBank_Button01:SetCheck(0)
			BieYeDecoration_InBank_Button02:SetCheck(1)
	end
	
	if(IsWindowShow("BieYeFurniture")) then
		CloseWindow("BieYeFurniture",true)
	end
	if(IsWindowShow("BieYeWarehome")) then
		CloseWindow("BieYeWarehome",true)
	end
	
	BieYeDecoration_InBank_Title:SetText("#{JJHC_160620_131}")

	if g_nTableIndex == 1 then 
		BieYeDecoration_InBank_Explain:SetText("#{JJHC_160620_121}")
	else
		BieYeDecoration_InBank_Explain:SetText("#{JJHC_160620_121}")			
	end

	
	BieYeDecoration_InBank_LeftLoad()
	
	BieYeDecoration_InBank_UpdateMoneyDisp()
	
	BieYeDecoration_InBank_SetLeftButtonSelected(1)		--ÉèÖÃÑ¡ÖÐµÄÀàÐÍ¸ßÁÁ
	
	BieYeDecoration_InBank_ShowIcon(1)
	g_nSecType = 0
	

	
	this:Show()	
	
	if g_nFurnitureConfirm == 1 then
		BieYeDecoration_InBank2_Check:SetCheck(1)
	else
		BieYeDecoration_InBank2_Check:SetCheck(0)
	end
	BieYeDecoration_InBank_Fresh()
	BieYeDecoration_InBank_ButtownShow()

end
function BieYeDecoration_InBank_OnHiden()
	BieYeDecoration_InBank_Close()
	
end
function BieYeDecoration_InBank_ConfirmClick()
	
	local bConfirm = tonumber(NpcShop:GetFurnitureBankComfirmDirectly())
	if ( bConfirm == 1 ) then
		BieYeDecoration_InBank2_Check:SetCheck( 1 );
		NpcShop:SetFurnitureBankComfirmDirectly( 0 );
		g_nFurnitureConfirm = 1
	elseif ( bConfirm == 0 ) then
		BieYeDecoration_InBank2_Check:SetCheck( 0 );
		NpcShop:SetFurnitureBankComfirmDirectly( 1 );
		g_nFurnitureConfirm = 0
	end
	
end
function BieYeDecoration_InBank_FurnitureShow()

	if g_nCurSelectJDIdXiYou > 0 then 
		PushEvent("SHOWFURNITURE",g_nCurSelectJDIdXiYou,1)		
	else
		PushDebugMessage("#{JJHC_160620_195}")
	end
end
function BieYeDecoration_InBank_ButtownShow()

	if g_nCurSelectJDIdXiYou > 0 then
		BieYeDecoration_InBank1_Item_Frame_Button:Show()
	else
		BieYeDecoration_InBank1_Item_Frame_Button:Hide()
	end
end
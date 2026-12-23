local g_ItemMax = 0;
local g_ItemIdx = -1;

local CU_MONEY			= 1	-- ?

local objCared = -1;

local g_CameraHeight = 1;     --?????
local g_CameraDistance = 2;   --?????
local g_CameraPitch = 3;      --?????

-- c¥n làm mµt chút · t÷a kÜ thßþng thí m£c hi®u quä mµt mình thiªt trí camera v¸ trí

local g_MountXueYuID = 39;	--?????id
local g_MountMingYuID = 44;	--?????id
local g_MountHuanYuID = 62;	--?????id
local g_MountJuYuanID = 52;	--?????id
local g_MountDaFengID = 41; --?????id
local g_MountYunXiaoID = 80; --?????id

--HÕc, Kim Dñc HÕc, ThuÜ Liên HÕc
local g_MountWuDang = {5,14,55}
--Ðiêu, BÕch Ðiêu, Vø Änh Ðiêu
local g_MountTianShan = {3,12,53}
--Thanh Phøng, H°ng BÕch Phøng, Lßu Li Phøng
local g_MountEMei = {6,15,54}
-- T¥n Thüy Hoàng xe ngña  løc hþp dß
local g_MountQSHMC = 86
-- tßþng binh mã mã  nhiªp cänh
local g_MountBMYM = 85
--xích m¸ ¿ng, ám m¸ ¿ng, tØ m¸ ¿ng
local g_MountAFanDa = {73,74,75}

-- thùy vân cánh
local g_MountCYY = 91

-- môn khách dao
local g_MountQKY = 93

-- ngân hà di ðµng lß½ng
local g_MountYHFL = 97

-- tranh phách TrÕi t÷a kÜ
local g_MountZBSJY = 105
local g_MountZBSQY = 107
local g_MountZBSBS = 109

-- 2021. 03. 10  kinh ði¬n trang phøc m¯t nhuµm màu nh± tr°ng
local g_Shop_Fitting_CurDressID=0
-- nhuµm màu phong cách l¾n nh¤t s¯ lßþng, này trß¾c viªt chªt ði, kinh ði¬n nhi«u nhß v§y Niên không thay ð±i qua
local g_Shop_Fitting_DressNum = 9
--2021. 03. 10  kinh ði¬n trang phøc m¯t nhuµm màu nh± tr°ng  end
local g_Shop_Fitting_Frame_UnifiedPosition;

function Shop_Fitting_PreLoad()
	this:RegisterEvent("PLAYER_ENTERING_WORLD");
	this:RegisterEvent("OPEN_SHOP_FITTING");
	this:RegisterEvent("CLOSE_SHOP_FITTING");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("SEX_CHANGED");

	-- FakeObjectmô hình m£t biên bài xích nhau
	this:RegisterEvent("OPEN_EQUIP");										-- ??????
	this:RegisterEvent("OPEN_DRESS_PAINT_FITTING");			-- ???????
	this:RegisterEvent("OPEN_DRESS_ENCHASE_FITTING");		-- ???????
	
	this:RegisterEvent("YIGUI_OPEN",false);				-- ??
	
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	
end

function Shop_Fitting_OnLoad()
g_Shop_Fitting_Frame_UnifiedPosition= Shop_Fitting_Frame:GetProperty("UnifiedPosition");
end


function ShopFitting_OnHiden()
	SetDefaultMouse();
	RestoreShopFitting();
	this:Hide();
end

function Shop_Fitting_OnEvent(event)

	if ( event == "PLAYER_ENTERING_WORLD" ) then
		Shop_Fitting_Booth_Close();
	end

	-- FakeObjectmô hình m£t biên bài xích nhau
	if ( event == "OPEN_EQUIP" ) or												-- ??????
		 ( event == "OPEN_DRESS_PAINT_FITTING" ) or					-- ???????
		 ( event == "OPEN_DRESS_ENCHASE_FITTING" ) or	-- ???????
		 ( event == "YIGUI_OPEN") then			
		if (this:IsVisible()) then
			RestoreShopFitting();
			this:Hide();
		end
	end

	if(event == "OPEN_SHOP_FITTING") then
		this:Show();
		
		objCared = NpcShop:GetNpcId();
		this:CareObject(objCared, 1, "Shop_Fitting");
	
		Shop_Fitting_FakeObject:SetFakeObject("");	
		Shop_Fitting_FakeObject:SetFakeObject("EquipChange_Player");
		
		local nMountID = GetMountID();
		if g_MountXueYuID == nMountID or g_MountMingYuID == nMountID or g_MountHuanYuID == nMountID or g_MountJuYuanID == nMountID then   --????????????????????
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,12);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountWuDang[1] or nMountID == g_MountWuDang[2]  then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,12);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountWuDang[3] or nMountID == g_MountTianShan[3] then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,12);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,3);
		elseif nMountID == g_MountTianShan[1] or nMountID == g_MountTianShan[2] then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,12);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountEMei[1] or nMountID == g_MountEMei[2] or nMountID == g_MountEMei[3] then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,12);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,3);
		elseif nMountID == g_MountDaFengID then     --????
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,23);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,4);
		elseif nMountID == g_MountYunXiaoID then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,23);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountAFanDa[1] or nMountID == g_MountAFanDa[2] or nMountID == g_MountAFanDa[3] then
			--xích m¸ ¿ng, ám m¸ ¿ng, tØ m¸ ¿ng
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,15);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,3);
		elseif nMountID == g_MountQSHMC then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,23);
		elseif nMountID == g_MountBMYM then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,18);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountCYY then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,18);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountQKY then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,14);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == 95 then	--???
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,18);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,3);
		elseif nMountID == 96 then	--????
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,22);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountYHFL then	--????
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,21);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == 102 then	--???
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,22);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == 99 then	--?1
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,22);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == 100 then	--?2
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,22);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == 101 then	--?3
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,22);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == 103 then	--????
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,22);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountZBSJY then	-- ???
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,23);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,5);
		elseif nMountID == g_MountZBSQY then	-- ???
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,23);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,4);
		elseif nMountID == g_MountZBSBS then	-- ???
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,23);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,3);
		elseif nMountID > 0 then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,12);	
		end
		-- näy sinh cái m¾i có th¬ t°n tÕi trang phøc m¯t hình thÑc
		Shop_Fitting_UpdateDressStyle(arg0)
	end
		
	if(event == "CLOSE_SHOP_FITTING") then
		RestoreShopFitting();
		this:Hide();
	end
		
	if (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		
		--nªu cùng thß½ng nhân khoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			--hüy bö quan tâm
			RestoreShopFitting();
			this:CareObject(objCared, 0, "Shop_Fitting");
			this:Hide();			
		end
	end

	if event == "SEX_CHANGED" and  this:IsVisible() then
		Shop_Fitting_FakeObject : Hide();
		Shop_Fitting_FakeObject : Show();
		Shop_Fitting_FakeObject:SetFakeObject("EquipChange_Player");

		local nMountID = GetMountID();
		if g_MountXueYuID == nMountID or g_MountMingYuID == nMountID or g_MountHuanYuID == nMountID or g_MountJuYuanID == nMountID then   --????????????????????
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,12);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountWuDang[1] or nMountID == g_MountWuDang[2]  then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,12);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountWuDang[3] or nMountID == g_MountTianShan[3] then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,12);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,3);
		elseif nMountID == g_MountTianShan[1] or nMountID == g_MountTianShan[2] then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,12);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountEMei[1] or nMountID == g_MountEMei[2] or nMountID == g_MountEMei[3] then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,12);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,3);
		elseif nMountID == g_MountDaFengID then     --????
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,23);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,4);
		elseif nMountID == g_MountYunXiaoID then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,23);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountAFanDa[1] or nMountID == g_MountAFanDa[2] or nMountID == g_MountAFanDa[3] then
			--xích m¸ ¿ng, ám m¸ ¿ng, tØ m¸ ¿ng
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,15);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,3);
		elseif nMountID == g_MountQSHMC then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,23);
		elseif nMountID == g_MountBMYM then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,18);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountCYY then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,18);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,2);
		elseif nMountID == g_MountZBSJY then	-- ???
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,23);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,5);
		elseif nMountID == g_MountZBSQY then	-- ???
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,23);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,4);
		elseif nMountID == g_MountZBSBS then	-- ???
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,23);
			FakeObj_SetCamera( "EquipChange_Player", g_CameraHeight,3);
		elseif nMountID > 0 then
			FakeObj_SetCamera( "EquipChange_Player", g_CameraDistance,12);	
		end

	end
	
	if (event == "ADJEST_UI_POS" ) then
		Shop_Fitting_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Shop_Fitting_Frame_On_ResetPos()
	end
		

end

function Shop_Fitting_Booth_Close()
	-- giá tr¸ trùng trí
	g_Shop_Fitting_CurDressID = 0
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "Shop_Fitting");
	RestoreShopFitting();
	CloseShopFitting();
	this:Hide();
end


function Shop_Fitting_Accept_Clicked()

	this:Hide();
end

function Shop_Fitting_TextChanged()

	
end


----------------------------------------------------------------------------------
--
-- xoay tròn nhân v§t hình cái ð¥u mô hình (hß¾ng tä)
--
function Shop_Fitting_TurnLeft(start)
	local mouse_button = CEArg:GetValue("MouseButton");
	if(mouse_button == "LeftButton") then
		--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n b¡t ð¥u
		if(start == 1) then
			Shop_Fitting_FakeObject:RotateBegin(-0.3);
		--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n kªt thúc
		else
			Shop_Fitting_FakeObject:RotateEnd();
		end
	end
end

----------------------------------------------------------------------------------
--
--xoay tròn nhân v§t hình cái ð¥u mô hình (hß¾ng hæu)
--
function Shop_Fitting_TurnRight(start)
	local mouse_button = CEArg:GetValue("MouseButton");
	if(mouse_button == "LeftButton") then
		--hß¾ng hæu xoay tròn b¡t ð¥u
		if(start == 1) then
			Shop_Fitting_FakeObject:RotateBegin(0.3);
		--hß¾ng hæu xoay tròn kªt thúc
		else
			Shop_Fitting_FakeObject:RotateEnd();
		end
	end
end

function Shop_Fitting_Frame_On_ResetPos()
  Shop_Fitting_Frame:SetProperty("UnifiedPosition", g_Shop_Fitting_Frame_UnifiedPosition);
end

-----------------------------------------------------------------------------
--2021. 03. 10  kinh ði¬n trang phøc m¯t nhuµm màu nh± tr°ng
function Shop_Fitting_UpdateComboList(itemindex)
	if itemindex <= 0 then
		Shop_Fitting_DressReset()
		return
	end
	-- l£p lÕi, trñc tiªp phän h°i
	--if g_Shop_Fitting_CurDressID == itemindex then
	--	-- gi¯ng nhau tiªn vào cûng mu¯n m¾i b¡t ð¥u hoá s¡p xªp tñ phong cách
	--	if DressReplaceColor:DressIsCanColour(itemindex) == 1 then
	--		DressReplaceColor :StoreDressByIndex(itemindex)
	--	end
	--	return
	--end

	g_Shop_Fitting_CurDressID=0

	Shop_Fitting_ALLChoice:ResetList()
	Shop_Fitting_ALLChoice:Show()
	Shop_Fitting_DressPrint:Show()

	if itemindex <= 0 then
		return
	end

	g_Shop_Fitting_CurDressID = itemindex

	if DressReplaceColor:DressIsCanColour(itemindex) == 1 then
		DressReplaceColor :StoreDressByIndex(itemindex)

		Shop_Fitting_ALLChoice:Enable()
		Shop_Fitting_ALLChoice:SetProperty("Visible", "True")
		Shop_Fitting_ALLChoice:AddTextItem("#{SZRSYH_210315_01}",1)
		--Shop_Fitting_ALLChoice_Pic:Hide()
		local cnt = g_Shop_Fitting_DressNum - 1
		for i=1 , cnt do
			local nVisual,ndesc,nRate = DressReplaceColor:GetDressDesc(i-1)
			if nVisual <= 0 then
				continue
			end

			local DressNames =""

			if nRate == 23000 then
				DressNames = ScriptGlobal_Format("#{SZRSYH_120912_07}", ndesc)
			elseif nRate == 14000 then
				DressNames = ScriptGlobal_Format("#{SZRSYH_120912_08}", ndesc)
			elseif nRate == 1000 then
				DressNames = ScriptGlobal_Format("#{SZRSYH_120912_09}", ndesc)
			elseif nRate == -1 then
				DressNames = ndesc
			end

			Shop_Fitting_ALLChoice:AddTextItem(DressNames,i+1)
		end
		Shop_Fitting_DressPrint:SetText("#{MZXB_200609_100}")
	else
		Shop_Fitting_ALLChoice:Disable()
		Shop_Fitting_ALLChoice:AddTextItem("#{MZXB_200609_101}",0)
		--Shop_Fitting_ALLChoice_Pic:Show()
		Shop_Fitting_DressPrint:SetText("#{MZXB_200609_100}")
	end
	Shop_Fitting_ALLChoice:SetCurrentSelect(0)
	Shop_Fitting_FakeObject:SetFakeObject("EquipChange_Player")
	Shop_Fitting_ComboList_Changed()
end

function Shop_Fitting_ComboList_Changed()

	if g_Shop_Fitting_CurDressID == 0 then
		return
	end

	local _, Index = Shop_Fitting_ALLChoice:GetCurrentSelect()

	if Index > g_Shop_Fitting_DressNum or Index < 1 then
		return
	end

	if Index == 1 then --????
		Index = g_Shop_Fitting_DressNum
	else
		Index = Index -1
	end

	local nVisual,ndesc,nRate = DressReplaceColor:GetDressDesc(Index-1)
	if nVisual <= 0 then
		return
	end

	--DressReplaceColor : FittingOnDressByYuanBaoShop(g_Shop_Fitting_CurDressID,nVisual)
	DressReplaceColor:ShopFittingOnDress(g_Shop_Fitting_CurDressID,nVisual)
end

function Shop_Fitting_UpdateDressStyle(param)
	if param == nil then
		Shop_Fitting_DressReset()
	else
		Shop_Fitting_UpdateComboList(tonumber(param))
	end
end

function Shop_Fitting_DressReset()
	g_Shop_Fitting_CurDressID = 0
	Shop_Fitting_DressPrint:Hide()
	-- hÕ lÕp khuông mûi tên
	--Shop_Fitting_ALLChoice_Pic:Hide()
	-- hÕ lÕp khuông
	Shop_Fitting_ALLChoice:Hide()
end
-----------------------------------------------------------------------------
--2021. 03. 10  kinh ði¬n trang phøc m¯t nhuµm màu nh± tr°ng  end
----------------------------------------------------------------------------
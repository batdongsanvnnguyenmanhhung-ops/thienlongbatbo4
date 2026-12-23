--*********************************************
--trân thú sáo trang thång c¤p m£t biên
--*********************************************

local PetEquipSuitUpName = "PetEquipSuitUp"
local g_PetEquipItemPos  = -1
local g_PetEquipItemID	 = -1
local g_PetEquipProductID= -1
local g_ObjCareID		 = -1
local g_ProductNeedMoney = 0
local g_PetEquipUiIndex	 = 19831204
local MAX_OBJ_DISTANCE 	 = 3.0;
local g_PetEquipFunCtrl  = -1	--????


local g_PetEquipSuitUp_Frame_UnifiedPosition;

--**********************************************
--sñ ki®n ðång kí
--**********************************************
function PetEquipSuitUp_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UNIT_MONEY")
	this:RegisterEvent("MONEYJZ_CHANGE")
	this:RegisterEvent("RESUME_ENCHASE_GEM")
	this:RegisterEvent("OBJECT_CARED_EVENT")
	this:RegisterEvent("UPDATE_PETEQUIP_UP") --?????????
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")
	this:RegisterEvent("NEW_DEBUGMESSAGE")
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end


--**********************************************
--
--**********************************************
function PetEquipSuitUp_OnLoad()
	g_PetEquipSuitUp_Frame_UnifiedPosition=PetEquipSuitUp_Frame:GetProperty("UnifiedPosition");
end


--**********************************************
--sñ ki®n hß·ng Ñng
--**********************************************
function PetEquipSuitUp_OnEvent( event )
	if (event == "UI_COMMAND") then
		PetEquipSuitUp_UiCommand(arg0)
	elseif (event == "UNIT_MONEY") then
		PetEquipSuitUp_UnitMoney()
	elseif (event == "MONEYJZ_CHANGE") then
		PetEquipSuitUp_JZMChange()
	elseif (event == "RESUME_ENCHASE_GEM") then
		PetEquipSuitUp_Resume_Equip(1)
	elseif (event == "OBJECT_CARED_EVENT") then
		PetEquipSuitUp_CareEvent(arg0,arg1,arg2)
	elseif (event == "UPDATE_PETEQUIP_UP") then
		PetEquipSuitUp_Update(arg0)
	elseif (event == "PACKAGE_ITEM_CHANGED") then
		PetEquipSuitUp_PackageItemChange(arg0)
		
	elseif (event == "ADJEST_UI_POS" ) then
		PetEquipSuitUp_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		PetEquipSuitUp_Frame_On_ResetPos()
	end
end


--**********************************************
--xác ð¸nh cái nút
--**********************************************
function PetEquipSuitUp_Buttons_Clicked()
	--hay không cû süng v§t trang b¸ bình thß¶ng ð¬ vào
	if (g_PetEquipItemPos == -1 or g_PetEquipProductID == -1) then
		return
	end

	--ð¬ vào cû trang b¸ Tabletrung ID
	if (g_PetEquipItemID == -1) then
		return
	end

	--phán ðoán v§t ph¦m hay không thêm khóa cùng cûng ðü · phøc vø khí ðoan phán ðoán

	--phán ðoán ti«n tài có phäi hay không ðü
	local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	if (selfMoney < g_ProductNeedMoney) then
		PushDebugMessage( "Không ðü ti«n, không th¬ tiªn hành thång c¤p Trang B¸ Trân Thú!" )
		return
	end

	--gæi ði c¤p thång c¤p m®nh l®nh c¤p phøc vø khí
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnPetEquipSuitUp")
		Set_XSCRIPT_ScriptID(800109)
		Set_XSCRIPT_Parameter(0,g_PetEquipItemPos)
		Set_XSCRIPT_Parameter(1,g_ObjCareID)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
	PetEquipSuitUp_Clear()
end


--*************************************************
--trùng trí m£t biên
--*************************************************
function PetEquipSuitUp_Clear()
	if (g_PetEquipItemPos ~= -1) then
		LifeAbility : Lock_Packet_Item(g_PetEquipItemPos,0);
	end

	PetEquipSuitUp_Accept:Disable()
	PetEquipSuitUp_GemItem:SetActionItem(-1)
	PetEquipSuitUp_ProductItem:SetActionItem(-1)
	PetEquipSuitUp_ProductItem:Hide();
	PetEquipSuitUp_Explain2_Info:SetText("#{ZSZBSJ_XML_05}")
	PetEquipSuitUp_Explain4:SetText("#{ZSZBSJ_XML_03}")
	PetEquipSuitUp_Demand_Jiaozi:SetProperty("MoneyNumber", "")
	PetEquipSuitUp_Explain3_Text2:SetText("")
	g_PetEquipItemPos  = -1
	g_PetEquipItemID   = -1
	g_PetEquipProductID= -1
	g_ProductNeedMoney = 0
end

--*************************************************
--xØ lý UI_COMMANDån kh¾p
--*************************************************
function PetEquipSuitUp_UiCommand(arg0)

	--ki¬m tra hay không g÷i nên m£t biên
	local nUiIdx = tonumber(arg0)
	if (nUiIdx ~= g_PetEquipUiIndex) then
		return
	end

	--quan tâm trß¾c m£t ð¯i thoÕi NPC
	local targetId = Get_XParam_INT(0)
	g_ObjCareID = DataPool:GetNPCIDByServerID(targetId);
	if (g_ObjCareID == -1) then
		PushDebugMessage("Dæ li®u máy chü có v¤n ð«");
		return
	end

	--thu hoÕch là cái kia chi nhánh công nång kh¯ng chª phù
	--1  Vi trân thú trang b¸ thång tinh công nång
	g_PetEquipFunCtrl = Get_XParam_INT(1)

	PetEquipSuitUp_BeginCareObject()
	PetEquipSuitUp_Clear()
	this:Show();
end

--*************************************************
--xØ lý UNIT_MONEYån kh¾p
--*************************************************
function PetEquipSuitUp_UnitMoney()
	PetEquipSuitUp_Currently_Money:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
end

--*************************************************
--xØ lý MONEYJZ_CHANGEån kh¾p
--*************************************************
function PetEquipSuitUp_JZMChange()
	PetEquipSuitUp_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
end

--*************************************************
--xØ lý RESUME_ENCHASE_GEMån kh¾p
--*************************************************
function PetEquipSuitUp_Resume_Equip(Index)
	if (Index ~= 1) then
		return
	end

	LifeAbility:Lock_Packet_Item(g_PetEquipItemPos, 0)
	PetEquipSuitUp_GemItem:SetActionItem(-1)
	g_PetEquipItemPos=-1
	PetEquipSuitUp_Clear()
	PetEquipSuitUp_ProductItem:SetActionItem(-1)
	g_PetEquipProductID=-1
	PetEquipSuitUp_Demand_Jiaozi:SetProperty("MoneyNumber", "")
	PetEquipSuitUp_Accept:Disable()
end

--*************************************************
--xØ lý OBJECT_CARED_EVENTån kh¾p
--*************************************************
function PetEquipSuitUp_CareEvent(arg0,arg1,arg2)
	local ObjCaredID = tonumber(arg0)
	if( ObjCaredID ~= g_ObjCareID) then
		return
	end

	local ObjDistance = tonumber(arg2)
	if( (arg1 == "distance" and ObjDistance>MAX_OBJ_DISTANCE) or arg1=="destroy") then
		PetEquipSuitUp_Close()
	end
end

--*************************************************
--xØ lý UPDATE_PETEQUIP_UPån kh¾p  m£t biên ð±i m¾i
--*************************************************
function PetEquipSuitUp_Update( pos_packet )
	if (pos_packet == nil) then
		return
	end

	local BagPos = tonumber(pos_packet)

	--deleted by guochenshu for TT:66411
	--hay không thêm khóa. . . .
	--if (PlayerPackage:IsLock(BagPos) == 1) then
	--	PushDebugMessage("#{Item_Locked}")
	--	return
	--end

	local ItemID = PlayerPackage:GetItemTableIndex(BagPos)
	--thông qua bi¬u thu hoÕch sinh thành v§t ph¦m ID, c¥n ti«n tài s¯ lßþng, thång c¤p tÖ l®, tài li®u chüng loÕi
	local nProductID,nPercent,nNeedMoney,nMaterialKind, strImpact= PetEquipSuitUp:GetPetEquipUpProductInfo(ItemID, 0) --debug

	if (-1 == nProductID) then
		PushDebugMessage("#{ZSZBSJ_090706_03}")
		return
	end

	--ð±i m¾i nhu c¥u v§t ph¦m cách Action. . . .
	local theAction = EnumAction(BagPos, "packageitem");
	if (theAction:GetID() == 0) then
		return
	end

	if (g_PetEquipItemPos ~= -1) then
		LifeAbility:Lock_Packet_Item(g_PetEquipItemPos, 0)
	end
	LifeAbility:Lock_Packet_Item(BagPos, 1)
	PetEquipSuitUp_GemItem:SetActionItem(theAction:GetID())

	g_PetEquipItemPos=BagPos
	--ð±i m¾i sinh thành v§t ph¦m Action
	g_PetEquipItemID	= ItemID
	g_PetEquipProductID = nProductID
	g_ProductNeedMoney  = nNeedMoney

	PetEquipSuitUp_Explain4:SetText("#{ZSZBSJ_XML_04}")
	local ProductAction = PetEquipSuitUp:UpdateProductAction(nProductID,BagPos) --debug
	if (ProductAction and ProductAction:GetID() ~= 0) then
		PetEquipSuitUp_ProductItem:SetActionItem(ProductAction:GetID());
		PetEquipSuitUp_ProductItem:Show()
	else
		PetEquipSuitUp_ProductItem:SetActionItem(-1);
	end

	--ð±i m¾i c¥n ti«n tài s¯ lßþng
	PetEquipSuitUp_Demand_Jiaozi:SetProperty("MoneyNumber", tostring(g_ProductNeedMoney))
	PetEquipSuitUp_Explain3_Text2:SetText("#G"..tostring(nPercent).."%")

	--cån cÑ Tabletrung IDthu hoÕch s· c¥n tài li®u
	local nMaterial = {
					  [1] = {id=0,num=0,name="",},
					  [2] = {id=0,num=0,name="",},
					  [3] = {id=0,num=0,name="",},
					  }
	local szTipInfo = "#{ZSZBSJ_XML_06}"
	if (nMaterialKind > 0) then
		for i=1,nMaterialKind do
			nMaterial[i].id,nMaterial[i].num,nMaterial[i].name = PetEquipSuitUp:GetPetEquipUpMaterial(g_PetEquipItemID, 0, i) --debug
			if (-1 ~= nMaterial[i].id) then
				szTipInfo = szTipInfo..nMaterial[i].name.."#G"..nMaterial[i].num.." Cái;"
			end
		end

		if (strImpact ~= nil) then
			szTipInfo = szTipInfo.."\n"..strImpact
		end

		PetEquipSuitUp_Explain2_Info:SetText(szTipInfo)
	end

	PetEquipSuitUp_Accept:Enable()
end


--*************************************************
--xØ lý PACKAGE_ITEM_CHANGEDån kh¾p
--*************************************************
function PetEquipSuitUp_PackageItemChange(arg0)
	if (this:IsVisible() == 0) then
		return
	end

	local NumArg0 = tonumber(arg0)
	if (arg0~= nil and -1 == NumArg0) then
		return
	end


	if (g_PetEquipItemPos == NumArg0) then
		PetEquipSuitUp_Resume_Equip(1)
	end
end

--*************************************************
--b¡t ð¥u quan tâm NPC, chính là xác nh§n ngß¶i ch½i trß¾c m£t thao tác NPC, nªu Li NPC
--quá xa s¨ ðóng cØa cØa s± · b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên
--có phäi hay không ðã có'quan tâm'NPC, nªu có trong l¶i nói, trß¾c hüy bö ðã
--có'quan tâm'
--*************************************************
function PetEquipSuitUp_BeginCareObject()
	this:CareObject(g_ObjCareID, 1, "PetEquipSuitUp");
end


--*************************************************
--ðình chï v¾i m² NPCquan tâm
--*************************************************
function PetEquipSuitUp_StopCareObject()
	this:CareObject(g_ObjCareID, 0, "PetEquipSuitUp");
end

--*************************************************
--ðóng cØa m£t biên
--*************************************************
function PetEquipSuitUp_Close()
	this:Hide()
	PetEquipSuitUp_StopCareObject()
	PetEquipSuitUp_Clear()
end


function PetEquipSuitUp_OnHide()
	PetEquipSuitUp_Close()
end

function PetEquipSuitUp_Frame_On_ResetPos()
  PetEquipSuitUp_Frame:SetProperty("UnifiedPosition", g_PetEquipSuitUp_Frame_UnifiedPosition);
end
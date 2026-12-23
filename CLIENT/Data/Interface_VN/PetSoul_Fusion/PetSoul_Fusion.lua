--h°n thú ngßng h°n  PetSoul_Fusion

local g_PetSoul_Fusion_UnifiedPosition;

local MAX_OBJ_DISTANCE = 3.0

local g_PetSoul_Fusion_NpcId = -1;

local g_PetSoul_Fusion_ItemBagIndex1 = -1
local g_PetSoul_Fusion_ItemBagIndex2 = -1

local g_PetSoul_Fusion_ItemID1 = -1
local g_PetSoul_Fusion_ItemID2 = -1

local g_PetSoul_Fusion_QNumber = {
	[0] = "20",
	[1] = "30",
	[2] = "40",
	[3] = "40",
}

local g_PetSoul_Fusion_CommonPiece ={
	38002741,
	38002742,
}

local g_PetSoul_Fusion_TargetId = -1

local g_PetSoul_Fusion_ConfirmBind = 0;

function PetSoul_Fusion_PreLoad()

	this:RegisterEvent("UI_COMMAND");

	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

    this:RegisterEvent("OBJECT_CARED_EVENT");           --?????????????????NPC???????
    

	this:RegisterEvent("PETSOUL_FUSION_PUTIN_ITEM"); --????
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")			--???????
	this:RegisterEvent("RESUME_ENCHASE_GEM"); --?????

end

function PetSoul_Fusion_OnLoad()

	g_PetSoul_Fusion_ConfirmBind = 0;

	g_PetSoul_Fusion_UnifiedPosition=PetSoul_Fusion_Frame:GetProperty("UnifiedPosition")
	
end

function PetSoul_Fusion_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 80012704 ) then
		local bIsShow = Get_XParam_INT(0);
		if bIsShow == 1 then
			g_PetSoul_Fusion_ConfirmBind = 0;
			this:Show()
            OpenWindow("Packet")
        end

        if this:IsVisible() then
			g_PetSoul_Fusion_TargetId = Get_XParam_INT( 1 )
            PetSoul_Fusion_BeginCareObject( g_PetSoul_Fusion_TargetId )
            PetSoul_Fusion_FrameInit()
		end

		return
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 80012724 ) then
		g_PetSoul_Fusion_ConfirmBind = 1;
		return
	--ð¬ vào v§t ph¦m
	elseif event == "PETSOUL_FUSION_PUTIN_ITEM" and this:IsVisible() then
		if arg0 ~= nil then
			PetSoul_Fusion_ItemUpdate(tonumber(arg0),tonumber(arg1))
			
		end

		return
	elseif( event == "RESUME_ENCHASE_GEM" and this:IsVisible() ) then
		if(arg0~=nil and tonumber(arg0) == 27) then---xml?????W27
			PetSoul_Fusion_Resume_Equip()
		end
		if(arg0~=nil and tonumber(arg0) == 28) then---xml?????W28
			PetSoul_Fusion_Resume_Equip2()
		end

		return
	elseif event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() then
		if not arg0 or tonumber(arg0) == -1 then
			return
		end
		
		local ClearItem1 = 0
		local ClearItem2 = 0
		
		if(tonumber(arg0) == g_PetSoul_Fusion_ItemBagIndex1)  and g_PetSoul_Fusion_ItemBagIndex1 ~= -1 then
			local nItemIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex1)
			if(nItemIndex == nil or nItemIndex ~= g_PetSoul_Fusion_ItemID1)then
				ClearItem1 = 1;
			end
		end

		if(tonumber(arg0) == g_PetSoul_Fusion_ItemBagIndex2)  and g_PetSoul_Fusion_ItemBagIndex2 ~= -1 then
			local nItemIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex2)
			if(nItemIndex == nil or nItemIndex ~= g_PetSoul_Fusion_ItemID2)then
				
				ClearItem2 = 1;  
			end
		end
		PetSoul_Fusion_ItemClear(ClearItem1,ClearItem2)

		return
    elseif event == "OBJECT_CARED_EVENT" and this : IsVisible() then
		if(tonumber(arg0) ~= g_PetSoul_Fusion_NpcId) then
			return;
		end
		
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if arg1 == "distance" and tonumber( arg2 ) > MAX_OBJ_DISTANCE or arg1 == "destroy" then
			PetSoul_Fusion_Close()
		end

        return
    elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED"then
		PetSoul_Fusion_On_ResetPos()
		return
	end
end

--ngßng h°n cái nút  ¤n hÕ thuyên chuy¬n
function PetSoul_Fusion_Buttons_Clicked()

	--nh¸ c¤p m§t mã  ði®n thoÕi m§t bäo ki¬m tra
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		PushDebugMessage("#{SHXT_20211230_67}")
		return
	end
	
	--trß¾c m£t h°n ng÷c ðßa vào khuông trung hay không ðã ð¬ vào h°n ng÷c
	if g_PetSoul_Fusion_ItemBagIndex1 < 0 and g_PetSoul_Fusion_ItemBagIndex2 < 0 then
		PushDebugMessage("#{SHXT_20211230_112}")
		return
	end
	
	if(g_PetSoul_Fusion_ItemBagIndex1 >= 0 and g_PetSoul_Fusion_ItemBagIndex2 >= 0 )then
		--phán ðoán trß¾c m£t h°n ng÷c hay không là cùng mµt thú h°n mänh nhö
		if PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex1) ~= PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex2) then
			PushDebugMessage("#{SHXT_20211230_167}")
			return
		end
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID( 800128 )
		Set_XSCRIPT_Function_Name( "OnPetSoulFusion" )
		Set_XSCRIPT_Parameter(0, g_PetSoul_Fusion_TargetId)
		Set_XSCRIPT_Parameter(1, g_PetSoul_Fusion_ItemBagIndex1)
		Set_XSCRIPT_Parameter(2, g_PetSoul_Fusion_ItemBagIndex2)
		Set_XSCRIPT_Parameter(3, g_PetSoul_Fusion_ConfirmBind)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

--m£t biên v§t ph¦m lan  thØ tiêu hæu ki®n thuyên chuy¬n
function PetSoul_Fusion_Resume_Equip()
	PetSoul_Fusion_ItemUpdate(-1,1)
end
function PetSoul_Fusion_Resume_Equip2()
	PetSoul_Fusion_ItemUpdate(-1,2)
end

function PetSoul_Fusion_ItemClear(nClear1,nClear2)
	if(nClear1 == 1)then
		if g_PetSoul_Fusion_ItemBagIndex1 ~= -1 then
			PetSoul_Fusion_Object:SetActionItem(-1)
			LifeAbility : Lock_Packet_Item(g_PetSoul_Fusion_ItemBagIndex1,0);
			g_PetSoul_Fusion_ItemBagIndex1 = -1;
			g_PetSoul_Fusion_ItemID1 = -1
		end
	end
	if(nClear2 == 1)then
		if g_PetSoul_Fusion_ItemBagIndex2 ~= -1 then
			PetSoul_Fusion_Object2:SetActionItem(-1)
			LifeAbility : Lock_Packet_Item(g_PetSoul_Fusion_ItemBagIndex2,0);
			g_PetSoul_Fusion_ItemBagIndex2 = -1;
			g_PetSoul_Fusion_ItemID2 = -1
		end
	end

	--bi¬u hi®n thú h°n
	local nItem1Bind , nItem2Bind= 0;
	local nItemIndex = 0;
	local nPsIndex, nPsQual =0;

	if(g_PetSoul_Fusion_ItemBagIndex1 ~= -1)then
		if GetItemBindStatus(g_PetSoul_Fusion_ItemBagIndex1) == 1 then
			nItem1Bind = 1
		end
		nItemIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex1);
		nPsIndex, nPsQual = Pet:LuaFnGetPetSoulPieceInfo( nItemIndex );
	end

	if(g_PetSoul_Fusion_ItemBagIndex2 ~= -1)then
		if GetItemBindStatus(g_PetSoul_Fusion_ItemBagIndex2) == 1 then
			nItem2Bind = 1
		end
		nItemIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex2);
		nPsIndex, nPsQual = Pet:LuaFnGetPetSoulPieceInfo( nItemIndex );
	end

	local nBind = 0;
	if(nItem1Bind == 1) or (nItem2Bind == 1)then
		nBind = 1;
	end

	if(g_PetSoul_Fusion_ItemBagIndex1 ~= -1 or g_PetSoul_Fusion_ItemBagIndex2 ~= -1)then
		if(nPsIndex ~= nil)then
			DataPool:ClearActionItemForShow()
			if(nBind == 0)then
				local theAction2 = DataPool:CreateActionItemForShow(nPsIndex, 1)
				PetSoul_Fusion_Object3:SetActionItem(theAction2:GetID())
			else
				local theAction2 = DataPool:CreateBindActionItemForShow(nPsIndex, 1)
				PetSoul_Fusion_Object3:SetActionItem(theAction2:GetID())
			end
		end
	end

	--bi¬u hi®n c¥n thú h°n mänh nhö s±
	if g_PetSoul_Fusion_ItemBagIndex1 ~= -1   then
		local nItemIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex1);
		local nPsIndex, nPsQual = Pet:LuaFnGetPetSoulPieceInfo( nItemIndex );
		if(nPsIndex ~= nil and nPsIndex > 0)then
			local text = ScriptGlobal_Format("#{SHXT_20211230_202}", DataPool:LuaFnGetItemNameByTableIndex(nPsIndex),PlayerPackage:GetItemName( nItemIndex ),g_PetSoul_Fusion_QNumber[nPsQual])
			PetSoul_Fusion_Info4:SetText(text)
		end
	end
	if g_PetSoul_Fusion_ItemBagIndex2 ~= -1   then
		local nItemIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex2);
		local nPsIndex, nPsQual = Pet:LuaFnGetPetSoulPieceInfo( nItemIndex );
		if(nPsIndex ~= nil and nPsIndex > 0)then
			local text = ScriptGlobal_Format("#{SHXT_20211230_202}", DataPool:LuaFnGetItemNameByTableIndex(nPsIndex),PlayerPackage:GetItemName( nItemIndex ),g_PetSoul_Fusion_QNumber[nPsQual])
			PetSoul_Fusion_Info4:SetText(text)
		end
	end

	--näy sinh cái m¾i xác nh§n cái nút
	if g_PetSoul_Fusion_ItemBagIndex1 ~= -1 or g_PetSoul_Fusion_ItemBagIndex2 ~= -1 then
		PetSoul_Fusion_OK:Enable()
	else
		PetSoul_Fusion_Info4:SetText("#{SHXT_20211230_201}")
		PetSoul_Fusion_OK:Disable()
		PetSoul_Fusion_Object3:SetActionItem(-1)
	end
end

function PetSoul_Fusion_ItemPut(bagPos,nItemIndex,theAction)
	if(nItemIndex == 1)then
		--nªu trß¾c m£t ô vuông ðã có v§t ph¦m, t¡c rõ ràng mµt chút mông h°ng
		if g_PetSoul_Fusion_ItemBagIndex1 ~= -1 then
			LifeAbility : Lock_Packet_Item(g_PetSoul_Fusion_ItemBagIndex1,0);
			g_PetSoul_Fusion_ItemBagIndex1 = -1;
		end 
		g_PetSoul_Fusion_ItemBagIndex1 = bagPos;
		PetSoul_Fusion_Object:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(bagPos,1);
		g_PetSoul_Fusion_ItemID1 = PlayerPackage:GetItemTableIndex(bagPos)
	elseif(nItemIndex == 2)then
		--nªu trß¾c m£t ô vuông ðã có v§t ph¦m, t¡c rõ ràng mµt chút mông h°ng
		if g_PetSoul_Fusion_ItemBagIndex2 ~= -1 then
			LifeAbility : Lock_Packet_Item(g_PetSoul_Fusion_ItemBagIndex2,0);
			g_PetSoul_Fusion_ItemBagIndex2 = -1;
		end 
		g_PetSoul_Fusion_ItemBagIndex2 = bagPos;
		PetSoul_Fusion_Object2:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(bagPos,1);
		g_PetSoul_Fusion_ItemID2 = PlayerPackage:GetItemTableIndex(bagPos)
	end
end

function PetSoul_Fusion_IsCommonPiece(nItemTableIndex)
	local nCount=table.getn(g_PetSoul_Fusion_CommonPiece)
	for i=1,nCount do
		if nItemTableIndex == g_PetSoul_Fusion_CommonPiece[i] then
			return 1
		end
	end
	return 0
end

--bagPosVi theo tay nãi ð¬ vào m£t biên v§t ph¦m · tay nãi v¸ trí
--interfaceIndexVi ð¬ vào m£t biên khuông ðánh d¤u   3 tö vë hæu ki®n ði¬m ðánh ð¬ vào chÆng phân bi®t ðßþc tä hæu
function PetSoul_Fusion_ItemUpdate(bagPos,interfaceIndex)

	--bagPosVi -1, tö vë phäi m¾i b¡t ð¥u hoá m£t biên   ðóng cØa m£t biên  hæu ki®n l¤y ra v§t ph¦m ði®u hát th¸nh hành dùng
	if bagPos == -1 then
		--mông h°ng v§t ph¦m giäi khóa
		if interfaceIndex == 1 then
			PetSoul_Fusion_ItemClear(1,0)
		elseif interfaceIndex == 2 then
			PetSoul_Fusion_ItemClear(0,1)
		elseif interfaceIndex == 3 then
			PetSoul_Fusion_ItemClear(1,1)
		end
		return
	end

	--bagPosVi bình thß¶ng v§t ph¦m BagIndex, tö vë ð¬ vào v§t ph¦m
	local theAction = EnumAction( bagPos, "packageitem");
	if theAction:GetID() ~= 0 then

		--phán ðoán có phäi hay không h°n ng÷c
		local nItemIndex = PlayerPackage:GetItemTableIndex(bagPos);
		local nItemCount = PlayerPackage:GetBagItemNum(bagPos);
		local nPsIndex, nPsQual = Pet:LuaFnGetPetSoulPieceInfo( nItemIndex );
		if nItemIndex == nil or nItemCount == nil or nItemCount<=0 then
			PushDebugMessage("#{SHXT_20211230_111}")
			return
		end
		if PetSoul_ZhuanHua_IsCommonPiece(nItemIndex) > 0 then
			PushDebugMessage("#{SHXT_221104_14}")
			return
		end
		if nPsIndex == nil or nPsQual == nil then
			PushDebugMessage("#{SHXT_20211230_111}")
			return
		end

		--ki¬m tra hay không thêm khóa
		if PlayerPackage:IsLock( bagPos ) == 1 then
			PushDebugMessage("#{SHXT_20211230_65}")	--??????????
			return
		end
		
		if interfaceIndex == 1 then --????????
			PetSoul_Fusion_ItemPut(bagPos,1,theAction)
		elseif interfaceIndex == 2 then --????????
			PetSoul_Fusion_ItemPut(bagPos,2,theAction)
		elseif interfaceIndex == 3 then --????????
			--tä cách Không t¡c phóng bên trái
			if g_PetSoul_Fusion_ItemBagIndex1 == -1 then
				PetSoul_Fusion_ItemPut(bagPos,1,theAction)
			--tä cách không Không, hæu cách Không, t¡c phóng bên phäi
			elseif g_PetSoul_Fusion_ItemBagIndex1 ~= -1 and g_PetSoul_Fusion_ItemBagIndex2 == -1 then
				PetSoul_Fusion_ItemPut(bagPos,2,theAction)
			--hai cái ô vuông cûng không Không, phóng bên trái
			elseif g_PetSoul_Fusion_ItemBagIndex1 ~= -1 and g_PetSoul_Fusion_ItemBagIndex2 ~= -1 then
				LifeAbility : Lock_Packet_Item(g_PetSoul_Fusion_ItemBagIndex1,0);
				PetSoul_Fusion_ItemPut(bagPos,1,theAction)
			end
		end
		
	else
		PetSoul_Fusion_ItemClear(1,1)
	end
	
	if(g_PetSoul_Fusion_ItemBagIndex1 >= 0 and g_PetSoul_Fusion_ItemBagIndex2 >= 0 )then
		--phán ðoán trß¾c m£t h°n ng÷c hay không là cùng mµt thú h°n mänh nhö
		if PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex1) ~= PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex2) then
			--PushDebugMessage("#{SHXT_20211230_167}")
			PetSoul_Fusion_Info4:SetText("#{SHXT_20211230_203}")
			PetSoul_Fusion_Object3:SetActionItem(-1)
			PetSoul_Fusion_OK:Disable()
			return
		end
	end

	--näy sinh cái m¾i xác nh§n cái nút
	if g_PetSoul_Fusion_ItemBagIndex1 ~= -1 or g_PetSoul_Fusion_ItemBagIndex2 ~= -1 then
		PetSoul_Fusion_OK:Enable()
	else
		PetSoul_Fusion_OK:Disable()
		PetSoul_Fusion_Object3:SetActionItem(-1)
	end
	
	--bi¬u hi®n thú h°n
	local nItem1Bind , nItem2Bind= 0;
	local nItemIndex = 0;
	local nPsIndex, nPsQual =0;

	if(g_PetSoul_Fusion_ItemBagIndex1 ~= -1)then
		if GetItemBindStatus(g_PetSoul_Fusion_ItemBagIndex1) == 1 then
			nItem1Bind = 1
		end
		nItemIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex1);
		nPsIndex, nPsQual = Pet:LuaFnGetPetSoulPieceInfo( nItemIndex );
	end

	if(g_PetSoul_Fusion_ItemBagIndex2 ~= -1)then
		if GetItemBindStatus(g_PetSoul_Fusion_ItemBagIndex2) == 1 then
			nItem2Bind = 1
		end
		nItemIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex2);
		nPsIndex, nPsQual = Pet:LuaFnGetPetSoulPieceInfo( nItemIndex );
	end

	local nBind = 0;
	if(nItem1Bind == 1) or (nItem2Bind == 1)then
		nBind = 1;
	end

	DataPool:ClearActionItemForShow()
	if(nBind == 0)then
		local theAction2 = DataPool:CreateActionItemForShow(nPsIndex, 1)
		PetSoul_Fusion_Object3:SetActionItem(theAction2:GetID())
	else
		local theAction2 = DataPool:CreateBindActionItemForShow(nPsIndex, 1)
		PetSoul_Fusion_Object3:SetActionItem(theAction2:GetID())
	end

	--bi¬u hi®n c¥n thú h°n mänh nhö s±
	if g_PetSoul_Fusion_ItemBagIndex1 ~= -1   then
		local nItemIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex1);
		local nPsIndex, nPsQual = Pet:LuaFnGetPetSoulPieceInfo( nItemIndex );
		if(nPsIndex ~= nil and nPsIndex > 0)then
			local text = ScriptGlobal_Format("#{SHXT_20211230_202}", DataPool:LuaFnGetItemNameByTableIndex(nPsIndex),PlayerPackage:GetItemName( nItemIndex ),g_PetSoul_Fusion_QNumber[nPsQual])
			PetSoul_Fusion_Info4:SetText(text)
		end
	end
	if g_PetSoul_Fusion_ItemBagIndex2 ~= -1   then
		local nItemIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_Fusion_ItemBagIndex2);
		local nPsIndex, nPsQual = Pet:LuaFnGetPetSoulPieceInfo( nItemIndex );
		if(nPsIndex ~= nil and nPsIndex > 0)then
			local text = ScriptGlobal_Format("#{SHXT_20211230_202}", DataPool:LuaFnGetItemNameByTableIndex(nPsIndex),PlayerPackage:GetItemName( nItemIndex ),g_PetSoul_Fusion_QNumber[nPsQual])
			PetSoul_Fusion_Info4:SetText(text)
		end
	end
end

function PetSoul_Fusion_OnHiden()
	PetSoul_Fusion_StopCareObject();
	PetSoul_Fusion_Close()
end

function PetSoul_Fusion_Close()
	PetSoul_Fusion_ItemUpdate(-1,3)
	this:Hide()
end

function PetSoul_Fusion_On_ResetPos()
    PetSoul_Fusion_Frame:SetProperty("UnifiedPosition", g_PetSoul_Fusion_UnifiedPosition)
end

function PetSoul_Fusion_FrameInit()
    --m£t biên vån tñ bi¬u hi®n m¾i b¡t ð¥u hoá
    PetSoul_Fusion_Title:SetText("#{SHXT_20211230_107}")
    PetSoul_Fusion_Info:SetText("#{SHXT_20211230_108}")
	PetSoul_Fusion_Info2:SetText("#{SHXT_20211230_109}")
	PetSoul_Fusion_Info4:SetText("#{SHXT_20211230_201}")
    --cái nút vån tñ bi¬u hi®n m¾i b¡t ð¥u hoá
    PetSoul_Fusion_OK:SetText("#{SHXT_20211230_61}")
    PetSoul_Fusion_Cancel:SetText("#{SHXT_20211230_63}")
    --cái nút hay không có th¬ xØ døng m¾i b¡t ð¥u hoá
    PetSoul_Fusion_OK:Disable()
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function PetSoul_Fusion_BeginCareObject( objCaredId )
	g_PetSoul_Fusion_NpcId = DataPool : GetNPCIDByServerID( objCaredId )
	if g_PetSoul_Fusion_NpcId == -1 then
		this : Hide()
		return
	end

	this : CareObject( g_PetSoul_Fusion_NpcId, 1, "PetSoul_Fusion" )
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function PetSoul_Fusion_StopCareObject()
	this : CareObject( g_PetSoul_Fusion_NpcId, 0, "PetSoul_Fusion" )
	g_PetSoul_Fusion_NpcId = -1
end
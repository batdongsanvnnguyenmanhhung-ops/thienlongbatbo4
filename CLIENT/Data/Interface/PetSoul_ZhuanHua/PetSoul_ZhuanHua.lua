--PetSoul_ZhuanHua

local g_PetSoul_ZhuanHua_UnifiedPosition;

local MAX_OBJ_DISTANCE = 3.0

local g_PetSoul_ZhuanHua_NpcId = -1;
local g_PetSoul_ZhuanHua_targetId = -1;
local g_PetSoul_ZhuanHua_PetSoulPieceCtrl={}
local g_PetSoul_ZhuanHua_PetSoulPieceBagIndex={-1,-1}
local g_PetSoul_ZhuanHua_PetSoulPieceItemIndex={-1,-1}
local g_PetSoul_ZhuanHua_PetSoulPieceQual={-1,-1}
local g_PetSoul_ZhuanHua_PetSoulPieceComboQual=-1

local g_PetSoul_ZhuanHua_CommonPiece ={
	38002741,
	38002742,
}

local g_PetSoul_ZhuanHua_Qual_Dest={
	-- linh thú
	[0] = {
		[1] ="Xích Hùng h°n ng÷c",
		[2] ="BÕch câu h°n ng÷c",
		[3] ="Linh thi«n h°n ng÷c",
		[4] ="Thß½ng Lang h°n ng÷c",
		[5] ="Phi dß½ng h°n ng÷c",
	},
	-- hoang thú
	[1] = {
		[1] ="C¦m lân h°n ng÷c",
		[2] ="Hoan ði®p h°n ng÷c",
		[3] ="Sß½ng HÕc h°n ng÷c",
		[4] ="Kim ô h°n ng÷c",
		[5] ="Lµc thøc h°n ng÷c",
	},
	-- th¥n thú
	[2] = {
		[1] ="Thanh Long h°n ng÷c",
		[2] ="Huy«n Võ h°n ng÷c",
		[3] ="BÕch H± h°n ng÷c",
		[4] ="Chu Tß¾c h°n ng÷c",
		[5] ="CØu vî h°n ng÷c",
	},
}

--[[
local g_PetSoul_ZhuanHua_Qual_Dest={
	-- linh thú
	[0] = {
		[1] ="#{SHXT_20211230_263}",
		[2] ="#{SHXT_20211230_264}",
		[3] ="#{SHXT_20211230_265}",
		[4] ="#{SHXT_20211230_266}",
		[5] ="#{SHXT_20211230_267}",
	},
	-- hoang thú
	[1] = {
		[1] ="#{SHXT_20211230_259}",
		[2] ="#{SHXT_20211230_260}",
		[3] ="#{SHXT_20211230_261}",
		[4] ="#{SHXT_20211230_262}",
		[5] ="#{SHXT_20211230_263}",
	},
	-- th¥n thú
	[2] = {
		[1] ="#{SHXT_20211230_254}",
		[2] ="#{SHXT_20211230_255}",
		[3] ="#{SHXT_20211230_256}",
		[4] ="#{SHXT_20211230_257}",
		[5] ="#{SHXT_20211230_258}",
	},
}
--]]
function PetSoul_ZhuanHua_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("PETSOUL_ZHUANHUA_PUTIN_ITEM");
	this:RegisterEvent("RESUME_ENCHASE_GEM")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")			--???????????
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function PetSoul_ZhuanHua_OnLoad()
	
	g_PetSoul_ZhuanHua_UnifiedPosition=PetSoul_ZhuanHua_Frame:GetProperty("UnifiedPosition")
	
	g_PetSoul_ZhuanHua_PetSoulPieceCtrl[1] = PetSoul_ZhuanHua_Icon1
	g_PetSoul_ZhuanHua_PetSoulPieceCtrl[2] = PetSoul_ZhuanHua_Icon2
	
end

function PetSoul_ZhuanHua_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 80012801 ) then
		
		local bIsShow = Get_XParam_INT(0);
		if bIsShow == 1 then
			PetSoul_ZhuanHua_Clear();
			OpenWindow("Packet")
			this:Show()
		end
		
		if this:IsVisible() then
			g_PetSoul_ZhuanHua_targetId = Get_XParam_INT( 1 )
			PetSoul_ZhuanHua_BeginCareObject( g_PetSoul_ZhuanHua_targetId )
		end
		
	elseif event == "PETSOUL_ZHUANHUA_PUTIN_ITEM" and this:IsVisible() then
		if arg0 ~= nil and arg1 ~= nil then
			PetSoul_ZhuanHua_Update( tonumber(arg0), tonumber(arg1), 0 )
		end
		
	elseif ( event == "RESUME_ENCHASE_GEM" and this:IsVisible() ) then
		if tonumber(arg0) == 15 then
			PetSoul_ZhuanHua_Resume(1)
		elseif tonumber(arg0) >= 16 then
			PetSoul_ZhuanHua_Resume(2);
		end
								
	elseif event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() then
		
		if not arg0 or tonumber(arg0) == -1 then
			return
		end
		
		PetSoul_ZhuanHua_Update( 0, g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[1], 1 )
		PetSoul_ZhuanHua_Update( 1, g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[2], 1 )
		
		return
					
	elseif event == "OBJECT_CARED_EVENT" and this : IsVisible() then
		if(tonumber(arg0) ~= g_PetSoul_ZhuanHua_NpcId) then
			return;
		end
		
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if arg1 == "distance" and tonumber( arg2 ) > MAX_OBJ_DISTANCE or arg1 == "destroy" then
			PetSoul_ZhuanHua_Close()
		end
		return
		
	elseif event == "ADJEST_UI_POS" then
		PetSoul_ZhuanHua_On_ResetPos()
		return
	
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		PetSoul_ZhuanHua_On_ResetPos()
		return
	end
	
end

function PetSoul_ZhuanHua_IsCommonPiece(nItemTableIndex)
	local nCount=table.getn(g_PetSoul_ZhuanHua_CommonPiece)
	for i=1,nCount do
		if nItemTableIndex == g_PetSoul_ZhuanHua_CommonPiece[i] then
			return 1
		end
	end
	return 0
end

-- uiPos: 0~1  phóng t¾i h°n ng÷c cách; -1  tìm kiªm không rãnh h°n ng÷c cách
function PetSoul_ZhuanHua_Update( uiPos, bagPos, bItemChanged )

	if bItemChanged == nil then
		bItemChanged = 0;
	end
			
	-- tìm kiªm không rãnh h°n ng÷c cách
	if uiPos == -1 then
		if g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[1] < 0 then
			uiPos = 0;
		elseif g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[2] < 0 then
			uiPos = 1
		else
			uiPos = 0;
		end
	end
	uiPos = uiPos + 1;
	
	local uiOtherPos = 1
	if uiPos == 1 then
		uiOtherPos = 2
	end
	
	--PushDebugMessage("PetSoul_ZhuanHua_Update2.."..uiPos.." "..uiOtherPos)
	
	--ki¬m tra hay không Vi h°n ng÷c
	local nItemIndex = PlayerPackage:GetItemTableIndex(bagPos);
	local nItemCount = PlayerPackage:GetBagItemNum(bagPos);
	local nPsIndex, nPsQual = Pet:LuaFnGetPetSoulPieceInfo( nItemIndex );
	if nItemIndex == nil or nItemCount == nil or nItemCount<=0 then
		PetSoul_ZhuanHua_Resume( uiPos )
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

	--siêu th¥n thú h°n không th¬ b¸ chuy¬n hóa
	if(nPsQual == 3)then
		PushDebugMessage("#{SHXT_221104_1}")
		return
	end
	
	if bItemChanged > 0 and g_PetSoul_ZhuanHua_PetSoulPieceItemIndex[uiPos] ~= nItemIndex then
		PetSoul_ZhuanHua_Resume( uiPos )
		return
	end
	
	-- hay không ð°ng ph¦m ch¤t
	if g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[uiOtherPos] == nil or g_PetSoul_ZhuanHua_PetSoulPieceQual[uiOtherPos] == nil then
		return
	end
	if g_PetSoul_ZhuanHua_PetSoulPieceQual[uiOtherPos] > -1 and g_PetSoul_ZhuanHua_PetSoulPieceQual[uiOtherPos] ~= nPsQual then
		PushDebugMessage("#{SHXT_20211230_283}")
		return
	end
	
	--ki¬m tra hay không thêm khóa
	if PlayerPackage:IsLock( bagPos ) == 1 then
		PushDebugMessage("#{SHXT_20211230_65}")	--?????
		return
	end
	
	if g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[uiPos] ~= -1 then
		LifeAbility : Lock_Packet_Item(g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[uiPos],0);
	end
		
	local theAction = EnumAction( bagPos, "packageitem");
	if theAction:GetID() == 0 then
		return
	end
	g_PetSoul_ZhuanHua_PetSoulPieceCtrl[uiPos]:SetActionItem(theAction:GetID());
	LifeAbility : Lock_Packet_Item(bagPos,1);
	g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[uiPos] = bagPos
	g_PetSoul_ZhuanHua_PetSoulPieceItemIndex[uiPos] = nItemIndex 
	g_PetSoul_ZhuanHua_PetSoulPieceQual[uiPos] = nPsQual; 
		
	PetSoul_ZhuanHua_Refresh_UI()

end

function PetSoul_ZhuanHua_Resume( index )
	if g_PetSoul_ZhuanHua_PetSoulPieceCtrl[index] == nil then
		return
	end
	
	if g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[index] ~= nil and
		g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[index] >= 0 then
		LifeAbility : Lock_Packet_Item(g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[index],0);
		g_PetSoul_ZhuanHua_PetSoulPieceCtrl[index]:SetActionItem(-1);
		g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[index] = -1;
		g_PetSoul_ZhuanHua_PetSoulPieceItemIndex[index] = -1; 
		g_PetSoul_ZhuanHua_PetSoulPieceQual[index] = -1;
	end
	
	PetSoul_ZhuanHua_Refresh_UI()

end

function PetSoul_ZhuanHua_Clear()
	PetSoul_ZhuanHua_Resume(1)
	PetSoul_ZhuanHua_Resume(2)
	
	PetSoul_ZhuanHua_Refresh_UI()
		
end

function PetSoul_ZhuanHua_Refresh_UI()

	PetSoul_ZhuanHua_OK:Disable();
	
	local nPsQual = g_PetSoul_ZhuanHua_PetSoulPieceQual[1];
	if nPsQual == -1 then
		nPsQual = g_PetSoul_ZhuanHua_PetSoulPieceQual[2];
	end

	if g_PetSoul_ZhuanHua_PetSoulPieceComboQual ~= nPsQual then
		PetSoul_ZhuanHua_Bind:SetText("");
		PetSoul_ZhuanHua_Bind:ResetList();
		g_PetSoul_ZhuanHua_PetSoulPieceComboQual = nPsQual;
		
		local PetSoulPieceDest=g_PetSoul_ZhuanHua_Qual_Dest[nPsQual];
		if PetSoulPieceDest == nil then
			return
		end
	
		for i=1, table.getn(PetSoulPieceDest) do
			PetSoul_ZhuanHua_Bind:ComboBoxAddItem(PetSoulPieceDest[i], i);
		end
		
	end
	
	local nSelName, nSelID = PetSoul_ZhuanHua_Bind:GetCurrentSelect();
	if nSelID > 0 then
		PetSoul_ZhuanHua_OK:Enable();
	end
	
end

function PetSoul_ZhuanHua_DstChanged()
	PetSoul_ZhuanHua_Refresh_UI()
end

function PetSoul_ZhuanHua_Buttons_Clicked()

	--nh¸ c¤p m§t mã  ði®n thoÕi m§t bäo ki¬m tra
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end
	
	local nSelName, nSelID = PetSoul_ZhuanHua_Bind:GetCurrentSelect();
	if nSelID <= 0 then
		return
	end
		
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID( 800128 )
		Set_XSCRIPT_Function_Name( "OnPetSoulPieceZhuanHua" )
		Set_XSCRIPT_Parameter(0, g_PetSoul_ZhuanHua_targetId)
		Set_XSCRIPT_Parameter(1, g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[1])
		Set_XSCRIPT_Parameter(2, g_PetSoul_ZhuanHua_PetSoulPieceBagIndex[2])
		Set_XSCRIPT_Parameter(3, nSelID)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function PetSoul_ZhuanHua_BeginCareObject( objCaredId )
	g_PetSoul_ZhuanHua_NpcId = DataPool : GetNPCIDByServerID( objCaredId )
	if g_PetSoul_ZhuanHua_NpcId == -1 then
		this : Hide()
		return
	end

	this : CareObject( g_PetSoul_ZhuanHua_NpcId, 1, "PetSoul_ZhuanHua" )
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function PetSoul_ZhuanHua_StopCareObject()
	this : CareObject( g_PetSoul_ZhuanHua_NpcId, 0, "PetSoul_ZhuanHua" )
	g_PetSoul_ZhuanHua_NpcId = -1
end

function PetSoul_ZhuanHua_On_ResetPos()
  PetSoul_ZhuanHua_Frame:SetProperty("UnifiedPosition", g_PetSoul_ZhuanHua_UnifiedPosition)
end

function PetSoul_ZhuanHua_OnHiden()
	PetSoul_ZhuanHua_StopCareObject();
	
	PetSoul_ZhuanHua_Clear();	
end

function PetSoul_ZhuanHua_Close()
	this:Hide()
end

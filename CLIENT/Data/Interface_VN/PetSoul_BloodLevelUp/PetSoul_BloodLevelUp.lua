--PetSoul_BloodLevelUp

local g_PetSoul_BloodLevelUp_UnifiedPosition;

local MAX_OBJ_DISTANCE = 3.0

local g_PetSoul_BloodLevelUp_NpcId = -1;
local g_PetSoul_BloodLevelUp_targetId = -1;
local g_PetSoul_BloodLevelUp_PetSoulBagIndex = -1
local g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex=-1
local g_PetSoul_BloodLevelUp_PetSoulPieceBagCount=0
local g_PetSoul_BloodLevelUp_ConfirmWaste = 0;
local g_PetSoul_BloodLevelUp_ConfirmBind = 0;
	
local g_PetSoul_BloodLevelUp_PieceCtrl = {};	

local g_PetSoul_BloodLevelUp_CommonPiece = {
	[38002741] = 10,
	[38002742] = 100,
}

function PetSoul_BloodLevelUp_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("PETSOUL_BLOODLEVELUP_PUTIN_ITEM");
	this:RegisterEvent("PETSOUL_BLOODLEVELUP_CONFIRM");
	this:RegisterEvent("PETSOUL_BLOODLEVELUP_BINDCONFIRM");
	this:RegisterEvent("RESUME_ENCHASE_GEM")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")			--???????????
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function PetSoul_BloodLevelUp_OnLoad()
	
	g_PetSoul_BloodLevelUp_UnifiedPosition=PetSoul_BloodLevelUp_Frame:GetProperty("UnifiedPosition")
	
	g_PetSoul_BloodLevelUp_ConfirmWaste = 0;
	g_PetSoul_BloodLevelUp_ConfirmBind = 0;
end

function PetSoul_BloodLevelUp_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 80012702 ) then
		
		local bIsShow = Get_XParam_INT(0);
		if bIsShow == 1 then
			PetSoul_BloodLevelUp_Clear();
			OpenWindow("Packet")
			g_PetSoul_BloodLevelUp_ConfirmWaste = 0;
			g_PetSoul_BloodLevelUp_ConfirmBind = 0;
			this:Show()
		end
		
		if this:IsVisible() then
			g_PetSoul_BloodLevelUp_targetId = Get_XParam_INT( 1 )
			PetSoul_BloodLevelUp_BeginCareObject( g_PetSoul_BloodLevelUp_targetId )
		end
		
	elseif event == "PETSOUL_BLOODLEVELUP_PUTIN_ITEM" and this:IsVisible() then
		if arg0 ~= nil and arg1 ~= nil then
			PetSoul_BloodLevelUp_Update( tonumber(arg0), tonumber(arg1), 0 )
		end
		
	elseif ( event == "RESUME_ENCHASE_GEM" and this:IsVisible() ) then
		if tonumber(arg0) == 13 then
			PetSoul_BloodLevelUp_Resume_PetSoul()
		elseif tonumber(arg0) >= 14 then
			PetSoul_BloodLevelUp_Resume_Piece();
		end
								
	elseif event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() then
		
		if not arg0 or tonumber(arg0) == -1 then
			return
		end
						
		if tonumber(arg0) == g_PetSoul_BloodLevelUp_PetSoulBagIndex then
			PetSoul_BloodLevelUp_Update( 0, g_PetSoul_BloodLevelUp_PetSoulBagIndex, 1)
		end 
		
		if g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex >= 0 then
			PetSoul_BloodLevelUp_Resume_Piece();
		end
		
		return
		
	elseif event == "PETSOUL_BLOODLEVELUP_CONFIRM" and this:IsVisible() then
		g_PetSoul_BloodLevelUp_ConfirmWaste = 1;
		return
	
	elseif event == "PETSOUL_BLOODLEVELUP_BINDCONFIRM" and this:IsVisible() then
		g_PetSoul_BloodLevelUp_ConfirmBind = 1;
		return	
			
	elseif event == "OBJECT_CARED_EVENT" and this : IsVisible() then
		if(tonumber(arg0) ~= g_PetSoul_BloodLevelUp_NpcId) then
			return;
		end
		
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if arg1 == "distance" and tonumber( arg2 ) > MAX_OBJ_DISTANCE or arg1 == "destroy" then
			PetSoul_BloodLevelUp_Close()
		end
		return
		
	elseif event == "ADJEST_UI_POS" then
		PetSoul_BloodLevelUp_On_ResetPos()
		return
	
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		PetSoul_BloodLevelUp_On_ResetPos()
		return
	end
	
end

-- uiPos: 0 phóng t¾i thú h°n cách; 1~4  phóng t¾i h°n ng÷c cách; -1  tìm kiªm không rãnh h°n ng÷c cách
function PetSoul_BloodLevelUp_Update( uiPos, bagPos, bItemChanged )

	if bItemChanged == nil then
		bItemChanged = 0;
	end
	
	local theAction = EnumAction( bagPos, "packageitem");
	if theAction:GetID() == 0 then
		return
	end
			
	-- tìm kiªm không rãnh h°n ng÷c cách
	if uiPos == -1 then
		if g_PetSoul_BloodLevelUp_PetSoulBagIndex >= 0 then
			uiPos = 1;
		else
			uiPos = 0
		end
	end
	
	if uiPos == 0 then
		--ki¬m tra hay không Vi thú h°n
		local nLevel=PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "LEVEL")
		local nBloodRank =PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "BR")
		local nBloodConcentrate =PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "BC")
		local nMaxBloodConcentrate =PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "MAXBC")
		if nLevel == nil or nBloodRank == nil or nBloodConcentrate == nil or nMaxBloodConcentrate == nil then
			PushDebugMessage("#{SHXT_20211230_79}")
			return
		end
						
		--ki¬m tra thú h°n h°n cänh c¤p b§c hay không ð¥y c¤p
		if nBloodRank >= 5 then
			if bItemChanged == 0 then
				PushDebugMessage("#{SHXT_20211230_80}" )
			end
			return
		end
		
		--trß¾c m£t có ðßþc h°n ý giá tr¸ hay không l¾n h½n nên thú h°n trß¾c m£t c¤p b§c thång c¤p s· nhu h°n ý giá tr¸
		if nBloodConcentrate >= nMaxBloodConcentrate then
			PushDebugMessage("#{SHXT_20211230_81}" )
			return
		end
		
		if g_PetSoul_BloodLevelUp_PetSoulBagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_PetSoul_BloodLevelUp_PetSoulBagIndex,0);
		end
		
		if g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex ~= nil and
			g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex >= 0 then
			PetSoul_BloodLevelUp_Resume_Piece()
		end
		
		PetSoul_BloodLevelUp_Object:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(bagPos,1);
		g_PetSoul_BloodLevelUp_PetSoulBagIndex = bagPos
		
	elseif( uiPos == 1 ) then

		local nItemIndex = PlayerPackage:GetItemTableIndex(bagPos);
		local nItemCount = PlayerPackage:GetBagItemNum(bagPos);

		--thông døng h°n ng÷c ð£c tä  t×ng thông døng h°n ng÷c th¯ng nh¤t thêm l¤y mµt giá tr¸
		if(g_PetSoul_BloodLevelUp_CommonPiece[nItemIndex] ~= nil)then

			--ki¬m tra hay không thêm khóa
			if PlayerPackage:IsLock( bagPos ) == 1 then
				PushDebugMessage("#{SHXT_20211230_65}")	--?????
				return
			end
			
			--hay không ðã ð¬ vào b¸ tång lên thú h°n
			if g_PetSoul_BloodLevelUp_PetSoulBagIndex < 0 then
				PushDebugMessage("#{SHXT_20211230_83}" )
				return
			end
			local nPetSoulQual =PlayerPackage:LuaFnGetPetSoulDataInBag( g_PetSoul_BloodLevelUp_PetSoulBagIndex, "QUAL")
			local nBloodConcentrate =PlayerPackage:LuaFnGetPetSoulDataInBag( g_PetSoul_BloodLevelUp_PetSoulBagIndex, "BC")
			local nMaxBloodConcentrate =PlayerPackage:LuaFnGetPetSoulDataInBag( g_PetSoul_BloodLevelUp_PetSoulBagIndex, "MAXBC")
			if nPetSoulQual == nil or nBloodConcentrate == nil or nMaxBloodConcentrate == nil then
				PushDebugMessage("#{SHXT_20211230_83}")
				return
			end
			
			if(nPetSoulQual ~= 3 and nPetSoulQual ~= 2)then
				PushDebugMessage("#{SHXT_20211230_84}" )
				return
			end

			--thú h°n h°n ý giá tr¸ hay không ðã ð¥y
			if nBloodConcentrate >= nMaxBloodConcentrate then
				PushDebugMessage("#{SHXT_20211230_85}" )
				return
			end
		
			if g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex ~= -1 then
				LifeAbility : Lock_Packet_Item(g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex,0);
			end
		
			PetSoul_BloodLevelUp_Piece1:SetActionItem(theAction:GetID());
			LifeAbility : Lock_Packet_Item(bagPos,1);
			g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex = bagPos
			g_PetSoul_BloodLevelUp_PetSoulPieceBagCount = nItemCount;


			PetSoul_BloodLevelUp_Refresh_UI()
			return
		end
	
		--ki¬m tra hay không Vi h°n ng÷c
		local nPsIndex, nPsQual = Pet:LuaFnGetPetSoulPieceInfo( nItemIndex );
		if nItemIndex == nil or nItemCount == nil or nItemCount<=0 or nPsIndex == nil or nPsQual == nil then
			PushDebugMessage("#{SHXT_20211230_82}")
			return
		end
		
		--ki¬m tra hay không thêm khóa
		if PlayerPackage:IsLock( bagPos ) == 1 then
			PushDebugMessage("#{SHXT_20211230_65}")	--?????
			return
		end
				
		--hay không ðã ð¬ vào b¸ tång lên thú h°n
		if g_PetSoul_BloodLevelUp_PetSoulBagIndex < 0 then
			PushDebugMessage("#{SHXT_20211230_83}" )
			return
		end
		local nPetSoulIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_BloodLevelUp_PetSoulBagIndex);
		local nPetSoulQual =PlayerPackage:LuaFnGetPetSoulDataInBag( g_PetSoul_BloodLevelUp_PetSoulBagIndex, "QUAL")
		local nBloodConcentrate =PlayerPackage:LuaFnGetPetSoulDataInBag( g_PetSoul_BloodLevelUp_PetSoulBagIndex, "BC")
		local nMaxBloodConcentrate =PlayerPackage:LuaFnGetPetSoulDataInBag( g_PetSoul_BloodLevelUp_PetSoulBagIndex, "MAXBC")
		if nPetSoulIndex == nil or nPetSoulQual == nil or nBloodConcentrate == nil or nMaxBloodConcentrate == nil then
			PushDebugMessage("#{SHXT_20211230_83}")
			return
		end

		--ki¬m tra hay không là siêu th¥n thú h°n h°n ng÷c, siêu th¥n thú h°n h°n ng÷c không th¬ b¸ døc h°n c¡n nu¯t
		if(nPsQual == 3)then
			PushDebugMessage("#{SHXT_221104_1}" )
			return
		end
		
		--ki¬m tra thú h°n cùng h°n ng÷c hay không xÑng ðôi
		if(nPetSoulQual == 3 and nPsQual ~= 2)then
			PushDebugMessage("#{SHXT_20211230_84}" )
			return
		elseif(nPetSoulQual < 3 and nPsQual ~= nPetSoulQual)then
			PushDebugMessage("#{SHXT_20211230_84}" )
			return
		end
				
		--thú h°n h°n ý giá tr¸ hay không ðã ð¥y
		if nBloodConcentrate >= nMaxBloodConcentrate then
			PushDebugMessage("#{SHXT_20211230_85}" )
			return
		end
		
		if g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex,0);
		end
		
		PetSoul_BloodLevelUp_Piece1:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(bagPos,1);
		g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex = bagPos
		g_PetSoul_BloodLevelUp_PetSoulPieceBagCount = nItemCount; 
		
	end
		
	PetSoul_BloodLevelUp_Refresh_UI()
	
end

function PetSoul_BloodLevelUp_Resume_PetSoul()
	if g_PetSoul_BloodLevelUp_PetSoulBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(g_PetSoul_BloodLevelUp_PetSoulBagIndex,0);
		PetSoul_BloodLevelUp_Object:SetActionItem(-1);
		g_PetSoul_BloodLevelUp_PetSoulBagIndex = -1;
	end
		
	PetSoul_BloodLevelUp_Resume_Piece()
end

function PetSoul_BloodLevelUp_Resume_Piece()
	
	if g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex ~= nil and
		g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex >= 0 then
		LifeAbility : Lock_Packet_Item(g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex,0);
		PetSoul_BloodLevelUp_Piece1:SetActionItem(-1);
		g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex = -1;
		g_PetSoul_BloodLevelUp_PetSoulPieceBagCount = 0;
	end
	
	PetSoul_BloodLevelUp_Refresh_UI()
	
end

function PetSoul_BloodLevelUp_Clear()
	PetSoul_BloodLevelUp_Resume_PetSoul()
	PetSoul_BloodLevelUp_Resume_Piece()
	
	PetSoul_BloodLevelUp_Refresh_UI()
		
end

function PetSoul_BloodLevelUp_Refresh_UI()

	--h°n ý giá tr¸ bi¬u hi®n khu vñc
	local szText = "#{SHXT_20211230_76}";
	local nAddConValue = 0;
	if g_PetSoul_BloodLevelUp_PetSoulBagIndex >= 0  then
		local nBloodConcentrate =PlayerPackage:LuaFnGetPetSoulDataInBag( g_PetSoul_BloodLevelUp_PetSoulBagIndex, "BC")
		local nMaxBloodConcentrate =PlayerPackage:LuaFnGetPetSoulDataInBag( g_PetSoul_BloodLevelUp_PetSoulBagIndex, "MAXBC")
		if nBloodConcentrate == nil or nMaxBloodConcentrate == nil or nMaxBloodConcentrate <= 0 then
			return
		end
		
		if g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex >= 0 then
			local nPetSoulIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_BloodLevelUp_PetSoulBagIndex);
			local nPetSoulQual =PlayerPackage:LuaFnGetPetSoulDataInBag( g_PetSoul_BloodLevelUp_PetSoulBagIndex, "QUAL")
			local nItemIndex = PlayerPackage:GetItemTableIndex(g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex);
			local nItemCount = PlayerPackage:GetBagItemNum(g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex);
			if nPetSoulIndex == nil or nPetSoulQual == nil or nItemIndex == nil or nItemCount == nil then
				return
			end
			
			local nPsIndex, nPsQual = Pet:LuaFnGetPetSoulPieceInfo( nItemIndex );
			if (nPsIndex == nil or nPsQual == nil) and  g_PetSoul_BloodLevelUp_CommonPiece[nItemIndex] == nil then
				return
			end
			
			--tính toán ðªn ðïnh c¤p khi c¥n h°n ý giá tr¸
			local nMaxNeedCon = PlayerPackage:LuaFnGetPetSoulDataInBag( g_PetSoul_BloodLevelUp_PetSoulBagIndex, "MAXNEED")
			if nMaxNeedCon == nil or nMaxNeedCon < 0 then
				return
			end
			
			local nAddConPerPiece = 10;
			if(nPsQual ~= nil)then --???????? ????????????????????????????????????????????
				if(nPetSoulQual == 3 and nPsQual == 2)then
					nAddConPerPiece = 10;
					nAddConValue = 10 * nItemCount;
				elseif(nPetSoulQual == nPsQual)then
					if nPsIndex == nPetSoulIndex then
						nAddConPerPiece = 20;
						nAddConValue = 20 * nItemCount;
					else
						nAddConPerPiece = 10;
						nAddConValue = 10 * nItemCount;
					end	
				end
			elseif(g_PetSoul_BloodLevelUp_CommonPiece[nItemIndex] ~= nil)then
				nAddConPerPiece = g_PetSoul_BloodLevelUp_CommonPiece[nItemIndex] 
				nAddConValue = g_PetSoul_BloodLevelUp_CommonPiece[nItemIndex]  * nItemCount
			end
			
			if nAddConValue > nMaxNeedCon then
				nAddConValue = nAddConValue - math.floor((nAddConValue - nMaxNeedCon) / nAddConPerPiece) * nAddConPerPiece;
			end
		end
				
		if nAddConValue > 0 then
			szText = ScriptGlobal_Format("#{SHXT_20211230_78}", nBloodConcentrate, nAddConValue, nMaxBloodConcentrate )
			
		else
			szText = ScriptGlobal_Format("#{SHXT_20211230_77}", nBloodConcentrate, nMaxBloodConcentrate )
		end
		
	end
	PetSoul_BloodLevelUp_Explain_Text1:SetText(szText);
	
	--xác nh§n cái nút
	if g_PetSoul_BloodLevelUp_PetSoulBagIndex >= 0 and 
		g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex >= 0 and
		nAddConValue > 0 then
		PetSoul_BloodLevelUp_OK:Enable()
	else
		PetSoul_BloodLevelUp_OK:Disable();
	end
end

function PetSoul_BloodLevelUp_Buttons_Clicked()

	--nh¸ c¤p m§t mã  ði®n thoÕi m§t bäo ki¬m tra
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end
	
	--thú h°n ðßa vào khuông trung hay không ðã ð¬ vào thú h°n
	if g_PetSoul_BloodLevelUp_PetSoulBagIndex < 0 then
		PushDebugMessage("#{SHXT_20211230_83}")
		return
	end
		
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID( 800127 )
		Set_XSCRIPT_Function_Name( "OnPetSoulBloodLevelUp" )
		Set_XSCRIPT_Parameter(0, g_PetSoul_BloodLevelUp_targetId)
		Set_XSCRIPT_Parameter(1, g_PetSoul_BloodLevelUp_PetSoulBagIndex)
		Set_XSCRIPT_Parameter(2, g_PetSoul_BloodLevelUp_PetSoulPieceBagIndex)
		Set_XSCRIPT_Parameter(3, g_PetSoul_BloodLevelUp_ConfirmWaste)
		Set_XSCRIPT_Parameter(4, g_PetSoul_BloodLevelUp_ConfirmBind)
		Set_XSCRIPT_ParamCount(5)
	Send_XSCRIPT()
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function PetSoul_BloodLevelUp_BeginCareObject( objCaredId )
	g_PetSoul_BloodLevelUp_NpcId = DataPool : GetNPCIDByServerID( objCaredId )
	if g_PetSoul_BloodLevelUp_NpcId == -1 then
		this : Hide()
		return
	end

	this : CareObject( g_PetSoul_BloodLevelUp_NpcId, 1, "PetSoul_BloodLevelUp" )
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function PetSoul_BloodLevelUp_StopCareObject()
	this : CareObject( g_PetSoul_BloodLevelUp_NpcId, 0, "PetSoul_BloodLevelUp" )
	g_PetSoul_BloodLevelUp_NpcId = -1
end

function PetSoul_BloodLevelUp_On_ResetPos()
  PetSoul_BloodLevelUp_Frame:SetProperty("UnifiedPosition", g_PetSoul_BloodLevelUp_UnifiedPosition)
end

function PetSoul_BloodLevelUp_OnHiden()
	PetSoul_BloodLevelUp_StopCareObject();
	
	PetSoul_BloodLevelUp_Clear();	
end

function PetSoul_BloodLevelUp_Close()
	this:Hide()
end

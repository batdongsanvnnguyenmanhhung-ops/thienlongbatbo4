--PetSoul_LevelUp

local g_PetSoul_LevelUp_UnifiedPosition;

local MAX_OBJ_DISTANCE = 3.0

local g_PetSoul_LevelUp_MaxPetSoulLevel=100
local g_PetSoul_LevelUp_NpcId = -1;
local g_PetSoul_LevelUp_targetId = -1;
local g_PetSoul_LevelUp_ItemBagIndex = -1
local g_PetSoul_LevelUp_ConfirmBind = 0;

function PetSoul_LevelUp_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("PETSOUL_LEVELUP_CONFIRM");
	this:RegisterEvent("PETSOUL_LEVELUP_PUTIN_ITEM");
	this:RegisterEvent("RESUME_ENCHASE_GEM")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")			--???????????
	this:RegisterEvent("UNIT_MONEY")					--????
	this:RegisterEvent("MONEYJZ_CHANGE")					--????
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function PetSoul_LevelUp_OnLoad()
	
	g_PetSoul_LevelUp_UnifiedPosition=PetSoul_LevelUp_Frame:GetProperty("UnifiedPosition")
	
	g_PetSoul_LevelUp_ConfirmBind = 0;
end

function PetSoul_LevelUp_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 80012701 ) then
		
		local bIsShow = Get_XParam_INT(0);
		if bIsShow == 1 then
			PetSoul_LevelUp_Update(-1, 0);
			OpenWindow("Packet")
			g_PetSoul_LevelUp_ConfirmBind = 0;
			this:Show()
		end
		
		if this:IsVisible() then
			g_PetSoul_LevelUp_targetId = Get_XParam_INT( 1 )
			PetSoul_LevelUp_BeginCareObject( g_PetSoul_LevelUp_targetId )
			
			PetSoul_LevelUp_Currently_Money:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
			PetSoul_LevelUp_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
		end
		
	elseif event == "PETSOUL_LEVELUP_PUTIN_ITEM" and this:IsVisible() then
		if arg0 ~= nil then
			PetSoul_LevelUp_Update( tonumber(arg0), 0 )
		end
		
	elseif ( event == "RESUME_ENCHASE_GEM" and this:IsVisible() ) then
		PetSoul_LevelUp_Update( -1, 0 )
		
	elseif event == "PETSOUL_LEVELUP_CONFIRM" and this:IsVisible() then
		g_PetSoul_LevelUp_ConfirmBind = 1;
		return
						
	elseif event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() then
		
		if not arg0 or tonumber(arg0) == -1 then
			return
		end
		
		if tonumber(arg0) == g_PetSoul_LevelUp_ItemBagIndex then
			PetSoul_LevelUp_Update(g_PetSoul_LevelUp_ItemBagIndex, 1)
		end 
		
		PetSoul_LevelUp_Currently_Money:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
		PetSoul_LevelUp_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
		return
		
	elseif event == "UNIT_MONEY" and this:IsVisible() then
		PetSoul_LevelUp_Currently_Money:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
		return
	
	elseif event == "MONEYJZ_CHANGE" and this:IsVisible() then
		PetSoul_LevelUp_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
		return
				
	elseif event == "OBJECT_CARED_EVENT" and this : IsVisible() then
		if(tonumber(arg0) ~= g_PetSoul_LevelUp_NpcId) then
			return;
		end
		
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if arg1 == "distance" and tonumber( arg2 ) > MAX_OBJ_DISTANCE or arg1 == "destroy" then
			PetSoul_LevelUp_Close()
		end
		return
		
	elseif event == "ADJEST_UI_POS" then
		PetSoul_LevelUp_On_ResetPos()
		return
	
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		PetSoul_LevelUp_On_ResetPos()
		return
	end
	
end

function PetSoul_LevelUp_Update( bagPos, bItemChanged )
	
	if bItemChanged == nil then
		bItemChanged = 0;
	end
	local theAction = EnumAction( bagPos, "packageitem");
	if bagPos >= 0 and theAction:GetID() ~= 0 then
	
		--ki¬m tra hay không Vi thú h°n
		local nLevel=PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "LEVEL")
		local nQual=PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "QUAL")
		local nPetSoulIndex = PlayerPackage:GetItemTableIndex(bagPos);
		if nLevel == nil or nQual == nil or nPetSoulIndex == nil then
			PushDebugMessage("#{SHXT_20211230_64}")
			return
		end
						
		--ki¬m tra hay không ð¥y c¤p
		if nLevel >= g_PetSoul_LevelUp_MaxPetSoulLevel then
			if bItemChanged == 1 then
				PetSoul_LevelUp_Explain3_Info:SetText( "#{SHXT_20211230_213}" )
				PetSoul_LevelUp_Refresh_Bn_and_Money( 0 )
			else
				PushDebugMessage("#{SHXT_20211230_66}")
			end
			return
		end		
		
		--nh§n ðßþc thång c¤p tiêu hao c§p tång lên tß ch¤t tin tÑc
		local nCostItemCount, nCostMoney = Pet:LuaFnGetPetSoulLevelupCost( nLevel, nQual )
		local nStr, nSpr, nCon, nInt, nDex = Pet:LuaFnGetPetSoulLevelupData( nPetSoulIndex, nLevel )
		if nCostItemCount == nil or nCostMoney == nil or nStr == nil then
			PushDebugMessage("#{SHXT_20211230_64}")
			return
		end
			
		if g_PetSoul_LevelUp_ItemBagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_PetSoul_LevelUp_ItemBagIndex,0);
		end
		
		PetSoul_LevelUp_ProductItem:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(bagPos,1);
		g_PetSoul_LevelUp_ItemBagIndex = bagPos
		
		local szStr = string.format("%0.2f%%", nStr/100 );
		local szSpr = string.format("%0.2f%%", nSpr/100 );
		local szCon = string.format("%0.2f%%", nCon/100 );
		local szInt = string.format("%0.2f%%", nInt/100 );
		local szDex = string.format("%0.2f%%", nDex/100 );
		local szText = ScriptGlobal_Format("#{SHXT_20211230_60}", nCostItemCount, szStr, szSpr, szCon, szInt, szDex )
		
		
		PetSoul_LevelUp_Explain3_Info:SetText( szText )
		PetSoul_LevelUp_Refresh_Bn_and_Money( nCostMoney )
	else
		PetSoul_LevelUp_ProductItem:SetActionItem(-1);			
		LifeAbility : Lock_Packet_Item(g_PetSoul_LevelUp_ItemBagIndex,0);		
		g_PetSoul_LevelUp_ItemBagIndex = -1;
		
		PetSoul_LevelUp_Explain3_Info:SetText("#{SHXT_20211230_59}")
		PetSoul_LevelUp_Refresh_Bn_and_Money(0)
	end
	
end

function PetSoul_LevelUp_Refresh_Bn_and_Money( nMoney )
	if g_PetSoul_LevelUp_ItemBagIndex ~= -1 and nMoney ~= nil and tonumber(nMoney) > 0 then
		PetSoul_LevelUp_Accept:Enable()
		PetSoul_LevelUp_Demand_Jiaozi:SetProperty("MoneyNumber", tostring(nMoney));
	else
		PetSoul_LevelUp_Demand_Jiaozi:SetProperty("MoneyNumber", "0");
		PetSoul_LevelUp_Accept:Disable();
	end
end

function PetSoul_LevelUp_Buttons_Clicked()

	--nh¸ c¤p m§t mã  ði®n thoÕi m§t bäo ki¬m tra
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end
	
	--thú h°n ðßa vào khuông trung hay không ðã ð¬ vào thú h°n
	if g_PetSoul_LevelUp_ItemBagIndex < 0 then
		PushDebugMessage("#{SHXT_20211230_68}")
		return
	end
			
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID( 800127 )
		Set_XSCRIPT_Function_Name( "OnPetSoulLevelUp" )
		Set_XSCRIPT_Parameter(0, g_PetSoul_LevelUp_targetId)
		Set_XSCRIPT_Parameter(1, g_PetSoul_LevelUp_ItemBagIndex)
		Set_XSCRIPT_Parameter(2, g_PetSoul_LevelUp_ConfirmBind)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function PetSoul_LevelUp_BeginCareObject( objCaredId )
	g_PetSoul_LevelUp_NpcId = DataPool : GetNPCIDByServerID( objCaredId )
	if g_PetSoul_LevelUp_NpcId == -1 then
		this : Hide()
		return
	end

	this : CareObject( g_PetSoul_LevelUp_NpcId, 1, "PetSoul_LevelUp" )
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function PetSoul_LevelUp_StopCareObject()
	this : CareObject( g_PetSoul_LevelUp_NpcId, 0, "PetSoul_LevelUp" )
	g_PetSoul_LevelUp_NpcId = -1
end

function PetSoul_LevelUp_On_ResetPos()
  PetSoul_LevelUp_Frame:SetProperty("UnifiedPosition", g_PetSoul_LevelUp_UnifiedPosition)
end

function PetSoul_LevelUp_OnHiden()
	PetSoul_LevelUp_StopCareObject();
	
	PetSoul_LevelUp_ProductItem:SetActionItem(-1);
	if g_PetSoul_LevelUp_ItemBagIndex ~= -1 then		
		LifeAbility:Lock_Packet_Item(g_PetSoul_LevelUp_ItemBagIndex,0)
		g_PetSoul_LevelUp_ItemBagIndex = -1
	end
	
end

function PetSoul_LevelUp_Close()
	this:Hide()
end

--h°n thú hoá ng÷c  PetSoul_Smash

local g_PetSoul_Smash_UnifiedPosition;

local MAX_OBJ_DISTANCE = 3.0

local g_PetSoul_Smash_NpcId = -1;

local g_PetSoul_Smash_ItemBagIndex = -1

local g_PetSoul_Smash_TargetId = -1

local g_PetSoul_Smash_CostList ={
	[0] = {piecesNumber = 20,moneyCost =100000},
	[1] = {piecesNumber = 30,moneyCost =300000},
	[2] = {piecesNumber = 40,moneyCost =1000000},
	[3] = {piecesNumber = 0,moneyCost =1000000},
}

function PetSoul_Smash_PreLoad()

	this:RegisterEvent("UI_COMMAND");

	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

    this:RegisterEvent("OBJECT_CARED_EVENT");           --?????????????????NPC???????

    this:RegisterEvent("UNIT_MONEY")					--????
	this:RegisterEvent("MONEYJZ_CHANGE")			    --????
	
	this:RegisterEvent("PETSOUL_SMASH_PUTIN_ITEM"); --????
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")			--???????
	this:RegisterEvent("RESUME_ENCHASE_GEM"); --?????
end

function PetSoul_Smash_OnLoad()
    
    g_PetSoul_Smash_UnifiedPosition=PetSoul_Smash_Frame:GetProperty("UnifiedPosition")
	
end

function PetSoul_Smash_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 80012706 ) then
		local bIsShow = Get_XParam_INT(0);
		if bIsShow == 1 then
			this:Show()--????
            OpenWindow("Packet")--????
        end

        if this:IsVisible() then
			g_PetSoul_Smash_TargetId = Get_XParam_INT( 1 )
            PetSoul_Smash_BeginCareObject( g_PetSoul_Smash_TargetId )
            PetSoul_Smash_FrameInit() 
            PetSoul_Smash_MoneyUpdate()--???? ????
		end

		return
	elseif event == "PETSOUL_SMASH_PUTIN_ITEM" and this:IsVisible() then
		if arg0 ~= nil then
			PetSoul_Smash_ItemUpdate(tonumber(arg0))
		end

		return
	elseif( event == "RESUME_ENCHASE_GEM" and this:IsVisible() ) then
		if(arg0~=nil) then---xml?????W31
			PetSoul_Smash_Resume_Equip()
		end

		return
	elseif event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() then
		if not arg0 or tonumber(arg0) == -1 then
			return
		end
		
		if tonumber(arg0) == g_PetSoul_Smash_ItemBagIndex then
			PetSoul_Smash_ItemUpdate(-1)
		end 
		
		PetSoul_Smash_MoneyUpdate()--??????

		return
    elseif event == "OBJECT_CARED_EVENT" and this : IsVisible() then
		if(tonumber(arg0) ~= g_PetSoul_Smash_NpcId) then
			return;
		end
		
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if arg1 == "distance" and tonumber( arg2 ) > MAX_OBJ_DISTANCE or arg1 == "destroy" then
			PetSoul_Smash_Close()
		end

        return
    elseif event == "UNIT_MONEY" or event == "MONEYJZ_CHANGE" then
        PetSoul_Smash_MoneyUpdate()--???? ????
        return
    elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		PetSoul_Smash_On_ResetPos()
		return
	end
end

function PetSoul_Smash_Buttons_Clicked()

	local nQual=PlayerPackage:LuaFnGetPetSoulDataInBag( g_PetSoul_Smash_ItemBagIndex, "QUAL")
	if nQual == nil or g_PetSoul_Smash_ItemBagIndex < 0 then
		PushDebugMessage("#{SHXT_20211230_68}")
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID( 800128 )
		Set_XSCRIPT_Function_Name( "OnPetSoulSmash" )
		Set_XSCRIPT_Parameter(0, g_PetSoul_Smash_TargetId)
		Set_XSCRIPT_Parameter(1, g_PetSoul_Smash_ItemBagIndex)
		Set_XSCRIPT_Parameter(2, 0)
		Set_XSCRIPT_Parameter(3, 0)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

function PetSoul_Smash_Resume_Equip()
	PetSoul_Smash_ItemUpdate(-1)
end

function PetSoul_Smash_ItemUpdate(bagPos)

	--bagPosVi -1, tö vë phäi m¾i b¡t ð¥u hoá m£t biên   ðóng cØa m£t biên  hæu ki®n l¤y ra v§t ph¦m ði®u hát th¸nh hành dùng
	if bagPos == -1 then
		--xác nh§n cái nút không th¬ dùng
		PetSoul_Smash_OK:Disable()
		--v§t ph¦m trí Không
		PetSoul_Smash_Object:SetActionItem(-1);
		if g_PetSoul_Smash_ItemBagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_PetSoul_Smash_ItemBagIndex,0);
			g_PetSoul_Smash_ItemBagIndex = -1
		end
		--trí khä nh§n ðßþc mänh nhö s¯ lßþng
		PetSoul_Smash_Explain:SetText("#{SHXT_20211230_134}")
		--nhu c¥u Kim T® trí linh
		PetSoul_Smash_Demand_Jiaozi:SetProperty("MoneyNumber", "0")
		return
	end

	local theAction = EnumAction( bagPos, "packageitem");
	if theAction:GetID() ~= 0 then
		
		--phán ðoán có phäi hay không h°n thú
		local nLevel=PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "LEVEL")
		local nQual=PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "QUAL")
		local nPetSoulIndex = PlayerPackage:GetItemTableIndex(bagPos);
		local nBloodRank =PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "BR")
		local nBloodConcentrate =PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "BC")
		if nLevel == nil or nQual == nil or nPetSoulIndex == nil then
			PushDebugMessage("#{SHXT_20211230_136}")
			return
		end

		--vi­n c± th¥n th¥n thú h°n  không có h°n ý giá tr¸ không th¬ hoá ng÷c
		if(nQual == 3 and nBloodRank == 0 and nBloodConcentrate == 0)then
			PushDebugMessage("#{SHXT_221104_8}")
			return
		end

		--phán ðoán v§t ph¦m hay không khóa lÕi  
		if PlayerPackage:IsLock(bagPos) == 1 then
			PushDebugMessage("#{SHXT_20211230_65}")
			return
		end

		--nªu v§t ph¦m lan lý có v§t ph¦m, trß¾c hüy bö v§t ph¦m mông h°ng
		if g_PetSoul_Smash_ItemBagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_PetSoul_Smash_ItemBagIndex,0);
			g_PetSoul_Smash_ItemBagIndex = -1
		end
		PetSoul_Smash_Object:SetActionItem(theAction:GetID());
		g_PetSoul_Smash_ItemBagIndex = bagPos
		LifeAbility : Lock_Packet_Item(bagPos,1);

		--cån cÑ h°n thú ph¦m ch¤t thu hoÕch khä nh§n ðßþc mänh nhö s¯ lßþng cùng nhu c¥u Kim T® s¯ lßþng
		if(nQual == nil)then
			return
		end

		--trí nhu c¥u Kim T®
		PetSoul_Smash_Demand_Jiaozi:SetProperty("MoneyNumber", g_PetSoul_Smash_CostList[nQual].moneyCost)

		local piecesNumber = 0
		if(nQual == 3)then
			piecesNumber = PlayerPackage:LuaFnPetSoulSmashPiecesCount( bagPos)
			local nPiecesNumberBig = math.floor( piecesNumber/100)
			local nPiecesNumberSmall = math.floor( (piecesNumber - nPiecesNumberBig * 100)/10)
			
			--trí khä nh§n ðßþc mänh nhö s¯ lßþng
			local szPiecesNumber = ScriptGlobal_Format("#{SHXT_221104_13}",tostring(nPiecesNumberBig),tostring(nPiecesNumberSmall) );
			PetSoul_Smash_Explain:SetText(ScriptGlobal_Format("#{SHXT_20211230_135}",tostring(szPiecesNumber)))
			
		else
			piecesNumber = PlayerPackage:LuaFnPetSoulSmashPiecesCount( bagPos) / 20 + g_PetSoul_Smash_CostList[nQual].piecesNumber 
			--trí khä nh§n ðßþc mänh nhö s¯ lßþng
			PetSoul_Smash_Explain:SetText(ScriptGlobal_Format("#{SHXT_20211230_135}",tostring(piecesNumber)))
		end
		
		PetSoul_Smash_OK:Enable()--??????
	end
end

function PetSoul_Smash_OnHiden()
	PetSoul_Smash_StopCareObject();
	PetSoul_Smash_Close()
end

function PetSoul_Smash_Close()
	PetSoul_Smash_ItemUpdate(-1)
	this:Hide()
end

function PetSoul_Smash_On_ResetPos()
    PetSoul_Smash_Frame:SetProperty("UnifiedPosition", g_PetSoul_Smash_UnifiedPosition)
end

function PetSoul_Smash_FrameInit()
    --m£t biên vån tñ bi¬u hi®n m¾i b¡t ð¥u hoá
    PetSoul_Smash_Title:SetText("#{SHXT_20211230_131}")
    PetSoul_Smash_Info:SetText("#{SHXT_20211230_132}")
    PetSoul_Smash_Info2:SetText("#{SHXT_20211230_133}")
    --cái nút vån tñ bi¬u hi®n m¾i b¡t ð¥u hoá
    PetSoul_Smash_OK:SetText("#{SHXT_20211230_61}")
    PetSoul_Smash_Cancel:SetText("#{SHXT_20211230_63}")
    --cái nút hay không có th¬ xØ døng m¾i b¡t ð¥u hoá
	PetSoul_Smash_OK:Disable()
	--nhu c¥u Kim T® s¯ lßþng m¾i b¡t ð¥u hoá
	PetSoul_Smash_Demand_Jiaozi:SetProperty("MoneyNumber", "0")
end

--ti«n tài giao tØ  s¯ lßþng näy sinh cái m¾i
function PetSoul_Smash_MoneyUpdate()

    PetSoul_Smash_Currently_Money:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	PetSoul_Smash_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))

end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function PetSoul_Smash_BeginCareObject( objCaredId )
	g_PetSoul_Smash_NpcId = DataPool : GetNPCIDByServerID( objCaredId )
	if g_PetSoul_Smash_NpcId == -1 then
		this : Hide()
		return
	end

	this : CareObject( g_PetSoul_Smash_NpcId, 1, "PetSoul_Smash" )
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function PetSoul_Smash_StopCareObject()
	this : CareObject( g_PetSoul_Smash_NpcId, 0, "PetSoul_Smash" )
	g_PetSoul_Smash_NpcId = -1
end
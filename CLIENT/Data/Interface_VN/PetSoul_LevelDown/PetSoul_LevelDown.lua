--h°n thú phän h°n  PetSoul_LevelDown
--!!!reloadscript =PetSoul_LevelDown
local g_PetSoul_LevelDown_UnifiedPosition;

local MAX_OBJ_DISTANCE = 3.0

local g_PetSoul_LevelDown_NpcId = -1;

local g_PetSoul_LevelDown_ItemBagIndex = -1

local g_PetSoul_LevelDown_TargetId = -1

g_PetSoul_LevelDown_ChouseYuanBao = 0

function PetSoul_LevelDown_PreLoad()

	this:RegisterEvent("UI_COMMAND");

	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

    this:RegisterEvent("OBJECT_CARED_EVENT");           --?????????????????NPC???????
    
    this:RegisterEvent("UNIT_MONEY")					--????
	this:RegisterEvent("MONEYJZ_CHANGE")			    --????

	this:RegisterEvent("PETSOUL_LEVELDOWN_PUTIN_ITEM"); --????
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")			--???????
	this:RegisterEvent("RESUME_ENCHASE_GEM"); --?????
	
end

function PetSoul_LevelDown_OnLoad()
    
    g_PetSoul_LevelDown_UnifiedPosition=PetSoul_LevelDown_Frame:GetProperty("UnifiedPosition")
	
end

function PetSoul_LevelDown_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 80012705 ) then
		local bIsShow = Get_XParam_INT(0);
		if bIsShow == 1 then
			this:Show()
			
			
			g_PetSoul_LevelDown_ChouseYuanBao = 1
			PetSoul_LevelDown_Object2:SetCheck(g_PetSoul_LevelDown_ChouseYuanBao)
			OpenWindow("Packet")
        end

        if this:IsVisible() then
			g_PetSoul_LevelDown_TargetId = Get_XParam_INT( 1 )
            PetSoul_LevelDown_BeginCareObject( g_PetSoul_LevelDown_TargetId )
            PetSoul_LevelDown_FrameInit()
            PetSoul_LevelDown_MoneyUpdate()
		end

		return
	elseif event == "PETSOUL_LEVELDOWN_PUTIN_ITEM" and this:IsVisible() then
		if arg0 ~= nil then 
			PetSoul_LevelDown_ItemUpdate(tonumber(arg0))
		end

		return
	elseif( event == "RESUME_ENCHASE_GEM" and this:IsVisible() ) then
		if(arg0~=nil and tonumber(arg0) == 29) then---xml????? ??W29 
			PetSoul_LevelDown_Resume_Equip()
		end
		
		return
	elseif event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() then
		if not arg0 or tonumber(arg0) == -1 then
			return
		end
		
		if tonumber(arg0) == g_PetSoul_LevelDown_ItemBagIndex then
			PetSoul_LevelDown_ItemUpdate(-1)
		end 
		
		PetSoul_LevelDown_MoneyUpdate()--??????

		return
    elseif event == "OBJECT_CARED_EVENT" and this : IsVisible() then
		if(tonumber(arg0) ~= g_PetSoul_LevelDown_NpcId) then
			return;
		end
		
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if arg1 == "distance" and tonumber( arg2 ) > MAX_OBJ_DISTANCE or arg1 == "destroy" then
			PetSoul_LevelDown_Close()
		end

        return
    elseif event == "UNIT_MONEY" or event == "MONEYJZ_CHANGE" then
        PetSoul_LevelDown_MoneyUpdate()--???? ????
        return
    elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED"then
		PetSoul_LevelDown_On_ResetPos()
		return
	end
end

function PetSoul_LevelDown_ItemUpdate(bagPos)

	--bagPosVi -1, tö vë phäi m¾i b¡t ð¥u hoá m£t biên   ðóng cØa m£t biên  hæu ki®n l¤y ra v§t ph¦m ði®u hát th¸nh hành dùng
	if bagPos == -1 then
		--ð¬ vào v§t ph¦m lan trí Không
		PetSoul_LevelDown_Object:SetActionItem(-1)
		--mông h°ng v§t ph¦m giäi khóa
		if g_PetSoul_LevelDown_ItemBagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_PetSoul_LevelDown_ItemBagIndex,0);
			g_PetSoul_LevelDown_ItemBagIndex = -1;
		end

		PetSoul_LevelDown_Explain:SetText("#{SHXT_20211230_122}")
		PetSoul_LevelDown_NeedYuanBaoObject:SetText("#{SHXT_20211230_121}")
		PetSoul_LevelDown_Demand_Jiaozi:SetProperty("MoneyNumber", "0")

		--näy sinh cái m¾i xác nh§n cái nút
		if g_PetSoul_LevelDown_ItemBagIndex ~= -1 then
			PetSoul_LevelDown_OK:Enable()
		else
			PetSoul_LevelDown_OK:Disable()
		end
		
		return
	end
	
	--bagPosVi bình thß¶ng v§t ph¦m BagIndex, tö vë ð¬ vào v§t ph¦m
	local theAction = EnumAction( bagPos, "packageitem");
	if theAction:GetID() ~= 0 then

		--ki¬m tra hay không Vi thú h°n
		local nLevel=PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "LEVEL")
		local nBloodRank =PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "BR")
		local nBloodConcentrate =PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "BC")
		local nMaxBloodConcentrate =PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "MAXBC")
		if nLevel == nil or nBloodRank == nil or nBloodConcentrate == nil or nMaxBloodConcentrate == nil then
			PushDebugMessage("#{SHXT_20211230_124}")
			return
		end

		--phán ðoán v§t ph¦m hay không khóa lÕi  
		if PlayerPackage:IsLock(bagPos) == 1 then
			PushDebugMessage("#{SHXT_20211230_65}")
			return
		end

		--ki¬m tra thú h°n c¤p b§c hay không l¾n h½n 1
		if(nLevel <= 1)then
			PushDebugMessage("#{SHXT_20211230_125}")
			return
		end

		--mông h°ng v§t ph¦m giäi khóa
		if g_PetSoul_LevelDown_ItemBagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_PetSoul_LevelDown_ItemBagIndex,0);
			g_PetSoul_LevelDown_ItemBagIndex = -1;
		end
		g_PetSoul_LevelDown_ItemBagIndex = bagPos;
		PetSoul_LevelDown_Object:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(bagPos,1);

		local nQual=PlayerPackage:LuaFnGetPetSoulDataInBag( bagPos, "QUAL")
		local nGiveItemCount,nItemCount,nMoneyCount = Pet:LuaFnGetPetSoulLeveldownCost(nLevel,nQual)

		if(g_PetSoul_LevelDown_ChouseYuanBao == 0)then
			PetSoul_LevelDown_NeedYuanBaoObject:SetText(ScriptGlobal_Format("#{SHXT_20211230_127}",0))
			PetSoul_LevelDown_Explain:SetText(ScriptGlobal_Format("#{SHXT_20211230_123}",math.floor(tonumber(nGiveItemCount)*0.4)))
			PetSoul_LevelDown_Demand_Jiaozi:SetProperty("MoneyNumber", tostring(nMoneyCount))
		else
			PetSoul_LevelDown_NeedYuanBaoObject:SetText(ScriptGlobal_Format("#{SHXT_20211230_127}",tostring(nItemCount)))
			PetSoul_LevelDown_Explain:SetText(ScriptGlobal_Format("#{SHXT_20211230_123}",tostring(nGiveItemCount)))
			PetSoul_LevelDown_Demand_Jiaozi:SetProperty("MoneyNumber", tostring(nMoneyCount))
		end
		
	else
		--ð¬ vào v§t ph¦m lan trí Không
		PetSoul_LevelDown_Object:SetActionItem(-1)
		--mông h°ng v§t ph¦m giäi khóa
		if g_PetSoul_LevelDown_ItemBagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_PetSoul_LevelDown_ItemBagIndex,0);
			g_PetSoul_LevelDown_ItemBagIndex = -1;
		end
	end

	--näy sinh cái m¾i xác nh§n cái nút
	if g_PetSoul_LevelDown_ItemBagIndex ~= -1 then
		PetSoul_LevelDown_OK:Enable()
	else
		PetSoul_LevelDown_OK:Disable()
	end
end

function PetSoul_LevelDown_Buttons_Clicked()
	--nh¸ c¤p m§t mã  ði®n thoÕi m§t bäo ki¬m tra
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		PushDebugMessage("#{SHXT_20211230_67}")
		return
	end
	
	--hay không ð¬ vào thú h°n
	if g_PetSoul_LevelDown_ItemBagIndex < 0 then
		PushDebugMessage("#{SHXT_20211230_68}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID( 800128 )
		Set_XSCRIPT_Function_Name( "OnPetSoulLevelDown" )
		Set_XSCRIPT_Parameter(0, g_PetSoul_LevelDown_TargetId)
		Set_XSCRIPT_Parameter(1, g_PetSoul_LevelDown_ItemBagIndex)
		Set_XSCRIPT_Parameter(2, g_PetSoul_LevelDown_ChouseYuanBao)
		Set_XSCRIPT_Parameter(3, 0)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

function PetSoul_LevelDown_Resume_Equip()

	PetSoul_LevelDown_ItemUpdate(-1)
end


function PetSoul_LevelDown_Chouse_Clicked()
	if(g_PetSoul_LevelDown_ChouseYuanBao == 0)then
		g_PetSoul_LevelDown_ChouseYuanBao = 1
	elseif(g_PetSoul_LevelDown_ChouseYuanBao == 1)then
		g_PetSoul_LevelDown_ChouseYuanBao = 0
	end
	PetSoul_LevelDown_Object2:SetCheck(g_PetSoul_LevelDown_ChouseYuanBao)
	PetSoul_LevelDown_ItemUpdate(g_PetSoul_LevelDown_ItemBagIndex)
end


function PetSoul_LevelDown_OnHiden()
	PetSoul_LevelDown_StopCareObject();
	PetSoul_LevelDown_Close()
end

function PetSoul_LevelDown_Close()
	PetSoul_LevelDown_ItemUpdate(-1)
	this:Hide()
end

function PetSoul_LevelDown_On_ResetPos()
    PetSoul_LevelDown_Frame:SetProperty("UnifiedPosition", g_PetSoul_LevelDown_UnifiedPosition)
end

function PetSoul_LevelDown_FrameInit()
    --m£t biên vån tñ bi¬u hi®n m¾i b¡t ð¥u hoá
    PetSoul_LevelDown_Title:SetText("#{SHXT_20211230_118}")
    PetSoul_LevelDown_Info:SetText("#{SHXT_20211230_119}")
	PetSoul_LevelDown_Info2:SetText("#{SHXT_20211230_120}")
	PetSoul_LevelDown_Explain:SetText("#{SHXT_20211230_122}")
    --cái nút vån tñ bi¬u hi®n m¾i b¡t ð¥u hoá
    PetSoul_LevelDown_OK:SetText("#{SHXT_20211230_61}")
	PetSoul_LevelDown_Cancel:SetText("#{SHXT_20211230_63}")
    --cái nút hay không có th¬ xØ døng m¾i b¡t ð¥u hoá
    PetSoul_LevelDown_OK:Disable()
end

--ti«n tài giao tØ  s¯ lßþng näy sinh cái m¾i
function PetSoul_LevelDown_MoneyUpdate()
    PetSoul_LevelDown_Currently_Money:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	PetSoul_LevelDown_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function PetSoul_LevelDown_BeginCareObject( objCaredId )
	g_PetSoul_LevelDown_NpcId = DataPool : GetNPCIDByServerID( objCaredId )
	if g_PetSoul_LevelDown_NpcId == -1 then
		this : Hide()
		return
	end
	this : CareObject( g_PetSoul_LevelDown_NpcId, 1, "PetSoul_LevelDown" )
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function PetSoul_LevelDown_StopCareObject()
	this : CareObject( g_PetSoul_LevelDown_NpcId, 0, "PetSoul_LevelDown" )
	g_PetSoul_LevelDown_NpcId = -1
end
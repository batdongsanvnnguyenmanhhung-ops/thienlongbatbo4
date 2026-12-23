--*****************************************
-- th¥n khí tiªn giai  2022 Niên 10 nguy®t 12 ngày  15: 14: 12
--*****************************************
local g_SuperWeaponJJ_WeaponSlot;
local g_SuperWeaponJJ_WeaponIndex = -1;

local g_SuperWeaponJJ_CashCost;
local g_SuperWeaponJJ_PlayerCashJiaoZi;
local g_SuperWeaponJJ_PlayerCash;
local g_SuperWeaponJJ_Fram_UnifiedPosition;

local MAX_OBJ_DISTANCE = 3.0;
local g_ObjCared = -1;
local g_TargetServerID = -1;
local g_EquipData = ""

function SuperWeaponJJ_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("SUPERWEAPONSTARUP_PUTWEAPON");
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("ADJEST_UI_POS",false);		--	
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);	--	??????
	this:RegisterEvent("MONEY_CHANGE_EX",false);
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false);
end

function SuperWeaponJJ_OnLoad()
	g_SuperWeaponJJ_CashCost = SuperWeaponJJ_CashNum;
	g_SuperWeaponJJ_PlayerCashJiaoZi = SuperWeaponJJ_JiaoZiNum;
	g_SuperWeaponJJ_PlayerCash = SuperWeaponJJ_CashMoney;
	g_SuperWeaponJJ_WeaponSlot = SuperWeaponJJ_Item;
	g_SuperWeaponJJ_Fram_UnifiedPosition = SuperWeaponJJ_Frame:GetProperty("UnifiedPosition");
end

function SuperWeaponJJ_OnEvent(event)
	local objCared = -1--DataPool:GetCurDialogNpcId();
	if event == "UI_COMMAND" and tonumber(arg0) == 201208092 then
		g_TargetServerID = Get_XParam_INT(0);
		g_ObjCared = g_TargetServerID
		this:CareObject(g_TargetServerID, 1, "SuperWeaponJJ");
		SuperWeaponJJ_UpdataMoney()
		this:Show();
		return;
	end
	
	if event == "UI_COMMAND" and tonumber(arg0) == 201208096 then
		SuperWeaponJJ_CancleEvent();
		return;
	end

	if event == "UI_COMMAND" and tonumber(arg0) ==  201107281 and this:IsVisible() then
		if arg1 ~= nil then
			local nIndex = tonumber(arg1);
			SuperWeaponJJ_UpdataFrame(nIndex)
		end
	end

	if event == "OBJECT_CARED_EVENT" then
		if(g_ObjCared ~= objCared) then
			return;
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			SuperWeaponJJ_CancleEvent()
		end
	end

	if event == "ADJEST_UI_POS" then
		SuperWeaponJJ_ResetWindowPos();
		return
	end

	if event == "VIEW_RESOLUTION_CHANGED" then
		SuperWeaponJJ_ResetWindowPos()
		return;
	end

	if event == "MONEY_CHANGE_EX" then
		SuperWeaponJJ_UpdataMoney();
		return;
	end

	if event == "MONEYJZ_CHANGE_EX" then
		SuperWeaponJJ_UpdataMoney();
		return;
	end
end

function SuperWeaponJJ_ResetWindowPos()
	 SuperWeaponJJ_Frame:SetProperty("UnifiedPosition", g_SuperWeaponJJ_Fram_UnifiedPosition);
end

function SuperWeaponJJ_ResetSlot()
	if g_SuperWeaponJJ_WeaponIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(g_SuperWeaponJJ_WeaponIndex, 0)
		g_SuperWeaponJJ_WeaponSlot:SetActionItem(-1)
		g_SuperWeaponJJ_WeaponIndex = -1;
	end

	g_SuperWeaponJJ_CashCost:SetProperty("MoneyNumber", 0);
end

function SuperWeaponJJ_OKEvent()
	if g_SuperWeaponJJ_WeaponIndex < 0 then
		PushDebugMessage("#{SQSX_120806_34}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("DoSuperWeaponStartUpAction")
		Set_XSCRIPT_ScriptID(890009)
		Set_XSCRIPT_Parameter(0,3)
		Set_XSCRIPT_Parameter(1,g_SuperWeaponJJ_WeaponIndex)
		Set_XSCRIPT_Parameter(2,g_TargetServerID);
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

function SuperWeaponJJ_CancleEvent()
	SuperWeaponJJ_ResetSlot()

	this:CareObject(g_ObjCared, 0, "SuperWeaponJJ");
	g_ObjCared = -1;

	g_TargetServerID = -1;

	this:Hide()
end

function SuperWeaponJJ_UpdataMoney()
	--	Ngß¶i ch½i trên ngß¶i ti­n
	local nPlayerCashMoney = Player:GetData("MONEY");
	local nPlayerCashJiaoZi = Player:GetData("MONEY_JZ");
	local nMoneyCost = 0;
	if g_SuperWeaponJJ_WeaponIndex >= 0 then
		nMoneyCost = Lua_GetSuperWeaponStarUp(g_SuperWeaponJJ_WeaponIndex)
	end
	g_SuperWeaponJJ_CashCost:SetProperty("MoneyNumber", nMoneyCost);
	g_SuperWeaponJJ_PlayerCashJiaoZi:SetProperty("MoneyNumber", nPlayerCashJiaoZi);
	g_SuperWeaponJJ_PlayerCash:SetProperty("MoneyNumber", nPlayerCashMoney);

end

function SuperWeaponJJ_UpdataFrame(nIndex)

	if nIndex < 0 then
		return
	end
	local theAction = EnumAction(nIndex, "packageitem");
	if theAction:GetID() ~= 0 then
		local nByQual  = PlayerPackage:GetItemQual(nIndex)
		local nStarNum = math.floor(nByQual / 10);
		local nFit = math.mod(nByQual, 10);
		
		

		if nByQual > 80 then
			PushDebugMessage("#{SQSX_120806_61}")
			return
		end


		--	Ki¬m tra ðo lß¶ng v§t ph¦m c¤p b§c
		local nEquipLevel = LifeAbility : Get_Equip_Level(nIndex);
		if nEquipLevel ~= 86 and nEquipLevel ~= 96 and nEquipLevel ~= 102 then
			PushDebugMessage("#{SQSX_120806_32}")
			return
		end
		
		--	Ki¬m tra ðo lß¶ng v§t ph¦m tinh c¤p (ph¦m ch¤t)
		if nByQual > 80 then
			PushDebugMessage("#{SQSX_120806_61}")
			return
		end
		if nFit ~= 9 then
			PushDebugMessage("#{SQSX_120806_32}")
			return
		end
		local nCashCount = Lua_GetSuperWeaponStarUp(nIndex,nStarNum)
		--	Ngß¶i ch½i trên ngß¶i ti­n
		local nPlayerCashMoney = Player:GetData("MONEY");
		local nPlayerCashJiaoZi = Player:GetData("MONEY_JZ");

		g_SuperWeaponJJ_CashCost:SetProperty("MoneyNumber", nCashCount);
		g_SuperWeaponJJ_PlayerCashJiaoZi:SetProperty("MoneyNumber", nPlayerCashJiaoZi);
		g_SuperWeaponJJ_PlayerCash:SetProperty("MoneyNumber", nPlayerCashMoney);
		
		if g_SuperWeaponJJ_WeaponIndex > -1 then
			LifeAbility:Lock_Packet_Item(g_SuperWeaponJJ_WeaponIndex, 0);
		end
		g_SuperWeaponJJ_WeaponSlot:SetActionItem(theAction:GetID());
		g_SuperWeaponJJ_WeaponIndex = nIndex;
		LifeAbility:Lock_Packet_Item(g_SuperWeaponJJ_WeaponIndex, 1);
	end
end

function Lua_GetSuperWeaponStarUp(nIndex,Qual)
	local nSuperWeaponJJ = {
	{86,6,280000,1,30505827,30505828},
	{86,7,350000,1,30505829,30505830},
	{96,6,280000,1,30505827,30505828},
	{96,7,350000,1,30505829,30505830},
	{102,6,280000,1,30505827,30505828},
	{102,7,350000,1,30505829,30505830},
	{86,8,-1,-1,-1,-1},
	{96,8,-1,-1,-1,-1},
	{102,8,-1,-1,-1,-1},
	}
	local nEquipLevel = LifeAbility : Get_Equip_Level(nIndex);
	local nMoneyCost,nMaterialNum,nMaterialID_1,nMaterialID_2 = -1,-1,-1,-1
	for i = 1,table.getn(nSuperWeaponJJ) do
		if nSuperWeaponJJ[i][1] == nEquipLevel and nSuperWeaponJJ[i][2] == Qual then
			nMoneyCost = nSuperWeaponJJ[i][3]
			nMaterialNum = nSuperWeaponJJ[i][4]
			nMaterialID_1 = nSuperWeaponJJ[i][5]
			nMaterialID_2 = nSuperWeaponJJ[i][6]
		end
	end
	return nMoneyCost,nMaterialNum,nMaterialID_1,nMaterialID_2
end
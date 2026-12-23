--[BUILD 2019-6-13 16: 11: 48  Tiêu Dao TØ  QQ857904341]
--th¥n khí vë ngoài ð±i m¾i
local g_SuperWeaponChange_WeaponSlot;
local g_SuperWeaponChange_WeaponIndex = -1;

local g_SuperWeaponChange_CashCost;
local g_SuperWeaponChange_PlayerCashJiaoZi;
local g_SuperWeaponChange_PlayerCash;

local g_SuperWeaponChange_Fram_UnifiedPosition;

local MAX_OBJ_DISTANCE = 3.0;
local g_ObjCared = -1;
local g_EquipData = "";

function SuperWeaponChange_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("SUPERWEAPONVIRSUAL_PUTWEAPON");
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("ADJEST_UI_POS",false);		--	
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);	--	??????
	this:RegisterEvent("UNIT_MONEY",false);
	this:RegisterEvent("MONEYJZ_CHANGE",false);
end

function SuperWeaponChange_OnLoad()
	g_SuperWeaponChange_CashCost = SuperWeaponChange_CashNum;
	g_SuperWeaponChange_PlayerCashJiaoZi = SuperWeaponChange_JiaoZiNum;
	g_SuperWeaponChange_PlayerCash = SuperWeaponChange_CashMoney;
	g_SuperWeaponChange_WeaponSlot = SuperWeaponChange_Item;
	g_SuperWeaponChange_Fram_UnifiedPosition = SuperWeaponChange_Frame:GetProperty("UnifiedPosition");
end

function SuperWeaponChange_OnEvent(event)
	local objCared = -1--DataPool:GetCurDialogNpcId();

	if event == "UI_COMMAND" and tonumber(arg0) == 201208091 then
		g_ObjCared = Get_XParam_INT(0);--objCared
		this:CareObject(g_ObjCared, 1, "SuperWeaponChange");
		SuperWeaponChange_UpdataMoney()
		this:Show()
		return
	end

	if event == "UI_COMMAND" and tonumber(arg0) ==  201107281 and this:IsVisible() then
		if arg1 ~= nil then
			local nIndex = tonumber(arg1)
			SuperWeaponChange_UpDataFrame(nIndex)
		end
	end

	if event == "OBJECT_CARED_EVENT" then
		if (g_ObjCared ~= objCared) then
			return;
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE or arg1=="destroy") then
			SuperWeaponChange_CancleEvent()
		end
	end

	if event == "ADJEST_UI_POS" then
		SuperWeaponChange_ResetWindowPos();
		return
	end

	if event == "VIEW_RESOLUTION_CHANGED" then
		SuperWeaponChange_ResetWindowPos()
		return;
	end

	if event == "UNIT_MONEY" then
		SuperWeaponChange_UpdataMoney();
		return;
	end

	if event == "MONEYJZ_CHANGE" then
		SuperWeaponChange_UpdataMoney();
		return;
	end
end

function SuperWeaponChange_ResetWindowPos()
	SuperWeaponChange_Frame:SetProperty("UnifiedPosition", g_SuperWeaponChange_Fram_UnifiedPosition);
end

function SuperWeaponChange_ResetSlot()
	if g_SuperWeaponChange_WeaponIndex > -1 then
		LifeAbility:Lock_Packet_Item(g_SuperWeaponChange_WeaponIndex, 0);
		g_SuperWeaponChange_WeaponSlot:SetActionItem(-1);
		g_SuperWeaponChange_WeaponIndex = -1;
	end
	
	g_SuperWeaponChange_CashCost:SetProperty("MoneyNumber", 0);
end

function SuperWeaponChange_OKEvent()
	if g_SuperWeaponChange_WeaponIndex < 0 then
		PushDebugMessage("#{SQSX_120806_41}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("DoSuperWeaponStartUpAction")
		Set_XSCRIPT_ScriptID(890009)
		Set_XSCRIPT_Parameter(0, 4)
		Set_XSCRIPT_Parameter(1, g_SuperWeaponChange_WeaponIndex)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()

	SuperWeaponChange_ResetSlot()
	SuperWeaponChange_UpdataMoney()
end

function SuperWeaponChange_CancleEvent()
	SuperWeaponChange_ResetSlot()

	this:CareObject(g_ObjCared, 0, "SuperWeaponChange");
	g_ObjCared = -1;

	this:Hide();
end

function SuperWeaponChange_UpdataMoney()
	--	Ngß¶i ch½i trên ngß¶i ti­n
	local nPlayerCashMoney = Player:GetData("MONEY");
	local nPlayerCashJiaoZi = Player:GetData("MONEY_JZ");
	g_SuperWeaponChange_PlayerCashJiaoZi:SetProperty("MoneyNumber", nPlayerCashJiaoZi);
	g_SuperWeaponChange_PlayerCash:SetProperty("MoneyNumber", nPlayerCashMoney);
end

function SuperWeaponChange_UpDataFrame(nIndex)
	if nIndex < 0 then
		return
	end

	local theAction = EnumAction(nIndex, "packageitem");
	if theAction:GetID() ~= 0 then
		g_EquipData = SuperTooltips:GetAuthorInfo()
		local nByQual,nCanEnsoul,nFit,nStarNum = Lua_GetSuperWeaponQual(g_EquipData);
		if nStarNum ~= 8 then
			PushDebugMessage("#{SQSX_120806_41}")
			return
		end

		local nPlayerCashMoney = Player:GetData("MONEY");
		local nPlayerCashJiaoZi = Player:GetData("MONEY_JZ");

		g_SuperWeaponChange_CashCost:SetProperty("MoneyNumber", 100000);
		g_SuperWeaponChange_PlayerCashJiaoZi:SetProperty("MoneyNumber", nPlayerCashJiaoZi);
		g_SuperWeaponChange_PlayerCash:SetProperty("MoneyNumber", nPlayerCashMoney);

		if g_SuperWeaponChange_WeaponIndex > -1 then
			LifeAbility:Lock_Packet_Item(g_SuperWeaponChange_WeaponIndex, 0);
		end
		g_SuperWeaponChange_WeaponSlot:SetActionItem(theAction:GetID());
		g_SuperWeaponChange_WeaponIndex = nIndex;
		LifeAbility:Lock_Packet_Item(g_SuperWeaponChange_WeaponIndex, 1);
	end
end
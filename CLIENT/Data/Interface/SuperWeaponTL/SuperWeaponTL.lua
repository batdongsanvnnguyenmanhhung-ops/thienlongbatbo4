--********************************************
-- th•n khÌ thÙng linh  2022 NiÍn 10 nguyÆt 10 ng‡y  21: 41: 42
--********************************************
local g_SuperWeaponTL_WeaponSlot;
local g_SuperWeaponTL_MaterialSlot;
local g_SuperWeaponTL_WeaponIndex = -1;
local g_SuperWeaponTL_MaterialIndex = -1;

local g_SuperWeaponTL_Fram_UnifiedPosition;
local g_SuperWeaponTL_CashCost;
local g_SuperWeaponTL_PlayerCashJiaozi;
local g_SuperWeaponTL_PlayerCash;

local MAX_OBJ_DISTANCE = 3.0;
local g_ObjCared = -1;
local g_TargetServerID = -1;
local g_EquipData = ""

function SuperWeaponTL_PreLoad()
	this:RegisterEvent("UI_COMMAND");		--	????
	this:RegisterEvent("SUPERWEAPONENSOUL_PUTWEAPON");		--	????
	this:RegisterEvent("SUPERWEAPONENSOUL_PUTMATERIAL");		--	????
	this:RegisterEvent("ADJEST_UI_POS",false);		--	
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);	--	??????
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("MONEY_CHANGE_EX",false);
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false);
end

function SuperWeaponTL_OnLoad()
	g_SuperWeaponTL_WeaponSlot = SuperWeaponTL_Item1;
	g_SuperWeaponTL_MaterialSlot = SuperWeaponTL_Item2;
	g_SuperWeaponTL_CashCost = SuperWeaponTL_CashNum;
	g_SuperWeaponTL_PlayerCashJiaozi = SuperWeaponTL_JiaoZiNum;
	g_SuperWeaponTL_PlayerCash = SuperWeaponTL_CashMoney;
	g_SuperWeaponTL_Fram_UnifiedPosition = SuperWeaponTL_Frame:GetProperty("UnifiedPosition");
end

function SuperWeaponTL_OnEvent(event)
	local objCared = -1
	if event == "UI_COMMAND" and tonumber(arg0) == 201208094 then
		g_TargetServerID = Get_XParam_INT(0);
		g_ObjCared = g_TargetServerID
		this:CareObject(g_TargetServerID, 1, "SuperWeaponTL");
		SuperWeaponTL_UpdataFrame();
		this:Show();
		return;
	end
	
	if event == "UI_COMMAND" and tonumber(arg0) == 201208095 then
		--	–Ûng cÿa cÿa s±
		SuperWeaponTL_CancleEvent();
		return;
	end
	
	if event == "UI_COMMAND" and tonumber(arg0) ==  201107281 and this:IsVisible() then
		if arg1 ~= nil then
			local nPos = tonumber(arg1)
			local nSlot = -1
			local nItemID = PlayerPackage:GetItemTableIndex(nPos)
			if nItemID >= 20000000 then
				nSlot = 5
			else
				nSlot = 4
			end
			local nIndex = tonumber(nPos)
			SuperWeaponTL_UpDataSlot(nSlot, nIndex)
			return;
		end
		return;
	end

	if event == "SUPERWEAPONENSOUL_PUTMATERIAL" then
		if arg0 ~= nil then
			local nSlot = tonumber(arg0)
			local nIndex = tonumber(arg1)
			SuperWeaponTL_UpDataSlot(nSlot, nIndex)
			return;
		end
		return;
	end

	if event == "OBJECT_CARED_EVENT" then
		if(g_ObjCared ~= objCared) then
			return;
		end

		--n™u c˘ng NPCkho‰ng c·ch læn hΩn nh§t ∏nh kho‰ng c·ch ho£c l‡ b∏ xÛa bˆ, tÒ µng Ûng cÿa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			SuperWeaponTL_CancleEvent();
		end
	end

	if event == "ADJEST_UI_POS" then
		SuperWeaponTL_ResetWindowPos();
		return
	end

	if event == "VIEW_RESOLUTION_CHANGED" then
		SuperWeaponTL_ResetWindowPos()
		return;
	end

	if event == "MONEY_CHANGE_EX" then
		SuperWeaponTL_UpdataFrame();
		return;
	end

	if event == "MONEYJZ_CHANGE_EX" then
		SuperWeaponTL_UpdataFrame();
		return;
	end
end

function SuperWeaponTL_UpdataFrame()
	--	Ngﬂ∂i chΩi trÍn ngﬂ∂i ti≠n
	local nPlayerCashMoney = Player:GetData("MONEY");
	local nPlayerCashJiaoZi = Player:GetData("MONEY_JZ")
	if g_SuperWeaponTL_WeaponIndex < 0 then
		g_SuperWeaponTL_CashCost:SetProperty("MoneyNumber", 0);
	end
	g_SuperWeaponTL_PlayerCash:SetProperty("MoneyNumber", nPlayerCashMoney);
	g_SuperWeaponTL_PlayerCashJiaozi:SetProperty("MoneyNumber", nPlayerCashJiaoZi);
end

function SuperWeaponTL_UpDataSlot(nSlot, nIndex)
	
	if nSlot ~= 4 and nSlot ~= 5 then
		return
	end

	if nIndex < 0 then
		return
	end

	local theAction = EnumAction(nIndex, "packageitem");

	if nSlot == 4 then
		if theAction:GetID() ~= 0 then
			g_EquipData = SuperTooltips:GetAuthorInfo()
			local nByQual = PlayerPackage:GetItemQual(nIndex)
			if  nByQual >= 60  then
				PushDebugMessage("#{SQSX_120806_11}")
				return
			end
			if nByQual > 80 then
				PushDebugMessage("#{SQSX_120806_61}")
				return
			end
			
			if nByQual == 5 then
				PushDebugMessage("#{SQSX_120806_62}")
				return
			end

			if g_SuperWeaponTL_WeaponIndex ~= -1 then
				LifeAbility : Lock_Packet_Item(g_SuperWeaponTL_WeaponIndex, 0)
			end
			--	Ngﬂ∂i chΩi trÍn ngﬂ∂i ti≠n
			local nPlayerCashMoney = Player:GetData("MONEY");
			local nPlayerCashJiaoZi = Player:GetData("MONEY_JZ")

			g_SuperWeaponTL_WeaponSlot:SetActionItem(theAction:GetID())
			g_SuperWeaponTL_WeaponIndex = nIndex
			LifeAbility : Lock_Packet_Item(g_SuperWeaponTL_WeaponIndex, 1)
			local _,_,nCashCost = Lua_GetSuperWeaponEnsoul(g_SuperWeaponTL_WeaponIndex)
			g_SuperWeaponTL_CashCost:SetProperty("MoneyNumber", nCashCost);
			g_SuperWeaponTL_PlayerCash:SetProperty("MoneyNumber", nPlayerCashMoney);
			g_SuperWeaponTL_PlayerCashJiaozi:SetProperty("MoneyNumber", nPlayerCashJiaoZi);
		end
	elseif nSlot == 5 then
		if theAction:GetID() ~= 0 then
			if g_SuperWeaponTL_WeaponIndex < 0 then
				PushDebugMessage("#{SQSX_120806_12}")
				return
			end
			
			local nItemID = PlayerPackage:GetItemTableIndex(nIndex)
			if nItemID ~= 30505818 then
				PushDebugMessage("#{SQSX_120806_13}")
				return
			end

			if g_SuperWeaponTL_MaterialIndex ~= -1 then
				LifeAbility : Lock_Packet_Item(g_SuperWeaponTL_MaterialIndex, 0)
			end

			g_SuperWeaponTL_MaterialSlot:SetActionItem(theAction:GetID())
			g_SuperWeaponTL_MaterialIndex = nIndex
			LifeAbility : Lock_Packet_Item(g_SuperWeaponTL_MaterialIndex, 1)	
		end
	end
end

function SuperWeaponTL_ResetActionSlot(nIndex)
	if nIndex < 4 or nIndex > 5 then
		return
	end

	if this:IsVisible() then
		if nIndex == 4 then
			g_SuperWeaponTL_WeaponSlot:SetActionItem(-1)
			LifeAbility : Lock_Packet_Item(g_SuperWeaponTL_WeaponIndex, 0);
			g_SuperWeaponTL_WeaponIndex = -1;
		elseif nIndex == 5 then
			g_SuperWeaponTL_MaterialSlot:SetActionItem(-1)
			LifeAbility : Lock_Packet_Item(g_SuperWeaponTL_MaterialIndex, 0);
			g_SuperWeaponTL_MaterialIndex = -1;		
		end
	end

	SuperWeaponTL_UpdataFrame()
end
function SuperWeaponTL_OkEvent()
	if g_SuperWeaponTL_WeaponIndex < 0 then
		PushDebugMessage("#{SQSX_120806_12}")
		return
	end

	if g_SuperWeaponTL_MaterialIndex < 0 then
		strWeaponName = LuaFnGetItemNameEx(g_SuperWeaponTL_WeaponIndex)
		strMaterialName = LuaFnGetItemName(Lua_GetSuperWeaponEnsoul(g_SuperWeaponTL_WeaponIndex))
		PushDebugMessage(string.format("MuØn Vi %s#HTi™n h‡nh thÙng linh, c•n ¨ v‡o %s#Hc·i %s#H.",strWeaponName, 1, strMaterialName))
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("DoSuperWeaponStartUpAction")
		Set_XSCRIPT_ScriptID(890009)
		Set_XSCRIPT_Parameter(0,1)
		Set_XSCRIPT_Parameter(1,g_SuperWeaponTL_WeaponIndex)
		Set_XSCRIPT_Parameter(2,g_SuperWeaponTL_MaterialIndex)
		Set_XSCRIPT_Parameter(3,g_TargetServerID)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
	
	SuperWeaponTL_UpdataFrame();
end

function SuperWeaponTL_CancleEvent()
	g_SuperWeaponTL_CashCost:SetProperty("MoneyNumber", 0);

	if g_SuperWeaponTL_WeaponIndex ~= -1 then
		g_SuperWeaponTL_WeaponSlot:SetActionItem(-1)
		LifeAbility : Lock_Packet_Item(g_SuperWeaponTL_WeaponIndex, 0);
		g_SuperWeaponTL_WeaponIndex = -1;
	end

	if g_SuperWeaponTL_MaterialIndex ~= -1 then
		g_SuperWeaponTL_MaterialSlot:SetActionItem(-1)
		LifeAbility : Lock_Packet_Item(g_SuperWeaponTL_MaterialIndex, 0);
		g_SuperWeaponTL_MaterialIndex = -1;
	end

	this:CareObject(g_ObjCared, 0, "SuperWeaponTL");
	g_ObjCared = -1;

	g_TargetServerID = -1;

	this:Hide()
end

function Lua_GetSuperWeaponEnsoul(nPos)
	local nSuperWeaponTL = {
		[10300006] = {30505818,1,30000},
		[10301000] = {30505818,1,30000},
		[10301198] = {30505818,1,30000},
		[10302006] = {30505818,1,30000},
		[10302008] = {30505818,1,30000},
		[10302010] = {30505818,1,30000},
		[10303000] = {30505818,1,30000},
		[10304006] = {30505818,1,30000},
		[10304008] = {30505818,1,30000},
		[10305006] = {30505818,1,30000},
		[10305008] = {30505818,1,30000},
		[10300007] = {30505818,1,40000},
		[10301001] = {30505818,1,40000},
		[10301199] = {30505818,1,40000},
		[10302007] = {30505818,1,40000},
		[10302009] = {30505818,1,40000},
		[10302011] = {30505818,1,40000},
		[10303001] = {30505818,1,40000},
		[10304007] = {30505818,1,40000},
		[10304009] = {30505818,1,40000},
		[10305007] = {30505818,1,40000},
		[10305009] = {30505818,1,40000},
		[10300103] = {30505818,1,50000},
		[10300104] = {30505818,1,50000},
		[10300105] = {30505818,1,50000},
		[10300106] = {30505818,1,50000},
		[10300107] = {30505818,1,50000},
		[10300108] = {30505818,1,50000},
		[10300109] = {30505818,1,50000},
		[10300110] = {30505818,1,50000},
		[10300111] = {30505818,1,50000},
		[10301103] = {30505818,1,50000},
		[10301104] = {30505818,1,50000},
		[10301105] = {30505818,1,50000},
		[10301106] = {30505818,1,50000},
		[10301107] = {30505818,1,50000},
		[10301108] = {30505818,1,50000},
		[10301109] = {30505818,1,50000},
		[10301110] = {30505818,1,50000},
		[10301111] = {30505818,1,50000},
		[10301203] = {30505818,1,50000},
		[10301204] = {30505818,1,50000},
		[10301205] = {30505818,1,50000},
		[10301206] = {30505818,1,50000},
		[10301207] = {30505818,1,50000},
		[10301208] = {30505818,1,50000},
		[10301209] = {30505818,1,50000},
		[10301210] = {30505818,1,50000},
		[10301211] = {30505818,1,50000},
		[10302103] = {30505818,1,50000},
		[10302104] = {30505818,1,50000},
		[10302105] = {30505818,1,50000},
		[10302106] = {30505818,1,50000},
		[10302107] = {30505818,1,50000},
		[10302108] = {30505818,1,50000},
		[10302109] = {30505818,1,50000},
		[10302110] = {30505818,1,50000},
		[10302111] = {30505818,1,50000},
		[10302203] = {30505818,1,50000},
		[10302204] = {30505818,1,50000},
		[10302205] = {30505818,1,50000},
		[10302206] = {30505818,1,50000},
		[10302207] = {30505818,1,50000},
		[10302208] = {30505818,1,50000},
		[10302209] = {30505818,1,50000},
		[10302210] = {30505818,1,50000},
		[10302211] = {30505818,1,50000},
		[10303103] = {30505818,1,50000},
		[10303104] = {30505818,1,50000},
		[10303105] = {30505818,1,50000},
		[10303106] = {30505818,1,50000},
		[10303107] = {30505818,1,50000},
		[10303108] = {30505818,1,50000},
		[10303109] = {30505818,1,50000},
		[10303110] = {30505818,1,50000},
		[10303111] = {30505818,1,50000},
		[10303203] = {30505818,1,50000},
		[10303204] = {30505818,1,50000},
		[10303205] = {30505818,1,50000},
		[10303206] = {30505818,1,50000},
		[10303207] = {30505818,1,50000},
		[10303208] = {30505818,1,50000},
		[10303209] = {30505818,1,50000},
		[10303210] = {30505818,1,50000},
		[10303211] = {30505818,1,50000},
		[10304103] = {30505818,1,50000},
		[10304104] = {30505818,1,50000},
		[10304105] = {30505818,1,50000},
		[10304106] = {30505818,1,50000},
		[10304107] = {30505818,1,50000},
		[10304108] = {30505818,1,50000},
		[10304109] = {30505818,1,50000},
		[10304110] = {30505818,1,50000},
		[10304111] = {30505818,1,50000},
		[10305103] = {30505818,1,50000},
		[10305104] = {30505818,1,50000},
		[10305105] = {30505818,1,50000},
		[10305106] = {30505818,1,50000},
		[10305107] = {30505818,1,50000},
		[10305108] = {30505818,1,50000},
		[10305109] = {30505818,1,50000},
		[10305110] = {30505818,1,50000},
		[10305111] = {30505818,1,50000},
		[10305203] = {30505818,1,50000},
		[10305204] = {30505818,1,50000},
		[10305205] = {30505818,1,50000},
		[10305206] = {30505818,1,50000},
		[10305207] = {30505818,1,50000},
		[10305208] = {30505818,1,50000},
		[10305209] = {30505818,1,50000},
		[10305210] = {30505818,1,50000},
		[10305211] = {30505818,1,50000},
		[10306006] = {30505818,1,50000},
		[10306007] = {30505818,1,50000},
		[10306015] = {30505818,1,50000},
		[10306016] = {30505818,1,50000},
		[10306017] = {30505818,1,50000},
		[10306018] = {30505818,1,50000},
		[10306019] = {30505818,1,50000},
		[10306020] = {30505818,1,50000},
		[10306021] = {30505818,1,50000},
		[10306022] = {30505818,1,50000},
		[10306023] = {30505818,1,50000},
		[10307006] = {30505818,1,50000},
		[10307007] = {30505818,1,50000},
		[10307015] = {30505818,1,50000},
		[10307016] = {30505818,1,50000},
		[10307017] = {30505818,1,50000},
		[10307018] = {30505818,1,50000},
		[10307019] = {30505818,1,50000},
		[10307020] = {30505818,1,50000},
		[10307021] = {30505818,1,50000},
		[10307022] = {30505818,1,50000},
		[10307023] = {30505818,1,50000},
		
		[10306012] = {30505818,1,50000},
		[10306013] = {30505818,1,50000},
		[10306014] = {30505818,1,50000},
		[10307012] = {30505818,1,50000},
		[10307013] = {30505818,1,50000},
		[10307014] = {30505818,1,50000},
		[10308012] = {30505818,1,50000},
		[10308013] = {30505818,1,50000},
		[10308014] = {30505818,1,50000},
		[10309012] = {30505818,1,50000},
		[10309013] = {30505818,1,50000},
		[10309014] = {30505818,1,50000},
		[10310012] = {30505818,1,50000},
		[10310013] = {30505818,1,50000},
		[10310014] = {30505818,1,50000},
		
		[10300413] = {-1,0,2880000},
		[10300414] = {-1,0,2880000},
		[10300415] = {-1,0,2880000},
		[10300416] = {-1,0,2880000},
		[10300417] = {-1,0,2880000},
		[10300418] = {-1,0,2880000},
		[10300419] = {-1,0,2880000},
		[10300420] = {-1,0,2880000},
		[10300421] = {-1,0,2880000},
		[10301426] = {-1,0,2880000},
		[10301427] = {-1,0,2880000},
		[10301428] = {-1,0,2880000},
		[10301429] = {-1,0,2880000},
		[10301430] = {-1,0,2880000},
		[10301431] = {-1,0,2880000},
		[10301432] = {-1,0,2880000},
		[10301433] = {-1,0,2880000},
		[10301434] = {-1,0,2880000},
		[10301435] = {-1,0,2880000},
		[10301436] = {-1,0,2880000},
		[10301437] = {-1,0,2880000},
		[10301438] = {-1,0,2880000},
		[10301439] = {-1,0,2880000},
		[10301440] = {-1,0,2880000},
		[10301441] = {-1,0,2880000},
		[10301442] = {-1,0,2880000},
		[10301443] = {-1,0,2880000},
		[10302430] = {-1,0,2880000},
		[10302431] = {-1,0,2880000},
		[10302432] = {-1,0,2880000},
		[10302433] = {-1,0,2880000},
		[10302434] = {-1,0,2880000},
		[10302435] = {-1,0,2880000},
		[10302436] = {-1,0,2880000},
		[10302437] = {-1,0,2880000},
		[10302438] = {-1,0,2880000},
		[10302439] = {-1,0,2880000},
		[10302440] = {-1,0,2880000},
		[10302441] = {-1,0,2880000},
		[10302442] = {-1,0,2880000},
		[10302443] = {-1,0,2880000},
		[10302444] = {-1,0,2880000},
		[10302445] = {-1,0,2880000},
		[10302446] = {-1,0,2880000},
		[10302447] = {-1,0,2880000},
		[10303422] = {-1,0,2880000},
		[10303423] = {-1,0,2880000},
		[10303424] = {-1,0,2880000},
		[10303425] = {-1,0,2880000},
		[10303426] = {-1,0,2880000},
		[10303427] = {-1,0,2880000},
		[10303428] = {-1,0,2880000},
		[10303429] = {-1,0,2880000},
		[10303430] = {-1,0,2880000},
		[10303431] = {-1,0,2880000},
		[10303432] = {-1,0,2880000},
		[10303433] = {-1,0,2880000},
		[10303434] = {-1,0,2880000},
		[10303435] = {-1,0,2880000},
		[10303436] = {-1,0,2880000},
		[10303437] = {-1,0,2880000},
		[10303438] = {-1,0,2880000},
		[10303439] = {-1,0,2880000},
		[10304417] = {-1,0,2880000},
		[10304418] = {-1,0,2880000},
		[10304419] = {-1,0,2880000},
		[10304420] = {-1,0,2880000},
		[10304421] = {-1,0,2880000},
		[10304422] = {-1,0,2880000},
		[10304423] = {-1,0,2880000},
		[10304424] = {-1,0,2880000},
		[10304425] = {-1,0,2880000},
		[10305426] = {-1,0,2880000},
		[10305427] = {-1,0,2880000},
		[10305428] = {-1,0,2880000},
		[10305429] = {-1,0,2880000},
		[10305430] = {-1,0,2880000},
		[10305431] = {-1,0,2880000},
		[10305432] = {-1,0,2880000},
		[10305433] = {-1,0,2880000},
		[10305434] = {-1,0,2880000},
		[10305435] = {-1,0,2880000},
		[10305436] = {-1,0,2880000},
		[10305437] = {-1,0,2880000},
		[10305438] = {-1,0,2880000},
		[10305439] = {-1,0,2880000},
		[10305440] = {-1,0,2880000},
		[10305441] = {-1,0,2880000},
		[10305442] = {-1,0,2880000},
		[10305443] = {-1,0,2880000},
		[10306033] = {-1,0,2880000},
		[10306034] = {-1,0,2880000},
		[10306035] = {-1,0,2880000},
		[10306036] = {-1,0,2880000},
		[10306037] = {-1,0,2880000},
		[10306038] = {-1,0,2880000},
		[10306039] = {-1,0,2880000},
		[10306040] = {-1,0,2880000},
		[10306041] = {-1,0,2880000},
		[10307033] = {-1,0,2880000},
		[10307034] = {-1,0,2880000},
		[10307035] = {-1,0,2880000},
		[10307036] = {-1,0,2880000},
		[10307037] = {-1,0,2880000},
		[10307038] = {-1,0,2880000},
		[10307039] = {-1,0,2880000},
		[10307040] = {-1,0,2880000},
		[10307041] = {-1,0,2880000},
		--2019-12-8 19: 51: 07  TiÍu Dao Tÿ  –‡o Hoa –‰o th•n khÌ m∑ ra
		[10308006] = {30505818,1,50000},
		[10308007] = {30505818,1,50000},
		[10308015] = {30505818,1,50000},
		[10308016] = {30505818,1,50000},
		[10308017] = {30505818,1,50000},
		[10308018] = {30505818,1,50000},
		[10308019] = {30505818,1,50000},
		[10308020] = {30505818,1,50000},
		[10308021] = {30505818,1,50000},
		[10308022] = {30505818,1,50000},
		[10308023] = {30505818,1,50000},
		[10308033] = {-1,0,2880000},
		[10308034] = {-1,0,2880000},
		[10308035] = {-1,0,2880000},
		[10308036] = {-1,0,2880000},
		[10308037] = {-1,0,2880000},
		[10308038] = {-1,0,2880000},
		[10308039] = {-1,0,2880000},
		[10308040] = {-1,0,2880000},
		[10308041] = {-1,0,2880000},
				--tuyÆt tÏnh cØc
		[10309006] = {30505818,1,50000},
		[10309007] = {30505818,1,50000},
		[10309015] = {30505818,1,50000},
		[10309016] = {30505818,1,50000},
		[10309017] = {30505818,1,50000},
		[10309018] = {30505818,1,50000},
		[10309019] = {30505818,1,50000},
		[10309020] = {30505818,1,50000},
		[10309021] = {30505818,1,50000},
		[10309022] = {30505818,1,50000},
		[10309023] = {30505818,1,50000},
		[10309033] = {-1,0,2880000},
		[10309034] = {-1,0,2880000},
		[10309035] = {-1,0,2880000},
		[10309036] = {-1,0,2880000},
		[10309037] = {-1,0,2880000},
		[10309038] = {-1,0,2880000},
		[10309039] = {-1,0,2880000},
		[10309040] = {-1,0,2880000},
		[10309041] = {-1,0,2880000},
						--·c nh‚n cØc
		[10310006] = {30505818,1,50000},
		[10310007] = {30505818,1,50000},
		[10310015] = {30505818,1,50000},
		[10310016] = {30505818,1,50000},
		[10310017] = {30505818,1,50000},
		[10310018] = {30505818,1,50000},
		[10310019] = {30505818,1,50000},
		[10310020] = {30505818,1,50000},
		[10310021] = {30505818,1,50000},
		[10310022] = {30505818,1,50000},
		[10310023] = {30505818,1,50000},
		[10310033] = {-1,0,2880000},
		[10310034] = {-1,0,2880000},
		[10310035] = {-1,0,2880000},
		[10310036] = {-1,0,2880000},
		[10310037] = {-1,0,2880000},
		[10310038] = {-1,0,2880000},
		[10310039] = {-1,0,2880000},
		[10310040] = {-1,0,2880000},
		[10310041] = {-1,0,2880000},
	}
	local nItemID = PlayerPackage:GetItemTableIndex(nPos)
	local nMaterialID,nMaterialNum,nCashCost = 0,0,0
	if nSuperWeaponTL[nItemID] ~= nil then
		nMaterialID = nSuperWeaponTL[nItemID][1]
		nMaterialNum = nSuperWeaponTL[nItemID][2]
		nCashCost = nSuperWeaponTL[nItemID][3]
	end
	return nMaterialID,nMaterialNum,nCashCost
	
end

function SuperWeaponTL_ResetWindowPos()
	 SuperWeaponTL_Frame:SetProperty("UnifiedPosition", g_SuperWeaponTL_Fram_UnifiedPosition);
end
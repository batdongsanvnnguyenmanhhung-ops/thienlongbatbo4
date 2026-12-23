--***********************************
-- th¥n khí phù hþp  2022 Niên 10 nguy®t 12 ngày  10: 06: 30
--***********************************
local g_SuperWeaponQH_WeaponIndex = -1;	--	??????????
local g_SuperWeaponQH_Slot;		--	?????
local g_SuperWeaponQH_CashCost;
local g_SuperWeaponQH_PlayerCashJiaoZi;
local g_SuperWeaponQH_PlayerCash;

local g_SuperWeaponQH_FitText;
local g_SuperWeaponQH_FitMaterialName;
local g_SuperWeaponQH_MaterialCostText;
local g_SuperWeaponQH_UnifiedPos;

local MAX_OBJ_DISTANCE = 3.0;
local g_ObjCared = -1;
local g_TargetServerID = -1
local g_MaterialNum = -1
local g_EquipData = ""

function SuperWeaponQH_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("SUPERWEAPONADVANCE_PUTWEAPON");
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("ADJEST_UI_POS",false);		--	
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);	--	??????
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("MONEY_CHANGE_EX",false);
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false);
end

function SuperWeaponQH_OnLoad()
	g_SuperWeaponQH_Slot = SuperWeaponQH_Item;
	g_SuperWeaponQH_CashCost = SuperWeaponQH_CashNum;
	g_SuperWeaponQH_PlayerCashJiaoZi = SuperWeaponQH_JiaoZiNum;
	g_SuperWeaponQH_PlayerCash = SuperWeaponQH_CashMoney;
	g_SuperWeaponQH_FitText = SuperWeaponQH_Explain6;
	g_SuperWeaponQH_FitMaterialName = SuperWeaponQH_Explain7;
	g_SuperWeaponQH_MaterialCostText = SuperWeaponQH_Explain8;
	g_SuperWeaponQH_UnifiedPos = SuperWeaponQH_Frame:GetProperty("UnifiedPosition");
end

function SuperWeaponQH_OnEvent(event)
	local objCared = -1--DataPool:GetCurDialogNpcId();
	if event == "UI_COMMAND" and tonumber(arg0) == 201208093 then
		g_TargetServerID = Get_XParam_INT(0);
		g_MaterialNum = Get_XParam_INT(1);
		g_ObjCared = g_TargetServerID
		this:CareObject(g_TargetServerID, 1, "SuperWeaponQH");
		SuperWeaponQH_UpdataFrame();
		this:Show()
		return;
	end
	if event == "UI_COMMAND" and tonumber(arg0) == 201208097 then
		SuperWeaponQH_UpdataFrame();
		return;
	end
	
	if event == "UI_COMMAND" and tonumber(arg0) ==  201107281 and this:IsVisible() then
		if arg1 ~= nil then
			local nIndex = tonumber(arg1);
			SuperWeaponQH_UpDataSlot(nIndex)
			return;
		end
		return;
	end

	if event == "OBJECT_CARED_EVENT" then
		if(g_ObjCared ~= objCared) then
			return;
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			this:Hide();
			--hüy bö quan tâm
			this:CareObject(g_ObjCared, 0, "SuperWeaponQH");
			g_ObjCared = -1;
		end
	end

	if event == "ADJEST_UI_POS" then
		SuperWeaponQH_ResetWindow();
		return
	end

	if event == "PACKAGE_ITEM_CHANGED_EX" then
		SuperWeaponQH_UpdataFrame();
		return;
	end

	if event == "VIEW_RESOLUTION_CHANGED" then
		SuperWeaponQH_ResetWindow()
		return;
	end

	if event == "MONEY_CHANGE_EX" then
		SuperWeaponQH_UpdataFrame();
		return;
	end

	if event == "MONEYJZ_CHANGE_EX" then
		SuperWeaponQH_UpdataFrame();
		return;
	end
end

function SuperWeaponQH_ResetActionSlot()
	if g_SuperWeaponQH_WeaponIndex > -1 then
		LifeAbility : Lock_Packet_Item(g_SuperWeaponQH_WeaponIndex, 0)
		g_SuperWeaponQH_Slot:SetActionItem(-1);
		g_SuperWeaponQH_WeaponIndex = -1;
	end
end

function SuperWeaponQH_CancleEvent()
	SuperWeaponQH_ResetActionSlot()
	SuperWeaponQH_UpdataFrame()
	this:CareObject(g_ObjCared, 0, "SuperWeaponQH");
	g_ObjCared = -1;
	g_TargetServerID = -1;

	this:Hide();
end

function SuperWeaponQH_OKEvent()
	if g_SuperWeaponQH_WeaponIndex < 0 then
		PushDebugMessage("#{SQSX_120806_25}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("DoSuperWeaponStartUpAction")
		Set_XSCRIPT_ScriptID(890009)
		Set_XSCRIPT_Parameter(0,2)
		Set_XSCRIPT_Parameter(1,g_SuperWeaponQH_WeaponIndex)
		Set_XSCRIPT_Parameter(2,g_TargetServerID)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

function SuperWeaponQH_UpdataFrame()
	--	Ngß¶i ch½i trên ngß¶i ti­n
	local nPlayerCashMoney = Player:GetData("MONEY");
	local nPlayerCashJiaoZi = Player:GetData("MONEY_JZ")

	g_SuperWeaponQH_PlayerCashJiaoZi:SetProperty("MoneyNumber", nPlayerCashJiaoZi);
	g_SuperWeaponQH_PlayerCash:SetProperty("MoneyNumber", nPlayerCashMoney);

	if g_SuperWeaponQH_WeaponIndex < 0 then
		g_SuperWeaponQH_CashCost:SetProperty("MoneyNumber", 0);
		g_SuperWeaponQH_FitText:SetProperty("Text", "")
		g_SuperWeaponQH_FitMaterialName:SetProperty("Text", "")
		g_SuperWeaponQH_MaterialCostText:SetProperty("Text", "")
		return
	end
	local nByQual =  PlayerPackage:GetItemQual(g_SuperWeaponQH_WeaponIndex)
	local starNum = math.floor(nByQual / 10);
	local nFit = math.mod(nByQual, 10);
	if nByQual > 10 then
		
		g_SuperWeaponQH_FitText:SetProperty("Text", "" .. nFit .. " c¤p")
	end
	local nCashCount,nMaterialCount,nMaterialID_1,nMaterialID_2 = Lua_GetSuperWeaponAdvanceData(g_SuperWeaponQH_WeaponIndex,starNum,nFit)
	--	Thu hoÕch tài li®u tên
	local strMaterialName = PlayerPackage:GetItemName(nMaterialID_1)
	if strMaterialName == nil or strMaterialName == "" then
		return
	end
	g_SuperWeaponQH_FitMaterialName:SetProperty("Text", strMaterialName)
	--	Thu hoÕch tài li®u v§t ph¦m s¯ lßþng
	local strMaterialCount = ""
	if nMaterialCount > g_MaterialNum then
		--strMaterialCount = "#cFF0000"
		g_SuperWeaponQH_MaterialCostText:SetProperty("TextColor", "ffff0000")
	else
		--strMaterialCount = "#cFFFFFF"
		g_SuperWeaponQH_MaterialCostText:SetProperty("TextColor", "ff00ff00")
	end

	g_SuperWeaponQH_MaterialCostText:SetProperty("Text", strMaterialCount .. nMaterialCount)
	g_SuperWeaponQH_CashCost:SetProperty("MoneyNumber", nCashCount);
end

function SuperWeaponQH_ItemCheck(nIndex)
	if nIndex < 0 then
		return 0
	end
	
	--	Ki¬m tra ðo lß¶ng v§t ph¦m hay không khä phù hþp [ki¬m tra hay không thông linh]
	local  nByQual  = PlayerPackage:GetItemQual(nIndex)
	if nByQual < 10 then

		return 0
	end
	
	if nByQual > 80 then

		return 0
	end

	return 1
end

function SuperWeaponQH_UpDataSlot(nIndex)
	if nIndex < 0 then
		return
	end

	local theAction = EnumAction(nIndex, "packageitem");
	if theAction:GetID() ~= 0 then

		
		if SuperWeaponQH_ItemCheck(nIndex) ~= 1 then
			return
		end		
		--	Ki¬m tra ðo lß¶ng v§t ph¦m tinh c¤p (ph¦m ch¤t)
		local  nByQual  = PlayerPackage:GetItemQual(nIndex)
		if nByQual < 10 then
			PushDebugMessage("#{SQSX_120806_23}")
			return
		end
		if nByQual > 80 then
			PushDebugMessage("#{SQSX_120806_61}")
			return
		end
		local starNum = math.floor(nByQual / 10);
		
		local nFit = math.mod(nByQual, 10);
		if starNum > 7 or starNum < 6 then
			PushDebugMessage("#{SQSX_120806_26}")
			return
		end

		if nFit > 8 or nFit < 1 then
			PushDebugMessage("#{SQSX_120806_24}")
			return
		end
		g_SuperWeaponQH_FitText:SetProperty("Text", "" .. nFit .. " c¤p")
		
		--	Thu hoÕch phù hþp ti«n tài
		local nCashCount = Lua_GetSuperWeaponAdvanceData(nIndex,starNum,nFit)
		g_SuperWeaponQH_CashCost:SetProperty("MoneyNumber", nCashCount);

		if g_SuperWeaponQH_WeaponIndex > -1 then
			LifeAbility : Lock_Packet_Item(g_SuperWeaponQH_WeaponIndex, 0)
		end
		--	Thiªt trí v§t ph¦m cûng b¸ khóa
		g_SuperWeaponQH_Slot:SetActionItem(theAction:GetID());
		g_SuperWeaponQH_WeaponIndex = nIndex;
		LifeAbility : Lock_Packet_Item(g_SuperWeaponQH_WeaponIndex, 1)

		SuperWeaponQH_UpdataFrame()
	end
end

function SuperWeaponQH_ResetWindow()
	SuperWeaponQH_Frame:SetProperty("UnifiedPosition", g_SuperWeaponQH_UnifiedPos);
end

function Lua_GetSuperWeaponAdvanceData(nPos,nStarNum,nQiHeLevel)
	local nSuperWeaponQH = {
		{86,6,0,-1,-1,30505821,30505822},
		{86,6,1,33800,5,30505821,30505822},
		{86,6,2,36700,9,30505821,30505822},
		{86,6,3,40500,14,30505821,30505822},
		{86,6,4,45100,22,30505821,30505822},
		{86,6,5,50600,29,30505821,30505822},
		{86,6,6,56900,36,30505821,30505822},
		{86,6,7,64000,43,30505821,30505822},
		{86,6,8,72000,50,30505821,30505822},
		{86,6,9,-1,-1,30505821,30505822},
		{96,6,0,-1,-1,30505821,30505822},
		{96,6,1,45000,5,30505821,30505822},
		{96,6,2,49000,9,30505821,30505822},
		{96,6,3,54000,14,30505821,30505822},
		{96,6,4,60200,22,30505821,30505822},
		{96,6,5,67400,29,30505821,30505822},
		{96,6,6,75800,36,30505821,30505822},
		{96,6,7,85400,43,30505821,30505822},
		{96,6,8,96000,50,30505821,30505822},
		{96,6,9,-1,-1,30505821,30505822},
		{102,6,0,-1,-1,30505821,30505822},
		{102,6,1,56300,5,30505821,30505822},
		{102,6,2,61200,9,30505821,30505822},
		{102,6,3,67500,14,30505821,30505822},
		{102,6,4,75200,22,30505821,30505822},
		{102,6,5,84300,29,30505821,30505822},
		{102,6,6,94800,36,30505821,30505822},
		{102,6,7,106700,43,30505821,30505822},
		{102,6,8,120000,50,30505821,30505822},
		{102,6,9,-1,-1,30505821,30505822},
		{86,7,0,-1,-1,30505821,30505822},
		{86,7,1,90500,50,30505821,30505822},
		{86,7,2,101000,54,30505821,30505822},
		{86,7,3,112300,58,30505821,30505822},
		{86,7,4,124500,62,30505821,30505822},
		{86,7,5,137500,66,30505821,30505822},
		{86,7,6,151400,70,30505821,30505822},
		{86,7,7,166100,74,30505821,30505822},
		{86,7,8,181600,78,30505821,30505822},
		{86,7,9,-1,-1,30505821,30505822},
		{96,7,0,-1,-1,30505821,30505822},
		{96,7,1,120600,50,30505821,30505822},
		{96,7,2,134600,54,30505821,30505822},
		{96,7,3,149800,58,30505821,30505822},
		{96,7,4,166000,62,30505821,30505822},
		{96,7,5,183400,66,30505821,30505822},
		{96,7,6,201800,70,30505821,30505822},
		{96,7,7,221400,74,30505821,30505822},
		{96,7,8,242200,78,30505821,30505822},
		{96,7,9,-1,-1,30505821,30505822},
		{102,7,0,-1,-1,30505821,30505822},
		{102,7,1,150800,50,30505821,30505822},
		{102,7,2,168300,54,30505821,30505822},
		{102,7,3,187200,58,30505821,30505822},
		{102,7,4,207500,62,30505821,30505822},
		{102,7,5,229200,66,30505821,30505822},
		{102,7,6,252300,70,30505821,30505822},
		{102,7,7,276800,74,30505821,30505822},
		{102,7,8,302700,78,30505821,30505822},
		{102,7,9,-1,-1,30505821,30505822},
		{102,100,1,300000,2,38002049,38002048},
		{102,100,2,330000,10,38002049,38002048},
		{102,100,3,360000,20,38002049,38002048},
		{102,100,4,400000,26,38002049,38002048},
		{102,100,5,440000,33,38002049,38002048},
		{102,100,6,480000,41,38002049,38002048},
		{102,100,7,520000,50,38002049,38002048},
		{102,100,8,570000,60,38002049,38002048},
		{102,100,9,620000,71,38002049,38002048},
		{102,100,10,670000,83,38002049,38002048},
		{102,100,11,720000,96,38002049,38002048},
		{102,100,12,780000,110,38002049,38002048},
		{102,100,13,840000,125,38002049,38002048},
		{102,100,14,900000,141,38002049,38002048},
		{102,100,15,960000,158,38002049,38002048},
		{102,100,16,1030000,176,38002049,38002048},
		{102,100,17,1100000,196,38002049,38002048},
		{102,100,18,1170000,218,38002049,38002048},
		{102,100,19,1240000,242,38002049,38002048},
	}
	local nEquipLevel = LifeAbility:Get_Equip_Level(nPos);
	local nCostNum,nNeedNum,nMaterialID_1,nMaterialID_2 = 0,0,0,0
	for i = 1,table.getn(nSuperWeaponQH) do
		if nSuperWeaponQH[i][1] == nEquipLevel and nSuperWeaponQH[i][2] == nStarNum and nSuperWeaponQH[i][3] == nQiHeLevel then
			nCostNum = nSuperWeaponQH[i][4]
			nNeedNum = nSuperWeaponQH[i][5]
			nMaterialID_1 = nSuperWeaponQH[i][6]
			nMaterialID_2 = nSuperWeaponQH[i][7]
		end
	end
	return nCostNum,nNeedNum,nMaterialID_1,nMaterialID_2
end
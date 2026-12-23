--thßþng c± th¥n khí døc linh UI
--[BUILD 2019-6-13 22: 41: 21  Tiêu Dao TØ  QQ857904341]

--th¥n khí thång giai -9
local g_ShengJie_WeaponIndex = -1;	--	??????????
local SHENGQI_EQUIPSLOT;			--	?????
local SHENGQI_MONEYREQ;
local SHENGQI_JIAOZICUR;
local SHENGQI_MONEYCUR;

local SHENGQI_EQUIPJIE;
local SHENGQI_MATSLOT;
local SHENGQI_MATCNT_REQ;
local g_SuperWeapon9_ShengJie_UnifiedPos;

local MAX_OBJ_DISTANCE = 3.0;
local g_ObjCared = -1;
local g_EquipData = ""
local g_MaterialNum = 0


function SuperWeapon9_ShengJie_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("SUPERWEAPON9_SHENGJIE");--??
	this:RegisterEvent("SUPERWEAPON9_DRAGEND");	--??
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("ADJEST_UI_POS",false);		 
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);	--	??????
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("UNIT_MONEY",false);
	this:RegisterEvent("MONEYJZ_CHANGE",false);
end

function SuperWeapon9_ShengJie_OnLoad()
	SHENGQI_EQUIPSLOT = SuperWeapon9_ShengJie_Item1;
	SHENGQI_MONEYREQ = SuperWeapon9_ShengJie_CashNum;
	SHENGQI_JIAOZICUR = SuperWeapon9_ShengJie_JiaoZiNum;
	SHENGQI_MONEYCUR = SuperWeapon9_ShengJie_CashMoney;
	SHENGQI_EQUIPJIE = SuperWeapon9_ShengJie_Explain6;
	SHENGQI_MATSLOT = SuperWeapon9_ShengJie_Item2;
	SHENGQI_MATCNT_REQ = SuperWeapon9_ShengJie_Explain7;
	g_SuperWeapon9_ShengJie_UnifiedPos = SuperWeapon9_ShengJie_Frame:GetProperty("UnifiedPosition");
	
	--[chín tinh th¥n khí dçn ðß¶ng nhi®m vø] th¥n khí ðoÕn linh
	SuperWeapon9_ShengJie_Item1_Animate:Play(false)
	SuperWeapon9_ShengJie_OK_Animate:Play(false)	
end

function SuperWeapon9_ShengJie_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 7020062 then
		local bOpen = Get_XParam_INT(0);
		if bOpen==1 then
			local TargetServerID = Get_XParam_INT(1);
			g_MaterialNum = Get_XParam_INT(2);
			g_ObjCared = DataPool:GetNPCIDByServerID(TargetServerID);
			if g_ObjCared==-1 then
				return
			end
			this:CareObject(g_ObjCared, 1, "SuperWeapon9_ShengJie");
			SuperWeapon9_ShengJie_ResetActionSlot();
			SuperWeapon9_ShengJie_UpdataMoney()			
			this:Show()
		elseif bOpen==2 then
			SuperWeapon9_ShengJie_ResetActionSlot();
		elseif bOpen==0 then--????
			SuperWeapon9_ShengJie_CancleEvent();
		end
	end

	if (event == "UI_COMMAND" and tonumber(arg0) == 2021101701) and this:IsVisible() then
		SuperWeapon9_ShengJie_UpdataMat()
	end
	
	if event == "UI_COMMAND" and tonumber(arg0) ==  201107281 and this:IsVisible() then
		if arg1 ~= nil then
			local nIndex = tonumber(arg1);
			SuperWeapon9_ShengJie_UpDataSlot(nIndex)			
			return;
		end
	elseif event =="SUPERWEAPON9_DRAGEND" and this:IsVisible() then
		if arg0 ~= nil and tonumber(arg0)==18 then
			SuperWeapon9_ShengJie_ResetActionSlot()
		end
	end

	if event == "OBJECT_CARED_EVENT" then
		if(g_ObjCared ~= objCared) then
			return;
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			this:Hide();
			--hüy bö quan tâm
			this:CareObject(g_ObjCared, 0, "SuperWeapon9_ShengJie");
			g_ObjCared = -1;
		end
	end

	if event == "ADJEST_UI_POS" and this:IsVisible() then
		SuperWeapon9_ShengJie_ResetWindow();
	elseif event == "VIEW_RESOLUTION_CHANGED" and this:IsVisible() then
		SuperWeapon9_ShengJie_ResetWindow()
	elseif event == "UNIT_MONEY" and this:IsVisible() then
		SuperWeapon9_ShengJie_UpdataMoney()
	elseif event == "MONEYJZ_CHANGE" and this:IsVisible() then
		SuperWeapon9_ShengJie_UpdataMoney()
	end

	if event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible() then
		if arg0==nil or tonumber(arg0)==-1 then
			return
		end

--		SuperWeapon9_ShengJie_UpdataFrame();
		SuperWeapon9_ShengJie_UpdataMat()
		return;
	end

end

function SuperWeapon9_ShengJie_ResetActionSlot()
	if g_ShengJie_WeaponIndex > -1 then
		LifeAbility : Lock_Packet_Item(g_ShengJie_WeaponIndex, 0)
		SHENGQI_EQUIPSLOT:SetActionItem(-1);
		g_ShengJie_WeaponIndex = -1;
	end
	SuperWeapon9_ShengJie_UpdataMat()
end

function SuperWeapon9_ShengJie_CancleEvent()
	SuperWeapon9_ShengJie_ResetActionSlot()
	SuperWeapon9_ShengJie_UpdataMat()
	this:CareObject(g_ObjCared, 0, "SuperWeapon9_ShengJie");
	g_ObjCared = -1;

	SuperWeapon9_ShengJie_Item1_Animate:Play(false)
	SuperWeapon9_ShengJie_OK_Animate:Play(false)
	
	this:Hide();
end


-- *************************************
--xác nh§n døc linh
-- *************************************
function SuperWeapon9_ShengJie_OK()
	if g_ShengJie_WeaponIndex < 0 then
		PushDebugMessage("#{JXSQ_170804_39}")
		return
	end

	--mission check server

	if SuperWeapon9_ShengJie_SuperWeaponCheck(g_ShengJie_WeaponIndex)==0 then
		return
	end
	--ðÕo cø ki¬m tra ðo lß¶ng
	--s· nhu tài li®u s¯ lßþng
	local nMaterialCount = 1
	local nPlayerItemNum = g_MaterialNum
	
	if  nPlayerItemNum < nMaterialCount then
		local str = string.format("#HCác hÕ tay nãi trung chßa b¸ khóa Phøc Hi Ng÷c s¯ lßþng không ðü %s cái, không th¬ tiªn hành døc linh.", nMaterialCount)
		PushDebugMessage(str)
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("DoSuperWeapon9Up")
		Set_XSCRIPT_ScriptID(890009)
		Set_XSCRIPT_Parameter(0, 2)
		Set_XSCRIPT_Parameter(1, g_ShengJie_WeaponIndex)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()

	SuperWeapon9_ShengJie_Item1_Animate:Play(false)
	SuperWeapon9_ShengJie_OK_Animate:Play(false)	
end

function SuperWeapon9_ShengJie_UpdataMoney()
	--	Ngß¶i ch½i trên ngß¶i ti­n
	local nPlayerCashMoney = Player:GetData("MONEY");
	local nPlayerCashJiaoZi = Player:GetData("MONEY_JZ")

	SHENGQI_JIAOZICUR:SetProperty("MoneyNumber", nPlayerCashJiaoZi);
	SHENGQI_MONEYCUR:SetProperty("MoneyNumber", nPlayerCashMoney);
end
-- *************************************
-- ð±i m¾i UI
-- *************************************
function SuperWeapon9_ShengJie_UpdataMat()
	--a2 npos SHENGQI_EQUIPSLOT
	--a3 khí linh  c¤p b§c
	if g_ShengJie_WeaponIndex~=nil then
	 	local theAction = EnumAction(g_ShengJie_WeaponIndex, "packageitem");
		SHENGQI_EQUIPSLOT:SetActionItem(theAction:GetID());
	end
	
	
	if g_ShengJie_WeaponIndex < 0 then
		SHENGQI_MONEYREQ:SetProperty("MoneyNumber", 0);
		SHENGQI_EQUIPJIE:SetText("")
		SHENGQI_MATSLOT:SetActionItem(-1);
		SHENGQI_MATCNT_REQ:SetProperty("Text", "")
		return
	end
	local nByQual  = PlayerPackage:GetItemQual(g_ShengJie_WeaponIndex)
	local nStarNum = math.floor(nByQual / 100);
	local nFit = math.mod(nByQual, 100);
	SHENGQI_EQUIPJIE:SetText(nFit .. "/20")
	if nFit >= 20 then
		SHENGQI_MONEYREQ:SetProperty("MoneyNumber", 0);
		SHENGQI_EQUIPJIE:SetText("")
		SHENGQI_MATSLOT:SetActionItem(-1);
		SHENGQI_MATCNT_REQ:SetProperty("Text", "")
		return
	end
	--thu hoÕch phù hþp ti«n tài
	local nCashCount,nNeedNum,nMaterialID_1,nMaterialID_2 = Lua_GetSuperWeaponAdvanceData(g_ShengJie_WeaponIndex,100,nFit)
	SHENGQI_MONEYREQ:SetProperty("MoneyNumber", nCashCount);
	--s· nhu tài li®u s¯ lßþng
	local nMaterialCount = nNeedNum
	local nPlayerItemNum = g_MaterialNum
	if nMaterialCount > nPlayerItemNum then
		SHENGQI_MATCNT_REQ:SetProperty("TextColor", "ffff0000")
	else
		SHENGQI_MATCNT_REQ:SetProperty("TextColor", "ff00ff00")--??
	end
	SHENGQI_MATCNT_REQ:SetProperty("Text", nMaterialCount )

	--giä thuyªt ðÕo cø: S· nhu tài li®u ð° tiêu ð±i m¾i
	local ProductAction = GemMelting:UpdateProductAction(nMaterialID_1) --nMaterialID_1 ??ID
	if ProductAction and ProductAction:GetID() ~= 0 then
		SHENGQI_MATSLOT:SetActionItem(ProductAction:GetID());
	end
end

function SuperWeapon9_ShengJie_SuperWeaponCheck(nIndex)
	if nIndex < 0 then
		return 0
	end

	local theAction = EnumAction(nIndex, "packageitem");
	if theAction:GetID() == 0 then
		PushDebugMessage("#{JXSQ_170804_39}") --#H??????????????????
		return 0
	end
	--ki¬m tra ðo lß¶ng
	local EquipPoint = LifeAbility:Get_Equip_Point(nIndex)
	if EquipPoint~=0 then
		PushDebugMessage("#{JXSQ_170804_39}") --#H??????????????????
		return 0
	end
	--	Ki¬m tra ðo lß¶ng v§t ph¦m c¤p b§c
	local nEquipLevel = LifeAbility : Get_Equip_Level(nIndex);
	if nEquipLevel ~= 102 then
		PushDebugMessage("#{JXSQ_170804_39}")
		return 0
	end
	--	Ki¬m tra ðo lß¶ng v§t ph¦m tinh c¤p (ph¦m ch¤t)
	
	local nByQual  = PlayerPackage:GetItemQual(nIndex)
	local nStarNum = math.floor(nByQual / 100);
	local nFit = math.mod(nByQual, 100);
	if nByQual >= 100 then
		if nFit >= 20 then
			PushDebugMessage("#{JXSQ_170804_42}")--#H??????????20????????????????????248?217??????????????
			return 0
		end
	else
		PushDebugMessage("#{JXSQ_170804_39}")
		return 0
	end
	if nByQual >= 120 then
		PushDebugMessage("#{JXSQ_170804_39}") --#H??????????????????
		return 0
	end
	return 1
end

function SuperWeapon9_ShengJie_UpDataSlot(nIndex)

	--  có th¬ ð¬ vào 
	--	Thiªt trí v§t ph¦m cûng b¸ khóa
	local theAction = EnumAction(nIndex, "packageitem");
	if theAction:GetID() == 0 then
		return
	end
	g_EquipData = SuperTooltips:GetAuthorInfo()
	if SuperWeapon9_ShengJie_SuperWeaponCheck(nIndex)==0 then
		return
	end
	SHENGQI_EQUIPSLOT:SetActionItem(theAction:GetID());
	if g_ShengJie_WeaponIndex > -1 then
		LifeAbility : Lock_Packet_Item(g_ShengJie_WeaponIndex, 0)
	end
	g_ShengJie_WeaponIndex = nIndex;
	LifeAbility : Lock_Packet_Item(g_ShengJie_WeaponIndex, 1)

	SuperWeapon9_ShengJie_UpdataMat()	
end

function SuperWeapon9_ShengJie_ResetWindow()
	SuperWeapon9_ShengJie_Frame:SetProperty("UnifiedPosition", g_SuperWeapon9_ShengJie_UnifiedPos);
end

function SuperWeapon9_ShengJie_OnMoved()

end
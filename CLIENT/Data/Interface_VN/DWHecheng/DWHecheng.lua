
local MAX_OBJ_DISTANCE = 3.0
local g_CaredNpc = -1
local g_DWHECHENG_Item = -1
local g_DWHECHENG_DemandMoney = 50000
local g_DWHECHENG_GRID_SKIP = 95

local g_DWHECHENG_Action_Type = 4
local g_DWHECHENG_RScript_ID = 809272
local g_DWHECHENG_RSCript_Name = "DoDiaowenAction"

local g_DWHecheng_Frame_UnifiedPosition;
local g_DWHecheng_Confirmed = 0

--=========================================================
-- ×¢²á´°¿Ú¹ØÐÄµÄËùÓÐÊÂ¼þ
--=========================================================
function DWHecheng_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_DWHECHENG")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	this:RegisterEvent("MONEY_CHANGE_EX",false)
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false)

	this:RegisterEvent("CONFIRM_DWHECHENG")
	
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

--=========================================================
-- ÔØÈë³õÊ¼»¯
--=========================================================
function DWHecheng_OnLoad()
	g_DWHECHENG_Item = -1
	g_DWHECHENG_DemandMoney = 50000
	g_DWHecheng_Confirmed = 0
	DWHecheng_OK:Enable()
	
	g_DWHecheng_Frame_UnifiedPosition=DWHecheng_Frame:GetProperty("UnifiedPosition");
end

--=========================================================
-- ÊÂ¼þ´¦Àí
--=========================================================
function DWHecheng_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 1000156) then
		local xx = Get_XParam_INT(0)
		g_CaredNpc = DataPool:GetNPCIDByServerID(xx)
		if g_CaredNpc == -1 then
			PushDebugMessage("Dæ li®u máy chü có v¤n ð«")
			return
		end
		BeginCareObject_DWHecheng()
		DWHecheng_Clear()
		DWHecheng_UpdateBasic()
		this:Show()
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if (tonumber(arg0) ~= g_CaredNpc) then
			return
		end
		if ((arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE) or arg1=="destroy") then
			DWHecheng_Close()
		end
	elseif (event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible()) then
		if (arg0~= nil and -1 == tonumber(arg0)) then
			return
		end
		if (g_DWHECHENG_Item == tonumber(arg0)) then
			DWHecheng_Resume_Equip()
		end
	elseif (event == "UPDATE_DWHECHENG") then
		if arg0 ~= nil then
			DWHecheng_Update(arg0)
		end
		DWHecheng_UpdateBasic()
	elseif (event == "MONEY_CHANGE_EX" or event =="MONEYJZ_CHANGE_EX") then
		DWHecheng_UpdateBasic()
	elseif (event == "RESUME_ENCHASE_GEM_EX" and this:IsVisible()) then
		if arg0 ~= nil and tonumber(arg0) == (g_DWHECHENG_GRID_SKIP + 1) then
			DWHecheng_Resume_Equip()
			DWHecheng_UpdateBasic()
		end
	elseif (event == "CONFIRM_DWHECHENG") then
		g_DWHecheng_Confirmed = 1
	
	elseif (event == "ADJEST_UI_POS" ) then
		DWHecheng_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		DWHecheng_Frame_On_ResetPos()
	end
end

--=========================================================
-- ¸üÐÂ»ù±¾ÏÔÊ¾ÐÅÏ¢
--=========================================================
function DWHecheng_UpdateBasic()
	DWHecheng_SelfMoney:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	DWHecheng_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))

	-- ¼ÆËãËùÐè½ðÇ®
	if g_DWHECHENG_Item == -1 then
		g_DWHECHENG_DemandMoney = 0
		DWHecheng_Cailiao_des:SetText("#{CZDYH_161128_15}")
	else
		local ret1, ret2 = PlayerPackage:GetDiaowenHechengMat(g_DWHECHENG_Item)
		if ret1 < 0 or ret2 < 0 then
			DWHecheng_Cailiao_des:SetText("#{CZDYH_161128_15}")
		end
		if ret2 == 0 then
			DWHecheng_Cailiao_des:SetText(ScriptGlobal_Format("#{CZDYH_161128_16}",ret1))
		else
			DWHecheng_Cailiao_des:SetText(ScriptGlobal_Format("#{CZDYH_161128_17}",ret1, ret2))
		end
		g_DWHECHENG_DemandMoney = 50000
	end
	DWHecheng_DemandMoney:SetProperty("MoneyNumber", tostring(g_DWHECHENG_DemandMoney))

	DWHecheng_OK:Enable()
end

--=========================================================
-- ÖØÖÃ½çÃæ
--=========================================================
function DWHecheng_Clear()
	if g_DWHECHENG_Item ~= -1 then
		DWHecheng_Object:SetActionItem(-1)
		LifeAbility:Lock_Packet_Item(g_DWHECHENG_Item, 0)
		g_DWHECHENG_Item = -1
	end

	g_DWHECHENG_DemandMoney = 50000
	g_DWHecheng_Confirmed = 0
	DWHecheng_UpdateBasic()
end

--=========================================================
-- ¸üÐÂ½çÃæ
--=========================================================
function DWHecheng_Update(itemIndex)
	local index = tonumber(itemIndex)
	local theAction = EnumAction(index, "packageitem")

	if theAction:GetID() ~= 0 then
		-- ÅÐ¶ÏÊÇ·ñÎª°²È«Ê±¼ä
		if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
			PushDebugMessage("#{JJTZ_090826_26}")
			return
		end

		-- ÅÐ¶ÏÎïÆ·ÊÇ·ñÎªµñÎÆÍ¼Ñù
		if LifeAbility:IsDiaowenPic(index) == -1 then
			PushDebugMessage("#{ZBDW_091105_2}")
			return
		end

		-- ÅÐ¶ÏÎïÆ·ÊÇ·ñ¼ÓËø(ÔÚÕâ¸öÂß¼­Ö®Ç°³ÌÐòÒÑ¾­ÅÐ¶ÏÁË)
		if PlayerPackage:IsLock(index) == 1 then
			PushDebugMessage("#{ZBDW_091105_3}")
			return
		end
		
		-- Èç¹û¿Õ¸ñÄÚÒÑ¾­ÓÐÍ¼ÑùÁË, Ìæ»»Ö®
		if g_DWHECHENG_Item ~= -1 then
			LifeAbility:Lock_Packet_Item(g_DWHECHENG_Item, 0)
		end
		DWHecheng_Object:SetActionItem(theAction:GetID())
		LifeAbility:Lock_Packet_Item(index, 1)
		g_DWHECHENG_Item = index

	else
		DWHecheng_Clear()
	end
end

--=========================================================
-- È¡³ö´°¿ÚÄÚ·ÅÈëµÄÎïÆ·
--=========================================================
function DWHecheng_Resume_Equip()
	if this:IsVisible() then
		DWHecheng_Clear()
	end
end

--=========================================================
-- ÅÐ¶ÏÊÇ·ñËùÓÐÎïÆ·¶¼ÒÑ·ÅºÃ
-- Ö»ÔÚµã»÷ OK °´Å¥µÄÊ±ºòµ÷ÓÃÕâ¸öº¯Êý
--=========================================================
function DWHecheng_Check_AllItem()
	DWHecheng_UpdateBasic()

	if g_DWHECHENG_Item == -1 then
		return 1
	end

	local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	if selfMoney < g_DWHECHENG_DemandMoney then
		return 44
	end

	return 0
end


local EB_FREE_BIND = 0;				-- ÎÞ°ó¶¨ÏÞÖÆ
local EB_BINDED = 1;				-- ÒÑ¾­°ó¶¨
local EB_GETUP_BIND =2			-- Ê°È¡°ó¶¨
local EB_EQUIP_BIND =3			-- ×°±¸°ó¶¨
--=========================================================
-- È·¶¨Ö´ÐÐ¹¦ÄÜ
--=========================================================
function DWHecheng_OK_Clicked()
	local ret = DWHecheng_Check_AllItem()
	if ret == 1 then
		PushDebugMessage("#{ZBDW_091105_2}")
	elseif ret == 44 then
		PushDebugMessage("#{GMGameInterface_Script_PlayerMySelf_Info_Money_Not_Enough}")
	end

	if ret == 0 then
		-- ¼ì²é°ó¶¨Çé¿ö
		local picBindState = PlayerPackage:GetItemBindStatusByIndex(g_DWHECHENG_Item)
		local isNeedConfirm = 0
		-- µÃµ½Íæ¼Ò±³°üÀïµÄ²ÄÁÏÐÅÏ¢
		local matInfo = PlayerPackage:CheckDiaowenHechengMat(g_DWHECHENG_Item)
		--PushDebugMessage(picBindState)
		if picBindState ~= EB_BINDED then
			-- ¸ù¾ÝµñÎÆÍ¼Ñù, ÅÐ¶ÏÍæ¼Ò±³°üÀïÊÇ·ñ´æÔÚ¿ÉÄÜÓÃµ½µÄ°ó¶¨µÄºÏ³É²ÄÁÏ
			if matInfo == -2 then
				isNeedConfirm = 1
			end
		else
			isNeedConfirm = 1
		end

		-- Èç¹ûÃ»ÓÐ°ó¶¨µÄºÏ³É²ÄÁÏºÍºÏ³É·û, ²ÄÁÏ×ã¹»Ö±½ÓºÏ³É
		-- Èç¹ûÊÇÍæ¼Òµã»÷ÁË°ó¶¨ÌáÊ¾ÐÅÏ¢µÄÈ·ÈÏ°´Å¥, Ö±½ÓºÏ³É
		if (isNeedConfirm ~= 1 and matInfo == 1) or (g_DWHecheng_Confirmed == 1) then
			-- Ö´ÐÐµñÎÆºÏ³É¹¦ÄÜ
			
			g_DWHecheng_Confirmed = 0
			
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name(g_DWHECHENG_RSCript_Name)
				Set_XSCRIPT_ScriptID(g_DWHECHENG_RScript_ID)
				Set_XSCRIPT_Parameter(0, g_DWHECHENG_Action_Type)
				Set_XSCRIPT_Parameter(1, g_DWHECHENG_Item)
				Set_XSCRIPT_ParamCount(2)
			Send_XSCRIPT()
		elseif g_DWHecheng_Confirmed == 0 then
			if matInfo == -1 then
				-- Èç¹û²ÄÁÏ²»¹», ÌáÊ¾ÐÅÏ¢
				PushDebugMessage("#{ZBDW_091105_4}")
			elseif matInfo == -3 then
				--µ¤ÇàÊýÁ¿²»¹»£¬Ôª±¦¹ºÂòÈ·ÈÏ
				if DWHecheng_Blank_Queren:GetCheck() == 0 then
				--²»ÌáÊ¾ ×Ô¶¯¹ºÂò
				Clear_XSCRIPT()
					Set_XSCRIPT_Function_Name("DWHechengBeginPay")
					Set_XSCRIPT_ScriptID(g_DWHECHENG_RScript_ID)
					Set_XSCRIPT_Parameter(0,g_DWHECHENG_Item)
					Set_XSCRIPT_Parameter(1,0)
					Set_XSCRIPT_ParamCount(2)
				Send_XSCRIPT()
			elseif DWHecheng_Blank_Queren:GetCheck() == 1 then
				Clear_XSCRIPT()
					Set_XSCRIPT_Function_Name("DWHechengBeginPay")
					Set_XSCRIPT_ScriptID(g_DWHECHENG_RScript_ID)
					Set_XSCRIPT_Parameter(0,g_DWHECHENG_Item)
					Set_XSCRIPT_Parameter(1,1)
					Set_XSCRIPT_ParamCount(2)
				Send_XSCRIPT()
			end
		elseif isNeedConfirm == 1 then
				-- Èç¹û²ÄÁÏ×ã¹», µ«ÊÇÓÐ°ó¶¨²ÄÁÏ, ÏÔÊ¾È·ÈÏ´°¿Ú
				if LifeAbility:ConfirmDiaowenHecheng(0) < 0 then
					-- ³ö´íÁË? ¹îÒìÊÂ¼þ, ÔÝÊ±²»ÓèÀí»áßÀ....
				end
			end
		end
	end
end

function DWHecheng_Blank_Queren_Clicked()
	if(NpcShop:GetDWHechengDirectly() == 0)then
		DWHecheng_Blank_Queren:SetCheck(0);
		NpcShop:SetDWHechengDirectly(1);
	else
		DWHecheng_Blank_Queren:SetCheck(1);
		NpcShop:SetDWHechengDirectly(0);
	end
end
--=========================================================
-- ¹Ø±Õ½çÃæ
--=========================================================
function DWHecheng_Close()
	this:Hide()
	return
end

--=========================================================
-- ½çÃæÒþ²Ø
--=========================================================
function DWHecheng_OnHiden()
	StopCareObject_DWHecheng()
	DWHecheng_Clear()
	return
end

--=========================================================
-- ¿ªÊ¼¹ØÐÄNPC£¬
-- ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨Õâ¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
-- Èç¹ûÓÐµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓÐµÄ¡°¹ØÐÄ¡±
--=========================================================
function BeginCareObject_DWHecheng()

	this:CareObject(g_CaredNpc, 1, "DWHecheng")
	return
end

--=========================================================
-- Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function StopCareObject_DWHecheng()
	this:CareObject(g_CaredNpc, 0, "DWHecheng")
	g_CaredNpc = -1
	return
end

--=========================================================
-- Íæ¼Ò½ðÇ®±ä»¯
--=========================================================
function DWHecheng_UserMoneyChanged()
	local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	-- ÅÐ¶Ï½ðÇ®¹»²»¹»
	if selfMoney < g_DWHECHENG_DemandMoney then
		return -1
	end
	return 1
end

function DWHecheng_Frame_On_ResetPos()
  DWHecheng_Frame:SetProperty("UnifiedPosition", g_DWHecheng_Frame_UnifiedPosition);
end

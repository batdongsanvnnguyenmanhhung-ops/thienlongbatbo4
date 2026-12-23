
local MAX_OBJ_DISTANCE = 3.0
local g_CaredNpc = -1
local g_DWRonghe_DemandMoney = 50000
local g_DWRonghe_Item = {}
local g_DWRonghe_Object = {}
local g_DWRonghe_GRID_SKIP = 162	-- G163 -> G165

local g_DWRonghe_Action_Type = 5
local g_DWRonghe_RScript_ID = 809272
local g_DWRonghe_RScript_Name = "DoDiaowenAction"

local g_DWRonghe_Frame_UnifiedPosition;

local g_TipsTwice = 1

local g_DWRonghe_ItemID 		= 38001002 --µñÎÆÈÚºÏ·û£¨°ó¶¨£©
local g_DWRonghe_Bind_ItemID 	= 38001003 --µñÎÆÈÚºÏ·û£¨·Ç°ó¶¨£©

--=========================================================
-- ×¢²á´°¿Ú¹ØÐÄµÄËùÓÐÊÂ¼þ
--=========================================================
function DWRonghe_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_DWRONGHE")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	this:RegisterEvent("MONEY_CHANGE_EX",false)
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false)

	this:RegisterEvent("CONFIRM_DWRONGHE")	-- È·ÈÏ½øÐÐµñÎÆÊ´¿ÌµÄÏûÏ¢

	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

--=========================================================
-- ÔØÈë³õÊ¼»¯
--=========================================================
function DWRonghe_OnLoad()
	g_DWRonghe_Item[1] = -1
	g_DWRonghe_Item[2] = -1
	g_DWRonghe_Item[3] = -1
	g_DWRonghe_Object[1] = DWRonghe_Item
	g_DWRonghe_Object[2] = DWRonghe_Item1
	g_DWRonghe_Object[3] = DWRonghe_Item2
	-- Ê¼ÖÕ¿ÉÒÔµã»÷ OK °´Å¥, ÎªÁË·½±ãÌáÊ¾Íæ¼ÒÐÅÏ¢
	DWRonghe_OK:Enable()

	g_DWRonghe_Frame_UnifiedPosition=DWRonghe_Frame:GetProperty("UnifiedPosition");

end

--=========================================================
-- ÊÂ¼þ´¦Àí
--=========================================================
function DWRonghe_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 20140820) then
		local xx = Get_XParam_INT(0)
		g_CaredNpc = DataPool:GetNPCIDByServerID(xx)
		if g_CaredNpc == -1 then
			PushDebugMessage("Dæ li®u máy chü có v¤n ð«")
			return
		end
		BeginCareObject_DWRonghe()
		DWRonghe_Clear()
		DWRonghe_UpdateBasic()
		this:Show()
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if (tonumber(arg0) ~= g_CaredNpc) then
			return
		end
		if ((arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE) or arg1=="destroy") then
			DWRonghe_Close()
		end
	elseif (event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible()) then
		if (arg0 == nil or -1 == tonumber(arg0)) then
			return
		end
		for i = 1, 3 do
			if g_DWRonghe_Item[i] == tonumber(arg0) then
				DWRonghe_Resume_Equip(i + g_DWRonghe_GRID_SKIP)
				DWRonghe_UpdateBasic()
				break
			end
		end
	elseif (event == "UPDATE_DWRONGHE") then
		DWRonghe_UpdateBasic()
		if arg0 ~= nil and arg1 ~= nil then
			DWRonghe_Update(arg0, arg1)
			DWRonghe_UpdateBasic()
		end
	elseif (event == "MONEY_CHANGE_EX" or event =="MONEYJZ_CHANGE_EX") then
		DWRonghe_UpdateBasic()
	elseif (event == "RESUME_ENCHASE_GEM_EX" and this:IsVisible()) then
		if arg0 ~= nil then
			DWRonghe_Resume_Equip(tonumber(arg0))
			DWRonghe_UpdateBasic()
		end
	elseif (event == "CONFIRM_DWRONGHE") then
		if 1 == tonumber(arg0) then
			DWRonghe_OK_Clicked(1)
		elseif 2 == tonumber(arg0) then
			DWRonghe_OK_Clicked(2)
		end

	elseif (event == "ADJEST_UI_POS" ) then
		DWRonghe_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		DWRonghe_Frame_On_ResetPos()
	end
end

--=========================================================
-- ¸üÐÂ»ù±¾ÏÔÊ¾ÐÅÏ¢
--=========================================================
function DWRonghe_UpdateBasic()
	DWRonghe_CurrentlyMoney:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	DWRonghe_CurrentlyJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))

	-- ¼ÆËãËùÐè½ðÇ®
	if g_DWRonghe_Item[1] == -1 then
		g_DWRonghe_DemandMoney = 0
	else
		g_DWRonghe_DemandMoney = 50000
	end
	DWRonghe_DemandMoney:SetProperty("MoneyNumber", tostring(g_DWRonghe_DemandMoney))
end

--=========================================================
-- ÖØÖÃ½çÃæ
--=========================================================
function DWRonghe_Clear()
	for i = 1, 3 do
		if g_DWRonghe_Item[i] ~= -1 then
			g_DWRonghe_Object[i]:SetActionItem(-1)
			LifeAbility:Lock_Packet_Item(g_DWRonghe_Item[i], 0)
			g_DWRonghe_Item[i] = -1
		end
	end

	DWRonghe_UpdateBasic()
end

--=========================================================
-- ¸üÐÂ½çÃæ
--=========================================================
function DWRonghe_Update(uiIndex, itemIndex)
	local u_index = tonumber(uiIndex)
	local i_index = tonumber(itemIndex)
	local theAction = EnumAction(i_index, "packageitem")

	--add by kaibin 2010-11-26 tt85427
	g_TipsTwice = 1

	if theAction:GetID() ~= 0 then
		-- ÅÐ¶ÏÊÇ·ñÎª°²È«Ê±¼ä
		if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
			PushDebugMessage("#{XZBDW_130730_02}")
			return
		end

		if u_index == 1 then
				-- ÅÐ¶ÏÎïÆ·ÊÇ·ñÎªÊ´¿ÌÁËÒ»¸öµñÎÆµÄ×°±¸
				local IsHaveDiaowen = LifeAbility:IsEquipHaveDiaowen(i_index)
				local IsHaveDiaowenEx = LifeAbility:IsEquipHaveDiaowenEx(i_index)
				
				if IsHaveDiaowen~=1 then
					PushDebugMessage("#{SSXDW_140819_40}")
					return
				end
					
				if IsHaveDiaowenEx==1 and IsHaveDiaowen==1 then
					PushDebugMessage("#{SSXDW_140819_41}")
					return
				end
		elseif u_index == 2 then
				-- ÅÐ¶ÏÎïÆ·ÊÇ·ñÎªµñÎÆÈÚºÏ·û, Èç¹û²»ÊÇ, Ö±½Óreturn
				if PlayerPackage:GetItemTableIndex(i_index) ~= g_DWRonghe_ItemID and PlayerPackage:GetItemTableIndex(i_index) ~= g_DWRonghe_Bind_ItemID then
					PushDebugMessage("#{SSXDW_140819_43}")
					return
				end
				if PlayerPackage:IsLock(i_index) == 1 then
					PushDebugMessage("#{SSXDW_140819_42}")
					return
				end
		elseif u_index == 3 then
				-- ÒªÏÈ·ÅÎäÆ÷
				if g_DWRonghe_Item[1] == -1 then
						PushDebugMessage("#{SSXDW_140819_44}")
						return
				end
				
				-- ÅÐ¶ÏÎïÆ·ÊÇ·ñÎªµñÎÆ, Èç¹û²»ÊÇ, Ö±½Óreturn
				if LifeAbility:GetDiaowenId(i_index) == -1 then
					PushDebugMessage("#{ZBDW_091105_7}")
					return
				end
				if PlayerPackage:IsLock(i_index) == 1 then
					PushDebugMessage("#{SSXDW_140819_42}")
					return
				end
				
				local dwId = LifeAbility:GetDiaowenId(i_index)	
				--ÅÐ¶ÏµñÎÆÊÇ²»ÊÇ²»Í¬ÀàÐÍµÄ
				local EquipPoint = LifeAbility:Can_DiaowenRongHe(g_DWRonghe_Item[1], dwId)
				if EquipPoint <0 then
					 PushDebugMessage("#{SSXDW_140819_47}")
					 return
				end
			
				-- ÅÐ¶ÏµñÎÆºÍ×°±¸ÊÇ·ñÅäÌ×(²»ÖØÐÂÉèÖÃOK°´Å¥ÁË), Í¬Ê±¼ìÑéµñÎÆµÄÐèÇóµÈ¼¶
				if LifeAbility:CheckDwAndEquipPoint(dwId, EquipPoint) <= 0 then
						PushDebugMessage("#{SSXDW_140819_47}")
						return
				end
		else
			-- ²»ÊÇ×°±¸ ²»ÊÇ·û ²»ÊÇµñÎÆ ¸ø¸öÌáÊ¾
			PushDebugMessage("#{SSXDW_140819_40}")
			return
		end

		-- Èç¹û¿Õ¸ñÄÚÒÑ¾­ÓÐ¶ÔÓ¦ÎïÆ·ÁË, Ìæ»»Ö®
		if g_DWRonghe_Item[u_index] ~= -1 then
			LifeAbility:Lock_Packet_Item(g_DWRonghe_Item[u_index], 0)
		end
		g_DWRonghe_Object[u_index]:SetActionItem(theAction:GetID())
		LifeAbility:Lock_Packet_Item(i_index, 1)
		g_DWRonghe_Item[u_index] = i_index
		
		-- Èç¹ûÊÇ×°±¸Ìæ»»µÄ»° µñÎÆÕªµô
		if u_index == 1 then
			if g_DWRonghe_Item[3] ~= -1 then
				LifeAbility:Lock_Packet_Item(g_DWRonghe_Item[3], 0)
			end
			g_DWRonghe_Object[3]:SetActionItem(-1)
			g_DWRonghe_Item[3] = -1
		end 
		
	else
		DWRonghe_Clear()
	end
end

--=========================================================
-- È¡³ö´°¿ÚÄÚ·ÅÈëµÄÎïÆ·
--=========================================================
function DWRonghe_Resume_Equip(nIndex)
	if nIndex <= g_DWRonghe_GRID_SKIP or nIndex > g_DWRonghe_GRID_SKIP + 3 then
		return
	end

	nIndex = nIndex - g_DWRonghe_GRID_SKIP
	if this:IsVisible() then
		if g_DWRonghe_Item[nIndex] ~= -1 then
			g_DWRonghe_Object[nIndex]:SetActionItem(-1)
			LifeAbility:Lock_Packet_Item(g_DWRonghe_Item[nIndex], 0)
			g_DWRonghe_Item[nIndex] = -1
		end
		--È¡×°±¸µÄÊ±ºò °ÑµñÎÆÒ²ÕªÁË
		if nIndex==1 then
			if g_DWRonghe_Item[3] ~= -1 then
				g_DWRonghe_Object[3]:SetActionItem(-1)
				LifeAbility:Lock_Packet_Item(g_DWRonghe_Item[3], 0)
				g_DWRonghe_Item[3] = -1
			end
		end
	end
	DWRonghe_Check_AllItem()
end

--=========================================================
-- ÅÐ¶ÏÊÇ·ñËùÓÐÎïÆ·¶¼ÒÑ·ÅºÃ
-- Ö»ÔÚµã»÷ OK °´Å¥µÄÊ±ºòµ÷ÓÃÕâ¸öº¯Êý
--=========================================================
function DWRonghe_Check_AllItem()
	DWRonghe_UpdateBasic()
	for i = 1, 3 do
		if g_DWRonghe_Item[i] == -1 then
			return i
		end
	end
		
	-- ²é¿´ÈÚºÏ·ûºÍµñÎÆÊÇ·ñÊÇ°ó¶¨µÄ
	local isRongheBind	= 0
	local isDiaowenBind	= 0
	if(GetItemBindStatus(g_DWRonghe_Item[2]) == 1) then
		isRongheBind = 1
	end
	if(GetItemBindStatus(g_DWRonghe_Item[3]) == 1) then
		isDiaowenBind = 1
	end

	local equipTableIndex	= PlayerPackage : GetItemTableIndex( g_DWRonghe_Item[1] )
	local isEquipBind	= GetItemBindStatus( g_DWRonghe_Item[1] )

	local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	if selfMoney < g_DWRonghe_DemandMoney then
		return 44
	end
	
	local dwId = LifeAbility:GetDiaowenId(g_DWRonghe_Item[3])	
	--ÊÇ·ñÄÜÈÚºÏµñÎÆ
	local EquipPoint = LifeAbility:Can_DiaowenRongHe(g_DWRonghe_Item[1], dwId)
	if EquipPoint == -1 then
		return 5
	elseif EquipPoint == -2 then
		return 9
	end

	-- ÅÐ¶ÏµñÎÆºÍ×°±¸ÊÇ·ñÅäÌ×(²»ÖØÐÂÉèÖÃOK°´Å¥ÁË), Í¬Ê±¼ìÑéµñÎÆµÄÐèÇóµÈ¼¶
	if LifeAbility:CheckDwAndEquipPoint(dwId, EquipPoint) <= 0 then
		return 4
	end

	DWRonghe_OK:Enable()
	return 0
end

local EB_BINDED = 1;				-- ÒÑ¾­°ó¶¨
--=========================================================
-- È·¶¨Ö´ÐÐ¹¦ÄÜ
--=========================================================
function DWRonghe_OK_Clicked(okFlag)
	local ret = DWRonghe_Check_AllItem()
	if ret == 1 then
		PushDebugMessage("#{SSXDW_140819_44}")
		return
	elseif ret == 2 then
		PushDebugMessage("#{SSXDW_140819_43}")
		return
	elseif ret == 3 then
		PushDebugMessage("#{SSXDW_140819_46}")
		return
	elseif ret == 4 then
		PushDebugMessage("#{ZBDW_091105_23}")
		return
	elseif ret == 5 then
		PushDebugMessage("#{SSXDW_140819_44}")
		return
	elseif ret == 6 then
		ShowSystemInfo("CLBD_091211_9");	--²»ÄÜÊ¹ÓÃ°ó¶¨ÎïÆ·¶ÔÖØÂ¥½øÐÐµñÎÆ
		return
	elseif ret == 9 then
		PushDebugMessage("#{SSXDW_140819_47}")
		return
	elseif ret == 44 then
		PushDebugMessage("#{GMGameInterface_Script_PlayerMySelf_Info_Money_Not_Enough}")
		return
	end

	if ret == 0 then
		if okFlag ~= nil and okFlag == 1 then
			-- Ö´ÐÐµñÎÆÊ´¿Ì¹¦ÄÜ
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name(g_DWRonghe_RScript_Name)
				Set_XSCRIPT_ScriptID(g_DWRonghe_RScript_ID)
				Set_XSCRIPT_Parameter(0, g_DWRonghe_Action_Type)
				for i = 1, 3 do
					Set_XSCRIPT_Parameter(i, g_DWRonghe_Item[i])
				end
				Set_XSCRIPT_ParamCount(4)
			Send_XSCRIPT()
		else
			-- ¼ì²é°ó¶¨Çé¿ö
			local isNeedConfirm = 0
			if PlayerPackage:GetItemBindStatusByIndex(g_DWRonghe_Item[1]) ~= EB_BINDED then
				-- ¼ì²éµñÎÆºÍµñÎÆÊ´¿ÌÈÜ¼ÁµÄ°ó¶¨Çé¿ö
				if PlayerPackage:GetItemBindStatusByIndex(g_DWRonghe_Item[2]) == EB_BINDED then
					-- µñÎÆÊ´¿Ì·û°ó¶¨ÅÐ¶Ï
					isNeedConfirm = -1
				elseif PlayerPackage:GetItemBindStatusByIndex(g_DWRonghe_Item[3]) == EB_BINDED then
					-- µñÎÆ°ó¶¨ÅÐ¶Ï
					isNeedConfirm = -2
				end
			end

			--[»ÆÊï¹â TT65953 ·Ç°ó¶¨µÄÖØÂ¥½äÖØÂ¥ÓñÓë°ó¶¨µñÎÆÊ¹ÓÃÊ±£¬²»µ¯³ö°ó¶¨ÌáÊ¾µÄÌáÊ¾¿ò ]
			local equipTableIndex	= PlayerPackage : GetItemTableIndex( g_DWRonghe_Item[1] )
			local isEquipBind	= GetItemBindStatus( g_DWRonghe_Item[1] )
			--[ÇüÑå2010.11.24 ÐÂÔö·Ç°ó¶¨ÖØÂ¥ÏµÁÐÎïÆ·]
			if IsUnbindChongLouEquip(equipTableIndex) == 1 then
			--if(equipTableIndex == 10422016 or equipTableIndex == 10423024) then
				if ( 0 == isEquipBind ) then
					isNeedConfirm = 0;
				end
			end
			--[/»ÆÊï¹â TT65953 ·Ç°ó¶¨µÄÖØÂ¥½äÖØÂ¥ÓñÓë°ó¶¨µñÎÆÊ¹ÓÃÊ±£¬²»µ¯³ö°ó¶¨ÌáÊ¾µÄÌáÊ¾¿ò ]

			if isNeedConfirm == 0 or (okFlag ~= nil and okFlag == 2) then
				-- ÏÔÊ¾È·ÈÏ´°¿Ú
				if g_TipsTwice == 1 then
					local dwId = LifeAbility:GetEquitDiaowenIndex(g_DWRonghe_Item[1])
					local dwIdex = LifeAbility:GetDiaowenId(g_DWRonghe_Item[3])
					LifeAbility:ConfirmDiaowenRonghe(0, g_DWRonghe_Item[1], dwId,dwIdex)
					g_TipsTwice = 0
				else
					LifeAbility:ConfirmDiaowenRonghe(1)
				end
			elseif okFlag == nil then
				-- ÏÔÊ¾°ó¶¨È·ÈÏ´°¿Ú
				if g_TipsTwice == 1 then
					local dwId = LifeAbility:GetEquitDiaowenIndex(g_DWRonghe_Item[1])
					local dwIdex = LifeAbility:GetDiaowenId(g_DWRonghe_Item[3])
					LifeAbility:ConfirmDiaowenRonghe(tonumber(isNeedConfirm), dwId, dwIdex)
				else
					LifeAbility:ConfirmDiaowenRonghe(1)
				end
			end
		end
	end
end

--=========================================================
-- ¹Ø±Õ½çÃæ
--=========================================================
function DWRonghe_Close()
	DWRonghe_OnHiden()
	this:Hide()
	return
end

--=========================================================
-- ½çÃæÒþ²Ø
--=========================================================
function DWRonghe_OnHiden()
	StopCareObject_DWRonghe()
	DWRonghe_Clear()
	return
end

--=========================================================
-- ¿ªÊ¼¹ØÐÄNPC£¬
-- ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨Õâ¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
-- Èç¹ûÓÐµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓÐµÄ¡°¹ØÐÄ¡±
--=========================================================
function BeginCareObject_DWRonghe()

	this:CareObject(g_CaredNpc, 1, "DWRonghe")
	return
end

--=========================================================
-- Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function StopCareObject_DWRonghe()
	this:CareObject(g_CaredNpc, 0, "DWRonghe")
	g_CaredNpc = -1
	return
end

--=========================================================
-- Íæ¼Ò½ðÇ®±ä»¯
--=========================================================
function DWRonghe_UserMoneyChanged()
	local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	-- ÅÐ¶Ï½ðÇ®¹»²»¹»
	if selfMoney < g_DWRonghe_DemandMoney then
		return -1
	end
	return 1
end

function DWRonghe_Frame_On_ResetPos()
  DWRonghe_Frame:SetProperty("UnifiedPosition", g_DWRonghe_Frame_UnifiedPosition);
end


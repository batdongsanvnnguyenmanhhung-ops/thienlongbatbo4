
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

local g_DWRonghe_ItemID 		= 38001002 --?????????
local g_DWRonghe_Bind_ItemID 	= 38001003 --??????????

--=========================================================
-- ×¢²á´°¿Ú¹ØÐÄµÄËùÓÐÊÂ¼þ
--=========================================================
function DWRonghe_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_DWCHAICHU")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("RESUME_ENCHASE_GEM",false)
	this:RegisterEvent("MONEY_CHANGE",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)

	this:RegisterEvent("CONFIRM_DWRONGHE")	-- ???????????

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
	-- Ê¼Ö ¿ÉÒÔµã»÷ OK °´Å¥, ÎªÁË·½±ãÌáÊ¾Íæ¼ÒÐÅÏ¢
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
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281) then
		if this:IsVisible() then
			DWRonghe_UpdateBasic()
			if arg0 ~= nil and arg1 ~= nil then
				DWRonghe_Update(arg0, arg1)
				DWRonghe_UpdateBasic()
			end
		end
	elseif (event == "MONEY_CHANGE" or event =="MONEYJZ_CHANGE") then
		DWRonghe_UpdateBasic()
	elseif (event == "RESUME_ENCHASE_GEM" and this:IsVisible()) then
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
	local itemId = PlayerPackage:GetItemTableIndex(i_index)
	local u_index = -1
	if itemId >= 10100000 and itemId <= 12000000 then
		u_index = 1
	end
	if itemId >= 38001002 and itemId <=  38001003 then
		u_index = 2
	elseif itemId >= 30110001 and itemId <= 30111770 then
		u_index = 3
	end
	local IsHaveDiaowen = 0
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
				 IsHaveDiaowen = PlayerPackage:GetEquitDiaowenID(i_index)
				local IsHaveDiaowenEx = PlayerPackage:GetEquitDiaowenIDEx(i_index)
				
				if IsHaveDiaowen ==0 then
					PushDebugMessage("#{SSXDW_140819_40}")
					return
				end
					
				if IsHaveDiaowenEx > 0 and IsHaveDiaowen > 0 then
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

				local dwId1 = LifeAbility:GetDiaowenId(i_index)

				local dwId = LuaFnGetDiaowenId(i_index)

				local dwIdEx = LuaFnGetDiaowenId2(IsHaveDiaowen)

				--ÅÐ¶ÏµñÎÆÊÇ²»ÊÇ²»Í¬ÀàÐÍµÄ
				local EquipPoint = LifeAbility:Can_Diaowen(g_DWRonghe_Item[1], dwId1)
				if dwId  == dwIdEx then
					 PushDebugMessage("#{SSXDW_140819_47}")
					 return
				end
				-- ÅÐ¶ÏµñÎÆºÍ×°±¸ÊÇ·ñÅäÌ×(²»ÖØÐÂÉèÖÃOK°´Å¥ÁË), Í¬Ê±¼ìÑéµñÎÆµÄÐèÇóµÈ¼¶
				if PlayerPackage:CheckDwAndEquipPointEx(dwId1, EquipPoint) <= 0 then
						PushDebugMessage("#{SSXDW_140819_47}")
						return
				end
		else
			-- ²»ÊÇ×°±¸ ²»ÊÇ·û ²»ÊÇµñÎÆ ¸ø¸öÌáÊ¾
			PushDebugMessage("#{SSXDW_140819_40}")
			return
		end

		-- Èç¹û¿ ¸ñÄÚÒÑ¾­ÓÐ¶ÔÓ¦ÎïÆ·ÁË, Ìæ»»Ö®
		if g_DWRonghe_Item[u_index] ~= -1 then
			LifeAbility:Lock_Packet_Item(g_DWRonghe_Item[u_index], 0)
		end
		g_DWRonghe_Object[u_index]:SetActionItem(theAction:GetID())
		LifeAbility:Lock_Packet_Item(i_index, 1)
		g_DWRonghe_Item[u_index] = i_index
		
		-- Èç¹ûÊÇ×°±¸Ìæ»»µÄ»° µñÎÆ ªµô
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
function LuaFnGetDiaowenId(nPos)
	--nDiaoWenID,nDiaoWenLevel,nDiaoWenType
	local nItemID = PlayerPackage:GetItemTableIndex(nPos)
	local nDiaoWenLevel,nDiaoWenType = -1,1
	--nDiaoWenType 1Æ Í¨ 2¼õ¿¹ 3¿¹ÐÔ
	if nItemID >= 30110001 and nItemID <= 30111770 then
		local DWName = PlayerPackage:GetItemName(nItemID)
		local nPos_1 = string.find(DWName,"Kháng")--???????????????????????
		if nPos_1 ~= nil then
			nDiaoWenType = 3
			local nPos_2 = string.find(DWName,"Giäm")
			if nPos_2 ~= nil then
				nDiaoWenType = 2
			end
		end
		return nDiaoWenType
	else
		return -1
	end
end
function LuaFnGetDiaowenId2(nItemID)
	--nDiaoWenID,nDiaoWenLevel,nDiaoWenType

	local nDiaoWenLevel,nDiaoWenType = -1,1
	if nItemID >= 30110001 and nItemID <= 30111770 then
		local DWName = PlayerPackage:GetItemName(nItemID)
		local nPos_1 = string.find(DWName,"Kháng")--???????????????????????
		if nPos_1 ~= nil then
			nDiaoWenType = 3
			local nPos_2 = string.find(DWName,"Giäm")
			if nPos_2 ~= nil then
				nDiaoWenType = 2
			end
		end
		return nDiaoWenType
	else
		return -1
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
		--È¡×°±¸µÄÊ±ºò °ÑµñÎÆÒ² ªÁË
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
-- Ö»ÔÚµã»÷ OK °´Å¥µÄÊ±ºòµ÷ÓÃ â¸öº¯Êý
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
	if PlayerPackage:CheckDwAndEquipPointEx(dwId, EquipPoint) <= 0 then
		return 4
	end

	DWRonghe_OK:Enable()
	return 0
end

local EB_BINDED = 1;				-- ????
--=========================================================
-- È·¶¨Ö´ÐÐ¹¦ÄÜ
--=========================================================
function DWRonghe_OK_Clicked(okFlag)
	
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
		
end

--=========================================================
-- ¹Ø± ½çÃæ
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
-- ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨ â¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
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

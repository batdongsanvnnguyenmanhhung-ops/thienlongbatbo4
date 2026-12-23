--ÌìµÀÍõÈ¨×ªÒÆ
--2019-10-5 15:42:26 åĞÒ£×Ó
local m_EquipBagIndex_A = -1
local m_EquipBagIndex_B = -1

local g_ObjCared = -1
local g_EquipBaoJian_Transfer_Frame_UnifiedPosition

local m_ActionButton_Equip_A
local m_ActionButton_Equip_B
local m_Button_OK

local m_StaticText_NeedMoney
local m_StaticText_HaveJZ
local m_StaticText_HaveMoney

local m_ExtAttrName_A = {}
local m_ExtAttrValue_A = {}
local m_ExtAttrAdd_A = {}

local m_ExtAttrName_B = {}
local m_ExtAttrValue_B = {}
local m_ExtAttrAdd_B = {}

local EquipDataA = ""
local EquipDataB = ""
local EquipDataExA = ""
local EquipDataExB = ""

local m_NeedMonry = { 500000 , 1000000 , 2000000 }

function EquipBaoJian_Transfer_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("ZHIZUN_EQUIP_TRANSFER")
	this:RegisterEvent("ZHIZUN_EQUIP_TRANSFER_PUTIN_EQUIP")
	this:RegisterEvent("ZHIZUN_EQUIP_TRANSFER_RCLICK")
	this:RegisterEvent("ZHIZUN_EQUIP_TRANSFER_REMOVE_EQUIP")
	this:RegisterEvent("UNIT_MONEY")
	this:RegisterEvent("MONEYJZ_CHANGE")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED") 
	this:RegisterEvent("ZHIZUN_EQUIP_RESET_CLOSE") 
	
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
		
end

function EquipBaoJian_Transfer_OnLoad()
	
	g_EquipBaoJian_Transfer_Frame_UnifiedPosition = EquipBaoJian_Transfer_Frame:GetProperty( "UnifiedPosition" )
	
	m_ActionButton_Equip_A = EquipBaoJian_Transfer_BeforeIcon
	m_ActionButton_Equip_B = EquipBaoJian_Transfer_AfterIcon
	
	m_Button_OK = EquipBaoJian_Transfer_OK
	
	m_StaticText_NeedMoney =  EquipBaoJian_Transfer_WantNum
	m_StaticText_HaveJZ =  EquipBaoJian_Transfer_HaveNum
	m_StaticText_HaveMoney =  EquipBaoJian_Transfer_HaveGoldNum
	
	m_ExtAttrName_A[ 1 ] = EquipBaoJian_Transfer_BeforeAttr1
	m_ExtAttrName_A[ 2 ] = EquipBaoJian_Transfer_BeforeAttr2
	m_ExtAttrName_A[ 3 ] = EquipBaoJian_Transfer_BeforeAttr3
	m_ExtAttrName_A[ 4 ] = EquipBaoJian_Transfer_BeforeAttr4
	m_ExtAttrName_A[ 5 ] = EquipBaoJian_Transfer_BeforeAttr5
	m_ExtAttrName_A[ 6 ] = EquipBaoJian_Transfer_BeforeAttr6
	m_ExtAttrName_A[ 7 ] = EquipBaoJian_Transfer_BeforeAttr7
	m_ExtAttrName_A[ 8 ] = EquipBaoJian_Transfer_BeforeAttr8
	m_ExtAttrName_A[ 9 ] = EquipBaoJian_Transfer_BeforeAttr9
	
	m_ExtAttrValue_A[ 1 ] = EquipBaoJian_Transfer_BeforeAttr1_1
	m_ExtAttrValue_A[ 2 ] = EquipBaoJian_Transfer_BeforeAttr2_1
	m_ExtAttrValue_A[ 3 ] = EquipBaoJian_Transfer_BeforeAttr3_1
	m_ExtAttrValue_A[ 4 ] = EquipBaoJian_Transfer_BeforeAttr4_1
	m_ExtAttrValue_A[ 5 ] = EquipBaoJian_Transfer_BeforeAttr5_1
	m_ExtAttrValue_A[ 6 ] = EquipBaoJian_Transfer_BeforeAttr6_1
	m_ExtAttrValue_A[ 7 ] = EquipBaoJian_Transfer_BeforeAttr7_1
	m_ExtAttrValue_A[ 8 ] = EquipBaoJian_Transfer_BeforeAttr8_1
	m_ExtAttrValue_A[ 9 ] = EquipBaoJian_Transfer_BeforeAttr9_1
	
	m_ExtAttrAdd_A[ 1 ] = EquipBaoJian_Transfer_BeforeAttr1_2
	m_ExtAttrAdd_A[ 2 ] = EquipBaoJian_Transfer_BeforeAttr2_2
	m_ExtAttrAdd_A[ 3 ] = EquipBaoJian_Transfer_BeforeAttr3_2
	m_ExtAttrAdd_A[ 4 ] = EquipBaoJian_Transfer_BeforeAttr4_2
	m_ExtAttrAdd_A[ 5 ] = EquipBaoJian_Transfer_BeforeAttr5_2
	m_ExtAttrAdd_A[ 6 ] = EquipBaoJian_Transfer_BeforeAttr6_2
	m_ExtAttrAdd_A[ 7 ] = EquipBaoJian_Transfer_BeforeAttr7_2
	m_ExtAttrAdd_A[ 8 ] = EquipBaoJian_Transfer_BeforeAttr8_2
	m_ExtAttrAdd_A[ 9 ] = EquipBaoJian_Transfer_BeforeAttr9_2
	
	m_ExtAttrName_B[ 1 ] = EquipBaoJian_Transfer_AfterAttr1
	m_ExtAttrName_B[ 2 ] = EquipBaoJian_Transfer_AfterAttr2
	m_ExtAttrName_B[ 3 ] = EquipBaoJian_Transfer_AfterAttr3
	m_ExtAttrName_B[ 4 ] = EquipBaoJian_Transfer_AfterAttr4
	m_ExtAttrName_B[ 5 ] = EquipBaoJian_Transfer_AfterAttr5
	m_ExtAttrName_B[ 6 ] = EquipBaoJian_Transfer_AfterAttr6
	m_ExtAttrName_B[ 7 ] = EquipBaoJian_Transfer_AfterAttr7
	m_ExtAttrName_B[ 8 ] = EquipBaoJian_Transfer_AfterAttr8
	m_ExtAttrName_B[ 9 ] = EquipBaoJian_Transfer_AfterAttr9
	
	m_ExtAttrValue_B[ 1 ] = EquipBaoJian_Transfer_AfterAttr1_1
	m_ExtAttrValue_B[ 2 ] = EquipBaoJian_Transfer_AfterAttr2_1
	m_ExtAttrValue_B[ 3 ] = EquipBaoJian_Transfer_AfterAttr3_1
	m_ExtAttrValue_B[ 4 ] = EquipBaoJian_Transfer_AfterAttr4_1
	m_ExtAttrValue_B[ 5 ] = EquipBaoJian_Transfer_AfterAttr5_1
	m_ExtAttrValue_B[ 6 ] = EquipBaoJian_Transfer_AfterAttr6_1
	m_ExtAttrValue_B[ 7 ] = EquipBaoJian_Transfer_AfterAttr7_1
	m_ExtAttrValue_B[ 8 ] = EquipBaoJian_Transfer_AfterAttr8_1
	m_ExtAttrValue_B[ 9 ] = EquipBaoJian_Transfer_AfterAttr9_1
	
	m_ExtAttrAdd_B[ 1 ] = EquipBaoJian_Transfer_AfterAttr1_2
	m_ExtAttrAdd_B[ 2 ] = EquipBaoJian_Transfer_AfterAttr2_2
	m_ExtAttrAdd_B[ 3 ] = EquipBaoJian_Transfer_AfterAttr3_2
	m_ExtAttrAdd_B[ 4 ] = EquipBaoJian_Transfer_AfterAttr4_2
	m_ExtAttrAdd_B[ 5 ] = EquipBaoJian_Transfer_AfterAttr5_2
	m_ExtAttrAdd_B[ 6 ] = EquipBaoJian_Transfer_AfterAttr6_2
	m_ExtAttrAdd_B[ 7 ] = EquipBaoJian_Transfer_AfterAttr7_2
	m_ExtAttrAdd_B[ 8 ] = EquipBaoJian_Transfer_AfterAttr8_2
	m_ExtAttrAdd_B[ 9 ] = EquipBaoJian_Transfer_AfterAttr9_2
	
end

function EquipBaoJian_Transfer_OnEvent(event)
	    
	if ( event == "UI_COMMAND" and tonumber(arg0) == 2019032204 ) then
		EquipBaoJian_Transfer_Init()
		this:Show()
	end
	
	if event == "ZHIZUN_EQUIP_RESET_CLOSE" then
	
		EquipBaoJian_Transfer_OnCloseClicked()
		return
		
	end
	
	if (event == "ZHIZUN_EQUIP_TRANSFER_PUTIN_EQUIP"  and this:IsVisible()) then
		if tonumber(arg0) ~= nil and tonumber(arg1) ~= nil then
			EquipBaoJian_Transfer_OnItemDragedDropFromBag( tonumber(arg0) ,tonumber(arg1))
		end
		return
	end
	
	if (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if tonumber(arg1) ~= nil then
			EquipBaoJian_Transfer_OnBagItemRClicked( tonumber(arg1) )
		end
		return
	end
	
	if (event == "ZHIZUN_EQUIP_TRANSFER_REMOVE_EQUIP"  and this:IsVisible() ) then
		if tonumber(arg0) ~= nil then
			EquipBaoJian_Transfer_OnItemDragedDropAway( tonumber(arg0) )
		end
		return
	end
	
	if (event == "PACKAGE_ITEM_CHANGED" and this:IsVisible()) then
		if arg0 ~= nil and tonumber(arg0) == m_EquipBagIndex_A then
			EquipBaoJian_Transfer_Refresh()
		end 
		return
	end

	if event == "HIDE_ON_SCENE_TRANSED"  then
        EquipBaoJian_Transfer_CleanUp()
		this:Hide()
	elseif (event == "ADJEST_UI_POS" ) then
		EquipBaoJian_Transfer_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		EquipBaoJian_Transfer_On_ResetPos()
	end
	
	if (event == "UNIT_MONEY" and this:IsVisible() ) then
		m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
		return
	end
	
	if (event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
		return
	end
	
end
--¹Ø±  »ò ´ò¿ª UIÊ± £¬Çå¿ Ò»´Î
function EquipBaoJian_Transfer_CleanUp()

	m_ActionButton_Equip_A:SetActionItem(-1)
	m_ActionButton_Equip_B:SetActionItem(-1)
	
	if m_EquipBagIndex_A ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex_A,0)
	end
	
	if m_EquipBagIndex_B ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex_B,0)
	end

	m_EquipBagIndex_A = -1
	m_EquipBagIndex_B = -1
	m_Button_OK:Disable()
	
	EquipBaoJian_Transfer_BeforeAttrText:SetText("")
	EquipBaoJian_Transfer_AfterAttrText:SetText("")
	
	for i = 1 , 9  do

		m_ExtAttrName_A[ i ] :SetText("")
		m_ExtAttrValue_A[ i ] :SetText("")
		m_ExtAttrAdd_A[ i ] :SetText("")	
		
		m_ExtAttrName_B[ i ] :SetText("")
		m_ExtAttrValue_B[ i ] :SetText("")
		m_ExtAttrAdd_B[ i ] :SetText("")	

	end

	m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
	
end

--UI»Ö¸´µ½µÚÒ»´Î´ò¿ªÊ±µÄ×´Ì¬
function EquipBaoJian_Transfer_Init()
	
	EquipBaoJian_Transfer_CleanUp()
	
	m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
	
end

--UIÃ»ÓĞ×°±¸µÄ×´Ì¬
function EquipBaoJian_Transfer_NoEqup( iSlotIdx )

	if iSlotIdx == 0 then
		
		m_ActionButton_Equip_A:SetActionItem(-1)
		m_ActionButton_Equip_B:SetActionItem(-1)
		
		if m_EquipBagIndex_A ~= -1 then
			LifeAbility : Lock_Packet_Item(m_EquipBagIndex_A,0)
		end
		
			if m_EquipBagIndex_B ~= -1 then
			LifeAbility : Lock_Packet_Item(m_EquipBagIndex_B,0)
		end

		m_EquipBagIndex_A = -1
		m_EquipBagIndex_B = -1

		m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
		m_Button_OK:Disable()
		
		EquipBaoJian_Transfer_BeforeAttrText:SetText("")
		EquipBaoJian_Transfer_AfterAttrText:SetText("")
		
		for i = 1 , 9  do

			m_ExtAttrName_A[ i ] :SetText("")
			m_ExtAttrValue_A[ i ] :SetText("")
			m_ExtAttrAdd_A[ i ] :SetText("")	
			
			m_ExtAttrName_B[ i ] :SetText("")
			m_ExtAttrValue_B[ i ] :SetText("")
			m_ExtAttrAdd_B[ i ] :SetText("")	

		end
		return 
		
	end
	
	if iSlotIdx == 1 then

		m_ActionButton_Equip_B:SetActionItem(-1)
		
		if m_EquipBagIndex_B ~= -1 then
			LifeAbility : Lock_Packet_Item(m_EquipBagIndex_B,0)
		end

		m_EquipBagIndex_B = -1
		
		m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
		m_Button_OK:Disable()
		
		EquipBaoJian_Transfer_AfterAttrText:SetText("")
		
		for i = 1 , 9  do

			m_ExtAttrName_B[ i ] :SetText("")
			m_ExtAttrValue_B[ i ] :SetText("")
			m_ExtAttrAdd_B[ i ] :SetText("")	

		end
		
		return 
		
	end
	
end

--µã»÷Cancel
function EquipBaoJian_Transfer_OnCancelClicked(  )

	EquipBaoJian_Transfer_CleanUp()
	this:Hide()

end

--µã»÷"X"
function EquipBaoJian_Transfer_OnCloseClicked(  )
	
	EquipBaoJian_Transfer_CleanUp()
	this:Hide()
	
end

--OnHide
function EquipBaoJian_Transfer_OnHiden()
	
	EquipBaoJian_Transfer_CleanUp()
	
end

--µã»÷OK
function EquipBaoJian_Transfer_OnOK()

	if m_EquipBagIndex_A == -1 then
		return
	end
	
	if m_EquipBagIndex_B == -1 then
		return
	end

	--ÅĞ¶ÏÊÇ·ñÎª°²È«Ê±¼ä
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZZZB_140910_17}")
		return
	end
	
	--ÊÇ·ñ¼ÓËø
	if PlayerPackage:IsLock( m_EquipBagIndex_A ) == 1 then
		PushDebugMessage("#{ZZZB_150811_323}")	
		return
	end
	
	--ÊÇ·ñ¼ÓËø
	if PlayerPackage:IsLock( m_EquipBagIndex_B ) == 1 then
		PushDebugMessage("#{ZZZB_150811_325}")	
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "EquipEducation_Transfur" )
		Set_XSCRIPT_ScriptID( 900113 )
		Set_XSCRIPT_Parameter( 0, m_EquipBagIndex_A )       				--- ??????
		Set_XSCRIPT_Parameter( 1, m_EquipBagIndex_B )       				--- ??????
		Set_XSCRIPT_ParamCount( 2 )
	Send_XSCRIPT()
	EquipBaoJian_Transfer_Init()
end

--Ë¢ĞÂ½çÃæ
function EquipBaoJian_Transfer_Refresh()
	--Ã»ÓĞÔ´×°±¸Ö±½ÓÇå¿ 
	if m_EquipBagIndex_A == -1 then
		EquipBaoJian_Transfer_NoEqup( 0 )
		return
	end
	
	--Ã»ÓĞÉıÁéµÈ¼¶
	if PlayerPackage:GetBagEquipHandMakeLevel(m_EquipBagIndex_A) == 0 and PlayerPackage:GetBagEquipHandMakeType(m_EquipBagIndex_A) == 0 then
		EquipBaoJian_Transfer_NoEqup( 0 )
		return
	end
	
	local theAction_A = EnumAction(m_EquipBagIndex_A, "packageitem")
	if theAction_A:GetID() == 0 then
		EquipBaoJian_Transfer_NoEqup( 0 )
		return
	end
	
	m_ActionButton_Equip_A:SetActionItem(theAction_A:GetID())
	LifeAbility : Lock_Packet_Item(m_EquipBagIndex_A,1)
	
	local nLevel_a = PlayerPackage:GetBagEquipHandMakeLevel(m_EquipBagIndex_A)
	local nType_a = PlayerPackage:GetBagEquipHandMakeType( m_EquipBagIndex_A )
	local nAddRate_a = PlayerPackage:GetEquipZhiZunType( m_EquipBagIndex_A )

	local nExtAttrCount_A = PlayerPackage:LuaFnGetBagEquipExtAttrCount(m_EquipBagIndex_A)
	if nExtAttrCount_A > 9 then 
		nExtAttrCount_A = 9
	end
	
	local strTemp = "#cfff263Hi®u quä thång linh trß¾c khi chuy¬n: #H+"..tostring(nAddRate_a).."%"
	EquipBaoJian_Transfer_BeforeAttrText:SetText( strTemp )
	
	for i = 1 , nExtAttrCount_A  do
		local attr_type, attr_value = PlayerPackage:LuaFnGetBagEquipExtAttr(m_EquipBagIndex_A, i - 1)	
		local nExtAttrName , nExtAttrAdd = PlayerPackage:GetBagZZItemExtAttr(attr_type,attr_value,nAddRate_a)
		if nExtAttrName ~= "" then
			m_ExtAttrName_A[ i ] :SetText("#cFFCC00"..tostring(nExtAttrName))
			m_ExtAttrValue_A[ i ] :SetText("#cFFCC00+"..tostring(attr_value))
			m_ExtAttrAdd_A[ i ] :SetText("#H+"..tostring(nExtAttrAdd))	
		end
	end
	
	--Ã»ÓĞÔ´×°±¸Ö±½ÓÇå¿ 
	if m_EquipBagIndex_B == -1 then
		EquipBaoJian_Transfer_NoEqup( 1 )
		return
	end
	
	local theAction_B = EnumAction(m_EquipBagIndex_B, "packageitem")
	if theAction_B:GetID() == 0 then
		EquipBaoJian_Transfer_NoEqup( 0 )
		return
	end
	
	m_ActionButton_Equip_B:SetActionItem(theAction_B:GetID())
	LifeAbility : Lock_Packet_Item(m_EquipBagIndex_B,1)
	
	local nExtAttrCount_B = PlayerPackage:LuaFnGetBagEquipExtAttrCount(m_EquipBagIndex_B)
	if nExtAttrCount_B > 9 then 
		nExtAttrCount_B = 9
	end
	
	strTemp = "#cfff263Hi®u quä thång linh sau khi chuy¬n: #H+"..tostring(nAddRate_a).."%"
	EquipBaoJian_Transfer_AfterAttrText:SetText( strTemp )
	
	for i = 1 , nExtAttrCount_B  do
		local attr_type, attr_value = PlayerPackage:LuaFnGetBagEquipExtAttr(m_EquipBagIndex_B, i - 1)
		local nExtAttrName , nExtAttrAdd = PlayerPackage:GetBagZZItemExtAttr(attr_type,attr_value,nAddRate_a)
		if nExtAttrName ~= "" then
			m_ExtAttrName_B[ i ] :SetText("#cFFCC00"..tostring(nExtAttrName))
			m_ExtAttrValue_B[ i ] :SetText("#cFFCC00+"..tostring(attr_value))
			m_ExtAttrAdd_B[ i ] :SetText("#H+"..tostring(nExtAttrAdd))	
		end
	end
	if m_NeedMonry[ nType_a + 1] ~= nil then
		m_StaticText_NeedMoney:SetProperty("MoneyNumber", tostring( m_NeedMonry[ nType_a + 1]  ))
	end
	
	m_Button_OK:Enable()
	
end

--´Ó±³°üÍÏ×§µ½UI
function EquipBaoJian_Transfer_OnItemDragedDropFromBag( iBagIndex , iSlotIdx)
	
	--ÍÏµ½Ô´×°±¸²Û
	if iSlotIdx == 0 then
		EquipDataA = m_EquipBagIndex_A
		EquipDataExA = SuperTooltips:GetPropertys()
		
		--Ã»ÓĞÉıÁéµÈ¼¶
		if PlayerPackage:GetBagEquipHandMakeLevel(iBagIndex) == 0 and PlayerPackage:GetBagEquipHandMakeType(iBagIndex) == 0 then
			PushDebugMessage("#{ZZZB_150811_317}")
			return
		end
		
		--¼ÓËø
		if PlayerPackage:IsLock( iBagIndex ) == 1 then
			PushDebugMessage("#{ZZZB_150811_315}")	
			return
		end
		
		--ÊÍ·ÅÔ­À´µÄ×°±¸
		if m_EquipBagIndex_A ~= -1 then
			LifeAbility : Lock_Packet_Item(m_EquipBagIndex_A,0)
		end
		m_EquipBagIndex_A = iBagIndex
		local EquipID = PlayerPackage:GetItemTableIndex(iBagIndex)	
		if EquipID == nil or EquipID == -1 then
			return
		end
		m_Button_OK:Disable()
		m_Button_OK:Enable()
		--Ë¢ĞÂ½çÃæ
		EquipBaoJian_Transfer_Refresh()
		
		return
		
	end
	
	--ÍÏµ½Ä¿±ê×°±¸²Û
	if iSlotIdx == 1 then
		EquipDataB = iBagIndex
		EquipDataExB = SuperTooltips:GetPropertys()
		--¼ÓËø
		if PlayerPackage:IsLock( iBagIndex ) == 1 then
			PushDebugMessage("#{ZZZB_150811_315}")	
			return
		end
		
		--Ã»ÓĞÔ´×°±¸
		if m_EquipBagIndex_A == -1 then
			PushDebugMessage("#{ZZZB_150811_318}")	
			return
		end
		
		--×°±¸Î»²»Í¬
		if LifeAbility : Get_Equip_Point(m_EquipBagIndex_A) ~= LifeAbility : Get_Equip_Point(iBagIndex) then
			PushDebugMessage("#{ZZZB_150811_313}")	
			return		
		end
		
		local sl_level_a = PlayerPackage:GetBagEquipHandMakeLevel(m_EquipBagIndex_A)
		local sl_type_a = PlayerPackage:GetBagEquipHandMakeType(m_EquipBagIndex_A)
		local sl_level_b = PlayerPackage:GetBagEquipHandMakeLevel(iBagIndex)
		local sl_type_b = PlayerPackage:GetBagEquipHandMakeType(iBagIndex)
		
		--ÉıÁéÀàĞÍ ¸ßÓÚ Ô´×°±¸
		if sl_type_b > sl_type_a then
			PushDebugMessage("#{ZZZB_150811_316}")
			return
		end
		
		--ÉıÁéÀàĞÍÏàµÈ ÉıÁéµÈ¼¶²»Ğ¡ÓÚÔ´×°±¸
		if sl_type_b == sl_type_a then
			if sl_level_b >= sl_level_a then
				PushDebugMessage("#{ZZZB_150811_316}")
				return		
			end
		end
		
		--ÊÍ·ÅÔ­À´µÄ×°±¸
		if m_EquipBagIndex_B ~= -1 then
			LifeAbility : Lock_Packet_Item(m_EquipBagIndex_B,0)
		end
		
		m_EquipBagIndex_B = iBagIndex
		
		--Ë¢ĞÂ½çÃæ
		EquipBaoJian_Transfer_Refresh()
		
		return

	end
end

--´Ó±³°üÄÚÓÒ¼üµã»÷
function EquipBaoJian_Transfer_OnBagItemRClicked( iBagIndex )
	
	--Ô´×°±¸²Û¿ ×Å £¬Ïàµ±ÓÚÍÏÈëÔ´×°±¸²Û
	if m_EquipBagIndex_A == -1 then
		EquipBaoJian_Transfer_OnItemDragedDropFromBag( iBagIndex , 0)
		return
	else
		--Ô´×°±¸Ã»¿  £¬Ïàµ±ÓÚÍÏÈëÄ¿±ê×°±¸²Û
		EquipBaoJian_Transfer_OnItemDragedDropFromBag( iBagIndex , 1)
	end
	
end

--´ÓActionItemÍÏ×§µ½WindowÖ®Íâ
function EquipBaoJian_Transfer_OnItemDragedDropAway( iSlotIdx )
	
	EquipBaoJian_Transfer_NoEqup( iSlotIdx )

end

--ÓÒ¼üµ¥»÷ActionItem
function EquipBaoJian_Transfer_OnActionItemRClicked( iSlotIdx )

	EquipBaoJian_Transfer_NoEqup( iSlotIdx )

end

function EquipBaoJian_Transfer_On_ResetPos()
    EquipBaoJian_Transfer_Frame:SetProperty( "UnifiedPosition", g_EquipBaoJian_Transfer_Frame_UnifiedPosition )
end
local m_EquipBagIndex_A = -1
local m_EquipBagIndex_B = -1

local g_ObjCared = -1
local g_VIP_EquipBaoJian_Transfer_Frame_UnifiedPosition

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

function VIP_EquipBaoJian_Transfer_PreLoad()
		
		this:RegisterEvent("ZHIZUN_EQUIP_VIP_TRANSFER")
		this:RegisterEvent("ZHIZUN_EQUIP_VIP_TRANSFER_PUTIN_EQUIP")
		this:RegisterEvent("ZHIZUN_EQUIP_VIP_TRANSFER_RCLICK")
		this:RegisterEvent("ZHIZUN_EQUIP_VIP_TRANSFER_REMOVE_EQUIP")
		this:RegisterEvent("MONEY_CHANGE_EX",false)
		this:RegisterEvent("MONEYJZ_CHANGE_EX",false)
		this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false) 
		
		this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
		this:RegisterEvent("ADJEST_UI_POS",false)
		this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
		
		this:RegisterEvent("UI_COMMAND")
		
end

function VIP_EquipBaoJian_Transfer_OnLoad()
	
	g_VIP_EquipBaoJian_Transfer_Frame_UnifiedPosition = VIP_EquipBaoJian_Transfer_Frame:GetProperty( "UnifiedPosition" )
	
	m_ActionButton_Equip_A = VIP_EquipBaoJian_Transfer_BeforeIcon
	m_ActionButton_Equip_B = VIP_EquipBaoJian_Transfer_AfterIcon
	
	m_Button_OK = VIP_EquipBaoJian_Transfer_OK
	
	m_StaticText_NeedMoney =  VIP_EquipBaoJian_Transfer_WantNum
	m_StaticText_HaveJZ =  VIP_EquipBaoJian_Transfer_HaveNum
	m_StaticText_HaveMoney =  VIP_EquipBaoJian_Transfer_HaveGoldNum
	
	m_ExtAttrName_A[ 1 ] = VIP_EquipBaoJian_Transfer_BeforeAttr1
	m_ExtAttrName_A[ 2 ] = VIP_EquipBaoJian_Transfer_BeforeAttr2
	m_ExtAttrName_A[ 3 ] = VIP_EquipBaoJian_Transfer_BeforeAttr3
	m_ExtAttrName_A[ 4 ] = VIP_EquipBaoJian_Transfer_BeforeAttr4
	m_ExtAttrName_A[ 5 ] = VIP_EquipBaoJian_Transfer_BeforeAttr5
	m_ExtAttrName_A[ 6 ] = VIP_EquipBaoJian_Transfer_BeforeAttr6
	m_ExtAttrName_A[ 7 ] = VIP_EquipBaoJian_Transfer_BeforeAttr7
	m_ExtAttrName_A[ 8 ] = VIP_EquipBaoJian_Transfer_BeforeAttr8
	m_ExtAttrName_A[ 9 ] = VIP_EquipBaoJian_Transfer_BeforeAttr9
	
	m_ExtAttrValue_A[ 1 ] = VIP_EquipBaoJian_Transfer_BeforeAttr1_1
	m_ExtAttrValue_A[ 2 ] = VIP_EquipBaoJian_Transfer_BeforeAttr2_1
	m_ExtAttrValue_A[ 3 ] = VIP_EquipBaoJian_Transfer_BeforeAttr3_1
	m_ExtAttrValue_A[ 4 ] = VIP_EquipBaoJian_Transfer_BeforeAttr4_1
	m_ExtAttrValue_A[ 5 ] = VIP_EquipBaoJian_Transfer_BeforeAttr5_1
	m_ExtAttrValue_A[ 6 ] = VIP_EquipBaoJian_Transfer_BeforeAttr6_1
	m_ExtAttrValue_A[ 7 ] = VIP_EquipBaoJian_Transfer_BeforeAttr7_1
	m_ExtAttrValue_A[ 8 ] = VIP_EquipBaoJian_Transfer_BeforeAttr8_1
	m_ExtAttrValue_A[ 9 ] = VIP_EquipBaoJian_Transfer_BeforeAttr9_1
	
	m_ExtAttrAdd_A[ 1 ] = VIP_EquipBaoJian_Transfer_BeforeAttr1_2
	m_ExtAttrAdd_A[ 2 ] = VIP_EquipBaoJian_Transfer_BeforeAttr2_2
	m_ExtAttrAdd_A[ 3 ] = VIP_EquipBaoJian_Transfer_BeforeAttr3_2
	m_ExtAttrAdd_A[ 4 ] = VIP_EquipBaoJian_Transfer_BeforeAttr4_2
	m_ExtAttrAdd_A[ 5 ] = VIP_EquipBaoJian_Transfer_BeforeAttr5_2
	m_ExtAttrAdd_A[ 6 ] = VIP_EquipBaoJian_Transfer_BeforeAttr6_2
	m_ExtAttrAdd_A[ 7 ] = VIP_EquipBaoJian_Transfer_BeforeAttr7_2
	m_ExtAttrAdd_A[ 8 ] = VIP_EquipBaoJian_Transfer_BeforeAttr8_2
	m_ExtAttrAdd_A[ 9 ] = VIP_EquipBaoJian_Transfer_BeforeAttr9_2
	
	m_ExtAttrName_B[ 1 ] = VIP_EquipBaoJian_Transfer_AfterAttr1
	m_ExtAttrName_B[ 2 ] = VIP_EquipBaoJian_Transfer_AfterAttr2
	m_ExtAttrName_B[ 3 ] = VIP_EquipBaoJian_Transfer_AfterAttr3
	m_ExtAttrName_B[ 4 ] = VIP_EquipBaoJian_Transfer_AfterAttr4
	m_ExtAttrName_B[ 5 ] = VIP_EquipBaoJian_Transfer_AfterAttr5
	m_ExtAttrName_B[ 6 ] = VIP_EquipBaoJian_Transfer_AfterAttr6
	m_ExtAttrName_B[ 7 ] = VIP_EquipBaoJian_Transfer_AfterAttr7
	m_ExtAttrName_B[ 8 ] = VIP_EquipBaoJian_Transfer_AfterAttr8
	m_ExtAttrName_B[ 9 ] = VIP_EquipBaoJian_Transfer_AfterAttr9
	
	m_ExtAttrValue_B[ 1 ] = VIP_EquipBaoJian_Transfer_AfterAttr1_1
	m_ExtAttrValue_B[ 2 ] = VIP_EquipBaoJian_Transfer_AfterAttr2_1
	m_ExtAttrValue_B[ 3 ] = VIP_EquipBaoJian_Transfer_AfterAttr3_1
	m_ExtAttrValue_B[ 4 ] = VIP_EquipBaoJian_Transfer_AfterAttr4_1
	m_ExtAttrValue_B[ 5 ] = VIP_EquipBaoJian_Transfer_AfterAttr5_1
	m_ExtAttrValue_B[ 6 ] = VIP_EquipBaoJian_Transfer_AfterAttr6_1
	m_ExtAttrValue_B[ 7 ] = VIP_EquipBaoJian_Transfer_AfterAttr7_1
	m_ExtAttrValue_B[ 8 ] = VIP_EquipBaoJian_Transfer_AfterAttr8_1
	m_ExtAttrValue_B[ 9 ] = VIP_EquipBaoJian_Transfer_AfterAttr9_1
	
	m_ExtAttrAdd_B[ 1 ] = VIP_EquipBaoJian_Transfer_AfterAttr1_2
	m_ExtAttrAdd_B[ 2 ] = VIP_EquipBaoJian_Transfer_AfterAttr2_2
	m_ExtAttrAdd_B[ 3 ] = VIP_EquipBaoJian_Transfer_AfterAttr3_2
	m_ExtAttrAdd_B[ 4 ] = VIP_EquipBaoJian_Transfer_AfterAttr4_2
	m_ExtAttrAdd_B[ 5 ] = VIP_EquipBaoJian_Transfer_AfterAttr5_2
	m_ExtAttrAdd_B[ 6 ] = VIP_EquipBaoJian_Transfer_AfterAttr6_2
	m_ExtAttrAdd_B[ 7 ] = VIP_EquipBaoJian_Transfer_AfterAttr7_2
	m_ExtAttrAdd_B[ 8 ] = VIP_EquipBaoJian_Transfer_AfterAttr8_2
	m_ExtAttrAdd_B[ 9 ] = VIP_EquipBaoJian_Transfer_AfterAttr9_2
	
end

function VIP_EquipBaoJian_Transfer_OnEvent(event)
		
	if ( event == "UI_COMMAND" and tonumber(arg0) == 98760005) then

		VIP_EquipBaoJian_Transfer_Init()
		
		local GemUnionPos = Variable:GetVariable("2014SuiShenUnionPos")
		if(GemUnionPos ~= nil) then
			VIP_EquipBaoJian_Transfer_Frame:SetProperty("UnifiedPosition", GemUnionPos);
		end
		VIP_EquipBaoJian_Transfer_FenYe5:SetCheck(1)
		this:Show()
		return
		
	end
	
	if (event == "ZHIZUN_EQUIP_VIP_TRANSFER_PUTIN_EQUIP"  and this:IsVisible()) then
		if tonumber(arg0) ~= nil and tonumber(arg1) ~= nil then
			VIP_EquipBaoJian_Transfer_OnItemDragedDropFromBag( tonumber(arg0) ,tonumber(arg1))
		end
		return
	end
	
	if ( event == "UI_COMMAND" and arg0 == "201107281" and this:IsVisible() ) then
		if tonumber(arg1) ~= nil then
			VIP_EquipBaoJian_Transfer_OnBagItemRClicked( tonumber(arg1) )
		end
		return
	end
	
	if (event == "ZHIZUN_EQUIP_VIP_TRANSFER_REMOVE_EQUIP"  and this:IsVisible() ) then
		if tonumber(arg0) ~= nil then
			VIP_EquipBaoJian_Transfer_OnItemDragedDropAway( tonumber(arg0) )
		end
		return
	end
	
	if (event == "PACKAGE_ITEM_CHANGED_EX") then
		if arg0 ~= nil and tonumber(arg0) == m_EquipBagIndex_A then
			VIP_EquipBaoJian_Transfer_Refresh()
		end 
		return
	end

	if event == "HIDE_ON_SCENE_TRANSED"  then
    VIP_EquipBaoJian_Transfer_CleanUp()
		this:Hide()
	elseif (event == "ADJEST_UI_POS" ) then
		VIP_EquipBaoJian_Transfer_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		VIP_EquipBaoJian_Transfer_On_ResetPos()
	end
	
	if (event == "MONEY_CHANGE_EX") then
		m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
		return
	end
	
	if (event == "MONEYJZ_CHANGE_EX") then
		m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
		return
	end
	
end
--ðóng cØa  ho£c  Tá Khai  UIkhi , thanh Không mµt l¥n
function VIP_EquipBaoJian_Transfer_CleanUp()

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
	
	VIP_EquipBaoJian_Transfer_BeforeAttrText:SetText("")
	VIP_EquipBaoJian_Transfer_AfterAttrText:SetText("")
	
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

--UItr¸ li®u ðªn l¥n ð¥u tiên Tá Khai khi trÕng thái
function VIP_EquipBaoJian_Transfer_Init()
	
	VIP_EquipBaoJian_Transfer_CleanUp()
	
	m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
	
end

--UIkhông có trang b¸ trÕng thái
function VIP_EquipBaoJian_Transfer_NoEqup( iSlotIdx )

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
		
		VIP_EquipBaoJian_Transfer_BeforeAttrText:SetText("")
		VIP_EquipBaoJian_Transfer_AfterAttrText:SetText("")
		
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
		
		VIP_EquipBaoJian_Transfer_AfterAttrText:SetText("")
		
		for i = 1 , 9  do

			m_ExtAttrName_B[ i ] :SetText("")
			m_ExtAttrValue_B[ i ] :SetText("")
			m_ExtAttrAdd_B[ i ] :SetText("")	

		end
		
		return 
		
	end
	
end

--ði¬m ðánh Cancel
function VIP_EquipBaoJian_Transfer_OnCancelClicked(  )

	VIP_EquipBaoJian_Transfer_CleanUp()
	this:Hide()

end

--ði¬m ðánh"X"
function VIP_EquipBaoJian_Transfer_OnCloseClicked(  )
	
	VIP_EquipBaoJian_Transfer_CleanUp()
	this:Hide()
	
end

--OnHide
function VIP_EquipBaoJian_Transfer_OnHiden()
	
	VIP_EquipBaoJian_Transfer_CleanUp()
	
end

--ði¬m ðánh OK
function VIP_EquipBaoJian_Transfer_OnOK()

	if m_EquipBagIndex_A == -1 then
		return
	end
	
	if m_EquipBagIndex_B == -1 then
		return
	end

	--phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZZZB_140910_17}")
		return
	end

	
	--hay không thêm khóa
	if PlayerPackage:IsLock( m_EquipBagIndex_A ) == 1 then
		PushDebugMessage("#{ZZZB_150811_323}")	
		return
	end
	
	--hay không thêm khóa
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
	VIP_EquipBaoJian_Transfer_Init()
end

--näy sinh cái m¾i m£t biên
function VIP_EquipBaoJian_Transfer_Refresh()
	
	
	--không có nguyên trang b¸ trñc tiªp thanh Không
	if m_EquipBagIndex_A == -1 then
		VIP_EquipBaoJian_Transfer_NoEqup( 0 )
		return
	end
	

	
	--không có thång linh c¤p b§c
	if PlayerPackage:GetBagEquipHandMakeLevel(m_EquipBagIndex_A) == 0 and PlayerPackage:GetBagEquipHandMakeType(m_EquipBagIndex_A) == 0 then
		VIP_EquipBaoJian_Transfer_NoEqup( 0 )
		return
	end
	
	local theAction_A = EnumAction(m_EquipBagIndex_A, "packageitem")
	if theAction_A:GetID() == 0 then
		VIP_EquipBaoJian_Transfer_NoEqup( 0 )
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
	
	local strTemp = ScriptGlobal_Format("#{ZZZB_150811_307}",tostring(nAddRate_a))
	VIP_EquipBaoJian_Transfer_BeforeAttrText:SetText( strTemp )
	
	for i = 1 , nExtAttrCount_A  do
		local attr_type, attr_value = PlayerPackage:LuaFnGetBagEquipExtAttr(m_EquipBagIndex_A, i - 1)	
		local nExtAttrName , nExtAttrAdd = PlayerPackage:GetBagZZItemExtAttr(attr_type,attr_value,nAddRate_a)
		if nExtAttrName ~= "" then
			m_ExtAttrName_A[ i ] :SetText("#cFFCC00"..tostring(nExtAttrName))
			m_ExtAttrValue_A[ i ] :SetText("#cFFCC00+"..tostring(attr_value))
			m_ExtAttrAdd_A[ i ] :SetText("#H+"..tostring(nExtAttrAdd))	
		end
	end
	
	--không có nguyên trang b¸ trñc tiªp thanh Không
	if m_EquipBagIndex_B == -1 then
		VIP_EquipBaoJian_Transfer_NoEqup( 1 )
		return
	end
	

	
	local theAction_B = EnumAction(m_EquipBagIndex_B, "packageitem")
	if theAction_B:GetID() == 0 then
		VIP_EquipBaoJian_Transfer_NoEqup( 0 )
		return
	end
	
	m_ActionButton_Equip_B:SetActionItem(theAction_B:GetID())
	LifeAbility : Lock_Packet_Item(m_EquipBagIndex_B,1)
	
	local nExtAttrCount_B = PlayerPackage:LuaFnGetBagEquipExtAttrCount(m_EquipBagIndex_B)
	if nExtAttrCount_B > 9 then 
		nExtAttrCount_B = 9
	end
	
	strTemp = ScriptGlobal_Format("#{ZZZB_150811_308}",tostring(nAddRate_a))
	VIP_EquipBaoJian_Transfer_AfterAttrText:SetText( strTemp )
	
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

--theo tay nãi tha túm ðªn UI
function VIP_EquipBaoJian_Transfer_OnItemDragedDropFromBag( iBagIndex , iSlotIdx)
	
	--kéo dài t¾i nguyên trang b¸ tào
	if iSlotIdx == 0 then
		
		
		EquipDataA = SuperTooltips:GetAuthorInfo()
		EquipDataExA = SuperTooltips:GetPropertys()
		
		--không có thång linh c¤p b§c
		if PlayerPackage:GetBagEquipHandMakeLevel(iBagIndex) == 0 and PlayerPackage:GetBagEquipHandMakeType(iBagIndex) == 0 then
			VIP_EquipBaoJian_Transfer_NoEqup( 0 )
			return
		end
		
		--thêm khóa
		if PlayerPackage:IsLock( iBagIndex ) == 1 then
			PushDebugMessage("#{ZZZB_150811_315}")	
			return
		end
		
		--phóng thích nguyên lai trang b¸
		if m_EquipBagIndex_A ~= -1 then
			LifeAbility : Lock_Packet_Item(m_EquipBagIndex_A,0)
		end
		
		m_EquipBagIndex_A = iBagIndex
		
		--näy sinh cái m¾i m£t biên
		VIP_EquipBaoJian_Transfer_Refresh()
		
		return
		
	end
	
	--kéo dài t¾i møc tiêu trang b¸ tào
	if iSlotIdx == 1 then
		
		EquipDataB = SuperTooltips:GetAuthorInfo()
		EquipDataExB = SuperTooltips:GetPropertys()
		--thêm khóa
		if PlayerPackage:IsLock( iBagIndex ) == 1 then
			PushDebugMessage("#{ZZZB_150811_315}")	
			return
		end
		
		--không có nguyên trang b¸
		if m_EquipBagIndex_A == -1 then
			PushDebugMessage("#{ZZZB_150811_318}")	
			return
		end
		
		
		--trang b¸ v¸ khác nhau
		if LifeAbility : Get_Equip_Point(m_EquipBagIndex_A) ~= LifeAbility : Get_Equip_Point(iBagIndex) then
			PushDebugMessage("#{ZZZB_150811_313}")	
			return		
		end
		
		local sl_level_a = PlayerPackage:GetBagEquipHandMakeLevel(m_EquipBagIndex_A)
		local sl_type_a = PlayerPackage:GetBagEquipHandMakeType(m_EquipBagIndex_A)
		local sl_level_b = PlayerPackage:GetBagEquipHandMakeLevel(iBagIndex)
		local sl_type_b = PlayerPackage:GetBagEquipHandMakeType(iBagIndex)
		
		--thång linh loÕi hình  cao h½n  nguyên trang b¸
		if sl_type_b > sl_type_a then
			PushDebugMessage("#{ZZZB_150811_316}")
			return
		end
		
		--thång linh loÕi hình b¢ng nhau  thång linh c¤p b§c không nhö vu nguyên trang b¸
		if sl_type_b == sl_type_a then
			if sl_level_b >= sl_level_a then
				PushDebugMessage("#{ZZZB_150811_316}")
				return		
			end
		end
		
		--phóng thích nguyên lai trang b¸
		if m_EquipBagIndex_B ~= -1 then
			LifeAbility : Lock_Packet_Item(m_EquipBagIndex_B,0)
		end
		
		m_EquipBagIndex_B = iBagIndex
		
		--näy sinh cái m¾i m£t biên
		VIP_EquipBaoJian_Transfer_Refresh()
		
		return

	end
	
end

--theo tay nãi nµi hæu ki®n ði¬m ðánh
function VIP_EquipBaoJian_Transfer_OnBagItemRClicked( iBagIndex )
	
	--nguyên trang b¸ tào không , tß½ng ðß½ng v¾i kéo vào nguyên trang b¸ tào
	if m_EquipBagIndex_A == -1 then
		VIP_EquipBaoJian_Transfer_OnItemDragedDropFromBag( iBagIndex , 0)
		return
	else
		--nguyên trang b¸ không ränh , tß½ng ðß½ng v¾i kéo vào møc tiêu trang b¸ tào
		VIP_EquipBaoJian_Transfer_OnItemDragedDropFromBag( iBagIndex , 1)
	end
	
end

--theo ActionItemtha túm ðªn Window· ngoài
function VIP_EquipBaoJian_Transfer_OnItemDragedDropAway( iSlotIdx )
	
	VIP_EquipBaoJian_Transfer_NoEqup( iSlotIdx )

end

--hæu ki®n ðan ðánh ActionItem
function VIP_EquipBaoJian_Transfer_OnActionItemRClicked( iSlotIdx )

	VIP_EquipBaoJian_Transfer_NoEqup( iSlotIdx )

end

function VIP_EquipBaoJian_Transfer_On_ResetPos()
    VIP_EquipBaoJian_Transfer_Frame:SetProperty( "UnifiedPosition", g_VIP_EquipBaoJian_Transfer_Frame_UnifiedPosition )
end


function VIP_EquipBaoJian_Transfer_FenYe_Clicked( nIndex )

	Variable:SetVariable("2014SuiShenUnionPos", VIP_EquipBaoJian_Transfer_Frame:GetProperty("UnifiedPosition"), 1)
	VIP_EquipBaoJian_Transfer_OnCloseClicked()
	
	if nIndex == 1 then
		PushEvent("UI_COMMAND", 98760001)
	elseif nIndex == 2 then
		PushEvent("UI_COMMAND", 98760002)
	elseif nIndex == 3 then
		PushEvent("UI_COMMAND", 98760003)
	elseif nIndex == 4 then
		PushEvent("UI_COMMAND", 98760004)
	end
	
end
--装备升灵
--逍遥子 QQ857904341
--modify 2019-7-16 23:02:01 优化内核
--modify 2019-10-5 13:19:40 更换内核，完美实现百分比加成
--//////////////////////////
local m_EquipBagIndex = -1

local g_ObjCared = -1
local g_EquipEducation_ShengLing_Frame_UnifiedPosition

local m_ActionButton_Equip
local m_Button_OK

local m_StaticText_NeedMoney
local m_StaticText_HaveJZ
local m_StaticText_HaveMoney
local EquipData = ""
local EquipDataEx = ""

local m_LevelupNeedItemCount = {
	[ 1 ] = { 5 , 6 ,8 ,10 ,12 ,14 ,16 ,19 ,22} ,
	[ 2 ] = { 25 , 28 ,32 ,36 ,40 ,45 ,50 ,55 ,62} ,
}

function EquipEducation_ShengLing_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("ZHIZUN_EQUIP_LEVELUP")
	this:RegisterEvent("ZHIZUN_EQUIP_LEVELUP_PUTIN_EQUIP")
	this:RegisterEvent("ZHIZUN_EQUIP_LEVELUP_RCLICK")
	this:RegisterEvent("ZHIZUN_EQUIP_LEVELUP_REMOVE_EQUIP")
	this:RegisterEvent("UNIT_MONEY",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED",false) 
	this:RegisterEvent("ZHIZUN_EQUIP_LEVELUP_CLOSE") 
	
	
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function EquipEducation_ShengLing_OnLoad()
	
	g_EquipEducation_ShengLing_Frame_UnifiedPosition = EquipEducation_ShengLing_Frame:GetProperty( "UnifiedPosition" )
	
	m_ActionButton_Equip = EquipEducation_ShengLing_Icon
	
	m_Button_OK = EquipEducation_ShengLing_OK
	
	m_StaticText_NeedMoney =  EquipEducation_ShengLing_DemandMoney
	m_StaticText_HaveJZ =  EquipEducation_ShengLing_SelfJiaozi
	m_StaticText_HaveMoney =  EquipEducation_ShengLing_SelfMoney
	
end

function EquipEducation_ShengLing_OnEvent(event)
	    
	if ( event == "UI_COMMAND" and tonumber(arg0) == 2019032202 )  then
		EquipEducation_ShengLing_Init()
		this:Show()
		g_ObjCared = -1	
		g_ObjCared = Get_XParam_INT(0)
		if g_ObjCared == -1 then
			return
		end
		
		this:CareObject( g_ObjCared, 1)
		return
	end
	
	if event == "ZHIZUN_EQUIP_LEVELUP_CLOSE" then
		EquipEducation_ShengLing_OnCloseClicked()
		return
	end
	
	if (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if arg1 ~= nil then
			EquipEducation_ShengLing_OnBagItemRClicked( tonumber(arg1) )
		end
		return
	end
	
	if (event == "ZHIZUN_EQUIP_LEVELUP_REMOVE_EQUIP"  and this:IsVisible() ) then
		EquipEducation_ShengLing_OnItemDragedDropAway()
		return
	end
	
	if (event == "PACKAGE_ITEM_CHANGED" and this:IsVisible()) then
		if arg0 ~= nil and tonumber(arg0) == m_EquipBagIndex then
			EquipEducation_ShengLing_Refresh()
		end 
		return
	end

	if event == "HIDE_ON_SCENE_TRANSED"  then
		EquipEducation_ShengLing_CleanUp()
		this:Hide()
	elseif (event == "ADJEST_UI_POS" ) then
		EquipEducation_ShengLing_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		EquipEducation_ShengLing_On_ResetPos()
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
--关睜 或 打开 UI时 ，清繝一次
function EquipEducation_ShengLing_CleanUp()

	m_ActionButton_Equip:SetActionItem(-1)
	
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end

	m_EquipBagIndex = -1
	m_Button_OK:Disable()
	
	m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
	
	EquipEducation_ShengLing_Explain:SetText("")
	EquipEducation_ShengLing_Explain1:SetText("")
	EquipEducation_ShengLing_Explain2:SetText("")
	
end

--UI恢复到第一次打开时的状态
function EquipEducation_ShengLing_Init()
	
	EquipEducation_ShengLing_CleanUp()
	
	m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
end

--UI没有装备的状态
function EquipEducation_ShengLing_NoEqup()

	m_ActionButton_Equip:SetActionItem(-1)
	
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end

	m_EquipBagIndex = -1

	EquipEducation_ShengLing_Explain:SetText("")
	EquipEducation_ShengLing_Explain1:SetText("")
	EquipEducation_ShengLing_Explain2:SetText("")
	m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
	m_Button_OK:Disable()
	
end

--点击Cancel
function EquipEducation_ShengLing_OnCancelClicked(  )

	EquipEducation_ShengLing_CleanUp()
	this:Hide()

end

--点击"X"
function EquipEducation_ShengLing_OnCloseClicked(  )

	EquipEducation_ShengLing_CleanUp()
	this:Hide()
	
end

--OnHide
function EquipEducation_ShengLing_OnHiden()
	
	EquipEducation_ShengLing_CleanUp()
	
end

--点击OK
function EquipEducation_ShengLing_OnOK()
	
	if m_EquipBagIndex == -1 then
		return
	end

	--判断是否为安全时间
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZZZB_150811_15}")
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "EquipEducation_ShenLing" )
		Set_XSCRIPT_ScriptID( 900113 )
		Set_XSCRIPT_Parameter( 0, m_EquipBagIndex ) 
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()	
end

--刷新界面
function EquipEducation_ShengLing_Refresh()
	if m_EquipBagIndex == -1 then
		EquipEducation_ShengLing_NoEqup()
		return
	end
	
	local EquipPoint = LifeAbility:Get_Equip_Point(m_EquipBagIndex)
	if EquipPoint == 0 or EquipPoint == -1 or EquipPoint == 16 or EquipPoint == 17 or EquipPoint == 8 or EquipPoint == 18 or EquipPoint == 9 or EquipPoint == 10 then
		EquipEducation_ShengLing_NoEqup()
		return
	end
	
	local theAction = EnumAction(m_EquipBagIndex, "packageitem")
	if theAction:GetID() == 0 then
		EquipEducation_ShengLing_NoEqup()
		return
	end
	
	m_ActionButton_Equip:SetActionItem(theAction:GetID())
	LifeAbility : Lock_Packet_Item(m_EquipBagIndex,1)
	
	local nCurrentLevel = PlayerPackage:GetBagEquipHandMakeLevel(m_EquipBagIndex)
	local nCurrentType = PlayerPackage:GetBagEquipHandMakeType( m_EquipBagIndex )
	if nCurrentLevel == 0 and nCurrentType == 0 then
		EquipEducation_ShengLing_Explain:SetText("#GCh遖 th錸g linh")
	else
		local strText = string.format("#G%s c" , tostring(nCurrentLevel))
		EquipEducation_ShengLing_Explain:SetText(strText)
	end
	
	EquipEducation_ShengLing_Explain1:SetText("#{ZZZB_150811_75}")
	
	local nLevel = PlayerPackage:GetBagEquipHandMakeLevel(m_EquipBagIndex)
	local nType = PlayerPackage:GetBagEquipHandMakeType( m_EquipBagIndex )
	
	if nLevel >= 0 and nLevel <=8 and nType >=0 and nType <= 1 then
		EquipEducation_ShengLing_Explain2:SetText(tostring(m_LevelupNeedItemCount[ nType + 1 ][ nLevel + 1]))
	end
	
	if nType == 0 then
		m_StaticText_NeedMoney:SetProperty("MoneyNumber", "100000")
	elseif nType == 1 then
		m_StaticText_NeedMoney:SetProperty("MoneyNumber", "200000")	
	end
	m_Button_OK:Enable()
end

--从背包内右键点击
function EquipEducation_ShengLing_OnBagItemRClicked( iBagIndex )
	
	local EquipPoint = LifeAbility:Get_Equip_Point(iBagIndex)
	if EquipPoint == -1 or EquipPoint == 16 or EquipPoint == 17 or EquipPoint == 8 or EquipPoint == 18 or EquipPoint == 9 or EquipPoint == 10 then
		PushDebugMessage("#{ZZZB_150811_11}")	--????????
		return
	end
	
	--释放原来的装备
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end
	
	local EquipID = PlayerPackage:GetItemTableIndex(iBagIndex)	
	if EquipID == nil or EquipID == -1 then
        return
	end
	
	EquipData = SuperTooltips:GetAuthorInfo()
	EquipDataEx = SuperTooltips:GetPropertys()
	
	if PlayerPackage:GetBagEquipHandMakeType( iBagIndex ) == 2 then
		PushDebugMessage("#{ZZZB_150811_261}")
		return
	end
	
	if PlayerPackage:GetBagEquipHandMakeLevel(iBagIndex) >= 9 then
		if PlayerPackage:GetBagEquipHandMakeType( iBagIndex ) == 0 then
			PushDebugMessage("#{ZZZB_150811_13}")	--????????????????????
		elseif PlayerPackage:GetBagEquipHandMakeType( iBagIndex ) == 1 then
			PushDebugMessage("#{ZZZB_150811_260}")	--????????????????????
		end
		return
	end
	
	m_Button_OK:Disable()
	m_Button_OK:Enable()
	
	EquipEducation_ShengLing_NoEqup()
	m_EquipBagIndex = iBagIndex
	--刷新界面
	EquipEducation_ShengLing_Refresh()

end
function Lua_GetBagZZItemZZRate(EquipData)
	if EquipData == nil or EquipData == "" then
	    return 0
	end
	local _,nZhiZunAddPer = LuaFnGetEquipZhiZunType(EquipData);
	return nZhiZunAddPer
end
function Lua_GetBagEquipHandMakeLevel(EquipData)
	if EquipData == nil or EquipData == "" then
	    return 0
	end
	local _,_,nZhiZunLevel = LuaFnGetEquipZhiZunType(EquipData);
	return nZhiZunLevel
end
function Lua_GetBagEquipHandMakeType(EquipData)
	if EquipData == nil or EquipData == "" then
	    return 0
	end
	return LuaFnGetEquipZhiZunType(EquipData);
end

--从ActionItem拖拽到Window之外
function EquipEducation_ShengLing_OnItemDragedDropAway(  )
	EquipEducation_ShengLing_NoEqup()
end

--右键单击ActionItem
function EquipEducation_ShengLing_OnActionItemRClicked(  )
	EquipEducation_ShengLing_NoEqup()
end

function EquipEducation_ShengLing_On_ResetPos()
    EquipEducation_ShengLing_Frame:SetProperty( "UnifiedPosition", g_EquipEducation_ShengLing_Frame_UnifiedPosition )
end

function LuaFnGetEquipZhiZunType(szAuthor)
	local nZhiZunType = 0;
	local nZhiZunAddPer = PlayerPackage:GetEquipZhiZunType(szAuthor)
	local nZhiZunAddLevel = 0;
	local nZhiZunAddTab = {
		[0] = {1,2,4,6,8,10,13,16,19},
		[1] = {25,28,31,34,37,40,43,46,50,54},
	}
	if nZhiZunAddPer > 0 and nZhiZunAddPer <= 19 then
		nZhiZunType = 0;--????
		for i = 1,table.getn(nZhiZunAddTab[0]) do
			if nZhiZunAddTab[0][i] == nZhiZunAddPer then
				nZhiZunAddLevel = i;
				break;
			end
		end
	elseif nZhiZunAddPer > 19 and nZhiZunAddPer < 60 then
		nZhiZunType = 1;--????
		for i = 1,table.getn(nZhiZunAddTab[1]) do
			if nZhiZunAddTab[1][i] == nZhiZunAddPer then
				nZhiZunAddLevel = i - 1;
				break;
			end
		end
	elseif nZhiZunAddPer >= 60 then
		nZhiZunType = 2;--????
	end

	return nZhiZunType,nZhiZunAddPer,nZhiZunAddLevel
end
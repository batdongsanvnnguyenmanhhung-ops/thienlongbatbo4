--thiên ðÕo vß½ng quy«n tiªn giai
--2019-10-5 15: 39: 07  Tiêu Dao TØ
local g_EquipEducation_JinJie2_Frame_UnifiedPosition = nil 

local m_StaticText_NeedItem
local m_StaticText_HaveItem
local m_ActionButton_Equip
local m_EquipBagIndex = -1
local m_Button_OK
local m_StaticText_NeedMoney

local m_StaticText_HaveMoney
local m_StaticText_HaveJZ

local m_ItemIndex_Bind = 20800031	--????????
local m_ItemIndex = 20800032	--????
local item_count = 0
local item_count_bind = 0

local EquipDataEx = ""
local EquipData = ""

function EquipEducation_JinJie2_PreLoad()

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")
	this:RegisterEvent("OBJECT_CARED_EVENT")
	this:RegisterEvent("ZHIZUN_EQUIP_UPGRADE_V2",true)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")
	this:RegisterEvent("ZHIZUN2_EQUIP_UPGRADE_RCLICK")
	this:RegisterEvent("ZHIZUN2_EQUIP_UPGRADE_PUTIN_EQUIP")
	this:RegisterEvent("ZHIZUN2_EQUIP_UPGRADE_REMOVE_EQUIP")
	this:RegisterEvent("UNIT_MONEY")
	this:RegisterEvent("MONEYJZ_CHANGE")
    this:RegisterEvent("UI_COMMAND")
end 

-- EquipEducation_JinJie2_Close => TLBB_ButtonClose
-- EquipEducation_JinJie2_DragTitle => TLBB_DragTitle
-- EquipEducation_JinJie2_Client => DefaultWindow
function EquipEducation_JinJie2_OnLoad()
	g_EquipEducation_JinJie2_Frame_UnifiedPosition = EquipEducation_JinJie2_Frame:GetProperty("UnifiedPosition");
	
	m_StaticText_HaveItem = EquipEducation_JinJie2_ZWLPHold
	m_ActionButton_Equip = EquipEducation_JinJie2_Icon
	m_Button_OK = EquipEducation_JinJie2_OK
	m_StaticText_NeedMoney = EquipEducation_JinJie2_DemandMoney
	m_StaticText_NeedItem = EquipEducation_JinJie2_ZWLPNeed
	m_StaticText_HaveMoney = EquipEducation_JinJie2_SelfMoney
	m_StaticText_HaveJZ = EquipEducation_JinJie2_SelfJiaozi
end

function EquipEducation_JinJie2_OnEvent(event)
	if(event == "ADJEST_UI_POS") then
		EquipEducation_JinJie2_On_ResetPos()
	elseif(event == "VIEW_RESOLUTION_CHANGED") then
		EquipEducation_JinJie2_On_ResetPos()
	elseif(event == "HIDE_ON_SCENE_TRANSED") then
		EquipEducation_JinJie2_OnHiden()
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		EquipEducation_JinJie2_CareObj()
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 2019032203 ) then
		local nObjServerID = Get_XParam_INT(0)
		item_count = tonumber(Get_XParam_INT(1)) or 0
		item_count_bind = tonumber(Get_XParam_INT(2)) or 0
		EquipEducation_JinJie2_Init()	
		this:Show()
		-- PushDebugMessage("nObjServerID="..nObjServerID)
		EquipEducation_JinJie2_BeginCareObject(nObjServerID)
	elseif (event == "PACKAGE_ITEM_CHANGED") then
		if arg0 ~= nil and tonumber(arg0) == m_EquipBagIndex then
			EquipEducation_JinJie2_Refresh()
		end 
		
		m_StaticText_HaveItem:SetText(tostring(item_count + item_count_bind))
		return
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if arg1 ~= nil then
			EquipEducation_JinJie2_OnBagItemRClicked( tonumber(arg1) )
		end
		return
	elseif (event == "ZHIZUN2_EQUIP_UPGRADE_REMOVE_EQUIP") then
		EquipEducation_JinJie2_OnItemDragedDropAway()
		return		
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

function EquipEducation_JinJie2_CareObj()
	if(tonumber(arg0) ~= g_objCareID) then
		return;
	end
	--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
	if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
		--hüy bö quan tâm
		EquipEducation_JinJie2_StopCareObject(g_objCareID)
		EquipEducation_JinJie2_OnHiden()
	end		
end

function EquipEducation_JinJie2_StopCareObject(objCaredId)
	this:CareObject(objCaredId, 0, "EquipEducation_JinJie2");
	g_objCareID = -1;
end

function EquipEducation_JinJie2_BeginCareObject(objid)
	g_Object = objid
	this:CareObject(g_Object, 1);
end

function EquipEducation_JinJie2_On_ResetPos()
	EquipEducation_JinJie2_Frame:SetProperty("UnifiedPosition", g_EquipEducation_JinJie2_Frame_UnifiedPosition)
end


function EquipEducation_JinJie2_OnHiden()
	EquipEducation_JinJie2_CleanUp()
	this:Hide()
end

function EquipEducation_JinJie2_OnCloseClicked()
	EquipEducation_JinJie2_CleanUp()
	this:Hide()
end


function EquipEducation_JinJie2_Init()
	EquipEducation_JinJie2_CleanUp()

	m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
	
	m_StaticText_HaveItem:SetText(tostring(item_count + item_count_bind))
end

function EquipEducation_JinJie2_CleanUp()
	m_ActionButton_Equip:SetActionItem(-1)
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end
	m_EquipBagIndex = -1
	m_Button_OK:Disable()
	
	m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
	m_StaticText_NeedItem:SetText("0")
end

--theo tay nãi nµi hæu ki®n ði¬m ðánh
function EquipEducation_JinJie2_OnBagItemRClicked( iBagIndex )
	
	local EquipPoint = LifeAbility : Get_Equip_Point(iBagIndex)
	if EquipPoint == 0 or EquipPoint == -1 or EquipPoint == 16 or EquipPoint == 17 or EquipPoint == 8 or EquipPoint == 18 or EquipPoint == 9 or EquipPoint == 10 then
		PushDebugMessage("#{FMYZ_180529_33}")	--????????
		return
	end
	
	EquipData = SuperTooltips:GetAuthorInfo()
	EquipDataEx = SuperTooltips:GetPropertys()
		
	if PlayerPackage:GetBagEquipHandMakeType( iBagIndex ) >= 2 then
		PushDebugMessage("#{FMYZ_180529_34}")	--?????????
		return
	end
	
	if PlayerPackage:GetBagEquipHandMakeLevel(iBagIndex) < 9 then
		PushDebugMessage("#{FMYZ_180529_35}")	--??????
		return
	end	
	
	--phóng thích nguyên lai trang b¸
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end
	
	local EquipID = PlayerPackage:GetItemTableIndex(iBagIndex)	
	if EquipID == nil or EquipID == -1 then
        return
	end
	
	m_Button_OK:Disable()
	m_Button_OK:Enable()
	
	EquipEducation_JinJie2_NoEqup()
	m_EquipBagIndex = iBagIndex
	--näy sinh cái m¾i m£t biên
	EquipEducation_JinJie2_Refresh()


end

function EquipEducation_JinJie2_OnActionItemRClicked()
	EquipEducation_JinJie2_NoEqup()
end

--UIkhông có trang b¸ trÕng thái
function EquipEducation_JinJie2_NoEqup()

	m_ActionButton_Equip:SetActionItem(-1)
	
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end

	m_EquipBagIndex = -1
	
	m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
	m_StaticText_NeedItem:SetText("0")
	m_Button_OK:Disable()
	
end


--näy sinh cái m¾i m£t biên
function EquipEducation_JinJie2_Refresh()
	
	if m_EquipBagIndex == -1 then
	
		EquipEducation_JinJie2_NoEqup()
		return
		
	end
	
	local EquipPoint = LifeAbility : Get_Equip_Point(m_EquipBagIndex)
	if EquipPoint == -1 or EquipPoint == 16 or EquipPoint == 17 or EquipPoint == 8 or EquipPoint == 18 or EquipPoint == 9 or EquipPoint == 10 then
		EquipEducation_JinJie2_NoEqup()	--????????
		return
	end
	if PlayerPackage:GetBagEquipHandMakeType( m_EquipBagIndex ) >= 2 then
		EquipEducation_JinJie2_NoEqup()	--?????????
		return
	end
	
	if PlayerPackage:GetBagEquipHandMakeLevel(m_EquipBagIndex) < 9 then
		EquipEducation_JinJie2_NoEqup()	--??????
		return
	end
	
	local theAction = EnumAction(m_EquipBagIndex, "packageitem")
	if theAction:GetID() == 0 then
		
		EquipEducation_JinJie2_NoEqup()
		return
		
	end
	
	m_ActionButton_Equip:SetActionItem(theAction:GetID())
	LifeAbility : Lock_Packet_Item(m_EquipBagIndex,1)
	
	m_StaticText_NeedMoney:SetProperty("MoneyNumber", "500000")

	m_StaticText_NeedItem:SetText("60")

	m_Button_OK:Enable()
	
end

function EquipEducation_JinJie2_OnOK()
	if m_EquipBagIndex == -1 then
		return
	end

	--phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZZZB_150811_15}")
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "EquipEducation_JingJie" )
		Set_XSCRIPT_ScriptID( 900113 )
		Set_XSCRIPT_Parameter( 0, m_EquipBagIndex )       	--- ??????
		Set_XSCRIPT_ParamCount( 1 )
	Send_XSCRIPT()	
	EquipEducation_JinJie2_OnHiden()
	
end

function EquipEducation_JinJie2_OnItemDragedDropAway()
	EquipEducation_JinJie2_NoEqup()
end


function EquipEducation_JinJie2_OnCancelClicked()
	EquipEducation_JinJie2_OnCloseClicked()
end
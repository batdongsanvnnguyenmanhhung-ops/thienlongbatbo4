-- m· rµng thuµc tính H÷c m£t biên
-- build 2019-7-24 19: 55: 08  Tiêu Dao TØ
local m_UI_NUM = 20110729
local m_ObjCared = -1
local m_Equip_Idx = -1
local m_LWInfo = ""

--m· rµng thuµc tính H÷c loÕi hình
local UI_TYPE_ATTRSTUDY_HP		= 0		--???
local UI_TYPE_ATTRSTUDY_RESIST	= 1		--????
local UI_TYPE_ATTRSTUDY_BUFF	= 2		--??BUFF

--c¤p phøc vø khí truy«n t¯ng tham s¯
local TYPE_COMPOUND				= 1
local TYPE_STARUP				= 2
local TYPE_PRORESET				= 3
local TYPE_ATTRSTUDY_HP			= 4
local TYPE_ATTRSTUDY_BUFF		= 5
local TYPE_ATTRSTUDY_RESIST		= 6
local TYPE_ATTRLEVELUP_HP		= 7
local TYPE_ATTRLEVELUP_BUFF		= 8
local TYPE_ATTRLEVELUP_RESIST	= 9

--cái khác
local m_UIType = 0
local m_needMoney = 0
local m_needConfirm = 1
local m_IsReady = 0
local m_select = -1
--local m_DefaultHight = 400	--cam ch¸u ðµ cao
--local m_FrameHight = 460	--cØa s± ðµ cao

--Long Vån ba m· rµng thuµc tính hß¾ng dçn tra cÑu hào lúc ð¥u
local m_LearnMoney			= 10000						--?????????
local m_DepleteItemNum		= 10						--???·????????
local m_DepleteItemHp		= { 20310181, 20310189 }	--???·?
local m_DepleteItemResist	= { 20310182, 20310190 }	--???·?
local m_DepleteItemBuff		= { 20310183, 20310191 }	--???·?

local m_ResistIdSection =	{							--?????????????
								{MinId = 21, MaxId = 30},				--?
								{MinId = 31, MaxId = 40},				--?
								{MinId = 41, MaxId = 50},				--?
								{MinId = 51, MaxId = 60},				--?
							}
local m_BuffIdSection =	{							--????
								{MinId = 11, MaxId = 20},				--?
								{MinId = 61, MaxId = 70},				--?
								{MinId = 71, MaxId = 80},				--?
								{MinId = 81, MaxId = 90},				--?
							}

local m_AttrExList = {}


--PreLoad-LongwenExtraPropertyStudy2.lua
function LongwenExtraPropertyStudy2_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UNIT_MONEY");
	this:RegisterEvent("MONEYJZ_CHANGE");
	this:RegisterEvent("PACKAGE_ITEM_CHANGED");
	this:RegisterEvent("AFTER_UPDATE_LW_BIND_CONFIRM")
end

--OnLoad
function LongwenExtraPropertyStudy2_OnLoad()
	m_AttrExList[1] = LongwenExtraPropertyStudy2_Property1			--?
	m_AttrExList[2] = LongwenExtraPropertyStudy2_Property3			--?
	m_AttrExList[3] = LongwenExtraPropertyStudy2_Property2			--?
	m_AttrExList[4] = LongwenExtraPropertyStudy2_Property4			--?
end

--OnEvent
function LongwenExtraPropertyStudy2_OnEvent(event)

	if (event == "UI_COMMAND" and tonumber(arg0) == m_UI_NUM) then
		
		LongwenExtraPropertyStudy2_BeginCareObj( Get_XParam_INT(0) );
		m_UIType = tonumber(Get_XParam_INT(1))
		
		if m_UIType == UI_TYPE_ATTRSTUDY_RESIST or m_UIType == UI_TYPE_ATTRSTUDY_BUFF then
			LongwenExtraPropertyStudy2_Update(-1)
			LongwenExtraPropertyStudy2_Item_Change(-1)
			LongwenExtraPropertyStudy2_UICheck()
			this:Show();
		end
	elseif (event == "UNIT_MONEY" and this:IsVisible()) then
		LongwenExtraPropertyStudy2_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));

	elseif (event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		LongwenExtraPropertyStudy2_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))

	elseif (event == "PACKAGE_ITEM_CHANGED" and this:IsVisible()) then
		if arg0 ~= nil and tonumber(arg0) == m_Equip_Idx then
			LongwenExtraPropertyStudy2_Item_Change(tonumber(arg0))
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if m_UIType == UI_TYPE_ATTRSTUDY_RESIST or m_UIType == UI_TYPE_ATTRSTUDY_BUFF then
			if arg1 ~= nil  then
				LongwenExtraPropertyStudy2_Update( tonumber(arg1) )
			end
		end
	elseif (event == "AFTER_UPDATE_LW_BIND_CONFIRM" and this:IsVisible()) then
		LongwenExtraPropertyStudy2_OK_Clicked_Continue()
		
	end
end

--Update UI
function LongwenExtraPropertyStudy2_Update(itemIdx)
	
	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then

		if m_UIType == UI_TYPE_ATTRSTUDY_RESIST or m_UIType == UI_TYPE_ATTRSTUDY_BUFF then
			if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
				PushDebugMessage("#{LW_KVK_110704_07}") -- ?????????
				return
			end
		end
		
		if m_Equip_Idx ~= -1 then
			LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		end

		LongwenExtraPropertyStudy2_Object:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(itemIdx,1);
		m_Equip_Idx = itemIdx

	else
		LongwenExtraPropertyStudy2_Object:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		m_Equip_Idx = -1;
	end
	
	LongwenExtraPropertyStudy2_UICheck();
end


function LongwenExtraPropertyStudy2_Item_Change(itemIdx)

	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then
		
		if m_UIType == UI_TYPE_ATTRSTUDY_RESIST or m_UIType == UI_TYPE_ATTRSTUDY_BUFF then
			local ItemID = PlayerPackage : GetItemTableIndex(itemIdx)
			if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
				PushDebugMessage("#{LW_KVK_110704_07}") -- ?????????
				return
			end
		end
		
		if m_Equip_Idx ~= -1 then
			LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		end
		
		LongwenExtraPropertyStudy2_Object:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(itemIdx,1);
		m_Equip_Idx = itemIdx
		
	else
		LongwenExtraPropertyStudy2_Object:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		m_Equip_Idx = -1;
	end
	LongwenExtraPropertyStudy2_UICheck();

end

--Select 1 Attr
function LongwenExtraPropertyStudy2_Select_AttrEx(idx)
	m_select = idx
	LongwenExtraPropertyStudy2_UICheck()
end

--Care Obj
function LongwenExtraPropertyStudy2_BeginCareObj(obj_id)

	m_ObjCared = DataPool : GetNPCIDByServerID(obj_id);
	this:CareObject(m_ObjCared, 1);
end

--OnOK
function LongwenExtraPropertyStudy2_OK_Clicked()
	if m_Equip_Idx == -1 then
		return
	end
	-- phán ðoán hay không Vi an toàn th¶i gian 2012. 6. 8-LIUBO
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZYXT_120528_16}")
		return
	end
	
	if m_UIType == UI_TYPE_ATTRSTUDY_RESIST or m_UIType == UI_TYPE_ATTRSTUDY_BUFF then
		if LifeAbility:Get_Equip_Point(m_Equip_Idx) ~= 9 then
			PushDebugMessage("#{LW_KVK_110704_07}") -- ?????????
			return
		end
		local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
		
		if selfMoney < m_LearnMoney then
			PushDebugMessage("#{LW_KVK_110704_13}")  --???????????????????
			return
		end
		
		LongwenExtraPropertyStudy2_OK_Clicked_Continue()
	end
end

--OnOK
function LongwenExtraPropertyStudy2_OK_Clicked_Continue()
	if m_Equip_Idx == -1 then
		return
	end

	if m_UIType == UI_TYPE_ATTRSTUDY_RESIST then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("Lw_Op_Do")
			Set_XSCRIPT_ScriptID(892003)
			Set_XSCRIPT_Parameter(0, TYPE_ATTRSTUDY_RESIST)
			Set_XSCRIPT_Parameter(1, m_Equip_Idx)
			Set_XSCRIPT_Parameter(2, m_select)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	end
	if m_UIType == UI_TYPE_ATTRSTUDY_BUFF then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("Lw_Op_Do")
			Set_XSCRIPT_ScriptID(892003)
			Set_XSCRIPT_Parameter(0, TYPE_ATTRSTUDY_BUFF)
			Set_XSCRIPT_Parameter(1, m_Equip_Idx)
			Set_XSCRIPT_Parameter(2, m_select)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	end
end


--Right button clicked
function LongwenExtraPropertyStudy2_Resume_Equip()
	LongwenExtraPropertyStudy2_Update(-1)
end


function LongwenExtraPropertyStudy2_UICheck()
	LongwenExtraPropertyStudy2_SelfMoney:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	LongwenExtraPropertyStudy2_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
	LongwenExtraPropertyStudy2_NeedMoney : SetProperty("MoneyNumber", 0)
	LongwenExtraPropertyStudy2_OK:Disable()
	LongwenExtraPropertyStudy2_Info:SetText("")
	--LongwenExtraPropertyStudy2_Frame:SetProperty("AbsoluteHeight", m_DefaultHight)

	for i = 1 , 4 do
		m_AttrExList[i]:SetCheck(0)
	end


	if m_UIType == UI_TYPE_ATTRSTUDY_RESIST then
		LongwenExtraPropertyStudy2_Property1:SetText("#{LW_KVK_XML_21}")
		LongwenExtraPropertyStudy2_Property2:SetText("#{LW_KVK_XML_22}")
		LongwenExtraPropertyStudy2_Property3:SetText("#{LW_KVK_XML_23}")
		LongwenExtraPropertyStudy2_Property4:SetText("#{LW_KVK_XML_24}")
		LongwenExtraPropertyStudy2_Info:SetText("#{LW_KVK_XML_20}")
	elseif m_UIType == UI_TYPE_ATTRSTUDY_BUFF then
		LongwenExtraPropertyStudy2_Property1:SetText("#{LW_KVK_XML_52}")
		LongwenExtraPropertyStudy2_Property2:SetText("#{LW_KVK_XML_53}")
		LongwenExtraPropertyStudy2_Property3:SetText("#{LW_KVK_XML_54}")
		LongwenExtraPropertyStudy2_Property4:SetText("#{LW_KVK_XML_55}")
		LongwenExtraPropertyStudy2_Info:SetText("#{LW_KVK_XML_25}")
	end
	
	if m_Equip_Idx ~= -1 then
		
		if m_select < 1 or m_select > 4 then
			return
		end
		
		m_AttrExList[m_select]:SetCheck(1)
		
		if m_UIType == UI_TYPE_ATTRSTUDY_RESIST or m_UIType == UI_TYPE_ATTRSTUDY_BUFF then
			LongwenExtraPropertyStudy2_NeedMoney : SetProperty("MoneyNumber", m_LearnMoney)
		end
		
		LongwenExtraPropertyStudy2_OK:Enable()
	else
		m_select = -1
	end
end

--CleanUp
function LongwenExtraPropertyStudy2_CleanUp()
end

--close & cancel
function LongwenExtraPropertyStudy2_Close()
	this:Hide()
end

function LongwenExtraPropertyStudy2_Cancel_Clicked()
	this:Hide()
end

--handle Hide Event
function LongwenExtraPropertyStudy2_Frame_OnHiden()
	LongwenExtraPropertyStudy2_Update(-1)
	LongwenExtraPropertyStudy2_Item_Change(-1)
end

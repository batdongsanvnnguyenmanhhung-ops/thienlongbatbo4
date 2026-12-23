-- Long Vån thuµc tính H÷c
-- build 2019-7-24 19: 49: 42  Tiêu Dao TØ
local m_UI_NUM = 20110728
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

--local m_DefaultHight = 400	--cam ch¸u ðµ cao
--local m_FrameHight = 460	--cØa s± ðµ cao

--Long Vån ba m· rµng thuµc tính hß¾ng dçn tra cÑu hào lúc ð¥u
local m_LearnMoney = 10000								--?????????
local m_DepleteItemNum = 10							--???·??????????
local m_DepleteItemHp		= { 20310181, 20310189 }	--???·?
local m_DepleteItemResist	= { 20310182, 20310190 }	--???·?
local m_DepleteItemBuff		= { 20310183, 20310191 }	--???·?


--PreLoad-LongwenExtraPropertyStudy.lua
function LongwenExtraPropertyStudy_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_LW_ATTRSTUDY")
	this:RegisterEvent("UNIT_MONEY");
	this:RegisterEvent("MONEYJZ_CHANGE");
	this:RegisterEvent("PACKAGE_ITEM_CHANGED");
	this:RegisterEvent("AFTER_UPDATE_LW_BIND_CONFIRM")
end

--OnLoad
function LongwenExtraPropertyStudy_OnLoad()
end

--OnEvent
function LongwenExtraPropertyStudy_OnEvent(event)

	if (event == "UI_COMMAND" and tonumber(arg0) == m_UI_NUM) then
		
		LongwenExtraPropertyStudy_BeginCareObj( Get_XParam_INT(0) );
		m_UIType = Get_XParam_INT(1)
		
		if m_UIType == UI_TYPE_ATTRSTUDY_HP then
		
		LongwenExtraPropertyStudy_Update(-1)
		LongwenExtraPropertyStudy_Item_Change(-1)
		LongwenExtraPropertyStudy_UICheck()
		this:Show();
		
		end

	elseif (event == "UPDATE_LW_ATTRSTUDY" and this:IsVisible() ) then
		if m_UIType == UI_TYPE_ATTRSTUDY_HP then
						
			if arg0 ~= nil then
				LongwenExtraPropertyStudy_Update( tonumber(arg0) )
			end
		end
	elseif (event == "UNIT_MONEY" and this:IsVisible()) then
		LongwenExtraPropertyStudy_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));

	elseif (event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		LongwenExtraPropertyStudy_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))

	elseif (event == "PACKAGE_ITEM_CHANGED" and this:IsVisible()) then
		if arg0 ~= nil and tonumber(arg0) == m_Equip_Idx then
			LongwenExtraPropertyStudy_Item_Change(m_Equip_Idx)
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if arg1 ~= nil  then
			LongwenExtraPropertyStudy_Update( tonumber(arg1) )
		end	
	elseif (event == "AFTER_UPDATE_LW_BIND_CONFIRM" and this:IsVisible()) then
		LongwenExtraPropertyStudy_OK_Clicked_Continue()
		
	end
end

--Update UI
function LongwenExtraPropertyStudy_Update(itemIdx)
	
	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then

		if m_UIType == UI_TYPE_ATTRSTUDY_HP then
			if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
				PushDebugMessage("#{LW_KVK_110704_07}") -- ?????????
				return
			end
			
			if m_Equip_Idx ~= -1 then
				LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
			end
			
			LongwenExtraPropertyStudy_Object:SetActionItem(theAction:GetID());
			LifeAbility : Lock_Packet_Item(itemIdx,1);
			m_Equip_Idx = itemIdx
			
		end
	
	else
		LongwenExtraPropertyStudy_Object:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		m_Equip_Idx = -1;
	end
	
	LongwenExtraPropertyStudy_UICheck();
end

function LongwenExtraPropertyStudy_Item_Change(itemIdx)

	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then
		
		if m_UIType == UI_TYPE_ATTRSTUDY_HP then
			
			if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
				PushDebugMessage("#{LW_KVK_110704_07}") -- ?????????
				return
			end
					
			if m_Equip_Idx ~= -1 then
				LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
			end
			
			LongwenExtraPropertyStudy_Object:SetActionItem(theAction:GetID());
			LifeAbility : Lock_Packet_Item(itemIdx,1);
			m_Equip_Idx = itemIdx
			
		end
		
	else
		LongwenExtraPropertyStudy_Object:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		m_Equip_Idx = -1;
	end
	LongwenExtraPropertyStudy_UICheck();
	
end

--Care Obj
function LongwenExtraPropertyStudy_BeginCareObj(obj_id)

	m_ObjCared = DataPool : GetNPCIDByServerID(obj_id);
	this:CareObject(m_ObjCared, 1);
end

--OnOK
function LongwenExtraPropertyStudy_OK_Clicked()
	if m_Equip_Idx == -1 then
		return
	end
	-- phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZYXT_120528_16}")
		return
	end

	if m_UIType == UI_TYPE_ATTRSTUDY_HP then
		
		-- phán ðoán ngß¶i ch½i tài li®u hay không cûng ðü
		
		local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
		
		if selfMoney < m_LearnMoney then
			PushDebugMessage("#{LW_KVK_110704_13}")  --???????????????????
			return
		end
				
		LongwenExtraPropertyStudy_OK_Clicked_Continue()
		
	end
end

--OnOK
function LongwenExtraPropertyStudy_OK_Clicked_Continue()
	if m_Equip_Idx == -1 then
		return
	end
	if m_UIType == UI_TYPE_ATTRSTUDY_HP then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("Lw_Op_Do");
			Set_XSCRIPT_ScriptID(892003);
			Set_XSCRIPT_Parameter(0,TYPE_ATTRSTUDY_HP);
			Set_XSCRIPT_Parameter(1,m_Equip_Idx);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
	end
end


--Right button clicked
function LongwenExtraPropertyStudy_Resume_Equip()
	LongwenExtraPropertyStudy_Update(-1)
end


function LongwenExtraPropertyStudy_UICheck()
	LongwenExtraPropertyStudy_SelfMoney:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	LongwenExtraPropertyStudy_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
	LongwenExtraPropertyStudy_NeedMoney : SetProperty("MoneyNumber", 0)
	LongwenExtraPropertyStudy_OK:Disable()
	LongwenExtraPropertyStudy_Info:SetText("")

	if m_UIType == UI_TYPE_ATTRSTUDY_HP then
		LongwenExtraPropertyStudy_Info:SetText("#{LW_KVK_XML_18}")
	end
	
	if m_Equip_Idx ~= -1 then
		
		if m_UIType == UI_TYPE_ATTRSTUDY_HP then
			LongwenExtraPropertyStudy_NeedMoney : SetProperty("MoneyNumber", m_LearnMoney)
		end
		
		LongwenExtraPropertyStudy_OK:Enable()
	else
		LongwenExtraPropertyStudy_CleanUp()
	end
end

--CleanUp
function LongwenExtraPropertyStudy_CleanUp()
end

--close & cancel
function LongwenExtraPropertyStudy_Close()
	this:Hide()
end

function LongwenExtraPropertyStudy_Cancel_Clicked()
	this:Hide()
end

--handle Hide Event
function LongwenExtraPropertyStudy_Frame_OnHiden()
	LongwenExtraPropertyStudy_Update(-1)
	LongwenExtraPropertyStudy_Item_Change(-1)
end


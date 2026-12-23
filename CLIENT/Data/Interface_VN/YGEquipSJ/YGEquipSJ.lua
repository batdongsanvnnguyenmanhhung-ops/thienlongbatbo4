--d¤u rång sØa chæa
local YG_NPC_ID = -1
local g_CaredNpc = -1
local m_Equip_Idx = -1
local YGbegin1ID=10553100
local YGend1ID=10553103
local YGbegin2ID=10553101
local YGend2ID=10553104
local YGbegin3ID=10553102
local YGend3ID=10553105
local YGbegin4ID=10553108
local YGend4ID=10553109
local YGbegin5ID=10553110
local YGend5ID=10553111
local YGbegin6ID=10553112
local YGend6ID=10553113



function YGEquipSJ_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UNIT_MONEY");
	this:RegisterEvent("MONEYJZ_CHANGE");
end

--OnLoad
function YGEquipSJ_OnLoad()

end

--OnEvent
function YGEquipSJ_OnEvent(event)

	if (event == "UI_COMMAND" and tonumber(arg0) == 312) then
	   YG_NPC_ID = Get_XParam_INT(0)
		g_CaredNpc = DataPool:GetNPCIDByServerID(YG_NPC_ID)		
		if g_CaredNpc == -1 then
			PushDebugMessage("Dæ li®u máy chü có v¤n ð«")
			return
		end			
		YGEquipSJ_BeginCareObj();
		YGEquipSJ_Update(-1)
		YGEquipSJ_UICheck()
		this:Show();
       elseif (event == "UI_COMMAND" and tonumber(arg0) == 3121 and this:IsVisible()) then
		YGEquipSJ_Update(-1)
		YGEquipSJ_UICheck()			
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		YGEquipSJ_Update( tonumber(arg1) )	
	elseif (event == "UNIT_MONEY" and this:IsVisible()) then
		YGEquipSJ_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));

	elseif (event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		YGEquipSJ_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
    end
end

--Update UI
function YGEquipSJ_Update(itemIdx)	
	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then

	  -- local itemID = PlayerPackage:GetItemTableIndex(itemIdx)
      -- if ( itemID < YGbegin1ID or itemID > YGend6ID )  then
		-- PushDebugMessage("nên trang b¸ ch¯ng ðÞ hªt n±i trì thØ thao tác")  
		-- return
	  -- end		
      -- if ( itemID+1== YGend1ID or itemID+1== YGend2ID or itemID+1== YGend3ID or itemID+1== YGend4ID or itemID+1== YGend5ID or itemID+1== YGend6ID )  then
		-- PushDebugMessage("nên trang b¸ ðã ðÕt ð¥y c¤p")  
		-- return
	  -- end	              


			
		if m_Equip_Idx ~= -1 then
			LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		end
	    m_needMoney=50000
		YGEquipSJ_Object:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(itemIdx,1);
		m_Equip_Idx = itemIdx

	else
		YGEquipSJ_Object:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		m_Equip_Idx = -1;
		YGEquipSJ_NeedMoney:SetProperty("MoneyNumber", 0)
	end
	
	YGEquipSJ_UICheck();
end




--Care Obj
function YGEquipSJ_BeginCareObj()
	this:CareObject(g_CaredNpc, 1, "YGEquipSJ")
	return
end

--OnOK
function YGEquipSJ_OK_Clicked()
	if m_Equip_Idx == -1 then
         
       return
	end
		-- phán ðoán hay không Vi an toàn th¶i gian
    if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{JJTZ_090826_26}")
		return
	end
		-- phán ðoán ngß¶i ch½i tài li®u hay không cûng ðü
		
		local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
		if selfMoney < m_needMoney then
			PushDebugMessage("Ti«n tài không ðü, không th¬ Vi th¥n khí tiªn hành tiªn giai")  
			return
		end
		
		Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("YGZBSJ")
		Set_XSCRIPT_ScriptID(205)	
		Set_XSCRIPT_Parameter(0,m_Equip_Idx)
		Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT();

end


--Right button clicked
function YGEquipSJ_Resume_Equip()
	YGEquipSJ_Update(-1)
end


function YGEquipSJ_UICheck()
	YGEquipSJ_SelfMoney:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	YGEquipSJ_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
	YGEquipSJ_NeedMoney:SetProperty("MoneyNumber", 0)
	YGEquipSJ_OK:Disable()
	if m_Equip_Idx ~= -1 then		
		YGEquipSJ_NeedMoney : SetProperty("MoneyNumber", m_needMoney)					
		YGEquipSJ_OK:Enable()
	end
end


--close & cancel
function YGEquipSJ_Close()
YGEquipSJ_Frame_OnHiden()	
	this:Hide()
end

function YGEquipSJ_Cancel_Clicked()
	YGEquipSJ_Frame_OnHiden()
	this:Hide()
end

--handle Hide Event
function YGEquipSJ_Frame_OnHiden()
	StopCareObject_YGEquipSJ()		
	YGEquipSJ_Update(-1)
end
function StopCareObject_YGEquipSJ()
	this:CareObject(g_CaredNpc, 0, "YGEquipSJ")
    YG_NPC_ID = -1
    g_CaredNpc = -1
	return
end	

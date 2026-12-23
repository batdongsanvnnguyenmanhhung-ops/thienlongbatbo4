--°µÆ÷½ð³áôáÓð½ø½×½çÃæÂß¼­£¨¿Í»§¶Ë£©
local MAX_OBJ_DISTANCE = 3.0
local objCared = -1
local g_Object = -1
local g_CommandType = 1
local g_Dark_Bag_Index = -1
local g_Mainitem = 10155002
local g_ToLingYuCost = 4000000
local g_ServerTargetID = -1

function AnqiJinjie_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("MONEY_CHANGE_EX",false)
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false)
	this:RegisterEvent("UPDATE_ANQIJINJIE")
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
end

function AnqiJinjie_OnLoad()
end

function AnqiJinjie_OnEvent(event)
	if(event == "UI_COMMAND" and tonumber(arg0) == 800034) then
		
		if this:IsVisible() then									-- Èç¹û½çÃæ¿ª×Å£¬Ôò²»´¦Àí
			AnqiJinjie_Close()
		end

		objCared = -1;
		g_ServerTargetID= Get_XParam_INT(1);
		objCared = DataPool : GetNPCIDByServerID(g_ServerTargetID);

		if objCared == -1 then
			PushDebugMessage("Dæ li®u b¤t thß¶ng, hãy thØ lÕi sau!")
			return
		end
		
		AnqiJinjie_BeginCareObject(objCared)

		g_CommandType = Get_XParam_INT(0)
		if g_CommandType == 10 then
			AnqiJinjie_InitDlg()
		end
	elseif (event == "UPDATE_ANQIJINJIE" and this:IsVisible()) then
		if arg0~= nil then
			AnqiJinjie_Update(arg0)
		end
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= objCared) then
			return
		end

		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			AnqiJinjie_Close()
		end
	elseif( (event == "MONEY_CHANGE_EX" or event == "MONEYJZ_CHANGE_EX") and this:IsVisible()) then
		AnqiJinjie_UpdateMoneyDisp()
	elseif(event == "RESUME_ENCHASE_GEM_EX" and this:IsVisible())then
		if(tonumber(arg0) == 173) then
			AnqiJinjie_Resume()
		end
	elseif(event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible()) then
		if arg0 ~= nil then
			if (g_Dark_Bag_Index == tonumber(arg0)) then
				AnqiJinjie_Resume()	
			end
		end
	end
end

function AnqiJinjie_UpdateMoneyDisp()
	if g_Dark_Bag_Index ~= -1 then
		local playerMoney = Player:GetData("MONEY");
		local playerMoneyJZ = Player:GetData("MONEY_JZ");
		AnqiJinjie_NeedMoney:SetProperty("MoneyNumber", g_ToLingYuCost);
		AnqiJinjie_SelfJiaozi:SetProperty("MoneyNumber", playerMoneyJZ);
		AnqiJinjie_SelfMoney:SetProperty("MoneyNumber", playerMoney);
	end
end

function AnqiJinjie_InitDlg()
	--ÖØÏ´°µÆ÷¼¼ÄÜ
	AnqiJinjie_Reset()
	AnqiJinjie_Info:SetText("#{AQJJ_160127_11}")
	AnqiJinjie_Text:SetText("#{AQJJ_160127_12}")
	AnqiJinjie_NeedMoney:SetProperty("MoneyNumber", 0)
	AnqiJinjie_SelfJiaozi:SetProperty("MoneyNumber", 0)
	AnqiJinjie_SelfMoney:SetProperty("MoneyNumber", 0)
	this:Show()
end

--È·ÈÏ½ø½×°´Å¥»Øµ÷
function AnqiJinjie_OK_Clicked() 

	--ÇëÏÈ·ÅÈë°µÆ÷¡£
	if (g_Dark_Bag_Index == -1) then
		PushDebugMessage("#{CXYH_140813_16}")
		return
	end

	local EquipPoint = LifeAbility : Get_Equip_Point(g_Dark_Bag_Index)
	if (EquipPoint ~= 17) then
		PushDebugMessage("#{FBSJ_081209_37}")
		return
	end
	
	--°µÆ÷½ø½×
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("Shenzhen2LingyuConfim")
		Set_XSCRIPT_ScriptID(260001)
		Set_XSCRIPT_Parameter(0,g_Dark_Bag_Index)
		Set_XSCRIPT_Parameter(1,g_ServerTargetID)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

--È¡Ïû°´Å¥»Øµ÷
function AnqiJinjie_Cancel_Clicked()
	AnqiJinjie_Close()
end

--¹Ø±Õ½çÃæ°´Å¥»Øµ÷
function AnqiJinjie_CloseUI_Clicked()
	AnqiJinjie_Close()
end

--½çÃæHide»Øµ÷
function AnqiJinjie_Clear()
	AnqiJinjie_Reset()
	AnqiJinjie_StopCareObject()
end

function AnqiJinjie_Update(Item_index)
	local i_index = tonumber(Item_index)
	local theAction = EnumAction(i_index, "packageitem");

	if theAction:GetID() ~= 0 then
		if PlayerPackage : GetItemTableIndex( i_index ) ~= g_Mainitem then
			PushDebugMessage("#{AQJJ_160127_15}")
			return
		end
		
		local darkLv = PlayerPackage : GetBagItemDarkLevel(i_index)
		if darkLv < 90 then
			PushDebugMessage("#{AQJJ_160127_15}")
			return
		end
		
		if i_index == g_Dark_Bag_Index then
			return
		end

		--½çÃæÇå¿Õ
		AnqiJinjie_Reset()
		--ÉèÖÃActionItem
		AnqiJinjie_Item:SetActionItem(theAction:GetID());
		g_Dark_Bag_Index = i_index
		LifeAbility : Lock_Packet_Item(i_index,1)
		AnqiJinjie_OK:Enable()
		AnqiJinjie_UpdateMoneyDisp()
	end

end

function AnqiJinjie_Reset()
	AnqiJinjie_Item:SetActionItem(-1);
	LifeAbility : Lock_Packet_Item(g_Dark_Bag_Index,0);
	g_Dark_Bag_Index = -1
	AnqiJinjie_OK:Disable()
end

function AnqiJinjie_Close()
	AnqiJinjie_Reset()
	AnqiJinjie_StopCareObject()
	this:Hide()
end

--=========================================================
--¿ªÊ¼¹ØÐÄNPC
--=========================================================
function AnqiJinjie_BeginCareObject(objCaredId)
	if g_Object ~= -1 then
		this:CareObject(objCaredId, 0, "AnqiJinjie");
	end
	g_Object = objCaredId
	this:CareObject(g_Object, 1, "AnqiJinjie")
end

--=========================================================
--Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function AnqiJinjie_StopCareObject()
	if g_Object ~= -1 then
		this:CareObject(g_Object, 0, "AnqiJinjie");
		g_Object = -1;
	end
end

function AnqiJinjie_Resume()
	AnqiJinjie_Reset()
	AnqiJinjie_NeedMoney:SetProperty("MoneyNumber", 0)
	AnqiJinjie_SelfJiaozi:SetProperty("MoneyNumber", 0)
	AnqiJinjie_SelfMoney:SetProperty("MoneyNumber", 0)			
end

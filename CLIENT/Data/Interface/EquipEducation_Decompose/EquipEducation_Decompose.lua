--ÊÖ¹¤×°±¸²ð½â
--build 2019-7-18 15:52:52 åÐÒ£×Ó
local g_EquipEducation_Decompose_Frame_UnifiedPosition =nil;
local g_EquipEducation_Decompose_NPCID = -1;
local g_EquipEducation_Decompose_objCared = -1;
local g_EquipEducation_Decompose_OBJDISTANCE =3.0;
local g_EquipEducation_Decompose_ActionButton;
local g_EquipEducation_Decompose_ItemPos = -1;
local g_EquipEducation_Decompose_Confirm = -1;

local g_Decompose_ItemX = 20700063
local g_Decompose_ITemA = 20700057
local g_Decompose_ItemB = 20700059
local g_Decompose_ITemC = 20700061


function EquipEducation_Decompose_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("ADJEST_UI_POS",false);
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("UNIT_MONEY",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)
	this:RegisterEvent("SHOUGONG_ATTRATTA")
	this:RegisterEvent("EQUIP_DECOMPOSE_SENDMSG")
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	
end


function EquipEducation_Decompose_OnLoad()
	g_EquipEducation_Decompose_ActionButton = EquipEducation_Decompose_InputIcon;
	g_EquipEducation_Decompose_Frame_UnifiedPosition = EquipEducation_Decompose_Frame:GetProperty("UnifiedPosition")
end


function EquipEducation_Decompose_OnEvent(event)
	if(event == "UI_COMMAND") and (tonumber(arg0) == 20130522) then
		g_EquipEducation_Decompose_NPCID = Get_XParam_INT(0);
		g_EquipEducation_Decompose_objCared = DataPool:GetNPCIDByServerID(g_EquipEducation_Decompose_NPCID);
		EquipEducation_Decompose_BeginCareObject(g_EquipEducation_Decompose_objCared)
		EquipEducation_Decompose_InitData()
		this:Show();
	elseif (event == "ADJEST_UI_POS") then
		EquipEducation_Decompose_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		EquipEducation_Decompose_ResetPos()
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= objCaredId) then
			return;
		end
		
		if(arg1 == "distance" and tonumber(arg2) > g_EquipEducation_Decompose_OBJDISTANCE or arg1=="destroy" ) then
			EquipEducation_Decompose_OnHiden()
		end
	elseif ( event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible() ) then
		EquipEducation_Decompose_HaveNum:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		EquipEducation_Decompose_HaveGoldNum:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	elseif ( event == "UNIT_MONEY" and this:IsVisible()) then
		EquipEducation_Decompose_HaveGoldNum:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		EquipEducation_Decompose_HaveNum:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	elseif ( event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		EquipEducation_Decompose_HaveNum:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		EquipEducation_Decompose_HaveGoldNum:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	elseif (event == "UI_COMMAND") and tonumber(arg0) == 201107281 and this:IsVisible() then
		if arg1 ~= nil then
			EquipEducation_Decompose_SetData(tonumber(arg1))
		end
	elseif (event == "EQUIP_DECOMPOSE_SENDMSG") then
		g_EquipEducation_Decompose_Confirm = 1;
	elseif (event == "RESUME_ENCHASE_GEM_EX") then
		EquipEducation_Decompose_DataClean()
		--EquipEducation_Decompose_SendMsg()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 1000000042 then
		local XItemNum = Get_XParam_INT(0)
		local nJinJinshi = Get_XParam_INT(1);
		local str = string.format("#G%s#cfff263cái #GLi Hoä", XItemNum)
		if nJinJinshi ~= nil and nJinJinshi ~= 0 then
			str = string.format("#G%s#cfff263cái #GLi Hoä #cfff263, #G%s#cfff263cái #GTinh Kim ThÕch", XItemNum,nJinJinshi)
		end
		EquipEducation_Decompose_OutputItem:SetText(str)
	end
end

function EquipEducation_Decompose_SetData(pos)
	if(g_EquipEducation_Decompose_ItemPos >= 0 ) then  --????????
	
		EquipEducation_Decompose_DataClean()	
	end
	local pos_packet = tonumber(pos)
	local theAction = EnumAction(pos_packet, "packageitem")
	local ItemID = PlayerPackage : GetItemTableIndex(pos_packet)
	g_EquipEducation_Decompose_ActionButton:SetActionItem(theAction:GetID())
	LifeAbility:Lock_Packet_Item(pos_packet,1);
	g_EquipEducation_Decompose_ItemPos = pos_packet;
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("AskEquipTojinshi");
		Set_XSCRIPT_ScriptID(890088);
		Set_XSCRIPT_Parameter(0,g_EquipEducation_Decompose_ItemPos);		
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
	EquipEducation_Decompose_WantNum:SetProperty("MoneyNumber", tostring(20000));
	EquipEducation_Decompose_OK:SetProperty("Disabled", "False");
end

function EquipEducation_Decompose_OnHiden()
	EquipEducation_Decompose_DataClean()
	this:Hide()
end

function EquipEducation_Decompose_DataClean()
	if(this:IsVisible()) then
		if(g_EquipEducation_Decompose_ItemPos ~= -1) then
			LifeAbility : Lock_Packet_Item(g_EquipEducation_Decompose_ItemPos,0)
			g_EquipEducation_Decompose_ItemPos = -1
		end

	end
	g_EquipEducation_Decompose_ActionButton:SetActionItem(-1)
	EquipEducation_Decompose_OK:SetProperty("Disabled", "True");
	g_EquipEducation_Decompose_Confirm = -1;
	EquipEducation_Decompose_WantNum:SetProperty("MoneyNumber", 0);
	EquipEducation_Decompose_OutputItem:SetText("");
	
end

function EquipEducation_Decompose_ResetPos()
	EquipEducation_Decompose_Frame:SetProperty("UnifiedPosition",g_EquipEducation_Decompose_Frame_UnifiedPosition)
end

function EquipEducation_Decompose_BeginCareObject(objCaredId)
	g_Object = objCaredId;
	this:CareObject(g_Object, 1, "EquipEducation_Decompose");
end

function EquipEducation_Decompose_InitData()
	EquipEducation_Decompose_OutputItem:SetText("");
	EquipEducation_Decompose_HaveNum:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	EquipEducation_Decompose_HaveGoldNum:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	EquipEducation_Decompose_OK:SetProperty("Disabled", "True");
	g_EquipEducation_Decompose_Confirm = -1
end

function EquipEducation_Decompose_Buttons_Clicked()

	-- ÅÐ¶ÏÊÇ·ñÎª°²È«Ê±¼ä
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZBSX_130625_62}")
		return
	end
	
	--ÅÐ¶ÏÊÇ·ñÓÐÎïÆ··Å½øÀ´
	if g_EquipEducation_Decompose_ItemPos < 0 then
		PushDebugMessage("#{ZBSX_130625_65}")
		return
	end
	
	if PlayerPackage:IsLock(g_EquipEducation_Decompose_ItemPos) == 1 then
		PushDebugMessage("#{ZBSX_130625_61}")
		return
	end
	
	local theAction = EnumAction(g_EquipEducation_Decompose_ItemPos, "packageitem")
	local const = 20000
	if const > tonumber(Player:GetData("MONEY")+tonumber(Player:GetData("MONEY_JZ"))) then
		PushDebugMessage("#{ZBSX_130625_76}")
		return
	end
	EquipEducation_Decompose_SendMsg();
end

function EquipEducation_Decompose_SendMsg()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("EquipTojingshi");
		Set_XSCRIPT_ScriptID(890088);
		Set_XSCRIPT_Parameter(0,g_EquipEducation_Decompose_ItemPos);
		Set_XSCRIPT_Parameter(1,0);	
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();
	EquipEducation_Decompose_DataClean()  
end
--ÓÒ¼üµã»÷
function EquipEducation_Decompose_CleanData()
	EquipEducation_Decompose_DataClean()
end
--Zhen_chonglou

local g_Zhen_chonglou_needitem = 38001375
local g_Zhen_chonglou_ItemPos = -1
local g_Zhen_chonglou_normalAction;
local g_Zhen_chonglou_realAction;
local g_Zhen_chonglou_NPCID = -1
local g_Zhen_chonglou_OBJDISTANCE = 3.0;

local g_Zhen_chonglou_UnifiedPosition;
function Zhen_chonglou_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("EXCHONGLONG_EQUIP");
	this:RegisterEvent("RESUME_ENCHASE_GEM")
	this:RegisterEvent("OBJECT_CARED_EVENT")
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function Zhen_chonglou_OnLoad()
	g_Zhen_chonglou_normalAction = Zhen_chonglou_Object1;
	g_Zhen_chonglou_realAction = Zhen_chonglou_Object3;
	g_Zhen_chonglou_UnifiedPosition=Zhen_chonglou_Frame:GetProperty("UnifiedPosition")
end

function Zhen_chonglou_OnEvent(event)

	if ( event=="UI_COMMAND" and tonumber(arg0) == 20150511 ) then
		Zhen_chonglou_DataClean()
		this:Show()
	elseif ( event=="UI_COMMAND" and tonumber(arg0) == 201107281) and this : IsVisible() then
		if arg1 == -1 then
			return
		end		
		Zhen_chonglou_SetEquipData(tonumber(arg1))
	elseif (event=="PACKAGE_ITEM_CHANGED") and this : IsVisible() then
		if( arg0~= nil and -1 == tonumber(arg0)) then
			return;
		end	
		Zhen_chonglou_DataClean()
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= objCaredId) then
			return;
		end
		if(arg1 == "distance" and tonumber(arg2) > g_Zhen_chonglou_OBJDISTANCE or arg1=="destroy" ) then
			Zhen_chonglou_OnHide()
		end
	end
	
	if (event == "ADJEST_UI_POS") then
		Zhen_chonglou_On_ResetPos()
		return
	end
	
	if (event == "VIEW_RESOLUTION_CHANGED") then
		Zhen_chonglou_On_ResetPos()
		return
	end

end

function Zhen_chonglou_BeginCareObject(objCaredId)
	g_Object = objCaredId;
	this:CareObject(g_Object, 1, "Zhen_chonglou");
end

function Zhen_chonglou_On_ResetPos()
  Zhen_chonglou_Frame:SetProperty("UnifiedPosition", g_Zhen_chonglou_UnifiedPosition);
end

function Zhen_chonglou_SetEquipData(pos)
local pos_packet = tonumber(pos)
	if g_Zhen_chonglou_ItemPos ~= -1 then
		g_Zhen_chonglou_normalAction:SetActionItem(-1)
		LifeAbility : Lock_Packet_Item(g_Zhen_chonglou_ItemPos,0)
		g_Zhen_chonglou_ItemPos = -1	
	end
	g_Zhen_chonglou_ItemPos = pos_packet
	local theAction = EnumAction(pos_packet, "packageitem")
	local itemID=PlayerPackage:GetItemTableIndex( pos_packet )	
	if 	itemID ~= 10413103 and itemID ~= 10415055 and itemID ~= 10423026 and itemID ~= 10423024 and itemID ~= 10420088 then
		PushDebugMessage("Hãy ð£t Trùng Lâu Kiên mu¯n tång c¤p vào.")
		Zhen_chonglou_DataClean()
		return
	end
	LifeAbility:Lock_Packet_Item(pos_packet,1);
	g_Zhen_chonglou_normalAction:SetActionItem(theAction:GetID())
	local ItemName = theAction:GetName() 
	Zhen_chonglou_Text1_1:SetText(ItemName)
	if itemID == 10423026 or itemID == 10423024 or itemID == 10420088 then
	Zhen_chonglou_Text2_1:SetText("#cfff263c¥n ma tôn h°n võ: #G255")
	end
	if itemID == 10413103  then
	Zhen_chonglou_Text2_1:SetText("#cfff263c¥n Trùng Lâu Chi Dß½ng: #G255")
	end
	if itemID == 10415055 then
	Zhen_chonglou_Text2_1:SetText("#cfff263c¥n Lßu Li Minh Châu: #G255")
	end
	Zhen_chonglou_OK:Enable()
	if g_Zhen_chonglou_ItemPos >= 0 then
	    if itemID== 10415055 then
		theAction = GemMelting:UpdateProductAction(tonumber(10415056))
	    elseif itemID== 10413103 then
		theAction = GemMelting:UpdateProductAction(tonumber(10413104))
	    elseif itemID== 10420088 then
		theAction = GemMelting:UpdateProductAction(tonumber(10420089))
	    elseif itemID== 10423024 then
		theAction = GemMelting:UpdateProductAction(tonumber(10423025))
	    elseif itemID== 10423026 then
		theAction = GemMelting:UpdateProductAction(tonumber(10423070))
        -------------buµc ð¸nh ------------		
        end		
		Zhen_chonglou_Object3:SetActionItem(theAction:GetID())
		local ItemName = theAction:GetName() 
		Zhen_chonglou_Text3_1:SetText(ItemName)
	end
end
function Zhen_chonglou_CheckItem()
	if(PlayerPackage:FindFirstBindedItemIdxByIDTable(g_Zhen_chonglou_needitem) >= 255) then
		Zhen_chonglou_OK:Enable()
		Zhen_chonglou_Text2_1:SetText("#cfff263c¥n ð¯i Ñng tài li®u: #G255")
	else
		Zhen_chonglou_OK:Disable()
		Zhen_chonglou_Text2_1:SetText("#cfff263c¥n ð¯i Ñng tài li®u: #cff0000255")
	end
end
function Zhen_chonglou_OnHide()
	Zhen_chonglou_DataClean()
	this:Hide()
end
function Zhen_chonglou_OKClick()
	if (g_Zhen_chonglou_ItemPos == -1 ) then
		return
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("ClientCall");
		Set_XSCRIPT_ScriptID(990000);
		Set_XSCRIPT_Parameter(0,360);
		Set_XSCRIPT_Parameter(1,g_Zhen_chonglou_ItemPos);
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();	
    Zhen_chonglou_DataClean()
end
function Zhen_chonglou_DataClean()
	if (g_Zhen_chonglou_ItemPos ~= -1) then
		Zhen_chonglou_Object1:SetActionItem(-1)
		LifeAbility : Lock_Packet_Item(g_Zhen_chonglou_ItemPos,0)
		g_Zhen_chonglou_ItemPos = -1
	end
	Zhen_chonglou_OK:Disable()
	Zhen_chonglou_Text2_1:SetText("#cfff263c¥n ð¯i Ñng tài li®u: #cff0000255")
	g_Zhen_chonglou_realAction:SetActionItem(-1)
	Zhen_chonglou_Text1_1:SetText("#cfff263xin ð¬ vào Trùng Lâu trang b¸")
	Zhen_chonglou_Text3_1:SetText("#cfff263thñc ·Trùng Lâu")
	Zhen_chonglou_Text2_1:SetText("#cfff263c¥n ð¯i Ñng tài li®u: #cff0000255")
end
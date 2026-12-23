local EQUIP_BUTTONS;
local EQUIP_QUALITY = -1;
local MATERIAL_BUTTONS;
local MATERIAL_QUALITY = -1;
local lastMaterial = -1
local Need_Item = 0
local Need_Money =0
local Need_Item_Count = 0
local Bore_Count=0
local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;

local g_Object = -1;

local Stiletto_CostItemIndex = -1;

local g_Stiletto_Frame_UnifiedPosition;

function Stiletto_PreLoad()

	this:RegisterEvent("UPDATE_STILETTO");
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("PACKAGE_ITEM_CHANGED");
	this:RegisterEvent("RESUME_ENCHASE_GEM");
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

end

function Stiletto_OnLoad()
	EQUIP_BUTTONS = Stiletto_Item
	MATERIAL_BUTTONS = Stiletto_Material
	
	 g_Stiletto_Frame_UnifiedPosition=Stiletto_Frame:GetProperty("UnifiedPosition");
end

function Stiletto_OnEvent(event)

	if ( event == "UI_COMMAND" and tonumber(arg0) == 25) then
			this:Show();
			Stiletto_Clear();
			local xx = Get_XParam_INT(0);
			objCared = DataPool : GetNPCIDByServerID(xx);
			AxTrace(0,1,"xx="..xx .. " objCared="..objCared)
			if objCared == -1 then
                    --xóa vi®c này, b·i vì thØ loÕi tin tÑc không thích hþp bi¬u hi®n · hµ khách ðoan
					--PushDebugMessage("servertruy®n t¾i s¯ li®u có v¤n ð«. ");
					return;
			end
			BeginCareObject_Stiletto(objCared)
	
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			
			--hüy bö quan tâm
			Stiletto_Cancel_Clicked()
		end

	elseif ( event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() ) then

		lastMaterial = -1
		if( arg0~= nil and -1 == tonumber(arg0)) then
			return;
		end

		
		if (EQUIP_QUALITY == tonumber(arg0) ) then
			Stiletto_Update(1,tonumber(arg0))
		end
			
		if (MATERIAL_QUALITY == tonumber(arg0) ) then
			--dengxx
			if Stiletto_CostItemIndex ~= -1 then		
			  local nextPos = PlayerPackage : GetBagPosByItemIndex(Stiletto_CostItemIndex)
			  if nextPos >=0 then
			  	 Stiletto_Update(2,nextPos)
			  else
			  	Stiletto_Clear()
			  end
			else
				Stiletto_Clear()
			end
		end
	
		
	elseif ( event == "RESUME_STILETTO_EQUIP" ) then
		Resume_Equip(1);
	elseif( event == "UPDATE_STILETTO") then
		AxTrace(0,1,"arg0="..arg0)
		if arg0 == nil or arg1 == nil then
			return
		end

		Stiletto_Update(tonumber(arg0),tonumber(arg1));		

	elseif( event == "RESUME_ENCHASE_GEM" and this:IsVisible() ) then
		if(arg0~=nil and tonumber(arg0) == 3) then
			Resume_Equip_Stiletto(1);
		elseif(arg0~=nil and tonumber(arg0) == 35) then
			Resume_Equip_Stiletto(2);
		end
		
	elseif (event == "ADJEST_UI_POS" ) then
		Stiletto_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Stiletto_Frame_On_ResetPos()
		
	end
end

function Stiletto_OnShown()
	Stiletto_Clear()
end

function Stiletto_Clear()
	if(EQUIP_QUALITY ~= -1) then
		EQUIP_BUTTONS : SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(EQUIP_QUALITY,0);
		EQUIP_QUALITY = -1;
	end
	lastMaterial = -1
	
--	Stiletto_Material_Bak : SetProperty("Image", "set:CommonItem image:ActionBK"); 
--	Stiletto_Material_Bak	: SetToolTip("")
	if(MATERIAL_QUALITY ~= -1) then
		MATERIAL_BUTTONS : SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(MATERIAL_QUALITY,0);
		MATERIAL_QUALITY = -1;
	end
	Stiletto_Money : SetProperty("MoneyNumber", "");
	Stiletto_State: SetText("")
	Stiletto_CostItemIndex =-1
end

function Stiletto_Update(pos1,pos0)
	local pos_packet,pos_ui;
	pos_packet = tonumber(pos0);
	pos_ui		 = tonumber(pos1)

	local theAction = EnumAction(pos_packet, "packageitem");
	if pos_ui == 1 then
		if theAction:GetID() ~= 0 then
			
			local Bore_Count1 = 0;
		  local Need_Item1 = -1;
		  local Need_Money1 = 0;
		  local Need_Item_Count1 =0;
			
			--Need_Item,Need_Money,Need_Item_Count,Bore_Count=LifeAbility : Stiletto_Preparation(pos_packet);
			Need_Item1,Need_Money1,Need_Item_Count1,Bore_Count1=LifeAbility : Stiletto_Preparation(pos_packet, 1); --1?????????
			
			if Need_Item1 == 0 then
				return
			end
					
			if Bore_Count1 > 2 then --add:lby 20080521 
				PushDebugMessage("N½i này chï có th¬ ðánh ti«n 3 cái kh±ng")
				Stiletto_Clear()
				return
			end
			
			if Need_Item1 < -1 then
				PushDebugMessage("V§t ¤y ph¦m không th¬ gia tång ao tào")
				return
			end
			
			
			Need_Item = Need_Item1
			Need_Money = Need_Money1 
			Need_Item_Count = Need_Item_Count1
			Bore_Count = Bore_Count1
			
			
			--làm cho phía trß¾c gì ðó biªn lßþng
			if EQUIP_QUALITY ~= -1 then
				LifeAbility : Lock_Packet_Item(EQUIP_QUALITY,0);
				Stiletto_Money : SetProperty("MoneyNumber", "");
				Stiletto_State: SetText("")
			end

			EQUIP_BUTTONS:SetActionItem(theAction:GetID());
			EQUIP_QUALITY = pos_packet;
			LifeAbility : Lock_Packet_Item(EQUIP_QUALITY,1);
		else
			EQUIP_BUTTONS:SetActionItem(-1);
			LifeAbility : Lock_Packet_Item(EQUIP_QUALITY,0);
			EQUIP_QUALITY = -1;
			Stiletto_Money : SetProperty("MoneyNumber", "");
			Stiletto_State: SetText("")
			return;
		end
		Stiletto_Money : SetProperty("MoneyNumber", tostring(Need_Money));
		Stiletto_State : SetText("Trß¾c m£t ao tào s±: "..Bore_Count.."; có th¬ gia tång ao tào s±: "..tostring(3-Bore_Count))
	elseif pos_ui == 2 then
		
		local Item_Class = PlayerPackage : GetItemSubTableIndex(pos_packet,0)
		local Item_Quality = PlayerPackage : GetItemSubTableIndex(pos_packet,1)
		local Item_Type = PlayerPackage : GetItemSubTableIndex(pos_packet,2)
		
		local itemindex = PlayerPackage : GetItemTableIndex(pos_packet)
		
		
		
	  if itemindex == 20109101 or itemindex == 20310111 then  --add:lby 20080521?????????????????
	 		PushDebugMessage("Nên v§t ph¦m không th¬ · ch² này sØ døng")
	 		return
	  end

		if Item_Class ~= 2 or Item_Quality ~= 1 or Item_Type ~= 9 then
			return
		end
		
		--bäo t°n mµt chút
		Stiletto_CostItemIndex = itemindex

		if theAction:GetID() ~= 0 then
			MATERIAL_BUTTONS:SetActionItem(theAction:GetID());
			if MATERIAL_QUALITY ~= -1 then
				LifeAbility : Lock_Packet_Item(MATERIAL_QUALITY,0);
			end
			--làm cho phía trß¾c gì ðó biªn lßþng
			MATERIAL_QUALITY = pos_packet;
			LifeAbility : Lock_Packet_Item(MATERIAL_QUALITY,1);
		else
			MATERIAL_BUTTONS:SetActionItem(-1);
			LifeAbility : Lock_Packet_Item(MATERIAL_QUALITY,0);
			MATERIAL_QUALITY = -1;
			return;
		end
		
	end
	

--add here

end

function Stiletto_Buttons_Clicked()
	if MATERIAL_QUALITY == -1 then
		PushDebugMessage("Xin ð¬ vào khoan tài li®u")
		return
	end
	if EQUIP_QUALITY ~= -1 then
		if Need_Item == -2 then
			PushDebugMessage("V§t ¤y ph¦m không th¬ gia tång ao tào")
		elseif Need_Item == -3 then
			PushDebugMessage("Ao tào ðã ðÕt t¾i l¾n nh¤t s¯ lßþng")
--		elseif DataPool:GetPlayerMission_ItemCountNow(Need_Item) < Need_Item_Count then
--			PushDebugMessage("khuyªt thiªu tài li®u")
		elseif Player:GetData("MONEY") + Player:GetData("MONEY_JZ") < Need_Money then
			PushDebugMessage("Không ðü ngân lßþng")
		else
			
			local Notify = 0			
			if lastMaterial ~= MATERIAL_QUALITY then
				lastMaterial = MATERIAL_QUALITY
				Notify = 1
			end
			
			local isMaterialBind = GetItemBindStatus(MATERIAL_QUALITY)

			if Notify == 1 and isMaterialBind == 1 then
				DressEnchasing:Dress_EnchaseShowInfo("ZBDK_100112_1")
				return
			end			
			
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("StilettoEx_3");
				Set_XSCRIPT_ScriptID(311200);
				Set_XSCRIPT_Parameter(0,EQUIP_QUALITY);
				Set_XSCRIPT_Parameter(1,MATERIAL_QUALITY);
				Set_XSCRIPT_ParamCount(2);
			Send_XSCRIPT();
		end
	else
		PushDebugMessage("Xin ð¬ vào mµt cái trang b¸")
	end
	
end

function Stiletto_Close()
	--cûng thiªt trí, làm cho tay nãi lý v¸ trí biªn lßþng
	this:Hide();
	Stiletto_Clear();
	StopCareObject_Stiletto(objCared)
end

function Stiletto_Cancel_Clicked()
	Stiletto_Close();
	return;
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject_Stiletto(objCaredId)

	g_Object = objCaredId;
	this:CareObject(g_Object, 1, "Stiletto");

end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_Stiletto(objCaredId)
	this:CareObject(objCaredId, 0, "Stiletto");
	g_Object = -1;

end

function Resume_Equip_Stiletto(nIndex)

	if( this:IsVisible() ) then
	
		if(nIndex == 1) then
			if(EQUIP_QUALITY ~= -1) then
				LifeAbility : Lock_Packet_Item(EQUIP_QUALITY,0);
				EQUIP_BUTTONS : SetActionItem(-1);
				EQUIP_QUALITY	= -1;
				Stiletto_Money : SetProperty("MoneyNumber", "");
				Stiletto_State: SetText("")
			end
		else
			if(MATERIAL_QUALITY ~= -1) then
				LifeAbility : Lock_Packet_Item(MATERIAL_QUALITY,0);
				MATERIAL_BUTTONS : SetActionItem(-1);
				MATERIAL_QUALITY	= -1;
			end	
		end
		
	end
	
end

function Stiletto_Frame_On_ResetPos()
  Stiletto_Frame:SetProperty("UnifiedPosition", g_Stiletto_Frame_UnifiedPosition);
end
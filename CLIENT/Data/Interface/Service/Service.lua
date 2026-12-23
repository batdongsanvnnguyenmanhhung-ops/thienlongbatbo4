local EQUIP_BUTTONS;
local EQUIP_QUALITY = -1;
local Need_Item = 0
local Need_Money =0
local Need_Item_Count = 0
local Bore_Count=0
local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;
local Current = 0;

local g_Object = -1;
local Prompt_Text = {}

function Service_PreLoad()

	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("PACKAGE_ITEM_CHANGED");
	this:RegisterEvent("UPDATE_SERVICE");
	this:RegisterEvent("RESUME_ENCHASE_GEM");

end

function Service_OnLoad()
	EQUIP_BUTTONS = Service_Item
	Prompt_Text[1] = "  Các hÕ có th¬ · ðúc thai sØa chæa b«n r½i ch§m lÕi vû khí. Phäi sØa chæa vû khí nhu c¥u c¤p b§c ít nh¤t phäi >=C¤p 40. C¤p 40 dß¾i vû khí xin tìm thø hoá thß½ng nhân trñc tiªp sØa chæa. #r  SØa chæa vû khí c¥n cüa ngß½i ðúc kÛ nång c¤p b§c *12 không nhö vu vû khí nhu c¥u c¤p b§c. #r  SØa chæa m¾i có th¬ th¤t bÕi, luy kª th¤t bÕi 3 thÑ vû khí báo höng. Cüa ngß½i ðúc kÛ nång c¤p b§c càng cao, th¤t bÕi có th¬ tính càng nhö. #r  Xin ðem phäi sØa chæa vû khí tha ðµng khi ðªn m£t v§t ph¦m lan trung, ði¬m ðánh'sØa chæa'. #r  M²i l¥n sØa chæa tiêu hao sÑc s¯ng =vû khí c¤p b§c +4. #r  Vû khí c¤p b§c =vû khí nhu c¥u c¤p b§c /10+1 sau thü chïnh."
	Prompt_Text[2] = "  Các hÕ có th¬ · may thai sØa chæa b«n r½i ch§m lÕi phòng ðü. Phäi sØa chæa phòng ðü nhu c¥u c¤p b§c ít nh¤t phäi >=C¤p 40. C¤p 40 dß¾i phòng ðü xin tìm thø hoá thß½ng nhân trñc tiªp sØa chæa. #r  SØa chæa phòng ðü c¥n cüa ngß½i may kÛ nång c¤p b§c *12 không nhö vu phòng ðü nhu c¥u c¤p b§c. #r  SØa chæa m¾i có th¬ th¤t bÕi, luy kª th¤t bÕi 3 thÑ phòng ðü báo höng. Cüa ngß½i may kÛ nång c¤p b§c càng cao, th¤t bÕi có th¬ tính càng nhö. #r  Xin ðem phäi sØa chæa phòng ðü tha ðµng khi ðªn m£t v§t ph¦m lan trung, ði¬m ðánh'sØa chæa'. #r  M²i l¥n sØa chæa tiêu hao sÑc s¯ng =phòng ðü c¤p b§c +4. #r  Phòng ðü c¤p b§c =phòng ðü nhu c¥u c¤p b§c /10+1 sau thü chïnh."
	Prompt_Text[3] = "  Các hÕ có th¬ · công ngh® thai sØa chæa b«n r½i ch§m lÕi v§t ph¦m trang sÑc. Phäi sØa chæa v§t ph¦m trang sÑc nhu c¥u c¤p b§c ít nh¤t phäi >=C¤p 40. C¤p 40 dß¾i v§t ph¦m trang sÑc xin tìm thø hoá thß½ng nhân trñc tiªp sØa chæa. #r  SØa chæa v§t ph¦m trang sÑc yêu c¥u cüa ngß½i công ngh® kÛ nång c¤p b§c *12 không nhö vu v§t ph¦m trang sÑc nhu c¥u c¤p b§c. #r  SØa chæa m¾i có th¬ th¤t bÕi, luy kª th¤t bÕi 3 thÑ v§t ph¦m trang sÑc báo höng. Cüa ngß½i công ngh® kÛ nång c¤p b§c càng cao, th¤t bÕi có th¬ tính càng nhö. #r  Xin ðem phäi sØa chæa v§t ph¦m trang sÑc tha ðµng khi ðªn m£t v§t ph¦m lan trung, ði¬m ðánh'sØa chæa'. #r  M²i l¥n sØa chæa tiêu hao sÑc s¯ng =v§t ph¦m trang sÑc c¤p b§c +4. #r  V§t ph¦m trang sÑc c¤p b§c =v§t ph¦m trang sÑc nhu c¥u c¤p b§c /10+1 sau thü chïnh."
end

function Service_OnEvent(event)

	if ( event == "UI_COMMAND" and tonumber(arg0) == 41) then
			this:Show();

			local xx = Get_XParam_INT(0);
			objCared = DataPool : GetNPCIDByServerID(xx);
			AxTrace(0,1,"xx="..xx .. " objCared="..objCared)
			if objCared == -1 then
					PushDebugMessage("Dæ li®u máy chü có v¤n ð«");
					return;
			end
			BeginCareObject_Service(objCared)
			Current = Get_XParam_INT(1);
			Service_Text:SetText(Prompt_Text[Current]);
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			
			--hüy bö quan tâm
			Service_Cancel_Clicked()
		end

	elseif ( event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() ) then

		if( arg0~= nil and -1 == tonumber(arg0)) then
			return;
		end

		if( arg0~= nil ) then
			if (EQUIP_QUALITY == tonumber(arg0) ) then
				Service_Clear()
				Service_Update(tonumber(arg0))
			end
		end
	elseif( event == "UPDATE_SERVICE") then
		AxTrace(0,1,"arg0="..arg0)
		if arg0 ~= nil then
			Service_Clear()
			Service_Update(tonumber(arg0));
		end
	elseif( event == "RESUME_ENCHASE_GEM" and this:IsVisible() ) then
		if(arg0~=nil and tonumber(arg0) == 5) then
			Service_Clear()
		end
		
	end
	
end

function Service_OnShown()
	Service_Clear()
end

function Service_Clear()

	EQUIP_BUTTONS : SetActionItem(-1);
	Service_Item_Explain:SetText("")
	LifeAbility : Lock_Packet_Item(EQUIP_QUALITY,0);
	EQUIP_QUALITY = -1;

end

function Service_Update(pos0)
	local pos_packet;
	pos_packet = tonumber(pos0);

	local theAction = EnumAction(pos_packet, "packageitem");
	
	if theAction:GetID() ~= 0 then
		EQUIP_BUTTONS:SetActionItem(theAction:GetID());
		Service_Item_Explain:SetText(theAction:GetName());
		if EQUIP_QUALITY ~= -1 then
			LifeAbility : Lock_Packet_Item(EQUIP_QUALITY,0);
		end
		--làm cho phía trß¾c gì ðó biªn lßþng
		EQUIP_QUALITY = pos_packet;
		LifeAbility : Lock_Packet_Item(EQUIP_QUALITY,1);
	else
		EQUIP_BUTTONS:SetActionItem(-1);
		Service_Item_Explain:SetText("")
		LifeAbility : Lock_Packet_Item(EQUIP_QUALITY,0);
		EQUIP_QUALITY = -1;
		return;
	end

--add here
end

function Service_Buttons_Clicked()

	if EQUIP_QUALITY ~= -1 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("OnService");
			Set_XSCRIPT_ScriptID(801015);
			Set_XSCRIPT_Parameter(0,EQUIP_QUALITY);
			Set_XSCRIPT_Parameter(1,Current);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
	else
		PushDebugMessage("Xin ðem phäi sØa chæa trang b¸ tha ðµng ðªn v§t ph¦m khuông trung.")
	end
	
end

function Service_Close()
	--cûng thiªt trí, làm cho tay nãi lý v¸ trí biªn lßþng
	if( this:IsVisible() ) then
		if(EQUIP_QUALITY ~= -1) then
			LifeAbility : Lock_Packet_Item(EQUIP_QUALITY,0);
		end
	end
	this:Hide();
	Service_Clear();
	StopCareObject_Service(objCared)
end

function Service_Cancel_Clicked()
	Service_Close();
	return;
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject_Service(objCaredId)

	g_Object = objCaredId;
	this:CareObject(g_Object, 1, "Service");

end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_Service(objCaredId)
	this:CareObject(objCaredId, 0, "Service");
	g_Object = -1;

end

function Resume_Equip()

	if( this:IsVisible() ) then

		if(EQUIP_QUALITY ~= -1) then
			LifeAbility : Lock_Packet_Item(EQUIP_QUALITY,0);
			EQUIP_BUTTONS : SetActionItem(-1);
			Service_Item_Explain:SetText("")
			EQUIP_QUALITY	= -1;
		end	
	end
	
end
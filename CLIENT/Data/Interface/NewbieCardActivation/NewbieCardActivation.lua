local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;
local g_uicmd = 0;
local g_cardId = -1;

local g_NewbieCardActivation_Frame_UnifiedXPosition;
local g_NewbieCardActivation_Frame_UnifiedYPosition;

function NewbieCardActivation_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("NewUserCard_Check_Result");
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function NewbieCardActivation_OnLoad()
g_NewbieCardActivation_Frame_UnifiedXPosition	= NewbieCardActivation_Frame:GetProperty("UnifiedXPosition");
g_NewbieCardActivation_Frame_UnifiedYPosition	= NewbieCardActivation_Frame:GetProperty("UnifiedYPosition");
end

function NewbieCardActivation_OnEvent(event)
	if(event == "UI_COMMAND" and not this:IsVisible()) then
		if tonumber(arg0) == 2006
			or tonumber(arg0) == 20100118	--1888???
		then
			objCared = Get_XParam_INT(0);
			g_cardId = Get_XParam_INT(1);
			objCared = Target:GetServerId2ClientId(objCared);
			NewUserCard_SetText(tonumber(arg0));
			this:CareObject(objCared, 1, "NewUserCard");
			NewbieCardActivation_Input:SetProperty("DefaultEditBox", "True");
			this:Show();
			g_uicmd = tonumber(arg0);
		end
		if tonumber(arg0) == 20170431 then
			NewUserCard_SetText(tonumber(arg0));
			NewbieCardActivation_Input:SetProperty("DefaultEditBox", "True");
			this:Show();
			g_uicmd = tonumber(arg0);
		end
	elseif(event == "OBJECT_CARED_EVENT") then
		--AxTrace(0, 0, "arg0:"..arg0.." arg1:"..arg1.." arg2:"..arg2.." objCared:"..objCared);
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			Guild_Create_Close();
		end

	elseif(event == "NewUserCard_Check_Result")then
		local result = tonumber(arg0)
		if(tonumber(arg0)== 0) then
			NewUserCard_Close();
			return;
		end
		if(tonumber(arg0)== 1 or tonumber(arg0)== 2) then
			NewbieCardActivation_Input:SetProperty("DefaultEditBox", "True");
			NewbieCardActivation_Input:SetSelected( 0, -1 );
			return;
		end
	elseif( event == "ADJEST_UI_POS" ) then
		NewbieCardActivation_ResetPos()

	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		NewbieCardActivation_ResetPos()
		
	end

end

function NewUserCard_Open_Click()
	local cardNum = NewbieCardActivation_Input:GetText();
	
	if (g_uicmd == 20100118 ) then
		if string.len(cardNum) ~= 8 then
			PushDebugMessage("Xin ðßa vào chính xác CD-Key");
			return
		end
		local K1 = tonumber(string.byte(string.sub(cardNum,1,1)))
		local K2 = tonumber(string.byte(string.sub(cardNum,2,2)))
		if K1 ~= 84 or K2 ~= 76 then
			PushDebugMessage("Xin ðßa vào chính xác CD-Key");
			return
		end
		Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("XuKaJiHuo2")
		Set_XSCRIPT_ScriptID(tonumber(995858))
		Set_XSCRIPT_Parameter(0, tonumber(string.byte(string.sub(cardNum,3,3))))
		Set_XSCRIPT_Parameter(1, tonumber(string.byte(string.sub(cardNum,4,4))))
		Set_XSCRIPT_Parameter(2, tonumber(string.byte(string.sub(cardNum,5,5))))
		Set_XSCRIPT_Parameter(3, tonumber(string.byte(string.sub(cardNum,6,6))))
		Set_XSCRIPT_Parameter(4, tonumber(string.byte(string.sub(cardNum,7,7))))
		Set_XSCRIPT_Parameter(5, tonumber(string.byte(string.sub(cardNum,8,8))))
		Set_XSCRIPT_ParamCount(6);
		Send_XSCRIPT();
		this:Hide()
		return
	end
	if(0 == string.len(cardNum)) then return; end
--vß½ng di®p hoa: V« sau Tân thêm v§t ph¦m ca th¶i ði¬m, xin b¡t chß¾c SNSca nhß v§y viªt, c¤p hµ khách ðoan k¸ch bän g¯c truy«n ðªn cardId, k¸ch bän g¯c hào: 809301
--không th¬ Tái b¡t chß¾c Thiên Long ngàn d§m ca, m¾i ca, thú mö v¸t ca thñc hi®n, sØ døng Cung Thái Vân n½i ðó thông døng k¸ch bän g¯c Tá Khai ca hào ðßa vào m£t biên, b·i vì này dÕng thñc hi®n không th¬ b¸ v§t ph¦m bài xích nhau bi¬u CardRule. Txts· truy«n hình hai trong mµt
--n½i này là không có cách nào v¾i này 3 loÕi ca tiªn hành truy«n hình hai trong mµt, cho nên vçn ðang bäo lßu lÕi nguyên lai thñc hi®n.
--v« sau Tân thêm phi v§t ph¦m ca th¶i ði¬m, tham chiªu 1888ca  có th¬. TT68738
	local firstbyte = string.byte(cardNum)
	local secondbyte = string.sub(cardNum, 2, 2)
	
	--NewUserCard(cardNum,g_cardId)
	if g_uicmd == 2006 then
		NewUserCard(cardNum,g_cardId,0)	--??3: 0????, 1????
	end
	
end

function NewUserCard_Close()
	this:Hide();
	this:CareObject(objCared, 0, "NewUserCard");
	g_uicmd = 0;
end

function NewUserCard_SetText(uicmd)
	if uicmd == 20170431 then
		NewbieCardActivation_DragTitle:SetText("#gFF0FA0Thiên Long Bát Bµ ð±i");
		NewbieCardActivation_Text:SetText("Xin tÕi hÕ m£t ðßa vào khuông nµi ðßa vào các hÕ nh§n ðßþc CD-Key");	
		NewbieCardActivation_Input:SetText("");
	end
	if uicmd == 2006 then					--???
		NewbieCardActivation_DragTitle:SetText("#{CJ_20080321_01}");
		NewbieCardActivation_Text:SetText("#{CJ_20080321_02}");
	elseif uicmd == 20100118 then	--???
		NewbieCardActivation_DragTitle:SetText("#gFF0FA0Thiên Long Bát Bµ ð±i");
		NewbieCardActivation_Text:SetText("Xin tÕi hÕ m£t ðßa vào khuông nµi ðßa vào các hÕ nh§n ðßþc CD-Key");	
		NewbieCardActivation_Input:SetText("");
	end
	NewbieCardActivation_Input:SetText("");
end

function NewbieCardActivation_ResetPos()
	NewbieCardActivation_Frame:SetProperty("UnifiedXPosition", g_NewbieCardActivation_Frame_UnifiedXPosition);
	NewbieCardActivation_Frame:SetProperty("UnifiedYPosition", g_NewbieCardActivation_Frame_UnifiedYPosition);

end
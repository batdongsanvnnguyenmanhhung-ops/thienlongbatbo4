--***********************************************************************************************************************************************
-- s¯ng lÕi m£t biên		
--chú ý, thØ m£t biên Vi s¯ng lÕi chuyên døng, xin không c¥n dùng ð¬ làm m£t khác sØ døng
--***********************************************************************************************************************************************
local Current_status = 0;
local Current_Quest = -1;
-------------------------------------------------------------------------------------------------------------------------------------------------
--
-- n½i này ð¸nh nghîa c¥n bäo t°n s¯ li®u cøc lßþng biªn ð±i
--
local g_KillerGUID = "";
local g_KillerName = "";
local g_KillerZoneWorldID = -1;
--------------------------------------------------------
-- trß¾c m£t ð¯i thoÕi khuông thao tác loÕi hình
local g_Event;

local Event_Relive = 0;
local Event_Callof = 1;

local g_Relive_Frame_UnifiedXPosition = 0
local g_Relive_Frame_UnifiedYPosition = 0
--công thành Chiªn chuyên døng
local g_Relive_isgongcheng = 0
local g_Relive_gongchengtype = 0
local g_Relive_scencename =""
--thu hoÕch ðàm ðÕo ðßa vào khuông v¸ trí l¾n nhö, tØ vong sau b¡t chß¾c ði¬m ðánh ðàm ðÕo ðßa vào khuông
local g_Chat_EditboxX= 0
local g_Chat_EditboxY = 0
local g_Chat_EditboxWidth = 0
local g_Chat_EditboxHeight = 0
--***********************************************************************************************************************************************
--
-- OnLoad
--
--************************************************************************************************************************************************
function Relive_PreLoad()

	this:RegisterEvent("RELIVE_SHOW");
	this:RegisterEvent("RELIVE_HIDE");
	this:RegisterEvent("RELIVE_REFESH_TIME");
	this:RegisterEvent("UI_COMMAND");
	--lÕp ngß¶i kÛ nång
	this:RegisterEvent("OPEN_CALLOF_PLAYER");
	this:RegisterEvent("RELIVE_MODIFY");
	
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS");
    -- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED");
	this:RegisterEvent("SHOW_ADDFOE_BUTTON");
	this:RegisterEvent("INVALID_ADDFOEBUTTON");
	this:RegisterEvent("REQ_CHAT_EDITBOX_POS_SIZE");
end

function Relive_OnLoad()
	g_Relive_Frame_UnifiedXPosition = Relive_Frame:GetProperty("UnifiedXPosition")
	g_Relive_Frame_UnifiedYPosition = Relive_Frame:GetProperty("UnifiedYPosition")
end


--***********************************************************************************************************************************************
--
-- sñ ki®n hß·ng Ñng hàm s¯
--
--
--************************************************************************************************************************************************
function Relive_OnEvent(event)

	if ( event == "RELIVE_SHOW" ) then
		-- hay không chí tØ
		local nSceneID = GetSceneID();
		if nSceneID == 314 or nSceneID == 311 or  nSceneID == 312 or nSceneID == 313 or nSceneID == 302 then
			Player:SendReliveMessage_OutGhost();
			return
		end
		g_KillerZoneWorldID = -1
		Relive_Text1:SetText( "#{SWTS_20101029_02}"..tostring(arg3).."#{SWTS_20101029_13}" );
		Relive_Text2:ClearAllElement();
		Relive_Text2:AddTextElement("#{SWTS_20101029_14}")
		Relive_Time_Text : SetProperty("Timer",tostring(arg2));
		if (arg5 ~= nil) then
			g_KillerGUID = arg5;
		end
		--có s¯ng lÕi cái nút
		if ( arg0 == "1" ) then
			Relive_Fool_Button:Enable();
		--vô s¯ng lÕi cái nút
		else
			Relive_Fool_Button:Disable();
		end
		--có s¯ng lÕi cái nút
		if ( arg1 == "1" ) then
			Relive_Relive_Button:Enable();
		--vô s¯ng lÕi cái nút
		else
			Relive_Relive_Button:Disable();
		end
		--Added	by	lx	2011-5-15
		--tång thêm c×u ð¸ch cái nút
		if ( arg0 == "2") then
			Relive_AddFoe_Button:Disable();
			Relive_AddFoe_Button:Show();
			Relive_Fool_Button:Hide();
		else
			Relive_AddFoe_Button:Disable();
			Relive_AddFoe_Button:Hide();
			Relive_Fool_Button:Show();
		end
		--lx	add	end

		Relive_Help:Disable();
		Relive_Close:Disable();
		Current_status = 0;
		Relive_Fool_Button:SetText("#{INTERFACE_XML_766}");--??????
		Relive_Release_Button:SetText("Xu¤t khiªu");
		Relive_Relive_Button:SetText("S¯ng lÕi");

		Relive_Text:SetText("#gFF0FA0s¯ng lÕi");
		this:Show();
		g_Event = Event_Relive;
		Relive_Time_Text3: Hide();
		Relive_Time_Text4: Hide();
		Relive_Time_Text5: Hide();
		Relive_Time_Text6: Hide();
		Relive_Time_Text7: Hide();
		
		PushEvent("ASK_CHAT_EDITBOX_POS_SIZE")

	elseif ( event == "RELIVE_HIDE" ) then
		Current_status = 0;
		--Added	by	lx	2011-5-15
		Relive_AddFoe_Button:Disable();
		Relive_AddFoe_Button:Hide();
		--lx	add	end
		this:Hide();

	elseif ( event == "RELIVE_REFESH_TIME" ) then
	
		Relive_Time_Text : SetProperty("Timer",tostring(arg0));
		--Added	by	lx	2011-5-16
		Relive_AddFoe_Button:Disable();
		Relive_AddFoe_Button:Hide();
		--lx	add	end
		Current_status = 0;
	
		
	elseif ( event == "OPEN_CALLOF_PLAYER" )  then
		
		Relive_Text:SetText(arg0 .. "Kéo các hÕ ði, có ð°ng ý không?");
			
		Relive_Release_Button:SetText("Ð°ng ý");
		Relive_Relive_Button:SetText("Hüy");

		Relive_Text:SetText("#gFF0FA0Kéo ngß¶i");

		Relive_Time_Text:SetProperty("Timer",tostring( arg3 ));
		--Added	by	lx	2011-5-15
		Relive_AddFoe_Button:Disable();
		Relive_AddFoe_Button:Hide();
		--lx	add	end
		this:Show()
		g_Event = Event_Callof;
	elseif( event == "RELIVE_MODIFY") then
		--Tchiªn trß¶ng có chính mình s¯ng lÕi m£t biên
		if ( IsInTServer() == 1 ) then
		
			return
		end
		--có s¯ng lÕi cái nút
		if ( arg0 == "1" ) then
			Relive_Fool_Button:Enable();
		--vô s¯ng lÕi cái nút
		else
			Relive_Fool_Button:Disable();
		end
		--có s¯ng lÕi cái nút
		if ( arg1 == "1" ) then
			Relive_Relive_Button:Enable();
		--vô s¯ng lÕi cái nút
		else
			Relive_Relive_Button:Disable();
		end
		
		--Added	by	lx	2011-5-15
		--tång thêm c×u ð¸ch cái nút
		if ( arg0 == "2") then
			Relive_AddFoe_Button:Disable();
			Relive_AddFoe_Button:Show();
			Relive_Fool_Button:Hide();
		else
			Relive_AddFoe_Button:Disable();
			Relive_AddFoe_Button:Hide();
			Relive_Fool_Button:Show();
		end
		--lx	add	end

		Relive_Help:Disable();
		Relive_Close:Disable();
		Current_status = 0;
		Relive_Fool_Button:SetText("#{INTERFACE_XML_766}");--??????
		Relive_Release_Button:SetText("Xu¤t khiªu");
		Relive_Relive_Button:SetText("S¯ng lÕi");

		Relive_Text:SetText("#gFF0FA0s¯ng lÕi");
		this:Show();
		g_Event = Event_Relive;
	elseif (event == "ADJEST_UI_POS" ) then
		Relive_Frame_On_ResetPos();
		PushEvent("ASK_CHAT_EDITBOX_POS_SIZE")
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Relive_Frame_On_ResetPos();
		PushEvent("ASK_CHAT_EDITBOX_POS_SIZE")

	elseif	(event == "SHOW_ADDFOE_BUTTON") then
		Relive_AddFoe_Button:Enable();
	elseif (event == "INVALID_ADDFOEBUTTON") then
		Relive_AddFoe_Button:Disable();
	elseif event == "UI_COMMAND" and tonumber(arg0) == 20111116 then
		g_Relive_isgongcheng = 1
		g_Relive_gongchengtype = Get_XParam_INT(0)
		g_Relive_scencename = Get_XParam_STR(0)
	elseif ( event == "REQ_CHAT_EDITBOX_POS_SIZE" ) then
		g_Chat_EditboxX= tonumber(arg0)
		g_Chat_EditboxY = tonumber(arg1)
		g_Chat_EditboxWidth = tonumber(arg2)
		g_Chat_EditboxHeight = tonumber(arg3)
	end
end



--***********************************************************************************************************************************************
--
-- ði¬m ðánh ra khiªu cái nút
--
--
--************************************************************************************************************************************************
function Relive_Out_Ghost()

	if( g_Event == Event_Callof )  then
		Friend:CallOf("ok");
		this:Hide();
	
	elseif(g_Event == Event_Relive)then
		if(Current_status == 1) then
			if(Current_Quest > -1) then
				QuestFrameMissionAbnegate(Current_Quest);
			end
			this:Hide();
			return;
		else
			Player:SendReliveMessage_OutGhost();
		end
		
	end

end


--***********************************************************************************************************************************************
--
-- ði¬m ðánh s¯ng lÕi cái nút
--
--
--***********************************************************************************************************************************************
function Relive_Relive()

	if( g_Event == Event_Relive )  then
		if(Current_status == 1) then
			this:Hide();
			return;
		else
			Player:SendReliveMessage_Relive();
		end;
		 
	elseif(g_Event == Event_Callof)then 
		this:Hide();
	
	end

end

--th¶i trß¾c khí ?0
function Relive_Time_Zero()
	if( g_Event == Event_Callof )  then
		this:Hide();
	end;

end

function Relive_Out_Fool()
	Player:SendReliveMessage_Fool();
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Relive_Frame_On_ResetPos()
	Relive_Frame : SetProperty("UnifiedXPosition", g_Relive_Frame_UnifiedXPosition);
	Relive_Frame : SetProperty("UnifiedYPosition", g_Relive_Frame_UnifiedYPosition);
end

function Relive_AddFoe()
	if (g_KillerGUID ~= "" ) then
		if (g_KillerName ~= "") then
			local group = 0;
			local index = -1;
			group, index = DataPool:GetFriendByGUID(g_KillerGUID);
			if (group == 6 and index > -1) then
				DataPool:ThrowToList(tonumber(group), tonumber(index), tonumber(7), tonumber(g_KillerZoneWorldID));
			end
		end
	end
end

function Relive_BackGround_Click()
	local MouseX,MouseY = GetMousePos()

	if( MouseX > g_Chat_EditboxX and MouseX < g_Chat_EditboxX + g_Chat_EditboxWidth and MouseY > g_Chat_EditboxY and MouseY < g_Chat_EditboxY + g_Chat_EditboxHeight ) then
		--Talk:SetEditboxActive()
	end
end
--thuyªt minh, tÕi ðây cái luabên trong, chï có th¬ tång thêm ðªn t× ngß¶i ch½i khác tin tÑc hµi trñc tiªp ·
--      ngß¶i ch½i m£t biên trung trñc tiªp b¡n ra yêu c¥u xác nh§n ð¯i thoÕi khuông ðích tình hu¯ng

--1, h® th¯ng nêu lên
--2, lÕp ngß¶i kÛ nång
--3, ðµi viên m¶i ngß¶i nào ðó gia nh§p ðµi ngû m¶i ngß½i (ðµi trß·ng) ð°ng ý
--4, ðµi trß·ng m¶i tiªn vào t± ðµi ði theo hình thÑc


g_InitiativeClose = 0;

local g_FrameInfo
local STALL_RENT_FRAME			= 1;
local DISCARD_ITEM_FRAME		= 2;
local CANNT_DISCARD_ITEM		= 3;
local TEAM_ASKJOIN					= 4;	--?????????
local TEAM_MEMBERINVERT			= 5;	--???????????????
local TEAM_SOMEASK					= 6;	--????????
local TEAM_FOLLOW		 				= 7;	--????????
local FRAME_AFFIRM_SHOW 		= 8;	--??????????
local GUILD_CREATE_CONFIRM	= 9; 	--????????
local SYSTEM_TIP_INFO 			= 10; --?????????
local GUILD_QUIT_CONFIRM 		= 11; --????????
local GUILD_DESTORY_CONFIRM = 12; --????????
local CALL_OF								= 13;	--??
local INVITE_RIDE						= 14;  --????
local Quest_Number;
local g_MessageBox_Other_Frame_UnifiedPosition;
--===============================================
-- OnLoad()
--===============================================
function MessageBox_Other_PreLoad()

	this:RegisterEvent("OPEN_SYSTEM_TIP_INFO_DLG");
	--this:RegisterEvent("OPEN_CALLOF_PLAYER");
		
	-- có ngß¶i m¶i các hÕ gia nh§p ðµi ngû
	this:RegisterEvent("SHOW_TEAM_YES_NO");
	-- ðµi viên m¶i ngß¶i nào ðó gia nh§p ðµi ngû m¶i ngß½i ð°ng ý.
	--this:RegisterEvent("TEAM_MEMBER_INVITE");
	-- ngß¶i nào ðó xin gia nh§p ðµi ngû.
	this:RegisterEvent("TEAM_APPLY");
	-- ðµi trß·ng m¶i tiªn vào t± ðµi ði theo hình thÑc
	this:RegisterEvent("TEAM_FOLLOW_INVITE");
	
	this:RegisterEvent("RECIVE_RIDE");
		-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")	
end

function MessageBox_Other_OnLoad()
	-- che d¤u trung gian cái nút
	MessageBox_Other_Info_Button:Hide();
  g_MessageBox_Other_Frame_UnifiedPosition=MessageBox_Other_Frame:GetProperty("UnifiedPosition");		
end

--===============================================
-- OnEvent()
--===============================================
function MessageBox_Other_OnEvent(event)

	-- ngß¶i có m¶i các hÕ gia nh§p ðµi ngû
	if ( event == "SHOW_TEAM_YES_NO" ) then

		g_FrameInfo = TEAM_ASKJOIN;
		MessageBox_Other_Text:SetText(arg0.." M¶i các hÕ gia nh§p ðµi ngû");
		this:Show();
		MessageBox_Other_Show_single_Info( 0 );
		g_InitiativeClose = 0;

	-- ðµi viên m¶i ngß¶i nào ðó gia nh§p ðµi ngû m¶i ngß½i ð°ng ý
	elseif ( event == "TEAM_MEMBER_INVITE" ) then

		g_FrameInfo = TEAM_MEMBERINVERT;
		MessageBox_Other_Text:SetText(arg0.." M¶i " .. arg1 .. "vào ðµi, ð°ng ý không?");
		this:Show();
		MessageBox_Other_Show_single_Info( 0 );
		g_InitiativeClose = 0;

	-- ngß¶i nào ðó xin gia nh§p ðµi ngû
	elseif ( event == "TEAM_APPLY" ) then

		g_FrameInfo = TEAM_SOMEASK;
		MessageBox_Other_Text:SetText(arg0.." Xin gia nh§p ðµi ngû, ð°ng ý sao không?");
		this:Show();
		MessageBox_Other_Show_single_Info( 0 );
		g_InitiativeClose = 0;

	-- ðµi trß·ng m¶i tiªn vào t± ðµi ði theo hình thÑc
	elseif ( event == "TEAM_FOLLOW_INVITE" ) then

		g_FrameInfo = TEAM_FOLLOW;
		AxTrace( 0, 0, "Ðµi trß·ng m¶i tiªn vào t± ðµi ði theo hình thÑc" );
		MessageBox_Other_Text:SetText(arg0.." Hy v÷ng các hÕ ði theo ðµi ngû, ð°ng ý sao không?");
		this:Show();
		MessageBox_Other_Show_single_Info( 0 );
		g_InitiativeClose = 0;

	-- nêu lên h® th¯ng tin tÑc.
	elseif( event == "OPEN_SYSTEM_TIP_INFO_DLG" ) then
	
		-- bi¬u hi®n h® th¯ng tin tÑc.
		MessageBox_Other_Show_single_Info(1);
		MessageBox_Other_Text:SetText(tostring(arg0));
		this:Show();
		
	elseif( event == "OPEN_CALLOF_PLAYER" )   then 
		g_FrameInfo = CALL_OF;
		local szName = arg0;
		
		MessageBox_Other_Text:SetText(szName .. "LÕp các hÕ, ð°ng ý không?");
		this:Show();
		MessageBox_Other_Show_single_Info( 0 );
		g_InitiativeClose = 0;
	elseif( event == "RECIVE_RIDE" ) then
		g_FrameInfo = INVITE_RIDE;
		local szName = arg0;
		MessageBox_Other_Text:SetText(szName .. "M¶i các hÕ ð°ng kÜ");	
		this:Show();
		MessageBox_Other_Show_single_Info( 0 );
		g_InitiativeClose = 0;
	end
		-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		MessageBox_Other_Frame_On_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		MessageBox_Other_Frame_On_ResetPos()
	end	
	MessageBox_Other_UpdateFrame();

end

--===============================================
-- UpdateFrame
--===============================================
function MessageBox_Other_UpdateFrame()
	
	local nWidth, nHeight = MessageBox_Other_Text:GetWindowSize();
	local nTitleHeight = 36;
	local nBottomHeight = 75;
	nWindowHeight = nTitleHeight + nBottomHeight + nHeight;
	MessageBox_Other_Frame:SetProperty( "AbsoluteHeight", tostring( nWindowHeight ) );
end

--===============================================
-- ði¬m ðánh xác ð¸nh (IDOK)
--===============================================
function MessageBox_Other_OK_Clicked()
	
	if(g_FrameInfo == TEAM_ASKJOIN) then
		--0  ngß¶i có m¶i các hÕ gia nh§p ðµi ngû
		Player:AgreeJoinTeam();
		g_InitiativeClose = 1;
		this:Hide();

	elseif(g_FrameInfo == TEAM_MEMBERINVERT) then
		--1  ngß¶i nào ðó xin gia nh§p ðµi ngû
		Player:SendAgreeJoinTeam_TeamMemberInvite();
		g_InitiativeClose = 1;
		this:Hide();

	elseif(g_FrameInfo == TEAM_SOMEASK) then
		--xØ lý xin gia nh§p ðµi ngû
		Player:SendAgreeJoinTeam_Apply();
		g_InitiativeClose = 1;
		this:Hide(); 

	elseif(g_FrameInfo == TEAM_FOLLOW) then
		--ðµi trß·ng m¶i tiªn vào t± ðµi ði theo hình thÑc
		Player:SendAgreeTeamFollow();
		g_InitiativeClose = 1;
		this:Hide();

	elseif(g_FrameInfo == CALL_OF)  then
		Friend:CallOf("ok");
		this:Hide();
	elseif( g_FrameInfo == INVITE_RIDE ) then
		AcceptRide(1);
		this:Hide();
	end
	
	this:Hide();
	g_FrameInfo = 0;
end

--===============================================
-- vÑt bö bãi quán (IDCONCEL)
--===============================================
function MessageBox_Other_Cancel_Clicked()
	
	-- che d¤u tin tÑc cái nút 2006?3?27
	MessageBox_Other_Show_single_Info(0);
	
	if(g_InitiativeClose == 1)  then
		return;
	end

	if ( g_FrameInfo == TEAM_ASKJOIN ) then 
		--thông tri giäi tr× b¸ khóa
		Player:RejectJoinTeam();

	elseif ( g_FrameInfo == TEAM_MEMBERINVERT ) then 
		--xØ lý có ngß¶i m¶i các hÕ gia nh§p ðµi ngû
		Player:SendRejectJoinTeam_TeamMemberInvite();

	elseif ( g_FrameInfo == TEAM_SOMEASK ) then 
		--xØ lý xin gia nh§p ðµi ngû
		Player:SendRejectJoinTeam_Apply();

	elseif ( g_FrameInfo == TEAM_FOLLOW ) then 
		--ðµi trß·ng m¶i tiªn vào t± ðµi ði theo hình thÑc
		Player:SendRefuseTeamFollow();
		g_FrameInfo = 0;
	elseif(g_FrameInfo == CALL_OF)  then
		Friend:CallOf("cancel");
	
	elseif( g_FrameInfo == INVITE_RIDE ) then
		AcceptRide(0);
		this:Hide();
	
	end
	

	this:Hide();
	g_FrameInfo = 0;
	
end



--------------------------------------------------------------------------------------------------------
--
-- chï mµt nêu lên tin tÑc
--
function MessageBox_Other_Info_Clicked()

	-- ðóng cØa tin tÑc ð¯i thoÕi khuông.
	MessageBox_Other_Show_single_Info(0);
	this:Hide();
end


function MessageBox_Other_Show_single_Info(bShow)

	if(1 == bShow) then
		MessageBox_Other_OK_Button:SetText( "Xác nh§n" );
		MessageBox_Other_Cancel_Button:SetText( "Hüy bö" );
		MessageBox_Other_OK_Button:Hide();
		MessageBox_Other_Info_Button:Show();
		MessageBox_Other_Cancel_Button:Hide();
		
	elseif(0 == bShow) then
		MessageBox_Other_OK_Button:SetText( "Ð°ng ý" );
		MessageBox_Other_Cancel_Button:SetText( "Cñ tuy®t" );
		MessageBox_Other_OK_Button:Show();
		MessageBox_Other_Info_Button:Hide();
		MessageBox_Other_Cancel_Button:Show();
	end;


end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function MessageBox_Other_Frame_On_ResetPos()
  MessageBox_Other_Frame:SetProperty("UnifiedPosition", g_MessageBox_Other_Frame_UnifiedPosition);
end
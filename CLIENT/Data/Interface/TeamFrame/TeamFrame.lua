--*--------------------------------------------------------------------------------------------------------------------
--* t± ðµi tß½ng quan luak¸ch bän g¯c
--* 1,  m¶i m£t biên.
--* 2,  ðµi viên Tá Khai ðµi ngû tin tÑc m£t biên.
--* 3,  ðµi trß·ng Tá Khai ðµi ngû tin tÑc m£t biên.
--* 4,  ðµi trß·ng Tá Khai xin ngß¶i m£t biên.
--*
--*---------------------------------------------------------------------------------------------------------------------


-------------------------------------------------------------------------------------------------------------------
-- toàn cøc c¥n dùng ðªn lßþng biªn ð±i.
--
local g_iTeamInfoType = 4;				-- ????
																	-- 0:  Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông
																	-- 1:  Tá Khai xin ð¯i thoÕi khuông
																	-- 2:  Tá Khai m¶i ð¯i thoÕi khuông.
																	-- 3:  Ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.
																	-- 4:  Phi t± ðµi ngß¶i ch½i Tá Khai m£t biên
																	-- -1:  Ðóng cØa m£t biên

-----------------------------------------------------------------------------------------------------------------------
-- m¶i m£t biên
--
local g_iTeamCount_Invite   = 0;	-- ???????.
local g_iCurShowTeam_Invite = 0;	-- ?????????
																	-- -1:  Không có bi¬u hi®n ðµi ngû.


------------------------------------------------------------------------------------------------------------------------
-- ðµi viên Tá Khai ðµi ngû tin tÑc m£t biên
--



------------------------------------------------------------------------------------------------------------------------
-- ðµi trß·ng Tá Khai ðµi ngû tin tÑc m£t biên
--
local g_iTeamMemberCount_Team = 0;	-- ??????????.
local g_iCurSel_Team = -1;						-- ???????.


------------------------------------------------------------------------------------------------------------------------
-- ðµi trß·ng Tá Khai xin ngß¶i m£t biên
--
local g_iSel = -1;									-- ?????????
																	-- -1:  Không có lña ch÷n ðµi viên.


local g_iCurPageShowCount  = 6; 	-- ?????????????.
local g_iMemberCount_Apply = 0;		-- ?????, ?????.
local g_iCurSel_Apply      = 0;   -- ????????.(???????)
local g_iCurShowPage_Apply = 0;   -- ???????.
local g_iCurSelApply_Apply = 0;   -- ???????, (????)


local g_iRealSelApplyIndex      = 0;	-- ?????????????
local g_iRealSelInvitorIndex    = 0;	-- ?????????????
local g_iRealSelTeamMemberIndex = 0;  -- ??????????????
local g_iRealSelInvitorIndexPingbi = 0;	-- ?????????????,??????

------------------------------------------------------------------------------------------------------------------------
-- m£t biên kh±ng ki®n
--
local g_Team_PlayerInfo_Name   = {};
local g_Team_PlayerInfo_School = {};
local g_Team_PlayerInfo_Level  = {};

local g_Team_PlayerInfo_Dead = {};
local g_Team_PlayerInfo_Deadlink = {};

local g_Team_Ui_Model_Disable = {};
local g_Team_PlayerInfo_Server = {};    --- ?????????

-------------------------------------------------------------------------------------------------------------------------
-- mô hình m£t biên
--
local g_TeamFrame_FakeObject = {};


function Team_Frame_PreLoad()

	-- Tá Khai cØa s± m£t biên
	this:RegisterEvent("TEAM_OPEN_TEAMINFO_DLG");

	-- näy sinh cái m¾i ðµi viên tin tÑc
	this:RegisterEvent("TEAM_REFRESH_MEMBER");

	-- di­n viên r¶i ði trß¶ng cänh
	this:RegisterEvent("PLAYER_LEAVE_WORLD");

	-- có ðµi ngû sñ ki®n, m¶i, xin
	this:RegisterEvent("TEAM_NOTIFY_APPLY");

	--trùng trí
	this:RegisterEvent("RESET_ALLUI");

	-- xác nh§n giäi tán ðµi ngû
	this:RegisterEvent("CONFIRM_DISMISS_TEAM");

end

function Team_Frame_OnLoad()
	-- bäo t°n
	g_Team_PlayerInfo_Name[0] = Team_PlayerInfo1_Name;
	g_Team_PlayerInfo_Name[1] = Team_PlayerInfo2_Name;
	g_Team_PlayerInfo_Name[2] = Team_PlayerInfo3_Name;
	g_Team_PlayerInfo_Name[3] = Team_PlayerInfo4_Name;
	g_Team_PlayerInfo_Name[4] = Team_PlayerInfo5_Name;
	g_Team_PlayerInfo_Name[5] = Team_PlayerInfo6_Name;

	g_Team_PlayerInfo_School[0] = Team_PlayerInfo1_School;
	g_Team_PlayerInfo_School[1] = Team_PlayerInfo2_School;
	g_Team_PlayerInfo_School[2] = Team_PlayerInfo3_School;
	g_Team_PlayerInfo_School[3] = Team_PlayerInfo4_School;
	g_Team_PlayerInfo_School[4] = Team_PlayerInfo5_School;
	g_Team_PlayerInfo_School[5] = Team_PlayerInfo6_School;

	g_Team_PlayerInfo_Level[0] = Team_PlayerInfo1_Level;
	g_Team_PlayerInfo_Level[1] = Team_PlayerInfo2_Level;
	g_Team_PlayerInfo_Level[2] = Team_PlayerInfo3_Level;
	g_Team_PlayerInfo_Level[3] = Team_PlayerInfo4_Level;
	g_Team_PlayerInfo_Level[4] = Team_PlayerInfo5_Level;
	g_Team_PlayerInfo_Level[5] = Team_PlayerInfo6_Level;

	g_TeamFrame_FakeObject[0] = TeamFrame_FakeObject1;
	g_TeamFrame_FakeObject[1] = TeamFrame_FakeObject2;
	g_TeamFrame_FakeObject[2] = TeamFrame_FakeObject3;
	g_TeamFrame_FakeObject[3] = TeamFrame_FakeObject4;
	g_TeamFrame_FakeObject[4] = TeamFrame_FakeObject5;
	g_TeamFrame_FakeObject[5] = TeamFrame_FakeObject6;

	-- tØ vong d¤u hi®u
	g_Team_PlayerInfo_Dead[0] = Team_Die_Icon1;
	g_Team_PlayerInfo_Dead[1] = Team_Die_Icon2;
	g_Team_PlayerInfo_Dead[2] = Team_Die_Icon3;
	g_Team_PlayerInfo_Dead[3] = Team_Die_Icon4;
	g_Team_PlayerInfo_Dead[4] = Team_Die_Icon5;
	g_Team_PlayerInfo_Dead[5] = Team_Die_Icon6;

	-- ðiªu tuyªn d¤u hi®u
	g_Team_PlayerInfo_Deadlink[0] = Team_Downline_Icon1;
	g_Team_PlayerInfo_Deadlink[1] = Team_Downline_Icon2;
	g_Team_PlayerInfo_Deadlink[2] = Team_Downline_Icon3;
	g_Team_PlayerInfo_Deadlink[3] = Team_Downline_Icon4;
	g_Team_PlayerInfo_Deadlink[4] = Team_Downline_Icon5;
	g_Team_PlayerInfo_Deadlink[5] = Team_Downline_Icon6;


	-- ui che d¤u mô hình
	g_Team_Ui_Model_Disable[0] = Team_Model1_Disable;
	g_Team_Ui_Model_Disable[1] = Team_Model2_Disable;
	g_Team_Ui_Model_Disable[2] = Team_Model3_Disable;
	g_Team_Ui_Model_Disable[3] = Team_Model4_Disable;
	g_Team_Ui_Model_Disable[4] = Team_Model5_Disable;
	g_Team_Ui_Model_Disable[5] = Team_Model6_Disable;
    --- ngß¶i ch½i ch², n½i phøc vø khí danh
    g_Team_PlayerInfo_Server[0] = Team_PlayerFuWuQiInfo1;
    g_Team_PlayerInfo_Server[1] = Team_PlayerFuWuQiInfo2;
    g_Team_PlayerInfo_Server[2] = Team_PlayerFuWuQiInfo3;
    g_Team_PlayerInfo_Server[3] = Team_PlayerFuWuQiInfo4;
    g_Team_PlayerInfo_Server[4] = Team_PlayerFuWuQiInfo5;
    g_Team_PlayerInfo_Server[5] = Team_PlayerFuWuQiInfo6;


	Team_Die_Icon1:Hide();
	Team_Die_Icon2:Hide();
	Team_Die_Icon3:Hide();
	Team_Die_Icon4:Hide();
	Team_Die_Icon5:Hide();
	Team_Die_Icon6:Hide();


	Team_Downline_Icon1:Hide();
	Team_Downline_Icon2:Hide();
	Team_Downline_Icon3:Hide();
	Team_Downline_Icon4:Hide();
	Team_Downline_Icon5:Hide();
	Team_Downline_Icon6:Hide();

	Team_Exp_Mode:ComboBoxAddItem( "Chia ð«u", 0 );
	Team_Exp_Mode:ComboBoxAddItem( "Thu¥n thú", 2 );

end

function Team_StateUpdate()
	-- che d¤u ði theo cái nút

	AxTrace( 0,0,"Ðµi ngû Tá Khai loÕi hình ???"..tostring(g_iTeamInfoType));
	Team_Follow_Button:Hide();

	if( Player:InTeamFollowMode() ) then
		Team_AbortTeamFollow_Button:Show();
	else
		Team_AbortTeamFollow_Button:Hide();
	end
	--b·i vì san r¾t 3 loÕi hình, t¤t cä 3 loÕi hình ð«u biªn thành 0
	if( g_iTeamInfoType == 3 ) then
		g_iTeamInfoType = 0;
	end
	if( 0 == g_iTeamInfoType) then
	-- Tá Khai ðµi ngû tin tÑc
		-- bö thêm vào chính mình tin tÑc
		DataPool:SetSelfInfo();
		-- bi¬u hi®n m£t biên
		local leader = Player:IsLeader();

		if( leader == 1 ) then
			AxTrace( 0,0, "TeamFrame_OpenLeaderTeamInfo = "..tonumber( leader ) );
			TeamFrame_OpenLeaderTeamInfo();
		else
			AxTrace( 0,0, "TeamFrame_OpenTeamInfo = "..tonumber( leader ) );
			TeamFrame_OpenTeamInfo();
		end
		-- lña ch÷n ngß¶i thÑ nh¤t
		SelectPos(0);
		Team_Button_Frame6:Hide();


	elseif(1 == g_iTeamInfoType) then
	-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		-- bi¬u hi®n m£t biên
		ShwoLeaderFlat(0);
		TeamFrame_OpenApplyList();
		Team_Update_ExpMode( -1 );
			-- lña ch÷n ngß¶i thÑ nh¤t
		SelectPos(0);

	elseif(2 == g_iTeamInfoType) then
	-- Tá Khai m¶i ð¯i thoÕi khuông.

		ClearInfo();
		-- bi¬u hi®n m£t biên
		TeamFrame_OpenInvite();
		Team_Update_ExpMode( -1 );
			-- lña ch÷n ngß¶i thÑ nh¤t
		SelectPos(0);

	elseif(3 == g_iTeamInfoType) then
	-- ðµi trß·ng ðánh ðµi ngû li®t bi¬u

		-- bö thêm vào chính mình tin tÑc
		DataPool:SetSelfInfo();
		-- bi¬u hi®n m£t biên

		-- lña ch÷n ngß¶i thÑ nh¤t
		SelectPos(0);

		-- che d¤u cu¯i cùng mµt cái cái nút
		Team_Button_Frame6:Hide();

	elseif(4 == g_iTeamInfoType) then
	-- phi t± ðµi ngß¶i ch½i Tá Khai m£t biên
		TeamFrame_OpenCreateTeamSelf();
		Team_Update_ExpMode( -1 );
	end


end

function Team_Frame_OnEvent(event)

	---------------------------------------------------------------------------------------------
	--
	-- Tá Khai m£t biên sñ ki®n.
	--
	if ( event == "TEAM_OPEN_TEAMINFO_DLG" ) then

		--che d¤u uimô hình mông tØ.
		HideUIModelDisable();
		-- nh§n ðßþc Tá Khai ð¯i thoÕi khuông bi¬u hi®n loÕi hình.
		local iShow = tonumber(arg0);
		AxTrace( 0,0, "Ðµi ngû Tá Khai loÕi hình ???"..tostring(g_iTeamInfoType).."   "..tostring( iShow ));
		if(-1 == iShow) then

			Team_Close();
			return;
		elseif( 4 == iShow ) then
			if(this:IsVisible()) then
			else
				return;
			end
		elseif( 3 == iShow ) then

		else
			-- nªu cái nút không tránh thß¾c.
			-- nªu trß¾c m£t m£t biên là Tá Khai Ðích. T¡c ðóng cØa m£t biên
			if(this:IsVisible()) then

				Team_Close();
				return;
			end;
		end;
		-- nªu m£t biên không có m· ra li«n phän h°i.
		-- nªu m£t biên Tá Khai, li«n näy sinh cái m¾i s¯ li®u.
		if DataPool:GetApplyMemberCount() > 0 then
			g_iTeamInfoType = 1;
		end
		Team_StateUpdate();
		return;

	end

	------------------------------------------------------------------------------------
	--
	-- näy sinh cái m¾i ðµi viên tin tÑc sñ ki®n
	--
	if(event == "TEAM_REFRESH_MEMBER") then

		if (this:IsVisible()) then
			if( tonumber( arg0 ) == 100 ) then
				Team_Update_ExpMode( 0 );
				return;
			end;
		end;

		if(this:IsVisible()) then

			-- chï c¥n cØa s± Tá Khai khi, m¾i näy sinh cái m¾i m£t biên s¯ li®u
			-- nªu trß¾c m£t m£t biên Tá Khai ðµi viên tin tÑc.
			if(g_iTeamInfoType == 0) then
				-- thanh Không m£t biên
				ClearUIModel();
				-- nh§n ðßþc phäi näy sinh cái m¾i ðµi viên v¸ trí
				local iMemberIndex = tonumber(arg0);
				if((iMemberIndex >= 0) and (iMemberIndex < 6)) then
					ShwoLeaderFlat(1);
					-- näy sinh cái m¾i ðµi viên tin tÑc.
					TeamFrame_RefreshTeamMember_Team(iMemberIndex);
				end;
				-- näy sinh cái m¾i uimô hình
				RefreshUIModel();
			end
			return;
		end;-- if(this:IsVisible()) then
	end;


	------------------------------------------------------------------------------------------
	--
	-- r¶i ði trß¶ng cänh sñ ki®n
	--
	if( event == "PLAYER_LEAVE_WORLD") then
		Team_Close();
		return;
	end


	-------------------------------------------------------------------------------------------
	--
	-- có ðµi ngû sñ ki®n, m¶i, xin
	--
	if( event == "TEAM_NOTIFY_APPLY") then
		g_iTeamInfoType = tonumber(arg0);
		AxTrace( 0,0, "TEAM_NOTIFY_APPLY"..tostring( arg0 ) );
		if( this:IsVisible() ) then
			--che d¤u uimô hình mông tØ.
			-- 0:  Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông
			-- 1:  Tá Khai xin ð¯i thoÕi khuông
			-- 2:  Tá Khai m¶i ð¯i thoÕi khuông.
			-- 3:  Ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.
			-- -1:  Ðóng cØa m£t biên
			if DataPool:GetApplyMemberCount() > 0 then
				g_iTeamInfoType = 1;
			end
			Team_StateUpdate();
		end
		return;
	end
	if( event == "RESET_ALLUI") then
		g_iTeamInfoType = 4;
		return;
	end


	----------------------------------------------------------------------------------------------
	--
	-- xác nh§n giäi tán ðµi ngû
	--
	if ( event == "CONFIRM_DISMISS_TEAM" )	then
		Team_Confirm_Dismiss_Team();
		return;
	end

end



------------------------------------------------------------------------------------------------------------------
-- ði¬m ðánh nhân v§t sñ ki®n
--
function TeamFrame_Select1()

	g_iSel = 0;

	--AxTrace(0, 0, "sel+++= ð°ng ý xin +++". . Tostring(g_iSel). . "===". . Tostring(g_iTeamInfoType));
	--FlashTeamButton(0);
	if(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		-- thiªt trí trß¾c m£t lña ch÷n xin ngß¶i
		TeamFrame_SetCurSelectedApply_Apply(g_iSel);


	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.

		-- bän ghi chép trß¾c m£t lña ch÷n chính là nhân v§t
		-- SetCurSelMember(g_iSel);
		-- g_iRealSelInvitorIndex = g_iSel;

		g_iRealSelInvitorIndexPingbi = g_iSel;

	elseif(0 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.

		if(0 == g_iTeamMemberCount_Team) then

			-- nªu ðµi ngû cái s± là 0,  phän h°i.
			return;
		end
		local leader = Player:IsLeader();
		if(leader == 1)then
			Team_Button_Frame3:Disable();
			-- c¤m ðµi trß·ng nhâm m®nh cái nút
			Team_Button_Frame4:Disable();
		end
		-- bän ghi chép trß¾c m£t lña ch÷n chính là nhân v§t
		--SetCurSelMember(g_iSel);
		g_iRealSelTeamMemberIndex = g_iSel;
	end

end

------------------------------------------------------------------------------------------------------------------
-- ði¬m ðánh nhân v§t sñ ki®n
--
function TeamFrame_Select2()

	g_iSel = 1;

	--AxTrace( 0,0, "sel=="..tostring(g_iSel));
	--FlashTeamButton(1);
	if(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		-- thiªt trí trß¾c m£t lña ch÷n xin ngß¶i
		TeamFrame_SetCurSelectedApply_Apply(g_iSel);

	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.

		-- bän ghi chép trß¾c m£t lña ch÷n chính là nhân v§t
		-- SetCurSelMember(g_iSel);

		g_iRealSelInvitorIndexPingbi = g_iSel;

	elseif(0 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.

		-- bän ghi chép trß¾c m£t lña ch÷n chính là nhân v§t
		-- SetCurSelMember(g_iSel);
		g_iRealSelTeamMemberIndex = g_iSel;

		local leader = Player:IsLeader();
		if(leader == 1)then
			Team_Button_Frame3:Enable();
			-- c¤m ðµi trß·ng nhâm m®nh cái nút
			Team_Button_Frame4:Enable();
		end
	end

end

------------------------------------------------------------------------------------------------------------------
-- ði¬m ðánh nhân v§t sñ ki®n
--
function TeamFrame_Select3()

	g_iSel = 2;
	--FlashTeamButton(2);
	--AxTrace(0, 0, "sel+++= ð°ng ý xin +++". . Tostring(g_iSel). . "===". . Tostring(g_iTeamInfoType));
	if(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		-- thiªt trí trß¾c m£t lña ch÷n xin ngß¶i
		TeamFrame_SetCurSelectedApply_Apply(g_iSel);

	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.

		-- bän ghi chép trß¾c m£t lña ch÷n chính là nhân v§t
		-- SetCurSelMember(g_iSel);

		g_iRealSelInvitorIndexPingbi = g_iSel;

	elseif(0 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.

		-- bän ghi chép trß¾c m£t lña ch÷n chính là nhân v§t
		-- SetCurSelMember(g_iSel);
		g_iRealSelTeamMemberIndex = g_iSel;

		local leader = Player:IsLeader();
		if(leader == 1)then
			Team_Button_Frame3:Enable();
			-- c¤m ðµi trß·ng nhâm m®nh cái nút
			Team_Button_Frame4:Enable();
		end

	end

end




------------------------------------------------------------------------------------------------------------------
-- ði¬m ðánh nhân v§t sñ ki®n
--
function TeamFrame_Select4()

	g_iSel = 3;
	--FlashTeamButton(3);
	--AxTrace(0, 0, "sel+++= ð°ng ý xin +++". . Tostring(g_iSel). . "===". . Tostring(g_iTeamInfoType));
	if(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		-- thiªt trí trß¾c m£t lña ch÷n xin ngß¶i
		TeamFrame_SetCurSelectedApply_Apply(g_iSel);

	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.

		-- bän ghi chép trß¾c m£t lña ch÷n chính là nhân v§t
		-- SetCurSelMember(g_iSel);

		g_iRealSelInvitorIndexPingbi = g_iSel;

	elseif(0 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.

		-- bän ghi chép trß¾c m£t lña ch÷n chính là nhân v§t
		-- SetCurSelMember(g_iSel);
		g_iRealSelTeamMemberIndex = g_iSel;

		local leader = Player:IsLeader();
		if(leader == 1)then
			Team_Button_Frame3:Enable();
			-- c¤m ðµi trß·ng nhâm m®nh cái nút
			Team_Button_Frame4:Enable();
		end
	end

end

------------------------------------------------------------------------------------------------------------------
-- ði¬m ðánh nhân v§t sñ ki®n
--
function TeamFrame_Select5()

	g_iSel = 4;
	--FlashTeamButton(0);
	--AxTrace(0, 0, "sel+++= ð°ng ý xin +++". . Tostring(g_iSel). . "===". . Tostring(g_iTeamInfoType));
	if(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		-- thiªt trí trß¾c m£t lña ch÷n xin ngß¶i
		TeamFrame_SetCurSelectedApply_Apply(g_iSel);

	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.

		-- bän ghi chép trß¾c m£t lña ch÷n chính là nhân v§t
		-- SetCurSelMember(g_iSel);

		g_iRealSelInvitorIndexPingbi = g_iSel;

	elseif(0 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.

		-- bän ghi chép trß¾c m£t lña ch÷n chính là nhân v§t
		-- SetCurSelMember(g_iSel);
		g_iRealSelTeamMemberIndex = g_iSel;

		local leader = Player:IsLeader();
		if(leader == 1)then
			Team_Button_Frame3:Enable();
			-- c¤m ðµi trß·ng nhâm m®nh cái nút
			Team_Button_Frame4:Enable();
		end

	end

end

------------------------------------------------------------------------------------------------------------------
-- ði¬m ðánh nhân v§t sñ ki®n
--
function TeamFrame_Select6()

	g_iSel = 5;
	--FlashTeamButton(1);
	--AxTrace(0, 0, "sel+++= ð°ng ý xin +++". . Tostring(g_iSel). . "===". . Tostring(g_iTeamInfoType));
	if(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		-- thiªt trí trß¾c m£t lña ch÷n xin ngß¶i
		TeamFrame_SetCurSelectedApply_Apply(g_iSel);

	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.

		-- bän ghi chép trß¾c m£t lña ch÷n chính là nhân v§t
		-- SetCurSelMember(g_iSel);

		g_iRealSelInvitorIndexPingbi = g_iSel;

	elseif(0 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.

		-- bän ghi chép trß¾c m£t lña ch÷n chính là nhân v§t
		-- SetCurSelMember(g_iSel);
		g_iRealSelTeamMemberIndex = g_iSel;

		local leader = Player:IsLeader();
		if(leader == 1)then
			Team_Button_Frame3:Enable();
			-- c¤m ðµi trß·ng nhâm m®nh cái nút
			Team_Button_Frame4:Enable();
		end

	end





end


------------------------------------------------------------------------------------------------------------------
-- cái nút  Team_Follow ði¬m ðánh sñ ki®n
--
function Team_Button_Team_Follow_Click()

	if( 0 == g_iTeamInfoType) then
		-- Tá Khai ðµi ngû tin tÑc
		-- ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.
		local leader = Player:IsLeader();
		if( leader == 1 ) then
			Player:TeamFrame_AskTeamFollow();
			Team_Close();
		end

	elseif(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.

	elseif(3 == g_iTeamInfoType) then


	end

end




------------------------------------------------------------------------------------------------------------------
-- cái nút 0 ði¬m ðánh sñ ki®n
--
function Team_Button_Frame0_Click()

	if( 0 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u
		local leader = Player:IsLeader();
		if( leader == 1 ) then
				-- nh§n ðßþc xin ngß¶i cái s±.
			iMemberCount_Apply = DataPool:GetApplyMemberCount();
			if(0 == iMemberCount_Apply) then
				return;
			end
			TeamFrame_OpenApplyList();
		end
	elseif(1 == g_iTeamInfoType) then
		-- ðµi trß·ng t± ðµi li®t bi¬u

	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.
	end
end



------------------------------------------------------------------------------------------------------------------
-- cái nút 1 ði¬m ðánh sñ ki®n
--
function Team_Button_Frame1_Click()

	if( 0 == g_iTeamInfoType) then
		-- Tá Khai ðµi ngû tin tÑc
		local leader = Player:IsLeader();
		if( leader == 1 ) then
			Player:OpenDismissTeamMsgbox();			-- ?????????????			add by WTT	20090212
		end
	elseif(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai ðµi ngû li®t bi¬u
		DataPool:SetSelfInfo();
		TeamFrame_OpenLeaderTeamInfo();

	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.
	end

end

------------------------------------------------------------------------------------------------------------------
-- cái nút 2 ði¬m ðánh sñ ki®n
--
function Team_Button_Frame2_Click()

	if( 0 == g_iTeamInfoType) then
		-- Tá Khai ðµi ngû tin tÑc
		local leader = Player:IsLeader();
		if( leader == 1 ) then
			Player:LeaveTeam();
			Team_Close();
		end
	elseif(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		-- ti«n tr· mình trang
		TeamFrame_PageUp_Apply();

	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.
	end

end


------------------------------------------------------------------------------------------------------------------
-- cái nút 3 ði¬m ðánh sñ ki®n
--
function Team_Button_Frame3_Click()

	if( 0 == g_iTeamInfoType) then
		-- Tá Khai ðµi ngû tin tÑc
		local leader = Player:IsLeader();
		if( leader == 1 ) then
			if((-1 == g_iSel) or (0 == g_iSel))then

			-- nªu · m£t biên thßþng không có lña ch÷n mµt cái ðµi viên li«n phän h°i
			-- ho£c là lña ch÷n chính là chính mình (ðµi trß·ng), cûng phän h°i.
			return;
			end

			-- ðá ra mµt cái ðµi viên.
			--Player:KickTeamMember();

			local iTeamCount = DataPool:GetTeamMemberCount();
			--AxTrace(0, 0, " trß¾c m£t lña ch÷n". . Tostring(g_iSel). . "Ðµi hæu cái s±". . Tostring(iTeamCount));
			if(iTeamCount <= g_iSel) then

				return;
			end;
			Player:KickTeamMember(g_iRealSelTeamMemberIndex);

			Team_Close();
		end
	elseif(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		-- v« phía sau tr· mình trang
		TeamFrame_PageDown_Apply();

	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.

		-- v« phía trß¾c tr· mình trang
		TeamFrame_PageUp();

	elseif(3 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.

		--AxTrace(0, 0, " trß¾c m£t lña ch÷n ===". . Tostring(g_iSel));


	end


end

------------------------------------------------------------------------------------------------------------------
-- cái nút 4 ði¬m ðánh sñ ki®n
--
function Team_Button_Frame4_Click()


	if( 0 == g_iTeamInfoType) then
		-- Tá Khai ðµi ngû tin tÑc
		local leader = Player:IsLeader();
		if( leader == 1 ) then
			local iTeamCount = DataPool:GetTeamMemberCount();

			if((-1 == g_iSel) or (0 == g_iSel))then

				AxTrace( 0,0, "Nhâm m®nh ðµi trß·ng"..tostring(g_iSel));
				-- nªu · m£t biên thßþng không có lña ch÷n mµt cái ðµi viên li«n phän h°i
				-- ho£c là lña ch÷n chính là chính mình (ðµi trß·ng), cûng phän h°i.

				return;
			end


			if( iTeamCount <= g_iSel) then

				AxTrace( 0,0, "Nhâm m®nh ðµi trß·ng"..tostring(g_iSel).."  "..tostring(iTeamCount));
				return;
			end;

			AxTrace( 0,0, "Nhâm m®nh ðµi trß·ng"..tostring(g_iSel));
			-- tång lên ðµi trß·ng.
			-- Player:AppointLeader();
			Player:AppointLeader(g_iRealSelTeamMemberIndex);
			Team_Close();

		else
			Player:LeaveTeam();
			Team_Close();
		end

	elseif(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		DataPool:ClearAllApply();
		-- thiªt trí tiªp theo ðµi trß·ng Tá Khai m£t biên là xem xét ðµi ngû tin tÑc
		--DataPool:SetTeamFrameOpenFlag(3);
		g_iTeamInfoType = 0;
		Team_Close();


	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.

		-- v« phía sau tr· mình trang
		TeamFrame_PageDown();
	end



end

------------------------------------------------------------------------------------------------------------------
-- cái nút 5 ði¬m ðánh sñ ki®n
--
function Team_Button_Frame5_Click()


	if( 0 == g_iTeamInfoType or 3 == g_iTeamInfoType or 4 == g_iTeamInfoType ) then
		--if DataPool:Lua_IsInTServer() == 1 then
		--	PushDebugMessage("#{HSLJ_190919_268}")
		--	return
		--end 

		-- Tá Khai t± ðµi ngôi cao
		--OpenWindow("TeamPTWindow");
		--this:Hide();
		
		return

	elseif(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		if((-1 == g_iSel))then

			-- nªu · m£t biên thßþng không có lña ch÷n mµt cái ðµi viên li«n phän h°i
			-- ho£c là lña ch÷n chính là chính mình (ðµi trß·ng), cûng phän h°i.
			return;
		end

		-- ð°ng ý xin ngß¶i gia nh§p ðµi ngû
		TeamFrame_AgreeJoinTeam_Apply();


	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.

		-- ð°ng ý gia nh§p ðµi ngû
		TeamFrame_AgreeJoinTeam_Invite();
		Team_Close();

	elseif(3 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.


	end


end

------------------------------------------------------------------------------------------------------------------
-- cái nút 6 ði¬m ðánh sñ ki®n
--
function Team_Button_Frame6_Click()

	if( 0 == g_iTeamInfoType) then
	elseif(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		-- cñ tuy®t xin ngß¶i gia nh§p ðµi ngû.
		TeamFrame_RejectJoinTeam_Apply();
		--DataPool:SetTeamFrameOpenFlag(3);
		if(g_iMemberCount_Apply <= 0) then

			g_iTeamInfoType = 0;
			Team_Close();
		end;

	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.

		-- cñ tuy®t gia nh§p ðµi ngû.
		TeamFrame_RejectJoinTeam_Invite();
		--DataPool:SetTeamFrameOpenFlag(0);
		if(g_iTeamCount_Invite <= 0) then

			g_iTeamInfoType = 4;
			Team_Close();
		end

	elseif(3 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.

	elseif(4 == g_iTeamInfoType) then
		-- phi t± ðµi ngß¶i ch½i Tá Khai m£t biên
		Player:CreateTeamSelf();
		Team_Close();
	end

end


------------------------------------------------------------------------------------------------------------------
-- cái nút 7 ði¬m ðánh sñ ki®n
--
function Team_Button_Frame7_Click()

	if( 0 == g_iTeamInfoType) then
		-- 0:  Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông
		SendAddFriendMsg();

	elseif(1 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai xin gia nh§p ðµi ngû li®t bi¬u

		DataPool:InviteApplyAddPingbi(1,g_iRealSelApplyIndex,1)--????1??????

	elseif(2 == g_iTeamInfoType) then
		-- Tá Khai m¶i ð¯i thoÕi khuông.

		DataPool:InviteApplyAddPingbi(2,g_iCurShowTeam_Invite,g_iRealSelInvitorIndexPingbi)

	elseif(3 == g_iTeamInfoType) then
		-- ðµi trß·ng Tá Khai ðµi hæu tin tÑc ð¯i thoÕi khuông.

	elseif(4 == g_iTeamInfoType) then
		-- phi t± ðµi ngß¶i ch½i Tá Khai m£t biên
	end
end


------------------------------------------------------------------------------------------------------------------
-- Tá Khai ðµi ngû tin tÑc
--
function TeamFrame_OpenTeamInfo()

		-- thanh Không uim£t biên
		ClearUIModel();

		-- che d¤u tØ vong d¤u hi®u
		HideDeadFlag();

		-- che d¤u ðiªu tuyªn d¤u hi®u
		HideDeadLinkFlag();

		-- che d¤u ðµi trß·ng d¤u hi®u
		ShwoLeaderFlat(0);


		g_iSel = -1;

		-- thiªt trí ð¯i thoÕi khuông thao tác loÕi hình
		g_iTeamInfoType = 0;
		g_iTeamInfoType  = 0;

		-- bi¬u hi®n chính xác bi¬u hi®n m£t biên
		Team_Button_Frame0:Hide();
		Team_Button_Frame1:Hide();
		Team_Button_Frame2:Hide();
		Team_Button_Frame3:Hide();
		Team_Button_Frame4:Hide();
		Team_Button_Frame5:Hide();
		Team_Button_Frame6:Hide();
		Team_Button_Frame7:Hide();

		-- thiªt trí cái nút vån tñ
		Team_Button_Frame4:Show();
		Team_Button_Frame7:Show();
		Team_Button_Frame6:Show();
		Team_Button_Frame4:Enable();
		Team_Button_Frame7:Enable();
		Team_Button_Frame6:Enable();
		Team_Button_Frame4:SetText("R¶i");
		Team_Button_Frame7:SetText("Thêm bÕn");
		Team_Button_Frame6:SetText("Häo Hæu");
		Team_Button_Frame7:SetToolTip("");--???????tooltips
		Team_Name:SetText("#gFF0FA0Nhóm");

		--if (TeamFrame_CanOpenTeamBoard() == 1) then
		--	Team_Button_Frame5:Show();
		--	Team_Button_Frame5:Enable();
		--	Team_Button_Frame5:SetText("#{ZDPT_XML_1}");
		--else
		--	Team_Button_Frame5:Show();
		--	Team_Button_Frame5:Disable();
		--	Team_Button_Frame5:SetText("#{ZDPT_XML_1}");
		--end

		Team_Update_ExpMode( 0 );
		-- trß¾c m£t ðµi ngû trung ðµi viên cái s±.
		g_iTeamMemberCount_Team = DataPool:GetTeamMemberCount();

		-- nªu ðµi ngû cái s± là linh, không hi®n th¸ m£t biên.
		if(g_iTeamMemberCount_Team <= 0) then
			this:Hide();
			--Team_Close();

		end;

		-- thiªt trí trß¾c m£t lña ch÷n,
		g_iCurSel_Team = 0;

		-- thanh Không m£t biên
		for i = 0, 5 do
			g_Team_PlayerInfo_Name[i]:SetText("");
			g_Team_PlayerInfo_School[i]:SetText("");
			g_Team_PlayerInfo_Level[i]:SetText("");
            g_Team_PlayerInfo_Server[i]:SetText("");

		end;

		-- näy sinh cái m¾i t×ng ðµi viên.

		-- bi¬u hi®n ðµi trß·ng d¤u hi®u
		if(g_iTeamMemberCount_Team > 0) then
			ShwoLeaderFlat(1);
		end;

		for i = 0, g_iTeamMemberCount_Team - 1 do

			TeamFrame_RefreshTeamMember_Team(i);

		end;
		Team_Show();
end


------------------------------------------------------------------------------------------------------------------
--
-- phi t± ðµi ngß¶i ch½i Tá Khai m£t biên
--
function TeamFrame_OpenCreateTeamSelf()

		-- thanh Không uim£t biên
		ClearUIModel();

		-- che d¤u tØ vong d¤u hi®u
		HideDeadFlag();

		-- che d¤u ðiªu tuyªn d¤u hi®u
		HideDeadLinkFlag();

		-- che d¤u ðµi trß·ng d¤u hi®u
		ShwoLeaderFlat(0);

		-- bi¬u hi®n chính xác bi¬u hi®n m£t biên
		Team_Button_Frame0:Hide();
		Team_Button_Frame1:Hide();
		Team_Button_Frame2:Hide();
		Team_Button_Frame3:Hide();
		Team_Button_Frame4:Hide();
		Team_Button_Frame5:Hide()
		Team_Button_Frame6:Hide();
		Team_Button_Frame7:Hide();

		-- thiªt trí cái nút vån tñ
		Team_Button_Frame6:Show();
		Team_Button_Frame6:Enable();
		Team_Button_Frame6:SetText("TÕo nhóm");
		Team_Name:SetText("#gFF0FA0TÕo nhóm");

		--if (TeamFrame_CanOpenTeamBoard() == 1) then
		--	Team_Button_Frame5:Show()
		--	Team_Button_Frame5:Enable();
		--	Team_Button_Frame5:SetText("#{ZDPT_XML_1}");
		--else
		--	Team_Button_Frame5:Show();
		--	Team_Button_Frame5:Disable();
		--	Team_Button_Frame5:SetText("#{ZDPT_XML_1}");
		--end
		-- thanh Không m£t biên
		for i = 0, 5 do
			g_Team_PlayerInfo_Name[i]:SetText("");
			g_Team_PlayerInfo_School[i]:SetText("");
			g_Team_PlayerInfo_Level[i]:SetText("");
            g_Team_PlayerInfo_Server[i]:SetText("");

		end;

		SelectPos(0);
		Team_Show();
end


------------------------------------------------------------------------------------------------------------------
-- Tá Khai xin li®t bi¬u
--
function TeamFrame_OpenApplyList()


	ShwoLeaderFlat(0);
	-- thanh Không uim£t biên
	ClearUIModel();
	-- thanh Không m£t biên
	for i = 0, 5 do
		g_Team_PlayerInfo_Name[i]:SetText("");
		g_Team_PlayerInfo_School[i]:SetText("");
		g_Team_PlayerInfo_Level[i]:SetText("");
		g_Team_PlayerInfo_Server[i]:SetText("");

	end;

	-- thiªt trí ð¯i thoÕi khuông thao tác loÕi hình
	g_iTeamInfoType  = 1;
	g_iTeamInfoType = 1;


	-- bi¬u hi®n chính xác bi¬u hi®n m£t biên
	Team_Button_Frame0:Hide();
	Team_Button_Frame1:Hide();
	Team_Button_Frame2:Hide();
	Team_Button_Frame3:Hide();
	Team_Button_Frame4:Hide();
	Team_Button_Frame5:Hide();
	Team_Button_Frame6:Hide();
	Team_Button_Frame7:Hide();

	Team_Button_Frame1:Show();
	Team_Button_Frame2:Show();
	Team_Button_Frame3:Show();
	Team_Button_Frame4:Show();
	Team_Button_Frame5:Show();
	Team_Button_Frame6:Show();
	Team_Button_Frame7:Show();

	Team_Button_Frame2:Enable();
	Team_Button_Frame2:Disable();
	Team_Button_Frame3:Disable();
	Team_Button_Frame4:Disable();
	Team_Button_Frame5:Disable();
	Team_Button_Frame6:Disable();
	Team_Button_Frame7:Disable();

	Team_Button_Frame1:SetText("Nhóm");
	Team_Button_Frame2:SetText("Trß¾c");
	Team_Button_Frame3:SetText("Sau");
	Team_Button_Frame4:SetText("Xóa");
	Team_Button_Frame5:SetText("Ð°ng ý");
	Team_Button_Frame6:SetText("T× ch¯i");
	Team_Button_Frame7:SetText("†n ngß¶i");
	Team_Button_Frame7:SetToolTip("†n");
	Team_Name:SetText("#gFF0FA0Xin vào");


	-- nh§n ðßþc xin ngß¶i cái s±.
	g_iMemberCount_Apply = DataPool:GetApplyMemberCount();
	--AxTrace(0, 0, "^^ nh§n ðßþc xin cái s±". . Tostring(g_iMemberCount_Apply))

	if(0 == g_iMemberCount_Apply) then
		this:Hide();
		return;
	end

	-- thiªt trí trß¾c m£t bi¬u hi®n trang m£t.
	g_iCurShowPage_Apply = 0;

	-- thiªt trí trß¾c m£t lña ch÷n chính là nhân v§t.
	g_iCurSel_Apply = 0;

	-- näy sinh cái m¾i trß¾c m£t trang m£t.
	TeamFrame_RefreshCurShowApplyPage_Apply(g_iCurShowPage_Apply);

	-- theo ð® 0 trang b¡t ð¥u.
	local iPageCount = 0;
	iPageCount = (g_iMemberCount_Apply - 1) / g_iCurPageShowCount;
	iPageCount = math.floor(iPageCount);


	-- c¤m v« phía sau tr· mình trang
	if(g_iCurShowPage_Apply < iPageCount) then
		Team_Button_Frame3:Enable();
	end

	Team_Button_Frame4:Enable();
	Team_Button_Frame5:Enable();
	Team_Button_Frame6:Enable();
	Team_Button_Frame7:Enable();

	Team_Show();


end


------------------------------------------------------------------------------------------------------------------
-- Tá Khai m¶i tin tÑc
--
function TeamFrame_OpenInvite()

	--thanh Không uim£t biên
	ClearUIModel();

	g_iSel = -1;

	-- thiªt trí ð¯i thoÕi khuông thao tác loÕi hình
	g_iTeamInfoType = 2;
	g_iTeamInfoType  = 2;

	-- bi¬u hi®n chính xác bi¬u hi®n m£t biên
	Team_Button_Frame0:Hide();
	Team_Button_Frame1:Hide();
	Team_Button_Frame2:Hide();
	Team_Button_Frame3:Hide();
	Team_Button_Frame4:Hide();
	Team_Button_Frame5:Hide();
	Team_Button_Frame6:Hide();
	Team_Button_Frame7:Hide();

	Team_Button_Frame3:Show();
	Team_Button_Frame4:Show();
	Team_Button_Frame5:Show();
	Team_Button_Frame6:Show();
	Team_Button_Frame7:Show();

	Team_Button_Frame3:Enable();
	Team_Button_Frame4:Enable();
	Team_Button_Frame5:Enable();
	Team_Button_Frame6:Enable();
	Team_Button_Frame7:Enable();

	Team_Button_Frame3:SetText("Trß¾c");
	Team_Button_Frame4:SetText("Sau");
	Team_Button_Frame5:SetText("Ð°ng ý");
	Team_Button_Frame6:SetText("T× ch¯i");
	-- Team_Button_Frame7:SetText("CØ báo");
	-- Team_Button_Frame7:SetToolTip("Ði¬m ðánh sau hµi s¨ m¶i ngß¶i tñ ðµng cØ báo cûng ðem gia nh§p che ch¡n li®t bi¬u, che ch¡n sau s¨ không th¬ thu ðßþc ðªn t× nên ngß¶i ch½i ðàm ðÕo tin tÑc cùng t± ðµi m¶i.");
	Team_Name:SetText("#gFF0FA0L¶i m¶i khung cØa s± nói chuy®n");

	-- nh§n ðßþc m¶i ðµi ngû cái s±.
	g_iTeamCount_Invite   = DataPool:GetInviteTeamCount();
	if( g_iTeamCount_Invite == 0 ) then
		this:Hide();
		return;
	end
	-- trß¾c m£t lña ch÷n chính là nhân v§t
	g_iCurShowTeam_Invite = 0;

	-- c¤m v« phía trß¾c tr· mình trang
	if(0 == g_iCurShowTeam_Invite) then
		Team_Button_Frame3:Disable();
	end

	-- c¤m v« phía sau tr· mình trang
	if(g_iCurShowTeam_Invite >= (g_iTeamCount_Invite - 1)) then
		Team_Button_Frame4:Disable();
	end

	-- bi¬u hi®n ðµi ngû tin tÑc
	TeamFrame_RefreshTeamInfo_Invite();

	if(0 == g_iTeamCount_Invite) then

		Team_Button_Frame5:Disable();
		Team_Button_Frame6:Disable();
	end;

	-- che d¤u ðµi trß·ng d¤u hi®u
	ShwoLeaderFlat(1);
	Team_Show();
end


------------------------------------------------------------------------------------------------------------------
-- Tá Khai ðµi trß·ng ðµi ngû tin tÑc
--
function TeamFrame_OpenLeaderTeamInfo()

	-- thanh Không uim£t biên
	ClearUIModel();

	-- che d¤u tØ vong d¤u hi®u
	HideDeadFlag();

	-- che d¤u ðiªu tuyªn d¤u hi®u
	HideDeadLinkFlag();

	-- che d¤u ðµi trß·ng d¤u hi®u
	ShwoLeaderFlat(0);

	g_iSel = -1;

	-- thiªt trí ð¯i thoÕi khuông thao tác loÕi hình
	g_iTeamInfoType = 0;

	Team_Follow_Button:Show();

	-- bi¬u hi®n chính xác bi¬u hi®n m£t biên
	Team_Button_Frame0:Show();
	Team_Button_Frame1:Show();
	Team_Button_Frame2:Show();
	Team_Button_Frame3:Show();
	Team_Button_Frame4:Show();
	Team_Button_Frame7:Show();
	Team_Button_Frame6:Show();
	Team_Button_Frame6:Hide();
	
	Team_Button_Frame5:Hide();

	--n½i này nh¤t ð¸nh phäi dùng GetApplyMemberCountmà không th¬ dùng g_iMemberCount_Applylàm phán ðoán. RØa sÕch li®t bi¬u lúc sau  ho£c là  nh§n ðßþc xin không trä l¶i sau ðó giäi tán ðµi ngû · thành l§p ðµi ngû  ho£c là  nh§n ðßþc xin không trä l¶i sau ðó nhâm m®nh nhæng ngß¶i khác Vi ðµi trß·ng sau ðó ðµi trß·ng lÕi nhâm m®nh H°i bän nhân g_iMemberCount_Applycûng không Vi 0.
	if(DataPool:GetApplyMemberCount() > 0) then --by hukai#46895
		Team_Button_Frame0:Enable();
	else
		Team_Button_Frame0:Disable();
	end
	Team_Button_Frame1:Enable();
	Team_Button_Frame2:Enable();
	if( g_iSel == -1 ) then
		Team_Button_Frame3:Disable();
	else
		Team_Button_Frame3:Enable();
	end
	Team_Button_Frame4:Enable();
	Team_Button_Frame7:Enable();
	Team_Button_Frame6:Enable();

	Team_Button_Frame0:SetText("Xin vào");
	Team_Button_Frame1:SetText("Giäi tán");
	Team_Button_Frame2:SetText("R¶i");
	Team_Button_Frame3:SetText("M¶i ra");
	Team_Button_Frame4:SetText("Chuy¬n");
	Team_Button_Frame6:SetText("#{DRCQ_100804_57}");
	Team_Button_Frame7:SetText("Thêm bÕn");
	Team_Button_Frame7:SetToolTip("");--Õâ¸ö½çÃæ²»ÏÔÊ¾tooltips
	Team_Name:SetText("#gFF0FA0Nhóm");

	--if(TeamFrame_CanOpenTeamBoard() == 1) then
	--	Team_Button_Frame5:Show();
	--	Team_Button_Frame5:Enable();
	--	Team_Button_Frame5:SetText("#{ZDPT_XML_1}");
	--else
	--	Team_Button_Frame5:Show();
	--	Team_Button_Frame5:Disable();
	--	Team_Button_Frame5:SetText("#{ZDPT_XML_1}");
	--end

	Team_Update_ExpMode( 1 );
	-- che d¤u thêm cho thöa ðáng hæu
	Team_Button_Frame6:Hide();
	-- trß¾c m£t ðµi ngû trung ðµi viên cái s±.
	g_iTeamMemberCount_Team = DataPool:GetTeamMemberCount();
	if( g_iTeamMemberCount_Team <= 0 ) then
		this:Hide();
		return;
	end;
	-- thiªt trí trß¾c m£t lña ch÷n,
	g_iCurSel_Team = 0;

	-- thanh Không m£t biên
	for i = 0, 5 do
		g_Team_PlayerInfo_Name[i]:SetText("");
		g_Team_PlayerInfo_School[i]:SetText("");
		g_Team_PlayerInfo_Level[i]:SetText("");
		g_Team_PlayerInfo_Server[i]:SetText("");

	end;

	-- bi¬u hi®n ðµi trß·ng d¤u hi®u
	if(g_iTeamMemberCount_Team > 0) then
		ShwoLeaderFlat(1);
	end;

	-- näy sinh cái m¾i t×ng ðµi viên.
	for i = 0, g_iTeamMemberCount_Team - 1 do

		TeamFrame_RefreshTeamMember_Team(i);

	end;

	-- lña ch÷n ngß¶i thÑ nh¤t
	SelectPos(0);
	Team_Show();
end



------------------------------------------------------------------------------------------------------------------
-- Tá Khai m¶i ðµi ngû tin tÑc
--
function TeamFrame_RefreshTeamInfo_Invite()

	for i = 0, 5 do
			g_Team_PlayerInfo_Name[i]:SetText("");
			g_Team_PlayerInfo_School[i]:SetText("");
			g_Team_PlayerInfo_Level[i]:SetText("");
            g_Team_PlayerInfo_Server[i]:SetText("");

	end

	-- nh§n ðßþc ðµi hæu cái s±
	if(-1 == g_iCurShowTeam_Invite) then

		return;
	end

	local iTeamMemberCount = DataPool:GetInviteTeamMemberCount(g_iCurShowTeam_Invite);

	for MemberIndex = 0, iTeamMemberCount - 1 do
		-- bi¬u hi®n mµt cái ðµi viên
		--ShwoLeaderFlat(1);
		TeamFrame_RefreshTeamMember_Invite(MemberIndex);
	end


end

--------------------------------------------------------------------------------------------------------------------
--
-- bi¬u hi®n phøc vø khí danh
--
function TeamFrame_ShowServerName(MemIndex, ZoneWorldID )

    local selfZoneWorldID = DataPool:GetSelfZoneWorldID()
    local strName = ""
    --- chï có chính mình ZoneWorldIDcùng truy«n vào tham s¯ không ð°ng nh¤t trí th¶i ði¬m, m¾i c¥n bi¬u hi®n phøc vø khí danh
    if selfZoneWorldID ~= nil and selfZoneWorldID ~= -1 and ZoneWorldID ~=0 and ZoneWorldID ~= -1 and selfZoneWorldID ~= ZoneWorldID then
        --- nh§n ðßþc phøc vø khí tên
        strName = "#{KVKGZ_110620_06} "..DataPool:GetServerName( ZoneWorldID )
    end

	-- PushDebugMessage(MemIndex.." ".. ZoneWorldID.." "..strName)
	--- thiªt trí bi¬u hi®n phøc vø khí danh.
    g_Team_PlayerInfo_Server[MemIndex]:SetText( strName )

end

-------------------------------------------------------------------------------------------------------------------
-- näy sinh cái m¾i m² mµt cái ðµi viên tin tÑc, Tá Khai m£t biên.
--
function TeamFrame_RefreshTeamMember_Invite(index)

		local szNick;		-- ??
		local iFamily;	-- ??
		local iLevel;	  -- ??
		local iCapID;		-- ??
		local iHead;		-- ?
		local iArmourID;-- ??
		local iCuffID;  -- ??
		local iFootID;	-- ?
		local iWeaponID;-- ??
        local sZoneWorldID          --- ???ID

		-- nh§n ðßþc ðµi viên k¬ lÕi tin tÑc
		szNick
		,iFamily
		,iLevel
		,iCapID
		,iHead
		,iArmourID
		,iCuffID
		,iFootID
		,iWeaponID
        ,_                  --- ???????????????
        ,sZoneWorldID
		= DataPool:GetInviteTeamMemberInfo( g_iCurShowTeam_Invite, index );


		g_Team_PlayerInfo_Name[index]:SetText(tostring(szNick));
		g_Team_PlayerInfo_School[index]:SetText(tostring(iFamily));
		g_Team_PlayerInfo_Level[index]:SetText(tostring(iLevel));

		local strModelName = DataPool:GetInviteTeamMemberUIModelName( g_iCurShowTeam_Invite, index);

		-- bi¬u hi®n môn phái tin tÑc
		ShowFamily(index, iFamily);

        --- bi¬u hi®n phøc vø khí danh
        TeamFrame_ShowServerName( index, sZoneWorldID )
		-- bi¬u hi®n mô hình
		--AxTrace(0, 0, "== m¶i ðµi ngû ðµi viên tên". . Tostring(strModelName). . "V¸ trí". . Tostring(index));
		g_TeamFrame_FakeObject[index]:SetFakeObject("");
		g_TeamFrame_FakeObject[index]:SetFakeObject(strModelName);

end



-------------------------------------------------------------------------------------------------------------------
-- Tá Khai ðµi ngû m¶i m£t biên v« phía trß¾c tr· mình trang
--
function TeamFrame_PageUp()

	-- v« phía trß¾c tr· mình mµt t¶
	g_iCurShowTeam_Invite = g_iCurShowTeam_Invite - 1;
	if(g_iCurShowTeam_Invite < 0) then
		g_iCurShowTeam_Invite = 0;
	end

	--AxTrace(0, 0, " nh§n ðßþc m¶i ðµi ngû ðánh s¯". . Tostring(g_iCurShowTeam_Invite));

	-- c¤m v« phía trß¾c tr· mình trang
	if(0 == g_iCurShowTeam_Invite) then
		Team_Button_Frame3:Disable();
	end

	-- c¤m v« phía sau tr· mình trang
	if(g_iCurShowTeam_Invite < (g_iTeamCount_Invite - 1)) then
		Team_Button_Frame4:Enable();
	end


	-- thiªt trí trß¾c m£t lña ch÷n ðµi ngû.
	g_iRealSelInvitorIndex = g_iCurShowTeam_Invite;

	ClearUIModel();
	-- näy sinh cái m¾i trß¾c m£t m£t biên
	TeamFrame_RefreshTeamInfo_Invite();

end



-------------------------------------------------------------------------------------------------------------------
-- Tá Khai ðµi ngû m¶i m£t biên v« phía sau tr· mình trang
--
function TeamFrame_PageDown()

	-- v« phía sau tr· mình mµt t¶
	g_iCurShowTeam_Invite = g_iCurShowTeam_Invite + 1;
	if(g_iCurShowTeam_Invite >=  (g_iTeamCount_Invite - 1)) then
		g_iCurShowTeam_Invite = g_iCurShowTeam_Invite;
	end

	-- c¤m v« phía sau tr· mình trang
	if(g_iCurShowTeam_Invite >= (g_iTeamCount_Invite - 1)) then
		Team_Button_Frame4:Disable();
	end

	-- cho phép ti«n tr· mình
	if(g_iCurShowTeam_Invite > 0) then
		Team_Button_Frame3:Enable();
	end

	-- thiªt trí trß¾c m£t lña ch÷n ðµi ngû hß¾ng dçn tra cÑu.
	g_iRealSelInvitorIndex = g_iCurShowTeam_Invite;
	ClearUIModel();
	-- näy sinh cái m¾i trß¾c m£t m£t biên
	TeamFrame_RefreshTeamInfo_Invite();

end



-------------------------------------------------------------------------------------------------------------------
-- ðµi ngû m¶i cñ tuy®t gia nh§p ðµi ngû
--
function TeamFrame_RejectJoinTeam_Invite()

		--AxTrace(0, 0, " m¶i ðµi ngû cái s± 1". . Tostring(g_iTeamCount_Invite));
		-- không có m¶i ðµi ngû phän h°i
		if(0 == g_iTeamCount_Invite) then

			return;
		end;

		-- gæi ði cñ tuy®t gia nh§p ðµi ngû tin tÑc.
		-- Player:RejectJoinTeam();
		--AxTrace(0, 0, " m¶i ðµi ngû lña ch÷n 1". . Tostring(g_iRealSelInvitorIndex));
		Player:RejectJoinTeam(g_iRealSelInvitorIndex);

		g_iTeamCount_Invite = g_iTeamCount_Invite - 1;
		--AxTrace(0, 0, " m¶i ðµi ngû cái s± 2". . Tostring(g_iTeamCount_Invite));
		if(g_iTeamCount_Invite <= 0) then

			-- ðóng cØa m£t biên
			Team_Close();
			return;
		end

		--
		if(g_iCurShowTeam_Invite >= (g_iTeamCount_Invite - 1)) then

			g_iCurShowTeam_Invite = g_iTeamCount_Invite - 1;
		end

		-- thiªt trí trß¾c m£t lña ch÷n ðµi ngû.
		g_iRealSelInvitorIndex = g_iCurShowTeam_Invite;
		-- c¤m v« phía trß¾c tr· mình trang
		if(0 == g_iCurShowTeam_Invite) then

			Team_Button_Frame3:Disable();

		else

			Team_Button_Frame3:Enable();

		end


		-- c¤m v« phía sau tr· mình trang
		if(g_iCurShowTeam_Invite >= (g_iTeamCount_Invite - 1)) then

			Team_Button_Frame4:Disable();

		else

			Team_Button_Frame4:Enable();

		end

		-- bi¬u hi®n ðµi ngû tin tÑc
		TeamFrame_RefreshTeamInfo_Invite();


end


-------------------------------------------------------------------------------------------------------------------
-- ðµi ngû m¶i m£t biên ð°ng ý gia nh§p ðµi ngû
--
function TeamFrame_AgreeJoinTeam_Invite()


		-- không có m¶i ðµi ngû phän h°i
		--AxTrace(0, 0, " m¶i ðµi ngû cái s± ??ð°ng ý". . Tostring(g_iTeamCount_Invite));
		if(0 == g_iTeamCount_Invite) then

			return;
		end;

		-- ð°ng ý gia nh§p ðµi ngû
		-- Player:AgreeJoinTeam();
		--AxTrace(0, 0, " m¶i ðµi ngû lña ch÷n ??ð°ng ý ". . Tostring(g_iRealSelInvitorIndex));
		Player:AgreeJoinTeam(g_iRealSelInvitorIndex);

		-- ðóng cØa m£t biên, tiªp theo Tá Khai là tñ kiªn ðµi ngû.
		g_iTeamInfoType = 4;

		-- che d¤u m£t biên
		Team_Close();
end



--------------------------------------------------------------------------------------------------------------------
-- ðóng cØa cØa s± sñ ki®n
--
function TeamFrame_CloseWindow()

	if( g_iTeamInfoType == 1 ) then
		TeamFrame_RejectJoinTeam_Apply();
	elseif(g_iTeamInfoType == 2) then
		TeamFrame_RejectJoinTeam_Invite();
	end

	Team_Close();


end



--------------------------------------------------------------------------------------------------------------------
-- näy sinh cái m¾i ðµi viên tin tÑc, Tá Khai bình thß¶ng m£t biên tin tÑc
--
function TeamFrame_RefreshTeamMember_Team(index)

	local szNick;		-- ??
	local iFamily;	-- ??
	local iLevel;	  -- ??
	--local iCapID;		-- mû
	--local iHead;		-- ð¥u
	--local iArmourID; -- thân mình
	--local iCuffID;  -- Hµ Uy­n
	--local iFootID;	-- chân
	--local iWeaponID; -- vû khí
	local bDeadlink;
	local bDead;
	local bSex;
    local sZoneWorldID  --- ????


	-- nh§n ðßþc ðµi viên k¬ lÕi tin tÑc
	szNick
	,iFamily
	,iLevel
	--,iCapID
	--,iHead
	--,iArmourID
	--,iCuffID
	--,iFootID
	--,iWeaponID
	,bDead
	,bDeadlink
	,bSex
    ,sZoneWorldID
	= DataPool:GetTeamMemInfoByIndex( index );

	g_Team_PlayerInfo_Name[index]:SetText(tostring(szNick));
	g_Team_PlayerInfo_School[index]:SetText(tostring(iFamily));
	g_Team_PlayerInfo_Level[index]:SetText(tostring(iLevel));

	--AxTrace(0, 0, " tØ vong ðiªu tuyªn tin tÑc". . Tostring(bDead). . Tostring(bDead). . "Hß¾ng dçn tra cÑu". . Tostring(index));
	if(bDead > 0) then
		g_Team_PlayerInfo_Dead[index]:Show();
	end;

	if(bDeadlink > 0) then
		-- ðiªu tuyªn d¤u hi®u
		g_Team_PlayerInfo_Deadlink[index]:Show();
	end;

	-- bi¬u hi®n môn phái tin tÑc
	ShowFamily(index, iFamily);

    --- bi¬u hi®n phøc vø khí danh
    TeamFrame_ShowServerName( index, sZoneWorldID )


	-- nh§n ðßþc uimô hình tin tÑc
	local strModelName = DataPool:GetTeamMemUIModelName(index);

	--AxTrace( 0,0, tostring(strModelName));
	-- bi¬u hi®n mô hình
	g_TeamFrame_FakeObject[index]:SetFakeObject(strModelName);
	--AxTrace(0, 0, " näy sinh cái m¾i". . Tostring(strModelName));


	local bIsInScene = DataPool:IsTeamMemberInScene(index);
	if(0 == bIsInScene) then

		--AxTrace(0, 0, " bi¬u hi®n mông tØ  --". . Tostring(index));
		g_Team_Ui_Model_Disable[index]:Show();
	else

		--AxTrace(0, 0, " che d¤u mông tØ  =". . Tostring(index));
		g_Team_Ui_Model_Disable[index]:Hide();
	end;

end



--------------------------------------------------------------------------------------------------------------------
-- näy sinh cái m¾i trß¾c m£t trang m£t tin tÑc, Tá Khai xin m£t biên
--
function TeamFrame_RefreshCurShowApplyPage_Apply(index)

	ClearUIModel();

	ShwoLeaderFlat(0);
	-- thanh Không cû m£t biên.
	for iUI = 0, 5 do
			g_Team_PlayerInfo_Name[iUI]:SetText("");
			g_Team_PlayerInfo_School[iUI]:SetText("");
			g_Team_PlayerInfo_Level[iUI]:SetText("");
            g_Team_PlayerInfo_Server[iUI]:SetText("");

	end

	if(g_iMemberCount_Apply <= 0) then

		-- gia nh§p xin ngß¶i cái s± nhö tß½ng ðß½ng 0,  không näy sinh cái m¾i gi¾i khoe khoang
		return;

	end


	-- ðµi viên tin tÑc.
	local szNick;		-- ??
	local iFamily;	-- ??
	local iLevel;	  -- ??
	local iCapID;		-- ??
	local iHead;		-- ?
	local iArmourID;-- ??
	local iCuffID;  -- ??
	local iFootID;	-- ?
	local iWeaponID;-- ??
    local sZoneWorldID      --- ???ID


	local iCurShowStart = index * g_iCurPageShowCount;
	local iCurShowEnd   = iCurShowStart + g_iCurPageShowCount;
	local iUIIndex = 0;

	if(iCurShowEnd > g_iMemberCount_Apply) then

		iCurShowEnd = g_iMemberCount_Apply;
	end;

	for i = iCurShowStart, iCurShowEnd - 1 do

		-- näy sinh cái m¾i trß¾c m£t m£t biên m²i mµt cái xin ngß¶i tin tÑc.

		-- nh§n ðßþc ðµi viên k¬ lÕi tin tÑc
		szNick
		,iFamily
		,iLevel
		,iCapID
		,iHead
		,iArmourID
		,iCuffID
		,iFootID
		,iWeaponID
        ,_
        ,sZoneWorldID
		= DataPool:GetApplyMemberInfo(i);

		g_Team_PlayerInfo_Name[iUIIndex]:SetText(tostring(szNick));
		g_Team_PlayerInfo_School[iUIIndex]:SetText(tostring(iFamily));
		g_Team_PlayerInfo_Level[iUIIndex]:SetText(tostring(iLevel));

		-- bi¬u hi®n môn phái tin tÑc
		ShowFamily(iUIIndex, iFamily);

        --- bi¬u hi®n phøc vø khí tin tÑc
        TeamFrame_ShowServerName( iUIIndex, sZoneWorldID )

		-- nh§n ðßþc uimô hình tin tÑc
		local strModelName = DataPool:GetApplyMemberUIModelName(i);

		-- bi¬u hi®n mô hình
		g_TeamFrame_FakeObject[iUIIndex]:SetFakeObject(strModelName);

		iUIIndex = iUIIndex + 1;

	end

	SelectPos(0);

end



--------------------------------------------------------------------------------------------------------------------
-- Tá Khai xin m£t biên, lña ch÷n mµt cái xin ngß¶i
--
function TeamFrame_SetCurSelectedApply_Apply(index)

	if(0 == g_iMemberCount_Apply) then

		--nªu không có xin ngß¶i, phän h°i.
		return;
	end

	-- chuy¬n hoán trß¾c m£t thñc tª lña ch÷n xin ngß¶i.
	local iCurSelApply = g_iCurShowPage_Apply * g_iCurPageShowCount + index;

	-- hß¾ng dçn tra cÑu vßþt qua ðµi viên cái s± phän h°i.
	--if(iCurSelApply >= g_iMemberCount_Apply) then

	--	return;
	--end;

	-- thiªt trí lña ch÷n xin ngß¶i
	-- thñc tª hß¾ng dçn tra cÑu, không phäi m£t biên hß¾ng dçn tra cÑu
	g_iRealSelApplyIndex = iCurSelApply;
	--DataPool:SetCurSelApply(iCurSelApply);
	g_iCurSelApply_Apply = iCurSelApply;

end


--------------------------------------------------------------------------------------------------------------------
-- Tá Khai xin m£t biên, ð°ng ý gia nh§p ðµi ngû
--
function TeamFrame_AgreeJoinTeam_Apply(index)

	if(g_iCurSelApply_Apply >= g_iMemberCount_Apply) then

		return;
	end
	-- ð°ng ý gia nh§p ðµi ngû
	--Player:SendAgreeJoinTeam_Apply();
	Player:SendAgreeJoinTeam_Apply(g_iRealSelApplyIndex);

	g_iMemberCount_Apply = g_iMemberCount_Apply - 1;

	if(g_iMemberCount_Apply <= 0) then

		Team_Close();
		-- l¥n sau Tá Khai m£t biên là ðµi trß·ng nhìn ðªn ðµi ngû tin tÑc
		--DataPool:SetTeamFrameOpenFlag(3);
		g_iTeamInfoType = 0;
	end

	local iPageCount = 0;
	iPageCount = (g_iMemberCount_Apply - 1) / g_iCurPageShowCount;
	iPageCount = math.floor(iPageCount);

	if(g_iCurShowPage_Apply >= iPageCount) then

		-- thiªt trí Tân bi¬u hi®n trang
		g_iCurShowPage_Apply = iPageCount;

	end;

	-- xóa bö mµt cái xin ngß¶i
	DataPool:EraseApply(g_iCurSelApply_Apply);
	-- näy sinh cái m¾i Tân xin m£t biên
	TeamFrame_RefreshCurShowApplyPage_Apply(g_iCurShowPage_Apply);

end


--------------------------------------------------------------------------------------------------------------------
-- Tá Khai xin m£t biên, cñ tuy®t gia nh§p ðµi ngû
--
function TeamFrame_RejectJoinTeam_Apply(index)

	if(g_iCurSelApply_Apply >= g_iMemberCount_Apply) then

		return;
	end
	-- gæi ði cñ tuy®t gia nh§p ðµi ngû tin tÑc.
	--Player:SendRejectJoinTeam_Apply();
	Player:SendRejectJoinTeam_Apply(g_iRealSelApplyIndex);

	g_iMemberCount_Apply = g_iMemberCount_Apply - 1;

	if(g_iMemberCount_Apply <= 0) then

		Team_Close();
		-- l¥n sau Tá Khai m£t biên là ðµi trß·ng nhìn ðªn ðµi ngû tin tÑc
		--DataPool:SetTeamFrameOpenFlag(3);
		g_iTeamInfoType = 0;
	end

	local iPageCount = 0;
	iPageCount = (g_iMemberCount_Apply - 1) / g_iCurPageShowCount;
	iPageCount = math.floor(iPageCount);

	if(g_iCurShowPage_Apply >= iPageCount) then

		-- thiªt trí Tân bi¬u hi®n trang
		g_iCurShowPage_Apply = iPageCount;

	end;

	-- xóa bö mµt cái xin ngß¶i
	DataPool:EraseApply(g_iCurSelApply_Apply);
	-- näy sinh cái m¾i Tân xin m£t biên
	TeamFrame_RefreshCurShowApplyPage_Apply(g_iCurShowPage_Apply);
	Team_Show();
end



-------------------------------------------------------------------------------------------------------------------
-- Tá Khai ðµi ngû m¶i m£t biên v« phía trß¾c tr· mình trang
--
function TeamFrame_PageUp_Apply()

	-- theo ð® 0 trang b¡t ð¥u.
	local iPageCount = 0;
	iPageCount = (g_iMemberCount_Apply - 1) / g_iCurPageShowCount;
	iPageCount = math.floor(iPageCount);


	-- v« phía trß¾c tr· mình mµt t¶
	g_iCurShowPage_Apply = g_iCurShowPage_Apply - 1;
	if(g_iCurShowPage_Apply < 0) then
		g_iCurShowPage_Apply = 0;
	end

	-- c¤m v« phía trß¾c tr· mình trang
	--if(0 == g_iCurShowTeam_Invite) then
	if(0 == g_iCurShowPage_Apply) then
		Team_Button_Frame2:Disable();
	end

	-- c¤m v« phía sau tr· mình trang
	if(g_iCurShowPage_Apply < iPageCount) then
		Team_Button_Frame3:Enable();
	end


	ClearUIModel();
	-- näy sinh cái m¾i trß¾c m£t m£t biên
	TeamFrame_RefreshCurShowApplyPage_Apply(g_iCurShowPage_Apply);


end



-------------------------------------------------------------------------------------------------------------------
-- Tá Khai ðµi ngû m¶i m£t biên v« phía sau tr· mình trang
--
function TeamFrame_PageDown_Apply()

	-- theo ð® 0 trang b¡t ð¥u.
	local iPageCount = 0;
	iPageCount = (g_iMemberCount_Apply - 1) / g_iCurPageShowCount;
	iPageCount = math.floor(iPageCount);


	-- v« phía sau tr· mình mµt t¶
	g_iCurShowPage_Apply = g_iCurShowPage_Apply + 1;
	if(g_iCurShowPage_Apply >=  iPageCount ) then

		g_iCurShowPage_Apply = iPageCount;
	end

	-- c¤m v« phía sau tr· mình trang
	if(g_iCurShowPage_Apply >= iPageCount) then
		Team_Button_Frame3:Disable();
	end

	-- cho phép ti«n tr· mình
	if(g_iCurShowPage_Apply > 0) then
		Team_Button_Frame2:Enable();
	end

	ClearUIModel();
	-- näy sinh cái m¾i trß¾c m£t m£t biên
	TeamFrame_RefreshCurShowApplyPage_Apply(g_iCurShowPage_Apply);

end


--------------------------------------------------------------------------------------------------------------------
--
-- thanh Không uim£t biên
--
function ClearUIModel()

	g_TeamFrame_FakeObject[0]:SetFakeObject("");
	g_TeamFrame_FakeObject[1]:SetFakeObject("");
	g_TeamFrame_FakeObject[2]:SetFakeObject("");
	g_TeamFrame_FakeObject[3]:SetFakeObject("");
	g_TeamFrame_FakeObject[4]:SetFakeObject("");
	g_TeamFrame_FakeObject[5]:SetFakeObject("");

	HideUIModelDisable();
end;


--------------------------------------------------------------------------------------------------------------------
--
-- bi¬u hi®n môn phái
--
function ShowFamily(MemIndex, Family)

	local strName = "Tñ do";

	-- nh§n ðßþc môn phái tên.
	if(0 == Family) then
		strName = "Thiªu Lâm";

	elseif(1 == Family) then
		strName = "Minh Giáo";

	elseif(2 == Family) then
		strName = "Cái Bang";

	elseif(3 == Family) then
		strName = "Võ Ðang";

	elseif(4 == Family) then
		strName = "Nga Mi";

	elseif(5 == Family) then
		strName = "Tinh Túc";

	elseif(6 == Family) then
		strName = "Thiên Long";

	elseif(7 == Family) then
		strName = "Thiên S½n";

	elseif(8 == Family) then
		strName = "Tiêu Dao";

	elseif(9 == Family) then
		strName = "Tñ do";

	elseif(10== Family) then
		strName = "Mµ Dung";

	elseif(11== Family) then
		strName = "Ðß¶ng Môn";
		
	elseif(12== Family) then
		strName = "QuÖ C¯c";
	elseif(13== Family) then
		strName = "#{THDXG_190705_03}";--???
	elseif(14== Family) then
		strName = "#{XMPHM_210604_01}";
	elseif(15== Family) then--menpai15 mptodo
		strName = "#{GMGameInterface_Script_DataPool_Info_ERenGu}";
	end

	-- thiªt trí bi¬u hi®n môn phái.
	g_Team_PlayerInfo_School[MemIndex]:SetText(strName);

end;

function HideDeadFlag()

	-- tØ vong d¤u hi®u
	g_Team_PlayerInfo_Dead[0]:Hide();
	g_Team_PlayerInfo_Dead[1]:Hide();
	g_Team_PlayerInfo_Dead[2]:Hide();
	g_Team_PlayerInfo_Dead[3]:Hide();
	g_Team_PlayerInfo_Dead[4]:Hide();
	g_Team_PlayerInfo_Dead[5]:Hide();

end;

function HideDeadLinkFlag()

	-- ðiªu tuyªn d¤u hi®u
	g_Team_PlayerInfo_Deadlink[0]:Hide();
	g_Team_PlayerInfo_Deadlink[1]:Hide();
	g_Team_PlayerInfo_Deadlink[2]:Hide();
	g_Team_PlayerInfo_Deadlink[3]:Hide();
	g_Team_PlayerInfo_Deadlink[4]:Hide();
	g_Team_PlayerInfo_Deadlink[5]:Hide();

end;

function ShwoLeaderFlat(bShow)

	if(0 == bShow) then

		Team_Captain_Icon:Hide();
	else

		Team_Captain_Icon:Show();
	end;

end;

function Team_Button_Abort_Team_Follow_Click()
	Player:StopFollow();
	Team_AbortTeamFollow_Button:Hide();
end

--m²i l¥n Tá Khai m£t biên lña ch÷n
function SelectPos(index)

		if(0 == index) then
			TeamFrame_Select1();
			Team_Model_1:SetCheck(1);
			Team_Model_2:SetCheck(0);
			Team_Model_3:SetCheck(0);
			Team_Model_4:SetCheck(0);
			Team_Model_5:SetCheck(0);
			Team_Model_6:SetCheck(0);
			return
		end;

		if(1 == index) then
			TeamFrame_Select2();
			Team_Model_1:SetCheck(0);
			Team_Model_2:SetCheck(1);
			Team_Model_3:SetCheck(0);
			Team_Model_4:SetCheck(0);
			Team_Model_5:SetCheck(0);
			Team_Model_6:SetCheck(0);
			return
		end;

		if(2 == index) then
			TeamFrame_Select3();
			Team_Model_1:SetCheck(0);
			Team_Model_2:SetCheck(0);
			Team_Model_3:SetCheck(1);
			Team_Model_4:SetCheck(0);
			Team_Model_5:SetCheck(0);
			Team_Model_6:SetCheck(0);
			return
		end;

		if(3 == index) then
			TeamFrame_Select4();
			Team_Model_1:SetCheck(0);
			Team_Model_2:SetCheck(0);
			Team_Model_3:SetCheck(0);
			Team_Model_4:SetCheck(3);
			Team_Model_5:SetCheck(0);
			Team_Model_6:SetCheck(0);
			return
		end;

		if(4 == index) then
			TeamFrame_Select5();
			Team_Model_1:SetCheck(0);
			Team_Model_2:SetCheck(0);
			Team_Model_3:SetCheck(0);
			Team_Model_4:SetCheck(0);
			Team_Model_5:SetCheck(1);
			Team_Model_6:SetCheck(0);
			return
		end;

		if(5 == index) then
			TeamFrame_Select6();
			Team_Model_1:SetCheck(0);
			Team_Model_2:SetCheck(0);
			Team_Model_3:SetCheck(0);
			Team_Model_4:SetCheck(0);
			Team_Model_5:SetCheck(0);
			Team_Model_6:SetCheck(1);
			return
		end;


end


function ClearInfo()

	ShwoLeaderFlat(0);
	HideDeadFlag();
	HideDeadLinkFlag();

	-- thanh Không cû m£t biên.
	for iUI = 0, 5 do
			g_Team_PlayerInfo_Name[iUI]:SetText("");
			g_Team_PlayerInfo_School[iUI]:SetText("");
			g_Team_PlayerInfo_Level[iUI]:SetText("");
            g_Team_PlayerInfo_Server[iUI]:SetText("");
	end

end;

function RefreshUIModel()
	-- trß¾c m£t ðµi ngû trung ðµi viên cái s±.
	g_iTeamMemberCount_Team = DataPool:GetTeamMemberCount();
	if( g_iTeamMemberCount_Team <= 0 ) then
		return;
	end
	ClearUIModel();
	-- näy sinh cái m¾i t×ng ðµi viên.
	for i = 0, g_iTeamMemberCount_Team - 1 do

		-- nh§n ðßþc uimô hình tin tÑc
		local strModelName = DataPool:GetTeamMemUIModelName(i);

		-- bi¬u hi®n mô hình
		g_TeamFrame_FakeObject[i]:SetFakeObject(strModelName);
	end;

end;


----------------------------------------------------------------------------------------
--
-- che d¤u mô hình.
--
function HideUIModelDisable()

	g_Team_Ui_Model_Disable[0]:Hide();
	g_Team_Ui_Model_Disable[1]:Hide();
	g_Team_Ui_Model_Disable[2]:Hide();
	g_Team_Ui_Model_Disable[3]:Hide();
	g_Team_Ui_Model_Disable[4]:Hide();
	g_Team_Ui_Model_Disable[5]:Hide();

end;


-----------------------------------------------------------------------------------------
--
-- gæi ði thêm cho thöa ðáng hæu tin tÑc
--
function SendAddFriendMsg()

		local strName = Player:GetTeamMemberName(g_iSel)
		if strName == nil or strName == "" then
			return
		end

		DataPool:AddFriendAndGrouping(strName)
end;

function Team_ExpMode_change()
	local mode, nIndex = Team_Exp_Mode:GetCurrentSelect();
	DataPool:SetTeamExpMode(nIndex);
end


function Team_Update_ExpMode( isTeam )
	if( tonumber( isTeam ) == -1 ) then
		Team_Exp_Mode:Hide();
		Team_Exp_Mode_Text:Hide();
		return
	end
	local expMode = DataPool:GetTeamExpMode();
	if expMode == 1 then
		expMode = 0
	end
	local isLeader = Player:IsLeader();
	AxTrace( 0,0, "update expmode = "..tostring( expMode ).." Leader = "..tostring( isLeader ) );
	if( tonumber( isLeader ) == 0 ) then --????
		if( expMode == 1 ) then
			Team_Exp_Mode_Text:SetText( "Chia ð«u phân ph¯i" );
		elseif( expMode == 0 ) then
			Team_Exp_Mode_Text:SetText( "Chia ð«u phân ph¯i" );
		else
			Team_Exp_Mode_Text:SetText( "Thu¥n thú" );
		end
		Team_Exp_Mode_Text:Show();
		Team_Exp_Mode:Hide();
	else
		Team_Exp_Mode:SetCurrentSelect( expMode );
		Team_Exp_Mode_Text:Hide();
		Team_Exp_Mode:Show();
	end
end


function Team_Close()

	if( g_iTeamInfoType == 1 ) then
		g_iTeamInfoType = 0;
	elseif (g_iTeamInfoType == 2) then
		if(g_iTeamCount_Invite <= 0) then                 --?????????????????
			g_iTeamInfoType = 4;
		end
	end

	this:Hide();
end

function Team_Show()

	this:Show();
end

-- xác nh§n giäi tán ðµi ngû
-- add by WTT		20090212
function Team_Confirm_Dismiss_Team ()

	Player:DismissTeam();						-- ????
	Team_Close();										-- ??????

end

--hay không có th¬ sØ døng t± ðµi ngôi cao
function TeamFrame_CanOpenTeamBoard()
	local level = Player:GetData("LEVEL");
	if level < 10 then
		return 0;
	end
	return 1;
end
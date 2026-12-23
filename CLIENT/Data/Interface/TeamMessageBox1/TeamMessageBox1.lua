g_InitiativeClose = 0;

local InviteIndex = 0;

local g_Frame = {};
local g_ShowText = {};

--===============================================
-- OnLoad()
--===============================================
function TeamMessageBox1_PreLoad()

	-- ðµi viên m¶i ngß¶i nào ðó gia nh§p ðµi ngû m¶i ngß½i ð°ng ý.
	this:RegisterEvent("TEAM_MEMBER_INVITE");

end

function TeamMessageBox1_OnLoad()

	-- ð¯i thoÕi khuông
	g_Frame[1] = TeamMessageBox1_Frame;
	g_Frame[2] = TeamMessageBox2_Frame;
	g_Frame[3] = TeamMessageBox3_Frame;
	g_Frame[4] = TeamMessageBox4_Frame;
	g_Frame[5] = TeamMessageBox5_Frame;

	-- bi¬u hi®n vån tñ
	g_ShowText[1] = TeamMessageBox1_Text;
	g_ShowText[2] = TeamMessageBox2_Text;
	g_ShowText[3] = TeamMessageBox3_Text;
	g_ShowText[4] = TeamMessageBox4_Text;
	g_ShowText[5] = TeamMessageBox5_Text;

	this:Show();


end

--===============================================
-- OnEvent()
--===============================================
function TeamMessageBox1_OnEvent(event)

	-- ðµi viên m¶i ngß¶i nào ðó gia nh§p ðµi ngû m¶i ngß½i ð°ng ý
	if ( event == "TEAM_MEMBER_INVITE" ) then
		TeamMessageBox_Show_Message(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
	end;

	TeamMessageBox1_UpdateFrame();

end

--===============================================
-- UpdateFrame
--===============================================
function TeamMessageBox1_UpdateFrame()


end

--===============================================
-- ði¬m ðánh xác ð¸nh (IDOK)
--===============================================
function TeamMessageBox1_OK_Clicked()

	Player:SendAgreeJoinTeam_TeamMemberInvite(1);
	g_Frame[1]:Hide();
end

--===============================================
-- (IDCONCEL)
--===============================================
function TeamMessageBox1_Cancel_Clicked()

	--xØ lý có ngß¶i m¶i các hÕ gia nh§p ðµi ngû
		Player:SendRejectJoinTeam_TeamMemberInvite(1);
	g_Frame[1]:Hide();

end



--===============================================
-- ði¬m ðánh xác ð¸nh (IDOK)
--===============================================
function TeamMessageBox2_OK_Clicked()

	Player:SendAgreeJoinTeam_TeamMemberInvite(2);
	g_Frame[2]:Hide();
end

--===============================================
-- (IDCONCEL)
--===============================================
function TeamMessageBox2_Cancel_Clicked()

	--xØ lý có ngß¶i m¶i các hÕ gia nh§p ðµi ngû
		Player:SendRejectJoinTeam_TeamMemberInvite(2);
	g_Frame[2]:Hide();


end




--===============================================
-- ði¬m ðánh xác ð¸nh (IDOK)
--===============================================
function TeamMessageBox3_OK_Clicked()

	Player:SendAgreeJoinTeam_TeamMemberInvite(3);
	g_Frame[3]:Hide();
end

--===============================================
-- (IDCONCEL)
--===============================================
function TeamMessageBox3_Cancel_Clicked()

	--xØ lý có ngß¶i m¶i các hÕ gia nh§p ðµi ngû
		Player:SendRejectJoinTeam_TeamMemberInvite(3);
	g_Frame[3]:Hide();


end





--===============================================
-- ði¬m ðánh xác ð¸nh (IDOK)
--===============================================
function TeamMessageBox4_OK_Clicked()

	Player:SendAgreeJoinTeam_TeamMemberInvite(4);
	g_Frame[4]:Hide();
end

--===============================================
-- (IDCONCEL)
--===============================================
function TeamMessageBox4_Cancel_Clicked()

	--xØ lý có ngß¶i m¶i các hÕ gia nh§p ðµi ngû
		Player:SendRejectJoinTeam_TeamMemberInvite(4);
	g_Frame[4]:Hide();


end






--===============================================
-- ði¬m ðánh xác ð¸nh (IDOK)
--===============================================
function TeamMessageBox5_OK_Clicked()

	Player:SendAgreeJoinTeam_TeamMemberInvite(5);
	g_Frame[5]:Hide();
end

--===============================================
-- (IDCONCEL)
--===============================================
function TeamMessageBox5_Cancel_Clicked()

	--xØ lý có ngß¶i m¶i các hÕ gia nh§p ðµi ngû
		Player:SendRejectJoinTeam_TeamMemberInvite(5);
	g_Frame[5]:Hide();


end


function TeamMessageBox_Show_Message(strInviter, strDesName, strInvZoneWorldID, strDesZoneWorldID, strDesLevel,strDestMenpai,strPos)

	local menpai = tonumber(strDestMenpai);
	local indexMess = tonumber(strPos);
	local strMenPai

	if(0 == menpai) then
		strMenPai = "Thiªu Lâm";

		elseif(1 == menpai) then
			strMenPai = "Minh Giáo";

		elseif(2 == menpai) then
			strMenPai = "Cái Bang";

		elseif(3 == menpai) then
			strMenPai = "Võ Ðang";

		elseif(4 == menpai) then
			strMenPai = "Nga Mi";

		elseif(5 == menpai) then
			strMenPai = "Tinh Túc";

		elseif(6 == menpai) then
			strMenPai = "Thiên Long";

		elseif(7 == menpai) then
			strMenPai = "Thiên S½n";

		elseif(8 == menpai) then
			strMenPai = "Tiêu Dao";

		elseif(10== menpai) then
			strMenPai = "Mµ Dung";
		elseif(11== menpai) then
			strMenPai = "Ðß¶ng Môn";
		elseif(12== menpai) then
			strMenPai = "QuÖ C¯c";
		elseif(13== menpai) then
			strMenPai = "Ðào Hoa Ðäo";
		elseif(14== menpai) then
			strMenPai = "Tuy®t tình c¯c";
		elseif(15== menpai) then
			strMenPai = "Ác nhân c¯c";


	else
		strMenPai = "Tñ do";
	end


	if(-1 == indexMess) then
		return;
	end;

	indexMess = indexMess+ 1;
	this:Show();
	g_Frame[indexMess]:Show();

    local invZoneWorldID  = tonumber( strInvZoneWorldID )   --- ????ZoneWorldID
    local desZoneWorldID  = tonumber( strDesZoneWorldID )   --- ?????ZoneWorldID
    local selfZoneWorldID = DataPool:GetSelfZoneWorldID()   --- ???ZoneWorldID

    --- nªu m¶i ngß¶i cùng ðµi trß·ng không · cùng phøc vø khí, phäi bi¬u hi®n m¶i ngß¶i phøc vø khí danh
    if invZoneWorldID ~= selfZoneWorldID and selfZoneWorldID ~= -1 and invZoneWorldID ~= 0 and invZoneWorldID ~= -1 then
        strInviter = strInviter .. "@" .. DataPool:GetServerName( invZoneWorldID )
    end

    --- nªu b¸ m¶i ngß¶i cùng ðµi trß·ng không · cùng phøc vø khí, phäi bi¬u hi®n b¸ m¶i ngß¶i phøc vø khí danh
    if desZoneWorldID ~= selfZoneWorldID and selfZoneWorldID ~= -1 and desZoneWorldID ~= 0 and desZoneWorldID ~= -1 then
        strDesName = strDesName .. "@" .. DataPool:GetServerName( desZoneWorldID )
    end
	local strShowInfo ="";
	strShowInfo ="#R" ..strInviter.. "#cfff263M¶i#R " .. strDesName .. "#G["..strDesLevel.."c¤p "..strMenPai.."]#cfff263 Các hÕ ð°ng ý gia nh§p ðµi không?";
	g_ShowText[indexMess]:SetText(strShowInfo);
end
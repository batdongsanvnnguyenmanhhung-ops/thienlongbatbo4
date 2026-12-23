function ChatInfo_PreLoad()
	this:RegisterEvent("CHAT_SHOWUSERINFO");
end

function ChatInfo_OnLoad()
end

--===============================================
-- OnEvent()
--===============================================
function ChatInfo_OnEvent( event )
	if(event == "CHAT_SHOWUSERINFO") then
		ChatInfo_Show();
	end
end
--===============================================
-- UpdateFrame()
-- µÚ¼¸¸öÆµµÀµÄµÚ¼¸¸öÈË
--===============================================
function ChatInfo_Update()
	local strFaceImage = DataPool:GetFriend( "chat", "PORTRAIT" );
	ChatInfo_PlayerHead:SetProperty("Image", tostring(strFaceImage));
	ChatInfo_ID:SetText( "ID:"..tostring( DataPool:GetFriend( "chat", "ID_TEXT" ) ) );
	ChatInfo_Name:SetText( "Tính danh: "..DataPool:GetFriend( "chat", "NAME"  ) );
	ChatInfo_Level:SetText( "C¤p b§c: "..tostring( DataPool:GetFriend( "chat", "LEVEL" ) ) );
	if DataPool:GetFriend( "chat", "MENPAI_TYPE" ) == 10 then
		ChatInfo_MenPai:SetText( "Môn phái: Mµ Dung");
	elseif DataPool:GetFriend( "chat", "MENPAI_TYPE" ) == 11 then
		ChatInfo_MenPai:SetText( "Môn phái: Ðß¶ng Môn");
	elseif DataPool:GetFriend( "chat", "MENPAI_TYPE" ) == 12 then
		ChatInfo_MenPai:SetText( "Môn phái: QuÖ C¯c");
	elseif DataPool:GetFriend( "chat", "MENPAI_TYPE" ) == 13 then
		ChatInfo_MenPai:SetText( "Môn phái: Ðào Hoa Ðäo");
	elseif DataPool:GetFriend( "chat", "MENPAI_TYPE" ) == 14 then
		ChatInfo_MenPai:SetText( "Môn phái: Tuy®t tình c¯c");
	elseif DataPool:GetFriend( "chat", "MENPAI_TYPE" ) == 15 then
		ChatInfo_MenPai:SetText( "Môn phái: Ác nhân c¯c");
	else
		ChatInfo_MenPai:SetText( "Môn phái: "..DataPool:GetFriend( "chat", "MENPAI_TEXT" ) );
	end
	ChatInfo_Confraternity:SetText( "Bang: "..DataPool:GetFriend( "chat", "GUID_NAME" ) );
	ChatInfo_GuildLeague:SetText( "#{TM_20080311_30}"..DataPool:GetFriend( "chat", "GUILD_LEAGUE_NAME" ) );
	ChatInfo_Explain:SetText( "Tâm tình: "..DataPool:GetFriend( "chat", "MOOD" ) );
	ChatInfo_Agname:SetText( "Danh hi®u: "..DataPool:GetFriend( "chat", "TITLE" ) );
end

function ChatInfo_Show()
	
	ChatInfo_Update();
	this:Show();
end

function ChatInfo_OnHide()
	this:Hide();
end

function ChatInfo_OnHelp()
end

function ChatInfo_AddFriend()
	local szName = DataPool:GetFriend( "chat", "NAME"  );
	if(nil ~= szName and "" ~= szName) then
		DataPool:AddFriend( Friend:GetCurrentTeam(), szName);
	end
end

function ChatInfo_SetPrivateName()
	local szName = DataPool:GetFriend( "chat", "NAME"  );
	if(nil ~= szName and "" ~= szName) then
		Talk:ContexMenuTalk(szName);
	end
end

function ChatInfo_ShengQingTeam()
	local szName = DataPool:GetFriend( "chat", "NAME"  );
	if(nil ~= szName and "" ~= szName) then
		Target:SendTeamApply(szName);
	end
end


function ChatInfo_YaoQingTeam()
	local szName = DataPool:GetFriend( "chat", "NAME"  );
	if(nil ~= szName and "" ~= szName) then
		Target:SendTeamRequest(szName);
	end
end
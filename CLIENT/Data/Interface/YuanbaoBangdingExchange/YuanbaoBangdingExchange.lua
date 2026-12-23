
local NpcServerId = 0
local g_ShowComfirm = 0

function YuanbaoBangdingExchange_PreLoad( )

	this:RegisterEvent( "UI_COMMAND" )
	this:RegisterEvent( "UPDATE_YUANBAO" );
	
end

function YuanbaoBangdingExchange_OnLoad( )
	
end

function YuanbaoBangdingExchange_OnEvent( event )

	if event == "UI_COMMAND" then
		YuanbaoBangdingExchange_OnUICommand( arg0 )
	elseif event == "UPDATE_YUANBAO" then
		if( this : IsVisible( ) ) then
			local holdYuanBao = Player : GetData( "YUANBAO" )
			YuanbaoBangdingExchange_Text1 : SetText( "#{BDYB_XML_090714_05}"..tostring( holdYuanBao ) )
		end
	end

end

function YuanbaoBangdingExchange_OnUICommand( arg0 )
	
	local op = tonumber( arg0 )
	
	if op == 20090717 then
		if( this : IsVisible( ) ) then
			this : Hide( )
			return
		end
		
		this : Show( )
		
		NpcServerId = Get_XParam_INT( 0 )
		
		local npcClientId = DataPool : GetNPCIDByServerID( NpcServerId )
		if npcClientId ~= -1 then
			this:CareObject( npcClientId, 1, "YuanbaoBangdingExchange" )
		end
	end
	
end

function YuanbaoBangdingExchange_OnShown( )

	YuanbaoBangdingExchange_Clear( )
	
	-- thiªt trí tiêu ði¬m
	YuanbaoBangdingExchange_Moral_Value : SetProperty( "DefaultEditBox", "True" )
	YuanbaoBangdingExchange_Moral_Value : SetProperty( "Text", "1" )
	-- thiªt trí lña ch÷n
	YuanbaoBangdingExchange_Moral_Value : SetSelected( 0, -1 )
	
	local holdYuanBao = Player : GetData( "YUANBAO" )
	YuanbaoBangdingExchange_Text1 : SetText( "#{BDYB_XML_090714_05}"..tostring( holdYuanBao ) )
	
	-- Tá Khai ð°ng th¶i m· ra v§t ph¦m lan
	OpenWindow( "Packet" )
	
	g_ShowComfirm = 1
end

function YuanbaoBangdingExchange_Clear( )
	
	ShowConfirmBox = 0
	YuanbaoBangdingExchange_Moral_Value : SetProperty( "Text", "1" )
	
	YuanbaoBangdingExchange_OK : Disable( )
	
end

function YuanbaoBangdingExchange_Hide( )

	-- ðóng cØa cØa s±
	this : Hide( )

end

function YuanbaoBangdingExchange_OnHidden( )
		
	-- hüy bö NPCquan tâm
	local npcClientId = DataPool : GetNPCIDByServerID( NpcServerId )
	if npcClientId ~= -1 then
		this : CareObject( npcClientId, 0, "YuanbaoBangdingExchange")
	end
	
end

function YuanbaoBangdingExchange_OK_Clicked( )
	
	-- nªu không có ki¬m tra ðo lß¶ng b¸ ði®n gi§t nói cùng nh¸ c¤p m§t mã phän h°i 0
	if CheckPhoneMibaoAndMinorPassword() == 0 then
		--PushDebugMessage( "Erji mima" )
		return
	end
	
	-- hay không qua an toàn th¶i gian. . . .
	if( tonumber(DataPool:GetLeftProtectTime( ) ) > 0 ) then
		PushDebugMessage( "#{OR_PILFER_LOCK_FLAG}" )
		return
	end
	
	-- ðßa vào hþp pháp tß½ng quan ki¬m tra
	local toBindYuanBaoTxt = YuanbaoBangdingExchange_Moral_Value : GetProperty( "Text" )
	local toBindYuanBao = tonumber( toBindYuanBaoTxt )
	
	-- ngß¶i ch½i ðßa vào 0, trñc tiªp ðóng cØa
	if toBindYuanBao == 0 then
		YuanbaoBangdingExchange_Hide( )
		return
	end
		
	-- ðßa vào nguyên bäo vßþt qua thân mình mang theo nguyên bäo s¯ lßþng
	local holdYuanBao = Player : GetData( "YUANBAO" )
	if holdYuanBao < toBindYuanBao then
		PushDebugMessage( "#{BDYB_090714_07}" )
		return
	end
	
	-- vßþt qua buµc ð¸nh nguyên bäo mang theo hÕn mÑc cao nh¤t
	local holdBindYB = Player : GetData( "BIND_YUANBAO" )
	if DataPool : ScriptPlus( holdBindYB, toBindYuanBao ) > 999999 then
		PushDebugMessage( "#{BDYB_090720_05}" )
		return	
	end
	
	if ( toBindYuanBao > 2000 ) then
		PushDebugMessage( "#{BDYB_090714_08}".."2000".."#{BDYB_090714_09}" )
		return	
	end
	
	if ( g_ShowComfirm == 1 ) then
		GameProduceLogin : ShowMessageBox( "#{BDYB_090911_01}", "Close", "-1" )
		g_ShowComfirm = 0
		return
	end
	
	Player : YuanBaoToBind( toBindYuanBao )
	-- ð«u ch¤p hành xong r°i ðóng cØa cØa s± (thao tác thành công t× phøc vø khí ðoan nêu lên)
	YuanbaoBangdingExchange_Hide( )
end

function YuanbaoBangdingExchange_Count_Change( )
	
	local toBindYuanBao = YuanbaoBangdingExchange_Moral_Value : GetProperty( "Text" )
	
	if toBindYuanBao ~= "" and tonumber( toBindYuanBao ) > 0 then
		YuanbaoBangdingExchange_OK : Enable( )
	else
		YuanbaoBangdingExchange_OK : Disable( )
	end
	
	g_ShowComfirm = 1
end
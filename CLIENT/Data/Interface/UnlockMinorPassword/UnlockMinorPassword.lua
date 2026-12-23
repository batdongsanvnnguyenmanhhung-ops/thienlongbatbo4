g_InputPassword_CurrectOperate = 0;  --1?pk???????????. 2??????????????
g_InputPassword_PKModeWant = 0;  --1?pk???????????.

function UnlockMinorPassword_PreLoad()
	
	-- Tá Khai m£t biên
--	this:RegisterEvent("MINORPASSWORD_OPEN_UNLOCK_PASSWORD_DLG");
--	this:RegisterEvent("OPENINPUTPASSWORD_PKVERIFY");
--	this:RegisterEvent("OPENINPUTPASSWORD_BANKVERIFY");
--	this:RegisterEvent("PLAYER_LEAVE_WORLD");
end

function UnlockMinorPassword_OnLoad()
end



--===============================================
-- OnEvent()
--===============================================
function UnlockMinorPassword_OnEvent(event)

	if(event == "MINORPASSWORD_OPEN_UNLOCK_PASSWORD_DLG") then
		this:Show();
		UnLockMinorPassword_MinorPasswordEditBox:SetText( "" );
		UnLockMinorPassword_MinorPasswordEditBox:SetProperty("DefaultEditBox", "True");
		
		g_InputPassword_CurrectOperate = 0
		UnLockMinorPassword_Frame_Title:SetText( "#{INTERFACE_XML_43}" )
		UnLockMinorPassword_WarningText:SetText( "#{INTERFACE_XML_0}" )
		UnLockMinorPassword_ForceUnLock:Show()
		UnLockMinorPassword_ChangeMinorPassword:Show()
		OpenWindow( "SoftKeyBoard" );
		SetSoftKeyAim( "UnLockMinorPassword_MinorPasswordEditBox" );
	end	
	
	if(event == "OPENINPUTPASSWORD_PKVERIFY") then
		g_InputPassword_PKModeWant = tonumber(arg0);
		UnLockMinorPassword_MinorPasswordEditBox:SetText( "" );
		UnLockMinorPassword_MinorPasswordEditBox:SetProperty("DefaultEditBox", "True");
		UnLockMinorPassword_ForceUnLock:Hide()
		UnLockMinorPassword_ChangeMinorPassword:Hide()
		g_InputPassword_CurrectOperate = 1
		
		UnLockMinorPassword_Frame_Title:SetText( "#{UITEXT_INPUTMINORPW}" )   --( "Ðßa vào nh¸ c¤p m§t mã" )
		UnLockMinorPassword_WarningText:SetText( "#{UITEXT_PKNEEDPW}" )   --( "C¡t PKhình thÑc th¶i ði¬m c¥n ðßa vào nh¸ c¤p m§t mã" )
		OpenWindow( "SoftKeyBoard" );
		SetSoftKeyAim( "UnLockMinorPassword_MinorPasswordEditBox" );
		
		this:Show();
	end	
	
	if( event == "OPENINPUTPASSWORD_BANKVERIFY" ) then
		UnLockMinorPassword_MinorPasswordEditBox:SetText( "" );
		UnLockMinorPassword_MinorPasswordEditBox:SetProperty("DefaultEditBox", "True");
		UnLockMinorPassword_ForceUnLock:Hide()
		UnLockMinorPassword_ChangeMinorPassword:Hide()
		g_InputPassword_CurrectOperate = 2
		
		UnLockMinorPassword_Frame_Title:SetText( "#{UITEXT_INPUTMINORPW}" )   --( "Ðßa vào nh¸ c¤p m§t mã" )
		UnLockMinorPassword_WarningText:SetText( "#{UITEXT_BANKNEEDPW}" )   --( "Tá Khai ngân hàng c¥n ðßa vào nh¸ c¤p m§t mã" )
		OpenWindow( "SoftKeyBoard" );
		SetSoftKeyAim( "UnLockMinorPassword_MinorPasswordEditBox" );
		
		this:Show();
	end
	if(event == "PLAYER_LEAVE_WORLD" and this:IsVisible()) then
		UnLockMinorPassword_Close();
	end
				
end	
		

----------------------------------------------------------------------------------------------------
--
-- sØa chæa m§t mã.
--
function UnLockMinorPassword_ChangePassword_OnClick()

	-- Tá Khai sØa ð±i m§t mã ð¯i thoÕi khuông.
	OpenChangeMinorPasswordDlg();
	UnLockMinorPassword_Close();
end


----------------------------------------------------------------------------------------------------
--
-- ði¬m ðánh xác ð¸nh cái nút.
--
function UnLockMinorPassword_OK()
    if( 2 == g_InputPassword_CurrectOperate ) then
        local strPassword = UnLockMinorPassword_MinorPasswordEditBox:GetText();
        local iLen = string.len(strPassword);
		if(iLen < 4) then
			ShowSystemTipInfo( "#{UITEXT_PWTOOSHORT}" )   --("M§t mã không th¬ ít vu 4 cái tñ phù!");
			return;
		end
		
		BankAcquireListWithPW( strPassword )
		
		--Player:ChangePVPModeWithPassword( g_InputPassword_PKModeWant, strPassword )
        -- che d¤u cØa s±.
	   UnLockMinorPassword_Close();
        return
    end
    
    if( 1 == g_InputPassword_CurrectOperate ) then
        
        local strPassword = UnLockMinorPassword_MinorPasswordEditBox:GetText();
        local iLen = string.len(strPassword);
		if(iLen < 4) then
			ShowSystemTipInfo( "#{UITEXT_PWTOOSHORT}" )   --("M§t mã không th¬ ít vu 4 cái tñ phù!");
			return;
		end
		
		Player:ChangePVPModeWithPassword( g_InputPassword_PKModeWant, strPassword )
        -- che d¤u cØa s±.
	     UnLockMinorPassword_Close();
        return
    end

	local strPassword = UnLockMinorPassword_MinorPasswordEditBox:GetText();
	local iLen = string.len(strPassword);
	if(iLen < 4) then
	
		ShowSystemTipInfo("M§t mã không th¬ ít vu 4 cái tñ phù!");
		return;
	end;
	
	-- giäi khóa m§t mã.
	UnLockMinorPassword(strPassword);
	
	-- che d¤u cØa s±.
	UnLockMinorPassword_Close();

end;


----------------------------------------------------------------------------------------------------
--
-- cßÞng chª giäi tr×
--
function UnLockMinorPassword_ForceUnLock_OnClick()

	-- cßÞng chª tiªp xúc m§t mã
	ForceUnLockMinorPassword();
	
	-- che d¤u cØa s±.
	UnLockMinorPassword_Close();
end;



----------------------------------------------------------------------------------------------------
--
-- r¶i khöi
--
function UnLockMinorPassword_Cancel()

	-- Tá Khai m§t mã thiªt trí cái nút
	--OpenSetMinorPasswordDlg();
	
	-- che d¤u cØa s±.
	UnLockMinorPassword_Close();
		
end;

function UnLockMinorPassword_Frame_OnHiden()
	CloseWindow( "SoftKeyBoard" );
end

function UnLockMinorPassword_Close()
		-- che d¤u cØa s±.
	
	this:Hide();
end
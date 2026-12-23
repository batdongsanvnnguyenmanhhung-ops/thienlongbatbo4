--∞≤»´÷––ƒ-∂˛º∂√‹¬Î--Manda2013-8-10

-- ΩÁ√Êƒ¨»œœ‡∂‘Œª÷√
local g_SafeCenter_SecondPassword_Frame_UnifiedXPosition;
local g_SafeCenter_SecondPassword_Frame_UnifiedYPosition;

function SafeCenter_SecondPassword_PreLoad()

	this:RegisterEvent("OPEN_SAFECENTER_SECONDPASSWORD");
	-- ”Œœ∑ΩÁ√Ê≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	this:RegisterEvent("ADJEST_UI_POS",false);
    -- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªª
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	-- ∂˛º∂√‹¬Î…Ë÷√µƒœ‡πÿ ¬º˛
	this:RegisterEvent("MINORPASSWORD_OPEN_SET");
	-- ∂˛º∂√‹¬Î–ﬁ∏ƒµƒœ‡πÿ ¬º˛
	this:RegisterEvent("MINORPASSWORD_OPEN_CHANGE");

end	

function SafeCenter_SecondPassword_OnLoad()

	-- ±£¥ÊΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
	g_SafeCenter_SecondPassword_Frame_UnifiedXPosition	= SafeCenter_SecondPassword_Frame : GetProperty("UnifiedXPosition");
	g_SafeCenter_SecondPassword_Frame_UnifiedYPosition	= SafeCenter_SecondPassword_Frame : GetProperty("UnifiedYPosition");

end

function SafeCenter_SecondPassword_OnEvent(event)

	--¥Úø™ΩÁ√Ê “ª∏ˆ «¥”∞≤»´÷––ƒ¥Úø™ΩÁ√Ê£¨¡Ì“ª∏ˆ «∆‰À˚Õææ∂¥Úø™ΩÁ√Ê(–ﬁ∏ƒ∞≤»´√‹¬Îµƒ«Èøˆ)
	if  (event == "OPEN_SAFECENTER_SECONDPASSWORD" ) or 
		(event == 'MINORPASSWORD_OPEN_SET') or
		(event == 'MINORPASSWORD_OPEN_CHANGE') then 
		
		if( this:IsVisible() ) then
			return;
		else
			SafeCenter_SecondPassword_Open();
		end

	-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	elseif (event == "ADJEST_UI_POS" ) then
	-- ∏¸–¬±≥∞¸ΩÁ√ÊŒª÷√
	    SafeCenter_SecondPassword_Frame_On_ResetPos();
	elseif (event == "VIEW_RESOLUTION_CHANGED" ) then
	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
		SafeCenter_SecondPassword_Frame_On_ResetPos();
	end

end	
--===============================================
-- 					ΩÁ√Ê«–ªª
--===============================================
function SafeCenter_SecondPassword_OpenSafeScore()  --∞≤»´÷––ƒµƒ∆ ºΩÁ√Ê(“≤æÕ «∞≤»´∆¿∑÷ΩÁ√Ê)
     Variable:SetVariable("SelfUnionPos", SafeCenter_SecondPassword_Frame:GetProperty("UnifiedPosition"), 1);
      OpenSafeScore();
end
function SafeCenter_SecondPassword_OpenSafePattern()  --∞≤»´ƒ£ ΩΩÁ√Ê
      Variable:SetVariable("SelfUnionPos", SafeCenter_SecondPassword_Frame:GetProperty("UnifiedPosition"), 1);
      OpenSafePattern();
end

function SafeCenter_SecondPassword_OpenMobilePhone()  -- ÷ª˙»œ÷§
      Variable:SetVariable("SelfUnionPos", SafeCenter_SecondPassword_Frame:GetProperty("UnifiedPosition"), 1);
      OpenMobilePhone();
end
function SafeCenter_SecondPassword_OpenSafeTime()  --∞≤»´ ±º‰
      Variable:SetVariable("SelfUnionPos", SafeCenter_SecondPassword_Frame:GetProperty("UnifiedPosition"), 1);
      OpenSafeTime();
end
function SafeCenter_SecondPassword_OpenAccountProtection() --’À∫≈√‹±£
      Variable:SetVariable("SelfUnionPos", SafeCenter_SecondPassword_Frame:GetProperty("UnifiedPosition"), 1);
      OpenAccountProtection();
end
function SafeCenter_SecondPassword_Open() --∂˛º∂√‹¬Î
	
	CloseWindow("SafeCenter_SafeScore", true) 	 
	CloseWindow("SafeCenter_SafePattern", true) 
	CloseWindow("SafeCenter_MobilePhone", true)
	CloseWindow("SafeCenter_SafeTime", true)
	CloseWindow("SafeCenter_AccountProtection", true)
	CloseWindow("SafeCenter_SecondPassword", true)
	CloseWindow("SafeCenter_SafeCheck", true)
	CloseWindow("SafeCenter_LockUnlock", true)	  
	CloseWindow("SafeCenter_MessageBox", true)
	
	if GameProduceLogin:IsWeGameClient() > 0 then
		SafeCenter_SecondPassword_WeGame_BackgroundRight_Frame:Show()
		SafeCenter_SecondPassword_BackgroundRight_Frame:Hide();
		SafeCenter_SecondPassword_MainButton_SafeScore:Disable();
		SafeCenter_SecondPassword_MainButton_SafePattern:Disable();
		SafeCenter_SecondPassword_MainButton_AccountProtection:Disable();
		SafeCenter_SecondPassword_MainButton_SafeCheck:Disable();
	else
		SafeCenter_SecondPassword_WeGame_BackgroundRight_Frame:Hide()
		SafeCenter_SecondPassword_BackgroundRight_Frame:Hide();
	end

	SafeCenter_SecondPassword_Update();
	SafeCenter_SecondPassword_UpdateButtonSelected();
	SafeCenter_SecondPassword_MainButton_SecondPassword:SetProperty("Selected", "True");
	SafeCenter_SecondPassword_MainButton_SecondPassword:SetProperty("RiseOnClick", "Flase");
	SafeCenter_SecondPassword_InitDlg();
	this:Show();
end
function SafeCenter_SecondPassword_OpenSafeCheck() --∞≤»´—È÷§
      Variable:SetVariable("SelfUnionPos", SafeCenter_SecondPassword_Frame:GetProperty("UnifiedPosition"), 1);
      OpenSafeCheck();
end
function SafeCenter_SecondPassword_OpenLockUnlock() --º”À¯Ω‚À¯
      Variable:SetVariable("SelfUnionPos", SafeCenter_SecondPassword_Frame:GetProperty("UnifiedPosition"), 1);
      OpenLockUnlock();
end

-----------------------------------------------

function SafeCenter_SecondPassword_InitDlg()

    local isSetMinorPwd = IsMinorPwdSetup();

    if(tonumber(isSetMinorPwd) == 1) then
        SafeCenter_SecondPassword_Change_Frame()
	else
		SafeCenter_SecondPassword_Setting_Frame()
	end

	SafeCenter_SecondPassword_Lace1_SimpleText:SetText( "#{AQZX_130812_95}"  );
	SafeCenter_SecondPassword_Frame7_2_Lace1_SimpleText:SetText( "#{AQZX_130812_95}"  );

end
--∏¸–¬ΩÁ√Ê∞¥≈•
function SafeCenter_SecondPassword_UpdateButtonSelected()

	 SafeCenter_SecondPassword_MainButton_SecondPassword:SetProperty("Selected", "False");
	 SafeCenter_SecondPassword_MainButton_SafePattern:SetProperty("Selected", "False");
	 SafeCenter_SecondPassword_MainButton_MobilePhone:SetProperty("Selected", "False");
	 SafeCenter_SecondPassword_MainButton_SafeTime:SetProperty("Selected", "False");
	 SafeCenter_SecondPassword_MainButton_AccountProtection:SetProperty("Selected", "False");
	 SafeCenter_SecondPassword_MainButton_SecondPassword:SetProperty("Selected", "False");	 
	 SafeCenter_SecondPassword_MainButton_SafeCheck:SetProperty("Selected", "False");
	 SafeCenter_SecondPassword_MainButton_LockUnlock:SetProperty("Selected", "False");	

end

--∏¸–¬÷˜ΩÁ√ÊŒª÷√
function SafeCenter_SecondPassword_Frame_On_ResetPos()

	SafeCenter_SecondPassword_Frame : SetProperty("UnifiedXPosition", g_SafeCenter_SecondPassword_Frame_UnifiedXPosition);
	SafeCenter_SecondPassword_Frame : SetProperty("UnifiedYPosition", g_SafeCenter_SecondPassword_Frame_UnifiedYPosition);

end

--µ√µΩµ±«∞UIŒª÷√
function SafeCenter_SecondPassword_Update()

	local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	if(selfUnionPos ~= nil) then
		SafeCenter_SecondPassword_Frame:SetProperty("UnifiedPosition", selfUnionPos);
	end

end
----------------------∂˛º∂√‹¬Î…Ë÷√œ‡πÿ----------------------------
--∂˛º∂√‹¬Î…Ë÷√ΩÁ√Ê
function SafeCenter_SecondPassword_Setting_Frame()

    --…Ë÷√¥¶¿Ì
    SafeCenter_SecondPassword_BackgroundDown_Frame7_2:SetProperty("Visible" , "False" )
    SafeCenter_SecondPassword_BackgroundDown_Frame7:SetProperty("Visible" , "True" )

    SafeCenter_SecondPassword_Frame7_Text1:SetProperty("Visible" , "True" )
    SafeCenter_SecondPassword_Frame7_Text2:SetProperty("Visible" , "True" )

    SafeCenter_SecondPassword_Frame7_EditText1:SetProperty("Visible" , "True" )
    SafeCenter_SecondPassword_Frame7_EditText2:SetProperty("Visible" , "True" )

    SafeCenter_SecondPassword_Frame7_Button1:SetProperty("Visible" , "True" )

    SafeCenter_SecondPassword_Frame7_SoftKeyBoard_SoftKey_Client:SetProperty("Visible" , "True");
    SafeCenter_SecondPassword_Frame7_SoftKeyBoard_SoftKey:SetProperty("Visible" , "True");
    --Ω‚À¯¥¶¿Ì
	SafeCenter_SecondPassword_Frame7_2_Text1:SetProperty("Visible" , "False" )
	SafeCenter_SecondPassword_Frame7_2_Text2:SetProperty("Visible" , "False" )
	SafeCenter_SecondPassword_Frame7_2_Text3:SetProperty("Visible" , "False" )	

	SafeCenter_SecondPassword_Frame7_2_Button1:SetProperty("Visible" , "False" )	
	SafeCenter_SecondPassword_Frame7_2_Button2:SetProperty("Visible" , "False" )	

	SafeCenter_SecondPassword_Frame7_2_EditText1:SetProperty("Visible" , "False" )	
	SafeCenter_SecondPassword_Frame7_2_EditText2:SetProperty("Visible" , "False" )	
	SafeCenter_SecondPassword_Frame7_2_EditText3:SetProperty("Visible" , "False" )	

    SafeCenter_SecondPassword_Frame7_2_SoftKeyBoard_SoftKey_Client:SetProperty("Visible" , "False" )
    SafeCenter_SecondPassword_Frame7_2_SoftKeyBoard_SoftKey:SetProperty("Visible" , "False" )

                                                                              
    SafeCenter_SecondPassword_Frame7_EditText1:SetText( "" );
	SafeCenter_SecondPassword_Frame7_EditText2:SetText( "" );

	SafeCenter_SecondPassword_Frame7_SoftKeyBoard_SoftKey:SetAimEditBox( "SafeCenter_SecondPassword_Frame7_EditText1" );

end

--…Ë÷√∞¥≈•
function SafeCenter_SecondPassword_OK_Click()
	
	local strPassword1 = SafeCenter_SecondPassword_Frame7_EditText1:GetText();
	local strPassword2 = SafeCenter_SecondPassword_Frame7_EditText2:GetText();
	
	-- »Áπ˚√‹¬Î≤ª“ª÷¬
	if(strPassword1 ~= strPassword2) then
		PushDebugMessage("#{AQZX_130812_101}")
		SafeCenter_SecondPassword_Frame7_EditText1:SetText( "" );
		SafeCenter_SecondPassword_Frame7_EditText2:SetText( "" );

		--…Ë÷√π‚±ÍŒª÷√
		SafeCenter_SecondPassword_Frame7_SoftKeyBoard_SoftKey:SetAimEditBox( "SafeCenter_SecondPassword_Frame7_EditText1" );
		return
	end
	
	local iLen = string.len(strPassword1);
	if(iLen < 4) then
		ShowSystemTipInfo("Mßt m„ mæi khÙng dﬂæi 4 k˝ tÒ!");
		return;
	end;
	
	-- »Áπ˚√‹¬Î≤ª“ª÷¬°£∑¢ÀÕ∏ƒ±‰√‹¬Îœ˚œ¢°£
	SendSetMinorPassword(tostring(strPassword1));
	this:Hide();

end

-- ‰»Î ±¥•∑¢
function SafeCenter_SecondPassword_Input_OnActive()
	SafeCenter_SecondPassword_Frame7_SoftKeyBoard_SoftKey:SetAimEditBox( "SafeCenter_SecondPassword_Frame7_EditText1" );
end
--»∑»œ ±¥•∑¢
function SafeCenter_SecondPassword_Confirm_OnActive()
	SafeCenter_SecondPassword_Frame7_SoftKeyBoard_SoftKey:SetAimEditBox( "SafeCenter_SecondPassword_Frame7_EditText2" );
end

----------------------∂˛º∂√‹¬Î–ﬁ∏ƒœ‡πÿ----------------------------
--µ˜”√∂˛º∂√‹¬ÎΩ‚À¯ΩÁ√Ê
function SafeCenter_SecondPassword_Change_Frame()

	SafeCenter_SecondPassword_BackgroundDown_Frame7_2:SetProperty("Visible" , "true" )
    SafeCenter_SecondPassword_BackgroundDown_Frame7:SetProperty("Visible" , "False" )

	SafeCenter_SecondPassword_Frame7_Text1:SetProperty("Visible" , "False" )
    SafeCenter_SecondPassword_Frame7_Text2:SetProperty("Visible" , "False" )

    SafeCenter_SecondPassword_Frame7_EditText1:SetProperty("Visible" , "False" )
    SafeCenter_SecondPassword_Frame7_EditText2:SetProperty("Visible" , "False" )

    SafeCenter_SecondPassword_Frame7_Button1:SetProperty("Visible" , "False" )

    SafeCenter_SecondPassword_Frame7_SoftKeyBoard_SoftKey_Client:SetProperty("Visible" , "False");
    SafeCenter_SecondPassword_Frame7_SoftKeyBoard_SoftKey:SetProperty("Visible" , "False");

	SafeCenter_SecondPassword_Frame7_2_Text1:SetProperty("Visible" , "True" )
	SafeCenter_SecondPassword_Frame7_2_Text2:SetProperty("Visible" , "True" )
	SafeCenter_SecondPassword_Frame7_2_Text3:SetProperty("Visible" , "True" )	

	SafeCenter_SecondPassword_Frame7_2_Button1:SetProperty("Visible" , "True" )	
	SafeCenter_SecondPassword_Frame7_2_Button2:SetProperty("Visible" , "True" )	

	SafeCenter_SecondPassword_Frame7_2_EditText1:SetProperty("Visible" , "True" )	
	SafeCenter_SecondPassword_Frame7_2_EditText2:SetProperty("Visible" , "True" )	
	SafeCenter_SecondPassword_Frame7_2_EditText3:SetProperty("Visible" , "True" )	

    SafeCenter_SecondPassword_Frame7_2_SoftKeyBoard_SoftKey_Client:SetProperty("Visible" , "True" )
    SafeCenter_SecondPassword_Frame7_2_SoftKeyBoard_SoftKey:SetProperty("Visible" , "True" )

    SafeCenter_SecondPassword_Frame7_2_EditText3:SetText( "" );
	SafeCenter_SecondPassword_Frame7_2_EditText2:SetText( "" );
	SafeCenter_SecondPassword_Frame7_2_EditText1:SetText( "" );	

	SafeCenter_SecondPassword_Frame7_2_SoftKeyBoard_SoftKey:SetAimEditBox( "SafeCenter_SecondPassword_Frame7_2_EditText1" );

end

function SafeCenter_SecondPassword_Before_OnActive()
	SafeCenter_SecondPassword_Frame7_2_SoftKeyBoard_SoftKey:SetAimEditBox( "SafeCenter_SecondPassword_Frame7_2_EditText1" );
end
function SafeCenter_SecondPassword_After_OnActive()
	SafeCenter_SecondPassword_Frame7_2_SoftKeyBoard_SoftKey:SetAimEditBox( "SafeCenter_SecondPassword_Frame7_2_EditText2" );
end
function SafeCenter_SecondPassword_After_Confirm_OnActive()
	SafeCenter_SecondPassword_Frame7_2_SoftKeyBoard_SoftKey:SetAimEditBox( "SafeCenter_SecondPassword_Frame7_2_EditText3" );
end




function SafeCenter_SecondPassword_Change_Click()

	-- æ…µƒ√‹¬Î
	local strPasswordOld = SafeCenter_SecondPassword_Frame7_2_EditText1:GetText();
	
	-- –¬µƒ√‹¬Î
	local strPassword1 = SafeCenter_SecondPassword_Frame7_2_EditText2:GetText(); 
	local strPassword2 = SafeCenter_SecondPassword_Frame7_2_EditText3:GetText();

	
	if(strPassword1 ~= strPassword2) then
	
		PushDebugMessage("#{AQZX_130812_101}")
		SafeCenter_SecondPassword_Frame7_2_EditText3:SetText( "" );
		SafeCenter_SecondPassword_Frame7_2_EditText2:SetText( "" );
		SafeCenter_SecondPassword_Frame7_2_EditText1:SetText( "" );
		return
	end
	
	
	local iLenOld = string.len(strPasswordOld);
	local iLenNew = string.len(strPassword1);

	if(iLenOld < 4) then
		ShowSystemTipInfo("Mßt kh¶u khÙng dﬂæi 4 k˝ tÒ");
		return;
	end
	
	if(iLenNew < 4) then
		ShowSystemTipInfo("Mßt m„ mæi khÙng dﬂæi 4 k˝ tÒ!");
		return;
	end

	-- »Áπ˚√‹¬Î“ª÷¬°£∑¢ÀÕ∏ƒ±‰√‹¬Îœ˚œ¢°£
	ModifyMinorPassword(strPasswordOld, strPassword1);
	
	SafeCenter_SecondPassword_Frame7_2_EditText3:SetText( "" );
	SafeCenter_SecondPassword_Frame7_2_EditText2:SetText( "" );
	SafeCenter_SecondPassword_Frame7_2_EditText1:SetText( "" );
end

--«ø÷∆Ω‚≥˝
function SafeCenter_SecondPassword_Jiechu()

	-- «ø÷∆Ω‚≥˝√‹¬Î
	ForceUnLockMinorPassword();
	
	-- “˛≤ÿ¥∞ø⁄
	this:Hide();

end


-- ≥¨¡¥ ∞≤»´÷––ƒπŸÕ¯
function SafeCenter_SecondPassword_GW_Clicked()
	GameProduceLogin:OpenURL(GetWeblink("WEB_ANQUANZHONGXIN_GW"))
end

-- ≥¨¡¥ ’À∫≈∆ΩÃ®
function SafeCenter_SecondPassword_ZHPT_Clicked()
	GameProduceLogin:OpenURL(GetWeblink("WEB_ANQUANZHONGXIN_ZHPT"))
end

-- ≥¨¡¥ øÕ∑˛÷––ƒ
function SafeCenter_SecondPassword_KFZX_Clicked()
	if GameProduceLogin:IsWeGameClient() > 0 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_WEGAME_ANQUANZHONGXIN_KFZX"))
	else
		GameProduceLogin:OpenURL(GetWeblink("WEB_ANQUANZHONGXIN_KFZX"))
	end
end

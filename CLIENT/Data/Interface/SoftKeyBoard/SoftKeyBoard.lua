function SoftKeyBoard_PreLoad()
	this:RegisterEvent("OPEN_WINDOW");
	this:RegisterEvent("CLOSE_WINDOW");
	this:RegisterEvent("TOGGLE_WINDOW");
	this:RegisterEvent("SET_SOFTKEY_AIM");
end

-- ðång kí onLoadsñ ki®n
function SoftKeyBoard_OnLoad()
end

function SoftKeyBoard_OnEvent(event)
    if( event == "OPEN_WINDOW" ) then
     	if( arg0 == "SoftKeyBoard" ) then
			SoftKeyBoard_Show();
		end
	elseif( event == "SET_SOFTKEY_AIM" ) then
     	SoftKeyBoard_SoftKey:SetAimEditBox( arg0 );
	-- Tá Khai trß¾ng hào ðßa vào m£t biên
 	elseif( event == "CLOSE_WINDOW" ) then
		if( arg0 == "SoftKeyBoard" ) then
			SoftKeyBoard_Close();
		end
	elseif( event == "TOGGLE_WINDOW" ) then
		if( arg0 == "SoftKeyBoard" ) then
			if( this:IsVisible() ) then
				SoftKeyBoard_Close();
			else
				SoftKeyBoard_Show();
			end
		end
	end
	
end

function SoftKeyBoard_Show()
	AxTrace( 0,0,"SoftKeyBoard_Show" );
	this:Show();
end

function SoftKeyBoard_Close()
	AxTrace( 0,0,"SoftKeyBoard_Close" );
	this:Hide();
end
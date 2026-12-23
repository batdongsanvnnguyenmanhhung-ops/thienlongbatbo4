
function HuoDongRiCheng_PreLoad()
	this:RegisterEvent("GAMELOGIN_SHOW_CAMPAIGNS")
	this:RegisterEvent("CLOSE_TODAY_CAMPAIGN_LIST")
end

function HuoDongRiCheng_OnLoad()
	
end

-- OnEvent
function HuoDongRiCheng_OnEvent(event)
	if ( event == "GAMELOGIN_SHOW_CAMPAIGNS" ) then
		this:Show();
		-- truy«n phát tin b¯i cänh âm nhÕc
		-- g_idBackSound = Sound:PlaySound(2110, true);		
        GameProduceLogin:ExitToSelectServer();
	elseif( event == "CLOSE_TODAY_CAMPAIGN_LIST") then
		this:Hide();
	end
end







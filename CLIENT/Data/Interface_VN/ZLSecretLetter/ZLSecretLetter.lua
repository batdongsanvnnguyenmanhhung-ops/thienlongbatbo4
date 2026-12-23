
--//2021 nhi®m vø c¯t truy®n -ypl

local g_ZLSecretLetter_Frame_UnifiedPosition

function ZLSecretLetter_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")		
	this:RegisterEvent("PLAYER_LEAVE_WORLD");	
end

function ZLSecretLetter_OnLoad()
	g_ZLSecretLetter_Frame_UnifiedPosition = ZLSecretLetter_Frame:GetProperty("UnifiedPosition");
end

function ZLSecretLetter_OnEvent(event)

	if ( event == "UI_COMMAND" ) then
		local num = tonumber(arg0)
		if num == 8910850 then
			this:Show()
		end
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		ZLSecretLetter_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ZLSecretLetter_ResetPos()
	elseif (event == "PLAYER_LEAVE_WORLD" and this:IsVisible()) then
		this:Hide()		
	end
end

function ZLSecretLetter_Frame_OnHiden()
	ZLSecretLetter_Hide()
end

function ZLSecretLetter_Hide()
	this:Hide()
end

function ZLSecretLetter_Clicked()
	ZLSecretLetter_Hide()
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function ZLSecretLetter_ResetPos()
	ZLSecretLetter_Frame:SetProperty("UnifiedPosition", g_ZLSecretLetter_Frame_UnifiedPosition);
end
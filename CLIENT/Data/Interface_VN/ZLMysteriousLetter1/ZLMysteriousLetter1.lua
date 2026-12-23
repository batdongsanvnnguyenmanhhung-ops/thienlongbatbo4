
--//2021 nhi®m vø c¯t truy®n -ypl

local g_ZLMysteriousLetter1_Frame_UnifiedPosition

function ZLMysteriousLetter1_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("PLAYER_LEAVE_WORLD");		
end

function ZLMysteriousLetter1_OnLoad()
	g_ZLMysteriousLetter1_Frame_UnifiedPosition = ZLMysteriousLetter1_Frame:GetProperty("UnifiedPosition");
end

function ZLMysteriousLetter1_OnEvent(event)

	if ( event == "UI_COMMAND" ) then
		local num = tonumber(arg0)
		if num == 8910810 then
			this:Show()
		end
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		ZLMysteriousLetter1_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ZLMysteriousLetter1_ResetPos()
	elseif (event == "PLAYER_LEAVE_WORLD" and this:IsVisible()) then
		this:Hide()		
	end
end

function ZLMysteriousLetter1_Frame_OnHiden()
	ZLMysteriousLetter1_Hide()
end

function ZLMysteriousLetter1_Hide()
	this:Hide()
end

function ZLMysteriousLetter1_Clicked()
	ZLMysteriousLetter1_Hide()
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function ZLMysteriousLetter1_ResetPos()
	ZLMysteriousLetter1_Frame:SetProperty("UnifiedPosition", g_ZLMysteriousLetter1_Frame_UnifiedPosition);
end
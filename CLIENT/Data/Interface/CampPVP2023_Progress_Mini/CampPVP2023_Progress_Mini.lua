local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;


function CampPVP2023_Progress_Mini_PreLoad()

	--this:RegisterEvent("SCENE_TRANSED",false)
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("SCENE_TRANSED",false)
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function CampPVP2023_Progress_Mini_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_Frame_UnifiedXPosition	= CampPVP2023_Progress_Mini_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition	= CampPVP2023_Progress_Mini_Frame:GetProperty("UnifiedYPosition");
end

function CampPVP2023_Progress_Mini_OnEvent(event)

	if( event == "ADJEST_UI_POS" ) then
		CampPVP2023_Progress_Mini_ResetPos()
	 elseif (event == "VIEW_RESOLUTION_CHANGED") then
		CampPVP2023_Progress_Mini_ResetPos()
	--elseif( event == "SCENE_TRANSED" ) then
	--	this:Hide();
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 20230617) then
		this:Show();
	elseif (event == "SCENE_TRANSED") then
		this:Hide()
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 998429006) then	--????
		this:Hide()
	end
	
end

function CampPVP2023_Progress_Mini_ResetPos()

	CampPVP2023_Progress_Mini_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	CampPVP2023_Progress_Mini_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);

end

function CampPVP2023_Progress_Mini_OnShowNormalUI()
	this:Hide()
	PushEvent("UI_COMMAND",20230616)
end
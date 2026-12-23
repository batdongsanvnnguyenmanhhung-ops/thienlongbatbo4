local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;


function CampPVP2023_Throw_PreLoad()

	--this:RegisterEvent("SCENE_TRANSED",false)
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("SCENE_TRANSED",false)
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function CampPVP2023_Throw_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_Frame_UnifiedXPosition	= CampPVP2023_Throw_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition	= CampPVP2023_Throw_Frame:GetProperty("UnifiedYPosition");
end

function CampPVP2023_Throw_OnEvent(event)

	if( event == "ADJEST_UI_POS" ) then
		CampPVP2023_Throw_ResetPos()

	--elseif( event == "SCENE_TRANSED" ) then
	--	this:Hide();
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 998429007) then	--
		this:Show();
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 998429008) then	--
		this:Hide()
	elseif (event == "SCENE_TRANSED") then
		this:Hide()
	end
	
end

function CampPVP2023_Throw_ResetPos()

	CampPVP2023_Throw_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	CampPVP2023_Throw_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);

end

function CampPVP2023_Throw_AbandonClick()
	--ði¬m ðánh dÞ xu¯ng quân c¶
	 Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("PlayerAbandonFlag")
		Set_XSCRIPT_ScriptID(980004)
		Set_XSCRIPT_Parameter(0, 0)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

end
-- 
local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;


local g_Timer = -1

function CampPVP2023_MessagePic_PreLoad()

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("SCENE_TRANSED",false)
	this:RegisterEvent("UI_COMMAND",true)

end

function CampPVP2023_MessagePic_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_Frame_UnifiedXPosition	= CampPVP2023_MessagePic_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition	= CampPVP2023_MessagePic_Frame:GetProperty("UnifiedYPosition");
	
	g_Timer = 3
	
end



function CampPVP2023_MessagePic_OnEvent(event)

	if( event == "ADJEST_UI_POS" ) then
		CampPVP2023_MessagePic_ResetPos()
	elseif( event == "UI_COMMAND" and tonumber(arg0) == 998429002  ) then
		if g_Timer > 0 then
			KillTimer("CampPVP2023_MessagePic_Timer()")
		end
		g_Timer = 3
		SetTimer("CampPVP2023_MessagePic","CampPVP2023_MessagePic_Timer()", 1*1000)
		CampPVP2023_MessagePic_Start:Show()
		CampPVP2023_MessagePic_End:Hide()
		--CampPVP2023_MessagePic_StartPK:Hide()
		this:Show()

	elseif( event == "UI_COMMAND" and tonumber(arg0) == 998429006  ) then
		if g_Timer > 0 then
			KillTimer("CampPVP2023_MessagePic_Timer()")
		end
		g_Timer = 3
	
		SetTimer("CampPVP2023_MessagePic","CampPVP2023_MessagePic_Timer()", 1*1000)
		CampPVP2023_MessagePic_Start:Hide()
		CampPVP2023_MessagePic_End:Show()
		--CampPVP2023_MessagePic_StartPK:Hide()
		this:Show()
	-- elseif( event == "UI_COMMAND" and tonumber(arg0) == 88894414  ) then
		-- if g_Timer > 0 then
			-- KillTimer("CampPVP2023_MessagePic_Timer()")
		-- end
		-- g_Timer = 3
	
		-- SetTimer("CampPVP2023_MessagePic","CampPVP2023_MessagePic_Timer()", 1*1000)
		-- CampPVP2023_MessagePic_Start:Hide()
		-- CampPVP2023_MessagePic_End:Hide()
		-- CampPVP2023_MessagePic_StartPK:Show()
		-- this:Show()
	elseif (event == "SCENE_TRANSED") then
		this:Hide()
	end

end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function CampPVP2023_MessagePic_ResetPos()
	CampPVP2023_MessagePic_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	CampPVP2023_MessagePic_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end

function CampPVP2023_MessagePic_Timer()
	g_Timer = g_Timer - 1 
	if g_Timer == 0 then
		KillTimer("CampPVP2023_MessagePic_Timer()")
		this:Hide()
	end
end
-- th§t th¶i trß¾c

function CampPVP2023_CountDown_PreLoad()
	 this:RegisterEvent("UI_COMMAND")
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("SCENE_TRANSED",false)
end
local g_Timer = -1
function CampPVP2023_CountDown_OnLoad()
	g_Timer = 5
	CampPVP2023_CountDown_Animate:Play(false)
end

function CampPVP2023_CountDown_OnEvent(event)

	if event == "UI_COMMAND" then
	    if tonumber(arg0) ~= 998429001 then
	        return
	    end
		g_Timer = 5
		SetTimer("CampPVP2023_CountDown","CampPVP2023_CountDown_Timer()", 1*1000)
		CampPVP2023_CountDown_Animate:Play(true)
		this:Show()
	elseif (event == "SCENE_TRANSED") then
		this:Hide()
	end
end

function CampPVP2023_CountDown_Timer()
	g_Timer = g_Timer - 1 
	if g_Timer <= 0 then
		KillTimer("CampPVP2023_CountDown_Timer()")
		PushEvent("UI_COMMAND",998429002)
	end
	-- --PushDebugMessage(g_Timer)
	-- if g_Timer == 0 then
		-- KillTimer("CampPVP2023_CountDown_Timer()")
		-- CampPVP2023_CountDown_Animate:Play(false)
		-- Clear_XSCRIPT();
			-- Set_XSCRIPT_Function_Name("Boom")
			-- Set_XSCRIPT_ScriptID( 888944)
			-- Set_XSCRIPT_ParamCount(0)
		-- Send_XSCRIPT();
		-- this:Hide()
	-- end
end
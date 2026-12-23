--´º½ÚÓ¦¾°

---------------------------------------------------------------------------
local g_Controls = {};									-- ¿Ø¼þ
local g_Position = "{{0.500000,-351.000000},{0.500000,-237.000000}}";
local g_StartTime = 20240125
local g_EndTime = 20240208
---------------------------------------------------------------------------


--*********************************
-- PreLoad
--*********************************
function SpringFestival_Activity_PreLoad()
	this : RegisterEvent( "UI_COMMAND" );					-- UI_COMMAND
	this : RegisterEvent( "VIEW_RESOLUTION_CHANGED", false );		-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this : RegisterEvent( "HIDE_ON_SCENE_TRANSED", false );		-- Àë¿ª³¡¾°
	this : RegisterEvent( "ADJEST_UI_POS" , false);
end


--*********************************
-- OnLoad
--*********************************
function SpringFestival_Activity_OnLoad()
	g_Controls = {
		-- ¿ò¼Ü
		Framework = SpringFestival_Activity_Frame_BK;

		Button = SpringFestival_Activity_GoBtn;
	};
end


--*********************************
-- OnEvent
--*********************************
function SpringFestival_Activity_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 88887302) then
		SpringFestival_Activity_OnShow()
	elseif ( event == "VIEW_RESOLUTION_CHANGED" ) then
		-- »Ö¸´Ä¬ÈÏÎ»ÖÃ
		g_Controls.Framework:SetProperty( "UnifiedPosition", g_Position );
	elseif	(event == "ADJEST_UI_POS" ) then
		-- »Ö¸´Ä¬ÈÏÎ»ÖÃ
		g_Controls.Framework:SetProperty( "UnifiedPosition", g_Position );
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		this:Hide();
	end
end


--*********************************
-- Çå¿Õ¿Ø¼þ
--*********************************
function SpringFestival_Activity_CleanupUIControls()
	SetDefaultMouse()
	g_position = 1
end


--*********************************
-- ÏÔÊ¾
--*********************************
function SpringFestival_Activity_OnShow()
	this:Show()
end

function SpringFestival_Activity_OnHide()
	this:Hide()
end

function SpringFestival_Activity_ShowHelp()
	PushEvent("CCSHOP_HELP", 142)
end

function SpringFestival_Activity_Goto()
	
	local curDay = DataPool:GetServerDayTime()
	if curDay < g_StartTime or curDay > g_EndTime then
		PushDebugMessage("#{CJYJ_211203_173}")
		return
	end

	local nLevel = Player:GetLevel();
	if nLevel < 30 then
		PushDebugMessage("#{CJYJ_211203_174}")
		return
	end

	local bRet = AutoRuntoTargetExWithName(237, 337, 0, "Tr¥n Ho¢ng Häi")
	if 0 == bRet then
		PushDebugMessage("Không th¬ tñ tìm ðß¶ng")
		return
	end
	SpringFestival_Activity_OnHide()
end
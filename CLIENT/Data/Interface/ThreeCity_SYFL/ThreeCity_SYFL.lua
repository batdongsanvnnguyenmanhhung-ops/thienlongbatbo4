local g_UnifiedPosition = ""
local g_SceneId = 0
local g_PosX = 0
local g_PosZ = 0
local g_Time = 0
local g_SourceName = ""
local g_SceneName = ""
--===============================================
-- OnLoad()
--===============================================
function ThreeCity_SYFL_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("ADJEST_UI_POS", false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED", false)
	this:RegisterEvent( "HIDE_ON_SCENE_TRANSED" , false);		-- ????
end

function ThreeCity_SYFL_OnLoad()

	g_UnifiedPosition = ThreeCity_SYFL_Frame:GetProperty("UnifiedPosition")

end

--===============================================
-- OnEvent
--===============================================
function ThreeCity_SYFL_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 20221110) then 
	
		g_SourceName,g_SceneId,g_PosX,g_PosZ,g_Time = DataPool:LuaFnGetChuanSong()

		-- g_SourceName = Get_XParam_STR(0);
		g_SceneName =  GetSceneNameByResID(tonumber(g_SceneId));
		ThreeCity_SYFL_UpdateFrame()
		this:Show()

	elseif (event == "ADJEST_UI_POS" ) then
		ThreeCity_SYFL_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ThreeCity_SYFL_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		ThreeCity_SYFL_CloseWindow()
	end
end

function ThreeCity_SYFL_UpdateFrame()
	
	
	local str = string.format("    #G%s#cfff263ðang · g÷i v« các hÕ ði trß¾c #G%s#cfff263, các hÕ khä ði trß¾c. #r    #Gchú ý: Vßþt qua 30s vçn chßa làm ra quyªt ð¸nh s¨ hüy bö truy«n t¯ng.", g_SourceName, g_SceneName)
	ThreeCity_SYFL_Info:SetText(str)
	ThreeCity_SYFL_SJ:SetProperty("Timer",tostring( 30 ));

end

function ThreeCity_SYFL_OK_Clicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("Trans")
		Set_XSCRIPT_ScriptID(998203)
		Set_XSCRIPT_Parameter(0, g_SceneId)
		Set_XSCRIPT_Parameter(1, g_PosX)
		Set_XSCRIPT_Parameter(2, g_PosZ)
		Set_XSCRIPT_Parameter(3, g_Time)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()

	ThreeCity_SYFL_CloseWindow()
end

function ThreeCity_SYFL_CloseWindow()
	g_SceneId = 0
	g_PosX = 0
	g_PosZ = 0
	g_SourceName = ""
	g_SceneName = ""
	this:Hide()
end

function ThreeCity_SYFL_ResetPos()
	ThreeCity_SYFL_Frame:SetProperty("UnifiedPosition", g_UnifiedPosition);
end

function ThreeCity_SYFL_TimeToZero()

	ThreeCity_SYFL_CloseWindow()
end
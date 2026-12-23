
--!!!reloadscript =NewExterior_PlanSetting
local g_NewExterior_PlanSetting_UnifiedPosition = ""

local g_NewExterior_PlanSetting_FangAn_Max = 5
local g_PlanSetting_CurSelShareStyleIdx = 0

local g_PlanSetting_CurName = ""

--===============================================
-- OnLoad()
--===============================================
function NewExterior_PlanSetting_PreLoad()

	this:RegisterEvent("SET_SHARESTYLE_NAME");
	
	this:RegisterEvent("ON_SCENE_TRANS",false)
	this:RegisterEvent("ON_SERVER_TRANS",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)

	this:RegisterEvent("ADJEST_UI_POS",false)	
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("UI_COMMAND")
	
end

function NewExterior_PlanSetting_OnLoad()

	g_NewExterior_PlanSetting_UnifiedPosition = NewExterior_PlanSetting_Frame:GetProperty("UnifiedPosition")
	
end

--===============================================
-- OnEvent()
--===============================================
function NewExterior_PlanSetting_OnEvent( event )
	if event == "SET_SHARESTYLE_NAME" then
		if arg0 and tonumber(arg0) > 0 and tonumber(arg0) <= g_NewExterior_PlanSetting_FangAn_Max then
		
			g_PlanSetting_CurSelShareStyleIdx = tonumber(arg0)
			
			NewExterior_PlanSetting_OnShow()
			
		else
		
			NewExterior_PlanSetting_CloseClick()
			
		end
	end
	
	if event == "ON_SCENE_TRANS" or event == "ON_SERVER_TRANS" or event == "HIDE_ON_SCENE_TRANSED" then
	
		NewExterior_PlanSetting_CloseClick()
		return
	end

	if ( event == "UI_COMMAND" and tonumber(arg0) == 80081701 ) then
		if this:IsVisible() then
			NewExterior_PlanSetting_CloseClick()
			return
		end
	end
	
	-- trò ch½i cØa s± nhö ğã xäy ra biªn hóa  or trò ch½i nh§n thÑc ğã xäy ra biªn hóa
	if event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		NewExterior_PlanSetting_Frame_On_ResetPos()	
		return 
	end
	
end

function NewExterior_PlanSetting_OnShow()

	g_PlanSetting_CurName = Exterior:LuaFnGetExteriorShareInfo(g_PlanSetting_CurSelShareStyleIdx-1, "NAME")
	NewExterior_PlanSetting_Price_NameText:SetText(g_PlanSetting_CurName)

	NewExterior_PlanSetting_InputName:SetText("Dài nh¤t 12 cái tñ phù")
	NewExterior_PlanSetting_InputName:SetProperty("DefaultEditBox", "True");
	NewExterior_PlanSetting_InputName:SetSelected(0, -1)
		
	this:Show()
	
end

--esc
function NewExterior_PlanSetting_OnHidden()

	NewExterior_PlanSetting_InputName:SetProperty("DefaultEditBox", "False");
	
end

function NewExterior_PlanSetting_CloseClick()
	this:Hide()
end

function NewExterior_PlanSetting_OnMouseClick()

	NewExterior_PlanSetting_InputName:SetSelected(0,-1)	
	
end

function NewExterior_PlanSetting_ClickOK()

	local name = NewExterior_PlanSetting_InputName:GetText()	
	if name == nil or name == "" then
		PushDebugMessage("Các hÕ không có bÕi nh§p Tân tên")
		return
	end
	
	if g_PlanSetting_CurName == name then
		PushDebugMessage("Tên gi¯ng nhau")
		return
	end

	Exterior:LuaFnSetExteriorShareName(g_PlanSetting_CurSelShareStyleIdx-1, name)
	
end

function NewExterior_PlanSetting_Frame_On_ResetPos()

	NewExterior_PlanSetting_Frame:SetProperty("UnifiedPosition", g_PlanSetting_Frame_UnifiedPosition)
  
end

--!!!reloadscript =NewExterior_PlanSetting
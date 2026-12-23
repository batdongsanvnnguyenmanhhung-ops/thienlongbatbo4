local g_unifiedposistion

function NoDiffMatch_Camera_Tiny_PreLoad()
	this:RegisterEvent("ZBS_GMVISABLE_TINYSHOW")
	this:RegisterEvent("ZBS_GMVISABLE_SHOW",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function NoDiffMatch_Camera_Tiny_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_unifiedposistion	= NoDiffMatch_Camera_Tiny_Frame:GetProperty("UnifiedPosition")

end

function NoDiffMatch_Camera_Tiny_OnEvent(event)
	if( event == "ZBS_GMVISABLE_TINYSHOW" ) then
		NoDiffMatch_Camera_Tiny_OnShow()
	elseif( event == "ADJEST_UI_POS" ) then
		NoDiffMatch_Camera_Tiny_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED") then
		NoDiffMatch_Camera_Tiny_ResetPos()
	elseif( event == "HIDE_ON_SCENE_TRANSED" ) then
		NoDiffMatch_Camera_Tiny_Close()
	elseif( event == "ZBS_GMVISABLE_SHOW" ) then
		this:Hide()
	end
end

function NoDiffMatch_Camera_Tiny_OnShow()
	this:Show()
end

function NoDiffMatch_Camera_Tiny_Close()
	ZBS:CancelGMWatch()
	this:Hide()
end
--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function NoDiffMatch_Camera_Tiny_ResetPos()
	NoDiffMatch_Camera_Tiny_Frame:SetProperty("UnifiedPosition", g_unifiedposistion)
end
--================================================

function NoDiffMatch_Camera_Tiny_OnShowNormalUI()
	this:Hide()
	PushEvent( "ZBS_GMVISABLE_SHOW" )
end
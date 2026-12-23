-- ngß¶i ch½i huyªt ði«u vi tích phân UI nhö nh¤t hoá UI
local g_unifiedposistion

function NoDiffMatch_Score_Tiny_PreLoad()
	this:RegisterEvent("ZBS_BATTLE_TINYSHOW",true)
	this:RegisterEvent("ZBS_BATTLE_SHOW",false)
	this:RegisterEvent("ZBS_BATTLE_RESULT",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function NoDiffMatch_Score_Tiny_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_unifiedposistion	= NoDiffMatch_Score_Tiny_Frame:GetProperty("UnifiedPosition")
end

function NoDiffMatch_Score_Tiny_OnEvent(event)

	if event == "ZBS_BATTLE_TINYSHOW" then
		NoDiffMatch_Score_Tiny_OnShow()
	elseif( event == "ADJEST_UI_POS" ) then
		NoDiffMatch_Score_Tiny_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED") then
		NoDiffMatch_Score_Tiny_ResetPos()
	elseif( event == "HIDE_ON_SCENE_TRANSED" ) then
		this:Hide()
	elseif( event == "ZBS_BATTLE_SHOW" ) then
		this:Hide()
	elseif( event == "ZBS_BATTLE_RESULT" ) then
		this:Hide()
	end
end

function NoDiffMatch_Score_Tiny_OnShow()
	this:Show()
end

function NoDiffMatch_Score_Tiny_ResetPos()
	NoDiffMatch_Score_Tiny_Frame:SetProperty("UnifiedPosition", g_unifiedposistion)
end

function NoDiffMatch_Score_Tiny_OnShowNormalUI()
	this:Hide()
	PushEvent( "ZBS_BATTLE_SHOW" )
end
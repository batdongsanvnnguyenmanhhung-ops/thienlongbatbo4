local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;


function HuaShanLunJian_FightMini_PreLoad()

	--this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("BWTROOPS_SHOW_MINI_BOX")
	this:RegisterEvent("BWTROOPS_COPYDATA_FIRST_TIME")
	this:RegisterEvent("BWTROOPS_RESULT_SHOW",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function HuaShanLunJian_FightMini_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_Frame_UnifiedXPosition	= HuaShanLunJian_FightMini_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition	= HuaShanLunJian_FightMini_Frame:GetProperty("UnifiedYPosition");
end

function HuaShanLunJian_FightMini_OnEvent(event)

	if( event == "ADJEST_UI_POS" ) then
		HuaShanLunJian_FightMini_ResetPos()

	--elseif( event == "HIDE_ON_SCENE_TRANSED" ) then
	--	this:Hide();
	elseif( event == "BWTROOPS_SHOW_MINI_BOX" ) then
		this:Show();
	elseif(event == "BWTROOPS_COPYDATA_FIRST_TIME"	) then
		--cam ðoan hai cái UIlà bài xích nhau bi¬u hi®n Ðích.
		if (this:IsVisible())  then
			this:Hide()
		end
	elseif(event == "BWTROOPS_RESULT_SHOW")	 then
		if (this:IsVisible())  then
			HuaShanLunJian_FightMini_OnShowNormalUI()
		end
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide()
	end
	
end

function HuaShanLunJian_FightMini_ResetPos()

	HuaShanLunJian_FightMini_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	HuaShanLunJian_FightMini_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);

end

function HuaShanLunJian_FightMini_OnShowNormalUI()
	this:Hide()
	PushEvent( "BWTROOPS_SHOW_FULLDATA_BOX" )
end
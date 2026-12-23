--bang phái chiªn tranh m£t biên
local g_ConfraternityWar_Frame_UnifiedPosition;

function ConfraternityWar_PreLoad()
	this:RegisterEvent("UI_COMMAND");

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")			
end

function ConfraternityWar_OnLoad()
	g_ConfraternityWar_Frame_UnifiedPosition=ConfraternityWar_Frame:GetProperty("UnifiedPosition");
end

function ConfraternityWar_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 20081010 ) then
		this:Show()
	end
		-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		ConfraternityWar_Frame_On_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ConfraternityWar_Frame_On_ResetPos()
	end
end

function ConfraternityWar_XuanZhan_Click()
	City:AskEnemyList(0);
	this:Hide();
	Guild:CloseKickGuildBox();
end

function ConfraternityWar_Zhnegtao_Click()
	City:AskBattleList(0);
	this:Hide();
	Guild:CloseKickGuildBox();
end


--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function ConfraternityWar_Frame_On_ResetPos()
  ConfraternityWar_Frame:SetProperty("UnifiedPosition", g_ConfraternityWar_Frame_UnifiedPosition);
end
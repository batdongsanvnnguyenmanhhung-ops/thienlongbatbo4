
local g_ConfraternityTiaozhan_Frame_UnifiedPosition;
--bang phái chinh phÕt nh§n khiêu chiªn m£t biên

function ConfraternityTiaozhan_PreLoad()
	this:RegisterEvent("GUILD_SHOW_TIAOZHAN");

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")			
end

function ConfraternityTiaozhan_OnLoad()
	g_ConfraternityTiaozhan_Frame_UnifiedPosition=ConfraternityTiaozhan_Frame:GetProperty("UnifiedPosition");
end

function ConfraternityTiaozhan_OnEvent(event)
	if ( event == "GUILD_SHOW_TIAOZHAN") then
		local guildName = City : GetAttackGuildName();
		if(guildName == nil) then
			return;
		end
		ConfraternityTiaozhan_Text : SetText(guildName.."#{BHXZ_081103_09}");
		this:Show()
	end
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		ConfraternityTiaozhan_Frame_On_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ConfraternityTiaozhan_Frame_On_ResetPos()
	end
end

function ConfraternityTiaozhan_InitDlg()
	
end

function ConfraternityTiaozhan_Help()
	
end

function ConfraternityTiaozhan_Accept_Click()
	City:ReponseGuildBattle(1);	
	this:Hide();
end

function ConfraternityTiaozhan_Refuse_Click()
	City:ReponseGuildBattle(0);
	this:Hide();
end


--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function ConfraternityTiaozhan_Frame_On_ResetPos()
  ConfraternityTiaozhan_Frame:SetProperty("UnifiedPosition", g_ConfraternityTiaozhan_Frame_UnifiedPosition);
end
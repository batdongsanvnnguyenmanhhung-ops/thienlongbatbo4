------------------------------------
-- 2022trân thú dñ nhi®t  hoÕt ðµng
-- thß tín m£t biên -ti«n tñ nhi®m vø dùng
------------------------------------

local g_Frame_UnifiedPosition

local g_ZhenShou_YuRe_SceneId = 2
local g_ZhenShou_YuRe_PosX = 265
local g_ZhenShou_YuRe_PosZ = 129
local g_ZhenShou_YuRe_Name = "Vân Phiêu Phiêu"

--================================================
-- PreLoad()
--================================================
function ZhenShou_YuRe_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")	
	this:RegisterEvent("PLAYER_LEAVE_WORLD");	
end

--================================================
-- OnLoad()
--================================================
function ZhenShou_YuRe_OnLoad()
	g_Frame_UnifiedPosition = ZhenShou_YuRe_Frame:GetProperty("UnifiedPosition");
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function ZhenShou_YuRe_ResetPos()
	ZhenShou_YuRe_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition);
end

--================================================
-- OnEvent()
--================================================
function ZhenShou_YuRe_OnEvent(event)
	if ( event == "UI_COMMAND" ) then
		local num = tonumber(arg0)
		if num == 89306902 then
			this:Show()
		elseif num == 89306401 then
			AutoRuntoTargetExWithName(g_ZhenShou_YuRe_PosX, g_ZhenShou_YuRe_PosZ, g_ZhenShou_YuRe_SceneId, g_ZhenShou_YuRe_Name)
		end		
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		ZhenShou_YuRe_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ZhenShou_YuRe_ResetPos()
	elseif (event == "PLAYER_LEAVE_WORLD" and this:IsVisible()) then
		ZhenShou_YuRe_OnHiden()
	end
end

--================================================
-- ðóng cØa m£t biên
--================================================
function ZhenShou_YuRe_OnHiden()
	this:Hide()
end

--================================================
-- ði¬m ðánh ði trß¾c
--================================================
function ZhenShou_YuRe_Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnAccept")
		Set_XSCRIPT_ScriptID(893064)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	ZhenShou_YuRe_OnHiden()
end
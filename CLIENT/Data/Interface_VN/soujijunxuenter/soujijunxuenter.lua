local g_SoujijunxuEnter_Frame_UnifiedXPosition
local g_SoujijunxuEnter_Frame_UnifiedYPosition

--Ô¤¼ÓÔØº¯Êı£¬¿ÉÒÔ¶øÇÒÖ»ÄÜÔÚÕâÀï×¢²á½Å±¾¹ØĞÄµÄÊÂ¼ş
function SoujijunxuEnter_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
end

--¼ÓÔØ´°¿ÚµÄÊ±ºòµ÷ÓÃµÄº¯Êı£¬¼ÓÔØ´°¿ÚÊ±µ÷ÓÃÒ»´Î
function SoujijunxuEnter_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_SoujijunxuEnter_Frame_UnifiedXPosition	= SoujijunxuEnter_Frame_BK:GetProperty("UnifiedXPosition");
	g_SoujijunxuEnter_Frame_UnifiedYPosition	= SoujijunxuEnter_Frame_BK:GetProperty("UnifiedYPosition");

end

--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function SoujijunxuEnter_ResetPos()
	SoujijunxuEnter_Frame_BK:SetProperty("UnifiedXPosition", g_SoujijunxuEnter_Frame_UnifiedXPosition);
	SoujijunxuEnter_Frame_BK:SetProperty("UnifiedYPosition", g_SoujijunxuEnter_Frame_UnifiedYPosition);
end


--ÏìÓ¦ÊÂ¼şµÄº¯Êı£¬µ±×¢²áµÄÊÂ¼ş·¢ÉúÊ±»áµ÷ÓÃµÄº¯Êı
function SoujijunxuEnter_OnEvent(event)
	if event == "UI_COMMAND" and tonumber( arg0 ) == 99823501 then
	--´ò¿ª½çÃæ
		SoujijunxuEnter_Show()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 99823502 then
	--Ç°ÍùÑ°Â·
		AutoRuntoTargetExWithName(311, 269, 0, "Khß½ng Dø Minh")
		SoujijunxuEnter_Close()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		SoujijunxuEnter_OnHide()
	elseif event == "ADJEST_UI_POS" then
		SoujijunxuEnter_ResetPos()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		SoujijunxuEnter_ResetPos()
	end
end

--ÏÔÊ¾UI
function SoujijunxuEnter_Show()

	this:Show()
end

--Òş²ØUI
function SoujijunxuEnter_OnHide()
	this:Hide()
end

function SoujijunxuEnter_Hide()
	this:Hide()
end

--¹Ø±Õ½çÃæ
function SoujijunxuEnter_Close()
	this:Hide()
end

function SoujijunxuEnter_ShowHelp()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("AskHelp")
		Set_XSCRIPT_ScriptID(998235)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function SoujijunxuEnter_Goto()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnJoinInActivity")
		Set_XSCRIPT_ScriptID(998235)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end



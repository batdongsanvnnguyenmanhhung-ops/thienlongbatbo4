local g_Frame_UnifiedPosition

--=========
-- PreLoad()
--=========
function ShouHunGuideLetter_PreLoad()

	this:RegisterEvent("UI_COMMAND",true)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--???????
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("ADJEST_UI_POS",false)

end

--=========
-- OnLoad()
--=========
function ShouHunGuideLetter_OnLoad()

	g_Frame_UnifiedPosition = ShouHunGuideLetter_Frame:GetProperty("UnifiedPosition")
	
end

--=========
-- Event
--=========
function ShouHunGuideLetter_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 8930401 then

		local param = Get_XParam_INT(0)
		if param == 1 then
			--Tá Khai m£t biên
			this:Show()
		elseif param == 2 then
			--tñ ðµng tìm ðß¶ng: Tìm npc
			ShouHunGuideLetter_GoToFindNpc()
			--ðóng cØa m£t biên
			ShouHunGuideLetter_OnHiden()			
		elseif param == 3 then
			--ðóng cØa m£t biên
			ShouHunGuideLetter_OnHiden()
		elseif param == 4 then
			--Tá Khai trân thú m£t biên
			PushEvent("TOGLE_PET_PAGE", -1)
		end

	elseif event == "HIDE_ON_SCENE_TRANSED" then

		ShouHunGuideLetter_OnHiden()

	elseif event == "VIEW_RESOLUTION_CHANGED" then

		ShouHunGuideLetter_ResetPos()

	elseif event == "ADJEST_UI_POS" then

		ShouHunGuideLetter_ResetPos()
	
	end

end

--ði¬m ðánh: Ði trß¾c serverphán ðoán, hay không có th¬ tìm ðß¶ng tìm npc
function ShouHunGuideLetter_Clicked()

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OpenUI");
		Set_XSCRIPT_ScriptID(893040);
		Set_XSCRIPT_Parameter(0, 2);
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
	
end

--hß·ng Ñng: Thông qua serverphán ðoán, có th¬ tìm ðß¶ng tìm npc
function ShouHunGuideLetter_GoToFindNpc()
	
	AutoRuntoTargetExWithName(265, 128, 2, "Vân Phiêu Phiêu")
	
end

--ði«u chïnh: M£t biên v¸ trí
function ShouHunGuideLetter_ResetPos()

	ShouHunGuideLetter_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)

end

--ðóng cØa: M£t biên
function ShouHunGuideLetter_OnHiden()
	this:Hide()
end

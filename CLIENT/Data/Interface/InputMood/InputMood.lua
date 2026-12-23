local g_InputMood_Frame_UnifiedPosition
--===============================================
-- OnLoad
--===============================================
function InputMood_PreLoad()
	this:RegisterEvent("MOOD_SET")
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function InputMood_OnLoad()
	g_InputMood_Frame_UnifiedPosition=InputMood_Frame:GetProperty("UnifiedPosition")
end

--===============================================
-- OnEvent
--===============================================
function InputMood_OnEvent(event)
	if event == "MOOD_SET" then
		InputMood_Input:SetText("")
		this:Show()
		InputMood_Input:SetProperty("DefaultEditBox", "True")
		InputMood_Input:SetText(DataPool:GetMood())
		InputMood_Input:SetSelected(0, -1)
		
	elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		InputMood_Frame_On_ResetPos()
	end
end

--===============================================
-- xác ð¸nh
--===============================================
function InputMood_EventOK()
	local strMood = InputMood_Input:GetText()
	if strMood == "" then 
		PushDebugMessage("#{KDHYYH_211025_50}")
		return
	end
	DataPool:SetMood(strMood)
	this:Hide()
end
function InputMood_ShowMood_Clicked()
	-- local strMood = InputMood_Input:GetText();
	-- if( strMood == "" ) then 
		-- PushDebugMessage("tâm tình không th¬ Vi Không");
		-- return;
	-- end
	-- DataPool:SetMood( strMood );
	-- Friend:ViewFeel();
end

--===============================================
-- hüy bö
--===============================================
function InputMood_EventCancel()
	this:Hide()
end

--===============================================
-- ðóng cØa tñ ðµng ch¤p hành
--===============================================
function InputMood_OnHiden()
	InputMood_Input:SetProperty("DefaultEditBox", "False")
end

function InputMood_Frame_On_ResetPos()
  InputMood_Frame:SetProperty("UnifiedPosition", g_InputMood_Frame_UnifiedPosition)
end

--bi¬u hi®n tâm tình cüa mình
function InputMood_ViewMood_Clicked()
	Friend:ViewFeel()
end

--thØ tiêu tiªn vào cái nút
function InputMood_ViewMood_MouseEnter()
	--bi¬u hi®n tooltips
	if Friend:IsMoodInHead() == 1 then
		InputMood_ViewMood:SetToolTip("#{KDHYYH_211025_46}")
	else
		InputMood_ViewMood:SetToolTip("#{KDHYYH_211025_47}")
	end
end
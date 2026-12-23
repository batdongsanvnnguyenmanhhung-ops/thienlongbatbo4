-- ×Ü¾öÈüGM±ÈÈü²Ù×÷½çÃæ
--
local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;

function BT_GMRecord_PreLoad()

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function BT_GMRecord_InitData()
	BT_GMRecord_Input1:SetText("")
	BT_GMRecord_Input2:SetText("")
	BT_GMRecord_ComboList:ResetList();
	BT_GMRecord_ComboList:AddTextItem("", 0);
	BT_GMRecord_ComboList:AddTextItem("Tranh Bá 1", 1);
	BT_GMRecord_ComboList:AddTextItem("Tranh Bá 2", 2);
	BT_GMRecord_ComboList:AddTextItem("Tranh Bá 3", 3);
	BT_GMRecord_ComboList:AddTextItem("Tranh Bá 4", 4);
	BT_GMRecord_ComboList:AddTextItem("Tr§n Tranh Bá S¯ 5", 5);
	BT_GMRecord_ComboList:AddTextItem("Tr§n Tranh Bá S¯ 6", 6);
	BT_GMRecord_ComboList:AddTextItem("Tr§n Tranh Bá S¯ 7", 7);
	BT_GMRecord_ComboList:AddTextItem("Tr§n Tranh Bá S¯ 8", 8);
	BT_GMRecord_ComboList:AddTextItem("Tr§n Tranh Bá S¯ 9", 9);
	BT_GMRecord_ComboList:AddTextItem("Tr§n Tranh Bá S¯ 10", 10);
	
	BT_GMRecord_ComboList:AddTextItem("Khu Tranh Bá S¯ 11", 11);
	BT_GMRecord_ComboList:AddTextItem("Khu Tranh Bá S¯ 12", 12);
	BT_GMRecord_ComboList:AddTextItem("Khu Tranh Bá S¯ 13", 13);
	BT_GMRecord_ComboList:AddTextItem("Khu Tranh Bá S¯ 14", 14);
	BT_GMRecord_ComboList:AddTextItem("Khu Tranh Bá S¯ 15", 15);
	BT_GMRecord_ComboList:AddTextItem("Khu Tranh Bá S¯ 16", 16);
	BT_GMRecord_ComboList:AddTextItem("Khu Tranh Bá S¯ 17", 17);
	BT_GMRecord_ComboList:AddTextItem("Khu Tranh Bá S¯ 18", 18);
	BT_GMRecord_ComboList:AddTextItem("Khu Tranh Bá S¯ 19", 19);
	BT_GMRecord_ComboList:AddTextItem("Khu Tranh Bá S¯ 20", 20);
	
	BT_GMRecord_ComboList:SetCurrentSelect(0);
end

function BT_GMRecord_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_Frame_UnifiedXPosition	= BT_GMRecord_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition	= BT_GMRecord_Frame:GetProperty("UnifiedYPosition");

end

function BT_GMRecord_OnEvent(event)

	if( event == "ADJEST_UI_POS" ) then
		BT_GMRecord_ResetPos()
		
	elseif( event == "VIEW_RESOLUTION_CHANGED") then
		BT_GMRecord_ResetPos()
		
	elseif( event == "HIDE_ON_SCENE_TRANSED" ) then
		BT_GMRecord_Close_Clicked()
		
	elseif (event == "UI_COMMAND") then
		if tonumber(arg0) == 29151401 then
			BT_GMRecord_InitData()
			this:Show()
		end
	end
end
--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function BT_GMRecord_ResetPos()
	BT_GMRecord_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	BT_GMRecord_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end

function BT_GMRecord_Submit_Clicked()

	local nWTeamA_ID = BT_GMRecord_Input1:GetText()
	local nWTeamB_ID = BT_GMRecord_Input2:GetText()

	if nWTeamA_ID == nil or nWTeamB_ID == nil or nWTeamA_ID == "" or nWTeamB_ID == "" then
		PushDebugMessage("ID tr§n ð¤u 2 phe không ðßþc ð¬ tr¯ng")
		return
	end

	if tonumber(nWTeamA_ID) == nil or tonumber(nWTeamB_ID) == nil then
		PushDebugMessage("ID tr§n ð¤u 2 phe phäi là s¯")
		return
	end

	local __txt, idx = BT_GMRecord_ComboList:GetCurrentSelect();
	if idx <= 0 then
		PushDebugMessage("Hãy ch÷n tr§n ð¤u")
		return
	end

	--Ôö¼Ó½Ó¿Ú
	--±ÈÈü³¡µØ¡¢Ë«·½Õ½¶ÓID
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnSelectTwoTeamToBattleField")
		Set_XSCRIPT_ScriptID(291514)
		Set_XSCRIPT_Parameter(0, tonumber(nWTeamA_ID));
		Set_XSCRIPT_Parameter(1, tonumber(nWTeamB_ID));
		Set_XSCRIPT_Parameter(2, tonumber(idx));
		Set_XSCRIPT_ParamCount(3);
	Send_XSCRIPT()

	this:Hide()
end

function BT_GMRecord_Close_Clicked()
	BT_GMRecord_InitData()
	this:Hide()
end

function BT_GMRecord_SearchMode_Changed()

end

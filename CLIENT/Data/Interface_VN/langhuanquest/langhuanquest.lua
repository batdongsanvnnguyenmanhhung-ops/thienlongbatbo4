local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;
local g_Targetid = -1
local g_Object = -1
local objCared = -1


function LanghuanQuest_PreLoad()

	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	-- ´ò¿ª³ÇÕ½½á¹û½çÃæ
	this:RegisterEvent("OPEN_BATTLE_RESULT_UI")

	this:RegisterEvent("UI_COMMAND");

end

function LanghuanQuest_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_Frame_UnifiedXPosition	= LanghuanQuest_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition	= LanghuanQuest_Frame:GetProperty("UnifiedYPosition");


end

function LanghuanQuest_OnEvent(event)

	if( event == "ADJEST_UI_POS" ) then
		LanghuanQuest_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED") then
		LanghuanQuest_ResetPos()
	elseif( event == "HIDE_ON_SCENE_TRANSED" ) then
		this:Hide()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 89180204 then
		g_Targetid = Get_XParam_INT(0)

		objCared = -1;
		local tempID = Get_XParam_INT(0);
		objCared = DataPool : GetNPCIDByServerID(tempID);

		if objCared == -1 then
			PushDebugMessage("Dæ li®u b¤t thß¶ng, hãy thØ lÕi sau!")
			return
		end

		LanghuanQuest_BeginCareObject(objCared)

		this:Show()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 89180205 then
		this:Hide()
	end
--	elseif (event == "OPEN_BATTLE_RESULT_UI" ) then
--		if (this:IsVisible()) then
--			this:Hide()
--		else
--			KVKLeague_ChengZhan_JieGuo_RefreshData(  )
--			this:Show()
--		end
--	end
end



--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function LanghuanQuest_ResetPos()
	LanghuanQuest_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	LanghuanQuest_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end

--================================================
-- ¹Ø±Õµ±Ç°½çÃæ
--================================================
function LanghuanQuest_OnHiden()
	g_Targetid = -1
	g_Object = -1
	objCared = -1
	LanghuanQuest_StopCareObject()
	this:Hide()
end

function LanghuanQuest_Closed()
	this:Hide()
end

function LanghuanQuest_open_Clicked()
	-- Ö´ÐÐ½Å±¾
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SetMissionComplete" ); 		-- ½Å±¾ºÅ
		Set_XSCRIPT_ScriptID( 891802 );						-- ½Å±¾±àºÅ
	--	Set_XSCRIPT_ParamCount( 0 );						-- ²ÎÊý¸öÊý
		Set_XSCRIPT_Parameter(0,g_Targetid);
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT()

end

--=========================================================
--¿ªÊ¼¹ØÐÄNPC
--=========================================================
function LanghuanQuest_BeginCareObject(objCaredId)
	if g_Object ~= -1 then
		this:CareObject(objCaredId, 0, "LanghuanQuest");
	end
	g_Object = objCaredId
	this:CareObject(g_Object, 1, "LanghuanQuest")
end

--=========================================================
--Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function LanghuanQuest_StopCareObject()
	if g_Object ~= -1 then
		this:CareObject(g_Object, 0, "LanghuanQuest");
		g_Object = -1;
	end
end


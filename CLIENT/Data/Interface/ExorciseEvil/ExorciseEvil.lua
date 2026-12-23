-- m²i ngày /m²i Chu giªt quái kinh nghi®m
-- m£t biên k¸ch bän g¯c
--!!!reloadscript =ExorciseEvil
local g_ExorciseEvil_UnifiedPosition
local g_nScriptId = 999736
local g_nUICommandID = 99973601
local g_npcId = -1
local g_objCared = -1
local g_nKillMonsterCount = 0
local g_nKillMonsterCountWeekly = 0
local g_TotalExp = 0
local g_TaskTotalExpLimit = 99999999
--=========================================================
-- PreLoad
--=========================================================
function ExorciseEvil_PreLoad()
    this:RegisterEvent("UI_COMMAND", true) -- UI_COMMAND
    this:RegisterEvent("VIEW_RESOLUTION_CHANGED", false)
    this:RegisterEvent("ADJEST_UI_POS", false)
    this:RegisterEvent("HIDE_ON_SCENE_TRANSED", false) -- ????
end

--=========================================================
-- OnLoad
--=========================================================
function ExorciseEvil_OnLoad()
    g_ExorciseEvil_UnifiedPosition = ExorciseEvil_Frame:GetProperty("UnifiedPosition")
end

--=========================================================
-- OnEvent
--=========================================================
function ExorciseEvil_OnEvent(event)
    if event == "UI_COMMAND" and tonumber(arg0) == g_nUICommandID then
        -- 0  ðóng cØa, 1  Tá Khai, 2  näy sinh cái m¾i
        local nOpType = Get_XParam_INT(0)
		PushDebugMessage(""..nOpType);
        -- ðóng cØa m£t biên
        if nOpType == 0 then
            if this:IsVisible() then
                ExorciseEvil_OnClose()
            end
        end
        g_npcId = Get_XParam_INT(1)
        local objCared = DataPool:GetNPCIDByServerID(g_npcId)
        ExorciseEvil_BeginCareObject(objCared)
        -- Tá Khai m£t biên
        if nOpType == 1 then
            if this:IsVisible() then
                this:Hide()
            end
            ExorciseEvil_Reset()
            ExorciseEvil_ParamInit()
            ExorciseEvil_Update()
            this:Show()
            -- näy sinh cái m¾i
        elseif nOpType == 2 then
            ExorciseEvil_ParamInit()
            ExorciseEvil_Update()
        end
    elseif event == "VIEW_RESOLUTION_CHANGED" or event == "ADJEST_UI_POS" then
        ExorciseEvil_OnResetPos()
    elseif event == "HIDE_ON_SCENE_TRANSED" then
        --c¡t trß¶ng cänh ðóng cØa m£t biên
        ExorciseEvil_OnClose()
    end
end

--=========================================================
-- trùng trí m£t biên tham s¯ (v« linh)
--=========================================================
function ExorciseEvil_Reset()
    g_nKillMonsterCount = 0
    g_nKillMonsterCountWeekly = 0
    g_TotalExp = 0
end

--=========================================================
-- m£t biên tham s¯ m¾i b¡t ð¥u hoá
--=========================================================
function ExorciseEvil_ParamInit()
    g_nKillMonsterCount = Get_XParam_INT(2)
    g_nKillMonsterCountWeekly = Get_XParam_INT(3)
    g_TotalExp = Get_XParam_INT(4)
end

--=========================================================
-- m£t biên ð±i m¾i
--=========================================================
function ExorciseEvil_Update()
    local level = Player:GetLevel()
    -- ðïnh chóp vån tñ
    if level >= 110 then
        ExorciseEvil_Info:SetText("#{CJJY_250806_06}")
        ExorciseEvil_EXP_Up:Hide()
    else
        ExorciseEvil_Info:SetText(ScriptGlobal_Format("#{CJJY_250806_07}", level))
        ExorciseEvil_EXP_Up:Show()
    end
    -- thiªt trí giªt quái s±
    ExorciseEvil_KillNum_Day:SetText(ScriptGlobal_Format("#{CJJY_250806_15}", g_nKillMonsterCount))
    ExorciseEvil_KillNum_Week:SetText(ScriptGlobal_Format("#{CJJY_250806_16}", g_nKillMonsterCountWeekly))

    -- tiªn ðµ ði«u
    local st = math.floor(g_nKillMonsterCountWeekly / 700)
    if st == 20 then
        st = st - 1
    end
    ExorciseEvil_Reward1_Text:SetText(st * 700)
    ExorciseEvil_Reward2_Text:SetText((st + 1) * 700)
    local progress = g_nKillMonsterCountWeekly - 700 * st
    ExorciseEvil_Progress:SetProgress(progress, 700)

    
    local exp = 10000--DataPool:Lua_GetKillMonsterTaskExp(level)
    local tooltip = ScriptGlobal_Format("#{CJJY_250806_09}", level, exp)
    ExorciseEvil_KillNum_Week:SetToolTip(tooltip)
    ExorciseEvil_ProgressBK:SetToolTip(tooltip)
    ExorciseEvil_Progress:SetToolTip(tooltip)

    local expPoolLimit = 100--DataPool:Lua_GetKillMonsterTaskExpPoolLimit()
    ExorciseEvil_LevelBox_Text:SetText(ScriptGlobal_Format("#{CJJY_250806_19}", g_TotalExp, expPoolLimit))
end

--=========================================================
-- thu hoÕch giªt quái nhi®m vø kinh nghi®m
--=========================================================
function ExorciseEvil_LevelBox_Clicked()
    Clear_XSCRIPT()
    Set_XSCRIPT_Function_Name("GetRewardExp")
    Set_XSCRIPT_ScriptID(g_nScriptId)
    Set_XSCRIPT_ParamCount(0)

    Send_XSCRIPT()
end

--=========================================================
-- ðóng cØa m£t biên
--=========================================================
function ExorciseEvil_OnClose()
    this:Hide()
end

--=========================================================
-- giªt quái thu hoÕch trþ giúp
--=========================================================
function ExorciseEvil_Help_Clicked()
    PushEvent("QUEST_HELPINFO", "#{CJJY_250806_04}")
end

--=========================================================
-- m£t biên che d¤u
--=========================================================
function ExorciseEvil_OnHiden()
    ExorciseEvil_StopCareObject()
    this:Hide()
end

--=========================================================
-- m£t biên trùng trí
--=========================================================
function ExorciseEvil_OnResetPos()
    ExorciseEvil_Frame:SetProperty("UnifiedPosition", g_ExorciseEvil_UnifiedPosition)
end

--=========================================================
--b¡t ð¥u quan tâm NPC
--=========================================================
function ExorciseEvil_BeginCareObject(objCaredId)
    if g_objCared ~= -1 then
        this:CareObject(objCaredId, 0, "ExorciseEvil");
    end
    g_objCared = objCaredId
    this:CareObject(g_objCared, 1, "ExorciseEvil")
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function ExorciseEvil_StopCareObject()
    if g_objCared ~= -1 then
        this:CareObject(g_objCared, 0, "ExorciseEvil");
        g_objCared = -1
    end
end
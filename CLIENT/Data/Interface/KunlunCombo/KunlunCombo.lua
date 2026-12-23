-- Seven independent combo timers; shortcut swaps are native packet1090.
local g_Families = {}
local g_Revision = 0
local g_Timer = false
local g_Rows = {}
function KunlunCombo_PreLoad()
    this:RegisterEvent("UI_COMMAND", true)
end
function KunlunCombo_OnLoad()
    g_Rows = {KunlunCombo_Row1,KunlunCombo_Row2,KunlunCombo_Row3,KunlunCombo_Row4,KunlunCombo_Row5,KunlunCombo_Row6,KunlunCombo_Row7}
end
function KunlunCombo_Refresh()
    local active = false
    local now = OSAPI:GetTickCount()
    for i = 1, 7 do
        local f = g_Families[i]
        local label = ""
        if f ~= nil and f.stage > 0 then
            active = true
            local name = Player:GetSkillInfo(f.skill,"name") or "Côn Lôn"
            label = name
            if f.duration > 0 then
                local delta = now - f.start
                if delta < 0 then delta = delta + 4294967296 end
                local remain = math.max(0, f.duration-delta)
                label = label .. "  " .. string.format("%.1f",remain/1000) .. " giây"
            end
        end
        if g_Rows[i] ~= nil then g_Rows[i]:SetText(label) end
    end
    if active and Player:GetData("MEMPAI") == 16 then
        if not this:IsVisible() then this:Show() end
    else
        this:Hide()
        if g_Timer then KillTimer("KunlunCombo_Tick()") g_Timer = false end
    end
end
function KunlunCombo_Tick()
    KunlunCombo_Refresh()
end
function KunlunCombo_OnEvent(event)
    if event ~= "UI_COMMAND" then return end
    local cmd = tonumber(arg0)
    if cmd == 2026120522 then
        g_Families = {}
        g_Revision = tonumber(Get_XParam_INT(0)) or 0
        if g_Timer then KillTimer("KunlunCombo_Tick()") end
        g_Timer = false
        this:Hide()
        return
    end
    if cmd ~= 2026120521 then return end
    local family = tonumber(Get_XParam_INT(0))
    local stage = tonumber(Get_XParam_INT(1))
    local duration = tonumber(Get_XParam_INT(2))
    local revision = tonumber(Get_XParam_INT(3))
    local skill = tonumber(Get_XParam_INT(4))
    if family == nil or family < 0 or family > 6 or stage == nil or stage < 0 or stage > 4 or duration == nil or duration < 0 or revision == nil or revision <= g_Revision or skill == nil then return end
    g_Revision = revision
    g_Families[family+1] = {stage=stage,duration=duration,start=OSAPI:GetTickCount(),skill=skill}
    if not g_Timer then SetTimer("KunlunCombo","KunlunCombo_Tick()",100) g_Timer = true end
    KunlunCombo_Refresh()
end

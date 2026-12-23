--===================================================
-- loát che d¤u thuµc tính gmbên trong công cø v3. 0
-- tuyªt vû[q785055837] 2022-8-26 09: 33: 21
-- ßu hoá trùng c¤u bän cû - sØ døng tñ phù xuyªn truy«n phß½ng thÑc
--===================================================
-- phøc vø ðoan truy«n phß½ng thÑc:
--   BeginUICommand(sceneId)
-- uicommand_addstring(sceneid, "giá tr¸ 1, giá tr¸ 2, giá tr¸ 3, . . ., giá tr¸ 32")
--   EndUICommand(sceneId)
--   DispatchUICommand(sceneId, selfId, 20220902)
-- hµ khách ðoan tiªp thu:
-- get_xparam_str(0) -> "giá tr¸ 1, giá tr¸ 2, . . ., giá tr¸ 32"
-- split(str, ", ") -> {giá tr¸ 1, giá tr¸ 2, . . ., giá tr¸ 32}
--===================================================

local g_GameTools3_Frame_UnifiedPosition
local MenPaiId = -1

--===================================================
-- thuµc tính ph¯i trí bi¬u
-- trình tñ phäi cùng phøc vø ðoan hþp lÕi tiªp tñ phù xuyªn ðích trình tñ nh¤t trí!
-- {biên t§p khuông ðánh s¯, phøc vø ðoan ntype}
--===================================================
-- phøc vø ðoan mdexðÕi lßþng không ð±i tham khäo:
-- MDEX_MAX_HP=234  MDEX_STR=236  MDEX_SPR=237
-- MDEX_CON=238     MDEX_INT=239  MDEX_DEX=240
-- MDEX_WG=241      MDEX_NG=423   MDEX_WF=242
-- MDEX_NF=244      MDEX_HUIXINGONG=247  MDEX_HUIXINFANG=248
-- MDEX_ICE_ATTR=249    MDEX_FIRE_ATTR=250
-- MDEX_LIGHT_ATTR=251  MDEX_POSION_ATTR=252
-- MDEX_ICE_DEC=253     MDEX_FIRE_DEC=254
-- MDEX_LIGHT_DEC=255   MDEX_POSION_DEC=256
-- MDEX_ICE_SUB_DEC=257     MDEX_FIRE_SUB_DEC=258
-- MDEX_LIGHT_SUB_DEC=259   MDEX_POSION_SUB_DEC=260
-- MDEX_ICE_SUB_LIMIT=261   MDEX_FIRE_SUB_LIMIT=262
-- MDEX_LIGHT_SUB_LIMIT=263 MDEX_POSION_SUB_LIMIT=264
-- MDEX_HIT=246     MDEX_MISS=245
-- MDEX_CHUANCI_SH=266  MDEX_CHUANCI_JM=267
--===================================================
local ATTR_CONFIG = {
    {522, 44},  -- ??(MAX_HP)
    {523, 45},  -- ??(STR)
    {524, 46},  -- ??(SPR)
    {525, 47},  -- ??(CON)
    {526, 48},  -- ??(INT)
    {527, 49},  -- ??(DEX)
    {528, 50},  -- ????(WG)
    {529, 51},  -- ????(NG)
    {530, 52},  -- ????(WF)
    {531, 53},  -- ????(NF)
    {532, 54},  -- ????(HUIXINGONG)
    {533, 55},  -- ????(HUIXINFANG)
    {534, 56},  -- ??(ICE_ATTR)
    {535, 57},  -- ??(FIRE_ATTR)
    {536, 58},  -- ??(LIGHT_ATTR)
    {537, 59},  -- ??(POSION_ATTR)
    {538, 60},  -- ??(ICE_DEC)
    {539, 61},  -- ??(FIRE_DEC)
    {540, 62},  -- ??(LIGHT_DEC)
    {541, 63},  -- ??(POSION_DEC)
    {542, 64},  -- ???(ICE_SUB_DEC)
    {543, 65},  -- ???(FIRE_SUB_DEC)
    {544, 66},  -- ???(LIGHT_SUB_DEC)
    {545, 67},  -- ???(POSION_SUB_DEC)
    {546, 68},  -- ?????(ICE_SUB_LIMIT)
    {547, 69},  -- ?????(FIRE_SUB_LIMIT)
    {548, 70},  -- ?????(LIGHT_SUB_LIMIT)
    {549, 71},  -- ?????(POSION_SUB_LIMIT)
    {550, 72},  -- ??(HIT)
    {551, 73},  -- ??(MISS)
    {552, 74},  -- ????(CHUANCI_SH)
    {553, 75},  -- ????(CHUANCI_JM)
}

local ATTR_COUNT = 32  -- ????,?ATTR_CONFIG????

--===================================================
-- thông døng công cø hàm s¯
--===================================================

-- thu hoÕch møc tiêu ngß¶i ch½i guid, chßa lña ch÷n t¡c phän h°i 0cûng nêu lên
local function GetTargetGuidSafe()
    local guid = GetTargetPlayerGUID()
    if guid == nil then
        PushDebugMessage("Các hÕ còn không có lña ch÷n møc tiêu ngß¶i ch½i, xin trß¾c lña ch÷n ngß¶i ch½i hình cái ð¥u!")
        return 0
    end
    return guid
end

-- thu hoÕch biên t§p khuông kh±ng ki®n trích dçn (¤n ðánh s¯)
local function GetEditBox(id)
    return _G["GameTools3_" .. id .. "Edix"]
end

-- thông døng thuµc tính loát thü: Gæi ði xscriptðªn phøc vø ðoan
local function SendAttrCommand(nType, index, value)
    local guid = GetTargetGuidSafe()
    Clear_XSCRIPT()
    Set_XSCRIPT_Function_Name("GMToolType")
    Set_XSCRIPT_ScriptID(666666)
    Set_XSCRIPT_Parameter(0, nType)
    Set_XSCRIPT_Parameter(1, index)
    Set_XSCRIPT_Parameter(2, tonumber(value))
    Set_XSCRIPT_Parameter(3, guid)
    Set_XSCRIPT_ParamCount(4)
    Send_XSCRIPT()
end

-- phê lßþng thiªt trí t¤t cä biên t§p khuông giá tr¸
local function SetAllEditBoxValues(value)
    for _, cfg in ATTR_CONFIG do
        local editBox = GetEditBox(cfg[1])
        if editBox then
            editBox:SetText(tostring(value))
        end
    end
end

-- theo phøc vø ðoan tñ phù xuyªn näy sinh cái m¾i t¤t cä biên t§p khuông
-- phøc vø ðoan thông qua uicommand_addstring truy«n d¤u ph¦y ngån ðích thuµc tính giá tr¸ tñ phù xuyªn
-- cách thÑc: "huyªt lßþng, lñc lßþng, linh khí, th¬ lñc, . . ., châm cÑu giäm mi­n"
-- trình tñ cùng attr_config nh¤t nh¤t ð¯i Ñng
local function RefreshFromServerString()
    local attrStr = Get_XParam_STR(0)
    if attrStr == nil or attrStr == "" then
        PushDebugMessage("Phøc vø ðoan phän h°i s¯ li®u vi không")
        return
    end
    local values = Split(attrStr, ",")
    for i, cfg in ATTR_CONFIG do
        local editBox = GetEditBox(cfg[1])
        if editBox and values[i] ~= nil then
            editBox:SetText(tostring(values[i]))
        end
    end
end

--===================================================
-- sinh m®nh chu kÏ hàm s¯
--===================================================

function GameTools3_PreLoad()
    this:RegisterEvent("UI_COMMAND")
    this:RegisterEvent("UPDATE_NOTIFY")
    this:RegisterEvent("ADJEST_UI_POS", false)
    this:RegisterEvent("VIEW_RESOLUTION_CHANGED", false)
    this:RegisterEvent("HIDE_ON_SCENE_TRANSED")

end

function GameTools3_OnLoad()
    g_GameTools3_Frame_UnifiedPosition = GameTools3_Frame:GetProperty("UnifiedPosition")
end

function GameTools3_OnEvent(event)
    if event == "UI_COMMAND" and arg0 == "202004273" then
        GameTools3_Init()
        GameTools3_FenYe3:SetCheck(1)
        this:Show()
    elseif event == "UI_COMMAND" and arg0 == "20220902" then
-- phøc vø ðoan thông qua tñ phù xuyªn phän h°i t¤t cä thuµc tính s¯ li®u
        RefreshFromServerString()
        GameTools3_Init()
        this:Show()
    elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
        GameTools3_Frame_On_ResetPos()
    elseif event == "HIDE_ON_SCENE_TRANSED" then
        this:Hide()
    end
end

function GameTools3_Init()
end

function GameTools3_Frame_On_ResetPos()
    GameTools3_Frame:SetProperty("UnifiedPosition", g_GameTools3_Frame_UnifiedPosition)
end

--===================================================
-- ðµng thái sinh thành thuµc tính thao tác hàm s¯
-- vi t×ng thuµc tính sáng tÕo gametools3_xxx(index) toàn cøc hàm s¯
-- xmltrung cái nút sñ ki®n thuyên chuy¬n: Gametools3_522(1) / gametools3_522(2)
--===================================================
for _, cfg in ATTR_CONFIG do
    local editId  = cfg[1]
    local nType   = cfg[2]
    _G["GameTools3_" .. editId] = function(index)
        local editBox = GetEditBox(editId)
        if editBox then
            SendAttrCommand(nType, index, editBox:GetText())
        end
    end
end

--===================================================
-- có hi®u lñc/hüy bö/thu hoÕch/v« linh/toàn bµ ð¥y thao tác
-- index: 1=có hi®u lñc 2=hüy bö 3=thu hoÕch 4=v« linh 5=toàn bµ 999999
--===================================================
function GameTools3_ShengXiao(index)
    if index == 4 then
        SetAllEditBoxValues(0)
        return
    elseif index == 5 then
        SetAllEditBoxValues(999999)
    end
-- 1=có hi®u lñc 2=hüy bö 3=thu hoÕch -> gæi ði ðªn phøc vø ðoan
    local guid = GetTargetGuidSafe()
    Clear_XSCRIPT()
    Set_XSCRIPT_Function_Name("GMToolType")
    Set_XSCRIPT_ScriptID(666666)
    Set_XSCRIPT_Parameter(0, 76)
    Set_XSCRIPT_Parameter(1, index)
    Set_XSCRIPT_Parameter(2, 0)
    Set_XSCRIPT_Parameter(3, guid)
    Set_XSCRIPT_ParamCount(4)
    Send_XSCRIPT()
end

function GameTools3_ListBox_Selected()
    local str
    str, MenPaiId = GameTools3_529Edix:GetCurrentSelect()
end

function GameTools3_ItemSelectChanged()
end

--===================================================
-- tabphân trang c¡t
--===================================================
local TAB_UI_MAP = {
    [1] = 20200427,
    [2] = 202004272,
-- [3] = trß¾c m£t trang(thuµc tính), không c¡t
    [4] = 202004274,
    [5] = 202004275,
    [6] = 202004276,
    [7] = 316022021,
}

function GameTools3_ChangeTabIndex(nIndex)
    local nUI = TAB_UI_MAP[nIndex]
    if nUI then
        PushEvent("UI_COMMAND", nUI)
        this:Hide()
    end
end

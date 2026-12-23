-- hi®p khách cØa hàng  
-- Thiên hoang cØa hàng  phân trang 5

-- SHZJ_241220_04	Vân c¦m ði
-- SHZJ_241220_05	Hoa ng÷c t§p
-- SHZJ_241220_06	Tø hi®p ðß¶ng
-- SHZJ_241220_07	Thiên hoang cØa hàng
-- XKSD_250110_05    hi®p khách cØa hàng

local g_Xiake_Shop_Money
local g_Xiake_Shop_SubTab = 0
local g_Xiake_Shop_CurPage = 1
-- local g_Xiake_Shop_YuanBaoText
local g_Xiake_Shop_SubShopEnum = {
    LOWLEVEL = 0,
    HIGHLEVEL = 1,
    NEWLEVEL = 2,
}
local g_Xiake_Shop_SubShopUI = {
    [g_Xiake_Shop_SubShopEnum.LOWLEVEL] = {Txt = "#{XKSD_250110_09}", Tip = "#{XKSD_250110_10}"},
    [g_Xiake_Shop_SubShopEnum.HIGHLEVEL] = {Txt = "#{XKSD_250110_138}", Tip = "#{XKSD_250110_139}"},
    [g_Xiake_Shop_SubShopEnum.NEWLEVEL] = {Txt = "#{XKSD_250110_11}", Tip = "#{XKSD_250110_12}"},
}
local g_Xiake_Shop_LimitPic = {
    "set:ActivitySchedule image:ActivitySchedule_ShopTips_Day",                 -- ?
    "set:ActivitySchedule image:ActivitySchedule_ShopTips_Week",                -- ?
    "set:ActivitySchedule image:ActivitySchedule_ShopTips_Forever"              -- ??
}
-- m²i trang bi¬u hi®n  15  cái
local g_Xiake_Shop_ItemCountPerPage = 15

local g_Xiake_Shop_Type = 1
local g_Xiake_Shop_TargetId = -1
local g_Xiake_Shop_LimitLevel = 60

-- c¤p b§c bi¬u
local g_Xiake_Shop_Level = { 2000, 6000, 12000, 22000, 1000001 }
local g_Xiake_Shop_LevelLimitDic = { "", "#{XKSD_250110_107}", "#{XKSD_250110_108}", "#{XKSD_250110_109}", "#{XKSD_250110_110}"}
-- Chu hÕn mÑc cao nh¤t
local g_Xiake_Shop_WeekMaxVal = {
    { Level = 70, Limit = 720 },
    { Level = 80, Limit = 960 },
    { Level = 9999, Limit = 1200 },
}


function Xiake_Shop_PreLoad()
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--???????
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("UPDATE_PVPSHOP_DAIBI1",true)
	this:RegisterEvent("UPDATE_PVPSHOP_DAIBI2",true)
	this:RegisterEvent("UPDATE_PVESHOP_DAIBI1",true)
	this:RegisterEvent("UPDATE_PVESHOP_DAIBI2",true)
	-- this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("UI_COMMAND")
    this:RegisterEvent("UPDATE_XIA_KE_SHOP")
    -- this:RegisterEvent("UPDATE_YUANBAO")
end

function Xiake_Shop_OnLoad()
	local curWorldBank_UIPos = Variable:GetVariable("WorldBank_UIPos")
	if curWorldBank_UIPos ~= nil then
        Xiake_Shop_Frame:SetProperty("UnifiedPosition", curWorldBank_UIPos )
    else
        Variable:SetVariable("WorldBank_UIPos", Xiake_Shop_Frame:GetProperty("UnifiedPosition"), 1)
	end

    Xiake_Shop_ItemList:Clear()

    g_Xiake_Shop_SubShopUI[g_Xiake_Shop_SubShopEnum.LOWLEVEL].Btn = Xiake_Shop_But1
    g_Xiake_Shop_SubShopUI[g_Xiake_Shop_SubShopEnum.HIGHLEVEL].Btn = Xiake_Shop_But2
    g_Xiake_Shop_SubShopUI[g_Xiake_Shop_SubShopEnum.NEWLEVEL].Btn = Xiake_Shop_But3

    for _, v in pairs(g_Xiake_Shop_SubShopUI) do
        v.Btn:SetText (v.Txt)
        v.Btn:SetToolTip (v.Tip)
    end

    g_Xiake_Shop_Money = {
        Icon = Xiake_Shop_CurrencyIcon1,
        Txt = Xiake_Shop_Currency1,
        [0] = {
            Icon = "set:ActivitySchedule image:ActivitySchedule_CurrencyIcon8",
            Txt = "#{XKSD_250110_18}",
            Tooltip = "#{XKSD_250110_28}"
        },
        [1] = {
            Icon = "set:ActivitySchedule image:ActivitySchedule_CurrencyIcon9",
            Txt = "#{XKSD_250110_95}",
            Tooltip = "#{XKSD_250110_129}"
        },
        [2] = {
            Icon = "set:ActivitySchedule image:ActivitySchedule_CurrencyIcon10",
            Txt = "#{XKSD_250110_19}",
            Tooltip = "#{XKSD_250110_30}"
        },
    }
    -- Xiake_Shop_Help
end

--=========
-- Event
--=========
---   !!!reloadscript =Xiake_Shop
function Xiake_Shop_OnEvent(event) 
    if event == "UI_COMMAND" and arg0 ~= nil and tonumber(arg0) == 18201 then
        local clevel = Player:GetData("LEVEL")
        if clevel < g_Xiake_Shop_LimitLevel then
            PushDebugMessage("#{XKSD_250110_105}")
            return
        end
        -- Tá Khai m£t biên  cam ch¸u lña ch÷n ngß¶i thÑ nh¤t
        g_Xiake_Shop_SubTab = g_Xiake_Shop_SubShopEnum.LOWLEVEL
        g_Xiake_Shop_CurPage = 1

        Xiake_Shop_CloseSameGroupWindow()
        Xiake_Shop_Update()
        this:Show()
    elseif event == "UPDATE_XIA_KE_SHOP" then -- ??
        if this:IsVisible() then
            local isWeekUpdate = arg0
            -- ð±i m¾i s¯ li®u  ðóng cØa mua m£t biên
            PushEvent("OPEN_XIA_KE_SHOP_MBUY", isWeekUpdate)
            Xiake_Shop_Update()
        end
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		Xiake_Shop_On_ResetPos()
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		Xiake_Shop_Close()
	elseif event == "ADJEST_UI_POS" then
        Xiake_Shop_On_ResetPos()
    -- elseif event == "UPDATE_YUANBAO" then
        -- local yuanbaostr = ScriptGlobal_Format("#{FMSD_220705_55}", Player:GetData("YUANBAO"))
        -- g_Xiake_Shop_YuanBaoText:SetText(yuanbaostr)
    -- elseif event == "OBJECT_CARED_EVENT" then
	-- 	if tonumber(arg0) ~= objCared then
	-- 		return
	-- 	end
	-- 	--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
	-- 	if arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE or arg1=="destroy" then
	-- 		this:Hide()
	-- 		--hüy bö quan tâm
	-- 		this:CareObject(objCared, 0, "Xiake_Shop")
	-- 	end
	end

end
 
--=========
-- trùng trí
--=========
function Xiake_Shop_On_ResetPos()
	local curWorldBank_UIPos = Variable:GetVariable("WorldBank_UIPos")
	if curWorldBank_UIPos then
        Xiake_Shop_Frame:SetProperty("UnifiedPosition", curWorldBank_UIPos)
	end
end

function Xiake_Shop_OnHiden()
    Xiake_Shop_Close()
end
--=========
-- ðóng cØa
--=========
function Xiake_Shop_Close()     
    g_Xiake_Shop_SubTab = g_Xiake_Shop_SubShopEnum.LOWLEVEL
    g_Xiake_Shop_CurPage = 1
	this:Hide()
end

--=========
-- c¡t tØ trang m£t
--=========
function Xiake_Shop_ChangeShowTab(index)
    if index == g_Xiake_Shop_SubTab then
        return
    end
    g_Xiake_Shop_SubTab = tonumber(index)
    g_Xiake_Shop_CurPage = 1
    Xiake_Shop_Update()
end

--=========
-- ð±i m¾i ti«n lan
--=========
function Xiake_Shop_UpdateMoney ()
    local shopdata = Lua_GetXiaKeShopData()

    local icon = g_Xiake_Shop_Money.Icon
    local txt = g_Xiake_Shop_Money.Txt
    local info = g_Xiake_Shop_Money[g_Xiake_Shop_SubTab]

    -- thiªt trí ð° tiêu
    icon:SetProperty("Image", info.Icon)
    icon:SetToolTip(info.Tooltip)

    -- thiªt trí ti­n s±
    local money = shopdata.mMoney[g_Xiake_Shop_SubTab]
    local strmoney = ScriptGlobal_Format(info.Txt, money)
    txt:SetText(strmoney)
    txt:SetToolTip(info.Tooltip)
end

--=========
-- ð±i m¾i tØ trang lan
--=========
function Xiake_Shop_UpdateSubPage()
    for i = 0, 2 do
        g_Xiake_Shop_SubShopUI[i].Btn:SetProperty("Selected", "False")
    end
    g_Xiake_Shop_SubShopUI[g_Xiake_Shop_SubTab].Btn:SetProperty("Selected", "True")
end

--=========
-- ð±i m¾i thß½ng ph¦m trang m£t
--=========
function Xiake_Shop_UpdateItems ()
    if g_Xiake_Shop_SubTab < 0 or g_Xiake_Shop_SubTab > 2 then
        return
    end
    Xiake_Shop_ItemList:Clear()

    local info = Lua_GetXiaKeShopData()
    local conf = Lua_GetXiaKeConfData()
    local limitconf = Lua_GetLimitShopConf()

    local mini = g_Xiake_Shop_ItemCountPerPage * (g_Xiake_Shop_CurPage - 1)
    local maxi = g_Xiake_Shop_ItemCountPerPage * g_Xiake_Shop_CurPage

    local shoplevel = Xiake_Shop_GetLevelFromExp(info.mExp[g_Xiake_Shop_SubTab])
    local i = 0
    for _, one in ipairs(conf) do
        -- trß¾c m£t trang m£t thiªt trí xong r°i
        if i >= maxi then
            break
        end

        if one.mPriceType == g_Xiake_Shop_SubTab then
            -- trß¾c m£t ð®  i cái ðÕo cø, c¥n bi¬u hi®n
            if i >= mini and i < maxi then
                local bar = Xiake_Shop_ItemList:AddChild("Xiake_Shop_ItemFrame")
                if not bar then
                    break
                end

                -- Action
                local mActionItem = DataPool:CreateBindActionItemForShow(one.mItemId, one.mItemNum)
                if mActionItem and mActionItem:GetID() ~= 0 then
                    bar:GetSubItem("Xiake_Shop_Item"):SetActionItem(mActionItem:GetID())

                    -- ðÕo cø tên
                    local itemname = ScriptGlobal_Format("#{XKSD_250110_25}", mActionItem:GetName())
                    bar:GetSubItem("Xiake_Shop_ItemText"):SetText (itemname)
                end

                -- hÕn c¤u
                if one.mLimitBuyId < 0 then
                    bar:GetSubItem("Xiake_Shop_ItemInfo_Limit"):Hide()
                else
                    local limitbar = bar:GetSubItem("Xiake_Shop_ItemInfo_Limit")
                    if limitconf[one.mLimitBuyId] then
                        local limittype = limitconf[one.mLimitBuyId].mLimitType
                        if g_Xiake_Shop_LimitPic[limittype] then
                            limitbar:SetProperty("Image", g_Xiake_Shop_LimitPic[limittype])
                            limitbar:Show()
                        else
                            limitbar:Hide()
                        end
                    else
                        limitbar:Hide()
                    end
                end

                -- hÕn c¤u s¯ lßþng
                local reamain = Lua_GetXiaKeShopItemLimitNum(one.mLimitBuyId)
                if reamain > 0 then
                    bar:GetSubItem("Xiake_Shop_Item_BuyLimitNum"):SetText(tostring (reamain))
                    bar:GetSubItem("Xiake_Shop_Item_BuyLimitNumBK"):Show()
                else
                    bar:GetSubItem("Xiake_Shop_Item_BuyLimitNumBK"):Hide()
                end

                -- mông h°ng
                if reamain == -1 or reamain > 0 then
                    bar:GetSubItem("Xiake_Shop_Item_Mask"):Hide()
                else
                    bar:GetSubItem("Xiake_Shop_Item_Mask"):Show()
                end

                -- cØa hàng c¤p b§c hÕn chª
                if shoplevel < one.mLevelLimit then
                    bar:GetSubItem("Xiake_Shop_Item_Mask"):Show()
                    local lock = bar:GetSubItem("Xiake_Shop_ItemLock")
                    lock:Show()
                    lock:SetText(g_Xiake_Shop_LevelLimitDic[one.mLevelLimit])
                    -- bar:GetSubItem("Xiake_Shop_ItemPrice"):Hide()
                    -- bar:GetSubItem("Xiake_Shop_ItemPriceIcon"):Hide()
                else
                    bar:GetSubItem("Xiake_Shop_ItemLock"):Hide()
                    -- bar:GetSubItem("Xiake_Shop_ItemPrice"):Show()
                    -- bar:GetSubItem("Xiake_Shop_ItemPriceIcon"):Show()
                end

                -- chiªt kh¤u ð° tiêu
                bar:GetSubItem("Xiake_Shop_Item_Discount"):Hide()

                -- s· nhu ti«n ð° tiêu
                if one.mPriceType < 0 or one.mPriceType > 2 then
                    bar:GetSubItem("Xiake_Shop_ItemPriceIcon"):Hide()
                else
                    bar:GetSubItem("Xiake_Shop_ItemPriceIcon"):SetProperty("Image", 
                        g_Xiake_Shop_Money[one.mPriceType].Icon)
                end

                -- giá cä
                if one.mPriceType == 0 then
                    local str = ScriptGlobal_Format("#{XKSD_250110_18}", one.mPriceNum)
                    bar:GetSubItem("Xiake_Shop_ItemPrice"):SetText(str)
                elseif one.mPriceType == 1 then
                    local str = ScriptGlobal_Format("#{XKSD_250110_95}", one.mPriceNum)
                    bar:GetSubItem("Xiake_Shop_ItemPrice"):SetText(str)
                elseif one.mPriceType == 2 then
                    local str = ScriptGlobal_Format("#{XKSD_250110_19}", one.mPriceNum)
                    bar:GetSubItem("Xiake_Shop_ItemPrice"):SetText(str)
                else
                    bar:GetSubItem("Xiake_Shop_ItemPrice"):Hide()
                end
        
                bar:GetSubItem("Xiake_Shop_Item")
                    :SetEvent("MouseLClick", string.format("Xiake_Shop_Buy(%d)", one.mID))    
            end
            -- c¥n bi¬u hi®n  ðÕo cø  s¯ lßþng +1
            i = i + 1
        end
    end
end

--=========
-- ð±i m¾i thß gi¾i thi®u tÑc
--=========
function Xiake_Shop_UpdateIntro ()
    local data = Lua_GetXiaKeShopData()
    if not data then
        return
    end

    local weeklim = Xiake_Shop_GetWeekMaxVal()
    local str1 = ScriptGlobal_Format("#{XKSD_250110_67}", data.mWeek[0] + data.mWeek[1] + data.mWeek[2])
    Xiake_Shop_Currency2:SetText(str1)
    local strtip1 = ScriptGlobal_Format ("#{XKSD_250110_68}", weeklim)
    Xiake_Shop_Currency2:SetToolTip(strtip1)

    -- kinh nghi®m
    local curshoplevel, curexp, curmax = Xiake_Shop_GetLevelFromExp(data.mExp[g_Xiake_Shop_SubTab])
    local maxlevel = table.getn(g_Xiake_Shop_Level)
    if curshoplevel < maxlevel then
        local str2 = ScriptGlobal_Format("#{XKSD_250110_150}", curexp, curmax)
        Xiake_Shop_Currency4Text3:SetText(str2)
        Xiake_Shop_Pic1:SetProgress (curexp, curmax)
    else
        -- curmax = g_Xiake_Shop_Level[maxlevel - 1] - g_Xiake_Shop_Level[maxlevel - 2]
        -- Xiake_Shop_Pic1:SetProgress (curmax, curmax)
        Xiake_Shop_Pic1:SetProgress(1, 1)
        Xiake_Shop_Currency4Text3:SetText("#{XKSD_250110_151}")
    end
    
    -- c¤p b§c
    local str2 = ScriptGlobal_Format("#{XKSD_250110_149}", curshoplevel)
    Xiake_Shop_Currency4Text2:SetText(str2)

    -- gi¾i thi®u
    if g_Xiake_Shop_SubTab == g_Xiake_Shop_SubShopEnum.LOWLEVEL then
        local str3 = ScriptGlobal_Format("#{XKSD_250110_06}", weeklim)
        Xiake_Shop_Info:SetText(str3)
        Xiake_Shop_Currency4Text1:SetText("#{XKSD_250110_140}")
    elseif g_Xiake_Shop_SubTab == g_Xiake_Shop_SubShopEnum.HIGHLEVEL then
        local str3 = ScriptGlobal_Format("#{XKSD_250110_137}", weeklim)
        Xiake_Shop_Info:SetText(str3)
        Xiake_Shop_Currency4Text1:SetText("#{XKSD_250110_144}")
    else
        local str3 = ScriptGlobal_Format("#{XKSD_250110_07}", weeklim)
        Xiake_Shop_Info:SetText(str3)
        Xiake_Shop_Currency4Text1:SetText("#{XKSD_250110_148}")
    end
end

--=========
-- ð±i m¾i trang m£t tin tÑc
--=========
function Xiake_Shop_UpdatePageInfo()
    local conf = Lua_GetXiaKeConfData()
    local sumcount = 0
    for _, one in ipairs(conf) do
        if one.mPriceType == g_Xiake_Shop_SubTab then
            sumcount = sumcount + 1
        end
    end

    -- b¤t mãn mµt t¶ ðích tình hu¯ng  che d¤u  cao th¤p tr· mình trang  cùng v¾i s¯ trang bi¬u hi®n
    if sumcount <= g_Xiake_Shop_ItemCountPerPage then
        Xiake_Shop_UpPage:Hide()
        Xiake_Shop_DownPage:Hide()
        Xiake_Shop_CurrentlyPage:Hide()
        return
    else
        Xiake_Shop_UpPage:Show()
        Xiake_Shop_DownPage:Show()
        Xiake_Shop_CurrentlyPage:Show()
    end

    -- nªu ðã là thÑ nh¤t trang, t¡c thßþng mµt t¶ trí bøi
    if g_Xiake_Shop_CurPage <= 1 then
        Xiake_Shop_UpPage:Disable()
    else
        Xiake_Shop_UpPage:Enable()
    end

    -- nªu ðã là cu¯i cùng mµt t¶, t¡c tiªp theo trang trí bøi
    local maxi = g_Xiake_Shop_ItemCountPerPage * g_Xiake_Shop_CurPage
    if maxi >= sumcount then
        Xiake_Shop_DownPage:Disable()
    else
        Xiake_Shop_DownPage:Enable()
    end

    -- trang ký thiªt trí
    local pagestr = ScriptGlobal_Format("#{XKSD_250110_26}", g_Xiake_Shop_CurPage, 
        math.ceil(sumcount / g_Xiake_Shop_ItemCountPerPage))
    Xiake_Shop_CurrentlyPage:SetText (pagestr)
end

--=========
-- ð±i m¾i m£t biên s¯ li®u
--=========
function Xiake_Shop_Update ()
    -- ð±i m¾i ti«n lan
    Xiake_Shop_UpdateMoney()

    -- ð±i m¾i  tØ trang ký  trÕng thái
    Xiake_Shop_UpdateSubPage ()

    -- ð±i m¾i  Item s¯ li®u /trÕng thái
    Xiake_Shop_UpdateItems()

    -- ð±i m¾i trang m£t tin tÑc
    Xiake_Shop_UpdatePageInfo()

    -- ð±i m¾i gi¾i thi®u v¡n t¡t
    Xiake_Shop_UpdateIntro()
end

--=========
-- thßþng mµt t¶
--=========
function Xiake_Shop_PageUp()
    if g_Xiake_Shop_CurPage <= 1 then
        return
    end
    g_Xiake_Shop_CurPage = g_Xiake_Shop_CurPage - 1
    Xiake_Shop_UpdateItems()
    Xiake_Shop_UpdatePageInfo()
end

--=========
-- tiªp theo trang
--=========
function Xiake_Shop_PageDown()
    local conf = Lua_GetXiaKeConfData()
    local sumcount = 0
    for _, one in ipairs(conf) do
        if one.mPriceType == g_Xiake_Shop_SubTab then
            sumcount = sumcount + 1
        end
    end

    -- nªu ðã là cu¯i cùng mµt t¶, t¡c tiªp theo trang trí bøi
    local maxi = g_Xiake_Shop_ItemCountPerPage * g_Xiake_Shop_CurPage
    if maxi >= sumcount then
        return
    end

    g_Xiake_Shop_CurPage = g_Xiake_Shop_CurPage + 1
    Xiake_Shop_UpdateItems()
    Xiake_Shop_UpdatePageInfo()
end

--=========
-- mua ðÕo cø
--=========
function Xiake_Shop_Buy(shopid)
    Clear_XSCRIPT()
        Set_XSCRIPT_Function_Name("Buy") 					            -- ??????
        Set_XSCRIPT_ScriptID(183)										-- ???? 
        Set_XSCRIPT_Parameter(0, shopid)
        Set_XSCRIPT_Parameter(1, -1)                                    -- -1 ????
        Set_XSCRIPT_ParamCount(2) 	-- ????
    Send_XSCRIPT()

    -- -- phán ðoán hay không Vi an toàn th¶i gian
	-- if tonumber(DataPool:GetLeftProtectTime()) > 0 then
	-- 	PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
	-- 	return
    -- end

    -- --phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
	-- if CheckPhoneMibaoAndMinorPassword() ~= 1 then
	-- 	return
	-- end

    -- local info = Lua_GetXiaKeShopData()
    -- if not info then
    --     return
    -- end

    -- -- phán ðoán Chu mua hÕn mÑc cao nh¤t
    -- if g_Xiake_Shop_SubTab == g_Xiake_Shop_SubShopEnum.LOWLEVEL and info.mRandShopBuyCount >= 10 then
    --     PushDebugMessage("#{XKSD_250110_32}")
    --     return
    -- end

    -- -- phán ðoán, ngß¶i ch½i ð±i ðÕo cø hay không ðã ðÕt t¾i hÕn c¤u hÕn mÑc cao nh¤t
    -- local check = false
    -- for _, product in pairs (info.mProducts[g_Xiake_Shop_SubTab]) do
    --     if product.mProductId == shopid then
    --         if product.mProductNum == 0 then
    --             PushDebugMessage("#{XKSD_250110_34}")
    --             return
    --         end
    --         check = true
    --         break
    --     end
    -- end
    -- if not check then
    --     return
    -- end

    -- PushEvent("OPEN_XIA_KE_SHOP_MBUY", 2, shopid, g_Xiake_Shop_SubTab)
end

-- ð±i ðÕi t®
function Xiake_Shop_Currency2_Button_Clicked()
    Clear_XSCRIPT()
        Set_XSCRIPT_Function_Name("Exchange") 					            -- ??????
        Set_XSCRIPT_ScriptID(183)										-- ???? 
        Set_XSCRIPT_Parameter(0, -1)                                    -- -1 ????
        Set_XSCRIPT_ParamCount(1) 	-- ????
    Send_XSCRIPT()
end

-- dñ lãm
-- function Xiake_Shop_Preview_Clicked ()
--     PushEvent("OPEN_XIA_KE_PREVIEW")
-- end

-- tø hi®p ðß¶ng  phân trang 3
-- SHZJ_241220_04	Vân c¦m ði
-- SHZJ_241220_05	Hoa ng÷c t§p
-- SHZJ_241220_06	Tø hi®p ðß¶ng
-- SHZJ_241220_07	Thiên hoang cØa hàng
function Xiake_Shop_ChangeWorldBankPage(nPageIndex)
    Xiake_Shop_YunJin:SetCheck(0)
	Xiake_Shop_HuaYu:SetCheck(0)
	Xiake_Shop_JuXia:SetCheck(0)
    Xiake_Shop_TianHuang:SetCheck(0)
    Xiake_Shop_XiaKe:SetCheck(1)

	Variable : SetVariable("WorldBank_UIPos", Xiake_Shop_Frame : GetProperty("UnifiedPosition"), 1)

    if 1 == nPageIndex then
        Clear_XSCRIPT()
            Set_XSCRIPT_Function_Name( "OnAskData_L" ); 	    -- ???
            Set_XSCRIPT_ScriptID( 888393 );						-- ????
            Set_XSCRIPT_ParamCount( 0 );						-- ????
        Send_XSCRIPT()
        return
    end

    if 2 == nPageIndex then
        PushEvent("OPEN_HUOYUESHOP_H")
        return
    end

    if 3 == nPageIndex then
        Clear_XSCRIPT()
            Set_XSCRIPT_Function_Name( "FCOnAskDataByType" ) 					    -- ??????
            Set_XSCRIPT_ScriptID( 888969 )											-- ????  
            Set_XSCRIPT_Parameter( 0, 1 )
            Set_XSCRIPT_Parameter( 1, -1 )
            Set_XSCRIPT_ParamCount( 2 ) 	                                        -- ????  
        Send_XSCRIPT()	
        return
    end

    if 4 == nPageIndex then
        Clear_XSCRIPT()
            Set_XSCRIPT_Function_Name( "OnAskDataByType" ); 					    -- ??????
            Set_XSCRIPT_ScriptID( 889833 )											-- ???? 
            Set_XSCRIPT_Parameter( 0, -1 )
            Set_XSCRIPT_Parameter( 1, 0 )
            Set_XSCRIPT_ParamCount( 2 ) 	-- ????
        Send_XSCRIPT()
        return
    end

    if 5 == nPageIndex then
        return
    end
end

function Xiake_Shop_CloseSameGroupWindow()

	Xiake_Shop_On_ResetPos()

    CloseWindow("ActivitySchedule_Shop2", true)
    CloseWindow("ActivitySchedule_Shop", true)
    CloseWindow("Fenzheng_Shop", true)
    CloseWindow("FengmingShop", true)
    -- CloseWindow("Xiake_Shop", true)

    Xiake_Shop_YunJin    :   SetCheck(0)
	Xiake_Shop_HuaYu     :   SetCheck(0)
	Xiake_Shop_JuXia     :   SetCheck(0)
    Xiake_Shop_TianHuang :   SetCheck(0)
    Xiake_Shop_XiaKe:SetCheck(1)

    local nXiaKe = Player:GetData("IsXiaKe") 
    if nXiaKe ~= 1 then
        Xiake_Shop_XiaKe:Hide()
    else
        Xiake_Shop_XiaKe:Show()
    end
end

-- cån cÑ cØa hàng kinh nghi®m nh§n ðßþc ð¯i Ñng c¤p b§c
function Xiake_Shop_GetLevelFromExp (exp)
    local lastexp = 0
    for level, needexp in ipairs(g_Xiake_Shop_Level) do
        if exp < needexp then
            return level, exp - lastexp, needexp - lastexp
        end
        lastexp = needexp
    end
    return table.getn(g_Xiake_Shop_Level), -1, -1
end

-- thu hoÕch bän Chu có th¬ nh§n ðßþc l¾n nh¤t  hai l®nh  t±ng
function Xiake_Shop_GetWeekMaxVal ()
    -- Chu hÕn mÑc cao nh¤t
    local clevel = Player:GetData("LEVEL")
    for _, one in ipairs(g_Xiake_Shop_WeekMaxVal) do
        if clevel < one.Level then
            return one.Limit
        end
    end
    return -1
end

function Xiake_Shop_OnHelpClicked()
    Clear_XSCRIPT()
        Set_XSCRIPT_Function_Name("OnHelpClicked") 					            -- ??????
        Set_XSCRIPT_ScriptID(183)										-- ???? 
        Set_XSCRIPT_ParamCount(0) 	-- ????
    Send_XSCRIPT()
end
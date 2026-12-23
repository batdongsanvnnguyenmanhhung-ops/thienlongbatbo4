-- ÊÖ¹¤×°±¸ÊôÐÔÖØÖý²ÄÁÏÉý¼¶ 2019-2-15 lishilong
-- !!!reloadscript =StarsNineSJ
--
local MAX_OBJ_DISTANCE = 3.0
local g_objCared = -1
local g_npcObjId = -1
local g_StarsNineSJ_Frame_UnifiedPosition
local bCaredObj = 1

-- ×Ï½ðÓñ	38002727	°ó¶¨
-- ×Ï½ðÓñ	38002728	·Ç°ó¶¨
-- ×Ï½ðÓñ	38002729	²»ÓÃµÄid
-- Á÷¹âÑæ	38002730	°ó¶¨
-- Á÷¹âÑæ	38002731	·Ç°ó¶¨
-- Á÷õüË®	38002732	°ó¶¨
-- Á÷õüË®	38002733	·Ç°ó¶¨
-- ·Ö±ð¶ÔÓ¦7ÐÇ¡¢8ÐÇ¡¢9ÐÇÊÖ¹¤µÄÖØÖý²ÄÁÏ
-- É° Ê¯ Óñ
local g_tabBindMainItem     = {38000953, 38000956, 38002727}
local g_tabUnbindMainItem   = {38000954, 38000957, 38002728}
local g_tabYuanbaoMainItem  = {38000955, 38000958, 38002729}

local g_tabBindSupportItem     = {38002730, 38002732}
local g_tabUnbindSupportItem   = {38002731, 38002733}

-- ÐèÇóµÄ½ðÇ® 5 G
local g_nNeedMoney			= 5 * 100 * 100

-- ±äÁ¿
-- Ö÷²ÄÁÏÐÂ±³°üÎ»ÖÃ
local g_nNewBagPosMainItem     = -1
-- ¸¨Öú²ÄÁÏÐÂ±³°üÎ»ÖÃ
local g_nNewBagPosSupportItem  = -1

-- Ö÷²ÄÁÏ¾É±³°üÎ»ÖÃ
local g_nOldBagPosMainItem     = -1
-- ¸¨Öú²ÄÁÏ¾É±³°üÎ»ÖÃ
local g_nOldBagPosSupportItem  = -1
-- ÊÇ·ñ¶þ´ÎÈ·ÈÏ¹ý
local g_bComfirm               = 0

--=========================================================
-- PreLoad
--=========================================================
function StarsNineSJ_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT", false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX", false)
	this:RegisterEvent("MONEY_CHANGE_EX", false)
	this:RegisterEvent("MONEYJZ_CHANGE_EX", false)
	this:RegisterEvent("ADJEST_UI_POS")
    this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
    
    -- ·ÅÈëÊÂ¼þ
    this:RegisterEvent("CHONGZHU_CAILIAO_UP_INPUT", false)
    this:RegisterEvent("CHONGZHU_CAILIAO_UP_COMFIRM_RET", false)
end

--=========================================================
-- OnLoad
--=========================================================
function StarsNineSJ_OnLoad()
	g_StarsNineSJ_Frame_UnifiedPosition = StarsNineSJ_Frame:GetProperty("UnifiedPosition")
end

--=========================================================
-- OnEvent
--=========================================================
function StarsNineSJ_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 920190215 ) then
		-- 0 ¹Ø±Õ£¬1´ò¿ª£¬ 2Ë¢ÐÂ
		local nOpType 	= Get_XParam_INT(0)
		local objid 	= Get_XParam_INT(1)
        
        -- PushDebugMessage("nOpType"..nOpType.."objid"..objid)
		if 1 == bCaredObj then
			if objid == nil or objid < 0 then
				if this:IsVisible() then
					StarsNineSJ_OnClose()
				end
			end
		end
		
		if 0 == nOpType then
			-- ¹Ø±Õ½çÃæ
			if this:IsVisible() then
				StarsNineSJ_OnClose()
			end
			
		elseif 1 == nOpType then
			-- ´ò¿ª½çÃæ
			-- ¹Ø×¢npc
			if 1 == bCaredObj then
				g_npcObjId = objid
				g_objCared = DataPool : GetNPCIDByServerID(tonumber(objid))
				BeginCareObject_StarsNineSJ()
			end

			-- ÏÔÊ¾½çÃæ
			-- ÎªÁË½â¾ö½çÃæ±»ÕÚµ²µÄÎÊÌâ£¬ÏÈ°Ñ½çÃæ¹ØÁË
			if this:IsVisible() then
				StarsNineSJ_OnClose()
			end
            StarsNineSJ_Reset()
            -- ¹ØµôÉÌµê½çÃæ
            if(IsWindowShow("Shop")) then
                CloseWindow("Shop", true)
            end
			this:Show()
			StarsNineSJ_MoneyUpdate()
			StarsNineSJ_Update(1)
			
		elseif 2 == nOpType then
			-- Ë¢ÐÂ½çÃæ
            if this:IsVisible() then
                -- g_bComfirm = 0
                -- Ë¢ÐÂ¸Ä³ÉÇå¿Õ½çÃæÁË£¬Èç¹ûÄÄÌìÒª¸Ä³É±£ÁôµÄ»°£¬×¢Òâ´¦ÀíÁ½ÖÖÇé¿ö£º1¡¢±³°üÎïÆ·Ê¹ÓÃÖ®ºóÃ»ÓÐÎïÆ·ÁË£»2¡¢ÐÂÉú³ÉµÄµÀ¾ßÕ¼ÓÃÁËÒÔÇ°µÄ±³°ü¸ñ×Ó
                StarsNineSJ_Reset()
				StarsNineSJ_Update(0)
			end
		end
	
	-- ÎïÆ·¸Ä±ä
	elseif ( event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible() ) then
		-- Ë¢ÐÂ½çÃæ
		if this:IsVisible() then
			StarsNineSJ_Update(0)
		end
	
	-- ============================================
	-- Í¨ÓÃÂß¼­
	elseif ( event == "OBJECT_CARED_EVENT" ) and 1 == bCaredObj then
		if(tonumber(arg0) ~= g_objCared) then
			return
		end
		-- Èç¹ûºÍNPCµÄ¾àÀë´óÓÚÒ»¶¨¾àÀë»òÕß±»É¾³ý£¬×Ô¶¯¹Ø±Õ
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			-- ¹Ø±Õ½çÃæ
			StarsNineSJ_OnClose()
		end	
		
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		StarsNineSJ_OnClose()
	
	elseif event == "MONEY_CHANGE_EX" or event == "MONEYJZ_CHANGE_EX" then
	-- elseif event == "MONEYJZ_CHANGE_EX" then
		StarsNineSJ_MoneyUpdate()
	
	elseif (event == "ADJEST_UI_POS" ) then
		StarsNineSJ_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
        StarsNineSJ_Frame_On_ResetPos()
        
    elseif (event == "CHONGZHU_CAILIAO_UP_INPUT") then
        if this:IsVisible() and arg0 ~= nil and arg1 ~= nil then
            StarsNineSJ_Input(tonumber(arg0), tonumber(arg1))
        end		
    elseif (event == "CHONGZHU_CAILIAO_UP_COMFIRM_RET") then
        if this:IsVisible() then
            g_bComfirm = 1
        end	
	end
end


--=========================================================
-- ½çÃæ¸üÐÂ
--=========================================================
-- !!!reloadscript =StarsNineSJ
function StarsNineSJ_Update(bAutoPos)

    -- PushDebugMessage("StarsNineSJ_Update")

    -- ¸üÐÂµÄÊ±ºòÈç¹û·¢ÏÖÒÑÓÐÎ»ÖÃµÄÎïÆ·ÒÑ¾­ÏûÊ§ÁË£¬È«²¿Çå¿Õ²¢ÇÒÍË³öË¢ÐÂÂß¼­
    if (g_nOldBagPosMainItem > 0 and PlayerPackage : GetBagItemNum(g_nOldBagPosMainItem) <= 0)
    or (g_nOldBagPosSupportItem > 0 and PlayerPackage : GetBagItemNum(g_nOldBagPosSupportItem) <= 0) then
        StarsNineSJ_Reset()
        return
    end

    -- Çå¿ÕActionButton
    StarsNineSJ_Object1 : SetActionItem(-1)
    StarsNineSJ_Object2 : SetActionItem(-1)
    StarsNineSJ_Object3 : SetActionItem(-1)

    -- ÊÍ·ÅÀÏµÄ²ÄÁÏ±³°üÎ»ÖÃ
    if g_nOldBagPosMainItem >= 0 then
        LifeAbility : Lock_Packet_Item( g_nOldBagPosMainItem, 0 )
    end
    if g_nOldBagPosSupportItem >= 0 then
        LifeAbility : Lock_Packet_Item( g_nOldBagPosSupportItem, 0 )
    end

    -- ¸üÐÂ±³°üÎ»ÖÃ
    g_nOldBagPosMainItem = g_nNewBagPosMainItem
    g_nOldBagPosSupportItem = g_nNewBagPosSupportItem

    -- Ëø¶¨ÐÂµÄ²ÄÁÏ±³°üÎ»ÖÃ£¬ÏÔÊ¾ÐÂµÄActionButton
    if g_nNewBagPosMainItem >= 0 then
        LifeAbility : Lock_Packet_Item( g_nNewBagPosMainItem, 1 )
        local theAction = EnumAction( g_nNewBagPosMainItem, "packageitem" )
        if nil ~= theAction then
            local nActionID = theAction : GetID()
            if nActionID > 0 then 
                StarsNineSJ_Object1 : SetActionItem(nActionID)
            end
        end
    end
    if g_nNewBagPosSupportItem >= 0 then
        LifeAbility : Lock_Packet_Item( g_nNewBagPosSupportItem, 1 )
        local theAction = EnumAction( g_nNewBagPosSupportItem, "packageitem" )
        if nil ~= theAction then
            local nActionID = theAction : GetID()
            if nActionID > 0 then 
                StarsNineSJ_Object3 : SetActionItem(nActionID)
            end
        end   
    end

    -- ÐÂÉú³ÉµÄ²ÄÁÏÏÔÊ¾
    if g_nNewBagPosMainItem >= 0 then
        -- °ó¶¨×´Ì¬ÓÐÈýÖÖ·Ç0Öµ
        local nBindStatusDestItem = PlayerPackage : GetItemBindStatusByIndex(g_nNewBagPosMainItem)
        if g_nNewBagPosSupportItem >= 0 then
            nBindStatusDestItem = nBindStatusDestItem + PlayerPackage : GetItemBindStatusByIndex(g_nNewBagPosSupportItem)
        end

        local nMainLevel, bIsMatch = StarsNineSJ_GetMaterialMatchLevel(g_nNewBagPosSupportItem)

        local nDestItemID = 0
        if nBindStatusDestItem > 0 then
            -- °ó¶¨
            nDestItemID = g_tabBindMainItem[nMainLevel + 1]
        else
            -- ·Ç°ó¶¨
            nDestItemID = g_tabUnbindMainItem[nMainLevel + 1]
        end

        if nil ~= nDestItemID and nDestItemID > 0 then
            local theAction = DataPool:CreateActionItemForShow(nDestItemID, 1)
            if nil ~= theAction and nil ~= theAction:GetID() and theAction:GetID() > 0 then
                StarsNineSJ_Object2 : SetActionItem(theAction:GetID())
            end
        end
    end

    -- ½ðÇ®ÏÔÊ¾
    StarsNineSJ_Money   : SetProperty( "MoneyNumber", tostring(g_nNeedMoney) )

end

--=========================================================
-- ÖØÖÃ½çÃæ
--=========================================================
function StarsNineSJ_Reset()

    -- Çå¿ÕActionButton
    StarsNineSJ_Object1 : SetActionItem(-1)
    StarsNineSJ_Object2 : SetActionItem(-1)
    StarsNineSJ_Object3 : SetActionItem(-1)

    -- ÇåÃÉºì×´Ì¬
    -- ÊÍ·ÅÀÏµÄ²ÄÁÏ±³°üÎ»ÖÃ
    if g_nOldBagPosMainItem >= 0 then
        LifeAbility : Lock_Packet_Item( g_nOldBagPosMainItem, 0 )
    end
    if g_nOldBagPosSupportItem >= 0 then
        LifeAbility : Lock_Packet_Item( g_nOldBagPosSupportItem, 0 )
    end

    g_nNewBagPosMainItem     = -1
    g_nNewBagPosSupportItem  = -1
    g_nOldBagPosMainItem     = -1
    g_nOldBagPosSupportItem  = -1

    g_bComfirm = 0
end

--=========================================================
-- ½çÃæÈ·ÈÏ°´Å¥
--=========================================================
function StarsNineSJ_ConfirmClick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnUpdateMaterial" )
		Set_XSCRIPT_ScriptID(890990)
		Set_XSCRIPT_Parameter(0, g_npcObjId)					
		Set_XSCRIPT_Parameter(1, g_nNewBagPosMainItem)					
        Set_XSCRIPT_Parameter(2, g_nNewBagPosSupportItem)		
        Set_XSCRIPT_Parameter(3, g_bComfirm)		
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

--=========================================================
-- ·ÅÈëÊÂ¼þ ÃÉºìµÈupdateº¯ÊýÀïÍ³Ò»×ö£¬ÕâÀïÖ»´¦ÀíÖ÷¸¨²ÄÁÏµÄ±³°üÎ»ÖÃ
--=========================================================
function StarsNineSJ_Input(nBagPos, nParam)
    if nil == nBagPos or nil == nParam then
        return
    end

    -- »ñÈ¡ÎïÆ·ID
	local nItemID = PlayerPackage : GetItemTableIndex( nBagPos )
	if nItemID <= 0 then
		PushDebugMessage("Thao tác không hþp l®")
		return
	end

    -- ÍÏ×§·ÅÈëÖ÷²ÄÁÏ
    if 1 == nParam then
        if 0 == StarsNineSJ_IsMainMaterial(nItemID) then
            PushDebugMessage("#{JXCZ_190213_36}")
            return
        end

        if 1 == PlayerPackage:IsLock(nBagPos) then
            PushDebugMessage("#{JXCZ_190213_37}")
            return
        end

        -- ·ÅÈëÖ÷²ÄÁÏ
        g_nNewBagPosMainItem = nBagPos
        -- Çåµô¸¨Öú²ÄÁÏ
        g_nNewBagPosSupportItem = -1
    end

    -- ÍÏ×§·ÅÈë¸¨Öú²ÄÁÏ
    if 2 == nParam then
        if 0 == StarsNineSJ_IsSupportMaterial(nItemID) then
            PushDebugMessage("#{JXCZ_190213_39}")
            return
        end

        if 1 == PlayerPackage:IsLock(nBagPos) then
            PushDebugMessage("#{JXCZ_190213_37}")
            return
        end

        -- ÊÇ·ñ·ÅÈëÖ÷²ÄÁÏÁË
        if g_nNewBagPosMainItem < 0 then
            PushDebugMessage("#{JXCZ_190213_40}")
            return
        end

        -- ²ÄÁÏÆ¥ÅäÅÐ¶Ï
        local nMainLevel, bIsMatch = StarsNineSJ_GetMaterialMatchLevel(nBagPos)
        if  0 == bIsMatch then
            if 1 == nMainLevel then
                PushDebugMessage("#{JXCZ_190213_41}")
                return
            end
    
            if 2 == nMainLevel then
                PushDebugMessage("#{JXCZ_190213_42}")
                return
            end
            return
        end

        -- ·ÅÈëÐÂµÄ¸¨Öú²ÄÁÏ
        g_nNewBagPosSupportItem = nBagPos
    end

    -- ÓÒ¼ü·ÅÈë²ÄÁÏ
    if 0 == nParam then
        -- ²¢·Ç¹¦ÄÜËùÐè²ÄÁÏ
        if 0 == StarsNineSJ_IsMainMaterial(nItemID) and 0 == StarsNineSJ_IsSupportMaterial(nItemID) then
            PushDebugMessage("#{JXCZ_190213_43}")
            return
        end

        if 1 == PlayerPackage:IsLock(nBagPos) then
            PushDebugMessage("#{JXCZ_190213_37}")
            return
        end

        -- Ö÷²ÄÁÏ
        if 1 == StarsNineSJ_IsMainMaterial(nItemID) then
            -- ·ÅÈëÖ÷²ÄÁÏ
            g_nNewBagPosMainItem = nBagPos
            -- Çåµô¸¨Öú²ÄÁÏ
            g_nNewBagPosSupportItem = -1
        end

        -- ¸¨Öú²ÄÁÏ
        if 1 == StarsNineSJ_IsSupportMaterial(nItemID) then
            -- ÊÇ·ñ·ÅÈëÖ÷²ÄÁÏÁË
            if g_nNewBagPosMainItem < 0 then
                PushDebugMessage("#{JXCZ_190213_40}")
                return
            end

            -- ²ÄÁÏÆ¥ÅäÅÐ¶Ï
            local nMainLevel, bIsMatch = StarsNineSJ_GetMaterialMatchLevel(nBagPos)
            if  0 == bIsMatch then
                if 1 == nMainLevel then
                    PushDebugMessage("#{JXCZ_190213_41}")
                    return
                end
        
                if 2 == nMainLevel then
                    PushDebugMessage("#{JXCZ_190213_42}")
                    return
                end
                return
            end

            -- ·ÅÈëÐÂµÄ¸¨Öú²ÄÁÏ
            g_nNewBagPosSupportItem = nBagPos
        end
    end

    -- Ë¢ÐÂ½çÃæ
    g_bComfirm = 0
    StarsNineSJ_Update(0)
end

--=========================================================
-- Çå¿ÕActionButton 1 Ö÷²ÄÁÏ£¬2 ¸¨Öú²ÄÁÏ
--=========================================================
function StarsNineSJ_ClearActionButton(nIndex)
    if nil == nIndex or nIndex < 1 or nIndex > 2 then
        return
    end

    if 1 == nIndex then
        g_nNewBagPosMainItem = -1
        g_nNewBagPosSupportItem = -1
    end

    if 2 == nIndex then
        g_nNewBagPosSupportItem = -1
    end

    -- Ë¢ÐÂ½çÃæ
    g_bComfirm = 0
    StarsNineSJ_Update(0)
end

--=========================================================
-- ²ÄÁÏ´¦Àíº¯Êý -- ²ÄÁÏµÈ¼¶£¬1£º7ÐÇ£¬2£º8ÐÇ¡£
--=========================================================
function StarsNineSJ_IsMainMaterial(nItemID)
    if g_tabBindMainItem[1] == nItemID or g_tabBindMainItem[2] == nItemID 
    or g_tabUnbindMainItem[1] == nItemID or g_tabUnbindMainItem[2] == nItemID 
    or g_tabYuanbaoMainItem[1] == nItemID or g_tabYuanbaoMainItem[2] == nItemID then
        return 1
    end

    return 0
end

function StarsNineSJ_IsSupportMaterial(nItemID)

    if g_tabBindSupportItem[1] == nItemID or g_tabBindSupportItem[2] == nItemID 
    or g_tabUnbindSupportItem[1] == nItemID or g_tabUnbindSupportItem[2] == nItemID then
        return 1
    end

    return 0
end

function StarsNineSJ_GetMaterialMatchLevel(nBagPosSupportItem)

    -- Ö÷²ÄÁÏµÈ¼¶
    local nMainLevel = -1
    -- ¸¨Öú²ÄÁÏÈç¹ûÆ¥ÅäµÄ»°£¬Æ¥ÅäµÈ¼¶
    local bIsMatch = 0

    if g_nNewBagPosMainItem < 0 then
        return nMainLevel, bIsMatch
    end

    local nMainItemID = PlayerPackage : GetItemTableIndex( g_nNewBagPosMainItem )
    if nMainItemID <= 0 then
        return nMainLevel, bIsMatch
    end

    -- ²ÄÁÏµÈ¼¶£¬1£º7ÐÇ£¬2£º8ÐÇ¡£
    if g_tabBindMainItem[1] == nMainItemID or g_tabUnbindMainItem[1] == nMainItemID or g_tabYuanbaoMainItem[1] == nMainItemID then
        nMainLevel = 1
    end

    if g_tabBindMainItem[2] == nMainItemID or g_tabUnbindMainItem[2] == nMainItemID or g_tabYuanbaoMainItem[2] == nMainItemID then
        nMainLevel = 2
    end

    local nSupportItemID = PlayerPackage : GetItemTableIndex( nBagPosSupportItem )
    if nSupportItemID <= 0 then
        return nMainLevel, bIsMatch
    end

    if 1 == nMainLevel then
        if g_tabBindSupportItem[1] == nSupportItemID or g_tabUnbindSupportItem[1] == nSupportItemID then
            bIsMatch = 1   
        end
    end

    if 2 == nMainLevel then
        if g_tabBindSupportItem[2] == nSupportItemID or g_tabUnbindSupportItem[2] == nSupportItemID then
            bIsMatch = 1     
        end
    end

    return nMainLevel, bIsMatch
end

--=========================================================
-- ¹Ø±Õ½çÃæ
--=========================================================
function StarsNineSJ_OnClose()	
	this:Hide()
	StopCareObject_StarsNineSJ()
	-- ÖØÖÃ
	StarsNineSJ_Reset()
end

--=========================================================
-- ½çÃæÒþ²Ø
--=========================================================
function StarsNineSJ_OnHiden()
	StopCareObject_StarsNineSJ()
	-- ÖØÖÃ
	StarsNineSJ_Reset()
end

--=========================================================
-- ¹ØÐÄ²Ù×÷
--=========================================================
function BeginCareObject_StarsNineSJ()
	-- ¹ØÐÄ
	this:CareObject(g_objCared, 1, "StarsNineSJ")
end

function StopCareObject_StarsNineSJ()
	-- È¡Ïû¹ØÐÄ
	if nil ~= g_objCared and g_objCared > 0 then
		this:CareObject(g_objCared, 0, "StarsNineSJ")
	end
	g_npcObjId = -1
end

--=========================================================
-- ½ðÇ®Ë¢ÐÂ£º½çÃæ¸üÐÂµ÷ÓÃÒ»´Î ½ðÇ®ÊÂ¼þµ÷ÓÃÒ»´Î
--=========================================================
function StarsNineSJ_MoneyUpdate()
    StarsNineSJ_SelfMoney   : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY")) )
    StarsNineSJ_SelfJiaozi  : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )
end

--=========================================================
-- ½çÃæÎ»ÖÃ
--=========================================================
function StarsNineSJ_Frame_On_ResetPos()
    StarsNineSJ_Frame:SetProperty("UnifiedPosition", g_StarsNineSJ_Frame_UnifiedPosition)
end
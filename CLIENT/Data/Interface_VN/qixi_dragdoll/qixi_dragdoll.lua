-- QiXi_DragDoll ÆßÏ¦¹Ï·Ö»î¶¯¼¤»î½çÃæ 2019-6-24 lishilong
-- !!!reloadscript =QiXi_DragDoll
--
local MAX_OBJ_DISTANCE 	= 3.0
local g_objCared 		= -1
local g_npcObjId 		= -1
local g_QiXi_DragDoll_Frame_UnifiedPosition
local bCaredObj 		= 1
local bCaredMoney 		= 0

-- ¼¤»îÍÞÍÞ¿Ø¼þ
local g_tabControlWaWaGet  = {}
local g_tabControlWaWaDis  = {}

-- Client2µÄ¼¤»î¿Ø¼þ
local g_tabControlWaWaAct  = {}
-- Client3µÄ¼¤»î¿Ø¼þ
local g_tabControlWaWaAct2 = {}

-- ¸÷ÖÖAnimate
local g_tabAnimateLeaf  = {}
local g_tabAnimateAct   = {}
local g_tabAnimateFall  = {}

-- ¼¤»î±ê¼ÇÊý×é
local g_tabActMF        = {0,0,0,0,0,0,0}
-- Áì½±±ê¼Ç
local g_bGetedReward    = 0
-- È«·þ¼¤»îÊýÁ¿
local g_nTotalActNum    = 0
-- ¼¤»îÍ³¼ÆÊ±¼ä
local g_nCurDayWorld    = 0
-- È«·þ¹Ï·Ö×Ü·ÝÊý
local g_nMaxPriceNum    = 0
-- »î¶¯½×¶Î -1 Î´¿ªÆô£» -2ÒÑ½áÊø; 1 ½×¶Î1£¬Íæ¼Ò¼¤»î½×¶Î; 2 ½×¶Î2£¬½áËã½×¶Î; 3 ½×¶Î3£¬Áì½±½×¶Î
local g_nHuoDongType    = 0
-- ¿ÉÓÃµÀ¾ßÊýÁ¿
local g_nHaveItemNum    = 0
-- ±¾´Î¼¤»îµÄÍÞÍÞ
local g_nCurActWaWa     = 0

-- cdÊ±¼ä
local g_nCDTime         = 0
-- PlayÐÄÌø¼ÆÊý
local g_nTickPlay       = 0

-- 38002749 ¶¯×÷Àñ°ü
local g_nItemIDLiBaoAction	= 30103096

--=========================================================
-- PreLoad
--=========================================================
function QiXi_DragDoll_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT", false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", false)
	-- this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX", false)
	if 1 == bCaredMoney then
		this:RegisterEvent("MONEY_CHANGE_EX", false)
		this:RegisterEvent("MONEYJZ_CHANGE_EX", false)
	end
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

--=========================================================
-- OnLoad
--=========================================================
function QiXi_DragDoll_OnLoad()
    g_QiXi_DragDoll_Frame_UnifiedPosition = QiXi_DragDoll_FrameNULL:GetProperty("UnifiedPosition")
    
    g_tabControlWaWaGet[1]  = QiXi_DragDoll_Doll1_Get
    g_tabControlWaWaGet[2]  = QiXi_DragDoll_Doll2_Get
    g_tabControlWaWaGet[3]  = QiXi_DragDoll_Doll3_Get
    g_tabControlWaWaGet[4]  = QiXi_DragDoll_Doll4_Get
    g_tabControlWaWaGet[5]  = QiXi_DragDoll_Doll5_Get
    g_tabControlWaWaGet[6]  = QiXi_DragDoll_Doll6_Get
    g_tabControlWaWaGet[7]  = QiXi_DragDoll_Doll7_Get

    g_tabControlWaWaDis[1]  = QiXi_DragDoll_Doll1
    g_tabControlWaWaDis[2]  = QiXi_DragDoll_Doll2
    g_tabControlWaWaDis[3]  = QiXi_DragDoll_Doll3
    g_tabControlWaWaDis[4]  = QiXi_DragDoll_Doll4
    g_tabControlWaWaDis[5]  = QiXi_DragDoll_Doll5
    g_tabControlWaWaDis[6]  = QiXi_DragDoll_Doll6
    g_tabControlWaWaDis[7]  = QiXi_DragDoll_Doll7

    g_tabControlWaWaAct[1]  = QiXi_DragDoll_Display_Doll1
    g_tabControlWaWaAct[2]  = QiXi_DragDoll_Display_Doll2
    g_tabControlWaWaAct[3]  = QiXi_DragDoll_Display_Doll3
    g_tabControlWaWaAct[4]  = QiXi_DragDoll_Display_Doll4
    g_tabControlWaWaAct[5]  = QiXi_DragDoll_Display_Doll5
    g_tabControlWaWaAct[6]  = QiXi_DragDoll_Display_Doll6
    g_tabControlWaWaAct[7]  = QiXi_DragDoll_Display_Doll7

    g_tabControlWaWaAct2[1]  = QiXi_DragDoll_Final_Doll1
    g_tabControlWaWaAct2[2]  = QiXi_DragDoll_Final_Doll2
    g_tabControlWaWaAct2[3]  = QiXi_DragDoll_Final_Doll3
    g_tabControlWaWaAct2[4]  = QiXi_DragDoll_Final_Doll4
    g_tabControlWaWaAct2[5]  = QiXi_DragDoll_Final_Doll5
    g_tabControlWaWaAct2[6]  = QiXi_DragDoll_Final_Doll6
    g_tabControlWaWaAct2[7]  = QiXi_DragDoll_Final_Doll7

    g_tabAnimateLeaf[1]     = QiXi_DragDoll_Leaf1
    g_tabAnimateLeaf[2]     = QiXi_DragDoll_Leaf2
    g_tabAnimateLeaf[3]     = QiXi_DragDoll_Leaf3
    g_tabAnimateLeaf[4]     = QiXi_DragDoll_Leaf4
    g_tabAnimateLeaf[5]     = QiXi_DragDoll_Leaf5
    g_tabAnimateLeaf[6]     = QiXi_DragDoll_Leaf6

    g_tabAnimateAct[1]      = QiXi_DragDoll_Doll1_Animate
    g_tabAnimateAct[2]      = QiXi_DragDoll_Doll2_Animate
    g_tabAnimateAct[3]      = QiXi_DragDoll_Doll3_Animate
    g_tabAnimateAct[4]      = QiXi_DragDoll_Doll4_Animate
    g_tabAnimateAct[5]      = QiXi_DragDoll_Doll5_Animate
    g_tabAnimateAct[6]      = QiXi_DragDoll_Doll6_Animate
    g_tabAnimateAct[7]      = QiXi_DragDoll_Doll7_Animate

    g_tabAnimateFall[1]     = QiXi_DragDoll_Doll1_Fall
    g_tabAnimateFall[2]     = QiXi_DragDoll_Doll2_Fall
    g_tabAnimateFall[3]     = QiXi_DragDoll_Doll3_Fall
    g_tabAnimateFall[4]     = QiXi_DragDoll_Doll4_Fall
    g_tabAnimateFall[5]     = QiXi_DragDoll_Doll5_Fall
    g_tabAnimateFall[6]     = QiXi_DragDoll_Doll6_Fall
    g_tabAnimateFall[7]     = QiXi_DragDoll_Doll7_Fall
    
end

--=========================================================
-- OnEvent
--=========================================================
function QiXi_DragDoll_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 920190619 ) then
		-- 0 ¹Ø±Õ£¬1´ò¿ª£¬ 2Ë¢ÐÂ
		local nOpType 	= Get_XParam_INT(0)
		local objid 	= Get_XParam_INT(1)
		
		if 1 == bCaredObj and 1 == nOpType then
			if objid == nil or objid < 0 then
                if this:IsVisible() then
                    -- PushDebugMessage("objid == nil or objid < 0")
					QiXi_DragDoll_OnClose()
				end
			end
        end
        
        -- if 1 == bCaredObj  then
		-- 	if objid == nil or objid < 0 then
        --         if this:IsVisible() then
        --             if nil == objid then
        --                 PushDebugMessage("objid == nil")
        --             else
        --                 PushDebugMessage("objid".. objid)
        --             end
		-- 			QiXi_DragDoll_OnClose()
		-- 		end
		-- 	end
		-- end
		
		if 0 == nOpType then
			-- ¹Ø±Õ½çÃæ
            if this:IsVisible() then
                -- PushDebugMessage("2222222")
				QiXi_DragDoll_OnClose()
			end
			
		elseif 1 == nOpType then
			-- ´ò¿ª½çÃæ
			-- ¹Ø×¢npc
			if 1 == bCaredObj then
                g_npcObjId = objid
                -- PushDebugMessage("´ò¿ª½çÃæ g_npcObjId"..g_npcObjId)
				g_objCared = DataPool : GetNPCIDByServerID(tonumber(objid))
				BeginCareObject_QiXi_DragDoll()
			end

			-- ÏÔÊ¾½çÃæ
			-- ÎªÁË½â¾ö½çÃæ±»ÕÚµ²µÄÎÊÌâ£¬ÏÈ°Ñ½çÃæ¹ØÁË
            -- if this:IsVisible() then
            --     -- PushDebugMessage("3333333")
			-- 	QiXi_DragDoll_OnClose()
			-- end
            QiXi_DragDoll_Reset()
            QiXi_DragDoll_Frame_On_ResetPos()
			this:Show()
			QiXi_DragDoll_ParamInit()
			QiXi_DragDoll_MoneyUpdate()
			QiXi_DragDoll_Update(1)
			
		elseif 2 == nOpType then
			-- Ë¢ÐÂ½çÃæ
			if this:IsVisible() then
                -- ¿çÌìË¢ÐÂÌØÐ´ 
                if Get_XParam_INT(9) < 0 and g_nCurActWaWa > 0 then
                    QiXi_DragDoll_Reset()
                    QiXi_DragDoll_ParamInit()
                    QiXi_DragDoll_Update(0)
                else
                    QiXi_DragDoll_ParamInit()
                    QiXi_DragDoll_Update(0)
                end
            end
        elseif 3 == nOpType then
			-- Çåcd
			if this:IsVisible() then
                KillTimer("QiXi_DragDoll_TimeprocCD()")
                g_nCDTime = 0
			end
		end
	
	-- ÎïÆ·¸Ä±ä
	-- elseif ( event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible() ) then
	-- 	-- Ë¢ÐÂ½çÃæ
	-- 	if this:IsVisible() then
	-- 		QiXi_DragDoll_Update(0)
	-- 	end
	
	-- ============================================
	-- Í¨ÓÃÂß¼­
	elseif ( event == "OBJECT_CARED_EVENT" ) and 1 == bCaredObj then
		if(tonumber(arg0) ~= g_objCared) then
			return
		end
		-- Èç¹ûºÍNPCµÄ¾àÀë´óÓÚÒ»¶¨¾àÀë»òÕß±»É¾³ý£¬×Ô¶¯¹Ø±Õ
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			-- ¹Ø±Õ½çÃæ
			QiXi_DragDoll_OnClose()
		end	
		
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		QiXi_DragDoll_OnClose()
	
	elseif event == "MONEY_CHANGE_EX" or event == "MONEYJZ_CHANGE_EX" then
	-- elseif event == "MONEYJZ_CHANGE_EX" then
		QiXi_DragDoll_MoneyUpdate()
	
	elseif (event == "ADJEST_UI_POS" ) then
		QiXi_DragDoll_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		QiXi_DragDoll_Frame_On_ResetPos()
	end
end

--=========================================================
-- ½çÃæ²ÎÊý³õÊ¼»¯
--=========================================================
function QiXi_DragDoll_ParamInit()
    local nActMFToClient = Get_XParam_INT(2)
    for i = 1, table.getn(g_tabActMF) do 
        g_tabActMF[table.getn(g_tabActMF) + 1 - i] = math.mod(nActMFToClient, 10)
        nActMFToClient = math.floor(nActMFToClient / 10)
    end

    g_bGetedReward              = Get_XParam_INT(3)

    g_nTotalActNum              = Get_XParam_INT(4)
    g_nCurDayWorld              = Get_XParam_INT(5)
    g_nMaxPriceNum              = Get_XParam_INT(6)
    g_nHuoDongType              = Get_XParam_INT(7)

    g_nHaveItemNum              = Get_XParam_INT(8)

    g_nCurActWaWa               = Get_XParam_INT(9)
    if g_nCurActWaWa < 0 then
        g_nCurActWaWa = 0
    end

end

--=========================================================
-- ½çÃæ¸üÐÂ
--=========================================================
-- !!!reloadscript =QiXi_DragDoll
function QiXi_DragDoll_Update(bOpen)

	QiXi_DragDoll_Client1 : Show()
    QiXi_DragDoll_Client2 : Hide()
    QiXi_DragDoll_Client3 : Hide()

    -- Í£Ö¹ËùÓÐ¶¯»­
    for i = 1, table.getn(g_tabAnimateLeaf) do
        g_tabAnimateLeaf[i] : Play(false)
    end

    for i = 1, table.getn(g_tabAnimateAct) do
        g_tabAnimateAct[i] : Play(false)
    end

    for i = 1, table.getn(g_tabAnimateFall) do
        g_tabAnimateFall[i] : Play(false)
    end
    
    if g_nHuoDongType < 1 or g_nHuoDongType > 3 then
        PushDebugMessage("Tham s¯ giao di®n không hþp l®")
        return
    end
  
    -- ¼¤»îÍÞÍÞÏÔÊ¾
    local nActNum = 0 
    for i = 1, table.getn(g_tabActMF) do 
        if 1 == g_tabActMF[i] and g_nCurActWaWa ~= i then
            nActNum = nActNum + 1
            g_tabControlWaWaGet[i] : Show()
            g_tabControlWaWaDis[i] : Hide()
        else
            g_tabControlWaWaGet[i] : Hide()
            g_tabControlWaWaDis[i] : Show()
        end
    end

    -- ¶Ò»»µÀ¾ßÊýÁ¿
    if g_nHaveItemNum <= 0 then
        QiXi_DragDoll_ZongZi1_CurrencyText : SetText(ScriptGlobal_Format("#{QQFW_190620_86}", g_nHaveItemNum, 7))
    else   
        QiXi_DragDoll_ZongZi1_CurrencyText : SetText(ScriptGlobal_Format("#{QQFW_190620_77}", g_nHaveItemNum, 7))
    end

    -- »î¶¯½ØÖ¹Ê±¼ä
    -- QiXi_DragDoll_ZongZi1_InfoText1 : SetText("#{QQFW_190620_56}")

    -- ´¥·¢¼¤»îµÄ¶¨Ê±Æ÷
    if g_nCurActWaWa > 0 then
        g_nTickPlay = 0
        QiXi_DragDoll_TimeprocPlay() 
        SetTimer("QiXi_DragDoll", "QiXi_DragDoll_TimeprocPlay()", 500)
    end
end

--=========================================================
-- cd ÐÄÌø 1s
--=========================================================
function QiXi_DragDoll_TimeprocCD() 

    -- PushDebugMessage("QiXi_DragDoll_TimeprocCD"..g_nCDTime)
    g_nCDTime = g_nCDTime - 1
    if g_nCDTime <= 0 then
        g_nCDTime = 0
        KillTimer("QiXi_DragDoll_TimeprocCD()")
    end
end

--=========================================================
-- play ÐÄÌø 0.5s
--=========================================================
function QiXi_DragDoll_TimeprocPlay() 
    
    -- Ç°2s²¥·ÅÒ¶×ÓAnimate

    -- 0s¿ªÊ¼²¥·ÅµÄÒ¶×ÓAnimate
    if 0 == g_nTickPlay then       
        g_tabAnimateLeaf[1] : Play(true)
        g_tabAnimateLeaf[2] : Play(true)
    end

    -- 0.5s¿ªÊ¼²¥·ÅµÄÒ¶×ÓAnimate
    if 1 == g_nTickPlay then     
        g_tabAnimateLeaf[3] : Play(true)
        g_tabAnimateLeaf[4] : Play(true)
    end

    -- 1s¿ªÊ¼²¥·ÅµÄÒ¶×ÓAnimate
    if 2 == g_nTickPlay then     
        g_tabAnimateLeaf[5] : Play(true)
        g_tabAnimateLeaf[6] : Play(true)
    end

    -- 2s½áÊøËùÓÐÒ¶×Ó¶¯»­ ²¢ÇÒ²¥¼¤»î¶¯»­
    if 4 == g_nTickPlay then    
        for i = 1, table.getn(g_tabAnimateLeaf) do
            g_tabAnimateLeaf[i] : Play(false)
        end

        -- ½áÊø¶¨Ê±Æ÷
        KillTimer("QiXi_DragDoll_TimeprocPlay()")

        -- ¿ªÊ¼¶¯»­
        g_tabAnimateAct[g_nCurActWaWa] : Play(true)
    end

    g_nTickPlay = g_nTickPlay + 1
    
end

--=========================================================
-- Animate²¥·ÅÍê³ÉµÄ»Øµ÷ ¼¤»î
--=========================================================
function QiXi_DragDoll_OnAnimateActEnd()
	g_tabAnimateFall[g_nCurActWaWa] : Play(true)
end

--=========================================================
-- Animate²¥·ÅÍê³ÉµÄ»Øµ÷ µôÂä
--=========================================================
function QiXi_DragDoll_OnAnimateFallEnd()

    local bActAll = 1
    for i = 1, table.getn(g_tabActMF) do 
        if 0 == g_tabActMF[i] then
            bActAll = 0
            break
        end
    end

    if 1 == bActAll then
        QiXi_DragDoll_Client3 : Show()
    
        for i = 1, table.getn(g_tabControlWaWaAct2) do
            g_tabControlWaWaAct2[i] : Hide()    
        end

        g_tabControlWaWaAct2[g_nCurActWaWa] : Show()

        local theAction = DataPool:CreateActionItemForShow(g_nItemIDLiBaoAction, 1)
        QiXi_DragDoll_Final_Package : SetActionItem(theAction:GetID())
    else
        QiXi_DragDoll_Client2 : Show()
    
        for i = 1, table.getn(g_tabControlWaWaAct) do
            g_tabControlWaWaAct[i] : Hide()    
        end

        g_tabControlWaWaAct[g_nCurActWaWa] : Show()
    end
    
    g_tabControlWaWaGet[g_nCurActWaWa] : Show()

    g_nCurActWaWa = 0
end

--=========================================================
-- ÖØÖÃ½çÃæ
--=========================================================
function QiXi_DragDoll_Reset()
    KillTimer("QiXi_DragDoll_TimeprocPlay()")
    KillTimer("QiXi_DragDoll_TimeprocCD()")
    g_nCDTime = 0
    g_nTickPlay = 0
    g_nCurActWaWa = 0

    -- Í£Ö¹ËùÓÐ¶¯»­
    for i = 1, table.getn(g_tabAnimateLeaf) do
        g_tabAnimateLeaf[i] : Play(false)
    end

    for i = 1, table.getn(g_tabAnimateAct) do
        g_tabAnimateAct[i] : Play(false)
    end

    for i = 1, table.getn(g_tabAnimateFall) do
        g_tabAnimateFall[i] : Play(false)
    end
end

--=========================================================
--°ïÖú°´Å¥
--=========================================================
function QiXi_DragDoll_HelpClick()
    -- ½èÓÃÒ»ÏÂ±ðÈËµÄÍ¨µÀ£¬ ÆßÏ¦¹Ï·Ö»î¶¯ 
    PushEvent("CCSHOP_HELP", 97)
end

--=========================================================
-- ½çÃæÈ·ÈÏ°´Å¥ ¼¤»î
--=========================================================
function QiXi_DragDoll_ConfirmClick()

    if g_nCDTime > 0 then
        PushDebugMessage(ScriptGlobal_Format("#{QQFW_190620_78}", g_nCDTime))
        return
    end

    g_nCDTime = 5
    SetTimer("QiXi_DragDoll", "QiXi_DragDoll_TimeprocCD()", 1000)

    -- PushDebugMessage("xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx")

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnUIEvent" )
		Set_XSCRIPT_ScriptID(790010)
		Set_XSCRIPT_Parameter(0, g_npcObjId)					
		Set_XSCRIPT_Parameter(1, 1)				
		Set_XSCRIPT_ParamCount(2)
    Send_XSCRIPT()
    
    -- PushDebugMessage("½çÃæÈ·ÈÏ°´Å¥ g_npcObjId"..g_npcObjId)
end

--=========================================================
-- ¹Ø±ÕÐ¡½çÃæ
--=========================================================
function QiXi_DragDoll_OnCloseClient2()
    QiXi_DragDoll_Update(0)
end

--=========================================================
-- ¹Ø±Õ½çÃæ
--=========================================================
function QiXi_DragDoll_OnClose()	
	this:Hide()
	StopCareObject_QiXi_DragDoll()
	-- ÖØÖÃ
	QiXi_DragDoll_Reset()
end

--=========================================================
-- ½çÃæÒþ²Ø
--=========================================================
function QiXi_DragDoll_OnHiden()
	StopCareObject_QiXi_DragDoll()
	-- ÖØÖÃ
	QiXi_DragDoll_Reset()
end

--=========================================================
-- ¹ØÐÄ²Ù×÷
--=========================================================
function BeginCareObject_QiXi_DragDoll()
	-- ¹ØÐÄ
	this:CareObject(g_objCared, 1, "QiXi_DragDoll")
end

function StopCareObject_QiXi_DragDoll()
	-- È¡Ïû¹ØÐÄ
	if nil ~= g_objCared and g_objCared > 0 then
		this:CareObject(g_objCared, 0, "QiXi_DragDoll")
	end
    g_npcObjId = -1
    
    -- PushDebugMessage("È¡Ïû¹ØÐÄ g_npcObjId"..g_npcObjId)
end

--=========================================================
-- ½ðÇ®Ë¢ÐÂ£º½çÃæ¸üÐÂµ÷ÓÃÒ»´Î ½ðÇ®ÊÂ¼þµ÷ÓÃÒ»´Î
--=========================================================
function QiXi_DragDoll_MoneyUpdate()
end

--=========================================================
-- ½çÃæÎ»ÖÃ
--=========================================================
function QiXi_DragDoll_Frame_On_ResetPos()
	QiXi_DragDoll_FrameNULL:SetProperty("UnifiedPosition", g_QiXi_DragDoll_Frame_UnifiedPosition)
end
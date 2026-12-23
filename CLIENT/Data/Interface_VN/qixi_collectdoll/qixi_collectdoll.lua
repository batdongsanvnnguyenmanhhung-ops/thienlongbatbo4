-- QiXi_CollectDoll ÆßÏ¦¹Ï·Ö»î¶¯Õ¹Ê¾½çÃæ 2019-6-24 lishilong
-- !!!reloadscript =QiXi_CollectDoll
--
local MAX_OBJ_DISTANCE 	= 3.0
local g_objCared 		= -1
local g_npcObjId 		= -1
local g_QiXi_CollectDoll_Frame_UnifiedPosition
local bCaredObj 		= 0
local bCaredMoney 		= 0

-- ¼¤»îÍÞÍÞ¿Ø¼þ
local g_tabControlWaWaGet  = {}
local g_tabControlWaWaDis  = {}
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
-- Ê£ÓàÊ±¼ä
local g_nRemainToTalSecond  = 0

-- Ç°ÖÃ»î¶¯ÊÇ·ñÍê³É
local g_bPreEvent1Finish    = 0
local g_bPreEvent2Finish    = 0
local g_bPreEvent3Finish    = 0

-- ½ñÌìÊÇ·ñÁìÈ¡ÏªÄïÐÅ
local g_bGetLetterToday     = 0
local g_bHaveLetterNum      = 0

-- ½áËãÊ±¼ä£¬ÓÃÓÚÏÔÊ¾
local g_nTimeJieSuanMonth   = 8
local g_nTimeJieSuanDay     = 14

-- ½áËãÊ±¼ä£¬ÓÃÓÚÅÐ¶ÏworldÉÏµÄÊ±¼äÊÇ·ñÒ²¸üÐÂµ½½áËãÊ±¼äÁË
local g_nTimeJieSuanForSetp = 20210814 -- 20200825

-- 1 ÕÒx¹«×Ó ÆëÈýÀÉ AutoRuntoTargetExWithName
-- 2 ÕÒy¹ÃÄï ÏªÄï AutoRuntoTargetExWithName
local g_infoNPCGoto     = 
{
    -- ÕÒÆëÈýÀÉ
    [1] = {nSceneID = 1, nPosX = 262, nPosY = 319, strNPCName = "T« Tam Lang", strMsg = "#{QQFW_190620_116}"},
    -- ÁìÈ¡ÏªÄïÐÅ
    [2] = {nSceneID = 1, nPosX = 328, nPosY = 306, strNPCName = "Khê Nß½ng", strMsg = "#{QQFW_190620_110}"},
    -- ÈµÇÅÏà»á
    [3] = {nSceneID = 30, nPosX = 223, nPosY = 138, strNPCName = "Linh Thß¾c Tiên TØ", strMsg = "#{QQFW_190620_104}"},
    -- »¨ºÃÇéÅ¨
    [4] = {nSceneID = 30, nPosX = 223, nPosY = 138, strNPCName = "Linh Thß¾c Tiên TØ", strMsg = "#{QQFW_190620_105}"},
    -- »ª·þ¼ÎÒö
    [5] = {nSceneID = 1, nPosX = 328, nPosY = 306, strNPCName = "Khê Nß½ng", strMsg = "#{QQFW_190620_106}"},
}

local g_nLimitLevel     = 30

--=========================================================
-- PreLoad
--=========================================================
function QiXi_CollectDoll_PreLoad()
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
function QiXi_CollectDoll_OnLoad()
    g_QiXi_CollectDoll_Frame_UnifiedPosition = QiXi_CollectDoll_Frame:GetProperty("UnifiedPosition")

    g_tabControlWaWaGet[1] = QiXi_CollectDoll_Doll1_Get
    g_tabControlWaWaGet[2] = QiXi_CollectDoll_Doll2_Get
    g_tabControlWaWaGet[3] = QiXi_CollectDoll_Doll3_Get
    g_tabControlWaWaGet[4] = QiXi_CollectDoll_Doll4_Get
    g_tabControlWaWaGet[5] = QiXi_CollectDoll_Doll5_Get
    g_tabControlWaWaGet[6] = QiXi_CollectDoll_Doll6_Get
    g_tabControlWaWaGet[7] = QiXi_CollectDoll_Doll7_Get

    g_tabControlWaWaDis[1] = QiXi_CollectDoll_Doll1_Dis
    g_tabControlWaWaDis[2] = QiXi_CollectDoll_Doll2_Dis
    g_tabControlWaWaDis[3] = QiXi_CollectDoll_Doll3_Dis
    g_tabControlWaWaDis[4] = QiXi_CollectDoll_Doll4_Dis
    g_tabControlWaWaDis[5] = QiXi_CollectDoll_Doll5_Dis
    g_tabControlWaWaDis[6] = QiXi_CollectDoll_Doll6_Dis
    g_tabControlWaWaDis[7] = QiXi_CollectDoll_Doll7_Dis
end

--=========================================================
-- OnEvent
--=========================================================
function QiXi_CollectDoll_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 920190618 ) then
		-- 0 ¹Ø±Õ£¬1´ò¿ª£¬ 2Ë¢ÐÂ
		local nOpType 	= Get_XParam_INT(0)
		local objid 	= Get_XParam_INT(1)
		
		if 1 == bCaredObj then
			if objid == nil or objid < 0 then
				if this:IsVisible() then
					QiXi_CollectDoll_OnClose()
				end
			end
		end
		
		if 0 == nOpType then
			-- ¹Ø±Õ½çÃæ
			if this:IsVisible() then
				QiXi_CollectDoll_OnClose()
			end
			
		elseif 1 == nOpType then
			-- ´ò¿ª½çÃæ
			-- ¹Ø×¢npc
			if 1 == bCaredObj then
				g_npcObjId = objid
				g_objCared = DataPool : GetNPCIDByServerID(tonumber(objid))
				BeginCareObject_QiXi_CollectDoll()
			end

			-- ÏÔÊ¾½çÃæ
			-- ÎªÁË½â¾ö½çÃæ±»ÕÚµ²µÄÎÊÌâ£¬ÏÈ°Ñ½çÃæ¹ØÁË
			-- if this:IsVisible() then
			-- 	QiXi_CollectDoll_OnClose()
			-- end
            QiXi_CollectDoll_Reset()
            QiXi_CollectDoll_Frame_On_ResetPos()
			this:Show()
			QiXi_CollectDoll_ParamInit()
			QiXi_CollectDoll_MoneyUpdate()
			QiXi_CollectDoll_Update(1)
			
		elseif 2 == nOpType then
			-- Ë¢ÐÂ½çÃæ
            if this:IsVisible() then
                QiXi_CollectDoll_Reset()
				QiXi_CollectDoll_ParamInit()
				QiXi_CollectDoll_Update(0)
			end
		end
    
    -- ¿Í»§¶ËÑ°Â·
    elseif ( event == "UI_COMMAND" and tonumber(arg0) == 920190622 ) then
        local nOpType 	= Get_XParam_INT(0)
        -- 1 ÕÒx¹«×Ó AutoRuntoTargetExWithName
        -- 2 ÕÒy¹ÃÄï AutoRuntoTargetExWithName
        -- if 1 == nOpType then
        --     AutoRuntoTargetExWithName(g_infoNPCGoto[1].nPosX, g_infoNPCGoto[1].nPosY, g_infoNPCGoto[1].nSceneID, g_infoNPCGoto[1].strNPCName)
        --     -- ¹Ø±Õ½çÃæ
		-- 	if this:IsVisible() then
		-- 		QiXi_CollectDoll_OnClose()
		-- 	end
        -- end

        -- if 2 == nOpType then
        --     AutoRuntoTargetExWithName(g_infoNPCGoto[2].nPosX, g_infoNPCGoto[2].nPosY, g_infoNPCGoto[2].nSceneID, g_infoNPCGoto[2].strNPCName)
        --     -- ¹Ø±Õ½çÃæ
		-- 	if this:IsVisible() then
		-- 		QiXi_CollectDoll_OnClose()
		-- 	end
        -- end

        QiXi_CollectDoll_AutoGoNPC(nOpType)

	-- ÎïÆ·¸Ä±ä
	-- elseif ( event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible() ) then
	-- 	-- Ë¢ÐÂ½çÃæ
	-- 	if this:IsVisible() then
	-- 		QiXi_CollectDoll_Update(0)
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
			QiXi_CollectDoll_OnClose()
		end	
		
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		QiXi_CollectDoll_OnClose()
	
	elseif event == "MONEY_CHANGE_EX" or event == "MONEYJZ_CHANGE_EX" then
	-- elseif event == "MONEYJZ_CHANGE_EX" then
		QiXi_CollectDoll_MoneyUpdate()
	
	elseif (event == "ADJEST_UI_POS" ) then
		QiXi_CollectDoll_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		QiXi_CollectDoll_Frame_On_ResetPos()
	end
end

--=========================================================
-- ½çÃæ²ÎÊý³õÊ¼»¯
--=========================================================
function QiXi_CollectDoll_ParamInit()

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

    local nDiffDay              = Get_XParam_INT(8)
    local nTodayRemainSecond    = Get_XParam_INT(9)

    g_nRemainToTalSecond    = nDiffDay * 86400 + nTodayRemainSecond

    g_bPreEvent1Finish          = Get_XParam_INT(10)
    g_bPreEvent2Finish          = Get_XParam_INT(11)
    g_bPreEvent3Finish          = Get_XParam_INT(12)

    g_bGetLetterToday           = Get_XParam_INT(13)
    g_bHaveLetterNum            = Get_XParam_INT(14)
end

--=========================================================
-- ½çÃæ¸üÐÂ
--=========================================================
-- !!!reloadscript =QiXi_CollectDoll
function QiXi_CollectDoll_Update(bOpen)

    if g_nHuoDongType < 1 or g_nHuoDongType > 3 then
        PushDebugMessage("Tham s¯ giao di®n không hþp l®")
        return
    end

    -- ÊÇ·ñÏÔÊ¾Ë¢ÐÂÌáÊ¾£¬·Ç¼¤»î½×¶Î²»ÏÔÊ¾
    if 1 == g_nHuoDongType then
        QiXi_CollectDoll_RefreshText : Show()
    else
        QiXi_CollectDoll_RefreshText : Hide()
    end

    -- ÊÇ·ñÏÔÊ¾Ç°ÖÃ»î¶¯°´Å¥ÃÉ°æ£¬·Ç¼¤»î½×¶Î²»ÏÔÊ¾ »»ÁíÒ»Ì×ÃÉ°æ
    if 1 == g_nHuoDongType then
        QiXi_CollectDoll_Area1 : Show()
        QiXi_CollectDoll_Area2 : Hide()
    else
        QiXi_CollectDoll_Area1 : Hide()
        QiXi_CollectDoll_Area2 : Show()
    end

    -- Ç°ÖÃ»î¶¯Íê³ÉÇé¿öÉèÖÃ
    if 1 == g_bPreEvent1Finish then
        QiXi_CollectDoll_Action01_Finish : Show()
        QiXi_CollectDoll_Action01_Undone : Hide()
        QiXi_CollectDoll_Action01_Button : Disable()
    else
        QiXi_CollectDoll_Action01_Finish : Hide()
        QiXi_CollectDoll_Action01_Undone : Show()
        QiXi_CollectDoll_Action01_Button : Enable() 
    end

    if 1 == g_bPreEvent2Finish then
        QiXi_CollectDoll_Action02_Finish : Show()
        QiXi_CollectDoll_Action02_Undone : Hide()
        QiXi_CollectDoll_Action02_Button : Disable()
    else
        QiXi_CollectDoll_Action02_Finish : Hide()
        QiXi_CollectDoll_Action02_Undone : Show()
        QiXi_CollectDoll_Action02_Button : Enable() 
    end

    if 1 == g_bPreEvent3Finish then
        QiXi_CollectDoll_Action03_Finish : Show()
        QiXi_CollectDoll_Action03_Undone : Hide()
        QiXi_CollectDoll_Action03_Button : Disable()
    else
        QiXi_CollectDoll_Action03_Finish : Hide()
        QiXi_CollectDoll_Action03_Undone : Show()
        QiXi_CollectDoll_Action03_Button : Enable() 
    end

    -- ¼¤»îÍÞÍÞÏÔÊ¾
    local nActNum = 0 
    for i = 1, table.getn(g_tabActMF) do 
        if 1 == g_tabActMF[i] then
            nActNum = nActNum + 1
            g_tabControlWaWaGet[i] : Show()
            g_tabControlWaWaDis[i] : Hide()
        else
            g_tabControlWaWaGet[i] : Hide()
            g_tabControlWaWaDis[i] : Show()
        end
    end

    -- ¸öÈË¼¤»îÊýÁ¿ÃèÊö
    QiXi_CollectDoll_ActivateText : SetText(ScriptGlobal_Format("#{QQFW_190620_55}", nActNum, table.getn(g_tabActMF)))
    
    -- È«·þ×Ü¼¤»îÍ³¼ÆÏÔÊ¾
    -- PushDebugMessage("g_nCurDayWorld"..g_nCurDayWorld)

    local nTempValue = math.mod(g_nCurDayWorld, 10000)

    local nShowMonth = math.floor(nTempValue / 100)
    local nShowDay  = math.mod(nTempValue, 100)

    if nShowMonth >= g_nTimeJieSuanMonth and nShowDay >= g_nTimeJieSuanDay then
        nShowMonth = g_nTimeJieSuanMonth
        nShowDay = g_nTimeJieSuanDay
    end

    QiXi_CollectDoll_CollectNumText : SetText(ScriptGlobal_Format("#{QQFW_190620_16}", nShowMonth, nShowDay, 0, g_nTotalActNum))

    -- Èý½×¶ÎÇÒÓÐÁì½±×Ê¸ñµÄÈË»»ÁíÒ»¸öÎÄ±¾
    if 3 == g_nHuoDongType and nActNum >= table.getn(g_tabActMF) then
        QiXi_CollectDoll_CollectNumText : SetText(ScriptGlobal_Format("#{QQFW_190620_10}", g_nTotalActNum))
    end

    -- PushDebugMessage("g_nHuoDongType"..g_nHuoDongType.."g_bGetLetterToday"..g_bGetLetterToday.."g_bHaveLetterNum"..g_bHaveLetterNum)
    -- ÓÒÏÂ½Ç°´Å¥µÄ×´Ì¬
    if 1 == g_nHuoDongType then
        if 1 == g_bGetLetterToday then
            -- ÒÑÁìÈ¡ÏªÄïÐÅ
            if g_bHaveLetterNum > 0 then
                -- °üÀïÓÐÐÅ
                -- Ç°ÍùÆßÇÉÍ¥QQFW_190620_12
                QiXi_CollectDoll_Button : SetText("#{QQFW_190620_12}")
                QiXi_CollectDoll_Button : SetToolTip("#{QQFW_190620_93}")    
                QiXi_CollectDoll_Button : Enable()  
                QiXi_CollectDoll_Button_Tips : Show()
            else
                -- °üÀïÃ»ÐÅ
                -- Ç°ÍùÆßÇÉÍ¥QQFW_190620_12
                QiXi_CollectDoll_Button : SetText("#{QQFW_190620_12}")
                QiXi_CollectDoll_Button : SetToolTip("#{QQFW_190620_93}")    
                QiXi_CollectDoll_Button : Enable()  
                QiXi_CollectDoll_Button_Tips : Hide()
            end   
        else
            -- ½ñÌì»¹Ã»ÁìÏªÄïÐÅ
            if 1 == g_bPreEvent1Finish and 1 == g_bPreEvent2Finish and 1 == g_bPreEvent3Finish then
                -- Ç°ÖÃÈÎÎñ¶¼Íê³ÉÁË
                -- ²»¹Ü°üÀïÓÐÃ»ÓÐÐÅ¶¼È¥ÁìÁËÏÈ
                -- ÁìÈ¡ÏªÄïÐÅQQFW_190620_107
                QiXi_CollectDoll_Button : SetText("#{QQFW_190620_107}")
                QiXi_CollectDoll_Button : SetToolTip("#{QQFW_190620_108}")   
                QiXi_CollectDoll_Button : Enable()  
                QiXi_CollectDoll_Button_Tips : Show()    
            else
                -- »¹ÓÐÇ°ÖÃÈÎÎñÃ»ÓÐÍê³É
                if g_bHaveLetterNum > 0 then
                    -- °üÀïÓÐÐÅ
                    -- Ç°ÍùÆßÇÉÍ¥QQFW_190620_12
                    QiXi_CollectDoll_Button : SetText("#{QQFW_190620_12}")
                    QiXi_CollectDoll_Button : SetToolTip("#{QQFW_190620_93}")    
                    QiXi_CollectDoll_Button : Enable()  
                    QiXi_CollectDoll_Button_Tips : Show()
                else
                    -- °üÀïÃ»ÐÅ
                    -- ÁìÈ¡ÏªÄïÐÅQQFW_190620_107
                    QiXi_CollectDoll_Button : SetText("#{QQFW_190620_107}")
                    QiXi_CollectDoll_Button : SetToolTip("#{QQFW_190620_108}")   
                    QiXi_CollectDoll_Button : Enable()  
                    QiXi_CollectDoll_Button_Tips : Hide()  
                end         
            end
        end      

        -- ÌØÊâ´¦Àí¼¯ÆëÁËÍÞÍÞµÄÇé¿ö
        if nActNum >= table.getn(g_tabActMF) then
            QiXi_CollectDoll_Button_Tips : Hide()  
        end
    end 

    if 2 == g_nHuoDongType then
        -- ½áËãÖÐ QQFW_190620_13
        QiXi_CollectDoll_Button2 : SetText("#{QQFW_190620_13}")
        QiXi_CollectDoll_Button2 : Disable()      
        QiXi_CollectDoll_Button2 : SetToolTip("")    
        QiXi_CollectDoll_Button2_Tips : Hide()  
    end

    if 3 == g_nHuoDongType then
        if nActNum >= table.getn(g_tabActMF) then
            if 0 == g_bGetedReward then
                -- ÁìÈ¡½±Àø QQFW_190620_14
                QiXi_CollectDoll_Button2 : SetText("#{QQFW_190620_14}")
                QiXi_CollectDoll_Button2 : Enable()
                QiXi_CollectDoll_Button2 : SetToolTip("")    
                QiXi_CollectDoll_Button2_Tips : Show()
            else
                -- ÒÑÁìÈ¡ 
                QiXi_CollectDoll_Button2 : SetText("#{QQFW_190620_139}")
                QiXi_CollectDoll_Button2 : Disable()
                QiXi_CollectDoll_Button2 : SetToolTip("")    
                QiXi_CollectDoll_Button2_Tips : Hide()  
            end        
        else
            -- ÒÑ½áÊø QQFW_190620_15
            QiXi_CollectDoll_Button2 : SetText("#{QQFW_190620_15}")
            QiXi_CollectDoll_Button2 : Disable()
            QiXi_CollectDoll_Button2 : SetToolTip("")    
            QiXi_CollectDoll_Button2_Tips : Hide()  
        end
    end

    -- ºìÉ«ÎÄ±¾ÏÔÊ¾Çø
    -- if 1 == g_nHuoDongType then
    --     QiXi_CollectDoll_CountDown : SetText("#{QQFW_190620_56}")
    --     QiXi_CollectDoll_Timeproc()
    --     SetTimer("QiXi_CollectDoll", "QiXi_CollectDoll_Timeproc()", 1000)
    -- end

    -- QiXi_CollectDoll_CountDown : SetText("#{QQFW_190620_56}")
    QiXi_CollectDoll_Timeproc()
    SetTimer("QiXi_CollectDoll", "QiXi_CollectDoll_Timeproc()", 1000)

    if (2 == g_nHuoDongType or 3 == g_nHuoDongType) and g_nCurDayWorld >= g_nTimeJieSuanForSetp then
        KillTimer("QiXi_CollectDoll_Timeproc()")
        -- ºìÉ«ÎÄ±¾ÏÔÊ¾Çø
        if nActNum >= table.getn(g_tabActMF) then
            -- »ñ½±µÄÍæ¼Ò
            local nPriceNum = math.ceil(g_nMaxPriceNum / g_nTotalActNum)
            QiXi_CollectDoll_CountDown : SetText(ScriptGlobal_Format("#{QQFW_190620_25}", nPriceNum))
            -- QiXi_CollectDoll_CountDownNum  : SetText("#{QQFW_190620_26}")
        else
            -- Î´»ñ½±µÄÍæ¼Ò
            QiXi_CollectDoll_CountDown : SetText(ScriptGlobal_Format("#{QQFW_190620_28}", g_nTimeJieSuanMonth, g_nTimeJieSuanDay, 0, 0))
            -- QiXi_CollectDoll_CountDownNum  : SetText("#{QQFW_190620_29}")
        end
    end
end

--=========================================================
-- µ¹¼ÆÊ±
--=========================================================
function QiXi_CollectDoll_Timeproc() 

    -- PushDebugMessage("QiXi_CollectDoll_Timeproc")

    local nTempValue = g_nRemainToTalSecond

    local nShowDay = math.floor(nTempValue / 86400)
    nTempValue = math.mod(nTempValue, 86400)

    local nShowHour = math.floor(nTempValue / 3600)
    nTempValue = math.mod(nTempValue, 3600)

    local nShowMintue= math.floor(nTempValue / 60)
    local nShowSecond = math.mod(nTempValue, 60)
   
    QiXi_CollectDoll_CountDown  : SetText(ScriptGlobal_Format("#{QQFW_190620_56}", nShowDay, nShowHour, nShowMintue, nShowSecond))
    -- QiXi_CollectDoll_CountDownNum  : SetText(ScriptGlobal_Format("#{QQFW_190620_64}", nShowDay, nShowHour, nShowMintue, nShowSecond))

    g_nRemainToTalSecond = g_nRemainToTalSecond - 1

    if g_nRemainToTalSecond < 0 then
        g_nRemainToTalSecond = 0
    end
end

--=========================================================
-- ÖØÖÃ½çÃæ
--=========================================================
function QiXi_CollectDoll_Reset()
    KillTimer("QiXi_CollectDoll_Timeproc()")
end

--=========================================================
-- ×Ô¶¯Ñ°Â·°´Å¥
--=========================================================
function QiXi_CollectDoll_AutoGoNPC(nIndex)

    local subItem = g_infoNPCGoto[nIndex]
    if nil == subItem then
        return
    end

    -- ÊÇ·ñÔÚ¼¤»î½×¶Î
    if 1 ~= g_nHuoDongType then
        PushDebugMessage("#{QQFW_190620_102}")
        return
    end

    -- µÈ¼¶ÅÐ¶Ï
    local nLevel =Player:GetLevel()
    if nLevel < g_nLimitLevel then
        PushDebugMessage("#{QQFW_190620_103}")
        return
    end

    AutoRuntoTargetExWithName(subItem.nPosX, subItem.nPosY, subItem.nSceneID, subItem.strNPCName)

    if "" ~= subItem.strMsg then
        PushDebugMessage(subItem.strMsg)
    end

    -- ¹Ø±Õ½çÃæ
    if this:IsVisible() then
        QiXi_CollectDoll_OnClose()
    end
end

--=========================================================
-- ½çÃæÈ·ÈÏ°´Å¥
--=========================================================
function QiXi_CollectDoll_ConfirmClick()
    -- ²ÎÓë»î¶¯ 2 ÁìÈ¡½±Àø 3
    local nClickType = 0
    if 1 == g_nHuoDongType then
        nClickType = 2
    end

    if 3 == g_nHuoDongType then
        nClickType = 3
    end

    if 0 == nClickType then
        PushDebugMessage("Tham s¯ giao di®n không hþp l® 2")
        return
    end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnUIEvent" )
		Set_XSCRIPT_ScriptID(790010)
		Set_XSCRIPT_Parameter(0, -1)					
		Set_XSCRIPT_Parameter(1, nClickType)				
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

--=========================================================
--°ïÖú°´Å¥
--=========================================================
function QiXi_CollectDoll_HelpClick()
    -- ½èÓÃÒ»ÏÂ±ðÈËµÄÍ¨µÀ£¬ ÆßÏ¦¹Ï·Ö»î¶¯ 
    PushEvent("CCSHOP_HELP", 98)
end

--=========================================================
-- ¹Ø±Õ½çÃæ
--=========================================================
function QiXi_CollectDoll_OnClose()	
    -- PushDebugMessage("QiXi_CollectDoll_OnClose")
	this:Hide()
	StopCareObject_QiXi_CollectDoll()
	-- ÖØÖÃ
	QiXi_CollectDoll_Reset()
end

--=========================================================
-- ½çÃæÒþ²Ø
--=========================================================
function QiXi_CollectDoll_OnHiden()
    -- PushDebugMessage("QiXi_CollectDoll_OnHiden")
	StopCareObject_QiXi_CollectDoll()
	-- ÖØÖÃ
	QiXi_CollectDoll_Reset()
end

--=========================================================
-- ¹ØÐÄ²Ù×÷
--=========================================================
function BeginCareObject_QiXi_CollectDoll()
	-- ¹ØÐÄ
	this:CareObject(g_objCared, 1, "QiXi_CollectDoll")
end

function StopCareObject_QiXi_CollectDoll()
	-- È¡Ïû¹ØÐÄ
	if nil ~= g_objCared and g_objCared > 0 then
		this:CareObject(g_objCared, 0, "QiXi_CollectDoll")
	end
	g_npcObjId = -1
end

--=========================================================
-- ½ðÇ®Ë¢ÐÂ£º½çÃæ¸üÐÂµ÷ÓÃÒ»´Î ½ðÇ®ÊÂ¼þµ÷ÓÃÒ»´Î
--=========================================================
function QiXi_CollectDoll_MoneyUpdate()
end

--=========================================================
-- ½çÃæÎ»ÖÃ
--=========================================================
function QiXi_CollectDoll_Frame_On_ResetPos()
	QiXi_CollectDoll_Frame:SetProperty("UnifiedPosition", g_QiXi_CollectDoll_Frame_UnifiedPosition)
end
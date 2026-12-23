-- JinLiMain 2019ÖÐÇï½õÀð 2019-8-1 lishilong
-- !!!reloadscript =JinLiMain
--
local MAX_OBJ_DISTANCE 	= 3.0
local g_objCared 		= -1
local g_npcObjId 		= -1
local g_JinLiMain_Frame_UnifiedPosition
local bCaredObj 		= 0
local bCaredMoney 		= 0

-- ÊÇ·ñ´ò¿ª¹ã¸æ½çÃæ Ä¿Ç°ÔÝÊ±¹ØµôÁË
local bOpenRewardShow	= 0

-- µ±Ç°·þÎñÆ÷Ê±¼äÌìÊý
local g_nCurDayServer   = 0
-- »î¶¯¿ªÆôÊ±¼ä ·ÏÆú ²»ÓÃÁË
-- local g_nDayStart   	= 0
-- ½ñÌìÊÇ·ñÓÃ¹ýÔÂ±ý
local g_bIsUseYueBing	= 0
-- ÊÇ·ñÒÑ¾­¹ýÁË°ï»á½õÀð´«µÝÊ±¼ä
local g_bFinishBangHuiLucky	= 0

-- -- NPCÑ°Â·ÐÅÏ¢ ËÕÖÝ£¨251,265£©ÔÂÏËÏË
local g_infoNPCGoto     = 
{
	-- NPCÑ°Â·ÐÅÏ¢ ÂåÑô£¨264,243£©µä·å
	[1] = {nSceneID = 0, nPosX = 264, nPosY = 243, strNPCName = "Ði¬n Phong"},
	-- NPCÑ°Â·ÐÅÏ¢ ËÕÖÝ£¨299,316£©ÎäÉñÏñ
    [2] = {nSceneID = 1, nPosX = 299, nPosY = 316, strNPCName = "Tßþng Võ Thánh"},
}

-- ½õÀðÊýÁ¿
local g_nMaxJinLiNum	= 7

-- »î¶¯Ê±¼ä
-- µÚÒ»½×¶Î ³éÈ¡½õÀð
local g_TimeStart					= 20210924		-- 20201116		-- 20190905
local g_TimeStep1End				= 20210930		-- 20201122		-- 20190911
-- µÚ¶þ½×¶Î ´«µÝ½õÀð
local g_TimeStep2Start				= 20211001		-- 20201123		-- 20190912
local g_TimeEnd						= 20211007		-- 20201129		-- 20190918
-- Áì½±½×¶ÎÊÇÒ»¸ö»î¶¯Ê±¼äµÄÑÓÐø¡£
local g_RewardTimeStart				= 20211008		-- 20201130		-- 20190919
local g_RewardTimeEnd				= 20211010		-- 20201202		-- 20190925
-- °ï»á½õÀð¿ªÆôÊ±¼ä
local g_TimeBangHuiDay				= 20211001		-- 20201123		-- 20190913

-- ÎªÁË±ÜÃâ¿çÔÂ¼ÆËã Ôö¼Ó»î¶¯µÚxÌìµÄÊý×é
local g_tabTimeStep1				=
{
	[1] = 20210924,			-- [1] = 20201116,			-- [1] = 20190905,
	[2] = 20210925,			-- [2] = 20201117,			-- [2] = 20190906,
	[3] = 20210926,			-- [3] = 20201118,			-- [3] = 20190907,
	[4] = 20210927,			-- [4] = 20201119,			-- [4] = 20190908,
	[5] = 20210928,			-- [5] = 20201120,			-- [5] = 20190909,
	[6] = 20210929,			-- [6] = 20201121,			-- [6] = 20190910,
	[7] = 20210930,			-- [7] = 20201122,			-- [7] = 20190911,
}

local g_tabTimeStep2				=
{
	[1] = 20211001,			-- [1] = 20201123,			-- [1] = 20190912,
	[2] = 20211002,			-- [2] = 20201124,			-- [2] = 20190913,
	[3] = 20211003,			-- [3] = 20201125,			-- [3] = 20190914,
	[4] = 20211004,			-- [4] = 20201126,			-- [4] = 20190915,
	[5] = 20211005,			-- [5] = 20201127,			-- [5] = 20190916,
	[6] = 20211006,			-- [6] = 20201128,			-- [6] = 20190917,
	[7] = 20211007,			-- [7] = 20201129,			-- [7] = 20190918,
}

-- xÔÂxºÅ³é³öµÄ×Öµä
local g_tabStrDicOpenTime	=
{
	[1] = "#{ZQJL_190725_295}",
	[2] = "#{ZQJL_190725_296}",
	[3] = "#{ZQJL_190725_297}",
	[4] = "#{ZQJL_190725_298}",
	[5] = "#{ZQJL_190725_299}",
	[6] = "#{ZQJL_190725_300}",
	[7] = "#{ZQJL_190725_301}",
}

-- È«·þÐÒÔË¶ù¿ª½±Ê±¼äÊ±·ÖÃë
local g_TimeQuanFuStart			= 190000
local g_TimeQuanFuEnd			= 193000

-- ½õÀð¿ª½±Ê±¼äÊ±·ÖÃë
local g_TimeJinLiStart			= 210000

-------------- ¿Ø¼þ
-- ½×¶Î1 µÄµÆ¹â
local g_controlStep1Light 		= {}
-- ½×¶Î1 µÄ½õÀðÁÁÍÃ×Ó¿Ø¼þ
local g_controlStep1Rabbit	 	= {}
-- ½×¶Î1 µÄ½õÀð»ÒÍÃ×Ó¿Ø¼þ
local g_controlStep1NoRabbit	= {}
-- ½×¶Î1 µÄ½õÀðÃû×Ö¿Ø¼þ
local g_controlStep1JinLiName 	= {}

-- ½×¶Î2 µÄµÆ¹â
local g_controlStep2Light 		= {}
-- ½×¶Î2 µÄ½ñÈÕ¿ª½±
local g_controlStep2TodayOpen 	= {}
-- ½×¶Î2 µÄ½õÀðÁÁÍÃ×Ó¿Ø¼þ
local g_controlStep2Rabbit	 	= {}
-- ½×¶Î2 µÄ½õÀð»ÒÍÃ×Ó¿Ø¼þ
local g_controlStep2NoRabbit	= {}
-- ½×¶Î2 µÄ½õÀðÃû×Ö¿Ø¼þ
local g_controlStep2JinLiName 	= {}
-- ½×¶Î2 µÄ±¦Ïä¿Ø¼þ
local g_controlStep2BoxWithRabbit	= {}
-- ½×¶Î2 µÄÒÑ¿ª½±¿Ø¼þ
local g_controlStep2YKJ		 	= {}
-- ½×¶Î2 µÄÎÞ½õÀð¿Ø¼þ
local g_controlStep2NULL	 	= {}
-- ½×¶Î2 µÄÈ«·þÐÒÔË¶ùÃû×Ö¿Ø¼þ
local g_controlStep2Lucky2Name	= {}
-- ½×¶Î2 °ï»áÐÒÔË¶ùÐÅÏ¢1 ¿Ø¼þ
local g_controlStep2Lucky3T1	= {}
-- ½×¶Î2 °ï»áÐÒÔË¶ùÐÅÏ¢2 ¿Ø¼þ
local g_controlStep2Lucky3T2	= {}
-- ½×¶Î2 ºÃÓÑÐÒÔË¶ùÐÅÏ¢1 ¿Ø¼þ
local g_controlStep2Lucky4T1	= {}
-- ½×¶Î2 ºÃÓÑÐÒÔË¶ùÐÅÏ¢2 ¿Ø¼þ
local g_controlStep2Lucky4T2	= {}

--=========================================================
-- PreLoad
--=========================================================
function JinLiMain_PreLoad()
	-- this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT", false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", false)
	if 1 == bCaredMoney then
		this:RegisterEvent("MONEY_CHANGE_EX", false)
		this:RegisterEvent("MONEYJZ_CHANGE_EX", false)
	end
	this:RegisterEvent("ADJEST_UI_POS")
    this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
    
    this:RegisterEvent("OPEN_JINLI_UI")
    this:RegisterEvent("REFRESH_JINLI_UI")
    this:RegisterEvent("CLOSE_JINLI_UI")
end

--=========================================================
-- OnLoad
--=========================================================
function JinLiMain_OnLoad()
	g_JinLiMain_Frame_UnifiedPosition = JinLiMain_MainFrame:GetProperty("UnifiedPosition")

	-- Ò»½×¶Î³é½õÀðµÄ¹â
	g_controlStep1Light[1]		= JinLiMain_Frame_Name1_Light
	g_controlStep1Light[2]		= JinLiMain_Frame_Name2_Light
	g_controlStep1Light[3]		= JinLiMain_Frame_Name3_Light
	g_controlStep1Light[4]		= JinLiMain_Frame_Name4_Light
	g_controlStep1Light[5]		= JinLiMain_Frame_Name5_Light
	g_controlStep1Light[6]		= JinLiMain_Frame_Name6_Light
	g_controlStep1Light[7]		= JinLiMain_Frame_Name7_Light

	-- Ò»½×¶Î³é½õÀð ÒÑÓÐ½õÀðÏÔÊ¾
	g_controlStep1Rabbit[1]		= JinLiMain_Frame_Name1_Rabbit
	g_controlStep1Rabbit[2]		= JinLiMain_Frame_Name2_Rabbit
	g_controlStep1Rabbit[3]		= JinLiMain_Frame_Name3_Rabbit
	g_controlStep1Rabbit[4]		= JinLiMain_Frame_Name4_Rabbit
	g_controlStep1Rabbit[5]		= JinLiMain_Frame_Name5_Rabbit
	g_controlStep1Rabbit[6]		= JinLiMain_Frame_Name6_Rabbit
	g_controlStep1Rabbit[7]		= JinLiMain_Frame_Name7_Rabbit

	-- Ò»½×¶Î³é½õÀð »¹Ã»ÓÐ½õÀðÏÔÊ¾
	g_controlStep1NoRabbit[1]	= JinLiMain_Frame_Name1_EmptyRabbit
	g_controlStep1NoRabbit[2]	= JinLiMain_Frame_Name2_EmptyRabbit
	g_controlStep1NoRabbit[3]	= JinLiMain_Frame_Name3_EmptyRabbit
	g_controlStep1NoRabbit[4]	= JinLiMain_Frame_Name4_EmptyRabbit
	g_controlStep1NoRabbit[5]	= JinLiMain_Frame_Name5_EmptyRabbit
	g_controlStep1NoRabbit[6]	= JinLiMain_Frame_Name6_EmptyRabbit
	g_controlStep1NoRabbit[7]	= JinLiMain_Frame_Name7_EmptyRabbit

	-- Ò»½×¶Î³é½õÀð ½õÀðÃû×Ö
	g_controlStep1JinLiName[1]	= JinLiMain_Frame_Name1_Text
	g_controlStep1JinLiName[2]	= JinLiMain_Frame_Name2_Text
	g_controlStep1JinLiName[3]	= JinLiMain_Frame_Name3_Text
	g_controlStep1JinLiName[4]	= JinLiMain_Frame_Name4_Text
	g_controlStep1JinLiName[5]	= JinLiMain_Frame_Name5_Text
	g_controlStep1JinLiName[6]	= JinLiMain_Frame_Name6_Text
	g_controlStep1JinLiName[7]	= JinLiMain_Frame_Name7_Text

	-- ¶þ½×¶Î´«µÝ½õÀð ¹â
	g_controlStep2Light[1]		= JinLiMain_Frame1_Name1_Light
	g_controlStep2Light[2]		= JinLiMain_Frame1_Name2_Light
	g_controlStep2Light[3]		= JinLiMain_Frame1_Name3_Light
	g_controlStep2Light[4]		= JinLiMain_Frame1_Name4_Light
	g_controlStep2Light[5]		= JinLiMain_Frame1_Name5_Light
	g_controlStep2Light[6]		= JinLiMain_Frame1_Name6_Light
	g_controlStep2Light[7]		= JinLiMain_Frame1_Name7_Light

	-- ¶þ½×¶Î´«µÝ½õÀð ½ñÈÕ¿ª½±Í¼Æ¬
	g_controlStep2TodayOpen[1]	= JinLiMain_Frame1_Name1_TodayOpen
	g_controlStep2TodayOpen[2]	= JinLiMain_Frame1_Name2_TodayOpen
	g_controlStep2TodayOpen[3]	= JinLiMain_Frame1_Name3_TodayOpen
	g_controlStep2TodayOpen[4]	= JinLiMain_Frame1_Name4_TodayOpen
	g_controlStep2TodayOpen[5]	= JinLiMain_Frame1_Name5_TodayOpen
	g_controlStep2TodayOpen[6]	= JinLiMain_Frame1_Name6_TodayOpen
	g_controlStep2TodayOpen[7]	= JinLiMain_Frame1_Name7_TodayOpen

	-- ¶þ½×¶Î´«µÝ½õÀð ÒÑÓÐ½õÀð
	g_controlStep2Rabbit[1]		= JinLiMain_Frame1_Name1_Rabbit
	g_controlStep2Rabbit[2]		= JinLiMain_Frame1_Name2_Rabbit
	g_controlStep2Rabbit[3]		= JinLiMain_Frame1_Name3_Rabbit
	g_controlStep2Rabbit[4]		= JinLiMain_Frame1_Name4_Rabbit
	g_controlStep2Rabbit[5]		= JinLiMain_Frame1_Name5_Rabbit
	g_controlStep2Rabbit[6]		= JinLiMain_Frame1_Name6_Rabbit
	g_controlStep2Rabbit[7]		= JinLiMain_Frame1_Name7_Rabbit

	-- ¶þ½×¶Î´«µÝ½õÀð Ã»ÓÐ½õÀð
	g_controlStep2NoRabbit[1]	= JinLiMain_Frame1_Name1_EmptyRabbit
	g_controlStep2NoRabbit[2]	= JinLiMain_Frame1_Name2_EmptyRabbit
	g_controlStep2NoRabbit[3]	= JinLiMain_Frame1_Name3_EmptyRabbit
	g_controlStep2NoRabbit[4]	= JinLiMain_Frame1_Name4_EmptyRabbit
	g_controlStep2NoRabbit[5]	= JinLiMain_Frame1_Name5_EmptyRabbit
	g_controlStep2NoRabbit[6]	= JinLiMain_Frame1_Name6_EmptyRabbit
	g_controlStep2NoRabbit[7]	= JinLiMain_Frame1_Name7_EmptyRabbit

	-- ¶þ½×¶Î´«µÝ½õÀð ½õÀðÃû×Ö
	g_controlStep2JinLiName[1]	= JinLiMain_Frame1_Name1_Text
	g_controlStep2JinLiName[2]	= JinLiMain_Frame1_Name2_Text
	g_controlStep2JinLiName[3]	= JinLiMain_Frame1_Name3_Text
	g_controlStep2JinLiName[4]	= JinLiMain_Frame1_Name4_Text
	g_controlStep2JinLiName[5]	= JinLiMain_Frame1_Name5_Text
	g_controlStep2JinLiName[6]	= JinLiMain_Frame1_Name6_Text
	g_controlStep2JinLiName[7]	= JinLiMain_Frame1_Name7_Text

	-- ¶þ½×¶Î´«µÝ½õÀð ÄÃ×ÅºÐ×ÓµÄÍÃ×Ó
	g_controlStep2BoxWithRabbit[1]		= JinLiMain_Frame1_Name1_Box
	g_controlStep2BoxWithRabbit[2]		= JinLiMain_Frame1_Name2_Box
	g_controlStep2BoxWithRabbit[3]		= JinLiMain_Frame1_Name3_Box
	g_controlStep2BoxWithRabbit[4]		= JinLiMain_Frame1_Name4_Box
	g_controlStep2BoxWithRabbit[5]		= JinLiMain_Frame1_Name5_Box
	g_controlStep2BoxWithRabbit[6]		= JinLiMain_Frame1_Name6_Box
	g_controlStep2BoxWithRabbit[7]		= JinLiMain_Frame1_Name7_Box

	-- ¶þ½×¶Î´«µÝ½õÀð ÒÑ¿ª½±Í¼Æ¬
	g_controlStep2YKJ[1]		= JinLiMain_Frame1_Name1_YKJ
	g_controlStep2YKJ[2]		= JinLiMain_Frame1_Name2_YKJ
	g_controlStep2YKJ[3]		= JinLiMain_Frame1_Name3_YKJ
	g_controlStep2YKJ[4]		= JinLiMain_Frame1_Name4_YKJ
	g_controlStep2YKJ[5]		= JinLiMain_Frame1_Name5_YKJ
	g_controlStep2YKJ[6]		= JinLiMain_Frame1_Name6_YKJ
	g_controlStep2YKJ[7]		= JinLiMain_Frame1_Name7_YKJ

	-- ¶þ½×¶Î´«µÝ½õÀð ÔÝÎÞÈËÑ¡Í¼Æ¬
	g_controlStep2NULL[1]		= JinLiMain_Frame1_Name1_Null
	g_controlStep2NULL[2]		= JinLiMain_Frame1_Name2_Null
	g_controlStep2NULL[3]		= JinLiMain_Frame1_Name3_Null
	g_controlStep2NULL[4]		= JinLiMain_Frame1_Name4_Null
	g_controlStep2NULL[5]		= JinLiMain_Frame1_Name5_Null
	g_controlStep2NULL[6]		= JinLiMain_Frame1_Name6_Null
	g_controlStep2NULL[7]		= JinLiMain_Frame1_Name7_Null

	-- Ö÷½çÃæ·ÏÆúÒÔÏÂ½±ÀøÕ¹Ê¾¿Ø¼þ
	-- g_controlStep2Lucky2Name[1]	= JinLiMain_Frame1_Reward1_Text3
	-- g_controlStep2Lucky2Name[2]	= JinLiMain_Frame1_Reward1_Text4
	-- g_controlStep2Lucky2Name[3]	= JinLiMain_Frame1_Reward1_Text5
	-- g_controlStep2Lucky2Name[4]	= JinLiMain_Frame1_Reward1_Text6
	-- g_controlStep2Lucky2Name[5]	= JinLiMain_Frame1_Reward1_Text7
	-- g_controlStep2Lucky2Name[6]	= JinLiMain_Frame1_Reward1_Text8
	-- g_controlStep2Lucky2Name[7]	= JinLiMain_Frame1_Reward1_Text9

	-- g_controlStep2Lucky3T1[1]	= JinLiMain_Frame1_Reward2_Text1
	-- g_controlStep2Lucky3T1[2]	= JinLiMain_Frame1_Reward2_Text2
	-- g_controlStep2Lucky3T1[3]	= JinLiMain_Frame1_Reward2_Text3
	-- g_controlStep2Lucky3T1[4]	= JinLiMain_Frame1_Reward2_Text4
	-- g_controlStep2Lucky3T1[5]	= JinLiMain_Frame1_Reward2_Text5
	-- g_controlStep2Lucky3T1[6]	= JinLiMain_Frame1_Reward2_Text6
	-- g_controlStep2Lucky3T1[7]	= JinLiMain_Frame1_Reward2_Text7

	-- g_controlStep2Lucky3T2[1]	= JinLiMain_Frame1_Reward2_Text1_1
	-- g_controlStep2Lucky3T2[2]	= JinLiMain_Frame1_Reward2_Text2_1
	-- g_controlStep2Lucky3T2[3]	= JinLiMain_Frame1_Reward2_Text3_1
	-- g_controlStep2Lucky3T2[4]	= JinLiMain_Frame1_Reward2_Text4_1
	-- g_controlStep2Lucky3T2[5]	= JinLiMain_Frame1_Reward2_Text5_1
	-- g_controlStep2Lucky3T2[6]	= JinLiMain_Frame1_Reward2_Text6_1
	-- g_controlStep2Lucky3T2[7]	= JinLiMain_Frame1_Reward2_Text7_1

	-- g_controlStep2Lucky4T1[1]	= JinLiMain_Frame1_Reward3_Text1
	-- g_controlStep2Lucky4T1[2]	= JinLiMain_Frame1_Reward3_Text2
	-- g_controlStep2Lucky4T1[3]	= JinLiMain_Frame1_Reward3_Text3
	-- g_controlStep2Lucky4T1[4]	= JinLiMain_Frame1_Reward3_Text4
	-- g_controlStep2Lucky4T1[5]	= JinLiMain_Frame1_Reward3_Text5
	-- g_controlStep2Lucky4T1[6]	= JinLiMain_Frame1_Reward3_Text6
	-- g_controlStep2Lucky4T1[7]	= JinLiMain_Frame1_Reward3_Text7

	-- g_controlStep2Lucky4T2[1]	= JinLiMain_Frame1_Reward3_Text1_1
	-- g_controlStep2Lucky4T2[2]	= JinLiMain_Frame1_Reward3_Text2_1
	-- g_controlStep2Lucky4T2[3]	= JinLiMain_Frame1_Reward3_Text3_1
	-- g_controlStep2Lucky4T2[4]	= JinLiMain_Frame1_Reward3_Text4_1
	-- g_controlStep2Lucky4T2[5]	= JinLiMain_Frame1_Reward3_Text5_1
	-- g_controlStep2Lucky4T2[6]	= JinLiMain_Frame1_Reward3_Text6_1
	-- g_controlStep2Lucky4T2[7]	= JinLiMain_Frame1_Reward3_Text7_1	
end

--=========================================================
-- OnEvent
--=========================================================
function JinLiMain_OnEvent(event)
    if event == "OPEN_JINLI_UI" or event == "REFRESH_JINLI_UI" then
		-- 0 ¹Ø±Õ£¬1´ò¿ª£¬ 2Ë¢ÐÂ
        local nOpType 	= 1
        if event == "REFRESH_JINLI_UI" then
            nOpType = 2
        end

		local objid = tonumber(arg0)
		
		if 1 == bCaredObj then
			if objid == nil or objid < 0 then
				if this:IsVisible() then
					JinLiMain_OnClose()
				end
			end
		end
		
		if 1 == nOpType then
			-- ´ò¿ª½çÃæ
			-- ¹Ø×¢npc
			if 1 == bCaredObj then
				g_npcObjId = objid
				g_objCared = DataPool : GetNPCIDByServerID(tonumber(objid))
				BeginCareObject_JinLiMain()
			end

			-- ÏÔÊ¾½çÃæ
			-- ÎªÁË½â¾ö½çÃæ±»ÕÚµ²µÄÎÊÌâ£¬ÏÈ°Ñ½çÃæ¹ØÁË
			-- if this:IsVisible() then
			-- 	JinLiMain_OnClose()
			-- end
			JinLiMain_Reset()
			JinLiMain_Frame_On_ResetPos()
			this:Show()
			JinLiMain_ParamInit()
			JinLiMain_MoneyUpdate()
			JinLiMain_Update(1)
			
		elseif 2 == nOpType then
			-- Ë¢ÐÂ½çÃæ
			if this:IsVisible() then
				JinLiMain_ParamInit()
				JinLiMain_Update(0)
			end
		end
    
    elseif ( event == "CLOSE_JINLI_UI" ) and this:IsVisible() then
        JinLiMain_OnClose()
	
	-- ============================================
	-- Í¨ÓÃÂß¼­
	elseif ( event == "OBJECT_CARED_EVENT" ) and 1 == bCaredObj then
		if(tonumber(arg0) ~= g_objCared) then
			return
		end
		-- Èç¹ûºÍNPCµÄ¾àÀë´óÓÚÒ»¶¨¾àÀë»òÕß±»É¾³ý£¬×Ô¶¯¹Ø±Õ
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			-- ¹Ø±Õ½çÃæ
			JinLiMain_OnClose()
		end	
		
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		JinLiMain_OnClose()
	
	elseif event == "MONEY_CHANGE_EX" or event == "MONEYJZ_CHANGE_EX" then
	-- elseif event == "MONEYJZ_CHANGE_EX" then
		JinLiMain_MoneyUpdate()
	
	elseif (event == "ADJEST_UI_POS" ) then
		JinLiMain_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		JinLiMain_Frame_On_ResetPos()
	end
end

--=========================================================
-- ½çÃæ²ÎÊý³õÊ¼»¯
--=========================================================
function JinLiMain_ParamInit()
	g_nCurDayServer 		= tonumber(arg1)
	-- g_nDayStart 			= tonumber(arg2)
	g_bIsUseYueBing 		= tonumber(arg3)
	g_bFinishBangHuiLucky 	= tonumber(arg4)

	-- PushDebugMessage("JinLiMain_ParamInit".."g_nCurDayServer"..g_nCurDayServer.."g_nDayStart"..g_nDayStart.."g_bIsUseYueBing"..g_bIsUseYueBing.."g_bFinishBangHuiLucky"..g_bFinishBangHuiLucky )
end

--=========================================================
-- ½çÃæ¸üÐÂ
--=========================================================
-- !!!reloadscript =JinLiMain
function JinLiMain_Update(bOpen)
	-- PushDebugMessage("JinLiMain_Update"..JinLiMain_GetHuoDongStep())
	
	if 0 == JinLiMain_GetHuoDongStep() then
		JinLiMain_OnClose()
	end

	AskServerTimeAgain()

	-- ±êÌâºÍÃÉ°æÇÐ»»
	JinLiMain_DragTitleBK 	: Hide()
	JinLiMain_DragTitle1BK 	: Hide()
	JinLiMain_FrameBK 		: Hide()
	JinLiMain_Frame1BK 		: Hide()

	JinLiMain_FirstStageBK 	: Hide()
	JinLiMain_SecondStageBK : Hide()

	-- ³é½õÀð½×¶Î
	if 1 == JinLiMain_GetHuoDongStep() then
		-- ÃÉ°æ1Êý¾ÝÌî³ä
		JinLiMain_DragTitleBK 	: Show()
		JinLiMain_FrameBK 		: Show()
		JinLiMain_FirstStageBK 	: Show()

		-- local nDayIndex = g_nCurDayServer - g_nDayStart + 1
		local nDayIndex = JinLiMain_GetDayIndex(1, g_nCurDayServer)

		for i = 1, g_nMaxJinLiNum do
			-- ¹â
			if i <= nDayIndex then
				g_controlStep1Light[i] : Show()
			else
				g_controlStep1Light[i] : Hide()
			end

			-- ÍÃ×ÓºÍ½õÀðÃû×Ö
			-- PushDebugMessage("DataPool:Lua_GetJinLiInfoByIndex(i)"..i)
			local bRet, bSet, nSelfGUIDH, nSelfGUIDL, nValue4, strPlayerName, strGuildName = DataPool:Lua_GetJinLiInfoByIndex(i)

			if nil ~= bRet and 1 == bRet and 1 == bSet then
				-- ÓÐÕâ¸ö½õÀð
				g_controlStep1Rabbit[i] : Show()
				g_controlStep1NoRabbit[i] : Hide()
				g_controlStep1JinLiName[i] : SetText(ScriptGlobal_Format("#{ZQJL_190725_273}", strPlayerName))
			else
				-- Ã»ÓÐÕâ¸ö½õÀð
				g_controlStep1Rabbit[i] : Hide()
				g_controlStep1NoRabbit[i] : Show()
				-- g_controlStep1JinLiName[i] : SetText("#{ZQJL_190725_272}")
				g_controlStep1JinLiName[i] : SetText(g_tabStrDicOpenTime[i])

				local nServerMinuteTime = tonumber(DataPool:GetServerMinuteTime())
				
				-- ÌØÊâ´¦Àí¹ýÆÚºÍ½ñÌì
				if nDayIndex == i and nServerMinuteTime <= g_TimeJinLiStart then
					-- ZQJL_190725_304	#L½ñÈÕ21Ê±Ñ¡³ö
					g_controlStep1JinLiName[i] : SetText("#{ZQJL_190725_304}")
				end

				if (nDayIndex > i) or (nDayIndex == i and nServerMinuteTime > g_TimeJinLiStart) then
					-- ZQJL_190725_305	#LÎÞÈËµ±Ñ¡
					g_controlStep1JinLiName[i] : SetText("#{ZQJL_190725_305}")
				end
			end
			
		end
	end

	-- ´«µÝ½õÀð¡¢Áì½±½×¶Î
	if 2 == JinLiMain_GetHuoDongStep() or 3 == JinLiMain_GetHuoDongStep() then
		-- ÃÉ°æ2Êý¾ÝÌî³ä
		JinLiMain_DragTitle1BK 	: Show()
		JinLiMain_Frame1BK 		: Show()
		JinLiMain_SecondStageBK : Show()

		-- local nDayIndex = g_nCurDayServer - g_nMaxJinLiNum - g_nDayStart + 1
		-- ·µ»Ø0 ±íÊ¾´¦ÓÚµÚÈý½×¶Î
		local nDayIndex = JinLiMain_GetDayIndex(2, g_nCurDayServer)

		for i = 1, g_nMaxJinLiNum do
			-- ¹â ½ñÈÕ¿ª½±
			if i == nDayIndex then
				g_controlStep2Light[i] : Show()
				g_controlStep2TodayOpen[i] : Show()
			else
				g_controlStep2Light[i] : Hide()
				g_controlStep2TodayOpen[i] : Hide()
			end

			-- Òþ²ØËùÓÐ×´Ì¬¿ØÖÆ¿Ø¼þ
			g_controlStep2Rabbit[i] : Hide()
			g_controlStep2NoRabbit[i] : Hide()
			g_controlStep2BoxWithRabbit[i] : Hide()
			g_controlStep2YKJ[i] : Hide()
			g_controlStep2NULL[i] : Hide()
		
			local bRet, bSet, nSelfGUIDH, nSelfGUIDL, nValue4, strPlayerName, strGuildName = DataPool:Lua_GetJinLiInfoByIndex(i)

			local bRet2, bSet2, nSelfGUIDH2, nSelfGUIDL2, nValue42, strPlayerName2, strGuildName2 = DataPool:Lua_GetJinLiInfoByIndex(i + g_nMaxJinLiNum)

			local bRet3, bSet3, nSelfGUIDH3, nSelfGUIDL3, nValue43, strPlayerName3, strGuildName3 = DataPool:Lua_GetJinLiInfoByIndex(i + g_nMaxJinLiNum * 2)

			local bRet4, bSet4, nSelfGUIDH4, nSelfGUIDL4, nValue44, strPlayerName4, strGuildName4 = DataPool:Lua_GetJinLiInfoByIndex(i + g_nMaxJinLiNum * 3)

			-- ÍÃ×ÓºÍ½õÀðÃû×Ö£¬¿ª½±ÐÅÏ¢
			if nil ~= bRet and 1 == bRet and 1 == bSet then
				-- ÓÐÕâ¸ö½õÀð
				g_controlStep2Rabbit[i] : Show()
				g_controlStep2JinLiName[i] : SetText(ScriptGlobal_Format("#{ZQJL_190725_273}", strPlayerName))

				-- ÅÐ¶ÏÈ«·þ½õÀð´«µÝÊÇ·ñÒÑ¾­Íê³É
				if nil ~= bRet2 and 1 == bRet2 and 1 == bSet2 then
					-- ÏÔÊ¾ÒÑ¿ª½±
					g_controlStep2YKJ[i] : Show()
					-- ÌØÊâ´¦Àí½ñÈÕ¿ª½±¿Ø¼þ
					g_controlStep2TodayOpen[i] : Hide()
				else
					-- ÏÔÊ¾±¦Ïä
					g_controlStep2BoxWithRabbit[i] : Show()
					g_controlStep2Rabbit[i] : Hide()
				end
			else
				-- Ã»ÓÐÕâ¸ö½õÀð
				g_controlStep2NoRabbit[i] : Show()
				g_controlStep2JinLiName[i] : SetText("#{ZQJL_190725_272}")
				-- ÏÔÊ¾ÔÝÎÞÍ¼Æ¬
				-- g_controlStep2NULL[i] : Show()
			end

			-- -- µ×²¿ÖÐ½±Ãûµ¥ È«·þ
			-- if nil ~= bRet2 and 1 == bRet2 and 1 == bSet2 then
			-- 	g_controlStep2Lucky2Name[i] : SetText(ScriptGlobal_Format("#{ZQJL_190725_218}", strPlayerName2))
			-- elseif nDayIndex > i or 0 == nDayIndex then 
			-- 	-- ¿ª½±Ê±¼ä¹ýÁË£¬µ«ÊÇ½õÀðÃ»À´
			-- 	g_controlStep2Lucky2Name[i] : SetText("#{ZQJL_190725_196}")
			-- else
			-- 	g_controlStep2Lucky2Name[i] : SetText("#{ZQJL_190725_195}")			
			-- end
			
			-- -- µ×²¿ÖÐ½±Ãûµ¥ °ï»á
			-- if nil ~= bRet3 and 1 == bRet3 and 1 == bSet3 then
			-- 	g_controlStep2Lucky3T1[i] : SetText(ScriptGlobal_Format("#{ZQJL_190725_203}", strGuildName3))
			-- 	g_controlStep2Lucky3T1[i] : SetProperty("HorzFormatting", "WordWrapLeftAligned")
			-- 	g_controlStep2Lucky3T2[i] : SetText(ScriptGlobal_Format("#{ZQJL_190725_218}", strPlayerName3))
			-- 	g_controlStep2Lucky3T2[i] : Show()
			-- elseif 1 == g_bFinishBangHuiLucky then 
			-- 	-- ¿ª½±Ê±¼ä¹ýÁË£¬µ«ÊÇ½õÀðÃ»À´
			-- 	g_controlStep2Lucky3T1[i] : SetText("#{ZQJL_190725_196}")
			-- 	g_controlStep2Lucky3T1[i] : SetProperty("HorzFormatting", "WordWrapCentred")
			-- 	g_controlStep2Lucky3T2[i] : Hide()
			-- else
			-- 	g_controlStep2Lucky3T1[i] : SetText("#{ZQJL_190725_195}")		
			-- 	g_controlStep2Lucky3T1[i] : SetProperty("HorzFormatting", "WordWrapCentred")	
			-- 	g_controlStep2Lucky3T2[i] : Hide()
			-- end

			-- -- µ×²¿ÖÐ½±Ãûµ¥ ºÃÓÑ
			-- if nil ~= bRet and 1 == bRet and 1 == bSet then
			-- 	g_controlStep2Lucky4T1[i] : SetText(ScriptGlobal_Format("#{ZQJL_190725_218}", strPlayerName))
			-- else
			-- 	g_controlStep2Lucky4T1[i] : SetText("#{ZQJL_190725_39}")		
			-- end
			-- if nil ~= bRet4 and 1 == bRet4 and 1 == bSet4 then
			-- 	g_controlStep2Lucky4T2[i] : SetText(ScriptGlobal_Format("#{ZQJL_190725_218}", strPlayerName4))
			-- else
			-- 	g_controlStep2Lucky4T2[i] : SetText("#{ZQJL_190725_204}")		
			-- end
			
		end

		-- -- ½ñÈÕ³é½±ÉèÖÃ È«·þ
		-- JinLiMain_Frame1_Reward1_Text1 : Hide()
		-- JinLiMain_Frame1_Reward1_Text1_1 : Hide()
		-- JinLiMain_Frame1_Reward1_Step3Text : Hide()

		-- if 3 == JinLiMain_GetHuoDongStep() then
		-- 	JinLiMain_Frame1_Reward1_Step3Text : Show()
		-- else
		-- 	local bRetToday, bSetToday, nSelfGUIDHToday, nSelfGUIDLToday, nValue4Today, strPlayerNameToday, strGuildNameToday = DataPool:Lua_GetJinLiInfoByIndex(nDayIndex + g_nMaxJinLiNum)
		-- 	if nil ~= bRetToday and 1 == bRetToday and 1 == bSetToday then
		-- 		JinLiMain_Frame1_Reward1_Text1_1 : SetText(ScriptGlobal_Format("#{ZQJL_190725_218}", strPlayerNameToday))
		-- 	else
		-- 		JinLiMain_Frame1_Reward1_Text1_1 : SetText("#{ZQJL_190725_195}")
		-- 	end

		-- 	JinLiMain_Frame1_Reward1_Text1 : Show()
		-- 	JinLiMain_Frame1_Reward1_Text1_1 : Show()
		-- end

		-- 2020 ÐÂÔö È«·þÐÒÔË¶ù ¿ª½±°´Å¥ ºÍ ¿ª½±ÐÅÏ¢ÉèÖÃ
		
		-- Ä¬ÈÏ¿ª½±°´Å¥Òþ²Øºìµã
		JinLiMain_Frame1_LotteryButton_Tips : Hide()

		if 3 == JinLiMain_GetHuoDongStep() then
			-- ZQJL_190725_283	#LÏ×ÀñÒÑÍê³É
			JinLiMain_Frame1_AllLucklyText : SetText("#{ZQJL_190725_283}")	
		elseif 2 == JinLiMain_GetHuoDongStep() then

			-- ·µ»Ø0 ±íÊ¾´¦ÓÚµÚÈý½×¶Î
			local nDayIndex = JinLiMain_GetDayIndex(2, g_nCurDayServer)

			-- xºÅ½õÀð
			local bRet, bSet, nSelfGUIDH, nSelfGUIDL, nValue4, strPlayerName, strGuildName = DataPool:Lua_GetJinLiInfoByIndex(nDayIndex)

			-- PushDebugMessage("nDayIndex"..nDayIndex.."bRet"..bRet.."nSelfGUIDH"..nSelfGUIDH.."nSelfGUIDL"..nSelfGUIDL)
			-- xºÅÈ«·þÐÒÔË¶ù
			local bRetToday, bSetToday, nSelfGUIDHToday, nSelfGUIDLToday, nValue4Today, strPlayerNameToday, strGuildNameToday = DataPool:Lua_GetJinLiInfoByIndex(nDayIndex + g_nMaxJinLiNum)

			local strGUID = GetSelfGUID()
			local strJinLiGUID = ""
			local strLuckyGUID = ""
			if nil ~= bRet and 1 == bRet and 1 == bSet then
				strJinLiGUID = string.format("0X%08X%08X", nSelfGUIDH, nSelfGUIDL)
			end

			if nil ~= bRetToday and 1 == bRetToday and 1 == bSetToday then
				strLuckyGUID = string.format("0X%08X%08X", nSelfGUIDHToday, nSelfGUIDLToday)
			end

			local nServerMinuteTime = tonumber(DataPool:GetServerMinuteTime())

			if nil ~= bRetToday and 1 == bRetToday and 1 == bSetToday then
				if strLuckyGUID == strGUID then					
					JinLiMain_Frame1_AllLucklyText : SetText(ScriptGlobal_Format("#{ZQJL_190725_278}", strPlayerNameToday))
				else					
					JinLiMain_Frame1_AllLucklyText : SetText(ScriptGlobal_Format("#{ZQJL_190725_277}", strPlayerNameToday))
				end
			else
				-- ÉÐÎ´Ñ¡³ö ZQJL_190725_279
				JinLiMain_Frame1_AllLucklyText : SetText("#{ZQJL_190725_279}")

				-- PushDebugMessage("nServerMinuteTime"..nServerMinuteTime)

				-- µ±ÈÕ½õÀðÍæ¼Ò£¬ÔÚÈ«·þ¿ª½±Ê±¼ä¶ÎÄÚ ´¥·¢°´Å¥ºìµã
				if nServerMinuteTime >= g_TimeQuanFuStart and nServerMinuteTime < g_TimeQuanFuEnd and strGUID == strJinLiGUID then	
					JinLiMain_Frame1_LotteryButton_Tips : Show()
				end
			end
		end
	
	end
	
end

--=========================================================
-- »ñÈ¡»î¶¯µÄ½×¶Î 1 Ò»½×¶Î£»2 ¶þ½×¶Î£»0 »î¶¯¹Ø±Õ
--=========================================================
function JinLiMain_GetHuoDongStep()

	if nil == g_nCurDayServer or g_nCurDayServer <= 0 then
		return 0 
	end

	if g_nCurDayServer >= g_TimeStart and g_nCurDayServer <= g_TimeStep1End then
		return 1
	end

	if g_nCurDayServer >= g_TimeStep2Start and g_nCurDayServer <= g_TimeEnd then
		return 2
	end

	if g_nCurDayServer >= g_RewardTimeStart and g_nCurDayServer <= g_RewardTimeEnd then
		return 3
	end

	return 0 
end

--**********************************
-- ¸¨Öúº¯Êý »ñÈ¡µ±Ç°ÊÇ»î¶¯½×¶ÎxµÄµÚ¼¸Ìì ·µ»Ø0 ·Ç·¨
--**********************************
function JinLiMain_GetDayIndex(nStep, nDay)
	if nStep < 1 or nStep > 2 then
		return 0
	end

	local tableDay = g_tabTimeStep1
	if 2 == nStep then
		tableDay = g_tabTimeStep2
	end

	for i = 1, table.getn(tableDay) do
		if nDay == tableDay[i] then
			return i
		end
	end

	return 0
end

--=========================================================
--°ïÖú°´Å¥
--=========================================================
function JinLiMain_HelpClick(nParam)
	-- ½èÓÃÒ»ÏÂ±ðÈËµÄÍ¨µÀ
	-- Ò»½×¶ÎÖ÷½çÃæµÄÎÊºÅ
	if 1 == nParam then 
		PushEvent("CCSHOP_HELP", 71)
	end

	-- ¶þ½×¶ÎÖ÷½çÃæµÄÎÊºÅ
	if 2 == nParam then 
		PushEvent("CCSHOP_HELP", 72)
	end 

	-- ½×¶ÎÒ»µÄÓÒÏÂ½ÇËµÃ÷
	if 3 == nParam then 
		PushEvent("CCSHOP_HELP", 73)
	end 

	-- if 4 == nParam then 
	-- 	PushEvent("CCSHOP_HELP", 74)
	-- end 
	-- if 5 == nParam then 
	-- 	PushEvent("CCSHOP_HELP", 75)
	-- end 
end

--=========================================================
-- ÖØÖÃ½çÃæ
--=========================================================
function JinLiMain_Reset()

end

--=========================================================
-- ´ò¿ª¹ã¸æ½çÃæ
--=========================================================
function JinLiMain_OnClickOpenRewardUIButton()
	if 1 == bOpenRewardShow then
		PushEvent("UI_COMMAND", 79002004, 1 )
	end
end

--=========================================================
-- 2020ÄêÐÂÔöµÄ¿ª½±°´Å¥
--=========================================================
function JinLiMain_OnClickKaiJiangButton()

	-- ÊÇ·ñÔÚ´«µÝ»î¶¯Ê±¼äÄÚ
	if 2 ~= JinLiMain_GetHuoDongStep() then
		PushDebugMessage("#{ZQJL_190725_285}")
		return
	end

	local strGUID = GetSelfGUID()

	local bJinLi = 0
	for i = 1, g_nMaxJinLiNum do
		local bRet, bSet, nSelfGUIDH, nSelfGUIDL, nValue4, strPlayerName, strGuildName = DataPool:Lua_GetJinLiInfoByIndex(i)
		-- ÍÃ×ÓºÍ½õÀðÃû×Ö£¬¿ª½±ÐÅÏ¢
		if nil ~= bRet and 1 == bRet and 1 == bSet then
			local strJinLiGUID = string.format("0X%08X%08X", nSelfGUIDH, nSelfGUIDL)
			if strGUID == strJinLiGUID then
				bJinLi = 1
				break
			end
		end
	end

	-- Íæ¼ÒÊÇ·ñÊÇ½õÀðÍæ¼Ò
	if 0 == bJinLi then
		PushDebugMessage("#{ZQJL_190725_286}")
		return
	end

	-- ·µ»Ø0 ±íÊ¾´¦ÓÚµÚÈý½×¶Î
	local nDayIndex = JinLiMain_GetDayIndex(2, g_nCurDayServer)

	-- xºÅ½õÀð
	local bRet, bSet, nSelfGUIDH, nSelfGUIDL, nValue4, strPlayerName, strGuildName = DataPool:Lua_GetJinLiInfoByIndex(nDayIndex)
	-- xºÅÈ«·þÐÒÔË¶ù
	local bRetToday, bSetToday, nSelfGUIDHToday, nSelfGUIDLToday, nValue4Today, strPlayerNameToday, strGuildNameToday = DataPool:Lua_GetJinLiInfoByIndex(nDayIndex + g_nMaxJinLiNum)

	local strJinLiGUID = ""
	local strLuckyGUID = ""
	if nil ~= bRet and 1 == bRet and 1 == bSet then
		strJinLiGUID = string.format("0X%08X%08X", nSelfGUIDH, nSelfGUIDL)
	end

	if nil ~= bRetToday and 1 == bRetToday and 1 == bSetToday then
		strLuckyGUID = string.format("0X%08X%08X", nSelfGUIDHToday, nSelfGUIDLToday)
	end

	-- Íæ¼ÒÊÇ·ñÊÇµ±ÈÕ½õÀðÍæ¼Ò
	if strGUID ~= strJinLiGUID then
		PushDebugMessage("#{ZQJL_190725_287}")
		return
	end

	-- ½ñÌìµÄÈ«·þÐÒÔË¶ùÒÑ¾­µ®ÉúÁË
	if nil ~= bRetToday and 1 == bRetToday and 1 == bSetToday then
		PushDebugMessage("#{ZQJL_190725_288}")
		return
	end

	-- ×Ô¶¯Ñ°Â·²¢ÇÒ¹Ø±Õ½çÃæ
	AutoRuntoTargetExWithName(g_infoNPCGoto[2].nPosX, g_infoNPCGoto[2].nPosY, g_infoNPCGoto[2].nSceneID, g_infoNPCGoto[2].strNPCName)

	PushDebugMessage("#{ZQJL_190725_289}")

	-- ¹Ø±Õ½çÃæ
	if this:IsVisible() then
		JinLiMain_OnClose()
	end
end

--=========================================================
-- 2020ÄêÐÂÔöµÄ×¨ÃÅ½éÉÜÓÃµÄ¶Ô»°¿ò
--=========================================================
function JinLiMain_OnClickShowInfoButton(nParam)

	-- PushDebugMessage("JinLiMain_OnClickShowInfoButton"..nParam)

	PushEvent("UI_COMMAND", 79002006, nParam )
	
end

--=========================================================
-- ½çÃæÈ·ÈÏ°´Å¥
--=========================================================
function JinLiMain_ConfirmClick()

	-- µ±Ç°·þÎñÆ÷Ê±¼äÊÇ·ñ´¦ÓÚ»î¶¯Ê±¼äÄÚ µ±Ç°·þÎñÆ÷Ê±¼äÊÇ·ñ´¦ÓÚ»î¶¯Ê±¼äÄÚ//2019Äê9ÔÂ5ÈÕÖÁ2019Äê9ÔÂ11ÈÕ24Ê±
	if 1 ~= JinLiMain_GetHuoDongStep() then
		PushDebugMessage("#{ZQJL_190725_246}")
		return
	end

	-- µÈ¼¶
	if Player:GetData( "LEVEL" ) < 30 then
		PushDebugMessage("#{ZQJL_190725_247}")
		return
	end

	-- ³Ô¹ýÔÂ±ý
	if 1 == g_bIsUseYueBing then
		PushDebugMessage("#{ZQJL_190725_30}")
		return
	end
	
	-- ×Ô¶¯Ñ°Â·²¢ÇÒ¹Ø±Õ½çÃæ
	AutoRuntoTargetExWithName(g_infoNPCGoto[1].nPosX, g_infoNPCGoto[1].nPosY, g_infoNPCGoto[1].nSceneID, g_infoNPCGoto[1].strNPCName)

	-- local nDayIndex = g_nCurDayServer - g_nDayStart + 1
	local nDayIndex = JinLiMain_GetDayIndex(1, g_nCurDayServer)

	local bRetToday, bSetToday, nSelfGUIDHToday, nSelfGUIDLToday, nValue4Today, strPlayerNameToday, strGuildNameToday = DataPool:Lua_GetJinLiInfoByIndex(nDayIndex)

	-- ½ñÌìµÄ½õÀð±»³éÖÐÁË ¶îÍâ¸ø¸öÌáÊ¾
	if  nil ~= bRetToday and 1 == bRetToday and 1 == bSetToday then
		PushDebugMessage("#{ZQJL_190725_233}")
	end
	
    -- ¹Ø±Õ½çÃæ
    if this:IsVisible() then
        JinLiMain_OnClose()
	end
	
	-- Clear_XSCRIPT()
	-- 	Set_XSCRIPT_Function_Name( "OnUIEvent" )
	-- 	Set_XSCRIPT_ScriptID(060225)
	-- 	Set_XSCRIPT_Parameter(0, 2)					
	-- 	Set_XSCRIPT_Parameter(1, nPage)				
	-- 	Set_XSCRIPT_ParamCount(2)
	-- Send_XSCRIPT()
end

--=========================================================
-- ¹Ø±Õ½çÃæ
--=========================================================
function JinLiMain_OnClose()	
	this:Hide()
	StopCareObject_JinLiMain()
	-- ÖØÖÃ
	JinLiMain_Reset()
end

--=========================================================
-- ½çÃæÒþ²Ø
--=========================================================
function JinLiMain_OnHiden()
	StopCareObject_JinLiMain()
	-- ÖØÖÃ
	JinLiMain_Reset()
end

--=========================================================
-- ¹ØÐÄ²Ù×÷
--=========================================================
function BeginCareObject_JinLiMain()
	-- ¹ØÐÄ
	this:CareObject(g_objCared, 1, "JinLiMain")
end

function StopCareObject_JinLiMain()
	-- È¡Ïû¹ØÐÄ
	if nil ~= g_objCared and g_objCared > 0 then
		this:CareObject(g_objCared, 0, "JinLiMain")
	end
	g_npcObjId = -1
end

--=========================================================
-- ½ðÇ®Ë¢ÐÂ£º½çÃæ¸üÐÂµ÷ÓÃÒ»´Î ½ðÇ®ÊÂ¼þµ÷ÓÃÒ»´Î
--=========================================================
function JinLiMain_MoneyUpdate()
end

--=========================================================
-- ½çÃæÎ»ÖÃ
--=========================================================
function JinLiMain_Frame_On_ResetPos()
	JinLiMain_MainFrame:SetProperty("UnifiedPosition", g_JinLiMain_Frame_UnifiedPosition)
end
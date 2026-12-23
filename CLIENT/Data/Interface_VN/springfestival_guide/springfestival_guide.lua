-- 2018Q4´º½ÚÒýµ¼ÈÎÎñ-ÈÎÎñ×Ü½çÃæ

local g_Frame_UnifiedPosition

--ÈÎÎñ½çÃæ½×¶Î
--1£ºÒýµ¼ÈÎÎñÖ´ÐÐ½çÃæ or 2£º´º½ÚµÚÒ»½×¶Î½çÃæ
--2£º´º½ÚµÚ¶þ½×¶Î½çÃæ
--3£º´º½ÚµÚÈý½×¶Î½çÃæ
local g_CurPage = -1
local g_CurStep = -1
local g_PageCount = 3

--ÈÎÎñºÅ
local g_MissionId1 = 1909
local g_MissionId2 = 1910
local g_MissionId3 = 1911
local g_MissionId4 = 1912
local g_MissionId5 = 1913
local g_MissionId6 = 1914

--»î¶¯Ê±¼ä
local g_StartDay = 20210125	--µÚÒ»½×¶Î£º20210125-20210207
local g_MidDay1 = 20210207	--µÚ¶þ½×¶Î£º20210208-20210218
local g_MidDay2 = 20210218	--µÚ¶þ½×¶Î£º20210208-20210218
local g_MidDay3 = 20210219	--µÚÈý½×¶Î£º20210219-20210314
local g_EndDay = 20210314

local g_SecDay = 20210125--20210128-20200106	-- áÛ·åÈüÁª¶¯ÑÓºó¿ªÊ¼ÈÕÆÚ

--»î¶¯°´Å¥Ð¡ºìµã
local g_RedPointInfo = {}

--»î¶¯Ò³Ç©
local g_PageButton = {}

--npc¹Ø±Õ
local g_ObjCared = -1;
local MAX_OBJ_DISTANCE = 3.0;

-- »î¶¯µÈ¼¶ÏÞÖÆ
local g_LimitLevel = 30

--ÏÔÒþÁÐ±í
local g_ButtonShowList = {}
local g_2019Q4_isOpen = 1	--  2019Q4»î¶¯UIÏÔÊ¾µÄ¿ª¹Ø
local g_2019Q4_isFstStart = 1		-- ÊÇ·ñ¿ªÊ¼µÚÒ»½×¶ÎµÚÒ»´Î¸üÐÂ 2021.01.25
local g_2019Q4_isFst_SecStart = 1	-- ÊÇ·ñÆô¶¯µÚÒ»½×¶ÎµÄµÚ¶þ´Î¸üÐÂ 2021.01.28
local g_2019Q4_isFst_ThdStart = 1	-- ÊÇ·ñÆô¶¯µÚÒ»½×¶ÎµÃµÚÈý´Î¸üÐÂ	2021.02.01
local g_2019Q4_isSecStart = 1		-- ÊÇ·ñÆô¶¯µÚ¶þ½×¶Î 2021.02.08
local g_2019Q4_isThdStart = 1		-- ÊÇ·ñÆô¶¯µÚÈý½×¶Î£¬Ä¿Ç°Ä¬ÈÏ²»ÓÃ¹Ü 2021.02.18
local g_2019Q4_isThd_SecStart = 1		-- ÊÇ·ñÆô¶¯µÚÈý½×¶ÎµÄµÚ¶þ´Î¸üÐÂ£¬Ä¿Ç°Ä¬ÈÏ²»ÓÃ¹Ü 2021.02.25
local g_Tween_Page = 0
local g_Tween_PosX = 1048
local g_Tween_PosX_Sec = 1137
local g_Tween_Playing = 0
local from_to_info1 = string.format("curve:Liner mode:Once duration:1.5 startx:0 starty:0 endx:-%s endy:0",g_Tween_PosX)
local from_to_info2 = string.format("curve:Liner mode:Once duration:1.5 startx:0 starty:0 endx:%s endy:0",g_Tween_PosX)
local from_to_info3 = string.format("curve:Liner mode:Once duration:1.5 startx:0 starty:0 endx:-%s endy:0",g_Tween_PosX_Sec)
local from_to_info4 = string.format("curve:Liner mode:Once duration:1.5 startx:0 starty:0 endx:%s endy:0",g_Tween_PosX_Sec)
--=========
-- PreLoad
--=========
function SpringFestival_Guide_PreLoad()
	
	this:RegisterEvent("UI_COMMAND", true)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--½ø³¡¾°¹Ø±Õ½çÃæ
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("CLOSE_SPRINGFES_GUIDE", false);

end

--=========
-- OnLoad
--=========
function SpringFestival_Guide_OnLoad()

	g_Frame_UnifiedPosition = SpringFestival_Guide_Frame:GetProperty("UnifiedPosition") 
	g_PageButton = 
	{
		{ btn = {SpringFestival_Guide_Buttontab01}, tips = {SpringFestival_Guide_Buttontab01_Tips}, },
		{ btn = {SpringFestival_Guide_Buttontab02L,SpringFestival_Guide_Buttontab02R}, tips = {SpringFestival_Guide_Buttontab02L_Tips,SpringFestival_Guide_Buttontab02R_Tips}, },
		{ btn = {SpringFestival_Guide_Buttontab03}, tips = {SpringFestival_Guide_Buttontab03_Tips}, },
	}
	
	g_RedPointInfo = 
	{
	--Òýµ¼ÈÎÎñ½×¶ÎÌØÊâ´¦Àí
		{ page = 1, btn = nil, 		tips = nil, 		nScriptID = 892985, 	nUICommandID = 89298501, bShow = 0, },			--Òýµ¼ÈÎÎñ½×¶Î½ö¿ØÖÆÖ÷½çÃæÐ¡ºìµã
	--´º½ÚµÚÒ»½×¶Î½çÃæ
		{ page = 1, btn = SpringFestival_Guide_YuReBtn, tips = SpringFestival_Guide_YuReBtn_Tips, nScriptID = -1, nUICommandID = -1, bShow = 0, }, --ÐÂÔö£º´º½ÚÔ¤ÈÈ»î¶¯Éè¼Æ--2020ÐÂÔö
		{ page = 1, btn = SpringFestival_Guide_HuameiBtn, tips = SpringFestival_Guide_HuameiBtn_Tips, nScriptID = 892655, nUICommandID = 89265501, bShow = 0, }, --»­Ã·--2020ÖØ¿ª-Ë·Ñ©Ñ°Ã·
		{ page = 1, btn = SpringFestival_Guide_QianLiBtn, tips = SpringFestival_Guide_QianLiBtn_Tips, nScriptID = 888331, nUICommandID = 88833102, bShow = 0, }, --ÐÂÔö£ºÇ§Àï½­É½Í¼¼ø--2020ÐÂÔö
		{ page = 1, btn = SpringFestival_Guide_LiChengBtn, tips = SpringFestival_Guide_LiChengBtn_Tips, nScriptID = 888333, nUICommandID = 88833301, bShow = 0, }, --ÐÂÔö£ºÀï³Ì±©»÷--2020ÐÂÔö
		{ page = 1, btn = SpringFestival_Guide_DaSongBtn, tips = SpringFestival_Guide_DaSongBtn_Tips, nScriptID = 888326, nUICommandID = 20122901, bShow = 0, }, --ÐÂÔö£º´ºÐÐ´óËÎ--2020ÐÂÔö
		{ page = 1, btn = SpringFestival_Guide_RiliBtn, tips = SpringFestival_Guide_RiliBtn_Tips, nScriptID = 890801, nUICommandID = 89080102, bShow = 0, }, --ÈÕÀú--2020ÖØ¿ª-Ç§Çï´ÇËê
		{ page = 1, btn = SpringFestival_Guide_ZhuanpanBtn, tips = SpringFestival_Guide_ZhuanpanBtn_Tips, nScriptID = 890803, nUICommandID = 89080302, bShow = 0, }, --×ªÅÌ--2020ÖØ¿ª-Öñ±¬Æ½°²
		{ page = 1, btn = SpringFestival_Guide_LicaiBtn, tips = SpringFestival_Guide_LicaiBtn_Tips, nScriptID = 893324, nUICommandID = 89332400, bShow = 0, }, --Àí²Æ--2020ÖØ¿ª-¾­²ÆÓÐÊ±
		{ page = 1, btn = SpringFestival_Guide_WXH5Btn, tips = SpringFestival_Guide_WXH5Btn_Tips, nScriptID = 893335, nUICommandID = 89333502, bShow = 0, }, --ÐÂÔö£º´º½ÚÎ¢ÐÅ»î¶¯ÓÎÏ·ÄÚ²¿·Ö--2020ÖØ¿ª-²Î¿¼Äê»õ¼±ËÙÔË--
		{ page = 1, btn = SpringFestival_Guide_GiftgBtn, tips = SpringFestival_Guide_GiftgBtn_Tips, nScriptID = 888328, nUICommandID = 88832802, bShow = 0, }, --½ÚÈÕÀñ°ü--2020ÐÂÔö
		--´º½ÚµÚ¶þ½×¶Î½çÃæ
		{ page = 2, btn = SpringFestival_Guide_DaNianshouBtn, tips = SpringFestival_Guide_DaNianshouBtn_Tips, nScriptID = 892662, nUICommandID = 89266201, bShow = 0, }, --´òÄêÊÞ--2020ÖØ¿ª-Ï·ÄêÊÞ
		{ page = 2, btn = SpringFestival_Guide_FeastBtn, tips = SpringFestival_Guide_FeastBtn_Tips, nScriptID = 892660, nUICommandID = 89266202, bShow = 0, }, --ÍÅÔ²Ñç--2020ÖØ¿ª-ÍÅÔ²Ñç
		{ page = 2, btn = SpringFestival_Guide_ShanZhuangBtn, tips = SpringFestival_Guide_ShanZhuangBtn_Tips, nScriptID = 893351, nUICommandID = 89335102, bShow = 0, }, --´º½ÚÎ¢ÐÅ--2020ÖØ¿ª-ÓëÊ¦ÓÐÔ¼
	--´º½ÚµÚÈý½×¶Î½çÃæ		
		{ page = 3, btn = SpringFestival_Guide_RiddleBtn, tips = SpringFestival_Guide_RiddleBtn_Tips, nScriptID = 892384, nUICommandID = 89238400, bShow = 0, }, --²ÂµÆÃÕ--2020ÖØ¿ª-»¨µÆÒþÓï
		{ page = 3, btn = SpringFestival_Guide_PigBtn, tips = SpringFestival_Guide_PigBtn_Tips, nScriptID = 892980, nUICommandID = 89298008, bShow = 0, }, --²Â½ðÖí--2020ÖØ¿ª-ÈýÏÉ¹éÎ»
		{ page = 3, btn = SpringFestival_Guide_ShootBtn, tips = SpringFestival_Guide_ShootBtn_Tips, nScriptID = 893021, nUICommandID = 89302126, bShow = 0, }, --Éä¼ý--2020ÖØ¿ª-ÉñÉä¾º´º
		{ page = 3, btn = SpringFestival_Guide_MiaohuiShopBtn, tips = SpringFestival_Guide_MiaohuiShopBtn_Tips, nScriptID = 890712, nUICommandID = 89071204, bShow = 0, }, --Ãí»áÉÌµê--2020ÖØ¿ª-°ÙÏ·¼¯ÊÐ
		{ page = 3, btn = SpringFestival_Guide_AuctionBtn, tips = SpringFestival_Guide_AuctionBtn_Tips, nScriptID = -1, nUICommandID = -1, bShow = 0, }, --¹íÊÐÅÄÂô--2020ÖØ¿ª-Òø´¸½ð°¸
		{ page = 3, btn = SpringFestival_Guide_DividendBtn, tips = SpringFestival_Guide_DividendBtn_Tips, nScriptID = -1, nUICommandID = -1, bShow = 0, }, --ÅÄÂô·Öºì--2020ÖØ¿ª-ÖìÃÅ´«Ô£
		{ page = 3, btn = SpringFestival_Guide_SignBtn, tips = SpringFestival_Guide_SignBtn_Tips, nScriptID = 893336, nUICommandID = 89333602, bShow = 0, }, --Ô¤ÈÈ--2020ÖØ¿ª-¶«·çÒ¹·Å
		{ page = 3, btn = SpringFestival_Guide_LicaiPao, tips = SpringFestival_Guide_LicaiPao, nScriptID = 893325, nUICommandID = 89332500, bShow = 0, }, --Àí²ÆÌáÊ¾°´Å¥--2020ÖØ¿ª-¾­²ÆÓÐÊ±
	}
	
	g_ButtonShowList = {
		--´º½ÚµÚÒ»½×¶Î½çÃæ
		{ page = 1, btn = SpringFestival_Guide_YuReBtn, starttime = 20210125, endtime = 20210131, showtime = 20210125, bshow = g_2019Q4_isFstStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --ÐÂÔö£º´º½ÚÔ¤ÈÈ»î¶¯Éè¼Æ--2020ÐÂÔö
		{ page = 1, btn = SpringFestival_Guide_HuameiBtn,  starttime = 20210128, endtime = 20210214, showtime = 20210125, bshow = g_2019Q4_isFstStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --»­Ã·--2020ÖØ¿ª-Ë·Ñ©Ñ°Ã·
		{ page = 1, btn = SpringFestival_Guide_QianLiBtn,  starttime = 20210125, endtime = 20210310, showtime = 20210125, bshow = g_2019Q4_isFstStart, btntips_unbeg="", btntips_doing="#{DHSZ_201218_03}", btntips_end="", }, --ÐÂÔö£ºÇ§Àï½­É½Í¼¼ø--2020ÐÂÔö
		{ page = 1, btn = SpringFestival_Guide_LiChengBtn,  starttime = 20210128, endtime = 20210210, showtime = 20210125, bshow = g_2019Q4_isFstStart, btntips_unbeg="#{SRLQY_201230_38}", btntips_doing="#{SRLQY_201230_39}", btntips_end="", }, --ÐÂÔö£ºÀï³Ì±©»÷--2020ÐÂÔö
		{ page = 1, btn = SpringFestival_Guide_DaSongBtn,  starttime = 20210125, endtime = 20210210, showtime = 20210125, bshow = g_2019Q4_isFstStart, btntips_unbeg="#{CXDS_201224_02}", btntips_doing="#{CXDS_201224_01}", btntips_end="#{CXDS_201224_02}", }, --ÐÂÔö£º´ºÐÐ´óËÎ--2020ÐÂÔö
		{ page = 1, btn = SpringFestival_Guide_RiliBtn,  starttime = 20220117, endtime = 20220131, showtime = 20220117, bshow = g_2019Q4_isFstStart, btntips_unbeg="#{LYYJ_181206_68}", btntips_doing="#{LYYJ_181206_67}", btntips_end="#{LYYJ_181206_69}", }, --ÈÕÀú--2020ÖØ¿ª-Ç§Çï´ÇËê
		{ page = 1, btn = SpringFestival_Guide_ZhuanpanBtn,  starttime = 20220117, endtime = 20220130, showtime = 20220117, bshow = g_2019Q4_isFstStart, btntips_unbeg="#{LYYJ_181206_71}", btntips_doing="#{LYYJ_181206_70}", btntips_end="#{LYYJ_181206_69}", }, --×ªÅÌ--2020ÖØ¿ª-Öñ±¬Æ½°²
		{ page = 1, btn = SpringFestival_Guide_LicaiBtn,  starttime = 20210125, endtime = 20210225, showtime = 20210125, bshow = g_2019Q4_isFstStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --Àí²Æ--2020ÖØ¿ª-¾­²ÆÓÐÊ±
		{ page = 1, btn = SpringFestival_Guide_WXH5Btn,  starttime = 20210128, endtime = 20210203, showtime = 20210125, bshow = g_2019Q4_isFstStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --ÐÂÔö£º´º½ÚÎ¢ÐÅ»î¶¯ÓÎÏ·ÄÚ²¿·Ö--2020ÖØ¿ª-²Î¿¼Äê»õ¼±ËÙÔË
		{ page = 1, btn = SpringFestival_Guide_GiftgBtn,  starttime = 20210125, endtime = 20210210, showtime = 20210125, bshow = g_2019Q4_isFstStart, btntips_unbeg="#{RACL_201224_14}", btntips_doing="#{RACL_201224_13}", btntips_end="#{RACL_201224_20}", }, --½ÚÈÕÀñ°ü--2020ÐÂÔö
		--´º½ÚµÚ¶þ½×¶Î½çÃæ
		{ page = 2, btn = SpringFestival_Guide_DaNianshouBtn,  starttime = 20210208, endtime = 20210217, showtime = 20210208, bshow = g_2019Q4_isSecStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --´òÄêÊÞ--2020ÖØ¿ª-Ï·ÄêÊÞ
		{ page = 2, btn = SpringFestival_Guide_FeastBtn,  starttime = 20210208, endtime = 20210217, showtime = 20210208, bshow = g_2019Q4_isSecStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --ÍÅÔ²Ñç--2020ÖØ¿ª-ÍÅÔ²Ñç
		{ page = 2, btn = SpringFestival_Guide_ShanZhuangBtn,  starttime = 20210211, endtime = 20210217, showtime = 20210208, bshow = g_2019Q4_isSecStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --´º½ÚÎ¢ÐÅ--2020ÖØ¿ª-ÓëÊ¦ÓÐÔ¼
		--´º½ÚµÚÈý½×¶Î½çÃæ		
		{ page = 3, btn = SpringFestival_Guide_RiddleBtn, starttime = 20210219, endtime = 20210310, showtime = 20210219, bshow = g_2019Q4_isThdStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --²ÂµÆÃÕ--2020ÖØ¿ª-»¨µÆÒþÓï
		{ page = 3, btn = SpringFestival_Guide_PigBtn,  starttime = 20210219, endtime = 20210310, showtime = 20210219, bshow = g_2019Q4_isThdStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --²Â½ðÖí--2020ÖØ¿ª-ÈýÏÉ¹éÎ»
		{ page = 3, btn = SpringFestival_Guide_ShootBtn,  starttime = 20210219, endtime = 20210310, showtime = 20210219, bshow = g_2019Q4_isThdStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --Éä¼ý--2020ÖØ¿ª-ÉñÉä¾º´º
		{ page = 3, btn = SpringFestival_Guide_MiaohuiShopBtn, starttime = 20210219, endtime = 20210314, showtime = 20210219, bshow = g_2019Q4_isThdStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --Ãí»áÉÌµê--2020ÖØ¿ª-°ÙÏ·¼¯ÊÐ
		{ page = 3, btn = SpringFestival_Guide_AuctionBtn, starttime = 20210219, endtime = 20210226, showtime = 20210219, bshow = g_2019Q4_isThdStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --¹íÊÐÅÄÂô--2020ÖØ¿ª-Òø´¸½ð°¸
		{ page = 3, btn = SpringFestival_Guide_DividendBtn,  starttime = 20210227, endtime = 20210310, showtime = 20210225, bshow = g_2019Q4_isThd_SecStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --ÅÄÂô·Öºì--2020ÖØ¿ª-ÖìÃÅ´«Ô£
		{ page = 3, btn = SpringFestival_Guide_SignBtn,  starttime = 20210219, endtime = 20210226, showtime = 20210219, bshow = g_2019Q4_isThdStart, btntips_unbeg="", btntips_doing="", btntips_end="", }, --Ô¤ÈÈ--2020ÖØ¿ª-¶«·çÒ¹·Å
	}
	--ÇëÇóËùÓÐÐ¡ºìµã
	SpringFestival_Guide_InitRedPoint()

end

--=========
-- ³õÊ¼»¯»î¶¯Ð¡ºìµã
--=========
function SpringFestival_Guide_InitRedPoint()

	-- Çå¿ÕÐ¡ºìµã
	for i = 1, table.getn(g_RedPointInfo) do
		g_RedPointInfo[i].bShow = 0
	end
	
	-- ÇëÇóÈ«²¿»î¶¯Ð¡ºìµã
	--if (IsInTServer() == 1) then
		--PushDebugMessage("#{BHKF_140909_327}")
		--return
	--end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateAllRedPoint" )
		Set_XSCRIPT_ScriptID( 892985 )
		Set_XSCRIPT_ParamCount( 0 )
	Send_XSCRIPT()

	-- ¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
	SpringFestival_Guide_UpdateQuickEnter()
	
end

--=========
-- ¸üÐÂ»î¶¯Ð¡ºìµã
--=========
function SpringFestival_Guide_UpdateRedPoint()

	--»î¶¯Ð¡ºìµã
	for i = 1, table.getn(g_RedPointInfo) do
		if g_RedPointInfo[i].tips ~= nil then
			g_RedPointInfo[i].tips:Hide()
			if g_RedPointInfo[i].page == g_CurPage and g_RedPointInfo[i].bShow == 1 then
				g_RedPointInfo[i].tips:Show()
			end
		end
	end
	
	--Ò³Ç©Ð¡ºìµã
	--SpringFestival_Guide_UpdatePageRedPoint0117()
	--SpringFestival_Guide_UpdatePageRedPoint0131()
	--SpringFestival_Guide_UpdatePageRedPoint0211()
	-- ÊÇ·ñÓÐ¸üÐÂ±êÊ¶
	
	if g_2019Q4_isThdStart > 0 then
		SpringFestival_Guide_UpdatePageRedPoint0211()
	elseif g_2019Q4_isSecStart > 0 then
		SpringFestival_Guide_UpdatePageRedPoint0131()
	elseif g_2019Q4_isFstStart > 0 then
		SpringFestival_Guide_UpdatePageRedPoint0117()
	end
end

--=========
-- ¸üÐÂ»î¶¯Ð¡ºìµã
--=========
function SpringFestival_Guide_UpdatePageRedPoint0117()
	
	local validIndex = 1
	for i=1, table.getn(g_PageButton) do
		local nCount = 0
		for j=1, table.getn(g_RedPointInfo) do
			if g_RedPointInfo[j].tips ~= nil and g_RedPointInfo[j].page == i and g_RedPointInfo[j].bShow == 1 then
				nCount = nCount + 1
			end
		end

		for i, c in ipairs( g_PageButton[i].tips or {} ) do
			if nCount > 0 and i <= validIndex then
				c:Show()
			else
				c:Hide()
			end
		end
	end
	
end

--=========
-- ¸üÐÂ»î¶¯Ð¡ºìµã
--=========
function SpringFestival_Guide_UpdatePageRedPoint0131()
	
	local validIndex = 2
	for i=1, table.getn(g_PageButton) do
		local nCount = 0
		for j=1, table.getn(g_RedPointInfo) do
			if g_RedPointInfo[j].tips ~= nil and g_RedPointInfo[j].page == i and g_RedPointInfo[j].bShow == 1 then
				nCount = nCount + 1
			end
		end

		for i, c in ipairs( g_PageButton[i].tips or {} ) do
			if nCount > 0 and i <= validIndex then
				c:Show()
			else
				c:Hide()
			end
		end
	end
	
end

--=========
-- ¸üÐÂ»î¶¯Ð¡ºìµã
--=========
function SpringFestival_Guide_UpdatePageRedPoint0211()
	
	local validIndex = 3
	for i=1, table.getn(g_PageButton) do
		local nCount = 0
		for j=1, table.getn(g_RedPointInfo) do
			if g_RedPointInfo[j].tips ~= nil and g_RedPointInfo[j].page == i and g_RedPointInfo[j].bShow == 1 then
				nCount = nCount + 1
			end
		end

		for i, c in ipairs( g_PageButton[i].tips or {} ) do
			if nCount > 0 and i <= validIndex then
				c:Show()
			else
				c:Hide()
			end
		end
	end
	
end

--=========
-- ¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
--=========
function SpringFestival_Guide_UpdateQuickEnter()

	local bShow = 0
	
	for i = 1, table.getn(g_RedPointInfo) do
		if 1 == g_RedPointInfo[i].bShow then
			bShow = 1
			break
		end
	end

	--local str = ""
	--for i = 1, table.getn(g_RedPointInfo) do
	--	str = str.." "..g_RedPointInfo[i].bShow
	--end
	--PushDebugMessage("bShow="..bShow.." g_RedPointInfo="..str)
	
	--PushEvent("SPRINGGUIDEMISSION_QUICKENTER", bShow)
	Lua_ShowQuickEnterPointTip(15, bShow)
end

--=========
-- OnEvent
--=========
function SpringFestival_Guide_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 89298502 then
	
		local nPage = Get_XParam_INT(0)
		local nStep = Get_XParam_INT(1)
		if nPage > 0 then
			if nPage == 1 and nStep == 999 then--ÌØÐ´£ºÈôµ±Ç°Ò³Ãæ¿ª×ÅÔò¸üÐÂÒ³Ç©Ñ¡ÖÐ×´Ì¬
				if this:IsVisible() then
					--for i=1, table.getn(g_PageButton) do
					--	for i, c in ipairs( g_PageButton[i].btn or {} ) do
					--		if g_CurPage == i then
					--			g_PageButton[i].btn:SetCheck(1)
					--		else
					--			g_PageButton[i].btn:SetCheck(0)
					--		end
					--	end
					--end
				end
			else	
				if nPage == 1 and nStep == 888 then--ÌØÐ´£º½çÃæÎ´´ò¿ªÔò²»Ë¢ÐÂ
					if not this:IsVisible() then
						return
					end
				end
				if nPage == 1 and nStep >= 0 and nStep <= 1 then
					local TargetServerID = Get_XParam_INT(2);
					g_ObjCared = DataPool:GetNPCIDByServerID(TargetServerID);
					if g_ObjCared ~= -1 then
						this:CareObject(g_ObjCared, 1, "SpringFestival_Guide");
					end
				end
				--SpringFestival_Guide_InitRedPoint()--ÇëÇóËùÓÐÐ¡ºìµã
				SpringFestival_Guide_Update(nPage,nStep)
			end
		end
		
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 88832801) then	--½ÚÈÕÀñ°üÌØÐ´
	
		local bShow = Get_XParam_INT(0)
		if bShow == 2 then
			g_ButtonShowList[10].btn:Hide()
		end
		
	elseif event == "UI_COMMAND" and tonumber(arg0) == 20181205 then
		
		local bShow = tonumber(Get_XParam_INT(0));
		if bShow == 4 then
			if (this:IsVisible()) then
				if g_2019Q4_isOpen <= 0 then							
					local nJXFCnt = DataPool:GetPlayerMission_DataRound(1759)	--¼ªÏé·ûÊýÁ¿				
					local nRYFCnt = DataPool:GetPlayerMission_DataRound(1760)	--ÈçÒâ·ûÊýÁ¿				
					if g_CurPage == 1 and g_CurStep == 1 then--´º½ÚµÚÒ»½×¶Î
						SpringFestival_Guide_JiXiangFuText1:SetText(ScriptGlobal_Format("#{RACL_181206_406}", nJXFCnt))
						SpringFestival_Guide_RuYiFuText0:SetText(ScriptGlobal_Format("#{RACL_181206_641}", nRYFCnt))
					elseif g_CurPage == 2 then--´º½ÚµÚ¶þ½×¶Î
						SpringFestival_Guide_JiXiangFuText2:SetText(ScriptGlobal_Format("#{RACL_181206_415}", nJXFCnt))
						SpringFestival_Guide_RuYiFuText1:SetText(ScriptGlobal_Format("#{RACL_181206_408}", nRYFCnt))
					elseif g_CurPage == 3 then--´º½ÚµÚÈý½×¶Î
						SpringFestival_Guide_JiXiangFuText3:SetText(ScriptGlobal_Format("#{RACL_181206_422}", nJXFCnt))
						SpringFestival_Guide_RuYiFuText2:SetText(ScriptGlobal_Format("#{RACL_181206_424}", nRYFCnt))
					end
				end
			end
		end
				
	elseif event == "UI_COMMAND" then
	
		for i = 1, table.getn(g_RedPointInfo) do
			if tonumber( arg0 ) == tonumber(g_RedPointInfo[i].nUICommandID) then
				local nScriptID = Get_XParam_INT(0)
				local bShow = Get_XParam_INT(1)
				--PushDebugMessage("nUICommandID="..tonumber( arg0 ).." nScriptID="..nScriptID.." bShow="..bShow)
				if tonumber( nScriptID ) ~= nil and tonumber( nScriptID ) > 0 and tonumber( nScriptID ) == tonumber(g_RedPointInfo[i].nScriptID) then
					g_RedPointInfo[i].bShow = bShow
					--PushDebugMessage("g_RedPointInfo[1].bShow="..g_RedPointInfo[1].bShow.." g_RedPointInfo[2].bShow"..g_RedPointInfo[2].bShow.." g_RedPointInfo[3].bShow"..g_RedPointInfo[3].bShow)
					--Ë¢ÐÂ½çÃæ
					if this:IsVisible() then
						--SpringFestival_Guide_Update(g_CurPage)
						--¸üÐÂ»î¶¯Ð¡ºìµã
						SpringFestival_Guide_UpdateRedPoint()
						--¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
						SpringFestival_Guide_UpdateQuickEnter()
					else
						--¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
						SpringFestival_Guide_UpdateQuickEnter()
					end
				end
				--Ìø³ö
				break
			end
		end
		
	elseif event == "VIEW_RESOLUTION_CHANGED" then
	
		SpringFestival_Guide_On_ResetPos()
		
	elseif event == "HIDE_ON_SCENE_TRANSED" then
	
		SpringFestival_Guide_Close()
		
	elseif event == "ADJEST_UI_POS" then
	
		SpringFestival_Guide_On_ResetPos()

	elseif (event == "OBJECT_CARED_EVENT") then
	
		--AxTrace(0, 0, "arg0"..arg0.." arg1"..arg1.." arg2"..arg2);
		if(g_ObjCared == -1) then
			return
		end
		if(tonumber(arg0) ~= g_ObjCared) then
			return
		end
		--Èç¹ûºÍNPCµÄ¾àÀë´óÓÚÒ»¶¨¾àÀë»òÕß±»É¾³ý£¬×Ô¶¯¹Ø±Õ
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			SpringFestival_Guide_Close()
		end
	elseif (event == "CLOSE_SPRINGFES_GUIDE") then
		SpringFestival_Guide_Close()
	end

end

--=========
-- ÖØÖÃ
--=========
function SpringFestival_Guide_On_ResetPos()

	SpringFestival_Guide_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
	
end

--=========
-- ÇÐ»»·ÖÒ³
--=========
function SpringFestival_Guide_Switch(nPage)

	if nPage == nil or nPage <= 0 or nPage > g_PageCount then
		return
	end
	-- ²¥·Å¶¯»­µÄÊ±ºò£¬²»ÈÃµã»÷
	if g_Tween_Playing > 0 then
		PushDebugMessage("#{RACL_181206_687}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnOpenSpringGuideMission" )
		Set_XSCRIPT_ScriptID( 892985 )
		Set_XSCRIPT_Parameter(0,nPage) --Ä¬ÈÏ¸ù¾Ýµ±Ç°Ê±¼ä´ò¿ª¶ÔÓ¦·ÖÒ³
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
	
end

--=========
-- ´ò¿ª
--=========
function SpringFestival_Guide_Update(nPage,nStep)

	if nPage == nil or nPage <= 0 or nPage > g_PageCount then	
		return		
	end
	if nStep == nil or nStep < 0 then
		return
	end
	
	-- ²¥·ÅÖÐ£¬ÆÁ±Î¸ÃÏûÏ¢
	if g_Tween_Playing > 0 then
		return
	end
	g_Tween_Page = g_CurPage
	g_CurPage = nPage
	g_CurStep = nStep
	--for i=1, table.getn(g_PageButton) do
	--	if g_CurPage == i then
	--		g_PageButton[i].btn:SetCheck(1)
	--	else
	--		g_PageButton[i].btn:SetCheck(0)
	--	end
	--end
	
	-- È«²¿Òþ²Ø
	SpringFestival_Guide_Client1:Hide()
	SpringFestival_Guide_Client2:Hide()
	SpringFestival_Guide_Client3:Hide()
	
	-- ¸üÐÂµ±Ç°Ò³
	if nPage == 1 then--Òýµ¼ÈÎÎñÖ´ÐÐ½×¶Î or ´º½ÚµÚÒ»½×¶Î
		if nStep == 1 then
			SpringFestival_Guide_Update1()
		end
	elseif nPage == 2 then--´º½ÚµÚ¶þ½×¶Î
		SpringFestival_Guide_Update2()
	elseif nPage == 3 then--´º½ÚµÚÈý½×¶Î
		SpringFestival_Guide_Update3()
	end
	
	SpringFestival_Guide_BtnShowByTime(nPage)
	SpringFestival_Guide_TweenButtonShow()

	-- ÏÔÊ¾
	this:Show()	

	--¸üÐÂ»î¶¯Ð¡ºìµã
	SpringFestival_Guide_UpdateRedPoint()
	--¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
	SpringFestival_Guide_UpdateQuickEnter()
	
	--ÉèÖÃÒ³Ç©tips
	--SpringFestival_Guide_UpdatePageButtonTips0117()
	--SpringFestival_Guide_UpdatePageButtonTips0131()
	--SpringFestival_Guide_UpdatePageButtonTips0211()
	-- 2019Q4ÖØ¿ª
	--SpringFestival_Guide_UpdatePageButtonTips2019Q4()
	
end

--=========
-- ¸üÐÂÒ³Ç©tips
--=========
function SpringFestival_Guide_UpdatePageButtonTips0117()

	local curDay = tonumber(DataPool:GetServerDayTime());
	
	--Ò³Ç©1
	if curDay >= g_StartDay and curDay < g_MidDay1 then--1.17-1.30
		SpringFestival_Guide_Buttontab01 : SetToolTip("#{RACL_181206_612}")
	elseif curDay >= g_MidDay1 then--1.31-
		SpringFestival_Guide_Buttontab01 : SetToolTip("#{RACL_181206_613}")
	end

	--Ò³Ç©2
	if curDay >= g_StartDay and curDay <= g_MidDay1 then--1.17-1.31
		SpringFestival_Guide_Buttontab02L : SetToolTip("#{RACL_181206_614}")
		SpringFestival_Guide_Buttontab02R : SetToolTip("#{RACL_181206_614}")
	elseif curDay > g_MidDay1 and curDay < g_MidDay2 then--2.1-2.10
		SpringFestival_Guide_Buttontab02L : SetToolTip("#{RACL_181206_619}")
		SpringFestival_Guide_Buttontab02R : SetToolTip("#{RACL_181206_619}")
	elseif curDay >= g_MidDay2 then--2.11-
		SpringFestival_Guide_Buttontab02L : SetToolTip("#{RACL_181206_615}")
		SpringFestival_Guide_Buttontab02R : SetToolTip("#{RACL_181206_615}")
	end	
	
	--Ò³Ç©3
	if curDay >= g_StartDay and curDay <= g_MidDay2 then--1.17-2.11
		SpringFestival_Guide_Buttontab03 : SetToolTip("#{RACL_181206_616}")
	elseif curDay > g_MidDay2 and curDay <= g_EndDay then--2.12-3.6
		SpringFestival_Guide_Buttontab03 : SetToolTip("#{RACL_181206_620}")
	elseif curDay > g_EndDay then--3.7-
		SpringFestival_Guide_Buttontab03 : SetToolTip("#{RACL_181206_617}")
	end
		
end
--=========
-- ¸üÐÂÒ³Ç©tips
--=========
function SpringFestival_Guide_UpdatePageButtonTips0131()

	local curDay = tonumber(DataPool:GetServerDayTime());
	
	--Ò³Ç©1
	if curDay >= g_StartDay and curDay < g_MidDay1 then--1.17-1.30
		SpringFestival_Guide_Buttontab01 : SetToolTip("#{RACL_181206_612}")
	elseif curDay >= g_MidDay1 then--1.31-
		SpringFestival_Guide_Buttontab01 : SetToolTip("#{RACL_181206_613}")
	end

	--Ò³Ç©2
	if curDay >= g_StartDay and curDay < g_MidDay1 then--1.17-1.30--------------------------
		SpringFestival_Guide_Buttontab02L : SetToolTip("#{RACL_181206_614}")
		SpringFestival_Guide_Buttontab02R : SetToolTip("#{RACL_181206_614}")
	elseif curDay >= g_MidDay1 and curDay < g_MidDay2 then--1.31-2.10--------------------------
		SpringFestival_Guide_Buttontab02L : SetToolTip("#{RACL_181206_619}")
		SpringFestival_Guide_Buttontab02R : SetToolTip("#{RACL_181206_619}")
	elseif curDay >= g_MidDay2 then--2.11-
		SpringFestival_Guide_Buttontab02L : SetToolTip("#{RACL_181206_615}")
		SpringFestival_Guide_Buttontab02R : SetToolTip("#{RACL_181206_615}")
	end	
	
	--Ò³Ç©3
	if curDay >= g_StartDay and curDay <= g_MidDay2 then--1.17-2.11
		SpringFestival_Guide_Buttontab03 : SetToolTip("#{RACL_181206_616}")
	elseif curDay > g_MidDay2 and curDay <= g_EndDay then--2.12-3.6
		SpringFestival_Guide_Buttontab03 : SetToolTip("#{RACL_181206_620}")
	elseif curDay > g_EndDay then--3.7-
		SpringFestival_Guide_Buttontab03 : SetToolTip("#{RACL_181206_617}")
	end
	
end
--=========
-- ¸üÐÂÒ³Ç©tips
--=========
function SpringFestival_Guide_UpdatePageButtonTips0211()

	local curDay = tonumber(DataPool:GetServerDayTime());
	
	--Ò³Ç©1
	if curDay >= g_StartDay and curDay < g_MidDay1 then--1.17-1.30
		SpringFestival_Guide_Buttontab01 : SetToolTip("#{RACL_181206_612}")
	elseif curDay >= g_MidDay1 then--1.31-
		SpringFestival_Guide_Buttontab01 : SetToolTip("#{RACL_181206_613}")
	end

	--Ò³Ç©2
	if curDay >= g_StartDay and curDay < g_MidDay1 then--1.17-1.30
		SpringFestival_Guide_Buttontab02L : SetToolTip("#{RACL_181206_614}")
		SpringFestival_Guide_Buttontab02R : SetToolTip("#{RACL_181206_614}")
	elseif curDay >= g_MidDay1 and curDay < g_MidDay2 then--1.31-2.10
		SpringFestival_Guide_Buttontab02L : SetToolTip("#{RACL_181206_619}")
		SpringFestival_Guide_Buttontab02R : SetToolTip("#{RACL_181206_619}")
	elseif curDay >= g_MidDay2 then--2.11-
		SpringFestival_Guide_Buttontab02L : SetToolTip("#{RACL_181206_615}")
		SpringFestival_Guide_Buttontab02R : SetToolTip("#{RACL_181206_615}")
	end	
	
	--Ò³Ç©3
	if curDay >= g_StartDay and curDay < g_MidDay2 then--1.17-2.10--------------------------
		SpringFestival_Guide_Buttontab03 : SetToolTip("#{RACL_181206_616}")
	elseif curDay >= g_MidDay2 and curDay <= g_EndDay then--2.11-3.6--------------------------
		SpringFestival_Guide_Buttontab03 : SetToolTip("#{RACL_181206_620}")
	elseif curDay > g_EndDay then--3.7-
		SpringFestival_Guide_Buttontab03 : SetToolTip("#{RACL_181206_617}")
	end
	
end

--=========
-- ¸üÐÂÒ³Ç©tips, Q4ÖØ¿ª
--=========
function SpringFestival_Guide_UpdatePageButtonTips2019Q4()

	local curDay = tonumber(DataPool:GetServerDayTime())
	--Ò³Ç©1
	if curDay >= g_SecDay and curDay <= g_MidDay1 then	--2020.01.06-2020.01.19
		SpringFestival_Guide_Buttontab01 : SetToolTip("#{RACL_181206_612}")
	elseif curDay > g_MidDay1 then
		SpringFestival_Guide_Buttontab01 : SetToolTip("#{RACL_181206_613}")
	end

	--Ò³Ç©2
	if (curDay >= g_SecDay and curDay <= g_MidDay1) or g_2019Q4_isSecStart < 1 then--2020Äê1ÔÂ6ÈÕ¸üÐÂºóÖÁ1ÔÂ19ÈÕ24Ê±
		SpringFestival_Guide_Buttontab02L : SetToolTip("#{RACL_181206_614}")
		SpringFestival_Guide_Buttontab02R : SetToolTip("#{RACL_181206_614}")
	elseif curDay > g_MidDay1 and curDay <= g_MidDay2 then--2020Äê1ÔÂ20ÈÕ¸üÐÂºóÖÁ1ÔÂ29ÈÕ24Ê±
		SpringFestival_Guide_Buttontab02L : SetToolTip("#{RACL_181206_619}")
		SpringFestival_Guide_Buttontab02R : SetToolTip("#{RACL_181206_619}")
	elseif curDay > g_MidDay2 then--2020Äê1ÔÂ31ÈÕ24Ê±¼°ÒÔºó
		SpringFestival_Guide_Buttontab02L : SetToolTip("#{RACL_181206_615}")
		SpringFestival_Guide_Buttontab02R : SetToolTip("#{RACL_181206_615}")
	end	
	
	--Ò³Ç©3
	if curDay >= g_SecDay and curDay < g_MidDay3 then--2020Äê1ÔÂ6ÈÕ¸üÐÂºóÖÁ1ÔÂ29ÈÕ24Ê±,ÕâÀïÎÄµµÓ¦¸ÃÎóÐ´£¬»»³É2019.01.31
		SpringFestival_Guide_Buttontab03 : SetToolTip("#{RACL_181206_616}")
	elseif curDay >= g_MidDay3 and curDay <= g_EndDay then--2.11-3.6--------------------------
		SpringFestival_Guide_Buttontab03 : SetToolTip("#{RACL_181206_620}")
	elseif curDay > g_EndDay then--2ÔÂ26ÈÕ¼°ÒÔºó
		SpringFestival_Guide_Buttontab03 : SetToolTip("#{RACL_181206_617}")
	end
	
end

--=========
-- ´º½ÚµÚÒ»½×¶ÎÏÔÊ¾
--=========
function SpringFestival_Guide_Update1()
	
	SpringFestival_Guide_Client1:Show()
	if g_2019Q4_isOpen <= 0 then
		--¼ªÏé·ûÊýÁ¿
		local nJXFCnt = DataPool:GetPlayerMission_DataRound(1759)	
		SpringFestival_Guide_JiXiangFuText1:SetText(ScriptGlobal_Format("#{RACL_181206_406}", nJXFCnt))
		--ÈçÒâ·ûÊýÁ¿
		local nRYFCnt = DataPool:GetPlayerMission_DataRound(1760)	
		SpringFestival_Guide_RuYiFuText0:SetText(ScriptGlobal_Format("#{RACL_181206_641}", nRYFCnt))
	else
		SpringFestival_Guide_IntegralClient1:Hide()
	end
end

--=========
-- ´º½ÚµÚ¶þ½×¶ÎÏÔÊ¾
--=========
function SpringFestival_Guide_Update2()
	SpringFestival_Guide_Client2:Show()

	if g_2019Q4_isOpen <= 0 then
		--¼ªÏé·ûÊýÁ¿
		local nJXFCnt = DataPool:GetPlayerMission_DataRound(1759)	
		SpringFestival_Guide_JiXiangFuText2:SetText(ScriptGlobal_Format("#{RACL_181206_415}", nJXFCnt))
		--ÈçÒâ·ûÊýÁ¿
		local nRYFCnt = DataPool:GetPlayerMission_DataRound(1760)	
		SpringFestival_Guide_RuYiFuText1:SetText(ScriptGlobal_Format("#{RACL_181206_408}", nRYFCnt))
	else
		SpringFestival_Guide_IntegralClient2:Hide()
	end
end

--=========
-- ´º½ÚµÚÈý½×¶ÎÏÔÊ¾
--=========
function SpringFestival_Guide_Update3()

	SpringFestival_Guide_Client3:Show()

	if g_2019Q4_isOpen <= 0 then
		--¼ªÏé·ûÊýÁ¿
		local nJXFCnt = DataPool:GetPlayerMission_DataRound(1759)	
		SpringFestival_Guide_JiXiangFuText3:SetText(ScriptGlobal_Format("#{RACL_181206_422}", nJXFCnt))
		--ÈçÒâ·ûÊýÁ¿
		local nRYFCnt = DataPool:GetPlayerMission_DataRound(1760)	
		SpringFestival_Guide_RuYiFuText2:SetText(ScriptGlobal_Format("#{RACL_181206_424}", nRYFCnt))
	else
		SpringFestival_Guide_IntegralClient3:Hide()
	end
end

--=========
-- ·Ö½×¶ÎÏÔÊ¾ÄÚÈÝ
--=========
function SpringFestival_Guide_BtnShowByTime(page)
	if page <= 0 or page > g_PageCount then
		return
	end

	local listcount = table.getn(g_ButtonShowList)
	for i=1, listcount do
		local item = g_ButtonShowList[i]
		if item ~= nil then
			if item.page == page then
				if item.starttime == -1 or item.endtime == -1 or item.showtime == -1 or item.bshow < 1 then
					item.btn:Hide()
				else
					local curDay = tonumber(DataPool:GetServerDayTime())
					if curDay >= item.showtime and curDay <= item.endtime then
						item.btn:Show()
						--Ôö¼Ó°´Å¥tips·ÖÊ±¼äÏÔÊ¾
						if curDay < item.starttime then
							item.btn:SetToolTip(item.btntips_unbeg)
						elseif curDay >= item.starttime and curDay <= item.endtime then
							item.btn:SetToolTip(item.btntips_doing)
						elseif curDay > item.endtime then
							item.btn:SetToolTip(item.btntips_end)
						end
					else
						item.btn:Hide()
					end
				end
			end
		end
	end
	
	if Pneuma:GetMF(3019) == 1 then--½ÚÈÕÀñ°üÌØÐ´
		g_ButtonShowList[10].btn:Hide()
	end

end

function SpringFestival_Guide_BtnHideByTime()
	local listcount = table.getn(g_ButtonShowList)
	for i=1, listcount do
		local item = g_ButtonShowList[i]
		if item ~= nil then	
			item.btn:Hide()
		end
	end
end

--=========
-- ÊÇ·ñÕýÈ·µÄÊ±¼ä
--=========
function SpringFestival_Guide_IsRightTime(nIndex)
	-- ÅÐ¶¨±ß½ç
	local listcount = table.getn(g_ButtonShowList)
	if nIndex < 1 or listcount < nIndex then
		return 0
	end

	-- ÅÐ¶¨Ê±¼ä
	local item = g_ButtonShowList[nIndex]
	if item ~= nil then
		-- Ä¬ÈÏÎªÎÞÐ§Ê±¼ä
		if item.starttime == -1 or item.endtime == -1 then
			return 0
		else
			local curDay = tonumber(DataPool:GetServerDayTime())
			if curDay >= item.starttime and curDay <= item.endtime then
				return 1
			elseif curDay > item.endtime then
				return -1
			end

		end
	end

	return 0
end

--=========
-- »î¶¯Ò³ÃæUIÖØÖÃ£¬¶¼Òþ²Ø»ò¶¯»­»¹Ô­
--=========
function SpringFestival_Guide_TweenBtnUIReset()
	-- »¹Ô­¶¯»­
	SpringFestival_Guide_BKClient:Tween_Reset("Position",true)
	-- Òþ²ØËùÓÐ
	for i=1, table.getn(g_PageButton) do
		for i, c in ipairs( g_PageButton[i].btn or {} ) do
			c:Hide()
		end
	end
	SpringFestival_Guide_Next:Hide()
	SpringFestival_Guide_ButtonLeft:Hide()
	SpringFestival_Guide_ButtonRight:Hide()
	SpringFestival_Guide_Client_ALLBKNone1:Hide()
	SpringFestival_Guide_Client_ALLBKNone2:Hide()
	SpringFestival_Guide_Client1_Title:Hide()
	SpringFestival_Guide_Client2_Title:Hide()
	SpringFestival_Guide_Client3_Title:Hide()
	SpringFestival_Guide_ScrollUIReset()
end

--=========
-- »î¶¯µ÷Ïà¹ØµÄUIÏÔÊ¾»¹Ô­
--=========
function SpringFestival_Guide_ScrollUIReset()
	SpringFestival_Guide_ScrollUp:Hide()
	SpringFestival_Guide_ScrollMid:Hide()
	SpringFestival_Guide_ScrollDown:Hide()
	SpringFestival_Guide_ScrollLeftMid01:Hide()
	SpringFestival_Guide_ScrollLeftMid02:Hide()
	SpringFestival_Guide_ScrollRightMid01:Hide()
	SpringFestival_Guide_ScrollRightMid02:Hide()
end
--=========
-- ´¦Àí×óÓÒ°´Å¥
--=========
function SpringFestival_Guide_TweenButtonShow()
	-- »¹Ô­UI
	SpringFestival_Guide_TweenBtnUIReset()
	-- ²»Í¬·ÖÒ³£¬ÔÚ²»Í¬Ê±¼äÄÚ£¬½øÐÐ²»Í¬µÄÏÔÊ¾
	local leftbtn,rightbtn,leftarrows,rightarrows,bottomtitle
	local curDay = tonumber(DataPool:GetServerDayTime())
	if g_CurPage == 1 then
		if (curDay >= g_StartDay and curDay <= g_MidDay1) or g_2019Q4_isSecStart < 1 then
			rightbtn = SpringFestival_Guide_Next
		elseif curDay > g_MidDay1 then
			rightbtn = SpringFestival_Guide_Buttontab02R
		end
		rightarrows = SpringFestival_Guide_ButtonRight
		bottomtitle = SpringFestival_Guide_Client1_Title
	elseif g_CurPage == 2 then
		if curDay > g_MidDay1 and curDay <= g_MidDay2 then
			leftbtn = SpringFestival_Guide_Buttontab01
			rightbtn = SpringFestival_Guide_Next
		elseif curDay >= g_MidDay3 then
			leftbtn = SpringFestival_Guide_Buttontab01
			rightbtn = SpringFestival_Guide_Buttontab03
		end
		leftarrows = SpringFestival_Guide_ButtonLeft
		rightarrows = SpringFestival_Guide_ButtonRight
		bottomtitle = SpringFestival_Guide_Client2_Title		
	elseif g_CurPage == 3 then
		if curDay >= g_MidDay3 and curDay <= g_EndDay then
			leftbtn = SpringFestival_Guide_Buttontab02L
		end
		leftarrows = SpringFestival_Guide_ButtonLeft
		bottomtitle = SpringFestival_Guide_Client3_Title
	end

	if leftbtn ~= nil then
		leftbtn:Show()
	end

	if rightbtn ~= nil then
		if rightbtn == SpringFestival_Guide_Next then
			local curDay = tonumber(DataPool:GetServerDayTime())
			-- ÊÇ·ñ»¹ÔÚµÚÒ»½×¶Î
			if curDay <= g_MidDay1 or g_2019Q4_isSecStart < 1 then	-- ÊÇ·ñ¿ÉÒÔÈ¥µÚ¶þ½×¶Î
				rightbtn : SetToolTip("#{RACL_181206_675}")
			else
				rightbtn : SetToolTip("#{RACL_181206_676}")
			end
			--SpringFestival_Guide_Client_ALLBKNone1:Show()
			--SpringFestival_Guide_Client_ALLBKNone2:Show()
		end
		rightbtn:Show()
	end
	
	if leftarrows ~= nil then
		leftarrows:Show()
	end

	if rightarrows ~= nil then
		rightarrows:Show()
	end
	
	if bottomtitle ~= nil then
		bottomtitle:Show()
	end
	SpringFestival_Guide_TweenPlay(g_Tween_Page)
end


--=========
-- ¹ö¶¯¶¯»­½áÊø
--=========
function SpringFestival_Guide_TweenEnd()
	g_Tween_Playing = 0
	-- ÏÔÊ¾°´Å¥
	SpringFestival_Guide_BtnShowByTime(g_CurPage)
	-- ¹ö¶¯ÌõUIÏÔÊ¾
	SpringFestival_Guide_ScrollUIReset()
	SpringFestival_Guide_ScrollUIShow(g_CurPage,g_CurPage)
	-- ±³¾°Ïà¹ØÄÚÈÝÏÔÊ¾
	SpringFestival_Guide_BKShow()
end

--=========
-- ¹ö¶¯¶¯»­¿ªÊ¼
--=========
function SpringFestival_Guide_TweenPlay(nSrcPage)
	-- »¹Ô­
	g_Tween_Playing = 0
	SpringFestival_Guide_BtnHideByTime()
	if nSrcPage > 0 and nSrcPage <= g_PageCount and nSrcPage ~= g_CurPage and math.abs(nSrcPage - g_CurPage) <= 1 then
		local dest,destdir,tweenposx
		local destpage,scrollpage = nSrcPage,g_CurPage
		if nSrcPage == 1 then
			-- ÏòÓÒÒÆ
			if g_CurPage - nSrcPage == 1 then
				destdir = from_to_info1
				tweenposx = 0
				destpage = g_CurPage
			end
		elseif nSrcPage == 2 then
			-- ÏòÓÒÒÆ
			if g_CurPage - nSrcPage > 0 then
				destdir = from_to_info3
				tweenposx = -g_Tween_PosX
				destpage = g_CurPage
				scrollpage = nSrcPage
			-- Ïò×óÒÆ
			elseif g_CurPage - nSrcPage < 0 then
				destdir = from_to_info2
				tweenposx = -g_Tween_PosX
			end
		elseif nSrcPage == 3 then
			-- Ïò×óÒÆ
			if nSrcPage - g_CurPage == 1 then
				destdir = from_to_info4
				tweenposx = -1*(g_Tween_PosX + g_Tween_PosX_Sec)
			end
		end
		dest = SpringFestival_Guide_BKClient
		if dest ~= nil and destdir ~= nil and tweenposx ~= nil then
			dest:Show()
			dest:SetProperty("UnifiedXPosition", string.format("{0.000000,%s.000000}", tweenposx))
			dest:Tween_SetInfo("Position", destdir)
			dest:Tween_Play("Position", true, true)

			g_Tween_Playing = 1
			SpringFestival_Guide_ScrollUIShow(destpage,scrollpage)
		end
	else
		-- Ö±½ÓÏÔÊ¾
		local destbk,posx = SpringFestival_Guide_BKClient,0
		if g_CurPage == 1 then
			posx = 0
		elseif g_CurPage == 2 then
			posx = -g_Tween_PosX
		elseif g_CurPage == 3 then
			posx = -1*(g_Tween_PosX + g_Tween_PosX_Sec)
		end

		if destbk ~= nil then
			destbk:Show()
			destbk:SetProperty("UnifiedXPosition", string.format("{0.000000,%s.000000}", posx))
		end
		SpringFestival_Guide_BtnShowByTime(g_CurPage)
		SpringFestival_Guide_ScrollUIShow(g_CurPage,g_CurPage)
		SpringFestival_Guide_BKShow()
	end
end

--=========
-- ÇÐ»»×ªÖá¶¯»­
--=========
function SpringFestival_Guide_ScrollUIShow(nPage, nScrollPage)

	local left1,left2,right1,right2
	if nPage == 1 then
		right1 = SpringFestival_Guide_ScrollRightMid01
		right2 = SpringFestival_Guide_ScrollRightMid02
	elseif nPage == 2 then
		left1 = SpringFestival_Guide_ScrollLeftMid01
		left2 = SpringFestival_Guide_ScrollLeftMid02
		right1 = SpringFestival_Guide_ScrollRightMid01
		right2 = SpringFestival_Guide_ScrollRightMid02
	elseif nPage == 3 then
		left1 = SpringFestival_Guide_ScrollLeftMid01
		left2 = SpringFestival_Guide_ScrollLeftMid02
	end
	if left1 ~= nil then
		left1:Show()
	end
	if left2 ~= nil then
		left2:Show()
	end
	if right1 ~= nil then
		right1:Show()
	end
	if right2 ~= nil then
		right2:Show()
	end

	SpringFestival_Guide_ScrollUIShowEx(nScrollPage)
end

function SpringFestival_Guide_ScrollUIShowEx(nPage)
	local scroll
	if nPage == 1 then
		scroll = SpringFestival_Guide_ScrollUp
	elseif nPage == 2 then
		scroll = SpringFestival_Guide_ScrollMid
	elseif nPage == 3 then
		scroll = SpringFestival_Guide_ScrollDown
	end
	if scroll ~= nil then
		scroll:Show()
	end
end

--=========
-- ÆäËû±³¾°Í¼ÏÔÊ¾
--=========
function SpringFestival_Guide_BKShow()
	local isCloudShow = 0
	local curDay = tonumber(DataPool:GetServerDayTime())
	if g_CurPage == 1 then
		if (curDay >= g_StartDay and curDay <= g_MidDay1) or g_2019Q4_isSecStart < 1 then
			isCloudShow = 1
		end
	elseif g_CurPage == 2 then
		if curDay > g_MidDay1 and curDay <= g_MidDay2 then
			isCloudShow = 1
		end
	end
	if isCloudShow > 0 then
		SpringFestival_Guide_Client_ALLBKNone1:Show()
		SpringFestival_Guide_Client_ALLBKNone2:Show()
	end
end

--=========
-- ÔÝÎ´¿ª·Åµã»÷
--=========
function SpringFestival_Guide_NextPage()
	local nPage = g_CurPage + 1
	
	if nPage == 2 then--Ò³Ç©2
		local curDay = tonumber(DataPool:GetServerDayTime())
		if curDay <= g_MidDay1 or g_2019Q4_isSecStart < 1 then	-- ÊÇ·ñ¿ÉÒÔÈ¥µÚ¶þ½×¶Î
			PushDebugMessage("#{RACL_181206_677}")
		end
	elseif nPage == 3 then--Ò³Ç©2
		local curDay = tonumber(DataPool:GetServerDayTime())	
		if curDay < g_MidDay3 then	-- ÊÇ·ñ¿ÉÒÔÈ¥µÚÈý½×¶Î
			PushDebugMessage("#{RACL_181206_678}")
		end
	end
end

--=========
-- ¼ýÍ·µã»÷
--=========
function SpringFestival_Guide_ArrowClick(arrow)
	local nPage = 0
	if arrow > 0 then
		nPage = g_CurPage + 1
	else
		nPage = g_CurPage - 1
	end
	
	if nPage == 2 then--Ò³Ç©2
		local curDay = tonumber(DataPool:GetServerDayTime())
		if curDay <= g_MidDay1 or g_2019Q4_isSecStart < 1 then	-- ÊÇ·ñ¿ÉÒÔÈ¥µÚ¶þ½×¶Î
			PushDebugMessage("#{RACL_181206_677}")
			return
		end
	elseif nPage == 3 then--Ò³Ç©2
		local curDay = tonumber(DataPool:GetServerDayTime())	
		if curDay < g_MidDay3 then	-- ÊÇ·ñ¿ÉÒÔÈ¥µÚÈý½×¶Î
			PushDebugMessage("#{RACL_181206_678}")
			return
		end
	end
	
	SpringFestival_Guide_Switch(nPage)
end

--=========
-- ¹Ø±Õ
--=========
function SpringFestival_Guide_Close()

	SpringFestival_Guide_OnHiden()
	this:Hide()
	
end

--=========
-- Òþ²Ø
--=========
function SpringFestival_Guide_OnHiden()

	g_CurPage = -1
	g_CurStep = -1
	
	this:CareObject(g_ObjCared, 0, "SpringFestival_Guide");
	g_ObjCared = -1;
	
	g_Tween_Page = 0
	g_Tween_Playing = 0
end

------------------------------------------------------------´º½ÚµÚÒ»½×¶Î
--=========
-- Ô¤ÈÈ
--=========
function SpringFestival_Guide_Client1_YuReClicked()
	
	local isrighttime = SpringFestival_Guide_IsRightTime(1)
	if isrighttime <= 0 then
		PushDebugMessage("#{RACL_181206_443}")
		return
	end

end

--=========
-- Ç§Àï½­É½
--=========
function SpringFestival_Guide_Client1_QianLiClicked()
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenUI")
		Set_XSCRIPT_ScriptID(888331)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--=========
-- Àï³Ì±©»÷
--=========
function SpringFestival_Guide_Client1_LiChengClicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenUI")
		Set_XSCRIPT_ScriptID(888333)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--=========
-- ´ºÐÐ´óËÎ
--=========
function SpringFestival_Guide_Client1_DaSongClicked()
	-- ¼ì²éÍæ¼ÒµÈ¼¶
	local curLevel = Player:GetData("LEVEL")
	if (curLevel < 30) then
		PushDebugMessage("#{CXDS_201224_03}")
		return
	end

	-- ¼ì²é»î¶¯Ê±¼ä
	local isrighttime = SpringFestival_Guide_IsRightTime(5)
	if isrighttime <= 0 then
		PushDebugMessage("#{CXDS_201224_04}")
		return
	end

	PushEvent("CXDS_UI_OPEN")
	SpringFestival_Guide_Close()
end

--=========
-- ½ÚÈÕÀñ°ü
--=========
function SpringFestival_Guide_Client1_GiftgClicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenUI")
		Set_XSCRIPT_ScriptID(888328)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	
end

--=========
-- ²Êµ°
--=========
function SpringFestival_Guide_Client1_CaidanClicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenSpringCaiDan")
		Set_XSCRIPT_ScriptID(893000)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	
end

--=========
-- ºÈ¾Æ
--=========
function SpringFestival_Guide_Client1_HejiuClicked()
	local isrighttime = SpringFestival_Guide_IsRightTime(0)
	if isrighttime > 0 then
	else
		PushDebugMessage("#{RACL_181206_443}")
		return
	end

	--if DataPool:Lua_IsMissionHaveDone(g_MissionId6) ~= 1 then
	--	PushDebugMessage("#{RACL_181206_637}")
	--	return
	--end
		
	--Ñ°Â·
	AutoRuntoTargetExWithName(242, 269, 0, "Cänh Niên")
end

--=========
-- ÉÌµê
--=========
function SpringFestival_Guide_Client1_ShopClicked()
	--
	local nLevel = Player:GetLevel();
	if nLevel < g_LimitLevel then
		--PushDebugMessage("#{ZHHD1_181128_17}")
		PushDebugMessage("#{RACL_181206_444}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenCaiQuanShop")
		Set_XSCRIPT_ScriptID(893010)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()	
	
end

--=========
-- ×ªÅÌ
--=========
function SpringFestival_Guide_Client1_ZhuanpanClicked()
	local isrighttime = SpringFestival_Guide_IsRightTime(7)
	if isrighttime > 0 then
	else
		PushDebugMessage("#{RACL_181206_443}")
		return
	end
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end

	--Ñ°Â·
	AutoRunToTargetEx(215, 275, 0)	
	PushDebugMessage("#{RACL_181206_680}")
	SpringFestival_Guide_Close()
end

--=========
-- »­Ã·
--=========
function SpringFestival_Guide_Client1_HuameiClicked()	
	local isrighttime = SpringFestival_Guide_IsRightTime(2)
	if isrighttime > 0 then
	else
		PushDebugMessage("#{RACL_181206_443}")
		return
	end
	
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
	
	--if DataPool:Lua_IsMissionHaveDone(g_MissionId6) ~= 1 then
	--	PushDebugMessage("#{RACL_181206_637}")
	--	return
	--end
	
	--Ñ°Â·
	AutoRuntoTargetExWithName(265, 255, 0, "Vô Nhai TØ")	
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateTheRedPoint" )
		Set_XSCRIPT_ScriptID( 892985 )
		Set_XSCRIPT_Parameter(0, 892655)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
	
	SpringFestival_Guide_Close()
	
end

--=========
-- ÈÕÀú
--=========
function SpringFestival_Guide_Client1_RiliClicked()

	local isrighttime = SpringFestival_Guide_IsRightTime(6)
	if isrighttime > 0 then
	else
		PushDebugMessage("#{RACL_181206_443}")
		return
	end
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end

	--if DataPool:Lua_IsMissionHaveDone(g_MissionId6) ~= 1 then
	--	PushDebugMessage("#{LYYJ_181206_61}")
	--	return
	--end

	if(IsWindowShow("SpringFirst_Calender")) then
		CloseWindow("SpringFirst_Calender", true)
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID( 890801 )
		Set_XSCRIPT_Function_Name( "OnOpenLaYueSiRiLiUI" )
		Set_XSCRIPT_ParamCount( 0 )
	Send_XSCRIPT()
	
end

--=========
-- ºì°ü
--=========
function SpringFestival_Guide_Client1_RedPacketClicked()

	local nLevel = Player:GetLevel();
	if nLevel < 50 then
		PushDebugMessage("#{CJHB_181207_02}")
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateTheRedPoint" )
		Set_XSCRIPT_ScriptID( 892985 )
		Set_XSCRIPT_Parameter(0, 893025)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenHongBaoUI")
		Set_XSCRIPT_ScriptID(893025)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()	
	
end

--=========
-- ´ðÒÉ
--=========
function SpringFestival_Guide_Client1_HelpClicked()

	PushEvent("SPRINGGUIDEMISSION_JIXIANGFUHELP",1)
	
end

------------------------------------------------------------´º½ÚµÚ¶þ½×¶Î
--=========
-- É½×¯
--=========
function SpringFestival_Guide_Client2_ShanZhuangClicked()

	local isrighttime = SpringFestival_Guide_IsRightTime(13)
	if isrighttime <= 0 then
		if isrighttime < 0 then
			PushDebugMessage("#{RACL_181206_443}")
		else
			PushDebugMessage("#{RACL_181206_688}")
		end
		return
	end
	
	local nLevel = Player:GetLevel();
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end

    PushDebugMessage("#{CJWX_191207_14}")
    Clear_XSCRIPT()
    Set_XSCRIPT_Function_Name("open")
    Set_XSCRIPT_ScriptID(893351)
    Set_XSCRIPT_Parameter(0, 1)
    Set_XSCRIPT_ParamCount(1)
    Send_XSCRIPT()			
    --SpringFestival_Guide_Close()
end

--=========
-- ´òÄêÊÞ
--=========
function SpringFestival_Guide_Client2_DaNianshouClicked()
	local isrighttime = SpringFestival_Guide_IsRightTime(11)
	if isrighttime <= 0 then
		PushDebugMessage("#{RACL_181206_443}")
		return
	end
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
	
	--Ñ°Â·
	AutoRuntoTargetExWithName(269, 255, 0, "Ân Bách Châu")
	PushDebugMessage("#{RACL_181206_653}")			
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateTheRedPoint" )
		Set_XSCRIPT_ScriptID( 892985 )
		Set_XSCRIPT_Parameter(0, 892662)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
		
	SpringFestival_Guide_Close()
	
end

--=========
-- ÍÅÔ²Ñç
--=========
function SpringFestival_Guide_Client2_FeastClicked()
	
	local isrighttime = SpringFestival_Guide_IsRightTime(12)
	if isrighttime <= 0 then
		PushDebugMessage("#{RACL_181206_443}")
		return
	end
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
	
	--Ñ°Â·
	--AutoRunToTargetEx(256, 285, 0)	
	--PushDebugMessage("#{RACL_181206_654}")	
	-- ´ò¿ªÒýµ¼½çÃæ
	PushEvent( "UI_COMMAND", 89266002 )
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateTheRedPoint" )
		Set_XSCRIPT_ScriptID( 892985 )
		Set_XSCRIPT_Parameter(0, 892660)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
		
	SpringFestival_Guide_Close()
	
end

--=========
-- Ð´´ºÁª
--=========
function SpringFestival_Guide_Client2_ChunLianClicked()

	--
	
end

--=========
-- ´óÉ¨³ý
--=========
function SpringFestival_Guide_Client2_CleanClicked()

	--
	
end

--=========
-- ¹Ò¸£×Ö
--=========
function SpringFestival_Guide_Client2_FontClicked()

	--
	
end

--=========
-- ´ðÒÉ
--=========
function SpringFestival_Guide_Client2_HelpClicked()

	PushEvent("SPRINGGUIDEMISSION_JIXIANGFUHELP",2)
	
end

------------------------------------------------------------´º½ÚµÚÈý½×¶Î
--=========
-- Ãí»áÉÌµê
--=========
function SpringFestival_Guide_Client3_MiaohuiShopClicked()

	local isrighttime = SpringFestival_Guide_IsRightTime(17)
	if isrighttime <= 0 then
		PushDebugMessage("#{RACL_181206_443}")
		return
	end

	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end

	if(IsWindowShow("YuanXiao_Shop")) then
		CloseWindow("YuanXiao_Shop", true)
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnOpenFairShop" )
		Set_XSCRIPT_ScriptID( 890713 )
		Set_XSCRIPT_Parameter(0, -1)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
	
	
end

--=========
-- Ê®Á¬³é
--=========
function SpringFestival_Guide_Client3_PickClicked()
	local isrighttime = SpringFestival_Guide_IsRightTime(0)
	if isrighttime > 0 then
	else
		PushDebugMessage("#{RACL_181206_443}")
		return
	end

	local nLevel = Player:GetLevel();
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
	--
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateTheRedPoint" )
		Set_XSCRIPT_ScriptID( 892985 )
		Set_XSCRIPT_Parameter(0, 893020)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

	AutoRuntoTargetExWithName(291, 357, 0, "Phó Hoán Tân")
	PushDebugMessage("#{RACL_181206_655}")
	SpringFestival_Guide_Close()
end

--=========
-- ²Â½ðÖí
--=========
function SpringFestival_Guide_Client3_PigClicked()

	local isrighttime = SpringFestival_Guide_IsRightTime(15)
	if isrighttime <= 0 then
		PushDebugMessage("#{RACL_181206_443}")
		return
	end

	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnGotoDispatchNPC" );
		Set_XSCRIPT_ScriptID( 892980 );	
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()

	SpringFestival_Guide_Close()
end

--=========
-- Éä¼ý
--=========
function SpringFestival_Guide_Client3_ShootClicked()

	local isrighttime = SpringFestival_Guide_IsRightTime(16)
	if isrighttime <= 0 then
		PushDebugMessage("#{RACL_181206_443}")
		return
	end

	local nLevel = Player:GetLevel();
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GoToNPC" );
		Set_XSCRIPT_ScriptID( 893021 );	
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateTheRedPoint" )
		Set_XSCRIPT_ScriptID( 892985 )
		Set_XSCRIPT_Parameter(0, 893021)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
	
	PushDebugMessage("#{RACL_181206_657}")
	SpringFestival_Guide_Close()

end

--=========
-- ²ÂµÆÃÕ
--=========
function SpringFestival_Guide_Client3_RiddleClicked()

	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
	
	local isrighttime = SpringFestival_Guide_IsRightTime(14)
	if isrighttime > 0 then
		AutoRuntoTargetExWithName(274, 341, 0, "Thái Ni")
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "UpdateRedPoint" );
			Set_XSCRIPT_ScriptID( 892384 );	
			Set_XSCRIPT_Parameter(0, 1)
			Set_XSCRIPT_ParamCount( 1 );
		Send_XSCRIPT()			
		PushDebugMessage("#{RACL_181206_658}")
		SpringFestival_Guide_Close()
	else
		PushDebugMessage("#{RACL_181206_443}")
	end
	
end

--=========
-- ´ðÒÉ
--=========
function SpringFestival_Guide_Client3_HelpClicked()

	PushEvent("SPRINGGUIDEMISSION_JIXIANGFUHELP",3)
	
end

--=========
-- Ô¤ÊÛ
--=========
function SpringFestival_Guide_Client1_YushouClicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenFashionUI" )
		Set_XSCRIPT_ScriptID( 893324 )
		Set_XSCRIPT_Parameter(0, 1)
		Set_XSCRIPT_ParamCount( 1 )
	Send_XSCRIPT()	
		
end

--=========
-- Àí²Æ
--=========
function SpringFestival_Guide_Client1_LicaiClicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenFoundUI" )
		Set_XSCRIPT_ScriptID( 893324 )
		Set_XSCRIPT_Parameter(0, 1)
		Set_XSCRIPT_ParamCount( 1 )
	Send_XSCRIPT()	
		
end

--=========
-- H5 Äê»õ¼±ËÙÔË
--=========
function SpringFestival_Guide_Client1_WXH5Clicked()
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{SZYS_191202_02}") --ÄúµÄµÈ¼¶²»×ã30¼¶£¬ÎÞ·¨²ÎÓë´Ë»î¶¯¡£
		return
	end
	-- ÕâÀïÓÐµÚÒ»½×¶ÎÈýÆÚ¸üÐÂ¿ª¹ØÅÐ¶Ï
	local isrighttime = SpringFestival_Guide_IsRightTime(9)
	if isrighttime > 0 and g_2019Q4_isFst_ThdStart > 0 then
        Clear_XSCRIPT()
        Set_XSCRIPT_Function_Name("open")
        Set_XSCRIPT_ScriptID(893335)
        Set_XSCRIPT_Parameter(0, 1)
        Set_XSCRIPT_ParamCount(1)
        Send_XSCRIPT()			
        SpringFestival_Guide_Close()
	else
		if isrighttime < 0 then
			PushDebugMessage("#{RACL_181206_443}") --µ±Ç°²»ÔÚ»î¶¯Ê±¼äÄÚ£¬ÎÞ·¨²ÎÓë»î¶¯¡£
		else
			PushDebugMessage("#{SZYS_191202_04}") --»î¶¯½«ÓÚ1ÔÂ28ÈÕ¿ªÆô£¬¾´ÇëÆÚ´ý¡£
		end
    end
end

--=========
-- ÑÌ»ð»á »ðÊ÷Òø»¨
-- Notice : »ù´¡ÅÐ¶ÏÌõ¼þ¾õµÃÎÞÓÃ£¬Ö±½ÓÉ¾µô¾Í¿ÉÒÔ£¬±ê×¢£¬¸Ã½çÃæÒª½øÐÐÖØ×ö£¬»á¸ü»»³ÉÐÂUI£¬»»ÐÂÖ®ºó»á½«Ô­Âß¼­ÒÆµ½ÐÂUIÖÐ
--=========
function SpringFestival_Guide_Client3_FireworkClicked()
	-- Notice: ÅÐ¶Ï¹¦ÄÜÎÞÓÃ£¬Ö±½Ó¸Éµô¾ÍºÃ
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
	local isrighttime = SpringFestival_Guide_IsRightTime(0)
	if isrighttime > 0 then
		PushDebugMessage("#{RACL_181206_682}")
	elseif isrighttime < 0 then
		PushDebugMessage("#{RACL_181206_443}")
	else
		PushDebugMessage("#{RACL_181206_681}")
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("UpdateRedPoint")
		Set_XSCRIPT_ScriptID(893378)
		Set_XSCRIPT_Parameter(0, 1)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

--=========
-- ÁùÃÀÍ¼ ÖÚÀïÑ°Ëý
-- Notice : »ù´¡ÅÐ¶ÏÌõ¼þ¾õµÃÎÞÓÃ£¬Ö±½ÓÉ¾µô¾Í¿ÉÒÔ£¬±ê×¢£¬¸Ã½çÃæÒª½øÐÐÖØ×ö£¬»á¸ü»»³ÉÐÂUI£¬»»ÐÂÖ®ºó»á½«Ô­Âß¼­ÒÆµ½ÐÂUIÖÐ
--=========
function SpringFestival_Guide_Client3_BeautyClicked()
	-- Notice: ÅÐ¶Ï¹¦ÄÜÎÞÓÃ£¬Ö±½Ó¸Éµô¾ÍºÃ
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
	local isrighttime = SpringFestival_Guide_IsRightTime(0)
	if isrighttime > 0 then
        Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("open")
			Set_XSCRIPT_ScriptID(893356)
			Set_XSCRIPT_Parameter(0, 1)
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
        SpringFestival_Guide_Close()
	else
		if isrighttime < 0 then
			PushDebugMessage("#{RACL_181206_443}")
		else
			PushDebugMessage("#{RACL_181206_690}")
		end
    end
end

--=========
-- Ô¤ÈÈ ¶«·çÒ¹·Å
-- Notice : »ù´¡ÅÐ¶ÏÌõ¼þ¾õµÃÎÞÓÃ£¬Ö±½ÓÉ¾µô¾Í¿ÉÒÔ£¬±ê×¢£¬¸Ã½çÃæÒª½øÐÐÖØ×ö£¬»á¸ü»»³ÉÐÂUI£¬»»ÐÂÖ®ºó»á½«Ô­Âß¼­ÒÆµ½ÐÂUIÖÐ
--=========
function SpringFestival_Guide_Client3_SignClicked()
	-- Notice: ÅÐ¶Ï¹¦ÄÜÎÞÓÃ£¬Ö±½Ó¸Éµô¾ÍºÃ
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
    local isrighttime = SpringFestival_Guide_IsRightTime(20)
    if isrighttime > 0 then
        Clear_XSCRIPT()
        Set_XSCRIPT_Function_Name("open")
        Set_XSCRIPT_ScriptID(893336)
        Set_XSCRIPT_Parameter(0, 1)
        Set_XSCRIPT_ParamCount(1)
        Send_XSCRIPT()
		
		PushDebugMessage("#{SYYR_191204_03}")
    else
        PushDebugMessage("#{RACL_181206_443}")
    end
end

--=========
-- ¹íÊÐÅÄÂô Òø´¸½ð°¸
--=========
function SpringFestival_Guide_Client3_AuctionClicked()

	local isrighttime = SpringFestival_Guide_IsRightTime(18)
	--local curDay = tonumber(DataPool:GetServerDayTime())
	--if curDay < 20200201 or curDay > 20200210 then
	if isrighttime <= 0 then
		PushDebugMessage("#{CJPM_191126_22}")
		return
	end
	
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{CJPM_191126_23}")
		return
	end

   Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ShowClientUI")
		Set_XSCRIPT_ScriptID(440003)
		Set_XSCRIPT_Parameter(0, 1)
		Set_XSCRIPT_Parameter(1, 1)
		Set_XSCRIPT_Parameter(2, 0)
		Set_XSCRIPT_Parameter(3, 0)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
        SpringFestival_Guide_Close()
end


--=========
-- ¹íÊÐÅÄÂô È«·þ·Öºì :°ü×°Ãû×Ö ÖìÃÅ´«Ô£
--=========
function SpringFestival_Guide_Client3_DividendClicked()
	local nLevel = Player:GetLevel()
	if nLevel < 50 then
		PushDebugMessage("#{PMFH_191207_02}")
		return
	end

	local isrighttime = SpringFestival_Guide_IsRightTime(19)
	if (IsInTServer()  == 1) or (KVKInterface:IsInKVKServer() == 1) then
		PushDebugMessage("#{PMFH_191207_20}")
		return
	end
	if isrighttime > 0 then
		--Clear_XSCRIPT()
        --Set_XSCRIPT_Function_Name("OnOpenGSPM")
        --Set_XSCRIPT_ScriptID(893367) 
        --Set_XSCRIPT_ParamCount(0)
        --Send_XSCRIPT()			
        SpringFestival_Guide_Close()
	else
		if isrighttime < 0 then
			PushDebugMessage("#{PMFH_191207_01}")
		else
			PushDebugMessage("#{RACL_181206_691}")
		end
	end
end

--=========
-- ÌØÐ´£¬¸øÀí²ÆµÚÈý½×¶ÎÌáÐÑ°´Å¥Ê¹ÓÃ
--=========

function SpringFestival_Guide_LicaiPao_Clicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ClickLiCaiPao")
		Set_XSCRIPT_ScriptID(893325) 
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()	
	
end

--========= ÌØÐ´£¬¸øÀí²ÆµÚÈý½×¶ÎÌáÐÑ°´Å¥Ê¹ÓÃ END =========

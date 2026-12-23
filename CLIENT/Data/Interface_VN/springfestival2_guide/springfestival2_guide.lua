-- 2020´º½ÚÖ÷½çÃæ
-- Ò³Ç©Ð§¹ûÊ¹ÓÃSpringFestival2_Guide
-- »¬¶¯Ð§¹ûÊ¹ÓÃSpringFestival_Guide

local g_Frame_UnifiedPosition

--ÈÎÎñ½çÃæ½×¶Î
--1£ºÒýµ¼ÈÎÎñÖ´ÐÐ½çÃæ or 2£º´º½ÚµÚÒ»½×¶Î½çÃæ
--2£º´º½ÚµÚ¶þ½×¶Î½çÃæ
--3£º´º½ÚµÚÈý½×¶Î½çÃæ
local g_CurPage = -1
local g_CurStep = -1
local g_PageCount = 3

--»î¶¯Ê±¼ä
local g_StartDay = 20210125	--µÚÒ»½×¶Î£º20210125-20210207
local g_MidDay1 = 20210207	--µÚ¶þ½×¶Î£º20210208-20210218
local g_MidDay2 = 20210218	--µÚ¶þ½×¶Î£º20210208-20210218
local g_MidDay3 = 20210219	--µÚÈý½×¶Î£º20210219-20210314
local g_EndDay = 20210314

--»î¶¯°´Å¥Ð¡ºìµã
local g_RedPointInfo = {}

--»î¶¯Ò³Ç©
local g_PageButton = {}
local g_PageImages = 
{
	[1] = { pushimage="set:Springfestival04 image:SpringPage1_Pushed", normalimage="set:Springfestival04 image:SpringPage1_Normal", hovelimage="set:Springfestival04 image:SpringPage1_Hover"},
	[2] = { pushimage="set:Springfestival04 image:SpringPage2_Pushed", normalimage="set:Springfestival04 image:SpringPage2_Normal", hovelimage="set:Springfestival04 image:SpringPage2_Hover"},
	[3] = { pushimage="set:Springfestival04 image:SpringPage3_Pushed", normalimage="set:Springfestival04 image:SpringPage3_Normal", hovelimage="set:Springfestival04 image:SpringPage3_Hover"},
}

--npc¹Ø±Õ
local g_ObjCared = -1;
local MAX_OBJ_DISTANCE = 3.0;

-- »î¶¯µÈ¼¶ÏÞÖÆ
local g_LimitLevel = 30

--ÏÔÒþÁÐ±í
local g_ButtonShowList = {}
local g_isFstStart = 1		-- ÊÇ·ñ¿ªÊ¼µÚÒ»½×¶ÎµÚÒ»´Î¸üÐÂ 2021.01.25
local g_isFst_SecStart = 1		-- ÊÇ·ñ¿ªÊ¼µÚÒ»½×¶ÎµÚ¶þ´Î¸üÐÂ 2021.01.28
local g_isSecStart = 1		-- ÊÇ·ñÆô¶¯µÚ¶þ½×¶Î 2021.02.08
local g_isThdStart = 1		-- ÊÇ·ñÆô¶¯µÚÈý½×¶Î£¬Ä¿Ç°Ä¬ÈÏ²»ÓÃ¹Ü 2021.02.18
local g_isThd_SecStart = 1		-- ÊÇ·ñÆô¶¯µÚÈý½×¶ÎµÄµÚ¶þ´Î¸üÐÂ£¬Ä¿Ç°Ä¬ÈÏ²»ÓÃ¹Ü 2021.02.25

--=========
-- PreLoad
--=========
function SpringFestival2_Guide_PreLoad()
	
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
function SpringFestival2_Guide_OnLoad()

	g_Frame_UnifiedPosition = SpringFestival2_Guide_Frame:GetProperty("UnifiedPosition") 
	g_PageButton = 
	{
		{ btn = SpringFestival2_Guide_Buttontab01, tips = SpringFestival2_Guide_Buttontab01_Tips, },
		{ btn = SpringFestival2_Guide_Buttontab02, tips = SpringFestival2_Guide_Buttontab02L_Tips, },
		{ btn = SpringFestival2_Guide_Buttontab03, tips = SpringFestival2_Guide_Buttontab03_Tips, },
	}
	
	g_RedPointInfo = 
	{
	--´º½ÚµÚÒ»½×¶Î½çÃæ
		{ page = 1, btn = SpringFestival2_Guide_YuReBtn, tips = SpringFestival2_Guide_YuReBtn_Tips, nScriptID = 888334, nUICommandID = 88833402, bShow = 0, }, --ÐÂÔö£º´º½ÚÔ¤ÈÈ»î¶¯Éè¼Æ--2020ÐÂÔö-½õËÎÃÙÇåÒô
		{ page = 1, btn = SpringFestival2_Guide_HuameiBtn, tips = SpringFestival2_Guide_HuameiBtn_Tips, nScriptID = 892655, nUICommandID = 89265501, bShow = 0, }, --»­Ã·--2020ÖØ¿ª-Ë·Ñ©Ñ°Ã·
		{ page = 1, btn = SpringFestival2_Guide_QianLiBtn, tips = SpringFestival2_Guide_QianLiBtn_Tips, nScriptID = 888331, nUICommandID = 88833102, bShow = 0, }, --ÐÂÔö£ºÇ§Àï½­É½Í¼¼ø--2020ÐÂÔö-É½ºÓÑÅÔÏ¼ø
		{ page = 1, btn = SpringFestival2_Guide_LiChengBtn, tips = SpringFestival2_Guide_LiChengBtn_Tips, nScriptID = 888333, nUICommandID = 88833301, bShow = 0, }, --ÐÂÔö£ºÀï³Ì±©»÷--2020ÐÂÔö-·±»¨ÓÐÔù
		{ page = 1, btn = SpringFestival2_Guide_DaSongBtn, tips = SpringFestival2_Guide_DaSongBtn_Tips, nScriptID = 888326, nUICommandID = 20122901, bShow = 0, }, --ÐÂÔö£º´ºÐÐ´óËÎ--2020ÐÂÔö-´ºÅ¯Ì¤¸èÐÐ
		{ page = 1, btn = SpringFestival2_Guide_RiliBtn, tips = SpringFestival2_Guide_RiliBtn_Tips, nScriptID = 890801, nUICommandID = 89080102, bShow = 0, }, --ÈÕÀú--2020ÖØ¿ª-Ç§Çï´ÇËê
		{ page = 1, btn = SpringFestival2_Guide_ZhuanpanBtn, tips = SpringFestival2_Guide_ZhuanpanBtn_Tips, nScriptID = 890803, nUICommandID = 89080302, bShow = 0, }, --×ªÅÌ--2020ÖØ¿ª-Öñ±¬Æ½°²
		{ page = 1, btn = SpringFestival2_Guide_LicaiBtn, tips = SpringFestival2_Guide_LicaiBtn_Tips, nScriptID = 893324, nUICommandID = 89332400, bShow = 0, }, --Àí²Æ--2020ÖØ¿ª-ÐÂËê•N½ð
		{ page = 1, btn = SpringFestival2_Guide_WXH5Btn, tips = SpringFestival2_Guide_WXH5Btn_Tips, nScriptID = 893335, nUICommandID = 89333502, bShow = 0, }, --ÐÂÔö£º´º½ÚÎ¢ÐÅ»î¶¯ÓÎÏ·ÄÚ²¿·Ö--2020ÖØ¿ª-ÀÖÅ¯´º½­
		{ page = 1, btn = SpringFestival2_Guide_GiftBtn, tips = SpringFestival2_Guide_GiftBtn_Tips, nScriptID = 888328, nUICommandID = 88832802, bShow = 0, }, --½ÚÈÕÀñ°ü--2020ÐÂÔö-´ºÈÕÀñ°ü
		--´º½ÚµÚ¶þ½×¶Î½çÃæ
		{ page = 2, btn = SpringFestival2_Guide_QifenBtn, tips = SpringFestival2_Guide_QifenBtn_Tips, nScriptID = 806030, nUICommandID = 80603001, bShow = 0, }, --ãê¾©Æø·Õ--2020ÐÂÔö-ÁÕÀÅÒÕÎÅÂ¼
		{ page = 2, btn = SpringFestival2_Guide_DaNianshouBtn, tips = SpringFestival2_Guide_DaNianshouBtn_Tips, nScriptID = 892662, nUICommandID = 89266201, bShow = 0, }, --´òÄêÊÞ--2020ÖØ¿ª-Ï·ÄêÊÞ
		{ page = 2, btn = SpringFestival2_Guide_FeastBtn, tips = SpringFestival2_Guide_FeastBtn_Tips, nScriptID = 892660, nUICommandID = 89266202, bShow = 0, }, --ÍÅÔ²Ñç--2020ÖØ¿ª-ÍÅÔ²Ñç
		{ page = 2, btn = SpringFestival2_Guide_ShanZhuangBtn, tips = SpringFestival2_Guide_ShanZhuangBtn_Tips, nScriptID = 893351, nUICommandID = 89335102, bShow = 0, }, --´º½ÚÎ¢ÐÅ--2020ÖØ¿ª-ÃÎÌ½½­É½
	--´º½ÚµÚÈý½×¶Î½çÃæ		
		{ page = 3, btn = SpringFestival2_Guide_RiddleBtn, tips = SpringFestival2_Guide_RiddleBtn_Tips, nScriptID = 892384, nUICommandID = 89238400, bShow = 0, }, --²ÂµÆÃÕ--2020ÖØ¿ª-»¨µÆÒþÓï
		{ page = 3, btn = SpringFestival2_Guide_PigBtn, tips = SpringFestival2_Guide_PigBtn_Tips, nScriptID = 892980, nUICommandID = 89298008, bShow = 0, }, --²Â½ðÖí--2020ÖØ¿ª-ÈýÏÉ¹éÎ»
		{ page = 3, btn = SpringFestival2_Guide_ShootBtn, tips = SpringFestival2_Guide_ShootBtn_Tips, nScriptID = 893021, nUICommandID = 89302126, bShow = 0, }, --Éä¼ý--2020ÖØ¿ª-ÉñÉä¾º´º
		{ page = 3, btn = SpringFestival2_Guide_MiaohuiShopBtn, tips = SpringFestival2_Guide_MiaohuiShopBtn_Tips, nScriptID = 890712, nUICommandID = 89071204, bShow = 0, }, --Ãí»áÉÌµê--2020ÖØ¿ª-°ÙÏ·¼¯ÊÐ
		{ page = 3, btn = SpringFestival2_Guide_AuctionBtn, tips = SpringFestival2_Guide_AuctionBtn_Tips, nScriptID = -1, nUICommandID = -1, bShow = 0, }, --¹íÊÐÅÄÂô--2020ÖØ¿ª-Òø´¸½ð°¸
		{ page = 3, btn = SpringFestival2_Guide_DividendBtn, tips = SpringFestival2_Guide_DividendBtn_Tips, nScriptID = -1, nUICommandID = -1, bShow = 0, }, --ÅÄÂô·Öºì--2020ÖØ¿ª-ÖìÃÅ´«Ô£
		{ page = 3, btn = SpringFestival2_Guide_SignBtn, tips = SpringFestival2_Guide_SignBtn_Tips, nScriptID = 893336, nUICommandID = 89333602, bShow = 0, }, --Ô¤ÈÈ--2020ÖØ¿ª-¶«·çÒ¹·Å
		{ page = 3, btn = SpringFestival2_Guide_LiumeituBtn, tips = SpringFestival2_Guide_LiumeituBtn_Tips, nScriptID = 893356, nUICommandID = 89335602, bShow = 0, }, --ÉÏÔª½ÚÁùÃÀÍ¼--2020ÖØ¿ª-½õ²Å»áÓö
		{ page = 3, btn = SpringFestival2_Guide_HuanwuBtn, tips = SpringFestival2_Guide_HuanwuBtn_Tips, nScriptID = 888345, nUICommandID = 88834502, bShow = 0, }, --ÐÂÔö£ºÈý½×¶Î»ÃÎä·Å³ö--2020ÐÂÔö
	}
	
	g_ButtonShowList = {
		--´º½ÚµÚÒ»½×¶Î½çÃæ
		{ page = 1, btn = SpringFestival2_Guide_YuReBtn, image=SpringFestival2_Guide_YuReBtn_Image, starttime = 20210125, endtime = 20210131, showtime = 20210125, bshow = g_isFstStart, btntips_unbeg="#{SYCY_201225_177}", btntips_doing="#{SYCY_201225_176}", btntips_end="#{SYCY_201225_178}",btnName="YuReBtn", }, --ÐÂÔö£º´º½ÚÔ¤ÈÈ»î¶¯Éè¼Æ--2020ÐÂÔö-½õËÎÃÙÇåÒô
		{ page = 1, btn = SpringFestival2_Guide_HuameiBtn, image=SpringFestival2_Guide_HuameiBtn_Image,  starttime = 20210128, endtime = 20210214, showtime = 20210128, bshow = g_isFst_SecStart, btntips_unbeg="#{HMLZ_210107_01}", btntips_doing="#{HMLZ_210107_02}", btntips_end="#{HMLZ_210107_03}",btnName="HuameiBtn", }, --»­Ã·--2020ÖØ¿ª-Ë·Ñ©Ñ°Ã·
		{ page = 1, btn = SpringFestival2_Guide_QianLiBtn, image=nil, starttime = 20210125, endtime = 20210314, showtime = 20210125, bshow = g_isFstStart, btntips_unbeg="#{RACL_201224_38}", btntips_doing="#{DHSZ_201218_03}", btntips_end="#{RACL_201224_40}",btnName="QianLiBtn",}, --ÐÂÔö£ºÇ§Àï½­É½Í¼¼ø--2020ÐÂÔö-É½ºÓÑÅÔÏ¼ø
		{ page = 1, btn = SpringFestival2_Guide_LiChengBtn,image=nil, starttime = 20210128, endtime = 20210210, showtime = 20210128, bshow = g_isFst_SecStart, btntips_unbeg="#{SRLQY_210115_01}", btntips_doing="#{SRLQY_210115_02}", btntips_end="#{SRLQY_210115_03}",btnName="LiChengBtn", }, --ÐÂÔö£ºÀï³Ì±©»÷--2020ÐÂÔö-·±»¨ÓÐÔù
		{ page = 1, btn = SpringFestival2_Guide_DaSongBtn, image=nil, starttime = 20210125, endtime = 20210210, showtime = 20210125, bshow = g_isFstStart, btntips_unbeg="#{CXDS_201224_02}", btntips_doing="#{CXDS_201224_01}", btntips_end="#{CXDS_201224_02}", btnName="DaSongBtn",}, --ÐÂÔö£º´ºÐÐ´óËÎ--2020ÐÂÔö-´ºÅ¯Ì¤¸èÐÐ
		{ page = 1, btn = SpringFestival2_Guide_RiliBtn, image=nil, starttime = 20220117, endtime = 20220131, showtime = 20220117, bshow = g_isFst_SecStart, btntips_unbeg="#{LYYJ_181206_68}", btntips_doing="#{LYYJ_181206_67}", btntips_end="#{LYYJ_181206_69}", btnName="RiliBtn",}, --ÈÕÀú--2020ÖØ¿ª-Ç§Çï´ÇËê
		{ page = 1, btn = SpringFestival2_Guide_ZhuanpanBtn, image=SpringFestival2_Guide_ZhuanpanBtn_Image, starttime = 20220117, endtime = 20220130, showtime = 20220117, bshow = g_isFst_SecStart, btntips_unbeg="#{LYYJ_181206_71}", btntips_doing="#{LYYJ_181206_70}", btntips_end="#{LYYJ_181206_69}", btnName="ZhuanpanBtn",}, --×ªÅÌ--2020ÖØ¿ª-Öñ±¬Æ½°²
		{ page = 1, btn = SpringFestival2_Guide_LicaiBtn, image=nil, starttime = 20210125, endtime = 20210225, showtime = 20210125, bshow = g_isFstStart, btntips_unbeg="#{SZYG_210115_01}", btntips_doing="#{SZYG_210115_02}", btntips_end="#{SZYG_210115_03}", btnName="LicaiBtn",}, --Àí²Æ--2020ÖØ¿ª-ÐÂËê•N½ð
		{ page = 1, btn = SpringFestival2_Guide_WXH5Btn, image=SpringFestival2_Guide_WXH5Btn_Image, starttime = 20210128, endtime = 20210203, showtime = 20210128, bshow = g_isFst_SecStart, btntips_unbeg="#{SZYS_210104_04}", btntips_doing="#{SZYS_210104_03}", btntips_end="#{SZYS_210104_05}", btnName="WXH5Btn",}, --ÐÂÔö£º´º½ÚÎ¢ÐÅ»î¶¯ÓÎÏ·ÄÚ²¿·Ö--2020ÖØ¿ª-ÀÖÅ¯´º½­
		{ page = 1, btn = SpringFestival2_Guide_GiftBtn, image=nil, starttime = 20210128, endtime = 20210210, showtime = 20210128, bshow = g_isFst_SecStart, btntips_unbeg="#{RACL_201224_43}", btntips_doing="#{RACL_201224_13}", btntips_end="#{RACL_201224_40}", btnName="GiftBtn",}, --½ÚÈÕÀñ°ü--2020ÐÂÔö-´ºÈÕÀñ°ü
		--´º½ÚµÚ¶þ½×¶Î½çÃæ
		{ page = 2, btn = SpringFestival2_Guide_QifenBtn, image=nil, starttime = 20210208, endtime = 20210228, showtime = 20210208, bshow = g_isSecStart, btntips_unbeg="#{RACL_201224_38}", btntips_doing="#{BJFW_210105_04}", btntips_end="#{BJFW_210105_05}", btnName="QifenBtn",}, --ãê¾©Æø·Õ--2020ÐÂÔö-ÁÕÀÅÒÕÎÅÂ¼
		{ page = 2, btn = SpringFestival2_Guide_DaNianshouBtn, image=nil, starttime = 20210208, endtime = 20210218, showtime = 20210208, bshow = g_isSecStart, btntips_unbeg="#{YSTYY_180106_165}", btntips_doing="#{YSTYY_180106_164}", btntips_end="#{YSTYY_180106_166}", btnName="DaNianshouBtn",}, --´òÄêÊÞ--2020ÖØ¿ª-Ï·ÄêÊÞ
		{ page = 2, btn = SpringFestival2_Guide_FeastBtn, image=nil, starttime = 20210208, endtime = 20210218, showtime = 20210208, bshow = g_isSecStart, btntips_unbeg="#{YSTYY_180106_168}", btntips_doing="#{YSTYY_180106_167}", btntips_end="#{YSTYY_180106_166}", btnName="FeastBtn",}, --ÍÅÔ²Ñç--2020ÖØ¿ª-ÍÅÔ²Ñç
		{ page = 2, btn = SpringFestival2_Guide_ShanZhuangBtn, image=nil, starttime = 20210211, endtime = 20210218, showtime = 20210208, bshow = g_isSecStart, btntips_unbeg="#{CJWX_191207_17}", btntips_doing="#{CJWX_191207_18}", btntips_end="#{CJWX_191207_19}", btnName="ShanZhuangBtn",}, --´º½ÚÎ¢ÐÅ--2020ÖØ¿ª-ÃÎÌ½½­É½
		--´º½ÚµÚÈý½×¶Î½çÃæ		
		{ page = 3, btn = SpringFestival2_Guide_RiddleBtn, image=nil, starttime = 20210219, endtime = 20210310, showtime = 20210219, bshow = g_isThdStart, btntips_unbeg="#{YXCDM_210108_02}", btntips_doing="#{YXCDM_210108_01}", btntips_end="#{YXCDM_210108_03}", btnName="RiddleBtn",}, --²ÂµÆÃÕ--2020ÖØ¿ª-»¨µÆÒþÓï
		{ page = 3, btn = SpringFestival2_Guide_PigBtn, image=nil, starttime = 20210219, endtime = 20210310, showtime = 20210219, bshow = g_isThdStart, btntips_unbeg="#{KWCQ_201225_09}", btntips_doing="#{KWCQ_201225_05}", btntips_end="#{KWCQ_201225_06}", btnName="PigBtn",}, --²Â½ðÖí--2020ÖØ¿ª-ÈýÏÉ¹éÎ»
		{ page = 3, btn = SpringFestival2_Guide_ShootBtn, image=nil, starttime = 20210219, endtime = 20210310, showtime = 20210219, bshow = g_isThdStart, btntips_unbeg="#{YXSJ_181204_78}", btntips_doing="#{YXSJ_181204_77}", btntips_end="#{YXSJ_181204_79}", btnName="ShootBtn",}, --Éä¼ý--2020ÖØ¿ª-ÉñÉä¾º´º
		{ page = 3, btn = SpringFestival2_Guide_MiaohuiShopBtn, image=nil, starttime = 20210219, endtime = 20210314, showtime = 20210219, bshow = g_isThdStart, btntips_unbeg="#{RACL_201224_38}", btntips_doing="#{MHSD_210104_16}", btntips_end="#{RACL_201224_40}", btnName="MiaohuiShopBtn",}, --Ãí»áÉÌµê--2020ÖØ¿ª-°ÙÏ·¼¯ÊÐ
		{ page = 3, btn = SpringFestival2_Guide_AuctionBtn, image=nil, starttime = 20210219, endtime = 20210228, showtime = 20210219, bshow = g_isThdStart, btntips_unbeg="#{CJPM_191126_24}", btntips_doing="#{CJPM_191126_24}", btntips_end="#{CJPM_191126_24}", btnName="AuctionBtn",}, --¹íÊÐÅÄÂô--2020ÖØ¿ª-Òø´¸½ð°¸
		{ page = 3, btn = SpringFestival2_Guide_DividendBtn, image=nil, starttime = 20210227, endtime = 20210310, showtime = 20210225, bshow = g_isThd_SecStart, btntips_unbeg="#{RACL_201224_38}", btntips_doing="#{RACL_201224_39}", btntips_end="#{RACL_201224_40}", btnName="DividendBtn",}, --ÅÄÂô·Öºì--2020ÖØ¿ª-ÖìÃÅ´«Ô£
		{ page = 3, btn = SpringFestival2_Guide_SignBtn, image=nil, starttime = 20210219, endtime = 20210226, showtime = 20210219, bshow = g_isThdStart, btntips_unbeg="#{SYYR_191204_49}", btntips_doing="#{SYYR_191204_48}", btntips_end="#{SYYR_191204_50}", btnName="SignBtn",}, --Ô¤ÈÈ--2020ÖØ¿ª-¶«·çÒ¹·Å
		{ page = 3, btn = SpringFestival2_Guide_LiumeituBtn, image=nil, starttime = 20210225, endtime = 20210226, showtime = 20210225, bshow = g_isThd_SecStart, btntips_unbeg="#{RACL_201224_38}", btntips_doing="#{RACL_201224_39}", btntips_end="#{RACL_201224_40}", btnName="LiumeituBtn",}, --ÉÏÔª½ÚÁùÃÀÍ¼--2020ÖØ¿ª-½õ²Å»áÓö
		{ page = 3, btn = SpringFestival2_Guide_HuanwuBtn, image=nil, starttime = 20210219, endtime = 20210310, showtime = 20210219, bshow = g_isThdStart, btntips_unbeg="#{YHSQ_210105_05}", btntips_doing="#{YHSQ_210105_05}", btntips_end="#{YHSQ_210105_05}", btnName="HuanwuBtn",}, --ÐÂÔö£ºÈý½×¶Î»ÃÎä·Å³ö--2020ÐÂÔö
	}
	--ÇëÇóËùÓÐÐ¡ºìµã
	SpringFestival2_Guide_InitRedPoint()

end

--=========
-- ³õÊ¼»¯»î¶¯Ð¡ºìµã
--=========
function SpringFestival2_Guide_InitRedPoint()

	-- Çå¿ÕÐ¡ºìµã
	for i = 1, table.getn(g_RedPointInfo) do
		g_RedPointInfo[i].bShow = 0
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateAllRedPoint" )
		Set_XSCRIPT_ScriptID( 892985 )
		Set_XSCRIPT_ParamCount( 0 )
	Send_XSCRIPT()

	-- ¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
	SpringFestival2_Guide_UpdateQuickEnter()
	
end

--=========
-- ¸üÐÂ»î¶¯Ð¡ºìµã
--=========
function SpringFestival2_Guide_UpdateRedPoint()

	--»î¶¯Ð¡ºìµã
	for i = 1, table.getn(g_RedPointInfo) do
		if g_RedPointInfo[i].tips ~= nil then
			g_RedPointInfo[i].tips:Hide()
			if g_RedPointInfo[i].page == g_CurPage and g_RedPointInfo[i].bShow == 1 then
				g_RedPointInfo[i].tips:Show()
			end
		end
	end

	-- ÊÇ·ñÓÐ¸üÐÂ±êÊ¶	
	if g_isThdStart > 0 then
		SpringFestival2_Guide_UpdatePageRedPoint0211()
	elseif g_isSecStart > 0 then
		SpringFestival2_Guide_UpdatePageRedPoint0131()
	elseif g_isFstStart > 0 then
		SpringFestival2_Guide_UpdatePageRedPoint0117()
	end
end

--=========
-- ¸üÐÂ»î¶¯Ð¡ºìµã
--=========
function SpringFestival2_Guide_UpdatePageRedPoint0117()
	
	local validIndex = 1
	for i=1, table.getn(g_PageButton) do
		local nCount = 0
		for j=1, table.getn(g_RedPointInfo) do
			if g_RedPointInfo[j].tips ~= nil and g_RedPointInfo[j].page == i and g_RedPointInfo[j].bShow == 1 then
				nCount = nCount + 1
			end
		end

		if nCount > 0 and i <= validIndex then
			g_PageButton[i].tips:Show()
		else
			g_PageButton[i].tips:Hide()
		end
	end
	
end

--=========
-- ¸üÐÂ»î¶¯Ð¡ºìµã
--=========
function SpringFestival2_Guide_UpdatePageRedPoint0131()
	
	local validIndex = 2
	for i=1, table.getn(g_PageButton) do
		local nCount = 0
		for j=1, table.getn(g_RedPointInfo) do
			if g_RedPointInfo[j].tips ~= nil and g_RedPointInfo[j].page == i and g_RedPointInfo[j].bShow == 1 then
				nCount = nCount + 1
			end
		end

		if nCount > 0 and i <= validIndex then
			g_PageButton[i].tips:Show()
		else
			g_PageButton[i].tips:Hide()
		end
	end
	
end

--=========
-- ¸üÐÂ»î¶¯Ð¡ºìµã
--=========
function SpringFestival2_Guide_UpdatePageRedPoint0211()
	
	local validIndex = 3
	for i=1, table.getn(g_PageButton) do
		local nCount = 0
		for j=1, table.getn(g_RedPointInfo) do
			if g_RedPointInfo[j].tips ~= nil and g_RedPointInfo[j].page == i and g_RedPointInfo[j].bShow == 1 then
				nCount = nCount + 1
			end
		end

		if nCount > 0 and i <= validIndex then
			g_PageButton[i].tips:Show()
		else
			g_PageButton[i].tips:Hide()
		end
	end
	
end

--=========
-- ¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
--=========
function SpringFestival2_Guide_UpdateQuickEnter()

	local bShow = 0
	
	for i = 1, table.getn(g_RedPointInfo) do
		if 1 == g_RedPointInfo[i].bShow then
			bShow = 1
			break
		end
	end
	
	--PushEvent("SPRINGGUIDEMISSION_QUICKENTER", bShow)
	Lua_ShowQuickEnterPointTip(15, bShow)
end

--=========
-- OnEvent
--=========
function SpringFestival2_Guide_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 89298502 then
	
		local nPage = Get_XParam_INT(0)
		local nStep = Get_XParam_INT(1)
		if nPage > 0 then
			if nPage == 1 and nStep == 999 then--ÌØÐ´£ºÈôµ±Ç°Ò³Ãæ¿ª×ÅÔò¸üÐÂÒ³Ç©Ñ¡ÖÐ×´Ì¬
				if this:IsVisible() then
					for i=1, table.getn(g_PageButton) do
						if g_CurPage == i then							
							g_PageButton[i].btn:SetProperty("PushedImage", g_PageImages[i].pushimage)
							g_PageButton[i].btn:SetCheck(1)
						else
							g_PageButton[i].btn:SetProperty("PushedImage", g_PageImages[i].hovelimage)
							g_PageButton[i].btn:SetCheck(0)
						end
					end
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
						this:CareObject(g_ObjCared, 1, "SpringFestival2_Guide");
					end
				end
				--SpringFestival2_Guide_InitRedPoint()--ÇëÇóËùÓÐÐ¡ºìµã
				SpringFestival2_Guide_Update(nPage,nStep)
			end
		end
		
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 88832801) then	--½ÚÈÕÀñ°üÌØÐ´
	
		local bShow = Get_XParam_INT(0)
		if bShow == 2 then
			g_ButtonShowList[10].btn:Hide()
		end
				
	elseif event == "UI_COMMAND" then
	
		for i = 1, table.getn(g_RedPointInfo) do
			if tonumber( arg0 ) == tonumber(g_RedPointInfo[i].nUICommandID) then
				local nScriptID = Get_XParam_INT(0)
				local bShow = Get_XParam_INT(1)
				if tonumber( nScriptID ) ~= nil and tonumber( nScriptID ) > 0 and tonumber( nScriptID ) == tonumber(g_RedPointInfo[i].nScriptID) then
					g_RedPointInfo[i].bShow = bShow
					--Ë¢ÐÂ½çÃæ
					if this:IsVisible() then
						--SpringFestival2_Guide_Update(g_CurPage)
						--¸üÐÂ»î¶¯Ð¡ºìµã
						SpringFestival2_Guide_UpdateRedPoint()
						--¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
						SpringFestival2_Guide_UpdateQuickEnter()
					else
						--¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
						SpringFestival2_Guide_UpdateQuickEnter()
					end
				end
				--Ìø³ö
				break
			end
		end
		
	elseif event == "VIEW_RESOLUTION_CHANGED" then
	
		SpringFestival2_Guide_On_ResetPos()
		
	elseif event == "HIDE_ON_SCENE_TRANSED" then
	
		SpringFestival2_Guide_Close()
		
	elseif event == "ADJEST_UI_POS" then
	
		SpringFestival2_Guide_On_ResetPos()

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
			SpringFestival2_Guide_Close()
		end
	elseif (event == "CLOSE_SPRINGFES_GUIDE") then
		SpringFestival2_Guide_Close()
	end

end

--=========
-- ÖØÖÃ
--=========
function SpringFestival2_Guide_On_ResetPos()

	SpringFestival2_Guide_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
	
end

--=========
-- ÇÐ»»·ÖÒ³
--=========
function SpringFestival2_Guide_Switch(nPage)

	if nPage == nil or nPage <= 0 or nPage > g_PageCount then
		return
	end
	
	for i=1, table.getn(g_PageButton) do
		if g_CurPage == i then							
			g_PageButton[i].btn:SetProperty("PushedImage", g_PageImages[i].pushimage)
			g_PageButton[i].btn:SetCheck(1)
		else
			g_PageButton[i].btn:SetProperty("PushedImage", g_PageImages[i].hovelimage)
			g_PageButton[i].btn:SetCheck(0)
		end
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
function SpringFestival2_Guide_Update(nPage,nStep)

	if nPage == nil or nPage <= 0 or nPage > g_PageCount then	
		return		
	end
	if nStep == nil or nStep < 0 then
		return
	end

	g_CurPage = nPage
	g_CurStep = nStep
	for i=1, table.getn(g_PageButton) do
		if g_CurPage == i then							
			g_PageButton[i].btn:SetProperty("PushedImage", g_PageImages[i].pushimage)
			g_PageButton[i].btn:SetCheck(1)
		else
			g_PageButton[i].btn:SetProperty("PushedImage", g_PageImages[i].hovelimage)
			g_PageButton[i].btn:SetCheck(0)
		end
	end
	
	-- È«²¿Òþ²Ø
	SpringFestival2_Guide_Client1:Hide()
	SpringFestival2_Guide_Client2:Hide()
	SpringFestival2_Guide_Client3:Hide()
	
	-- ¸üÐÂµ±Ç°Ò³
	if nPage == 1 then--Òýµ¼ÈÎÎñÖ´ÐÐ½×¶Î or ´º½ÚµÚÒ»½×¶Î
		if nStep == 1 then
			SpringFestival2_Guide_Update1()
		end
	elseif nPage == 2 then--´º½ÚµÚ¶þ½×¶Î
		SpringFestival2_Guide_Update2()
	elseif nPage == 3 then--´º½ÚµÚÈý½×¶Î
		SpringFestival2_Guide_Update3()
	end
	
	SpringFestival2_Guide_BtnShowByTime(nPage)

	-- ÏÔÊ¾
	this:Show()	

	--¸üÐÂ»î¶¯Ð¡ºìµã
	SpringFestival2_Guide_UpdateRedPoint()
	--¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
	SpringFestival2_Guide_UpdateQuickEnter()
	
	--ÉèÖÃÒ³Ç©tips
	SpringFestival2_Guide_UpdatePageButtonTips()
	
end

--=========
-- ¸üÐÂÒ³Ç©tips
--=========
function SpringFestival2_Guide_UpdatePageButtonTips()

	local curDay = tonumber(DataPool:GetServerDayTime())
	--Ò³Ç©1
	SpringFestival2_Guide_Buttontab01 : SetToolTip("#{RACL_201224_33}")

	--Ò³Ç©2
	if (curDay >= g_StartDay and curDay <= g_MidDay1) or g_isSecStart < 1 then
		SpringFestival2_Guide_Buttontab02 : SetToolTip("#{RACL_181206_675}")
	elseif curDay > g_MidDay1 then
		SpringFestival2_Guide_Buttontab02 : SetToolTip("#{RACL_201224_34}")
	end	
	
	--Ò³Ç©3
	if curDay >= g_StartDay and curDay < g_MidDay3 then
		SpringFestival2_Guide_Buttontab03 : SetToolTip("#{RACL_181206_676}")
	elseif curDay >= g_MidDay3 then
		SpringFestival2_Guide_Buttontab03 : SetToolTip("#{RACL_201224_35}")
	end
	
end

--=========
-- ´º½ÚµÚÒ»½×¶ÎÏÔÊ¾
--=========
function SpringFestival2_Guide_Update1()	
	SpringFestival2_Guide_Client1:Show()
end

--=========
-- ´º½ÚµÚ¶þ½×¶ÎÏÔÊ¾
--=========
function SpringFestival2_Guide_Update2()
	SpringFestival2_Guide_Client2:Show()
end

--=========
-- ´º½ÚµÚÈý½×¶ÎÏÔÊ¾
--=========
function SpringFestival2_Guide_Update3()
	SpringFestival2_Guide_Client3:Show()
end

--=========
-- ·Ö½×¶ÎÏÔÊ¾ÄÚÈÝ
--=========
function SpringFestival2_Guide_BtnShowByTime(page)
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
					if item.image ~= nil then
						item.image:Hide()
					end
				else
					local curDay = tonumber(DataPool:GetServerDayTime())
					local curMinute = tonumber(DataPool:GetServerMinuteTime())					
					local curHour = math.floor(curMinute/10000)
					if curDay >= item.showtime and curDay <= item.endtime then
						item.btn:Show()
						if item.image ~= nil then
							item.image:Show()
						end
						if item.btnName=="LiumeituBtn" then
							--ÁùÃÀÍ¼ÐèÒª¾«È·µ½Ð¡Ê±
							--Ôö¼Ó°´Å¥tips·ÖÊ±¼äÏÔÊ¾
							if curDay < item.starttime then
								item.btn:SetToolTip(item.btntips_unbeg)
							elseif curDay >= item.starttime and curDay <= item.endtime then
								if curDay == item.endtime  and curHour>=20 then
									item.btn:SetToolTip("#{SYLM_210108_01}")
								else
									item.btn:SetToolTip("#{SYLM_210108_02}")
								end																		
							elseif curDay > item.endtime then
								item.btn:SetToolTip("#{SYLM_210108_03}")
							end
						else
							--Ôö¼Ó°´Å¥tips·ÖÊ±¼äÏÔÊ¾
							if curDay < item.starttime then
								item.btn:SetToolTip(item.btntips_unbeg)
							elseif curDay >= item.starttime and curDay <= item.endtime then
								item.btn:SetToolTip(item.btntips_doing)
							elseif curDay > item.endtime then
								item.btn:SetToolTip(item.btntips_end)
							end
						end
					
					else
						item.btn:Hide()
						if item.image ~= nil then
							item.image:Hide()
						end
					end
				end
			end
		end
	end
	
	if Pneuma:GetMF(3019) == 1 then--½ÚÈÕÀñ°üÌØÐ´
		g_ButtonShowList[10].btn:Hide()
	end

end

function SpringFestival2_Guide_BtnHideByTime()
	local listcount = table.getn(g_ButtonShowList)
	for i=1, listcount do
		local item = g_ButtonShowList[i]
		if item ~= nil then	
			item.btn:Hide()
			if item.image ~= nil then
				item.image:Hide()
			end
		end
	end
end

--=========
-- ÊÇ·ñÕýÈ·µÄÊ±¼ä
--=========
function SpringFestival2_Guide_IsRightTime(nIndex)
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
-- ¹Ø±Õ
--=========
function SpringFestival2_Guide_Close()

	SpringFestival2_Guide_OnHiden()
	this:Hide()
	
end

--=========
-- Òþ²Ø
--=========
function SpringFestival2_Guide_OnHiden()

	g_CurPage = -1
	g_CurStep = -1
	
	this:CareObject(g_ObjCared, 0, "SpringFestival2_Guide");
	g_ObjCared = -1;

end

------------------------------------------------------------´º½ÚµÚÒ»½×¶Î
--=========
-- Ô¤ÈÈ
--=========
function SpringFestival2_Guide_Client1_YuReClicked()
	
	local isrighttime = SpringFestival2_Guide_IsRightTime(1)
	if isrighttime <= 0 then
		PushDebugMessage("#{RACL_181206_443}")
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenWindowRequest")
		Set_XSCRIPT_ScriptID(888334)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--=========
-- Ç§Àï½­É½
--=========
function SpringFestival2_Guide_Client1_QianLiClicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenUI")
		Set_XSCRIPT_ScriptID(888331)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--=========
-- Àï³Ì±©»÷
--=========
function SpringFestival2_Guide_Client1_LiChengClicked()
	-- ¼ì²é»î¶¯Ê±¼ä
	local isrighttime = SpringFestival2_Guide_IsRightTime(4)
	if isrighttime <= 0 then
		PushDebugMessage("#{SRLQY_201230_40}")
		return
	end


	if IsInTServer()  == 1 then
		PushDebugMessage("#{SRLQY_201230_42}")
		return 
	end

	Clear_XSCRIPT()
	Set_XSCRIPT_Function_Name("OnOpenUI")
	Set_XSCRIPT_ScriptID(888333)
	Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--=========
-- ´ºÐÐ´óËÎ
--=========
function SpringFestival2_Guide_Client1_DaSongClicked()
	-- ¼ì²éÍæ¼ÒµÈ¼¶
	local curLevel = Player:GetData("LEVEL")
	if (curLevel < 30) then
		PushDebugMessage("#{CXDS_201224_03}")
		return
	end

	-- ¼ì²é»î¶¯Ê±¼ä
	local isrighttime = SpringFestival2_Guide_IsRightTime(5)
	if isrighttime <= 0 then
		PushDebugMessage("#{CXDS_201224_04}")
		return
	end

	PushEvent("CXDS_UI_OPEN")
	SpringFestival2_Guide_Close()
end

--=========
-- ½ÚÈÕÀñ°ü
--=========
function SpringFestival2_Guide_Client1_GiftClicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenUI")
		Set_XSCRIPT_ScriptID(888328)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	
end

--=========
-- ²Êµ°
--=========
function SpringFestival2_Guide_Client1_CaidanClicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenSpringCaiDan")
		Set_XSCRIPT_ScriptID(893000)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	
end

--=========
-- ºÈ¾Æ
--=========
function SpringFestival2_Guide_Client1_HejiuClicked()
	local isrighttime = SpringFestival2_Guide_IsRightTime(0)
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
function SpringFestival2_Guide_Client1_ShopClicked()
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
function SpringFestival2_Guide_Client1_ZhuanpanClicked()
	local isrighttime = SpringFestival2_Guide_IsRightTime(7)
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
	SpringFestival2_Guide_Close()
end

--=========
-- »­Ã·
--=========
function SpringFestival2_Guide_Client1_HuameiClicked()	
	local isrighttime = SpringFestival2_Guide_IsRightTime(2)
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
	
	SpringFestival2_Guide_Close()
	
end

--=========
-- ÈÕÀú
--=========
function SpringFestival2_Guide_Client1_RiliClicked()

	local isrighttime = SpringFestival2_Guide_IsRightTime(6)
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
function SpringFestival2_Guide_Client1_RedPacketClicked()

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
function SpringFestival2_Guide_Client1_HelpClicked()

	PushEvent("SPRINGGUIDEMISSION_JIXIANGFUHELP",1)
	
end

--=========
-- ÁÕÀÅÒÕÎÅÂ¼--ÐÂÔö£ºãê¾©·ÕÎ§Éè¼Æ
--=========
function SpringFestival2_Guide_Client1_QifenClicked()

	local isrighttime = SpringFestival2_Guide_IsRightTime(11)
	if isrighttime <= 0 then
		PushDebugMessage("#{RACL_181206_443}")
		return
	end
	local nLevel = Player:GetLevel();
	if nLevel < 85 then
		PushDebugMessage("#{BJFW_210105_02}")
		return
	end

	Clear_XSCRIPT()
    Set_XSCRIPT_Function_Name("OnOpenBJFWUI")
    Set_XSCRIPT_ScriptID(806030)
    Set_XSCRIPT_Parameter(0, 1)
    Set_XSCRIPT_ParamCount(1)
   Send_XSCRIPT()
end

------------------------------------------------------------´º½ÚµÚ¶þ½×¶Î
--=========
-- É½×¯
--=========
function SpringFestival2_Guide_Client2_ShanZhuangClicked()

	local isrighttime = SpringFestival2_Guide_IsRightTime(14)
	if isrighttime <= 0 then
		if isrighttime < 0 then
			PushDebugMessage("#{CJWX_191207_20}")
		else
			PushDebugMessage("#{CJWX_191207_20}")
		end
		return
	end
	
	local nLevel = Player:GetLevel();
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{CJWX_191207_21}")
		return
	end

	Clear_XSCRIPT()
	Set_XSCRIPT_Function_Name( "OnOpenSpringFirstDreamWindow" )
	Set_XSCRIPT_ScriptID( 985577 )
	Set_XSCRIPT_Parameter(0, -1)
	Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
		

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateTheRedPoint" )
		Set_XSCRIPT_ScriptID( 892985 )
		Set_XSCRIPT_Parameter(0, 893351)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

end

--=========
-- ´òÄêÊÞ
--=========
function SpringFestival2_Guide_Client2_DaNianshouClicked()
	local isrighttime = SpringFestival2_Guide_IsRightTime(12)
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
		
	SpringFestival2_Guide_Close()
	
end

--=========
-- ÍÅÔ²Ñç
--=========
function SpringFestival2_Guide_Client2_FeastClicked()
	
	local isrighttime = SpringFestival2_Guide_IsRightTime(13)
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
		
	SpringFestival2_Guide_Close()
	
end

--=========
-- Ð´´ºÁª
--=========
function SpringFestival2_Guide_Client2_ChunLianClicked()

	--
	
end

--=========
-- ´óÉ¨³ý
--=========
function SpringFestival2_Guide_Client2_CleanClicked()

	--
	
end

--=========
-- ¹Ò¸£×Ö
--=========
function SpringFestival2_Guide_Client2_FontClicked()

	--
	
end

--=========
-- ´ðÒÉ
--=========
function SpringFestival2_Guide_Client2_HelpClicked()

	PushEvent("SPRINGGUIDEMISSION_JIXIANGFUHELP",2)
	
end

------------------------------------------------------------´º½ÚµÚÈý½×¶Î
--=========
-- Ãí»áÉÌµê
--=========
function SpringFestival2_Guide_Client3_MiaohuiShopClicked()

	local isrighttime = SpringFestival2_Guide_IsRightTime(18)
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
function SpringFestival2_Guide_Client3_PickClicked()
	local isrighttime = SpringFestival2_Guide_IsRightTime(0)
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
	SpringFestival2_Guide_Close()
end

--=========
-- ²Â½ðÖí
--=========
function SpringFestival2_Guide_Client3_PigClicked()

	local isrighttime = SpringFestival2_Guide_IsRightTime(16)
	if isrighttime <= 0 then
		PushDebugMessage("#{KWCQ_201225_07}")
		return
	end

	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{KWCQ_201225_08}")
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnGotoDispatchNPC" );
		Set_XSCRIPT_ScriptID( 892980 );	
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()

	SpringFestival2_Guide_Close()
end

--=========
-- Éä¼ý
--=========
function SpringFestival2_Guide_Client3_ShootClicked()

	local isrighttime = SpringFestival2_Guide_IsRightTime(17)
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
	SpringFestival2_Guide_Close()

end

--=========
-- ²ÂµÆÃÕ
--=========
function SpringFestival2_Guide_Client3_RiddleClicked()

	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
	
	local isrighttime = SpringFestival2_Guide_IsRightTime(15)
	if isrighttime > 0 then
		AutoRuntoTargetExWithName(274, 341, 0, "Thái Ni")
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "UpdateRedPoint" );
			Set_XSCRIPT_ScriptID( 892384 );	
			Set_XSCRIPT_Parameter(0, 1)
			Set_XSCRIPT_ParamCount( 1 );
		Send_XSCRIPT()			
		PushDebugMessage("#{RACL_181206_658}")
		SpringFestival2_Guide_Close()
	else
		PushDebugMessage("#{RACL_181206_443}")
	end
	
end

--=========
-- ´ðÒÉ
--=========
function SpringFestival2_Guide_Client3_HelpClicked()

	PushEvent("SPRINGGUIDEMISSION_JIXIANGFUHELP",3)
	
end

--=========
-- Ô¤ÊÛ
--=========
function SpringFestival2_Guide_Client1_YushouClicked()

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
function SpringFestival2_Guide_Client1_LicaiClicked()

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
function SpringFestival2_Guide_Client1_WXH5Clicked()
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{SZYS_191202_02}") --ÄúµÄµÈ¼¶²»×ã30¼¶£¬ÎÞ·¨²ÎÓë´Ë»î¶¯¡£
		return
	end
	-- ÕâÀïÓÐµÚÒ»½×¶ÎÈýÆÚ¸üÐÂ¿ª¹ØÅÐ¶Ï
	local isrighttime = SpringFestival2_Guide_IsRightTime(9)
	if isrighttime > 0 then
        Clear_XSCRIPT()
        Set_XSCRIPT_Function_Name("open")
        Set_XSCRIPT_ScriptID(893335)
        Set_XSCRIPT_Parameter(0, 1)
        Set_XSCRIPT_ParamCount(1)
        Send_XSCRIPT()			
        SpringFestival2_Guide_Close()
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
function SpringFestival2_Guide_Client3_FireworkClicked()
	-- Notice: ÅÐ¶Ï¹¦ÄÜÎÞÓÃ£¬Ö±½Ó¸Éµô¾ÍºÃ
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
	local isrighttime = SpringFestival2_Guide_IsRightTime(0)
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
function SpringFestival2_Guide_Client3_BeautyClicked()
	-- Notice: ÅÐ¶Ï¹¦ÄÜÎÞÓÃ£¬Ö±½Ó¸Éµô¾ÍºÃ
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
	local isrighttime = SpringFestival2_Guide_IsRightTime(0)
	if isrighttime > 0 then
        Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("open")
			Set_XSCRIPT_ScriptID(893356)
			Set_XSCRIPT_Parameter(0, 1)
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
        SpringFestival2_Guide_Close()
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
function SpringFestival2_Guide_Client3_SignClicked()
	-- Notice: ÅÐ¶Ï¹¦ÄÜÎÞÓÃ£¬Ö±½Ó¸Éµô¾ÍºÃ
	local nLevel = Player:GetLevel()
	if nLevel < g_LimitLevel then
		PushDebugMessage("#{RACL_181206_444}")
		return
	end
    local isrighttime = SpringFestival2_Guide_IsRightTime(21)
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
function SpringFestival2_Guide_Client3_AuctionClicked()

	local isrighttime = SpringFestival2_Guide_IsRightTime(19)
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
        SpringFestival2_Guide_Close()
end


--=========
-- ¹íÊÐÅÄÂô È«·þ·Öºì :°ü×°Ãû×Ö ÖìÃÅ´«Ô£
--=========
function SpringFestival2_Guide_Client3_DividendClicked()
	local nLevel = Player:GetLevel()
	if nLevel < 50 then
		PushDebugMessage("#{PMFH_191207_02}")
		return
	end

	local isrighttime = SpringFestival2_Guide_IsRightTime(18)
	if (IsInTServer()  == 1) or (KVKInterface:IsInKVKServer() == 1) then
		PushDebugMessage("#{PMFH_191207_20}")
		return
	end
	if isrighttime > 0 then
		-- Clear_XSCRIPT()
		-- Set_XSCRIPT_Function_Name("OnOpenGSPM")
		-- Set_XSCRIPT_ScriptID(893367) 
		-- Set_XSCRIPT_ParamCount(0)
		-- Send_XSCRIPT()			
        SpringFestival2_Guide_Close()
	else
		if isrighttime < 0 then
			PushDebugMessage("#{PMFH_191207_01}")
		else
			PushDebugMessage("#{RACL_181206_691}")
		end
	end
end

--=========
-- ½õ²Å»áÓö-ÉÏ¾©ÁùÃÀÍ¼
--=========
function SpringFestival2_Guide_Liumeitu_Clicked()

	local isrighttime = SpringFestival2_Guide_IsRightTime(22)
	if isrighttime <= 0 then
		PushDebugMessage("#{RACL_181206_443}")
		return
	else
-- ÅÐ¶¨Ê±¼ä
		local item = g_ButtonShowList[22]
		local curDay = tonumber(DataPool:GetServerDayTime())
		local curMinute = tonumber(DataPool:GetServerMinuteTime())					
		local curHour = math.floor(curMinute/10000)
		if item ~= nil then
			if curDay == item.endtime then
				Clear_XSCRIPT()
					Set_XSCRIPT_Function_Name("open")
					Set_XSCRIPT_ScriptID(893356)
					Set_XSCRIPT_Parameter(0, 1)
					Set_XSCRIPT_ParamCount(1)
				Send_XSCRIPT()
				SpringFestival2_Guide_Close()				
			else				
				PushDebugMessage("#{RACL_181206_443}")
			end		
		end				
	end
	
end

--=========
-- Èý½×¶Î»ÃÎä·Å³ö
--=========
function SpringFestival2_Guide_Huanwu_Clicked()

	local nLevel = Player:GetLevel()
	if nLevel < 30 then
		PushDebugMessage("#{YHSQ_210105_06}")
		return
	end

	local isRightTime = SpringFestival2_Guide_IsRightTime(18)

	if isRightTime > 0 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OnOpenHuanwu")
			Set_XSCRIPT_ScriptID(888345) 
			Set_XSCRIPT_ParamCount(0)
        Send_XSCRIPT()
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "UpdateTheRedPoint" )
			Set_XSCRIPT_ScriptID( 892985 )
			Set_XSCRIPT_Parameter(0, 888345)
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()			
        SpringFestival2_Guide_Close()
	else
		PushDebugMessage("#{YHSQ_210105_07}")
	end
	
end


--=========
-- ÌØÐ´£¬¸øÀí²ÆµÚÈý½×¶ÎÌáÐÑ°´Å¥Ê¹ÓÃ
--=========

function SpringFestival2_Guide_LicaiPao_Clicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ClickLiCaiPao")
		Set_XSCRIPT_ScriptID(893325) 
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()	
	
end

--========= ÌØÐ´£¬¸øÀí²ÆµÚÈý½×¶ÎÌáÐÑ°´Å¥Ê¹ÓÃ END =========

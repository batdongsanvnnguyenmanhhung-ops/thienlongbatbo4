
local g_MatchTestBeginTime = 20141215					-- [°ï»á¿ç·þ²âÊÔÈü]ÆÚ¼äÆÁ±Î
local g_MatchTestEndTime = 20141228
local g_LongMenMatchTestBeginTime = 20141128
local g_LongMenMatchTestEndTime = 20141204

local g_SelfJunXian_Frame_UnifiedXPosition = 0;			-- ³õÊ¼×ø±êX
local g_SelfJunXian_Frame_UnifiedYPosition = 0;			-- ³õÊ¼×ø±êY

local g_EffectName = {
	[ 1 ] = "#{JXJW_140922_12}",	-- É¢¹¦
	[ 2 ] = "#{JXJW_140922_14}",	-- ·âÓ¡
	[ 3 ] = "#{JXJW_140922_13}",	-- Î§À§
	[ 4 ] = "#{JXJW_140922_11}",	-- Ê§Ã÷
	[ 5 ] = "#{JXJW_140922_16}",	-- Âé±Ô
	[ 6 ] = "#{JXJW_140922_17}",	-- ·âÑ¨
	[ 7 ] = "#{JXJW_140922_15}",	-- »èË¯
};

local g_EffectImageTipName = {

	[ 1 ] = "#{HXYSJ_141031_79}",	-- É¢¹¦
	[ 2 ] = "#{HXYSJ_141031_80}",	-- ·âÓ¡
	[ 3 ] = "#{HXYSJ_141031_81}",	-- Î§À§
	[ 4 ] = "#{HXYSJ_141031_82}",	-- Ê§Ã÷
	[ 5 ] = "#{HXYSJ_141031_83}",	-- Âé±Ô
	[ 6 ] = "#{HXYSJ_141031_84}",	-- ·âÑ¨
	[ 7 ] = "#{HXYSJ_141031_85}",	-- »èË¯
}

local g_EffectAttribInfo = {
	[ 1 ] = "#{HXYSJ_141031_62}",		-- É¢¹¦
	[ 2 ] = "#{HXYSJ_141031_63}",		-- ·âÓ¡
	[ 3 ] = "#{HXYSJ_141031_64}",		-- Î§À§
	[ 4 ] = "#{HXYSJ_141031_65}",		-- Ê§Ã÷
	[ 5 ] = "#{HXYSJ_141031_66}",		-- Âé±Ô
	[ 6 ] = "#{HXYSJ_141031_67}",		-- ·âÑ¨
	[ 7 ] = "#{HXYSJ_141031_68}",		-- »èË¯
}

local g_EffectAttribInfoRefix = {
	[ 1 ] = "#{HXYSJ_141031_69}",		-- É¢¹¦
	[ 2 ] = "#{HXYSJ_141031_70}",		-- ·âÓ¡
	[ 3 ] = "#{HXYSJ_141031_71}",		-- Î§À§
	[ 4 ] = "#{HXYSJ_141031_72}",		-- Ê§Ã÷
	[ 5 ] = "#{HXYSJ_141031_73}",		-- Âé±Ô
	[ 6 ] = "#{HXYSJ_141031_74}",		-- ·âÑ¨
	[ 7 ] = "#{HXYSJ_141031_75}",		-- »èË¯
}

local g_EffectImage = {

	active = {
					[ 1 ] = "set:JunXian_02 image:JunXian_JianSanGong_Light",		--É¢¹¦
					[ 2 ] = "set:JunXian_02 image:JunXian_JianFengYin_Light",		--·âÓ¡
					[ 3 ] = "set:JunXian_02 image:JunXian_JianWeiKun_Light",		--Î§À§
					[ 4 ] = "set:JunXian_02 image:JunXian_JianShiMing_Light",		--Ê§Ã÷
					[ 5 ] = "set:JunXian_02 image:JunXian_JianMaBi_Light",			--Âé±Ô
					[ 6 ] = "set:JunXian_02 image:JunXian_JianFengXue_Light",		--·âÑ¨
					[ 7 ] = "set:JunXian_02 image:JunXian_JianHunShui_Light",		--»èË¯
	} ,

	unactive = {
					[ 1 ] = "set:JunXian_02 image:JunXian_JianSanGong_Dark",	-- É¢¹¦
					[ 2 ] = "set:JunXian_02 image:JunXian_JianFengYin_Dark",	-- ·âÓ¡
					[ 3 ] = "set:JunXian_02 image:JunXian_JianWeiKun_Dark",	-- Î§À§
					[ 4 ] = "set:JunXian_02 image:JunXian_JianShiMing_Dark",	-- Ê§Ã÷
					[ 5 ] = "set:JunXian_02 image:JunXian_JianMaBi_Dark",		-- Âé±Ô
					[ 6 ] = "set:JunXian_02 image:JunXian_JianFengXue_Dark",	-- ·âÑ¨
					[ 7 ] = "set:JunXian_02 image:JunXian_JianHunShui_Dark",	-- »èË¯
	}

}

local g_EquipBkImage = {
	[ 0 ] = "set:JunXian_04 image:JunXian_HaoXiaYin_0" ,
	[ 1 ] = "set:JunXian_03 image:JunXian_HaoXiaYin_1",
	[ 2 ] = "set:JunXian_03 image:JunXian_HaoXiaYin_2",
	[ 3 ] = "set:JunXian_02 image:JunXian_HaoXiaYin_3",
	[ 4 ] = "set:JunXian_02 image:JunXian_HaoXiaYin_4",
	[ 5 ] = "set:JunXian_02 image:JunXian_HaoXiaYin_5",
	[ 6 ] = "set:JunXian_02 image:JunXian_HaoXiaYin_6",
	[ 7 ] = "set:JunXian_02 image:JunXian_HaoXiaYin_7",
	[ 8 ] = "set:JunXian_02 image:JunXian_HaoXiaYin_8",
}

local g_LevelUpButtonImage = {
				PushedImage = "set:ZhenYuanUI1 image:ZhenYuan_LevetUp_Pushed",
				NormalImage = "set:ZhenYuanUI1 image:ZhenYuan_LevetUp_Normal",
				HoverImage ="set:ZhenYuanUI1 image:ZhenYuan_LevetUp_Hover",
				DisabledImage ="set:ZhenYuanUI1 image:ZhenYuan_LevetUp_Disabled"
				}

local g_EffectLevelImage = {

	[ 1 ] = {
					[0]	=	"set:JunXian_03 image:JunXian_JianSanGong_0"	,
					[1]	=	"set:JunXian_03 image:JunXian_JianSanGong_1"	,
					[2]	=	"set:JunXian_03 image:JunXian_JianSanGong_2"	,
					[3]	=	"set:JunXian_03 image:JunXian_JianSanGong_3"	,
					[4]	=	"set:JunXian_03 image:JunXian_JianSanGong_4"	,
					[5]	=	"set:JunXian_03 image:JunXian_JianSanGong_5"	,
					[6]	=	"set:JunXian_03 image:JunXian_JianSanGong_6"	,
					[7]	=	"set:JunXian_03 image:JunXian_JianSanGong_7"	,
					[8]	=	"set:JunXian_03 image:JunXian_JianSanGong_8"	,
					[9]	=	"set:JunXian_03 image:JunXian_JianSanGong_9"	,
					[10]	=	"set:JunXian_03 image:JunXian_JianSanGong_10"	,
					[11]	=	"set:JunXian_03 image:JunXian_JianSanGong_11"	,
					[12]	=	"set:JunXian_03 image:JunXian_JianSanGong_12"	,
					[13]	=	"set:JunXian_03 image:JunXian_JianSanGong_13"	,
					[14]	=	"set:JunXian_03 image:JunXian_JianSanGong_14"	,
					[15]	=	"set:JunXian_03 image:JunXian_JianSanGong_15"	,
					[16]	=	"set:JunXian_03 image:JunXian_JianSanGong_16"	,
					[17]	=	"set:JunXian_03 image:JunXian_JianSanGong_17"	,
					[18]	=	"set:JunXian_03 image:JunXian_JianSanGong_18"	,
					[19]	=	"set:JunXian_03 image:JunXian_JianSanGong_19"	,
					[20]	=	"set:JunXian_03 image:JunXian_JianSanGong_20"	,
	},

	[ 2 ] = {
					[0]	=	"set:JunXian_03 image:JunXian_JianFengYin_0"	,
					[1]	=	"set:JunXian_03 image:JunXian_JianFengYin_1"	,
					[2]	=	"set:JunXian_03 image:JunXian_JianFengYin_2"	,
					[3]	=	"set:JunXian_03 image:JunXian_JianFengYin_3"	,
					[4]	=	"set:JunXian_03 image:JunXian_JianFengYin_4"	,
					[5]	=	"set:JunXian_03 image:JunXian_JianFengYin_5"	,
					[6]	=	"set:JunXian_03 image:JunXian_JianFengYin_6"	,
					[7]	=	"set:JunXian_03 image:JunXian_JianFengYin_7"	,
					[8]	=	"set:JunXian_03 image:JunXian_JianFengYin_8"	,
					[9]	=	"set:JunXian_03 image:JunXian_JianFengYin_9"	,
					[10]	=	"set:JunXian_03 image:JunXian_JianFengYin_10"	,
					[11]	=	"set:JunXian_03 image:JunXian_JianFengYin_11"	,
					[12]	=	"set:JunXian_03 image:JunXian_JianFengYin_12"	,
					[13]	=	"set:JunXian_03 image:JunXian_JianFengYin_13"	,
					[14]	=	"set:JunXian_03 image:JunXian_JianFengYin_14"	,
					[15]	=	"set:JunXian_03 image:JunXian_JianFengYin_15"	,
					[16]	=	"set:JunXian_03 image:JunXian_JianFengYin_16"	,
					[17]	=	"set:JunXian_03 image:JunXian_JianFengYin_17"	,
					[18]	=	"set:JunXian_03 image:JunXian_JianFengYin_18"	,
					[19]	=	"set:JunXian_03 image:JunXian_JianFengYin_19"	,
					[20]	=	"set:JunXian_03 image:JunXian_JianFengYin_20"	,
	},

	[ 3 ] = {
					[0]	=	"set:JunXian_03 image:JunXian_JianWeiKun_0"	,
					[1]	=	"set:JunXian_03 image:JunXian_JianWeiKun_1"	,
					[2]	=	"set:JunXian_03 image:JunXian_JianWeiKun_2"	,
					[3]	=	"set:JunXian_03 image:JunXian_JianWeiKun_3"	,
					[4]	=	"set:JunXian_03 image:JunXian_JianWeiKun_4"	,
					[5]	=	"set:JunXian_03 image:JunXian_JianWeiKun_5"	,
					[6]	=	"set:JunXian_03 image:JunXian_JianWeiKun_6"	,
					[7]	=	"set:JunXian_03 image:JunXian_JianWeiKun_7"	,
					[8]	=	"set:JunXian_03 image:JunXian_JianWeiKun_8"	,
					[9]	=	"set:JunXian_03 image:JunXian_JianWeiKun_9"	,
					[10]	=	"set:JunXian_03 image:JunXian_JianWeiKun_10"	,
					[11]	=	"set:JunXian_03 image:JunXian_JianWeiKun_11"	,
					[12]	=	"set:JunXian_03 image:JunXian_JianWeiKun_12"	,
					[13]	=	"set:JunXian_03 image:JunXian_JianWeiKun_13"	,
					[14]	=	"set:JunXian_03 image:JunXian_JianWeiKun_14"	,
					[15]	=	"set:JunXian_03 image:JunXian_JianWeiKun_15"	,
					[16]	=	"set:JunXian_03 image:JunXian_JianWeiKun_16"	,
					[17]	=	"set:JunXian_03 image:JunXian_JianWeiKun_17"	,
					[18]	=	"set:JunXian_03 image:JunXian_JianWeiKun_18"	,
					[19]	=	"set:JunXian_03 image:JunXian_JianWeiKun_19"	,
					[20]	=	"set:JunXian_03 image:JunXian_JianWeiKun_20"	,
	},

	[ 4 ] = {
					[0]	=	"set:JunXian_03 image:JunXian_JianShiMing_0"	,
					[1]	=	"set:JunXian_03 image:JunXian_JianShiMing_1"	,
					[2]	=	"set:JunXian_03 image:JunXian_JianShiMing_2"	,
					[3]	=	"set:JunXian_03 image:JunXian_JianShiMing_3"	,
					[4]	=	"set:JunXian_03 image:JunXian_JianShiMing_4"	,
					[5]	=	"set:JunXian_03 image:JunXian_JianShiMing_5"	,
					[6]	=	"set:JunXian_03 image:JunXian_JianShiMing_6"	,
					[7]	=	"set:JunXian_03 image:JunXian_JianShiMing_7"	,
					[8]	=	"set:JunXian_03 image:JunXian_JianShiMing_8"	,
					[9]	=	"set:JunXian_03 image:JunXian_JianShiMing_9"	,
					[10]	=	"set:JunXian_03 image:JunXian_JianShiMing_10"	,
					[11]	=	"set:JunXian_03 image:JunXian_JianShiMing_11"	,
					[12]	=	"set:JunXian_03 image:JunXian_JianShiMing_12"	,
					[13]	=	"set:JunXian_03 image:JunXian_JianShiMing_13"	,
					[14]	=	"set:JunXian_03 image:JunXian_JianShiMing_14"	,
					[15]	=	"set:JunXian_03 image:JunXian_JianShiMing_15"	,
					[16]	=	"set:JunXian_03 image:JunXian_JianShiMing_16"	,
					[17]	=	"set:JunXian_03 image:JunXian_JianShiMing_17"	,
					[18]	=	"set:JunXian_03 image:JunXian_JianShiMing_18"	,
					[19]	=	"set:JunXian_03 image:JunXian_JianShiMing_19"	,
					[20]	=	"set:JunXian_03 image:JunXian_JianShiMing_20"	,
	},

	[ 5 ] = {
					[0]	=	"set:JunXian_03 image:JunXian_JianMaBi_0"	,
					[1]	=	"set:JunXian_03 image:JunXian_JianMaBi_1"	,
					[2]	=	"set:JunXian_03 image:JunXian_JianMaBi_2"	,
					[3]	=	"set:JunXian_03 image:JunXian_JianMaBi_3"	,
					[4]	=	"set:JunXian_03 image:JunXian_JianMaBi_4"	,
					[5]	=	"set:JunXian_03 image:JunXian_JianMaBi_5"	,
					[6]	=	"set:JunXian_03 image:JunXian_JianMaBi_6"	,
					[7]	=	"set:JunXian_03 image:JunXian_JianMaBi_7"	,
					[8]	=	"set:JunXian_03 image:JunXian_JianMaBi_8"	,
					[9]	=	"set:JunXian_03 image:JunXian_JianMaBi_9"	,
					[10]	=	"set:JunXian_03 image:JunXian_JianMaBi_10"	,
					[11]	=	"set:JunXian_03 image:JunXian_JianMaBi_11"	,
					[12]	=	"set:JunXian_03 image:JunXian_JianMaBi_12"	,
					[13]	=	"set:JunXian_03 image:JunXian_JianMaBi_13"	,
					[14]	=	"set:JunXian_03 image:JunXian_JianMaBi_14"	,
					[15]	=	"set:JunXian_03 image:JunXian_JianMaBi_15"	,
					[16]	=	"set:JunXian_03 image:JunXian_JianMaBi_16"	,
					[17]	=	"set:JunXian_03 image:JunXian_JianMaBi_17"	,
					[18]	=	"set:JunXian_03 image:JunXian_JianMaBi_18"	,
					[19]	=	"set:JunXian_03 image:JunXian_JianMaBi_19"	,
					[20]	=	"set:JunXian_03 image:JunXian_JianMaBi_20"	,
	},

	[ 6 ] = {
					[0]	=	"set:JunXian_03 image:JunXian_JianFengXue_0"	,
					[1]	=	"set:JunXian_03 image:JunXian_JianFengXue_1"	,
					[2]	=	"set:JunXian_03 image:JunXian_JianFengXue_2"	,
					[3]	=	"set:JunXian_03 image:JunXian_JianFengXue_3"	,
					[4]	=	"set:JunXian_03 image:JunXian_JianFengXue_4"	,
					[5]	=	"set:JunXian_03 image:JunXian_JianFengXue_5"	,
					[6]	=	"set:JunXian_03 image:JunXian_JianFengXue_6"	,
					[7]	=	"set:JunXian_03 image:JunXian_JianFengXue_7"	,
					[8]	=	"set:JunXian_03 image:JunXian_JianFengXue_8"	,
					[9]	=	"set:JunXian_03 image:JunXian_JianFengXue_9"	,
					[10]	=	"set:JunXian_03 image:JunXian_JianFengXue_10"	,
					[11]	=	"set:JunXian_03 image:JunXian_JianFengXue_11"	,
					[12]	=	"set:JunXian_03 image:JunXian_JianFengXue_12"	,
					[13]	=	"set:JunXian_03 image:JunXian_JianFengXue_13"	,
					[14]	=	"set:JunXian_03 image:JunXian_JianFengXue_14"	,
					[15]	=	"set:JunXian_03 image:JunXian_JianFengXue_15"	,
					[16]	=	"set:JunXian_03 image:JunXian_JianFengXue_16"	,
					[17]	=	"set:JunXian_03 image:JunXian_JianFengXue_17"	,
					[18]	=	"set:JunXian_03 image:JunXian_JianFengXue_18"	,
					[19]	=	"set:JunXian_03 image:JunXian_JianFengXue_19"	,
					[20]	=	"set:JunXian_03 image:JunXian_JianFengXue_20"	,
	},

	[ 7 ] = {
					[0]	=	"set:JunXian_03 image:JunXian_JianHunShui_0"	,
					[1]	=	"set:JunXian_03 image:JunXian_JianHunShui_1"	,
					[2]	=	"set:JunXian_03 image:JunXian_JianHunShui_2"	,
					[3]	=	"set:JunXian_03 image:JunXian_JianHunShui_3"	,
					[4]	=	"set:JunXian_03 image:JunXian_JianHunShui_4"	,
					[5]	=	"set:JunXian_03 image:JunXian_JianHunShui_5"	,
					[6]	=	"set:JunXian_03 image:JunXian_JianHunShui_6"	,
					[7]	=	"set:JunXian_03 image:JunXian_JianHunShui_7"	,
					[8]	=	"set:JunXian_03 image:JunXian_JianHunShui_8"	,
					[9]	=	"set:JunXian_03 image:JunXian_JianHunShui_9"	,
					[10]	=	"set:JunXian_03 image:JunXian_JianHunShui_10"	,
					[11]	=	"set:JunXian_03 image:JunXian_JianHunShui_11"	,
					[12]	=	"set:JunXian_03 image:JunXian_JianHunShui_12"	,
					[13]	=	"set:JunXian_03 image:JunXian_JianHunShui_13"	,
					[14]	=	"set:JunXian_03 image:JunXian_JianHunShui_14"	,
					[15]	=	"set:JunXian_03 image:JunXian_JianHunShui_15"	,
					[16]	=	"set:JunXian_03 image:JunXian_JianHunShui_16"	,
					[17]	=	"set:JunXian_03 image:JunXian_JianHunShui_17"	,
					[18]	=	"set:JunXian_03 image:JunXian_JianHunShui_18"	,
					[19]	=	"set:JunXian_03 image:JunXian_JianHunShui_19"	,
					[20]	=	"set:JunXian_03 image:JunXian_JianHunShui_20"	,
	},
}

local g_CtrlMilitaryRankName
local g_CtrlJueWeiRankName
local g_CtrlJunXianExp
local g_CtrlJunXianHonour
local g_CtrlTotalEffectText
local g_CtrlTotalExAttrText
local g_CtrlJunXianComprehend
local g_CtrlJunXianComprehendBK
local g_CtrlJunXianComprehendIcon
local g_CtrlSubTable = {}

local g_CtrlEffectName = {}
local g_CtrlEffectImage = {}
local g_CtrlEffectButton = {}
local g_CtrlEffectAnimate = {}

local g_CtrlEquipButton
local g_CtrlEquipButton_LevelUp
local g_CtrlEquipAnimate_MaxLevel
local g_CtrlEquipBKImage
local g_CtrlEquipAnimate_LevelUp

---------------------------------------------------------------------------


--*********************************
-- PreLoad
--*********************************
function SelfJunXian_PreLoad()
	this : RegisterEvent( "OPEN_JUNXIAN_PAGE" );			-- ´ò¿ª½çÃæ
	this : RegisterEvent( "UPDATE_SHOWRANKNAME" );			-- ¾üÏÎ°å
	this : RegisterEvent( "UPDATA_MILITARYEXP" );			-- ¾ü¹¦¾­ÑéÖµ
	this : RegisterEvent( "UPDATA_MILITARYEXCHANGEVALUE" );	-- ¾ü¹¦¶Ò»»Öµ
	this : RegisterEvent( "UPDATA_COMPREHEND" );			-- ÁìÎòÖµ
	this : RegisterEvent( "UPDATA_MILITARYXIUWEI" );		-- ¾üÏÎÐÞÎªÖµ
	this : RegisterEvent( "UPDATE_MILITARYEFFES" );			-- ¾üÏÎÐ§¹û
	this : RegisterEvent( "ADJEST_UI_POS" );				-- ´°¿Ú¸Ä±ä
	this : RegisterEvent( "VIEW_RESOLUTION_CHANGED" );		-- ´°¿Ú¸Ä±ä
	this : RegisterEvent( "HIDE_ON_SCENE_TRANSED" );			-- Àë¿ª³¡¾°

	this:RegisterEvent("REFRESH_EQUIP");
	this:RegisterEvent("UPDATE_NOBILITY_LV")
	this:RegisterEvent("HXY_LEVELUP_ANIMATION")
	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK");		--Éý¼¶

	this:RegisterEvent("TOGGLE_UPDATE_INFANT"); --×ÓÅ®ÓÐ±ä»¯ Ë¢ÐÂ°´Å¥×´Ì¬

	this:RegisterEvent("FINISH_MISSION");
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)
	this:RegisterEvent("UPDATE_TOY_TIP", false)
end


--*********************************
-- OnLoad
--*********************************
function SelfJunXian_OnLoad()

	--¾üÏÎÃû³Æ(ÏÀÎ»µÈ¼¶)
	g_CtrlMilitaryRankName = SelfJunXian_Frame_Part_text003
	--µ±Ç°¾ôÎ»
	g_CtrlJueWeiRankName = SelfJunXian_Frame_Part_text004
	--¾ü¹¦¾­ÑéÖµ(ºÀÏÀ¾­ÑéÖµ)
	g_CtrlJunXianExp = SelfJunXian_Frame_Part_text005
	--¾üÏÎÈÙÓþÖµ(ºÀÏÀÈÙÓþÖµ)
	g_CtrlJunXianHonour = SelfJunXian_Frame_Part_text006

	g_CtrlTotalEffectText = SelfJunXian_Frame_Part_New_text002
	g_CtrlTotalExAttrText = SelfJunXian_Frame_Part_text002

	--ÐÞÎªÖµ(¹¦Ñ«Öµ)
	g_CtrlJunXianComprehend = SelfJunXian_Frame_Part_text007
	g_CtrlJunXianComprehendBK = SelfJunXian_Frame_Part_text007_Bk
	g_CtrlJunXianComprehendIcon = SelfJunXian_Frame_Part_text007_Icon

	--×Ó±êÇ©Ò³
	g_CtrlSubTable = {
		Equip = SelfJunXian_SelfEquip,
		Data = SelfJunXian_SelfData,
		Pet = SelfJunXian_Pet,
		Infant = SelfJunXian_Infant,
		Wuhun = SelfJunXian_Wuhun,
		Xiulian = SelfJunXian_Xiulian,
		Miji = SelfJunXian_Miji,
		ZhenYuan = SelfJunXian_ZhenYuan,
		JingMai = SelfJunXian_JingMai,
		ShenDing = SelfJunXian_ShenDing,
		JunXian = SelfJunXian_JunXian,
		Ride = SelfJunXian_Ride,
		OtherInfo = SelfJunXian_OtherInfo
	}

	g_CtrlEffectName[1] =	SelfJunXian_Frame_Btn_text1
	g_CtrlEffectName[2] =	SelfJunXian_Frame_Btn_text2
	g_CtrlEffectName[3] =	SelfJunXian_Frame_Btn_text3
	g_CtrlEffectName[4] =	SelfJunXian_Frame_Btn_text4
	g_CtrlEffectName[5] =	SelfJunXian_Frame_Btn_text5
	g_CtrlEffectName[6] =	SelfJunXian_Frame_Btn_text6
	g_CtrlEffectName[7] =	SelfJunXian_Frame_Btn_text7

	g_CtrlEffectImage[1] =	SelfJunXian_Frame_Part_Bk1_Icon1
	g_CtrlEffectImage[2] =	SelfJunXian_Frame_Part_Bk1_Icon2
	g_CtrlEffectImage[3] =	SelfJunXian_Frame_Part_Bk1_Icon3
	g_CtrlEffectImage[4] =	SelfJunXian_Frame_Part_Bk1_Icon4
	g_CtrlEffectImage[5] =	SelfJunXian_Frame_Part_Bk1_Icon5
	g_CtrlEffectImage[6] =	SelfJunXian_Frame_Part_Bk1_Icon6
	g_CtrlEffectImage[7] =	SelfJunXian_Frame_Part_Bk1_Icon7

	g_CtrlEffectButton[1] =	SelfJunXian_Frame_Btn_1
	g_CtrlEffectButton[2] =	SelfJunXian_Frame_Btn_2
	g_CtrlEffectButton[3] =	SelfJunXian_Frame_Btn_3
	g_CtrlEffectButton[4] =	SelfJunXian_Frame_Btn_4
	g_CtrlEffectButton[5] =	SelfJunXian_Frame_Btn_5
	g_CtrlEffectButton[6] =	SelfJunXian_Frame_Btn_6
	g_CtrlEffectButton[7] =	SelfJunXian_Frame_Btn_7

	g_CtrlEffectAnimate[1]	=	SelfJunXian_Frame_Part_Bk1_Flash1
	g_CtrlEffectAnimate[2]	=	SelfJunXian_Frame_Part_Bk1_Flash2
	g_CtrlEffectAnimate[3]	=	SelfJunXian_Frame_Part_Bk1_Flash3
	g_CtrlEffectAnimate[4]	=	SelfJunXian_Frame_Part_Bk1_Flash4
	g_CtrlEffectAnimate[5]	=	SelfJunXian_Frame_Part_Bk1_Flash5
	g_CtrlEffectAnimate[6]	=	SelfJunXian_Frame_Part_Bk1_Flash6
	g_CtrlEffectAnimate[7]	=	SelfJunXian_Frame_Part_Bk1_Flash7


	g_CtrlEquipButton = SelfJunXian_Frame_Part_Bk8_Icon
	g_CtrlEquipButton_LevelUp = SelfJunXian_Frame_Part_Bk8_Btn
	g_CtrlEquipAnimate_MaxLevel = SelfJunXian_Frame_Part_Bk8_Flash
	g_CtrlEquipBKImage = SelfJunXian_Frame_Part_Bk8
	g_CtrlEquipAnimate_LevelUp = SelfJunXian_Frame_Part_Bk8_Flash_LevelUp

	-- ³õÊ¼»¯Î»ÖÃ
	g_SelfJunXian_Frame_UnifiedXPosition = SelfJunXian_Frame:GetProperty( "UnifiedXPosition" );
	g_SelfJunXian_Frame_UnifiedYPosition = SelfJunXian_Frame:GetProperty( "UnifiedYPosition" );
end


--*********************************
-- OnEvent
--*********************************
function SelfJunXian_OnEvent(event)

	if ( event == "UPDATE_WILLGET_MISSION_TRACK" ) or (event=="TOGGLE_UPDATE_INFANT") or (event == "FINISH_MISSION") then
		local nLevel =Player:GetLevel()
		SelfJunXian_Refresh_Page_Button(nLevel)
	end
	if ( event == "OPEN_JUNXIAN_PAGE" ) then
		local nCurTime = tonumber( DataPool:GetServerDayTime() );
		local selfZoneWorldID = DataPool:GetSelfZoneWorldID();
		if ( selfZoneWorldID == 9015 or selfZoneWorldID == 9031 or selfZoneWorldID == 104 ) then
			if ( nCurTime >= g_LongMenMatchTestBeginTime and nCurTime <= g_LongMenMatchTestEndTime ) then
				PushDebugMessage( "#{KFCSS_141110_24}" );
				return
			end
		else
			if ( nCurTime >= g_MatchTestBeginTime and nCurTime <= g_MatchTestEndTime ) then
				PushDebugMessage( "#{KFCSS_141110_18}" );
				return
			end
		end
		-- Î»ÖÃ
		local nUIPos = Variable:GetVariable( "SelfUnionPos" );
		SelfJunXian_Frame:SetProperty( "UnifiedPosition", nUIPos );

		-- ¸üÐÂÊý¾Ý
		SelfJunXian_OnUpdateJunxianUI()
		g_CtrlEquipAnimate_LevelUp:Hide()
		-- ÏÔÊ¾UI
		this:Show();
		local nLevel =Player:GetLevel()
		SelfJunXian_Refresh_Page_Button(nLevel)
	elseif ( event == "UPDATE_SHOWRANKNAME" and arg0 == "player" ) then
	--	if ( this:IsVisible() ) then
	--		SelfJunXian_OnUpdateJunxianUI();
	--	end
	elseif ( event == "UPDATA_MILITARYEXP" and arg0 == "player" ) then
		if ( this:IsVisible() ) then
			SelfJunXian_OnUpdateJunxianUI();
		end
	elseif ( event == "UPDATA_MILITARYEXCHANGEVALUE"
			or event == "UPDATA_COMPREHEND"
			or event == "UPDATA_MILITARYXIUWEI" ) then
		if ( this:IsVisible() ) then
			SelfJunXian_OnUpdateJunxianUI();
		end
	elseif ( event == "UPDATE_MILITARYEFFES" ) then
		if ( this:IsVisible() ) then
			SelfJunXian_OnUpdateJunxianUI();
			local nEffectLvl = tonumber( arg0 );
			if ( nEffectLvl > 0 ) then
				-- ÉèÖÃ¶¨Ê±Æ÷
				SetTimer( "SelfJunXian", "SelfJunXian_StopAnimation()", 5000 );	-- 5secÍ£
			end
		end
	elseif ( event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" ) then
		SelfJunXian_Frame:SetProperty( "UnifiedXPosition", g_SelfJunXian_Frame_UnifiedXPosition );
		SelfJunXian_Frame:SetProperty( "UnifiedYPosition", g_SelfJunXian_Frame_UnifiedYPosition );
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		this:Hide();

	elseif( event == "REFRESH_EQUIP" and this:IsVisible() ) then
		SelfJunXian_OnUpdateJunxianUI()
	elseif( event == "UPDATE_NOBILITY_LV" and arg0 == "player"  ) then
		if ( this:IsVisible() ) then
			SelfJunXian_OnUpdateJunxianUI()
		end
	elseif event == "HXY_LEVELUP_ANIMATION" and this:IsVisible()  then

		g_CtrlEquipAnimate_LevelUp:Show()
		g_CtrlEquipAnimate_LevelUp:Play(true)
	elseif(event == "MARTIAL_UPDATE" or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		SelfJunXian_RefreshWuYiTip()
	end
	
	if event == "UPDATE_TOY_TIP" then
		SelfJunXian_RefreshOtherInfoTip()
	end
end


--*********************************
-- Çå¿Õ¿Ø¼þ
--*********************************
function SelfJunXian_CleanupUIControls()

	--¾üÏÎÃû³Æ(ÏÀÎ»µÈ¼¶)
	g_CtrlMilitaryRankName:SetText( "" )
	g_CtrlMilitaryRankName:SetToolTip("#{HXYSJ_141031_197}")
	--µ±Ç°¾ôÎ»
	g_CtrlJueWeiRankName:SetText("")
	--¾ü¹¦¾­ÑéÖµ(ºÀÏÀ¾­ÑéÖµ)
	g_CtrlJunXianExp:SetText( "" )
	--¾üÏÎÈÙÓþÖµ(ºÀÏÀÈÙÓþÖµ)
	g_CtrlJunXianHonour:SetText( "" )
	-- ÊôÐÔÇøÓò
	g_CtrlTotalEffectText:SetText( "" )
	g_CtrlTotalExAttrText:SetText( "" )

	--ÐÞÎªÖµ(¹¦Ñ«Öµ)
	g_CtrlJunXianComprehend:SetText( "0" )


	for i = 1 , 7 do

		g_CtrlEffectName[ i ]:SetProperty( "Image", g_EffectLevelImage[ i ][ 0 ] )
		g_CtrlEffectImage[ i ]:SetProperty( "Image", g_EffectImage.unactive[ i ] )
		g_CtrlEffectImage[i]:SetToolTip("#{HXYSJ_141031_76}")
		g_CtrlEffectButton[i]:Hide()
		g_CtrlEffectAnimate[i]:Hide()

	end

	SelfJunXian_Equip_Mask:Hide()
	g_CtrlEquipButton:SetActionItem(-1)
	g_CtrlEquipButton_LevelUp:Hide()
	g_CtrlEquipBKImage:SetProperty( "Image", g_EquipBkImage[0] )
	g_CtrlEquipAnimate_MaxLevel:Hide()

	-- ×Ó±êÇ©Ò³
	SelfJunXian_OnUpdateSubTableUI()
end

--*********************************
-- ×Ó±êÇ©Ò³
--*********************************
function SelfJunXian_OnUpdateSubTableUI()
	-- ×Ó±êÇ©Ò³
	g_CtrlSubTable.Equip:SetCheck( 0 );
	g_CtrlSubTable.Data:SetCheck( 0 );
	g_CtrlSubTable.Pet:SetCheck( 0 );
	g_CtrlSubTable.Infant:SetCheck( 0 );
	g_CtrlSubTable.Wuhun:SetCheck( 0 );
	g_CtrlSubTable.Xiulian:SetCheck( 0 );
	g_CtrlSubTable.Miji:SetCheck( 0 );
	g_CtrlSubTable.ZhenYuan:SetCheck( 0 );
	g_CtrlSubTable.JingMai:SetCheck( 0 );
	g_CtrlSubTable.ShenDing:SetCheck( 0 );
	g_CtrlSubTable.JunXian:SetCheck( 1 );
	g_CtrlSubTable.Ride:SetCheck( 0 );
	g_CtrlSubTable.OtherInfo:SetCheck( 0 );
end


--*********************************
-- ¸üÐÂ¾üÏÎ½çÃæ
--*********************************
function SelfJunXian_OnUpdateJunxianUI()
	--Çå¿Õ¿Ø¼þ
	SelfJunXian_CleanupUIControls()

	--¾üÏÎÃû³Æ(ÏÀÎ»µÈ¼¶)
	local nRankLvl = SelfJunXian_GetMilitaryRankLvl();
	if nRankLvl and nRankLvl > 0 then
		local szName = GetMilitaryRankName(nRankLvl)
		strTemp = ScriptGlobal_Format("#{HXYSJ_141031_47}", tostring( szName) )

		g_CtrlMilitaryRankName:SetText( strTemp)

	else
		g_CtrlMilitaryRankName:SetText("#{HXYSJ_141031_48}")

	end

	--µ±Ç°¾ôÎ»
	local nJueWeiLevel = Player:GetData( "NobilityLevel" )
	if nJueWeiLevel and nJueWeiLevel > 0 then
		local strJueWeiName = Lua_GetNobilityName(nJueWeiLevel)
		local strTemp = ScriptGlobal_Format("#{HXYSJ_141031_49}", tostring( strJueWeiName ))
		g_CtrlJueWeiRankName:SetText(strTemp)
		g_CtrlJueWeiRankName:SetToolTip("#{HXYSJ_141031_52}")
	else
		g_CtrlJueWeiRankName:SetText("#{HXYSJ_141031_50}")
		g_CtrlJueWeiRankName:SetToolTip("#{HXYSJ_141031_53}")
	end
	--¾ü¹¦¾­ÑéÖµ(ºÀÏÀ¾­ÑéÖµ)
	local nMaxMilitaryLvl = GetMaxMilitaryRankLevel();
	local nMilitaryExp = Player:GetData( "MILITARYEXP" );
	local nRankExpTop = GetMilitaryRankExpTop( nRankLvl )

	local strTemp = ScriptGlobal_Format("#{HXYSJ_141031_54}", tostring( nMilitaryExp ) ,tostring( nRankExpTop ))
	g_CtrlJunXianExp:SetText(strTemp);

	if ( nRankLvl < nMaxMilitaryLvl ) then
		strTemp = ScriptGlobal_Format("#{HXYSJ_141031_55}", tostring( nRankExpTop -  nMilitaryExp) )
		g_CtrlJunXianExp:SetToolTip( strTemp );
	else
		g_CtrlJunXianExp:SetToolTip( "#{HXYSJ_141031_56}" );
	end

	--¾üÏÎÈÙÓþÖµ(ºÀÏÀÈÙÓþÖµ)
	local nMilitaryValue = Player:GetData( "MILITARYEXCHANGE" );
	strTemp = ScriptGlobal_Format("#{HXYSJ_141031_57}", tostring( nMilitaryValue) )
	g_CtrlJunXianHonour:SetText(strTemp);
	g_CtrlJunXianHonour:SetToolTip( "#{HXYSJ_141031_58}" );

	--ÐÞÎªÖµ(¹¦Ñ«Öµ)
	local nComprehend = Player:GetData( "MILITARYXIUWEI" );
	g_CtrlJunXianComprehend:SetText( tostring( nComprehend ) )
	g_CtrlJunXianComprehend:SetToolTip( ScriptGlobal_Format( "#{HXYSJ_141031_90}", tostring( nComprehend ) ) )
	g_CtrlJunXianComprehendIcon:SetToolTip( ScriptGlobal_Format( "#{HXYSJ_141031_90}", tostring( nComprehend ) ) )
	g_CtrlJunXianComprehendBK:SetToolTip( ScriptGlobal_Format( "#{HXYSJ_141031_90}", tostring( nComprehend ) ) )

	g_CtrlTotalEffectText:SetText("#{HXYSJ_141031_61}")
	g_CtrlTotalExAttrText:SetText("#{HXYSJ_141031_61}")

	SelfJunXian_Equip_Mask:Hide()
	g_CtrlEquipButton:SetActionItem(-1)
	g_CtrlEquipButton_LevelUp:Hide()
	local ActionHXY = EnumAction(21,"equip")
	if ActionHXY and ActionHXY:GetID() ~= 0 then

		if  ActionHXY:GetEquipDur() < 0.1 then
			SelfJunXian_Equip_Mask:Show();
		else
			SelfJunXian_Equip_Mask:Hide();
		end

		local nEquipLevel = DataPool:Lua_GetHXYLevel(  )
		g_CtrlEquipButton:SetActionItem(ActionHXY:GetID())

		if nEquipLevel and nEquipLevel < 100 then
			g_CtrlEquipButton_LevelUp:Show()
		end

		if nEquipLevel and nEquipLevel >= 100 then
			g_CtrlEquipAnimate_MaxLevel:Show()
		end

		local nUpgradeCost = DataPool:Lua_GetHXYUpgradeCost(  )
		strTemp =  ScriptGlobal_Format( "#{HXYSJ_141031_60}", tostring(nUpgradeCost) )
		g_CtrlEquipButton_LevelUp:SetToolTip(strTemp)

		local nEquipGrade = DataPool:Lua_GetHXYGrade()
		if nEquipGrade ~= nil and g_EquipBkImage[nEquipGrade] ~= nil then
			g_CtrlEquipBKImage:SetProperty("Image" , g_EquipBkImage[nEquipGrade] )
		end

		local nEffectStr = ""
		local nExAttrStr = ""
		local nIsAnyEffectActive = 0
		for	i = 1, 7 do

			local nIndex , iEffectLevel, iCost , iNeedHXYLevel , iValue = DataPool:Lua_GetHXYEffect( i - 1 )

			if nIndex ~= nil then

				if iEffectLevel == 0 then  --Ã»¼¤»î
					g_CtrlEffectImage[ i ]:SetProperty( "Image", g_EffectImage.unactive[ i ] )
					g_CtrlEffectButton[ i ]:Show()

					strTemp =  ScriptGlobal_Format( "#{HXYSJ_141031_77}", g_EffectImageTipName[i] )
					g_CtrlEffectImage[ i ]:SetToolTip(strTemp)

					if iCost > nComprehend then		--¹¦Ñ«Öµ²»¹»¼¤»î
						strTemp =  ScriptGlobal_Format( "#{HXYSJ_141031_86}", tostring(iCost).."#-65" )
						g_CtrlEffectButton[i]:SetToolTip(strTemp)
						g_CtrlEffectButton[i]:SetProperty("NormalImage" , g_LevelUpButtonImage.DisabledImage)
						g_CtrlEffectButton[i]:SetProperty("HoverImage" , g_LevelUpButtonImage.DisabledImage)
						g_CtrlEffectButton[i]:SetProperty("PushedImage" , g_LevelUpButtonImage.DisabledImage)
					else
						strTemp =  ScriptGlobal_Format( "#{HXYSJ_141031_88}", tostring(iCost).."#-65" )
						g_CtrlEffectButton[i]:SetToolTip(strTemp)
						g_CtrlEffectButton[i]:SetProperty("NormalImage" , g_LevelUpButtonImage.NormalImage)
						g_CtrlEffectButton[i]:SetProperty("HoverImage" , g_LevelUpButtonImage.HoverImage)
						g_CtrlEffectButton[i]:SetProperty("PushedImage" , g_LevelUpButtonImage.PushedImage)

					end
				else
					g_CtrlEffectImage[ i ]:SetProperty( "Image", g_EffectImage.active[ i ] )
					strTemp =  ScriptGlobal_Format( "#{HXYSJ_141031_78}", g_EffectImageTipName[i] ,  tostring(iEffectLevel) ,g_EffectImageTipName[i] , tostring(iValue))
					if nJueWeiLevel and nJueWeiLevel > 0 and Lua_IsInZBSScene()==0 then

						local nAddValueEffect = DataPool:Lua_GetHXYEffectRefixValue( i - 1 )
						if nAddValueEffect then
							strTemp =  ScriptGlobal_Format( "#{HXYSJ_141031_140}", g_EffectImageTipName[i] ,  tostring(iEffectLevel) ,g_EffectImageTipName[i] , tostring(iValue),tostring(nAddValueEffect))
						end
					end

					g_CtrlEffectImage[ i ]:SetToolTip(strTemp)

					strTemp =  ScriptGlobal_Format(g_EffectAttribInfo[i] , tostring(iValue))

					if nJueWeiLevel and nJueWeiLevel > 0 and Lua_IsInZBSScene()==0 then

						local nAddValueEffect = DataPool:Lua_GetHXYEffectRefixValue( i - 1 )
						if nAddValueEffect then
							strTemp =  ScriptGlobal_Format(g_EffectAttribInfoRefix[i] , tostring(iValue) , tostring(nAddValueEffect))
						end
					end

					nEffectStr = nEffectStr..strTemp.."#r"
					nIsAnyEffectActive = 1
					if iEffectLevel < 20 then

						g_CtrlEffectButton[ i ]:Show()

						if iCost > nComprehend then		--¹¦Ñ«Öµ²»¹»Éý¼¶
							strTemp =  ScriptGlobal_Format( "#{HXYSJ_141031_87}", tostring(iCost).."#-65" )
							g_CtrlEffectButton[i]:SetToolTip(strTemp)
							g_CtrlEffectButton[i]:SetProperty("NormalImage" , g_LevelUpButtonImage.DisabledImage)
							g_CtrlEffectButton[i]:SetProperty("HoverImage" , g_LevelUpButtonImage.DisabledImage)
							g_CtrlEffectButton[i]:SetProperty("PushedImage" , g_LevelUpButtonImage.DisabledImage)
						else
							strTemp =  ScriptGlobal_Format( "#{HXYSJ_141031_89}", tostring(iCost).."#-65" )
							g_CtrlEffectButton[i]:SetToolTip(strTemp)
							g_CtrlEffectButton[i]:SetProperty("NormalImage" , g_LevelUpButtonImage.NormalImage)
							g_CtrlEffectButton[i]:SetProperty("HoverImage" , g_LevelUpButtonImage.HoverImage)
							g_CtrlEffectButton[i]:SetProperty("PushedImage" , g_LevelUpButtonImage.PushedImage)

						end
					else
						g_CtrlEffectAnimate[ i ] : Show()
					end
				end
				g_CtrlEffectName[ i ]:SetProperty( "Image", g_EffectLevelImage[ i ][ iEffectLevel ] )
			end

			local strExAttr = DataPool:Lua_GetHXYExAttrInfo( i - 1 )
			if strExAttr then
				nExAttrStr = nExAttrStr.."#cfff263"..tostring(strExAttr)
			end

			if nJueWeiLevel and nJueWeiLevel > 0 then
				local nRefixValue = DataPool:Lua_GetHXYExAttrRefixValue( i - 1 )
				nExAttrStr = nExAttrStr.."#B(+"..tostring(nRefixValue)..")#r"
			else

				nExAttrStr = nExAttrStr.."#r"
			end

		end
		g_CtrlTotalExAttrText:SetText(nExAttrStr)

		if nIsAnyEffectActive > 0 then
			g_CtrlTotalEffectText:SetText(nEffectStr)
		else
			g_CtrlTotalEffectText:SetText("#{HXYSJ_141031_198}")
		end
	end

	SelfJunXian_UpdateGemContainer()

end

function SelfJunXian_EquipHXYLevelup()

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name( "HXY_LevelUp" )
		Set_XSCRIPT_ScriptID( 880006 )
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT();

end
--*********************************
-- »ñÈ¡¾üÏÎµÈ¼¶
--*********************************
function SelfJunXian_GetMilitaryRankLvl()
	local nRankLvl = 0;
	local nMaxMilitaryLvl = GetMaxMilitaryRankLevel();
	local nMilitaryExp = Player:GetData( "MILITARYEXP" );
	for i = 1, nMaxMilitaryLvl do
		local nExpPhase = GetMilitaryRankExpPhase( i );
		if ( nMilitaryExp >= nExpPhase ) then
			nRankLvl = i;
		end
	end

	return nRankLvl;
end


-----------------------------------------------------------------------------
------------------------------------ ÊÂ¼þ -----------------------------------
-----------------------------------------------------------------------------


--*********************************
-- Frame ÒÆ¶¯
--*********************************
function SelfJunXian_OnMoved()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
end


--*********************************
-- ¼¤»î/Éý¼¶
--*********************************
function SelfJunXian_EffectButton( aryIndex )
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID( 880006 )
		Set_XSCRIPT_Function_Name( "HXY_EffectLevelUp" )
		Set_XSCRIPT_Parameter( 0, aryIndex )
		Set_XSCRIPT_Parameter( 1 , 1)
		Set_XSCRIPT_ParamCount( 2 )
	Send_XSCRIPT()

end

function SelfJunXian_Equip_Clicked( buttonIn )
	local button = tonumber( buttonIn );
	if( button == 1 ) then
		g_CtrlEquipButton:DoAction();
	else
		g_CtrlEquipButton:DoSubAction();
	end

end

--*********************************
-- ²é¿´°ïÖú
--*********************************
function SelfJunXian_ShowHelp()
	OpenYBShopReference("#{HXYSJ_141031_92}")
end


--*********************************
-- ´ò¿ªËùÓÐ¾üÏÎ
--*********************************
function SelfJunXian_OpenAllJunXian()
	-- Ô¤ÀÀ½çÃæ
	PushEvent( "OPEN_ALLJUNXIAN_PAGE" );
end


--*********************************
-- ¹Ø±Õ°´Å¥
--*********************************
function SelfJunXian_CloseFunction()
	SelfJunXian_CleanupUIControls()
	this:Hide()
end


--*********************************
-- ¶¨Ê±Æ÷
--*********************************
function SelfJunXian_StopAnimation()

end


--*********************************
-- [×°±¸]±êÇ©
--*********************************
function SelfJunXian_SelfEquip_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	OpenEquip(1);
	this:Hide()
end


--*********************************
-- [×ÊÁÏ]±êÇ©
--*********************************
function SelfJunXian_SelfData_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	SystemSetup:OpenPrivatePage("self");
	this:Hide()
end


--*********************************
-- [ÕäÊÞ]±êÇ©
--*********************************
function SelfJunXian_Pet_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	TogglePetPage();
	this:Hide()
end


--*********************************
-- [×ÓÅ®]±êÇ©
--*********************************
function SelfJunXian_Infant_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	local bRet = Infant:ToggleInfantPage();
	if ( bRet == 1 ) then
		this:Hide()
	else
		SelfJunXian_OnUpdateSubTableUI();
	end
end


--*********************************
-- [Îä»ê]±êÇ©
--*********************************
function SelfJunXian_Wuhun_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	ToggleWuhunPage();
	this:Hide()
end


--*********************************
-- [ÐÞÁ¶]±êÇ©
--*********************************
function SelfJunXian_Xiulian_Switch()
	local nLevel = Player:GetData( "LEVEL" )
	if( nLevel >= 70 ) then
		Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
		XiuLianPage();
		this:Hide()
	else
		SelfJunXian_OnUpdateSubTableUI();
	    PushDebugMessage("#{XL_090707_62}")
	end
end


--*********************************
-- [ÃØ¼®]±êÇ©
--*********************************
function SelfJunXian_Miji_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	local bRet = OpenMijiPage();
	if ( bRet == 1 ) then
		this:Hide()
	else
		SelfJunXian_OnUpdateSubTableUI();
	end
end


--*********************************
-- [ÕæÔª]±êÇ©
--*********************************
function SelfJunXian_ZhenYuan_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	local bRet = Pneuma:ToggleZhenYuanPage();
	if ( bRet == 1 ) then
		this:Hide()
	else
		SelfJunXian_OnUpdateSubTableUI();
	end
end


--*********************************
-- [¾­Âö]±êÇ©
--*********************************
function SelfJunXian_JingMai_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	local nRet = OpenJingMaiPage();
	if ( nRet == 1 ) then
		this:Hide()
	else
		SelfJunXian_OnUpdateSubTableUI();
	end
end


--*********************************
-- [Éñ¶¦]±êÇ©
--*********************************
function SelfJunXian_ShenDing_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	local bRet = OpenShenDingPage();
	if ( bRet == 1 ) then
		this:Hide()
	else
		SelfJunXian_OnUpdateSubTableUI();
	end
end


--*********************************
-- [¾üÏÎ]±êÇ©
--*********************************
function SelfJunXian_JunXian_Page_Switch()
	-- ×Ó±êÇ©Ò³×´Ì¬
	SelfJunXian_OnUpdateSubTableUI();
end


--*********************************
-- [Æï³Ë]±êÇ©
--*********************************
function SelfJunXian_Ride_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	OpenRidePage();
	this:Hide()
end


--*********************************
-- [ÆäËû]±êÇ©
--*********************************
function SelfJunXian_Other_Info_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	OtherInfoPage();
	this:Hide()
end

function SelfJunXian_BaoShiCheck_Clicked()
	PushEvent( "GEM_CONTAINER_CHECK", 18, 0 )
end

--- ¸ù¾ÝÎïÆ·ÐòÁÐºÅÀ´»ñµÃÎïÆ·µÄÀàÐÍ
function SelfJunXian_GetGemTypeByIndex( itemTblIdx )
    if itemTblIdx == nil or itemTblIdx <= 0 then
        return -1
    end

    local tmpValue = math.mod( itemTblIdx, 100000 )
    local itemType = math.floor( tmpValue / 1000 )
    return itemType
end

function SelfJunXian_Can_SwitchGem(gem_con_index, equip_point)

    --- µÃµ½×°±¸ÉÏµÄ±¦Ê¯
    local equipTypeList = {}
    local isHaveEquip, gemIndex1, gemIndex2, gemIndex3, gemIndex4 = LifeAbility : SplitWearedEquipGem(equip_point)
    local gemIndexList  = {}
    gemIndexList[1] = gemIndex1
    gemIndexList[2] = gemIndex2
    gemIndexList[3] = gemIndex3
    gemIndexList[4] = gemIndex4
    if isHaveEquip == 1 then
        for i = 1, 4 do
            if gemIndexList[i] > 0 then
                equipTypeList[i] = SelfJunXian_GetGemTypeByIndex( gemIndexList[i] )
            else
                equipTypeList[i] = -1
            end
        end
    else
        --- Ã»ÓÐ×°±¸
        return 0
    end

    --- Æä´ÎµÃµ½×°±¸Î»ÉÏµÄ±¦Ê¯ÀàÐÍ
    local gemConTypeList  = { }
    local bHaveGemCon     = 0       --- ×°±¸Î»ÉÏÊÇ·ñÓÐ±¦Ê¯
    LifeAbility : GemContainer_Update()
    for i = 1, 4 do
        local nItemID, tmpGemType
        nItemID, _, tmpGemType = LifeAbility : GetGemContainer_Gem(gem_con_index, i - 1 )
        if nItemID ~= -1 then
            gemConTypeList[i] = tmpGemType
            bHaveGemCon       = 1
        else
            gemConTypeList[i] = -1
        end
    end
    if bHaveGemCon == 0 then
        return 0
    end

    --- ÅÐ¶Ï×°±¸Î»ÉÏµÄËùÓÐ±¦Ê¯¶ÔÓ¦µÄµ±Ç°×°±¸ÉÏµÄ¿×Î»ÊÇ·ñ¶¼´æÔÚ±¦Ê¯
    for i = 1, 4 do
        --- Èç¹û×°±¸Î»ÉÏÓÐ±¦Ê¯
        if gemConTypeList[i] > 0 then
            -- ÅÐ¶Ï×°±¸Î»ÉÏµÄËùÓÐ±¦Ê¯¶ÔÓ¦µÄµ±Ç°×°±¸ÉÏµÄ¿×Î»ÊÇ·ñ¶¼´æÔÚ±¦Ê¯
            if equipTypeList[i] <= 0 then
                return 0
            end
            equipTypeList[i] = gemConTypeList[i]
        end
    end

    --- ÅÐ¶Ï»¥»»ºó£¬µ±Ç°×°±¸Ç°Èý¿×ÊÇ·ñ»á³öÏÖÍ¬ÀàÐÍ±¦Ê¯
    if equipTypeList[1] > 0 then
        if ( equipTypeList[1] == equipTypeList[2] ) or ( equipTypeList[1] == equipTypeList[3] ) then
            return 0
        end
    end

    if equipTypeList[2] > 0 then
        if ( equipTypeList[1] == equipTypeList[2] ) or ( equipTypeList[2] == equipTypeList[3] ) then
            return 0
        end
    end

    if equipTypeList[3] > 0 then
        if ( equipTypeList[1] == equipTypeList[3] ) or ( equipTypeList[2] == equipTypeList[3] ) then
            return 0
        end
    end

    return 1
end

--- ¸üÐÂÒ»¼ü»»±¦Ê¯ÏÔÊ¾
function SelfJunXian_UpdateGemContainer( )

    --- µ±Íæ¼ÒÎ´Ñ§»áÍò±¦ËæÉí»¥»»Ê±£¬×°±¸Î»±¦Ê¯²é¿´°´Å¥Îª»ÒÌ¬
  local gemSwitchSkillID = 278

	if( Player:GetSkillInfo( gemSwitchSkillID, "learn") ) then
        SelfJunXian_Frame_Part_Bk8_BaoShiCheckBK : Hide()
	else
        SelfJunXian_Frame_Part_Bk8_red : Hide()
        SelfJunXian_Frame_Part_Bk8_green : Hide()
        SelfJunXian_Frame_Part_Bk8_BaoShiCheckBK : Show()
        return
	end

   local ret = SelfJunXian_Can_SwitchGem(17, 21)
   if ret == 1 then
       --- Õý³£Ì¬£ºÍæ¼ÒÑ§»áÍò±¦ËæÉí»¥»»£¬×°±¸Î»ÉÏ´æÔÚ×°±¸ÇÒËùÓÐ×°±¸Î»ÉÏµÄ±¦Ê¯¶¼¿ÉÒÔ½øÐÐ»¥»»Ê±
       SelfJunXian_Frame_Part_Bk8_green : Enable()
       SelfJunXian_Frame_Part_Bk8_green : Show()
       SelfJunXian_Frame_Part_Bk8_green : SetToolTip( "#{WBSS_120727_44}" )
       SelfJunXian_Frame_Part_Bk8_red   : Hide()
   else
       --- Òì³£Ì¬£ºÍæ¼ÒÑ§»áÍò±¦ËæÉí»¥»»£¬×°±¸Î»ÉÏ²»´æÔÚ×°±¸»ò·ÇËùÓÐ×°±¸Î»ÉÏµÄ±¦Ê¯¶¼¿ÉÒÔ½øÐÐ»¥»»Ê±
       SelfJunXian_Frame_Part_Bk8_red : Enable()
       SelfJunXian_Frame_Part_Bk8_red : Show()
       SelfJunXian_Frame_Part_Bk8_red : SetToolTip( "#{WBSS_120727_44}" )
       SelfJunXian_Frame_Part_Bk8_green : Hide()
   end
end

function SelfJunXian_OpenBaoJian()

	local nLevel =Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfJunXian_Frame:GetProperty("UnifiedPosition"), 1)
	Lua_OpenFiveElementsPage()

end

function SelfJunXian_Refresh_Page_Button( nLevel)

	--Éñ¶¦
	if ( nLevel < 15 ) then
		SelfJunXian_ShenDing:Disable()
		SelfJunXian_ShenDing_tips:Show()
	--	SelfJunXian_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		SelfJunXian_ShenDing:Enable()
		SelfJunXian_ShenDing_tips:Hide()
	end
	--×ÓÅ®
	local InfantCount = Infant:GetInfantCount();
	if ( nLevel < 50 ) or InfantCount<=0 then
		SelfJunXian_Infant:Disable()
		SelfJunXian_Infant_tips:Show()
	--	SelfJunXian_Infant:SetToolTip("#{RWYQ_150707_01}")
	else
		SelfJunXian_Infant:Enable()
		SelfJunXian_Infant_tips:Hide()
	end
	--Îä»ê
--	if ( nLevel < 65 ) then
--		SelfJunXian_Wuhun:Disable()
--		SelfJunXian_Wuhun_tips:Show()
	--	SelfJunXian_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		SelfJunXian_Wuhun:Enable()
		SelfJunXian_Wuhun_tips:Hide()
--	end
	--ÐÞÁ¶
	if ( nLevel < 70 ) then
		SelfJunXian_Xiulian:Disable()
		SelfJunXian_Xiulian_tips:Show()
	--	SelfJunXian_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		SelfJunXian_Xiulian:Enable()
		SelfJunXian_Xiulian_tips:Hide()
	end
	--ÃØ¼®
	local ret=DataPool:Lua_IsMissionHaveDone(1651)
	if ( nLevel < 75 ) or ret==0 then
		SelfJunXian_Miji:Disable()
		SelfJunXian_Miji_tips:Show()
	--	SelfJunXian_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		SelfJunXian_Miji:Enable()
		SelfJunXian_Miji_tips:Hide()
	end
	--ÕæÔª
	local ret=DataPool:Lua_IsMissionHaveDone(1600)
	if ( nLevel < 40 ) or ret==0 then
		SelfJunXian_ZhenYuan:Disable()
		SelfJunXian_ZhenYuan_tips:Show()
	--	SelfJunXian_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		SelfJunXian_ZhenYuan:Enable()
		SelfJunXian_ZhenYuan_tips:Hide()
	end
	--ÏÀÓ¡
	if ( nLevel < 85 ) then
		SelfJunXian_JunXian:Disable()
		SelfJunXian_JunXian_tips:Show()
--		SelfJunXian_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		SelfJunXian_JunXian:Enable()
		SelfJunXian_JunXian_tips:Hide()
	end
	--¾­Âö
	local ret=DataPool:Lua_IsMissionHaveDone(1554)
	if ( nLevel < 90 ) or ret==0  then
		SelfJunXian_JingMai:Disable()
		SelfJunXian_JingMai_tips:Show()
	--	SelfJunXian_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		SelfJunXian_JingMai:Enable()
		SelfJunXian_JingMai_tips:Hide()
	end

	if ( nLevel < 85 ) then
		SelfJunXian_BaoJian:Disable()
		SelfJunXian_BaoJian_tips:Show()
	else
		SelfJunXian_BaoJian:Enable()
		SelfJunXian_BaoJian_tips:Hide()
	end

	--ÎäÒâ
	if(MaritialSys:HasFinishWuYiMisson() == 1 and nLevel >= 85) then
		SelfJunXian_WuYi:Enable()
		SelfJunXian_WuYi_tips:Hide()
	else
		SelfJunXian_WuYi:Disable()
		SelfJunXian_WuYi_tips:Show()
	end
	SelfJunXian_RefreshWuYiTip()
	--¾ÅÐÇÉñÆ÷DIY¼¼ÄÜ
	if(DataPool:Lua_IsMissionHaveDone(1950) == 1) then
		SelfJunXian_ShenQi:Enable()
		SelfJunXian_ShenQi_tips:Hide()
	else
		SelfJunXian_ShenQi:Disable()
		SelfJunXian_ShenQi_tips:Show()
	end
	SelfJunXian_RefreshOtherInfoTip()
	
	if nLevel >= 85 and DataPool:Lua_IsMissionHaveDone(1564) == 1 then
		SelfJunXian_Armor:Enable()
		SelfJunXian_Armor_tips:Hide()
	else
		SelfJunXian_Armor:Disable()
		SelfJunXian_Armor_tips:Show()
	end
end

function SelfJunXian_OpenWuYi()
	local nLevel =Player:GetLevel()
	if(MaritialSys:HasFinishWuYiMisson() ~= 1 or nLevel < 85) then
		PushDebugMessage("Chßa m· H® Th¯ng Võ Ý")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfJunXian_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("MARTIAL_SHOWWUYI")
end

-- ¾ÅÐÇÉñÆ÷DIY¼¼ÄÜ
function SelfJunXian_OpenShenQi()
	local nLevel =Player:GetLevel()
	if(DataPool:Lua_IsMissionHaveDone(1950) ~= 1) then
		PushDebugMessage("#{JXSQ_170804_85}")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfJunXian_Frame:GetProperty("UnifiedPosition"), 1);
	--PushEvent("SUPERWEAPONDIYSKILL_OPENUI")	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function SelfJunXian_RefreshWuYiTip()
	local nMonsterNum,nReward = MaritialSys:GetLastDayMonster()
	local nLastTip = MaritialSys:GetLastDayMonsterTip()
	if(MaritialSys:HasFinishWuYiMisson() == 1 and nMonsterNum > 0 and nLastTip == 1) then
		SelfJunXian_WuYi_Buttontips:Show()
	else
		SelfJunXian_WuYi_Buttontips:Hide()
	end
end

function SelfJunXian_RefreshOtherInfoTip()
	local flag = 0
	if Exterior:LuaFnIsHaveToyShowTip() == 1 then
		flag = 1
	end
	
	if flag == 1 then
		SelfJunXian_OtherInfo_ButtonTips:Show()
	else
		SelfJunXian_OtherInfo_ButtonTips:Hide()
	end
end

--ÄÚ¼×
function SelfJunXian_Armor_Page_Switch()
	local nLevel = Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{NJBZ_220816_13}")
		return
	end
	
	if DataPool:Lua_IsMissionHaveDone(1564) ~= 1 then
		PushDebugMessage("#{NJBZ_220816_14}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfJunXian_Frame:GetProperty("UnifiedPosition"), 1)
	LuaFnOpenUnderArmour("self")
end

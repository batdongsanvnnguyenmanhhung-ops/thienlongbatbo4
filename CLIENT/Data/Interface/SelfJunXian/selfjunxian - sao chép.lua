--hào hi®p ¤n
--2019-11-8 15: 38: 06  Tiêu Dao TØ nguyên sang
local g_SelfJunXian_Frame_UnifiedXPosition = 0;			-- ????X
local g_SelfJunXian_Frame_UnifiedYPosition = 0;			-- ????Y
local g_EffectName = {
	[ 1 ] = "#{JXJW_140922_12}",	-- ??
	[ 2 ] = "#{JXJW_140922_14}",	-- ??
	[ 3 ] = "#{JXJW_140922_13}",	-- ??
	[ 4 ] = "#{JXJW_140922_11}",	-- ??
	[ 5 ] = "#{JXJW_140922_16}",	-- ??
	[ 6 ] = "#{JXJW_140922_17}",	-- ??
	[ 7 ] = "#{JXJW_140922_15}",	-- ??
};

local g_EffectImageTipName = {

	[ 1 ] = "#{HXYSJ_141031_79}",	-- ??
	[ 2 ] = "#{HXYSJ_141031_80}",	-- ??
	[ 3 ] = "#{HXYSJ_141031_81}",	-- ??
	[ 4 ] = "#{HXYSJ_141031_82}",	-- ??
	[ 5 ] = "#{HXYSJ_141031_83}",	-- ??
	[ 6 ] = "#{HXYSJ_141031_84}",	-- ??
	[ 7 ] = "#{HXYSJ_141031_85}",	-- ??
}

local g_EffectAttribInfo = {
	[ 1 ] = "#cfff263s· ch¸u tän công th¶i gian giäm b¾t%sgiây",		-- ??
	[ 2 ] = "#cfff263s· thø phong ¤n th¶i gian giäm b¾t%sgiây",		-- ??
	[ 3 ] = "#cfff263s· ch¸u Vi Kh¯n th¶i gian giäm b¾t%sgiây",		-- ??
	[ 4 ] = "#cfff263s· ch¸u Th¤t Minh th¶i gian giäm b¾t%sgiây",		-- ??
	[ 5 ] = "#cfff263s· ch¸u Tê Li®t th¶i gian giäm b¾t%sgiây",		-- ??
	[ 6 ] = "#cfff263s· thø phong huy®t th¶i gian giäm b¾t%sgiây",		-- ??
	[ 7 ] = "#cfff263s· ch¸u mê man th¶i gian giäm b¾t%sgiây",		-- ??
}

local g_EffectAttribInfoRefix = {
	[ 1 ] = "#cfff263s· ch¸u tän công th¶i gian giäm b¾t%s#H(+%s)#cfff263giây",		-- ??
	[ 2 ] = "#cfff263s· thø phong ¤n th¶i gian giäm b¾t%s#H(+%s)#cfff263giây",		-- ??
	[ 3 ] = "#cfff263s· ch¸u Vi Kh¯n th¶i gian giäm b¾t%s#H(+%s)#cfff263giây",		-- ??
	[ 4 ] = "#cfff263s· ch¸u Th¤t Minh th¶i gian giäm b¾t%s#H(+%s)#cfff263giây",		-- ??
	[ 5 ] = "#cfff263s· ch¸u Tê Li®t th¶i gian giäm b¾t%s#H(+%s)#cfff263giây",		-- ??
	[ 6 ] = "#cfff263s· thø phong huy®t th¶i gian giäm b¾t%s#H(+%s)#cfff263giây",		-- ??
	[ 7 ] = "#cfff263s· ch¸u mê man th¶i gian giäm b¾t%s#H(+%s)#cfff263giây",		-- ??
}

local g_EffectImage = {

	active = {
					[ 1 ] = "set:JunXian_02 image:JunXian_JianSanGong_Light",		--??
					[ 2 ] = "set:JunXian_02 image:JunXian_JianFengYin_Light",		--??
					[ 3 ] = "set:JunXian_02 image:JunXian_JianWeiKun_Light",		--??
					[ 4 ] = "set:JunXian_02 image:JunXian_JianShiMing_Light",		--??
					[ 5 ] = "set:JunXian_02 image:JunXian_JianMaBi_Light",			--??
					[ 6 ] = "set:JunXian_02 image:JunXian_JianFengXue_Light",		--??
					[ 7 ] = "set:JunXian_02 image:JunXian_JianHunShui_Light",		--??
	} ,

	unactive = {
					[ 1 ] = "set:JunXian_02 image:JunXian_JianSanGong_Dark",	-- ??
					[ 2 ] = "set:JunXian_02 image:JunXian_JianFengYin_Dark",	-- ??
					[ 3 ] = "set:JunXian_02 image:JunXian_JianWeiKun_Dark",	-- ??
					[ 4 ] = "set:JunXian_02 image:JunXian_JianShiMing_Dark",	-- ??
					[ 5 ] = "set:JunXian_02 image:JunXian_JianMaBi_Dark",		-- ??
					[ 6 ] = "set:JunXian_02 image:JunXian_JianFengXue_Dark",	-- ??
					[ 7 ] = "set:JunXian_02 image:JunXian_JianHunShui_Dark",	-- ??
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
local HXY_EffectTime = {"0.1","0.2","0.3","0.4","0.5","0.6","0.7","0.8","0.9","1.0","1.1","1.2","1.3","1.4","1.5","1.6","1.7","1.8","1.9","2.0"}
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
local nData = ""
local g_CtrlEffectName = {}
local g_CtrlEffectImage = {}
local g_CtrlEffectButton = {}
local g_CtrlEffectAnimate = {}
nDataH = {}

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
	this : RegisterEvent( "UI_COMMAND" );			-- ????
	this : RegisterEvent( "UPDATE_SHOWRANKNAME" );			-- ???
	this : RegisterEvent( "UPDATA_MILITARYEXP" );			-- ?????
	this : RegisterEvent( "UPDATA_MILITARYEXCHANGEVALUE" );	-- ??
	this : RegisterEvent( "UPDATA_COMPREHEND" );			-- ???
	this : RegisterEvent( "UPDATA_MILITARYXIUWEI" );		-- ?????
	this : RegisterEvent( "UPDATE_MILITARYEFFES" );			-- ????
	this : RegisterEvent( "ADJEST_UI_POS" );				-- ????
	this : RegisterEvent( "VIEW_RESOLUTION_CHANGED" );		-- ????
	this : RegisterEvent( "HIDE_ON_SCENE_TRANSED" );			-- ????

	this:RegisterEvent("REFRESH_EQUIP");
	this:RegisterEvent("UPDATE_NOBILITY_LV")
	this:RegisterEvent("HXY_LEVELUP_ANIMATION")
	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK");		--??

	this:RegisterEvent("TOGGLE_UPDATE_INFANT"); --????? ??????

	this:RegisterEvent("FINISH_MISSION");
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)
end


--*********************************
-- OnLoad
--*********************************
function SelfJunXian_OnLoad()

	--quân hàm tên (hi®p v¸ c¤p b§c)
	g_CtrlMilitaryRankName = SelfJunXian_Frame_Part_text003
	--trß¾c m£t tß¾c v¸
	g_CtrlJueWeiRankName = SelfJunXian_Frame_Part_text004
	--quân công kinh nghi®m giá tr¸ (hào hi®p kinh nghi®m giá tr¸)
	g_CtrlJunXianExp = SelfJunXian_Frame_Part_text005
	--quân hàm vinh dñ giá tr¸ (hào hi®p vinh dñ giá tr¸)
	g_CtrlJunXianHonour = SelfJunXian_Frame_Part_text006

	g_CtrlTotalEffectText = SelfJunXian_Frame_Part_New_text002
	g_CtrlTotalExAttrText = SelfJunXian_Frame_Part_text002

	--tu vi giá tr¸ (công huân giá tr¸)
	g_CtrlJunXianComprehend = SelfJunXian_Frame_Part_text007
	g_CtrlJunXianComprehendBK = SelfJunXian_Frame_Part_text007_Bk
	g_CtrlJunXianComprehendIcon = SelfJunXian_Frame_Part_text007_Icon

	--tØ nhãn trang
	g_CtrlSubTable = {
		Equip = SelfJunXian_SelfEquip,
		Data = SelfJunXian_SelfData,
		Pet = SelfJunXian_Pet,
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

	nDataH[1] = SelfJunXian_Frame_Part_Bk8_Icon
	g_CtrlEquipButton = SelfJunXian_Frame_Part_Bk8_Icon
	g_CtrlEquipButton_LevelUp = SelfJunXian_Frame_Part_Bk8_Btn
	g_CtrlEquipAnimate_MaxLevel = SelfJunXian_Frame_Part_Bk8_Flash
	g_CtrlEquipBKImage = SelfJunXian_Frame_Part_Bk8
	g_CtrlEquipAnimate_LevelUp = SelfJunXian_Frame_Part_Bk8_Flash_LevelUp

	-- m¾i b¡t ð¥u hoá v¸ trí
	g_SelfJunXian_Frame_UnifiedXPosition = SelfJunXian_Frame:GetProperty( "UnifiedXPosition" );
	g_SelfJunXian_Frame_UnifiedYPosition = SelfJunXian_Frame:GetProperty( "UnifiedYPosition" );
end


--*********************************
-- OnEvent
--*********************************
function SelfJunXian_OnEvent(event)

	if ( event == "UPDATE_WILLGET_MISSION_TRACK" ) or (event=="TOGGLE_UPDATE_INFANT") or (event == "FINISH_MISSION") then
		local nLevel =Player:GetData("LEVEL")
		SelfJunXian_Refresh_Page_Button(nLevel)
	end
	if ( event == "UI_COMMAND" and arg0 == "1000000128") then
		-- v¸ trí
		local nUIPos = Variable:GetVariable( "SelfUnionPos" );
		SelfJunXian_Frame:SetProperty( "UnifiedPosition", nUIPos );
		
		-- ð±i m¾i s¯ li®u
		SelfJunXian_OnUpdateJunxianUI()
		g_CtrlEquipAnimate_LevelUp:Hide()
		-- bi¬u hi®n UI
		this:Show();
		local nLevel =Player:GetData("LEVEL")
		SelfJunXian_Refresh_Page_Button(nLevel)
	elseif ( event == "UI_COMMAND" and arg0 == "1000000130") then
		if ( this:IsVisible() ) then
			SelfJunXian_OnUpdateJunxianUI();
		end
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
				-- thiªt trí ðúng gi¶ khí
				SetTimer( "SelfJunXian", "SelfJunXian_StopAnimation()", 5000 );	-- 5sec?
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
end


--*********************************
-- thanh Không kh±ng ki®n
--*********************************
function SelfJunXian_CleanupUIControls()

	--quân hàm tên (hi®p v¸ c¤p b§c)
	g_CtrlMilitaryRankName:SetText( "" )
	g_CtrlMilitaryRankName:SetToolTip("#{HXYSJ_141031_197}")
	--trß¾c m£t tß¾c v¸
	g_CtrlJueWeiRankName:SetText("")
	--quân công kinh nghi®m giá tr¸ (hào hi®p kinh nghi®m giá tr¸)
	g_CtrlJunXianExp:SetText( "" )
	--quân hàm vinh dñ giá tr¸ (hào hi®p vinh dñ giá tr¸)
	g_CtrlJunXianHonour:SetText( "" )
	-- thuµc tính khu vñc
	g_CtrlTotalEffectText:SetText( "" )
	g_CtrlTotalExAttrText:SetText( "" )

	--tu vi giá tr¸ (công huân giá tr¸)
	g_CtrlJunXianComprehend:SetText( "0" )


	for i = 1 , 7 do

		g_CtrlEffectName[ i ]:SetProperty( "Image", g_EffectLevelImage[ i ][ 0 ] )
		g_CtrlEffectImage[ i ]:SetProperty( "Image", g_EffectImage.unactive[ i ] )
		g_CtrlEffectImage[i]:SetToolTip("#{HXYSJ_141031_76}")
		g_CtrlEffectButton[i]:Hide()
		g_CtrlEffectAnimate[i]:Hide()

	end

	SelfJunXian_Equip_Mask:Hide()
	nDataH[1]:SetActionItem(-1)
	g_CtrlEquipButton_LevelUp:Hide()
	g_CtrlEquipBKImage:SetProperty( "Image", g_EquipBkImage[0] )
	g_CtrlEquipAnimate_MaxLevel:Hide()

	-- tØ nhãn trang
	SelfJunXian_OnUpdateSubTableUI()
end

--*********************************
-- tØ nhãn trang
--*********************************
function SelfJunXian_OnUpdateSubTableUI()
	-- tØ nhãn trang
	g_CtrlSubTable.Equip:SetCheck( 0 );
	g_CtrlSubTable.Data:SetCheck( 0 );
	g_CtrlSubTable.Pet:SetCheck( 0 );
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
-- ð±i m¾i quân hàm m£t biên
--*********************************
function SelfJunXian_OnUpdateJunxianUI()
	--thanh Không kh±ng ki®n
	SelfJunXian_CleanupUIControls()
	nData = Get_XParam_STR(0)
	--quân hàm tên (hi®p v¸ c¤p b§c)
	local nRankLvl = DataPool:SelfJunXian_GetMilitaryRankLvl()
	if nRankLvl and nRankLvl > 0 then
		local szName = "Hi®p danh"--GetMilitaryRankName(nRankLvl)
		strTemp = string.format("#cfff263trß¾c m£t hi®p danh: %s", tostring( szName) )

		g_CtrlMilitaryRankName:SetText( strTemp)

	else
		g_CtrlMilitaryRankName:SetText("#{HXYSJ_141031_48}")

	end
	--trß¾c m£t tß¾c v¸
	local nJueWeiLevel = 0--Player:GetData( "NobilityLevel" )
	if nJueWeiLevel and nJueWeiLevel > 0 then
		local strJueWeiName = "Tß¾c v¸"--Lua_GetNobilityName(nJueWeiLevel)
		local strTemp = string.format("#cfff263ngñ ban thß·ng tß¾c hàm: %s", tostring( strJueWeiName ))
		g_CtrlJueWeiRankName:SetText(strTemp)
		g_CtrlJueWeiRankName:SetToolTip("#{HXYSJ_141031_52}")
	else
		g_CtrlJueWeiRankName:SetText("#{HXYSJ_141031_50}")
		g_CtrlJueWeiRankName:SetToolTip("#{HXYSJ_141031_53}")
	end
	--quân công kinh nghi®m giá tr¸ (hào hi®p kinh nghi®m giá tr¸)
	local nMaxMilitaryLvl = 123--GetMaxMilitaryRankLevel();
	local nMilitaryExp = 0
	local nRankExpTop = 2--GetMilitaryRankExpTop( nRankLvl )

	local strTemp = string.format("#cfff263trß¾c m£t danh v÷ng: %s/%s", tostring( nMilitaryExp ) ,tostring( nRankExpTop ))
	g_CtrlJunXianExp:SetText(strTemp);
	if ( nRankLvl < nMaxMilitaryLvl ) then
		strTemp = string.format("#YCác hÕ còn c¥n nh§n ðßþc%sdanh v÷ng l¤y thu hoÕch tiªp theo c¤p hi®p v¸.", tostring( nRankExpTop -  nMilitaryExp) )
		g_CtrlJunXianExp:SetToolTip( strTemp );
	else
		g_CtrlJunXianExp:SetToolTip( "#{HXYSJ_141031_56}" );
	end

	--quân hàm vinh dñ giá tr¸ (hào hi®p vinh dñ giá tr¸)
	local nMilitaryValue = 0
	strTemp = string.format("#cfff263chiªn công: %s", tostring( nMilitaryValue) )
	g_CtrlJunXianHonour:SetText(strTemp);
	g_CtrlJunXianHonour:SetToolTip( "#{HXYSJ_141031_58}" );

	--tu vi giá tr¸ (công huân giá tr¸)
	local nComprehend = DataPool:GetJunXie( "MILITARYXIUWEI" )
	g_CtrlJunXianComprehend:SetText( tostring( nComprehend ) )
	g_CtrlJunXianComprehend:SetToolTip( string.format( "#YCác hÕ trß¾c m£t có ðßþc%sði¬m công huân giá tr¸. Công huân giá tr¸ dùng cho tång lên hào hi®p thø ¤n hi®u quä.", tostring( nComprehend ) ) )
	g_CtrlJunXianComprehendIcon:SetToolTip( string.format( "#YCác hÕ trß¾c m£t có ðßþc%sði¬m công huân giá tr¸. Công huân giá tr¸ dùng cho tång lên hào hi®p thø ¤n hi®u quä.", tostring( nComprehend ) ) )
	g_CtrlJunXianComprehendBK:SetToolTip( string.format( "#YCác hÕ trß¾c m£t có ðßþc%sði¬m công huân giá tr¸. Công huân giá tr¸ dùng cho tång lên hào hi®p thø ¤n hi®u quä.", tostring( nComprehend ) ) )

	g_CtrlTotalEffectText:SetText("#{HXYSJ_141031_61}")
	g_CtrlTotalExAttrText:SetText("#{HXYSJ_141031_61}")

	SelfJunXian_Equip_Mask:Hide()
	nDataH[1]:SetActionItem(-1)
	g_CtrlEquipButton_LevelUp:Hide()
	
	local theAction = DataPool:UnEnumActionEx(0,"equip")

	if theAction:GetID() ~= 0 then
		nDataH[1]:SetActionItem(theAction:GetID());
	else
		nDataH[1]:SetActionItem(-1);
	end
	if theAction and theAction:GetID() ~= 0 then
		local nEquipLevel = nRankLvl
		if nEquipLevel and nEquipLevel < 100 then
			g_CtrlEquipButton_LevelUp:Show()
		end

		if nEquipLevel and nEquipLevel >= 100 then
			g_CtrlEquipAnimate_MaxLevel:Show()
		end
		local nUpgradeCost = Lua_GetHXYUpgradeCost(nEquipLevel)
		
		strTemp =  string.format( "#YTång lên hào hi®p ¤n l¾n d¥n c¤p b§c t¾i tiªp theo c¤p c¥n tiêu hao%scái Hào Hi®p Huân Chß½ng.", tostring(nUpgradeCost) )
		g_CtrlEquipButton_LevelUp:SetToolTip(strTemp)
		
		local nEquipGrade,nHXYType = DataPool:Lua_GetHXYGrade()
		if nEquipGrade ~= nil and g_EquipBkImage[nEquipGrade] ~= nil then
			g_CtrlEquipBKImage:SetProperty("Image" , g_EquipBkImage[nEquipGrade] )
		end
		
		local nEffectStr = ""
		local nExAttrStr = ""
		local nIsAnyEffectActive = 0
		for	i = 1, 7 do
			local nIndex , iEffectLevel, iCost , iNeedHXYLevel , iValue = DataPool:Lua_GetHXYEffect( i - 1 )
			if nIndex ~= nil then
				if iEffectLevel == 0 then  --???
					g_CtrlEffectImage[ i ]:SetProperty( "Image", g_EffectImage.unactive[ i ] )
					g_CtrlEffectButton[ i ]:Show()

					strTemp =  string.format( "#YHào hi®p thø ¤n hi®u quä: Giäm mi­n%strÕng thái chßa kích hoÕt.", g_EffectImageTipName[i] )
					g_CtrlEffectImage[ i ]:SetToolTip(strTemp)

					if iCost > nComprehend then		--???????
						strTemp =  string.format( "#YTång lên thØ hào hi®p thø ¤n hi®u quä t¾i C¤p 1 c¥n tiêu hao%s. #rcác hÕ trß¾c m£t công huân giá tr¸ không ðü, có th¬ làm cho dùng Ngñ TÑ Linh Thß·ng nh§n ðßþc nhi«u h½n công huân giá tr¸.", tostring(iCost).."#-66" )
						g_CtrlEffectButton[i]:SetToolTip(strTemp)
						g_CtrlEffectButton[i]:SetProperty("NormalImage" , g_LevelUpButtonImage.DisabledImage)
						g_CtrlEffectButton[i]:SetProperty("HoverImage" , g_LevelUpButtonImage.DisabledImage)
						g_CtrlEffectButton[i]:SetProperty("PushedImage" , g_LevelUpButtonImage.DisabledImage)
					else
						strTemp =  string.format( "#YÐi¬m ðánh thØ cái nút có th¬ tiêu hao%sl¤y tång lên thØ hào hi®p thø ¤n hi®u quä t¾i C¤p 1.", tostring(iCost).."#-66" )
						g_CtrlEffectButton[i]:SetToolTip(strTemp)
						g_CtrlEffectButton[i]:SetProperty("NormalImage" , g_LevelUpButtonImage.NormalImage)
						g_CtrlEffectButton[i]:SetProperty("HoverImage" , g_LevelUpButtonImage.HoverImage)
						g_CtrlEffectButton[i]:SetProperty("PushedImage" , g_LevelUpButtonImage.PushedImage)

					end
				else
					g_CtrlEffectImage[ i ]:SetProperty( "Image", g_EffectImage.active[ i ] )
					strTemp =  string.format( "#YHào hi®p thø ¤n hi®u quä: Giäm mi­n%strÕng thái (%sc¤p) #rs· ch¸u%sth¶i gian giäm b¾t%sgiây, thä nhi«u nh¤t giäm t¾i 1 giây.", g_EffectImageTipName[i] ,  tostring(iEffectLevel) ,g_EffectImageTipName[i] , tostring(HXY_EffectTime[iEffectLevel]))
					if nJueWeiLevel and nJueWeiLevel > 0 then

						local nAddValueEffect = 333--DataPool:Lua_GetHXYEffectRefixValue( i - 1 )
						if nAddValueEffect then
							strTemp =  string.format( "#YHào hi®p thø ¤n hi®u quä: Giäm mi­n%strÕng thái (%sc¤p) #rs· ch¸u%sth¶i gian giäm b¾t%s(+%s) giây, thä nhi«u nh¤t giäm t¾i 1 giây.", g_EffectImageTipName[i] ,  tostring(iEffectLevel) ,g_EffectImageTipName[i] , tostring(HXY_EffectTime[iEffectLevel]),tostring(HXY_EffectTime[iEffectLevel]))
						end
					end

					g_CtrlEffectImage[ i ]:SetToolTip(strTemp)

					strTemp =  string.format(g_EffectAttribInfo[i] , tostring(HXY_EffectTime[iEffectLevel]))

					if nJueWeiLevel and nJueWeiLevel > 0 then

						local nAddValueEffect = 333---DataPool:Lua_GetHXYEffectRefixValue( i - 1 )
						if nAddValueEffect then
							strTemp =  string.format(g_EffectAttribInfoRefix[i] , tostring(iValue) , tostring(nAddValueEffect))
						end
					end

					nEffectStr = nEffectStr..strTemp.."#r"
					nIsAnyEffectActive = 1
					if iEffectLevel < 20 then

						g_CtrlEffectButton[ i ]:Show()

						if iCost > nComprehend then		--???????
							strTemp =  string.format( "#YThång c¤p thØ hào hi®p thø ¤n hi®u quä c¥n tiêu hao%s. #rcác hÕ trß¾c m£t công huân giá tr¸ không ðü, có th¬ làm cho dùng Ngñ TÑ Linh Thß·ng nh§n ðßþc nhi«u h½n công huân giá tr¸.", tostring(iCost).."#-65" )
							g_CtrlEffectButton[i]:SetToolTip(strTemp)
							g_CtrlEffectButton[i]:SetProperty("NormalImage" , g_LevelUpButtonImage.DisabledImage)
							g_CtrlEffectButton[i]:SetProperty("HoverImage" , g_LevelUpButtonImage.DisabledImage)
							g_CtrlEffectButton[i]:SetProperty("PushedImage" , g_LevelUpButtonImage.DisabledImage)
						else
							strTemp =  string.format( "#YÐi¬m ðánh thØ cái nút có th¬ tiêu hao%sl¤y thång c¤p thØ hào hi®p thø ¤n hi®u quä.", tostring(iCost).."#-65" )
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
			local strExAttr = Lua_GetHXYExAttrInfo(nHXYType,nEquipLevel,i)
			if strExAttr then
				nExAttrStr = nExAttrStr.."#cfff263"..tostring(strExAttr)
			end

			if nJueWeiLevel and nJueWeiLevel > 0 then
				local nRefixValue = 555--DataPool:Lua_GetHXYExAttrRefixValue( i - 1 )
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
-- thu hoÕch quân hàm c¤p b§c
--*********************************
function LuaFn_JunXianData(Int,nData)
	if  Int  == 1 then
		if  nData  ~= "" and nData ~= "0" then
			local posx,posy,Level,Skil3 = string.find(nData,"&XY(%w%w%w)(.*)")
			return tonumber(Level)
		end
		return 0
	end

end

-----------------------------------------------------------------------------
------------------------------------ sñ ki®n  -----------------------------------
-----------------------------------------------------------------------------


--*********************************
-- Frame di ðµng
--*********************************
function SelfJunXian_OnMoved()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
end


--*********************************
-- kích hoÕt /thång c¤p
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
		Clear_XSCRIPT()
			Set_XSCRIPT_ScriptID( 880006 )
			Set_XSCRIPT_Function_Name( "HXY_TakeOut" )
			Set_XSCRIPT_ParamCount( 0 )
		Send_XSCRIPT()
		g_CtrlEquipButton:DoSubAction();
	end

end
function SelfJunXian_MouseEnter(index)
	local theAction = DataPool:UnEnumActionEx(0,"equip")
	if theAction:GetID() ~= 0 then
		PushEvent("UI_COMMAND", 11605923, 1)
	else
		PushEvent("UI_COMMAND", 11605923, 0)
	end
end
function SelfJunXian_MouseLeave()
	PushEvent("UI_COMMAND", 11605923, "")
end

--*********************************
-- xem xét trþ giúp
--*********************************
function SelfJunXian_ShowHelp()
	OpenYBShopReference("#{HXYSJ_141031_92}")
end


--*********************************
-- Tá Khai t¤t cä quân hàm
--*********************************
function SelfJunXian_OpenAllJunXian()
	-- dñ lãm m£t biên
	PushEvent( "OPEN_ALLJUNXIAN_PAGE" );
end


--*********************************
-- ðóng cØa cái nút
--*********************************
function SelfJunXian_CloseFunction()
	SelfJunXian_CleanupUIControls()
	this:Hide()
end


--*********************************
-- ðúng gi¶ khí
--*********************************
function SelfJunXian_StopAnimation()

end


--*********************************
-- [trang b¸]nhãn
--*********************************
function SelfJunXian_SelfEquip_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	OpenEquip(1);
	this:Hide()
end


--*********************************
-- [tß li®u]nhãn
--*********************************
function SelfJunXian_SelfData_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	SystemSetup:OpenPrivatePage("self");
	this:Hide()
end


--*********************************
-- [trân thú]nhãn
--*********************************
function SelfJunXian_Pet_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	TogglePetPage();
	this:Hide()
end


--*********************************
-- [ðÑa con]nhãn
--*********************************
function SelfJunXian_Infant_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		this:Hide()
	else
		PushDebugMessage("Chßa kích hoÕt ðÑa con")
	end
end


--*********************************
-- [võ h°n]nhãn
--*********************************
function SelfJunXian_Wuhun_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	ToggleWuhunPage();
	this:Hide()
end


--*********************************
-- [tu luy®n]nhãn
--*********************************
function SelfJunXian_Xiulian_Switch()
	local nLevel = Player:GetData( "LEVEL" )
	if( nLevel >= 70 ) then
		Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
		XiuLianPage()
		this:Hide()
	else
		SelfJunXian_OnUpdateSubTableUI();
	    PushDebugMessage("#{XL_090707_62}")
	end
end


--*********************************
-- [bí t¸ch]nhãn
--*********************************
function SelfJunXian_Miji_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end


--*********************************
-- [chân nguyên]nhãn
--*********************************
function SelfJunXian_ZhenYuan_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end


--*********************************
-- [kinh mÕch]nhãn
--*********************************
function SelfJunXian_JingMai_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end


--*********************************
-- [Th¥n Ðïnh]nhãn
--*********************************
function SelfJunXian_ShenDing_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end


--*********************************
-- [quân hàm]nhãn
--*********************************
function SelfJunXian_JunXian_Page_Switch()
	-- tØ nhãn trang trÕng thái
	SelfJunXian_OnUpdateSubTableUI();
end


--*********************************
-- [kÜ th×a]nhãn
--*********************************
function SelfJunXian_Armor_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end


--*********************************
-- [m£t khác]nhãn
--*********************************
function SelfJunXian_Other_Info_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	OtherInfoPage();
	this:Hide()
end

function SelfJunXian_BaoShiCheck_Clicked()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("Gem_Containter_Check");
		Set_XSCRIPT_ScriptID(889955);
		Set_XSCRIPT_Parameter(0,18);
		Set_XSCRIPT_ParamCount(1);
    Send_XSCRIPT();
end

--- mµt ki®n ð±i bäo thÕch m£t biên
local g_SelfJunXian_TypeList =
{
	[1]  = { name="#{WBSS_120727_34}", gemConIndex=0,  equipIndex=0,  },    --- ??
	[2]  = { name="#{WBSS_120727_26}", gemConIndex=11, equipIndex=14, },    --- ??
	[3]  = { name="#{WBSS_120727_30}", gemConIndex=6,  equipIndex=6,  },    --- ?????
	[4]  = { name="#{WBSS_120727_31}", gemConIndex=8,  equipIndex=11, },    --- ?????
	[5]  = { name="#{WBSS_120727_32}", gemConIndex=9,  equipIndex=12, },    --- ?????
	[6]  = { name="#{WBSS_120727_33}", gemConIndex=10, equipIndex=13, },    --- ?????
	[7]  = { name="#{WBSS_120727_35}", gemConIndex=2,  equipIndex=16,  },    --- ??
	[8]  = { name="#{WBSS_120727_24}", gemConIndex=1,  equipIndex=1,  },    --- ??
	[9]  = { name="#{WBSS_120727_25}", gemConIndex=12, equipIndex=15, },    --- ??
	[10] = { name="#{WBSS_120727_27}", gemConIndex=3,  equipIndex=3,  },    --- ??
	[11] = { name="#{WBSS_120727_28}", gemConIndex=5,  equipIndex=5,  },    --- ??
	[12] = { name="#{WBSS_120727_29}", gemConIndex=4,  equipIndex=4,  },    --- ??
	[13] = { name="#{WBSS_120727_36}", gemConIndex=7,  equipIndex=7,  },    --- ??
	[14] = { name="#{WBSS_120727_37}", gemConIndex=13, equipIndex=17, },    --- ??
	[15] = { name="#{WBSS_120727_39}", gemConIndex=15, equipIndex=18, },    --- ??
	[16] = { name="#{WBSS_120727_38}", gemConIndex=14, equipIndex=10, },    --- ??
	[17] = { name="#{BHZB_140521_241}", gemConIndex=16, equipIndex=9, },    --- ????
	[18] = { name="#{HXYSJ_141031_131}", gemConIndex=17, equipIndex=21, },    --- ???
}

--- cån cÑ v§t ph¦m danh sách hào ðªn nh§n ðßþc v§t ph¦m loÕi hình
function SelfJunXian_GetGemTypeByIndex( itemTblIdx )
    if itemTblIdx == nil or itemTblIdx <= 0 then
        return -1
    end

    local tmpValue = math.mod( itemTblIdx, 100000 )
    local itemType = math.floor( tmpValue / 1000 )
    return itemType
end

function SelfJunXian_Can_SwitchGem( curSel)
    local conPos     = g_SelfJunXian_TypeList[curSel].gemConIndex
    local equipPoint = g_SelfJunXian_TypeList[curSel].equipIndex

    --- nh§n ðßþc trang b¸ thßþng bäo thÕch
    local equipTypeList = {}
    local isHaveEquip, gemIndex1, gemIndex2, gemIndex3, gemIndex4 = Lua_SplitWearedEquipGem( equipPoint )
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
        --- không có trang b¸
        return 0
    end

    --- tiªp theo nh§n ðßþc trang b¸ v¸ thßþng bäo thÕch loÕi hình
    local gemConTypeList  = { }
    local bHaveGemCon     = 0       --- ?????????
    local gemIndex1, gemIndex2, gemIndex3, gemIndex4 = Lua_GetGemContainer_Gem(conPos)
	local nEquipGemData = {-1,-1,-1,-1}
	nEquipGemData[1] = gemIndex1
	nEquipGemData[2] = gemIndex2
	nEquipGemData[3] = gemIndex3
	nEquipGemData[4] = gemIndex4
    for i = 1, 4 do
        local nItemID, tmpGemType
        nItemID, _, tmpGemType = nEquipGemData[i],_,EquipBaoshiChange_GetGemTypeByIndex( nEquipGemData[i] )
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

    --- phán ðoán trang b¸ v¸ thßþng t¤t cä bäo thÕch ð¯i Ñng ðích mßu ti«n trang b¸ thßþng kh±ng v¸ hay không ð«u t°n tÕi bäo thÕch
    for i = 1, 4 do
        --- nªu trang b¸ v¸ thßþng có bäo thÕch
        if gemConTypeList[i] > 0 then
            -- phán ðoán trang b¸ v¸ thßþng t¤t cä bäo thÕch ð¯i Ñng ðích mßu ti«n trang b¸ thßþng kh±ng v¸ hay không ð«u t°n tÕi bäo thÕch
            if equipTypeList[i] <= 0 then
--                return 0
            end
            equipTypeList[i] = gemConTypeList[i]
        end
    end

    --- phán ðoán trao ð±i sau, trß¾c m£t trang b¸ ti«n ba kh±ng hay không s¨ xu¤t hi®n ð°ng loÕi hình bäo thÕch
--    if equipTypeList[1] > 0 then
--        if ( equipTypeList[1] == equipTypeList[2] ) or ( equipTypeList[1] == equipTypeList[3] ) then
--            return 0
--        end
--    end
--
--    if equipTypeList[2] > 0 then
--        if ( equipTypeList[1] == equipTypeList[2] ) or ( equipTypeList[2] == equipTypeList[3] ) then
--            return 0
--        end
--    end
--
--    if equipTypeList[3] > 0 then
--        if ( equipTypeList[1] == equipTypeList[3] ) or ( equipTypeList[2] == equipTypeList[3] ) then
--            return 0
--        end
--    end

    return 1
end

--- ð±i m¾i mµt ki®n ð±i bäo thÕch bi¬u hi®n
function SelfJunXian_UpdateGemContainer( )

    --- ðß½ng ngß¶i ch½i chßa h÷c ðßþc M£c trong bäo kh¯ tùy thân trao ð±i khi, trang b¸ v¸ bäo thÕch xem xét cái nút Vi bøi thái
  local gemSwitchSkillID = 121

	if( Player:GetSkillInfo( gemSwitchSkillID, "learn") ) then
        SelfJunXian_Frame_Part_Bk8_BaoShiCheckBK : Hide()
	else
        SelfJunXian_Frame_Part_Bk8_red : Hide()
        SelfJunXian_Frame_Part_Bk8_green : Hide()
        SelfJunXian_Frame_Part_Bk8_BaoShiCheckBK : Show()
        return
	end

   local ret = SelfJunXian_Can_SwitchGem(18)
   if ret == 1 then
       --- bình thß¶ng thái: Ngß¶i ch½i h÷c ðßþc M£c trong bäo kh¯ tùy thân trao ð±i, trang b¸ v¸ thßþng t°n tÕi trang b¸ thä t¤t cä trang b¸ v¸ thßþng bäo thÕch ð«u có th¬ tiªn hành trao ð±i khi
       SelfJunXian_Frame_Part_Bk8_green : Enable()
       SelfJunXian_Frame_Part_Bk8_green : Show()
       SelfJunXian_Frame_Part_Bk8_green : SetToolTip( "#{WBSS_120727_44}" )
       SelfJunXian_Frame_Part_Bk8_red   : Hide()
   else
       --- d¸ thß¶ng thái: Ngß¶i ch½i h÷c ðßþc M£c trong bäo kh¯ tùy thân trao ð±i, trang b¸ v¸ thßþng không t°n tÕi trang b¸ ho£c phi t¤t cä trang b¸ v¸ thßþng bäo thÕch ð«u có th¬ tiªn hành trao ð±i khi
       SelfJunXian_Frame_Part_Bk8_red : Enable()
       SelfJunXian_Frame_Part_Bk8_red : Show()
       SelfJunXian_Frame_Part_Bk8_red : SetToolTip( "#{WBSS_120727_44}" )
       SelfJunXian_Frame_Part_Bk8_green : Hide()
   end
end

function SelfJunXian_OpenBaoJian()

	local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfJunXian_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();

end

function SelfJunXian_Refresh_Page_Button( nLevel)

	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		SelfJunXian_ShenDing:Disable()
		SelfJunXian_ShenDing_tips:Show()
	--	SelfJunXian_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		SelfJunXian_ShenDing:Enable()
		SelfJunXian_ShenDing_tips:Hide()
	end
	--ðÑa con
--	local InfantCount = Infant:GetInfantCount();
--	if ( nLevel < 50 ) or InfantCount<=0 then
--		SelfJunXian_Infant:Disable()
--		SelfJunXian_Infant_tips:Show()
--	--	SelfJunXian_Infant:SetToolTip("#{RWYQ_150707_01}")
--	else
--		SelfJunXian_Infant:Enable()
--		SelfJunXian_Infant_tips:Hide()
--	end
	--võ h°n
--	if ( nLevel < 65 ) then
--		SelfJunXian_Wuhun:Disable()
--		SelfJunXian_Wuhun_tips:Show()
	--	SelfJunXian_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		SelfJunXian_Wuhun:Enable()
		SelfJunXian_Wuhun_tips:Hide()
--	end
	--tu luy®n
	if ( nLevel < 70 ) then
		SelfJunXian_Xiulian:Disable()
		SelfJunXian_Xiulian_tips:Show()
	--	SelfJunXian_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		SelfJunXian_Xiulian:Enable()
		SelfJunXian_Xiulian_tips:Hide()
	end
	--bí t¸ch
	if ( nLevel < 75 ) then
		SelfJunXian_Miji:Disable()
		SelfJunXian_Miji_tips:Show()
	--	SelfJunXian_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		SelfJunXian_Miji:Enable()
		SelfJunXian_Miji_tips:Hide()
	end
	--chân nguyên
	if ( nLevel < 80 ) then
		SelfJunXian_ZhenYuan:Disable()
		SelfJunXian_ZhenYuan_tips:Show()
	--	SelfJunXian_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		SelfJunXian_ZhenYuan:Enable()
		SelfJunXian_ZhenYuan_tips:Hide()
	end
	--hi®p ¤n
	if ( nLevel < 85 ) then
		SelfJunXian_JunXian:Disable()
		SelfJunXian_JunXian_tips:Show()
--		SelfJunXian_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		SelfJunXian_JunXian:Enable()
		SelfJunXian_JunXian_tips:Hide()
	end
	--kinh mÕch
	if ( nLevel < 90 ) then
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

	--võ ý
	if(nLevel >= 85) then
		SelfJunXian_WuYi:Enable()
		SelfJunXian_WuYi_tips:Hide()
	else
		SelfJunXian_WuYi:Disable()
		SelfJunXian_WuYi_tips:Show()
	end
	SelfJunXian_RefreshWuYiTip()
	--chín tinh th¥n khí DIYkÛ nång
	if(nLevel >= 85) then
		SelfJunXian_ShenQi:Enable()
		SelfJunXian_ShenQi_tips:Hide()
	else
		SelfJunXian_ShenQi:Disable()
		SelfJunXian_ShenQi_tips:Show()
	end
		
end

function SelfJunXian_OpenWuYi()
	local nLevel =Player:GetData("LEVEL")
	if(nLevel < 85) then
		PushDebugMessage("Chßa m· ra võ ý h® th¯ng")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfJunXian_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

-- chín tinh th¥n khí DIYkÛ nång
function SelfJunXian_OpenShenQi()
	local nLevel =Player:GetData("LEVEL")
	if(nLevel < 85) then
		PushDebugMessage("#{JXSQ_170804_85}")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfJunXian_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

function SelfJunXian_RefreshWuYiTip()

end


function Lua_GetBagItemHxyType(nItemID)
	local nType = 0
	if nItemID >= 10159001 and nItemID <= 10159008 then
		nType = 1;
	elseif nItemID >= 10159009 and nItemID <= 10159016 then
		nType = 2;
	elseif nItemID >= 10159017 and nItemID <= 10159024 then
		nType = 3;
	elseif nItemID >= 10159025 and nItemID <= 10159032 then
		nType = 4;
	end
	return nType
end

function Lua_GetHXYUpgradeCost(nLevel)
	local nUpgradeCost = {
		{2,100},
		{2,200},
		{2,300},
		{2,400},
		{2,500},
		{2,600},
		{2,700},
		{2,800},
		{2,900},
		{2,1000},
		{4,1100},
		{4,1200},
		{4,1300},
		{4,1400},
		{4,1500},
		{4,1600},
		{4,1700},
		{4,1800},
		{4,1900},
		{4,2000},
		{8,2100},
		{8,2200},
		{8,2300},
		{8,2400},
		{8,2500},
		{8,2600},
		{8,2700},
		{8,2800},
		{8,2900},
		{8,3000},
		{14,3100},
		{14,3200},
		{14,3300},
		{14,3400},
		{14,3500},
		{14,3600},
		{14,3700},
		{14,3800},
		{14,3900},
		{14,4000},
		{22,4100},
		{22,4200},
		{22,4300},
		{22,4400},
		{22,4500},
		{22,4600},
		{22,4700},
		{22,4800},
		{22,4900},
		{22,5000},
		{32,5100},
		{32,5200},
		{32,5300},
		{32,5400},
		{32,5500},
		{32,5600},
		{32,5700},
		{32,5800},
		{32,5900},
		{32,6000},
		{44,6100},
		{44,6200},
		{44,6300},
		{44,6400},
		{44,6500},
		{44,6600},
		{44,6700},
		{44,6800},
		{44,6900},
		{44,7000},
		{58,7100},
		{58,7200},
		{58,7300},
		{58,7400},
		{58,7500},
		{58,7600},
		{58,7700},
		{58,7800},
		{58,7900},
		{58,8000},
		{74,8100},
		{74,8200},
		{74,8300},
		{74,8400},
		{74,8500},
		{74,8600},
		{74,8700},
		{74,8800},
		{74,8900},
		{74,9000},
		{92,9100},
		{92,9200},
		{92,9300},
		{92,9400},
		{92,9500},
		{92,9600},
		{92,9700},
		{92,9800},
		{92,9900},
		{-1,10000},
	}
	if nUpgradeCost[nLevel] ~= nil then
		return nUpgradeCost[nLevel][1]
	end
end
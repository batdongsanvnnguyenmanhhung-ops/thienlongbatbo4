local g_HXYServerItem = nil
local g_HXYServerCreator = ""
local g_HXYServerGongXun = nil
local function SelfJunXian_ReadServerState()
    if tonumber(Get_XParam_INT(0)) == 880006 then
        g_HXYServerItem=tonumber(Get_XParam_INT(1)) or 0
        g_HXYServerCreator=Get_XParam_STR(0) or ""
        g_HXYServerGongXun=tonumber(Get_XParam_INT(2))
    end
end
--hï¿½o hiï¿½p ï¿½n
--2019-11-8 15: 38: 06  Tiï¿½u Dao Tï¿½ nguyï¿½n sang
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
	[ 1 ] = "#cfff263Ch¸u tän công giäm %s giây",		-- ??
	[ 2 ] = "#cfff263Ch¸u phong ¤n giäm %s giây",		-- ??
	[ 3 ] = "#cfff263Ch¸u vây kh¯n giäm %s giây",		-- ??
	[ 4 ] = "#cfff263Ch¸u th¤t minh giäm %s giây",		-- ??
	[ 5 ] = "#cfff263Ch¸u tê li®t giäm %s giây",		-- ??
	[ 6 ] = "#cfff263Ch¸u phong huy®t giäm %s giây",		-- ??
	[ 7 ] = "#cfff263Ch¸u hôn mê giäm %s giây",		-- ??
}

local g_EffectAttribInfoRefix = {
	[ 1 ] = "#cfff263Ch¸u tän công giäm %s#H (+%s)#cfff263 giây",		-- ??
	[ 2 ] = "#cfff263Ch¸u phong ¤n giäm %s#H (+%s)#cfff263 giây",		-- ??
	[ 3 ] = "#cfff263Ch¸u vây kh¯n giäm %s#H (+%s)#cfff263 giây",		-- ??
	[ 4 ] = "#cfff263Ch¸u th¤t minh giäm %s#H (+%s)#cfff263 giây",		-- ??
	[ 5 ] = "#cfff263Ch¸u tê li®t giäm %s#H (+%s)#cfff263 giây",		-- ??
	[ 6 ] = "#cfff263Ch¸u phong huy®t giäm %s#H (+%s)#cfff263 giây",		-- ??
	[ 7 ] = "#cfff263Ch¸u hôn mê giäm %s#H (+%s)#cfff263 giây",		-- ??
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

	--quï¿½n hï¿½m tï¿½n (hiï¿½p vï¿½ cï¿½p bï¿½c)
	g_CtrlMilitaryRankName = SelfJunXian_Frame_Part_text003
	--trß¾c mï¿½t tß¾c vï¿½
	g_CtrlJueWeiRankName = SelfJunXian_Frame_Part_text004
	--quï¿½n cï¿½ng kinh nghiï¿½m giï¿½ trï¿½ (hï¿½o hiï¿½p kinh nghiï¿½m giï¿½ trï¿½)
	g_CtrlJunXianExp = SelfJunXian_Frame_Part_text005
	--quï¿½n hï¿½m vinh dï¿½ giï¿½ trï¿½ (hï¿½o hiï¿½p vinh dï¿½ giï¿½ trï¿½)
	g_CtrlJunXianHonour = SelfJunXian_Frame_Part_text006

	g_CtrlTotalEffectText = SelfJunXian_Frame_Part_New_text002
	g_CtrlTotalExAttrText = SelfJunXian_Frame_Part_text002

	--tu vi giï¿½ trï¿½ (cï¿½ng huï¿½n giï¿½ trï¿½)
	g_CtrlJunXianComprehend = SelfJunXian_Frame_Part_text007
	g_CtrlJunXianComprehendBK = SelfJunXian_Frame_Part_text007_Bk
	g_CtrlJunXianComprehendIcon = SelfJunXian_Frame_Part_text007_Icon

	--tï¿½ nhï¿½n trang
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

	-- mï¿½i bï¿½t ï¿½u hoï¿½ vï¿½ trï¿½
	g_SelfJunXian_Frame_UnifiedXPosition = SelfJunXian_Frame:GetProperty( "UnifiedXPosition" );
	g_SelfJunXian_Frame_UnifiedYPosition = SelfJunXian_Frame:GetProperty( "UnifiedYPosition" );
end


--*********************************
-- OnEvent
--*********************************
function SelfJunXian_OnEvent(event)
	local ok, err = pcall(function()
	if ( event == "UPDATE_WILLGET_MISSION_TRACK" ) or (event=="TOGGLE_UPDATE_INFANT") or (event == "FINISH_MISSION") then
		local nLevel =Player:GetData("LEVEL")
		SelfJunXian_Refresh_Page_Button(nLevel)
	end
	if ( event == "UI_COMMAND" and arg0 == "1000000128") then
		SelfJunXian_ReadServerState()
		-- vï¿½ trï¿½
		local nUIPos = Variable:GetVariable( "SelfUnionPos" );
		SelfJunXian_Frame:SetProperty( "UnifiedPosition", nUIPos );
		
		-- ï¿½i mï¿½i sï¿½ liï¿½u
		SelfJunXian_OnUpdateJunxianUI()
		g_CtrlEquipAnimate_LevelUp:Hide()
		-- biï¿½u hiï¿½n UI
		this:Show();
		local nLevel =Player:GetData("LEVEL")
		SelfJunXian_Refresh_Page_Button(nLevel)
	elseif ( event == "UI_COMMAND" and arg0 == "1000000130") then
		SelfJunXian_ReadServerState()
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
				-- thiï¿½t trï¿½ ï¿½ï¿½ng giï¿½ khï¿½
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
	end)
	if not ok then
		PushDebugMessage("[SelfJunXian_OnEvent ERROR] " .. tostring(err))
	end
end


--*********************************
-- thanh Khï¿½ng khï¿½ng kiï¿½n
--*********************************
function SelfJunXian_CleanupUIControls()

	--quï¿½n hï¿½m tï¿½n (hiï¿½p vï¿½ cï¿½p bï¿½c)
	g_CtrlMilitaryRankName:SetText( "" )
	g_CtrlMilitaryRankName:SetToolTip("#{HXYSJ_141031_197}")
	--trß¾c mï¿½t tß¾c vï¿½
	g_CtrlJueWeiRankName:SetText("")
	--quï¿½n cï¿½ng kinh nghiï¿½m giï¿½ trï¿½ (hï¿½o hiï¿½p kinh nghiï¿½m giï¿½ trï¿½)
	g_CtrlJunXianExp:SetText( "" )
	--quï¿½n hï¿½m vinh dï¿½ giï¿½ trï¿½ (hï¿½o hiï¿½p vinh dï¿½ giï¿½ trï¿½)
	g_CtrlJunXianHonour:SetText( "" )
	-- thuï¿½c tï¿½nh khu vï¿½c
	g_CtrlTotalEffectText:SetText( "" )
	g_CtrlTotalExAttrText:SetText( "" )

	--tu vi giï¿½ trï¿½ (cï¿½ng huï¿½n giï¿½ trï¿½)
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
	g_CtrlEquipButton:SetToolTip("#{HXYSJ_141031_59}")
	g_CtrlEquipButton_LevelUp:Hide()
	g_CtrlEquipBKImage:SetProperty( "Image", g_EquipBkImage[0] )
	g_CtrlEquipAnimate_MaxLevel:Hide()

	-- tï¿½ nhï¿½n trang
	SelfJunXian_OnUpdateSubTableUI()
end

--*********************************
-- tï¿½ nhï¿½n trang
--*********************************
function SelfJunXian_OnUpdateSubTableUI()
	-- tï¿½ nhï¿½n trang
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
-- ï¿½i mï¿½i quï¿½n hï¿½m mï¿½t biï¿½n
--*********************************
function SelfJunXian_OnUpdateJunxianUI()
	local function SD(idx)
		if not DataPool or not DataPool.GetXYJServerData then return 0 end
		local ok, v = pcall(DataPool.GetXYJServerData, DataPool, idx)
		return ok and (tonumber(v) or 0) or 0
	end
	local ok, err = pcall(function()
	SelfJunXian_CleanupUIControls()

	local nRankLvl = SelfJunXian_GetMilitaryRankLvl();
	if nRankLvl and nRankLvl > 0 then
		local szName = "Hi®p Danh"
		strTemp = string.format("#cfff263C¤p hi®p danh: %s", tostring(szName))
		g_CtrlMilitaryRankName:SetText(strTemp)
	else
		g_CtrlMilitaryRankName:SetText("#{HXYSJ_141031_48}")
	end

	local nJueWeiLevel = 0
	if nJueWeiLevel and nJueWeiLevel > 0 then
		local strJueWeiName = "Tß¾c v¸"
		local strTemp = string.format("#cfff263Tß¾c v¸ hi®n tÕi: %s", tostring(strJueWeiName))
		g_CtrlJueWeiRankName:SetText(strTemp)
		g_CtrlJueWeiRankName:SetToolTip("#{HXYSJ_141031_52}")
	else
		g_CtrlJueWeiRankName:SetText("#{HXYSJ_141031_50}")
		g_CtrlJueWeiRankName:SetToolTip("#{HXYSJ_141031_53}")
	end

	local nMaxMilitaryLvl = 123
	local nMilitaryExp = SD(342)
	local nRankExpTop = 2

	local strTemp = string.format("#cfff263Danh v÷ng hi®n tÕi: %s/%s", tostring(nMilitaryExp), tostring(nRankExpTop))
	g_CtrlJunXianExp:SetText(strTemp)
	if nRankLvl < nMaxMilitaryLvl then
		strTemp = string.format("#YCác hÕ c¥n có %s danh v÷ng m¾i có th¬ tång c¤p Hào Hi®p „n", tostring(nRankExpTop - nMilitaryExp))
		g_CtrlJunXianExp:SetToolTip(strTemp)
	else
		g_CtrlJunXianExp:SetToolTip("#{HXYSJ_141031_56}")
	end

	local nMilitaryValue = tonumber(SD(340)) or 0
	strTemp = string.format("#cfff263Chiªn công: %s", tostring(nMilitaryValue))
	g_CtrlJunXianHonour:SetText(strTemp)
	g_CtrlJunXianHonour:SetToolTip("#{HXYSJ_141031_58}")

	local nComprehend = tonumber(SD(341)) or 0
	if g_HXYServerGongXun ~= nil and g_HXYServerGongXun >= 0 then nComprehend = g_HXYServerGongXun end -- r27: Cong Huan from the server
	g_CtrlJunXianComprehend:SetText(tostring(nComprehend))
	g_CtrlJunXianComprehend:SetToolTip(string.format("#YCác hÕ hi®n có %s ði¬m công trÕng. Công trÕng dùng ð¬ tång hi®u quä Hào Hi®p Thø „n.", tostring(nComprehend)))
	g_CtrlJunXianComprehendIcon:SetToolTip(string.format("#YCác hÕ hi®n có %s ði¬m công trÕng. Công trÕng dùng ð¬ tång hi®u quä Hào Hi®p Thø „n.", tostring(nComprehend)))
	g_CtrlJunXianComprehendBK:SetToolTip(string.format("#YCác hÕ hi®n có %s ði¬m công trÕng. Công trÕng dùng ð¬ tång hi®u quä Hào Hi®p Thø „n.", tostring(nComprehend)))

	g_CtrlTotalEffectText:SetText("#{HXYSJ_141031_61}")
	g_CtrlTotalExAttrText:SetText("#{HXYSJ_141031_61}")

	SelfJunXian_Equip_Mask:Hide()
	g_CtrlEquipButton:SetActionItem(-1)
	g_CtrlEquipButton:SetToolTip("#{HXYSJ_141031_59}")
	g_CtrlEquipButton_LevelUp:Hide()

	local nHXYBaseData = SD(343)
    local nHXYCurrentEffects=nil
    if g_HXYServerItem ~= nil then
        nHXYBaseData=0
        if g_HXYServerItem > 0 then
            local id=g_HXYServerItem
            if id >= 10159101 and id <= 10159132 then id=id-100 end
            local a,b,level,e1,e2,e3,e4,e5,e6,e7=string.find(g_HXYServerCreator,"&XY(%d%d%d)(%d%d)(%d%d)(%d%d)(%d%d)(%d%d)(%d%d)(%d%d)")
            nHXYBaseData=(id-10159000)*1000000+(tonumber(level) or 1)
            nHXYCurrentEffects={tonumber(e1) or 0,tonumber(e2) or 0,tonumber(e3) or 0,tonumber(e4) or 0,tonumber(e5) or 0,tonumber(e6) or 0,tonumber(e7) or 0}
        end
    end

	local nHXYID = 0
	local nEquipLevel = 0
	local nHXYType = 0
	local nHXYFound = false
	local nEffectData_1 = {}
	local nEffectData_2 = {}

	if nHXYBaseData and nHXYBaseData ~= 0 then
		local nHXYSign = math.floor(nHXYBaseData / 1000000)
		nEquipLevel = math.mod(nHXYBaseData, 1000)
		nHXYID = 10159000 + nHXYSign
		local nPacked1 = SD(349)
		local nPacked2 = SD(350)
        if nHXYCurrentEffects then
            nPacked1=nHXYCurrentEffects[1]*1000000+nHXYCurrentEffects[2]*10000+nHXYCurrentEffects[3]*100+nHXYCurrentEffects[4]
            nPacked2=nHXYCurrentEffects[5]*1000000+nHXYCurrentEffects[6]*10000+nHXYCurrentEffects[7]*100
        end

		nEffectData_1[1] = math.floor(nPacked1 / 1000000)
		nEffectData_1[2] = math.floor(math.mod(nPacked1, 1000000) / 10000)
		nEffectData_1[3] = math.floor(math.mod(nPacked1, 10000) / 100)
		nEffectData_1[4] = math.mod(nPacked1, 100)
		nEffectData_2[1] = math.floor(nPacked2 / 1000000)
		nEffectData_2[2] = math.floor(math.mod(nPacked2, 1000000) / 10000)
		nEffectData_2[3] = math.floor(math.mod(nPacked2, 10000) / 100)
		nEffectData_2[4] = 0
		if nHXYID >= 10159001 and nHXYID <= 10159032 then
			local nGrade, nTmp = Lua_EnumHXYData(nHXYID)
			nHXYType = nTmp
		end
		nHXYFound = true
	end

	if nHXYFound then
		nEquipLevel = tonumber(nEquipLevel) or 0
		if nHXYID ~= 0 then
			-- ui-fixes-20261121: an item id is not an action id; show-action for the icon + a tooltip from the server state
			-- r32 (ui-fixes): the REAL worn seal first (its tooltip carries the creator &XY, gems and Dieu Van); the show copy only as a fallback
			local theReal = DataPool:UnEnumActionEx(0, "equip")
			if theReal == nil or theReal:GetID() == 0 then theReal = EnumAction(21, "equip") end
			if theReal ~= nil and theReal:GetID() ~= 0 then
				g_CtrlEquipButton:SetActionItem(theReal:GetID())
			else
				local theShow = DataPool:CreateActionItemForShow(nHXYID, 1)
				if theShow ~= nil and theShow:GetID() ~= 0 then
					g_CtrlEquipButton:SetActionItem(theShow:GetID())
				end
			end
			local strTip = "#Y"..tostring(DataPool:Lua_GetItemNameByIndex(nHXYID)).."#r#GC¤p: "..tostring(nEquipLevel).."#r"
			local szHXY = Lua_GetHXYShowInBags(g_HXYServerCreator or "", nHXYID)
			if szHXY ~= nil then
				strTip = strTip..string.gsub(szHXY, "\n", "#r")
			end
			g_CtrlEquipButton:SetToolTip(strTip)
		end

		if nEquipLevel and nEquipLevel < 100 then
			g_CtrlEquipButton_LevelUp:Show()
		end

		if nEquipLevel and nEquipLevel >= 100 then
			g_CtrlEquipAnimate_MaxLevel:Show()
		end

		local nUpgradeCost = Lua_GetHXYUpgradeCost(nEquipLevel)
		strTemp = string.format("#YTång c¤p Hào Hi®p „n c¥n tiêu hao %s Hào Hi®p Huy Hi®u", tostring(nUpgradeCost))
		g_CtrlEquipButton_LevelUp:SetToolTip(strTemp)

		local nEquipGrade, _ = Lua_EnumHXYData(nHXYID)
		if nEquipGrade ~= nil and g_EquipBkImage[nEquipGrade] ~= nil then
			g_CtrlEquipBKImage:SetProperty("Image", g_EquipBkImage[nEquipGrade])
		end
		local nEffectStr = ""
		local nExAttrStr = ""
		local nIsAnyEffectActive = 0
		for i = 1, 7 do
			local iEffectLevel = 0
			if i < 5 then
				iEffectLevel = nEffectData_1[i]
			else
				iEffectLevel = nEffectData_2[i - 4]
			end
			local nIndex, iCost, iNeedHXYLevel, iValue = SelfJunXian_GetHXYEffect(i - 1, iEffectLevel)
			if nIndex ~= nil then
				if iEffectLevel == 0 then
					g_CtrlEffectImage[i]:SetProperty("Image", g_EffectImage.unactive[i])
					g_CtrlEffectButton[i]:Show()

					strTemp = string.format("#YHi®u quä Hào Hi®p Thø „n: %s chßa m·", g_EffectImageTipName[i])
					g_CtrlEffectImage[i]:SetToolTip(strTemp)

					if iCost > nComprehend then
						strTemp = string.format("#YTång 1 c¤p hi®u quä Hào Hi®p Thø „n c¥n tiêu hao %s.#rÐi¬m công trÕng không ðü.", tostring(iCost) .. "#-66")
						g_CtrlEffectButton[i]:SetToolTip(strTemp)
						g_CtrlEffectButton[i]:SetProperty("NormalImage", g_LevelUpButtonImage.DisabledImage)
						g_CtrlEffectButton[i]:SetProperty("HoverImage", g_LevelUpButtonImage.DisabledImage)
						g_CtrlEffectButton[i]:SetProperty("PushedImage", g_LevelUpButtonImage.DisabledImage)
					else
						strTemp = string.format("#YCác hÕ tiêu t¯n %s, tång hi®u quä Hào Hi®p Thø „n lên 1 c¤p.", tostring(iCost) .. "#-66")
						g_CtrlEffectButton[i]:SetToolTip(strTemp)
						g_CtrlEffectButton[i]:SetProperty("NormalImage", g_LevelUpButtonImage.NormalImage)
						g_CtrlEffectButton[i]:SetProperty("HoverImage", g_LevelUpButtonImage.HoverImage)
						g_CtrlEffectButton[i]:SetProperty("PushedImage", g_LevelUpButtonImage.PushedImage)
					end
				else
					g_CtrlEffectImage[i]:SetProperty("Image", g_EffectImage.active[i])
					strTemp = string.format("#YHi®u quä Hào Hi®p Thø „n: Giäm trÕng thái %s (C¤p %s)#rTh¶i gian phäi ch¸u %s giäm %s giây, t¯i ða giäm ðªn 1 giây.", g_EffectImageTipName[i], tostring(iEffectLevel), g_EffectImageTipName[i], tostring(iValue))
					if nJueWeiLevel and nJueWeiLevel > 0 then
						local nAddValueEffect = 333
						if nAddValueEffect then
							strTemp = string.format("#YHi®u quä Hào Hi®p Thø „n: Giäm trÕng thái %s (C¤p %s)#rTh¶i gian phäi ch¸u %s giäm +%s giây, t¯i ða giäm ðªn 1 giây.", g_EffectImageTipName[i], tostring(iEffectLevel), g_EffectImageTipName[i], tostring(iValue), tostring(nAddValueEffect))
						end
					end

					g_CtrlEffectImage[i]:SetToolTip(strTemp)

					strTemp = string.format(g_EffectAttribInfo[i], tostring(iValue))

					if nJueWeiLevel and nJueWeiLevel > 0 then
						local nAddValueEffect = 333
						if nAddValueEffect then
							strTemp = string.format(g_EffectAttribInfoRefix[i], tostring(iValue), tostring(nAddValueEffect))
						end
					end

					nEffectStr = nEffectStr .. strTemp .. "#r"
					nIsAnyEffectActive = 1
					if iEffectLevel < 20 then
						g_CtrlEffectButton[i]:Show()

						if iCost > nComprehend then
							strTemp = string.format("#YThång c¤p hi®u quä Hào Hi®p Thø „n c¥n tiêu hao %s.#rÐi¬m công trÕng hi®n tÕi không ðü.", tostring(iCost) .. "#-65")
							g_CtrlEffectButton[i]:SetToolTip(strTemp)
							g_CtrlEffectButton[i]:SetProperty("NormalImage", g_LevelUpButtonImage.DisabledImage)
							g_CtrlEffectButton[i]:SetProperty("HoverImage", g_LevelUpButtonImage.DisabledImage)
							g_CtrlEffectButton[i]:SetProperty("PushedImage", g_LevelUpButtonImage.DisabledImage)
						else
							strTemp = string.format("#YL¥n tång c¤p này tiêu hao %s, tång c¤p hi®u quä thành công.", tostring(iCost) .. "#-65")
							g_CtrlEffectButton[i]:SetToolTip(strTemp)
							g_CtrlEffectButton[i]:SetProperty("NormalImage", g_LevelUpButtonImage.NormalImage)
							g_CtrlEffectButton[i]:SetProperty("HoverImage", g_LevelUpButtonImage.HoverImage)
							g_CtrlEffectButton[i]:SetProperty("PushedImage", g_LevelUpButtonImage.PushedImage)
						end
					else
						g_CtrlEffectAnimate[i]:Show()
					end
				end
				g_CtrlEffectName[i]:SetProperty("Image", g_EffectLevelImage[i][iEffectLevel])
			end

			local strExAttr = Lua_GetHXYExAttrInfo(nHXYType, nEquipLevel, i)
			if strExAttr then
				nExAttrStr = nExAttrStr .. "#cfff263" .. tostring(strExAttr)
			end

			if nJueWeiLevel and nJueWeiLevel > 0 then
				local nRefixValue = 555
				nExAttrStr = nExAttrStr .. "#B(+" .. tostring(nRefixValue) .. ")#r"
			else
				nExAttrStr = nExAttrStr .. "#r"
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

	end)
	if not ok then
		PushDebugMessage("[SelfJunXian ERROR] " .. tostring(err))
	end
end

function SelfJunXian_GetMilitaryRankLvl()
	local nRankLvl = 0
	return nRankLvl
end

function SelfJunXian_EquipHXYLevelup()

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name( "HXY_LevelUp" )
		Set_XSCRIPT_ScriptID( 880006 )
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT();

end
--*********************************
-- thu hoï¿½ch quï¿½n hï¿½m cï¿½p bï¿½c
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
------------------------------------ sï¿½ kiï¿½n  -----------------------------------
-----------------------------------------------------------------------------


--*********************************
-- Frame di ï¿½ng
--*********************************
function SelfJunXian_OnMoved()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
end


--*********************************
-- kï¿½ch hoï¿½t /thï¿½ng cï¿½p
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
-- xem xï¿½t trï¿½ giï¿½p
--*********************************
function SelfJunXian_ShowHelp()
	OpenYBShopReference("#{HXYSJ_141031_92}")
end


--*********************************
-- Tï¿½ Khai tï¿½t cï¿½ quï¿½n hï¿½m
--*********************************
function SelfJunXian_OpenAllJunXian()
	-- dï¿½ lï¿½m mï¿½t biï¿½n
	PushEvent( "OPEN_ALLJUNXIAN_PAGE" );
end


--*********************************
-- ï¿½ï¿½ng cï¿½a cï¿½i nï¿½t
--*********************************
function SelfJunXian_CloseFunction()
	SelfJunXian_CleanupUIControls()
	this:Hide()
end


--*********************************
-- ï¿½ï¿½ng giï¿½ khï¿½
--*********************************
function SelfJunXian_StopAnimation()

end


--*********************************
-- [trang bï¿½]nhï¿½n
--*********************************
function SelfJunXian_SelfEquip_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	OpenEquip(1);
	this:Hide()
end


--*********************************
-- [tï¿½ liï¿½u]nhï¿½n
--*********************************
function SelfJunXian_SelfData_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	SystemSetup:OpenPrivatePage("self");
	this:Hide()
end


--*********************************
-- [trï¿½n thï¿½]nhï¿½n
--*********************************
function SelfJunXian_Pet_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	TogglePetPage();
	this:Hide()
end


--*********************************
-- [ï¿½ï¿½a con]nhï¿½n
--*********************************
function SelfJunXian_Infant_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		this:Hide()
	else
		PushDebugMessage("Chßa kích hoÕt con cái")
	end
end


--*********************************
-- [vï¿½ hï¿½n]nhï¿½n
--*********************************
function SelfJunXian_Wuhun_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	ToggleWuhunPage();
	this:Hide()
end


--*********************************
-- [tu luyï¿½n]nhï¿½n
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
-- [bï¿½ tï¿½ch]nhï¿½n
--*********************************
function SelfJunXian_Miji_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end


--*********************************
-- [chï¿½n nguyï¿½n]nhï¿½n
--*********************************
function SelfJunXian_ZhenYuan_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end


--*********************************
-- [kinh mï¿½ch]nhï¿½n
--*********************************
function SelfJunXian_JingMai_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end


--*********************************
-- [Thï¿½n ï¿½ï¿½nh]nhï¿½n
--*********************************
function SelfJunXian_ShenDing_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end


--*********************************
-- [quï¿½n hï¿½m]nhï¿½n
--*********************************
function SelfJunXian_JunXian_Page_Switch()
	-- tï¿½ nhï¿½n trang trï¿½ng thï¿½i
	SelfJunXian_OnUpdateSubTableUI();
end


--*********************************
-- [kï¿½ thï¿½a]nhï¿½n
--*********************************
function SelfJunXian_Armor_Page_Switch()
	Variable:SetVariable( "SelfUnionPos", SelfJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end


--*********************************
-- [mï¿½t khï¿½c]nhï¿½n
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

--- mï¿½t kiï¿½n ï¿½i bï¿½o thï¿½ch mï¿½t biï¿½n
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

--- cï¿½n cï¿½ vï¿½t phï¿½m danh sï¿½ch hï¿½o ï¿½n nhï¿½n ï¿½ï¿½ï¿½c vï¿½t phï¿½m loï¿½i hï¿½nh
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

    --- nhï¿½n ï¿½ï¿½ï¿½c trang bï¿½ thï¿½ï¿½ng bï¿½o thï¿½ch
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
        --- khï¿½ng cï¿½ trang bï¿½
        return 0
    end

    --- tiï¿½p theo nhï¿½n ï¿½ï¿½ï¿½c trang bï¿½ vï¿½ thï¿½ï¿½ng bï¿½o thï¿½ch loï¿½i hï¿½nh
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

    --- phï¿½n ï¿½oï¿½n trang bï¿½ vï¿½ thï¿½ï¿½ng tï¿½t cï¿½ bï¿½o thï¿½ch ï¿½i ï¿½ng ï¿½ï¿½ch mï¿½u tiï¿½n trang bï¿½ thï¿½ï¿½ng khï¿½ng vï¿½ hay khï¿½ng ï¿½u tï¿½n tï¿½i bï¿½o thï¿½ch
    for i = 1, 4 do
        --- nï¿½u trang bï¿½ vï¿½ thï¿½ï¿½ng cï¿½ bï¿½o thï¿½ch
        if gemConTypeList[i] > 0 then
            -- phï¿½n ï¿½oï¿½n trang bï¿½ vï¿½ thï¿½ï¿½ng tï¿½t cï¿½ bï¿½o thï¿½ch ï¿½i ï¿½ng ï¿½ï¿½ch mï¿½u tiï¿½n trang bï¿½ thï¿½ï¿½ng khï¿½ng vï¿½ hay khï¿½ng ï¿½u tï¿½n tï¿½i bï¿½o thï¿½ch
            if equipTypeList[i] <= 0 then
--                return 0
            end
            equipTypeList[i] = gemConTypeList[i]
        end
    end

    --- phï¿½n ï¿½oï¿½n trao ï¿½i sau, trß¾c mï¿½t trang bï¿½ tiï¿½n ba khï¿½ng hay khï¿½ng sï¿½ xuï¿½t hiï¿½n ï¿½ng loï¿½i hï¿½nh bï¿½o thï¿½ch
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

--- ï¿½i mï¿½i mï¿½t kiï¿½n ï¿½i bï¿½o thï¿½ch biï¿½u hiï¿½n
function SelfJunXian_UpdateGemContainer( )
    -- Kham Van Bao da bo (29/10/2026): chi giu vach toi
    SelfJunXian_Frame_Part_Bk8_red : Hide()
    SelfJunXian_Frame_Part_Bk8_green : Hide()
    SelfJunXian_Frame_Part_Bk8_BaoShiCheckBK : Show()
    do return end

    --- ï¿½ß½ng ngß¶i chï¿½i chï¿½a hï¿½c ï¿½ï¿½ï¿½c Mï¿½c trong bï¿½o khï¿½ tï¿½y thï¿½n trao ï¿½i khi, trang bï¿½ vï¿½ bï¿½o thï¿½ch xem xï¿½t cï¿½i nï¿½t Vi bï¿½i thï¿½i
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
       --- bï¿½nh thß¶ng thï¿½i: Ngß¶i chï¿½i hï¿½c ï¿½ï¿½ï¿½c Mï¿½c trong bï¿½o khï¿½ tï¿½y thï¿½n trao ï¿½i, trang bï¿½ vï¿½ thï¿½ï¿½ng tï¿½n tï¿½i trang bï¿½ thï¿½ tï¿½t cï¿½ trang bï¿½ vï¿½ thï¿½ï¿½ng bï¿½o thï¿½ch ï¿½u cï¿½ thï¿½ tiï¿½n hï¿½nh trao ï¿½i khi
       SelfJunXian_Frame_Part_Bk8_green : Enable()
       SelfJunXian_Frame_Part_Bk8_green : Show()
       SelfJunXian_Frame_Part_Bk8_green : SetToolTip( "#{WBSS_120727_44}" )
       SelfJunXian_Frame_Part_Bk8_red   : Hide()
   else
       --- dï¿½ thß¶ng thï¿½i: Ngß¶i chï¿½i hï¿½c ï¿½ï¿½ï¿½c Mï¿½c trong bï¿½o khï¿½ tï¿½y thï¿½n trao ï¿½i, trang bï¿½ vï¿½ thï¿½ï¿½ng khï¿½ng tï¿½n tï¿½i trang bï¿½ hoï¿½c phi tï¿½t cï¿½ trang bï¿½ vï¿½ thï¿½ï¿½ng bï¿½o thï¿½ch ï¿½u cï¿½ thï¿½ tiï¿½n hï¿½nh trao ï¿½i khi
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

	--Thï¿½n ï¿½ï¿½nh
	if ( nLevel < 15 ) then
		SelfJunXian_ShenDing:Disable()
		SelfJunXian_ShenDing_tips:Show()
	--	SelfJunXian_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		SelfJunXian_ShenDing:Enable()
		SelfJunXian_ShenDing_tips:Hide()
	end
	--ï¿½ï¿½a con
--	local InfantCount = Infant:GetInfantCount();
--	if ( nLevel < 50 ) or InfantCount<=0 then
--		SelfJunXian_Infant:Disable()
--		SelfJunXian_Infant_tips:Show()
--	--	SelfJunXian_Infant:SetToolTip("#{RWYQ_150707_01}")
--	else
--		SelfJunXian_Infant:Enable()
--		SelfJunXian_Infant_tips:Hide()
--	end
	--vï¿½ hï¿½n
--	if ( nLevel < 65 ) then
--		SelfJunXian_Wuhun:Disable()
--		SelfJunXian_Wuhun_tips:Show()
	--	SelfJunXian_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		SelfJunXian_Wuhun:Enable()
		SelfJunXian_Wuhun_tips:Hide()
--	end
	--tu luyï¿½n
	if ( nLevel < 70 ) then
		SelfJunXian_Xiulian:Disable()
		SelfJunXian_Xiulian_tips:Show()
	--	SelfJunXian_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		SelfJunXian_Xiulian:Enable()
		SelfJunXian_Xiulian_tips:Hide()
	end
	--bï¿½ tï¿½ch
	if ( nLevel < 75 ) then
		SelfJunXian_Miji:Disable()
		SelfJunXian_Miji_tips:Show()
	--	SelfJunXian_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		SelfJunXian_Miji:Enable()
		SelfJunXian_Miji_tips:Hide()
	end
	--chï¿½n nguyï¿½n
	if ( nLevel < 80 ) then
		SelfJunXian_ZhenYuan:Disable()
		SelfJunXian_ZhenYuan_tips:Show()
	--	SelfJunXian_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		SelfJunXian_ZhenYuan:Enable()
		SelfJunXian_ZhenYuan_tips:Hide()
	end
	--hiï¿½p ï¿½n
	if ( nLevel < 85 ) then
		SelfJunXian_JunXian:Disable()
		SelfJunXian_JunXian_tips:Show()
--		SelfJunXian_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		SelfJunXian_JunXian:Enable()
		SelfJunXian_JunXian_tips:Hide()
	end
	--kinh mï¿½ch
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

	--vï¿½ ï¿½
	if(nLevel >= 85) then
		SelfJunXian_WuYi:Enable()
		SelfJunXian_WuYi_tips:Hide()
	else
		SelfJunXian_WuYi:Disable()
		SelfJunXian_WuYi_tips:Show()
	end
	SelfJunXian_RefreshWuYiTip()
	--chï¿½n tinh thï¿½n khï¿½ DIYkï¿½ nï¿½ng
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
		PushDebugMessage("Chßa m· h® th¯ng Võ Ý")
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

-- chï¿½n tinh thï¿½n khï¿½ DIYkï¿½ nï¿½ng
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


function Lua_EnumHXYData(nItemID)
	local nHXYBase = {
		[10159001] = {1,1,1,9,0,10159002},
		[10159002] = {2,1,10,24,1,10159003},
		[10159003] = {3,1,25,39,2,10159004},
		[10159004] = {4,1,40,54,3,10159005},
		[10159005] = {5,1,55,69,4,10159006},
		[10159006] = {6,1,70,84,5,10159007},
		[10159007] = {7,1,85,99,6,10159008},
		[10159008] = {8,1,100,100,7,0},
		[10159009] = {1,2,1,9,0,10159010},
		[10159010] = {2,2,10,24,1,10159011},
		[10159011] = {3,2,25,39,2,10159012},
		[10159012] = {4,2,40,54,3,10159013},
		[10159013] = {5,2,55,69,4,10159014},
		[10159014] = {6,2,70,84,5,10159015},
		[10159015] = {7,2,85,99,6,10159016},
		[10159016] = {8,2,100,100,7,0},
		[10159017] = {1,3,1,9,0,10159018},
		[10159018] = {2,3,10,24,1,10159019},
		[10159019] = {3,3,25,39,2,10159020},
		[10159020] = {4,3,40,54,3,10159021},
		[10159021] = {5,3,55,69,4,10159022},
		[10159022] = {6,3,70,84,5,10159023},
		[10159023] = {7,3,85,99,6,10159024},
		[10159024] = {8,3,100,100,7,0},
		[10159025] = {1,4,1,9,0,10159026},
		[10159026] = {2,4,10,24,1,10159027},
		[10159027] = {3,4,25,39,2,10159028},
		[10159028] = {4,4,40,54,3,10159029},
		[10159029] = {5,4,55,69,4,10159030},
		[10159030] = {6,4,70,84,5,10159031},
		[10159031] = {7,4,85,99,6,10159032},
		[10159032] = {8,4,100,100,7,0},
	}
	local nLevel,nType,nLevel1,nLevel2,nAttrNum,nLevelUpID = 0,0,0,0,0,0
	if nHXYBase[nItemID] ~= nil then
		nLevel = nHXYBase[nItemID][1]
		nType = nHXYBase[nItemID][2]
		nLevel1 = nHXYBase[nItemID][3]
		nLevel2 = nHXYBase[nItemID][4]
		nAttrNum = nHXYBase[nItemID][5]
		nLevelUpID = nHXYBase[nItemID][6]
	end
	return nLevel,nType,nLevel1,nLevel2,nAttrNum,nLevelUpID
end

function SelfJunXian_GetHXYEffect(nType,nLevel)
	local nIndex, iCost, iNeedHXYLevel, iValue = nil,0,0,0
	local nHXYEffectTab = {
		{0,0,1000,1,0},{0,1,100,10,100},{0,2,150,10,200},{0,3,210,15,300},{0,4,280,20,400},{0,5,360,25,500},{0,6,450,30,600},{0,7,550,35,700},{0,8,660,40,800},{0,9,780,45,900},{0,10,910,50,1000},{0,11,1050,55,1100},{0,12,1200,60,1200},{0,13,1360,65,1300},{0,14,1530,70,1400},{0,15,1710,75,1500},{0,16,1900,80,1600},{0,17,2100,85,1700},{0,18,2310,90,1800},{0,19,2530,95,1900},{0,20,-1,100,2000},
		{1,0,1000,1,0},{1,1,100,10,100},{1,2,150,10,200},{1,3,210,15,300},{1,4,280,20,400},{1,5,360,25,500},{1,6,450,30,600},{1,7,550,35,700},{1,8,660,40,800},{1,9,780,45,900},{1,10,910,50,1000},{1,11,1050,55,1100},{1,12,1200,60,1200},{1,13,1360,65,1300},{1,14,1530,70,1400},{1,15,1710,75,1500},{1,16,1900,80,1600},{1,17,2100,85,1700},{1,18,2310,90,1800},{1,19,2530,95,1900},{1,20,-1,100,2000},
		{2,0,1000,1,0},{2,1,100,10,100},{2,2,150,10,200},{2,3,210,15,300},{2,4,280,20,400},{2,5,360,25,500},{2,6,450,30,600},{2,7,550,35,700},{2,8,660,40,800},{2,9,780,45,900},{2,10,910,50,1000},{2,11,1050,55,1100},{2,12,1200,60,1200},{2,13,1360,65,1300},{2,14,1530,70,1400},{2,15,1710,75,1500},{2,16,1900,80,1600},{2,17,2100,85,1700},{2,18,2310,90,1800},{2,19,2530,95,1900},{2,20,-1,100,2000},
		{3,0,1000,1,0},{3,1,100,10,100},{3,2,150,10,200},{3,3,210,15,300},{3,4,280,20,400},{3,5,360,25,500},{3,6,450,30,600},{3,7,550,35,700},{3,8,660,40,800},{3,9,780,45,900},{3,10,910,50,1000},{3,11,1050,55,1100},{3,12,1200,60,1200},{3,13,1360,65,1300},{3,14,1530,70,1400},{3,15,1710,75,1500},{3,16,1900,80,1600},{3,17,2100,85,1700},{3,18,2310,90,1800},{3,19,2530,95,1900},{3,20,-1,100,2000},
		{4,0,1000,1,0},{4,1,100,10,100},{4,2,150,10,200},{4,3,210,15,300},{4,4,280,20,400},{4,5,360,25,500},{4,6,450,30,600},{4,7,550,35,700},{4,8,660,40,800},{4,9,780,45,900},{4,10,910,50,1000},{4,11,1050,55,1100},{4,12,1200,60,1200},{4,13,1360,65,1300},{4,14,1530,70,1400},{4,15,1710,75,1500},{4,16,1900,80,1600},{4,17,2100,85,1700},{4,18,2310,90,1800},{4,19,2530,95,1900},{4,20,-1,100,2000},
		{5,0,1000,1,0},{5,1,100,10,100},{5,2,150,10,200},{5,3,210,15,300},{5,4,280,20,400},{5,5,360,25,500},{5,6,450,30,600},{5,7,550,35,700},{5,8,660,40,800},{5,9,780,45,900},{5,10,910,50,1000},{5,11,1050,55,1100},{5,12,1200,60,1200},{5,13,1360,65,1300},{5,14,1530,70,1400},{5,15,1710,75,1500},{5,16,1900,80,1600},{5,17,2100,85,1700},{5,18,2310,90,1800},{5,19,2530,95,1900},{5,20,-1,100,2000},
		{6,0,1000,1,0},{6,1,100,10,100},{6,2,150,10,200},{6,3,210,15,300},{6,4,280,20,400},{6,5,360,25,500},{6,6,450,30,600},{6,7,550,35,700},{6,8,660,40,800},{6,9,780,45,900},{6,10,910,50,1000},{6,11,1050,55,1100},{6,12,1200,60,1200},{6,13,1360,65,1300},{6,14,1530,70,1400},{6,15,1710,75,1500},{6,16,1900,80,1600},{6,17,2100,85,1700},{6,18,2310,90,1800},{6,19,2530,95,1900},{6,20,-1,100,2000},
	}
	for i = 1,table.getn(nHXYEffectTab) do
		if nType == nHXYEffectTab[i][1] and nLevel == nHXYEffectTab[i][2] then
			nIndex = 1
			iCost = nHXYEffectTab[i][3]
			iNeedHXYLevel = nHXYEffectTab[i][4]
			iValue = HXY_EffectTime[nLevel]
			break
		end
	end
	return nIndex, iCost, iNeedHXYLevel, iValue
end

function Lua_GetBagItemHxyType(nItemID)
	local nType = 0
	nItemID = tonumber(nItemID) or 0
	if nItemID >= 10159101 and nItemID <= 10159132 then nItemID = nItemID - 100 end   -- ui-fixes-20261121: HJ variants (HXY_Operation.lua)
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
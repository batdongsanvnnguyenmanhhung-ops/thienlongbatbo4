
local g_MatchTestBeginTime = 20141215					-- [???????]????
local g_MatchTestEndTime = 20141228
local g_LongMenMatchTestBeginTime = 20141128
local g_LongMenMatchTestEndTime = 20141204

local g_TargetJunXian_Frame_UnifiedXPosition = 0;		-- ?????X
local g_TargetJunXian_Frame_UnifiedYPosition = 0;		-- ?????Y
local nData = ""
local g_EffectName = {
	[ 1 ] = "#{JXJW_140922_12}",	-- ??
	[ 2 ] = "#{JXJW_140922_14}",	-- ??
	[ 3 ] = "#{JXJW_140922_13}",	-- ??
	[ 4 ] = "#{JXJW_140922_11}",	-- ??
	[ 5 ] = "#{JXJW_140922_16}",	-- ??
	[ 6 ] = "#{JXJW_140922_17}",	-- ??
	[ 7 ] = "#{JXJW_140922_15}",	-- ??
}

local g_EffectImageTipName = {

	[ 1 ] = "#{HXYSJ_141031_79}",	-- ??
	[ 2 ] = "#{HXYSJ_141031_80}",	-- ??
	[ 3 ] = "#{HXYSJ_141031_81}",	-- ??
	[ 4 ] = "#{HXYSJ_141031_82}",	-- ??
	[ 5 ] = "#{HXYSJ_141031_83}",	-- ??
	[ 6 ] = "#{HXYSJ_141031_84}",	-- ??
	[ 7 ] = "#{HXYSJ_141031_85}",	-- ??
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

local g_EffectAttribInfo = {
	[ 1 ] = "#cfff263s· ch¸u tän công th¶i gian giäm b¾t %s giây",		-- ??
	[ 2 ] = "#cfff263s· thø phong ¤n th¶i gian giäm b¾t %s giây",		-- ??
	[ 3 ] = "#cfff263s· ch¸u Vi Kh¯n th¶i gian giäm b¾t %s giây",		-- ??
	[ 4 ] = "#cfff263s· ch¸u Th¤t Minh th¶i gian giäm b¾t %s giây",		-- ??
	[ 5 ] = "#cfff263s· ch¸u Tê Li®t th¶i gian giäm b¾t %s giây",		-- ??
	[ 6 ] = "#cfff263s· thø phong huy®t th¶i gian giäm b¾t %s giây",		-- ??
	[ 7 ] = "#cfff263s· ch¸u mê man th¶i gian giäm b¾t %s giây",		-- ??
}

local g_EffectAttribInfoRefix = {
	[ 1 ] = "#{HXYSJ_141031_69}",		-- ??
	[ 2 ] = "#{HXYSJ_141031_70}",		-- ??
	[ 3 ] = "#{HXYSJ_141031_71}",		-- ??
	[ 4 ] = "#{HXYSJ_141031_72}",		-- ??
	[ 5 ] = "#{HXYSJ_141031_73}",		-- ??
	[ 6 ] = "#{HXYSJ_141031_74}",		-- ??
	[ 7 ] = "#{HXYSJ_141031_75}",		-- ??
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

local HXY_EffectTime = {"0.1","0.2","0.3","0.4","0.5","0.6","0.7","0.8","0.9","1.0","1.1","1.2","1.3","1.4","1.5","1.6","1.7","1.8","1.9","2.0"}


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
local g_CtrlTotalEffectText
local g_CtrlTotalExAttrText
local g_CtrlSubTable = {}

local g_CtrlEffectName = {}
local g_CtrlEffectImage = {}
local g_CtrlEffectAnimate = {}

g_CtrlEquipButton = {}

local g_CtrlEquipAnimate_MaxLevel
local g_CtrlEquipBKImage
---------------------------------------------------------------------------


--*********************************
-- PreLoad
--*********************************
function TargetJunXian_PreLoad()
	this : RegisterEvent( "UI_COMMAND" );		-- ????
	this : RegisterEvent( "OPEN_OTHERJUNXIAN_PAGE" );		-- ????
	this : RegisterEvent( "ADJEST_UI_POS" );				-- ????
	this : RegisterEvent( "VIEW_RESOLUTION_CHANGED" );		-- ????
	this : RegisterEvent( "HIDE_ON_SCENE_TRANSED" );			-- ????
end


--*********************************
-- OnLoad
--*********************************
function TargetJunXian_OnLoad()
	
	--quân hàm tên (hi®p v¸ c¤p b§c)
	g_CtrlMilitaryRankName = TargetJunXian_Frame_Part_text003
	--trß¾c m£t tß¾c v¸
	g_CtrlJueWeiRankName = TargetJunXian_Frame_Part_text004
	
	g_CtrlTotalEffectText = TargetJunXian_Frame_Part_New_text002
	g_CtrlTotalExAttrText = TargetJunXian_Frame_Part_text002
	
	g_CtrlEquipButton[1] = TargetJunXian_Frame_Part_Bk8_Icon
	g_CtrlEquipAnimate_MaxLevel = TargetJunXian_Frame_Part_Bk8_Flash
	g_CtrlEquipBKImage = TargetJunXian_Frame_Part_Bk8
	
	g_CtrlEffectName[1] =	TargetJunXian_Frame_Btn_text1
	g_CtrlEffectName[2] =	TargetJunXian_Frame_Btn_text2
	g_CtrlEffectName[3] =	TargetJunXian_Frame_Btn_text3
	g_CtrlEffectName[4] =	TargetJunXian_Frame_Btn_text4
	g_CtrlEffectName[5] =	TargetJunXian_Frame_Btn_text5
	g_CtrlEffectName[6] =	TargetJunXian_Frame_Btn_text6
	g_CtrlEffectName[7] =	TargetJunXian_Frame_Btn_text7
	
	g_CtrlEffectImage[1] =	TargetJunXian_Frame_Part_Bk1_Icon1
	g_CtrlEffectImage[2] =	TargetJunXian_Frame_Part_Bk1_Icon2
	g_CtrlEffectImage[3] =	TargetJunXian_Frame_Part_Bk1_Icon3
	g_CtrlEffectImage[4] =	TargetJunXian_Frame_Part_Bk1_Icon4
	g_CtrlEffectImage[5] =	TargetJunXian_Frame_Part_Bk1_Icon5
	g_CtrlEffectImage[6] =	TargetJunXian_Frame_Part_Bk1_Icon6
	g_CtrlEffectImage[7] =	TargetJunXian_Frame_Part_Bk1_Icon7
	
	g_CtrlEffectAnimate[1]	=	TargetJunXian_Frame_Part_Bk1_Flash1
	g_CtrlEffectAnimate[2]	=	TargetJunXian_Frame_Part_Bk1_Flash2
	g_CtrlEffectAnimate[3]	=	TargetJunXian_Frame_Part_Bk1_Flash3
	g_CtrlEffectAnimate[4]	=	TargetJunXian_Frame_Part_Bk1_Flash4
	g_CtrlEffectAnimate[5]	=	TargetJunXian_Frame_Part_Bk1_Flash5
	g_CtrlEffectAnimate[6]	=	TargetJunXian_Frame_Part_Bk1_Flash6
	g_CtrlEffectAnimate[7]	=	TargetJunXian_Frame_Part_Bk1_Flash7
	
	--tØ nhãn trang
	g_CtrlSubTable = {
		Equip = TargetJunXian_SelfEquip,
		Data = TargetJunXian_SelfData,
		Pet = TargetJunXian_Pet,
		Infant = TargetJunXian_Infant,
		Wuhun = TargetJunXian_Wuhun,
		Miji = TargetJunXian_Miji,
		ZhenYuan = TargetJunXian_ZhenYuan,
		JingMai = TargetJunXian_JingMai,
		ShenDing = TargetJunXian_ShenDing,
		JunXian = TargetJunXian_JunXian,
		Ride = TargetJunXian_Ride
	}
	-- m¾i b¡t ð¥u hoá v¸ trí
	g_TargetJunXian_Frame_UnifiedXPosition = TargetJunXian_Frame:GetProperty( "UnifiedXPosition" );
	g_TargetJunXian_Frame_UnifiedYPosition = TargetJunXian_Frame:GetProperty( "UnifiedYPosition" );
end


--*********************************
-- OnEvent
--*********************************
function TargetJunXian_OnEvent(event)
	-- Tá Khai UI
	
	if event == "UI_COMMAND" and tonumber(arg0) == 2022031381 then
	
	
		local nUIPos = Variable:GetVariable( "OtherUnionPos" );
		TargetJunXian_Frame:SetProperty( "UnifiedPosition", nUIPos );
		TargetJunXian_OnUpdateJunxianUI();
		-- bi¬u hi®n
		this:Show();
	end
	
	if ( event == "OPEN_OTHERJUNXIAN_PAGE" ) then
		
		-- this:Show();
	elseif ( event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" ) then
		TargetJunXian_Frame:SetProperty( "UnifiedXPosition", g_TargetJunXian_Frame_UnifiedXPosition );
		TargetJunXian_Frame:SetProperty( "UnifiedYPosition", g_TargetJunXian_Frame_UnifiedYPosition );
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		this:Hide();
	end
end


--*********************************
-- thanh Không kh±ng ki®n
--*********************************
function TargetJunXian_CleanupUIControls()
	

	--quân hàm tên (hi®p v¸ c¤p b§c)
	g_CtrlMilitaryRankName:SetText( "" )
	g_CtrlMilitaryRankName:SetToolTip("#{HXYSJ_141031_197}")
	--trß¾c m£t tß¾c v¸
	g_CtrlJueWeiRankName:SetText("")
	-- thuµc tính khu vñc
	g_CtrlTotalEffectText:SetText( "" )
	g_CtrlTotalExAttrText:SetText( "" )
	
	g_CtrlEquipButton[1]:SetActionItem(-1)
	g_CtrlEquipBKImage:SetProperty( "Image", g_EquipBkImage[0] )
	g_CtrlEquipAnimate_MaxLevel:Hide()
	
	for i = 1 , 7 do
		
		g_CtrlEffectName[ i ]:SetProperty( "Image", g_EffectLevelImage[ i ][ 0 ] )
		g_CtrlEffectImage[ i ]:SetProperty( "Image", g_EffectImage.unactive[ i ] )
		g_CtrlEffectImage[i]:SetToolTip("#{HXYSJ_141031_100}")
		g_CtrlEffectAnimate[i]:Hide()
	
	end	
	TargetJunXian_OnUpdateSubTableUI()
end


--*********************************
-- tØ nhãn trang
--*********************************
function TargetJunXian_OnUpdateSubTableUI()
	-- tØ nhãn trang
	g_CtrlSubTable.Equip:SetCheck( 0 );
	g_CtrlSubTable.Data:SetCheck( 0 );
	g_CtrlSubTable.Pet:SetCheck( 0 );
	g_CtrlSubTable.Infant:SetCheck( 0 );
	g_CtrlSubTable.Wuhun:SetCheck( 0 );
	g_CtrlSubTable.Miji:SetCheck( 0 );
	g_CtrlSubTable.ZhenYuan:SetCheck( 0 );
	g_CtrlSubTable.JingMai:SetCheck( 0 );
	g_CtrlSubTable.ShenDing:SetCheck( 0 );
	g_CtrlSubTable.JunXian:SetCheck( 1 );
	g_CtrlSubTable.Ride:SetCheck( 0 );
end


--*********************************
-- ð±i m¾i quân hàm m£t biên
--*********************************
function TargetJunXian_OnUpdateJunxianUI()
	-- thanh Không kh±ng ki®n
	TargetJunXian_CleanupUIControls()
	
	--quân hàm tên (hi®p v¸ c¤p b§c)
	local nRankLvl = DataPool:TgrJunXian_GetMilitaryRankLvl()
	if nRankLvl and nRankLvl > 0 then
		local szName = "Hi®p danh"
		strTemp =  string.format("#cfff263trß¾c m£t hi®p danh: %s", tostring( szName) )
		g_CtrlMilitaryRankName:SetText( strTemp)
	else
		g_CtrlMilitaryRankName:SetText("#{HXYSJ_141031_93}")
	end
	
	--trß¾c m£t tß¾c v¸
	local nJueWeiLevel = 0
	if nJueWeiLevel and nJueWeiLevel > 0 then
		local strJueWeiName = "Tß¾c v¸" -- Lua_GetNobilityName(nJueWeiLevel)
		local strTemp = string.format("#cfff263ngñ ban thß·ng tß¾c hàm: %s", tostring( strJueWeiName ))
		g_CtrlJueWeiRankName:SetText(strTemp)  
		g_CtrlJueWeiRankName:SetToolTip("#{HXYSJ_141031_97}")
	else
		g_CtrlJueWeiRankName:SetText("#{HXYSJ_141031_96}")
		g_CtrlJueWeiRankName:SetToolTip("#{HXYSJ_141031_98}")
	end
	
	
	g_CtrlTotalEffectText:SetText("#{HXYSJ_141031_99}")
	g_CtrlTotalExAttrText:SetText("#{HXYSJ_141031_99}") 
	
	g_CtrlEquipButton[1]:SetActionItem(-1)

	local ActionHXY = DataPool:UnEnumActionEx(0,"targetequip")
	if ActionHXY and ActionHXY:GetID() ~= 0 then
		
		local nEquipLevel = nRankLvl
		g_CtrlEquipButton[1]:SetActionItem(ActionHXY:GetID())
		
		if nEquipLevel and nEquipLevel >= 100 then
			g_CtrlEquipAnimate_MaxLevel:Show()
		end
		
		local nEquipGrade,nHXYType = DataPool:Lua_GetTgrHXYGrade(nHXYAction)
		
		if nEquipGrade ~= nil and g_EquipBkImage[nEquipGrade] ~= nil then
			g_CtrlEquipBKImage:SetProperty("Image" , g_EquipBkImage[nEquipGrade] )
		end
		local nEffectStr = ""
		local nExAttrStr = ""
		local nIsAnyEffectActive = 0
		for	i = 1, 7 do
			local iEffectLevel = nTab[i]
		
			local nIndex , iEffectLevel, iCost , iNeedHXYLevel , iValue = DataPool:Lua_GetTgrHXYEffect( i - 1 )
				
			if nIndex ~= nil then
				
				if iEffectLevel == 0 then  --???
					g_CtrlEffectImage[ i ]:SetProperty( "Image", g_EffectImage.unactive[ i ] )
										
					strTemp =  string.format( "#YHào hi®p thø ¤n hi®u quä: Giäm mi­n %s trÕng thái chßa kích hoÕt.", g_EffectImageTipName[i] )
					g_CtrlEffectImage[ i ]:SetToolTip(strTemp)
					
				else
					g_CtrlEffectImage[ i ]:SetProperty( "Image", g_EffectImage.active[ i ] )
					strTemp =   string.format( "#YHào hi®p thø ¤n hi®u quä: Giäm mi­n %s trÕng thái (%s c¤p) #rs· ch¸u %s th¶i gian giäm b¾t %s giây, thä nhi«u nh¤t giäm t¾i 1 giây.", g_EffectImageTipName[i] ,  tostring(iEffectLevel) ,g_EffectImageTipName[i] , tostring(iValue))
					--có tß¾c v¸
					if nJueWeiLevel and nJueWeiLevel > 0 then
					
						local nAddValueEffect = 333
						if nAddValueEffect then
							-- strTemp =  ScriptGlobal_Format( "#{HXYSJ_141031_141}", g_EffectImageTipName[i] ,  tostring(iEffectLevel) ,g_EffectImageTipName[i] , tostring(iValue),tostring(nAddValueEffect))
							strTemp =  string.format( "#YHào hi®p thø ¤n hi®u quä: Giäm mi­n %s trÕng thái (%s c¤p) #rs· ch¸u %s th¶i gian giäm b¾t %s giây, thä nhi«u nh¤t giäm t¾i 1 giây.", g_EffectImageTipName[i] ,  tostring(iEffectLevel) ,g_EffectImageTipName[i] , tostring(iValue))
						end
					end
					g_CtrlEffectImage[ i ]:SetToolTip(strTemp)
					
					strTemp =  string.format(g_EffectAttribInfo[i] , tostring(iValue))
					
					if nJueWeiLevel and nJueWeiLevel > 0  then
					
						local nAddValueEffect = 333---DataPool:Lua_GetHXYEffectRefixValue( i - 1 )
						if nAddValueEffect then
							strTemp =  string.format(g_EffectAttribInfoRefix[i] , tostring(iValue) , tostring(nAddValueEffect))
						end
					end
					nEffectStr = nEffectStr..strTemp.."#r"
					nIsAnyEffectActive = 1
					if iEffectLevel >= 20 then
						g_CtrlEffectAnimate[ i ] : Show()
					end
				end
				g_CtrlEffectName[ i ]:SetProperty( "Image", g_EffectLevelImage[ i ][ iEffectLevel ] )
			end
			
			local strExAttr = Lua_GetHXYExAttrInfo1(nHXYType,nEquipLevel,i)
			if strExAttr then
				nExAttrStr = nExAttrStr.."#cfff263"..tostring(strExAttr)
			end
			
			if nJueWeiLevel and nJueWeiLevel > 0 then
				local nRefixValue = 555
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
	TargetJunXian_UpdateGemContainer()
end


--*********************************
-- thu hoÕch quân hàm c¤p b§c
--*********************************
function TargetJunXian_GetMilitaryRankLvl(Int,nData)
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
function TargetJunXian_OnMoved()
	Variable:SetVariable( "OtherUnionPos", TargetJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
end


--*********************************
-- ðóng cØa cái nút
--*********************************
function TargetJunXian_CloseFunction()
	TargetJunXian_CleanupUIControls()
	PushEvent( "GEM_CONTAINER_CHECK", 18, 3 )
	this:Hide();
end

function TargetJunXian_ShowHelp()

	OpenYBShopReference("#{HXYSJ_141031_92}")
end
--*********************************
-- [trang b¸]nhãn
--*********************************
function TargetJunXian_SelfEquip_Page_Switch()
	Variable:SetVariable( "OtherUnionPos", TargetJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	SystemSetup:OpenEquipFrame( "other" );
	this:Hide();
end


--*********************************
-- [tß li®u]nhãn
--*********************************
function TargetJunXian_SelfData_Switch()
	Variable:SetVariable( "OtherUnionPos", TargetJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	SystemSetup:OpenPrivatePage( "other" )
	this:Hide();
end


--*********************************
-- [trân thú]nhãn
--*********************************
function TargetJunXian_Pet_Switch()
	Variable:SetVariable( "OtherUnionPos", TargetJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	SystemSetup:OpenPetFrame( "other" );
	this:Hide();
end


--*********************************
-- [ðÑa con]nhãn
--*********************************
function TargetJunXian_Infant_Switch()
	Variable:SetVariable( "OtherUnionPos", TargetJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",89014543)
	this:Hide()
end


--*********************************
-- [võ h°n]nhãn
--*********************************
function TargetJunXian_Wuhun_Switch()
	Variable:SetVariable( "OtherUnionPos", TargetJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	SystemSetup:OpenOtherWuhun();
	this:Hide()
end


--*********************************
-- [bí t¸ch]nhãn
--*********************************
function TargetJunXian_Miji_Page_Switch()
	Variable:SetVariable( "OtherUnionPos", TargetJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",201304023)
	this:Hide()
end


--*********************************
-- [chân nguyên]nhãn
--*********************************
function TargetJunXian_ZhenYuan_Page_Switch()
	Variable:SetVariable( "OtherUnionPos", TargetJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",1000000092)
	this:Hide()
end

--*********************************
-- [kinh mÕch]nhãn
--*********************************
function TargetJunXian_JingMai_Page_Switch()
	Variable:SetVariable( "OtherUnionPos", TargetJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	PushEvent("UI_COMMAND",2019012102)
	this:Hide()
end


--*********************************
-- [Th¥n Ðïnh]nhãn
--*********************************
function TargetJunXian_ShenDing_Page_Switch()
	Variable:SetVariable( "OtherUnionPos", TargetJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	local nLevel = CachedTarget:GetData("LEVEL",1);
	if nLevel == nil or nLevel < 15 then
		PushDebugMessage( "#{XLDL_140606_63}" );
	else
		PushEvent("UI_COMMAND",1000000086)
		this:Hide()
	end	
end


--*********************************
-- [quân hàm]nhãn
--*********************************
function TargetJunXian_JunXian_Page_Switch()
	Variable:SetVariable( "OtherUnionPos", TargetJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	Lua_OpenOtherJunxie(GetTargetMenuGUID())
	this:Hide()
end


--*********************************
-- [kÜ th×a]nhãn
--*********************************
function TargetJunXian_Ride_Page_Switch()
	Variable:SetVariable( "OtherUnionPos", TargetJunXian_Frame:GetProperty( "UnifiedPosition" ), 1 );
	Lua_ToggleTargetTianXingZhen(GetTargetMenuGUID())
	this:Hide()
end

function TargetJunXian_OpenBaoJian()
	Variable:SetVariable("OtherUnionPos", TargetJunXian_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",1000000083)
	this:Hide()
end


function TargetJunXian_BaoShiCheck_Clicked()
   PushEvent( "GEM_CONTAINER_CHECK", 18, 1 )
end

local g_TargetJunXian_TypeList =
{
	[1]  = { name="#{WBSS_120727_34}", gemConIndex=0,  equipIndex=0,  },    --- ??
	[2]  = { name="#{WBSS_120727_26}", gemConIndex=11, equipIndex=14, },    --- ??
	[3]  = { name="#{WBSS_120727_30}", gemConIndex=6,  equipIndex=6,  },    --- ?????
	[4]  = { name="#{WBSS_120727_31}", gemConIndex=8,  equipIndex=11, },    --- ?????
	[5]  = { name="#{WBSS_120727_32}", gemConIndex=9,  equipIndex=12, },    --- ?????
	[6]  = { name="#{WBSS_120727_33}", gemConIndex=10, equipIndex=13, },    --- ?????
	[7]  = { name="#{WBSS_120727_35}", gemConIndex=2,  equipIndex=2,  },    --- ??
	[8]  = { name="#{WBSS_120727_24}", gemConIndex=1,  equipIndex=1,  },    --- ??
	[9]  = { name="#{WBSS_120727_25}", gemConIndex=12, equipIndex=15, },    --- ??
	[10] = { name="#{WBSS_120727_27}", gemConIndex=3,  equipIndex=3,  },    --- ??
	[11] = { name="#{WBSS_120727_28}", gemConIndex=5,  equipIndex=5,  },    --- ??
	[12] = { name="#{WBSS_120727_29}", gemConIndex=4,  equipIndex=4,  },    --- ??
	[13] = { name="#{WBSS_120727_36}", gemConIndex=7,  equipIndex=7,  },    --- ??
	[14] = { name="#{WBSS_120727_37}", gemConIndex=13, equipIndex=17, },    --- ??
	[15] = { name="#{WBSS_120727_39}", gemConIndex=15, equipIndex=19, },    --- ??
	[16] = { name="#{WBSS_120727_38}", gemConIndex=14, equipIndex=18, },    --- ??
	[17] = { name="Phù thÕch truy«n thuyªt", gemConIndex=16, equipIndex=20, },    --- ????
	[18] = { name="#{HXYSJ_141031_131}", gemConIndex=17, equipIndex=21, },    --- ???
}


--- bi¬u hi®n nhân thân thßþng bäo thÕch trang b¸ v¸
function TargetJunXian_UpdateGemContainer( )
    -- Kham Van Bao da bo (29/10/2026): chi giu vach toi
    TargetJunXian_Frame_Part_Bk8_red : Hide()
    TargetJunXian_Frame_Part_Bk8_green : Hide()
    TargetJunXian_Frame_Part_Bk8_BaoShiCheckBK : Show()
    do return end
    local ret = TargetJunXian_Can_SwitchGem( 18 )
    if ret == 1 then
        --- bình thß¶ng thái: Ngß¶i ch½i h÷c ðßþc M£c trong bäo kh¯ tùy thân trao ð±i, trang b¸ v¸ thßþng t°n tÕi trang b¸ thä t¤t cä trang b¸ v¸ thßþng bäo thÕch ð«u có th¬ tiªn hành trao ð±i khi
        TargetJunXian_Frame_Part_Bk8_green : Enable()
        TargetJunXian_Frame_Part_Bk8_green : Show()
        TargetJunXian_Frame_Part_Bk8_green : SetToolTip( "#{WBSS_120727_44}" )
        TargetJunXian_Frame_Part_Bk8_red   : Hide()
    else
        --- d¸ thß¶ng thái: Ngß¶i ch½i h÷c ðßþc M£c trong bäo kh¯ tùy thân trao ð±i, trang b¸ v¸ thßþng không t°n tÕi trang b¸ ho£c phi t¤t cä trang b¸ v¸ thßþng bäo thÕch ð«u có th¬ tiªn hành trao ð±i khi
        TargetJunXian_Frame_Part_Bk8_red   : Enable()
        TargetJunXian_Frame_Part_Bk8_red   : Show()
        TargetJunXian_Frame_Part_Bk8_red   : SetToolTip( "#{WBSS_120727_44}" )
        TargetJunXian_Frame_Part_Bk8_green : Hide()
    end

end
function Lua_SplitWearedEquipGemr(nEquipPoint)
	local isHaveEquip, gemIndex1, gemIndex2, gemIndex3, gemIndex4 = 0,0,0,0,0
	local theAction = EnumAction(nEquipPoint, "equip");
	if theAction:GetID() ~= 0 then
		isHaveEquip = 1
		gemIndex1 = 0
		gemIndex2 = 0
		gemIndex3 = 0
		gemIndex4 = 0
	end
	return isHaveEquip, gemIndex1, gemIndex2, gemIndex3, gemIndex4
end
function Lua_SplitWearedEquipGem_Other(nEquipPoint)
	local isHaveEquip, gemIndex1, gemIndex2, gemIndex3, gemIndex4 = 0,0,0,0,0
	local theAction = EnumAction(nEquipPoint, "targetequip");
	if theAction:GetID() ~= 0 then
		isHaveEquip = 1
		gemIndex1 = 0
		gemIndex2 = 0
		gemIndex3 = 0
		gemIndex4 = 0
	end
	return isHaveEquip, gemIndex1, gemIndex2, gemIndex3, gemIndex4
end

function TargetJunXian_Can_SwitchGem( curSel )
    -- local equipPoint = g_TargetJunXian_TypeList[curSel].equipIndex
    -- local gemConPos  = g_TargetJunXian_TypeList[curSel].gemConIndex

    -- --- nh§n ðßþc trang b¸ thßþng bäo thÕch
    -- local equipIndex, gemHole, equipGem1, equipGem2, equipGem3, equipGem4 = Lua_SplitWearedEquipGemr( equipPoint )
    -- local equipTypeList = {}
    -- local gemIndexList  = {}
    -- gemIndexList[1] = equipGem1
    -- gemIndexList[2] = equipGem2
    -- gemIndexList[3] = equipGem3
    -- gemIndexList[4] = equipGem4
    -- if equipIndex ~= -1 then
        -- for i = 1, 4 do
            -- if gemIndexList[i] > 0 then
                -- equipTypeList[i] = TargetJunXian_GetGemTypeByIndex( gemIndexList[i] )
            -- else
                -- equipTypeList[i] = -1
            -- end
        -- end
    -- else
        -- --- không có trang b¸
        -- return 0
    -- end

    -- --- tiªp theo nh§n ðßþc trang b¸ v¸ thßþng bäo thÕch loÕi hình
    -- local gemConTypeList  = { }
    -- local bHaveGemCon     = 0       ---  trang b¸ v¸ thßþng hay không có bäo thÕch
    -- local conGem1, conGem2, conGem3, conGem4 = Lua_GetGemContainer_Gem(conPos)
    -- gemConTypeList[1] = conGem1
    -- gemConTypeList[2] = conGem2
    -- gemConTypeList[3] = conGem3
    -- gemConTypeList[4] = conGem4
    -- for i = 1, 4 do
        -- local nItemID, tmpGemType
        -- nItemID, _, tmpGemType = nEquipGemData[i],_,EquipBaoshiChange_GetGemTypeByIndex( nEquipGemData[i] )
        -- if nItemID ~= -1 then
            -- gemConTypeList[i] = tmpGemType
            -- bHaveGemCon       = 1
        -- else
            -- gemConTypeList[i] = -1
        -- end
    -- end
    -- if bHaveGemCon == 0 then
        -- return 0
    -- end

    -- --- phán ðoán trang b¸ v¸ thßþng t¤t cä bäo thÕch ð¯i Ñng ðích mßu ti«n trang b¸ thßþng kh±ng v¸ hay không ð«u t°n tÕi bäo thÕch
    -- for i = 1, 4 do
        -- --- nªu trang b¸ v¸ thßþng có bäo thÕch
        -- if gemConTypeList[i] > 0 then
            -- -- phán ðoán trang b¸ v¸ thßþng t¤t cä bäo thÕch ð¯i Ñng ðích mßu ti«n trang b¸ thßþng kh±ng v¸ hay không ð«u t°n tÕi bäo thÕch
            -- if equipTypeList[i] <= 0 then
                -- return 0
            -- end
            -- equipTypeList[i] = gemConTypeList[i]
        -- end
    -- end

    --- phán ðoán trao ð±i sau, trß¾c m£t trang b¸ ti«n ba kh±ng hay không s¨ xu¤t hi®n ð°ng loÕi hình bäo thÕch
    -- if equipTypeList[1] > 0 then
        -- if ( equipTypeList[1] == equipTypeList[2] ) or ( equipTypeList[1] == equipTypeList[3] ) then
            -- return 0
        -- end
    -- end

    -- if equipTypeList[2] > 0 then
        -- if ( equipTypeList[1] == equipTypeList[2] ) or ( equipTypeList[2] == equipTypeList[3] ) then
            -- return 0
        -- end
    -- end

    -- if equipTypeList[3] > 0 then
        -- if ( equipTypeList[1] == equipTypeList[3] ) or ( equipTypeList[2] == equipTypeList[3] ) then
            -- return 0
        -- end
    -- end

    return 1
end

--- cån cÑ v§t ph¦m danh sách hào ðªn nh§n ðßþc v§t ph¦m loÕi hình
function TargetJunXian_GetGemTypeByIndex( itemTblIdx )
     if itemTblIdx == nil or itemTblIdx <= 0 then
        return -1
    end

    local tmpValue = math.mod( itemTblIdx, 100000 )
    local itemType = math.floor( tmpValue / 1000 )
    return itemType
end

function TargetJunXian_OpenWuYi()
	Variable:SetVariable("OtherUnionPos", TargetJunXian_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019012005)
	this:Hide()
end

function TargetJunXian_OpenShenQi()
	Variable:SetVariable("OtherUnionPos", TargetJunXian_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI_Target")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_Parameter(0,GetTargetMenuGUID())
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
	this:Hide()
end

function TargetJunXian_Armor_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJunXian_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022110901)
	this:Hide()
end

function Lua_EnumHXYDatar(nItemID)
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
function Lua_GetHXYEffectr(nType,nLevel)
	local nIndex , iCost , iNeedHXYLevel , iValue = nil,0,0,0,0
	local nHXYEffectTab = {
		{0,0,1000,1,0},
		{0,1,100,10,100},
		{0,2,150,10,200},
		{0,3,210,15,300},
		{0,4,280,20,400},
		{0,5,360,25,500},
		{0,6,450,30,600},
		{0,7,550,35,700},
		{0,8,660,40,800},
		{0,9,780,45,900},
		{0,10,910,50,1000},
		{0,11,1050,55,1100},
		{0,12,1200,60,1200},
		{0,13,1360,65,1300},
		{0,14,1530,70,1400},
		{0,15,1710,75,1500},
		{0,16,1900,80,1600},
		{0,17,2100,85,1700},
		{0,18,2310,90,1800},
		{0,19,2530,95,1900},
		{0,20,-1,100,2000},
		{1,0,1000,1,0},
		{1,1,100,10,100},
		{1,2,150,10,200},
		{1,3,210,15,300},
		{1,4,280,20,400},
		{1,5,360,25,500},
		{1,6,450,30,600},
		{1,7,550,35,700},
		{1,8,660,40,800},
		{1,9,780,45,900},
		{1,10,910,50,1000},
		{1,11,1050,55,1100},
		{1,12,1200,60,1200},
		{1,13,1360,65,1300},
		{1,14,1530,70,1400},
		{1,15,1710,75,1500},
		{1,16,1900,80,1600},
		{1,17,2100,85,1700},
		{1,18,2310,90,1800},
		{1,19,2530,95,1900},
		{1,20,-1,100,2000},
		{2,0,1000,1,0},
		{2,1,100,10,100},
		{2,2,150,10,200},
		{2,3,210,15,300},
		{2,4,280,20,400},
		{2,5,360,25,500},
		{2,6,450,30,600},
		{2,7,550,35,700},
		{2,8,660,40,800},
		{2,9,780,45,900},
		{2,10,910,50,1000},
		{2,11,1050,55,1100},
		{2,12,1200,60,1200},
		{2,13,1360,65,1300},
		{2,14,1530,70,1400},
		{2,15,1710,75,1500},
		{2,16,1900,80,1600},
		{2,17,2100,85,1700},
		{2,18,2310,90,1800},
		{2,19,2530,95,1900},
		{2,20,-1,100,2000},
		{3,0,1000,1,0},
		{3,1,100,10,100},
		{3,2,150,10,200},
		{3,3,210,15,300},
		{3,4,280,20,400},
		{3,5,360,25,500},
		{3,6,450,30,600},
		{3,7,550,35,700},
		{3,8,660,40,800},
		{3,9,780,45,900},
		{3,10,910,50,1000},
		{3,11,1050,55,1100},
		{3,12,1200,60,1200},
		{3,13,1360,65,1300},
		{3,14,1530,70,1400},
		{3,15,1710,75,1500},
		{3,16,1900,80,1600},
		{3,17,2100,85,1700},
		{3,18,2310,90,1800},
		{3,19,2530,95,1900},
		{3,20,-1,100,2000},
		{4,0,1000,1,0},
		{4,1,100,10,100},
		{4,2,150,10,200},
		{4,3,210,15,300},
		{4,4,280,20,400},
		{4,5,360,25,500},
		{4,6,450,30,600},
		{4,7,550,35,700},
		{4,8,660,40,800},
		{4,9,780,45,900},
		{4,10,910,50,1000},
		{4,11,1050,55,1100},
		{4,12,1200,60,1200},
		{4,13,1360,65,1300},
		{4,14,1530,70,1400},
		{4,15,1710,75,1500},
		{4,16,1900,80,1600},
		{4,17,2100,85,1700},
		{4,18,2310,90,1800},
		{4,19,2530,95,1900},
		{4,20,-1,100,2000},
		{5,0,1000,1,0},
		{5,1,100,10,100},
		{5,2,150,10,200},
		{5,3,210,15,300},
		{5,4,280,20,400},
		{5,5,360,25,500},
		{5,6,450,30,600},
		{5,7,550,35,700},
		{5,8,660,40,800},
		{5,9,780,45,900},
		{5,10,910,50,1000},
		{5,11,1050,55,1100},
		{5,12,1200,60,1200},
		{5,13,1360,65,1300},
		{5,14,1530,70,1400},
		{5,15,1710,75,1500},
		{5,16,1900,80,1600},
		{5,17,2100,85,1700},
		{5,18,2310,90,1800},
		{5,19,2530,95,1900},
		{5,20,-1,100,2000},
		{6,0,1000,1,0},
		{6,1,100,10,100},
		{6,2,150,10,200},
		{6,3,210,15,300},
		{6,4,280,20,400},
		{6,5,360,25,500},
		{6,6,450,30,600},
		{6,7,550,35,700},
		{6,8,660,40,800},
		{6,9,780,45,900},
		{6,10,910,50,1000},
		{6,11,1050,55,1100},
		{6,12,1200,60,1200},
		{6,13,1360,65,1300},
		{6,14,1530,70,1400},
		{6,15,1710,75,1500},
		{6,16,1900,80,1600},
		{6,17,2100,85,1700},
		{6,18,2310,90,1800},
		{6,19,2530,95,1900},
		{6,20,-1,100,2000},
	}
	for i = 1,table.getn(nHXYEffectTab) do
		if nType == nHXYEffectTab[i][1] and nLevel == nHXYEffectTab[i][2] then
			nIndex = 1;
			iCost =  nHXYEffectTab[i][3]
			iNeedHXYLevel = nHXYEffectTab[i][4]
			iValue = HXY_EffectTime[nLevel]
			break
		end
	end
	return nIndex , iCost , iNeedHXYLevel , iValue
end

function Lua_GetHXYExAttrInfo1(nHXYType,nGrowLevel,nIndex)
	local nExAttrData = {18199,281,1775,592,166,31,51}
	local nExAttrType = {"#{equip_attr_maxhp} +%d","","#{equip_attr_hit} +%d","#{equip_attr_miss} +%d","#{equip_attr_con} +%d","#{equip_attr_all} +%d","#{equip_attr_all} +%d"}
	local nExAttrType_2 = {"#{equip_attr_attack_poison} +%d","#{equip_attr_attack_light} +%d","#{equip_attr_attack_fire} +%d","#{equip_attr_attack_cold} +%d"}
	local nExAttrType_3 = {"#{equip_attr_resistother_poison} +%d","#{equip_attr_resistother_light} +%d","#{equip_attr_resistother_fire} +%d","#{equip_attr_resistother_cold} +%d"}
	local nFinalData = ""
	if nIndex == 2 then
		nFinalData = string.format(nExAttrType_2[nHXYType],math.ceil(nExAttrData[nIndex] * (nGrowLevel/100)))..""
	elseif nIndex == 7 then
		nFinalData = string.format(nExAttrType_3[nHXYType],math.ceil(nExAttrData[nIndex] * (nGrowLevel/100)))..""
	else
		nFinalData = string.format(nExAttrType[nIndex],math.ceil(nExAttrData[nIndex] * (nGrowLevel/100)))..""
	end
	return nFinalData
end
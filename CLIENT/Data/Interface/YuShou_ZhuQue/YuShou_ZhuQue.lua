--ngñ thú chi nói  Tiêu Dao TØ
--bän k¸ch bän g¯c gi¾i hÕn H÷c trao ð±i sØ døng, c¤m dùng cho buôn bán sØ døng
local m_PointArray_Button = {}

local m_PointArray_NoActived = {}
local m_PointArray_Actived_Possession = {}
local m_AnimateArray_Actived = {}
local m_AnimateArray_CanActived = {}

local m_AnimateArray_ArrowPointActived = {}

local effect = {}


local m_pmPointIndex = {0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,
20,21,22,23,24,25,26,27,28}
local m_Effect= {
{0,0,0,0,0,0,0,0,0,0,0,0,0,0},{2,0,0,0,0,0,0,0,0,0,0,0,0,0},{2,2,0,0,0,0,0,0,0,0,0,0,0,0},{2,2,2,0,0,0,0,0,0,0,0,0,0,0},{2,2,2,2,0,0,0,0,0,0,0,0,0,0},{2,2,2,2,2,0,0,0,0,0,0,0,0,0},
{2,2,2,2,2,2,0,0,0,0,0,0,0,0},{2,2,2,2,2,2,2,0,0,0,0,0,0,0},{2,2,2,2,2,2,2,2,0,0,0,0,0,0},{2,2,2,2,2,2,2,2,2,0,0,0,0,0},{2,2,2,2,2,2,2,2,2,2,0,0,0,0},{2,2,2,2,2,2,2,2,2,2,2,0,0,0},{2,2,2,2,2,2,2,2,2,2,2,2,0,0},
{2,2,2,2,2,2,2,2,2,2,2,2,2,0},{2,2,2,2,2,2,2,2,2,2,2,2,2,2},{4,2,2,2,2,2,2,2,2,2,2,2,2,2},{4,4,2,2,2,2,2,2,2,2,2,2,2,2},{4,4,4,2,2,2,2,2,2,2,2,2,2,2},{4,4,4,4,2,2,2,2,2,2,2,2,2,2},{4,4,4,4,4,2,2,2,2,2,2,2,2,2},
{4,4,4,4,4,4,2,2,2,2,2,2,2,2},{4,4,4,4,4,4,4,2,2,2,2,2,2,2},{4,4,4,4,4,4,4,4,2,2,2,2,2,2},{4,4,4,4,4,4,4,4,4,2,2,2,2,2},{4,4,4,4,4,4,4,4,4,4,2,2,2,2},{4,4,4,4,4,4,4,4,4,4,4,2,2,2},{4,4,4,4,4,4,4,4,4,4,4,4,2,2},
{4,4,4,4,4,4,4,4,4,4,4,4,4,2},{4,4,4,4,4,4,4,4,4,4,4,4,4,4},{14,4,4,4,4,4,4,4,4,4,4,4,4,4},{18,4,4,4,4,4,4,4,4,4,4,4,4,4},{18,8,4,4,4,4,4,4,4,4,4,4,4,4},{18,8,8,4,4,4,4,4,4,4,4,4,4,4},{18,8,8,8,4,4,4,4,4,4,4,4,4,4},
{18,8,8,8,8,4,4,4,4,4,4,4,4,4},{18,8,8,8,8,8,4,4,4,4,4,4,4,4},{18,8,8,8,8,8,8,4,4,4,4,4,4,4},{18,8,8,8,8,8,8,8,4,4,4,4,4,4},{18,8,8,8,8,8,8,8,8,4,4,4,4,4},{18,8,8,8,8,8,8,8,8,8,4,4,4,4},{18,8,8,8,8,8,8,8,8,8,8,4,4,4},
{18,8,8,8,8,8,8,8,8,8,8,8,4,4},{18,8,8,8,8,8,8,8,8,8,8,8,8,4},{18,8,8,8,8,8,8,8,8,8,8,8,8,8},{22,8,8,8,8,8,8,8,8,8,8,8,8,8},{22,12,8,8,8,8,8,8,8,8,8,8,8,8},{22,12,12,8,8,8,8,8,8,8,8,8,8,8},{22,12,12,12,8,8,8,8,8,8,8,8,8,8},
{22,12,12,12,12,8,8,8,8,8,8,8,8,8},{22,12,12,12,12,12,8,8,8,8,8,8,8,8},{22,12,12,12,12,12,12,8,8,8,8,8,8,8},{22,12,12,12,12,12,12,12,8,8,8,8,8,8},{22,12,12,12,12,12,12,12,12,8,8,8,8,8},{22,12,12,12,12,12,12,12,12,12,8,8,8,8},
{22,12,12,12,12,12,12,12,12,12,12,8,8,8},{22,12,12,12,12,12,12,12,12,12,12,12,8,8},{22,12,12,12,12,12,12,12,12,12,12,12,12,8},{22,12,12,12,12,12,12,12,12,12,12,12,12,12},{22,12,12,12,12,12,12,12,12,12,12,22,12,12},{28,12,12,12,12,12,12,12,12,12,12,22,12,12},
{28,18,12,12,12,12,12,12,12,12,12,22,12,12},{28,18,18,12,12,12,12,12,12,12,12,22,12,12},{28,18,18,18,12,12,12,12,12,12,12,22,12,12},{28,18,18,18,18,12,12,12,12,12,12,22,12,12},{28,18,18,18,18,18,12,12,12,12,12,22,12,12},{28,18,18,18,18,18,18,12,12,12,12,22,12,12},
{28,18,18,18,18,18,18,18,12,12,12,22,12,12},{28,18,18,18,18,18,18,18,18,12,12,22,12,12},{28,18,18,18,18,18,18,18,18,18,12,22,12,12},{28,18,18,18,18,18,18,18,18,18,18,22,12,12},{28,18,18,18,18,18,18,18,18,18,18,28,12,12},{28,18,18,18,18,18,18,18,18,18,18,28,18,12},
{28,18,18,18,18,18,18,18,18,18,18,28,18,18},{34,18,18,18,18,18,18,18,18,18,18,28,18,18},{34,24,18,18,18,18,18,18,18,18,18,28,18,18},{34,24,24,18,18,18,18,18,18,18,18,28,18,18},{34,24,24,24,18,18,18,18,18,18,18,28,18,18},{34,24,24,24,24,18,18,18,18,18,18,28,18,18},
{34,24,24,24,24,24,18,18,18,18,18,28,18,18},{34,24,24,24,24,24,24,18,18,18,18,28,18,18},{34,24,24,24,24,24,24,24,18,18,18,28,18,18},{34,24,24,24,24,24,24,24,24,18,18,28,18,18},{34,24,24,24,24,24,24,24,24,24,18,28,18,18},{34,24,24,24,24,24,24,24,24,24,24,28,18,18},
{34,24,24,24,24,24,24,24,24,24,24,34,18,18},{34,24,24,24,24,24,24,24,24,24,24,34,24,18},{34,24,24,24,24,24,24,24,24,24,24,34,24,24},{44,24,24,24,24,24,24,24,24,24,24,34,24,24},{52,24,24,24,24,24,24,24,24,24,24,34,24,24},{52,32,24,24,24,24,24,24,24,24,24,34,24,24},
{52,32,32,24,24,24,24,24,24,24,24,34,24,24},{52,32,32,32,24,24,24,24,24,24,24,34,24,24},{52,32,32,32,32,24,24,24,24,24,24,34,24,24},{52,32,32,32,32,32,24,24,24,24,24,34,24,24},{52,32,32,32,32,32,32,24,24,24,24,34,24,24},{52,32,32,32,32,32,32,32,24,24,24,34,24,24},
{52,32,32,32,32,32,32,32,32,24,24,34,24,24},{52,32,32,32,32,32,32,32,32,32,24,34,24,24},{52,32,32,32,32,32,32,32,32,32,32,34,24,24},{52,32,32,32,32,32,32,32,32,32,32,42,24,24},{52,32,32,32,32,32,32,32,32,32,32,42,32,24},{52,32,32,32,32,32,32,32,32,32,32,42,32,32},
{60,32,32,32,32,32,32,32,32,32,32,42,32,32},{60,40,32,32,32,32,32,32,32,32,32,42,32,32},{60,40,40,32,32,32,32,32,32,32,32,42,32,32},{60,40,40,40,32,32,32,32,32,32,32,42,32,32},{60,40,40,40,40,32,32,32,32,32,32,42,32,32},{60,40,40,40,40,40,32,32,32,32,32,42,32,32},{60,40,40,40,40,40,40,32,32,32,32,42,32,32},
{60,40,40,40,40,40,40,40,32,32,32,42,32,32},{60,40,40,40,40,40,40,40,40,32,32,42,32,32},{60,40,40,40,40,40,40,40,40,40,32,42,32,32},{60,40,40,40,40,40,40,40,40,40,40,42,32,32},{60,40,40,40,40,40,40,40,40,40,40,50,32,32},{60,40,40,40,40,40,40,40,40,40,40,50,40,32},
{60,40,40,40,40,40,40,40,40,40,40,50,40,40},{60,40,40,40,40,40,40,40,40,50,50,50,40,40}
}

local m_pmEffectString = {
	"#{YSSJ_140818_81}#{YSSJ_140818_83}" ,
	"#{YSSJ_140818_81}#{YSSJ_140818_84}" ,
	"#{YSSJ_140818_81}#{YSSJ_140818_85}" ,
	"#{YSSJ_140818_81}#{YSSJ_140818_86}" ,
	"#{YSSJ_140818_81}#{YSSJ_140818_87}" ,
	"#{YSSJ_140818_81}#{YSSJ_140818_88}" ,
	"#{YSSJ_140818_81}#{YSSJ_140818_89}" ,
	"#{YSSJ_140818_81}#{YSSJ_140818_90}" ,
	"#{YSSJ_140818_81}#{YSSJ_140818_91}" ,

	"#{YSSJ_140818_82}#{YSSJ_140818_92}" ,
	"#{YSSJ_140818_82}#{YSSJ_140818_93}" ,
	"#{YSSJ_140818_82}#{YSSJ_140818_94}" ,
	"#{YSSJ_140818_82}#{YSSJ_140818_95}" ,
	"#{YSSJ_140818_82}#{YSSJ_140818_96}" ,
}


local m_TextCtr_TotalEffect = {}

local m_ButtonFightImage_Small = {

	"set:ButtonYuShou01 image:ButtonYuShouCZX_Normal" ,  	--normal
	"set:ButtonYuShou01 image:ButtonYuShouCZX_Hover",		--hover
	"set:ButtonYuShou01 image:ButtonYuShouCZX_Pushed",		--pushed

}

local m_ButtonFightImage_Big = {

	"set:ButtonYuShou01 image:ButtonYuShouCZD_Normal" ,  	--normal
	"set:ButtonYuShou01 image:ButtonYuShouCZD_Hover",		--hover
	"set:ButtonYuShou01 image:ButtonYuShouCZD_Pushed",		--pushed

}

local m_ButtonPossessionImage_Small = {

	"set:ButtonYuShou01 image:ButtonYuShouFTX_Normal" ,  	--normal
	"set:ButtonYuShou01 image:ButtonYuShouFTX_Hover",		--hover
	"set:ButtonYuShou01 image:ButtonYuShouFTX_Pushed",		--pushed

}

local m_ButtonPossessionImage_Big = {

	"set:ButtonYuShou01 image:ButtonYuShouFTD_Normal" ,  	--normal
	"set:ButtonYuShou01 image:ButtonYuShouFTD_Hover",		--hover
	"set:ButtonYuShou01 image:ButtonYuShouFTD_Pushed",		--pushed

}

local m_ButtonUnActiveImage_Small = {

	"set:ButtonYuShou01 image:ButtonYuShouHS_Normal" ,  	--normal
	"set:ButtonYuShou01 image:ButtonYuShouHS_Hover",		--hover
	"set:ButtonYuShou01 image:ButtonYuShouHS_Pushed",		--pushed

}

local m_ButtonUnActiveImage_Big = {

	"set:ButtonYuShou01 image:ButtonYuShouHS_Normal" ,  	--normal
	"set:ButtonYuShou01 image:ButtonYuShouHS_Hover",		--hover
	"set:ButtonYuShou01 image:ButtonYuShouHS_Pushed",		--pushed

}

function YuShou_ZhuQue_PreLoad()

	this:RegisterEvent("UI_COMMAND")

end

function YuShou_ZhuQue_OnLoad()
	--chßa kích hoÕt
	m_PointArray_NoActived[1]	 = YuShou_ZhuQue_PointA01
	m_PointArray_NoActived[2]	 = YuShou_ZhuQue_PointA02
	m_PointArray_NoActived[3]	 = YuShou_ZhuQue_PointA03
	m_PointArray_NoActived[4]	 = YuShou_ZhuQue_PointA04
	m_PointArray_NoActived[5]	 = YuShou_ZhuQue_PointA05
	m_PointArray_NoActived[6]	 = YuShou_ZhuQue_PointA06
	m_PointArray_NoActived[7]	 = YuShou_ZhuQue_PointA07
	m_PointArray_NoActived[8]	 = YuShou_ZhuQue_PointA08
	m_PointArray_NoActived[9]	 = YuShou_ZhuQue_PointA09
	m_PointArray_NoActived[10]	 = YuShou_ZhuQue_PointA10
	m_PointArray_NoActived[11]	 = YuShou_ZhuQue_PointA11
	m_PointArray_NoActived[12]	 = YuShou_ZhuQue_PointA12
	m_PointArray_NoActived[13]	 = YuShou_ZhuQue_PointA13
	m_PointArray_NoActived[14]	 = YuShou_ZhuQue_PointA14
	m_PointArray_NoActived[15]	 = YuShou_ZhuQue_PointA15
	m_PointArray_NoActived[16]	 = YuShou_ZhuQue_PointA16
	m_PointArray_NoActived[17]	 = YuShou_ZhuQue_PointA17
	m_PointArray_NoActived[18]	 = YuShou_ZhuQue_PointA18
	m_PointArray_NoActived[19]	 = YuShou_ZhuQue_PointA19
	m_PointArray_NoActived[20]	 = YuShou_ZhuQue_PointA20
	m_PointArray_NoActived[21]	 = YuShou_ZhuQue_PointA21
	m_PointArray_NoActived[22]	 = YuShou_ZhuQue_PointA22
	m_PointArray_NoActived[23]	 = YuShou_ZhuQue_PointA23
	m_PointArray_NoActived[24]	 = YuShou_ZhuQue_PointA24
	m_PointArray_NoActived[25]	 = YuShou_ZhuQue_PointA25
	m_PointArray_NoActived[26]	 = YuShou_ZhuQue_PointA26
	m_PointArray_NoActived[27]	 = YuShou_ZhuQue_PointA27
	m_PointArray_NoActived[28]	 = YuShou_ZhuQue_PointA28
	m_PointArray_NoActived[29]	 = YuShou_ZhuQue_PointA29
	--ðã kích hoÕt xu¤t chiªn
	m_PointArray_Button[1] = YuShou_ZhuQue_Point01
	m_PointArray_Button[2] =	YuShou_ZhuQue_Point02
	m_PointArray_Button[3] =	YuShou_ZhuQue_Point03
	m_PointArray_Button[4] =	YuShou_ZhuQue_Point04
	m_PointArray_Button[5] =	YuShou_ZhuQue_Point05
	m_PointArray_Button[6] =	YuShou_ZhuQue_Point06
	m_PointArray_Button[7] =	YuShou_ZhuQue_Point07
	m_PointArray_Button[8] =	YuShou_ZhuQue_Point08
	m_PointArray_Button[9] =	YuShou_ZhuQue_Point09
	m_PointArray_Button[10] =	YuShou_ZhuQue_Point10
	m_PointArray_Button[11] =	YuShou_ZhuQue_Point11
	m_PointArray_Button[12] =	YuShou_ZhuQue_Point12
	m_PointArray_Button[13] =	YuShou_ZhuQue_Point13
	m_PointArray_Button[14] =	YuShou_ZhuQue_Point14
	m_PointArray_Button[15] =	YuShou_ZhuQue_Point15
	m_PointArray_Button[16] =	YuShou_ZhuQue_Point16
	m_PointArray_Button[17] =	YuShou_ZhuQue_Point17
	m_PointArray_Button[18] =	YuShou_ZhuQue_Point18
	m_PointArray_Button[19] =	YuShou_ZhuQue_Point19
	m_PointArray_Button[20] =	YuShou_ZhuQue_Point20
	m_PointArray_Button[21] =	YuShou_ZhuQue_Point21
	m_PointArray_Button[22] =	YuShou_ZhuQue_Point22
	m_PointArray_Button[23] =	YuShou_ZhuQue_Point23
	m_PointArray_Button[24] =	YuShou_ZhuQue_Point24
	m_PointArray_Button[25] =	YuShou_ZhuQue_Point25
	m_PointArray_Button[26] =	YuShou_ZhuQue_Point26
	m_PointArray_Button[27] =	YuShou_ZhuQue_Point27
	m_PointArray_Button[28] =	YuShou_ZhuQue_Point28
	m_PointArray_Button[29] =	YuShou_ZhuQue_Point29
	--ðã kích hoÕt chiªm ðßþc
	m_PointArray_Actived_Possession[1]	 = YuShou_ZhuQue_Point01_T
	m_PointArray_Actived_Possession[2]	 = YuShou_ZhuQue_Point02_T
	m_PointArray_Actived_Possession[3]	 = YuShou_ZhuQue_Point03_T
	m_PointArray_Actived_Possession[4]	 = YuShou_ZhuQue_Point04_T
	m_PointArray_Actived_Possession[5]	 = YuShou_ZhuQue_Point05_T
	m_PointArray_Actived_Possession[6]	 = YuShou_ZhuQue_Point06_T
	m_PointArray_Actived_Possession[7]	 = YuShou_ZhuQue_Point07_T
	m_PointArray_Actived_Possession[8]	 = YuShou_ZhuQue_Point08_T
	m_PointArray_Actived_Possession[9]	 = YuShou_ZhuQue_Point09_T
	m_PointArray_Actived_Possession[10]	 = YuShou_ZhuQue_Point10_T
	m_PointArray_Actived_Possession[11]	 = YuShou_ZhuQue_Point11_T
	m_PointArray_Actived_Possession[12]	 = YuShou_ZhuQue_Point12_T
	m_PointArray_Actived_Possession[13]	 = YuShou_ZhuQue_Point13_T
	m_PointArray_Actived_Possession[14]	 = YuShou_ZhuQue_Point14_T
	m_PointArray_Actived_Possession[15]	 = YuShou_ZhuQue_Point15_T
	m_PointArray_Actived_Possession[16]	 = YuShou_ZhuQue_Point16_T
	m_PointArray_Actived_Possession[17]	 = YuShou_ZhuQue_Point17_T
	m_PointArray_Actived_Possession[18]	 = YuShou_ZhuQue_Point18_T
	m_PointArray_Actived_Possession[19]	 = YuShou_ZhuQue_Point19_T
	m_PointArray_Actived_Possession[20]	 = YuShou_ZhuQue_Point20_T
	m_PointArray_Actived_Possession[21]	 = YuShou_ZhuQue_Point21_T
	m_PointArray_Actived_Possession[22]	 = YuShou_ZhuQue_Point22_T
	m_PointArray_Actived_Possession[23]	 = YuShou_ZhuQue_Point23_T
	m_PointArray_Actived_Possession[24]	 = YuShou_ZhuQue_Point24_T
	m_PointArray_Actived_Possession[25]	 = YuShou_ZhuQue_Point25_T
	m_PointArray_Actived_Possession[26]	 = YuShou_ZhuQue_Point26_T
	m_PointArray_Actived_Possession[27]	 = YuShou_ZhuQue_Point27_T
	m_PointArray_Actived_Possession[28]	 = YuShou_ZhuQue_Point28_T
	m_PointArray_Actived_Possession[29]	 = YuShou_ZhuQue_Point29_T
	--kích hoÕt khi ð£c hi®u
	m_AnimateArray_Actived[1]	 = YuShou_ZhuQue_PointB01
	m_AnimateArray_Actived[2]	 = YuShou_ZhuQue_PointB02
	m_AnimateArray_Actived[3]	 = YuShou_ZhuQue_PointB03
	m_AnimateArray_Actived[4]	 = YuShou_ZhuQue_PointB04
	m_AnimateArray_Actived[5]	 = YuShou_ZhuQue_PointB05
	m_AnimateArray_Actived[6]	 = YuShou_ZhuQue_PointB06
	m_AnimateArray_Actived[7]	 = YuShou_ZhuQue_PointB07
	m_AnimateArray_Actived[8]	 = YuShou_ZhuQue_PointB08
	m_AnimateArray_Actived[9]	 = YuShou_ZhuQue_PointB09
	m_AnimateArray_Actived[10]	 = YuShou_ZhuQue_PointB10
	m_AnimateArray_Actived[11]	 = YuShou_ZhuQue_PointB11
	m_AnimateArray_Actived[12]	 = YuShou_ZhuQue_PointB12
	m_AnimateArray_Actived[13]	 = YuShou_ZhuQue_PointB13
	m_AnimateArray_Actived[14]	 = YuShou_ZhuQue_PointB14
	m_AnimateArray_Actived[15]	 = YuShou_ZhuQue_PointB15
	m_AnimateArray_Actived[16]	 = YuShou_ZhuQue_PointB16
	m_AnimateArray_Actived[17]	 = YuShou_ZhuQue_PointB17
	m_AnimateArray_Actived[18]	 = YuShou_ZhuQue_PointB18
	m_AnimateArray_Actived[19]	 = YuShou_ZhuQue_PointB19
	m_AnimateArray_Actived[20]	 = YuShou_ZhuQue_PointB20
	m_AnimateArray_Actived[21]	 = YuShou_ZhuQue_PointB21
	m_AnimateArray_Actived[22]	 = YuShou_ZhuQue_PointB22
	m_AnimateArray_Actived[23]	 = YuShou_ZhuQue_PointB23
	m_AnimateArray_Actived[24]	 = YuShou_ZhuQue_PointB24
	m_AnimateArray_Actived[25]	 = YuShou_ZhuQue_PointB25
	m_AnimateArray_Actived[26]	 = YuShou_ZhuQue_PointB26
	m_AnimateArray_Actived[27]	 = YuShou_ZhuQue_PointB27
	m_AnimateArray_Actived[28]	 = YuShou_ZhuQue_PointB28
	m_AnimateArray_Actived[29]	 = YuShou_ZhuQue_PointB29
	--khä kích hoÕt ð£c hi®u
	m_AnimateArray_CanActived[1]	 = YuShou_ZhuQue_PointC01
	m_AnimateArray_CanActived[2]	 = YuShou_ZhuQue_PointC02
	m_AnimateArray_CanActived[3]	 = YuShou_ZhuQue_PointC03
	m_AnimateArray_CanActived[4]	 = YuShou_ZhuQue_PointC04
	m_AnimateArray_CanActived[5]	 = YuShou_ZhuQue_PointC05
	m_AnimateArray_CanActived[6]	 = YuShou_ZhuQue_PointC06
	m_AnimateArray_CanActived[7]	 = YuShou_ZhuQue_PointC07
	m_AnimateArray_CanActived[8]	 = YuShou_ZhuQue_PointC08
	m_AnimateArray_CanActived[9]	 = YuShou_ZhuQue_PointC09
	m_AnimateArray_CanActived[10]	 = YuShou_ZhuQue_PointC10
	m_AnimateArray_CanActived[11]	 = YuShou_ZhuQue_PointC11
	m_AnimateArray_CanActived[12]	 = YuShou_ZhuQue_PointC12
	m_AnimateArray_CanActived[13]	 = YuShou_ZhuQue_PointC13
	m_AnimateArray_CanActived[14]	 = YuShou_ZhuQue_PointC14
	m_AnimateArray_CanActived[15]	 = YuShou_ZhuQue_PointC15
	m_AnimateArray_CanActived[16]	 = YuShou_ZhuQue_PointC16
	m_AnimateArray_CanActived[17]	 = YuShou_ZhuQue_PointC17
	m_AnimateArray_CanActived[18]	 = YuShou_ZhuQue_PointC18
	m_AnimateArray_CanActived[19]	 = YuShou_ZhuQue_PointC19
	m_AnimateArray_CanActived[20]	 = YuShou_ZhuQue_PointC20
	m_AnimateArray_CanActived[21]	 = YuShou_ZhuQue_PointC21
	m_AnimateArray_CanActived[22]	 = YuShou_ZhuQue_PointC22
	m_AnimateArray_CanActived[23]	 = YuShou_ZhuQue_PointC23
	m_AnimateArray_CanActived[24]	 = YuShou_ZhuQue_PointC24
	m_AnimateArray_CanActived[25]	 = YuShou_ZhuQue_PointC25
	m_AnimateArray_CanActived[26]	 = YuShou_ZhuQue_PointC26
	m_AnimateArray_CanActived[27]	 = YuShou_ZhuQue_PointC27
	m_AnimateArray_CanActived[28]	 = YuShou_ZhuQue_PointC28
	m_AnimateArray_CanActived[29]	 = YuShou_ZhuQue_PointC29

	m_TextCtr_TotalEffect[1] = YuShou_ZhuQue_Frame_Client2_Client_Text01_002
	m_TextCtr_TotalEffect[2] = YuShou_ZhuQue_Frame_Client2_Client_Text01_003
	m_TextCtr_TotalEffect[3] = YuShou_ZhuQue_Frame_Client2_Client_Text01_004
	m_TextCtr_TotalEffect[4] = YuShou_ZhuQue_Frame_Client2_Client_Text01_005
	m_TextCtr_TotalEffect[5] = YuShou_ZhuQue_Frame_Client2_Client_Text01_006
	m_TextCtr_TotalEffect[6] = YuShou_ZhuQue_Frame_Client2_Client_Text01_007
	m_TextCtr_TotalEffect[7] = YuShou_ZhuQue_Frame_Client2_Client_Text01_008
	m_TextCtr_TotalEffect[8] = YuShou_ZhuQue_Frame_Client2_Client_Text01_009
	m_TextCtr_TotalEffect[9] = YuShou_ZhuQue_Frame_Client2_Client_Text01_010

	m_TextCtr_TotalEffect[10] = YuShou_ZhuQue_Frame_Client2_Client_Text03_002
	m_TextCtr_TotalEffect[11] = YuShou_ZhuQue_Frame_Client2_Client_Text03_003
	m_TextCtr_TotalEffect[12] = YuShou_ZhuQue_Frame_Client2_Client_Text03_004
	m_TextCtr_TotalEffect[13] = YuShou_ZhuQue_Frame_Client2_Client_Text03_005
	m_TextCtr_TotalEffect[14] = YuShou_ZhuQue_Frame_Client2_Client_Text03_006

	m_AnimateArray_ArrowPointActived[1]	=	YuShou_ZhuQue_PointUP01
	m_AnimateArray_ArrowPointActived[2]	=	YuShou_ZhuQue_PointUP02
	m_AnimateArray_ArrowPointActived[3]	=	YuShou_ZhuQue_PointUP03
	m_AnimateArray_ArrowPointActived[4]	=	YuShou_ZhuQue_PointUP04
	m_AnimateArray_ArrowPointActived[5]	=	YuShou_ZhuQue_PointUP05
	m_AnimateArray_ArrowPointActived[6]	=	YuShou_ZhuQue_PointUP06
	m_AnimateArray_ArrowPointActived[7]	=	YuShou_ZhuQue_PointUP07
	m_AnimateArray_ArrowPointActived[8]	=	YuShou_ZhuQue_PointUP08
	m_AnimateArray_ArrowPointActived[9]	=	YuShou_ZhuQue_PointUP09
	m_AnimateArray_ArrowPointActived[10]	=	YuShou_ZhuQue_PointUP10
	m_AnimateArray_ArrowPointActived[11]	=	YuShou_ZhuQue_PointUP11
	m_AnimateArray_ArrowPointActived[12]	=	YuShou_ZhuQue_PointUP12
	m_AnimateArray_ArrowPointActived[13]	=	YuShou_ZhuQue_PointUP13
	m_AnimateArray_ArrowPointActived[14]	=	YuShou_ZhuQue_PointUP14

end

function YuShou_ZhuQue_OnEvent(event)
		if( event == "UI_COMMAND" and tonumber(arg0) == 201803041) then              
		   --local state = Get_XParam_INT(0);
		   local nQiLing = DataPool:GetPlayerMission_DataRound(314)--390???????  
		   local nLevel =tonumber(Player:GetData("LEVEL"))
		   --YuShou_ZhuQue_Update(state)
		   YuShou_ZhuQue_Init()
		   this:Show()
		   YuShou_ZhuQue_Refresh_Page_Button(nLevel)
		   YuShou_ZhuQue_Frame_Client2_Client_Text08_001:SetText(tostring(nQiLing))
        end
end

function YuShou_ZhuQue_Reset()

	YuShou_ZhuQue_SelfEquip:SetCheck(0)
	YuShou_ZhuQue_SelfData:SetCheck(0)
	YuShou_ZhuQue_Pet:SetCheck(1)
	--YuShou_ZhuQue_Infant:SetCheck(0)
	YuShou_ZhuQue_Wuhun:SetCheck(0)
	YuShou_ZhuQue_Xiulian:SetCheck(0)
	--YuShou_ZhuQue_Miji:SetCheck(0)
	--YuShou_ZhuQue_ZhenYuan:SetCheck(0)
	YuShou_ZhuQue_JingMai:SetCheck(0)
	--YuShou_ZhuQue_ShenDing:SetCheck(0)
	YuShou_ZhuQue_Ride:SetCheck(0)
	YuShou_ZhuQue_OtherInfo:SetCheck(0)

	YuShou_ZhuQue_Client_Button01:SetCheck(0)
	YuShou_ZhuQue_Client_Button02:SetCheck(1)

	YuShou_ZhuQue_Frame_Client2_Client_Image01_Button01:SetCheck(1)
	YuShou_ZhuQue_Frame_Client2_Client_Image01_Button02:SetCheck(0)
	YuShou_ZhuQue_Frame_Client2_Client_Image01_Button03:SetCheck(0)
	YuShou_ZhuQue_Frame_Client2_Client_Image01_Button04:SetCheck(0)

	for i = 1 , 29 do

		m_PointArray_NoActived[i]:Hide()
		m_PointArray_Button[i]:Show()
		m_PointArray_Actived_Possession[i]:Hide()
		--m_PointArray_Actived_Possession[i]:Show()
		m_AnimateArray_Actived[i]:Hide()
		m_AnimateArray_CanActived[i]:Hide()

	end

end

function YuShou_ZhuQue_Adjust_Position()

	local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	if(selfUnionPos ~= nil) then
		YuShou_ZhuQue_Frame:SetProperty("UnifiedPosition", selfUnionPos);
	end

end

function YuShou_ZhuQue_Init()

	YuShou_ZhuQue_Reset()
	YuShou_ZhuQue_Adjust_Position()

	local nQiLing = DataPool:GetPlayerMission_DataRound(314)--390???????
	local PointState = DataPool:GetPlayerMission_DataRound(315)
	YuShou_ZhuQue_Frame_Client2_Client_Text08_001:SetText(tostring(nQiLing))

	YuShou_ZhuQue_UpdatePoint(1 , PointState-1)

	for i = 1 , 14 do

		local effectStr = GetPetMasterTotalEffect( i )
		if effectStr ~= nil then

			m_TextCtr_TotalEffect[i]:SetText(tostring(effectStr).." ")
		end

	end

	YuShou_ZhuQue_UpdatePageButton()

end

function GetPetMasterPointState(PointIndex, index)
	  if (index == "State")then
		local PointState = DataPool:GetPlayerMission_DataRound(315)
		
		if(PointIndex == PointState)then
		  return 1
		end
		if(PointIndex > PointState)then
		  return 0
		end
		if(PointIndex < PointState)then
		  return 2
		end   
	  end
	
	  if(index == "PetFlag")then
	--This will decide the point value
	--0 is fight other is possession
	    local flag = 0
		if PointIndex > 9 and PointIndex < 15 then
			flag = 1
		end
		if PointIndex > 23 and PointIndex < 29 then
			flag = 1
		end
		if PointIndex > 38 and PointIndex < 44 then
			flag = 1
		end
		if PointIndex > 52 and PointIndex < 59 then
			flag = 1
		end
		if PointIndex > 67 and PointIndex < 73 then
			flag = 1
		end
		if PointIndex > 81 and PointIndex < 87 then
			flag = 1
		end
		if PointIndex > 96 and PointIndex < 102 then
			flag = 1
		end
		if PointIndex > 110 and PointIndex < 117 then
			flag = 1
		end
		return flag
		
	  end
		
	  if(index == "Cost")then
	--ZhuQueCost
	--This a awkward bug i do not konw whaa happen:(
	--Sunyan 20180319
	    local cost ={100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900,950,1000,1050,1100,1150,1200,1250,1300,1350,1400,1450,2000,
1600,1700,1800,1900,2000,2100,2200,2300,2400,2500,2600,2700,2800,2900,3000,3100,3200,3300,3400,3500,3600,3700,3800,3900,4000,4100,4200,4300,5500,4500,4650,4800,4950,5100,5250,5400,5550,5700,5850,6000,6150,6300,6450,6600,6750,6900,7050,7200,7350,
7500,7650,7800,7950,8100,8250,8400,8550,10000,9000,9200,9400,9600,9800,10000,10200,10400,10600,10800,11000,11200,11400,111600,11800,12000,12200,12400,12600,12800,13000,13200,13400,13600,13800,14000,14200,14400,20000}
		return cost[PointIndex+1]
	  end

end

function GetPetMasterTotalEffect(index)
	--index ?[1,14]

	local nPoint = DataPool:GetPlayerMission_DataRound(315)--391????proession point
	--BaiHu Special Bug 20180317 Sunyan Repire
	--Check array subscript is very boring and difficult...so....if:)
	local special ={}
    special[1] = {60,40,40,40,40,40,40,40,40,40,40,50,40,40}
    special[2] = {60,40,40,40,40,40,40,40,40,50,50,50,40,40}
	local All_Data = ""
	if nPoint > 114 then
		if nPoint == 115 then
			All_Data = "+"..special[1][index]..".0%"
		else
			All_Data = "+"..special[2][index]..".0%"
		end
	else
	    All_Data = "+"..m_Effect[nPoint+1][index]..".0%"
	end
    return All_Data
		
end

function GetPetMasterPointEffect(PointIndex)
--ðã ngoài Vi thêm giá tr¸ clientbi¬u hi®n
--0 Vi  huyªt  13  Vi thân pháp  phát ra sau hµi +1
--It is a common function for YuShou
local effect_attr = {}
effect_attr[1] = {0,0,14,29,43,58,72,87,101}
effect_attr[2] = {1,1,15,30,44,59,73,88,102}
effect_attr[3] = {2,2,16,31,45,60,74,89,103}
effect_attr[4] = {3,3,17,32,46,61,75,90,104}
effect_attr[5] = {4,4,18,33,47,62,76,91,105}
effect_attr[6] = {5,5,19,34,48,63,77,92,106}
effect_attr[7] = {6,6,20,35,49,64,78,93,107}
effect_attr[8] = {7,7,21,36,50,65,79,94,108}
effect_attr[9] = {8,8,22,37,51,66,80,95,109}
effect_attr[10] = {9,9,23,38,52,67,81,96,110}
effect_attr[11] = {10,10,24,39,53,68,82,97,111}
effect_attr[12] = {11,11,25,40,54,69,83,98,112}
effect_attr[13] = {12,12,26,41,55,70,84,99,113}
effect_attr[14] = {13,13,27,42,56,71,85,100,114}

--PointAttr PointIndex getn()
  for ia = 1,14 do
    for ib = 1,9 do
      if(effect_attr[ia][ib] == PointIndex) then
           PointAttr = effect_attr[ia][1]
      end
    end
  end

  if(PointIndex==28 or PointIndex ==86)then
    PointAttr = 0
  end
  if(PointIndex==57)then
    PointAttr = 11
  end
--cu¯i cùng tham s¯ có này ð£c thù tính, phán ðoán thêm · cø th¬ thuyên chuy¬n ði¬m
  if(PointIndex==115)then
    PointAttr = 9
  end

  return PointAttr
end

function YuShou_ZhuQue_UpdatePoint(update , nActivePointIndex)

	for i = 1, 14 do
		m_AnimateArray_ArrowPointActived[i]:Hide()
	end

	for i = 1, table.getn(m_pmPointIndex) do

		local pointState = GetPetMasterPointState(m_pmPointIndex[i] , "State")
		local petFlag = GetPetMasterPointState(m_pmPointIndex[i] , "PetFlag")
		
		if pointState ~= nil and petFlag ~= nil then

			local strTip = ""
			local strTipTail = ""
			if pointState == 0 or pointState == 1 then			--??? ?? ???

				if m_pmPointIndex[i] == 28 then
					m_PointArray_Button[i]:SetProperty("NormalImage" , m_ButtonUnActiveImage_Big[1])
					m_PointArray_Button[i]:SetProperty("HoverImage" , m_ButtonUnActiveImage_Big[2])
					m_PointArray_Button[i]:SetProperty("PushedImage" , m_ButtonUnActiveImage_Big[3])
				else
					m_PointArray_Button[i]:SetProperty("NormalImage" , m_ButtonUnActiveImage_Small[1])
					m_PointArray_Button[i]:SetProperty("HoverImage" , m_ButtonUnActiveImage_Small[2])
					m_PointArray_Button[i]:SetProperty("PushedImage" , m_ButtonUnActiveImage_Small[3])
				end

				m_AnimateArray_Actived[i]:Hide()
				if pointState == 1 then
					m_AnimateArray_CanActived[i]:Show()
				else
					m_AnimateArray_CanActived[i]:Hide()
				end

				strTip = strTip.."#cff0000nên huy®t v¸ chßa kích hoÕt #r"--
				local nCost = GetPetMasterPointState(m_pmPointIndex[i] , "Cost")
				if nCost ~= nil then
					
					strTipTail = "#r#YKích hoÕt c¥n khª linh giá tr¸: "..tostring(nCost)
				end

			elseif pointState == 2 then 	--???
			

				if petFlag == 0 then
					if m_pmPointIndex[i] == 28 then
						m_PointArray_Button[i]:SetProperty("NormalImage" , m_ButtonFightImage_Big[1])
						m_PointArray_Button[i]:SetProperty("HoverImage" , m_ButtonFightImage_Big[2])
						m_PointArray_Button[i]:SetProperty("PushedImage" , m_ButtonFightImage_Big[3])
					else
						m_PointArray_Button[i]:SetProperty("NormalImage" , m_ButtonFightImage_Small[1])
						m_PointArray_Button[i]:SetProperty("HoverImage" , m_ButtonFightImage_Small[2])
						m_PointArray_Button[i]:SetProperty("PushedImage" , m_ButtonFightImage_Small[3])
					end
				else
					if m_pmPointIndex[i] == 28 then
						m_PointArray_Button[i]:SetProperty("NormalImage" , m_ButtonPossessionImage_Big[1])
						m_PointArray_Button[i]:SetProperty("HoverImage" , m_ButtonPossessionImage_Big[2])
						m_PointArray_Button[i]:SetProperty("PushedImage" , m_ButtonPossessionImage_Big[3])
					else
						m_PointArray_Button[i]:SetProperty("NormalImage" , m_ButtonPossessionImage_Small[1])
						m_PointArray_Button[i]:SetProperty("HoverImage" , m_ButtonPossessionImage_Small[2])
						m_PointArray_Button[i]:SetProperty("PushedImage" , m_ButtonPossessionImage_Small[3])
					end
				end

				if update == 1 and m_pmPointIndex[i] == nActivePointIndex then
					m_AnimateArray_Actived[i]:Show()
					m_AnimateArray_Actived[i]:Play(true)

					--for j = 0 , 2 do
						local nEffectIndex = GetPetMasterPointEffect(m_pmPointIndex[i])
						if m_AnimateArray_ArrowPointActived[nEffectIndex + 1]  ~= nil then
							m_AnimateArray_ArrowPointActived[nEffectIndex + 1]:Show()
							m_AnimateArray_ArrowPointActived[nEffectIndex + 1]:Play(true)
						end

					--end
				else
					m_AnimateArray_Actived[i]:Hide()
				end

				m_AnimateArray_CanActived[i]:Hide()

				strTip = strTip.."#GNên huy®t v¸ ðã kích hoÕt #r"
			end
			
			--v¯n có hàm s¯ Phª Khí  Sunyan 20180312
			--Point Message Show
			local nEffectEnum = GetPetMasterPointEffect(m_pmPointIndex[i])
			local nNormal = ""
			if m_pmPointIndex[i] == 28 then
				nNormal = "+10.0%"
			else
			    nNormal = "+2.0%"
			end
			if m_pmPointIndex[i] ~= 115 then
				if nEffectEnum ~= nil and m_pmEffectString[nEffectEnum + 1] ~= nil then
					strTip = strTip..m_pmEffectString[nEffectEnum + 1]..nNormal
				end
			else
				if nEffectEnum ~= nil and m_pmEffectString[nEffectEnum + 1] ~= nil then
					strTip = strTip..m_pmEffectString[nEffectEnum + 1]..nNormal
				    strTip = strTip.."#r"..m_pmEffectString[nEffectEnum + 2]..nNormal
			    end
			end
			m_PointArray_Button[i]:SetToolTip(strTip..strTipTail)

		end

	end

end

function YuShou_ZhuQue_UpdatePageButton()

	local p1_LastPointState = GetPetMasterPointState(28 , "State")
	if p1_LastPointState ~= nil and p1_LastPointState == 2 then
		YuShou_ZhuQue_Frame_Client2_Client_Image01_Button02:Enable()
		YuShou_ZhuQue_FakeTip02:Hide()
		YuShou_ZhuQue_Frame_Client2_Client_Image0ImageDB:SetProperty("Image", "set:YuShou_DiBanJH image:YuShou_DiBanJH_Picture")
	else
		YuShou_ZhuQue_Frame_Client2_Client_Image01_Button02:Disable()
		YuShou_ZhuQue_FakeTip02:Show()
		YuShou_ZhuQue_Frame_Client2_Client_Image0ImageDB:SetProperty("Image", "set:YuShou_DiBan image:YuShou_DiBan_Picture")
	end

	local p2_LastPointState = GetPetMasterPointState(57 , "State")
	if p2_LastPointState ~= nil and p2_LastPointState == 2 then
		YuShou_ZhuQue_Frame_Client2_Client_Image01_Button03:Enable()
		YuShou_ZhuQue_FakeTip03:Hide()
	else
		YuShou_ZhuQue_Frame_Client2_Client_Image01_Button03:Disable()
		YuShou_ZhuQue_FakeTip03:Show()
	end

	local p3_LastPointState = GetPetMasterPointState(86 , "State")
	if p3_LastPointState ~= nil and p3_LastPointState == 2 then
		YuShou_ZhuQue_Frame_Client2_Client_Image01_Button04:Enable()
		YuShou_ZhuQue_FakeTip04:Hide()
	else
		YuShou_ZhuQue_Frame_Client2_Client_Image01_Button04:Disable()
		YuShou_ZhuQue_FakeTip04:Show()
	end
end

function YuShou_ZhuQue_Update(nActivePointIndex)

	YuShou_ZhuQue_UpdatePoint(1 , nActivePointIndex)

	for i = 1 , 14 do

		local effectStr = GetPetMasterTotalEffect(i)
		
		if effectStr ~= nil then
			m_TextCtr_TotalEffect[i]:SetText(tostring(effectStr).." ")
		end

	end

	YuShou_ZhuQue_UpdatePageButton()

end

function YuShou_ZhuQue_Close()

	this:Hide()

end

function YuShou_ZhuQue_OnHidden()

	YuShou_ZhuQue_Reset()

end

function YuShou_ZhuQue_Point_Clicked(nIndex)

	if m_pmPointIndex[ nIndex ] ~= nil then

		local pointState = GetPetMasterPointState(m_pmPointIndex[ nIndex ] , "State")

		if pointState == 0 then

			PushDebugMessage("#{YSSJ_140818_46}")
			return
		end

		if pointState == 2 then

			PushDebugMessage("#{YSSJ_140818_45}")
			return
		end

		if pointState ~= nil and pointState == 1 then

			Clear_XSCRIPT()
		        Set_XSCRIPT_Function_Name("PetMasterActive");
		        Set_XSCRIPT_ScriptID(900000);
				Set_XSCRIPT_Parameter( 0, m_pmPointIndex[nIndex])         ---????
				Set_XSCRIPT_ParamCount( 1 )
			Send_XSCRIPT()
            --ð±i m¾i m£t biên
		end
	end

end

--trang b¸
function YuShou_ZhuQue_SelfEquip_Down()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	OpenEquip(1);
end

--tß li®u
function YuShou_ZhuQue_SelfData_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("self");
end


--võ h°n
function YuShou_ZhuQue_Wuhun_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
end

--tu luy®n
function YuShou_ZhuQue_Xiulian_Page_Switch()
    Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	XiuLianPage();
	this:Hide()
end

--bí t¸ch
function YuShou_ZhuQue_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

--chân nguyên
function YuShou_ZhuQue_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
    PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

--kinh mÕch
function YuShou_ZhuQue_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

--ngû hành trong bäo kh¯ giám
function YuShou_ZhuQue_OpenBaoJian()

	local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();

end

--Th¥n Ðïnh
function  YuShou_ZhuQue_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

--hi®p ¤n
function  YuShou_ZhuQue_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( tonumber(Player:GetData("LEVEL")) < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();
end

--kÜ th×a
function YuShou_ZhuQue_Ride_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	OpenRidePage();
end

--m£t khác
function YuShou_ZhuQue_Other_Info_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	OtherInfoPage();
end

--trân thú
function YuShou_ZhuQue_Pet_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	TogglePetPage();
end

--hoan linh
function YuShou_ZhuQue_HuanLing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1)
	Lua_OpenPetHuanLingUI()
end

--Huy«n Võ bí quyªt
function YuShou_ZhuQue_XuanWu_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",201803042)
end

--Thanh Long bí quyªt
function YuShou_ZhuQue_QingLong_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",201803043)
end

--BÕch H± bí quyªt
function YuShou_ZhuQue_BaiHu_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",201803044)
end

function YuShou_ZhuQue_Refresh_Page_Button(nLevel)
	--võ h°n
	if ( nLevel < 65 ) then
		YuShou_ZhuQue_Wuhun:Disable()
		YuShou_ZhuQue_Wuhun_tips:Show()
		--Infant_Wuhun:SetToolTip("#{RWYQ_150707_02}")
	else
		YuShou_ZhuQue_Wuhun:Enable()
		YuShou_ZhuQue_Wuhun_tips:Hide()
	end
	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		YuShou_ZhuQue_ShenDing:Disable()
		YuShou_ZhuQue_ShenDing_tips:Show()
	--	YuShou_ZhuQue_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		YuShou_ZhuQue_ShenDing:Enable()
		YuShou_ZhuQue_ShenDing_tips:Hide()
	end
	--tu luy®n
	if ( nLevel < 70 ) then
		YuShou_ZhuQue_Xiulian:Disable()
		YuShou_ZhuQue_Xiulian_tips:Show()
	--	Infant_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		YuShou_ZhuQue_Xiulian:Enable()
		YuShou_ZhuQue_Xiulian_tips:Hide()
	end
	--kinh mÕch
	
	if ( nLevel < 90 ) then
		YuShou_ZhuQue_JingMai:Disable()
		YuShou_ZhuQue_JingMai_tips:Show()
	--	Infant_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		YuShou_ZhuQue_JingMai:Enable()
		YuShou_ZhuQue_JingMai_tips:Hide()
	end
	
	--bí t¸ch
	if ( nLevel < 75 ) then
		YuShou_ZhuQue_Miji:Disable()
		YuShou_ZhuQue_Miji_tips:Show()
	--	Infant_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		YuShou_ZhuQue_Miji:Enable()
		YuShou_ZhuQue_Miji_tips:Hide()
	end
	--chân nguyên
	if ( nLevel < 80 ) then
		YuShou_ZhuQue_ZhenYuan:Disable()
		YuShou_ZhuQue_ZhenYuan_tips:Show()
	--	Infant_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		YuShou_ZhuQue_ZhenYuan:Enable()
		YuShou_ZhuQue_ZhenYuan_tips:Hide()
	end
	
	if ( nLevel < 85 ) then
		YuShou_ZhuQue_BaoJian:Disable()
		YuShou_ZhuQue_BaoJian_tips:Show()
	else
		YuShou_ZhuQue_BaoJian:Enable()
		YuShou_ZhuQue_BaoJian_tips:Hide()
	end
	
	--hi®p ¤n
	if ( nLevel < 85 ) then
		YuShou_ZhuQue_JueWei:Disable()
		YuShou_ZhuQue_JueWei_tips:Show()
	--	Infant_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		YuShou_ZhuQue_JueWei:Enable()
		YuShou_ZhuQue_JueWei_tips:Hide()
	end
	
	--võ ý
	if(nLevel >= 85) then
		YuShou_ZhuQue_WuYi:Enable()
		YuShou_ZhuQue_WuYi_tips:Hide()
	else
		YuShou_ZhuQue_WuYi:Disable()
		YuShou_ZhuQue_WuYi_tips:Show()
	end
	
	--chín tinh th¥n khí DIYkÛ nång
	if (nLevel >= 85) then
		YuShou_ZhuQue_ShenQi:Enable()
		YuShou_ZhuQue_ShenQi_tips:Hide()
	else
		YuShou_ZhuQue_ShenQi:Disable()
		YuShou_ZhuQue_ShenQi_tips:Show()
	end
	
end

function YuShou_ZhuQue_OpenWuYi()
	local nLevel = tonumber(Player:GetData("LEVEL"))
	if(nLevel < 85) then
		PushDebugMessage("Chßa m· ra võ ý h® th¯ng")
		return
	end
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

-- chín tinh th¥n khí DIYkÛ nång
function YuShou_ZhuQue_OpenShenQi()
	local nLevel = tonumber(Player:GetData("LEVEL"))
	if(nLevel < 85) then
		PushDebugMessage("#{JXSQ_170804_85}")
		return
	end
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide()
end

function YuShou_ZhuQue_Ride_Page_Switch()
	local nLevel = Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{NJBZ_220816_13}")
		return
	end
	Variable:SetVariable("SelfUnionPos", YuShou_ZhuQue_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022110701)
	this:Hide()
end
function YuShou_ZhuQue_OtherInfo_Page_Switch()
	OtherInfoPage();
end
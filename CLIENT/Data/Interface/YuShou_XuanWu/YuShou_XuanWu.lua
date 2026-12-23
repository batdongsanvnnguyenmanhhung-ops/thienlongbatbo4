--ngñ thú chi nói  Tiêu Dao TØ
--bän k¸ch bän g¯c gi¾i hÕn H÷c trao ð±i sØ døng, c¤m dùng cho buôn bán sØ døng
local m_PointArray_Button = {}

local m_PointArray_NoActived = {}
local m_PointArray_Actived_Possession = {}
local m_AnimateArray_Actived = {}
local m_AnimateArray_CanActived = {}

local m_AnimateArray_ArrowPointActived = {}

local m_pmPointIndex = {29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,
51,52,53,54,55,56,57}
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

function YuShou_XuanWu_PreLoad()

	this:RegisterEvent("UI_COMMAND")

end

function YuShou_XuanWu_OnLoad()
	--chßa kích hoÕt
	m_PointArray_NoActived[1]	 = YuShou_XuanWu_PointA01
	m_PointArray_NoActived[2]	 = YuShou_XuanWu_PointA02
	m_PointArray_NoActived[3]	 = YuShou_XuanWu_PointA03
	m_PointArray_NoActived[4]	 = YuShou_XuanWu_PointA04
	m_PointArray_NoActived[5]	 = YuShou_XuanWu_PointA05
	m_PointArray_NoActived[6]	 = YuShou_XuanWu_PointA06
	m_PointArray_NoActived[7]	 = YuShou_XuanWu_PointA07
	m_PointArray_NoActived[8]	 = YuShou_XuanWu_PointA08
	m_PointArray_NoActived[9]	 = YuShou_XuanWu_PointA09
	m_PointArray_NoActived[10]	 = YuShou_XuanWu_PointA10
	m_PointArray_NoActived[11]	 = YuShou_XuanWu_PointA11
	m_PointArray_NoActived[12]	 = YuShou_XuanWu_PointA12
	m_PointArray_NoActived[13]	 = YuShou_XuanWu_PointA13
	m_PointArray_NoActived[14]	 = YuShou_XuanWu_PointA14
	m_PointArray_NoActived[15]	 = YuShou_XuanWu_PointA15
	m_PointArray_NoActived[16]	 = YuShou_XuanWu_PointA16
	m_PointArray_NoActived[17]	 = YuShou_XuanWu_PointA17
	m_PointArray_NoActived[18]	 = YuShou_XuanWu_PointA18
	m_PointArray_NoActived[19]	 = YuShou_XuanWu_PointA19
	m_PointArray_NoActived[20]	 = YuShou_XuanWu_PointA20
	m_PointArray_NoActived[21]	 = YuShou_XuanWu_PointA21
	m_PointArray_NoActived[22]	 = YuShou_XuanWu_PointA22
	m_PointArray_NoActived[23]	 = YuShou_XuanWu_PointA23
	m_PointArray_NoActived[24]	 = YuShou_XuanWu_PointA24
	m_PointArray_NoActived[25]	 = YuShou_XuanWu_PointA25
	m_PointArray_NoActived[26]	 = YuShou_XuanWu_PointA26
	m_PointArray_NoActived[27]	 = YuShou_XuanWu_PointA27
	m_PointArray_NoActived[28]	 = YuShou_XuanWu_PointA28
	m_PointArray_NoActived[29]	 = YuShou_XuanWu_PointA29
	--ðã kích hoÕt xu¤t chiªn
	m_PointArray_Button[1] = YuShou_XuanWu_Point01
	m_PointArray_Button[2] =	YuShou_XuanWu_Point02
	m_PointArray_Button[3] =	YuShou_XuanWu_Point03
	m_PointArray_Button[4] =	YuShou_XuanWu_Point04
	m_PointArray_Button[5] =	YuShou_XuanWu_Point05
	m_PointArray_Button[6] =	YuShou_XuanWu_Point06
	m_PointArray_Button[7] =	YuShou_XuanWu_Point07
	m_PointArray_Button[8] =	YuShou_XuanWu_Point08
	m_PointArray_Button[9] =	YuShou_XuanWu_Point09
	m_PointArray_Button[10] =	YuShou_XuanWu_Point10
	m_PointArray_Button[11] =	YuShou_XuanWu_Point11
	m_PointArray_Button[12] =	YuShou_XuanWu_Point12
	m_PointArray_Button[13] =	YuShou_XuanWu_Point13
	m_PointArray_Button[14] =	YuShou_XuanWu_Point14
	m_PointArray_Button[15] =	YuShou_XuanWu_Point15
	m_PointArray_Button[16] =	YuShou_XuanWu_Point16
	m_PointArray_Button[17] =	YuShou_XuanWu_Point17
	m_PointArray_Button[18] =	YuShou_XuanWu_Point18
	m_PointArray_Button[19] =	YuShou_XuanWu_Point19
	m_PointArray_Button[20] =	YuShou_XuanWu_Point20
	m_PointArray_Button[21] =	YuShou_XuanWu_Point21
	m_PointArray_Button[22] =	YuShou_XuanWu_Point22
	m_PointArray_Button[23] =	YuShou_XuanWu_Point23
	m_PointArray_Button[24] =	YuShou_XuanWu_Point24
	m_PointArray_Button[25] =	YuShou_XuanWu_Point25
	m_PointArray_Button[26] =	YuShou_XuanWu_Point26
	m_PointArray_Button[27] =	YuShou_XuanWu_Point27
	m_PointArray_Button[28] =	YuShou_XuanWu_Point28
	m_PointArray_Button[29] =	YuShou_XuanWu_Point29
	--ðã kích hoÕt chiªm ðßþc
	m_PointArray_Actived_Possession[1]	 = YuShou_XuanWu_Point01_T
	m_PointArray_Actived_Possession[2]	 = YuShou_XuanWu_Point02_T
	m_PointArray_Actived_Possession[3]	 = YuShou_XuanWu_Point03_T
	m_PointArray_Actived_Possession[4]	 = YuShou_XuanWu_Point04_T
	m_PointArray_Actived_Possession[5]	 = YuShou_XuanWu_Point05_T
	m_PointArray_Actived_Possession[6]	 = YuShou_XuanWu_Point06_T
	m_PointArray_Actived_Possession[7]	 = YuShou_XuanWu_Point07_T
	m_PointArray_Actived_Possession[8]	 = YuShou_XuanWu_Point08_T
	m_PointArray_Actived_Possession[9]	 = YuShou_XuanWu_Point09_T
	m_PointArray_Actived_Possession[10]	 = YuShou_XuanWu_Point10_T
	m_PointArray_Actived_Possession[11]	 = YuShou_XuanWu_Point11_T
	m_PointArray_Actived_Possession[12]	 = YuShou_XuanWu_Point12_T
	m_PointArray_Actived_Possession[13]	 = YuShou_XuanWu_Point13_T
	m_PointArray_Actived_Possession[14]	 = YuShou_XuanWu_Point14_T
	m_PointArray_Actived_Possession[15]	 = YuShou_XuanWu_Point15_T
	m_PointArray_Actived_Possession[16]	 = YuShou_XuanWu_Point16_T
	m_PointArray_Actived_Possession[17]	 = YuShou_XuanWu_Point17_T
	m_PointArray_Actived_Possession[18]	 = YuShou_XuanWu_Point18_T
	m_PointArray_Actived_Possession[19]	 = YuShou_XuanWu_Point19_T
	m_PointArray_Actived_Possession[20]	 = YuShou_XuanWu_Point20_T
	m_PointArray_Actived_Possession[21]	 = YuShou_XuanWu_Point21_T
	m_PointArray_Actived_Possession[22]	 = YuShou_XuanWu_Point22_T
	m_PointArray_Actived_Possession[23]	 = YuShou_XuanWu_Point23_T
	m_PointArray_Actived_Possession[24]	 = YuShou_XuanWu_Point24_T
	m_PointArray_Actived_Possession[25]	 = YuShou_XuanWu_Point25_T
	m_PointArray_Actived_Possession[26]	 = YuShou_XuanWu_Point26_T
	m_PointArray_Actived_Possession[27]	 = YuShou_XuanWu_Point27_T
	m_PointArray_Actived_Possession[28]	 = YuShou_XuanWu_Point28_T
	m_PointArray_Actived_Possession[29]	 = YuShou_XuanWu_Point29_T
	--kích hoÕt khi ð£c hi®u
	m_AnimateArray_Actived[1]	 = YuShou_XuanWu_PointB01
	m_AnimateArray_Actived[2]	 = YuShou_XuanWu_PointB02
	m_AnimateArray_Actived[3]	 = YuShou_XuanWu_PointB03
	m_AnimateArray_Actived[4]	 = YuShou_XuanWu_PointB04
	m_AnimateArray_Actived[5]	 = YuShou_XuanWu_PointB05
	m_AnimateArray_Actived[6]	 = YuShou_XuanWu_PointB06
	m_AnimateArray_Actived[7]	 = YuShou_XuanWu_PointB07
	m_AnimateArray_Actived[8]	 = YuShou_XuanWu_PointB08
	m_AnimateArray_Actived[9]	 = YuShou_XuanWu_PointB09
	m_AnimateArray_Actived[10]	 = YuShou_XuanWu_PointB10
	m_AnimateArray_Actived[11]	 = YuShou_XuanWu_PointB11
	m_AnimateArray_Actived[12]	 = YuShou_XuanWu_PointB12
	m_AnimateArray_Actived[13]	 = YuShou_XuanWu_PointB13
	m_AnimateArray_Actived[14]	 = YuShou_XuanWu_PointB14
	m_AnimateArray_Actived[15]	 = YuShou_XuanWu_PointB15
	m_AnimateArray_Actived[16]	 = YuShou_XuanWu_PointB16
	m_AnimateArray_Actived[17]	 = YuShou_XuanWu_PointB17
	m_AnimateArray_Actived[18]	 = YuShou_XuanWu_PointB18
	m_AnimateArray_Actived[19]	 = YuShou_XuanWu_PointB19
	m_AnimateArray_Actived[20]	 = YuShou_XuanWu_PointB20
	m_AnimateArray_Actived[21]	 = YuShou_XuanWu_PointB21
	m_AnimateArray_Actived[22]	 = YuShou_XuanWu_PointB22
	m_AnimateArray_Actived[23]	 = YuShou_XuanWu_PointB23
	m_AnimateArray_Actived[24]	 = YuShou_XuanWu_PointB24
	m_AnimateArray_Actived[25]	 = YuShou_XuanWu_PointB25
	m_AnimateArray_Actived[26]	 = YuShou_XuanWu_PointB26
	m_AnimateArray_Actived[27]	 = YuShou_XuanWu_PointB27
	m_AnimateArray_Actived[28]	 = YuShou_XuanWu_PointB28
	m_AnimateArray_Actived[29]	 = YuShou_XuanWu_PointB29
	--khä kích hoÕt ð£c hi®u
	m_AnimateArray_CanActived[1]	 = YuShou_XuanWu_PointC01
	m_AnimateArray_CanActived[2]	 = YuShou_XuanWu_PointC02
	m_AnimateArray_CanActived[3]	 = YuShou_XuanWu_PointC03
	m_AnimateArray_CanActived[4]	 = YuShou_XuanWu_PointC04
	m_AnimateArray_CanActived[5]	 = YuShou_XuanWu_PointC05
	m_AnimateArray_CanActived[6]	 = YuShou_XuanWu_PointC06
	m_AnimateArray_CanActived[7]	 = YuShou_XuanWu_PointC07
	m_AnimateArray_CanActived[8]	 = YuShou_XuanWu_PointC08
	m_AnimateArray_CanActived[9]	 = YuShou_XuanWu_PointC09
	m_AnimateArray_CanActived[10]	 = YuShou_XuanWu_PointC10
	m_AnimateArray_CanActived[11]	 = YuShou_XuanWu_PointC11
	m_AnimateArray_CanActived[12]	 = YuShou_XuanWu_PointC12
	m_AnimateArray_CanActived[13]	 = YuShou_XuanWu_PointC13
	m_AnimateArray_CanActived[14]	 = YuShou_XuanWu_PointC14
	m_AnimateArray_CanActived[15]	 = YuShou_XuanWu_PointC15
	m_AnimateArray_CanActived[16]	 = YuShou_XuanWu_PointC16
	m_AnimateArray_CanActived[17]	 = YuShou_XuanWu_PointC17
	m_AnimateArray_CanActived[18]	 = YuShou_XuanWu_PointC18
	m_AnimateArray_CanActived[19]	 = YuShou_XuanWu_PointC19
	m_AnimateArray_CanActived[20]	 = YuShou_XuanWu_PointC20
	m_AnimateArray_CanActived[21]	 = YuShou_XuanWu_PointC21
	m_AnimateArray_CanActived[22]	 = YuShou_XuanWu_PointC22
	m_AnimateArray_CanActived[23]	 = YuShou_XuanWu_PointC23
	m_AnimateArray_CanActived[24]	 = YuShou_XuanWu_PointC24
	m_AnimateArray_CanActived[25]	 = YuShou_XuanWu_PointC25
	m_AnimateArray_CanActived[26]	 = YuShou_XuanWu_PointC26
	m_AnimateArray_CanActived[27]	 = YuShou_XuanWu_PointC27
	m_AnimateArray_CanActived[28]	 = YuShou_XuanWu_PointC28
	m_AnimateArray_CanActived[29]	 = YuShou_XuanWu_PointC29

	m_TextCtr_TotalEffect[1] = YuShou_XuanWu_Frame_Client2_Client_Text01_002
	m_TextCtr_TotalEffect[2] = YuShou_XuanWu_Frame_Client2_Client_Text01_003
	m_TextCtr_TotalEffect[3] = YuShou_XuanWu_Frame_Client2_Client_Text01_004
	m_TextCtr_TotalEffect[4] = YuShou_XuanWu_Frame_Client2_Client_Text01_005
	m_TextCtr_TotalEffect[5] = YuShou_XuanWu_Frame_Client2_Client_Text01_006
	m_TextCtr_TotalEffect[6] = YuShou_XuanWu_Frame_Client2_Client_Text01_007
	m_TextCtr_TotalEffect[7] = YuShou_XuanWu_Frame_Client2_Client_Text01_008
	m_TextCtr_TotalEffect[8] = YuShou_XuanWu_Frame_Client2_Client_Text01_009
	m_TextCtr_TotalEffect[9] = YuShou_XuanWu_Frame_Client2_Client_Text01_010

	m_TextCtr_TotalEffect[10] = YuShou_XuanWu_Frame_Client2_Client_Text03_002
	m_TextCtr_TotalEffect[11] = YuShou_XuanWu_Frame_Client2_Client_Text03_003
	m_TextCtr_TotalEffect[12] = YuShou_XuanWu_Frame_Client2_Client_Text03_004
	m_TextCtr_TotalEffect[13] = YuShou_XuanWu_Frame_Client2_Client_Text03_005
	m_TextCtr_TotalEffect[14] = YuShou_XuanWu_Frame_Client2_Client_Text03_006

	m_AnimateArray_ArrowPointActived[1]	=	YuShou_XuanWu_PointUP01
	m_AnimateArray_ArrowPointActived[2]	=	YuShou_XuanWu_PointUP02
	m_AnimateArray_ArrowPointActived[3]	=	YuShou_XuanWu_PointUP03
	m_AnimateArray_ArrowPointActived[4]	=	YuShou_XuanWu_PointUP04
	m_AnimateArray_ArrowPointActived[5]	=	YuShou_XuanWu_PointUP05
	m_AnimateArray_ArrowPointActived[6]	=	YuShou_XuanWu_PointUP06
	m_AnimateArray_ArrowPointActived[7]	=	YuShou_XuanWu_PointUP07
	m_AnimateArray_ArrowPointActived[8]	=	YuShou_XuanWu_PointUP08
	m_AnimateArray_ArrowPointActived[9]	=	YuShou_XuanWu_PointUP09
	m_AnimateArray_ArrowPointActived[10]	=	YuShou_XuanWu_PointUP10
	m_AnimateArray_ArrowPointActived[11]	=	YuShou_XuanWu_PointUP11
	m_AnimateArray_ArrowPointActived[12]	=	YuShou_XuanWu_PointUP12
	m_AnimateArray_ArrowPointActived[13]	=	YuShou_XuanWu_PointUP13
	m_AnimateArray_ArrowPointActived[14]	=	YuShou_XuanWu_PointUP14
end

function YuShou_XuanWu_OnEvent(event)

	if( event == "UI_COMMAND" and tonumber(arg0) == 201803042) then              
	   local nQiLing = DataPool:GetPlayerMission_DataRound(314)--390???????  
	   local nLevel =tonumber(Player:GetData("LEVEL"))
	   --YuShou_XuanWu_Update(state)
	   YuShou_XuanWu_Init()
	   this:Show()
	   YuShou_XuanWu_Refresh_Page_Button(nLevel)
	   YuShou_XuanWu_Frame_Client2_Client_Text08_001:SetText(tostring(nQiLing))		
    end

end

function YuShou_XuanWu_Reset()

	YuShou_XuanWu_SelfEquip:SetCheck(0)
	YuShou_XuanWu_SelfData:SetCheck(0)
	YuShou_XuanWu_Pet:SetCheck(1)
	--YuShou_XuanWu_Infant:SetCheck(0)
	YuShou_XuanWu_Wuhun:SetCheck(0)
	YuShou_XuanWu_Xiulian:SetCheck(0)
	--YuShou_XuanWu_Miji:SetCheck(0)
	--YuShou_XuanWu_ZhenYuan:SetCheck(0)
	YuShou_XuanWu_JingMai:SetCheck(0)
	--YuShou_XuanWu_ShenDing:SetCheck(0)
	YuShou_XuanWu_Ride:SetCheck(0)
	YuShou_XuanWu_OtherInfo:SetCheck(0)

	YuShou_XuanWu_Client_Button01:SetCheck(0)
	YuShou_XuanWu_Client_Button02:SetCheck(1)

	YuShou_XuanWu_Frame_Client2_Client_Image01_Button01:SetCheck(0)
	YuShou_XuanWu_Frame_Client2_Client_Image01_Button02:SetCheck(1)
	YuShou_XuanWu_Frame_Client2_Client_Image01_Button03:SetCheck(0)
	YuShou_XuanWu_Frame_Client2_Client_Image01_Button04:SetCheck(0)

	for i = 1 , 29 do

		m_PointArray_NoActived[i]:Hide()
		m_PointArray_Button[i]:Show()
		m_PointArray_Actived_Possession[i]:Hide()
		m_AnimateArray_Actived[i]:Hide()
		m_AnimateArray_CanActived[i]:Hide()

	end

end

function YuShou_XuanWu_Adjust_Position()

	local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	if(selfUnionPos ~= nil) then
		YuShou_XuanWu_Frame:SetProperty("UnifiedPosition", selfUnionPos);
	end

end

function YuShou_XuanWu_Init()

	YuShou_XuanWu_Reset()
	YuShou_XuanWu_Adjust_Position()
	local nQiLing = DataPool:GetPlayerMission_DataRound(314)
	local PointState = DataPool:GetPlayerMission_DataRound(315)

	YuShou_XuanWu_Frame_Client2_Client_Text08_001:SetText(tostring(nQiLing))

	YuShou_XuanWu_UpdatePoint(1 , PointState-1)

	for i = 1 , 14 do

		local effectStr = GetPetMasterTotalEffect( i )
		if effectStr ~= nil then

			m_TextCtr_TotalEffect[i]:SetText(tostring(effectStr).." ")
		end

	end

	YuShou_XuanWu_UpdatePageButton()

end

function YuShou_XuanWu_UpdatePoint(update , nActivePointIndex)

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

				if m_pmPointIndex[i] == 57 then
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

				strTip = strTip.."#{YSSJ_140818_80}#r"
				local nCost = GetPetMasterPointState(m_pmPointIndex[i] , "Cost")
				if nCost ~= nil then
					strTipTail = "#r#{YSSJ_140818_97}"..tostring(nCost)
				end

			elseif pointState == 2 then 	--???

				if petFlag == 0 then
					if m_pmPointIndex[i] == 57 then
						m_PointArray_Button[i]:SetProperty("NormalImage" , m_ButtonFightImage_Big[1])
						m_PointArray_Button[i]:SetProperty("HoverImage" , m_ButtonFightImage_Big[2])
						m_PointArray_Button[i]:SetProperty("PushedImage" , m_ButtonFightImage_Big[3])
					else
						m_PointArray_Button[i]:SetProperty("NormalImage" , m_ButtonFightImage_Small[1])
						m_PointArray_Button[i]:SetProperty("HoverImage" , m_ButtonFightImage_Small[2])
						m_PointArray_Button[i]:SetProperty("PushedImage" , m_ButtonFightImage_Small[3])
					end
				else
					if m_pmPointIndex[i] == 57 then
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

				strTip = strTip.."#{YSSJ_140818_98}#r"
			end

		    --v¯n có hàm s¯ Phª Khí  Sunyan 20180312
			--Point Message Show
			local nEffectEnum = GetPetMasterPointEffect(m_pmPointIndex[i])
			local nNormal = ""
			if m_pmPointIndex[i] == 56 then
				nNormal = "+10.0%"
			else
			    nNormal = "+4.0%"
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

function YuShou_XuanWu_UpdatePageButton()

	local p2_LastPointState = GetPetMasterPointState(57 , "State")
	if p2_LastPointState ~= nil and p2_LastPointState == 2 then
		YuShou_XuanWu_Frame_Client2_Client_Image01_Button03:Enable()
		YuShou_XuanWu_FakeTip03:Hide()
		YuShou_XuanWu_Frame_Client2_Client_Image0ImageDB:SetProperty("Image", "set:YuShou_DiBanJH image:YuShou_DiBanJH_Picture")
	else
		YuShou_XuanWu_Frame_Client2_Client_Image01_Button03:Disable()
		YuShou_XuanWu_FakeTip03:Show()
		YuShou_XuanWu_Frame_Client2_Client_Image0ImageDB:SetProperty("Image", "set:YuShou_DiBan image:YuShou_DiBan_Picture")
	end

	local p3_LastPointState = GetPetMasterPointState(86 , "State")
	if p3_LastPointState ~= nil and p3_LastPointState == 2 then
		YuShou_XuanWu_Frame_Client2_Client_Image01_Button04:Enable()
		YuShou_XuanWu_FakeTip04:Hide()
	else
		YuShou_XuanWu_Frame_Client2_Client_Image01_Button04:Disable()
		YuShou_XuanWu_FakeTip04:Show()
	end

end

function YuShou_XuanWu_Update(nActivePointIndex)

	YuShou_XuanWu_UpdatePoint(1 , nActivePointIndex)

	for i = 1 , 14 do

		local effectStr = GetPetMasterTotalEffect(i)
		
		if effectStr ~= nil then
			m_TextCtr_TotalEffect[i]:SetText(tostring(effectStr).." ")
		end

	end

	YuShou_XuanWu_UpdatePageButton()

end

function YuShou_XuanWu_Close()

	this:Hide()

end

function YuShou_XuanWu_OnHidden()

	YuShou_XuanWu_Reset()

end

function YuShou_XuanWu_Point_Clicked(nIndex)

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
			--YuShou_XuanWu_Update(m_pmPointIndex[nIndex])
			--local nQiLing = DataPool: GetPlayerMission_DataRound(119)--390v¸  d¤u hi®u Vi khª linh giá tr¸    
			--YuShou_XuanWu_Frame_Client2_Client_Text08_001:SetText(tostring(nQiLing))

		end
	end

end

--trang b¸
function YuShou_XuanWu_SelfEquip_Down()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	OpenEquip(1);
end

--tß li®u
function YuShou_XuanWu_SelfData_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("self");
end


--võ h°n
function YuShou_XuanWu_Wuhun_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
end

--tu luy®n
function YuShou_XuanWu_Xiulian_Page_Switch()
     nLevel = Player:GetData("LEVEL")
	if(nLevel >= 70) then
		Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
		XiuLianPage();
	else
	    Pet_Xiulian : SetCheck(0);
	    PushDebugMessage("#{XL_090707_62}")
	end
	
end

--bí t¸ch
function YuShou_XuanWu_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

--chân nguyên
function YuShou_XuanWu_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

--ngû hành trong bäo kh¯ giám
function YuShou_XuanWu_OpenBaoJian()

	local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();

end

--kinh mÕch
function YuShou_XuanWu_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

--Th¥n Ðïnh
function  YuShou_XuanWu_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

--hi®p ¤n
function  YuShou_XuanWu_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( tonumber(Player:GetData("LEVEL")) < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();
end

--kÜ th×a
function YuShou_XuanWu_Ride_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	OpenRidePage();
end

--m£t khác
function YuShou_XuanWu_Other_Info_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	OtherInfoPage();
end


--trân thú
function YuShou_XuanWu_Pet_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	TogglePetPage();
end

--hoan linh
function YuShou_XuanWu_HuanLing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1)
	Lua_OpenPetHuanLingUI()
end

--BÕch H± bí quyªt
function YuShou_XuanWu_BaiHu_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",201803044)
end

--Chu Tß¾c bí quyªt
function YuShou_XuanWu_ZhuQue_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",201803041)
end

--Thanh Long bí quyªt
function YuShou_XuanWu_QingLong_Page_Switch()
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",201803043)
end

function YuShou_XuanWu_Refresh_Page_Button(nLevel)
	--võ h°n
	if ( nLevel < 65 ) then
		YuShou_XuanWu_Wuhun:Disable()
		YuShou_XuanWu_Wuhun_tips:Show()
		--Infant_Wuhun:SetToolTip("#{RWYQ_150707_02}")
	else
		YuShou_XuanWu_Wuhun:Enable()
		YuShou_XuanWu_Wuhun_tips:Hide()
	end
	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		YuShou_XuanWu_ShenDing:Disable()
		YuShou_XuanWu_ShenDing_tips:Show()
	--	YuShou_XuanWu_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		YuShou_XuanWu_ShenDing:Enable()
		YuShou_XuanWu_ShenDing_tips:Hide()
	end
	--tu luy®n
	if ( nLevel < 70 ) then
		YuShou_XuanWu_Xiulian:Disable()
		YuShou_XuanWu_Xiulian_tips:Show()
	--	Infant_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		YuShou_XuanWu_Xiulian:Enable()
		YuShou_XuanWu_Xiulian_tips:Hide()
	end
	--kinh mÕch
	
	if ( nLevel < 90 ) then
		YuShou_XuanWu_JingMai:Disable()
		YuShou_XuanWu_JingMai_tips:Show()
	--	Infant_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		YuShou_XuanWu_JingMai:Enable()
		YuShou_XuanWu_JingMai_tips:Hide()
	end
	
	--bí t¸ch
	if ( nLevel < 75 ) then
		YuShou_XuanWu_Miji:Disable()
		YuShou_XuanWu_Miji_tips:Show()
	--	Infant_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		YuShou_XuanWu_Miji:Enable()
		YuShou_XuanWu_Miji_tips:Hide()
	end
	--chân nguyên
	if ( nLevel < 80 ) then
		YuShou_XuanWu_ZhenYuan:Disable()
		YuShou_XuanWu_ZhenYuan_tips:Show()
	--	Infant_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		YuShou_XuanWu_ZhenYuan:Enable()
		YuShou_XuanWu_ZhenYuan_tips:Hide()
	end
	--hi®p ¤n
	if ( nLevel < 85 ) then
		YuShou_XuanWu_JueWei:Disable()
		YuShou_XuanWu_JueWei_tips:Show()
	--	Infant_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		YuShou_XuanWu_JueWei:Enable()
		YuShou_XuanWu_JueWei_tips:Hide()
	end
	
	if ( nLevel < 85 ) then
		YuShou_XuanWu_BaoJian:Disable()
		YuShou_XuanWu_BaoJian_tips:Show()
	else
		YuShou_XuanWu_BaoJian:Enable()
		YuShou_XuanWu_BaoJian_tips:Hide()
	end
	
	--võ ý
	if(nLevel >= 85) then
		YuShou_XuanWu_WuYi:Enable()
		YuShou_XuanWu_WuYi_tips:Hide()
	else
		YuShou_XuanWu_WuYi:Disable()
		YuShou_XuanWu_WuYi_tips:Show()
	end
	--chín tinh th¥n khí DIYkÛ nång
	if (nLevel >= 85) then
		YuShou_XuanWu_ShenQi:Enable()
		YuShou_XuanWu_ShenQi_tips:Hide()
	else
		YuShou_XuanWu_ShenQi:Disable()
		YuShou_XuanWu_ShenQi_tips:Show()
	end
end

function YuShou_XuanWu_OpenWuYi()
	local nLevel = tonumber(Player:GetData("LEVEL"))
	if(nLevel < 85) then
		PushDebugMessage("Chßa m· ra võ ý h® th¯ng")
		return
	end
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end
function YuShou_XuanWu_OpenShenQi()
    local nLevel = tonumber(Player:GetData("LEVEL"))
	if(nLevel < 85) then
		return
	end
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

function YuShou_ZhuQue_Armor_Page_Switch()
	local nLevel = Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{NJBZ_220816_13}")
		return
	end
	Variable:SetVariable("SelfUnionPos", YuShou_XuanWu_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end
function YuShou_XuanWu_OtherInfo_Page_Switch()
	OtherInfoPage();
end
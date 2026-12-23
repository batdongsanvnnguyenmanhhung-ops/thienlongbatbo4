--***************************************************
--võ ý m£t biên
--***************************************************
local g_Martial_WuYi_Frame_UnifiedXPosition
local g_Martial_WuYi_Frame_UnifiedYPosition
--này cùng v¾i s¯ hi®u lý MAX_MARTIAL_ATTR_NUM bäo trì nh¤t trí
local g_Martial_WuYi_Max_Martial_Attr_Num = 15
--này cùng v¾i s¯ hi®u lý MAX_MARTIAL_MONSTER_NUM bäo trì nh¤t trí
local g_Martial_WuYi_Max_Monster_Num = 3000
--này cùng v¾i s¯ hi®u lý MAX_MARTIAL_MONSTER_NUM bäo trì nh¤t trí
local g_Martial_WuYi_Max_MultiMonster_Num = 3000
local g_Martial_WuYi_ShuXingArray  = {}
-- local g_Martial_WuYi_ShuXingJingTong = {}
--võ ý tiªp l¶i k¸ch bän g¯c
local g_Martial_WuYi_ScriptId = 900002
--thiên phú tiªp l¶i k¸ch bän g¯c
local g_Martial_WuYi_TalentScriptId = 900002
--trß¾c m£t phân trang id
local g_Martial_WuYi_CurFenYe = 0
--võ ý ti¬n ði¬m ðÕo cø ID
local g_Martial_WuYi_ReclyItemID = 38001112
local g_Martial_WuYi_ReclyItemID1 = 38001113
local g_Martial_WuYi_ReclyNeedMoney = 50000

local g_Martial_WuYi_JingTongMaxIndex = 3
local g_Martial_WuYi_JingTongText = {}
local g_Martial_WuYi_JingTongLevelText = {}
local nWuYiMonsterNum = 0 --???????

local g_Martial_WuYi_YuanbaoPay=1

--t×ng thuµc tính ði¬m gia tång thuµc tính giá tr¸, l¤y ph¯i trí bi¬u Vi chu¦n (ph¯i trí bi¬u l¤y 0 b¡t ð¥u, n½i này chúng ta theo 1 b¡t ð¥u)
local g_Martial_WuYi_ShuXingLevelPoint = 
{
	[1] = 150,           --???	
	[2] = 10,           --???	
	[3] = 10,           --???	
	[4] = 10,           --???	
	[5] = 10,           --???	
	[6] = 110,          --??	
	[7] = 35,           --??	
	[8] = 13,           --????
	[9] = 13,           --????
	[10] = 5,           --????
	[11] = 100,         --????
	[12] = 100,         --????
}
--thuµc tính indexð¯i Ñng tên  l¤y ph¯i trí bi¬u Vi chu¦n
local g_Martial_WuYi_ShuXing2Name = 
{
	[1] =          "Huyªt Thßþng HÕn",
	[2] =          "Bång Công ðánh",
	[3] =          "Hoä Công ðánh",
	[4] =          "Huy«n Công ðánh",
	[5] =          "Ðµc Công ðánh",
	[6] =          "Chính xác",
	[7] =          "Thi¬m T¸",
	[8] =          "Châm cÑu thß½ng t±n",
	[9] =          "Châm cÑu giäm mi­n",
	[10] =         "T¤t cä thuµc tính",
	[11] =         "NgoÕi công công kích",
	[12] =         "Nµi công công kích",
}
local g_Martial_Rigth_ShuxingText = {}
-- local g_Martial_Rigth_ShuxingText1 = {}
-- local g_Martial_Rigth_ShuxingText2 = {}
--võ ý kinh nghi®m c¤p b§c bi¬u
local g_Martial_WuYi_LevelExp = {}
local g_Martial_WuYi_LevelAttrPoint = {}
local g_Martial_WuYi_LevelTalentPoint = {}
local g_Martial_WuYi_LevelLimit = {}
local g_Martial_WuYi_ShuXingToolTips = {}

--võ ý thiên phú
local g_Martial_MaxTalentLayer = 5
--thiên phú IDcñc ðÕi, ð÷c bi¬u
local g_Martial_MaxTalentID = 0
--thiên phú tên cùng miêu tä, ð÷c bi¬u
local g_Martial_TalentId2Name = {}
local g_Martial_TalentId2Desc = {}
local g_Martial_IsCool = 0

local g_Martial_TalenLayerNeedLevel = 
{
	-- [1] = 0,
	-- [2] = 0,
	-- [3] = 15,
	-- [4] = 25,
	-- [5] = 35,
}
local g_Martial_TalentLayerButtons = {}
local g_Martial_TalentSelectButtons = {}
--trß¾c m£t lña ch÷n thiên phú t¥ng
local g_Martial_TalentCurSelectLayer = 0
--trß¾c m£t thiên phú t¥ng lña ch÷n thiên phú
local g_Martial_TalentCurLayerSelectTalent = 0
--m²i t¥ng thiên phú s¯ lßþng
local g_Martial_LayerTalentNum = 3

local g_Martial_AllTalentInfoButtons = {}
local g_Martial_AllTalentInfoNameText = {}

local g_Martial_TalentButtons = {}

local g_Martial_AllTalentInfoOldLayer = 0
local g_Martial_AllTalentInfoOldTalent = 0
local g_Martial_LastDayMonster = 0

local g_Martial_TalentLayer2Name = 
{
	[1] =          "#{WYXT_20170906_264}",
	[2] =          "#{WYXT_20170906_265}",
	[3] =          "#{WYXT_20170906_266}",
	[4] =          "#{WYXT_20170906_267}",
	[5] =          "#{WYXT_20170906_268}",
}

local CurTime = 0
local g_Martial_Pos = 0
local g_AllMartialExp = -1
local g_MartialMaxLevel = 150

local g_MartialFlashTips = {}
local g_Martial_CurFlash = 0

local g_Talent_Driving_SkillBegin = 3213
local g_Talent_Driving_SkillEnd = 3215

local g_Martial_Talent_Image = {}
local g_Martial_Talent_LayerIdButton = {}
local g_Martial_Talent_MaxLevel = 10

local g_Martial_Talent_Id2IamgesetName = 
{
	[1] = 	       "set:MartialWuYi03 image:poshi",
	[2] =          "set:MartialWuYi03 image:qianjun",
	[3] =          "set:MartialWuYi03 image:jingtang",
	[4] =          "set:MartialWuYi03 image:bubai",
	[5] =          "set:MartialWuYi03 image:bugui",
	[6] =          "set:MartialWuYi03 image:buqu",
	[7] =          "set:MartialWuYi03 image:xuesha",
	[8] =          "set:MartialWuYi03 image:duoming",
	[9] =          "set:MartialWuYi03 image:qinlue",
	[10] =          "set:MartialWuYi03 image:shouxin",
	[11] =          "set:MartialWuYi03 image:guiran",
	[12] =          "set:MartialWuYi03 image:tongming",
	[13] =          "set:MartialWuYi03 image:chenfeng",
	[14] =          "set:MartialWuYi03 image:shuangsheng",
	[15] =          "set:MartialWuYi03 image:beishui",
}
local g_Martial_TalentTitles = 
{
	[1] = 		   "#{WYXT_20170907_318}",
	[2] =          "#{WYXT_20170907_319}",
	[3] =          "#{WYXT_20170907_320}",
	[4] =          "#{WYXT_20170907_321}",
	[5] =          "#{WYXT_20170907_322}",
}

local g_Martial_Talent_TalentReclyLimitScene = {
[0] = 0,
[1] = 0,
[2]	= 0,
[186] = 0,
[480] = 0,
}

local g_Martial_Talent_LearnFlag = {}
local g_Martial_Talent_AllInfoButtons = {}
local g_Martial_Talent_AllInfoSelectButton = 0

local g_Martial_AutoRecycleAttrFlag = false
local g_Martial_AutoRecycleAttrIndex = -1
local g_Martial_IgoneRecycleClick = false
local g_Martial_RecycleClickLimit = 1000
local g_Martial_LastRecycleClick = 0

local WuYiAttr = {}

local TianFuData = {
{1, "Võ Ý - Phá Thª",183,20000,42765,42766,42767,42768,42769,42770,42771,42772,42773,42774,"Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G2%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G1%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G4%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G2%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G6%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G3%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G8%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G4%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G10%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G5%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G12%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G6%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G14%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G7%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G16%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G8%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G18%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G9%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G20%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G10%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n."},
{2, "Võ Ý - Thiên Quân",183,10000,10,20,30,40,50,60,70,80,90,100,"Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G1%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G2%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G3%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G4%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G5%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G6%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G7%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G8%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G9%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G10%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n."},
{3, "Võ Ý - Kim Thang",183,-1,20,40,60,80,100,120,140,160,180,200,"Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G2%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G4%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G6%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G8%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G10%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G12%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G14%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G16%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G18%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G20%#W."},
{4, "Võ Ý - B¤t BÕi",184,300000,50,100,150,200,250,300,350,400,450,500,"Ðã b¸ mµt kích trí m®nh khi, có #G5%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G10%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G15%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G20%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G25%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G30%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G35%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G40%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G45%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G50%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{5, "Võ Ý - B¤t Quy",184,300000,42683,42684,42685,42686,42687,42688,42689,42690,42691,42692,"Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G1%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G2%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G3%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G4%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G5%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G6%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G7%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G8%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G9%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G10%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{6, "Võ Ý - B¤t Khu¤t",184,300000,42693,42694,42695,42696,42697,42698,42699,42700,42701,42702,"Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G1%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G2%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G3%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G4%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G5%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G6%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G7%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G8%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G9%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G10%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{7, "Võ Ý - Huyªt Sát",207,300000,42672,42673,42674,42675,42676,42677,42678,42679,42680,42681,"Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G1%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G2%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G3%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G4%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G5%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G6%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G7%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G8%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G9%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G10%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{8, "Võ Ý - ÐoÕt M®nh",207,300000,42703,42704,42705,42706,42707,42708,42709,42710,42711,42712,"Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G1#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G2#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G3#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G4#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G6#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G7#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G8#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G9#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{9, "Võ Ý - Xâm Lßþc",207,300000,42714,42715,42716,42717,42718,42719,42720,42721,42722,42723,"Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G5%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G10%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G15%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G20%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G25%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G30%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G35%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G40%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G45%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G50%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{10,"Võ Ý - Thü Tâm",208,300000,20,40,60,80,100,120,140,160,180,200,"Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G2%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G4%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G6%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G8%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G10%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G12%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G14%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G16%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G18%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G20%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{11,"Võ Ý - Khuy Nhiên",208,300000,42725,42726,42727,42728,42729,42730,42731,42732,42733,42734,"Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G1%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G2%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G3%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G4%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G5%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G6%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G7%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G8%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G9%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G10%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{12,"Võ Ý - Thông Minh",208,300000,2000,4000,6000,8000,10000,12000,14000,16000,18000,20000,"Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G2#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G4#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G6#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G8#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G12#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G14#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G16#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G18#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G20#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{13,"Võ Ý-Tr¥m Phong",209,-1,3588,3588,3588,3588,3588,3588,3588,3588,3588,3588,"TrÕng thái  khiªn tñ thân nh§n ðßþc tr¥m phong trÕng thái, công kích tÕo thành ti«n ba lßþt thß½ng t±n gia tång #G10%#W, Nhßng không th¬ xu¤t hi®n bÕo ðánh, tÕo thành ba lßþt thß½ng t±n ho£c liên tøc #G10#Wgiây biªn m¤t. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc tr¥m phong trÕng thái, công kích tÕo thành ti«n ba lßþt thß½ng t±n gia tång #G15%#W, Nhßng không th¬ xu¤t hi®n bÕo ðánh, tÕo thành ba lßþt thß½ng t±n ho£c liên tøc #G10#Wgiây biªn m¤t. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc tr¥m phong trÕng thái, công kích tÕo thành ti«n ba lßþt thß½ng t±n gia tång #G20%#W, Nhßng không th¬ xu¤t hi®n bÕo ðánh, tÕo thành ba lßþt thß½ng t±n ho£c liên tøc #G10#Wgiây biªn m¤t. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc tr¥m phong trÕng thái, công kích tÕo thành ti«n ba lßþt thß½ng t±n gia tång #G25%#W, Nhßng không th¬ xu¤t hi®n bÕo ðánh, tÕo thành ba lßþt thß½ng t±n ho£c liên tøc #G10#Wgiây biªn m¤t. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc tr¥m phong trÕng thái, công kích tÕo thành ti«n ba lßþt thß½ng t±n gia tång #G30%#W, Nhßng không th¬ xu¤t hi®n bÕo ðánh, tÕo thành ba lßþt thß½ng t±n ho£c liên tøc #G10#Wgiây biªn m¤t. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc tr¥m phong trÕng thái, công kích tÕo thành ti«n ba lßþt thß½ng t±n gia tång #G35%#W, Nhßng không th¬ xu¤t hi®n bÕo ðánh, tÕo thành ba lßþt thß½ng t±n ho£c liên tøc #G10#Wgiây biªn m¤t. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc tr¥m phong trÕng thái, công kích tÕo thành ti«n ba lßþt thß½ng t±n gia tång #G40%#W, Nhßng không th¬ xu¤t hi®n bÕo ðánh, tÕo thành ba lßþt thß½ng t±n ho£c liên tøc #G10#Wgiây biªn m¤t. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc tr¥m phong trÕng thái, công kích tÕo thành ti«n ba lßþt thß½ng t±n gia tång #G45%#W, Nhßng không th¬ xu¤t hi®n bÕo ðánh, tÕo thành ba lßþt thß½ng t±n ho£c liên tøc #G10#Wgiây biªn m¤t. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc tr¥m phong trÕng thái, công kích tÕo thành ti«n ba lßþt thß½ng t±n gia tång #G50%#W, Nhßng không th¬ xu¤t hi®n bÕo ðánh, tÕo thành ba lßþt thß½ng t±n ho£c liên tøc #G10#Wgiây biªn m¤t. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc tr¥m phong trÕng thái, công kích tÕo thành ti«n ba lßþt thß½ng t±n gia tång #G60%#W, Nhßng không th¬ xu¤t hi®n bÕo ðánh, tÕo thành ba lßþt thß½ng t±n ho£c liên tøc #G10#Wgiây biªn m¤t. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng"},
{14,"Võ Ý-Song Sinh",209,-1,3589,3589,3589,3589,3589,3589,3589,3589,3589,3589,"TrÕng thái  tñ thân l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém møc tiêu #G60%#Wkhi, có ðúng không này phóng thích, song phß½ng s¨ nh§n ðßþc song sinh trÕng thái, s· ch¸u Tr¸ Li®u hi®u quä cùng r½i ch§m lÕi #G3%#W, Liên tøc #G10#Wgiây. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  tñ thân l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém møc tiêu #G60%#Wkhi, có ðúng không này phóng thích, song phß½ng s¨ nh§n ðßþc song sinh trÕng thái, s· ch¸u Tr¸ Li®u hi®u quä cùng r½i ch§m lÕi #G6%#W, Liên tøc #G10#Wgiây. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  tñ thân l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém møc tiêu #G60%#Wkhi, có ðúng không này phóng thích, song phß½ng s¨ nh§n ðßþc song sinh trÕng thái, s· ch¸u Tr¸ Li®u hi®u quä cùng r½i ch§m lÕi #G9%#W, Liên tøc #G10#Wgiây. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  tñ thân l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém møc tiêu #G60%#Wkhi, có ðúng không này phóng thích, song phß½ng s¨ nh§n ðßþc song sinh trÕng thái, s· ch¸u Tr¸ Li®u hi®u quä cùng r½i ch§m lÕi #G12%#W, Liên tøc #G10#Wgiây. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  tñ thân l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém møc tiêu #G60%#Wkhi, có ðúng không này phóng thích, song phß½ng s¨ nh§n ðßþc song sinh trÕng thái, s· ch¸u Tr¸ Li®u hi®u quä cùng r½i ch§m lÕi #G15%#W, Liên tøc #G10#Wgiây. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  tñ thân l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém møc tiêu #G60%#Wkhi, có ðúng không này phóng thích, song phß½ng s¨ nh§n ðßþc song sinh trÕng thái, s· ch¸u Tr¸ Li®u hi®u quä cùng r½i ch§m lÕi #G18%#W, Liên tøc #G10#Wgiây. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  tñ thân l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém møc tiêu #G60%#Wkhi, có ðúng không này phóng thích, song phß½ng s¨ nh§n ðßþc song sinh trÕng thái, s· ch¸u Tr¸ Li®u hi®u quä cùng r½i ch§m lÕi #G21%#W, Liên tøc #G10#Wgiây. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  tñ thân l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém møc tiêu #G60%#Wkhi, có ðúng không này phóng thích, song phß½ng s¨ nh§n ðßþc song sinh trÕng thái, s· ch¸u Tr¸ Li®u hi®u quä cùng r½i ch§m lÕi #G24%#W, Liên tøc #G10#Wgiây. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  tñ thân l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém møc tiêu #G60%#Wkhi, có ðúng không này phóng thích, song phß½ng s¨ nh§n ðßþc song sinh trÕng thái, s· ch¸u Tr¸ Li®u hi®u quä cùng r½i ch§m lÕi #G27%#W, Liên tøc #G10#Wgiây. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  tñ thân l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém møc tiêu #G60%#Wkhi, có ðúng không này phóng thích, song phß½ng s¨ nh§n ðßþc song sinh trÕng thái, s· ch¸u Tr¸ Li®u hi®u quä cùng r½i ch§m lÕi #G30%#W, Liên tøc #G10#Wgiây. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng"},
{15,"Võ Ý-B¯i Thüy",209,-1,3590,3590,3590,3590,3590,3590,3590,3590,3590,3590,"TrÕng thái  khiªn tñ thân nh§n ðßþc b¯i thüy trÕng thái, ðã b¸ thß½ng t±n r½i ch§m lÕi #G5%#W, Liên tøc #G5#Wgiây. B¯i thüy trÕng thái biªn m¤t khi, tñ thân s¨ duy nh¤t th×a nh§n trÕng thái t°n tøc trong lúc s· giäm mi­n thß½ng t±n, thä thØ thß½ng t±n không th¬ b¸ mi­n d¸ch. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc b¯i thüy trÕng thái, ðã b¸ thß½ng t±n r½i ch§m lÕi #G10%#W, Liên tøc #G5#Wgiây. B¯i thüy trÕng thái biªn m¤t khi, tñ thân s¨ duy nh¤t th×a nh§n trÕng thái t°n tøc trong lúc s· giäm mi­n thß½ng t±n, thä thØ thß½ng t±n không th¬ b¸ mi­n d¸ch. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc b¯i thüy trÕng thái, ðã b¸ thß½ng t±n r½i ch§m lÕi #G15%#W, Liên tøc #G5#Wgiây. B¯i thüy trÕng thái biªn m¤t khi, tñ thân s¨ duy nh¤t th×a nh§n trÕng thái t°n tøc trong lúc s· giäm mi­n thß½ng t±n, thä thØ thß½ng t±n không th¬ b¸ mi­n d¸ch. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc b¯i thüy trÕng thái, ðã b¸ thß½ng t±n r½i ch§m lÕi #G20%#W, Liên tøc #G5#Wgiây. B¯i thüy trÕng thái biªn m¤t khi, tñ thân s¨ duy nh¤t th×a nh§n trÕng thái t°n tøc trong lúc s· giäm mi­n thß½ng t±n, thä thØ thß½ng t±n không th¬ b¸ mi­n d¸ch. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc b¯i thüy trÕng thái, ðã b¸ thß½ng t±n r½i ch§m lÕi #G25%#W, Liên tøc #G5#Wgiây. B¯i thüy trÕng thái biªn m¤t khi, tñ thân s¨ duy nh¤t th×a nh§n trÕng thái t°n tøc trong lúc s· giäm mi­n thß½ng t±n, thä thØ thß½ng t±n không th¬ b¸ mi­n d¸ch. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc b¯i thüy trÕng thái, ðã b¸ thß½ng t±n r½i ch§m lÕi #G30%#W, Liên tøc #G5#Wgiây. B¯i thüy trÕng thái biªn m¤t khi, tñ thân s¨ duy nh¤t th×a nh§n trÕng thái t°n tøc trong lúc s· giäm mi­n thß½ng t±n, thä thØ thß½ng t±n không th¬ b¸ mi­n d¸ch. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc b¯i thüy trÕng thái, ðã b¸ thß½ng t±n r½i ch§m lÕi #G35%#W, Liên tøc #G5#Wgiây. B¯i thüy trÕng thái biªn m¤t khi, tñ thân s¨ duy nh¤t th×a nh§n trÕng thái t°n tøc trong lúc s· giäm mi­n thß½ng t±n, thä thØ thß½ng t±n không th¬ b¸ mi­n d¸ch. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc b¯i thüy trÕng thái, ðã b¸ thß½ng t±n r½i ch§m lÕi #G40%#W, Liên tøc #G5#Wgiây. B¯i thüy trÕng thái biªn m¤t khi, tñ thân s¨ duy nh¤t th×a nh§n trÕng thái t°n tøc trong lúc s· giäm mi­n thß½ng t±n, thä thØ thß½ng t±n không th¬ b¸ mi­n d¸ch. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc b¯i thüy trÕng thái, ðã b¸ thß½ng t±n r½i ch§m lÕi #G45%#W, Liên tøc #G5#Wgiây. B¯i thüy trÕng thái biªn m¤t khi, tñ thân s¨ duy nh¤t th×a nh§n trÕng thái t°n tøc trong lúc s· giäm mi­n thß½ng t±n, thä thØ thß½ng t±n không th¬ b¸ mi­n d¸ch. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng,","TrÕng thái  khiªn tñ thân nh§n ðßþc b¯i thüy trÕng thái, ðã b¸ thß½ng t±n r½i ch§m lÕi #G50%#W, Liên tøc #G5#Wgiây. B¯i thüy trÕng thái biªn m¤t khi, tñ thân s¨ duy nh¤t th×a nh§n trÕng thái t°n tøc trong lúc s· giäm mi­n thß½ng t±n, thä thØ thß½ng t±n không th¬ b¸ mi­n d¸ch. #r#GThØ bí truy«n th¶i gian phøc h°i: 300 giây. #r#GKéo vào thanh phím t¡t sØ døng"},
}

local WuYiExplev = {{0,0,0,0,0,85},{1,20000,2,0,0,85},{2,100000,2,0,0,85},{3,450000,2,0,0,85},{4,810000,2,0,0,85},{5,1180000,2,1,1,85},{6,1560000,2,0,1,85},{7,1950000,2,0,1,85},{8,2350000,2,0,1,85},{9,2760000,2,0,1,85},{10,3180000,2,1,2,85},
{11,3610000,2,0,2,85},{12,4050000,2,0,2,85},{13,4500000,2,0,2,85},{14,4960000,2,0,2,85},{15,5430000,2,1,3,85},{16,5910000,2,0,3,85},{17,6400000,2,0,3,85},{18,6900000,2,0,3,85},{19,7410000,2,0,3,85},{20,7930000,4,1,4,85},
{21,8460000,4,0,4,85},{22,9010000,4,0,4,85},{23,9580000,4,0,4,85},{24,10170000,4,0,4,85},{25,10780000,4,1,5,85},{26,11410000,4,0,5,85},{27,12060000,4,0,5,85},{28,12730000,4,0,5,85},{29,13420000,4,0,5,85},{30,14130000,4,1,5,85},
{31,14860000,4,0,5,85},{32,15610000,4,0,5,85},{33,16380000,4,0,5,85},{34,17170000,4,0,5,85},{35,17980000,4,1,5,85},{36,18810000,4,0,5,85},{37,19660000,4,0,5,85},{38,20530000,4,0,5,85},{39,21420000,4,0,5,85},{40,22330000,4,1,5,90},
{41,23260000,4,0,5,90},{42,24210000,4,0,5,90},{43,25180000,4,0,5,90},{44,26170000,4,0,5,90},{45,27180000,4,1,5,90},{46,28210000,4,0,5,90},{47,29260000,4,0,5,90},{48,30330000,4,0,5,90},{49,31420000,4,0,5,90},{50,32530000,4,1,5,90},
{51,33660000,4,0,5,90},{52,34810000,4,0,5,90},{53,35980000,4,1,5,90},{54,37170000,4,0,5,90},{55,38380000,4,0,5,90},{56,39610000,4,1,5,90},{57,40860000,4,0,5,90},{58,42130000,4,0,5,90},{59,43420000,4,1,5,90},{60,44730000,4,0,5,90},
{61,46060000,4,0,5,90},{62,47420000,4,1,5,90},{63,48810000,4,0,5,90},{64,50230000,4,0,5,90},{65,51680000,4,1,5,90},{66,53160000,4,0,5,90},{67,54670000,4,0,5,90},{68,56210000,4,1,5,90},{69,57780000,4,0,5,90},{70,59380000,6,0,5,90},
{71,61010000,6,1,5,90},{72,62670000,6,0,5,90},{73,64360000,6,0,5,90},{74,66080000,6,1,5,90},{75,67830000,6,0,5,90},{76,69610000,6,0,5,90},{77,71420000,6,1,5,90},{78,73260000,6,0,5,90},{79,75130000,6,0,5,90},{80,77030000,6,1,5,100},
{81,78960000,6,0,5,100},{82,80920000,6,0,5,100},{83,82910000,6,1,5,100},{84,84930000,6,0,5,100},{85,86980000,6,0,5,100},{86,89060000,6,1,5,100},{87,91170000,6,0,5,100},{88,93310000,6,0,5,100},{89,95480000,6,1,5,100},{90,97680000,6,0,5,100},
{91,99910000,6,0,5,100},{92,102170000,6,1,5,100},{93,104460000,6,0,5,100},{94,106780000,6,0,5,100},{95,109130000,6,1,5,100},{96,111510000,6,0,5,100},{97,113920000,6,0,5,100},{98,116360000,6,1,5,100},{99,118830000,6,0,5,100},{100,121330000,6,0,5,100},
{101,123860000,6,1,5,100},{102,126420000,6,0,5,100},{103,129010000,6,0,5,100},{104,131630000,6,1,5,100},{105,134280000,6,0,5,100},{106,136960000,6,0,5,100},{107,139670000,6,1,5,100},{108,142410000,6,0,5,100},{109,145180000,6,0,5,100},{110,147980000,6,1,5,100},
{111,150810000,6,0,5,100},{112,153670000,6,1,5,100},{113,156560000,6,0,5,100},{114,159480000,6,1,5,100},{115,162430000,6,0,5,100},{116,165410000,6,1,5,100},{117,168420000,6,0,5,100},{118,171460000,6,1,5,100},{119,174530000,6,0,5,100},{120,177630000,8,1,5,110},
{121,180760000,8,0,5,110},{122,183920000,8,1,5,110},{123,187110000,8,0,5,110},{124,190330000,8,1,5,110},{125,193580000,8,0,5,110},{126,196860000,8,1,5,110},{127,200170000,8,0,5,110},{128,203510000,8,1,5,110},{129,206880000,8,0,5,110},{130,210280000,8,1,5,110},
{131,213710000,8,0,5,110},{132,217170000,8,1,5,110},{133,220660000,8,0,5,110},{134,224180000,8,1,5,110},{135,227730000,8,0,5,110},{136,231310000,8,1,5,110},{137,234920000,8,0,5,110},{138,238560000,8,1,5,110},{139,242230000,8,0,5,110},{140,245930000,8,1,5,110},
{141,249660000,8,0,5,110},{142,253420000,8,1,5,110},{143,257210000,8,0,5,110},{144,261030000,8,1,5,110},{145,264880000,8,0,5,110},{146,268760000,8,1,5,110},{147,272670000,8,0,5,110},{148,276610000,8,1,5,110},{149,280580000,8,0,5,110},{150,284580000,8,1,5,110},}

local WuYiShuXing = {
{0,"Huyªt Thßþng HÕn",15000,4,786,40,10,10,5,50000,38002089,38002090,1,1,50000,38002089,38002090,2,2,50000,38002089,38002090,5,3,50000,38002089,38002090,10,4,50000,38002089,38002090,18,5,50000,38002089,38002090,28,6,50000,38002089,38002090,40,7,50000,38002089,38002090,55,8,50000,38002089,38002090,75,9,50000,38002089,38002090,100,10},
{1,"Bång Công ðánh",150,8,786,80,20,20,10,50000,38002089,38002090,1,1,50000,38002089,38002090,2,2,50000,38002089,38002090,5,3,50000,38002089,38002090,10,4,50000,38002089,38002090,18,5,50000,38002089,38002090,28,6,50000,38002089,38002090,40,7,50000,38002089,38002090,55,8,50000,38002089,38002090,75,9,50000,38002089,38002090,100,10},
{2,"Hoä Công ðánh",150,8,786,80,20,20,10,50000,38002089,38002090,1,1,50000,38002089,38002090,2,2,50000,38002089,38002090,5,3,50000,38002089,38002090,10,4,50000,38002089,38002090,18,5,50000,38002089,38002090,28,6,50000,38002089,38002090,40,7,50000,38002089,38002090,55,8,50000,38002089,38002090,75,9,50000,38002089,38002090,100,10},
{3,"Huy«n Công ðánh",150,8,786,80,20,20,10,50000,38002089,38002090,1,1,50000,38002089,38002090,2,2,50000,38002089,38002090,5,3,50000,38002089,38002090,10,4,50000,38002089,38002090,18,5,50000,38002089,38002090,28,6,50000,38002089,38002090,40,7,50000,38002089,38002090,55,8,50000,38002089,38002090,75,9,50000,38002089,38002090,100,10},
{4,"Ðµc Công ðánh",150,8,786,80,20,20,10,50000,38002089,38002090,1,1,50000,38002089,38002090,2,2,50000,38002089,38002090,5,3,50000,38002089,38002090,10,4,50000,38002089,38002090,18,5,50000,38002089,38002090,28,6,50000,38002089,38002090,40,7,50000,38002089,38002090,55,8,50000,38002089,38002090,75,9,50000,38002089,38002090,100,10},
{5,"Chính xác",1000,18,786,160,80,80,80,50000,38002089,38002090,1,1,50000,38002089,38002090,2,2,50000,38002089,38002090,5,3,50000,38002089,38002090,10,4,50000,38002089,38002090,18,5,50000,38002089,38002090,28,6,50000,38002089,38002090,40,7,50000,38002089,38002090,55,8,50000,38002089,38002090,75,9,50000,38002089,38002090,100,10},
{6,"Thi¬m T¸",800,18,786,160,80,80,80,50000,38002089,38002090,1,1,50000,38002089,38002090,2,2,50000,38002089,38002090,5,3,50000,38002089,38002090,10,4,50000,38002089,38002090,18,5,50000,38002089,38002090,28,6,50000,38002089,38002090,40,7,50000,38002089,38002090,55,8,50000,38002089,38002090,75,9,50000,38002089,38002090,100,10},
{7,"Châm cÑu thß½ng t±n",30,10,786,160,80,80,80,50000,38002089,38002090,1,1,50000,38002089,38002090,2,2,50000,38002089,38002090,5,3,50000,38002089,38002090,10,4,50000,38002089,38002090,18,5,50000,38002089,38002090,28,6,50000,38002089,38002090,40,7,50000,38002089,38002090,55,8,50000,38002089,38002090,75,9,50000,38002089,38002090,100,10},
{8,"Châm cÑu giäm mi­n",30,18,786,160,80,80,80,50000,38002089,38002090,1,1,50000,38002089,38002090,2,2,50000,38002089,38002090,5,3,50000,38002089,38002090,10,4,50000,38002089,38002090,18,5,50000,38002089,38002090,28,6,50000,38002089,38002090,40,7,50000,38002089,38002090,55,8,50000,38002089,38002090,75,9,50000,38002089,38002090,100,10},}


--===============================================
-- OnLoad()
--===============================================
function Martial_WuYi_PreLoad()

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	
	this:RegisterEvent("MARTIAL_SHOWWUYI")
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_UPDATE_EXP",false)
	this:RegisterEvent("MARTIAIL_TALENT_UPDATE",false)
	this:RegisterEvent("MARTAIL_LEVEL_UP")
	this:RegisterEvent("MARTAIL_ATTR_LEVELUP")
	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK")
	this:RegisterEvent("FINISH_MISSION")
	this:RegisterEvent("PLAYER_ENTERING_WORLD")
	this:RegisterEvent("UPDATE_MISSION_TRACK",false)
	this:RegisterEvent("UNIT_LEVEL",false)
	this:RegisterEvent("UI_COMMAND")

end

function Martial_WuYi_OnLoad()
	--t×ng indexbi¬u hi®n cái gì thuµc tính li«n l¤y n½i này m¾i b¡t ð¥u hoá ðªn quyªt ð¸nh
	g_Martial_WuYi_ShuXingArray[1] = Martial_WuYi_List1_shuxing_xue_Text
	g_Martial_WuYi_ShuXingArray[2] = Martial_WuYi_List1_shuxing_binggong_Text
	g_Martial_WuYi_ShuXingArray[3] = Martial_WuYi_List1_shuxing_huogong_Text
	g_Martial_WuYi_ShuXingArray[4] = Martial_WuYi_List1_shuxing_xuangong_Text
	g_Martial_WuYi_ShuXingArray[5] = Martial_WuYi_List1_shuxing_dugong_Text
	g_Martial_WuYi_ShuXingArray[6] = Martial_WuYi_List1_shuxing_mingzhong_Text
	g_Martial_WuYi_ShuXingArray[7] = Martial_WuYi_List1_shuxing_shanbi_Text
	g_Martial_WuYi_ShuXingArray[8] = Martial_WuYi_List1_shuxing_chuancishanghai_Text
	g_Martial_WuYi_ShuXingArray[9] = Martial_WuYi_List1_shuxing_chuancijianmian_Text

	
	g_Martial_Rigth_ShuxingText[1] = Martial_WuYi_List2_shuju_1_1
	g_Martial_Rigth_ShuxingText[2] = Martial_WuYi_List2_shuju_2_1
	g_Martial_Rigth_ShuxingText[3] = Martial_WuYi_List2_shuju_3_1
	g_Martial_Rigth_ShuxingText[4] = Martial_WuYi_List2_shuju_4_1
	g_Martial_Rigth_ShuxingText[5] = Martial_WuYi_List2_shuju_5_1
	g_Martial_Rigth_ShuxingText[6] = Martial_WuYi_List2_shuju_6_1
	g_Martial_Rigth_ShuxingText[7] = Martial_WuYi_List2_shuju_7_1
	g_Martial_Rigth_ShuxingText[8] = Martial_WuYi_List2_shuju_8_1
	g_Martial_Rigth_ShuxingText[9] = Martial_WuYi_List2_shuju_9_1
	
	g_Martial_TalentLayerButtons[1] = 
	{
		btn   			= Martial_WuYi2_Frame_Part_List1_Button1,
		text  			= Martial_WuYi2_Frame_Part_List1_Button1_Text2,
		--level 			= Martial_WuYi2_Frame_Part_List1_Button1_Text3,
		talentPonint 	= Martial_WuYi2_Frame_Part_List1_Button1_Text4,
		lock = Martial_WuYi2_Frame_Part_List1_Lock6,
		lockhui = Martial_WuYi2_Frame_Part_List1_LockHui6,
	}
	g_Martial_TalentLayerButtons[2] = 
	{
		btn   			= Martial_WuYi2_Frame_Part_List1_Button2,
		text  			= Martial_WuYi2_Frame_Part_List1_Button2_Text2,
		--level 			= Martial_WuYi2_Frame_Part_List1_Button2_Text3,
		talentPonint 	= Martial_WuYi2_Frame_Part_List1_Button2_Text4,
		lock = Martial_WuYi2_Frame_Part_List1_Lock7,
		lockhui = Martial_WuYi2_Frame_Part_List1_LockHui7,
	}
	g_Martial_TalentLayerButtons[3] = 
	{
		btn   			= Martial_WuYi2_Frame_Part_List1_Button3,
		text  			= Martial_WuYi2_Frame_Part_List1_Button3_Text2,
		--level 			= Martial_WuYi2_Frame_Part_List1_Button3_Text3,
		talentPonint 	= Martial_WuYi2_Frame_Part_List1_Button3_Text4,
		lock = Martial_WuYi2_Frame_Part_List1_Lock8,
		lockhui = Martial_WuYi2_Frame_Part_List1_LockHui8,
	}
	g_Martial_TalentLayerButtons[4] = 
	{
		btn   			= Martial_WuYi2_Frame_Part_List1_Button4,
		text  			= Martial_WuYi2_Frame_Part_List1_Button4_Text2,
		--level 			= Martial_WuYi2_Frame_Part_List1_Button4_Text3,
		talentPonint 	= Martial_WuYi2_Frame_Part_List1_Button4_Text4,
		lock = Martial_WuYi2_Frame_Part_List1_Lock9,
		lockhui = Martial_WuYi2_Frame_Part_List1_LockHui9,
	}
	g_Martial_TalentLayerButtons[5] = 
	{
		btn   			= Martial_WuYi2_Frame_Part_List1_Button5,
		text  			= Martial_WuYi2_Frame_Part_List1_Button5_Text2,
		--level 			= Martial_WuYi2_Frame_Part_List1_Button5_Text3,
		talentPonint 	= Martial_WuYi2_Frame_Part_List1_Button5_Text4,
		lock = Martial_WuYi2_Frame_Part_List1_Lock10,
		lockhui = Martial_WuYi2_Frame_Part_List1_LockHui10,
	}
	g_Martial_TalentSelectButtons[1] =
	{
		btn 			= Martial_WuYi2_Frame_Part_List1_Selected_Button1,
		text 			= Martial_WuYi2_Frame_Part_List1_Selected_Button1_Text2,
		--level 			= Martial_WuYi2_Frame_Part_List1_Selected_Button1_Text3,
		talentPonint 	= Martial_WuYi2_Frame_Part_List1_Selected_Button1_Text4,
		lock = Martial_WuYi2_Frame_Part_List1_Lock1,
		lockhui = Martial_WuYi2_Frame_Part_List1_LockHui1,
	}
	g_Martial_TalentSelectButtons[2] =
	{
		btn 			= Martial_WuYi2_Frame_Part_List1_Selected_Button2,
		text 			= Martial_WuYi2_Frame_Part_List1_Selected_Button2_Text2,
		--level 			= Martial_WuYi2_Frame_Part_List1_Selected_Button2_Text3,
		talentPonint 	= Martial_WuYi2_Frame_Part_List1_Selected_Button2_Text4,
		lock = Martial_WuYi2_Frame_Part_List1_Lock2,
		lockhui = Martial_WuYi2_Frame_Part_List1_LockHui2,
	}
	g_Martial_TalentSelectButtons[3] =
	{
		btn 			= Martial_WuYi2_Frame_Part_List1_Selected_Button3,
		text 			= Martial_WuYi2_Frame_Part_List1_Selected_Button3_Text2,
		--level 			= Martial_WuYi2_Frame_Part_List1_Selected_Button3_Text3,
		talentPonint 	= Martial_WuYi2_Frame_Part_List1_Selected_Text4,
		lock = Martial_WuYi2_Frame_Part_List1_Lock3,
		lockhui = Martial_WuYi2_Frame_Part_List1_LockHui3,
	}
	g_Martial_TalentSelectButtons[4] =
	{
		btn 			= Martial_WuYi2_Frame_Part_List1_Selected_Button4,
		text 			= Martial_WuYi2_Frame_Part_List1_Selected_Button4_Text2,
		--level 			= Martial_WuYi2_Frame_Part_List1_Selected_Button4_Text3,
		talentPonint 	= Martial_WuYi2_Frame_Part_List1_Selected_Button4_Text4,
		lock = Martial_WuYi2_Frame_Part_List1_Lock4,
		lockhui = Martial_WuYi2_Frame_Part_List1_LockHui4,
	}
	g_Martial_TalentSelectButtons[5] =
	{
		btn 			= Martial_WuYi2_Frame_Part_List1_Selected_Button5,
		text 			= Martial_WuYi2_Frame_Part_List1_Selected_Button5_Text2,
		--level 			= Martial_WuYi2_Frame_Part_List1_Selected_Button5_Text3,
		talentPonint 	= Martial_WuYi2_Frame_Part_List1_Selected_Button5_Text4,
		lock = Martial_WuYi2_Frame_Part_List1_Lock5,
		lockhui = Martial_WuYi2_Frame_Part_List1_LockHui5,
	}
	g_Martial_AllTalentInfoButtons = 
	{
		[1] = Martial_WuYi2_Frame_Part_List2_2_Buttons1_1,
		[2] = Martial_WuYi2_Frame_Part_List2_2_Buttons1_2,
		[3] = Martial_WuYi2_Frame_Part_List2_2_Buttons1_3,
		[4] = Martial_WuYi2_Frame_Part_List2_2_Buttons2_1,
		[5] = Martial_WuYi2_Frame_Part_List2_2_Buttons2_2,
		[6] = Martial_WuYi2_Frame_Part_List2_2_Buttons2_3,
		[7] = Martial_WuYi2_Frame_Part_List2_2_Buttons3_1,
		[8] = Martial_WuYi2_Frame_Part_List2_2_Buttons3_2,
		[9] = Martial_WuYi2_Frame_Part_List2_2_Buttons3_3,
		[10] = Martial_WuYi2_Frame_Part_List2_2_Buttons4_1,
		[11] = Martial_WuYi2_Frame_Part_List2_2_Buttons4_2,
		[12] = Martial_WuYi2_Frame_Part_List2_2_Buttons4_3,
		[13] = Martial_WuYi2_Frame_Part_List2_2_Buttons5_1,
		[14] = Martial_WuYi2_Frame_Part_List2_2_Buttons5_2,
		[15] = Martial_WuYi2_Frame_Part_List2_2_Buttons5_3,
	}
	g_Martial_AllTalentInfoNameText = 
	{
		[1] = Martial_WuYi2_Frame_Part_List2_2_Buttons1_1_Text,
		[2] = Martial_WuYi2_Frame_Part_List2_2_Buttons1_2_Text,
		[3] = Martial_WuYi2_Frame_Part_List2_2_Buttons1_3_Text,
		[4] = Martial_WuYi2_Frame_Part_List2_2_Buttons2_1_Text,
		[5] = Martial_WuYi2_Frame_Part_List2_2_Buttons2_2_Text,
		[6] = Martial_WuYi2_Frame_Part_List2_2_Buttons2_3_Text,
		[7] = Martial_WuYi2_Frame_Part_List2_2_Buttons3_1_Text,
		[8] = Martial_WuYi2_Frame_Part_List2_2_Buttons3_2_Text,
		[9] = Martial_WuYi2_Frame_Part_List2_2_Buttons3_3_Text,
		[10] = Martial_WuYi2_Frame_Part_List2_2_Buttons4_1_Text,
		[11] = Martial_WuYi2_Frame_Part_List2_2_Buttons4_2_Text,
		[12] = Martial_WuYi2_Frame_Part_List2_2_Buttons4_3_Text,
		[13] = Martial_WuYi2_Frame_Part_List2_2_Buttons5_1_Text,
		[14] = Martial_WuYi2_Frame_Part_List2_2_Buttons5_2_Text,
		[15] = Martial_WuYi2_Frame_Part_List2_2_Buttons5_3_Text,
		
	}
	g_Martial_TalentButtons = 
	{
		[1] = {
			win = Martial_WuYi2_Frame_Part_List2_1_Top_Level1_1,
			btntext = Martial_WuYi2_Frame_Part_List2_1_Top_Level1_Text1,
			selectText = Martial_WuYi2_Frame_Part_List2_1_Top_Level2_Text1,
			selectWin = Martial_WuYi2_Frame_Part_List2_1_Top_Level2_1,
			levelText = Martial_WuYi2_Frame_Part_List2_1_level1,
		},
		[2] = {
			win = Martial_WuYi2_Frame_Part_List2_1_Top_Level1_2,
			btntext = Martial_WuYi2_Frame_Part_List2_1_Top_Level1_Text2,
			selectText = Martial_WuYi2_Frame_Part_List2_1_Top_Level2_Text2,
			selectWin = Martial_WuYi2_Frame_Part_List2_1_Top_Level2_2,
			levelText = Martial_WuYi2_Frame_Part_List2_1_level2,
		},
		[3] = {
			win = Martial_WuYi2_Frame_Part_List2_1_Top_Level1_3,
			btntext = Martial_WuYi2_Frame_Part_List2_1_Top_Level1_Text3,
			selectText = Martial_WuYi2_Frame_Part_List2_1_Top_Level2_Text3,
			selectWin = Martial_WuYi2_Frame_Part_List2_1_Top_Level2_3,
			levelText = Martial_WuYi2_Frame_Part_List2_1_level3,
			
		},
	}

	g_MartialFlashTips = 
	{
		[1] = {Martial_WuYi_List1_shuxing_xue_Animate},
		[2] = {Martial_WuYi_List1_shuxing_binggong_Animate},
		[3] = {Martial_WuYi_List1_shuxing_huogong_Animate},
		[4] = {Martial_WuYi_List1_shuxing_xuangong_Animate},
		[5] = {Martial_WuYi_List1_shuxing_dugong_Animate},
		[6] = {Martial_WuYi_List1_shuxing_mingzhong_Animate},
		[7] = {Martial_WuYi_List1_shuxing_shanbi_Animate},
		[8] = {Martial_WuYi_List1_shuxing_chuancishanghai_Animate},
		[9] = {Martial_WuYi_List1_shuxing_chuancijianmian_Animate},
	}
	g_Martial_Talent_Image = 
	{
		[1] = {Martial_WuYi2_Frame_Part_List2_1_Top_Level2_Image1,Martial_WuYi2_Frame_Part_List2_1_Top_Level1_Image1,Martial_WuYi2_Frame_Part_List2_1_Top_SkillImage1},
		[2] = {Martial_WuYi2_Frame_Part_List2_1_Top_Level2_Image2,Martial_WuYi2_Frame_Part_List2_1_Top_Level1_Image2,Martial_WuYi2_Frame_Part_List2_1_Top_SkillImage2},
		[3] = {Martial_WuYi2_Frame_Part_List2_1_Top_Level2_Image3,Martial_WuYi2_Frame_Part_List2_1_Top_Level1_Image3,Martial_WuYi2_Frame_Part_List2_1_Top_SkillImage3},
	}
	 
	g_Martial_WuYi_ShuXingToolTips[1] = Martial_WuYi_List1_shuxing_xue_bk
	g_Martial_WuYi_ShuXingToolTips[2] = Martial_WuYi_List1_shuxing_binggong_bk
	g_Martial_WuYi_ShuXingToolTips[3] = Martial_WuYi_List1_shuxing_huogong_bk
	g_Martial_WuYi_ShuXingToolTips[4] = Martial_WuYi_List1_shuxing_xuangong_bk
	g_Martial_WuYi_ShuXingToolTips[5] = Martial_WuYi_List1_shuxing_dugong_bk
	g_Martial_WuYi_ShuXingToolTips[6] = Martial_WuYi_List1_shuxing_mingzhong_bk
	g_Martial_WuYi_ShuXingToolTips[7] = Martial_WuYi_List1_shuxing_shanbi_bk
	g_Martial_WuYi_ShuXingToolTips[8] = Martial_WuYi_List1_shuxing_chuancishanghai_bk
	g_Martial_WuYi_ShuXingToolTips[9] = Martial_WuYi_List1_shuxing_chuancijianmian_bk
	
	g_Martial_Talent_LearnFlag[1]  = Martial_WuYi2_Frame_Part_List2_2_Buttons1_bk1
	g_Martial_Talent_LearnFlag[2]  = Martial_WuYi2_Frame_Part_List2_2_Buttons1_bk2
	g_Martial_Talent_LearnFlag[3]  = Martial_WuYi2_Frame_Part_List2_2_Buttons1_bk3
	g_Martial_Talent_LearnFlag[4]  = Martial_WuYi2_Frame_Part_List2_2_Buttons2_bk1
	g_Martial_Talent_LearnFlag[5]  = Martial_WuYi2_Frame_Part_List2_2_Buttons2_bk2
	g_Martial_Talent_LearnFlag[6]  = Martial_WuYi2_Frame_Part_List2_2_Buttons2_bk3
	g_Martial_Talent_LearnFlag[7]  = Martial_WuYi2_Frame_Part_List2_2_Buttons3_bk1
	g_Martial_Talent_LearnFlag[8]  = Martial_WuYi2_Frame_Part_List2_2_Buttons3_bk2
	g_Martial_Talent_LearnFlag[9]  = Martial_WuYi2_Frame_Part_List2_2_Buttons3_bk3
	g_Martial_Talent_LearnFlag[10] = Martial_WuYi2_Frame_Part_List2_2_Buttons4_bk1
	g_Martial_Talent_LearnFlag[11] = Martial_WuYi2_Frame_Part_List2_2_Buttons4_bk2
	g_Martial_Talent_LearnFlag[12] = Martial_WuYi2_Frame_Part_List2_2_Buttons4_bk3
	g_Martial_Talent_LearnFlag[13] = Martial_WuYi2_Frame_Part_List2_2_Buttons5_bk1
	g_Martial_Talent_LearnFlag[14] = Martial_WuYi2_Frame_Part_List2_2_Buttons5_bk2
	g_Martial_Talent_LearnFlag[15] = Martial_WuYi2_Frame_Part_List2_2_Buttons5_bk3
	
	g_Martial_Talent_AllInfoButtons[1]  = Martial_WuYi2_Frame_Part_List2_2_Button1
	g_Martial_Talent_AllInfoButtons[2]  = Martial_WuYi2_Frame_Part_List2_2_Button2
	g_Martial_Talent_AllInfoButtons[3]  = Martial_WuYi2_Frame_Part_List2_2_Button3
	g_Martial_Talent_AllInfoButtons[4]  = Martial_WuYi2_Frame_Part_List2_2_Button4
	g_Martial_Talent_AllInfoButtons[5]  = Martial_WuYi2_Frame_Part_List2_2_Button5
	g_Martial_Talent_AllInfoButtons[6]  = Martial_WuYi2_Frame_Part_List2_2_Button6
	g_Martial_Talent_AllInfoButtons[7]  = Martial_WuYi2_Frame_Part_List2_2_Button7
	g_Martial_Talent_AllInfoButtons[8]  = Martial_WuYi2_Frame_Part_List2_2_Button8
	g_Martial_Talent_AllInfoButtons[9]  = Martial_WuYi2_Frame_Part_List2_2_Button9
	g_Martial_Talent_AllInfoButtons[10] = Martial_WuYi2_Frame_Part_List2_2_Button10
	g_Martial_Talent_AllInfoButtons[11] = Martial_WuYi2_Frame_Part_List2_2_Button11
	g_Martial_Talent_AllInfoButtons[12] = Martial_WuYi2_Frame_Part_List2_2_Button12
	g_Martial_Talent_AllInfoButtons[13] = Martial_WuYi2_Frame_Part_List2_2_Button13
	g_Martial_Talent_AllInfoButtons[14] = Martial_WuYi2_Frame_Part_List2_2_Button14
	g_Martial_Talent_AllInfoButtons[15] = Martial_WuYi2_Frame_Part_List2_2_Button15
	
	Martial_WuYi_List1_shuxing_jiadian_ButtonAnimate:Hide()
	Martial_WuYi2_Frame_Part_List2_1_Explain_Button2Animate:Hide()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_Martial_WuYi_Frame_UnifiedXPosition	= Martial_WuYi_Frame : GetProperty("UnifiedXPosition");
	g_Martial_WuYi_Frame_UnifiedYPosition	= Martial_WuYi_Frame : GetProperty("UnifiedYPosition");
	--cam ch¸u lña ch÷n l¥n thÑ hai xác nh§n
	Martial_WuYi_Top_xidianqueren:SetCheck(1)
	Martial_WuYi_Top_yuanbaoqueren:SetCheck(g_Martial_WuYi_YuanbaoPay)
	
	Maritial_WuYi_LoadWuYiAttrInfo()
	Maritial_WuYi_LoadWuYiLevelInfo()
	Martial_WuYi_LoadTalentInfo()
	Maritial_WuYi_InitAllTalentInfo()
    Maritial_WuYi_LoadTalentDescInfo()
	Martial_WuYi_CleanAllFalsh()
	
end
--===============================================
-- OnEvent()
--===============================================
function Martial_WuYi_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 201711091) then
		--khai m£t biên trùng trí mµt ít s¯ li®u
		Maritial_WuYi_SaveUnifiedPosion()
		local nPar = Get_XParam_INT(0);
		-- type = Get_XParam_INT(0);
		if nPar == 1 then
		    g_Martial_Pos = Get_XParam_INT(1);
			g_Martial_LastDayMonster = Get_XParam_INT(2);
		else
			g_Martial_LastDayMonster = Get_XParam_INT(1);
		end
		Martial_WuYi_SwitchPage(nPar)
	end
	if (event == "UI_COMMAND" and tonumber(arg0) == 2019032101) then
		g_Martial_IsCool = Get_XParam_INT(0);
		Martial_WuYi_SwitchPage(1)
	end
end

function Maritial_WuYi_SaveUnifiedPosion()
	local nUIPos = Variable:GetVariable( "SelfUnionPos" );
	Martial_WuYi_Frame:SetProperty( "UnifiedPosition", nUIPos );
	g_Martial_WuYi_Frame_UnifiedXPosition	= Martial_WuYi_Frame : GetProperty("UnifiedXPosition");
	g_Martial_WuYi_Frame_UnifiedYPosition	= Martial_WuYi_Frame : GetProperty("UnifiedYPosition");
end

--===============================================
-- OnHiden
--===============================================
function Martial_WuYi_Frame_OnHiden()
	this:Hide()
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Martial_WuYi_Frame_On_ResetPos()

	Martial_WuYi_Frame : SetProperty("UnifiedXPosition", g_Martial_WuYi_Frame_UnifiedXPosition);
	Martial_WuYi_Frame : SetProperty("UnifiedYPosition", g_Martial_WuYi_Frame_UnifiedYPosition);

end
function Martial_WuYi_OnMoved()
--	If"Martial_WuYi" == GetFreshManGuideOwner() then --ðß½ng bän m£t biên showh½n næa dçn ðß¶ng uichï hß¾ng bän m£t biên, m¾i c¥n hß·ng Ñng
--        OpenFreshManGuide(2, -1, -1, -1)
--    end
--	return
end

function Martial_WuYi_SwitchPage(nIndex)
	Martial_WuYi_Frame_Part:Hide()
	Martial_WuYi2_Frame_Part:Hide()
	if(1 == nIndex) then --?????
		Martial_WuYi_Refresh()
		Martial_WuYi_Frame_Part:Show()
		Martial_WuYi_FenYe1:SetCheck(1)
		Martial_WuYi_FenYe2:SetCheck(0)
		Martial_WuYi_FenYe1:SetText("#{WYXT_20170907_332}")
		Martial_WuYi_FenYe2:SetText("#{WYXT_20170803_24}")
		g_Martial_WuYi_CurFenYe = 1
		Martial_WuYi_FenYe2_tishi:Hide()
                if g_Martial_Pos > 0 then
                   Maritial_WuYi_OnAttrLevelup(g_Martial_Pos)
                end

	elseif(2 == nIndex) then
		Martial_WuYi2_Frame_Part:Show()
		Martial_WuYi_FenYe1:SetCheck(0)
		Martial_WuYi_FenYe2:SetCheck(1)
		Martial_WuYi_FenYe1:SetText("#{WYXT_20170803_23}")
		Martial_WuYi_FenYe2:SetText("#{WYXT_20170907_333}")
		g_Martial_WuYi_CurFenYe = 2
		Martial_WuYi_FenYe2_tishi:Show()
		--cam ch¸u lña ch÷n ngß¶i thÑ nh¤t
		if(g_Martial_TalentCurSelectLayer == 0) then
			Maritial_WuYi_TalentFenYeSwitch(1)
		else
			Martial_WuYi_TalentRefresh()
		end
	end
	local nLevel = tonumber(Player:GetData("LEVEL"))
	--Marial_WuYi_ReFreshMissonGuild()
	Martial_WuYi_Refresh_Page_Button(nLevel)
	Martial_WuYi_WuYi:SetCheck(1)
	this:Show()
end

function Martial_WuYi_CloseFunction()
	Martial_WuYi_Frame_OnHiden()
end


--näy sinh cái m¾i võ ý m£t biên
function Martial_WuYi_Refresh()
	
	Martial_WuYi_RefreshShuXingDian()
	Martial_WuYi_RefreshUI()
	Martial_WuYi_RefreshExp()
end

--thêm täi võ ý thuµc tính ph¯i trí
function Maritial_WuYi_LoadWuYiAttrInfo()
	local data = WuYiShuXing
	if(data ~= nil) then
		g_Martial_WuYi_ShuXing2Name = {}
		g_Martial_WuYi_ShuXingLevelPoint = {}
	end
	for i,v in ipairs(data) do
		g_Martial_WuYi_ShuXing2Name[v[1] + 1] = v[2];
		g_Martial_WuYi_ShuXingLevelPoint[v[1] + 1] = v[3];
	end
end

--thêm täi võ ý c¤p b§c ph¯i trí
function Maritial_WuYi_LoadWuYiLevelInfo()
	local data = WuYiExplev
	if(data ~= nil) then
		g_Martial_WuYi_LevelExp = {}
		g_Martial_TalenLayerNeedLevel = {}
		g_Martial_WuYi_LevelAttrPoint = {}
		g_Martial_WuYi_LevelTalentPoint = {}
		g_Martial_WuYi_LevelLimit = {}
	end
	for i,v in ipairs(data) do
		local nLayer = v[5]
		g_Martial_WuYi_LevelExp[v[1]] = v[2]
		g_Martial_WuYi_LevelAttrPoint[v[1]] = v[3]
		g_Martial_WuYi_LevelTalentPoint[v[1]] = v[4]
		g_Martial_WuYi_LevelLimit[v[1]] = v[6]
 		if(nLayer ~= 0 and (g_Martial_TalenLayerNeedLevel[nLayer] == nil or g_Martial_TalenLayerNeedLevel[nLayer] > v[1])) then
			g_Martial_TalenLayerNeedLevel[nLayer] = v[1]
		end
	end
end

--thêm täi thiên phú ph¯i trí
function Martial_WuYi_LoadTalentInfo()
	local data = TianFuData
	if(data ~= nil) then
		g_Martial_TalentIdInfo = {}
	end
	for i,v in ipairs(data) do
		g_Martial_TalentId2Name[v[1]] = v[2]
                g_Martial_TalentId2Desc[v[1]] = {v[15],v[16],v[17],v[18],v[19],v[20],v[21],v[22],v[23],v[24]}
		if(g_Martial_MaxTalentID < v[1] ) then
			g_Martial_MaxTalentID = v[1]
		end
	end
end
--thêm täi thiên phú miêu tä
function Maritial_WuYi_LoadTalentDescInfo()
--
end

--näy sinh cái m¾i võ ý thuµc tính m£t biên thuµc tính ði¬m bi¬u hi®n
function Martial_WuYi_RefreshShuXingDian()

  local WuYiAttrPoint = {300.0,3.0,3.0,3.0,3.0,110.0,80.0,3.0,3.0}

        WuYiAttr[1] = DataPool:GetMaritiaAttrs(1)
        WuYiAttr[2] = DataPool:GetMaritiaAttrs(2)
        WuYiAttr[3] = DataPool:GetMaritiaAttrs(3)
        WuYiAttr[4] = DataPool:GetMaritiaAttrs(4)
        WuYiAttr[5] = DataPool:GetMaritiaAttrs(5)
        WuYiAttr[6] = DataPool:GetMaritiaAttrs(6)
        WuYiAttr[7] = DataPool:GetMaritiaAttrs(7)
        WuYiAttr[8] = DataPool:GetMaritiaAttrs(8)
        WuYiAttr[9] = DataPool:GetMaritiaAttrs(9)

	for i = 1,table.getn(g_Martial_WuYi_ShuXingArray) do
		local str1 = "#cff7f27"..WuYiAttr[i].."Ði¬m"
		local str1_1 = "#cfff263+"..math.floor(WuYiAttr[i]*WuYiAttrPoint[i])
		g_Martial_WuYi_ShuXingArray[i]:SetText(str1)
		if(g_Martial_Rigth_ShuxingText[i] ~= nil) then
			g_Martial_Rigth_ShuxingText[i]:SetText(str1_1)
		end
		if(g_Martial_WuYi_ShuXingToolTips[i] ~= nil) then
			g_Martial_WuYi_ShuXingToolTips[i]:SetToolTip("M²i phân ph¯i 1 ði¬m võ ý ti«m linh t¾i ["..g_Martial_WuYi_ShuXing2Name[i].."] thuµc tính, ["..g_Martial_WuYi_ShuXing2Name[i].."] thuµc tính s¨ gia tång "..WuYiAttrPoint[i]..".")
		end
	end
	local nLevel = DataPool:GetMaritiaLevel()
	Martial_WuYi_List2_part2_text:SetText("#cfff263võ ý c¤p b§c: #G"..nLevel.."#cfff263")
end

--näy sinh cái m¾i võ ý thuµc tính m£t biên
function Martial_WuYi_RefreshUI()
	--bi¬u hi®n hôm nay võ ý quái s±
	nWuYiMonsterNum = DataPool:GetMaritialTodayNum()
	local nMonsterNumText = nWuYiMonsterNum.."/"..tostring(g_Martial_WuYi_Max_Monster_Num)
	Martial_WuYi_List1_shuxingtiao1_shuju:SetText(nMonsterNumText)
	--bi¬u hi®n hôm nay nhi«u l¥n võ ý quái s±
	local nMultiWuYiMonsterNum = DataPool:GetMaritiaLTodayMultiNum()
	Martial_WuYi_List1_shuxingtiao2_jingyan_shuju:SetText(tostring(nMultiWuYiMonsterNum).."/"..tostring(g_Martial_WuYi_Max_MultiMonster_Num))
	--bi¬u hi®n hôm qua còn th×a võ ý quái s±
	local nMonsterNum = g_Martial_LastDayMonster
	Martial_WuYi_List1_shuxingtiao3_shuju:SetText(tostring(nMonsterNum).."/"..tostring(g_Martial_WuYi_Max_Monster_Num))
    --bi¬u hi®n phân ph¯i ðªm
	local nRemainPoint = DataPool:GetMaritiaRemainPoint()
	Martial_WuYi_Top_LingqiNumber_Text:SetText("#cfff263có ðßþc võ ý ti«m linh: #G"..nRemainPoint.."Ði¬m")
	--võ ý nhi«u l¥n ðông lÕi cái nút
	local nState = g_Martial_IsCool
	local FreezeStr = "Ðóng Bång"
	local FreezeTooltip = "#{WYXT_20170907_286}"
	if(nState == 1) then
		--bi¬u hi®n tuyªt tan
		FreezeStr="Tuyªt tan"
		FreezeTooltip = "#{WYXT_20170907_287}"
	end
	Martial_WuYi_List1_shuxingtiao2_Button:SetToolTip(FreezeTooltip)
	Martial_WuYi_List1_shuxingtiao2_Button:SetText(FreezeStr)
	--cái nút bi¬u hi®n ån kh¾p
	
	if(nMonsterNum > 0 and nReward == 0 ) then
		Martial_WuYi_List1_shuxingtiao1_Buttontips:Show()
	else
		Martial_WuYi_List1_shuxingtiao1_Buttontips:Hide()
	end
	if(nMonsterNum > 0) then
		Martial_WuYi_List1_shuxingtiao1_Button:Enable()
		Martial_WuYi_List1_shuxingtiao1_Button:SetText("#{WYXT_20170907_394}")
	else
		Martial_WuYi_List1_shuxingtiao1_Button:Disable()
		Martial_WuYi_List1_shuxingtiao1_Button:SetText("#{WYXT_20170907_431}")
	end
end

--näy sinh cái m¾i võ ý thuµc tính m£t biên kinh nghi®m bi¬u hi®n
function Martial_WuYi_RefreshExp()
	local nMartialLevel = DataPool:GetMaritiaLevel()
	local nNeedExp = g_Martial_WuYi_LevelExp[g_MartialMaxLevel]
	local nCurExp = DataPool:GetMaritiaExp()
	local nNextAttrPoin = 0
	local nNextTalentPoint = 0
	if(g_Martial_WuYi_LevelExp[nMartialLevel + 1] ~= nil) then
		nNeedExp = g_Martial_WuYi_LevelExp[nMartialLevel + 1]
		nNextAttrPoin = g_Martial_WuYi_LevelAttrPoint[nMartialLevel + 1]
		nNextTalentPoint = g_Martial_WuYi_LevelTalentPoint[nMartialLevel + 1]
	end
	if(nMartialLevel == g_MartialMaxLevel) then
		nCurExp = g_Martial_WuYi_LevelExp[g_MartialMaxLevel]
		Martial_WuYi_List2_part2_textTips:SetText("#{WYXT_20170907_341}")
	else
		if(nNextTalentPoint > 0) then
			Martial_WuYi_List2_part2_textTips:SetText("#IThång t¾i hÕ c¤p: Thß·ng cho #G"..tostring(nNextAttrPoin).."#IÐi¬m võ ý ti«m linh /#G"..tostring(nNextTalentPoint).."#IÐi¬m b°i nguyên.")
		else
			Martial_WuYi_List2_part2_textTips:SetText("#IThång t¾i hÕ c¤p: Thß·ng cho #G"..tostring(nNextAttrPoin).."#IÐi¬m võ ý ti«m linh.")
		end
	end 
	local StrMartialLevel = "#cfff263võ ý c¤p b§c: #G"..nMartialLevel.."#cfff263"
	Martial_WuYi_List2_part2_text2:SetText("")
	if g_Martial_WuYi_LevelLimit[nMartialLevel + 1] == nil then
		g_Martial_WuYi_LevelLimit[nMartialLevel + 1] = 1;
	end
	if(nMartialLevel + 1 <=g_MartialMaxLevel and Player:GetData("LEVEL") < g_Martial_WuYi_LevelLimit[nMartialLevel + 1]) then
		Martial_WuYi_List2_part2_text2:SetText("#cff0000(vai di­n thång t¾i "..g_Martial_WuYi_LevelLimit[nMartialLevel + 1].." C¤p, võ ý c¤p b§c lÕi v×a tiªp tøc tång lên")
	end
	Martial_WuYi_List2_part2_text:SetText(StrMartialLevel)
	if(nMartialLevel == g_MartialMaxLevel) then
		Martial_WuYi_List2_part2_EXP2:SetProgress(nCurExp / nNeedExp, 1.0);
		Martial_WuYi_List2_part2_EXP:Hide()
		Martial_WuYi_List2_part2_EXP2:Show()
	else
		Martial_WuYi_List2_part2_EXP2:Hide()
		Martial_WuYi_List2_part2_EXP:Show()
		Martial_WuYi_List2_part2_EXP:SetProgress(nCurExp / nNeedExp, 1.0);
	end
	return
end

function Marial_WuYi_ShowExpTooltip()
	local nMartialLevel = DataPool:GetMaritiaLevel()
	local nNeedExp = g_Martial_WuYi_LevelExp[g_MartialMaxLevel]
	local nCurExp = DataPool:GetMaritiaExp()
	if(g_Martial_WuYi_LevelExp[nMartialLevel + 1] ~= nil) then
		nNeedExp = g_Martial_WuYi_LevelExp[nMartialLevel + 1]
	end
	local szExpTip = ""
	if(nMartialLevel == g_MartialMaxLevel) then
		nCurExp = g_Martial_WuYi_LevelExp[g_MartialMaxLevel]
		szExpTip = "#{WYXT_20170907_338}"
		Martial_WuYi_List2_part2_EXP2:SetToolTip(szExpTip)
	else
		szExpTip = "#YThång c¤p s· nhu nµi tÑc: #r"..nCurExp.."/"..nNeedExp.."#r#GÐánh chªt #YNhai Dß Ðäo, Vân Phù, Thông Thiên Ðáp #Gquái v§t khä nh§n ðßþc nµi tÑc. Nµi tÑc ðÕt t¾i trß¾c m£t c¤p b§c hÕn mÑc cao nh¤t khi, võ ý c¤p b§c s¨ nh§n ðßþc tång lên."
		Martial_WuYi_List2_part2_EXP:SetToolTip(szExpTip)
	end
end

--thiên phú bi¬u hi®n näy sinh cái m¾i
function Martial_WuYi_TalentRefresh()
	Martial_WuYi2_TalentRefreshButtons()
	Martial_WuYi_TalentRefreshLayer()
	Maritial_WuYi_LayerTalentSwitch(1)
end

--näy sinh cái m¾i thiên phú t¥ng cái nút bi¬u hi®n
function Martial_WuYi2_TalentRefreshButtons()
	for i=1,g_Martial_MaxTalentLayer do

        local nNeedLevel = i*5
		local nMartialLevel = DataPool:GetMaritiaLevel()
		
		
		local nId,nLevel = DataPool:GetTalentLevelBylayerID(i - 1)
		local levelDesc = "#cff0000võ ý ðÕt t¾i "..nNeedLevel.." C¤p lînh ngµ"
		local bOpen = 0
		local buttons = g_Martial_TalentLayerButtons
		g_Martial_TalentLayerButtons[i].btn:Hide()
		g_Martial_TalentSelectButtons[i].btn:Hide()
        if nMartialLevel >= nNeedLevel then
			bOpen = 1
		end

		if( i == g_Martial_TalentCurSelectLayer and bOpen == 1) then
			buttons = g_Martial_TalentSelectButtons
		end
		buttons[i].btn:Show()
		if( bOpen == 1 ) then
			if(g_Martial_TalentId2Name[nId] ~= nil and nLevel > 0) then
				levelDesc = "#cfff263"..g_Martial_TalentId2Name[nId]
			else
				levelDesc = "#{WYXT_20170811_108}"
			end
		end
		buttons[i].lock:Show()
		buttons[i].lockhui:Hide()
		if(bOpen ~= 1) then
			buttons[i].btn:SetProperty("NormalImage","set:MartialWuYi01 image:WuYiButton1_Disable")
			buttons[i].btn:SetProperty("PushedImage","set:MartialWuYi02 image:WuYiButton1_PushedCheck")
			buttons[i].btn:SetProperty("HoverImage","set:MartialWuYi02  image:WuYiButton1_PushedHover")
			--buttons[i].lock:Hide()
			--buttons[i].lockhui:Show()
			if(i == g_Martial_TalentCurSelectLayer) then
				buttons[i].btn:SetCheck(1)
			else
				buttons[i].btn:SetCheck(0)
			end
		elseif(i ~= g_Martial_TalentCurSelectLayer) then
			--buttons[i].btn:SetProperty("Disabled", "False");
			buttons[i].btn:SetProperty("NormalImage","set:MartialWuYi01 image:WuYiButton1_Normal")
			buttons[i].btn:SetProperty("PushedImage","set:MartialWuYi01 image:WuYiButton1_Pushed")
			buttons[i].btn:SetProperty("HoverImage","set:MartialWuYi01 image:WuYiButton1_Hover")
		end
		buttons[i].text:SetText(levelDesc)
		buttons[i].talentPonint:SetText("")
		local nLevelStr = "#G"..nLevel.." c¤p"
		if(nLevel > 0 and g_Martial_TalentId2Name[nId] ~= nil) then
			buttons[i].talentPonint:SetText(nLevelStr)
			buttons[i].lock:Hide()
			buttons[i].lockhui:Hide()
		end
	end
end

--näy sinh cái m¾i thiên phú miêu tä bi¬u hi®n
function Martial_WuYi_TalentRefreshLayer()
	local nRemain = DataPool:GetTalentRemainPoint()
	Martial_WuYi2_Frame_Part_List3_Text:SetText("#cfff263có ðßþc b°i nguyên: #G"..nRemain.."#cfff263ði¬m");
	local nId = (g_Martial_TalentCurSelectLayer - 1) * g_Martial_LayerTalentNum + 1

	if(nId <= 0 or nId > g_Martial_MaxTalentID - 2) then
		return 
	end

	local nLayerTalentId,nLevel = DataPool:GetTalentLevelBylayerID(g_Martial_TalentCurSelectLayer - 1)
	local bValidSeclect = 0
	if(g_Martial_TalentCurLayerSelectTalent > 0 and g_Martial_TalentCurLayerSelectTalent <= g_Martial_LayerTalentNum) then
		Martial_WuYi2_Frame_Part_List2_1_Explain_Title:SetText("#gFF0FA0"..g_Martial_TalentId2Name[nId + g_Martial_TalentCurLayerSelectTalent - 1])
		bValidSeclect = 1
	end
	for i = 1,g_Martial_LayerTalentNum do
		local ShowSelect = 0
		if(bValidSeclect == 1 and g_Martial_TalentCurLayerSelectTalent == i) then
			ShowSelect = 1
		end
		if(nLevel > 0 and nLayerTalentId == (nId + i - 1)) then
			g_Martial_TalentButtons[i].win:Hide()
			g_Martial_TalentButtons[i].selectWin:Show()
			g_Martial_TalentButtons[i].selectText:SetText("#cfff263"..g_Martial_TalentId2Name[nId + i - 1])
			g_Martial_TalentButtons[i].levelText:SetText("#G"..nLevel)
			g_Martial_TalentButtons[i].levelText:Show()
		else
			g_Martial_TalentButtons[i].win:Show()
			g_Martial_TalentButtons[i].selectWin:Hide()
			g_Martial_TalentButtons[i].levelText:Hide()
			g_Martial_TalentButtons[i].btntext:SetText("#cfff263"..g_Martial_TalentId2Name[nId + i - 1])
		end
		if(ShowSelect == 1) then
			g_Martial_Talent_Image[i][1]:SetCheck(1)
			g_Martial_Talent_Image[i][2]:SetCheck(1)
		else
			g_Martial_Talent_Image[i][1]:SetCheck(0)
			g_Martial_Talent_Image[i][2]:SetCheck(0)
		end
		local str = "#YÐi¬m ðánh xem xét võ ý bí truy«n: #G["..g_Martial_TalentId2Name[i + nId - 1].."]"
		g_Martial_Talent_Image[i][2]:SetToolTip(str)
		g_Martial_Talent_Image[i][3]:SetProperty("Image",g_Martial_Talent_Id2IamgesetName[nId + i - 1])
	end
	if(nLayerTalentId ~= nId + g_Martial_TalentCurLayerSelectTalent - 1) then
		nLevel = 0
	end
	if(g_Martial_TalentCurSelectLayer == 5) then
		Martial_WuYi2_Frame_Part_List2_1_Explain_ActionButton:SetActionItem(-1)
		--local SkillInfoID = g_Talent_Driving_SkillBegin + nLayerTalentId - nId
		local SkillInfoID = nLayerTalentId + 3200

		local nSkilliIndex = -1
		if( SkillInfoID >= g_Talent_Driving_SkillBegin and  SkillInfoID <= g_Talent_Driving_SkillEnd) then
			nSkilliIndex = SkillInfoID
		end

		local theAction = nil;
        local nSumSkill = GetActionNum("skill");
		if(nSkilliIndex ~= -1) then
			for i = 1, nSumSkill do
				local thetempAction = EnumAction(i, "skill");
				local temp = thetempAction:GetID();
				local nCommonId = LifeAbility : GetLifeAbility_Number(temp);
				if nCommonId ~=nil and nCommonId > 0 then
					if nCommonId == nSkilliIndex then
                        theAction = thetempAction
                    end
                end
            end
			Martial_WuYi2_Frame_Part_List2_1_Lock:Hide()
		else
			Martial_WuYi2_Frame_Part_List2_1_Lock:Show()
		end
		if(theAction ~= nil) then
			Martial_WuYi2_Frame_Part_List2_1_Explain_ActionButton:SetActionItem(theAction:GetID());
		end
		Martial_WuYi2_Frame_Part_List2_1_Explain_ActionButton:SetProperty("DraggingEnabled","True")
		Martial_WuYi2_Frame_Part_List2_1_Explain_ActionButton:Show()
		Martial_WuYi2_Frame_Part_List2_1_SkillBk:Show()
		
	else
		Martial_WuYi2_Frame_Part_List2_1_Explain_ActionButton:SetActionItem(-1)
		Martial_WuYi2_Frame_Part_List2_1_Explain_ActionButton:SetProperty("DraggingEnabled","False")
		Martial_WuYi2_Frame_Part_List2_1_Explain_ActionButton:Hide()
		Martial_WuYi2_Frame_Part_List2_1_SkillBk:Hide()
		Martial_WuYi2_Frame_Part_List2_1_Lock:Hide()
	end
	local nTalentPoint = nLevel
	if(nTalentPoint == 0) then
		nTalentPoint = 1
	end
	local str1 = ""
	
	if(nLevel > 0) then
		str1="#{WYXT_20170907_377}"
	else
		str1="#{WYXT_20170907_378}"
	end

	if(nLevel >= g_Martial_Talent_MaxLevel) then
		str1 = str1.."#r#cfff263Nghiên t§p c¤p b§c: #G"..nTalentPoint.." C¤p (ðã ð¥y c¤p)"
		str1 = str1.."#r#cfff263Bí truy«n hi®u quä: #W#r"..g_Martial_TalentId2Desc[nId + g_Martial_TalentCurLayerSelectTalent - 1][nTalentPoint]..""
	else
		str1 = str1.."#r#cfff263Nghiên t§p c¤p b§c: #G"..nTalentPoint.." c¤p"
		str1 = str1.."#r#cfff263Bí truy«n hi®u quä: #W#r"..g_Martial_TalentId2Desc[nId + g_Martial_TalentCurLayerSelectTalent - 1][nTalentPoint]..""

		local MartialLevel = nLevel
		local nNeedMartialLevel = g_Martial_TalentCurSelectLayer * 5

		str1 = str1.."#r".."#{WYXT_20170907_381}"
		if(MartialLevel >= nNeedMartialLevel ) then
			str1 = str1.."#r#cfff263Nhu c¥u võ ý c¤p b§c: #G"..nNeedMartialLevel.." c¤p"
		else
			str1 = str1.."#r#cfff263Nhu c¥u võ ý c¤p b§c: #cff0000"..nNeedMartialLevel.." c¤p"
		end
		str1 = str1.."#r#cfff263Bí truy«n hi®u quä: #W#r"..g_Martial_TalentId2Desc[nId + g_Martial_TalentCurLayerSelectTalent - 1][nTalentPoint+1]..""
	end
	Martial_WuYi2_Frame_Part_List2_1_Top_Level1_Title:SetText(g_Martial_TalentTitles[g_Martial_TalentCurSelectLayer])
	Martial_WuYi2_Frame_Part_List2_1_Explain_Text:SetText(str1)
end

function Martial_WuYi_ShowTalentNextTooltip()
	local nId = (g_Martial_TalentCurSelectLayer - 1) * g_Martial_LayerTalentNum + g_Martial_TalentCurLayerSelectTalent
	
	local nLayerTalentId,nLevel = DataPool:GetTalentLevelBylayerID(g_Martial_TalentCurSelectLayer - 1)
	
	if(nId ~= nLayerTalentId or nLevel < 0) then
		nLevel = 1
	else
		nLevel = nLevel + 1
	end
	if(g_Martial_TalentCurSelectLayer >=1 and g_Martial_TalentCurSelectLayer <= g_Martial_MaxTalentLayer ) then
		if(g_Martial_TalentCurLayerSelectTalent >=1 and g_Martial_TalentCurLayerSelectTalent <= g_Martial_LayerTalentNum) then
			local strNextTip = "#cfff263tiªp theo c¤p võ ý bí truy«n hi®u quä: #r#W"..g_Martial_TalentId2Desc[nId][nLevel]..""
			if(nLevel - 1 >= g_Martial_Talent_MaxLevel) then
				strNextTip = "#{WYXT_20170907_279}"
			end
			Martial_WuYi2_Frame_Part_List2_1_Explain_NextButton:SetToolTip(strNextTip)
			return
		end
	end
	Martial_WuYi2_Frame_Part_List2_1_Explain_NextButton:SetToolTip("")
end

--thiên phú t¥ng phân trang c¡t
function Maritial_WuYi_TalentFenYeSwitch(nLayer)
	if(nLayer > 0 and nLayer <= g_Martial_MaxTalentLayer ) then
			g_Martial_TalentCurSelectLayer = nLayer
			--cam ch¸u lña ch÷n H÷c cái kia, nªu không có H÷c Ðích, li«n lña ch÷n ngß¶i thÑ nh¤t
			g_Martial_TalentCurLayerSelectTalent = 1
				local nId,nLevel = DataPool:GetTalentLevelBylayerID(nLayer - 1)

			if(nId > 0) then
				g_Martial_TalentCurLayerSelectTalent = (nId - (math.floor(nId/g_Martial_LayerTalentNum) * g_Martial_LayerTalentNum));
				if(g_Martial_TalentCurLayerSelectTalent == 0) then
					g_Martial_TalentCurLayerSelectTalent = 3
				end
			end
	end
	Martial_WuYi_TalentRefresh()
	Maritial_WuYi_HideAllTalentInfo()

end

--thiên phú lña ch÷n c¡t
function Maritial_WuYi_LayerTalentSwitch(nIndex)
	if(nIndex <=0 or nIndex > g_Martial_LayerTalentNum) then
		return
	end
		g_Martial_TalentCurLayerSelectTalent = nIndex
		Martial_WuYi_TalentRefreshLayer()
end

--xem xét t¤t cä thiên phú gi¾i thi®u
function Maritial_WuYi_ShowAllTalentInfo()
	Martial_WuYi2_Frame_Part_List2_2:Show()
	Martial_WuYi2_Frame_Part_List3_Button1:Show()
	Martial_WuYi2_Frame_Part_List3_Button:Hide()
	Martial_WuYi2_Frame_Part_List2_1_Explain_Button2:Hide()
	Martial_WuYi2_Frame_Part_List2_1_Explain_Button1:Hide()
	Martial_WuYi2_Frame_Part_List2_1:Hide()
	Martial_WuYi_FenYe2_tishi:Hide()
	Martial_WuYi2_Frame_Part_List3_Texttips:Hide()
	Martial_WuYi2_Frame_Part_List3_Help:Hide()
	Martial_WuYi2_Frame_Part_List3_Text:Hide()
	for i=1,g_Martial_MaxTalentID do 
		g_Martial_Talent_LearnFlag[i]:Hide()
	end
	for i=1,g_Martial_MaxTalentLayer do
         local nId,nLevel = DataPool:GetTalentLevelBylayerID(i - 1)
		if (nLevel > 0) and (nId > 0 and nId <= 15) then
			g_Martial_Talent_LearnFlag[nId]:Show()
		end
	end
end

function Martial_WuYi_SwitchAllTalentInfoButton(nIndex)
	if(g_Martial_Talent_AllInfoSelectButton ~= nIndex) then
		Martial_WuYi2_Frame_Part_List2_2_Explain_Text:SetText("")
		Martial_WuYi2_Frame_Part_List2_2_Explain_title:SetText("")
		for i=1,table.getn(g_Martial_Talent_AllInfoButtons) do
			if(i == nIndex) then
				g_Martial_Talent_AllInfoButtons[i]:SetCheck(1)
				g_Martial_Talent_AllInfoSelectButton = nIndex
				Martial_WuYi2_Frame_Part_List2_2_Explain_title:SetText("#cfff263"..g_Martial_TalentId2Name[i])
				Martial_WuYi2_Frame_Part_List2_2_Explain_Text:SetText("#cfff263bí truy«n nghiên t§p ð¥y c¤p hi®u quä Vi: #W#r"..g_Martial_TalentId2Desc[i][g_Martial_Talent_MaxLevel])
			else
				g_Martial_Talent_AllInfoButtons[i]:SetCheck(0)
			end
		end
	else
		if(g_Martial_Talent_AllInfoButtons[nIndex] ~= nil) then
			g_Martial_Talent_AllInfoButtons[nIndex]:SetCheck(1)
		end
	end
end

--che d¤u thiên phú gi¾i thi®u
function Maritial_WuYi_HideAllTalentInfo()
	Martial_WuYi2_Frame_Part_List2_2:Hide()
	Martial_WuYi2_Frame_Part_List3_Button:Show()
	Martial_WuYi2_Frame_Part_List3_Button1:Hide()
	Martial_WuYi2_Frame_Part_List2_1:Show()
	Martial_WuYi2_Frame_Part_List2_1_Explain_Button2:Show()
	Martial_WuYi2_Frame_Part_List2_1_Explain_Button1:Show()
	Martial_WuYi_FenYe2_tishi:Show()
	Martial_WuYi2_Frame_Part_List3_Texttips:Show()
	Martial_WuYi2_Frame_Part_List3_Text:Show()
	Martial_WuYi2_Frame_Part_List3_Help:Show()
end

--ði¬m ðánh phän h°i
function Maritial_WuYi_AllTalentInfoReturnClick()
	if(g_Martial_AllTalentInfoOldLayer == 0) then
		return
	end
	Maritial_WuYi_HideAllTalentInfo()
	g_Martial_TalentCurSelectLayer = g_Martial_AllTalentInfoOldLayer
	g_Martial_TalentCurLayerSelectTalent = g_Martial_AllTalentInfoOldTalent
	g_Martial_AllTalentInfoOldLayer = 0
	g_Martial_AllTalentInfoOldTalent = 0
	Martial_WuYi_TalentRefresh()
end

--ði¬m ðánh xem xét toàn bµ
function Maritial_WuYi_AllTalentInfoViewClick()
	g_Martial_AllTalentInfoOldLayer = g_Martial_TalentCurSelectLayer
	g_Martial_AllTalentInfoOldTalent = g_Martial_TalentCurLayerSelectTalent
	g_Martial_TalentCurSelectLayer = 0
	g_Martial_TalentCurLayerSelectTalent = 0
	Martial_WuYi2_TalentRefreshButtons()
	Maritial_WuYi_ShowAllTalentInfo()
end

--m¾i b¡t ð¥u hoá thiên phú gi¾i thi®u trang m£t
function Maritial_WuYi_InitAllTalentInfo()
	for i=1, g_Martial_MaxTalentID do
		if(g_Martial_AllTalentInfoNameText[i] ~= nil ) then
			g_Martial_AllTalentInfoNameText[i]:SetText(g_Martial_TalentId2Name[i])
		end
	end
end




--thuµc tính thêm gi¶ thành công chuy®n ki®n
function Maritial_WuYi_OnAttrLevelup(nIndex)
	if(nIndex ~= nil and g_MartialFlashTips[nIndex] ~= nil) then
		g_MartialFlashTips[nIndex][1]:Play(true)
		if(g_MartialFlashTips[g_Martial_CurFlash] ~= nil and g_Martial_CurFlash ~= nIndex) then
			g_MartialFlashTips[g_Martial_CurFlash][1]:Play(false)
		end
		g_Martial_CurFlash = nIndex
		KillTimer("Maritial_WuYi_FlashTimer()")
		SetTimer("Maritial_WuYi","Maritial_WuYi_FlashTimer()",5*1000)
                g_Martial_Pos = 0
		return
	else
		if(g_MartialFlashTips[g_Martial_CurFlash] ~= nil ) then
			g_MartialFlashTips[g_Martial_CurFlash][1]:Play(false)
		end
		g_Martial_CurFlash = 0
		return
	end
end

function Maritial_WuYi_FlashTimer()
	Maritial_WuYi_CleanCurFlash()
	KillTimer("Maritial_WuYi_FlashTimer()")
end

function Maritial_WuYi_CleanCurFlash()
	if(g_MartialFlashTips[g_Martial_CurFlash] ~= nil) then
		g_MartialFlashTips[g_Martial_CurFlash][1]:Play(false)
		g_Martial_CurFlash = 0
	end
end

function Martial_WuYi_CleanAllFalsh()
	for i=1,table.getn(g_MartialFlashTips) do
		g_MartialFlashTips[i][1]:Play(false)
	end
end

--võ ý thuµc tính thao tác trø cµt ki¬m tra
function Martial_WuYi_BaseCheck()

	return 1
end
--thêm gi¶
function Martial_WuYi_ClickAddAttr() --??
	if(Martial_WuYi_BaseCheck() ~= 1) then
		return 
	end


	--hay không có cûng ðü võ ý ðªm
	local nRemainPoint = DataPool:GetMaritiaRemainPoint()
	if(nRemainPoint <= 0) then
		PushDebugMessage("#{WYXT_20170803_46}")
		PushDebugMessage("#{WYXT_20170907_372}")
		return
	end
	Martial_WuYi_StopAutoRecycleAttr()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("AddAttr");
		Set_XSCRIPT_ScriptID(g_Martial_WuYi_ScriptId);
		Set_XSCRIPT_Parameter(0,1002)
		Set_XSCRIPT_ParamCount(1)
		SetTimer("Martial_WuYi","Martial_WuYi_TimerProc()", 500)

	Send_XSCRIPT();
end

function Martial_WuYi_RecycleAttrPointClick(nIdx)
	Martial_WuYi_RecycleAttrPoint(nIdx)
end
--ti¬n ði¬m
function Martial_WuYi_RecycleAttrPoint(nIdx)
	--phÕm vi ki¬m tra
	if(nIdx < 0 or nIdx >= g_Martial_WuYi_Max_Martial_Attr_Num) then
		return 0
	end
	if(Martial_WuYi_BaseCheck() ~= 1) then
		return 0
	end
	--ki¬m tra ti«n tài
	if(Player:GetData("MONEY_JZ") + Player:GetData("MONEY") < g_Martial_WuYi_ReclyNeedMoney) then
		PushDebugMessage("#{WYXT_20170907_390}")
		return
	end
	--ki¬m tra ðÕo cø
	local bExist = IsItemExist(g_Martial_WuYi_ReclyItemID)
	local bExist1 = IsItemExist(g_Martial_WuYi_ReclyItemID1)
	if(bExist == 0 and bExist1 == 0) then
		PushDebugMessage("#{WYXT_20170803_50}")
		return 0
	end
	--hay không l¥n thÑ hai xác nh§n
	local bComfirm = Martial_WuYi_Top_xidianqueren:GetCheck()
	if(bComfirm == 1) and ISTips == 1 then
		local strTip = string.format("    #cfff263các hÕ hay không xác ð¸nh tiêu hao #G1#cfff263cái #GTØ Phü Tinh Tuý #cfff263cùng #G#{_EXCHG50000}#cfff263, v¾i #G[%s] #cfff263thuµc tính tiªn hành #Ghoá khí #cfff263? Hoá khí thành công sau, s¨ theo ðã phân ph¯i t¾i #G[%s] #cfff263thuµc tính võ ý ti«m linh trung #Gkh¤u tr× 1 ði¬m #cfff263, cûng #Gmµt l¥n næa phân ph¯i #cfff263t¾i m£t khác thuµc tính giæa. #r    nªu các hÕ xác nh§n tiªn hành #Ghoá khí #cfff263, ði¬m ðánh #Gxác ð¸nh #cfff263cái nút sau có th¬ tiªn hành. Ði¬m ðánh #Ghüy bö #cfff263, t¡c vÑt bö bän thÑ thao tác.",g_Martial_WuYi_ShuXing2Name[nIdx + 1],g_Martial_WuYi_ShuXing2Name[nIdx + 1])
		PushEvent("UI_COMMAND",1000000016,nIdx,strTip,g_Martial_WuYi_YuanbaoPay)
		return 0
	end
	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("RecycleAttrPoint");
		Set_XSCRIPT_ScriptID(g_Martial_WuYi_ScriptId);
		Set_XSCRIPT_Parameter(0,nIdx)
		Set_XSCRIPT_Parameter(1,g_Martial_WuYi_YuanbaoPay)
		Set_XSCRIPT_ParamCount(2)
		SetTimer("Martial_WuYi","Martial_WuYi_TimerProc()", 500)
        CurTime = 1
	Send_XSCRIPT();
	return 1
end

function Martial_WuYi_TimerProc()
	KillTimer("Martial_WuYi_TimerProc()");
	CurTime = 0
end

function Martial_WuYi_SetAutoRecycleAttr(nIndex)
	--phÕm vi ki¬m tra
	if(nIndex < 0 or nIndex >= g_Martial_WuYi_Max_Martial_Attr_Num) then
		return 
	end
	g_Martial_AutoRecycleAttrFlag = true
	g_Martial_AutoRecycleAttrIndex = nIndex
	SetTimer("Martial_WuYi","Maritial_WuYi_StartAutoRecycleAttr()",300)
end

function Maritial_WuYi_StartAutoRecycleAttr()
	if(g_Martial_AutoRecycleAttrFlag == true) then
		if(Martial_WuYi_RecycleAttrPoint(g_Martial_AutoRecycleAttrIndex) == 0) then
			Martial_WuYi_StopAutoRecycleAttr()
		end
		g_Martial_IgoneRecycleClick = true
	end
	KillTimer("Maritial_WuYi_StartAutoRecycleAttr()")
end

function Martial_WuYi_StopAutoRecycleAttr()
	g_Martial_AutoRecycleAttrFlag = false
	g_Martial_AutoRecycleAttrIndex = -1
	g_Martial_IgoneRecycleClick = false
end

function Martial_WuYi_BangZhuClick(nIndex)
	PushEvent("UI_COMMAND",2019032201,nIndex)
end
-- mµt ki®n ti¬n ði¬m
function Martial_WuYi_RecycleAllAttrPoint()
	if(Martial_WuYi_BaseCheck() ~= 1) then
		return
	end
	--l¥n thÑ hai xác nh§n
	local bComfirm = Martial_WuYi_Top_xidianqueren:GetCheck()
	if(bComfirm == 1) then
		local nAllAttrCount = 0
		local attrArray = WuYiAttr
		for i=1,table.getn(g_Martial_WuYi_ShuXingArray) do
			nAllAttrCount = nAllAttrCount + attrArray[i]
		end
		if(nAllAttrCount <= 0 ) then
			PushDebugMessage("#{WYXT_20170803_55}")
			return
		end
		PushEvent("UI_COMMAND",1000000016,g_Martial_WuYi_Max_Martial_Attr_Num,nAllAttrCount)
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "RecycleAllAttrPoint" )
		Set_XSCRIPT_ScriptID( g_Martial_WuYi_ScriptId )
	Send_XSCRIPT()
end
--ðông lÕi kinh nghi®m
function Martial_WuYi_FreezeMartialExp()
	--ki¬m tra võ ý quái s±
	if(nWuYiMonsterNum >= g_Martial_WuYi_Max_Monster_Num) then
		PushDebugMessage("#{WYXT_20170811_180}")
		return
	end
		
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("CoolDownWuYi");
		Set_XSCRIPT_ScriptID(g_Martial_WuYi_ScriptId);
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT();
end
--nµi tÑc tìm v«
function Martial_WuYi_ZhaoHuiClick()
	
	local nMonsterNum = g_Martial_LastDayMonster
	local nMartialLevel = DataPool:GetMaritiaLevel()
	if(nMartialLevel >= g_MartialMaxLevel) then
		PushDebugMessage("#{WYXT_20170907_420}")
		return
	end
	if(nMonsterNum <= 0) then
		PushDebugMessage("#{WYXT_20170907_398}")
		return
	end
	if(nReward == 1) then
		PushDebugMessage("#{WYXT_20170907_397}")
		return
	end
	if(nMartialLevel + 1 <=g_MartialMaxLevel and Player:GetData("LEVEL") < g_Martial_WuYi_LevelLimit[nMartialLevel + 1]) then
		PushDebugMessage(string.format("#HCác hÕ trß¾c m£t c¤p b§c không th¬ nh§n ðßþc nµi tÑc, còn xin trß¾c s¨ vai di­n c¤p b§c tång lên t¾i %s c¤p, lÕi ðªn tiªn hành nên thao tác.",g_Martial_WuYi_LevelLimit[nMartialLevel + 1]))
		return
	end
	PushEvent("UI_COMMAND",2019032102,g_Martial_WuYi_LevelExp[g_MartialMaxLevel],g_Martial_LastDayMonster)
end

--thiên phú thêm gi¶ thao tác
function Maritial_WuYi_LearnTalentClick()
	local layer = g_Martial_TalentCurSelectLayer
	local nId = (layer - 1) * 3 + g_Martial_TalentCurLayerSelectTalent; 
	if(layer < 1 or layer >  g_Martial_MaxTalentLayer) then
		PushDebugMessage("Xin lña ch÷n mµt t¥ng thiên phú")
		return
	end
	if(nId < 0 or nId > g_Martial_MaxTalentID) then
		PushDebugMessage("Xin lña ch÷n mµt cái thiên phú")
		return 
	end
	if(Martial_WuYi_BaseCheck() ~= 1) then
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "LearnTalent" )
		Set_XSCRIPT_ScriptID( g_Martial_WuYi_TalentScriptId )
		Set_XSCRIPT_Parameter(0,layer)
		Set_XSCRIPT_Parameter(1,nId)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

--thiên phú ti¬n ði¬m thao tác
function Maritial_WuYi_RecycleTalentClick()
	local layer = g_Martial_TalentCurSelectLayer
	if(layer < 1 or layer >  g_Martial_MaxTalentLayer) then
		PushDebugMessage("Xin lña ch÷n mµt t¥ng thiên phú")
		return
	end
	if(Martial_WuYi_BaseCheck() ~= 1) then
		return
	end
	local nNeedLevel = g_Martial_TalenLayerNeedLevel[layer]
	local nMartialLevel = DataPool:GetMaritiaLevel()
	local nId1,nLevel = DataPool:GetTalentLevelBylayerID(layer - 1)
	--thiên phú t¥ng hay không giäi khóa
	if(nMartialLevel < nNeedLevel ) then
		local str = "#HCác hÕ chßa nghiên t§p ["..g_Martial_TalentLayer2Name[layer].."] #HTrung bí truy«n, không c¥n tiªn hành quên ði."
		PushDebugMessage(str)
		return
	end
	--hôm nào phú t¥ng hay không H÷c
	if(nLevel <= 0 or nId1 <= 0) then
		local str = "#HCác hÕ chßa nghiên t§p ð® "..layer.." T¥ng võ ý bí truy«n, không th¬ tiªn hành b°i nguyên trùng trí thao tác."
		PushDebugMessage(str)
		return
	end
	--ti«n tài có ðü hay không
	if(Player:GetData("MONEY_JZ") + Player:GetData("MONEY") < 100000) then
		local str = string.format( "#HQuên ði võ ý bí truy«n: [%s] #H, C¥n tiêu hao #{_EXCHG%s}.", g_Martial_TalentLayer2Name[layer],100000)
		PushDebugMessage(str)
		PushDebugMessage("#{WYXT_20170907_273}")
		return
	end
	--toàn bµ ði«u ki®n thông qua l¥n thÑ hai xác nh§n
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "RecycleTalent" )
		Set_XSCRIPT_ScriptID( 900002 )
		Set_XSCRIPT_Parameter(0,layer)
		Set_XSCRIPT_Parameter(1,nId1)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

function Martial_WuYi_Refresh_Page_Button( nLevel)
	--võ h°n
	if ( nLevel < 65 ) then
		Martial_WuYi_Wuhun:Disable()
		Martial_WuYi_Wuhun_tips:Show()
	else
		Martial_WuYi_Wuhun:Enable()
		Martial_WuYi_Wuhun_tips:Hide()
	end
	--tu luy®n
	if ( nLevel < 70 ) then
		Martial_WuYi_Xiulian:Disable()
		Martial_WuYi_Xiulian_tips:Show()
	else
		Martial_WuYi_Xiulian:Enable()
		Martial_WuYi_Xiulian_tips:Hide()
	end
	--bí t¸ch
	if ( nLevel < 75 ) then
		Martial_WuYi_Miji:Disable()
		Martial_WuYi_Miji_tips:Show()

	else
		Martial_WuYi_Miji:Enable()
		Martial_WuYi_Miji_tips:Hide()
	end
	--chân nguyên
	if ( nLevel < 80 ) then
		Martial_WuYi_ZhenYuan:Disable()
		Martial_WuYi_ZhenYuan_tips:Show()
	else
		Martial_WuYi_ZhenYuan:Enable()
		Martial_WuYi_ZhenYuan_tips:Hide()
	end

	--kinh mÕch
	if ( nLevel < 90 ) then
		Martial_WuYi_JingMai:Disable()
		Martial_WuYi_JingMai_tips:Show()
	else
		Martial_WuYi_JingMai:Enable()
		Martial_WuYi_JingMai_tips:Hide()
	end
	if ( nLevel < 85 ) then
		Martial_WuYi_BaoJian:Disable()
		Martial_WuYi_BaoJian_tips:Show()
	else
		Martial_WuYi_BaoJian:Enable()
		Martial_WuYi_BaoJian_tips:Hide()
	end
	--võ ý
	if( nLevel >= 85) then
		Martial_WuYi_WuYi:Enable()
		Martial_WuYi_WuYi_tips:Hide()
	else
		Martial_WuYi_WuYi:Disable()
		Martial_WuYi_WuYi_tips:Show()
	end
	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		Martial_WuYi_ShenDing:Disable()
		Martial_WuYi_ShenDing_tips:Show()
	--	Martial_WuYi_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		Martial_WuYi_ShenDing:Enable()
		Martial_WuYi_ShenDing_tips:Hide()
	end
	--chín tinh th¥n khí DIYkÛ nång
	if (nLevel >= 85) then
		Martial_WuYi_ShenQi:Enable()
		Martial_WuYi_ShenQi_tips:Hide()
	else
		Martial_WuYi_ShenQi:Disable()
		Martial_WuYi_ShenQi_tips:Show()
	end
		--hi®p ¤n
	if ( nLevel < 85 ) then
		Martial_WuYi_JunXian:Disable()
		Martial_WuYi_JunXian_tips:Show()
	else
		Martial_WuYi_JunXian:Enable()
		Martial_WuYi_JunXian_tips:Hide()
	end
	
end

function Martial_WuYi_SelfEquip_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = OpenEquip(1);
	Martial_WuYi_Frame_OnHiden()
end

function Martial_WuYi_SelfData_Switch()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = SystemSetup:OpenPrivatePage("self");
	Martial_WuYi_Frame_OnHiden()
end
function Martial_WuYi_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	OpenInfantLayout()
	Martial_WuYi_Frame_OnHiden()
end


function Martial_WuYi_Pet_Switch()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = TogglePetPage();
	Martial_WuYi_Frame_OnHiden()
end

function Martial_WuYi_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
	this:Hide()
end

function Martial_WuYi_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

function Martial_WuYi_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

function Martial_WuYi_Xiulian_Switch()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	XiuLianPage();
		this:Hide()
end

function Martial_WuYi_OpenBaoJian()
	local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();
end

function Martial_WuYi_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetData("LEVEL") < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();

end

function Martial_WuYi_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

function Martial_WuYi_OpenWuYi()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	local nLevel = Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("Chßa m· ra võ ý h® th¯ng")
		return
	end
	OpenWuyiLayout()
	Martial_WuYi_Frame_OnHiden()
end

function Martial_WuYi_ShenDing_Switch()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	local nLevel = Player:GetData("LEVEL")
	if nLevel < 85 then
		return
	end
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

function Martial_WuYi_OpenShenQi()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	local nLevel = Player:GetData("LEVEL")
	if nLevel < 85 then
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

function Martial_WuYi_Armor_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end

function Martial_WuYi_OtherInfo_Switch()
	Variable:SetVariable("SelfUnionPos", Martial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = OtherInfoPage();
	Martial_WuYi_Frame_OnHiden()
end

function Martial_WuYi_Confirm_Clicked() 
	g_Martial_WuYi_YuanbaoPay = Martial_WuYi_Top_yuanbaoqueren:GetCheck();
end

--xem xét -võ ý m£t biên
--modify 2019-8-12 17: 51: 00  Tiêu Dao TØ
local g_OtherMartial_WuYi_Frame_UnifiedXPosition
local g_OtherMartial_WuYi_Frame_UnifiedYPosition
--này cùng v¾i s¯ hi®u lý MAX_OtherMartial_ATTR_NUM bäo trì nh¤t trí
local g_OtherMartial_WuYi_Max_OtherMartial_Attr_Num = 15

local g_OtherMartial_WuYi_ShuXingArray  = {}
-- local g_OtherMartial_WuYi_ShuXingJingTong = {}

--trß¾c m£t phân trang id
local g_OtherMartial_WuYi_CurFenYe = 0

local g_OtherMartial_WuYi_JingTongMaxIndex = 3
-- local g_OtherMartial_WuYi_JingTongText = {}
local g_OtherMartial_WuYi_JingTongLevelText = {}

--t×ng thuµc tính ði¬m gia tång thuµc tính giá tr¸, l¤y ph¯i trí bi¬u Vi chu¦n (ph¯i trí bi¬u l¤y 0 b¡t ð¥u, n½i này chúng ta theo 1 b¡t ð¥u)
local g_OtherMartial_WuYi_ShuXingLevelPoint = {}
--thuµc tính indexð¯i Ñng tên  l¤y ph¯i trí bi¬u Vi chu¦n
--võ ý kinh nghi®m c¤p b§c bi¬u
local g_OtherMartial_WuYi_LevelExp = {}
local g_OtherMartial_WuYi_LevelAttrPoint = {}
local g_OtherMartial_WuYi_LevelTalentPoint = {}
local g_OtherMartial_WuYi_LevelLimit = {}
local g_OtherMartial_WuYi_ShuXingToolTips = {}

--võ ý thiên phú
local g_OtherMartial_MaxTalentLayer = 5
--thiên phú IDcñc ðÕi, ð÷c bi¬u
local g_OtherMartial_MaxTalentID = 0
--thiên phú tên cùng miêu tä, ð÷c bi¬u
local g_OtherMartial_TalentId2Name = {}
local g_OtherMartial_TalentId2Desc = {}
local g_OtherMartial_TalenLayerNeedLevel = {}
local g_OtherMartial_TalentLayerButtons = {}
local g_OtherMartial_TalentSelectButtons = {}
--trß¾c m£t lña ch÷n thiên phú t¥ng
local g_OtherMartial_TalentCurSelectLayer = 0
--trß¾c m£t thiên phú t¥ng lña ch÷n thiên phú
local g_OtherMartial_TalentCurLayerSelectTalent = 0
--m²i t¥ng thiên phú s¯ lßþng
local g_OtherMartial_LayerTalentNum = 3

--t×ng thuµc tính ði¬m gia tång thuµc tính giá tr¸, l¤y ph¯i trí bi¬u Vi chu¦n (ph¯i trí bi¬u l¤y 0 b¡t ð¥u, n½i này chúng ta theo 1 b¡t ð¥u)
local g_OtherMartial_WuYi_ShuXingLevelPoint = 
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
local g_TargetWuyiData = {}
--thuµc tính indexð¯i Ñng tên  l¤y ph¯i trí bi¬u Vi chu¦n
local g_OtherMartial_WuYi_ShuXing2Name = 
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
local WY_Lev,WY_1,WY_2,WY_3,WY_4,WY_5,WY_a,WY_b,WY_c = 0,0,0,0,0,0,0,0,0
local WuYiAttr = {}

local g_OtherMartial_TalentButtons = {}
local g_OtherMartial_Rigth_ShuxingText = {}

local g_OtherMartial_AllTalentInfoOldLayer = 0
local g_OtherMartial_AllTalentInfoOldTalent = 0
local g_OtherMartial_TalentLayer2Name = 
{
	[1] = 		   "#{WYXT_20170906_264}",
	[2] =          "#{WYXT_20170906_265}",
	[3] =          "#{WYXT_20170906_266}",
	[4] =          "#{WYXT_20170906_267}",
	[5] =          "#{WYXT_20170906_268}",
}

local g_OtherMartialMaxLevel = 150

local g_OtherTalent_Driving_SkillBegin = 3588

local g_OtherMartial_Talent_Image = {}
local g_OtherMartial_Talent_LayerIdButton = {}
local g_OtherMartial_Talent_MaxLevel = 10

local g_OtherMartial_CareObjId = -1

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

local TianFuData = {
{1,"Võ Ý ·Phá Thª",183,20000,42765,42766,42767,42768,42769,42770,42771,42772,42773,42774,"Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G2%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G1%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G4%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G2%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G6%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G3%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G8%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G4%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G10%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G5%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G12%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G6%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G14%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G7%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G16%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G8%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G18%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G9%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® gây ra phá thª trÕng thái, khiªn tñ thân hi¬u ý công kích gia tång #G20%#W, Tñ thân hi¬u ý phòng ngñ r½i ch§m lÕi #G10%#W, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 20 giây chï có th¬ gây ra mµt l¥n."},
{2,"Võ Ý ·Thiên Quân",183,10000,10,20,30,40,50,60,70,80,90,100,"Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G1%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G2%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G3%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G4%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G5%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G6%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G7%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G8%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G9%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n.","Khi t¤n công có #G10%#WtÖ l® khiªn l¥n này công kích tÕo thành thß½ng t±n gia tång #G10%#W. #r#GThØ bí truy«n hi®u quä m²i 10 giây chï có th¬ gây ra mµt l¥n."},
{3,"Võ Ý ·Kim Thang",183,-1,20,40,60,80,100,120,140,160,180,200,"Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G2%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G4%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G6%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G8%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G10%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G12%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G14%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G16%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G18%#W.","Ðã b¸ bÕo ðánh khi, có #G20%#WtÖ l® khiªn l¥n này ðã b¸ thß½ng t±n r½i ch§m lÕi #G20%#W."},
{4,"Võ Ý ·B¤t BÕi",184,300000,50,100,150,200,250,300,350,400,450,500,"Ðã b¸ mµt kích trí m®nh khi, có #G5%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G10%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G15%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G20%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G25%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G30%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G35%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G40%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G45%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ mµt kích trí m®nh khi, có #G50%#WtÖ l® tránh cho l¥n này tØ vong, ð°ng th¶i s¨ huyªt lßþng tr¸ li®u t¾i #G10000 ði¬m #W. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{5,"Võ Ý ·B¤t Quy",184,300000,42683,42684,42685,42686,42687,42688,42689,42690,42691,42692,"Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G1%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G2%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G3%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G4%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G5%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G6%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G7%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G8%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G9%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t quy trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G10%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{6,"Võ Ý ·B¤t Khu¤t",184,300000,42693,42694,42695,42696,42697,42698,42699,42700,42701,42702,"Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G1%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G2%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G3%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G4%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G5%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G6%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G7%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G8%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G9%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðß½ng tñ thân huyªt lßþng th¤p h½n #G30%#Wthä ðã b¸ thß½ng t±n khi, có #G10%#WtÖ l® gây ra b¤t khu¤t trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G10%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{7,"Võ Ý ·Huyªt Sát",207,300000,42672,42673,42674,42675,42676,42677,42678,42679,42680,42681,"Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G1%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G2%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G3%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G4%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G5%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G6%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G7%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G8%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G9%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra huyªt Sát trÕng thái, khiªn tñ thân công kích tÕo thành thß½ng t±n gia tång #G10%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{8,"Võ Ý ·ÐoÕt M®nh",207,300000,42703,42704,42705,42706,42707,42708,42709,42710,42711,42712,"Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G1#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G2#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G3#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G4#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G6#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G7#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G8#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G9#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra ðoÕt m®nh trÕng thái, m²i giây h°i phøc Huyªt Thßþng HÕn #G1%#Whuyªt lßþng, liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{9,"Võ Ý ·Xâm Lßþc",207,300000,42714,42715,42716,42717,42718,42719,42720,42721,42722,42723,"Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G5%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G10%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G15%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G20%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G25%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G30%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G35%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G40%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G45%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðánh chªt mµt cái l¸ch sØ cao nh¤t trang b¸ cho ði¬m không thua kém tñ thân #G40%#Wngß¶i ch½i khi, gây ra xâm lßþc trÕng thái, ð« cao tñ thân di ðµng t¯c ðµ #G50%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{10,"Võ Ý ·Thü Tâm",208,300000,20,40,60,80,100,120,140,160,180,200,"Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G2%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G4%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G6%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G8%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G10%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G12%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G14%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G16%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G18%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G20%#WtÖ l® gây ra thü tâm trÕng thái, khiªn tñ thân khä mi­n d¸ch #G1#WthÑ tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä (Trùng Lâu hi®u quä không th¬ änh hß·ng), liên tøc #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{11,"Võ Ý ·Khuy Nhiên",208,300000,42725,42726,42727,42728,42729,42730,42731,42732,42733,42734,"Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G1%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G2%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G3%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G4%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G5%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G6%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G7%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G8%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G9%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Ðã b¸ liên tøc th¶i gian vßþt qua #G3#Wgiây tän công, phong ¤n, Th¤t Minh, Tê Li®t, Phong Huy®t ho£c Ña mãng Tri«n Thân hi®u quä khi, có #G33%#WtÖ l® gây ra lù lù trÕng thái, khiªn tñ thân ðã b¸ thß½ng t±n r½i ch§m lÕi #G10%#W, Liên tøc #G5#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
{12,"Võ Ý ·Thông Minh",208,300000,2000,4000,6000,8000,10000,12000,14000,16000,18000,20000,"Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G2#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G4#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G6#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G8#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G10#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G12#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G14#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G16#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G18#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n.","Môn phái thÑ tám bän tâm pháp trung kh¯ng chª kÛ nång M®nh Trung møc tiêu khi, có #G30%#WtÖ l® khiªn thØ kÛ nång th¶i gian phøc h°i r½i ch§m lÕi #G20#Wgiây. #r#GThØ bí truy«n hi®u quä m²i 300 giây chï có th¬ gây ra mµt l¥n."},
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


local g_OtherMartial_Talent_Id2IamgesetName = 
{
	[1] = 		   "set:MartialWuYi03 image:poshi",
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
--===============================================
-- OnLoad()
--===============================================
function OtherMartial_WuYi_PreLoad()

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("UI_COMMAND")

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	
	this:RegisterEvent("TOGLE_OTHERMARTIAL_PAGE")
	
	this:RegisterEvent("MARTAIL_OTHER_UPDATE")
	
	this:RegisterEvent("TALENT_OTHER_UPDATE")
	
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	

end

function OtherMartial_WuYi_OnLoad()
	--t×ng indexbi¬u hi®n cái gì thuµc tính li«n l¤y n½i này m¾i b¡t ð¥u hoá ðªn quyªt ð¸nh
	g_OtherMartial_WuYi_ShuXingArray[1] = OtherMartial_WuYi_List1_shuxing_xue_Text
	g_OtherMartial_WuYi_ShuXingArray[2] = OtherMartial_WuYi_List1_shuxing_binggong_Text
	g_OtherMartial_WuYi_ShuXingArray[3] = OtherMartial_WuYi_List1_shuxing_huogong_Text
	g_OtherMartial_WuYi_ShuXingArray[4] = OtherMartial_WuYi_List1_shuxing_xuangong_Text
	g_OtherMartial_WuYi_ShuXingArray[5] = OtherMartial_WuYi_List1_shuxing_dugong_Text
	g_OtherMartial_WuYi_ShuXingArray[6] = OtherMartial_WuYi_List1_shuxing_mingzhong_Text
	g_OtherMartial_WuYi_ShuXingArray[7] = OtherMartial_WuYi_List1_shuxing_shanbi_Text
	g_OtherMartial_WuYi_ShuXingArray[8] = OtherMartial_WuYi_List1_shuxing_chuancishanghai_Text
	g_OtherMartial_WuYi_ShuXingArray[9] = OtherMartial_WuYi_List1_shuxing_chuancijianmian_Text
	
	g_OtherMartial_WuYi_ShuXingToolTips[1] = OtherMartial_WuYi_List1_shuxing_xue_bk
	g_OtherMartial_WuYi_ShuXingToolTips[2] = OtherMartial_WuYi_List1_shuxing_binggong_bk
	g_OtherMartial_WuYi_ShuXingToolTips[3] = OtherMartial_WuYi_List1_shuxing_huogong_bk
	g_OtherMartial_WuYi_ShuXingToolTips[4] = OtherMartial_WuYi_List1_shuxing_xuangong_bk
	g_OtherMartial_WuYi_ShuXingToolTips[5] = OtherMartial_WuYi_List1_shuxing_dugong_bk
	g_OtherMartial_WuYi_ShuXingToolTips[6] = OtherMartial_WuYi_List1_shuxing_mingzhong_bk
	g_OtherMartial_WuYi_ShuXingToolTips[7] = OtherMartial_WuYi_List1_shuxing_shanbi_bk
	g_OtherMartial_WuYi_ShuXingToolTips[8] = OtherMartial_WuYi_List1_shuxing_chuancishanghai_bk
	g_OtherMartial_WuYi_ShuXingToolTips[9] = OtherMartial_WuYi_List1_shuxing_chuancijianmian_bk
	
	g_OtherMartial_Rigth_ShuxingText[1] = OtherMartial_WuYi_List2_shuju_1_1
	g_OtherMartial_Rigth_ShuxingText[2] = OtherMartial_WuYi_List2_shuju_2_1
	g_OtherMartial_Rigth_ShuxingText[3] = OtherMartial_WuYi_List2_shuju_3_1
	g_OtherMartial_Rigth_ShuxingText[4] = OtherMartial_WuYi_List2_shuju_4_1
	g_OtherMartial_Rigth_ShuxingText[5] = OtherMartial_WuYi_List2_shuju_5_1
	g_OtherMartial_Rigth_ShuxingText[6] = OtherMartial_WuYi_List2_shuju_6_1
	g_OtherMartial_Rigth_ShuxingText[7] = OtherMartial_WuYi_List2_shuju_7_1
	g_OtherMartial_Rigth_ShuxingText[8] = OtherMartial_WuYi_List2_shuju_8_1
	g_OtherMartial_Rigth_ShuxingText[9] = OtherMartial_WuYi_List2_shuju_9_1
	
	-- g_OtherMartial_Rigth_ShuxingText1[1] = OtherMartial_WuYi_List2_shuju_1_2
	-- g_OtherMartial_Rigth_ShuxingText1[2] = OtherMartial_WuYi_List2_shuju_2_2
	-- g_OtherMartial_Rigth_ShuxingText1[3] = OtherMartial_WuYi_List2_shuju_3_2
	-- g_OtherMartial_Rigth_ShuxingText1[4] = OtherMartial_WuYi_List2_shuju_4_2
	-- g_OtherMartial_Rigth_ShuxingText1[5] = OtherMartial_WuYi_List2_shuju_5_2
	-- g_OtherMartial_Rigth_ShuxingText1[6] = OtherMartial_WuYi_List2_shuju_6_2
	-- g_OtherMartial_Rigth_ShuxingText1[7] = OtherMartial_WuYi_List2_shuju_7_2
	-- g_OtherMartial_Rigth_ShuxingText1[8] = OtherMartial_WuYi_List2_shuju_8_2
	-- g_OtherMartial_Rigth_ShuxingText1[9] = OtherMartial_WuYi_List2_shuju_9_2	
	
	-- g_OtherMartial_Rigth_ShuxingText2[1] = OtherMartial_WuYi_List2_shuju_1_2
	-- g_OtherMartial_Rigth_ShuxingText2[2] = OtherMartial_WuYi_List2_shuju_2_2
	-- g_OtherMartial_Rigth_ShuxingText2[3] = OtherMartial_WuYi_List2_shuju_3_2
	-- g_OtherMartial_Rigth_ShuxingText2[4] = OtherMartial_WuYi_List2_shuju_4_2
	-- g_OtherMartial_Rigth_ShuxingText2[5] = OtherMartial_WuYi_List2_shuju_5_2
	-- g_OtherMartial_Rigth_ShuxingText2[6] = OtherMartial_WuYi_List2_shuju_6_2
	-- g_OtherMartial_Rigth_ShuxingText2[7] = OtherMartial_WuYi_List2_shuju_7_2
	-- g_OtherMartial_Rigth_ShuxingText2[8] = OtherMartial_WuYi_List2_shuju_8_2
	-- g_OtherMartial_Rigth_ShuxingText2[9] = OtherMartial_WuYi_List2_shuju_9_2
	
	
	
	-- g_OtherMartial_WuYi_JingTongText = 
	-- {
		-- [1] = OtherMartial_WuYi_List2_shuju_10,
		-- [2] = OtherMartial_WuYi_List2_shuju_11,
		-- [3] = OtherMartial_WuYi_List2_shuju_12,
	-- }
	g_OtherMartial_WuYi_JingTongLevelText = 
	{
		[1] = OtherMartial_WuYi_List2_shuju_10_1,
		[2] = OtherMartial_WuYi_List2_shuju_11_1,
		[3] = OtherMartial_WuYi_List2_shuju_12_1,
	}
	
	-- g_OtherMartial_WuYi_ShuXingJingTong = 
	-- {
		-- [1] = {OtherMartial_WuYi_List1_shuxing_xue_jing,OtherMartial_WuYi_List2_shuju_1_jing},
		-- [2] = {OtherMartial_WuYi_List1_shuxing_binggong_jing,OtherMartial_WuYi_List2_shuju_2_jing},
		-- [3] = {OtherMartial_WuYi_List1_shuxing_huogong_jing,OtherMartial_WuYi_List2_shuju_3_jing},
		-- [4] = {OtherMartial_WuYi_List1_shuxing_xuangong_jing,OtherMartial_WuYi_List2_shuju_4_jing},
		-- [5] = {OtherMartial_WuYi_List1_shuxing_dugong_jing,OtherMartial_WuYi_List2_shuju_5_jing},
		-- [6] = {OtherMartial_WuYi_List1_shuxing_mingzhong_jing,OtherMartial_WuYi_List2_shuju_6_jing},
		-- [7] = {OtherMartial_WuYi_List1_shuxing_shanbi_jing,OtherMartial_WuYi_List2_shuju_7_jing},
		-- [8] = {OtherMartial_WuYi_List1_shuxing_chuancishanghai_jing,OtherMartial_WuYi_List2_shuju_8_jing},
		-- [9] = {OtherMartial_WuYi_List1_shuxing_chuancijianmian_jing,OtherMartial_WuYi_List2_shuju_9_jing},
	-- }


	g_OtherMartial_TalentButtons = 
	{
		[1] = {
			win = OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level1_1,
			btntext = OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level1_Text1,
			selectText = OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level2_Text1,
			selectWin = OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level2_1,
			levelText = OtherMartial_WuYi2_Frame_Part_List2_1_level1,
		},
		[2] = {
			win = OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level1_2,
			btntext = OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level1_Text2,
			selectText = OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level2_Text2,
			selectWin = OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level2_2,
			levelText = OtherMartial_WuYi2_Frame_Part_List2_1_level2,
		},
		[3] = {
			win = OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level1_3,
			btntext = OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level1_Text3,
			selectText = OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level2_Text3,
			selectWin = OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level2_3,
			levelText = OtherMartial_WuYi2_Frame_Part_List2_1_level3,
		},
	}
	
	g_OtherMartial_TalentLayerButtons[1] = 
	{
		btn   			= OtherMartial_WuYi2_Frame_Part_List1_Button1,
		text  			= OtherMartial_WuYi2_Frame_Part_List1_Button1_Text2,
		talentPonint 	= OtherMartial_WuYi2_Frame_Part_List1_Button1_Text4,
		lock = OtherMartial_WuYi2_Frame_Part_List1_Lock6,
		lockhui = OtherMartial_WuYi2_Frame_Part_List1_LockHui6,
	}
	g_OtherMartial_TalentLayerButtons[2] = 
	{
		btn   			= OtherMartial_WuYi2_Frame_Part_List1_Button2,
		text  			= OtherMartial_WuYi2_Frame_Part_List1_Button2_Text2,
		talentPonint 	= OtherMartial_WuYi2_Frame_Part_List1_Button2_Text4,
		lock = OtherMartial_WuYi2_Frame_Part_List1_Lock7,
		lockhui = OtherMartial_WuYi2_Frame_Part_List1_LockHui7,
	}
	g_OtherMartial_TalentLayerButtons[3] = 
	{
		btn   			= OtherMartial_WuYi2_Frame_Part_List1_Button3,
		text  			= OtherMartial_WuYi2_Frame_Part_List1_Button3_Text2,
		talentPonint 	= OtherMartial_WuYi2_Frame_Part_List1_Button3_Text4,
		lock = OtherMartial_WuYi2_Frame_Part_List1_Lock8,
		lockhui = OtherMartial_WuYi2_Frame_Part_List1_LockHui8,
	}
	g_OtherMartial_TalentLayerButtons[4] = 
	{
		btn   			= OtherMartial_WuYi2_Frame_Part_List1_Button4,
		text  			= OtherMartial_WuYi2_Frame_Part_List1_Button4_Text2,
		talentPonint 	= OtherMartial_WuYi2_Frame_Part_List1_Button4_Text4,
		lock = OtherMartial_WuYi2_Frame_Part_List1_Lock9,
		lockhui = OtherMartial_WuYi2_Frame_Part_List1_LockHui9,
	}
	g_OtherMartial_TalentLayerButtons[5] = 
	{
		btn   			= OtherMartial_WuYi2_Frame_Part_List1_Button5,
		text  			= OtherMartial_WuYi2_Frame_Part_List1_Button5_Text2,
		talentPonint 	= OtherMartial_WuYi2_Frame_Part_List1_Button5_Text4,
		lock = OtherMartial_WuYi2_Frame_Part_List1_Lock10,
		lockhui = OtherMartial_WuYi2_Frame_Part_List1_LockHui10,
	}
	
	g_OtherMartial_TalentSelectButtons[1] =
	{
		btn 			= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button1,
		text 			= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button1_Text2,
		talentPonint 	= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button1_Text4,
		lock = OtherMartial_WuYi2_Frame_Part_List1_Lock1,
		lockhui = OtherMartial_WuYi2_Frame_Part_List1_LockHui1,
	}
	g_OtherMartial_TalentSelectButtons[2] =
	{
		btn 			= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button2,
		text 			= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button2_Text2,
		talentPonint 	= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button2_Text4,
		lock = OtherMartial_WuYi2_Frame_Part_List1_Lock2,
		lockhui = OtherMartial_WuYi2_Frame_Part_List1_LockHui2,
	}
	g_OtherMartial_TalentSelectButtons[3] =
	{
		btn 			= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button3,
		text 			= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button3_Text2,
		talentPonint 	= OtherMartial_WuYi2_Frame_Part_List1_Selected_Text4,
		lock = OtherMartial_WuYi2_Frame_Part_List1_Lock3,
		lockhui = OtherMartial_WuYi2_Frame_Part_List1_LockHui3,
	}
	g_OtherMartial_TalentSelectButtons[4] =
	{
		btn 			= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button4,
		text 			= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button4_Text2,
		talentPonint 	= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button4_Text4,
		lock = OtherMartial_WuYi2_Frame_Part_List1_Lock4,
		lockhui = OtherMartial_WuYi2_Frame_Part_List1_LockHui4,
	}
	g_OtherMartial_TalentSelectButtons[5] =
	{
		btn 			= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button5,
		text 			= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button5_Text2,
		talentPonint 	= OtherMartial_WuYi2_Frame_Part_List1_Selected_Button5_Text4,
		lock = OtherMartial_WuYi2_Frame_Part_List1_Lock5,
		lockhui = OtherMartial_WuYi2_Frame_Part_List1_LockHui5,
	}
	
	g_OtherMartial_Talent_Image = 
	{
		[1] = {OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level2_Image1,OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level1_Image1,OtherMartial_WuYi2_Frame_Part_List2_1_Top_SkillImage1},
		[2] = {OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level2_Image2,OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level1_Image2,OtherMartial_WuYi2_Frame_Part_List2_1_Top_SkillImage2},
		[3] = {OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level2_Image3,OtherMartial_WuYi2_Frame_Part_List2_1_Top_Level1_Image3,OtherMartial_WuYi2_Frame_Part_List2_1_Top_SkillImage3},
	}
	
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_OtherMartial_WuYi_Frame_UnifiedXPosition	= OtherMartial_WuYi_Frame : GetProperty("UnifiedXPosition");
	g_OtherMartial_WuYi_Frame_UnifiedYPosition	= OtherMartial_WuYi_Frame : GetProperty("UnifiedYPosition");

	OtherMartial_WuYi_LoadWuYiAttrInfo()
	OtherMartial_WuYi_LoadWuYiLevelInfo()
	OtherMartial_WuYi_LoadTalentInfo()
	OtherMartial_WuYi_LoadTalentDescInfo()

end
--===============================================
-- OnEvent()
--===============================================
function OtherMartial_WuYi_OnEvent(event)

	if (event == "UI_COMMAND" and tonumber(arg0) == 2019012005) then
		local selfUnionPos = Variable:GetVariable("OtherUnionPos");
		if(selfUnionPos ~= nil) then
			OtherMartial_WuYi_Frame:SetProperty("UnifiedPosition", selfUnionPos);
			g_OtherMartial_WuYi_Frame_UnifiedXPosition	= OtherMartial_WuYi_Frame : GetProperty("UnifiedXPosition");
			g_OtherMartial_WuYi_Frame_UnifiedYPosition	= OtherMartial_WuYi_Frame : GetProperty("UnifiedYPosition");
		end
		OtherMartial_WuYi_WuYi:SetCheck(1)
		OtherMartial_WuYi_SwitchPage(1)
	elseif(event == "MARTAIL_OTHER_UPDATE") then
		if(this:IsVisible() and g_OtherMartial_WuYi_CurFenYe == 1) then
			OtherMartial_WuYi_Refresh()
		end
	elseif(event == "TALENT_OTHER_UPDATE") then
		if(this:IsVisible() and g_OtherMartial_WuYi_CurFenYe == 2) then
			OtherMartial_WuYi_TalentRefresh()
		end
	elseif( event == "HIDE_ON_SCENE_TRANSED") then
		OtherMartial_WuYi_Frame_OnHiden();
		return;
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		OtherMartial_WuYi_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		OtherMartial_WuYi_Frame_On_ResetPos()
	elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= g_OtherMartial_CareObjId) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1=="destroy") then
			OtherMartial_WuYi_Frame_OnHiden()
		end
	end
end

--===============================================
-- OnHiden
--===============================================
function OtherMartial_WuYi_Frame_OnHiden()
	if(g_OtherMartial_CareObjId ~= nil and g_OtherMartial_CareObjId ~= -1) then
		this:CareObject(g_OtherMartial_CareObjId, 0, "OtherMartial_WuYi");
	end
	this:Hide()
end


--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function OtherMartial_WuYi_Frame_On_ResetPos()

	OtherMartial_WuYi_Frame : SetProperty("UnifiedXPosition", g_OtherMartial_WuYi_Frame_UnifiedXPosition);
	OtherMartial_WuYi_Frame : SetProperty("UnifiedYPosition", g_OtherMartial_WuYi_Frame_UnifiedYPosition);

end
function OtherMartial_WuYi_OnMoved()
	return
end

function OtherMartial_WuYi_SwitchPage(nIndex)
	
	OtherMartial_WuYi_Frame_Part:Hide()
	OtherMartial_WuYi2_Frame_Part:Hide()
	if(1 == nIndex) then --?????
		OtherMartial_WuYi_Refresh()
		OtherMartial_WuYi_Frame_Part:Show()
		OtherMartial_WuYi_FenYe1:SetCheck(1)
		OtherMartial_WuYi_FenYe2:SetCheck(0)
		g_OtherMartial_WuYi_CurFenYe = 1
	elseif(2 == nIndex) then
		OtherMartial_WuYi2_Frame_Part:Show()
		OtherMartial_WuYi_FenYe1:SetCheck(0)
		OtherMartial_WuYi_FenYe2:SetCheck(1)
		g_OtherMartial_WuYi_CurFenYe = 2
		--cam ch¸u lña ch÷n ngß¶i thÑ nh¤t
		if(g_OtherMartial_TalentCurSelectLayer == 0) then
			OtherMartial_WuYi_TalentFenYeSwitch(1)
		else
			OtherMartial_WuYi_TalentRefresh()
		end
	end
	this:Show()
end

function OtherMartial_WuYi_CloseFunction()
	OtherMartial_WuYi_Frame_OnHiden()
end
--näy sinh cái m¾i võ ý m£t biên
function OtherMartial_WuYi_Refresh()
	
	OtherMartial_WuYi_RefreshShuXingDian()

	--OtherMartial_WuYi_RefreshJingTong()
end
--thêm täi võ ý thuµc tính ph¯i trí
function OtherMartial_WuYi_LoadWuYiAttrInfo()
	local data = WuYiShuXing
	if(data ~= nil) then
		g_OtherMartial_WuYi_ShuXing2Name = {}
		g_OtherMartial_WuYi_ShuXingLevelPoint = {}
	end
	for i,v in ipairs(data) do
		g_OtherMartial_WuYi_ShuXing2Name[v[1] + 1] = v[2];
		g_OtherMartial_WuYi_ShuXingLevelPoint[v[1] + 1] = v[3];
	end
end

--thêm täi thiên phú ph¯i trí
function OtherMartial_WuYi_LoadTalentInfo()
	local data = TianFuData
	if(data ~= nil) then
		g_OtherMartial_TalentIdInfo = {}
	end
	for i,v in ipairs(data) do
		g_OtherMartial_TalentId2Name[v[1]] = v[2]
        g_OtherMartial_TalentId2Desc[v[1]] = {v[15],v[16],v[17],v[18],v[19],v[20],v[21],v[22],v[23],v[24]}
		if(g_OtherMartial_MaxTalentID < v[1] ) then
			g_OtherMartial_MaxTalentID = v[1]
		end
	end
end
--thêm täi võ ý c¤p b§c ph¯i trí
function OtherMartial_WuYi_LoadWuYiLevelInfo()
	local data = WuYiExplev
	if(data ~= nil) then
		g_OtherMartial_WuYi_LevelExp = {}
		g_OtherMartial_TalenLayerNeedLevel = {}
		g_OtherMartial_WuYi_LevelAttrPoint = {}
		g_OtherMartial_WuYi_LevelTalentPoint = {}
		g_OtherMartial_WuYi_LevelLimit = {}
	end
	for i,v in ipairs(data) do
		local nLayer = v[5]
		g_OtherMartial_WuYi_LevelExp[v[1]] = v[2]
		g_OtherMartial_WuYi_LevelAttrPoint[v[1]] = v[3]
		g_OtherMartial_WuYi_LevelTalentPoint[v[1]] = v[4]
		g_OtherMartial_WuYi_LevelLimit[v[1]] = v[6]
 		if(nLayer ~= 0 and (g_OtherMartial_TalenLayerNeedLevel[nLayer] == nil or g_OtherMartial_TalenLayerNeedLevel[nLayer] > v[1])) then
			g_OtherMartial_TalenLayerNeedLevel[nLayer] = v[1]
		end
	end
end

--thêm täi thiên phú miêu tä
function OtherMartial_WuYi_LoadTalentDescInfo()
end

--näy sinh cái m¾i võ ý thuµc tính m£t biên thuµc tính ði¬m bi¬u hi®n
function OtherMartial_WuYi_RefreshShuXingDian()
	local WuYiAttrPoint = {300.0,3.0,3.0,3.0,3.0,100.0,80.0,3.0,3.0}
	

	WuYiAttr[1] = DataPool:GetTgrMaritiaAttrs(1)
	WuYiAttr[2] = DataPool:GetTgrMaritiaAttrs(2)
	WuYiAttr[3] = DataPool:GetTgrMaritiaAttrs(3)
	WuYiAttr[4] = DataPool:GetTgrMaritiaAttrs(4)
	WuYiAttr[5] = DataPool:GetTgrMaritiaAttrs(5)
	WuYiAttr[6] = DataPool:GetTgrMaritiaAttrs(6)
	WuYiAttr[7] = DataPool:GetTgrMaritiaAttrs(7)
	WuYiAttr[8] = DataPool:GetTgrMaritiaAttrs(8)
	WuYiAttr[9] = DataPool:GetTgrMaritiaAttrs(9)

	for i = 1,table.getn(g_OtherMartial_WuYi_ShuXingArray) do

		local str1 = "#cff7f27"..WuYiAttr[i].."Ði¬m"
		local str1_1 = "#cfff263+"..math.floor(WuYiAttr[i]*WuYiAttrPoint[i])

		g_OtherMartial_WuYi_ShuXingArray[i]:SetText(str1)

		if(g_OtherMartial_Rigth_ShuxingText[i] ~= nil) then
			g_OtherMartial_Rigth_ShuxingText[i]:SetText(str1_1)
		end
		if(g_OtherMartial_WuYi_ShuXingToolTips[i] ~= nil) then
			g_OtherMartial_WuYi_ShuXingToolTips[i]:SetToolTip("M²i phân ph¯i 1 ði¬m võ ý ti«m linh t¾i ["..g_OtherMartial_WuYi_ShuXing2Name[i].."] thuµc tính, ["..g_OtherMartial_WuYi_ShuXing2Name[i].."] thuµc tính s¨ gia tång "..WuYiAttrPoint[i]..".")
		end
	end
	local nLevel = DataPool:GetTgrMaritiaLevel()
	OtherMartial_WuYi_List2_part2_text:SetText("#cfff263võ ý c¤p b§c: #G"..nLevel.."#cfff263")
end
--näy sinh cái m¾i tinh thông bi¬u hi®n d¤u hi®u
function OtherMartial_WuYi_RefreshJingTong()
	-- for i = 1, table.getn(g_OtherMartial_WuYi_ShuXingJingTong) do
		-- g_OtherMartial_WuYi_ShuXingJingTong[i][1]:Hide()
		-- g_OtherMartial_WuYi_ShuXingJingTong[i][2]:Hide()
	-- end
	for i = 1, g_OtherMartial_WuYi_JingTongMaxIndex do
		local nId,nLevel = MaritialSys:GetMartialAdvanceByIndex(i - 1,"other")
		if(nLevel > 0 ) then
			-- g_OtherMartial_WuYi_ShuXingJingTong[nId + 1][1]:Show()
			-- g_OtherMartial_WuYi_ShuXingJingTong[nId + 1][2]:Show()
			local present = MaritialSys:GetMartialAdvancePersent(nId,nLevel - 1)
			local str = ScriptGlobal_Format("#{WYXT_20170907_298}",g_OtherMartial_WuYi_ShuXing2Name[nId + 1],nLevel,present)
			--g_OtherMartial_WuYi_JingTongText[i]:SetText(str)
			--g_OtherMartial_WuYi_JingTongLevelText[i]:SetText(str)
		else
			--g_OtherMartial_WuYi_JingTongText[i]:SetText("#{WYXT_20170811_200}")
			--g_OtherMartial_WuYi_JingTongLevelText[i]:SetText("")
		end
	
	end
end

--thiên phú bi¬u hi®n näy sinh cái m¾i
function OtherMartial_WuYi_TalentRefresh()
	OtherMartial_WuYi2_TalentRefreshButtons()
	OtherMartial_WuYi_TalentRefreshLayer()
end



--näy sinh cái m¾i thiên phú t¥ng cái nút bi¬u hi®n
function OtherMartial_WuYi2_TalentRefreshButtons()
	for i=1,g_OtherMartial_MaxTalentLayer do
		local nNeedLevel = i*5
		local nMartialLevel = DataPool:GetTgrMaritiaLevel()
		local nId,nLevel = DataPool:GetTgrTalentLevelBylayerID(i - 1)
		local levelDesc = "#{WYXT_20170811_108}"
		local bOpen = 0
		local buttons = g_OtherMartial_TalentLayerButtons
		g_OtherMartial_TalentLayerButtons[i].btn:Hide()
		g_OtherMartial_TalentSelectButtons[i].btn:Hide()
		if(nMartialLevel >= nNeedLevel) then
			bOpen = 1
		end
		if( i == g_OtherMartial_TalentCurSelectLayer and bOpen == 1) then
			buttons = g_OtherMartial_TalentSelectButtons
		end
		buttons[i].btn:Show()
		buttons[i].lock:Show()
		buttons[i].lockhui:Hide()
		if( bOpen == 1 ) then
			if(g_OtherMartial_TalentId2Name[nId] ~= nil and nLevel > 0) then
				levelDesc = "#cfff263"..g_OtherMartial_TalentId2Name[nId]
			end
		end
		if(bOpen ~= 1) then
			--buttons[i].btn:SetProperty("Disabled", "True");
			buttons[i].btn:SetProperty("NormalImage","set:MartialWuYi01 image:WuYiButton1_Disable")
			buttons[i].btn:SetProperty("PushedImage","set:MartialWuYi02 image:WuYiButton1_PushedCheck")
			buttons[i].btn:SetProperty("HoverImage","set:MartialWuYi02  image:WuYiButton1_PushedHover")
			buttons[i].lock:Hide()
			buttons[i].lockhui:Show()
			if(i == g_OtherMartial_TalentCurSelectLayer) then
				buttons[i].btn:SetCheck(1)
			else
				buttons[i].btn:SetCheck(0)
			end
		elseif(i ~= g_OtherMartial_TalentCurSelectLayer) then
			--buttons[i].btn:SetProperty("Disabled", "False");
			buttons[i].btn:SetProperty("NormalImage","set:MartialWuYi01 image:WuYiButton1_Normal")
			buttons[i].btn:SetProperty("PushedImage","set:MartialWuYi01 image:WuYiButton1_Pushed")
			buttons[i].btn:SetProperty("HoverImage","set:MartialWuYi01 image:WuYiButton1_Hover")
		end
		buttons[i].text:SetText(levelDesc)
		--buttons[i].level:SetText("#cfff263"..tostring(nNeedLevel))
		local nLevelStr = "#G"..nLevel.." c¤p"
		buttons[i].talentPonint:SetText("")
		if(nLevel > 0 and g_OtherMartial_TalentId2Name[nId] ~= nil) then
			buttons[i].talentPonint:SetText(nLevelStr)
			buttons[i].lock:Hide()
			buttons[i].lockhui:Hide()
		end
	end
end
--näy sinh cái m¾i thiên phú miêu tä bi¬u hi®n
function OtherMartial_WuYi_TalentRefreshLayer()	
	local nId = (g_OtherMartial_TalentCurSelectLayer - 1) * g_OtherMartial_LayerTalentNum + 1
	if(nId <= 0 or nId > g_OtherMartial_MaxTalentID - 2) then
		return 
	end
	

	local nLayerTalentId,nLevel = DataPool:GetTgrTalentLevelBylayerID(g_OtherMartial_TalentCurSelectLayer - 1)
	local bValidSeclect = 0
	if(g_OtherMartial_TalentCurLayerSelectTalent > 0 and g_OtherMartial_TalentCurLayerSelectTalent <= g_OtherMartial_LayerTalentNum) then
		OtherMartial_WuYi2_Frame_Part_List2_1_Explain_Title:SetText("#gFF0FA0"..g_OtherMartial_TalentId2Name[nId + g_OtherMartial_TalentCurLayerSelectTalent - 1])
		bValidSeclect = 1
	end
	for i = 1,g_OtherMartial_LayerTalentNum do
		local ShowSelect = 0
		if(bValidSeclect == 1 and g_OtherMartial_TalentCurLayerSelectTalent == i) then
			ShowSelect = 1
		end
		if(nLevel > 0 and nLayerTalentId == (nId + i - 1)) then
			g_OtherMartial_TalentButtons[i].win:Hide()
			g_OtherMartial_TalentButtons[i].selectWin:Show()
			g_OtherMartial_TalentButtons[i].selectText:SetText("#cfff263"..g_OtherMartial_TalentId2Name[nId + i - 1])
			g_OtherMartial_TalentButtons[i].levelText:SetText("#G"..nLevel)
			g_OtherMartial_TalentButtons[i].levelText:Show()
		else
			g_OtherMartial_TalentButtons[i].win:Show()
			g_OtherMartial_TalentButtons[i].selectWin:Hide()
			g_OtherMartial_TalentButtons[i].levelText:Hide()
			g_OtherMartial_TalentButtons[i].btntext:SetText("#cfff263"..g_OtherMartial_TalentId2Name[nId + i - 1])
		end
		if(ShowSelect == 1) then
			g_OtherMartial_Talent_Image[i][1]:SetCheck(1)
			g_OtherMartial_Talent_Image[i][2]:SetCheck(1)
		else
			g_OtherMartial_Talent_Image[i][1]:SetCheck(0)
			g_OtherMartial_Talent_Image[i][2]:SetCheck(0)
		end
		local str = string.format("#YÐi¬m ðánh xem xét võ ý bí truy«n: #G[%s] #cfff263",g_OtherMartial_TalentId2Name[i + nId - 1])
		g_OtherMartial_Talent_Image[i][2]:SetToolTip(str)
		g_OtherMartial_Talent_Image[i][3]:SetProperty("Image",g_OtherMartial_Talent_Id2IamgesetName[nId + i - 1])
	end
	if(nLayerTalentId ~= nId + g_OtherMartial_TalentCurLayerSelectTalent - 1) then
		nLevel = 0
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

	if(nLevel >= g_OtherMartial_Talent_MaxLevel) then
		str1 = str1.."#r#cfff263Nghiên t§p c¤p b§c: #G"..nTalentPoint.." C¤p (ðã ð¥y c¤p)"
		str1 = str1.."#r"..string.format("#cfff263bí truy«n hi®u quä: #W#r%s",g_OtherMartial_TalentId2Desc[nId + g_OtherMartial_TalentCurLayerSelectTalent - 1][nTalentPoint])
	else
		str1 = str1.."#r#cfff263Nghiên t§p c¤p b§c: #G"..nTalentPoint.." c¤p"
		str1 = str1.."#r"..string.format("#cfff263bí truy«n hi®u quä: #W#r%s",g_OtherMartial_TalentId2Desc[nId + g_OtherMartial_TalentCurLayerSelectTalent - 1][nTalentPoint])
		local MartialLevel = nLevel
		local nNeedMartialLevel = g_OtherMartial_TalentCurSelectLayer * 5
		str1 = str1.."#r".."#{WYXT_20170907_381}"
		if(MartialLevel >= nNeedMartialLevel ) then
			str1 = str1.."#r#cfff263Nhu c¥u võ ý c¤p b§c: #G"..nNeedMartialLevel.." c¤p"
		else
			str1 = str1.."#r#cfff263Nhu c¥u võ ý c¤p b§c: #cff0000"..nNeedMartialLevel.." c¤p"
		end
		str1 = str1.."#r"..string.format("#cfff263bí truy«n hi®u quä: #W#r%s",g_OtherMartial_TalentId2Desc[nId + g_OtherMartial_TalentCurLayerSelectTalent - 1][nTalentPoint+1])
	end
	
	OtherMartial_WuYi2_Frame_Part_List2_1_Explain_Text:SetText(str1)
end

function OtherMartial_WuYi_ShowTalentNextTooltip()
	local nId = (g_OtherMartial_TalentCurSelectLayer - 1) * g_OtherMartial_LayerTalentNum + g_OtherMartial_TalentCurLayerSelectTalent

	local nLayerTalentId,nLevel = DataPool:GetTgrTalentLevelBylayerID(g_OtherMartial_TalentCurSelectLayer - 1)
	if(nId ~= nLayerTalentId or nLevel < 0) then
		nLevel = 1
	else
		nLevel = nLevel + 1
	end
	if(g_OtherMartial_TalentCurSelectLayer >=1 and g_OtherMartial_TalentCurSelectLayer <= g_OtherMartial_MaxTalentLayer ) then
		if(g_OtherMartial_TalentCurLayerSelectTalent >=1 and g_OtherMartial_TalentCurLayerSelectTalent <= g_OtherMartial_LayerTalentNum) then
			local strNextTip = string.format("#cfff263tiªp theo c¤p võ ý bí truy«n hi®u quä: #r#W%s",tostring(g_OtherMartial_TalentId2Desc[nId][nLevel]))
			if(nLevel - 1 >= g_OtherMartial_Talent_MaxLevel) then
				strNextTip = "#{WYXT_20170907_279}"
			end
			OtherMartial_WuYi2_Frame_Part_List2_1_Explain_NextButton:SetToolTip(strNextTip)
			return
		end
	end
	OtherMartial_WuYi2_Frame_Part_List2_1_Explain_NextButton:SetToolTip()
end

--thiên phú t¥ng phân trang c¡t
function OtherMartial_WuYi_TalentFenYeSwitch(nLayer)
	if(nLayer > 0 and nLayer <= g_OtherMartial_MaxTalentLayer ) then
		-- local nMartialLevel = MaritialSys:GetMaritiaLevel("other")
		-- local nNeedLevel = g_OtherMartial_TalenLayerNeedLevel[nLayer]
		-- if(nMartialLevel >= nNeedLevel) then
			g_OtherMartial_TalentCurSelectLayer = nLayer
			--cam ch¸u lña ch÷n H÷c cái kia, nªu không có H÷c Ðích, li«n lña ch÷n ngß¶i thÑ nh¤t
			g_OtherMartial_TalentCurLayerSelectTalent = 1
			local nId,nLevel = DataPool:GetTgrTalentLevelBylayerID(nLayer - 1)
			if(nId > 0) then
				g_OtherMartial_TalentCurLayerSelectTalent = (nId - (math.floor(nId/g_OtherMartial_LayerTalentNum) * g_OtherMartial_LayerTalentNum));
				if(g_OtherMartial_TalentCurLayerSelectTalent == 0) then
					g_OtherMartial_TalentCurLayerSelectTalent = 3
				end
			end
		-- end
	end
	OtherMartial_WuYi_TalentRefresh()

end
--thiên phú lña ch÷n c¡t
function OtherMartial_WuYi_LayerTalentSwitch(nIndex)
	if(nIndex <=0 or nIndex > g_OtherMartial_LayerTalentNum) then
		return
	end
	g_OtherMartial_TalentCurLayerSelectTalent = nIndex
	OtherMartial_WuYi_TalentRefreshLayer()
end

function OtherMartial_WuYi_BangZhuClick(nIndex)
	PushEvent("UI_COMMAND",2019032201,nIndex)
end
--===============================================
-- Tá Khai ngß¶i ch½i trang b¸ UI
--===============================================
function OtherMartial_WuYi_SelfEquip_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201810071)
	this:Hide()
end

--===============================================
-- Tá Khai ngß¶i ch½i tß li®u UI
--===============================================
function OtherMartial_WuYi_SelfData_Switch()
	Variable:SetVariable("OtherUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("other")
	this:Hide()
end

function OtherMartial_WuYi_Pet_Switch()
	Variable:SetVariable("OtherUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPetFrame("other");
	this:Hide()
end

--võ h°n

function OtherMartial_WuYi_Wuhun_Switch()
	Variable:SetVariable("OtherUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenOtherWuhun();
	this:Hide()
end

--kinh mÕch
function OtherMartial_WuYi_JingMai_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019012102)
	this:Hide()
end

--Th¥n Mµc Vß½ng Ðïnh
function OtherMartial_WuYi_ShenDing_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	local nLevel = CachedTarget:GetData("LEVEL",1);
	if nLevel == nil or nLevel < 15 then
		PushDebugMessage( "#{XLDL_140606_63}" );
	else
		PushEvent("UI_COMMAND",1000000086)
		this:Hide()
	end	
end

function OtherMartial_WuYi_ZhenYuan_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",1000000092)
	this:Hide()
end
function OtherMartial_WuYi_JueWei_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022031381);
	this:Hide()
end


function OtherMartial_WuYi_Miji_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201304023)
	this:Hide()
end

function OtherMartial_WuYi_OpenBaoJian()
	Variable:SetVariable("OtherUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",1000000083)
	this:Hide()
end



function OtherMartial_WuYi_OpenShenQi()
	Variable:SetVariable("OtherUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI_Target")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_Parameter(0,GetTargetMenuGUID())
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
	this:Hide()
end
function OtherMartial_WuYi_Infant_Switch ()
	Variable:SetVariable("OtherUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",89014543)
	this:Hide()
end

function OtherMartial_WuYi_OtherArmor_Page_Switch()
	Variable:SetVariable("SelfUnionPos", OtherMartial_WuYi_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110901)
	this:Hide()
end
----------------------
-- SeventhFestivalTopList ---
----------------------
--½çÃæÎ»ÖÃ
local g_SeventhFestivalTopList_UnifiedPosition = nil

--¼ÆÊ±Æ÷
local g_SeventhFestivalTopList_CooldownDur = 4*1000	--4sÀäÈ´
local g_SeventhFestivalTopList_Cooldown = 
{
	[1] = 0,
	[2] = 0,
	[3] = 0,
	[4] = 0,
	[5] = 0,
	[6] = 0,
}

--Ò³Ç©ÏÔÊ¾
local g_SeventhFestivalTopList_CurPage = 0--Ä¬ÈÏÏÔÊ¾Ò³Ç©--×¢£º1±êÊ¾ÅÅÐÐ°ñ£»2±êÊ¶¶Ò»»£»3±êÊ¶ÀÛ¼Æ½±Àø£»
local g_SeventhFestivalTopList_MaxPage = 3--×î´óÒ³Ç©Êý
local g_SeventhFestivalTopList_FlowerSubPage = 0
local g_SeventhFestivalTopList_ExchangeSubPage = 0	-- 0ÇéÈË½á;1³ÕÇéÓñ;2ÏàË¼½á

--ÅÅÐÐ°ñÏà¹Ø¿Ø¼þ
local g_SeventhFestivalTopList_Btn_Page = {}
local g_SeventhFestivalTopList_Btn_FlowerPage = {}
local g_SeventhFestivalTopList_Btn_FlowerPage_Redpoint = {}

-- ËÍ»¨°ñÏà¹Ø¿Ø¼þ
local g_SeventhFestivalTopList_Present_Num = {}
local g_SeventhFestivalTopList_Present_Name = {}
local g_SeventhFestivalTopList_Present_Score = {}
local g_SeventhFestivalTopList_Present_BonusAction1 = {}
local g_SeventhFestivalTopList_Present_BonusAction2 = {}
local g_SeventhFestivalTopList_Present_BonusAction3 = {}
local g_SeventhFestivalTopList_Present_BonusPreview1 = {}
local g_SeventhFestivalTopList_Present_BonusPreview2 = {}
local g_SeventhFestivalTopList_Present_BonusPreview3 = {}

-- ÊÕ»¨°ñÏà¹Ø¿Ø¼þ
local g_SeventhFestivalTopList_Receive_Num = {}
local g_SeventhFestivalTopList_Receive_Name = {}
local g_SeventhFestivalTopList_Receive_Score = {}
local g_SeventhFestivalTopList_Receive_BonusAction1 = {}
local g_SeventhFestivalTopList_Receive_BonusAction2 = {}
local g_SeventhFestivalTopList_Receive_BonusAction3 = {}
local g_SeventhFestivalTopList_Receive_BonusPreview1 = {}
local g_SeventhFestivalTopList_Receive_BonusPreview2 = {}
local g_SeventhFestivalTopList_Receive_BonusPreview3 = {}

--ÉÏ°ñÈËÊý
local g_SeventhFestivalTopList_Ranking_Count = 20
local g_SeventhFestivalTopList_Ranking_CountPerPage = 5
local g_SeventhFestivalTopList_PresentRanking_CurPage = 0
local g_SeventhFestivalTopList_ReceiveRanking_CurPage = 0

-- ¸öÈËÐÅÏ¢Ïà¹Ø
local g_SeventhFestivalTopList_SelfPresentRank = 0;
local g_SeventhFestivalTopList_SelfReceiveRank = 0;

--ÀÛ¼Æ½±ÀøÒ³Ãæ¿Ø¼þ
local g_SeventhFestivalTopList_LeiJi_Text1 = {}
local g_SeventhFestivalTopList_LeiJi_Text2 = {}
local g_SeventhFestivalTopList_LeiJi_Text3 = {}
local g_SeventhFestivalTopList_LeiJi_Action = {}
local g_SeventhFestivalTopList_LeiJi_Button = {}
local g_SeventhFestivalTopList_LeiJi_Tips = {}
local g_SeventhFestivalTopList_LeiJi_Image = {}

--»î¶¯×´Ì¬
local g_SeventhFestivalTopList_State = -1
local g_SeventhFestivalTopList_AllState = {}

--°ñµ¥ÐÅÏ¢
local g_SeventhFestivalTopList_Info = --´ýÐÞ¸Ä
{
-- Ç°ÊÀÏÉÔµ
	[1] = {desc = "#{QXLS_150724_12}", count = 3, sendmd = 10504, receivemd = 10505, 
			sendtitle = "#{QXLS_150724_19}", receivetitle = "#{QXLS_150724_20}", 
			strsend = "#{QXLS_150724_23}", strreceive = "#{QXLS_150724_24}", 
			strsendNum = "#{QXLS_150724_25}", strreceiveNum = "#{QXLS_150724_26}", 
			stateing = "#{QXLS_150724_13}", stateend = "#{QXLS_150724_18}", 
			BounsBtnTip = "#{QXLS_150724_13}", szSendBonusTip="#{QXLS_220517_15}", szReceiveBonusTip="#{QXLS_220517_17}"
		},
-- ÆßÏ¦´¿°®
	[2] = {desc = "#{QXLS_150724_31}", count = 3, sendmd = 10506, receivemd = 10507, 
			sendtitle = "#{QXLS_150724_34}", receivetitle = "#{QXLS_150724_35}", 
			strsend = "#{QXLS_150724_23}", strreceive = "#{QXLS_150724_24}", 
			strsendNum = "#{QXLS_150724_36}", strreceiveNum = "#{QXLS_150724_37}", 
			stateing = "#{QXLS_150724_32}", stateend = "#{QXLS_150724_33}", 
			BounsBtnTip = "#{QXLS_150724_32}", szSendBonusTip="#{QXLS_220517_20}", szReceiveBonusTip="#{QXLS_220517_21}"
		},
-- ½ñÉúÖ¿Áµ
	[3] = {desc = "#{QXLS_150724_38}", count = 3, sendmd = 10508, receivemd = 10509, 
			sendtitle = "#{QXLS_150724_39}", receivetitle = "#{QXLS_150724_40}", 
			strsend = "#{QXLS_150724_23}", strreceive = "#{QXLS_150724_24}", 
			strsendNum = "#{QXLS_150724_41}", strreceiveNum = "#{QXLS_150724_42}", 
			stateing = "#{QXLS_150724_149}", stateend = "#{QXLS_150724_150}", 
			BounsBtnTip = "#{QXLS_150724_149}", szSendBonusTip="#{QXLS_220517_18}", szReceiveBonusTip="#{QXLS_220517_19}"
		},
}

-- ÀÛ¼ÆËÍ»¨ÊýÁ¿
local g_SeventhFestivalTopList_LeiJi_SendMD = 10510
local g_SeventhFestivalTopList_QingRenJie = 3051	
local g_SeventhFestivalTopList_ChiQingYu = 3052
local g_SeventhFestivalTopList_XiangSiJie = 3053

--°ñµ¥ÐÅÏ¢
local g_SeventhFestivalTopList_Tip = --´ýÐÞ¸Ä
{
	[1] = {tip1 = "#{QXLS_150724_71}", tip2 = "#{QXLS_150724_72}", tip3 = "#{QXLS_150724_73}"},
	[2] = {tip1 = "#{QXLS_150724_71}", tip2 = "#{QXLS_150724_126}", tip3 = "#{QXLS_150724_73}"},
	[3] = {tip1 = "#{QXLS_150724_71}", tip2 = "#{QXLS_150724_127}", tip3 = "#{QXLS_150724_73}"},
}

--Ô¤ÀÀÊý¾Ý
local g_SeventhFestivalTopList_PreviewInfo = 
{
	[38007617] = { dressId=10127855, hairId=236, faceId=177 },		--Ç°ÊÀÏÉÔµÀñºÐ¡¤Ê¥
	[38007618] = { dressId=10127855, hairId=236, faceId=177 },		--Ç°ÊÀÏÉÔµÀñºÐ¡¤×ê
	[38007619] = { dressId=10127855, hairId=236, faceId=177 },		--Ç°ÊÀÏÉÔµÀñºÐ¡¤½ð
	[38007620] = { dressId=10127855, hairId=236, faceId=177 },		--Ç°ÊÀÏÉÔµÀñºÐ¡¤Òø
	[38007621] = { dressId=10127855, hairId=236, faceId=177 },		--Ç°ÊÀÏÉÔµÀñºÐ¡¤Í­
	[38007638] = { dressId=10127839, hairId=235, faceId=177 },		--¶Ò»» ÒÂ·þÀñºÐ
}

--°ñµ¥½±Àø
local g_SeventhFestivalTopList_SendBonus = --ËÍ»¨½±Àø¾ßÌåÎïÆ·
{
	[1] = {	--Ç°ÊÀÏÉÔµ
		[1]={ itemId1=38007613, 	itemId2=39924733, 	itemId3=39924727, preview=0 },
		[2]={ itemId1=0, 	itemId2=0, 			itemId3=38007614, preview=0 },
		[3]={ itemId1=0, 	itemId2=0, 			itemId3=38007615, preview=0 },
		--[4]={ itemId1=0, 	itemId2=0, 			itemId3=38007616, preview=0 },
		--[5]={ itemId1=0, 	itemId2=0, 			itemId3=39910144, preview=0 },
	},
	[2] = {	--ÆßÏ¦´¿°®
		[1]={ itemId1=38007622, 	itemId2=39924737, 	itemId3=39924731, preview=0 },
		[2]={ itemId1=0, 	itemId2=0, 			itemId3=38007623, preview=0 },
		[3]={ itemId1=0, 	itemId2=0, 			itemId3=38007624, preview=0 },
		--[4]={ itemId1=0, 	itemId2=0, 			itemId3=38007625, preview=0 },
		--[5]={ itemId1=0, 	itemId2=0, 			itemId3=38007626, preview=0 },
	},
	[3] = {	--½ñÉúÖ¿Áµ
		[1]={ itemId1=38007617, 	itemId2=39924735, 	itemId3=39924729, preview=1 },
		[2]={ itemId1=0, 	itemId2=0, 			itemId3=38007618, preview=3 },
		[3]={ itemId1=0, 	itemId2=0, 			itemId3=38007619, preview=3 },
		--[4]={ itemId1=0, 	itemId2=0, 			itemId3=38007620, preview=3 },
		--[5]={ itemId1=0, 	itemId2=0, 			itemId3=38007621, preview=3 },
	},
}

local g_SeventhFestivalTopList_ReceiveBonus = --ÊÕ»¨½±Àø¾ßÌåÎïÆ·
{
	[1] = {	--Ç°ÊÀÏÉÔµ
		[1]={ itemId1=38007613, 	itemId2=39924734, 	itemId3=39924728, preview=0 },
		[2]={ itemId1=0, 	itemId2=0, 			itemId3=38007614, preview=0 },
		[3]={ itemId1=0, 	itemId2=0, 			itemId3=38007615, preview=0 },
		--[4]={ itemId1=0, 	itemId2=0, 			itemId3=38007616, preview=0 },
		--[5]={ itemId1=0, 	itemId2=0, 			itemId3=39910144, preview=0 },
	},
	[2] = {	--ÆßÏ¦´¿°®
		[1]={ itemId1=38007622, 	itemId2=39924738, 	itemId3=39924732, preview=0 },
		[2]={ itemId1=0, 	itemId2=0, 			itemId3=38007623, preview=0 },
		[3]={ itemId1=0, 	itemId2=0, 			itemId3=38007624, preview=0 },
		--[4]={ itemId1=0, 	itemId2=0, 			itemId3=38007625, preview=0 },
		--[5]={ itemId1=0, 	itemId2=0, 			itemId3=38007626, preview=0 },
	},
	[3] = {	--½ñÉúÖ¿Áµ
		[1]={ itemId1=38007617, 	itemId2=39924736, 	itemId3=39924730, preview=1 },
		[2]={ itemId1=0, 	itemId2=0, 			itemId3=38007618, preview=3 },
		[3]={ itemId1=0, 	itemId2=0, 			itemId3=38007619, preview=3 },
		--[4]={ itemId1=0, 	itemId2=0, 			itemId3=38007620, preview=3 },
		--[5]={ itemId1=0, 	itemId2=0, 			itemId3=38007621, preview=3 },
	},
}

local SeventhFestivalTopList_RankingImage={
	[1] = "set:ValentineRoseTopList image:ValentineRoseTopList_1",
	[2] = "set:ValentineRoseTopList image:ValentineRoseTopList_2",
	[3] = "set:ValentineRoseTopList image:ValentineRoseTopList_3",
	[4] = "set:ValentineRoseTopList image:ValentineRoseTopList_4",
	[5] = "set:ValentineRoseTopList image:ValentineRoseTopList_5",
	[6] = "set:ValentineRoseTopList image:ValentineRoseTopList_6",
	[7] = "set:ValentineRoseTopList image:ValentineRoseTopList_7",
	[8] = "set:ValentineRoseTopList image:ValentineRoseTopList_8",
	[9] = "set:ValentineRoseTopList image:ValentineRoseTopList_9",
	[10] = "set:ValentineRoseTopList image:ValentineRoseTopList_10",
	[11] = "set:ValentineRoseTopList image:ValentineRoseTopList_11",
	[12] = "set:ValentineRoseTopList image:ValentineRoseTopList_12",
	[13] = "set:ValentineRoseTopList image:ValentineRoseTopList_13",
	[14] = "set:ValentineRoseTopList image:ValentineRoseTopList_14",
	[15] = "set:ValentineRoseTopList image:ValentineRoseTopList_15",
	[16] = "set:ValentineRoseTopList image:ValentineRoseTopList_16",
	[17] = "set:ValentineRoseTopList image:ValentineRoseTopList_17",
	[18] = "set:ValentineRoseTopList image:ValentineRoseTopList_18",
	[19] = "set:ValentineRoseTopList image:ValentineRoseTopList_19",
	[20] = "set:ValentineRoseTopList image:ValentineRoseTopList_20",
}

-- ¶Ò»»½çÃæ
local SeventhFestivalTopList_Exchange_Qingrenjie_BK = {}
local SeventhFestivalTopList_Exchange_Qingrenjie_Action = {}
local SeventhFestivalTopList_Exchange_Qingrenjie_Button = {}
local SeventhFestivalTopList_Exchange_Qingrenjie_Name = {}
local SeventhFestivalTopList_Exchange_Qingrenjie_Text = {}
local SeventhFestivalTopList_Exchange_Chiqingyu_Action = {}
local SeventhFestivalTopList_Exchange_Chiqingyu_Button = {}
local SeventhFestivalTopList_Exchange_Chiqingyu_Name = {}
local SeventhFestivalTopList_Exchange_Chiqingyu_Text = {}
local SeventhFestivalTopList_Exchange_Qingrenjie_Preview = {}

local SeventhFestivalTopList_Exchange_XiangSiJie_Action = {}
local SeventhFestivalTopList_Exchange_XiangSiJie_Name = {}
local SeventhFestivalTopList_Exchange_XiangSiJie_Text = {}

g_SeventhFestivalTopList_Qingrenjie_Bonus =
{
	[1] = {neednum = 1314, itemid = 38007638, count = 1, name = "L­ HÕp Tiên Læ KÏ Duyên", IsShow = 1},
	
	[2] = {neednum = 1200, itemid = 10101087, count = 1, name = "Vû Khí: Nhß Ý Kim Cô B±ng", IsShow = 0},
	[3] = {neednum = 800, itemid = 10192086, count = 1, name = "Vû Khí: TØ Thanh Bäo Kiªm", IsShow = 0},
	[4] = {neednum = 640, itemid = 10192079, count = 1, name = "Vû Khí: Chiªu Yêu Th¥n Kính", IsShow = 0},
	
	[5] = {neednum = 1314, itemid = 39920914, count = 1, name = "L°ng Trân Thú Tñ Thích ºng 95: MÛ Nhân Ngß", IsShow = 0},
	[6] = {neednum = 521, itemid = 39920915, count = 1, name = "TrÑng Trân Thú Tñ Thích ºng 95: MÛ Nhân Ngß", IsShow = 0},
	
	[7] = {neednum = 300, itemid = 10102101, count = 1, name = "Vû Khí: B±ng B±ng Ðß¶ng (H°ng)", IsShow = 0},
	[8] = {neednum = 300, itemid = 10102102, count = 1, name = "Vû Khí: B±ng B±ng Ðß¶ng (Løc)", IsShow = 0},
	[9] = {neednum = 300, itemid = 10102103, count = 1, name = "Vû Khí: B±ng B±ng Ðß¶ng (Lam)", IsShow = 0},
	
	[10] = {neednum = 150, itemid = 39920549, count = 1, name = "Tr÷n Ð¶i Tr÷n Kiªp", IsShow = 0},
	[11] = {neednum = 150, itemid = 39920550, count = 1, name = "Tình Yêu Vînh H¢ng", IsShow = 0},
	[12] = {neednum = 120, itemid = 39920551, count = 1, name = "MÕn Thiên Hoa Vû", IsShow = 0},	
	[13] = {neednum = 120, itemid = 39920552, count = 1, name = "Mãn Thiên Hoa Vû-Tâm Tß½ng „n", IsShow = 0},
	
	[14] = {neednum = 20, itemid = 38006185, count = 1, name = "Xu Hoa Häi", IsShow = 0},
	[15] = {neednum = 2, itemid = 38006186, count = 1, name = "Xu Hoa Gian", IsShow = 0},
}

g_SeventhFestivalTopList_Chiqingyu_Bonus =
{
	[1] = {neednum = 2, itemid = 38000403, count = 1, name = "Thiên Duyên M§t Ngæ Kim Ti"},
	[2] = {neednum = 2, itemid = 38000404, count = 1, name = "Nhu Tình M§t Ngæ Kim Ti"},
	[3] = {neednum = 2, itemid = 38000405, count = 1, name = "Ði«m Mî M§t Ngæ Kim Ti"},
	[4] = {neednum = 2, itemid = 38000406, count = 1, name = "Mî Mãn M§t Ngæ Kim Ti"},
	[5] = {neednum = 2, itemid = 38001165, count = 1, name = "Duy Ái M§t Ngæ Kim Ti"},
	[6] = {neednum = 2, itemid = 38001166, count = 1, name = "Tình N°ng M§t Ngæ Kim Ti"},
	[7] = {neednum = 2, itemid = 38001337, count = 1, name = "Thu¥n Ái M§t Ngæ Kim T½"},
	[8] = {neednum = 2, itemid = 38001338, count = 1, name = "M§t Ngæ Kim Ti Yêu Thß½ng"},
	
	[9] = {neednum = 1, itemid = 39920904, count = 1, name = "H°ng Tr¥n Lãng TØ", namewoman = "Linh Lung Bích Ng÷c"},
	[10] = {neednum = 3, itemid = 39920905, count = 1, name = "Anh Tài Tu¤n Tú", namewoman = "Kim Ng÷c Di®p"},
	[11] = {neednum = 10, itemid = 39920906, count = 1, name = "Tình Thi Thánh Thü", namewoman = "Khuynh Thª Phong Hoa"},
	[12] = {neednum = 16, itemid = 39920907, count = 1, name = "Tiên Phàm Tình Si", namewoman = "Dao Trì Tiên Tß"},
	
	[13] = {neednum = 8, itemid = 38010012, count = 1, name = "Khung Hình: Ngân Tiêu Thß¾c Vû", namewoman = "Khung Hình: Ngân Tiêu Thß¾c Vû"},		
}

g_SeventhFestivalTopList_XiangSiJie_Bonus =
{
	[1] = {neednum = 1, itemid = 10104107, count = 1, name = "Vû Khí: Noãn Hß½ng Ph¤n Nhøy", IsShow = 0},
	[2] = {neednum = 1, itemid = 10104119, count = 1, name = "Vû Khí: Lãnh Ng÷c Hàn Phß½ng", IsShow = 0},
	[3] = {neednum = 1, itemid = 10102119, count = 1, name = "Vû Khí: Yêu C½ Xanh", IsShow = 0},
	
	[4] = {neednum = 1, itemid = 10102126, count = 1, name = "Vû Khí: G¤u Con Lãng MÕn", IsShow = 0},
	[5] = {neednum = 1, itemid = 10102620, count = 1, name = "Vû Khí: Hþp Hoan Phiªn", IsShow = 0},
	[6] = {neednum = 1, itemid = 10105017, count = 1, name = "Vû Khí: Änh Lßu Thi«u", IsShow = 0},
	
	[7] = {neednum = 1, itemid = 10102719, count = 1, name = "Vû Khí: Ði«u Ði«u Hà Hán Ngæ", IsShow = 0},
	[8] = {neednum = 1, itemid = 10102815, count = 1, name = "Vû Khí: Phong Hà CØ", IsShow = 0},
	[9] = {neednum = 1, itemid = 10102920, count = 1, name = "Vû Khí: Ng÷c C¯t Dao", IsShow = 0},
	[10] = {neednum = 1, itemid = 10102990, count = 1, name = "Vû Khí: Ph¤n H°ng Ði«m Tâm", IsShow = 0},
	
	[11] = {neednum = 1, itemid = 38007641, count = 1, name = "Xu Tình Yêu Chân Thành", IsShow = 0},
}

local SeventhFestivalTopList_LeiJi_Bonus=
{
	[1]={need=11, itemId=38000992, count=2, MF=4824 },			--ºçÒ«Ê¯*2
	[2]={need=33, itemId=39921051, count=5, MF=4825 },			--×ºÃÎÁéÊ¯*5
	[3]={need=99, itemId=38001332, count=5, MF=4826 },			--ÇéÊ«ÁµÇú*5
	[4]={need=188, itemId=39924726, count=1, MF=4827 },			--³ÆºÅ£ºÏàË¼¾¡È¾Á½Ã¼¼ä£¨ÓÀ¾Ã£©
	[5]={need=521, itemId=38005288, count=30, MF=4828 },		--Ñþ»ªèµ*30
	[6]={need=1688, itemId=39920871, count=300, MF=4829 },		--ÇéÈË½á£º300
}

--Ô½ÄÏ369¸ÄÔì by oyjw
local g_SeventhFestivalTopList_AllSendNum = 0
local g_SeventhFestivalTopList_SelfSendNum = 0
local g_SeventhFestivalTopList_SelfReceiveNum = 0

--===============================================
-- PreLoad()
--===============================================
function SeventhFestivalTopList_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OPEN_QIXI_TOPLIST")
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("UPDATE_QINGRENJIE_MD",false)
end

--===============================================
-- OnLoad()
--===============================================
function SeventhFestivalTopList_OnLoad()

	g_SeventhFestivalTopList_UnifiedPosition = SeventhFestivalTopList_Frame:GetProperty("UnifiedPosition")
		
--ÅÅÐÐ°ñÏà¹Ø¿Ø¼þ
	g_SeventhFestivalTopList_Btn_Page[1]	= SeventhFestivalTopList_Top_TopList1
	g_SeventhFestivalTopList_Btn_Page[2]	= SeventhFestivalTopList_Top_TopList2
	g_SeventhFestivalTopList_Btn_Page[3]	= SeventhFestivalTopList_Top_TopList3
	
--»¨°ñÏÂÃæµÄÈý¸ö°ñ¿Ø¼þ
	g_SeventhFestivalTopList_Btn_FlowerPage[1] = SeventhFestivalTopList_Ranking_Bang2;
	g_SeventhFestivalTopList_Btn_FlowerPage[2] = SeventhFestivalTopList_Ranking_Bang3;
	g_SeventhFestivalTopList_Btn_FlowerPage[3] = SeventhFestivalTopList_Ranking_Bang1;
	
	g_SeventhFestivalTopList_Btn_FlowerPage_Redpoint[1] = SeventhFestivalTopList_Ranking_Bang2_Tips;
	g_SeventhFestivalTopList_Btn_FlowerPage_Redpoint[2] = SeventhFestivalTopList_Ranking_Bang3_Tips;
	g_SeventhFestivalTopList_Btn_FlowerPage_Redpoint[3] = SeventhFestivalTopList_Ranking_Bang1_Tips;
	
--½±ÀøÅÅÃû¿Ø¼þ	
	SeventhFestivalTopList_ListInfo_InitCtrl()

--ÅÅÐÐ°ñ½±ÀøÏà¹Ø¿Ø¼þ	
	SeventhFestivalTopList_Bonus_InitCtrl()

--ÅÅÐÐ°ñ¶Ò»»Ïà¹Ø¿Ø¼þ
	SeventhFestivalTopList_Exchange_InitCtrl()
	
--ÀÛ¼Æ½±Àø
	SeventhFestivalTopList_LeiJi_InitCtrl()
	
end

function SeventhFestivalTopList_ListInfo_InitCtrl()

	g_SeventhFestivalTopList_Present_Num[1]		= SeventhFestivalTopList_Present_Item1_Num_Icon
	g_SeventhFestivalTopList_Present_Num[2]		= SeventhFestivalTopList_Present_Item2_Num_Icon
	g_SeventhFestivalTopList_Present_Num[3]		= SeventhFestivalTopList_Present_Item3_Num_Icon
	g_SeventhFestivalTopList_Present_Num[4]		= SeventhFestivalTopList_Present_Item4_Num_Icon
	g_SeventhFestivalTopList_Present_Num[5]		= SeventhFestivalTopList_Present_Item5_Num_Icon
	
	g_SeventhFestivalTopList_Present_Name[1]	= SeventhFestivalTopList_Present_Item1_Name
	g_SeventhFestivalTopList_Present_Name[2]	= SeventhFestivalTopList_Present_Item2_Name
	g_SeventhFestivalTopList_Present_Name[3]	= SeventhFestivalTopList_Present_Item3_Name
	g_SeventhFestivalTopList_Present_Name[4]	= SeventhFestivalTopList_Present_Item4_Name
	g_SeventhFestivalTopList_Present_Name[5]	= SeventhFestivalTopList_Present_Item5_Name
	
	g_SeventhFestivalTopList_Present_Score[1]	= SeventhFestivalTopList_Present_Item1_Count
	g_SeventhFestivalTopList_Present_Score[2]	= SeventhFestivalTopList_Present_Item2_Count
	g_SeventhFestivalTopList_Present_Score[3]	= SeventhFestivalTopList_Present_Item3_Count
	g_SeventhFestivalTopList_Present_Score[4]	= SeventhFestivalTopList_Present_Item4_Count
	g_SeventhFestivalTopList_Present_Score[5]	= SeventhFestivalTopList_Present_Item5_Count
	
	g_SeventhFestivalTopList_Receive_Num[1]	= SeventhFestivalTopList_Receive_Item1_Num_Icon
	g_SeventhFestivalTopList_Receive_Num[2]	= SeventhFestivalTopList_Receive_Item2_Num_Icon
	g_SeventhFestivalTopList_Receive_Num[3]	= SeventhFestivalTopList_Receive_Item3_Num_Icon
	g_SeventhFestivalTopList_Receive_Num[4]	= SeventhFestivalTopList_Receive_Item4_Num_Icon
	g_SeventhFestivalTopList_Receive_Num[5]	= SeventhFestivalTopList_Receive_Item5_Num_Icon
	
	g_SeventhFestivalTopList_Receive_Name[1]	= SeventhFestivalTopList_Receive_Item1_Name
	g_SeventhFestivalTopList_Receive_Name[2]	= SeventhFestivalTopList_Receive_Item2_Name
	g_SeventhFestivalTopList_Receive_Name[3]	= SeventhFestivalTopList_Receive_Item3_Name
	g_SeventhFestivalTopList_Receive_Name[4]	= SeventhFestivalTopList_Receive_Item4_Name
	g_SeventhFestivalTopList_Receive_Name[5]	= SeventhFestivalTopList_Receive_Item5_Name
	
	g_SeventhFestivalTopList_Receive_Score[1]	= SeventhFestivalTopList_Receive_Item1_Count
	g_SeventhFestivalTopList_Receive_Score[2]	= SeventhFestivalTopList_Receive_Item2_Count
	g_SeventhFestivalTopList_Receive_Score[3]	= SeventhFestivalTopList_Receive_Item3_Count
	g_SeventhFestivalTopList_Receive_Score[4]	= SeventhFestivalTopList_Receive_Item4_Count
	g_SeventhFestivalTopList_Receive_Score[5]	= SeventhFestivalTopList_Receive_Item5_Count
	
end

function SeventhFestivalTopList_Bonus_InitCtrl()
	
	g_SeventhFestivalTopList_Present_BonusAction1[1] = SeventhFestivalTopList_Present_Item1_Button1
	g_SeventhFestivalTopList_Present_BonusAction1[2] = SeventhFestivalTopList_Present_Item2_Button1
	g_SeventhFestivalTopList_Present_BonusAction1[3] = SeventhFestivalTopList_Present_Item3_Button1
	g_SeventhFestivalTopList_Present_BonusAction1[4] = SeventhFestivalTopList_Present_Item4_Button1
	g_SeventhFestivalTopList_Present_BonusAction1[5] = SeventhFestivalTopList_Present_Item5_Button1
	
	g_SeventhFestivalTopList_Present_BonusAction2[1] = SeventhFestivalTopList_Present_Item1_Button2
	g_SeventhFestivalTopList_Present_BonusAction2[2] = SeventhFestivalTopList_Present_Item2_Button2
	g_SeventhFestivalTopList_Present_BonusAction2[3] = SeventhFestivalTopList_Present_Item3_Button2
	g_SeventhFestivalTopList_Present_BonusAction2[4] = SeventhFestivalTopList_Present_Item4_Button2
	g_SeventhFestivalTopList_Present_BonusAction2[5] = SeventhFestivalTopList_Present_Item5_Button2
	
	g_SeventhFestivalTopList_Present_BonusAction3[1] = SeventhFestivalTopList_Present_Item1_Button3
	g_SeventhFestivalTopList_Present_BonusAction3[2] = SeventhFestivalTopList_Present_Item2_Button3
	g_SeventhFestivalTopList_Present_BonusAction3[3] = SeventhFestivalTopList_Present_Item3_Button3
	g_SeventhFestivalTopList_Present_BonusAction3[4] = SeventhFestivalTopList_Present_Item4_Button3
	g_SeventhFestivalTopList_Present_BonusAction3[5] = SeventhFestivalTopList_Present_Item5_Button3
	
	g_SeventhFestivalTopList_Present_BonusPreview1[1] = SeventhFestivalTopList_Present_Item1_Preview1
	g_SeventhFestivalTopList_Present_BonusPreview1[2] = SeventhFestivalTopList_Present_Item2_Preview1
	g_SeventhFestivalTopList_Present_BonusPreview1[3] = SeventhFestivalTopList_Present_Item3_Preview1
	g_SeventhFestivalTopList_Present_BonusPreview1[4] = SeventhFestivalTopList_Present_Item4_Preview1
	g_SeventhFestivalTopList_Present_BonusPreview1[5] = SeventhFestivalTopList_Present_Item5_Preview1
	
	g_SeventhFestivalTopList_Present_BonusPreview2[1] = SeventhFestivalTopList_Present_Item1_Preview2
	g_SeventhFestivalTopList_Present_BonusPreview2[2] = SeventhFestivalTopList_Present_Item2_Preview2
	g_SeventhFestivalTopList_Present_BonusPreview2[3] = SeventhFestivalTopList_Present_Item3_Preview2
	g_SeventhFestivalTopList_Present_BonusPreview2[4] = SeventhFestivalTopList_Present_Item4_Preview2
	g_SeventhFestivalTopList_Present_BonusPreview2[5] = SeventhFestivalTopList_Present_Item5_Preview2
	
	g_SeventhFestivalTopList_Present_BonusPreview3[1] = SeventhFestivalTopList_Present_Item1_Preview3
	g_SeventhFestivalTopList_Present_BonusPreview3[2] = SeventhFestivalTopList_Present_Item2_Preview3
	g_SeventhFestivalTopList_Present_BonusPreview3[3] = SeventhFestivalTopList_Present_Item3_Preview3
	g_SeventhFestivalTopList_Present_BonusPreview3[4] = SeventhFestivalTopList_Present_Item4_Preview3
	g_SeventhFestivalTopList_Present_BonusPreview3[5] = SeventhFestivalTopList_Present_Item5_Preview3

	g_SeventhFestivalTopList_Receive_BonusAction1[1] = SeventhFestivalTopList_Receive_Item1_Button1
	g_SeventhFestivalTopList_Receive_BonusAction1[2] = SeventhFestivalTopList_Receive_Item2_Button1
	g_SeventhFestivalTopList_Receive_BonusAction1[3] = SeventhFestivalTopList_Receive_Item3_Button1
	g_SeventhFestivalTopList_Receive_BonusAction1[4] = SeventhFestivalTopList_Receive_Item4_Button1
	g_SeventhFestivalTopList_Receive_BonusAction1[5] = SeventhFestivalTopList_Receive_Item5_Button1
	
	g_SeventhFestivalTopList_Receive_BonusAction2[1] = SeventhFestivalTopList_Receive_Item1_Button2
	g_SeventhFestivalTopList_Receive_BonusAction2[2] = SeventhFestivalTopList_Receive_Item2_Button2
	g_SeventhFestivalTopList_Receive_BonusAction2[3] = SeventhFestivalTopList_Receive_Item3_Button2
	g_SeventhFestivalTopList_Receive_BonusAction2[4] = SeventhFestivalTopList_Receive_Item4_Button2
	g_SeventhFestivalTopList_Receive_BonusAction2[5] = SeventhFestivalTopList_Receive_Item5_Button2
	
	g_SeventhFestivalTopList_Receive_BonusAction3[1] = SeventhFestivalTopList_Receive_Item1_Button3
	g_SeventhFestivalTopList_Receive_BonusAction3[2] = SeventhFestivalTopList_Receive_Item2_Button3
	g_SeventhFestivalTopList_Receive_BonusAction3[3] = SeventhFestivalTopList_Receive_Item3_Button3
	g_SeventhFestivalTopList_Receive_BonusAction3[4] = SeventhFestivalTopList_Receive_Item4_Button3
	g_SeventhFestivalTopList_Receive_BonusAction3[5] = SeventhFestivalTopList_Receive_Item5_Button3
	
	g_SeventhFestivalTopList_Receive_BonusPreview1[1] = SeventhFestivalTopList_Receive_Item1_Preview1
	g_SeventhFestivalTopList_Receive_BonusPreview1[2] = SeventhFestivalTopList_Receive_Item2_Preview1
	g_SeventhFestivalTopList_Receive_BonusPreview1[3] = SeventhFestivalTopList_Receive_Item3_Preview1
	g_SeventhFestivalTopList_Receive_BonusPreview1[4] = SeventhFestivalTopList_Receive_Item4_Preview1
	g_SeventhFestivalTopList_Receive_BonusPreview1[5] = SeventhFestivalTopList_Receive_Item5_Preview1
	
	g_SeventhFestivalTopList_Receive_BonusPreview2[1] = SeventhFestivalTopList_Receive_Item1_Preview2
	g_SeventhFestivalTopList_Receive_BonusPreview2[2] = SeventhFestivalTopList_Receive_Item2_Preview2
	g_SeventhFestivalTopList_Receive_BonusPreview2[3] = SeventhFestivalTopList_Receive_Item3_Preview2
	g_SeventhFestivalTopList_Receive_BonusPreview2[4] = SeventhFestivalTopList_Receive_Item4_Preview2
	g_SeventhFestivalTopList_Receive_BonusPreview2[5] = SeventhFestivalTopList_Receive_Item5_Preview2
	
	g_SeventhFestivalTopList_Receive_BonusPreview3[1] = SeventhFestivalTopList_Receive_Item1_Preview3
	g_SeventhFestivalTopList_Receive_BonusPreview3[2] = SeventhFestivalTopList_Receive_Item2_Preview3
	g_SeventhFestivalTopList_Receive_BonusPreview3[3] = SeventhFestivalTopList_Receive_Item3_Preview3
	g_SeventhFestivalTopList_Receive_BonusPreview3[4] = SeventhFestivalTopList_Receive_Item4_Preview3
	g_SeventhFestivalTopList_Receive_BonusPreview3[5] = SeventhFestivalTopList_Receive_Item5_Preview3
	
end

function SeventhFestivalTopList_Exchange_InitCtrl()

	SeventhFestivalTopList_Exchange_Qingrenjie_BK[1] = SeventhFestivalTopList_ExchangeFrame_BK1
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[2] = SeventhFestivalTopList_ExchangeFrame_BK2
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[3] = SeventhFestivalTopList_ExchangeFrame_BK3
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[4] = SeventhFestivalTopList_ExchangeFrame_BK4
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[5] = SeventhFestivalTopList_ExchangeFrame_BK5
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[6] = SeventhFestivalTopList_ExchangeFrame_BK6
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[7] = SeventhFestivalTopList_ExchangeFrame_BK7
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[8] = SeventhFestivalTopList_ExchangeFrame_BK8
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[9] = SeventhFestivalTopList_ExchangeFrame_BK9
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[10] = SeventhFestivalTopList_ExchangeFrame_BK10
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[11] = SeventhFestivalTopList_ExchangeFrame_BK11
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[12] = SeventhFestivalTopList_ExchangeFrame_BK12
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[13] = SeventhFestivalTopList_ExchangeFrame_BK13
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[14] = SeventhFestivalTopList_ExchangeFrame_BK14
	SeventhFestivalTopList_Exchange_Qingrenjie_BK[15] = SeventhFestivalTopList_ExchangeFrame_BK15
	
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[1] = SeventhFestivalTopList_ExchangeFrame_BK1_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[2] = SeventhFestivalTopList_ExchangeFrame_BK2_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[3] = SeventhFestivalTopList_ExchangeFrame_BK3_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[4] = SeventhFestivalTopList_ExchangeFrame_BK4_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[5] = SeventhFestivalTopList_ExchangeFrame_BK5_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[6] = SeventhFestivalTopList_ExchangeFrame_BK6_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[7] = SeventhFestivalTopList_ExchangeFrame_BK7_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[8] = SeventhFestivalTopList_ExchangeFrame_BK8_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[9] = SeventhFestivalTopList_ExchangeFrame_BK9_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[10] = SeventhFestivalTopList_ExchangeFrame_BK10_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[11] = SeventhFestivalTopList_ExchangeFrame_BK11_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[12] = SeventhFestivalTopList_ExchangeFrame_BK12_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[13] = SeventhFestivalTopList_ExchangeFrame_BK13_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[14] = SeventhFestivalTopList_ExchangeFrame_BK14_Icon
	SeventhFestivalTopList_Exchange_Qingrenjie_Action[15] = SeventhFestivalTopList_ExchangeFrame_BK15_Icon
	
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[1] = SeventhFestivalTopList_ExchangeFrame_BK1_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[2] = SeventhFestivalTopList_ExchangeFrame_BK2_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[3] = SeventhFestivalTopList_ExchangeFrame_BK3_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[4] = SeventhFestivalTopList_ExchangeFrame_BK4_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[5] = SeventhFestivalTopList_ExchangeFrame_BK5_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[6] = SeventhFestivalTopList_ExchangeFrame_BK6_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[7] = SeventhFestivalTopList_ExchangeFrame_BK7_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[8] = SeventhFestivalTopList_ExchangeFrame_BK8_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[9] = SeventhFestivalTopList_ExchangeFrame_BK9_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[10] = SeventhFestivalTopList_ExchangeFrame_BK10_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[11] = SeventhFestivalTopList_ExchangeFrame_BK11_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[12] = SeventhFestivalTopList_ExchangeFrame_BK12_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[13] = SeventhFestivalTopList_ExchangeFrame_BK13_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[14] = SeventhFestivalTopList_ExchangeFrame_BK14_Icon_Preview
	SeventhFestivalTopList_Exchange_Qingrenjie_Preview[15] = SeventhFestivalTopList_ExchangeFrame_BK15_Icon_Preview
	
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[1] = SeventhFestivalTopList_ExchangeFrame_BK1_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[2] = SeventhFestivalTopList_ExchangeFrame_BK2_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[3] = SeventhFestivalTopList_ExchangeFrame_BK3_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[4] = SeventhFestivalTopList_ExchangeFrame_BK4_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[5] = SeventhFestivalTopList_ExchangeFrame_BK5_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[6] = SeventhFestivalTopList_ExchangeFrame_BK6_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[7] = SeventhFestivalTopList_ExchangeFrame_BK7_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[8] = SeventhFestivalTopList_ExchangeFrame_BK8_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[9] = SeventhFestivalTopList_ExchangeFrame_BK9_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[10] = SeventhFestivalTopList_ExchangeFrame_BK10_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[11] = SeventhFestivalTopList_ExchangeFrame_BK11_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[12] = SeventhFestivalTopList_ExchangeFrame_BK12_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[13] = SeventhFestivalTopList_ExchangeFrame_BK13_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[14] = SeventhFestivalTopList_ExchangeFrame_BK14_Text1
	SeventhFestivalTopList_Exchange_Qingrenjie_Name[15] = SeventhFestivalTopList_ExchangeFrame_BK15_Text1

	SeventhFestivalTopList_Exchange_Qingrenjie_Text[1] = SeventhFestivalTopList_ExchangeFrame_BK1_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[2] = SeventhFestivalTopList_ExchangeFrame_BK2_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[3] = SeventhFestivalTopList_ExchangeFrame_BK3_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[4] = SeventhFestivalTopList_ExchangeFrame_BK4_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[5] = SeventhFestivalTopList_ExchangeFrame_BK5_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[6] = SeventhFestivalTopList_ExchangeFrame_BK6_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[7] = SeventhFestivalTopList_ExchangeFrame_BK7_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[8] = SeventhFestivalTopList_ExchangeFrame_BK8_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[9] = SeventhFestivalTopList_ExchangeFrame_BK9_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[10] = SeventhFestivalTopList_ExchangeFrame_BK10_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[11] = SeventhFestivalTopList_ExchangeFrame_BK11_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[12] = SeventhFestivalTopList_ExchangeFrame_BK12_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[13] = SeventhFestivalTopList_ExchangeFrame_BK13_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[14] = SeventhFestivalTopList_ExchangeFrame_BK14_Text2
	SeventhFestivalTopList_Exchange_Qingrenjie_Text[15] = SeventhFestivalTopList_ExchangeFrame_BK15_Text2

	SeventhFestivalTopList_Exchange_Chiqingyu_Action[1] = SeventhFestivalTopList_ExchangeFrame1_BK1_Icon
	SeventhFestivalTopList_Exchange_Chiqingyu_Action[2] = SeventhFestivalTopList_ExchangeFrame1_BK2_Icon
	SeventhFestivalTopList_Exchange_Chiqingyu_Action[3] = SeventhFestivalTopList_ExchangeFrame1_BK3_Icon
	SeventhFestivalTopList_Exchange_Chiqingyu_Action[4] = SeventhFestivalTopList_ExchangeFrame1_BK4_Icon
	SeventhFestivalTopList_Exchange_Chiqingyu_Action[5] = SeventhFestivalTopList_ExchangeFrame1_BK5_Icon
	SeventhFestivalTopList_Exchange_Chiqingyu_Action[6] = SeventhFestivalTopList_ExchangeFrame1_BK6_Icon
	SeventhFestivalTopList_Exchange_Chiqingyu_Action[7] = SeventhFestivalTopList_ExchangeFrame1_BK7_Icon
	SeventhFestivalTopList_Exchange_Chiqingyu_Action[8] = SeventhFestivalTopList_ExchangeFrame1_BK12_Icon
	SeventhFestivalTopList_Exchange_Chiqingyu_Action[9] = SeventhFestivalTopList_ExchangeFrame1_BK8_Icon
	SeventhFestivalTopList_Exchange_Chiqingyu_Action[10] = SeventhFestivalTopList_ExchangeFrame1_BK9_Icon
	SeventhFestivalTopList_Exchange_Chiqingyu_Action[11] = SeventhFestivalTopList_ExchangeFrame1_BK10_Icon
	SeventhFestivalTopList_Exchange_Chiqingyu_Action[12] = SeventhFestivalTopList_ExchangeFrame1_BK11_Icon
	SeventhFestivalTopList_Exchange_Chiqingyu_Action[13] = SeventhFestivalTopList_ExchangeFrame1_BK13_Icon
	
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[1] = SeventhFestivalTopList_ExchangeFrame1_BK1_Text1
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[2] = SeventhFestivalTopList_ExchangeFrame1_BK2_Text1
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[3] = SeventhFestivalTopList_ExchangeFrame1_BK3_Text1
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[4] = SeventhFestivalTopList_ExchangeFrame1_BK4_Text1
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[5] = SeventhFestivalTopList_ExchangeFrame1_BK5_Text1
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[6] = SeventhFestivalTopList_ExchangeFrame1_BK6_Text1
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[7] = SeventhFestivalTopList_ExchangeFrame1_BK7_Text1
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[8] = SeventhFestivalTopList_ExchangeFrame1_BK12_Text1
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[9] = SeventhFestivalTopList_ExchangeFrame1_BK8_Text1
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[10] = SeventhFestivalTopList_ExchangeFrame1_BK9_Text1
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[11] = SeventhFestivalTopList_ExchangeFrame1_BK10_Text1
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[12] = SeventhFestivalTopList_ExchangeFrame1_BK11_Text1
	SeventhFestivalTopList_Exchange_Chiqingyu_Name[13] = SeventhFestivalTopList_ExchangeFrame1_BK13_Text1
	
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[1] = SeventhFestivalTopList_ExchangeFrame1_BK1_Text2
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[2] = SeventhFestivalTopList_ExchangeFrame1_BK2_Text2
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[3] = SeventhFestivalTopList_ExchangeFrame1_BK3_Text2
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[4] = SeventhFestivalTopList_ExchangeFrame1_BK4_Text2
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[5] = SeventhFestivalTopList_ExchangeFrame1_BK5_Text2
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[6] = SeventhFestivalTopList_ExchangeFrame1_BK6_Text2
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[7] = SeventhFestivalTopList_ExchangeFrame1_BK7_Text2
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[8] = SeventhFestivalTopList_ExchangeFrame1_BK12_Text2
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[9] = SeventhFestivalTopList_ExchangeFrame1_BK8_Text2
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[10] = SeventhFestivalTopList_ExchangeFrame1_BK9_Text2
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[11] = SeventhFestivalTopList_ExchangeFrame1_BK10_Text2
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[12] = SeventhFestivalTopList_ExchangeFrame1_BK11_Text2
	SeventhFestivalTopList_Exchange_Chiqingyu_Text[13] = SeventhFestivalTopList_ExchangeFrame1_BK13_Text2
		
	SeventhFestivalTopList_Exchange_XiangSiJie_Action[1] = SeventhFestivalTopList_ExchangeFrame_XS1_Icon
	SeventhFestivalTopList_Exchange_XiangSiJie_Action[2] = SeventhFestivalTopList_ExchangeFrame_XS2_Icon
	SeventhFestivalTopList_Exchange_XiangSiJie_Action[3] = SeventhFestivalTopList_ExchangeFrame_XS3_Icon
	SeventhFestivalTopList_Exchange_XiangSiJie_Action[4] = SeventhFestivalTopList_ExchangeFrame_XS4_Icon
	SeventhFestivalTopList_Exchange_XiangSiJie_Action[5] = SeventhFestivalTopList_ExchangeFrame_XS5_Icon
	SeventhFestivalTopList_Exchange_XiangSiJie_Action[6] = SeventhFestivalTopList_ExchangeFrame_XS6_Icon
	SeventhFestivalTopList_Exchange_XiangSiJie_Action[7] = SeventhFestivalTopList_ExchangeFrame_XS7_Icon
	SeventhFestivalTopList_Exchange_XiangSiJie_Action[8] = SeventhFestivalTopList_ExchangeFrame_XS8_Icon
	SeventhFestivalTopList_Exchange_XiangSiJie_Action[9] = SeventhFestivalTopList_ExchangeFrame_XS9_Icon
	SeventhFestivalTopList_Exchange_XiangSiJie_Action[10] = SeventhFestivalTopList_ExchangeFrame_XS10_Icon
	SeventhFestivalTopList_Exchange_XiangSiJie_Action[11] = SeventhFestivalTopList_ExchangeFrame_XS11_Icon
	
	SeventhFestivalTopList_Exchange_XiangSiJie_Name[1] = SeventhFestivalTopList_ExchangeFrame_XS1_Text1
	SeventhFestivalTopList_Exchange_XiangSiJie_Name[2] = SeventhFestivalTopList_ExchangeFrame_XS2_Text1
	SeventhFestivalTopList_Exchange_XiangSiJie_Name[3] = SeventhFestivalTopList_ExchangeFrame_XS3_Text1
	SeventhFestivalTopList_Exchange_XiangSiJie_Name[4] = SeventhFestivalTopList_ExchangeFrame_XS4_Text1
	SeventhFestivalTopList_Exchange_XiangSiJie_Name[5] = SeventhFestivalTopList_ExchangeFrame_XS5_Text1
	SeventhFestivalTopList_Exchange_XiangSiJie_Name[6] = SeventhFestivalTopList_ExchangeFrame_XS6_Text1
	SeventhFestivalTopList_Exchange_XiangSiJie_Name[7] = SeventhFestivalTopList_ExchangeFrame_XS7_Text1
	SeventhFestivalTopList_Exchange_XiangSiJie_Name[8] = SeventhFestivalTopList_ExchangeFrame_XS8_Text1
	SeventhFestivalTopList_Exchange_XiangSiJie_Name[9] = SeventhFestivalTopList_ExchangeFrame_XS9_Text1
	SeventhFestivalTopList_Exchange_XiangSiJie_Name[10] = SeventhFestivalTopList_ExchangeFrame_XS10_Text1
	SeventhFestivalTopList_Exchange_XiangSiJie_Name[11] = SeventhFestivalTopList_ExchangeFrame_XS11_Text1

	SeventhFestivalTopList_Exchange_XiangSiJie_Text[1] = SeventhFestivalTopList_ExchangeFrame_XS1_Text2
	SeventhFestivalTopList_Exchange_XiangSiJie_Text[2] = SeventhFestivalTopList_ExchangeFrame_XS2_Text2
	SeventhFestivalTopList_Exchange_XiangSiJie_Text[3] = SeventhFestivalTopList_ExchangeFrame_XS3_Text2
	SeventhFestivalTopList_Exchange_XiangSiJie_Text[4] = SeventhFestivalTopList_ExchangeFrame_XS4_Text2
	SeventhFestivalTopList_Exchange_XiangSiJie_Text[5] = SeventhFestivalTopList_ExchangeFrame_XS5_Text2
	SeventhFestivalTopList_Exchange_XiangSiJie_Text[6] = SeventhFestivalTopList_ExchangeFrame_XS6_Text2
	SeventhFestivalTopList_Exchange_XiangSiJie_Text[7] = SeventhFestivalTopList_ExchangeFrame_XS7_Text2
	SeventhFestivalTopList_Exchange_XiangSiJie_Text[8] = SeventhFestivalTopList_ExchangeFrame_XS8_Text2
	SeventhFestivalTopList_Exchange_XiangSiJie_Text[9] = SeventhFestivalTopList_ExchangeFrame_XS9_Text2
	SeventhFestivalTopList_Exchange_XiangSiJie_Text[10] = SeventhFestivalTopList_ExchangeFrame_XS10_Text2
	SeventhFestivalTopList_Exchange_XiangSiJie_Text[11] = SeventhFestivalTopList_ExchangeFrame_XS11_Text2
	
end

function SeventhFestivalTopList_LeiJi_InitCtrl()
	g_SeventhFestivalTopList_LeiJi_Text1[1] = SeventhFestivalTopList_Leiji_Item1_Text
	g_SeventhFestivalTopList_LeiJi_Text1[2] = SeventhFestivalTopList_Leiji_Item2_Text
	g_SeventhFestivalTopList_LeiJi_Text1[3] = SeventhFestivalTopList_Leiji_Item3_Text
	g_SeventhFestivalTopList_LeiJi_Text1[4] = SeventhFestivalTopList_Leiji_Item4_Text
	g_SeventhFestivalTopList_LeiJi_Text1[5] = SeventhFestivalTopList_Leiji_Item5_Text
	g_SeventhFestivalTopList_LeiJi_Text1[6] = SeventhFestivalTopList_Leiji_Item6_Text
	
	g_SeventhFestivalTopList_LeiJi_Text2[1] = SeventhFestivalTopList_Leiji_Item1_Text2
	g_SeventhFestivalTopList_LeiJi_Text2[2] = SeventhFestivalTopList_Leiji_Item2_Text2
	g_SeventhFestivalTopList_LeiJi_Text2[3] = SeventhFestivalTopList_Leiji_Item3_Text2
	g_SeventhFestivalTopList_LeiJi_Text2[4] = SeventhFestivalTopList_Leiji_Item4_Text2
	g_SeventhFestivalTopList_LeiJi_Text2[5] = SeventhFestivalTopList_Leiji_Item5_Text2
	g_SeventhFestivalTopList_LeiJi_Text2[6] = SeventhFestivalTopList_Leiji_Item6_Text2
	
	g_SeventhFestivalTopList_LeiJi_Text3[1] = SeventhFestivalTopList_Leiji_Item1_Text3
	g_SeventhFestivalTopList_LeiJi_Text3[2] = SeventhFestivalTopList_Leiji_Item2_Text3
	g_SeventhFestivalTopList_LeiJi_Text3[3] = SeventhFestivalTopList_Leiji_Item3_Text3
	g_SeventhFestivalTopList_LeiJi_Text3[4] = SeventhFestivalTopList_Leiji_Item4_Text3
	g_SeventhFestivalTopList_LeiJi_Text3[5] = SeventhFestivalTopList_Leiji_Item5_Text3
	g_SeventhFestivalTopList_LeiJi_Text3[6] = SeventhFestivalTopList_Leiji_Item6_Text3
	
	g_SeventhFestivalTopList_LeiJi_Action[1] = SeventhFestivalTopList_Leiji_Item1_Button
	g_SeventhFestivalTopList_LeiJi_Action[2] = SeventhFestivalTopList_Leiji_Item2_Button
	g_SeventhFestivalTopList_LeiJi_Action[3] = SeventhFestivalTopList_Leiji_Item3_Button
	g_SeventhFestivalTopList_LeiJi_Action[4] = SeventhFestivalTopList_Leiji_Item4_Button
	g_SeventhFestivalTopList_LeiJi_Action[5] = SeventhFestivalTopList_Leiji_Item5_Button
	g_SeventhFestivalTopList_LeiJi_Action[6] = SeventhFestivalTopList_Leiji_Item6_Button
	
	g_SeventhFestivalTopList_LeiJi_Button[1] = SeventhFestivalTopList_Leiji_Item1_Icon
	g_SeventhFestivalTopList_LeiJi_Button[2] = SeventhFestivalTopList_Leiji_Item2_Icon
	g_SeventhFestivalTopList_LeiJi_Button[3] = SeventhFestivalTopList_Leiji_Item3_Icon
	g_SeventhFestivalTopList_LeiJi_Button[4] = SeventhFestivalTopList_Leiji_Item4_Icon
	g_SeventhFestivalTopList_LeiJi_Button[5] = SeventhFestivalTopList_Leiji_Item5_Icon
	g_SeventhFestivalTopList_LeiJi_Button[6] = SeventhFestivalTopList_Leiji_Item6_Icon
	
	g_SeventhFestivalTopList_LeiJi_Tips[1] = SeventhFestivalTopList_Leiji_Item1_Icon_Tips
	g_SeventhFestivalTopList_LeiJi_Tips[2] = SeventhFestivalTopList_Leiji_Item2_Icon_Tips
	g_SeventhFestivalTopList_LeiJi_Tips[3] = SeventhFestivalTopList_Leiji_Item3_Icon_Tips
	g_SeventhFestivalTopList_LeiJi_Tips[4] = SeventhFestivalTopList_Leiji_Item4_Icon_Tips
	g_SeventhFestivalTopList_LeiJi_Tips[5] = SeventhFestivalTopList_Leiji_Item5_Icon_Tips
	g_SeventhFestivalTopList_LeiJi_Tips[6] = SeventhFestivalTopList_Leiji_Item6_Icon_Tips
	
	g_SeventhFestivalTopList_LeiJi_Image[1] = SeventhFestivalTopList_Leiji_Item1_Image
	g_SeventhFestivalTopList_LeiJi_Image[2] = SeventhFestivalTopList_Leiji_Item2_Image
	g_SeventhFestivalTopList_LeiJi_Image[3] = SeventhFestivalTopList_Leiji_Item3_Image
	g_SeventhFestivalTopList_LeiJi_Image[4] = SeventhFestivalTopList_Leiji_Item4_Image
	g_SeventhFestivalTopList_LeiJi_Image[5] = SeventhFestivalTopList_Leiji_Item5_Image
	g_SeventhFestivalTopList_LeiJi_Image[6] = SeventhFestivalTopList_Leiji_Item6_Image
	
end

--===============================================
-- OnEvent()
--===============================================
function SeventhFestivalTopList_OnEvent(event)

	if (event  == "UI_COMMAND") and (tonumber(arg0) == 891396) then
		--ÉèÖÃµ±Ç°Ò³
		local npage = Get_XParam_INT(0)
		if npage == 4 then
			if this:IsVisible() and g_SeventhFestivalTopList_CurPage == 3 then
				SeventhFestivalTopList_Rank_ShowRedPoint()
				SeventhFestivalTopList_LeiJiAward_Update()
			end
		elseif npage == 5 then
			if this:IsVisible() then
				SeventhFestivalTopList_Rank_ShowRedPoint()
			end
		else
			if npage < 1 or npage > 3 then
				return
			end
			g_SeventhFestivalTopList_CurPage = 1;   --»¨°ñ
			g_SeventhFestivalTopList_FlowerSubPage = npage;
			g_SeventhFestivalTopList_Btn_Page[g_SeventhFestivalTopList_CurPage] : SetCheck(1)
			
			--ÏÔÊ¾×´Ì¬
			local state1 = Get_XParam_INT(1)
			local state2 = Get_XParam_INT(2)
			local state3 = Get_XParam_INT(3)
			if state1 ~= nil and state1 >= 0 and 
				state2 ~= nil and state2 >= 0 and 
				state3 ~= nil and state3 >= 0 then
				SeventhFestivalTopList_Rank_ShowState(state1, state2, state3)
			end
			
			--ÏÔÊ¾µ¹¼ÆÊ±
			local strTime = Get_XParam_STR(0)
			if strTime ~= nil then
				SeventhFestivalTopList_Ranking_CountDown:SetText("#{QRPHB_150113_9}"..strTime)
			end
		end
	elseif (event == "OPEN_QIXI_TOPLIST") then
		--ÏÔÊ¾ÅÅÐÐ°ñ
		SeventhFestivalTopList_Rank_ShowRedPoint()
		for i=1, 3 do
			if i ~= index then
				g_SeventhFestivalTopList_Btn_FlowerPage[i]:SetCheck(0);
			end
		end	
		this:Show()
		
		--ÏÔÊ¾ÅÅÐÐ°ñ
		g_SeventhFestivalTopList_PresentRanking_CurPage = 0
		g_SeventhFestivalTopList_ReceiveRanking_CurPage = 0
		SeventhFestivalTopList_Rank_ShowTopList()
	elseif (event == "ADJEST_UI_POS") then
		SeventhFestivalTopList_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		SeventhFestivalTopList_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		SeventhFestivalTopList_Close_Click()
	elseif event == "UPDATE_QINGRENJIE_MD" and this:IsVisible() then	
		--ÇéÈË½áÊýÁ¿
		SeventhFestivalTopList_Exchange_UpdateQingRenJieCount()
		--³ÕÇéÓñÊýÁ¿
		SeventhFestivalTopList_Exchange_UpdateChiqingyuCount()
		--ÏàË¼½áÊýÁ¿
		SeventhFestivalTopList_Exchange_UpdateXiangSiJieCount()
	elseif (event  == "UI_COMMAND") and (tonumber(arg0) == 89139602) then
		local npage = Get_XParam_INT(0)
		if npage < 1 or npage > 3 then
			return
		end
		g_SeventhFestivalTopList_SelfSendNum = Get_XParam_INT(1)
		g_SeventhFestivalTopList_SelfReceiveNum = Get_XParam_INT(2)
		g_SeventhFestivalTopList_AllSendNum = Get_XParam_INT(3)
		SeventhFestivalTopList_Present_Me_Top1_Count:SetText( ScriptGlobal_Format("#{QXLS_220517_13}", tostring(g_SeventhFestivalTopList_SelfSendNum)))
		SeventhFestivalTopList_Receive_Me_Top1_Count:SetText( ScriptGlobal_Format("#{QXLS_220517_13}", tostring(g_SeventhFestivalTopList_SelfReceiveNum)))
		SeventhFestivalTopList_LeiJiAward_Update()
	end
end

--===============================================
-- ÒÔÏÂÎª½çÃæ¸üÐÂÏÔÊ¾
--===============================================
--ÏÔÊ¾ÅÅÐÐ°ñ×´Ì¬
function SeventhFestivalTopList_Rank_ShowState(state1, state2, state3)

	g_SeventhFestivalTopList_AllState[1] = state1;
	g_SeventhFestivalTopList_AllState[2] = state2;
	g_SeventhFestivalTopList_AllState[3] = state3;
	g_SeventhFestivalTopList_State = g_SeventhFestivalTopList_AllState[g_SeventhFestivalTopList_FlowerSubPage];
	
end

--ÏÔÊ¾ÅÅÐÐ°ñ
function SeventhFestivalTopList_Rank_ShowTopList()

--ÓÐÐ§ÐÔÅÐ¶Ï
	if g_SeventhFestivalTopList_CurPage ~= 1 then
		return
	end	
	if g_SeventhFestivalTopList_FlowerSubPage < 1 or g_SeventhFestivalTopList_FlowerSubPage > 3 then
		return
	end
		
--ÉèÖÃÓÒ²à°´Å¥×´Ì¬
	g_SeventhFestivalTopList_Btn_FlowerPage[g_SeventhFestivalTopList_FlowerSubPage]:SetCheck(1);
	
--Òþ²Ø¶Ò½±
	SeventhFestivalTopList_Exchange_Client:Hide()
	SeventhFestivalTopList_Leiji_Client:Hide()
	
--ÏÔÊ¾ÅÅÐÐ°ñ
	SeventhFestivalTopList_Ranking_Frame:Show()	

--ÏÔÊ¾»î¶¯ËµÃ÷
	SeventhFestivalTopList_Ranking_Info:SetText(g_SeventhFestivalTopList_Info[g_SeventhFestivalTopList_FlowerSubPage].desc)
	
	SeventhFestivalTopList_Present_TitleName:SetText(g_SeventhFestivalTopList_Info[g_SeventhFestivalTopList_FlowerSubPage].sendtitle)
	SeventhFestivalTopList_Receive_TitleName:SetText(g_SeventhFestivalTopList_Info[g_SeventhFestivalTopList_FlowerSubPage].receivetitle)
	
	SeventhFestivalTopList_Rank_ShowTopListPage();
	
	SeventhFestivalTopList_Present_ShowSelfRank()
	SeventhFestivalTopList_Receive_ShowSelfRank()
	
end

--ÏÔÊ¾ÅÅÐÐ°ñ
function SeventhFestivalTopList_Rank_ShowTopListPage()

--ÏÔÊ¾ËÍ»¨°ñµ¥
	SeventhFestivalTopList_Present_ShowRank()
	
--ÏÔÊ¾ÊÕ»¨°ñµ¥
	SeventhFestivalTopList_Receive_ShowRank()	
	
end

function SeventhFestivalTopList_Present_ShowRank()

--ÏÔÊ¾ËÍ»¨°ñµ¥
	local strDefName = SeventhFestivalTopList_Rank_DefaultName()
	local sendBonus = g_SeventhFestivalTopList_SendBonus[g_SeventhFestivalTopList_FlowerSubPage];
	
--³õÊ¼»¯½±Àø¿Ø¼þ
	for i=1, g_SeventhFestivalTopList_Ranking_CountPerPage do
		g_SeventhFestivalTopList_Present_BonusAction1[i]:Hide();
		g_SeventhFestivalTopList_Present_BonusAction2[i]:Hide();
		g_SeventhFestivalTopList_Present_BonusAction3[i]:Hide();
		g_SeventhFestivalTopList_Present_BonusPreview1[i]:Hide();
		g_SeventhFestivalTopList_Present_BonusPreview2[i]:Hide();
		g_SeventhFestivalTopList_Present_BonusPreview3[i]:Hide();
		g_SeventhFestivalTopList_Receive_BonusAction1[i]:Hide();
		g_SeventhFestivalTopList_Receive_BonusAction2[i]:Hide();
		g_SeventhFestivalTopList_Receive_BonusAction3[i]:Hide();
		g_SeventhFestivalTopList_Receive_BonusPreview1[i]:Hide();
		g_SeventhFestivalTopList_Receive_BonusPreview2[i]:Hide();
		g_SeventhFestivalTopList_Receive_BonusPreview3[i]:Hide();
	end
	
	SeventhFestivalTopList_Present_CurrentlyPage:SetText( ScriptGlobal_Format("#{QXLS_220517_11}", g_SeventhFestivalTopList_PresentRanking_CurPage+1 ) );
	
--ÉÏÒ»Ò³
	if g_SeventhFestivalTopList_PresentRanking_CurPage > 0 then
		SeventhFestivalTopList_Present_UpPage:Enable();
	else
		SeventhFestivalTopList_Present_UpPage:Disable();
	end
	
--ÏÂÒ»Ò³
	if (g_SeventhFestivalTopList_PresentRanking_CurPage+1) * g_SeventhFestivalTopList_Ranking_CountPerPage < g_SeventhFestivalTopList_Ranking_Count then
		SeventhFestivalTopList_Present_DownPage:Enable();
	else
		SeventhFestivalTopList_Present_DownPage:Disable();
	end
	SeventhFestivalTopList_Ranking_GetAward1:SetToolTip( g_SeventhFestivalTopList_Info[g_SeventhFestivalTopList_FlowerSubPage].szSendBonusTip )  
	
	for i=1, g_SeventhFestivalTopList_Ranking_CountPerPage do
		local nRank = g_SeventhFestivalTopList_Ranking_CountPerPage * g_SeventhFestivalTopList_PresentRanking_CurPage + i;
		
		g_SeventhFestivalTopList_Present_Num[i]:SetProperty("Image", SeventhFestivalTopList_RankingImage[nRank])
		--¸üÐÂÊý¾Ý
		local index,name,score,isGetBonus,szGuid = DataPool:Lua_GetQixiSendTopListInfo(nRank-1)
		if index ~= nil and index >= 0 and name ~= "" then
			g_SeventhFestivalTopList_Present_Name[i]:SetText( ScriptGlobal_Format("#{QXLS_220517_12}", name ) );
			
			local scoreStr = ScriptGlobal_Format("#{QXLS_220517_13}", tostring(score))
			g_SeventhFestivalTopList_Present_Score[i]:SetText(scoreStr)
		else
			--³õÊ¼»¯Ä¬ÈÏÖµ
			g_SeventhFestivalTopList_Present_Name[i]:SetText(strDefName) --¡°ÐéÎ»ÒÔ´ý¡±»òÕß¡°Î´ÄÜ¾ö³ö¡±
			
			local scoreStr = ScriptGlobal_Format("#{QXLS_220517_13}", " ")
			g_SeventhFestivalTopList_Present_Score[i]:SetText(scoreStr)
		end
		
		--Ô½ÄÏ369ÆÁ±Î4-20ÃûµÄ½±Àø
		if nRank > 3 then
			continue
		end
		
		--½±Àø
		local nBonusRank = SeventhFestivalTopList_ConvertToBonusRank( nRank )
		if sendBonus[nBonusRank] ~= nil then
			if sendBonus[nBonusRank].itemId1 > 0 then
				local theAction = DataPool:CreateActionItemForShow(sendBonus[nBonusRank].itemId1, 1);
				if theAction:GetID() ~= 0 then
					g_SeventhFestivalTopList_Present_BonusAction1[i]:SetActionItem(theAction:GetID())
					g_SeventhFestivalTopList_Present_BonusAction1[i]:Show();
				end
				if sendBonus[nBonusRank].preview == 1 then
					g_SeventhFestivalTopList_Present_BonusPreview1[i]:Show();
				end
			end
			
			if sendBonus[nBonusRank].itemId2 > 0 then
				local theAction = DataPool:CreateActionItemForShow(sendBonus[nBonusRank].itemId2, 1);
				if theAction:GetID() ~= 0 then
					g_SeventhFestivalTopList_Present_BonusAction2[i]:SetActionItem(theAction:GetID())
					g_SeventhFestivalTopList_Present_BonusAction2[i]:Show()
				end
				if sendBonus[nBonusRank].preview == 2 then
					g_SeventhFestivalTopList_Present_BonusPreview2[i]:Show();
				end
			end
			
			if sendBonus[nBonusRank].itemId3 > 0 then
				local theAction = DataPool:CreateActionItemForShow(sendBonus[nBonusRank].itemId3, 1);
				if theAction:GetID() ~= 0 then
					g_SeventhFestivalTopList_Present_BonusAction3[i]:SetActionItem(theAction:GetID())
					g_SeventhFestivalTopList_Present_BonusAction3[i]:Show();
				end
				if sendBonus[nBonusRank].preview == 3 then
					g_SeventhFestivalTopList_Present_BonusPreview3[i]:Show();
				end
			end
			
		end
	end
	
end

function SeventhFestivalTopList_Present_ShowSelfRank()
	
	g_SeventhFestivalTopList_SelfPresentRank = 0;
	local szSelfName = Player:GetName();
	local szSelfGuid = GetSelfGUID();
	--local nSelfSendNum =  DataPool:GetPlayerMission_DataRound(g_SeventhFestivalTopList_Info[g_SeventhFestivalTopList_FlowerSubPage].sendmd)
	local nSelfSendNum =  g_SeventhFestivalTopList_SelfSendNum
	local sendBonus = g_SeventhFestivalTopList_SendBonus[g_SeventhFestivalTopList_FlowerSubPage];
	
	for i=1, g_SeventhFestivalTopList_Ranking_Count do		
		local index,name,score,isGetBonus,szGuid = DataPool:Lua_GetQixiSendTopListInfo(i-1)
		if index ~= nil and index >= 0 and szGuid ~= "" then
			if szGuid == szSelfGuid and nSelfSendNum == score then
				g_SeventhFestivalTopList_SelfPresentRank = i;
			end
		end
	end
	
	-- Íæ¼Ò×Ô¼ºµÄËÍ»¨ÐÅÏ¢
	if g_SeventhFestivalTopList_SelfPresentRank > 0 and SeventhFestivalTopList_RankingImage[g_SeventhFestivalTopList_SelfPresentRank] ~= nil then
		SeventhFestivalTopList_Present_Me_Top1_Num_Icon:SetProperty("Image", SeventhFestivalTopList_RankingImage[g_SeventhFestivalTopList_SelfPresentRank])
		SeventhFestivalTopList_Present_Me_Top1_Num_Icon:Show();
		SeventhFestivalTopList_Present_Me_Top1_Lost:Hide();
	else
		SeventhFestivalTopList_Present_Me_Top1_Lost:SetText( "#{QXLS_220517_53}" );
		SeventhFestivalTopList_Present_Me_Top1_Num_Icon:Hide();
		SeventhFestivalTopList_Present_Me_Top1_Lost:Show();
	end
	SeventhFestivalTopList_Present_Me_Top1_Name:SetText( ScriptGlobal_Format("#{QXLS_220517_12}", szSelfName ) );
	--SeventhFestivalTopList_Present_Me_Top1_Count:SetText( ScriptGlobal_Format("#{QXLS_220517_13}", tostring(nSelfSendNum)) );
	SeventhFestivalTopList_Present_Me_Top1_Count:SetText( ScriptGlobal_Format("#{QXLS_220517_13}", tostring(g_SeventhFestivalTopList_SelfSendNum)) );
	SeventhFestivalTopList_Present_Me_Item_Button1:Hide();
	SeventhFestivalTopList_Present_Me_Item_Button2:Hide();
	SeventhFestivalTopList_Present_Me_Item_Button3:Hide();
	SeventhFestivalTopList_Present_Me_Item_Preview1:Hide();
	SeventhFestivalTopList_Present_Me_Item_Preview2:Hide();
	SeventhFestivalTopList_Present_Me_Item_Preview3:Hide();
	
	local nSelfPresentBonusRank = SeventhFestivalTopList_ConvertToBonusRank( g_SeventhFestivalTopList_SelfPresentRank )
	if sendBonus[nSelfPresentBonusRank] ~= nil then
		if sendBonus[nSelfPresentBonusRank].itemId1 > 0 then
			local theAction = DataPool:CreateActionItemForShow(sendBonus[nSelfPresentBonusRank].itemId1, 1);
			if theAction:GetID() ~= 0 then
				SeventhFestivalTopList_Present_Me_Item_Button1:SetActionItem(theAction:GetID())
				SeventhFestivalTopList_Present_Me_Item_Button1:Show();
			end
			if sendBonus[nSelfPresentBonusRank].preview == 1 then
				SeventhFestivalTopList_Present_Me_Item_Preview1:Show();
			end
		end
			
		if sendBonus[nSelfPresentBonusRank].itemId2 > 0 then
			local theAction = DataPool:CreateActionItemForShow(sendBonus[nSelfPresentBonusRank].itemId2, 1);
			if theAction:GetID() ~= 0 then
				SeventhFestivalTopList_Present_Me_Item_Button2:SetActionItem(theAction:GetID())
				SeventhFestivalTopList_Present_Me_Item_Button2:Show();
			end
			if sendBonus[nSelfPresentBonusRank].preview == 2 then
				SeventhFestivalTopList_Present_Me_Item_Preview2:Show();
			end
		end
		
		if sendBonus[nSelfPresentBonusRank].itemId3 > 0 then
			local theAction = DataPool:CreateActionItemForShow(sendBonus[nSelfPresentBonusRank].itemId3, 1);
			if theAction:GetID() ~= 0 then
				SeventhFestivalTopList_Present_Me_Item_Button3:SetActionItem(theAction:GetID())
				SeventhFestivalTopList_Present_Me_Item_Button3:Show();
			end
			if sendBonus[nSelfPresentBonusRank].preview == 3 then
				SeventhFestivalTopList_Present_Me_Item_Preview3:Show();
			end
		end
	end
end

function SeventhFestivalTopList_Receive_ShowRank()
	
--ÏÔÊ¾ËÍ»¨°ñµ¥
	local strDefName = SeventhFestivalTopList_Rank_DefaultName()
	local receiveBonus = g_SeventhFestivalTopList_ReceiveBonus[g_SeventhFestivalTopList_FlowerSubPage];
	SeventhFestivalTopList_Receive_CurrentlyPage:SetText( ScriptGlobal_Format("#{QXLS_220517_11}", g_SeventhFestivalTopList_ReceiveRanking_CurPage+1 ) );
	
--ÉÏÒ»Ò³
	if g_SeventhFestivalTopList_ReceiveRanking_CurPage > 0 then
		SeventhFestivalTopList_Receive_UpPage:Enable();
	else
		SeventhFestivalTopList_Receive_UpPage:Disable();
	end
	
--ÏÂÒ»Ò³
	if (g_SeventhFestivalTopList_ReceiveRanking_CurPage+1) * g_SeventhFestivalTopList_Ranking_CountPerPage < g_SeventhFestivalTopList_Ranking_Count then
		SeventhFestivalTopList_Receive_DownPage:Enable();
	else
		SeventhFestivalTopList_Receive_DownPage:Disable();
	end
	SeventhFestivalTopList_Ranking_GetAward2:SetToolTip( g_SeventhFestivalTopList_Info[g_SeventhFestivalTopList_FlowerSubPage].szReceiveBonusTip )  
	
	for i=1, g_SeventhFestivalTopList_Ranking_CountPerPage do
		local nRank = g_SeventhFestivalTopList_Ranking_CountPerPage * g_SeventhFestivalTopList_ReceiveRanking_CurPage + i;
	
		g_SeventhFestivalTopList_Receive_Num[i]:SetProperty("Image", SeventhFestivalTopList_RankingImage[nRank])
		
		--¸üÐÂÊý¾Ý
		local index,name,score,isGetBonus,szGuid = DataPool:Lua_GetQixiReceiveTopListInfo(nRank-1)
		if index ~= nil and index >= 0 and name ~= "" then
			g_SeventhFestivalTopList_Receive_Name[i]:SetText( ScriptGlobal_Format("#{QXLS_220517_12}", name ) )
			local scoreStr = ScriptGlobal_Format("#{QXLS_220517_13}", tostring(score))
			g_SeventhFestivalTopList_Receive_Score[i]:SetText(scoreStr)
		else
			--³õÊ¼»¯Ä¬ÈÏÖµ
			g_SeventhFestivalTopList_Receive_Name[i]:SetText(strDefName)--¡°ÐéÎ»ÒÔ´ý¡±»òÕß¡°Î´ÄÜ¾ö³ö¡±
			local scoreStr = ScriptGlobal_Format("#{QXLS_220517_13}", " ")
			g_SeventhFestivalTopList_Receive_Score[i]:SetText(scoreStr)
		end
		
		--Ô½ÄÏ369ÆÁ±Î4-20ÃûµÄ½±Àø
		if nRank > 3 then
			continue
		end
		
		--½±Àø
		local nBonusRank = SeventhFestivalTopList_ConvertToBonusRank( nRank )
		if receiveBonus[nBonusRank] ~= nil then
			if receiveBonus[nBonusRank].itemId1 > 0 then
				local theAction = DataPool:CreateActionItemForShow(receiveBonus[nBonusRank].itemId1, 1);
				if theAction:GetID() ~= 0 then
					g_SeventhFestivalTopList_Receive_BonusAction1[i]:SetActionItem(theAction:GetID())
					g_SeventhFestivalTopList_Receive_BonusAction1[i]:Show();
				end
				
				if receiveBonus[nBonusRank].preview == 1 then
					g_SeventhFestivalTopList_Receive_BonusPreview1[i]:Show();
				end
			end
			
			if receiveBonus[nBonusRank].itemId2 > 0 then
				local theAction = DataPool:CreateActionItemForShow(receiveBonus[nBonusRank].itemId2, 1);
				if theAction:GetID() ~= 0 then
					g_SeventhFestivalTopList_Receive_BonusAction2[i]:SetActionItem(theAction:GetID())
					g_SeventhFestivalTopList_Receive_BonusAction2[i]:Show();
				end
				
				if receiveBonus[nBonusRank].preview == 2 then
					g_SeventhFestivalTopList_Receive_BonusPreview2[i]:Show();
				end
			end
			
			if receiveBonus[nBonusRank].itemId3 > 0 then
				local theAction = DataPool:CreateActionItemForShow(receiveBonus[nBonusRank].itemId3, 1);
				if theAction:GetID() ~= 0 then
					g_SeventhFestivalTopList_Receive_BonusAction3[i]:SetActionItem(theAction:GetID())
					g_SeventhFestivalTopList_Receive_BonusAction3[i]:Show();
				end
				
				if receiveBonus[nBonusRank].preview == 3 then
					g_SeventhFestivalTopList_Receive_BonusPreview3[i]:Show();
				end
			end
			
		end
		
	end
	
end

function SeventhFestivalTopList_Receive_ShowSelfRank()
	
	g_SeventhFestivalTopList_SelfReceiveRank = 0;
	local szSelfName = Player:GetName();
	local szSelfGuid = GetSelfGUID();
	--local nSelfReceiveNum = DataPool:GetPlayerMission_DataRound(g_SeventhFestivalTopList_Info[g_SeventhFestivalTopList_FlowerSubPage].receivemd)
	local nSelfReceiveNum = g_SeventhFestivalTopList_SelfReceiveNum
	local receiveBonus = g_SeventhFestivalTopList_ReceiveBonus[g_SeventhFestivalTopList_FlowerSubPage];

	for i=1, g_SeventhFestivalTopList_Ranking_Count do
		
		local index,name,score,isGetBonus,szGuid = DataPool:Lua_GetQixiReceiveTopListInfo(i-1)
		if index ~= nil and index >= 0 and szGuid ~= "" then
			if szGuid == szSelfGuid and nSelfReceiveNum == score then
				g_SeventhFestivalTopList_SelfReceiveRank = i;
			end
		end
	end
	
	-- Íæ¼Ò×Ô¼ºµÄÊÕ»¨ÐÅÏ¢
	if g_SeventhFestivalTopList_SelfReceiveRank > 0 and SeventhFestivalTopList_RankingImage[g_SeventhFestivalTopList_SelfReceiveRank] ~= nil then
		SeventhFestivalTopList_Receive_Me_Top1_Num_Icon:SetProperty("Image", SeventhFestivalTopList_RankingImage[g_SeventhFestivalTopList_SelfReceiveRank])
		SeventhFestivalTopList_Receive_Me_Top1_Num_Icon:Show();
		SeventhFestivalTopList_Receive_Me_Top1_Lost:Hide();
	else
		SeventhFestivalTopList_Receive_Me_Top1_Lost:SetText( "#{QXLS_220517_53}" );
		SeventhFestivalTopList_Receive_Me_Top1_Num_Icon:Hide();
		SeventhFestivalTopList_Receive_Me_Top1_Lost:Show();
	end

	SeventhFestivalTopList_Receive_Me_Top1_Name:SetText( ScriptGlobal_Format("#{QXLS_220517_12}", szSelfName ) );
	--SeventhFestivalTopList_Receive_Me_Top1_Count:SetText( ScriptGlobal_Format("#{QXLS_220517_13}", tostring(nSelfReceiveNum)) );
	SeventhFestivalTopList_Receive_Me_Top1_Count:SetText( ScriptGlobal_Format("#{QXLS_220517_13}", tostring(g_SeventhFestivalTopList_SelfReceiveNum)) );
	SeventhFestivalTopList_Receive_Me_Item_Button1:Hide();
	SeventhFestivalTopList_Receive_Me_Item_Button2:Hide();
	SeventhFestivalTopList_Receive_Me_Item_Button3:Hide();
	SeventhFestivalTopList_Receive_Me_Item_Preview1:Hide();
	SeventhFestivalTopList_Receive_Me_Item_Preview2:Hide();
	SeventhFestivalTopList_Receive_Me_Item_Preview3:Hide();
	
	local nSelfReceiveBonusRank = SeventhFestivalTopList_ConvertToBonusRank( g_SeventhFestivalTopList_SelfReceiveRank )
	if receiveBonus[nSelfReceiveBonusRank] ~= nil then
		if receiveBonus[nSelfReceiveBonusRank].itemId1 > 0 then
			local theAction = DataPool:CreateActionItemForShow(receiveBonus[nSelfReceiveBonusRank].itemId1, 1);
			if theAction:GetID() ~= 0 then
				SeventhFestivalTopList_Receive_Me_Item_Button1:SetActionItem(theAction:GetID())
				SeventhFestivalTopList_Receive_Me_Item_Button1:Show();
			end
			if receiveBonus[nSelfReceiveBonusRank].preview == 1 then
				SeventhFestivalTopList_Receive_Me_Item_Preview1:Show();
			end
		end
			
		if receiveBonus[nSelfReceiveBonusRank].itemId2 > 0 then
			local theAction = DataPool:CreateActionItemForShow(receiveBonus[nSelfReceiveBonusRank].itemId2, 1);
			if theAction:GetID() ~= 0 then
				SeventhFestivalTopList_Receive_Me_Item_Button2:SetActionItem(theAction:GetID())
				SeventhFestivalTopList_Receive_Me_Item_Button2:Show();
			end
			if receiveBonus[nSelfReceiveBonusRank].preview == 2 then
				SeventhFestivalTopList_Receive_Me_Item_Preview2:Show();
			end
		end
		
		if receiveBonus[nSelfReceiveBonusRank].itemId3 > 0 then
			local theAction = DataPool:CreateActionItemForShow(receiveBonus[nSelfReceiveBonusRank].itemId3, 1);
			if theAction:GetID() ~= 0 then
				SeventhFestivalTopList_Receive_Me_Item_Button3:SetActionItem(theAction:GetID())
				SeventhFestivalTopList_Receive_Me_Item_Button3:Show();
			end
			if receiveBonus[nSelfReceiveBonusRank].preview == 3 then
				SeventhFestivalTopList_Receive_Me_Item_Preview3:Show();
			end
		end
		
	end
end


--Ô¤ÀÀ½±Àø
function SeventhFestivalTopList_Present_OnPreview( nType, index )

	--ÓÐÐ§ÐÔÅÐ¶Ï
	if g_SeventhFestivalTopList_CurPage ~= 1 then
		return
	end
	if g_SeventhFestivalTopList_FlowerSubPage < 1 or g_SeventhFestivalTopList_FlowerSubPage > 3 then
		return
	end
	
	if nType ~= 1 and nType ~= 2 and nType ~= 3 then
		return
	end
	
	if index < 1 or index > 5 then
		return
	end
	
	local sendBonus = g_SeventhFestivalTopList_SendBonus[g_SeventhFestivalTopList_FlowerSubPage];
	local nRank = g_SeventhFestivalTopList_Ranking_CountPerPage * g_SeventhFestivalTopList_PresentRanking_CurPage + index;
	if nRank < 1 or nRank > g_SeventhFestivalTopList_Ranking_Count then
		return
	end
	
	local nBonusRank = SeventhFestivalTopList_ConvertToBonusRank( nRank )
	local nBonusId = -1;
	if sendBonus[nBonusRank].preview == 1 then
		nBonusId = sendBonus[nBonusRank].itemId1
	elseif sendBonus[nBonusRank].preview == 2 then
		nBonusId = sendBonus[nBonusRank].itemId2
	elseif sendBonus[nBonusRank].preview == 3 then
		nBonusId = sendBonus[nBonusRank].itemId3
	end
	
	if g_SeventhFestivalTopList_PreviewInfo[nBonusId] == nil then
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID(888051)
		Set_XSCRIPT_Function_Name("DressPreview")
		Set_XSCRIPT_Parameter(0, g_SeventhFestivalTopList_PreviewInfo[nBonusId].dressId )
		Set_XSCRIPT_Parameter(1, g_SeventhFestivalTopList_PreviewInfo[nBonusId].hairId )
		Set_XSCRIPT_Parameter(2, g_SeventhFestivalTopList_PreviewInfo[nBonusId].faceId )
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()

end

function SeventhFestivalTopList_Receive_OnPreview( nType, index )
	--ÓÐÐ§ÐÔÅÐ¶Ï
	if g_SeventhFestivalTopList_CurPage ~= 1 then
		return
	end
	if g_SeventhFestivalTopList_FlowerSubPage < 1 or g_SeventhFestivalTopList_FlowerSubPage > 3 then
		return
	end
	
	if nType ~= 1 and nType ~= 2 and nType ~= 3 then
		return
	end
	
	if index < 1 or index > 5 then
		return
	end
	
	local receiveBonus = g_SeventhFestivalTopList_ReceiveBonus[g_SeventhFestivalTopList_FlowerSubPage];
	local nRank = g_SeventhFestivalTopList_Ranking_CountPerPage * g_SeventhFestivalTopList_ReceiveRanking_CurPage + index;
	if nRank < 1 or nRank > g_SeventhFestivalTopList_Ranking_Count then
		return
	end
	
	local nBonusRank = SeventhFestivalTopList_ConvertToBonusRank( nRank )
	local nBonusId = -1;
	if receiveBonus[nBonusRank].preview == 1 then
		nBonusId = receiveBonus[nBonusRank].itemId1
	elseif receiveBonus[nBonusRank].preview == 2 then
		nBonusId = receiveBonus[nBonusRank].itemId2
	elseif receiveBonus[nBonusRank].preview == 3 then
		nBonusId = receiveBonus[nBonusRank].itemId3
	end
	
	if g_SeventhFestivalTopList_PreviewInfo[nBonusId] == nil then
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID(888051)
		Set_XSCRIPT_Function_Name("DressPreview")
		Set_XSCRIPT_Parameter(0, g_SeventhFestivalTopList_PreviewInfo[nBonusId].dressId )
		Set_XSCRIPT_Parameter(1, g_SeventhFestivalTopList_PreviewInfo[nBonusId].hairId )
		Set_XSCRIPT_Parameter(2, g_SeventhFestivalTopList_PreviewInfo[nBonusId].faceId )
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()

end

function SeventhFestivalTopList_Present_OnSelfPreview( nType )
	--ÓÐÐ§ÐÔÅÐ¶Ï
	if g_SeventhFestivalTopList_CurPage ~= 1 then
		return
	end
	if g_SeventhFestivalTopList_FlowerSubPage < 1 or g_SeventhFestivalTopList_FlowerSubPage > 3 then
		return
	end
	
	if nType ~= 1 and nType ~= 2 and nType ~= 3 then
		return
	end
	
	local sendBonus = g_SeventhFestivalTopList_SendBonus[g_SeventhFestivalTopList_FlowerSubPage];
	if g_SeventhFestivalTopList_SelfPresentRank < 1 or g_SeventhFestivalTopList_SelfPresentRank > g_SeventhFestivalTopList_Ranking_Count then
		return
	end
	
	local nBonusRank = SeventhFestivalTopList_ConvertToBonusRank( g_SeventhFestivalTopList_SelfPresentRank )
	local nBonusId = -1;
	if sendBonus[nBonusRank].preview == 1 then
		nBonusId = sendBonus[nBonusRank].itemId1
	elseif sendBonus[nBonusRank].preview == 2 then
		nBonusId = sendBonus[nBonusRank].itemId2
	elseif sendBonus[nBonusRank].preview == 3 then
		nBonusId = sendBonus[nBonusRank].itemId3
	end
	
	if g_SeventhFestivalTopList_PreviewInfo[nBonusId] == nil then
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID(888051)
		Set_XSCRIPT_Function_Name("DressPreview")
		Set_XSCRIPT_Parameter(0, g_SeventhFestivalTopList_PreviewInfo[nBonusId].dressId )
		Set_XSCRIPT_Parameter(1, g_SeventhFestivalTopList_PreviewInfo[nBonusId].hairId )
		Set_XSCRIPT_Parameter(2, g_SeventhFestivalTopList_PreviewInfo[nBonusId].faceId )
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

function SeventhFestivalTopList_Receive_OnSelfPreview( nType )
	--ÓÐÐ§ÐÔÅÐ¶Ï
	if g_SeventhFestivalTopList_CurPage ~= 1 then
		return
	end
	if g_SeventhFestivalTopList_FlowerSubPage < 1 or g_SeventhFestivalTopList_FlowerSubPage > 3 then
		return
	end
	
	if nType ~= 1 and nType ~= 2 and nType ~= 3 then
		return
	end
	
	local receiveBonus = g_SeventhFestivalTopList_ReceiveBonus[g_SeventhFestivalTopList_FlowerSubPage];
	if g_SeventhFestivalTopList_SelfReceiveRank < 1 or g_SeventhFestivalTopList_SelfReceiveRank > g_SeventhFestivalTopList_Ranking_Count then
		return
	end
	
	local nBonusRank = SeventhFestivalTopList_ConvertToBonusRank( g_SeventhFestivalTopList_SelfReceiveRank )
	local nBonusId = -1;
	if receiveBonus[nBonusRank].preview == 1 then
		nBonusId = receiveBonus[nBonusRank].itemId1
	elseif receiveBonus[nBonusRank].preview == 2 then
		nBonusId = receiveBonus[nBonusRank].itemId2
	elseif receiveBonus[nBonusRank].preview == 3 then
		nBonusId = receiveBonus[nBonusRank].itemId3
	end
	
	if g_SeventhFestivalTopList_PreviewInfo[nBonusId] == nil then
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID(888051)
		Set_XSCRIPT_Function_Name("DressPreview")
		Set_XSCRIPT_Parameter(0, g_SeventhFestivalTopList_PreviewInfo[nBonusId].dressId )
		Set_XSCRIPT_Parameter(1, g_SeventhFestivalTopList_PreviewInfo[nBonusId].hairId )
		Set_XSCRIPT_Parameter(2, g_SeventhFestivalTopList_PreviewInfo[nBonusId].faceId )
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

function SeventhFestivalTopList_QingRenJie_OnPreview(index)
	if g_SeventhFestivalTopList_Qingrenjie_Bonus[index] == nil then
		return
	end
	
	local nBonusId = g_SeventhFestivalTopList_Qingrenjie_Bonus[index].itemid;
	if nBonusId == nil then
		return
	end
	
	if g_SeventhFestivalTopList_PreviewInfo[nBonusId] == nil then
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID(888051)
		Set_XSCRIPT_Function_Name("DressPreview")
		Set_XSCRIPT_Parameter(0, g_SeventhFestivalTopList_PreviewInfo[nBonusId].dressId )
		Set_XSCRIPT_Parameter(1, g_SeventhFestivalTopList_PreviewInfo[nBonusId].hairId )
		Set_XSCRIPT_Parameter(2, g_SeventhFestivalTopList_PreviewInfo[nBonusId].faceId )
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

--Ë¢ÐÂ°ñµ¥
function SeventhFestivalTopList_Ranking_OnUpdate()

	--ÓÐÐ§ÐÔÅÐ¶Ï
	if g_SeventhFestivalTopList_CurPage ~= 1 then
		return
	end
	if g_SeventhFestivalTopList_FlowerSubPage < 1 or g_SeventhFestivalTopList_FlowerSubPage > 3 then
		return
	end
	
	SeventhFestivalTopList_RankClick_Refresh(g_SeventhFestivalTopList_FlowerSubPage)
	
end

--ÏÔÊ¾ÀÛ¼Æ½±Àø
function SeventhFestivalTopList_LeiJiAward_Update()

	--local nAllSendNum = DataPool:GetPlayerMission_DataRound(g_SeventhFestivalTopList_LeiJi_SendMD);
	local nAllSendNum = g_SeventhFestivalTopList_AllSendNum;
		
	for i=1, table.getn(SeventhFestivalTopList_LeiJi_Bonus) do
		g_SeventhFestivalTopList_LeiJi_Text1[i]:SetText( ScriptGlobal_Format("#{QXLS_220517_42}", SeventhFestivalTopList_LeiJi_Bonus[i].need) );
		if nAllSendNum >= SeventhFestivalTopList_LeiJi_Bonus[i].need then
			local szText = ScriptGlobal_Format( "#{QXLS_220517_44}", tostring(SeventhFestivalTopList_LeiJi_Bonus[i].need), tostring(SeventhFestivalTopList_LeiJi_Bonus[i].need) )
			g_SeventhFestivalTopList_LeiJi_Text2[i]:SetText( szText );	
			if Pneuma:GetMF(SeventhFestivalTopList_LeiJi_Bonus[i].MF) == 0 then
				g_SeventhFestivalTopList_LeiJi_Button[i]:Show();
				g_SeventhFestivalTopList_LeiJi_Tips[i]:Show();
				g_SeventhFestivalTopList_LeiJi_Image[i]:Hide();
			else
				g_SeventhFestivalTopList_LeiJi_Button[i]:Hide();
				g_SeventhFestivalTopList_LeiJi_Tips[i]:Hide();
				g_SeventhFestivalTopList_LeiJi_Image[i]:Show();
			end
		else
			local szText = ScriptGlobal_Format( "#{QXLS_220517_43}", tostring(nAllSendNum), tostring(SeventhFestivalTopList_LeiJi_Bonus[i].need) )
			g_SeventhFestivalTopList_LeiJi_Text2[i]:SetText( szText );	
				g_SeventhFestivalTopList_LeiJi_Button[i]:Show();
				g_SeventhFestivalTopList_LeiJi_Tips[i]:Hide();
				g_SeventhFestivalTopList_LeiJi_Image[i]:Hide();
		end
		
		
		local theAction = DataPool:CreateActionItemForShow(SeventhFestivalTopList_LeiJi_Bonus[i].itemId, 1)
		if theAction:GetID() ~= 0 then
			g_SeventhFestivalTopList_LeiJi_Action[i]:SetActionItem(theAction:GetID())
			if SeventhFestivalTopList_LeiJi_Bonus[i].count > 1 then
				g_SeventhFestivalTopList_LeiJi_Text3[i]:SetText( "#e010101#cFFFFFF"..tostring(SeventhFestivalTopList_LeiJi_Bonus[i].count) );	
			else
				g_SeventhFestivalTopList_LeiJi_Text3[i]:Hide()
			end
		end
	end
	
end

function SeventhFestivalTopList_LeiJiAward_OnClicked( index )

	local nCooldown = g_SeventhFestivalTopList_Cooldown[6]
	local iCur = FindFriendDataPool:GetTickCount()
	if ( iCur - nCooldown < 1) then
		PushDebugMessage("#{QXLS_150724_01}")
		return 0
	end
	g_SeventhFestivalTopList_Cooldown[6] = iCur
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "QiXiLeiJi_Exchange" )
		Set_XSCRIPT_ScriptID( 891396 )
		Set_XSCRIPT_Parameter(0, index)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
	
end

--ÏÔÊ¾Ð¡ºìµã
function SeventhFestivalTopList_Rank_ShowRedPoint()

	local szSelfName = Player:GetName();
	local presentRedpoint = {[1]=0,[2]=0,[3]=0,};
	local receiveRedpoint = {[1]=0,[2]=0,[3]=0,};
		
	-- »¨°ñ
	for i=1, 3 do		
	--ËÍ»¨
		if DataPool:Lua_GetQixiIsHaveBonus( (i-1)*2 ) > 0 then
			presentRedpoint[i] = 1;
		end		
	--ÊÕ»¨
		if DataPool:Lua_GetQixiIsHaveBonus( (i-1)*2 + 1 ) > 0 then
			receiveRedpoint[i] = 1;
		end
	end
	
	-- µ±Ç°Ò³ÃæÐ¡ºìµã
	if g_SeventhFestivalTopList_CurPage == 1 then
		if presentRedpoint[g_SeventhFestivalTopList_FlowerSubPage] ~= nil and presentRedpoint[g_SeventhFestivalTopList_FlowerSubPage] == 1 then
			SeventhFestivalTopList_Ranking_GetAward1_Tips:Show();
		else
			SeventhFestivalTopList_Ranking_GetAward1_Tips:Hide();
		end			
		
		if receiveRedpoint[g_SeventhFestivalTopList_FlowerSubPage] ~= nil and receiveRedpoint[g_SeventhFestivalTopList_FlowerSubPage] == 1 then
			SeventhFestivalTopList_Ranking_GetAward2_Tips:Show();
		else
			SeventhFestivalTopList_Ranking_GetAward2_Tips:Hide();
		end
	end
	
	-- ±êÌâÐ¡ºìµã
	local bFlowerPoint = 0
	for i=1, 3 do
		if (presentRedpoint[i] ~= nil and presentRedpoint[i] == 1) or 
			(receiveRedpoint[i] ~= nil and receiveRedpoint[i] == 1 ) then
			g_SeventhFestivalTopList_Btn_FlowerPage_Redpoint[i]:Show();
			bFlowerPoint = 1;
		else
			g_SeventhFestivalTopList_Btn_FlowerPage_Redpoint[i]:Hide();
		end
	end	
	if bFlowerPoint == 1 then
		SeventhFestivalTopList_Top_TopList1_Tips:Show();
	else
		SeventhFestivalTopList_Top_TopList1_Tips:Hide();
	end
	
	-- ¶Ò»»Ò³Ãæ
	SeventhFestivalTopList_Ranking_Chiqing_Tips:Hide();
	SeventhFestivalTopList_Ranking_Qingren_Tips:Hide();
	SeventhFestivalTopList_Ranking_Xiangsijie_Tips:Hide();
	SeventhFestivalTopList_Top_TopList2_Tips:Hide();

	-- ÀÛ¼Æ½±Àø
	SeventhFestivalTopList_Top_TopList3_Tips:Hide();
	local nAllSendNum = DataPool:GetPlayerMission_DataRound(g_SeventhFestivalTopList_LeiJi_SendMD);
	for i=1, table.getn(SeventhFestivalTopList_LeiJi_Bonus) do
		if nAllSendNum >= SeventhFestivalTopList_LeiJi_Bonus[i].need then
			if Pneuma:GetMF(SeventhFestivalTopList_LeiJi_Bonus[i].MF) == 0 then
				--Ô½ÄÏ369ÆÁ±ÎÀÛ¼Æ½±Àø·ÖÒ³µÄÐ¡ºìµã
				--SeventhFestivalTopList_Top_TopList3_Tips:Show();
				break
			end
		end
	end
end

--ÏÔÊ¾Ä¬ÈÏµÄÃû×Ö
function SeventhFestivalTopList_Rank_DefaultName()
	local strMsg=""
	
	if g_SeventhFestivalTopList_State < 6 then 
		strMsg = "#{QXLS_150724_21}"
	elseif g_SeventhFestivalTopList_State >= 6 then 
		strMsg = "#{QXLS_150724_22}"	
	end
		
	return strMsg
end

--===============================================
-- ÒÔÏÂÎªÊÂ¼þÏìÓ¦
--===============================================
--µã»÷¹Ø±Õ
function SeventhFestivalTopList_Close_Click()
	--Êý¾ÝÇå¿Õ
	SeventhFestivalTopList_Clear()
	--½çÃæÒþ²Ø
	this:Hide()
end

--µã»÷Ò³Ç©
function SeventhFestivalTopList_Page_Click(index)

--ÓÐÐ§ÐÔÅÐ¶Ï
	if index <= 0 or index > g_SeventhFestivalTopList_MaxPage then
		return
	end
	
	local nPage = g_SeventhFestivalTopList_CurPage
	g_SeventhFestivalTopList_CurPage = index
	
--Ò³ÃæÄÚÈÝ¸üÐÂ 1±êÊ¾ÅÅÐÐ°ñ£»2±êÊ¶¶Ò»»£»3±êÊ¶ÀÛ¼Æ½±Àø£»
	if g_SeventhFestivalTopList_CurPage == 1 then
		SeventhFestivalTopList_Ranking_Frame:Show()	
		SeventhFestivalTopList_Exchange_Client:Hide()
		SeventhFestivalTopList_Leiji_Client:Hide()
		
		--´ò¿ªÄ¬ÈÏÒ³Ãæ
		SeventhFestivalTopList_RankClick_Refresh(0); 
		
	elseif g_SeventhFestivalTopList_CurPage == 2 then
	
		SeventhFestivalTopList_Ranking_Frame:Hide()	
		SeventhFestivalTopList_Exchange_Client:Show()
		SeventhFestivalTopList_Leiji_Client:Hide()
	
		--´ò¿ªÇéÈË½áÒ³Ãæ
		SeventhFestivalTopList_Exchange_Qingrenjie_Update()
		
	elseif g_SeventhFestivalTopList_CurPage == 3 then
	
		SeventhFestivalTopList_Ranking_Frame:Hide()	
		SeventhFestivalTopList_Exchange_Client:Hide()
		SeventhFestivalTopList_Leiji_Client:Show()
		
		SeventhFestivalTopList_LeiJiAward_Update();
	end
end

--µã»÷Ë¢ÐÂ
function SeventhFestivalTopList_RankClick_Refresh(index)
	
--ÓÐÐ§ÐÔÅÐ¶Ï
	if g_SeventhFestivalTopList_CurPage ~= 1 then
		return 0
	end	
	if index == nil or index < 0 or index > 3 then
		return 0
	end
	
	for i=1, 3 do
		if i ~= index then
			g_SeventhFestivalTopList_Btn_FlowerPage[i]:SetCheck(0);
		end
	end
	
	if index > 0 then
		g_SeventhFestivalTopList_FlowerSubPage = index
		--ÅÐ¶ÏÀäÈ´Ê±¼ä
		local nCooldown = g_SeventhFestivalTopList_Cooldown[g_SeventhFestivalTopList_FlowerSubPage]
		local iCur = FindFriendDataPool:GetTickCount()
		if ( iCur - nCooldown < g_SeventhFestivalTopList_CooldownDur) then
			PushDebugMessage("#{QXLS_150724_01}")
			return 0
		end
		g_SeventhFestivalTopList_Cooldown[g_SeventhFestivalTopList_FlowerSubPage] = iCur
	end
	
	--ÇëÇó·þÎñÆ÷Êý¾Ý
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "ClientAskQixiTopList" )
		Set_XSCRIPT_ScriptID( 891396 )
		Set_XSCRIPT_Parameter(0,index)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
	
	return 1
end

--ËÍ»¨µã»÷Ô¤ÀÀ
function SeventhFestivalTopList_Present_Zhanshi(index)
	--²ÎÊýÅÐ¶Ï
	if index < 1 or index > 3 then
		return
	end
	--ÏÔÊ¾Ô¤ÀÀ½çÃæ
	PushEvent("OPEN_QIXITOPLIST_ZHANSHI",index, g_SeventhFestivalTopList_FlowerSubPage, 1)
end

--ÊÕ»¨µã»÷Ô¤ÀÀ
function SeventhFestivalTopList_Receive_Zhanshi(index)
	--²ÎÊýÅÐ¶Ï
	if index < 1 or index > 3 then
		return
	end
	--ÏÔÊ¾Ô¤ÀÀ½çÃæ
	PushEvent("OPEN_QIXITOPLIST_ZHANSHI",index, g_SeventhFestivalTopList_FlowerSubPage, 2)
end

--µã»÷ËÍ»¨°ñÁì½±
function SeventhFestivalTopList_Prize_Present()
	
--ÓÐÐ§ÐÔÅÐ¶Ï
	if g_SeventhFestivalTopList_CurPage ~= 1 then
		return
	end	
	if g_SeventhFestivalTopList_FlowerSubPage < 1 or g_SeventhFestivalTopList_FlowerSubPage > 3 then
		return
	end	
		
--ÅÐ¶ÏÁì½±Ê±¼ä
	if g_SeventhFestivalTopList_State == 0 then--ÀíÂÛÉÏ²»´æÔÚ
		PushDebugMessage(g_SeventhFestivalTopList_Tip[g_SeventhFestivalTopList_FlowerSubPage].tip1)
		return
	elseif g_SeventhFestivalTopList_State >= 1 and g_SeventhFestivalTopList_State <= 5 then--ÅÅÐÐ°ñ¼ÆÊ±ÖÐ
		PushDebugMessage(g_SeventhFestivalTopList_Tip[g_SeventhFestivalTopList_FlowerSubPage].tip2)
		return
	elseif g_SeventhFestivalTopList_State == 6 then--¿ÉÒÔÁì½±
	else--ÀíÂÛÉÏ²»´æÔÚ
		PushDebugMessage(g_SeventhFestivalTopList_Tip[g_SeventhFestivalTopList_FlowerSubPage].tip3)
		return
	end
		
--ÅÐ¶Ï°²È«Ê±¼ä
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{QRPHB_150113_105}")--ÔÚ°²È«Ê±¼äÄÚÎÞ·¨½øÐÐ´Ë²Ù×÷¡£´ò¿ª°ü¹üÀ¸£¬µã»÷·ÀµÁºÅ°´Å¥¿ÉÒÔ×ÔÐÐÉèÖÃ°²È«Ê±¼ä¡£
		return
	end
	
--ÅÐ¶Ïµç»°ÃÜ±£ºÍ¶þ¼¶ÃÜÂë±£»¤
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then	
		return
	end
  
	--²ÎÊýÅÐ¶Ï
	if g_SeventhFestivalTopList_SelfPresentRank < 1 or g_SeventhFestivalTopList_SelfPresentRank > 3 then --Ô½ÄÏ369ÆÁ±Î4-20ÃûµÄ½±Àø
		PushDebugMessage("#{QXLS_150724_75}")
		return
	end
	
	--Áì½±
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "ClientGetQixiSendTopListPrize" )
		Set_XSCRIPT_ScriptID( 891396 )
		Set_XSCRIPT_Parameter(0, g_SeventhFestivalTopList_FlowerSubPage)
		Set_XSCRIPT_Parameter(1, g_SeventhFestivalTopList_SelfPresentRank)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()

end

--µã»÷ÊÕ»¨°ñÁì½±
function SeventhFestivalTopList_Prize_Receive()
	
--ÓÐÐ§ÐÔÅÐ¶Ï
	if g_SeventhFestivalTopList_CurPage ~= 1 then
		return
	end	
	if g_SeventhFestivalTopList_FlowerSubPage < 1 or g_SeventhFestivalTopList_FlowerSubPage > 3 then
		return
	end	
		
--ÅÐ¶ÏÁì½±Ê±¼ä
	if g_SeventhFestivalTopList_State == 0 then--ÀíÂÛÉÏ²»´æÔÚ
		PushDebugMessage(g_SeventhFestivalTopList_Tip[g_SeventhFestivalTopList_FlowerSubPage].tip1)
		return
	elseif g_SeventhFestivalTopList_State >= 1 and g_SeventhFestivalTopList_State <= 5 then--ÅÅÐÐ°ñ¼ÆÊ±ÖÐ
		PushDebugMessage(g_SeventhFestivalTopList_Tip[g_SeventhFestivalTopList_FlowerSubPage].tip2)
		return
	elseif g_SeventhFestivalTopList_State == 6 then--¿ÉÒÔÁì½±
	else--ÀíÂÛÉÏ²»´æÔÚ
		PushDebugMessage(g_SeventhFestivalTopList_Tip[g_SeventhFestivalTopList_FlowerSubPage].tip3)
		return
	end
	
--ÅÐ¶Ï°²È«Ê±¼ä
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{QRPHB_150113_105}")--ÔÚ°²È«Ê±¼äÄÚÎÞ·¨½øÐÐ´Ë²Ù×÷¡£´ò¿ª°ü¹üÀ¸£¬µã»÷·ÀµÁºÅ°´Å¥¿ÉÒÔ×ÔÐÐÉèÖÃ°²È«Ê±¼ä¡£
		return
	end
	
--ÅÐ¶Ïµç»°ÃÜ±£ºÍ¶þ¼¶ÃÜÂë±£»¤
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then	
		return
	end
  
	if g_SeventhFestivalTopList_SelfReceiveRank < 1 or g_SeventhFestivalTopList_SelfReceiveRank > 3 then --Ô½ÄÏ369ÆÁ±Î4-20ÃûµÄ½±Àø
		PushDebugMessage("#{QXLS_150724_75}")
		return
	end
	
	--Áì½±
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "ClientGetQixiReceiveTopListPrize" )
		Set_XSCRIPT_ScriptID( 891396 )
		Set_XSCRIPT_Parameter(0, g_SeventhFestivalTopList_FlowerSubPage)
		Set_XSCRIPT_Parameter(1, g_SeventhFestivalTopList_SelfReceiveRank)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()

end

--ËÍ»¨°ñÉÏÒ»Ò³
function SeventhFestivalTopList_Present_PageUp()
	if g_SeventhFestivalTopList_PresentRanking_CurPage > 0 then
		g_SeventhFestivalTopList_PresentRanking_CurPage = g_SeventhFestivalTopList_PresentRanking_CurPage - 1;
	end
	
	SeventhFestivalTopList_Rank_ShowTopListPage()
end

--ËÍ»¨°ñÏÂÒ»Ò³
function SeventhFestivalTopList_Present_PageDown()
	if (g_SeventhFestivalTopList_PresentRanking_CurPage+1) * g_SeventhFestivalTopList_Ranking_CountPerPage < g_SeventhFestivalTopList_Ranking_Count then
		g_SeventhFestivalTopList_PresentRanking_CurPage = g_SeventhFestivalTopList_PresentRanking_CurPage + 1
	end 
	
	SeventhFestivalTopList_Rank_ShowTopListPage();
end

--ÊÕ»¨°ñÉÏÒ»Ò³
function SeventhFestivalTopList_Receive_PageUp()
	if g_SeventhFestivalTopList_ReceiveRanking_CurPage > 0 then
		g_SeventhFestivalTopList_ReceiveRanking_CurPage = g_SeventhFestivalTopList_ReceiveRanking_CurPage - 1;
	end
	
	SeventhFestivalTopList_Rank_ShowTopListPage();
end

--ÊÕ»¨°ñÏÂÒ»Ò³
function SeventhFestivalTopList_Receive_PageDown()
	if (g_SeventhFestivalTopList_ReceiveRanking_CurPage+1) * g_SeventhFestivalTopList_Ranking_CountPerPage < g_SeventhFestivalTopList_Ranking_Count then
		g_SeventhFestivalTopList_ReceiveRanking_CurPage = g_SeventhFestivalTopList_ReceiveRanking_CurPage + 1
	end 
	
	SeventhFestivalTopList_Rank_ShowTopListPage();
end

--===============================================
-- ÒÔÏÂÎª»ù´¡º¯Êý
--===============================================
--×´Ì¬Çå¿Õ
function SeventhFestivalTopList_Clear()

 	--µ±Ç°Ò³ÂëÇå¿Õ
	g_SeventhFestivalTopList_CurPage = 0
	g_SeventhFestivalTopList_FlowerSubPage = 0
	g_SeventhFestivalTopList_ExchangeSubPage = 0
	--»î¶¯×´Ì¬Çå¿Õ
	g_SeventhFestivalTopList_State = -1
	
end

--ÖØÖÃÎ»ÖÃ
function SeventhFestivalTopList_ResetPos()
	SeventhFestivalTopList_Frame:SetProperty("UnifiedPosition",g_SeventhFestivalTopList_UnifiedPosition)
end

--===============================================
-- ÒÔÏÂÎª¶Ò»»½±Àø
--===============================================
function SeventhFestivalTopList_Exchange_UpdateQingRenJieCount()

	local nQingRenJieCount = DataPool:GetPlayerMission_DataRound(g_SeventhFestivalTopList_QingRenJie)
	local strQingRenJie = ScriptGlobal_Format("#{QXLS_20210702_03}", nQingRenJieCount)
	SeventhFestivalTopList_Exchange_ZongText:SetText( strQingRenJie )
	
end

function SeventhFestivalTopList_Exchange_UpdateChiqingyuCount()

	local nChiQingYuCount = DataPool:GetPlayerMission_DataRound(g_SeventhFestivalTopList_ChiQingYu)
	local strChiqingyu = ScriptGlobal_Format("#{QXLS_20210702_04}", nChiQingYuCount)
	SeventhFestivalTopList_Exchange_ZongText2:SetText( strChiqingyu )
	
end

function SeventhFestivalTopList_Exchange_UpdateXiangSiJieCount()

	local nXiangSiJieCount = DataPool:GetPlayerMission_DataRound(g_SeventhFestivalTopList_XiangSiJie)
	local strXiangSiJie = ScriptGlobal_Format("#{QXLS_240704_43}", nXiangSiJieCount)
	SeventhFestivalTopList_Exchange_ZongText1:SetText( strXiangSiJie )
	
end

--ÇéÈË½á¶Ò»»½±Àø´°¿Ú
function SeventhFestivalTopList_Exchange_Qingrenjie_Update()

	g_SeventhFestivalTopList_ExchangeSubPage = 0;
	
	SeventhFestivalTopList_Exchange_GiftFrame:Show()
	SeventhFestivalTopList_Exchange_GiftFrame1:Hide()
	SeventhFestivalTopList_Exchange_GiftFrame2:Hide()
	
	SeventhFestivalTopList_Ranking_Chiqing:SetCheck(0);
	SeventhFestivalTopList_Ranking_Qingren:SetCheck(1);
	SeventhFestivalTopList_Ranking_Xiangsijie:SetCheck(0);
			
	SeventhFestivalTopList_Exchange_Info:SetText( "#{QXLS_150724_101}" )
	SeventhFestivalTopList_Exchange_UpdateQingRenJieCount()
	
	for i = 1, table.getn(SeventhFestivalTopList_Exchange_Qingrenjie_BK) do
		SeventhFestivalTopList_Exchange_Qingrenjie_BK[i]:Hide()
	end
		
	for i = 1, table.getn(g_SeventhFestivalTopList_Qingrenjie_Bonus) do
		SeventhFestivalTopList_Exchange_Qingrenjie_BK[i]:Show()
		
		local theAction = DataPool:CreateActionItemForShow(g_SeventhFestivalTopList_Qingrenjie_Bonus[i].itemid, g_SeventhFestivalTopList_Qingrenjie_Bonus[i].count)
		if theAction:GetID() ~= 0 then
			SeventhFestivalTopList_Exchange_Qingrenjie_Action[i]:SetActionItem(theAction:GetID())
		end
		
		local strName = ScriptGlobal_Format("#{QXLS_220517_54}", g_SeventhFestivalTopList_Qingrenjie_Bonus[i].name)
		SeventhFestivalTopList_Exchange_Qingrenjie_Name[i]:SetText( strName )
		
		local strText = ScriptGlobal_Format("#{QXLS_150724_103}", g_SeventhFestivalTopList_Qingrenjie_Bonus[i].neednum)
		local strTips = ScriptGlobal_Format("#{QXLS_150724_104}", g_SeventhFestivalTopList_Qingrenjie_Bonus[i].neednum, g_SeventhFestivalTopList_Qingrenjie_Bonus[i].name)
		SeventhFestivalTopList_Exchange_Qingrenjie_Text[i]:SetText( strText )
		SeventhFestivalTopList_Exchange_Qingrenjie_Text[i]:SetToolTip( strTips )
		
		if SeventhFestivalTopList_Exchange_Qingrenjie_Preview[i] ~= nil then
			if g_SeventhFestivalTopList_Qingrenjie_Bonus[i].IsShow == 1 then
				SeventhFestivalTopList_Exchange_Qingrenjie_Preview[i]:Show()
			else
				SeventhFestivalTopList_Exchange_Qingrenjie_Preview[i]:Hide()
			end
		end
	end
	
end

--³ÕÇéÓñ¶Ò»»½±Àø´°¿Ú
function SeventhFestivalTopList_Exchange_Chiqingyu_Update()

	g_SeventhFestivalTopList_ExchangeSubPage = 1;
	
	SeventhFestivalTopList_Exchange_GiftFrame:Hide()
	SeventhFestivalTopList_Exchange_GiftFrame1:Show()
	SeventhFestivalTopList_Exchange_GiftFrame2:Hide()
	
	SeventhFestivalTopList_Ranking_Chiqing:SetCheck(1);
	SeventhFestivalTopList_Ranking_Qingren:SetCheck(0);
	SeventhFestivalTopList_Ranking_Xiangsijie:SetCheck(0);
		
	SeventhFestivalTopList_Exchange_Info:SetText( "#{QXLS_150724_105}" )
	SeventhFestivalTopList_Exchange_UpdateChiqingyuCount()
	
	for i = 1, table.getn(g_SeventhFestivalTopList_Chiqingyu_Bonus) do
		local theAction = DataPool:CreateActionItemForShow(g_SeventhFestivalTopList_Chiqingyu_Bonus[i].itemid, g_SeventhFestivalTopList_Chiqingyu_Bonus[i].count)
		if theAction:GetID() ~= 0 then
			SeventhFestivalTopList_Exchange_Chiqingyu_Action[i]:SetActionItem(theAction:GetID())
		end
		
		local MySex =Player:GetMySex()
		local itemname
		if MySex == 0 and i > 8 then
			itemname = g_SeventhFestivalTopList_Chiqingyu_Bonus[i].namewoman
		elseif MySex == 1 and i > 8 then
			itemname = g_SeventhFestivalTopList_Chiqingyu_Bonus[i].name
		else
			itemname = PlayerPackage:GetItemName( g_SeventhFestivalTopList_Chiqingyu_Bonus[i].itemid )
		end
		
		local strName = ScriptGlobal_Format("#{QXLS_220517_54}", itemname)
		SeventhFestivalTopList_Exchange_Chiqingyu_Name[i]:SetText( strName );
		
		local strText = ScriptGlobal_Format("#{QXLS_150724_107}", g_SeventhFestivalTopList_Chiqingyu_Bonus[i].neednum)
		local strTips = ScriptGlobal_Format("#{QXLS_150724_108}", g_SeventhFestivalTopList_Chiqingyu_Bonus[i].neednum, itemname)
		SeventhFestivalTopList_Exchange_Chiqingyu_Text[i]:SetText( strText )
		SeventhFestivalTopList_Exchange_Chiqingyu_Text[i]:SetToolTip( strTips )
	end
	
end

--ÇéÈË½á¶Ò»»½±Àø´°¿Ú
function SeventhFestivalTopList_Exchange_Xiangsijie_Update()

	g_SeventhFestivalTopList_ExchangeSubPage = 2;
	
	SeventhFestivalTopList_Exchange_GiftFrame:Hide()
	SeventhFestivalTopList_Exchange_GiftFrame1:Hide()
	SeventhFestivalTopList_Exchange_GiftFrame2:Show()
	
	SeventhFestivalTopList_Ranking_Chiqing:SetCheck(0);
	SeventhFestivalTopList_Ranking_Qingren:SetCheck(0);
	SeventhFestivalTopList_Ranking_Xiangsijie:SetCheck(1);
			
	SeventhFestivalTopList_Exchange_Info:SetText( "#{QXLS_240704_48}" )
	SeventhFestivalTopList_Exchange_UpdateXiangSiJieCount()
		
	for i = 1, table.getn(g_SeventhFestivalTopList_XiangSiJie_Bonus) do
		local theAction = DataPool:CreateActionItemForShow(g_SeventhFestivalTopList_XiangSiJie_Bonus[i].itemid, g_SeventhFestivalTopList_XiangSiJie_Bonus[i].count)
		if theAction:GetID() ~= 0 then
			SeventhFestivalTopList_Exchange_XiangSiJie_Action[i]:SetActionItem(theAction:GetID())
		end
		
		local strName = ScriptGlobal_Format("#{QXLS_240704_4}", g_SeventhFestivalTopList_XiangSiJie_Bonus[i].name)
		SeventhFestivalTopList_Exchange_XiangSiJie_Name[i]:SetText( strName )
		
		local strText = ScriptGlobal_Format("#{QXLS_240704_2}", g_SeventhFestivalTopList_XiangSiJie_Bonus[i].neednum)
		local strTips = ScriptGlobal_Format("#{QXLS_240704_3}", g_SeventhFestivalTopList_XiangSiJie_Bonus[i].neednum, g_SeventhFestivalTopList_XiangSiJie_Bonus[i].name)
		SeventhFestivalTopList_Exchange_XiangSiJie_Text[i]:SetText( strText )
		SeventhFestivalTopList_Exchange_XiangSiJie_Text[i]:SetToolTip( strTips )
	end
	
end

--ÇéÈË½á¶Ò»»½±Àø
function SeventhFestivalTopList_Exchange_Qingrenjie_Click(i)
	
	local str = ScriptGlobal_Format("#{QXLS_150724_110}", g_SeventhFestivalTopList_Qingrenjie_Bonus[i].neednum, g_SeventhFestivalTopList_Qingrenjie_Bonus[i].name)
	PushEvent("QIXIRANK_EXCHANGE_CONFIRM", 1, i, str)
	
end

--³ÕÇéÓñ¶Ò»»½±Àø
function SeventhFestivalTopList_Exchange_Chiqingyu_Click(i)

	local MySex =Player:GetMySex()
	local itemname
	if MySex == 0 and i > 8 then
		itemname = g_SeventhFestivalTopList_Chiqingyu_Bonus[i].namewoman
	elseif MySex == 1 and i > 8 then
		itemname = g_SeventhFestivalTopList_Chiqingyu_Bonus[i].name
	else
		itemname = PlayerPackage:GetItemName( g_SeventhFestivalTopList_Chiqingyu_Bonus[i].itemid )
	end
	
	local str = ScriptGlobal_Format("#{QXLS_150724_117}", g_SeventhFestivalTopList_Chiqingyu_Bonus[i].neednum, itemname)
	PushEvent("QIXIRANK_EXCHANGE_CONFIRM", 2, i, str)
	
end

--ÐÂ´ú±Ò¶Ò»»½±Àø
function SeventhFestivalTopList_Exchange_Xiangsijie_Click(i)
	
	local str = ScriptGlobal_Format("#{QXLS_240704_42}", g_SeventhFestivalTopList_XiangSiJie_Bonus[i].neednum, g_SeventhFestivalTopList_XiangSiJie_Bonus[i].name)
	PushEvent("QIXIRANK_EXCHANGE_CONFIRM", 3, i, str)
	
end

--´ò¿ªÔª±¦ÉÌµê¡ª¡ª»¨ÎèÈË¼ä¡ª¡ª´º³Ç°Ù»¨
function SeventhFestivalTopList_BuyRose()
	SeventhFestivalTopList_Shop_Goto(0, 6, 5)
end

function SeventhFestivalTopList_Shop_Goto(Fenye, Tag, Shop)
	if(IsWindowShow("YuanbaoShop")) then
		CloseWindow("YuanbaoShop", true)
	end
	PushEvent("TOGGLE_YUANBAOSHOP", Fenye, -1, -1, Tag, Shop)
end

function SeventhFestivalTopList_ConvertToBonusRank( nRank )
	local nBonusRank = nRank
	if nRank >= 4 and nRank <= 10 then
		nBonusRank = 4;
	elseif nRank >= 11 and nRank <= 20 then
		nBonusRank = 5;
	end	
	return nBonusRank	
end


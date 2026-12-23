----------------------
-- ValentineRoseTopList ---
----------------------
--m£t biên v¸ trí
local g_ValentineRoseTopList_UnifiedPosition = nil

--th¶i trß¾c khí
local g_ValentineRoseTopList_CooldownDur = 4*1000	--4s??
local g_ValentineRoseTopList_Cooldown = 
{
	[1] = 0,
	[2] = 0,
	[3] = 0,
	[4] = 0,
	[5] = 0,
}

--trang ký bi¬u hi®n
local g_ValentineRoseTopList_CurPage = 0--??????--??1-3????? 4-5??????
local g_ValentineRoseTopList_MaxPage = 4--?????

--ðÑng hàng thÑ bäng tß½ng quan kh±ng ki®n
local g_ValentineRoseTopList_Btn_Page = {}
local g_ValentineRoseTopList_Present_Name = {}
local g_ValentineRoseTopList_Present_Score = {}
local g_ValentineRoseTopList_Present_Winner = {}

local g_ValentineRoseTopList_Receive_Name = {}
local g_ValentineRoseTopList_Receive_Score = {}
local g_ValentineRoseTopList_Receive_Winner = {}

--thßþng bäng nhân s¯
local g_ValentineRoseTopList_Count = 5

--hoÕt ðµng trÕng thái
local g_ValentineRoseTopList_State = -1

--bäng ðan tin tÑc
local g_ValentineRoseTopList_Info = --???
{
--tam sinh chí luyªn t£ng hoa bäng  tam sinh chí luyªn thu hoa bäng
	[1] = {desc = "#{MGCQ_151230_38}", count = 3, sendmd = 546, receivemd = 547, 
			sendtitle = "#{MGCQ_151230_39}", receivetitle = "#{MGCQ_151230_40}", 
			strsend = "#{MGCQ_151230_23}", strreceive = "#{MGCQ_151230_24}", 
			strsendNum = "#{MGCQ_151230_41}", strreceiveNum = "#{MGCQ_151230_42}", 
			stateing = "#{MGCQ_151230_149}", stateend = "#{MGCQ_151230_150}"
			},
--di®u gia truy«n tình t£ng hoa bäng  di®u gia truy«n tình thu hoa bäng
	[2] = {desc = "#{MGCQ_151230_12}", count = 3, sendmd = 550, receivemd = 551, 
			sendtitle = "#{MGCQ_151230_19}", receivetitle = "#{MGCQ_151230_20}", 
			strsend = "#{MGCQ_151230_23}", strreceive = "#{MGCQ_151230_24}", 
			strsendNum = "#{MGCQ_151230_25}", strreceiveNum = "#{MGCQ_151230_26}", 
			stateing = "#{MGCQ_151230_13}", stateend = "#{MGCQ_151230_18}"
			},
--hàng vÕn hàng nghìn süng ái t£ng hoa bäng  hàng vÕn hàng nghìn süng ái thu hoa bäng
	[3] = {desc = "#{MGCQ_151230_31}", count = 3, sendmd = 548, receivemd = 549, 
			sendtitle = "#{MGCQ_151230_34}", receivetitle = "#{MGCQ_151230_35}", 
			strsend = "#{MGCQ_151230_23}", strreceive = "#{MGCQ_151230_24}", 
			strsendNum = "#{MGCQ_151230_36}", strreceiveNum = "#{MGCQ_151230_37}", 
			stateing = "#{MGCQ_151230_32}", stateend = "#{MGCQ_151230_33}"
			},
}

--bäng ðan tin tÑc
local g_ValentineRoseTopList_Tip = --???
{
--MGCQ_151230_127	HoÕt ðµng ðang · Tiªn Hành Trung, xin vu 2021 Niên 2 nguy®t 10 ngày 24 ði¬m sau lÕi ðªn lînh!
--MGCQ_151230_72	HoÕt ðµng ðang · Tiªn Hành Trung, xin vu 2021 Niên 2 nguy®t 13 ngày 24 ði¬m sau lÕi ðªn lînh!
--MGCQ_151230_126	HoÕt ðµng ðang · Tiªn Hành Trung, xin vu 2021 Niên 2 nguy®t 14 ngày 24 ði¬m sau lÕi ðªn lînh!
	[1] = {tip1 = "#{MGCQ_151230_71}", tip2 = "#{MGCQ_151230_127}", tip3 = "#{MGCQ_151230_73}"},
	[2] = {tip1 = "#{MGCQ_151230_71}", tip2 = "#{MGCQ_151230_72}", tip3 = "#{MGCQ_151230_73}"},
	[3] = {tip1 = "#{MGCQ_151230_71}", tip2 = "#{MGCQ_151230_126}", tip3 = "#{MGCQ_151230_73}"},
}

--bäng ðan thß·ng cho
local g_ValentineRoseTopList_SendJiangli = {}--????????
local g_ValentineRoseTopList_ReceiveJiangli = {}--????????
local g_ValentineRoseTopList_SendBonus = --????????
{
	[1] = {action = "", itemid = 39920061, count = 3},--1
	[2] = {action = "", itemid = 39920061, count = 2},
	[3] = {action = "", itemid = 39920061, count = 1},
	
	[4] = {action = "", itemid = 39920057, count = 1},--2
	[5] = {action = "", itemid = 39920059, count = 1},
	[6] = {action = "", itemid = 39920058, count = 1},
	
	[7] = {action = "", itemid = 39920060, count = 1},--3 ???????????
	[8] = {action = "", itemid = 39920068, count = 1},		--????·????	
	[9] = {action = "", itemid = 39920080, count = 1},
	[10] = {action = "", itemid = 39920079, count = 1},
}
local g_ValentineRoseTopList_ReceiveBonus = --????????
{
	[1] = {action = "", itemid = 39920061, count = 3},--1
	[2] = {action = "", itemid = 39920061, count = 2},
	[3] = {action = "", itemid = 39920061, count = 1},
	
	[4] = {action = "", itemid = 39920057, count = 1},--2
	[5] = {action = "", itemid = 39920059, count = 1},
	[6] = {action = "", itemid = 39920058, count = 1},
	
	[7] = {action = "", itemid = 39920060, count = 1},--3 ???????????
	[8] = {action = "", itemid = 39920069, count = 1},		--????·????	
	[9] = {action = "", itemid = 39920080, count = 1},
	[10] = {action = "", itemid = 39920079, count = 1},
}

local ValentineRoseTopList_Exchange_Qingrenjie_Action = {}
local ValentineRoseTopList_Exchange_Qingrenjie_Button = {}
local ValentineRoseTopList_Exchange_Qingrenjie_Text = {}
local ValentineRoseTopList_Exchange_Chiqingyu_Action = {}
local ValentineRoseTopList_Exchange_Chiqingyu_Button = {}
local ValentineRoseTopList_Exchange_Chiqingyu_Text = {}

local g_ValentineRoseTopList_Qingrenjie_Bonus =
{
	[1] = {neednum = 1314, itemid = 39920078, count = 1, name = "Trân thú lung: Th¤t Xäo Li Miêu"},
	[2] = {neednum = 521, itemid = 39920062, count = 1, name = "TrÑng Trân Thú: Thông Thiên Nhân Ngçu"},
	[3] = {neednum = 300, itemid = 39920063, count = 1, name = "S½n Tra Bång Ðß¶ng H° Lô"},
	[4] = {neednum = 300, itemid = 39920064, count = 1, name = "ÐÕi Phong Xa"},
	[5] = {neednum = 120, itemid = 39920065, count = 1, name = "MÕn Thiên Hoa Vû"},
	[6] = {neednum = 120, itemid = 39920083, count = 1, name = "Mãn Thiên Hoa Vû-Tâm Tß½ng ?n"},
}

local g_ValentineRoseTopList_Chiqingyu_Bonus =
{
	[1] = {neednum = 1, itemid = 39920070, itemid2 = 39920074, count = 1, name = "Khí vû b¤t phàm", namewoman = "Nhß hoa nhß ng÷c"},
	[2] = {neednum = 3, itemid = 39920071, itemid2 = 39920075, count = 1, name = "Phong lßu phóng khoáng", namewoman = "Qu¯c s¡c thiên hß½ng"},
	[3] = {neednum = 10, itemid = 39920072, itemid2 = 39920076, count = 1, name = "Ng÷c thø lâm phong", namewoman = "Khuynh qu¯c khuynh thành"},
	[4] = {neednum = 16, itemid = 39920073, itemid2 = 39920077, count = 1, name = "Long chß½ng phøng tß", namewoman = "Tuy®t thª giai nhân"},
}

--===============================================
-- PreLoad()
--===============================================
function ValentineRoseTopList_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OPEN_ROSE_TOPLIST")
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("UPDATA_ROSE_TOPLIST",false)
end

--===============================================
-- OnLoad()
--===============================================
function ValentineRoseTopList_OnLoad()
	g_ValentineRoseTopList_UnifiedPosition = ValentineRoseTopList_Frame:GetProperty("UnifiedPosition")
		
--ðÑng hàng thÑ bäng tß½ng quan kh±ng ki®n
	g_ValentineRoseTopList_Btn_Page[1]	= ValentineRoseTopList_Top_TopList1
	g_ValentineRoseTopList_Btn_Page[2]	= ValentineRoseTopList_Top_TopList2
	g_ValentineRoseTopList_Btn_Page[3]	= ValentineRoseTopList_Top_TopList3
	g_ValentineRoseTopList_Btn_Page[4]	= ValentineRoseTopList_Top_Exchange1
	
	g_ValentineRoseTopList_Present_Name[1]	= ValentineRoseTopList_Present_Top1_Name
	g_ValentineRoseTopList_Present_Name[2]	= ValentineRoseTopList_Present_Top2_Name
	g_ValentineRoseTopList_Present_Name[3]	= ValentineRoseTopList_Present_Top3_Name
	g_ValentineRoseTopList_Present_Name[4]	= ValentineRoseTopList_Present_Top4_Name
	g_ValentineRoseTopList_Present_Name[5]	= ValentineRoseTopList_Present_Top5_Name
	
	g_ValentineRoseTopList_Present_Score[1]	= ValentineRoseTopList_Present_Top1_Num
	g_ValentineRoseTopList_Present_Score[2]	= ValentineRoseTopList_Present_Top2_Num
	g_ValentineRoseTopList_Present_Score[3]	= ValentineRoseTopList_Present_Top3_Num
	g_ValentineRoseTopList_Present_Score[4]	= ValentineRoseTopList_Present_Top4_Num
	g_ValentineRoseTopList_Present_Score[5]	= ValentineRoseTopList_Present_Top5_Num
	
	g_ValentineRoseTopList_Receive_Name[1]	= ValentineRoseTopList_Receive_Top1_Name
	g_ValentineRoseTopList_Receive_Name[2]	= ValentineRoseTopList_Receive_Top2_Name
	g_ValentineRoseTopList_Receive_Name[3]	= ValentineRoseTopList_Receive_Top3_Name
	g_ValentineRoseTopList_Receive_Name[4]	= ValentineRoseTopList_Receive_Top4_Name
	g_ValentineRoseTopList_Receive_Name[5]	= ValentineRoseTopList_Receive_Top5_Name
	
	g_ValentineRoseTopList_Receive_Score[1]	= ValentineRoseTopList_Receive_Top1_Num
	g_ValentineRoseTopList_Receive_Score[2]	= ValentineRoseTopList_Receive_Top2_Num
	g_ValentineRoseTopList_Receive_Score[3]	= ValentineRoseTopList_Receive_Top3_Num
	g_ValentineRoseTopList_Receive_Score[4]	= ValentineRoseTopList_Receive_Top4_Num
	g_ValentineRoseTopList_Receive_Score[5]	= ValentineRoseTopList_Receive_Top5_Num
	
	g_ValentineRoseTopList_SendBonus[1].action = ValentineRoseTopList_Prize_Present_Top1_Item
	g_ValentineRoseTopList_SendBonus[2].action = ValentineRoseTopList_Prize_Present_Top2_Item
	g_ValentineRoseTopList_SendBonus[3].action = ValentineRoseTopList_Prize_Present_Top3_Item
	
	g_ValentineRoseTopList_SendBonus[4].action = ValentineRoseTopList_Prize_Present_Top1_Item
	g_ValentineRoseTopList_SendBonus[5].action = ValentineRoseTopList_Prize_Present_Top2_Item
	g_ValentineRoseTopList_SendBonus[6].action = ValentineRoseTopList_Prize_Present_Top3_Item
		
	g_ValentineRoseTopList_SendBonus[7].action = ValentineRoseTopList_Prize1_Present_Top1_Item
	g_ValentineRoseTopList_SendBonus[8].action = ValentineRoseTopList_Prize1_Present_Top1_Item2
	g_ValentineRoseTopList_SendBonus[9].action = ValentineRoseTopList_Prize1_Present_Top2_Item
	g_ValentineRoseTopList_SendBonus[10].action = ValentineRoseTopList_Prize1_Present_Top3_Item

	g_ValentineRoseTopList_ReceiveBonus[1].action = ValentineRoseTopList_Prize_Receive_Top1_Item
	g_ValentineRoseTopList_ReceiveBonus[2].action = ValentineRoseTopList_Prize_Receive_Top2_Item
	g_ValentineRoseTopList_ReceiveBonus[3].action = ValentineRoseTopList_Prize_Receive_Top3_Item

	g_ValentineRoseTopList_ReceiveBonus[4].action = ValentineRoseTopList_Prize_Receive_Top1_Item
	g_ValentineRoseTopList_ReceiveBonus[5].action = ValentineRoseTopList_Prize_Receive_Top2_Item
	g_ValentineRoseTopList_ReceiveBonus[6].action = ValentineRoseTopList_Prize_Receive_Top3_Item
	
	g_ValentineRoseTopList_ReceiveBonus[7].action = ValentineRoseTopList_Prize1_Receive_Top1_Item
	g_ValentineRoseTopList_ReceiveBonus[8].action = ValentineRoseTopList_Prize1_Receive_Top1_Item2
	g_ValentineRoseTopList_ReceiveBonus[9].action = ValentineRoseTopList_Prize1_Receive_Top2_Item
	g_ValentineRoseTopList_ReceiveBonus[10].action = ValentineRoseTopList_Prize1_Receive_Top3_Item
	
--ðÑng hàng thÑ bäng ð±i tß½ng quan kh±ng ki®n
	ValentineRoseTopList_Exchange_Qingrenjie_Action[1] = ValentineRoseTopList_ExchangeFrame_BK1_Icon
	ValentineRoseTopList_Exchange_Qingrenjie_Action[2] = ValentineRoseTopList_ExchangeFrame_BK2_Icon
	ValentineRoseTopList_Exchange_Qingrenjie_Action[3] = ValentineRoseTopList_ExchangeFrame_BK3_Icon
	ValentineRoseTopList_Exchange_Qingrenjie_Action[4] = ValentineRoseTopList_ExchangeFrame_BK4_Icon
	ValentineRoseTopList_Exchange_Qingrenjie_Action[5] = ValentineRoseTopList_ExchangeFrame_BK5_Icon
	ValentineRoseTopList_Exchange_Qingrenjie_Action[6] = ValentineRoseTopList_ExchangeFrame_BK6_Icon

	ValentineRoseTopList_Exchange_Qingrenjie_Button[1] = ValentineRoseTopList_ExchangeFrame_BK1_Button
	ValentineRoseTopList_Exchange_Qingrenjie_Button[2] = ValentineRoseTopList_ExchangeFrame_BK2_Button
	ValentineRoseTopList_Exchange_Qingrenjie_Button[3] = ValentineRoseTopList_ExchangeFrame_BK3_Button
	ValentineRoseTopList_Exchange_Qingrenjie_Button[4] = ValentineRoseTopList_ExchangeFrame_BK4_Button
	ValentineRoseTopList_Exchange_Qingrenjie_Button[5] = ValentineRoseTopList_ExchangeFrame_BK5_Button
	ValentineRoseTopList_Exchange_Qingrenjie_Button[6] = ValentineRoseTopList_ExchangeFrame_BK6_Button

	ValentineRoseTopList_Exchange_Qingrenjie_Text[1] = ValentineRoseTopList_ExchangeFrame_BK1_Text
	ValentineRoseTopList_Exchange_Qingrenjie_Text[2] = ValentineRoseTopList_ExchangeFrame_BK2_Text
	ValentineRoseTopList_Exchange_Qingrenjie_Text[3] = ValentineRoseTopList_ExchangeFrame_BK3_Text
	ValentineRoseTopList_Exchange_Qingrenjie_Text[4] = ValentineRoseTopList_ExchangeFrame_BK4_Text
	ValentineRoseTopList_Exchange_Qingrenjie_Text[5] = ValentineRoseTopList_ExchangeFrame_BK5_Text
	ValentineRoseTopList_Exchange_Qingrenjie_Text[6] = ValentineRoseTopList_ExchangeFrame_BK6_Text

	ValentineRoseTopList_Exchange_Chiqingyu_Action[1] = ValentineRoseTopList_ExchangeFrame1_BK1_Icon
	ValentineRoseTopList_Exchange_Chiqingyu_Action[2] = ValentineRoseTopList_ExchangeFrame1_BK2_Icon
	ValentineRoseTopList_Exchange_Chiqingyu_Action[3] = ValentineRoseTopList_ExchangeFrame1_BK3_Icon
	ValentineRoseTopList_Exchange_Chiqingyu_Action[4] = ValentineRoseTopList_ExchangeFrame1_BK4_Icon	

	ValentineRoseTopList_Exchange_Chiqingyu_Button[1] = ValentineRoseTopList_ExchangeFrame1_BK1_Button
	ValentineRoseTopList_Exchange_Chiqingyu_Button[2] = ValentineRoseTopList_ExchangeFrame1_BK2_Button
	ValentineRoseTopList_Exchange_Chiqingyu_Button[3] = ValentineRoseTopList_ExchangeFrame1_BK3_Button
	ValentineRoseTopList_Exchange_Chiqingyu_Button[4] = ValentineRoseTopList_ExchangeFrame1_BK4_Button

	ValentineRoseTopList_Exchange_Chiqingyu_Text[1] = ValentineRoseTopList_ExchangeFrame1_BK1_Text
	ValentineRoseTopList_Exchange_Chiqingyu_Text[2] = ValentineRoseTopList_ExchangeFrame1_BK2_Text
	ValentineRoseTopList_Exchange_Chiqingyu_Text[3] = ValentineRoseTopList_ExchangeFrame1_BK3_Text
	ValentineRoseTopList_Exchange_Chiqingyu_Text[4] = ValentineRoseTopList_ExchangeFrame1_BK4_Text
		
end

--===============================================
-- OnEvent()
--===============================================
function ValentineRoseTopList_OnEvent(event)
	if (event  == "UI_COMMAND") and (tonumber(arg0) == 891049) then
		--thiªt trí trß¾c m£t trang
		local npage = Get_XParam_INT(0)
		if npage == 4 then
			--bi¬u hi®n m£t biên
			g_ValentineRoseTopList_CurPage = npage
			g_ValentineRoseTopList_Btn_Page[g_ValentineRoseTopList_CurPage] : SetCheck(1)
			this:Show()
			ValentineRoseTopList_Exchange_Qingrenjie_Update()
			ValentineRoseTopList_Exchange_Chiqingyu_Update()
		else
			if npage < 1 or npage > 3 then
				return
			end
			g_ValentineRoseTopList_CurPage = npage
			g_ValentineRoseTopList_Btn_Page[g_ValentineRoseTopList_CurPage] : SetCheck(1)
			--bi¬u hi®n trÕng thái
			local state = Get_XParam_INT(1)
			if state ~= nil and state >= 0 then
				ValentineRoseTopList_Rank_ShowState(state)
			end
			--bi¬u hi®n th§t th¶i trß¾c
			local strTime = Get_XParam_STR(0)
			if strTime ~= nil then
				ValentineRoseTopList_Ranking_CountDown:SetText("#{QRPHB_150113_9}"..strTime)
			end
		end
	elseif (event == "UPDATA_ROSE_TOPLIST") then
		--ð±i m¾i MD
		ValentineRoseTopList_Rank_ShowRoseNum()
	elseif (event == "OPEN_ROSE_TOPLIST") then
		--bi¬u hi®n ðÑng hàng thÑ bäng
		ValentineRoseTopList_Rank_ShowTopList()
	elseif (event == "ADJEST_UI_POS") then
		ValentineRoseTopList_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ValentineRoseTopList_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		ValentineRoseTopList_Close_Click()
	end
end

--===============================================
-- dß¾i Vi m£t biên ð±i m¾i bi¬u hi®n
--===============================================
--bi¬u hi®n ðÑng hàng thÑ bäng trÕng thái
function ValentineRoseTopList_Rank_ShowState(state)	
	g_ValentineRoseTopList_State = state
end

--bi¬u hi®n thu t£ng hoa s¯ lßþng
function ValentineRoseTopList_Rank_ShowRoseNum()
	if g_ValentineRoseTopList_CurPage < 1 or g_ValentineRoseTopList_CurPage > 3 then
		--PushDebugMessage("trß¾c m£t trang ký không phäi ðÑng hàng thÑ bäng")
		return
	end
	
	local nSendNum =  DataPool:GetPlayerMission_DataRound(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].sendmd)
	local nNumStr = ScriptGlobal_Format(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].strsendNum, nSendNum)
	ValentineRoseTopList_Present_Me:SetText(nNumStr)
	
	local nReceiveNum =  DataPool:GetPlayerMission_DataRound(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].receivemd)
	local nReceiveNumStr = ScriptGlobal_Format(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].strreceiveNum, nReceiveNum)
	ValentineRoseTopList_Receive_Me:SetText(nReceiveNumStr)
end

--bi¬u hi®n ðÑng hàng thÑ bäng
function ValentineRoseTopList_Rank_ShowTopList()
	--hæu hi®u tính phán ðoán
	if g_ValentineRoseTopList_CurPage < 1 or g_ValentineRoseTopList_CurPage > 3 then
		--PushDebugMessage("trß¾c m£t trang ký không phäi ðÑng hàng thÑ bäng")
		return
	end
	
	--bi¬u hi®n m£t biên
	this:Show()
	
	--che d¤u ð±i t£ng ph¦m
	ValentineRoseTopList_Exchange_Client:Hide()
	
	--bi¬u hi®n ðÑng hàng thÑ bäng
	ValentineRoseTopList_Ranking_Frame:Show()	

	--bi¬u hi®n hoÕt ðµng thuyªt minh
	ValentineRoseTopList_Ranking_Info:SetText(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].desc)
	
	--bi¬u hi®n t£ng hoa tß½ng quan tin tÑc
	ValentineRoseTopList_Present_TitleName:SetText(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].sendtitle)
	local nSendNum =  DataPool:GetPlayerMission_DataRound(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].sendmd)
	local nNumStr = ScriptGlobal_Format(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].strsendNum, nSendNum)
	ValentineRoseTopList_Present_Me:SetText(nNumStr)
	
	--bi¬u hi®n thu hoa s¯ lßþng
	ValentineRoseTopList_Receive_TitleName:SetText(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].receivetitle)
	local nReceiveNum =  DataPool:GetPlayerMission_DataRound(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].receivemd)
	local nReceiveNumStr = ScriptGlobal_Format(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].strreceiveNum, nReceiveNum)
	ValentineRoseTopList_Receive_Me:SetText(nReceiveNumStr)

	--bi¬u hi®n thß·ng cho li®t bi¬u
	ValentineRoseTopList_Rank_ShowBonusList()

	--bi¬u hi®n bäng ðan
	local strDefName = ValentineRoseTopList_Rank_DefaultName()
	for i=1, g_ValentineRoseTopList_Count do
		--m¾i b¡t ð¥u hoá cam ch¸u giá tr¸
		g_ValentineRoseTopList_Present_Name[i]:SetText(strDefName)--“????”??“????”
		g_ValentineRoseTopList_Present_Score[i]:SetText("#{QRPHB_150113_21}")--“?????”??“?????”
		--ð±i m¾i s¯ li®u
		local index,name,score = DataPool:Lua_GetRoseSendTopListInfo(i-1)
		if index ~= nil and index >= 0 and name ~= "" then
			g_ValentineRoseTopList_Present_Name[i]:SetText("#cfff263"..name)
			local scoreStr = ScriptGlobal_Format(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].strsend, tostring(score))
			g_ValentineRoseTopList_Present_Score[i]:SetText(scoreStr)--“?????XXX”??“?????XXX”
		end
	end
	
	for i=1, g_ValentineRoseTopList_Count do
		--m¾i b¡t ð¥u hoá cam ch¸u giá tr¸
		g_ValentineRoseTopList_Receive_Name[i]:SetText(strDefName)--“????”??“????”
		g_ValentineRoseTopList_Receive_Score[i]:SetText("#{QRPHB_150113_30}")--“?????”??“?????”
		--ð±i m¾i s¯ li®u
		local index,name,score = DataPool:Lua_GetRoseReceiveTopListInfo(i-1)
		if index ~= nil and index >= 0 and name ~= "" then
			g_ValentineRoseTopList_Receive_Name[i]:SetText("#cfff263"..name)
			local scoreStr = ScriptGlobal_Format(g_ValentineRoseTopList_Info[g_ValentineRoseTopList_CurPage].strreceive, tostring(score))
			g_ValentineRoseTopList_Receive_Score[i]:SetText(scoreStr)--“?????XXX”??“?????XXX”
		end
	end
end

--bi¬u hi®n thß·ng cho li®t bi¬u --ð£c tä --th§n sØa
function ValentineRoseTopList_Rank_ShowBonusList()
	--hæu hi®u tính phán ðoán
	if g_ValentineRoseTopList_CurPage < 1 or g_ValentineRoseTopList_CurPage > 3 then
		--PushDebugMessage("trß¾c m£t trang ký không phäi ðÑng hàng thÑ bäng")
		return
	end
	
	--riêng thß·ng cho bi¬u hi®n
	if g_ValentineRoseTopList_CurPage == 1 then
		--thiªt trí ð° tiêu
		for i = 1, 3 do
			local theAction = DataPool:CreateActionItemForShow(g_ValentineRoseTopList_SendBonus[i].itemid, g_ValentineRoseTopList_SendBonus[i].count)
			if theAction:GetID() ~= 0 then
				g_ValentineRoseTopList_SendBonus[i].action:SetActionItem(theAction:GetID())
			end
		end		
		for i = 1, 3 do
			local theAction = DataPool:CreateActionItemForShow(g_ValentineRoseTopList_ReceiveBonus[i].itemid, g_ValentineRoseTopList_ReceiveBonus[i].count)
			if theAction:GetID() ~= 0 then
				g_ValentineRoseTopList_ReceiveBonus[i].action:SetActionItem(theAction:GetID())
			end
		end

		--bi¬u hi®n che d¤u
		ValentineRoseTopList_Ranking_Prize_Frame:Show()
		ValentineRoseTopList_Ranking_Prize1_Frame:Hide()
		ValentineRoseTopList_Prize_Present_Top1_ItemPreview:Show()
		ValentineRoseTopList_Prize_Present_Top2_ItemPreview:Show()
		ValentineRoseTopList_Prize_Present_Top3_ItemPreview:Show()
		ValentineRoseTopList_Prize_Receive_Top1_ItemPreview:Show()
		ValentineRoseTopList_Prize_Receive_Top2_ItemPreview:Show()
		ValentineRoseTopList_Prize_Receive_Top3_ItemPreview:Show()		
	elseif g_ValentineRoseTopList_CurPage == 2 then
		--thiªt trí ð° tiêu
		for i = 4, 6 do
			local theAction = DataPool:CreateActionItemForShow(g_ValentineRoseTopList_SendBonus[i].itemid, g_ValentineRoseTopList_SendBonus[i].count)
			if theAction:GetID() ~= 0 then
				g_ValentineRoseTopList_SendBonus[i].action:SetActionItem(theAction:GetID())
			end
		end		
		for i = 4, 6 do
			local theAction = DataPool:CreateActionItemForShow(g_ValentineRoseTopList_ReceiveBonus[i].itemid, g_ValentineRoseTopList_ReceiveBonus[i].count)
			if theAction:GetID() ~= 0 then
				g_ValentineRoseTopList_ReceiveBonus[i].action:SetActionItem(theAction:GetID())
			end
		end
		
		--bi¬u hi®n che d¤u
		ValentineRoseTopList_Ranking_Prize_Frame:Show()
		ValentineRoseTopList_Ranking_Prize1_Frame:Hide()
		ValentineRoseTopList_Prize_Present_Top1_ItemPreview:Show()
		ValentineRoseTopList_Prize_Present_Top2_ItemPreview:Show()
		ValentineRoseTopList_Prize_Present_Top3_ItemPreview:Show()
		ValentineRoseTopList_Prize_Receive_Top1_ItemPreview:Show()
		ValentineRoseTopList_Prize_Receive_Top2_ItemPreview:Show()
		ValentineRoseTopList_Prize_Receive_Top3_ItemPreview:Show()		
	elseif g_ValentineRoseTopList_CurPage == 3 then
		--thiªt trí ð° tiêu
		for i = 7, 10 do
			local theAction = DataPool:CreateActionItemForShow(g_ValentineRoseTopList_SendBonus[i].itemid, g_ValentineRoseTopList_SendBonus[i].count)
			if theAction:GetID() ~= 0 then
				g_ValentineRoseTopList_SendBonus[i].action:SetActionItem(theAction:GetID())
			end
		end
		
		for i = 7, 10 do
			local theAction = DataPool:CreateActionItemForShow(g_ValentineRoseTopList_ReceiveBonus[i].itemid, g_ValentineRoseTopList_ReceiveBonus[i].count)
			if theAction:GetID() ~= 0 then
				g_ValentineRoseTopList_ReceiveBonus[i].action:SetActionItem(theAction:GetID())
			end
		end		
	
		--bi¬u hi®n che d¤u
		ValentineRoseTopList_Ranking_Prize_Frame:Hide()
		ValentineRoseTopList_Ranking_Prize1_Frame:Show()
	end

end

--bi¬u hi®n cam ch¸u tên
function ValentineRoseTopList_Rank_DefaultName()
	local strMsg=""
	
	if g_ValentineRoseTopList_State < 6 then 
		strMsg = "#{MGCQ_151230_21}"
	elseif g_ValentineRoseTopList_State >= 6 then 
		strMsg = "#{MGCQ_151230_22}"	
	end
		
	return strMsg
end

--===============================================
-- dß¾i Vi sñ ki®n hß·ng Ñng
--===============================================
--ði¬m ðánh ðóng cØa
function ValentineRoseTopList_Close_Click()
	--s¯ li®u thanh Không
	ValentineRoseTopList_Clear()
	--m£t biên che d¤u
	this:Hide()
end

--ði¬m ðánh trang ký
function ValentineRoseTopList_Page_Click(index)
	--hæu hi®u tính phán ðoán
	if index <= 0 or index > g_ValentineRoseTopList_MaxPage then
		--PushDebugMessage("trang ký sai l¥m, xin mµt l¥n næa lña ch÷n")
		return
	end
	
	local nPage = g_ValentineRoseTopList_CurPage
	g_ValentineRoseTopList_CurPage = index
	
	--trang m£t nµi dung ð±i m¾i
	if g_ValentineRoseTopList_CurPage >= 1 and g_ValentineRoseTopList_CurPage <= 3 then
		--näy sinh cái m¾i ðÑng hàng thÑ bäng
		local flag = ValentineRoseTopList_RankClick_Refresh()
		if flag == 0 and nPage >= 1 and nPage <= 5 then
			g_ValentineRoseTopList_Btn_Page[nPage]:SetCheck(1)--??????
		end
	elseif g_ValentineRoseTopList_CurPage == 4 then
		ValentineRoseTopList_Exchange_Qingrenjie_Update()
		ValentineRoseTopList_Exchange_Chiqingyu_Update()
	--elseif g_ValentineRoseTopList_CurPage == 5 then
	--	ValentineRoseTopList_Exchange_Chiqingyu_Update()
	end
end

--ði¬m ðánh näy sinh cái m¾i
function ValentineRoseTopList_RankClick_Refresh()
	--hæu hi®u tính phán ðoán
	if g_ValentineRoseTopList_CurPage < 1 or g_ValentineRoseTopList_CurPage > 3 then
		--PushDebugMessage("trß¾c m£t trang ký không phäi ðÑng hàng thÑ bäng")
		return 0
	end
	--phán ðoán th¶i gian phøc h°i
	local nCooldown = g_ValentineRoseTopList_Cooldown[g_ValentineRoseTopList_CurPage]
	local iCur = FindFriendDataPool:GetTickCount()
	if ( iCur - nCooldown < g_ValentineRoseTopList_CooldownDur) then
		PushDebugMessage("#{MGCQ_151230_01}")
	  return 0
	end
	g_ValentineRoseTopList_Cooldown[g_ValentineRoseTopList_CurPage] = iCur
	
	--thïnh c¥u phøc vø khí s¯ li®u
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "ClientAskRoseTopList" )
		Set_XSCRIPT_ScriptID( 891049 )--???????891049
		Set_XSCRIPT_Parameter(0,g_ValentineRoseTopList_CurPage)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
	
	return 1
end

--t£ng t¯n chút ðánh dñ lãm
function ValentineRoseTopList_Present_Zhanshi(index)
	--tham s¯ phán ðoán
	if index < 1 or index > 3 then
		return
	end
	--bi¬u hi®n dñ lãm m£t biên
	PushEvent("OPEN_ROSETOPLIST_ZHANSHI",index, g_ValentineRoseTopList_CurPage)
end

--thu t¯n chút ðánh dñ lãm
function ValentineRoseTopList_Receive_Zhanshi(index)
	--tham s¯ phán ðoán
	if index < 1 or index > 3 then
		return
	end
	--bi¬u hi®n dñ lãm m£t biên
	PushEvent("OPEN_ROSETOPLIST_ZHANSHI",index, g_ValentineRoseTopList_CurPage)
end

--ði¬m ðánh t£ng hoa bäng lînh thß·ng
function ValentineRoseTopList_Prize_Present(pos)
	--hæu hi®u tính phán ðoán
	if g_ValentineRoseTopList_CurPage < 1 or g_ValentineRoseTopList_CurPage > 3 then
		--PushDebugMessage("trß¾c m£t trang ký không phäi ðÑng hàng thÑ bäng")
		return
	end	
	
	--tham s¯ phán ðoán
	if pos < 1 or pos > 3 then
		return
	end
	
	--phán ðoán lînh thß·ng th¶i gian
	if g_ValentineRoseTopList_State == 0 then--??????
		PushDebugMessage(g_ValentineRoseTopList_Tip[g_ValentineRoseTopList_CurPage].tip1)
		return
	elseif g_ValentineRoseTopList_State >= 1 and g_ValentineRoseTopList_State <= 5 then--??????
		PushDebugMessage(g_ValentineRoseTopList_Tip[g_ValentineRoseTopList_CurPage].tip2)
		return
	elseif g_ValentineRoseTopList_State == 6 then--????
	else--??????
		PushDebugMessage(g_ValentineRoseTopList_Tip[g_ValentineRoseTopList_CurPage].tip3)
		return
	end
	
	--phán ðoán an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{MGCQ_151230_77}")--??????????????????????????????????????
		return
	end
	
	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
  if CheckPhoneMibaoAndMinorPassword() ~= 1 then	
    return
  end
	
	--lînh thß·ng
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "ClientGetRoseSendTopListPrize" )
		Set_XSCRIPT_ScriptID( 891049 )--???????891049
		Set_XSCRIPT_Parameter(0,g_ValentineRoseTopList_CurPage)
		Set_XSCRIPT_Parameter(1,pos)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()

end

--ði¬m ðánh thu hoa bäng lînh thß·ng
function ValentineRoseTopList_Prize_Receive(pos)
	--hæu hi®u tính phán ðoán
	if g_ValentineRoseTopList_CurPage < 1 or g_ValentineRoseTopList_CurPage > 3 then
		--PushDebugMessage("trß¾c m£t trang ký không phäi ðÑng hàng thÑ bäng")
		return
	end	
	
	--tham s¯ phán ðoán
	if pos < 1 or pos > 3 then
		return
	end
	
	--phán ðoán lînh thß·ng th¶i gian
	if g_ValentineRoseTopList_State == 0 then--??????
		PushDebugMessage(g_ValentineRoseTopList_Tip[g_ValentineRoseTopList_CurPage].tip1)
		return
	elseif g_ValentineRoseTopList_State >= 1 and g_ValentineRoseTopList_State <= 5 then--??????
		PushDebugMessage(g_ValentineRoseTopList_Tip[g_ValentineRoseTopList_CurPage].tip2)
		return
	elseif g_ValentineRoseTopList_State == 6 then--????
	else--??????
		PushDebugMessage(g_ValentineRoseTopList_Tip[g_ValentineRoseTopList_CurPage].tip3)
		return
	end
	
	--phán ðoán an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{MGCQ_151230_77}")--??????????????????????????????????????
		return
	end
	
	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
  if CheckPhoneMibaoAndMinorPassword() ~= 1 then	
    return
  end
	
	--lînh thß·ng
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "ClientGetRoseReceiveTopListPrize" )
		Set_XSCRIPT_ScriptID( 891049 )--???????891049
		Set_XSCRIPT_Parameter(0,g_ValentineRoseTopList_CurPage)
		Set_XSCRIPT_Parameter(1,pos)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()

end

--===============================================
-- dß¾i làm c½ s· hàm s¯
--===============================================
--trÕng thái thanh Không
function ValentineRoseTopList_Clear()
 	--trß¾c m£t s¯ trang thanh Không
	g_ValentineRoseTopList_CurPage = 0
	--hoÕt ðµng trÕng thái thanh Không
	g_ValentineRoseTopList_State = -1
end

--trùng trí v¸ trí
function ValentineRoseTopList_ResetPos()
	ValentineRoseTopList_Frame:SetProperty("UnifiedPosition",g_ValentineRoseTopList_UnifiedPosition)
end


--===============================================
-- dß¾i Vi ð±i thß·ng cho
--===============================================
--tình nhân kªt ð±i thß·ng cho cØa s±
function ValentineRoseTopList_Exchange_Qingrenjie_Update()
	ValentineRoseTopList_Ranking_Frame:Hide()
	ValentineRoseTopList_Exchange_Client:Show()
	--ValentineRoseTopList_Exchange_GiftFrame:Show()
	--ValentineRoseTopList_Exchange_GiftFrame1:Show()
	
	ValentineRoseTopList_Exchange_Info:SetText( "#{MGCQ_151230_101}" )
	
	for i = 1, table.getn(g_ValentineRoseTopList_Qingrenjie_Bonus) do
		local theAction = DataPool:CreateActionItemForShow(g_ValentineRoseTopList_Qingrenjie_Bonus[i].itemid, g_ValentineRoseTopList_Qingrenjie_Bonus[i].count)
		if theAction:GetID() ~= 0 then
			ValentineRoseTopList_Exchange_Qingrenjie_Action[i]:SetActionItem(theAction:GetID())
		end
		
		local strText = ScriptGlobal_Format("#{MGCQ_151230_103}", g_ValentineRoseTopList_Qingrenjie_Bonus[i].neednum)
		local strTips = ScriptGlobal_Format("#{MGCQ_151230_104}", g_ValentineRoseTopList_Qingrenjie_Bonus[i].neednum, g_ValentineRoseTopList_Qingrenjie_Bonus[i].name)
		ValentineRoseTopList_Exchange_Qingrenjie_Text[i]:SetText( strText )
		ValentineRoseTopList_Exchange_Qingrenjie_Text[i]:SetToolTip( strTips )
		ValentineRoseTopList_Exchange_Qingrenjie_Button[i]:SetToolTip( strTips )
	end
	
end

--si tình ng÷c ð±i thß·ng cho cØa s±
function ValentineRoseTopList_Exchange_Chiqingyu_Update()
	--ValentineRoseTopList_Ranking_Frame:Hide()
	--ValentineRoseTopList_Exchange_Client:Show()
	--ValentineRoseTopList_Exchange_GiftFrame:Hide()
	--ValentineRoseTopList_Exchange_GiftFrame1:Show()
	
	--ValentineRoseTopList_Exchange_Info:SetText( "#{MGCQ_151230_105}" )
	
	local MySex =Player:GetMySex()
	for i = 1, table.getn(g_ValentineRoseTopList_Chiqingyu_Bonus) do
		
		local itemId
		if MySex == 0 then
			itemId = g_ValentineRoseTopList_Chiqingyu_Bonus[i].itemid2
		elseif MySex == 1 then
			itemId = g_ValentineRoseTopList_Chiqingyu_Bonus[i].itemid
		end
		
		local theAction = DataPool:CreateActionItemForShow(itemId, g_ValentineRoseTopList_Chiqingyu_Bonus[i].count)
		if theAction:GetID() ~= 0 then
			ValentineRoseTopList_Exchange_Chiqingyu_Action[i]:SetActionItem(theAction:GetID())
		end
		
		local itemname
		if MySex == 0 then
			itemname = g_ValentineRoseTopList_Chiqingyu_Bonus[i].namewoman
		elseif MySex == 1 then
			itemname = g_ValentineRoseTopList_Chiqingyu_Bonus[i].name
		end
		
		local strText = ScriptGlobal_Format("#{MGCQ_151230_107}", g_ValentineRoseTopList_Chiqingyu_Bonus[i].neednum)
		local strTips = ScriptGlobal_Format("#{MGCQ_151230_108}", g_ValentineRoseTopList_Chiqingyu_Bonus[i].neednum, itemname)
		ValentineRoseTopList_Exchange_Chiqingyu_Text[i]:SetText( strText )
		ValentineRoseTopList_Exchange_Chiqingyu_Text[i]:SetToolTip( strTips )
		ValentineRoseTopList_Exchange_Chiqingyu_Button[i]:SetToolTip( strTips )
	end
	
end

--tình nhân kªt ð±i thß·ng cho
function ValentineRoseTopList_Exchange_Qingrenjie_Click(i)
	local str = ScriptGlobal_Format("#{MGCQ_151230_177}", g_ValentineRoseTopList_Qingrenjie_Bonus[i].neednum, g_ValentineRoseTopList_Qingrenjie_Bonus[i].name)
	PushEvent("ROSERANK_EXCHANGE_CONFIRM", 1, i, str)
end

--si tình ng÷c ð±i thß·ng cho
function ValentineRoseTopList_Exchange_Chiqingyu_Click(i)
	local MySex =Player:GetMySex()
	local itemname
	if MySex == 0 then
		itemname = g_ValentineRoseTopList_Chiqingyu_Bonus[i].namewoman
	elseif MySex == 1 then
		itemname = g_ValentineRoseTopList_Chiqingyu_Bonus[i].name
	end
	
	local str = ScriptGlobal_Format("#{MGCQ_151230_178}", g_ValentineRoseTopList_Chiqingyu_Bonus[i].neednum, itemname)
	PushEvent("ROSERANK_EXCHANGE_CONFIRM", 2, i, str)
end

--Tá Khai nguyên bäo cØa hàng ——hoa vû nhân gian ——Xuân thành bách hoa
function ValentineRoseTopList_BuyRose()
	ValentineRoseTopList_Shop_Goto(0, 6, 5)
end

function ValentineRoseTopList_Shop_Goto(Fenye, Tag, Shop)
	if(IsWindowShow("YuanbaoShop")) then
		CloseWindow("YuanbaoShop", true)
	end
	PushEvent("TOGGLE_YUANBAOSHOP", Fenye, -1, -1, Tag, Shop)
end





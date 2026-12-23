-- tài li®u hþp thành m£t biên  2017-8-25 lishilong
--
local MAX_OBJ_DISTANCE = 3.0
local objCared = -1
local npcObjId = -1

local g_CaiLiaoCompound_Num 	= 0		-- ???????
local g_CaiLiaoCompound_Select 	= -1	-- ????????????,?0??
local g_CaiLiaoCompound_Index 	= {}	-- ????????????????????

local g_MaxNum_PerTime 			= 7500	-- ??????
local g_CurNum_PerTime			= 1		-- ??????
local g_FunControl				= 0		-- ?????????????

local g_CaiLiaoCompoundFrame_UnifiedPosition

-- ch÷n hÕng tin tÑc
local g_CaiLiaoCompound_Info = 
{
	[1] = {		--		??
		name = "#{CLHC_170824_04}", bShow = 0, bCanCompound = 0,
		[1] = { subname = "#{CLHC_170824_05}", bCanCompound = 0},
		[2] = { subname = "#{CLHC_170824_06}", bCanCompound = 0},
		[3] = { subname = "#{CLHC_170824_07}", bCanCompound = 0},
		[4] = { subname = "#{CLHC_170824_08}", bCanCompound = 0},
		},
	[2] = {		--		??
		name = "#{CLHC_170824_09}", bShow = 0, bCanCompound = 0,
		[1] = { subname = "#{CLHC_170824_10}", bCanCompound = 0},
		[2] = { subname = "#{CLHC_170824_11}", bCanCompound = 0},
		[3] = { subname = "#{CLHC_170824_12}", bCanCompound = 0},
		[4] = { subname = "#{CLHC_170824_13}", bCanCompound = 0},
		},
	[3] = {		--		??
		name = "#{CLHC_170824_14}", bShow = 0, bCanCompound = 0,
		[1] = { subname = "#{CLHC_170824_15}", bCanCompound = 0},
		[2] = { subname = "#{CLHC_170824_16}", bCanCompound = 0},
		[3] = { subname = "#{CLHC_170824_17}", bCanCompound = 0},
		[4] = { subname = "#{CLHC_170824_18}", bCanCompound = 0},
		},
}

-- hþp thành tr¸ s¯
local g_CaiLiaoCompound_Data = 
{
	-- level1 Vi mänh nhö, level4 Vi C¤p 3 tài li®u, nhß v§y
	[1] = { newlevel = 2, needlevel = 1, needcount = 5, needmoney = 500, },
	[2] = { newlevel = 3, needlevel = 2, needcount = 5, needmoney = 1000, },
	[3] = { newlevel = 4, needlevel = 3, needcount = 5, needmoney = 1500, },
	[4] = { newlevel = 5, needlevel = 4, needcount = 5, needmoney = 5000, },
}

-- ðÕo cø
local g_CaiLiaoCompound_Item = 
{
	[1]=
	{
		{nItemID = 20502000, strShowName = "#{CLHC_170904_74}"},	--????
		{nItemID = 20502001, strShowName = "#{CLHC_170904_77}"},	--1???
		{nItemID = 20502002, strShowName = "#{CLHC_170904_78}"},	--2???
		{nItemID = 20502003, strShowName = "#{CLHC_170904_79}"},	--3???
		{nItemID = 20502004, strShowName = "#{CLHC_170904_80}"},	--4???
	},
	
	[2]=
	{
		{nItemID = 20501000, strShowName = "#{CLHC_170904_75}"},	--????
		{nItemID = 20501001, strShowName = "#{CLHC_170904_81}"},	--1???
		{nItemID = 20501002, strShowName = "#{CLHC_170904_82}"},	--2???
		{nItemID = 20501003, strShowName = "#{CLHC_170904_83}"},	--3???
		{nItemID = 20501004, strShowName = "#{CLHC_170904_84}"},	--4???
	},
	
	[3]=
	{
		{nItemID = 20500000, strShowName = "#{CLHC_170904_76}"},	--????
		{nItemID = 20500001, strShowName = "#{CLHC_170904_85}"},	--1???
		{nItemID = 20500002, strShowName = "#{CLHC_170904_86}"},	--2???
		{nItemID = 20500003, strShowName = "#{CLHC_170904_87}"},	--3???
		{nItemID = 20500004, strShowName = "#{CLHC_170904_88}"},	--4???
	},
}

--=========================================================
-- PreLoad
--=========================================================
function CaiLiaoCompound_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT")
	this:RegisterEvent("SCENE_TRANSED")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")
	this:RegisterEvent("UNIT_MONEY")
	this:RegisterEvent("MONEYJZ_CHANGE")
	
	this : RegisterEvent("ADJEST_UI_POS")
	this : RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

--=========================================================
-- OnLoad
--=========================================================
function CaiLiaoCompound_OnLoad()
	g_CaiLiaoCompoundFrame_UnifiedPosition = CaiLiaoCompoundFrame:GetProperty("UnifiedPosition")
end

--=========================================================
-- OnEvent
--=========================================================
function CaiLiaoCompound_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 920170825 ) then
		local nOpType 	= Get_XParam_INT(0)
		local objid 	= Get_XParam_INT(1)
		-- ðóng cØa m£t biên
		if objid == nil or objid < 0 then
			if this:IsVisible() then
				CaiLiaoCompound_Close()
			end
		else
			-- c¦n näy sinh cái m¾i m£t biên
			if 2 == nOpType and this:IsVisible() then
				CaiLiaoCompound_Update(0)
				if g_CaiLiaoCompound_Select >= 0 then
					CaiLiaoCompound_List : SetItemSelectByItemID(g_CaiLiaoCompound_Select)
				end
				return
			end
			-- Tá Khai m£t biên
			-- chú ý npc
			npcObjId = objid
			objCared = DataPool : GetNPCIDByServerID(tonumber(objid))
			this:CareObject(objCared, 1, "CaiLiaoCompound")
			-- bi¬u hi®n m£t biên
			this:Show()
			CaiLiaoCompound_Update(1)
		end
	elseif ( event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() ) then
		CaiLiaoCompound_Update(0)
		if g_CaiLiaoCompound_Select >= 0 then
			CaiLiaoCompound_List : SetItemSelectByItemID(g_CaiLiaoCompound_Select)
		end
	elseif ( event == "OBJECT_CARED_EVENT" ) then
		if(tonumber(arg0) ~= objCared) then
			return
		end
		-- nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			-- ðóng cØa m£t biên
			CaiLiaoCompound_Close()
		end	
	elseif ( event == "SCENE_TRANSED" ) then
		-- ðóng cØa m£t biên
		CaiLiaoCompound_Close()
	-- ti«n tài thay ð±i
	elseif event == "UNIT_MONEY" or event == "MONEYJZ_CHANGE" then
		CaiLiaoCompound_MoneyUpdate()
	
	elseif (event == "ADJEST_UI_POS" ) then
		CaiLiaoCompoundFrame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		CaiLiaoCompoundFrame_On_ResetPos()
		
	end
end

--=========================================================
-- ðóng cØa m£t biên: K¸ch bän g¯c các loÕi ðóng cØa ån kh¾p thuyên chuy¬n nthÑ  ði¬m ðánh ðóng cØa m£t biên thuyên chuy¬n mµt l¥n
--=========================================================
function CaiLiaoCompound_Close()
	-- s¯ li®u thanh Không
	g_CaiLiaoCompound_Num = 0--???????
	g_CaiLiaoCompound_Select = -1--??????????
	g_CaiLiaoCompound_Index = {}--????????????????????
	g_CurNum_PerTime = 1
	for i=1, table.getn(g_CaiLiaoCompound_Info) do	
		g_CaiLiaoCompound_Info[i].bShow = 0
	end
	
	this:Hide()
	-- hüy bö quan tâm
	this:CareObject(objCared, 0, "CaiLiaoCompound")
	npcObjId = -1
end

--=========================================================
-- ti«n tài näy sinh cái m¾i: M£t biên ð±i m¾i thuyên chuy¬n mµt l¥n  ti«n tài sñ ki®n thuyên chuy¬n mµt l¥n
--=========================================================
function CaiLiaoCompound_MoneyUpdate()
	CaiLiaoCompound_CurrentlyJiaozi : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )
	CaiLiaoCompound_CurrentlyMoney : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY")) )
end

--=========================================================
-- m£t biên ð±i m¾i: Phøc vø khí ðoan Tá Khai ho£c là ð±i m¾i m£t biên thuyên chuy¬n mµt l¥n
--=========================================================
function CaiLiaoCompound_Update(bInit)	
	-- ti«n tài bi¬u hi®n
	CaiLiaoCompound_MoneyUpdate()
	
	-- bi¬u hi®n bên trái li®t bi¬u
	CaiLiaoCompound_LeftLoad(bInit)
end

--=========================================================
-- bi¬u hi®n bên trái li®t bi¬u  
--=========================================================
function CaiLiaoCompound_LeftLoad(bInit)
	-- bên trái kh±ng ki®n bi¬u hi®n
	CaiLiaoCompound_List:ClearListBox()
	g_CaiLiaoCompound_Index = {}
	
	-- ch÷n hÕng hÕ tiêu
	local itemNum = 0
	
	-- tính toán khä hþp thành ch÷n hÕng
	for nIndex = 1, table.getn(g_CaiLiaoCompound_Item) do
		local tItem = g_CaiLiaoCompound_Item[nIndex]
		if nil == tItem then
			return
		end
		local tInfo = g_CaiLiaoCompound_Info[nIndex]
		if nil == tInfo then
			return
		end
		-- trß¾c thanh Không khä hþp thành s¯ li®u
		tInfo.bCanCompound = 0
		for nLevel = 1, table.getn(tItem) - 1 do
			local nHaveCount = PlayerPackage:CountAvailableItemByIDTable(tItem[nLevel].nItemID)
			local tSubInfo = tInfo[nLevel]
			if nil == tSubInfo then
				return
			end
				
			if nHaveCount >= 5 then
				tInfo.bCanCompound = 1
				tSubInfo.bCanCompound = 1
			else
				tSubInfo.bCanCompound = 0
			end
		end
	end
	
	-- bi¬u hi®n li®t bi¬u
	local nHaveShow = 0
	for i=1, table.getn(g_CaiLiaoCompound_Info) do	
		-- mµt b§c ch÷n hÕng
		local tInfo = g_CaiLiaoCompound_Info[i]
		if tInfo ~= nil then
			-- hay không bi¬u hi®n nh¸ c¤p ch÷n hÕng
			if tInfo.bShow == 1 then	
				nHaveShow = 1
				-- gia tång mµt b§c ch÷n hÕng
				if 1 == tInfo.bCanCompound then
					CaiLiaoCompound_List:AddItem("- "..tInfo.name.."#{CLHC_170904_73}", 10000+i)
				else	
					CaiLiaoCompound_List:AddItem("- "..tInfo.name, 10000+i)
				end
				-- bi¬u hi®n nh¸ c¤p ch÷n hÕng
				for j=1, table.getn(tInfo) do
					-- nh¸ c¤p ch÷n hÕng
					local tSubInfo = tInfo[j]
					if tSubInfo ~= nil then
						-- gia tång nh¸ c¤p ch÷n hÕng
						if 1 == tSubInfo.bCanCompound then
							CaiLiaoCompound_List:AddItem("  "..tSubInfo.subname.."#{CLHC_170904_73}", itemNum)
						else	
							CaiLiaoCompound_List:AddItem("  "..tSubInfo.subname, itemNum)
						end
						local nItem = {}
						nItem.nIndex = i
						nItem.nSubIndex = j
						table.insert(g_CaiLiaoCompound_Index,nItem)

						-- cam ch¸u lña ch÷n hÕng
						if 1 == bInit and itemNum == 0 then
							g_CaiLiaoCompound_Select = itemNum
							CaiLiaoCompound_List : SetItemSelectByItemID(g_CaiLiaoCompound_Select)
						end
						-- nh¸ c¤p ch÷n hÕng ðªm hªt gia tång
						itemNum = itemNum + 1
					end
				end
			else
				-- gia tång mµt b§c ch÷n hÕng
				if 1 == tInfo.bCanCompound then
					CaiLiaoCompound_List:AddItem("+ "..tInfo.name.."#{CLHC_170904_73}", 10000+i)
				else	
					CaiLiaoCompound_List:AddItem("+ "..tInfo.name, 10000+i)
				end			
			end		
		end
	end
	
	-- ð±i m¾i nh¸ c¤p ch÷n hÕng t±ng cái s±
	g_CaiLiaoCompound_Num = itemNum
	
	-- mµt mình ð±i m¾i s¯ lßþng
	if 1 == bInit then
		g_CurNum_PerTime = 1
		g_FunControl = 1
		CaiLiaoCompound_HeChengNum:SetText(tostring(g_CurNum_PerTime))
		g_FunControl = 0
	end
	
	-- thiªt trí s¯ lßþng cái nút hay không có th¬ làm cho dùng
	if 0 == nHaveShow then
		CaiLiaoCompound_HeChengNum:Disable()
	else
		CaiLiaoCompound_HeChengNum:Enable()
	end
	
	-- bi¬u hi®n phía bên phäi hþp thành tin tÑc
	CaiLiaoCompound_ShowDetail(bInit)
end

--=========================================================
-- bên trái li®t bi¬u lña ch÷n: Ði¬m ðánh ch÷n hÕng thuyên chuy¬n mµt l¥n
--=========================================================
function CaiLiaoCompound_ListBox_Selected()
	-- lña ch÷n hÕng
	local nSelIndex = CaiLiaoCompound_List:GetFirstSelectItem()
	if nSelIndex < 0 then
		return
	end

	-- lña ch÷n mµt b§c ch÷n hÕng
	if nSelIndex > 10000 then
		-- mµt b§c ch÷n hÕng hÕ tiêu
		local nIndex = nSelIndex-10000
		-- mµt b§c ch÷n hÕng
		local tInfo = g_CaiLiaoCompound_Info[nIndex]
		if tInfo ~= nil then
			-- thay ð±i mµt b§c ch÷n hÕng Tá Khai ðóng cØa trÕng thái
			if tInfo.bShow == 1 then
				tInfo.bShow = 0
			else
				-- ðóng cØa m£t khác li®t bi¬u
				for i=1, table.getn(g_CaiLiaoCompound_Info) do	
					g_CaiLiaoCompound_Info[i].bShow = 0
				end
				-- trß¾c m£t li®t bi¬u biªn thành bi¬u hi®n
				tInfo.bShow = 1
			end
			-- mµt l¥n næa thêm täi li®t bi¬u
			CaiLiaoCompound_LeftLoad(1)
		end
		return
	end

	-- ð±i m¾i ch÷n hÕng
	g_CaiLiaoCompound_Select = nSelIndex
	
	-- mµt mình ð±i m¾i s¯ lßþng
	g_CurNum_PerTime = 1
	g_FunControl = 1
	CaiLiaoCompound_HeChengNum:SetText(tostring(g_CurNum_PerTime))
	g_FunControl = 0
	
	-- bi¬u hi®n phía bên phäi hþp thành tin tÑc
	CaiLiaoCompound_ShowDetail(1)
end

--=========================================================
-- thanh Không phía bên phäi hþp thành tin tÑc
--=========================================================
function CaiLiaoCompound_ClearDetail()
	-- bi¬u hi®n Không nµi dung
	CaiLiaoCompound_ChoiceInfo:SetText( "#{CLHC_170824_20}" )
	CaiLiaoCompound_Item:SetActionItem(-1)
	CaiLiaoCompound_Need_Info:SetText( "#{CLHC_170824_22}" )
	CaiLiaoCompound_Need_Number:SetText( "" )
	CaiLiaoCompound_Have_Info:SetText( "#{CLHC_170824_24}" )
	CaiLiaoCompound_Have_Info:SetToolTip("#{CLHC_170824_25}")
	CaiLiaoCompound_Have_Number:SetText( "" )
	CaiLiaoCompound_DemandMoney:SetProperty("MoneyNumber", 0)

	-- cái nút trí bøi
	CaiLiaoCompound_OK:Disable()
	CaiLiaoCompound_HeChengNum:Disable()
	CaiLiaoCompound_HeChengNum_MAX:Disable()
	CaiLiaoCompound_Cancel:Disable()
end

--=========================================================
-- phía bên phäi hþp thành tin tÑc: Lña ch÷n bên trái li®t bi¬u thuyên chuy¬n mµt l¥n
--=========================================================
function CaiLiaoCompound_ShowDetail(bInit)
	-- thanh Không tin tÑc
	CaiLiaoCompound_ClearDetail()
	
	-- lña ch÷n hÕng ki¬m tra ðo lß¶ng
	if g_CaiLiaoCompound_Select == nil or g_CaiLiaoCompound_Select < 0 or g_CaiLiaoCompound_Select >= g_CaiLiaoCompound_Num then
		return
	end
	
	-- hÕ tiêu ki¬m tra ðo lß¶ng	
	local tIndex = g_CaiLiaoCompound_Index[g_CaiLiaoCompound_Select+1]
	if tIndex == nil then
		return
	end	
	local nIndex = tIndex.nIndex
	local nSubIndex = tIndex.nSubIndex
	if nIndex == nil or nIndex <= 0 or nSubIndex == nil or nSubIndex <= 0 then
		return
	end

	local tSubData = g_CaiLiaoCompound_Data[nSubIndex]
	if tSubData == nil then
		return
	end	
	local tItem = g_CaiLiaoCompound_Item[nIndex]
	if tItem == nil then
		return
	end	
	local needCount = tSubData.needcount
	if needCount == nil or needCount <= 0 then
		return
	end
	local needMoney = tSubData.needmoney
	if needMoney == nil or needMoney <= 0 then
		return
	end
	local needLevel = tSubData.needlevel
	if needLevel == nil or needLevel <= 0 then
		return
	end
	local needItemId = tItem[needLevel].nItemID
	if needItemId == nil or needItemId <= 0 then
		return
	end
	local newLevel = tSubData.newlevel
	if newLevel == nil or newLevel <= 0 then
		return
	end
	local newItemId = tItem[newLevel].nItemID
	if newItemId == nil or newItemId <= 0 then
		return
	end
	
	local needItemName = tItem[needLevel].strShowName
	if needItemName == nil then
		return
	end
	
	local newItemName = tItem[newLevel].strShowName
	if newItemName == nil then
		return
	end
		
	-- hþp thành nêu lên khu vñc
	local szChoiceInfo  = ScriptGlobal_Format("#{CLHC_170824_19}", newItemName)
	CaiLiaoCompound_ChoiceInfo:SetText( szChoiceInfo )

	-- ðÕo cø tri¬n lãm khu vñc
	local theAction = DataPool:CreateActionItemForShow(newItemId, 1)
	if theAction:GetID() ~= 0 then
		CaiLiaoCompound_Item:SetActionItem(theAction:GetID())
	end
	
	-- có ðßþc cái s± khu vñc
	local szHaveInfo = ScriptGlobal_Format("#{CLHC_170824_23}", needItemName)
	CaiLiaoCompound_Have_Info:SetText( szHaveInfo )
	CaiLiaoCompound_Have_Info:SetToolTip("#{CLHC_170824_25}")
	
	local nHaveCount = PlayerPackage:CountAvailableItemByIDTable(needItemId)
	local szHaveCount = ""
	szHaveCount = ScriptGlobal_Format("#{CLHC_170825_46}", nHaveCount)
	CaiLiaoCompound_Have_Number:SetText( szHaveCount )
	
	-- hþp thành s¯ lßþng khu vñc
	local nCanCompoundNum = math.floor(nHaveCount / 5)
	
	-- local nHaveMoney = 	Player:GetData("MONEY_JZ") + Player:GetData("MONEY")
	-- local nCanCompoundNumByMoney = math.floor(nHaveMoney / needMoney)
	
	-- if nCanCompoundNum > nCanCompoundNumByMoney then
		-- nCanCompoundNum = nCanCompoundNumByMoney
	-- end
	
	-- s¯ lßþng nhö nh¤t Vi 1  nhö 1 ðích tình hu¯ng tñ ðµng chuy¬n thành 1
	if nCanCompoundNum < 1 then
		nCanCompoundNum = 1
		-- có ðßþc cái s± nhan s¡c phán ðoán
		if nHaveCount < 5 then
			szHaveCount = ScriptGlobal_Format("#{CLHC_170904_54}", nHaveCount)
			CaiLiaoCompound_Have_Number:SetText( szHaveCount )
		end
		
		-- l¾n nh¤t cái nút nêu lên
		if -1 == bInit then
			local strNeedItemName = PlayerPackage:GetItemName( needItemId )
			local strNewItemName = PlayerPackage:GetItemName( newItemId )
			local strTips = ScriptGlobal_Format("#{CLHC_170904_89}", strNeedItemName, strNewItemName)
			PushDebugMessage(strTips)
		end
	end	
	
	-- tñ ðµng phán ðoán thü l¾n nh¤t hþp thành s¯ lßþng
	if g_CurNum_PerTime > nCanCompoundNum then		
		g_CurNum_PerTime = nCanCompoundNum
	end
	
	if 1 == bInit then
		-- m¾i b¡t ð¥u hoá thao tác
		g_CurNum_PerTime = 1
		
		-- có ðßþc cái s± nhan s¡c phán ðoán
		if nHaveCount < 5 then
			szHaveCount = ScriptGlobal_Format("#{CLHC_170904_54}", nHaveCount)
			CaiLiaoCompound_Have_Number:SetText( szHaveCount )
		end
	end

	local num = tonumber(CaiLiaoCompound_HeChengNum:GetText())
	
	--PushDebugMessage("g_CurNum_PerTime"..g_CurNum_PerTime.."nCanCompoundNum"..nCanCompoundNum.."num"..num)
	if num ~= g_CurNum_PerTime then
		g_FunControl = 1
		CaiLiaoCompound_HeChengNum:SetText(tostring(g_CurNum_PerTime))
		g_FunControl = 0
	end
				
	-- c¥n cái s± khu vñc
	local szNeedInfo = ScriptGlobal_Format("#{CLHC_170824_21}", needItemName)
	CaiLiaoCompound_Need_Info:SetText( szNeedInfo )
	local szNeedCount = ""
	szNeedCount = ScriptGlobal_Format("#{CLHC_170904_52}", g_CurNum_PerTime * 5)
	CaiLiaoCompound_Need_Number:SetText( szNeedCount )
	
	-- hþp thành tiêu hao khu vñc
	CaiLiaoCompound_DemandMoney:SetProperty("MoneyNumber", (needMoney * g_CurNum_PerTime))
	
	-- cái nút b¡t ð¥u dùng
	CaiLiaoCompound_OK:Enable()
	CaiLiaoCompound_HeChengNum:Enable()
	CaiLiaoCompound_HeChengNum_MAX:Enable()
	CaiLiaoCompound_Cancel:Enable()
	
	if 0 == g_CurNum_PerTime then
		CaiLiaoCompound_OK:Disable()
	end
end

function CaiLiaoCompound_OnMaxNum()
	g_CurNum_PerTime = g_MaxNum_PerTime
	-- ð£c tä, vì nêu lên
	CaiLiaoCompound_ShowDetail(-1)
end

function CaiLiaoCompound_OnNumChanged()
	-- kh¯ng chª Vi 1 tö vë là bên trong thuyên chuy¬n làm cho thay ð±i, không làm xØ lý
	if(1 == g_FunControl) then
		g_FunControl = 0
		return
	end
	
	local num = tonumber(CaiLiaoCompound_HeChengNum:GetText())
	if(nil == num or (num and num < 0)) then
		g_CurNum_PerTime = 0
		return
	end
	if(num > g_MaxNum_PerTime) then
		num = g_MaxNum_PerTime
	end
	g_CurNum_PerTime = num
	CaiLiaoCompound_ShowDetail(0)
end

--=========================================================
-- hþp thành sñ ki®n hß·ng Ñng
--=========================================================

function CaiLiaoCompound_OK_Click()
	CaiLiaoCompound_Do()
end

function CaiLiaoCompound_Do()
	-- lña ch÷n hÕng ki¬m tra ðo lß¶ng
	if g_CaiLiaoCompound_Select == nil or g_CaiLiaoCompound_Select < 0 or g_CaiLiaoCompound_Select >= g_CaiLiaoCompound_Num then
		PushDebugMessage("#{CLHC_170824_34}")
		return
	end
	
	-- hÕ tiêu ki¬m tra ðo lß¶ng	
	local tIndex = g_CaiLiaoCompound_Index[g_CaiLiaoCompound_Select+1]
	if tIndex == nil then
		PushDebugMessage("#{CLHC_170824_34}")
		return
	end	
	local nIndex = tIndex.nIndex
	local nSubIndex = tIndex.nSubIndex
	if nIndex == nil or nIndex <= 0 or nSubIndex == nil or nSubIndex <= 0 then
		PushDebugMessage("#{CLHC_170824_34}")
		return
	end

	--phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{KPWFS_131112_20}")
		return
	end
	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then		
		return
	end
		
	-- hþp thành thao tác
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "CaiLiaoCompound_New" )
		Set_XSCRIPT_ScriptID(701602)
		Set_XSCRIPT_Parameter(0,npcObjId)			--npcid
		Set_XSCRIPT_Parameter(1,g_CurNum_PerTime)	--???????
		Set_XSCRIPT_Parameter(2,nIndex)				--??
		Set_XSCRIPT_Parameter(3,nSubIndex)			--???
		Set_XSCRIPT_Parameter(4,0)					--????
		Set_XSCRIPT_ParamCount(5)
	Send_XSCRIPT()
	
end

function CaiLiaoCompoundFrame_On_ResetPos()
  CaiLiaoCompoundFrame:SetProperty("UnifiedPosition", g_CaiLiaoCompoundFrame_UnifiedPosition)
end
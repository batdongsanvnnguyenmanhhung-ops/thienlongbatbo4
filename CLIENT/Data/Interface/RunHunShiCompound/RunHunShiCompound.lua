-- nhu§n h°n thÕch hþp thành m£t biên  20161107
--
local MAX_OBJ_DISTANCE = 3.0
local objCared = -1
local npcObjId = -1

local g_RunHunShiCompound_Page = 0--????????? 1??? 2???
local g_RunHunShiCompound_Num = 0--???????
local g_RunHunShiCompound_Select = -1--????????????,?0??
local g_RunHunShiCompound_Index = {}--????????????????????

-- ch÷n hÕng tin tÑc
local g_RunHunShiCompound_Info = 
{
	[1] = {
		name = "#{RHSYH_161104_06}", typename = "#{RHSYH_161104_35}", bShow = 0, 
		[1] = { subname = "#{RHSYH_161104_07}", },
		[2] = { subname = "#{RHSYH_161104_08}", },
		[3] = { subname = "#{RHSYH_161104_09}", },
		[4] = { subname = "#{RHSYH_161104_10}", },
		[5] = { subname = "#{RHSYH_161104_11}", },
		[6] = { subname = "#{RHSYH_161104_12}", },
		},
	[2] = {
		name = "#{RHSYH_161104_13}", typename = "#{RHSYH_161104_36}", bShow = 0, 
		[1] = { subname = "#{RHSYH_161104_14}", },
		[2] = { subname = "#{RHSYH_161104_15}", },
		[3] = { subname = "#{RHSYH_161104_16}", },
		[4] = { subname = "#{RHSYH_161104_17}", },
		[5] = { subname = "#{RHSYH_161104_18}", },
		[6] = { subname = "#{RHSYH_161104_19}", },
		},
	[3] = {
		name = "#{RHSYH_161104_20}", typename = "#{RHSYH_161104_37}", bShow = 0, 
		[1] = { subname = "#{RHSYH_161104_21}", },
		[2] = { subname = "#{RHSYH_161104_22}", },
		[3] = { subname = "#{RHSYH_161104_23}", },
		[4] = { subname = "#{RHSYH_161104_24}", },
		[5] = { subname = "#{RHSYH_161104_25}", },
		[6] = { subname = "#{RHSYH_161104_26}", },
		},
	[4] = {
		name = "#{RHSYH_161104_27}", typename = "#{RHSYH_161104_38}", bShow = 0, 
		[1] = { subname = "#{RHSYH_161104_28}", },
		[2] = { subname = "#{RHSYH_161104_29}", },
		[3] = { subname = "#{RHSYH_161104_30}", },
		[4] = { subname = "#{RHSYH_161104_31}", },
		[5] = { subname = "#{RHSYH_161104_32}", },
		[6] = { subname = "#{RHSYH_161104_33}", },
		},
}

-- hþp thành tr¸ s¯
local g_RunHunShiCompound_Data = 
{
	-- mau l©
	[1] = 
	{
		[1] = { newlevel = 2, needlevel = 1, needcount = 3, needmoney = 5000, },
		[2] = { newlevel = 3, needlevel = 1, needcount = 9, needmoney = 20000, },
		[3] = { newlevel = 4, needlevel = 1, needcount = 27, needmoney = 70000, },
		[4] = { newlevel = 5, needlevel = 1, needcount = 81, needmoney = 220000, },
		[5] = { newlevel = 6, needlevel = 1, needcount = 162, needmoney = 455000, },
		[6] = { newlevel = 7, needlevel = 1, needcount = 324, needmoney = 925000, },
	},
	-- bình thß¶ng
	[2] = 
	{
		[1] = { newlevel = 2, needlevel = 1, needcount = 3, needmoney = 5000, },
		[2] = { newlevel = 3, needlevel = 2, needcount = 3, needmoney = 10000, },
		[3] = { newlevel = 4, needlevel = 3, needcount = 3, needmoney = 10000, },
		[4] = { newlevel = 5, needlevel = 4, needcount = 3, needmoney = 15000, },
		[5] = { newlevel = 6, needlevel = 5, needcount = 2, needmoney = 15000, },
		[6] = { newlevel = 7, needlevel = 6, needcount = 2, needmoney = 20000, },
	},
}

-- ðÕo cø
local g_RunHunShiCompound_Item = 
{
	[1]=
	{
		20310122,	--???·??1??
		20310123,	--???·??2??
		20310124,	--???·??3??
		20310125,	--???·??4??
		20310126,	--???·??5??
		20310127,	--???·??6??
		20310128,	--???·??7??
		20310129,	--???·??8??
		20310130,	--???·??9??
	},
	[2]=
	{
		20310131,	--???·??1??
		20310132,	--???·??2??
		20310133,	--???·??3??
		20310134,	--???·??4??
		20310135,	--???·??5??
		20310136,	--???·??6??
		20310137,	--???·??7??
		20310138,	--???·??8??
		20310139,	--???·??9??
	},
	[3]=
	{
		20310140,	--???·??1??
		20310141,	--???·??2??
		20310142,	--???·??3??
		20310143,	--???·??4??
		20310144,	--???·??5??
		20310145,	--???·??6??
		20310146,	--???·??7??
		20310147,	--???·??8??
		20310148,	--???·??9??
	},
	[4]=
	{
		20310149,	--???·??1??
		20310150,	--???·??2??
		20310151,	--???·??3??
		20310152,	--???·??4??
		20310153,	--???·??5??
		20310154,	--???·??6??
		20310155,	--???·??7??
		20310156,	--???·??8??
		20310157,	--???·??9??
	},
}

--=========================================================
-- PreLoad
--=========================================================
function RunHunShiCompound_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT")
	this:RegisterEvent("SCENE_TRANSED")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")
	this:RegisterEvent("UNIT_MONEY")
	this:RegisterEvent("MONEYJZ_CHANGE")
	--this:RegisterEvent("UPDATE_YUANBAO")
end

--=========================================================
-- OnLoad
--=========================================================
function RunHunShiCompound_OnLoad()

end

--=========================================================
-- OnEvent
--=========================================================
function RunHunShiCompound_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 2016110701 ) then
		local objid = Get_XParam_INT(0)
		local nPage = Get_XParam_INT(1)
		-- ðóng cØa m£t biên
		if objid == nil or objid < 0 or nPage == nil or nPage < 1 or nPage > 2 then
			if this:IsVisible() then
				RunHunShiCompound_Close()
			end
		-- Tá Khai m£t biên
		else
			-- chú ý npc
			npcObjId = objid
			objCared = DataPool : GetNPCIDByServerID(tonumber(objid))
			this:CareObject(objCared, 1, "RunHunShiCompound")
			-- bi¬u hi®n m£t biên
			this:Show()
			--g_RunHunShiCompound_Page = nPage
			RunHunShiCompound_Update(nPage)
		end
	elseif ( event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() ) then
		-- trùng loát phía bên phäi hþp thành tin tÑc
		RunHunShiCompound_ShowDetail()
	elseif ( event == "OBJECT_CARED_EVENT" ) then
		if(tonumber(arg0) ~= objCared) then
			return
		end
		-- nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			-- ðóng cØa m£t biên
			RunHunShiCompound_Close()
		end	
	elseif ( event == "SCENE_TRANSED" ) then
		-- ðóng cØa m£t biên
		RunHunShiCompound_Close()
	-- ti«n tài thay ð±i
	elseif event == "UNIT_MONEY" or event == "MONEYJZ_CHANGE" then
		RunHunShiCompound_MoneyUpdate()
	-- nguyên bäo thay ð±i
	--elseif (event == "UPDATE_YUANBAO" and this:IsVisible()) then
		--RunHunShiCompound_YuanbaoUpdate()
	end
end

--=========================================================
-- ðóng cØa m£t biên: K¸ch bän g¯c các loÕi ðóng cØa ån kh¾p thuyên chuy¬n nthÑ  ði¬m ðánh ðóng cØa m£t biên thuyên chuy¬n mµt l¥n
--=========================================================
function RunHunShiCompound_Close()
	-- s¯ li®u thanh Không
	g_RunHunShiCompound_Page = 0--????????? 1??? 2???
	g_RunHunShiCompound_Num = 0--???????
	g_RunHunShiCompound_Select = -1--??????????
	g_RunHunShiCompound_Index = {}--????????????????????
	for i=1, table.getn(g_RunHunShiCompound_Info) do	
		g_RunHunShiCompound_Info[i].bShow = 0
	end
	
	-- li®t bi¬u thanh Không
	--RunHunShiCompound_Bk1:CleanAllElement("RunHunShiCompound")
	
	this:Hide()
	-- hüy bö quan tâm
	this:CareObject(objCared, 0, "RunHunShiCompound")
	npcObjId = -1
end

--=========================================================
-- ti«n tài näy sinh cái m¾i: M£t biên ð±i m¾i thuyên chuy¬n mµt l¥n  ti«n tài sñ ki®n thuyên chuy¬n mµt l¥n
--=========================================================
function RunHunShiCompound_MoneyUpdate()
	RunHunShiCompound_CurrentlyJiaozi : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )
	RunHunShiCompound_CurrentlyMoney : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY")) )
end

--=========================================================
-- nguyên bäo näy sinh cái m¾i: M£t biên ð±i m¾i thuyên chuy¬n mµt l¥n  nguyên bäo sñ ki®n thuyên chuy¬n mµt l¥n
--=========================================================
--function RunHunShiCompound_YuanbaoUpdate()
	--RunHunShiCompound_Cost_HaveYuanBaoNum : SetText (tostring(Player:GetData("YUANBAO")))
--end

--=========================================================
-- m£t biên ð±i m¾i: Phøc vø khí ðoan Tá Khai ho£c là ð±i m¾i m£t biên thuyên chuy¬n mµt l¥n
--=========================================================
function RunHunShiCompound_Update(nPage)	
	-- ti«n tài bi¬u hi®n
	RunHunShiCompound_MoneyUpdate()
	-- nguyên bäo
	--RunHunShiCompound_YuanbaoUpdate()
	
	-- c¡t trang ký
	RunHunShiCompound_SwitchPage(nPage)	
	
	--thanh Không trang ký
	--g_RunHunShiCompound_Page = 0
	--g_RunHunShiCompound_BtnIndex = 1
	--cam ch¸u lña ch÷n ti«n tài trang cûng c¡t ðªn nên trang
	--local nPage = 1
	--RunHunShiCompound_SwitchPage(nPage)
end

--=========================================================
-- c¡t ðªn chï ð¸nh trang ký: Tá Khai m£t biên thuyên chuy¬n mµt l¥n  trang ký ði¬m lña ch÷n và ði«u ðµng dùng mµt l¥n
--=========================================================
function RunHunShiCompound_SwitchPage( nPage )
	if nPage == nil or nPage < 1 or nPage > 2 then
		return
	end

	-- trang ký không thay ð±i
	if nPage == g_RunHunShiCompound_Page then
		return
	end
	
	-- hüy bö nguyên cái nút lña ch÷n
	if g_RunHunShiCompound_Page == 1 then
		RunHunShiCompound_YeQian01:SetCheck(0)
	elseif g_RunHunShiCompound_Page == 2 then
		RunHunShiCompound_YeQian02:SetCheck(0)
	end

	-- Tân cái nút lña ch÷n
	if nPage == 1 then
		RunHunShiCompound_YeQian01:SetCheck(1)
	elseif nPage == 2 then
		RunHunShiCompound_YeQian02:SetCheck(1)
	end
	
	-- bäo t°n trß¾c m£t trang ký
	g_RunHunShiCompound_Page = nPage
	
	-- thêm täi trang ký cø th¬ tin tÑc
	RunHunShiCompound_UpdatePageInfo()
	
	-- bên trái li®t bi¬u thêm täi
	RunHunShiCompound_LeftLoad()
end

--=========================================================
-- thêm täi trang ký cø th¬ tin tÑc: C¡t trang ký thuyên chuy¬n mµt l¥n
--=========================================================
function RunHunShiCompound_UpdatePageInfo()
	if g_RunHunShiCompound_Page == nil or g_RunHunShiCompound_Page < 1 or g_RunHunShiCompound_Page > 2 then
		return
	end
	
	-- trang ký 1: Mau l© hþp thành
	if g_RunHunShiCompound_Page == 1 then
		-- gi¾i thi®u vån tñ
		RunHunShiCompound_ExplainInfo:SetText( "#{RHSYH_161104_04}" )
	-- trang ký 2: Bình thß¶ng hþp thành
	elseif g_RunHunShiCompound_Page == 2 then
		-- gi¾i thi®u vån tñ
		RunHunShiCompound_ExplainInfo:SetText( "#{RHSYH_161104_57}" )
	end	
		
end

--=========================================================
-- bên trái li®t bi¬u thêm täi: C¡t trang ký thuyên chuy¬n mµt l¥n
--=========================================================
function RunHunShiCompound_LeftLoad()
	
	-- li®t bi¬u thanh Không
	RunHunShiCompound_List:ClearListBox()
	g_RunHunShiCompound_Index = {}
	
	-- ch÷n hÕng hÕ tiêu
	local itemNum = 0
	
	-- bi¬u hi®n li®t bi¬u
	for i=1, table.getn(g_RunHunShiCompound_Info) do	
		-- mµt b§c ch÷n hÕng
		local tInfo = g_RunHunShiCompound_Info[i]
		if tInfo ~= nil then
			-- hay không bi¬u hi®n nh¸ c¤p ch÷n hÕng
			if tInfo.bShow == 1 then				
				-- gia tång mµt b§c ch÷n hÕng
				RunHunShiCompound_List:AddItem("- "..tInfo.name, 10000+i)
				-- bi¬u hi®n nh¸ c¤p ch÷n hÕng
				for j=1, table.getn(tInfo) do
					-- nh¸ c¤p ch÷n hÕng
					local tSubInfo = tInfo[j]
					if tSubInfo ~= nil then
						-- gia tång nh¸ c¤p ch÷n hÕng
						RunHunShiCompound_List:AddItem("  "..tSubInfo.subname, itemNum)
						--tSubInfo.btnIndex = itemNum
						--g_RunHunShiCompound_Index[itemNum].nIndex = i
						--g_RunHunShiCompound_Index[itemNum].nSubIndex = j
						local nItem = {}
						nItem.nIndex = i
						nItem.nSubIndex = j
						table.insert(g_RunHunShiCompound_Index,nItem)
						-- lña ch÷n ch÷n hÕng
						--if g_RunHunShiCompound_Select == -1 then
							--g_RunHunShiCompound_Select = itemNum
						--end
						--if g_RunHunShiCompound_Select == itemNum then
							--RunHunShiCompound_List : SetItemSelectByItemID(g_RunHunShiCompound_Select)
						--end
						-- cam ch¸u lña ch÷n hÕng
						if itemNum == 0 then
							g_RunHunShiCompound_Select = itemNum
							RunHunShiCompound_List : SetItemSelectByItemID(g_RunHunShiCompound_Select)
						end
						-- nh¸ c¤p ch÷n hÕng ðªm hªt gia tång
						itemNum = itemNum + 1
					end
				end
			else
				-- gia tång mµt b§c ch÷n hÕng
				RunHunShiCompound_List:AddItem("+ "..tInfo.name, 10000+i)
			end		
		end
	end
	
	-- ð±i m¾i nh¸ c¤p ch÷n hÕng t±ng cái s±
	g_RunHunShiCompound_Num = itemNum
	-- bi¬u hi®n phía bên phäi hþp thành tin tÑc
	RunHunShiCompound_ShowDetail()
	
end

--=========================================================
-- bên trái li®t bi¬u lña ch÷n: C¡t trang ký thuyên chuy¬n mµt l¥n  ði¬m ðánh ch÷n hÕng thuyên chuy¬n mµt l¥n
--=========================================================
function RunHunShiCompound_ListBox_Selected()
	-- lña ch÷n hÕng
	local nSelIndex = RunHunShiCompound_List:GetFirstSelectItem()
	if nSelIndex < 0 then
		return
	end

	-- lña ch÷n mµt b§c ch÷n hÕng
	if nSelIndex > 10000 then
		-- mµt b§c ch÷n hÕng hÕ tiêu
		local nIndex = nSelIndex-10000
		-- mµt b§c ch÷n hÕng
		local tInfo = g_RunHunShiCompound_Info[nIndex]
		if tInfo ~= nil then
			-- thay ð±i mµt b§c ch÷n hÕng Tá Khai ðóng cØa trÕng thái
			if tInfo.bShow == 1 then
				tInfo.bShow = 0
			else
				-- ðóng cØa m£t khác li®t bi¬u
				for i=1, table.getn(g_RunHunShiCompound_Info) do	
					g_RunHunShiCompound_Info[i].bShow = 0
				end
				-- trß¾c m£t li®t bi¬u biªn thành bi¬u hi®n
				tInfo.bShow = 1
			end
			-- mµt l¥n næa thêm täi li®t bi¬u
			RunHunShiCompound_LeftLoad()
		end
		return
	end

	-- ð±i m¾i ch÷n hÕng
	g_RunHunShiCompound_Select = nSelIndex
	
	-- bi¬u hi®n phía bên phäi hþp thành tin tÑc
	RunHunShiCompound_ShowDetail()
end

--=========================================================
-- thanh Không phía bên phäi hþp thành tin tÑc
--=========================================================
function RunHunShiCompound_ClearDetail()
	-- bi¬u hi®n Không nµi dung
	RunHunShiCompound_ChoiceInfo:SetText( "#{RHSYH_161104_39}" )
	RunHunShiCompound_Item:SetActionItem(-1)
	RunHunShiCompound_Need_Info:SetText( "#{RHSYH_161104_40}" )
	RunHunShiCompound_Need_Number:SetText( "" )
	RunHunShiCompound_Have_Info:SetText( "#{RHSYH_161104_41}" )
	RunHunShiCompound_Have_Number:SetText( "" )
	RunHunShiCompound_DemandMoney:SetProperty("MoneyNumber", 0)
	-- cái nút trí bøi
	RunHunShiCompound_OK:Disable()
	RunHunShiCompound_Cancel:Disable()
end

--=========================================================
-- nh§n ðßþc mµt b§c nh¸ c¤p ch÷n hÕng hÕ tiêu
--=========================================================
function RunHunShiCompound_GetSubIndex(nBtnIndex)
	if nBtnIndex == nil or nBtnIndex < 0 or nBtnIndex >= g_RunHunShiCompound_Num then
		return 0,0
	end
	
	-- bi¬u hi®n li®t bi¬u
	for i=1, table.getn(g_RunHunShiCompound_Info) do	
		-- mµt b§c ch÷n hÕng
		local tInfo = g_RunHunShiCompound_Info[i]
		if tInfo ~= nil then
			-- bi¬u hi®n nh¸ c¤p ch÷n hÕng
			for j=1, table.getn(tInfo) do
				-- nh¸ c¤p ch÷n hÕng
				local tSubInfo = tInfo[j]
				if tSubInfo ~= nil then
					if tSubInfo.btnIndex == nBtnIndex then
						return i,j
					end
				end
			end
		end
	end

	return 0,0
end

--=========================================================
-- phía bên phäi hþp thành tin tÑc: Lña ch÷n bên trái li®t bi¬u thuyên chuy¬n mµt l¥n
--=========================================================
function RunHunShiCompound_ShowDetail()
	-- thanh Không tin tÑc
	RunHunShiCompound_ClearDetail()
	
	-- trang ký ki¬m tra ðo lß¶ng
	if g_RunHunShiCompound_Page == nil or g_RunHunShiCompound_Page < 1 or g_RunHunShiCompound_Page > 2 then
		return
	end
	
	-- lña ch÷n hÕng ki¬m tra ðo lß¶ng
	if g_RunHunShiCompound_Select == nil or g_RunHunShiCompound_Select < 0 or g_RunHunShiCompound_Select >= g_RunHunShiCompound_Num then
		return
	end
	
	-- hÕ tiêu ki¬m tra ðo lß¶ng	
	local tIndex = g_RunHunShiCompound_Index[g_RunHunShiCompound_Select+1]
	if tIndex == nil then
		return
	end	
	local nIndex = tIndex.nIndex
	local nSubIndex = tIndex.nSubIndex
	if nIndex == nil or nIndex <= 0 or nSubIndex == nil or nSubIndex <= 0 then
		return
	end
	
	-- s¯ li®u ki¬m tra ðo lß¶ng
	--local tInfo = g_RunHunShiCompound_Info[nIndex]
	--if tInfo == nil then
		--return
	--end	
	--local tSubInfo = tInfo[nSubIndex]
	--if tSubInfo == nil then
		--return
	--end
	local tData = g_RunHunShiCompound_Data[g_RunHunShiCompound_Page]
	if tData == nil then
		return
	end	
	local tSubData = tData[nSubIndex]
	if tSubData == nil then
		return
	end	
	local tItem = g_RunHunShiCompound_Item[nIndex]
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
	local needItemId = tItem[needLevel]
	if needItemId == nil or needItemId <= 0 then
		return
	end
	local newLevel = tSubData.newlevel
	if newLevel == nil or newLevel <= 0 then
		return
	end
	local newItemId = tItem[newLevel]
	if newItemId == nil or newItemId <= 0 then
		return
	end
	local needItemName = PlayerPackage:GetItemName( needItemId )
	local newItemName = PlayerPackage:GetItemName( newItemId )
		
	-- hþp thành nêu lên khu vñc
	local szChoiceInfo = ""
	if g_RunHunShiCompound_Page == 1 then
		szChoiceInfo = ScriptGlobal_Format("#{RHSYH_161104_58}", newItemName)
	elseif g_RunHunShiCompound_Page == 2 then
		szChoiceInfo = ScriptGlobal_Format("#{RHSYH_161201_61}", newItemName)
	end
	RunHunShiCompound_ChoiceInfo:SetText( szChoiceInfo )

	-- ðÕo cø tri¬n lãm khu vñc
	local theAction = DataPool:CreateActionItemForShow(newItemId, 1)
	if theAction:GetID() ~= 0 then
		RunHunShiCompound_Item:SetActionItem(theAction:GetID())
	end
			
	-- c¥n cái s± khu vñc
	RunHunShiCompound_Need_Info:SetText( "#{RHSYH_161104_40}" )
	local szNeedCount = ScriptGlobal_Format("#{RHSYH_161122_60}", needCount, needItemName)
	RunHunShiCompound_Need_Number:SetText( szNeedCount )
	
	-- có ðßþc cái s± khu vñc
	RunHunShiCompound_Have_Info:SetText( "#{RHSYH_161104_41}" )
	local nHaveCount = PlayerPackage:CountAvailableItemByIDTable(needItemId)
	local szHaveCount = ""
	if nHaveCount >= needCount then
		szHaveCount = ScriptGlobal_Format("#{RHSYH_161122_60}", nHaveCount, needItemName)
	else
		szHaveCount = ScriptGlobal_Format("#{RHSYH_161118_59}", nHaveCount, needItemName)
	end
	RunHunShiCompound_Have_Number:SetText( szHaveCount )
	
	-- hþp thành tiêu hao khu vñc
	RunHunShiCompound_DemandMoney:SetProperty("MoneyNumber", needMoney)
	
	-- cái nút b¡t ð¥u dùng
	RunHunShiCompound_OK:Enable()
	RunHunShiCompound_Cancel:Enable()

end

--=========================================================
-- hþp thành sñ ki®n hß·ng Ñng
--=========================================================
function RunHunShiCompound_HeCheng()
	-- trang ký ki¬m tra ðo lß¶ng
	if g_RunHunShiCompound_Page == nil or g_RunHunShiCompound_Page < 1 or g_RunHunShiCompound_Page > 2 then
		PushDebugMessage("#{RHSYH_161104_48}")
		return
	end
	
	-- lña ch÷n hÕng ki¬m tra ðo lß¶ng
	if g_RunHunShiCompound_Select == nil or g_RunHunShiCompound_Select < 0 or g_RunHunShiCompound_Select >= g_RunHunShiCompound_Num then
		PushDebugMessage("#{RHSYH_161104_48}")
		return
	end
	
	-- hÕ tiêu ki¬m tra ðo lß¶ng	
	local tIndex = g_RunHunShiCompound_Index[g_RunHunShiCompound_Select+1]
	if tIndex == nil then
		PushDebugMessage("#{RHSYH_161104_48}")
		return
	end	
	local nIndex = tIndex.nIndex
	local nSubIndex = tIndex.nSubIndex
	if nIndex == nil or nIndex <= 0 or nSubIndex == nil or nSubIndex <= 0 then
		PushDebugMessage("#{RHSYH_161104_48}")
		return
	end

	-- phán ðoán hay không Vi an toàn th¶i gian
	--if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		--PushDebugMessage("#{KPWFS_131112_20}")
		--return
	--end
	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
	--if CheckPhoneMibaoAndMinorPassword() ~= 1 then		
		--return
	--end
		
	-- hþp thành thao tác
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "RunHunShiCompound_New" )
		Set_XSCRIPT_ScriptID(809270)
		Set_XSCRIPT_Parameter(0,npcObjId)--npcid
		Set_XSCRIPT_Parameter(1,g_RunHunShiCompound_Page)--1??2??
		Set_XSCRIPT_Parameter(2,nIndex)--??
		Set_XSCRIPT_Parameter(3,nSubIndex)--???
		Set_XSCRIPT_Parameter(4,0)--????
		Set_XSCRIPT_ParamCount(5)
	Send_XSCRIPT()
	
end
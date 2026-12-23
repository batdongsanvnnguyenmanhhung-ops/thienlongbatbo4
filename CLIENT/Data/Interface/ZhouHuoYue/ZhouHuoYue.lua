local g_Frame_UnifiedPosition
local g_NowSelect = 0;

local g_StartTime = 20221003
local g_EndTime = 20221009

local g_ZhouHuoYueItem = {

}

local g_ZhouHuoYueItemGrey = {

}

local g_ZhouHuoYuePageTips = {

}

-- local g_ZhouHuoYue_ScrollBar = {
-- }

local g_ZhouHuoYue_LevelLimit = {
	[1] = 40,
	[2] = 60,
	[3] = 70,
	[4] = 75,
}

local g_ZhouHuoYue_Lock = {
	
}

local g_ZhouHuoYue_Stage = {
	
}

local g_isShowTips = {}
local g_GutLine = {}
local g_AwardTips = 0

local g_ZhouHuoYueItemId = {
	[1] = {item = 30900006, num = 2},
	[2] = {item = 38002224, num = 1},
	[3] = {item = 30503133, num = 1},
	[4] = {item = 38002224, num = 1},
	[5] = {item = 20310168, num = 3},
	[6] = {item = 38002224, num = 1},
	[7] = {item = 30502002, num = 2},
	[8] = {item = 38002224, num = 1},
	[9] = {item = 20502002, num = 1},
	[10] = {item = 38002225, num = 1},
	[11] = {item = 20501002, num = 1},
	[12] = {item = 38002225, num = 1},
	[13] = {item = 50213004, num = 1},
	[14] = {item = 38002225, num = 1},
	[15] = {item = 20310168, num = 5},
	[16] = {item = 38000202, num = 1},
	[17] = {item = 20800013, num = 5},
	[18] = {item = 38002226, num = 1},
	[19] = {item = 38002221, num = 1},
	[20] = {item = 38002227, num = 1},
}

local g_ProcessLimit = {
	[1] = {neednum = 200, itemspace = 2, materialspace = 0},
	[2] = {neednum = 400, itemspace = 2, materialspace = 0},
	[3] = {neednum = 600, itemspace = 1, materialspace = 1},
	[4] = {neednum = 800, itemspace = 2, materialspace = 0},
	[5] = {neednum = 1000, itemspace = 1, materialspace = 1},
	[6] = {neednum = 1200, itemspace = 1, materialspace = 1},
	[7] = {neednum = 1400, itemspace = 1, materialspace = 1},
	[8] = {neednum = 1600, itemspace = 1, materialspace = 1},
	[9] = {neednum = 1800, itemspace = 1, materialspace = 1},
	[10] = {neednum = 2000, itemspace = 2, materialspace = 0},
}

local g_ZhouHuoYueMax = 2200
--=========
-- PreLoad()
--=========
function ZhouHuoYue_PreLoad()

	this:RegisterEvent("ZHOUHUOYUE_UPDATE")--??or????
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")	--???????
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("ADJEST_UI_POS")

end

--=========
-- OnLoad()
--=========
function ZhouHuoYue_OnLoad()

	g_Frame_UnifiedPosition = ZhouHuoYue_FrameFull:GetProperty("UnifiedPosition")

	g_ZhouHuoYueItem[1] = ZhouHuoYue_ItemA_1
	g_ZhouHuoYueItem[2] = ZhouHuoYue_ItemA_2
	g_ZhouHuoYueItem[3] = ZhouHuoYue_ItemB_1
	g_ZhouHuoYueItem[4] = ZhouHuoYue_ItemB_2
	g_ZhouHuoYueItem[5] = ZhouHuoYue_ItemC_1
	g_ZhouHuoYueItem[6] = ZhouHuoYue_ItemC_2
	g_ZhouHuoYueItem[7] = ZhouHuoYue_ItemD_1
	g_ZhouHuoYueItem[8] = ZhouHuoYue_ItemD_2
	g_ZhouHuoYueItem[9] = ZhouHuoYue_ItemE_1
	g_ZhouHuoYueItem[10] = ZhouHuoYue_ItemE_2
	g_ZhouHuoYueItem[11] = ZhouHuoYue_ItemF_1
	g_ZhouHuoYueItem[12] = ZhouHuoYue_ItemF_2
	g_ZhouHuoYueItem[13] = ZhouHuoYue_ItemG_1
	g_ZhouHuoYueItem[14] = ZhouHuoYue_ItemG_2
	g_ZhouHuoYueItem[15] = ZhouHuoYue_ItemH_1
	g_ZhouHuoYueItem[16] = ZhouHuoYue_ItemH_2
	g_ZhouHuoYueItem[17] = ZhouHuoYue_ItemI_1
	g_ZhouHuoYueItem[18] = ZhouHuoYue_ItemI_2
	g_ZhouHuoYueItem[19] = ZhouHuoYue_ItemJ_1
	g_ZhouHuoYueItem[20] = ZhouHuoYue_ItemJ_2

	g_ZhouHuoYueItemGrey[1] = ZhouHuoYue_ItemA1_Grey
	g_ZhouHuoYueItemGrey[2] = ZhouHuoYue_ItemA2_Grey
	g_ZhouHuoYueItemGrey[3] = ZhouHuoYue_ItemB1_Grey
	g_ZhouHuoYueItemGrey[4] = ZhouHuoYue_ItemB2_Grey
	g_ZhouHuoYueItemGrey[5] = ZhouHuoYue_ItemC1_Grey
	g_ZhouHuoYueItemGrey[6] = ZhouHuoYue_ItemC2_Grey
	g_ZhouHuoYueItemGrey[7] = ZhouHuoYue_ItemD1_Grey
	g_ZhouHuoYueItemGrey[8] = ZhouHuoYue_ItemD2_Grey
	g_ZhouHuoYueItemGrey[9] = ZhouHuoYue_ItemE1_Grey
	g_ZhouHuoYueItemGrey[10] = ZhouHuoYue_ItemE2_Grey
	g_ZhouHuoYueItemGrey[11] = ZhouHuoYue_ItemF1_Grey
	g_ZhouHuoYueItemGrey[12] = ZhouHuoYue_ItemF2_Grey
	g_ZhouHuoYueItemGrey[13] = ZhouHuoYue_ItemG1_Grey
	g_ZhouHuoYueItemGrey[14] = ZhouHuoYue_ItemG2_Grey
	g_ZhouHuoYueItemGrey[15] = ZhouHuoYue_ItemH1_Grey
	g_ZhouHuoYueItemGrey[16] = ZhouHuoYue_ItemH2_Grey
	g_ZhouHuoYueItemGrey[17] = ZhouHuoYue_ItemI1_Grey
	g_ZhouHuoYueItemGrey[18] = ZhouHuoYue_ItemI2_Grey
	g_ZhouHuoYueItemGrey[19] = ZhouHuoYue_ItemJ1_Grey
	g_ZhouHuoYueItemGrey[20] = ZhouHuoYue_ItemJ2_Grey

	g_ZhouHuoYuePageTips[1] = ZhouHuoYue_Daily_tips
	g_ZhouHuoYuePageTips[2] = ZhouHuoYue_Fuben_tips
	g_ZhouHuoYuePageTips[3] = ZhouHuoYue_Huodong_tips
	g_ZhouHuoYuePageTips[4] = ZhouHuoYue_Zhandou_tips
	g_ZhouHuoYuePageTips[5] = ZhouHuoYue_Xiuxian_tips
	g_ZhouHuoYuePageTips[6] = ZhouHuoYue_All_tips
	
	g_ZhouHuoYue_Lock[1] = ZhouHuoYue_Lock1
	g_ZhouHuoYue_Lock[2] = ZhouHuoYue_Lock2
	g_ZhouHuoYue_Lock[3] = ZhouHuoYue_Lock3
	g_ZhouHuoYue_Lock[4] = ZhouHuoYue_Lock4
	
	g_ZhouHuoYue_Stage[1] = ZhouHuoYue_Stage1
	g_ZhouHuoYue_Stage[2] = ZhouHuoYue_Stage2
	g_ZhouHuoYue_Stage[3] = ZhouHuoYue_Stage3
	g_ZhouHuoYue_Stage[4] = ZhouHuoYue_Stage4
	
	g_GutLine[1] = ZhouHuoYue_Section1
	g_GutLine[2] = ZhouHuoYue_Section2
	g_GutLine[3] = ZhouHuoYue_Section3
	g_GutLine[4] = ZhouHuoYue_Section4

	g_NowSelect = 0;

end

--=========
-- Event
--=========
function ZhouHuoYue_OnEvent(event)

	if(event == "ZHOUHUOYUE_UPDATE") then
		local nHuoYueZhi = 	tonumber( arg0 )
		local nType = tonumber( arg1 )
		local nAwardProcess = tonumber( arg2 )

		-- này m²i ngày sinh ðµng ðªm cûng ð°ng bµ t¾i r°i Phong H°n løc m£t biên, nªu n½i này tham s¯ phäi ð±i, c¥n ð°ng bµ sØa chæa Phong H°n løc m£t biên ån kh¾p  PetSoul_FengHunLu
		local nHuoYueZhiDay = tonumber( arg4 )
		local nPlayerLevel = Player:GetLevel()
		if nType == 0 then
			ZhouHuoYue_UpdataTop(nHuoYueZhi, nAwardProcess,nHuoYueZhiDay)
			ZhouHuoYue_UpdataBottom(0, nPlayerLevel)
			ZhouHuoYue_All:SetCheck(1)
			g_NowSelect = 0
			this:Show()
		else
			if this:IsVisible() then
				ZhouHuoYue_UpdataTop(nHuoYueZhi, nAwardProcess, nHuoYueZhiDay)
				ZhouHuoYue_UpdataBottom(g_NowSelect, nPlayerLevel)
			end
		end

	elseif event == "HIDE_ON_SCENE_TRANSED" then

		ZhouHuoYue_Close()

	elseif event == "VIEW_RESOLUTION_CHANGED" then

		ZhouHuoYue_On_ResetPos()

	elseif event == "ADJEST_UI_POS" then

		ZhouHuoYue_On_ResetPos()

	end

end

function ZhouHuoYue_Close()
	g_NowSelect = 0
	this:Hide()
	for i = 1, 5 do
		g_isShowTips[i] = 0
	end
	g_AwardTips = 0
	for i = 1, table.getn(g_ZhouHuoYue_Lock) do
		g_ZhouHuoYue_Lock[i]:Hide()
		g_ZhouHuoYue_Stage[i]:Hide()
		g_GutLine[i]:Hide()
	end
end

--=========
-- trùng trí
--=========
function ZhouHuoYue_On_ResetPos()

	ZhouHuoYue_FrameFull:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)

end


--=========
-- bö thêm vào thßþng bán bµ ph§n s¯ li®u
--=========
function ZhouHuoYue_UpdataTop(num, nAwardProcess, nHuoYueZhiDay)

	local nLevel = Player:GetLevel()

	for i = 1, table.getn(g_ZhouHuoYueItem) do
		g_ZhouHuoYueItem[i]:SetActionItem(-1)
	end

	for i = 1, table.getn(g_ZhouHuoYueItem) do
		local theAction = DataPool:CreateBindActionItemForShow(g_ZhouHuoYueItemId[i].item, g_ZhouHuoYueItemId[i].num)
		if theAction:GetID() ~= 0 then
			g_ZhouHuoYueItem[i]:SetActionItem(theAction:GetID());
		end
		if nAwardProcess*2 >= i then
			g_ZhouHuoYueItemGrey[i]:Show()
		else
			g_ZhouHuoYueItemGrey[i]:Hide()
		end
	end
	
	local curDay = tonumber(DataPool:GetServerDayTime());
	local times = 1
	if curDay >= g_StartTime and curDay <= g_EndTime then
		ZhouHuoYue_HuoyueBK_DoubleL:Show()
		ZhouHuoYue_HuoyueBK_DoubleR:Show()
	else
		ZhouHuoYue_HuoyueBK_DoubleL:Hide()
		ZhouHuoYue_HuoyueBK_DoubleR:Hide()
	end

	if num > g_ZhouHuoYueMax then
		ZhouHuoYue_Text2:SetText("#G"..num)
		ZhouHuoYue_EXP:SetProgress(g_ZhouHuoYueMax, g_ZhouHuoYueMax)
		ZhouHuoYue_EXPTip:SetToolTip(ScriptGlobal_Format("#{ZHY_210301_05}", num))
	else
		ZhouHuoYue_Text2:SetText("#G"..num)
		ZhouHuoYue_EXP:SetProgress(num, g_ZhouHuoYueMax)
		ZhouHuoYue_EXPTip:SetToolTip(ScriptGlobal_Format("#{ZHY_210301_05}", num))
	end

	local mark = 0
	for i = 1, table.getn(g_ProcessLimit) do
		if num >= g_ProcessLimit[i].neednum and nAwardProcess == i - 1 then
			ZhouHuoYue_GetAward_tips:Show()
			g_AwardTips = 1
			mark = 1
			break
		else
			ZhouHuoYue_GetAward_tips:Hide()
		end
	end

	if mark == 0 then
		g_AwardTips = 0
	end
	
	for i = 1, table.getn(g_ZhouHuoYue_LevelLimit) do
		--if nLevel < g_ZhouHuoYue_LevelLimit[i] then
			g_ZhouHuoYue_Lock[i]:Hide()
			g_ZhouHuoYue_Stage[i]:Hide()
			g_GutLine[i]:Hide()
		--end
	end
	ZhouHuoYue_Condition_Text:SetText(ScriptGlobal_Format("#{ZHY_210301_70}",nHuoYueZhiDay))

end

--=========
-- bö thêm vào hÕ bán bµ ph§n s¯ li®u  index Vi phân loÕi  toàn bµ  bän sao  hoÕt ðµng . . . . . . . . .
--=========
function ZhouHuoYue_UpdataBottom(index, nPlayerLevel)


	ZhouHuoYue_Lace:Clear()
	local nMaxRecord = Lua_GetZhouHuoYueMaxRecord()
	if nMaxRecord <= 0 then
		return
	end
	
	local curDay = tonumber(DataPool:GetServerDayTime());
	local times = 1
	if curDay >= g_StartTime and curDay <= g_EndTime then
		--times = 2 -- Chu sinh ðµng qu¯c khánh l¥n này không phäi sinh ðµng giá tr¸ tr· mình l¥n, là thß·ng cho tr· mình l¥n  cho nên n½i này gÕch bö r¾t
	end
	
	if index == 0 then
		for i = 1, 5 do
			g_isShowTips[i] = 0
		end
		for i = 1,nMaxRecord do

			local nIndex, nBigClass, nSmallClass, nSmallClassIndex, strName, strDesc, strTubiao, nNeedTimes, nHuoYueZhi, nGotoType, nParam1, nParam2, nParam3, nParam4, nLevel = Lua_GetZhouHuoYueInfo(i-1)
			if nPlayerLevel >= nLevel then
				local nGetAwardInfo = Lua_GetZhouHuoYueNum(nSmallClass-1)
				local nProcessInfo = Lua_GetZhouHuoYueProcess(nSmallClass-1)
				local nSmallClassMaxIndex = Lua_GetZhouHuoYueSmallClassMax(nSmallClass)

				if  nProcessInfo == nSmallClassIndex - 1 and nGetAwardInfo >= nNeedTimes then
					local bar1 = ZhouHuoYue_Lace:AddChild("ZhouHuoYue_Item")
					if not bar1 then
						break
					end
					bar1:GetSubItem("ZhouHuoYue_Item_Text1"):SetText( strName );
					bar1:GetSubItem("ZhouHuoYue_Item_Text2"):SetText( strDesc );
					bar1:GetSubItem("ZhouHuoYue_Item_Text3"):SetText( tostring(nNeedTimes).."/"..tostring(nNeedTimes) );
					bar1:GetSubItem("ZhouHuoYue_Item_Text4"):SetText( "#G"..nHuoYueZhi*times );
					bar1:GetSubItem("ZhouHuoYue_Item_ButtonGoto"):Hide();
					bar1:GetSubItem("ZhouHuoYue_Item_ButtonGet"):Show();
					bar1:GetSubItem("ZhouHuoYue_Received"):Hide()
					bar1:GetSubItem("ZhouHuoYue_Item_ButtonGet"):SetEvent( "Clicked", string.format("ZhouHuoYue_GetZhouHuoYueAddHuoYueZhi(%d)", i))
					bar1:GetSubItem("ZhouHuoYue_Item_Icon1"):SetProperty("Image", strTubiao);
					bar1:GetSubItem("ZhouHuoYue_Item_Tips"):Show()
					bar1:GetSubItem("ZhouHuoYue_Mission_Help"):Show()
					bar1:GetSubItem("ZhouHuoYue_Mission_Help"):SetEvent( "Clicked", string.format("ZhouHuoYue_MissionHelpClick(%d)", i))
					g_isShowTips[nBigClass] = 1
					--g_ZhouHuoYue_ScrollBar[i] = bar1
				end
			end

		end

		for i = 1,nMaxRecord do
			local nIndex, nBigClass, nSmallClass, nSmallClassIndex, strName, strDesc, strTubiao, nNeedTimes, nHuoYueZhi, nGotoType, nParam1, nParam2, nParam3, nParam4, nLevel = Lua_GetZhouHuoYueInfo(i-1)
			if nPlayerLevel >= nLevel then
				local nGetAwardInfo = Lua_GetZhouHuoYueNum(nSmallClass-1)
				local nProcessInfo = Lua_GetZhouHuoYueProcess(nSmallClass-1)
				local nSmallClassMaxIndex = Lua_GetZhouHuoYueSmallClassMax(nSmallClass)

				if nProcessInfo == nSmallClassIndex - 1 and nGetAwardInfo < nNeedTimes then
					local bar1 = ZhouHuoYue_Lace:AddChild("ZhouHuoYue_Item")
					if not bar1 then
						break
					end
					bar1:GetSubItem("ZhouHuoYue_Item_Text1"):SetText( strName );
					bar1:GetSubItem("ZhouHuoYue_Item_Text2"):SetText( strDesc );
					bar1:GetSubItem("ZhouHuoYue_Item_Text3"):SetText( tostring(nGetAwardInfo).."/"..tostring(nNeedTimes) );
					bar1:GetSubItem("ZhouHuoYue_Item_Text4"):SetText( "#G"..nHuoYueZhi*times );
					bar1:GetSubItem("ZhouHuoYue_Item_ButtonGoto"):Show();
					bar1:GetSubItem("ZhouHuoYue_Item_ButtonGet"):Hide();
					bar1:GetSubItem("ZhouHuoYue_Received"):Hide()
					bar1:GetSubItem("ZhouHuoYue_Item_ButtonGoto"):SetEvent( "Clicked", string.format("ZhouHuoYue_GotoClick(%d)", i))
					bar1:GetSubItem("ZhouHuoYue_Item_Icon1"):SetProperty("Image", strTubiao);
					bar1:GetSubItem("ZhouHuoYue_Item_Tips"):Hide()
					bar1:GetSubItem("ZhouHuoYue_Mission_Help"):Show()
					bar1:GetSubItem("ZhouHuoYue_Mission_Help"):SetEvent( "Clicked", string.format("ZhouHuoYue_MissionHelpClick(%d)", i))
					--g_ZhouHuoYue_ScrollBar[i] = bar1
				end
			end
		end

		for i = 1,nMaxRecord do
			local nIndex, nBigClass, nSmallClass, nSmallClassIndex, strName, strDesc, strTubiao, nNeedTimes, nHuoYueZhi, nGotoType, nParam1, nParam2, nParam3, nParam4, nLevel = Lua_GetZhouHuoYueInfo(i-1)
			if nPlayerLevel >= nLevel then
				local nGetAwardInfo = Lua_GetZhouHuoYueNum(nSmallClass-1)
				local nProcessInfo = Lua_GetZhouHuoYueProcess(nSmallClass-1)
				local nSmallClassMaxIndex = Lua_GetZhouHuoYueSmallClassMax(nSmallClass)

				if nProcessInfo == nSmallClassMaxIndex and nSmallClassIndex == nSmallClassMaxIndex then
					local bar1 = ZhouHuoYue_Lace:AddChild("ZhouHuoYue_Item")
					if not bar1 then
						break
					end
					bar1:GetSubItem("ZhouHuoYue_Item_Text1"):SetText( strName );
					bar1:GetSubItem("ZhouHuoYue_Item_Text2"):SetText( strDesc );
					bar1:GetSubItem("ZhouHuoYue_Item_Text3"):SetText( tostring(nNeedTimes).."/"..tostring(nNeedTimes) );
					bar1:GetSubItem("ZhouHuoYue_Item_Text4"):SetText( "#G"..nHuoYueZhi*times );
					bar1:GetSubItem("ZhouHuoYue_Item_ButtonGoto"):Hide();
					bar1:GetSubItem("ZhouHuoYue_Item_ButtonGet"):Hide();
					bar1:GetSubItem("ZhouHuoYue_Received"):Show()
					bar1:GetSubItem("ZhouHuoYue_Item_Icon1"):SetProperty("Image", strTubiao);
					bar1:GetSubItem("ZhouHuoYue_Item_Tips"):Hide()
					bar1:GetSubItem("ZhouHuoYue_Mission_Help"):Show()
					bar1:GetSubItem("ZhouHuoYue_Mission_Help"):SetEvent( "Clicked", string.format("ZhouHuoYue_MissionHelpClick(%d)", i))
					--g_ZhouHuoYue_ScrollBar[i] = bar1
				end
			end
		end

		g_ZhouHuoYuePageTips[6]:Hide()--?????
		local mark = 0
		for i = 1, 5 do
			if g_isShowTips[i] == 1 then
				g_ZhouHuoYuePageTips[i]:Show()
				mark = 1
			else
				g_ZhouHuoYuePageTips[i]:Hide()
			end
		end

		if mark == 1 then
			g_ZhouHuoYuePageTips[6]:Show()
			PushEvent("ZHOUHUOYUE_HOTPOINT", 1)
		elseif g_AwardTips == 0 and mark == 0 then
			PushEvent("ZHOUHUOYUE_HOTPOINT", 0)
		end

	else
		g_isShowTips[index]	= 0
		for i = 1, nMaxRecord do
			local nIndex, nBigClass, nSmallClass, nSmallClassIndex, strName, strDesc, strTubiao, nNeedTimes, nHuoYueZhi, nGotoType, nParam1, nParam2, nParam3, nParam4, nLevel = Lua_GetZhouHuoYueInfo(i-1)
			if nPlayerLevel >= nLevel then
				if nBigClass == index then
					local nGetAwardInfo = Lua_GetZhouHuoYueNum(nSmallClass-1)
					local nProcessInfo = Lua_GetZhouHuoYueProcess(nSmallClass-1)
					local nSmallClassMaxIndex = Lua_GetZhouHuoYueSmallClassMax(nSmallClass)


					if  nProcessInfo == nSmallClassIndex - 1 and nGetAwardInfo >= nNeedTimes then
						local bar1 = ZhouHuoYue_Lace:AddChild("ZhouHuoYue_Item")
						if not bar1 then
							break
						end
						bar1:GetSubItem("ZhouHuoYue_Item_Text1"):SetText( strName );
						bar1:GetSubItem("ZhouHuoYue_Item_Text2"):SetText( strDesc );
						bar1:GetSubItem("ZhouHuoYue_Item_Text3"):SetText( tostring(nNeedTimes).."/"..tostring(nNeedTimes) );
						bar1:GetSubItem("ZhouHuoYue_Item_Text4"):SetText( "#G"..nHuoYueZhi*times );
						bar1:GetSubItem("ZhouHuoYue_Item_ButtonGoto"):Hide();
						bar1:GetSubItem("ZhouHuoYue_Item_ButtonGet"):Show();
						bar1:GetSubItem("ZhouHuoYue_Received"):Hide()
						bar1:GetSubItem("ZhouHuoYue_Item_ButtonGet"):SetEvent( "Clicked", string.format("ZhouHuoYue_GetZhouHuoYueAddHuoYueZhi(%d)", i))
						bar1:GetSubItem("ZhouHuoYue_Item_Icon1"):SetProperty("Image", strTubiao);
						bar1:GetSubItem("ZhouHuoYue_Item_Tips"):Show()
						bar1:GetSubItem("ZhouHuoYue_Mission_Help"):Show()
						bar1:GetSubItem("ZhouHuoYue_Mission_Help"):SetEvent( "Clicked", string.format("ZhouHuoYue_MissionHelpClick(%d)", i))
						g_isShowTips[nBigClass] = 1
						--g_ZhouHuoYue_ScrollBar[i] = bar1
					end
				end
			end
		end

		for i = 1, nMaxRecord do
			local nIndex, nBigClass, nSmallClass, nSmallClassIndex, strName, strDesc, strTubiao, nNeedTimes, nHuoYueZhi, nGotoType, nParam1, nParam2, nParam3, nParam4, nLevel = Lua_GetZhouHuoYueInfo(i-1)
			if nPlayerLevel >= nLevel then
				if nBigClass == index then

					local nGetAwardInfo = Lua_GetZhouHuoYueNum(nSmallClass-1)
					local nProcessInfo = Lua_GetZhouHuoYueProcess(nSmallClass-1)
					local nSmallClassMaxIndex = Lua_GetZhouHuoYueSmallClassMax(nSmallClass)
					if nProcessInfo == nSmallClassIndex - 1 and nGetAwardInfo < nNeedTimes then
						local bar1 = ZhouHuoYue_Lace:AddChild("ZhouHuoYue_Item")
						if not bar1 then
							break
						end
						bar1:GetSubItem("ZhouHuoYue_Item_Text1"):SetText( strName );
						bar1:GetSubItem("ZhouHuoYue_Item_Text2"):SetText( strDesc );
						bar1:GetSubItem("ZhouHuoYue_Item_Text3"):SetText( tostring(nGetAwardInfo).."/"..tostring(nNeedTimes) );
						bar1:GetSubItem("ZhouHuoYue_Item_Text4"):SetText( "#G"..nHuoYueZhi*times );
						bar1:GetSubItem("ZhouHuoYue_Item_ButtonGoto"):Show();
						bar1:GetSubItem("ZhouHuoYue_Item_ButtonGet"):Hide();
						bar1:GetSubItem("ZhouHuoYue_Received"):Hide()
						bar1:GetSubItem("ZhouHuoYue_Item_ButtonGoto"):SetEvent( "Clicked", string.format("ZhouHuoYue_GotoClick(%d)", i))
						bar1:GetSubItem("ZhouHuoYue_Item_Icon1"):SetProperty("Image", strTubiao);
						bar1:GetSubItem("ZhouHuoYue_Item_Tips"):Hide()
						bar1:GetSubItem("ZhouHuoYue_Mission_Help"):Show()
						bar1:GetSubItem("ZhouHuoYue_Mission_Help"):SetEvent( "Clicked", string.format("ZhouHuoYue_MissionHelpClick(%d)", i))
						--g_ZhouHuoYue_ScrollBar[i] = bar1
					end
				end
			end
		end

		for i = 1, nMaxRecord do
			local nIndex, nBigClass, nSmallClass, nSmallClassIndex, strName, strDesc, strTubiao, nNeedTimes, nHuoYueZhi, nGotoType, nParam1, nParam2, nParam3, nParam4, nLevel = Lua_GetZhouHuoYueInfo(i-1)
			if nPlayerLevel >= nLevel then
				if nBigClass == index then

					local nGetAwardInfo = Lua_GetZhouHuoYueNum(nSmallClass-1)
					local nProcessInfo = Lua_GetZhouHuoYueProcess(nSmallClass-1)
					local nSmallClassMaxIndex = Lua_GetZhouHuoYueSmallClassMax(nSmallClass)
					if nProcessInfo == nSmallClassMaxIndex and nSmallClassIndex == nSmallClassMaxIndex then
						local bar1 = ZhouHuoYue_Lace:AddChild("ZhouHuoYue_Item")
						if not bar1 then
							break
						end
						bar1:GetSubItem("ZhouHuoYue_Item_Text1"):SetText( strName );
						bar1:GetSubItem("ZhouHuoYue_Item_Text2"):SetText( strDesc );
						bar1:GetSubItem("ZhouHuoYue_Item_Text3"):SetText( tostring(nNeedTimes).."/"..tostring(nNeedTimes) );
						bar1:GetSubItem("ZhouHuoYue_Item_Text4"):SetText( "#G"..nHuoYueZhi*times );
						bar1:GetSubItem("ZhouHuoYue_Item_ButtonGoto"):Hide();
						bar1:GetSubItem("ZhouHuoYue_Item_ButtonGet"):Hide();
						bar1:GetSubItem("ZhouHuoYue_Received"):Show()
						bar1:GetSubItem("ZhouHuoYue_Item_Icon1"):SetProperty("Image", strTubiao);
						bar1:GetSubItem("ZhouHuoYue_Item_Tips"):Hide()
						bar1:GetSubItem("ZhouHuoYue_Mission_Help"):Show()
						bar1:GetSubItem("ZhouHuoYue_Mission_Help"):SetEvent( "Clicked", string.format("ZhouHuoYue_MissionHelpClick(%d)", i))
						--g_ZhouHuoYue_ScrollBar[i] = bar1
					end
				end
			end
		end
		local mark = 0
		for i = 1, 5 do
			if g_isShowTips[i] == 1 then
				g_ZhouHuoYuePageTips[i]:Show()
				mark = 1
			else
				g_ZhouHuoYuePageTips[i]:Hide()
			end
		end
		if mark == 1 then
			g_ZhouHuoYuePageTips[6]:Show()
		else
			g_ZhouHuoYuePageTips[6]:Hide()
		end

		if mark == 1 then
			PushEvent("ZHOUHUOYUE_HOTPOINT", 1)
		elseif g_AwardTips == 0 and mark == 0 then
			PushEvent("ZHOUHUOYUE_HOTPOINT", 0)
		end
	end


end



function ZhouHuoYue_GotoClick(index)

	local nIndex, nBigClass, nSmallClass, nSmallClassIndex, strName, strDesc, strTubiao, nNeedTimes, nHuoYueZhi, nGotoType, nParam1, nParam2, nParam3, nParam4, nLevel = Lua_GetZhouHuoYueInfo(index-1)
	-- 1 c¥n ð£c thù xØ lý  b·i vì là Tá Khai m£t biên
	if nGotoType == 1 then
		if nSmallClass == 8 then -- ??????
			ToggleYuanbaoShop()
		elseif nSmallClass == 9 then -- ????????
			PushEvent("OPEN_BINDYUANBAOSHOP")
		end
	elseif nGotoType == 2 then

        -- if Player:GetLevel() < g_LevelLimit then
            -- PushDebugMessage("#{QXHF_190620_18}")
            -- return
        -- end
		AutoRunToTargetEx(nParam2,nParam3,nParam1)
		SetAutoRunTargetNPCName( nParam4 )
		--PushDebugMessage("#{QXHF_190620_76}")
	elseif nGotoType == 3 then
		PushDebugMessage(nParam4)
	end

end

function ZhouHuoYue_GetAwardClick()

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GetZhouHuoYueAward");
		Set_XSCRIPT_ScriptID(800121);
		Set_XSCRIPT_ParamCount(0);
	Send_XSCRIPT();

end

function ZhouHuoYue_GetZhouHuoYueAddHuoYueZhi(index)

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("AddHuoYueZhi");
		Set_XSCRIPT_ScriptID(800121);
		Set_XSCRIPT_Parameter(0,index);
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();

end

function ZhouHuoYue_MissionHelpClick(index)
	PushEvent("ZHOUHUIYUE_HELP", index-1)
end



--=========
-- d¤u ch¤m höi trþ giúp
--=========
function ZhouHuoYue_OnClickHelp()
	PushEvent("CCSHOP_HELP", 1)
end


--=========
-- phân trang c¡t
--=========
function ZhouHuoYue_PageClick(index)
	local nLevel = Player:GetLevel()
	ZhouHuoYue_UpdataBottom(index, nLevel)
	g_NowSelect = index
end

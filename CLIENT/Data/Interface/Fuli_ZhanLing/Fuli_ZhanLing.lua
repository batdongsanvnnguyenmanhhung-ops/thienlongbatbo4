--Õ½Áî
--PrizeÓÃµ½µÄ³£Á¿
local g_MAX_LEVEL = 10 --×îda½×Î»
local g_MAX_TODAY_GET_POINT = 200

--ÆäËûÒ³Ãæ±äÁ¿
local g_bIsNewServerGiftsForLevelUpValid = 0
local g_bIsNewServerGiftsForLevelUpValid_2023 = 0
local nCharCreateDate = -1
local CreateDate = 904691712			-- 2013Äê08ÔÂ22ÈÕ08:00:00

--PrizeÓÃµÄÈ«¾Ö±äÁ¿
local g_Fuli_ZhanLing_Frame_UnifiedPosition;
local g_MonthActivePoint = 0
local g_ServerYearMonth = 0
local g_LevelPoint = {	-- ÈÕ»î-½×¼¶ 
	[0] = 0, [1] = 0, [2] = 0, [3] = 0, [4] = 0, [5] = 0,[6] = 0,[7] = 0,[8] = 0,[9] = 0,[10] = 0
}
local g_Fuli_ZhanLing_ActionBtn = {}
local g_PrizeStateA = {}
local g_PrizeStateB = {}
local g_IsAroused = 0
local g_TodayGetPoint = 0
local g_SeasonLeftDays = 0
local g_PointLevel = 0 --Íæ¼Òµ±Ç°µÄ½×Î»
local g_IsShowRedPoint = 0

local nFullLevel = 0 --ÊÇ·ñÂú·ÖÁË

local g_LevelPrizeinfo = {}
--×ó±ßbtn
local g_ButtonPos = {
	[1] = {x =0, y = 0, tipx =0, tipy =0},
	[2] = {x =0, y = 0, tipx =0, tipy =0},
	[3] = {x =0, y = 0, tipx =0, tipy =0},
	[4] = {x =0, y = 0, tipx =0, tipy =0},
	[5] = {x =0, y = 0, tipx =0, tipy =0},
	[6] = {x =0, y = 0, tipx =0, tipy =0},
	[7] = {x =0, y = 0, tipx =0, tipy =0},
}

--¹ö¶¯ÌõµÄÎ»ÖÃ
local g_Position_Scroll = 0;

--===============================================
-- PreLoad()
--===============================================
function Fuli_ZhanLing_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)		--Àë¿ª³¡¾°
	this:RegisterEvent("ADJEST_UI_POS",false)				-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("OPEN_ZHANLING")
	this:RegisterEvent("UPDATE_REDPOINT_IN_UI")
end

--===============================================
-- OnEvent()
--===============================================
function Fuli_ZhanLing_OnEvent(event)
	if event == "HIDE_ON_SCENE_TRANSED" then
		Fuli_ZhanLing_OnClose()
	elseif event == "ADJEST_UI_POS" then
		Fuli_ZhanLing_OnResetPos()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		Fuli_ZhanLing_OnResetPos()	
	elseif event == "OPEN_ZHANLING" then
		if (tonumber(arg0) == 0) then
			Fuli_ZhanLing_OnResetPos()
		else
			Fuli_ZhanLing_OnSetLastPos()
		end
		--Í¨Öª·þÎñ¶Ë½Å±¾´«Êý¾Ý
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "AskOpenMainUI" )
		Set_XSCRIPT_ScriptID( 790029 )
		Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()

	elseif event == "UI_COMMAND" and (tonumber(arg0) == 79002901) then	--·þÎñ¶Ë´«Êý¾Ý
		if 0 ~= Get_XParam_INT(8) then
			--²»ÊÇÀÏ½çÃæ
			Fuli_ZhanLing_OnClose()
			return 
		end
		local nOper = Get_XParam_INT(0)	--½çÃæ²Ù×÷ÀàÐÍ£¨0 ¹Ø±Õ£¬1´ò¿ª£¬ 2Ë¢ÐÂ£©
		local nTime  = Get_XParam_INT(1) --·þÎñÆ÷µ±Ç°ÌìÊýÊ±¼ä
		g_MonthActivePoint = Get_XParam_INT(2) --Íæ¼Òµ±ÔÂÕ½ÁîµãÊý
		g_TodayGetPoint = Get_XParam_INT(3) --Íæ¼Òµ±ÈÕÕ½ÁîµãÊý
		g_IsAroused = Get_XParam_INT(6) --ÊÇ·ñ¼¤»îRMB
		g_IsShowRedPoint = Get_XParam_INT(7) --ÊÇ·ñÏÔÊ¾ºìµã
		g_ServerYearMonth = math.floor(nTime / 100)
		g_SeasonLeftDays = Fuli_ZhanLing_GetMonthLeftDays(nTime)
		g_Position_Scroll = 0
		--ºìµã
		if 1 == g_IsShowRedPoint then
			DataPool:Lua_SetUpdateTipsFlag(5,1)
		else
			DataPool:Lua_SetUpdateTipsFlag(5,0)
		end
		if 0 == nOper then
			Fuli_ZhanLing_OnClose()
			return 
		elseif 2 == nOper then
			if not this:IsVisible() then	
				return 
			end
			-- Ö»ÓÐ´ò¿ªÒ³ÃæÊ±Ë¢ÐÂÒ³Ãæ²Å¼ÇÂ¼ÉÏÒ»´ÎµÄ¹ö¶¯Ìõ
			g_Position_Scroll = Fuli_ZhanLing_UpFrame_RewardList:GetScrollPosition()	--±£´æÉÏÒ»´Î¹ö¶¯ÌõÎ»ÖÃ
		end
		Fuli_ZhanLing_PrizePageOpen()
	elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 8889072 ) then
		nCharCreateDate = Get_XParam_INT( 8 );
		g_bIsNewServerGiftsForLevelUpValid = Get_XParam_INT( 9 );
		g_bIsNewServerGiftsForLevelUpValid_2023 = 0
	elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 99847904 ) then
		nCharCreateDate = Get_XParam_INT( 0 );
		g_bIsNewServerGiftsForLevelUpValid_2023 = Get_XParam_INT( 1 );
		g_bIsNewServerGiftsForLevelUpValid = 0
	elseif event == "UPDATE_REDPOINT_IN_UI" then 
		Fuli_ZhanLing_UpdateRedPointUI()
	end
end



function Fuli_ZhanLing_OnLoad()
	g_Fuli_ZhanLing_Frame_UnifiedPosition = Fuli_ZhanLing_Frame:GetProperty("UnifiedPosition")
	--×ó±ß°´Å¥
	g_ButtonPos[1].x	= Fuli_ZhanLing_Button3:GetProperty("UnifiedXPosition");
	g_ButtonPos[1].y	= Fuli_ZhanLing_Button3:GetProperty("UnifiedYPosition");
	g_ButtonPos[1].tipx	= Fuli_ZhanLing_Button3tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[1].tipy	= Fuli_ZhanLing_Button3tips:GetProperty("UnifiedYPosition");
	
	g_ButtonPos[2].x	= Fuli_ZhanLing_Button5:GetProperty("UnifiedXPosition");
	g_ButtonPos[2].y	= Fuli_ZhanLing_Button5:GetProperty("UnifiedYPosition");
	g_ButtonPos[2].tipx	= Fuli_ZhanLing_Button5tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[2].tipy	= Fuli_ZhanLing_Button5tips:GetProperty("UnifiedYPosition");
	
	g_ButtonPos[3].x	= Fuli_ZhanLing_Button7:GetProperty("UnifiedXPosition");
	g_ButtonPos[3].y	= Fuli_ZhanLing_Button7:GetProperty("UnifiedYPosition");
	g_ButtonPos[3].tipx	= Fuli_ZhanLing_Button7tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[3].tipy	= Fuli_ZhanLing_Button7tips:GetProperty("UnifiedYPosition");
	
	g_ButtonPos[4].x	= Fuli_ZhanLing_Button8:GetProperty("UnifiedXPosition");
	g_ButtonPos[4].y	= Fuli_ZhanLing_Button8:GetProperty("UnifiedYPosition");
	g_ButtonPos[4].tipx	= Fuli_ZhanLing_Button8tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[4].tipy	= Fuli_ZhanLing_Button8tips:GetProperty("UnifiedYPosition");
	
	g_ButtonPos[5].x	= Fuli_ZhanLing_Button9:GetProperty("UnifiedXPosition");
	g_ButtonPos[5].y	= Fuli_ZhanLing_Button9:GetProperty("UnifiedYPosition");
	g_ButtonPos[5].tipx	= Fuli_ZhanLing_Button9tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[5].tipy	= Fuli_ZhanLing_Button9tips:GetProperty("UnifiedYPosition");

	g_ButtonPos[6].x	= Fuli_ZhanLing_Button10:GetProperty("UnifiedXPosition");
	g_ButtonPos[6].y	= Fuli_ZhanLing_Button10:GetProperty("UnifiedYPosition");
	g_ButtonPos[6].tipx	= Fuli_ZhanLing_Button10tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[6].tipy	= Fuli_ZhanLing_Button10tips:GetProperty("UnifiedYPosition");
end


--´¦Àí×ó±ß°´Å¥
function Fuli_ZhanLing_LeftButton()
	--´¦Àí×ó±ßbtn
		local nShaoDang = 2
		local nOneDay = 3
		local nHuiGui 			= 4
		local nSuperSave		= 5
		local nZhanLing			= 6
			-- ½ÇÉ«´´½¨ÈÕÆÚ
		if nCharCreateDate ~= -1 and ( nCharCreateDate < CreateDate ) or  ( g_bIsNewServerGiftsForLevelUpValid == 1 or g_bIsNewServerGiftsForLevelUpValid == 1)  then
			Fuli_ZhanLing_Button3 : Hide();
			nShaoDang = nShaoDang-1
			nOneDay = nOneDay-1
			nHuiGui   = nHuiGui - 1
			nSuperSave = nSuperSave -1
			nZhanLing = nZhanLing -1
		--	return
		else
			Fuli_ZhanLing_Button3 : Show();
		
		end
		
		local nLevel = Player:GetLevel();

		
		Fuli_ZhanLing_Button5:Show()
		if ( nLevel < 60 ) then
			Fuli_ZhanLing_Button5:Hide()
			nShaoDang = -1
			nOneDay = nOneDay-1			
			nHuiGui   = nHuiGui - 1
			nSuperSave = nSuperSave -1
			nZhanLing = nZhanLing -1
		end

		nOneDay = -1
		if nOneDay == -1  then
			nHuiGui   = nHuiGui - 1
			nSuperSave = nSuperSave -1
			nZhanLing = nZhanLing -1
			Fuli_ZhanLing_Button7:Hide()
		end
		
	    if DataPool:Lua_GetUpdateTipsFlag( 2 ) == 1 then
	    	Fuli_ZhanLing_Button8 : Show()
	    elseif DataPool:Lua_GetUpdateTipsFlag( 2 ) == 0 then
	    	Fuli_ZhanLing_Button8 : Hide()
	    	nHuiGui   = - 1
			nSuperSave = nSuperSave -1
			nZhanLing = nZhanLing -1
	    end
	    
	    if DataPool:Lua_GetUpdateTipsFlag( 3 ) == 1 then
	    	Fuli_ZhanLing_Button9 : Show()
	    elseif DataPool:Lua_GetUpdateTipsFlag( 3 ) == 0 then
	    	Fuli_ZhanLing_Button9 : Hide()
			nSuperSave =-1; 
			nZhanLing = nZhanLing -1
		end
		Fuli_ZhanLing_Button10:Show()
		if ( nLevel < 30 ) then
			Fuli_ZhanLing_Button10:Hide()
			nZhanLing = nZhanLing -1
		end
		
		if nShaoDang ~= -1 then
			Fuli_ZhanLing_Button5:SetProperty("UnifiedXPosition", g_ButtonPos[nShaoDang].x);
			Fuli_ZhanLing_Button5:SetProperty("UnifiedYPosition", g_ButtonPos[nShaoDang].y);
			Fuli_ZhanLing_Button5tips:SetProperty("UnifiedXPosition", g_ButtonPos[nShaoDang].tipx);
			Fuli_ZhanLing_Button5tips:SetProperty("UnifiedYPosition", g_ButtonPos[nShaoDang].tipy);
		
		end
		
		if nOneDay ~= -1 then
			Fuli_ZhanLing_Button7:SetProperty("UnifiedXPosition", g_ButtonPos[nOneDay].x);
			Fuli_ZhanLing_Button7:SetProperty("UnifiedYPosition", g_ButtonPos[nOneDay].y);
			Fuli_ZhanLing_Button7tips:SetProperty("UnifiedXPosition", g_ButtonPos[nOneDay].tipx);
			Fuli_ZhanLing_Button7tips:SetProperty("UnifiedYPosition", g_ButtonPos[nOneDay].tipy);
			
		end		
		
		if nHuiGui ~= -1 then
			Fuli_ZhanLing_Button8:SetProperty("UnifiedXPosition", g_ButtonPos[nHuiGui].x);
			Fuli_ZhanLing_Button8:SetProperty("UnifiedYPosition", g_ButtonPos[nHuiGui].y);
			Fuli_ZhanLing_Button8tips:SetProperty("UnifiedXPosition", g_ButtonPos[nHuiGui].tipx);
			Fuli_ZhanLing_Button8tips:SetProperty("UnifiedYPosition", g_ButtonPos[nHuiGui].tipy);
		end
	
	
		if nSuperSave ~= -1 then
			Fuli_ZhanLing_Button9:SetProperty("UnifiedXPosition", g_ButtonPos[nSuperSave].x);
			Fuli_ZhanLing_Button9:SetProperty("UnifiedYPosition", g_ButtonPos[nSuperSave].y);
			Fuli_ZhanLing_Button9tips:SetProperty("UnifiedXPosition", g_ButtonPos[nSuperSave].tipx);
			Fuli_ZhanLing_Button9tips:SetProperty("UnifiedYPosition", g_ButtonPos[nSuperSave].tipy);
		end	

		if nZhanLing ~= -1 then
			Fuli_ZhanLing_Button10:SetProperty("UnifiedXPosition", g_ButtonPos[nZhanLing].x);
			Fuli_ZhanLing_Button10:SetProperty("UnifiedYPosition", g_ButtonPos[nZhanLing].y);
			Fuli_ZhanLing_Button10tips:SetProperty("UnifiedXPosition", g_ButtonPos[nZhanLing].tipx);
			Fuli_ZhanLing_Button10tips:SetProperty("UnifiedYPosition", g_ButtonPos[nZhanLing].tipy);
		end
end

function Fuli_ZhanLing_GetPrizeInfo()
		--»ñÈ¡½±ÀøÐÅÏ¢ ¼ÆËã½×Î» »ñÈ¡Áì½±MD
		for i = 1,g_MAX_LEVEL do
			local bRet,nPoint,
				nShowB1,nItemNumB1,
				nShowB2,nItemNumB2,
				nShowB3,nItemNumB3,
				nShowB4,nItemNumB4,
				nShowB5,nItemNumB5,
				nShowA1,nItemNumA1,
				nShowA2,nItemNumA2,
				nShowA3,nItemNumA3,
				nShowA4,nItemNumA4,
				nShowA5,nItemNumA5,
				nShowA6,nItemNumA6
				=GetZhanLingPrizeInfo(g_ServerYearMonth,i)
			if nil == bRet or 0 == bRet then
				return 0 
			end
			g_LevelPoint[i] = nPoint
			g_LevelPrizeinfo[i] = {}
			g_LevelPrizeinfo[i].ShowA1 = nShowA1
			g_LevelPrizeinfo[i].itemNumA1 = nItemNumA1
			g_LevelPrizeinfo[i].ShowA2 = nShowA2
			g_LevelPrizeinfo[i].itemNumA2 = nItemNumA2
			g_LevelPrizeinfo[i].ShowA3 = nShowA3
			g_LevelPrizeinfo[i].itemNumA3 = nItemNumA3
			g_LevelPrizeinfo[i].ShowA4 = nShowA4
			g_LevelPrizeinfo[i].itemNumA4 = nItemNumA4
			g_LevelPrizeinfo[i].ShowA5 = nShowA5
			g_LevelPrizeinfo[i].itemNumA5 = nItemNumA5
			g_LevelPrizeinfo[i].ShowA6 = nShowA6
			g_LevelPrizeinfo[i].itemNumA6 = nItemNumA6
			g_LevelPrizeinfo[i].ShowB1 = nShowB1
			g_LevelPrizeinfo[i].itemNumB1 = nItemNumB1
			g_LevelPrizeinfo[i].ShowB2 = nShowB2
			g_LevelPrizeinfo[i].itemNumB2 = nItemNumB2
			g_LevelPrizeinfo[i].ShowB3 = nShowB3
			g_LevelPrizeinfo[i].itemNumB3 = nItemNumB3
			g_LevelPrizeinfo[i].ShowB4 = nShowB4
			g_LevelPrizeinfo[i].itemNumB4 = nItemNumB4
			g_LevelPrizeinfo[i].ShowB5 = nShowB5
			g_LevelPrizeinfo[i].itemNumB5 = nItemNumB5
		end
		--end for
		--»ý·Ö¼ÆËã½×Î»
		if g_MonthActivePoint < 0 then
			return 0 
		end
		g_PointLevel = g_MAX_LEVEL
		for i = 1, g_MAX_LEVEL do
			if g_MonthActivePoint < g_LevelPoint[i] then
				g_PointLevel = i
				break
			end
		end

		if g_MonthActivePoint >= g_LevelPoint[g_MAX_LEVEL] then
			nFullLevel = 1
		else
			nFullLevel = 0
		end

		local prizeB_MD = Get_XParam_INT(4) --ÆÕÍ¨½±ÀøMD
		local prizeA_MD = Get_XParam_INT(5) --¸¶·Ñ½±ÀøMD

		g_PrizeStateA = Fuli_ZhanLing_GetBitTable(prizeA_MD)
		g_PrizeStateB = Fuli_ZhanLing_GetBitTable(prizeB_MD)

		return 1
end

--´ò¿ªÕ½Áî½±Àø½çÃæ
function Fuli_ZhanLing_PrizePageOpen()	
	if 1 ~= Fuli_ZhanLing_GetPrizeInfo() then  --¼ÓÔØ½±Àø±íÐÅÏ¢
		PushDebugMessage("Täi dæ li®u trang th¤t bÕi, xin hãy m· lÕi trang.")
		return
	end
	Fuli_ZhanLing_LeftButton() --×ó±ß°´Å¥
	Fuli_ZhanLing_UpdateRedPointUI()  --×ó±ßtips
	Fuli_ZhanLing_Button10:SetCheck(1)
	--½çÃæÊý¾Ý
	--½×Î»Èü¼¾ÐÅÏ¢
	local strTemp = nil
	if g_MonthActivePoint >= g_LevelPoint[g_MAX_LEVEL] then
		strTemp = "#{TLZL_190802_93}"
	else
		strTemp = ScriptGlobal_Format("#{TLZL_190802_32}",g_TodayGetPoint,g_MAX_TODAY_GET_POINT)
	end
	Fuli_ZhanLing_Reward_Down_Get:SetText(strTemp)
	if g_SeasonLeftDays <= 1 then
		Fuli_ZhanLing_Reward_Down_Remain:SetText("#{TLZL_190802_20}")
	elseif g_SeasonLeftDays <= 7 then
		strTemp = ScriptGlobal_Format("#{TLZL_190802_92}",g_SeasonLeftDays)
		Fuli_ZhanLing_Reward_Down_Remain:SetText(strTemp)
	else
		strTemp = ScriptGlobal_Format("#{TLZL_190802_21}",g_SeasonLeftDays)
		Fuli_ZhanLing_Reward_Down_Remain:SetText(strTemp)
	end
	Fuli_ZhanLing_Reward_Down_Remain:SetToolTip("#{TLZL_190802_54}")

	--List
	Fuli_ZhanLing_ClearRewardList()
	this:Show()
	for i = 1 , g_MAX_LEVEL do

		if nil == g_LevelPrizeinfo[i] or nil == g_PrizeStateA[i] or nil ==g_PrizeStateB[i] then
			PushDebugMessage("Täi dæ li®u trang th¤t bÕi, xin hãy m· lÕi trang.")
			return 
		end

		local bar = Fuli_ZhanLing_UpFrame_RewardList:AddChild("Fuli_ZhanLing_UpFrame_RewardContent")
		if not bar then 
			break
		end
		--½×¶Î»ý·Ö
		local pointText = bar:GetSubItem("Fuli_ZhanLing_UpFrame_Reward_PointText")
		if g_MonthActivePoint < g_LevelPoint[i] then
			pointText:SetText(ScriptGlobal_Format("#{TLZL_190802_31}",g_MonthActivePoint,g_LevelPoint[i]))
		else
			pointText:SetText(ScriptGlobal_Format("#{TLZL_190802_17}",g_LevelPoint[i]))
		end

		--ActionItem
		local barItem = nil
		local theAction = nil
		----Basic 4¸ö
		barItem= bar:GetSubItem("Fuli_ZhanLing_Reward_BasicItem1")
		theAction = DataPool:CreateActionItemForShow(g_LevelPrizeinfo[i].ShowB1,g_LevelPrizeinfo[i].itemNumB1)
		if theAction:GetID() ~= 0 and barItem ~= nil then
			barItem:SetActionItem(theAction:GetID())
			table.insert( g_Fuli_ZhanLing_ActionBtn,barItem)
		else
			barItem:Hide()
		end
		
		barItem= bar:GetSubItem("Fuli_ZhanLing_Reward_BasicItem2")
		theAction = DataPool:CreateActionItemForShow(g_LevelPrizeinfo[i].ShowB2,g_LevelPrizeinfo[i].itemNumB2)
		if theAction:GetID() ~= 0 and barItem ~= nil then
			barItem:SetActionItem(theAction:GetID())
			table.insert( g_Fuli_ZhanLing_ActionBtn,barItem)
		else
			barItem:Hide() 
		end

		barItem= bar:GetSubItem("Fuli_ZhanLing_Reward_BasicItem3")
		theAction = DataPool:CreateActionItemForShow(g_LevelPrizeinfo[i].ShowB3,g_LevelPrizeinfo[i].itemNumB3)
		if theAction:GetID() ~= 0 and barItem ~= nil then
			barItem:SetActionItem(theAction:GetID())
			table.insert( g_Fuli_ZhanLing_ActionBtn,barItem)
		else
			barItem:Hide() 
		end

		barItem= bar:GetSubItem("Fuli_ZhanLing_Reward_BasicItem4")
		theAction = DataPool:CreateActionItemForShow(g_LevelPrizeinfo[i].ShowB4,g_LevelPrizeinfo[i].itemNumB4)
		if theAction:GetID() ~= 0 and barItem ~= nil then
			barItem:SetActionItem(theAction:GetID())
			table.insert( g_Fuli_ZhanLing_ActionBtn,barItem)
		else
			barItem:Hide() 
		end

		----Advanced 4¸ö
		barItem= bar:GetSubItem("Fuli_ZhanLing_Reward_AdvancedItem1")
		theAction = DataPool:CreateActionItemForShow(g_LevelPrizeinfo[i].ShowA1,g_LevelPrizeinfo[i].itemNumA1)
		if theAction:GetID() ~= 0 and barItem ~= nil then
			barItem:SetActionItem(theAction:GetID())
			table.insert( g_Fuli_ZhanLing_ActionBtn,barItem)
		else
			barItem:Hide() 
		end

		barItem= bar:GetSubItem("Fuli_ZhanLing_Reward_AdvancedItem2")
		theAction = DataPool:CreateActionItemForShow(g_LevelPrizeinfo[i].ShowA2,g_LevelPrizeinfo[i].itemNumA2)
		if theAction:GetID() ~= 0 and barItem ~= nil then
			barItem:SetActionItem(theAction:GetID())
			table.insert( g_Fuli_ZhanLing_ActionBtn,barItem)
		else
			barItem:Hide() 
		end

		barItem= bar:GetSubItem("Fuli_ZhanLing_Reward_AdvancedItem3")
		theAction = DataPool:CreateActionItemForShow(g_LevelPrizeinfo[i].ShowA3,g_LevelPrizeinfo[i].itemNumA3)
		if theAction:GetID() ~= 0 and barItem ~= nil then
			barItem:SetActionItem(theAction:GetID())
			table.insert( g_Fuli_ZhanLing_ActionBtn,barItem)
		else
			barItem:Hide() 
		end

		barItem= bar:GetSubItem("Fuli_ZhanLing_Reward_AdvancedItem4")
		theAction = DataPool:CreateActionItemForShow(g_LevelPrizeinfo[i].ShowA4,g_LevelPrizeinfo[i].itemNumA4)
		if theAction:GetID() ~= 0 and barItem ~= nil then
			barItem:SetActionItem(theAction:GetID())
			table.insert( g_Fuli_ZhanLing_ActionBtn,barItem)
		else
			barItem:Hide() 
		end

		--°´Å¥
		local basicButton = bar:GetSubItem("Fuli_ZhanLing_Reward_BasicGetButton")
		local basicHaveGetImg = bar:GetSubItem("Fuli_ZhanLing_Reward_BasicGetMark")
		local basicCannotGetImg = bar:GetSubItem("Fuli_ZhanLing_Reward_BasicDisableMark")

		local arouseButton = bar:GetSubItem("Fuli_ZhanLing_ArouseButton")
		local advancedButton = bar:GetSubItem("Fuli_ZhanLing_Reward_AdvancedGetButton")
		local advancedHaveGetImg = bar:GetSubItem("Fuli_ZhanLing_Reward_AdvancedGetMark")
		local advancedCannotGetImg = bar:GetSubItem("Fuli_ZhanLing_Reward_AdvancedDisableMark")
		if basicButton and basicHaveGetImg and basicCannotGetImg and arouseButton and advancedButton and advancedHaveGetImg and advancedCannotGetImg then

			--button°ó¶¨ÊÂ¼þ
			basicButton:SetEvent("Clicked",string.format( "Fuli_ZhanLing_GetPrize(%d,%d)",i,0 ))
			advancedButton:SetEvent("Clicked",string.format( "Fuli_ZhanLing_GetPrize(%d,%d)",i,1 ))
			arouseButton:SetEvent("Clicked","Fuli_ZhanLing_Arouse()")

			if i >= g_PointLevel and 0 == nFullLevel then
				--Î´´ïµ½µÄ½×¼¶
				--basic
				basicButton:Hide()
				basicHaveGetImg:Hide()
				basicCannotGetImg:Show()

				--advanced
				if 0 == g_IsAroused then
					if 1 == i then
						arouseButton:Show()
						advancedButton:Hide()
						advancedHaveGetImg:Hide()
						advancedCannotGetImg:Hide()
					else
						arouseButton:Hide()
						advancedButton:Hide()
						advancedHaveGetImg:Hide()
						advancedCannotGetImg:Hide()
					end
				else
					arouseButton:Hide()
					advancedButton:Hide()
					advancedHaveGetImg:Hide()
					advancedCannotGetImg:Show()
				end
			else
				--ÒÑ´ïµ½µÄ½×¼¶
				--Basic
				if 0 == g_PrizeStateB[i] then
					basicButton:Show()
					basicHaveGetImg:Hide()
					basicCannotGetImg:Hide()
				else
					basicButton:Hide()
					basicHaveGetImg:Show()
					basicCannotGetImg:Hide()
				end

				--Advanced
				if 0 == g_IsAroused then
					--Î´½âËø
					if 1 == i then
						arouseButton:Show()
						advancedButton:Hide()
						advancedHaveGetImg:Hide()
						advancedCannotGetImg:Hide()
					else
						arouseButton:Hide()
						advancedButton:Hide()
						advancedHaveGetImg:Hide()
						advancedCannotGetImg:Hide()
					end
				else
					--ÒÑ½âËø
					if 1 == g_PrizeStateA[i] then
						--ÒÑÁìÈ¡
						arouseButton:Hide()
						advancedButton:Hide()
						advancedHaveGetImg:Show()
						advancedCannotGetImg:Hide()
					else
						--Î´ÁìÈ¡
						arouseButton:Hide()
						advancedButton:Show()
						advancedHaveGetImg:Hide()
						advancedCannotGetImg:Hide()
					end
				end
			end
		end
	end
	Fuli_ZhanLing_UpFrame_RewardList:SetScrollPosition(g_Position_Scroll)
	this:Show()
end


function Fuli_ZhanLing_Arouse()
	Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("AskActRMBReward")  --½Å±¾½Ó¿Ú
			Set_XSCRIPT_ScriptID(790029) --½Å±¾±àºÅ 
			Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--ÁìÈ¡ nType£ºÇàÁú-1 ÖìÈ¸-2
function Fuli_ZhanLing_GetPrize(nIndex,nType)
	Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("AskGetReward")  --½Å±¾½Ó¿Ú
			Set_XSCRIPT_ScriptID(790029) --½Å±¾±àºÅ 
			Set_XSCRIPT_Parameter(0,nIndex)
			Set_XSCRIPT_Parameter(1,nType)
			Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

function Fuli_ZhanLing_Help_Clicked()
	-- ½èÓÃÒ»ÏÂ±ðÈËµÄÍ¨µÀ
	PushEvent("OPEN_SWEEPPAGE_QUEST", "Fuli_ZhanLing")
end

--Ð¡ºìµã
function Fuli_ZhanLing_UpdateRedPointUI()

	if DataPool:Lua_GetUpdateTipsFlag( 0 ) == 0 then
		Fuli_ZhanLing_Button7tips : Hide()
	elseif DataPool:Lua_GetUpdateTipsFlag( 0 ) == 1 then
		Fuli_ZhanLing_Button7tips : Hide()
	end

	-- »Ø¹éºÃÀñ
	if DataPool:Lua_GetUpdateTipsFlag( 1 ) == 1 then
		Fuli_ZhanLing_Button8tips : Show()
	elseif DataPool:Lua_GetUpdateTipsFlag( 1 ) == 0 then
		Fuli_ZhanLing_Button8tips : Hide()
	end
	if DataPool:Lua_GetUpdateTipsFlag( 2 ) == 1 then
		Fuli_ZhanLing_Button8 : Show()
	elseif DataPool:Lua_GetUpdateTipsFlag( 2 ) == 0 then
		Fuli_ZhanLing_Button8 : Hide()
	end

	if DataPool:Lua_IsRedPointInUIShow( 41 ) == 1 then
		Fuli_ZhanLing_Button1tips : Show()
	elseif DataPool:Lua_IsRedPointInUIShow( 41 ) == 0 then
		Fuli_ZhanLing_Button1tips : Hide()
	end

	if DataPool:Lua_IsRedPointInUIShow( 40 ) == 1 then
		Fuli_ZhanLing_Button2tips : Show()
	elseif DataPool:Lua_IsRedPointInUIShow( 40 ) == 0 then
		Fuli_ZhanLing_Button2tips : Hide()
	end

	if DataPool:Lua_IsRedPointInUIShow( 39 ) == 1 then
		if nCharCreateDate ~= -1 and ( nCharCreateDate < CreateDate ) or ( g_bIsNewServerGiftsForLevelUpValid == 1 or g_bIsNewServerGiftsForLevelUpValid == 1)then
			DataPool:Lua_SetRedPointInUIShow(39, 0)
			Fuli_ZhanLing_Button3tips : Hide()
		else
			Fuli_ZhanLing_Button3tips : Show()
		end
	elseif DataPool:Lua_IsRedPointInUIShow( 39 ) == 0 then
		Fuli_ZhanLing_Button3tips : Hide()
	end

	if DataPool:Lua_GetDailySeckillFlag() == 1 then
		Fuli_ZhanLing_Button5tips : Show()
	else
		Fuli_ZhanLing_Button5tips : Hide()
	end


	
	-- ¸£Àû ÀÛ³ä 
	if DataPool:Lua_GetUpdateTipsFlag( 4 ) == 1 then
		Fuli_ZhanLing_Button9tips : Show()
	elseif DataPool:Lua_GetUpdateTipsFlag( 4 ) == 0 then
		Fuli_ZhanLing_Button9tips : Hide()
	end

	if DataPool:Lua_GetUpdateTipsFlag( 5 ) == 1 then
		Fuli_ZhanLing_Button10tips : Show()
	elseif DataPool:Lua_GetUpdateTipsFlag( 5 ) == 0 then
		Fuli_ZhanLing_Button10tips : Hide()
	end
	

end

function Fuli_ZhanLing_ClearRewardList()
	for i = 1, table.getn(g_Fuli_ZhanLing_ActionBtn) do 
		if g_Fuli_ZhanLing_ActionBtn[i] ~= nil then
			g_Fuli_ZhanLing_ActionBtn[i]:SetActionItem(-1)
			g_Fuli_ZhanLing_ActionBtn[i] = nil
		end
	end
	Fuli_ZhanLing_UpFrame_RewardList:Clear()	
end

function Fuli_ZhanLing_OnHide()
	Fuli_ZhanLing_ClearRewardList()
end

function Fuli_ZhanLing_OnClose()
	this:Hide()
end


function Fuli_ZhanLing_CloseClicked()
	Fuli_ZhanLing_OnClose()
end

function Fuli_ZhanLing_OnResetPos()
	Fuli_ZhanLing_Frame:SetProperty("UnifiedPosition", g_Fuli_ZhanLing_Frame_UnifiedPosition)
end

function Fuli_ZhanLing_OnSetLastPos()
	local SelfFuliUnionIPos = Variable:GetVariable("SelfFuliUIPos")
	if( SelfFuliUnionIPos ~= nil) then
		Fuli_ZhanLing_Frame:SetProperty("UnifiedPosition", SelfFuliUnionIPos )
	end
end

function Fuli_ZhanLing_GetBitTable(nOct)
	local BitTable = {}
	local oct = nOct
	for i = 1 , g_MAX_LEVEL do
		BitTable[i] = math.mod(oct , 2)
		oct = math.floor(oct / 2)
	end
	return BitTable
end

function Fuli_ZhanLing_GetMonthLeftDays(nTime)
	local days = math.mod(nTime , 100)
	nTime = math.floor(nTime / 100)
	local month = math.mod(nTime , 100)
	local year = math.floor(nTime / 100)
	if days < 1 or days >31 or month < 1 or month > 12 then
		return 0
	end
	if 4 == month or 6 == month or 9 == month or 11 == month  then
		return (30 - days + 1)
	elseif 2 == month then
		if ( 0 == math.mod(year , 4) and 0 ~= math.mod(year,100) ) or 0 == math.mod(year , 400) then
			--ÈòÄê
			return (29 - days + 1)
		else
			return (28 - days + 1)
		end
	else
		return (31 - days + 1)
	end

	return 0
end

--------------ÆäËûÒ³Ãæ------------
function Fuli_ZhanLing_Button1_Click()
	OpenMonthlySign(1)
	Variable:SetVariable("SelfFuliUIPos", Fuli_ZhanLing_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_ZhanLing_Button2_Click()
	local nLevel = Player:GetLevel();
	if ( nLevel < 15 ) then
		PushDebugMessage("#{FLRK_160608_10}")
		return
	end

	OpenStrongRoadDiaoWen(1)

	Variable:SetVariable("SelfFuliUIPos", Fuli_ZhanLing_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_ZhanLing_Button3_Click()
	OpenQianKunDai(1)
	Variable:SetVariable("SelfFuliUIPos", Fuli_ZhanLing_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_ZhanLing_Button4_Click()
	
end

function Fuli_ZhanLing_Button5_Click()
	local nLevel = Player:GetLevel();
	if ( nLevel < 60 ) then
		PushDebugMessage("#{JFRW_170217_4}")
		return
	end
	
	--Clear_XSCRIPT()
	--	Set_XSCRIPT_Function_Name("OpenDailyFuBen")
	--	Set_XSCRIPT_ScriptID(892428)
	--	Set_XSCRIPT_Parameter(0,0);
	--	Set_XSCRIPT_ParamCount(1)
	--Send_XSCRIPT()
	
	OpenZhaoHui(1)
	
	Variable:SetVariable("SelfFuliUIPos", Fuli_ZhanLing_Frame:GetProperty("UnifiedPosition"), 1)
end



function Fuli_ZhanLing_Button7_Click()
	local nLevel = Player:GetLevel();
	if ( nLevel < 15 ) then
		PushDebugMessage("#{MRLB_170623_03}")
		return
	end 
	Variable:SetVariable("SelfFuliUIPos", Fuli_ZhanLing_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_ZhanLing_Button8_Click()
	OpenHuiGui(1)
	Variable:SetVariable("SelfFuliUIPos", Fuli_ZhanLing_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_ZhanLing_Button9_Click()
	OpenSuperSaveUp(1)
	Variable:SetVariable("SelfFuliUIPos", Fuli_ZhanLing_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_ZhanLing_Button10_Click()
end
----------------------------------
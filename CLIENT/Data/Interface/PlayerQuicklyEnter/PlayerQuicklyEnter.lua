-- mau l© công nång nh§p kh¦u   dujm
-----------------------------------------------------------------------------
--Notice
--hµ khách ðoan tiªp l¶i
--Lua_IsShowQuickEnterPointTip, Lua_ShowQuickEnterPointTip     ðµng thái ti¬u ði¬m ðö hi¬n ¦n
--Lua_IsShowQuickEnterPointFresh, Lua_ShowQuickEnterPointFresh ðµng thái di ðµng tipshi¬n ¦n
--Lua_IsShowQuickEnter, Lua_ShowQuickEnter                     ðµng thái buttonhi¬n ¦n ! ! ! Này cam ch¸u là bi¬u hi®n Ðích, chï có · hoÕt ðµng th¶i gian nµi, có nhu c¥u ðµng thái che d¤u công nång tài hoa dùng, b¢ng không không c¥n thuyên chuy¬n
--phøc vø khí tiªp l¶i
--LuaFnUpdateQuickEnter 		Buttonhi¬n ¦n
--LuaFnUpdateQuickEnterTips 	Ði¬m ðö hi¬n ¦n
--LuaFnUpdateQuickEnterFresh 	Di ðµng tipshi¬n ¦n

--bi¬u ðµng thái duy trì nhi«u âu gian di ðµng tips(hàm di ðµng tipshi¬n ¦n khi dài), nhi«u âu gian tips; Duy trì ca c¤p, 89ca c¤p  ð£c thù phøc vø khí ðµng thái hi¬n ¦n cùng tipsch¶ cùng v¾i Tserverhi¬n ¦n cùng không c¥n ði«u khi¬n tñ ðµng.
--gia tång Tân công nång c¥n làm cái gì?
--trình tñ chï c¥n ·  PlayerQuicklyEnter_Clicked hàm s¯ trung bi¬u hi®n clicksñ ki®n có th¬, th¶i gian cùng c¤p b§c không c¥n phán ðoán, di ðµng tips, cái nút tipsð«u là xÑng bi¬u thñc hi®n, nªu là ð« c§p ca c¤p bi¬u công nång t¡c c¥n cho biªt, báo cho bày ra ca c¤p ID.
--nªu có bi¬u không th¬ thñc hi®n ðích tình hu¯ng, nhß v§y · PlayerQuicklyEnter_Update_Self thñc hi®n có th¬, chú ý không c¥n · update_selfhàm s¯ lý thuyên chuy¬n m£t trên hµ khách ðoan tiªp l¶i hàm s¯, hµi tÕo thành tØ tu¥n hoàn.
--Clicksñ ki®n indexVi bi¬u trung ID(IDcûng là XMLvån ki®n lý kh±ng ki®n h§u t¯) 
--bi¬u IDkhông c¥n liên tøc, møc ðích là duy trì công nång trß¾c sau thßþng ngoÕi võng ðích tình hu¯ng.
--s¯ li®u ð¸nh nghîa t§n lñc ð£t · g_huodongtrung, b·i vì ðªn tiªp sau ð¸nh nghîa h½n luahµi báo sai.
-----------------------------------------------------------------------------
local playerQuicklyEnterUI          = {}	-- UI??
local playerQuicklyEnterAnimateBtn  = {}	-- ?????? 
local g_RedPoint                    = {}

local BkSize = {
	[1] = {39.4,47},	-- 1024x768?????frame??
	[2] = {51,61},	    -- ?1024x768??????frame??
} 
local ArraySize = {
	[1] = {19.5,42},--{15.4,33.1},  -- 1024x768?????frame??
	[2] = {19.5,42},--{20,43},  -- ?1024x768??????frame??
}

local nChangeSceneCount = 0
local nChangeSceneCheck = 0
local g_nScreenWidthLimit = 1024 
local g_nButtonCount = 0
local g_bIsFlex = 0 
local g_FlexTips = {} 
local g_nScreenWidth =0
local g_nScreenHeight = 0 
local g_HuoDong = {
	--ð¥y nåm Khánh
	[1] = {		
		--tØ công nång  tØ ði®n t£ng anh hào  
		g_ZiDianLottery_Ctrl = {}, 			--????
		g_ZiDianLottery_IsStart = 0,
		g_ZiDianLottery_DownTick = 0,
		g_ZiDianLottery_IsShowTick = 0,
		g_ZiDianLottery_UpdateDownTick = 0,
		g_ZiDianLottery_FloatTips = 0,
		g_ZiDianLottery_Limit = 0,
	}, 
	--ðánh d¤u phúc lþi
	[2] = {		
		nCharCreateDate = 0,				-- ??????
		g_bIsNewServerGiftsForLevelUpValid = 0,
		g_bIsNewServerGiftsForLevelUpValid_2023 = 0,
	},
	--tú tràng
	[3] = 
	{ 
		g_xiuchang_ask_server = 0,
		g_xiuchang_ask_serverret = 0,
		g_show_tip = 0,
		g_show_tip2 = 0,
		g_xiuchang_huodong_tips = 0,
		g_zbszhibo_2016_play = 0,
		g_zbszhibo_2016_timerID = 0,
		g_MonthlySign_Tips = 0,
		g_show_tip3_1 = 0,
		g_show_tip3_2 = 0,
		g_show_tip3_timepro = 0,
		g_show_tip4_1 = 0,
		g_show_tip4_2 = 0,
		g_show_tip4_3 = 0,
		g_show_tip4_4 = 0,
		g_show_tip4_5 = 0,
		g_show_tip4_6 = 0,
		g_show_tip4_timepro = 0,
		g_show_tip5_1 = 0,
		g_show_tip5_2 = 0,
		g_show_tip5_3 = 0,
		g_show_tip5_timepro = 0, 
		g_xiuchangtips_data = {},
	},
	[4] ={
		g_YingXiong_Rp = 0,
	},
}
--**********************************
-- PRELOAD
--**********************************
function PlayerQuicklyEnter_PreLoad()
	this:RegisterEvent("PLAYER_ENTERING_WORLD" );	-- ??world
	this:RegisterEvent("UNIT_LEVEL");				-- ??   
	this:RegisterEvent("HIDE_THIS_UI")				-- ????
	this:RegisterEvent("RESET_ALLUI")				-- ??????, ????UI 
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);	-- ??????????
	this:RegisterEvent("UI_COMMAND")				-- ?? 
	this:RegisterEvent("UPDATE_QUICK")				-- ?? 
	this:RegisterEvent("UPDATE_QUICKTIPS")			-- ??
	this:RegisterEvent("UPDATE_QUICKFRESH")			-- freshtips 
	--tinh tr§n
	this:RegisterEvent("YINGXIONG_REDPOINT")
	this:RegisterEvent("XINGZHEN_UPDATE")
	this:RegisterEvent("XINGZHEN_REMOVE_NEW")
	this:RegisterEvent("YINGXIONG_CHANGE")
	this:RegisterEvent("YINGXIONG_UPDATE")
	this:RegisterEvent("BIN_PLAYER_UPDATE_UI")
	this:RegisterEvent("GUISHI_CLUE_UPDATE")
    this:RegisterEvent("UPDATE_MISSION_TRACK");
    this:RegisterEvent("UPDATE_REDPOINT_IN_UI");
    this:RegisterEvent("UPDATE_SERVER_TIME_UI");
end

--**********************************
-- ONLOAD
--**********************************
function PlayerQuicklyEnter_OnLoad()
	--t¤t cä trß¾c trùng trí, nhßng là chï có th¬ ð÷c ðßþc bi¬u trung ph¯i trí hÕng
	local tablecount = GetPlayerQuickEnterCount()
	for i=1,tablecount do
		local ctlname = _G["PlayerQuicklyEnter_Bk"..i]
		if ctlname ~= nil then
			ctlname:Hide()
		end
	end
	--mµt l¥n næa thêm täi kh±ng ki®n, b·i vì Tcùng nguyên phøc thiªt trß¶ng cänh s¨ có biªn hóa
	g_nButtonCount 	= 0 
	local g_Flex	= GetPlayerQuickEnterHide() 

	if type(g_Flex)  ~= "table" then
		return
	end
	
	g_nButtonCount = table.getn(g_Flex)
	-- BK 
	for i=1,g_nButtonCount do
		local nCtlidx = g_Flex[i].ID  

		if g_Flex[i].IsOpen == 0 and _G["PlayerQuicklyEnter_Bk"..nCtlidx] == nil then
			continue;
		end
        playerQuicklyEnterUI[nCtlidx]         =  _G["PlayerQuicklyEnter_Bk"..nCtlidx]
        playerQuicklyEnterAnimateBtn[nCtlidx] =  _G["PlayerQuicklyEnter_Image"..nCtlidx]
		g_RedPoint[nCtlidx] 				  =  _G[string.format("PlayerQuicklyEnter_Image%d_Tips",nCtlidx)]   
		assert(playerQuicklyEnterUI[nCtlidx] ~= nil)
		assert(playerQuicklyEnterAnimateBtn[nCtlidx] ~= nil)
		assert(g_RedPoint[nCtlidx] ~= nil) 
		playerQuicklyEnterUI[nCtlidx]:Hide()
	end  
	
	--tØ ði®n t£ng anh hào
	g_HuoDong[1].g_ZiDianLottery_Ctrl = {
		m_DownTickWatch = PlayerQuicklyEnter_Image5_Time_Text, 
		m_DownTickText = PlayerQuicklyEnter_Image5_Text, 
	}
end

--**********************************
-- ONEvent
--**********************************
function PlayerQuicklyEnter_OnEvent( event )
 
	-- c¡t trß¶ng cänh ð£c thù xØ lý
	if ( event == "PLAYER_ENTERING_WORLD" ) then
		PlayerQuicklyEnter_OnLoad()
		-- giäi quyªt cái nút thiªt trß¶ng cänh lóe ra v¤n ð«
		nChangeSceneCount = nChangeSceneCount + 1
		if ( nChangeSceneCount <= 1 ) then
			g_bIsFlex = 0  
			PlayerQuicklyEnter_UpdateUI()
		end
	elseif ( event == "HIDE_THIS_UI" ) then
		if this:IsVisible() then
			this:Hide() 
		end 
	elseif ( event == "RESET_ALLUI" ) then 
		--CloseFreshManGuide_PlayerQuick()  
		-- ðóng cØa t¤t cä cái nút lóe ra
		for	i = 1, table.getn( g_RedPoint ) do
			g_RedPoint[i]:Hide()
		end 
		this:Hide() 
	elseif event == "UNIT_LEVEL" then  
		PlayerQuicklyEnter_UpdateUI()
	elseif event == "UPDATE_QUICK" then  
		PlayerQuicklyEnter_UpdateUI()
	elseif event == "UPDATE_QUICKTIPS" then 
		PlayerQuicklyEnter_UpdateUI()
	elseif event == "UPDATE_QUICKFRESH" then 
		PlayerQuicklyEnter_UpdateUI()
	elseif ( event == "UPDATE_SERVER_TIME_UI" ) then
		PlayerQuicklyEnter_UpdateUI() 
	elseif ( event == "VIEW_RESOLUTION_CHANGED" ) then  
		local xmax, ymax = GetCurClientSize()
		g_nScreenWidth = xmax					--width???????
		g_nScreenHeight = ymax		--height???????
		g_nScreenWidth = math.floor( g_nScreenWidth );
		g_nScreenHeight = math.floor( g_nScreenHeight );
		PlayerQuicklyEnter_UpdateUI() 
	elseif event == "XINGZHEN_UPDATE" or event == "XINGZHEN_REMOVE_NEW" or event == "YINGXIONG_CHANGE" or event == "YINGXIONG_UPDATE" then
		PlayerQuicklyEnter_UpdateXingZhen()
	elseif event == "YINGXIONG_REDPOINT" then 
		if tonumber(arg0)==1 or tonumber(arg1)==1 or tonumber(arg2) == 1 then 
			g_HuoDong[4].g_YingXiong_Rp = 1 
		else  
			g_HuoDong[4].g_YingXiong_Rp = 0
		end
		PlayerQuicklyEnter_UpdateXingZhen()
	elseif event == "UPDATE_REDPOINT_IN_UI" then 
		PlayerQuicklyEnter_Update_MonthSign()   
	end
end
  
--**********************************
-- UIb¯ cøc ð±i m¾i
--**********************************
function PlayerQuicklyEnter_UpdateUI() 
	
	--trß¾c phán ð¸nh mµt chút trò ch½i hay không · chü lßu trình, h½n næa chính mình hay không hæu hi®u
	if(Player:IsVaild() ~= 1 ) then
		return
	end 
	PlayerQuicklyEnter_OnLoad()

	if g_bIsFlex == 1 then
		PlayerQuicklyEnter_Open:Show()
		PlayerQuicklyEnter_Close:Hide()
	else
		PlayerQuicklyEnter_Open:Hide()
		PlayerQuicklyEnter_Close:Show()
	end 

	--Tá Khai cái nút Tips
	PlayerQuicklyEnter_OpenButton_Tips:Hide() 
	

	local g_Flex	= GetPlayerQuickEnterHide()
	if type(g_Flex) ~= "table" then
		return
	end  
	g_nButtonCount = table.getn(g_Flex)

	for i = 1,g_nButtonCount do
		g_FlexTips[i] = ""
	end 
	for index, value in ipairs(g_Flex) do
		local nCtlidx = value.ID 
		if g_bIsFlex == 1 and value.IsOpen == 1 and value.CanHide == 1 and value.FlashOnHide == 1 and Lua_IsShowQuickEnterPointTip(nCtlidx) == 1 and
			value.IsShow == 1 and Lua_IsShowQuickEnter(nCtlidx) == 1 then
			PlayerQuicklyEnter_OpenButton_Tips:Show() 
			if value.TipsOnHide == 1 and value.TipsPriority > 0 then
				g_FlexTips[value.TipsPriority] = value.HideTipsStr
			end 
		end
	end 
	local OpenTips = "" 
	for i = 1,g_nButtonCount do
		if g_FlexTips[i] ~= "" then
			OpenTips = OpenTips..g_FlexTips[i]
			break
		end
	end 

	if string.len(OpenTips) <= 0 then
		OpenTips = "#{YCAN_150114_2}"
	end

	PlayerQuicklyEnter_OpenButton:SetToolTip(OpenTips) 

	--thiªt trí các công nång t÷a ðµ
	PlayerQuicklyEnter_UpdateUIPos()
	
	--nªu bi¬u chßa ðü, nhß v§y · tñ ð¸nh nghîa trung tång thêm
	PlayerQuicklyEnter_Update_Self()
	
	if g_nButtonCount > 0 then
		this:Show();
	end
	
end
 
--**********************************
-- UIv¸ trí
--**********************************
function PlayerQuicklyEnter_UpdateUIPos() 
	PlayerQuicklyEnter_OnLoad()
	
	local g_Flex	= GetPlayerQuickEnterHide()
	if type(g_Flex) ~= "table" then
		return
	end  

	g_nButtonCount = table.getn(g_Flex)
	local nNextIndex = g_nButtonCount 
	--local nSizeIndex = 1
	--if ( g_nScreenWidth <= g_nScreenWidthLimit ) then
		--nSizeIndex = 1
	--else
		--nSizeIndex = 2
	--end
	local nSizeIndex = 2
	-- local nMinimapWidth
	-- if 1 == SystemSetup:IsClassic() then
    	-- nMinimapWidth = 251
    -- else
    	nMinimapWidth = 278
    -- end

	-- Frame
	PlayerQuicklyEnter_Frame:SetProperty( "UnifiedPosition", "{{1.000000, "..tostring(-1 * ( nNextIndex + 1 ) * BkSize[nSizeIndex][1] - nMinimapWidth).."},{0.000000,3}}" )
	PlayerQuicklyEnter_Frame:SetProperty( "AbsoluteSize", "w:"..( nNextIndex + 1 ) * BkSize[nSizeIndex][1].." h:"..BkSize[nSizeIndex][2].."" )

	PlayerQuicklyEnter_Open:SetProperty( "UnifiedPosition", "{{0.000000,"..nNextIndex * BkSize[nSizeIndex][1].."},{0.000000,0}}" )
	PlayerQuicklyEnter_Open:SetProperty( "UnifiedSize", "{{0.000000,"..BkSize[nSizeIndex][1].."},{0.000000,"..BkSize[nSizeIndex][2].."}}" )
	PlayerQuicklyEnter_OpenButton:SetProperty( "UnifiedSize", "{{0.000000,"..BkSize[nSizeIndex][1].."},{0.000000,"..BkSize[nSizeIndex][2].."}}" )
	PlayerQuicklyEnter_Close:SetProperty( "UnifiedPosition", "{{0.000000,"..nNextIndex * BkSize[nSizeIndex][1].."},{0.000000,0}}" )
	PlayerQuicklyEnter_Close:SetProperty( "UnifiedSize", "{{0.000000,"..BkSize[nSizeIndex][1].."},{0.000000,"..BkSize[nSizeIndex][2].."}}" )
	PlayerQuicklyEnter_CloseButton:SetProperty( "UnifiedSize", "{{0.000000,"..BkSize[nSizeIndex][1].."},{0.000000,"..BkSize[nSizeIndex][2].."}}" )

	
	for i = 1, g_nButtonCount do
		local nCtlidx = g_Flex[i].ID 
		if g_Flex[i].IsOpen == 0 then
			if playerQuicklyEnterUI[nCtlidx] ~= nil then
				playerQuicklyEnterUI[nCtlidx]:Hide()
			end
			continue
		end 
		
		local isshow = 	g_Flex[i].IsShow	
		local IsShowQuickEnter =  Lua_IsShowQuickEnter(nCtlidx) 
		--kh±ng ki®n hi¬n ¦n
		if g_Flex[i].IsShow == 1 and (g_bIsFlex == 0 or (g_bIsFlex == 1 and (g_Flex[i].CanHide == 0))) and Lua_IsShowQuickEnter(nCtlidx) == 1 then
			nNextIndex = nNextIndex - 1
			-- BK
			playerQuicklyEnterUI[nCtlidx]:Show()
			local fx, fy = this:GetChildOffset("PlayerQuicklyEnter_Bk"..nCtlidx); 
			-- Lua_SetQuickEnterOffSet(nCtlidx, fx + 12, fy + 45)
			playerQuicklyEnterUI[nCtlidx]:SetProperty( "UnifiedPosition", "{{0.000000,"..nNextIndex * BkSize[nSizeIndex][1].."},{0.000000,0}}" )
			playerQuicklyEnterUI[nCtlidx]:SetProperty( "UnifiedSize", "{{0.000000,"..BkSize[nSizeIndex][1].."},{0.000000,"..BkSize[nSizeIndex][2].."}}" )
			
			-- Image
			playerQuicklyEnterAnimateBtn[nCtlidx]:SetProperty( "UnifiedSize", "{{0.000000,"..BkSize[nSizeIndex][1].."},{0.000000,"..BkSize[nSizeIndex][2].."}}" )
			playerQuicklyEnterAnimateBtn[nCtlidx]:SetToolTip(g_Flex[i].TipsStr) 
			
		else
			playerQuicklyEnterUI[nCtlidx]:Hide()
		end  
		--ði¬m ðö hi¬n ¦n
		if Lua_IsShowQuickEnterPointTip(nCtlidx) >= 1 and playerQuicklyEnterUI[nCtlidx]:IsVisible() then
			g_RedPoint[nCtlidx]:Show()
		elseif Lua_IsShowQuickEnterPointTip(nCtlidx) == 0 then
			g_RedPoint[nCtlidx]:Hide()
		end  
		--freshhi¬n ¦n
		if Lua_IsShowQuickEnterPointFresh(nCtlidx) >= 1 and playerQuicklyEnterUI[nCtlidx]:IsVisible() then  
			local fx, fy = this:GetChildOffset("PlayerQuicklyEnter_Bk"..nCtlidx);  
			if g_Flex[i].FreshFlash > 0 then 
				OpenFreshManGuide_PlayerQuick( 3, nCtlidx, fx + 12, fy + 45, "PlayerQuicklyEnter", "northeast" );
			end			
			Lua_ShowQuickEnterPointFresh(nCtlidx, 0)
		end 

	end	 
end 

function PlayerQuicklyEnter_Open_Clicked()
	g_bIsFlex = 0 
	PushEvent( "CLOSE_FRESHMAN_GUIDE_PLAYERQUICK" );
	PlayerQuicklyEnter_UpdateUI()  --??????????
end

function PlayerQuicklyEnter_Close_Clicked() 
	g_bIsFlex = 1
	PushEvent( "CLOSE_FRESHMAN_GUIDE_PLAYERQUICK" );
	PlayerQuicklyEnter_UpdateUI()  
end


--nªu có c¥n tñ ð¸nh nghîa näy sinh cái m¾i ð¸a phß½ng
function PlayerQuicklyEnter_Update_Self()
	PlayerQuicklyEnter_GuiShiButtonRedPoint()

	-- gia thì gi¶ trñc tiªp
	PlayerQuicklyEnter_JNHZHIBOMouseEnter()
	-- gia thì gi¶ trñc tiªp
	PlayerQuicklyEnter_Update_ActivityShedule()
end

--**********************************
-- cái nút sñ ki®n
--**********************************
function PlayerQuicklyEnter_Clicked( nIndex )

	local nChk = PlayerQuickEnterClickCheck(nIndex)
	if  nChk == nil or nChk == 0 then
		PlayerQuicklyEnter_UpdateUI()
		return
	end	
	--hoÕt ðµng nh§t trình
	if ( nIndex == 1 ) then 
		PlayerQuicklyEnter_ActivityShedule() 
	--vipð£c quy«n
	elseif( nIndex == 2) then
		PlayerQuicklyEnter_VIP()
	--võ lâm phong vân løc
	elseif( nIndex == 3) then
		PlayerQuicklyEnter_VIP()
	--càn quét
	elseif( nIndex == 4) then
		PlayerQuicklyEnter_OpenSecKillBox()
	--ð¥y nåm Khánh
	elseif( nIndex == 5) then
		PlayerQuicklyEnter_OpenSecKillBox()
	--Tân phøc sung sß¾ng nguy®t
	elseif( nIndex == 6) then
		PlayerQuicklyEnter_OpenXinFuYue() 
	--ðánh d¤u phúc lþi
	elseif( nIndex == 7) then
		PlayerQuicklyEnter_OpenQianDaoFuLi()
	elseif( nIndex == 8) then
		PlayerQuicklyEnter_OpenQianDaoFuLi()
	--tú tràng trñc tiªp
	-- elseif( nIndex == 9) then
	-- 	PlayerQuicklyEnter_OpenXiuchang()
	--chín chín tiêu hàn
	elseif( nIndex == 10) then
		PlayerQuicklyEnter_OpenJiuJiuXiaoHan()
	--thanh lß½ng giæa hè
	elseif( nIndex == 11) then
		PlayerQuicklyEnter_OpenJiuJiuXiaoHan_Summer()
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "AddYongYanLog" )
			Set_XSCRIPT_ScriptID( 892473)
			Set_XSCRIPT_Parameter( 0, 4 )
			Set_XSCRIPT_ParamCount( 1 )
		Send_XSCRIPT()
	--ngày hµi hoÕt ðµng
	elseif( nIndex == 12) then
		PlayerQuicklyEnter_OpenJieRiHuoDong()
	--hÕ tân xuân
	elseif( nIndex == 13) then
		PlayerQuicklyEnter_OpenHeXinChun()
	--cäm ½n l­ tr×u thß·ng
	elseif( nIndex == 14) then
		PlayerQuicklyEnter_OpenThanks()
	--cäm ½n l­ tr×u thß·ng
	elseif( nIndex == 15) then
		PlayerQuicklyEnter_OpenSpringGuideMission()
	--cäm ½n l­ tr×u thß·ng
	elseif ( nIndex == 16) then
		PlayerQuicklyEnter_OpenDuanWu()	
	--ðêm th¤t t¸ch chïnh hþp m£t biên
	elseif ( nIndex == 17) then
		PlayerQuicklyEnter_OpenQiXi()	
	--Trung thu chïnh hþp m£t biên
	elseif ( nIndex == 18) then
		PlayerQuicklyEnter_OpenZhongQiu()	
	--qu¯c khánh chïnh hþp m£t biên
	elseif ( nIndex == 19) then
		PlayerQuicklyEnter_Open2019National()	
	--kªt các hÕ ð°ng hành
	elseif ( nIndex == 20) then
		PlayerQuicklyEnter_OpenJiebanHuiliu()	
	--quÖ th¸
	elseif ( nIndex == 21) then
		PlayerQuicklyEnter_OpenGuiShi()
	--gia thì gi¶ trñc tiªp
	elseif ( nIndex == 22) then
		PlayerQuicklyEnter_OpenJNHZB()	
	--vô tñ phä
	elseif ( nIndex == 23) then
        PlayerQuicklyEnter_OpenXingZhen() 
	--tây qua l­
	elseif ( nIndex == 24) then 
		PlayerQuicklyEnter_OpenXiGuaJie()	
	--Kim phong quý
	elseif ( nIndex == 25) then  
		PlayerQuicklyEnter_Open2020JinFeng()
	--quÏnh trân các
	elseif ( nIndex == 26) then   
		PlayerQuicklyEnter_LaShouShop()
	--Song sáng chïnh hþp
	elseif ( nIndex == 27) then   
		PlayerQuicklyEnter_ShuangDanCliked()
	--tªt âm l¸ch dñ nhi®t
	elseif ( nIndex == 28) then    
		PlayerQuicklyEnter_Open2021SpringWarmUp()
	--ngày cüa hoa dñ nhi®t
	elseif ( nIndex == 29) then
		PlayerQuicklyEnter_HZJCliked()
	--tuy®t tình c¯c ðªn ðÞ
	elseif ( nIndex == 30) then
		PlayerQuicklyEnter_GuanHuaiJueQingGuCliked() 
	--ngày cüa hoa chïnh hþp
	elseif ( nIndex == 31) then 
		PlayerQuicklyEnter_HuaZhaoJieCliked()
	--ð¥y nåm dñ nhi®t ðánh d¤u
	elseif ( nIndex == 32) then 
		PlayerQuicklyEnter_ZNSignCliked()
	--tiªt t¤u phøc
	elseif ( nIndex == 33) then 
		PlayerQuicklyEnter_TeSeServerCliked()
	--tiªt thanh minh tr×u thß·ng 2022
	elseif ( nIndex == 34) then 
		PlayerQuicklyEnter_Open2019Qingming()
	--phong du® thanh hà
	elseif ( nIndex == 35) then 
		PlayerQuicklyEnter_ChildrensDayMainCliked()
	--tân thü Chiªn l®nh
	elseif ( nIndex == 36) then 
		PlayerQuicklyEnter_XinShouZhanLingCliked()
	--bäy ngày ðánh d¤u
	elseif ( nIndex == 37) then 
		PlayerQuicklyEnter_7DaysSignCliked()
	--nhi«u loÕi hoa hµi yªu
	elseif ( nIndex == 38) then 
		PlayerQuicklyEnter_202208FGHYCliked()
	--Tân thiên ngoÕi hoÕt ðµng chïnh hþp
	elseif ( nIndex == 39) then 
		PlayerQuicklyEnter_NewTianWaiCliked()
	--Tân thiên ngoÕi dñ nhi®t
	elseif ( nIndex == 40) then 
		PlayerQuicklyEnter_2022Q3NewTWYRCliked()	
	--tình nhân l­
	elseif ( nIndex == 41) then 
		PlayerQuicklyEnter_2023ValentineCliked()
	--xuân phong t£ng ¤m	
	elseif ( nIndex == 42) then 
		PlayerQuicklyEnter_JJXHSpringCliked()	
	--Tân phøc chïnh hþp
	elseif ( nIndex == 43) then 
		PlayerQuicklyEnter_XinFuZhengHeCliked()
	--bang hµi sinh ðµng
	elseif ( nIndex == 44) then 
		PlayerQuicklyEnter_BangHuiHuoYueCliked()
	--cây m½ chØ rßþu
	elseif ( nIndex == 45) then
		PlayerQuicklyEnter_QingMeiZhuJiuCliked()
	--b¸ vong løc
	elseif ( nIndex == 46) then
		Lua_OpenMemo()
	--ð¥y nåm ôm ¤p tình cäm nhi®m vø
	elseif ( nIndex == 47) then
		PlayerQuicklyEnter_2023Anniversary_Cliked()
	elseif ( nIndex == 48) then
		PlayerQuicklyEnter_2023ShengJingFanHui_Cliked()
	elseif (nIndex == 49) then
		-- thành Chiªn thß·ng cho thång c¤p
		PlayerQuicklyEnter_ChengZhanJiangLiShengJi_Cliked()
	elseif ( nIndex == 50) then--??????
		PlayerQuicklyEnter_ZongMenYuRe_Cliked()
	elseif (nIndex == 51) then
		PlayerQuicklyEnter_ZongMenActivity_Cliked()
	elseif (nIndex == 52) then
		PlayerQuicklyEnter_QuanMin8Xing_Cliked()
	elseif (nIndex == 53) then
		PlayerQuicklyEnter_2023XiGuaShop_Cliked()
	elseif (nIndex == 54) then
		PlayerQuicklyEnter_New_Monthcard_Cliked()
	elseif (nIndex == 55) then
		PlayerQuicklyEnter_WinterShop_Cliked()
	--2024 ð¥y nåm Khánh dñ nhi®t hoÕt ðµng thiªt kª
	elseif (nIndex == 56) then
		PlayerQuicklyEnter_2024ZNQYR_Cliked()		
	elseif (nIndex == 57) then	
		--mÕnh mi®ng dñ nhi®t
		PlayerQuicklyEnter_24Q2DHXY_YURE_Cliked()		
	elseif (nIndex == 58) then
		PlayerQuicklyEnter_2024PreActivity_Cliked()
	elseif (nIndex == 59) then--24Q2??????
		PlayerQuicklyEnter_24Q2DHXY_Cliked()	
	elseif (nIndex == 60) then
		PlayerQuicklyEnter_ShuangYe_Cliked()
	elseif (nIndex == 61) then
		PlayerQuicklyEnter_SBHZ_Cliked()
	elseif (nIndex == 62) then
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenUI")
		Set_XSCRIPT_ScriptID(999391)
		Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()
	elseif (nIndex == 63) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OpenDailyShop")
			Set_XSCRIPT_ScriptID(999360)
			Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()
	elseif (nIndex == 64) then-- 2024Q3??????
		PlayerQuicklyEnter_24Q3WenHuo_Cliked()
	elseif (nIndex == 65) then
		PlayerQuicklyEnter_ForceLevel_Click()
	elseif (nIndex == 66) then -- 2024Q4?????
		PlayerQuicklyEnter_BingXueJie_Yr_Click()
	elseif (nIndex == 67) then -- 2024Q4?????
		PlayerQuicklyEnter_BingXueJie_Guide_Click()
	elseif (nIndex == 68) then -- ?????????
		PlayerQuicklyEnter_FaceAuth_FangChengMi_Click()
	elseif (nIndex == 69) then -- ????
		PlayerQuicklyEnter_DongJiChouJiang_Click()
	elseif (nIndex == 70) then -- ???
		PlayerQuicklyEnter_NewServerHongBao_Click()
	elseif (nIndex == 71) then -- ???
		PlayerQuicklyEnter_XiaKeXing_Click()
	elseif (nIndex == 72) then --2025???????
		PlayerQuicklyEnter_2025ZNQYR_Click()		
	elseif (nIndex == 73) then
		PlayerQuicklyEnter_DaFuWeng_Click()
	elseif (nIndex == 74) then --2025????
		PlayerQuicklyEnter_2025ZNSZ_Click()	
	else
		return
	end
end

function PlayerQuicklyEnter_ActivityShedule()
	-- Tá Khai UI
	OpenTodayCampaignList();
end

--**********************************
-- Tá Khai VIPð£c quy«n
--**********************************
function PlayerQuicklyEnter_VIP() 

	-- Ð¸a Phü không th¬ ðánh khai
	
	PushEvent("UI_COMMAND",1000000017,1)
	-- VIPc¤p b§c
	-- local vipLevel = DataPool:GetAccVipLevel();
	-- if ( vipLevel >= 1 ) then 
		-- --Tá Khai Shop
		-- PushEvent( "OPEN_VIP_SHOP", vipLevel, 1 );
	-- elseif ( vipLevel == 0 ) then 
		-- local bReAsk = DataPool:SendAskVipInfoMsg();
		-- if bReAsk == nil or bReAsk == 0 then
			-- -- Tá Khai dçn ðß¶ng m£t biên
			-- PushEvent( "OPEN_VIP_NEXTLEVEL" );
		-- end
		-- return
	-- end  
end

--**********************************
-- Tá Khai võ lâm phong vân løc
--**********************************
function PlayerQuicklyEnter_WuLinFengYunLu()

	-- Tá Khai UI
	local menpai = Player : GetData( "MEMPAI" );		--??????ID
	if ( menpai < 0 or menpai > 15 or menpai == 9 ) then--menpai15 mptodo
		PushDebugMessage( "#{JDZY_120806_875}" );
		return
	end
	Lua_ToggleFengyunlu();
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnClientBnClicked" );	-- ????
		Set_XSCRIPT_ScriptID( 290099 )						-- ??ID
		Set_XSCRIPT_ParamCount( 0 )							-- ????
	Send_XSCRIPT()

end

--**********************************
-- Tá Khai bän sao càn quét næu
--**********************************
function PlayerQuicklyEnter_OpenSecKillBox()

	if ( IsWindowShow( "SweepAll" ) ) then
		CloseWindow( "SweepAll", true );
		return
	end 
	-- Tá Khai UI
	OpenSecKillList();
end

--**********************************
-- ð¥y nåm Khánh UI
--**********************************
function PlayerQuicklyEnter_UpdateZhounianqing() 

	if 1~=1 and g_HuoDong[1].g_ZiDianLottery_UpdateDownTick == 1 then
		g_HuoDong[1].g_ZiDianLottery_UpdateDownTick = 0
		g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickText:Show()
		g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickWatch:Hide();
		if g_HuoDong[1].g_ZiDianLottery_IsStart == 0 then	--???
			--g_ZiDianLottery_Ctrl.m_DownTickText:SetText("#{ZDZYH_151012_27}");
			g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickText:Hide();
			g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickWatch:Hide();
		elseif g_HuoDong[1].g_ZiDianLottery_IsStart == 1 then	--????
			g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickWatch:Show();
			g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickText:Hide();
			g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickWatch:Hide(); --SetProperty("Timer",tostring(g_HuoDong[1].g_ZiDianLottery_DownTick));
		elseif g_HuoDong[1].g_ZiDianLottery_IsStart == 2 then	--?????
			if g_HuoDong[1].g_ZiDianLottery_DownTick >= g_HuoDong[1].g_ZiDianLottery_Limit then	--???
				g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickText:SetText( "#{ZDZYH_151012_29}");
			else	--???
				g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickText:SetText( "#{ZDZYH_151012_28}");
			end
		elseif g_HuoDong[1].g_ZiDianLottery_IsStart == 3 then	--??? 
			g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickText:Hide();
			g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickWatch:Hide();
		end
	end

	if g_HuoDong[1].g_ZiDianLottery_IsShowTick == 0 then
		g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickText:Hide();
		g_HuoDong[1].g_ZiDianLottery_Ctrl.m_DownTickWatch:Hide();
	end
end

--**********************************
-- Tá Khai ð¥y nåm Khánh m£t biên
--**********************************
function PlayerQuicklyEnter_OpenZhounianqing( nIndex )
	if(IsWindowShow("Anniversary")) then
		CloseWindow("Anniversary", true)
	end
	if(IsWindowShow("Anniversary")) then
		CloseWindow("Anniversary", true)
	end
	local level = Player:GetData("LEVEL");
	if level < 30 then
		PushDebugMessage("#{SEZN_190326_8}");
		return;
	end
	PushEvent( "OPEN_ANNIVERSARY_BEFORE" )
end

--**********************************
-- Tá Khai Tân phøc sung sß¾ng nguy®t
--**********************************
function PlayerQuicklyEnter_OpenXinFuYue( )
	if(IsWindowShow("ServerNew")) then
		CloseWindow("ServerNew", true)
		return
	end

	--· Kphøc không hi®n th¸ Tân phøc sung sß¾ng nguy®t m£t biên
	if KVKInterface:IsInKVKServer() == 1 then
		PushDebugMessage("#{XFHD_140919_16}")
		return
	end

	--· Tphøc cûng không bi¬u hi®n Tân phøc sung sß¾ng nguy®t m£t biên
	if IsInTServer() == 1 then
		PushDebugMessage("#{XFHD_140919_17}")
		return
	end
	-- Tá Khai dçn ðß¶ng m£t biên
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnOpenXinFuHuanLeYue" )
		Set_XSCRIPT_ScriptID( 890933 )
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--**********************************
-- ðánh d¤u phúc lþi Tá Khai
--**********************************
function PlayerQuicklyEnter_OpenQianDaoFuLi()

	--nªu m£t biên Tá Khai  li«n ðóng cØa m£t biên
	if(IsWindowShow("Fuli_MonthlySign")) then
		CloseWindow("Fuli_MonthlySign", true);
		return
	end

	if(IsWindowShow("Fuli_QiankunBag")) then
		CloseWindow("Fuli_QiankunBag", true);
		return
	end

	if(IsWindowShow("Fuli_StrongRoad_DiaoWen")) then
		CloseWindow("Fuli_StrongRoad_DiaoWen", true);
		return
	end

	if(IsWindowShow("MonthlySignSP")) then
		CloseWindow("MonthlySignSP", true);
		return
	end

	if(IsWindowShow("StrongRoadSP_DiaoWen")) then
		CloseWindow("StrongRoadSP_DiaoWen", true);
		return
	end

	if(IsWindowShow("QiankunBagSP")) then
		CloseWindow("QiankunBagSP", true);
		return
	end

	if(IsWindowShow("Fuli_Dailyburden")) then
		CloseWindow("Fuli_Dailyburden", true);
		return
	end

	if(IsWindowShow("DailyburdenSP")) then
		CloseWindow("DailyburdenSP", true);
		return
	end

	if(IsWindowShow("Fuli_ZhanLing")) then
		CloseWindow("Fuli_ZhanLing", true);
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("Opqiandao")
		Set_XSCRIPT_ScriptID(891106)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	
	-- local curDay = tonumber(DataPool:GetServerDayTime());
	-- -- c¤p b§c
	-- local nLevel = Player:GetLevel();
	-- if ( nLevel < 15 ) then
		-- --Tá Khai thång c¤p m£t biên
		-- if ( g_HuoDong[2].nCharCreateDate < 904691712 ) or (g_HuoDong[2].g_bIsNewServerGiftsForLevelUpValid == 1 or g_HuoDong[2].g_bIsNewServerGiftsForLevelUpValid_2023 == 1) then
			-- PushDebugMessage("#{FLRK_160608_11}") 
			-- return
		-- end 
		-- OpenQianKunDai(0) 
	-- elseif ( nLevel >= 15 ) then
		-- --Tá Khai m²i nguy®t ðánh d¤u m£t biên
		-- if(IsWindowShow("MonthlySign")) then
			-- CloseWindow("MonthlySign", true)
			-- return
		-- end 
		-- OpenMonthlySign(0)
	-- end  
end
--**********************************
-- Tá Khai Xuân ¤m ðón ngß¶i m¾i ðªn hoÕt ðµng m£t biên
--**********************************
function PlayerQuicklyEnter_OpenSummerVacation()

	if(IsWindowShow("SummerVacation")) then
		CloseWindow("SummerVacation", true)
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("AskPrizeUI")
		Set_XSCRIPT_ScriptID(891205)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	PushEvent("CLOSE_FRESHMAN_GUIDE");

end

--**********************************
-- Tá Khai tú tràng trñc tiªp m£t biên
--**********************************
-- function PlayerQuicklyEnter_OpenXiuchang()

-- 	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
-- 		CloseFreshManGuide() 
-- 	end
-- 	--CloseFreshManGuide_PlayerQuick()
-- 	if Player:GetLevel() < 15 then
-- 		PushDebugMessage("#{XCZB_160105_1}");
-- 		return
-- 	end
	
-- 	-- Tá Khai tú tràng
-- 	OpenXiuChang()
-- end

function PlayerQuicklyEnter_OpenJiuJiuXiaoHan()

	if KaJi:LuaFnIsKaJiServer() == 1 then
		return
	end

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide() 
	end 

	--CloseFreshManGuide_PlayerQuick()
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenWindowRequest")
		Set_XSCRIPT_ScriptID(892394)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end


function PlayerQuicklyEnter_OpenJiuJiuXiaoHan_Summer()
	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end
	--CloseFreshManGuide_PlayerQuick()
	if(IsWindowShow("JiuJiuXiaoHan_Summer")) then
		CloseWindow("JiuJiuXiaoHan_Summer", true)
		return
	end 
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenWindowRequest")
		Set_XSCRIPT_ScriptID(892456)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function PlayerQuicklyEnter_OpenJieRiHuoDong()
	if(IsWindowShow("JieRiHuoDong")) then
		CloseWindow("JieRiHuoDong", true)
		return
	end
	PushEvent("JIERIHUODONG_OPEN", 1)
end

function PlayerQuicklyEnter_OpenHeXinChun()
	local curDay = tonumber(DataPool:GetServerDayTime());
	local nLevel = Player:GetLevel(); 
	if(curDay >= 20250128 and curDay <= 20250204) then
		PushEvent("OPEN_HEXINCHUN",1,-1,-1)
		return
	end
	if(curDay >= 20250205 and curDay <= 20250212) then
		PushEvent("OPEN_ZHANJIANGHU",1,-1,-1)
		return
	end
	PushDebugMessage("#{CJYJ_180104_87}") 
end

--2018 cäm ½n l­ tr×u thß·ng
function PlayerQuicklyEnter_OpenThanks()
	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end
	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenWindowRequest")
		Set_XSCRIPT_ScriptID(892831)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--2018Q4 tªt âm l¸ch dçn ðß¶ng nhi®m vø t±ng m£t biên
function PlayerQuicklyEnter_OpenSpringGuideMission()

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end
	--CloseFreshManGuide_PlayerQuick()
	if(IsWindowShow("SpringFestival_Get")) then
		CloseWindow("SpringFestival_Get", true)
		return
	end
	if(IsWindowShow("SpringFestival_Guide")) then
		CloseWindow("SpringFestival_Guide", true)
		return
	end
	if(IsWindowShow("SpringFestival2_Guide")) then
		CloseWindow("SpringFestival2_Guide", true)
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnOpenSpringGuideMission" )
		Set_XSCRIPT_ScriptID( 892985 )
		Set_XSCRIPT_Parameter(0,0) --??????????????
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

end

--2019  tiªt ðoan ng÷
function PlayerQuicklyEnter_OpenDuanWu()

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end
	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenDuanWu")
		Set_XSCRIPT_ScriptID(893117)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end


--2019 ðêm th¤t t¸ch
function PlayerQuicklyEnter_OpenQiXi()

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenQiXi")
		Set_XSCRIPT_ScriptID(893128)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end


--2019  Trung thu
function PlayerQuicklyEnter_OpenZhongQiu()

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
	Set_XSCRIPT_Function_Name("OnOpenMainUI")
	Set_XSCRIPT_ScriptID(790015)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--2019 qu¯c khánh dçy
function PlayerQuicklyEnter_Open2019National()

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end
	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenNatiaonal2019")
		Set_XSCRIPT_ScriptID(893157)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--2019Q3  chäy tr· v«
function PlayerQuicklyEnter_OpenJiebanHuiliu()

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	if(IsWindowShow("JieBan_Partner")) then
		CloseWindow("JieBan_Partner", true);
		return
	end

	if(IsWindowShow("ReturnPrivilege")) then
		CloseWindow("ReturnPrivilege", true);
		return
	end

	if(IsWindowShow("JieBan_Mission")) then
		CloseWindow("JieBan_Mission", true);
		return
	end

	if(IsWindowShow("JieBan_Shop")) then
		CloseWindow("JieBan_Shop", true);
		return
	end
	 
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenHuiliuUI")
		Set_XSCRIPT_ScriptID(893195)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end
 
--gia thì gi¶ trñc tiªp  thØ tiêu hoa nh§p
function PlayerQuicklyEnter_JNHZHIBOMouseEnter()
	local curDay = tonumber(DataPool:GetServerDayTime());
	local serverMinute = tonumber(DataPool:GetServerMinuteTime())
	local curHour = math.floor(serverMinute/10000)
	if curDay == 20241019 and curHour < 13 then
		-- gia thì gi¶ s¨ · 10 nguy®t 14 ngày 13 khi b¡t ð¥u, kính xin ch¶ mong.
		PlayerQuicklyEnter_Image22:SetToolTip("#{JNCJ_240829_1}")
	elseif curDay == 20241019 and curHour >=13 and curHour < 21 then
		-- ði¬m ðánh quan khán Thiên Long gia thì gi¶ tuyªn thßþng trñc tiªp.
		PlayerQuicklyEnter_Image22:SetToolTip("#{JNCJ_240829_2}")
	elseif (curDay == 20241019 and curHour >= 21) or (curDay == 20241020 and curHour < 18) then
		-- gia thì gi¶ cu°ng hoan ngày s¨ · 10 nguy®t 15 ngày 18 khi b¡t ð¥u, kính xin ch¶ mong.
		PlayerQuicklyEnter_Image22:SetToolTip("#{JNCJ_240829_3}")
	elseif curDay == 20241020 and curHour >= 18 and serverMinute < 193000 then
		-- ði¬m ðánh quan khán gia thì gi¶ cu°ng hoan ngày.
		PlayerQuicklyEnter_Image22:SetToolTip("#{JNCJ_240829_4}")
	elseif curDay == 20241020 and serverMinute >= 193000 then
		-- hoÕt ðµng ðã kªt thúc.
		PlayerQuicklyEnter_Image22:SetToolTip("#{JNCJ_240829_5}")
	else
		-- không có khä nång ðªn n½i ðây
	end
end

function PlayerQuicklyEnter_OpenJNHZB()

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end
	--CloseFreshManGuide_PlayerQuick()
	if IsInTServer() == 1 then
		PushDebugMessage("#{XCCJ_230915_01}")
		return
	end
    Clear_XSCRIPT()
    Set_XSCRIPT_Function_Name("open")
    Set_XSCRIPT_ScriptID(893241)
    Set_XSCRIPT_Parameter(0,0)
    Set_XSCRIPT_Parameter(1,2) -- QE
    Set_XSCRIPT_ParamCount(2)
    Send_XSCRIPT()
end
       
function PlayerQuicklyEnter_UpdateXingZhen()   
	Lua_ShowQuickEnterPointTip(23, 0)
	
	if g_HuoDong[4].g_YingXiong_Rp == 1 then  
		Lua_ShowQuickEnterPointTip(23, 1)
		return
	end

	--có tinh cu¯n có th¬ ra tr§n
	local nHaveXingJuanToSlot = DataPool:LuaFnHaveXingJuanToSlot()
	if nHaveXingJuanToSlot == 1 then  
		Lua_ShowQuickEnterPointTip(23, 1)
		return
	end

	--có kÛ nång có th¬ ra tr§n
	local bHaveSkillCardToSlot = 0
	for i = 1, 4 do
		if DataPool:LuaFnHaveSkillCardToSlot(i) == 1 then
			bHaveSkillCardToSlot = 1
			break
		end
	end

	if bHaveSkillCardToSlot == 1 then
		Lua_ShowQuickEnterPointTip(23, 1)
		return
	end

	--có Tân tinh cu¯n
	local nHaveNewXingJuan = DataPool:LuaFnHaveNewXingJuan()
	if nHaveNewXingJuan == 1 then
		Lua_ShowQuickEnterPointTip(23, 1)
		return
	end

	--có Tân kÛ nång
	local nHaveNewSkillCard = DataPool:LuaFnHaveNewSkillCard()
	if nHaveNewSkillCard == 1 then
		Lua_ShowQuickEnterPointTip(23, 1)
		return
	end

	if DataPool:LuaFnHaveXingJuanToUpgrade() == 1 then
		Lua_ShowQuickEnterPointTip(23, 1)
		return
	end

	if DataPool:LuaFnHaveXingJuanToUnLock() == 1 then
		Lua_ShowQuickEnterPointTip(23, 1)
		return
	end

	--có kÛ nång có th¬ thång c¤p
	if DataPool:LuaFnHaveSkillCardToLevelUp() == 1 then
		Lua_ShowQuickEnterPointTip(23, 1)
		return
	end 
end

function PlayerQuicklyEnter_OpenXingZhen()
	PushEvent("UI_COMMAND",2021122501)
end

function PlayerQuicklyEnter_OpenXiGuaJie()
	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
    Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenXiGuaJie")
		Set_XSCRIPT_ScriptID(888081)
		Set_XSCRIPT_ParamCount(0)
    Send_XSCRIPT()

end

--2020 Kim phong khai m£t biên
function PlayerQuicklyEnter_Open2020JinFeng()

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenJinFeng")
		Set_XSCRIPT_ScriptID(888127)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--2020 h¢ng ngày lÕp thu
function PlayerQuicklyEnter_LaShouShop()

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end 

	--CloseFreshManGuide_PlayerQuick()
	if IsInTServer() == 1 then
		PushDebugMessage("#{RCLS_200731_68}")
		return
	end
 
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenLibaoShop")
		Set_XSCRIPT_ScriptID(888143)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT() 
end

-- Song sáng hoÕt ðµng chïnh hþp m£t biên
function PlayerQuicklyEnter_ShuangDanCliked()

	if(IsWindowShow("ShuangDan_Guide")) then
		CloseWindow("ShuangDan_Guide", true)
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("AskOpenShuangDan_Guide")
		Set_XSCRIPT_ScriptID(888820)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

function PlayerQuicklyEnter_Open2021SpringWarmUp()
	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end
	--CloseFreshManGuide_PlayerQuick()
	if(IsWindowShow("CJyure")) then
		CloseWindow("CJyure", true)
		return
	end
	if(IsWindowShow("CJyure_Gift")) then
		CloseWindow("CJyure_Gift", true)
		return
	end 
	PushEvent( "UI_COMMAND", 2023022501 )
end

-- ngày cüa hoa dñ nhi®t
function PlayerQuicklyEnter_HZJCliked()

	if(IsWindowShow("HuaZhaoJie_YuRe")) then
		CloseWindow("HuaZhaoJie_YuRe", true)
		return
	end

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenMainUI")
		Set_XSCRIPT_ScriptID(888886)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--quan tâm tuy®t tình c¯c
function PlayerQuicklyEnter_GuanHuaiJueQingGuCliked()
	if(IsWindowShow("Jueqing_Fuchi")) then
		CloseWindow("Jueqing_Fuchi", true)
		return
	end

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenGuanHuaiButton")
		Set_XSCRIPT_ScriptID(888921)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--ngày cüa hoa
function PlayerQuicklyEnter_HuaZhaoJieCliked()
	if(IsWindowShow("HuaZhaoJie_Guide")) then
		CloseWindow("HuaZhaoJie_Guide", true)
		return
	end

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenHuaZhaoJie")
		Set_XSCRIPT_ScriptID(888885)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--ð¥y nåm dñ nhi®t ðánh d¤u
function PlayerQuicklyEnter_ZNSignCliked() 
	
	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenZhouNianQingSign")
		Set_XSCRIPT_ScriptID(888964)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--tiªt t¤u phøc
function PlayerQuicklyEnter_TeSeServerCliked()
	if(IsWindowShow("JiangHuShiJi")) then
		CloseWindow("JiangHuShiJi", true)
		return
	end

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenTeSeUI")
		Set_XSCRIPT_ScriptID(888928)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--tiªt thanh minh tr×u thß·ng hoÕt ðµng
function PlayerQuicklyEnter_Open2019Qingming()
	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenWindowRequest")
		Set_XSCRIPT_ScriptID(505080)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--phong du® thanh hà
function PlayerQuicklyEnter_ChildrensDayMainCliked() 
	
	if(IsWindowShow("Ertongjie_Guide")) then
		CloseWindow("Ertongjie_Guide", true)
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenChildrensDay")
		Set_XSCRIPT_ScriptID(232007)
		--Set_XSCRIPT_Parameter(0, 0)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--tân thü Chiªn l®nh
function PlayerQuicklyEnter_XinShouZhanLingCliked() 
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenMain")
		Set_XSCRIPT_ScriptID(998112)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--ph°n quang hµi yªu
function PlayerQuicklyEnter_202208FGHYCliked() 
	
	if IsWindowShow( "CRWarmUp_Shop" ) then
		CloseWindow( "CRWarmUp_Shop", true )
		return
	end 

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenUI" )
		Set_XSCRIPT_ScriptID( 888765 )
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end


--2019 tiªt thanh minh tr×u thß·ng hoÕt ðµng
function PlayerQuicklyEnter_Open2019Qingming()
	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenWindowRequest")
		Set_XSCRIPT_ScriptID(505080)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end 

--bäy ngày ðánh d¤u
function PlayerQuicklyEnter_7DaysSignCliked() 
	
	if(IsWindowShow("LianXuQiRi")) then
		CloseWindow("LianXuQiRi", true)
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenWindowRequest")
		Set_XSCRIPT_ScriptID(998172)
		Set_XSCRIPT_Parameter(0, 1)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

end

--Tân thiên ngoÕi hoÕt ðµng chïnh hþp
function PlayerQuicklyEnter_NewTianWaiCliked()

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	if(IsWindowShow("ThreeCity_Guide")) then
		CloseWindow("ThreeCity_Guide", true)
		return
	end
 	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenNewTianWai")
		Set_XSCRIPT_ScriptID(998204)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--2022Q3 Tân thiên ngoÕi dñ nhi®t hoÕt ðµng -ypl 
function PlayerQuicklyEnter_2022Q3NewTWYRCliked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenMyUI")
		Set_XSCRIPT_ScriptID(998197)
		Set_XSCRIPT_Parameter(0, 0)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

end


local m_isPlay = 0
--sinh ðµng giá tr¸ ðÕt t¾i 450 th¶i ði¬m  cho nêu lên  g_bIsFlex
function PlayerQuicklyEnter_UpdateGuiShiButtonAnimation(opType)
	-- c¤p b§c
	local nLevel = Player:GetData("LEVEL")
	if ( nLevel < 30 ) then
		return
	end 
	if opType == 1 then
		m_isPlay = 1 
		PlayerQuicklyEnter_MenKeAnimate_Animate:Show() 
		PlayerQuicklyEnter_MenKeAnimate_Animate:Play(true)
		PlayerQuicklyEnter_MenKeAnimate_StopWatch:SetProperty("Timer",1)
	else
		PlayerQuicklyEnter_MenKeAnimate_RequestAnimData()
	end
end

function PlayerQuicklyEnter_MenKeAnimate_GetData(animDayData)
	local animDayState = math.mod(animDayData, 10)
	if animDayState <= 0 then 
		PlayerQuicklyEnter_MenKeAnimate_Animate:Hide()
		PlayerQuicklyEnter_MenKeAnimate_Animate:Play(false)
	else
		if 1 == m_isPlay then
			return
		end 
		PlayerQuicklyEnter_MenKeAnimate_Animate:Show()
		PlayerQuicklyEnter_MenKeAnimate_Animate:Play(true)
	end
end
function PlayerQuicklyEnter_MenKeAnimate_RequestAnimData()
	if 1 == m_isPlay then
		return
	end
	--quÖ th¸ sinh ðµng cûng ðü  cu¯i cùng 1v¸  Vi hµ khách quä thñc là phü ði¬m ðánh s¯ng qua dßþc cái nút
	local animDayData = DataPool:GetPlayerMission_DataRound(1932)	--
	local animDay = math.floor(animDayData/10)
	local curDay = tonumber(DataPool:GetServerDayTime())
	if curDay ~= animDay then
		animDayData = 0
	end
	PlayerQuicklyEnter_MenKeAnimate_GetData(animDayData)
end
function PlayerQuicklyEnter_MenKeAnimate_TimeEnd()
	m_isPlay = 0 
	PlayerQuicklyEnter_MenKeAnimate_Animate:Show()
	PlayerQuicklyEnter_MenKeAnimate_Animate:Play(true)
end
function PlayerQuicklyEnter_GuiShiButtonRedPoint()
	PlayerQuicklyEnter_Image21_Tips:Hide()
end 

--quÖ th¸
function PlayerQuicklyEnter_OpenGuiShi()
	--if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
	---	CloseFreshManGuide()
	---end
	---Clear_XSCRIPT()
	---	Set_XSCRIPT_Function_Name("ClickGuiShiButton")
	---	Set_XSCRIPT_ScriptID( 893194 )
	---	Set_XSCRIPT_ParamCount(0)
	---Send_XSCRIPT()
 
end

function PlayerQuicklyEnter_Update_MonthSign()  

	if 	DataPool:Lua_GetUpdateTipsFlag( 1 ) == 1 or  
		DataPool:Lua_GetUpdateTipsFlag( 4 ) == 1 or
		DataPool:Lua_GetUpdateTipsFlag( 5 ) == 1 or
		DataPool:Lua_IsRedPointInUIShow( 39 ) == 1 or
		DataPool:Lua_IsRedPointInUIShow( 40 ) == 1 or
		DataPool:Lua_IsRedPointInUIShow( 41 ) == 1 or
		DataPool:Lua_IsRedPointInUIShow( 42 )  == 1
		then
			Lua_ShowQuickEnterPointTip(7, 1)
	else
		Lua_ShowQuickEnterPointTip(7, 0)
	end
end


function PlayerQuicklyEnter_UpdateFresh() 

	--tØ ði®n t£ng anh hào tips
	if ( g_HuoDong[1].g_ZiDianLottery_FloatTips >= 1 and g_HuoDong[1].g_ZiDianLottery_FloatTips <= 3 and playerQuicklyEnterUI[ 5 ] : IsVisible() ) then
		local fx, fy = this:GetChildOffset( "PlayerQuicklyEnter_Bk5" );
		if g_HuoDong[1].g_ZiDianLottery_FloatTips == 1 then
			if KaJi:LuaFnIsKaJiServer() == 1 and KaJi:LuaFnGetKaJiType(73) > 0 then  --??
				OpenFreshManGuide( 1, 275, fx + 12, fy + 45, "PlayerQuicklyEnter", "northeast" );
			else
				OpenFreshManGuide( 1, 272, fx + 12, fy + 45, "PlayerQuicklyEnter", "northeast" );
			end
		elseif g_HuoDong[1].g_ZiDianLottery_FloatTips == 2 then
			if KaJi:LuaFnIsKaJiServer() == 1 and KaJi:LuaFnGetKaJiType(73) > 0 then  --??
				OpenFreshManGuide( 1, 276, fx + 12, fy + 45, "PlayerQuicklyEnter", "northeast" );
			else
				OpenFreshManGuide( 1, 273, fx + 12, fy + 45, "PlayerQuicklyEnter", "northeast" );
			end
		elseif g_HuoDong[1].g_ZiDianLottery_FloatTips == 3 then
			if KaJi:LuaFnIsKaJiServer() == 1 and KaJi:LuaFnGetKaJiType(73) > 0 then  --??
				OpenFreshManGuide( 1, 277, fx + 12, fy + 45, "PlayerQuicklyEnter", "northeast" );
			else
				OpenFreshManGuide( 1, 274, fx + 12, fy + 45, "PlayerQuicklyEnter", "northeast" );
			end
		else
			if KaJi:LuaFnIsKaJiServer() == 1 and KaJi:LuaFnGetKaJiType(73) > 0 then  --??
				OpenFreshManGuide( 1, 278, fx + 12, fy + 45, "PlayerQuicklyEnter", "northeast" );
			else
				OpenFreshManGuide( 1, 88, fx + 12, fy + 45, "PlayerQuicklyEnter", "northeast" );
			end
		end
		g_HuoDong[1].g_ZiDianLottery_FloatTips = 0;
	end

	--tú tràng tip
	if ( g_HuoDong[3].g_show_tip == 1 and playerQuicklyEnterUI[ 9 ] : IsVisible() ) then

		playerQuicklyEnterAnimateBtn[ 9 ] : SetFlash(1)
		local fx, fy = this:GetChildOffset( "PlayerQuicklyEnter_Bk9" );
		OpenFreshManGuide( 1, 101, fx + 12, fy + 45, "PlayerQuicklyEnter", "northeast" )
		g_HuoDong[3].g_show_tip = 0 
		SetTimer("PlayerQuicklyEnter","PlayerQuicklyEnter_StopFlash()", 10000)
	end

	if ( g_HuoDong[3].g_show_tip2 == 1 and playerQuicklyEnterUI[ 9 ] : IsVisible() ) then

		PlayerQuicklyEnter_Animate9 : Show()
		local fx, fy = this:GetChildOffset( "PlayerQuicklyEnter_Bk9" );
		OpenFreshManGuide( 1, 102, fx + 12, fy + 45, "PlayerQuicklyEnter", "northeast" )
		g_HuoDong[3].g_show_tip2 = 0 
		SetTimer("PlayerQuicklyEnter","PlayerQuicklyEnter_StopFlash2()", 10000)
	end

end


--**********************************
-- tú tràng trñc tiªp m£t biên ð±i m¾i
--**********************************
function PlayerQuicklyEnter_UpdateXiuChang()
 
	-- phøc vø khí ði«u ki®n ki¬m tra ðo lß¶ng
	if g_HuoDong[3].g_xiuchang_ask_server == 0 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "XiuShowConditionCheck" )
			Set_XSCRIPT_ScriptID( 889962 )
			Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()
		return
	end

	if g_HuoDong[3].g_xiuchang_ask_serverret == 1 then 
		local curDay = tonumber(DataPool:GetServerDayTime())  
		--tú tràng tipsð÷c bi¬u
		g_HuoDong[3].g_xiuchangtips_data = GetXiuChangParams()
		if g_HuoDong[3].g_show_tip4_timepro == 0  and GetTime2Day() == g_HuoDong[3].g_xiuchangtips_data.day then
			g_HuoDong[3].g_show_tip4_timepro = 1
			SetTimer("PlayerQuicklyEnter","PlayerQuicklyEnter_StartTips4()", 5000)
		end 
	end

end 
--**********************************
--tú tràng tips
--**********************************
function PlayerQuicklyEnter_StartTips4()
	if Player:GetLevel() < 15 then
		return 0
	end

	local curDay = tonumber(GetTime2Day()) 
	if curDay ~= g_HuoDong[3].g_xiuchangtips_data.day then
		return 0
	end

	local curMinute = tonumber(GetTime2Minite())
	--b¡t ð¥u ti«n  thanh mµt thanh s¯ li®u
	if curMinute < g_HuoDong[3].g_xiuchangtips_data.starttm1 then
		if g_HuoDong[3].g_show_tip4_1 == 1 then
			g_HuoDong[3].g_show_tip4_1 = 0
			g_HuoDong[3].g_show_tip4_2 = 0
			g_HuoDong[3].g_show_tip4_3 = 0
		end
		return 1
	end

	if g_HuoDong[3].g_xiuchangtips_data.textid1 ~= nil then
		if curMinute >= g_HuoDong[3].g_xiuchangtips_data.starttm1 and curMinute <= g_HuoDong[3].g_xiuchangtips_data.endtm1 then
			if g_HuoDong[3].g_show_tip4_1 == 0 then
				g_HuoDong[3].g_show_tip4_1 = 1
				local fX, fY = this:GetChildOffset("PlayerQuicklyEnter_Bk9")
				OpenFreshManGuide(1, 238, fX+12,  fY + 45 , "PlayerQuicklyEnter", "northeast")
			end
			return 1
		end
	end

	if g_HuoDong[3].g_xiuchangtips_data.textid2 ~= nil then
		if curMinute >= g_HuoDong[3].g_xiuchangtips_data.starttm2 and curMinute <= g_HuoDong[3].g_xiuchangtips_data.endtm2 then
			if g_HuoDong[3].g_show_tip4_2 == 0 then
				g_HuoDong[3].g_show_tip4_2 = 1
				local fX, fY = this:GetChildOffset("PlayerQuicklyEnter_Bk9")
				OpenFreshManGuide(1, 239, fX+12,  fY + 45 , "PlayerQuicklyEnter", "northeast")
			end
			return 1
		end
	end

	if g_HuoDong[3].g_xiuchangtips_data.textid3 ~= nil then
		if curMinute >= g_HuoDong[3].g_xiuchangtips_data.starttm3 and curMinute <= g_HuoDong[3].g_xiuchangtips_data.endtm3 then
			if g_HuoDong[3].g_show_tip4_3 == 0 then
				g_HuoDong[3].g_show_tip4_3 = 1
				local fX, fY = this:GetChildOffset("PlayerQuicklyEnter_Bk9")
				OpenFreshManGuide(1, 240, fX+12,  fY + 45 , "PlayerQuicklyEnter", "northeast")
			end
			return 1
		end
	end
	--sau khi kªt thúc  thanh s¯ li®u
	if curMinute >= 2359 then
		if g_HuoDong[3].g_show_tip4_1 == 1 then
			g_HuoDong[3].g_show_tip4_1 = 0
			g_HuoDong[3].g_show_tip4_2 = 0
			g_HuoDong[3].g_show_tip4_3 = 0
		end
		return 1
	end
end
 
--2023 tình nhân l­ chïnh hþp m£t biên
function PlayerQuicklyEnter_2023ValentineCliked() 
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenMyUI")
		Set_XSCRIPT_ScriptID(998345)
		--Set_XSCRIPT_Parameter(0, 0)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

function PlayerQuicklyEnter_JJXHSpringCliked()

	if(IsWindowShow("JiuJiuXiaoHan_Spring")) then
		CloseWindow("JiuJiuXiaoHan_Spring", true)
		return
	end
	
	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	local curDay = tonumber(DataPool:GetServerDayTime())
	if curDay > 20230301 and curDay <= 20230305 then
		PushEvent("OPEN_JIUJIUXIAOHAN_SPRING_EXCHANGEPRIZE")
		return
	end
		
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenWindowRequest")
		Set_XSCRIPT_ScriptID(888971)
		Set_XSCRIPT_Parameter(0,1)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

end

--Tân phøc chïnh hþp
function PlayerQuicklyEnter_XinFuZhengHeCliked() 

	local curDay = tonumber(DataPool:GetServerDayTime());
	local nLevel = Player:GetLevel();
	local nIsOpen = DataPool:Lua_XinFuZhengHeIsOpen()
	local BeginDay,EndDay = DataPool:Lua_XinFuZhengHeTime()
	--t±ng ch¯t m·
	if nIsOpen ~= 1 then
		PushDebugMessage("#{XFZQ_220120_19}")
		return
	end
	--th¶i gian phán ðoán
	if BeginDay < 0 or EndDay < 0 or curDay < BeginDay or curDay > EndDay then
		PushDebugMessage("#{ZJWF_201231_02}")
		return
	end
	--c¤p b§c phán ðoán
	if nLevel < 30 then
		PushDebugMessage("#{ZJWF_201231_03}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnClientOpenXinFuZhengHe")
		Set_XSCRIPT_ScriptID(888341)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
--cây m½ chØ rßþu
function PlayerQuicklyEnter_QingMeiZhuJiuCliked()
	local curDay = tonumber(DataPool:GetServerDayTime());
	local nLevel = Player:GetLevel();


	--th¶i gian phán ðoán
	if 20230330 > curDay  or 20230419 < curDay then
		PushDebugMessage("#{QMZJ_180308_24}")
		return
	end
	--c¤p b§c phán ðoán
	if nLevel < 30 then
		PushDebugMessage("#{QMZJ_180308_25}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenWindowRequest")
		Set_XSCRIPT_ScriptID(892719)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end
function PlayerQuicklyEnter_BangHuiHuoYueCliked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenFrame")
		Set_XSCRIPT_ScriptID(998455)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--ð¥y nåm ôm ¤p tình cäm nhi®m vø
function PlayerQuicklyEnter_2023Anniversary_Cliked()

	if(IsWindowShow("Sixteen_anniversary_Letter")) then
		CloseWindow("Sixteen_anniversary_Letter", true)
		return
	end

	if "PlayerQuicklyEnter" == GetFreshManGuideOwner() then
		CloseFreshManGuide()
	end

	--CloseFreshManGuide_PlayerQuick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenWindowRequest")
		Set_XSCRIPT_ScriptID(998472)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--thành cänh ph°n hµi
function PlayerQuicklyEnter_2023ShengJingFanHui_Cliked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenActivityUI")
		Set_XSCRIPT_ScriptID(998544)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

-- thành Chiªn thß·ng cho thång c¤p
function PlayerQuicklyEnter_ChengZhanJiangLiShengJi_Cliked()
	-- thành Chiªn thß·ng cho thång c¤p
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenRewardActUI")
		Set_XSCRIPT_ScriptID(998213)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end -- end func PlayerQuicklyEnter_ChengZhanJiangLiShengJi_Cliked()

-- 2024Q3 bän cû ±n tß½i s¯ng ðµng
function PlayerQuicklyEnter_24Q3WenHuo_Cliked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenUI")
		Set_XSCRIPT_ScriptID(999428)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--tôn môn dñ nhi®t hoÕt ðµng
function PlayerQuicklyEnter_ZongMenYuRe_Cliked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenUI")
		Set_XSCRIPT_ScriptID(998840)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--tôn môn hoÕt ðµng chïnh hþp
function PlayerQuicklyEnter_ZongMenActivity_Cliked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenZongMenActivity")
		Set_XSCRIPT_ScriptID(998842)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--toàn dân 8tinh  nh§p kh¦u
function PlayerQuicklyEnter_QuanMin8Xing_Cliked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenQuanMin8XingMainUI")
		Set_XSCRIPT_ScriptID(998847)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--2023 tây qua cØa hàng
function PlayerQuicklyEnter_2023XiGuaShop_Cliked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenUI")
		Set_XSCRIPT_ScriptID(998574)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end


function PlayerQuicklyEnter_KaiChuan_Cliked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ShowClientUI")
		Set_XSCRIPT_ScriptID(505087)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--trång non ca phøc
function PlayerQuicklyEnter_New_Monthcard_Cliked()
	if(IsWindowShow("New_Monthcard")) then
		CloseWindow("New_Monthcard", true)
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenUI")
		Set_XSCRIPT_ScriptID(998908)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--mùa ðông ±n s¯ng cØa hàng
function PlayerQuicklyEnter_WinterShop_Cliked()
	local curDay = tonumber(DataPool:GetServerDayTime());
	if(curDay >= 20240125 and curDay <= 20240324) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OpenHuoyueUI")
			Set_XSCRIPT_ScriptID(998968)
			Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()
	elseif (curDay > 20240324 and curDay <= 20240327) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OpenDuiHuanItem")
			Set_XSCRIPT_ScriptID(998968)
			Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()
	end
end

--2024 ð¥y nåm Khánh dñ nhi®t hoÕt ðµng thiªt kª
function PlayerQuicklyEnter_2024ZNQYR_Cliked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenFlushOrCloseUI")
		Set_XSCRIPT_ScriptID(999039)
		Set_XSCRIPT_Parameter(0,1)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

--[2024Q2] Q2 bän cû dñ nhi®t hoÕt ðµng  
function PlayerQuicklyEnter_2024PreActivity_Cliked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenUI")
		Set_XSCRIPT_ScriptID(999185)
		Set_XSCRIPT_Parameter(0,1)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

--2024q2 mÕnh mi®ng tây du chïnh hþp m£t biên
function PlayerQuicklyEnter_24Q2DHXY_Cliked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenDaHuaXiYouActivity")
		Set_XSCRIPT_ScriptID(800818)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--2024q2 mÕnh mi®ng tây du dñ nhi®t m£t biên
function PlayerQuicklyEnter_24Q2DHXY_YURE_Cliked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenDaHuaXiYouYuReActivity")
		Set_XSCRIPT_ScriptID(999112)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--thu phong cùng nhau thß·ng thÑc
function PlayerQuicklyEnter_ShuangYe_Cliked()
	if(IsWindowShow("ShuangYe")) then
		CloseWindow("ShuangYe", true)
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenFrostReWard")
		Set_XSCRIPT_ScriptID(891414)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--ki¬m bánh
function PlayerQuicklyEnter_SBHZ_Cliked()
	if(IsWindowShow("ShiBaoHuanZhu")) then
		CloseWindow("ShiBaoHuanZhu", true)
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("HotPointClick")
		Set_XSCRIPT_ScriptID(892889)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenGameUI")
		Set_XSCRIPT_ScriptID(892889)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
-- l­ hµi bång dñ nhi®t
function PlayerQuicklyEnter_BingXueJie_Yr_Click()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenUI")
		Set_XSCRIPT_ScriptID(999485)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
function PlayerQuicklyEnter_ForceLevel_Click()
	DataPool:lua_GetNormalRankingListInfo(6)
end

function PlayerQuicklyEnter_DongJiChouJiang_Click()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ShowClientUI")
		Set_XSCRIPT_ScriptID(505087)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
-- l­ hµi bång
function PlayerQuicklyEnter_BingXueJie_Guide_Click()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenBingXueJieGuide")
		Set_XSCRIPT_ScriptID(501009)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
function PlayerQuicklyEnter_FaceAuth_FangChengMi_Click()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenUI")
		Set_XSCRIPT_ScriptID(999552)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
function PlayerQuicklyEnter_NewServerHongBao_Click()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ShowClientUI")
		Set_XSCRIPT_ScriptID(501016)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
function PlayerQuicklyEnter_XiaKeXing_Click()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenUI")
		Set_XSCRIPT_ScriptID(999630)
		Set_XSCRIPT_Parameter(0,1)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

function PlayerQuicklyEnter_Update_ActivityShedule()
	if playerQuicklyEnterAnimateBtn[1] == nil then
		return
	end
	local nXiaKe = Player:GetData("IsXiaKe") 
	if nXiaKe == 1 then
		playerQuicklyEnterAnimateBtn[1]:SetProperty("PushedImage","set:KJRK_28 image:JCHD_Push")
		playerQuicklyEnterAnimateBtn[1]:SetProperty("NormalImage","set:KJRK_28 image:JCHD_Normal")
		playerQuicklyEnterAnimateBtn[1]:SetProperty("HoverImage","set:KJRK_28 image:JCHD_Hover") 
	else
		playerQuicklyEnterAnimateBtn[1]:SetProperty("PushedImage","set:KJRK_2 image:KJRK_JCHD_Pushed")
		playerQuicklyEnterAnimateBtn[1]:SetProperty("NormalImage","set:KJRK_2 image:KJRK_JCHD_Normal")
		playerQuicklyEnterAnimateBtn[1]:SetProperty("HoverImage","set:KJRK_2 image:KJRK_JCHD_Hover") 
	end
	
end

--2025 ð¥y nåm Khánh dñ nhi®t hoÕt ðµng
function PlayerQuicklyEnter_2025ZNQYR_Click()
	local nShow = 1
	if(IsWindowShow("Anniversary2025_Yure")) then
		nShow = 0
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenOrFlushUI")
		Set_XSCRIPT_ScriptID(999655)
		Set_XSCRIPT_Parameter(0,nShow)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end
function PlayerQuicklyEnter_DaFuWeng_Click()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenMainUI")
		Set_XSCRIPT_ScriptID(290400) 
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--2025 trang phøc m¯t di­n tiªp
function PlayerQuicklyEnter_2025ZNSZ_Click()
	local nShow = 1
	if(IsWindowShow("Anniversary_2024ClothBack")) then
		nShow = 0
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnPlayerQuicklyEnterOpenUI")
		Set_XSCRIPT_ScriptID(998460)
		Set_XSCRIPT_Parameter(0, nShow)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end
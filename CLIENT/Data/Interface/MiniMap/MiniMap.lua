local g_CurMap = "Minimap";
local TimeDot = {}
local strNetDelayMessage = nil
local g_bNewMailTip=0
local bIsMailHaveAppend=0
local g_myAsk = 0;
local g_diaochaAsk = 0;
local g_flash=0
local g_OpenServiceCenter = 0			-- ????????
local g_AccVipLevel = 0					-- VIP??
local g_MiniMap_NowDot = 1 --???

local g_BBSFlashdown = 10*1000; --10s??
local g_BBSInPlayWarning = 1			--???????

local MiniMapMFShouKaiKaStep = {		-- ?????
	[1] = 1,
	[2] = 1,
	[3] = 1,
	[4] = 1,
}
local YuanBaoCostAdnExch = {			-- ????,????
	{0, 200},
	{2200, 2200},
	{4000, 4000},
}
local MD_KAIKACHONGZHI3_EXCH = 726		-- ???????????????
local MD_KAIKACHONGZHI3_COST = 727		-- ???????????????

local g_ButtonLastTime= 0;
local g_ButtonCDTime 	= 2; --??????

local g_Questionnaire = 0
local g_QuestionnaireTickCount = 0
--OnLoad
--  0 Animy
--  1 ExpNPC
--  2 Teamate
--  3 OtherPlayer
--  4 ExpObj
function MiniMap_PreLoad()

	this:RegisterEvent("GAMELOGIN_OPEN_COUNT_INPUT",true);
	this:RegisterEvent("SCENE_TRANSED",true);
	this:RegisterEvent("UPDATE_MAP",true);
	this:RegisterEvent("OPEN_MINIMAP",true );   --
	this:RegisterEvent("ACCELERATE_KEYSEND",true);
	this:RegisterEvent("UPDATE_NETSTATUS",true);
	this:RegisterEvent("PKMODE_CHANGE",true);  --
	this:RegisterEvent("UI_COMMAND",true);
	this:RegisterEvent("SHOW_NEEDREPAIR",true)
	this:RegisterEvent("LEFTPROTECTTIME_CHANGE",true) --
    --an toàn trung tâm, s¨ lão tài khoän an toàn m£t biên gÕch bö  Manda 2013 7 30
	--this:RegisterEvent("OPEN_MINIMAPEXP",false);

	this:RegisterEvent("FLAH_MINIMAP",true);

	this:RegisterEvent("STOP_FLAH_MINIMAP",true);

	--add by fangyuan
	    --an toàn trung tâm, s¨ lão tài khoän an toàn m£t biên gÕch bö  Manda 2013 7 30
		--this:RegisterEvent("SHOW_ACCOUNT_SAFE_ICON",false);

	this:RegisterEvent("SHOW_SHIMINGRENZHENG_ANIMATA",false);

	this:RegisterEvent("MINIMAP_SHOW_SHIMINGRENZHENG_BTN",false);  --????

	this:RegisterEvent("PLAYERASK_INGAME",true);

	this:RegisterEvent("MINMAP_PLAYERLIST_SHOW",true);

	this:RegisterEvent("UPDATE_SKY_TIME",false);

	this:RegisterEvent("SHOW_BUGFBBTN",true);

	--this:RegisterEvent("TODAY_ACTIVE_POINT",false);
	--this:RegisterEvent("WEEK_ACTIVE_POINT",false);

	this:RegisterEvent("MAILNEW_TIPS",false)

	this:RegisterEvent("HIDE_TLBB_MAIN",true)
	this:RegisterEvent("OPEN_MINMAP",true)
	this:RegisterEvent("SHOW_EQUIPMASTER_INVALID",false)
	this:RegisterEvent("HIDE_THIS_UI",true)
	this:RegisterEvent("ACC_CHANGE_TIPS",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false );	-- ??world
	this:RegisterEvent("UNIT_LEVEL",false);				-- ??
	this:RegisterEvent("UPDATE_POINT",false)
	this:RegisterEvent("SHOW_GUILDWARRANK_ANIMI",false)
	this:RegisterEvent("QUESTIONNAIRE",false)
	this:RegisterEvent("ON_SCENE_UPDATED",false)
	this:RegisterEvent("BATTLE_ASSIST_EVENT",false)
	this:RegisterEvent("NEIGUA_FUBEN_EVENT",true)
	this:RegisterEvent("OPEN_DAHUA_MINITIPS",true);
	
	this:RegisterEvent("OPEN_MULTILINE_GUIDE",true)
	this:RegisterEvent("UPDATE_MINIMAP_FENXIAN_STATE",true)
end

function MiniMap_PK_Mode_Show_Menu_Func()

	 Player:PVP_ShowMenu();
end;

function MiniMap_OnLoad()
	TimeDot[1] = MiniMap_TimeDot1
	TimeDot[2] = MiniMap_TimeDot2
	TimeDot[3] = MiniMap_TimeDot3
	TimeDot[4] = MiniMap_TimeDot4
	TimeDot[5] = MiniMap_TimeDot5
	TimeDot[6] = MiniMap_TimeDot6
	TimeDot[7] = MiniMap_TimeDot7
	TimeDot[8] = MiniMap_TimeDot8
	TimeDot[9] = MiniMap_TimeDot9
	TimeDot[10] = MiniMap_TimeDot10
	TimeDot[11] = MiniMap_TimeDot11
	TimeDot[12] = MiniMap_TimeDot12
	for i=1,12 do--???hide
		TimeDot[i]:Hide()
	end
	g_MiniMap_NowDot = GetCurrentTime() + 1
	if g_MiniMap_NowDot <= 1 or g_MiniMap_NowDot >= 12 then
		g_MiniMap_NowDot = 1
	end
	--PushDebugMessage("OnLoadWorldTime:"..tostring(g_MiniMap_NowDot))
	if TimeDot[g_MiniMap_NowDot] ~= nil then
		TimeDot[g_MiniMap_NowDot]:Show()--?????????
	end

	MiniMap_EquipEndurance:Hide();
	MiniMap_BaiBingJingTong:Hide()

--	MiniMap_AccountSafeBack: Hide();  Lão an toàn trung tâm gÕch bö  Manda 2013-7-30

	Minimap_Max();
	MiniMap_Yuanbao:SetToolTip("Ti®m KNB");
	MiniMap_AutoSearch:SetToolTip("#{INTERFACE_XML_983}");
	MiniMap_NetStatus_Flash:Play( false );
	--MiniMap_Huoyuehaoli_Ani:Play( false );
	--MiniMap_WeekhuoyuehaoliAnimate:Play( false );

	MiniMap_Fangchengmi_Btn	: Hide()
	MiniMap_Fangchengmi_Flash : Hide();

	-- bßu ki®n nêu lên
	MiniMap_Mail:Hide()
	MiniMap_MailAnimate:Play( false )

	MiniMap_Xinfu:Hide()		-- ????????
	MiniMap_Shouchong:Hide()
	MiniMap_Kefu:Show()
	MiniMap_XuanZhan:Show()
	MiniMap_XinShouNew:Hide()
	MiniMap_XinShouNew_Over:Hide()
	MiniMap_XinShouNew_Over_tips:Hide()
	MiniMap_Fenxian:Hide()
	MiniMap_FenxianFlashUpdata(false)
	MiniMap_SafeTime_Frame:Hide();
				 MiniMap_SafeTimeAnimate:Hide();
	--ðóng cØa thu  c¥n m· ra trong l¶i nói  chú thích ðiªu này ði  sau ðó trùng khäi
	--MiniMap_Luzhi_Button:Hide()
end
-- minimap-name-fix2-20261215: ten dai hon o 105px (font SongTiBmp12) thi cat ".." tren 1 dong, tooltip = ten day du.
-- Do rong ky tu VISCII cua SongTiBmp12 (Schema/VTNAM14.bin), chi so = byte + 1.
local MiniMap_NameAdvance = {
    12,12,8,12,12,8,8,12,12,12,12,12,12,12,12,12,
    12,12,12,12,8,12,12,12,12,8,12,12,12,12,8,12,
    4,4,5,9,7,12,0,3,5,5,7,8,4,4,4,5,
    7,7,7,7,7,7,7,7,7,7,4,4,9,9,9,6,
    11,8,7,7,8,7,6,8,8,4,5,7,6,9,8,9,
    7,9,7,7,8,8,8,12,7,8,7,5,5,5,9,7,
    7,6,7,6,7,7,4,7,7,2,3,6,2,10,7,7,
    7,7,4,5,5,7,6,10,6,6,5,6,5,6,9,12,
    8,8,8,8,8,8,8,8,7,7,7,7,7,7,7,9,
    9,9,9,9,9,9,9,9,4,9,9,4,8,8,8,8,
    9,6,6,6,6,6,6,6,7,7,7,7,7,7,7,7,
    7,7,7,9,9,7,7,7,2,9,9,9,9,7,7,9,
    8,8,8,8,8,8,6,6,7,7,7,7,4,4,4,6,
    8,8,9,9,9,6,6,8,8,8,8,6,6,8,7,8,
    6,6,6,6,6,6,8,6,7,7,7,7,2,2,2,2,
    7,8,7,7,7,7,7,7,7,7,7,7,7,6,7,9,
}

local function MiniMap_NameFit(s, limit)
	local w, n = 0, string.len(s)
	for i = 1, n do w = w + MiniMap_NameAdvance[string.byte(s, i) + 1] end
	if w <= limit then return s end
	limit = limit - 2 * MiniMap_NameAdvance[47]
	w = 0
	for i = 1, n do
		w = w + MiniMap_NameAdvance[string.byte(s, i) + 1]
		if w > limit then return string.sub(s, 1, i - 1) .. ".." end
	end
	return s
end

function MiniMap_UpdateSceneName()
	local scenename = GetCurrentSceneName() or ""
	local len = string.len(scenename);
	if( len < 10 ) then
		MiniMap_Placename:SetProperty( "Font", "YouYuan9.75" );
		MiniMap_Placename:SetText("#gFF0FA0".. scenename );
	else
		MiniMap_Placename:SetProperty( "Font", "SongTiBmp12" );
		MiniMap_Placename:SetText("#gFF0FA0".. MiniMap_NameFit(scenename, 103) );
	end
end

function MiniMap_OnEvent(event)
	if ZBS:IsViewerWatching() > 0 then
		this:Hide()
		return
	end
	
	if ( event == "GAMELOGIN_OPEN_COUNT_INPUT") then
		g_flash=0
		return
	end
	if ( event == "UI_COMMAND" and tonumber(arg0) == 1238 ) then
			local sceneId = Get_XParam_INT(0)
			return
	end
	--if ( event == "UI_COMMAND" and tonumber(arg0) == 20110524 ) then
	--		MiniMap_OnShown()
	--		return
	--end
	if ( event == "UI_COMMAND" and tonumber(arg0) == 20141203 ) then
			local srvTime = Get_XParam_INT(0)
			MiniMap_OpenForumTips(srvTime)
			return
	end
	
	if ( event == "SCENE_TRANSED" ) then
		MiniMap_Update( arg0 );
		MiniMap_UpdateSceneName();
		UpdateMinimapState();
		UpdateFenxianState()
	elseif( event == "ON_SCENE_UPDATED" ) then
		local scenename,sceneID;
		sceneID = GetSceneID();
		scenename = GetSceneMapByID(tonumber(sceneID));
		MiniMap_Update( scenename );
		MiniMap_UpdateSceneName();
		UpdateFenxianState()
		UpdateMinimapState();
	elseif ( event == "UPDATE_MAP" ) then
		if( tonumber( arg0 ) == 1 ) then
			MiniMap_UpdateSceneName();
			UpdateFenxianState()
		end
		MiniMap_PosModify();
		Minimap_CoordinateUpdate();
	elseif( event == "OPEN_MINIMAP" ) then
		Variable:SetVariable( "MinimapState","mini", 1 );
		UpdateMinimapState();
	elseif( event == "ACCELERATE_KEYSEND" ) then
		MiniMap_HandleAccKey(arg0);
	elseif event == "NEIGUA_FUBEN_EVENT" then
		if arg0 == "update" then
			if this:IsVisible() then
				MiniMap_ZDZD_UpdateZdzdState()
			end
		end
	elseif( event =="UPDATE_NETSTATUS") then
	  local strNetState = ""
	  local strOnlineTime = ""
		if arg0 ~= nil and tonumber(arg0) < 250 then
			MiniMap_MiniMap_NetStatus : SetProperty("SetCurrentImage","NetState1")
			strNetState = "Internet trÕng hu¯ng: Không rãnh".."("..tostring(arg0).."ms)"
		elseif arg0 ~= nil and tonumber(arg0) < 500 then
			MiniMap_MiniMap_NetStatus : SetProperty("SetCurrentImage","NetState2")
			strNetState = "Internet trÕng hu¯ng: Bình thß¶ng".."("..tostring(arg0).."ms)"
		elseif arg0 ~= nil and tonumber(arg0) < 2000 then
			MiniMap_MiniMap_NetStatus : SetProperty("SetCurrentImage","NetState3")
			strNetState = "Internet trÕng hu¯ng: Ch§t chµi".."("..tostring(arg0).."ms)"
		elseif arg0 ~= nil and tonumber(arg0) < 3000 then
		    MiniMap_MiniMap_NetStatus : SetProperty("SetCurrentImage","NetState4")
			strNetState = "Internet trÕng hu¯ng: Bª t¡c".."("..tostring(arg0).."ms)"
		else
			MiniMap_MiniMap_NetStatus : SetProperty("SetCurrentImage","NetState4")
			strNetState = "Tình trÕng mÕng: Quá täi (Trên 3000ms)"
		end

		local nFatigueState = tonumber( arg1 )
		local IsNeedFatigue = tonumber( arg2 );
		local OnlineTime = tonumber( arg3 )
		local strOnlineState = "(khöe mÕnh)"

		if( IsNeedFatigue == 1 ) then --?????????
			if( nFatigueState == 1 ) then
				strOnlineState = "(m®t nh÷c)"
			elseif( nFatigueState == 2 ) then
				strOnlineState = "(không khöe mÕnh)"
			end
			strOnlineTime = "#rT±ng th¶i gian trên mÕng:"..tostring( OnlineTime ).." gi¶ "..strOnlineState
		else
			strOnlineState = "";
		end

		strNetDelayMessage = strNetState .. strOnlineTime
		MiniMap_MiniMap_NetStatus : SetToolTip( strNetDelayMessage )
	elseif( event =="SHOW_NEEDREPAIR") then
		-- if tonumber(arg0) == 1 then
			-- MiniMap_EquipEndurance:Show();
			-- MiniMap_EquipEndurance:SetToolTip("#{ZBXL_081009_01}");
		-- else
			MiniMap_EquipEndurance:Hide();
		-- end;
	elseif( event =="SHOW_EQUIPMASTER_INVALID") then
		if tonumber(arg0) == 1 then
			MiniMap_BaiBingJingTong:Show();
			MiniMap_BaiBingJingTong:SetToolTip("#{GJYLK_120517_71}");
		else
			MiniMap_BaiBingJingTong:Hide();
		end;
	elseif( event == "PKMODE_CHANGE" ) then
		Minimap_UpdatePKMode();
	elseif(event == "LEFTPROTECTTIME_CHANGE")then
		-- --b¸ ðÕo phán ð¸nh cùng vînh cØu an toàn th¶i gian
		-- local DT = 0
		-- if arg0 ~= nil then
			-- DT = math.floor( tonumber(arg0)/1000);
		-- end

		-- local ret = DataPool:GetForeverLock()
		-- if ret == true then
			-- MiniMap_SafeTime_Frame:Show();
			-- MiniMap_SafeTimeAnimate:Show();
			-- MiniMap_SafeTime_StopWatch:SetProperty("Timer","");
			-- MiniMap_SafeTime_Frame:SetText("#{BDPD_110107_2}");
			-- if DT <= 0 then
				-- CloseFangDaohao(); --ðóng cØa hß hß thñc thñc b¸ ðÕo nêu lên cØa s±
			-- end
		-- else
			-- MiniMap_SafeTime_Frame:SetText("#{INTERFACE_XML_MINI_02}");
			-- if(DT>0)then
				-- MiniMap_SafeTime_Frame:Show();
				-- MiniMap_SafeTimeAnimate:Show();
				-- MiniMap_SafeTime_StopWatch:SetProperty("Timer",tostring(DT));
			-- else
				 MiniMap_SafeTime_Frame:Hide();
				 MiniMap_SafeTimeAnimate:Hide();
				 CloseFangDaohao();--??????????
			-- end
		-- end
	elseif( event == "OPEN_MINIMAPEXP" ) then
		MiniMap_UpdateLockFlag();
	elseif( event == "FLAH_MINIMAP" ) then
		MiniMap_FlashHuodong();
	elseif( event == "STOP_FLAH_MINIMAP" ) then
		MiniMap_StopFlashHuodong();

	--elseif( event == "SHOW_ACCOUNT_SAFE_ICON") then
	--  lão tài khoän an toàn h® th¯ng
	--	MiniMap_AccountSafeBack:Show();
	--	MiniMap_AccountSafe:SetProperty( "SetCurrentImage","red" );
	--	MiniMap_AccountSafeState:SetProperty( "SetCurrentImage","SafeIcon" );
	--	SetTimer("MiniMap","MiniMap_TimerProc()",60000);		--thiªt trí ðúng gi¶ khí mµt phút ð°ng h° sau ðóng cØa cØa s±
	--	MiniMap_AccountSafeFlash : Show();		--bäo ðäm hµi lóe ra
	
	elseif event == "UPDATE_SKY_TIME" then
		local skyTime = tonumber(arg0)
		local skyHour = math.floor(skyTime / 3600)
		local skyMinute = math.floor(math.mod(skyTime, 3600) / 60)
		local skySecond = math.mod(skyTime, 60)
		local skyTimeString = "Th¶i gian hi®n tÕi: "
		if skyHour < 10 then
			skyTimeString = skyTimeString .. "0"
		end
		skyTimeString = skyTimeString .. tostring(skyHour) .. ":"
		if skyMinute < 10 then
			skyTimeString = skyTimeString .. "0"
		end
		skyTimeString = skyTimeString .. tostring(skyMinute) .. ":"
		if skySecond < 10 then
			skyTimeString = skyTimeString .. "0"
		end
		skyTimeString = skyTimeString .. tostring(skySecond)
		if strNetDelayMessage ~= nil then
			MiniMap_MiniMap_NetStatus:SetToolTip(strNetDelayMessage .. "#r" .. skyTimeString)
		else
			MiniMap_MiniMap_NetStatus:SetToolTip(skyTimeString)
		end
	end

	if( event == "SHOW_SHIMINGRENZHENG_ANIMATA" ) then
		if((not this:IsVisible())) then
			return;
		end

		if(tonumber(arg0) == 1)then
		  if(Variable:GetVariable("System_CodePage") ~= "1258") then
				MiniMap_Fangchengmi_Flash : Show();
				MiniMap_Fangchengmi_Btn :SetToolTip("#{FCMX_90609_2}");
			end
			MiniMap_Fangchengmi_Flash1 : Hide()
			MiniMap_Fangchengmi_Flash1 :SetProperty( "AlwaysOnTop","False" );
			MiniMap_Fangchengmi_Flash : SetProperty( "AlwaysOnTop","True" );
		elseif(tonumber(arg0) == 2)then
		  if(Variable:GetVariable("System_CodePage") ~= "1258") then
				MiniMap_Fangchengmi_Flash1 : Show();
				MiniMap_Fangchengmi_Btn :SetToolTip("#{FCMX_90609_3}");
			end
			MiniMap_Fangchengmi_Flash : Hide();
			MiniMap_Fangchengmi_Flash :SetProperty( "AlwaysOnTop","False" );
			MiniMap_Fangchengmi_Flash1 : SetProperty( "AlwaysOnTop","True" );
		else
			MiniMap_Fangchengmi_Btn :SetToolTip("#{FCMX_90609_1}");
			MiniMap_Fangchengmi_Flash1 : Hide();
			MiniMap_Fangchengmi_Flash : Hide();
		end
	end
	if( event == "MINIMAP_SHOW_SHIMINGRENZHENG_BTN" ) then
		if(not this:IsVisible() ) then
			return;
		end
		if(tonumber(arg0) == 1)then
		  if(Variable:GetVariable("System_CodePage") ~= "1258") then
				MiniMap_Fangchengmi_Btn : Show();
			end
		else
			MiniMap_Fangchengmi_Btn : Hide();
		end
	end

	if (event == "PLAYERASK_INGAME" )  then
		--MiniMap_SuperHelp2:Hide();
		g_myAsk = tonumber(arg0)
	end

	if (event == "MINMAP_PLAYERLIST_SHOW") then
		MiniMap_LiebiaoFunc();
	end

	if (event == "SHOW_BUGFBBTN") then
		if(tonumber(arg0) == 1) then
			MiniMap_BugUpdate:Show();
		elseif(tonumber(arg0) == 0) then
			MiniMap_BugUpdate:Hide();
		end
	end

	if event == "UPDATE_MINIMAP_FENXIAN_STATE" then
		if this:IsVisible() then
			UpdateFenxianState()
			MiniMap_UpdateSceneName()
		end
	end

	if (event == "TODAY_ACTIVE_POINT") then
		--MiniMap_Huoyuehaoli_Ani:Play( true )
	end
	if (event == "WEEK_ACTIVE_POINT") then
		--MiniMap_WeekhuoyuehaoliAnimate:Play( true )
		--local fX = 0
		--local fY = 0
		--fX, fY = this:GetChildOffset("MiniMap_Weekhuoyuehaoli")

		--fX = fX + MiniMap_Weekhuoyuehaoli:GetProperty("AbsoluteWidth") / 2
		--fY = fY + 20
		--local nBoxID = tonumber(arg0)
		--if(nBoxID > 0 and nBoxID < 4) then
			--OpenFreshManGuide(1, 38+nBoxID, fX, fY, "MiniMap", "southwest")
		--end
	end

	if event == "OPEN_MULTILINE_GUIDE" then
		MiniMap_FenxianFlashUpdata(true)
	end

	if (event == "MAILNEW_TIPS" and tonumber(arg0) == 0) then --??????
		g_bNewMailTip = tonumber(arg1)
		if g_bNewMailTip == 0 then
			MiniMap_Mail:Hide()
			MiniMap_MailAnimate:Play( false )
		else
			MiniMap_Mail:Show()
			MiniMap_MailAnimate:Play( true )
		end
	end
	if(event == "MAILNEW_TIPS" and tonumber(arg0) == 1) then
		MiniMap_MailAnimate:Play( false )
	end

	if ( event == "HIDE_TLBB_MAIN" ) then

		this:Hide()
	end
	if ( event == "OPEN_MINMAP" ) then
		if GameProduceLogin:IsWeGameServer() > 0 then
			MiniMap_Forum:Hide();
		end
		this:Show()
	end
	if ( event == "UI_COMMAND" and tonumber(arg0) == 890020 ) then
		OpenFlash()
	end
	--fjs
	--if ( event == "UI_COMMAND" and tonumber(arg0) == 20121011 ) then
		--m· ra tips
		--local fX = 0
		--local fY = 0

		--fX, fY = this:GetChildOffset("MiniMap_Jiayuan_OK")

		--fX = fX + MiniMap_Jiayuan_OK:GetProperty("AbsoluteWidth") / 2
		--fY = fY + 20
		--OpenFreshManGuide(1, 38, fX, fY, "MiniMap", "northeast")
		--return
	--end

	if ( event == "UI_COMMAND" and tonumber(arg0) == 8911071) then   -- ????????
		-- v¸ trí ði«u chïnh  Tân phøc ð±i tân thü   Tân phøc sung sß¾ng nguy®t cái nút lóe ra
		local isShow = Get_XParam_INT(0)
		if isShow == 1 then
			MiniMap_XinfuPlayWarning();
		end
	end

	if ( event == "UI_COMMAND" and tonumber(arg0) == 2018020202) then   -- ????????
		MiniMap_XinShouNew : PlayWarning( 1 );
	end

	if ( event == "UI_COMMAND" and tonumber(arg0) == 89267504) then   -- ???????????
			MiniMap_XinShouNew_Over:Hide()
	end
	if ( event == "UI_COMMAND" and tonumber(arg0) == 89267505) then   -- ???????????
		local isShow = Get_XParam_INT(0)
		if isShow == 1 then
			MiniMap_XinShouNew_Over_tips:Show()
		else
			MiniMap_XinShouNew_Over_tips:Hide()
		end
	end

	if ( event == "UI_COMMAND" and tonumber(arg0) == 89269007) then   -- ??????????? 
		if DataPool:Lua_IsRedPointInUIShow( 38 ) == 1 then
			MiniMap_Shouchongtips:Show()
		else
			MiniMap_Shouchongtips:Hide()
		end
	end
	
	if ( event == "UI_COMMAND" and tonumber(arg0) == 2018012901) then
		-- v¸ trí ði«u chïnh  Tân phøc ð±i tân thü   Tân phøc sung sß¾ng nguy®t cái nút lóe ra
		local isShowIndex = Get_XParam_INT(0)
		if isShowIndex == 1 then	--?????
			MiniMap_XinShouNew:Hide()
			MiniMap_Xinfu:Hide()
			MiniMap_Shouchong:Hide()
			MiniMap_XinShouNew_Over:Hide()
		elseif isShowIndex == 2 then
			MiniMap_XinShouNew:Hide()--?????
			MiniMap_Xinfu:Show()
			MiniMap_Shouchong:Hide()
			MiniMap_XinShouNew_Over:Hide()
		elseif isShowIndex == 3 then--?????? ??
			MiniMap_XinShouNew:Hide()
			MiniMap_Xinfu:Hide()
			MiniMap_Shouchong:Hide()
			MiniMap_XinShouNew_Over:Hide()
		elseif isShowIndex == 4 then--????? ??
			MiniMap_XinShouNew:Hide()
			MiniMap_Xinfu:Hide()
			MiniMap_XinShouNew_Over:Hide()
			MiniMap_UpdateShouKaiButtonStateAck()
		elseif isShowIndex == 5 then--?????
			MiniMap_XinShouNew:Hide()
			MiniMap_XinShouNew_tips:Hide()
			MiniMap_Xinfu:Hide()
			MiniMap_Xinfutips:Hide()
			MiniMap_Shouchong:Hide()
			MiniMap_Shouchongtips:Hide()
			MiniMap_XinShouNew_Over:Hide()
			MiniMap_XinShouNew_Over_tips:Hide()
		end
	end

	if ( event == "UI_COMMAND" and tonumber(arg0) == 2018012902) then
		MiniMap_ShouKaiKa()
	end

	if ( event == "UI_COMMAND" and tonumber(arg0) == 2018013001) then
		local isShow = Get_XParam_INT(0)
		if isShow == 1 then
			MiniMap_XinShouNew_tips:Show()
		else
			MiniMap_XinShouNew_tips:Hide()
		end
	end

	if ( event == "UI_COMMAND" and tonumber(arg0) == 2018013002) then
		if arg1 ~= nil  then
			if tonumber(arg1) == 1 then
					MiniMap_XinShouNew_tips:Show()
			elseif tonumber(arg1) == 0 then
					MiniMap_XinShouNew_tips:Hide()
			end
		end

	end

	if event == "HIDE_THIS_UI" then
		if this:IsVisible() then
			this:Hide()
		else
			if GameProduceLogin:IsWeGameServer() > 0 then
				MiniMap_Forum:Hide();
			end
			this:Show()
		end
	end

	if event == "ACC_CHANGE_TIPS" then
		MiniMap_ChangeButtonTip()
	end

	if ( event == "UI_COMMAND" and tonumber( arg0 ) == 8898531 ) then
		MiniMapMFShouKaiKaStep[ 1 ] = Get_XParam_INT( 0 );
		MiniMapMFShouKaiKaStep[ 2 ] = Get_XParam_INT( 1 );
		MiniMapMFShouKaiKaStep[ 3 ] = Get_XParam_INT( 2 );
		MiniMapMFShouKaiKaStep[ 4 ] = Get_XParam_INT( 3 );
		nShouChongLimitTime = Get_XParam_INT( 4 );
		-- ð±i m¾i BtntrÕng thái
		MiniMap_UpdateShouKaiButtonStateAck();
	end

	if ( event == "UNIT_LEVEL" ) then
		local nLevel = Player:GetLevel();
		if ( nLevel == 15 ) then
			-- thü khai ca cái nút trÕng thái
			MiniMap_UpdateShouKaiButtonStateReq();
		end
	end

	if ( event == "UI_COMMAND" and tonumber( arg0 ) == 20141007 ) then
		g_OpenServiceCenter = Get_XParam_INT( 0 );
		g_AccVipLevel = Get_XParam_INT( 1 );
		if 1 ~= g_OpenServiceCenter and GameProduceLogin:IsWeGameClient() <= 0 then
			MiniMap_Kefu:Show()
		else
			MiniMap_Kefu:Show()
		end
	end

	if event == "UPDATE_POINT" then
		--MiniMap_UpdateShouKaiButtonStateAck()
	end

	if ( event == "SHOW_GUILDWARRANK_ANIMI" ) then
		local type = arg0;
		if(arg0=="show")then
			if  KVKInterface:IsInKVKServer() == 1 or IsInTServer() == 1	then
				MiniMap_XuanZhan:SetProperty("WarningAnimation","Bang_Xuanzhan_FlashK");
			else
				MiniMap_XuanZhan:SetProperty("WarningAnimation","Bang_Xuanzhan_Flash");
			end

			MiniMap_XuanZhan:Show()
			MiniMap_XuanZhan : PlayWarning( 1 )
		else
			MiniMap_XuanZhan:Show()
			MiniMap_XuanZhan : PlayWarning( 0 )
		end
	end

	if event == "QUESTIONNAIRE" then

		if tonumber(arg0) == 0 then
			if tonumber(arg1) ~= nil and tonumber(arg2) ~= nil then
				MiniMap_Questionnaire(tonumber(arg1) ,tonumber(arg2) )
			end
		elseif tonumber(arg0) == 1 then
			MiniMap_Questionnaire_OpenURL()
		end
		return
	end

	if event == "BATTLE_ASSIST_EVENT" then
		MiniMap_ZDZD_UpdateZdzdState()
	end
	if event == "HIDE_ON_SCENE_TRANSED" then
		local curSceneID = GetSceneID(); --
		if curSceneID == 999 then
			MiniMap_Placename:Hide()
			MiniMap_Coordinate:Hide()
			MiniMap_Placename2:Show()
			MiniMap_Placename2:SetText("#{FHCL_240708_381}")
			
		else
			MiniMap_Placename:Show()
			MiniMap_Coordinate:Show()
			MiniMap_Placename2:Hide()
		end
	end
end
function MiniMap_OnShown()

	if g_Questionnaire == 1 then
		return
	end

	local UI_ID = Get_XParam_INT(0)
	if UI_ID == 1 then
		local  iscansee = Get_XParam_INT(1);
		if iscansee == 1 then
			--MiniMap_JiangHu:Hide();
			MiniMap_PlayerAsk2_Bn:Show();
			MiniMap_PlayerAsk2:Show();
			MiniMap_PlayerAsk2:SetToolTip("#{TLDC_110512_02}")
			g_diaochaAsk = tonumber(arg0)
		else
			MiniMap_PlayerAsk2_Bn:Hide();
			MiniMap_PlayerAsk2:Hide();
			MiniMap_JiangHu:Show();
		end
	end
end
function MiniMap_TimerProc()
	KillTimer("MiniMap_TimerProc()");		--?????
	--MiniMap_AccountSafeBack:Hide();
	MiniMap_AccountSafeFlash :Hide();

end

function MiniMap_FlashHuodong()

	--MiniMap_NetStatus_Flash:Play( true );
end

function MiniMap_StopFlashHuodong()
	--MiniMap_NetStatus_Flash:Play( false );
end

function MiniMap_UpdateLockFlag()
	local level = Player:GetData( "LEVEL" );
	if( Player:IsHavePassword() == nil ) then
		return
	elseif( Player:IsHavePassword() == 0 ) then --????????????
		MiniMap_SafeLock:SetProperty( "SetCurrentImage","red" );
		MiniMap_SafeLockState:SetProperty( "SetCurrentImage","Unlock" );
		if g_flash == 0 then
			MiniMap_SafeLockFlash:Show();
		end
	else
		MiniMap_SafeLock:SetProperty( "SetCurrentImage","green" );
		MiniMap_SafeLockFlash:Hide();

		--không có b¸ khóa li«n bi¬u hi®n khai khai khóa hình änh
		if ( Player:IsLocked() == nil ) then
			return
		elseif ( Player:IsLocked() == 0 ) then
			MiniMap_SafeLockState:SetProperty( "SetCurrentImage","Lock" );
		else
			MiniMap_SafeLockState:SetProperty( "SetCurrentImage","Unlock" );
		end
	end
	--mông tØ kh¯ng chª
	if( tonumber( level ) <= 15 ) then
		MiniMap_SafeLock:SetProperty( "SetCurrentImage","gray" );
		MiniMap_SafeLockState:SetProperty( "SetCurrentImage","Unlock" );
		MiniMap_SafeLockFlash:Hide();
	end

	if( tonumber( IsInStall() ) == 1 ) then
		MiniMap_SafeLock:SetProperty( "SetCurrentImage","gray" );
		MiniMap_SafeLockFlash:Hide();
	end
end


function Minimap_UpdatePKMode()
	local nPKMode = Player:GetPKMode();
	if( tonumber( nPKMode ) == 0 ) then
		MiniMap_PK_Mode:SetProperty( "SetCurrentImage", "Peace" );
	else
		MiniMap_PK_Mode:SetProperty( "SetCurrentImage", "War" );
	end

	local strPKMode = ""
	if( tonumber( nPKMode ) == 0 ) then
		--MiniMap_PK_Mode: SetToolTip("hòa bình");
		strPKMode = "Hòa bình \nThØ hình thÑc hÕ chï có th¬ Phän Kích công kích chính mình ngß¶i ch½i, không th¬ chü ðµng công kích ngß¶i ch½i khác."
	elseif( tonumber( nPKMode ) == 1 ) then
		--MiniMap_PK_Mode:SetToolTip( "PK_FREE_FOR_ALL" );
		strPKMode = "Cá nhân h²n chiªn"

	elseif( tonumber( nPKMode ) == 2 ) then
		--MiniMap_PK_Mode:SetToolTip( "PK_FREE_FOR_MORAL" );
		strPKMode = "Thi®n ác hình thÑc \nThØ hình thÑc hÕ có th¬ công kích sát khí l¾n h½n 0 ngß¶i ch½i."

	elseif( tonumber( nPKMode ) == 3 ) then
		--MiniMap_PK_Mode:SetToolTip( "PK_FREE_FOR_TEAM" );
		strPKMode = "T± ðµi h²n chiªn"

	elseif( tonumber( nPKMode ) == 4 ) then
		--MiniMap_PK_Mode:SetToolTip( "PK_FREE_FOR_GUILD" );
		strPKMode = "Bang phái ð°ng minh h²n chiªn"
		--if IsInTServer() == 1 then
			--strPKMode = "#{TFJCGZ_20200817_22}"
		--end

	elseif( tonumber( nPKMode ) == 5 ) then
		strPKMode = "#{TDGZ_XML_19}"
	elseif( tonumber( nPKMode ) == 7 ) then
		strPKMode = "#{KVKBH_140124_48}"
	elseif( tonumber( nPKMode ) == 9) then
		strPKMode = "#{SLJC_150811_581}"
	end

	local strTime = ""
	local iTime = Player:GetTimeToPeace()

	if( -1 ~= iTime ) then
	    iTime = math.floor( iTime / 1000 )
	    local iSec = math.mod( iTime, 60 )
	    local iMin = math.floor( iTime / 60 )

	    --strTime ="#r(". . (tonumber(iTime)). . "Giây sau c¡t ðªn hòa bình ho£c thi®n ác hình thÑc)"
	    if( iMin > 0 ) then
	        strTime = "#r"..(iMin).." phút "..( tonumber(iSec) ).."Sau vài giây s¨ chuy¬n v« hình thÑc Hòa bình ho£c Thi®n ác"
	    else
	        strTime = "#r"..( tonumber(iSec) ).."Sau vài giây s¨ chuy¬n v« hình thÑc Hòa bình ho£c Thi®n ác"
	    end

	end

	MiniMap_PK_Mode:SetToolTip( strPKMode..strTime )


end
			--IMAGE_TYPE_Animy	= 0, //  ð¸ch nhân
			--IMAGE_TYPE_ExpNpc	= 1, //  ð£c thù npc
			--IMAGE_TYPE_Team		= 2, // ðµi hæu
			--IMAGE_TYPE_Player	= 3, //  khác ngß¶i ch½i
			--IMAGE_TYPE_ExpObj	= 4, //  tª bào sinh trß·ng
			--IMAGE_TYPE_Active	= 5, //  kích hoÕt phß½ng hß¾ng ði¬m
			--IMAGE_TYPE_ScenePos = 6, //  trß¶ng cänh khiêu chuy¬n ði¬m
			--IMAGE_TYPE_Flash	= 7, //  loang loáng ði¬m
			--IMAGE_TYPE_Pet		= 8, //  süng v§t
			--IMAGE_TYPE_Direction = 9, //  phß½ng hß¾ng mûi tên
function UpdateMinimapState()

		this:Show();
		MiniMap_PosModify();
		Minimap_CoordinateUpdate();
		Minimap_UpdatePKMode();
		MiniMap_ZDZD_UpdateZdzdState()
end

--ð±i m¾i phân tuyªn cái nút bi¬u hi®n
function UpdateFenxianState()
MiniMap_Fenxian:Hide()
end

function MiniMap_Update( filename )

	local sceneX, sceneY;
	sceneX,sceneY = GetSceneSize();
	MiniMap_MapArea:SetSceneFileName( sceneX,sceneY,filename,1); 	--????????????????
	MiniMap_Frame:SetForce();
end

function MiniMap_PosModify()
	if( this:IsVisible() ) then
		MiniMap_MapArea:UpdateFlag();
	end
end

function  MiniMap_OpenMinimapExp()

	OpenMinimap( "MinimapExp" );
	this:Hide();


end

function Minimap_Max()
	MiniMap_CloseButtons:Show()
	MiniMap_OpenButtons:Hide()
	MiniMap_Background_Frame:Show();
end

function Minimap_Min()
	MiniMap_CloseButtons:Hide()
	MiniMap_OpenButtons:Show()
	MiniMap_Background_Frame:Hide();
end

function Minimap_CoordinateUpdate()

	local coordinatex,coordinatey,direct;
	coordinatex, coordinatey = MiniMap_MapArea:GetMouseScenePos();
	MiniMap_Coordinate:SetText( "#cFDFF73"..tostring( coordinatex ).."  "..tostring( coordinatey ) );

	local hour = GetCurrentTime() + 1;
	MiniMap_ChineseTime:SetProperty("SetCurrentImage", "Time"..tostring( hour ) );

	if hour ~= g_MiniMap_NowDot and TimeDot[g_MiniMap_NowDot] ~= nil and TimeDot[hour] ~= nil then--??????????????
		--local oldTIme = g_MiniMap_NowDot
		TimeDot[g_MiniMap_NowDot]:Hide()
		TimeDot[hour]:Show();
		g_MiniMap_NowDot = hour--???????
		--PushDebugMessage("Minimap_CoordinateUpdateChangeHour:Old"..tostring(oldTIme).."newTime:"..tostring(g_MiniMap_NowDot))
	end
end

function MiniMap_HandleAccKey( op )
	if(op == "acc_zoommap" and this:IsVisible()) then
		MiniMap_OpenMinimapExp();
	elseif(op == "acc_resetcamera") then
		ResetCamera();
	elseif(op == "acc_worldmap") then
		ToggleLargeMap();
	end
end

function Do_OpenAutoSearch()
	OpenAutoSearch();
end

--function MiniMap_JiaYuanClick()
	--Clear_XSCRIPT()
		--Set_XSCRIPT_Function_Name( "OnOpenTLBBHome" )
		--Set_XSCRIPT_ScriptID( 890020 )
		--Set_XSCRIPT_ParamCount(0)
	--Send_XSCRIPT()

	--if "MiniMap" == GetFreshManGuideOwner() then
       -- CloseFreshManGuide()      --ðß½ng dçn ðß¶ng uichï hß¾ng bän m£t biên, m¾i c¥n hß·ng Ñng
  -- end

--end

--function MiniMap_JiaYuanOpen()
	--OpenFlash()
--end

function MiniMap_YuanBaoFunc()
	if (IsWindowShow("XuanShop")) then
		--CloseWindow("XuanShop", true);
		ToggleXuanShop()
	elseif (IsWindowShow("ShowShop")) then
		PushEvent("TOGGLE_SHOWSHOP")
	else
		ToggleYuanbaoShop()
	end
end

-- sinh ðµng ngß¶i ch½i t£ng häo l­  by cys
function MiniMap_HuoyuehaoliFunc()
	OpenHuoYueHaoLi()
	--MiniMap_Huoyuehaoli_Ani:Play( false );
end

--Chu sinh ðµng häo l­   by liubo
function MiniMap_WeekHuoyuehaoliFunc()
	OpenWeekHuoyuehaoli()
	--MiniMap_WeekhuoyuehaoliAnimate:Play( false );
end
function MiniMap_OpenSafeTimeDlg()
	OpenSafeTime();
end

function MiniMap_LockFunc()
	g_flash = 1
MiniMap_SafeLockFlash:Hide()
	local leader = Player:IsLeader();
  if(leader == 1) then
  else
		if(Player:InTeamFollowMode()) then
			PushDebugMessage("#{GMAI_Base_Info_Team_Follow_Staus}")
			PushDebugMessage("#{GMAI_Base_Info_Not_Allow_Operate}")
			return
		end
	end


	if( tonumber( IsInStall() ) == 0 ) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("OnDefaultEvent");
			Set_XSCRIPT_ScriptID(808007);
			Set_XSCRIPT_Parameter(0,808007);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	end
end

function MiniMap_GotoDirectly()
	local coordinatex,coordinatey;
	coordinatex, coordinatey = MiniMap_MapArea:GetMouseScenePos();
	AutoRunToTarget(coordinatex, coordinatey);
end

function MiniMap_NetStatus_MouseEnter()
end

function MiniMap_NetStatus_MouseLeave()

end

function MiniMap_NetStatus_MouseLButtonDown()
	--OpenTodayCampaignList();
	--MiniMap_NetStatus_Flash:Play( false );
end

function MiniMap_AccountSafeFunc()
	--MiniMap_AccountSafeBack:Hide();
	MiniMap_AccountSafeFlash : Hide();
	OpenWordrefence("AccountSafe");
end

function MiniMap_Fangchengmi_Click()
	OpenFangChenMiInfoDlg();
end

function MiniMap_PlayerAsk_Bn_Clicked()
	local menpai = Player:GetData("MEMPAI");
	local strName = "";

	-- nh§n ðßþc môn phái tên.
	if(0 == menpai) then
		strName = "Thiªu Lâm";

	elseif(1 == menpai) then
		strName = "Minh Giáo";

	elseif(2 == menpai) then
		strName = "Cái Bang";

	elseif(3 == menpai) then
		strName = "Võ Ðang";

	elseif(4 == menpai) then
		strName = "Nga Mi";

	elseif(5 == menpai) then
		strName = "Tinh Túc";

	elseif(6 == menpai) then
		strName = "Thiên Long";

	elseif(7 == menpai) then
		strName = "Thiên S½n";

	elseif(8 == menpai) then
		strName = "Tiêu Dao";

	elseif(9 == menpai) then
		strName = "Tñ do";

	elseif(10== menpai) then
		strName = "Mµ Dung";

	elseif(11== menpai) then
		strName = "Ðß¶ng Môn";

	elseif(12== menpai) then
		strName = "QuÖ C¯c";
	elseif(13== menpai) then
		strName = "Ðào Hoa Ðäo"; --???
	elseif(14== menpai) then
		strName = "Tuy®t tình c¯c"; 
	elseif(15== menpai) then--menpai15 mptodo
		strName = "Ác nhân c¯c"; 
	end

	local urlStr = "{gameName:tlbb";
	urlStr = urlStr..",accountId:"..Player:GetData("ACCOUNTNAME");

	local idWorld = Variable:GetVariable("Login_World")
	if idWorld ~= nil then
		urlStr = urlStr..",serverId:"..idWorld
	end

	urlStr = urlStr..",roleName:"..Player:GetName()

	local szGuid = GetSelfGUID();
	urlStr = urlStr..",roleId:"..ConvertGuidToShow( szGuid )
	urlStr = urlStr..",roleGrade:"..Player:GetData("LEVEL")
	urlStr = urlStr..",vipGrade:"..DataPool:GetAccVipLevel()
	urlStr = urlStr..",Profession:"..strName	--??
	urlStr = urlStr..",gameVersion:"..GetGameVersion();
	urlStr = urlStr.."}";

	local vcode = CalciDiaoYanVCode(urlStr.."345341234567353534/Vo48a31bd=");   --???SECRET_KEY
	urlStr = ConvertStringToURLCoding(urlStr)
	GameProduceLogin:OpenURL( GetWeblink("WEB_ACTIVITY_SEARCH")..tostring(g_myAsk).."/?appdata="..urlStr.."&vcode="..vcode );
	--MiniMap_SuperHelp2:Show();
end

function MiniMap_LiebiaoFunc()
	Guild:AskGuildNameList();
end

function MiniMap_KeFu()
	-- GM tool (owner 13/10/2026): same call as MiniMap_LuzhiFunc: script 100010 ClientCall 76 -> FjqhGmTool (GM accounts only)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("ClientCall");
		Set_XSCRIPT_ScriptID(100010);
		Set_XSCRIPT_Parameter(0,76);
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
end
--bugt£ng lÕi
function MiniMap_BugFeedBack()
	OpenBugFeedBack();
end
function MiniMap_PlayerAsk2_Bn_Clicked()

	if g_Questionnaire == 1 then
		-- Clear_XSCRIPT()
			-- Set_XSCRIPT_Function_Name("ClickQuestionnaire")
			-- Set_XSCRIPT_ScriptID(880048)
			-- Set_XSCRIPT_ParamCount(0)
		-- Send_XSCRIPT()
--	else
--		Clear_XSCRIPT();
--			Set_XSCRIPT_Function_Name("AskQuestion");
--			Set_XSCRIPT_ScriptID(889396);
--			Set_XSCRIPT_ParamCount(0);
--		Send_XSCRIPT();
	end

	--MiniMap_PlayerAsk2_Bn:Hide();
	--MiniMap_PlayerAsk2:Hide();
	--MiniMap_JiangHu:Show();
end

--bßu ki®n nêu lên
function MinMap_Mail_ClickFlash()
	PushEvent("UPDATE_MESSAGEMAIL",g_bNewMailTip)
	--MiniMap_MailAnimate:Play( false )
end


function MiniMap_ChangeButtonTip()
	local noChatActiveMode = Variable:GetVariable("NonChatActive");
	if noChatActiveMode == "1" then
		MiniMap_North				:SetToolTip("#{JPYD_130822_12}")
		MiniMap_Liebiao			:SetToolTip("#{JPYD_130822_18}")
		MiniMap_AutoSearch	:SetToolTip("#{JPYD_130822_13}")
		MiniMap_WorldMap		:SetToolTip("#{JPYD_130822_16}")
		MiniMap_Plot				:SetToolTip("#{JPYD_130822_14}")
	else
		MiniMap_North				:SetToolTip("#{INTERFACE_XML_869}")
		MiniMap_Liebiao			:SetToolTip("#{FJWJ_081106_01}")
		MiniMap_AutoSearch	:SetToolTip("#{INTERFACE_XML_983}")
		MiniMap_WorldMap		:SetToolTip("#{INTERFACE_XML_645}")
		MiniMap_Plot				:SetToolTip("#{INTERFACE_XML_233}")
	end
end

--chuyªt kª Tân An toàn bµ trung tâm
function MiniMap_OpenSafeCenterDlg()
	--OpenSafeCenter();
	if IsMinorPwdSetup() == 1 then
		OpenChangeMinorPasswordDlg();
		return
	end

    OpenSetMinorPasswordDlg();
end

--**********************************
--Tá Khai Tân phøc sung sß¾ng nguy®t   -- hi®n tÕi ðúng m¯t thü sung sß¾ng nguy®t
--**********************************
function MiniMap_XinfuOpen()
--	if(IsWindowShow("ServerNew")) then
--		CloseWindow("ServerNew", true)
--		return
--	end
--
--	--· Kphøc không hi®n th¸ Tân phøc sung sß¾ng nguy®t m£t biên
--	if KVKInterface:IsInKVKServer() == 1 then
--		PushDebugMessage("#{XFHD_140919_16}")
--		return
--	end
--
--	--· Tphøc cûng không bi¬u hi®n Tân phøc sung sß¾ng nguy®t m£t biên
--	if IsInTServer() == 1 then
--		PushDebugMessage("#{XFHD_140919_17}")
--		return
--	end
--
--	-- ðµng thái nêu lên
--	MiniMap_Xinfu : PlayWarning( 0 );
--	-- Tá Khai dçn ðß¶ng m£t biên
--	Clear_XSCRIPT()
--		Set_XSCRIPT_Function_Name( "OnOpenXinFuHuanLeYue" )
--		Set_XSCRIPT_ScriptID( 890933 )
--		Set_XSCRIPT_ParamCount(0)
--	Send_XSCRIPT()
	if(IsWindowShow("XinShouYue")) then
		CloseWindow("XinShouYue", true)
		return
	end

	--· Kphøc không hi®n th¸ tân thü sung sß¾ng nguy®t m£t biên
	--if KVKInterface:IsInKVKServer() == 1 then
	--	PushDebugMessage("#{XFHD_140919_16}")
	--	return
	--end

	--· Tphøc cûng không bi¬u hi®n Tân phøc sung sß¾ng nguy®t m£t biên
	-- if IsInTServer() == 1 then
	-- 	PushDebugMessage("#{XSHLY_150522_2}")
	-- 	return
	-- end

	--tranh phách TrÕi phøc vø khí không hi®n th¸
	if IsZbs2018SpeicalServer() >= 1 then
		PushDebugMessage("#{WCBS_180307_20}")
		return
	end

	if IsDfsSpeicalServer() >= 1 then
		PushDebugMessage("#{SJDF_190603_01}")
		return
	end
	
	-- ðµng thái nêu lên
	MiniMap_Xinfu : PlayWarning( 0 );
	-- Tá Khai dçn ðß¶ng m£t biên
	-- Clear_XSCRIPT()
		-- Set_XSCRIPT_Function_Name( "OnOpenXinShouHuanLeYue" )
		-- Set_XSCRIPT_ScriptID( 891107 )
		-- Set_XSCRIPT_ParamCount(0)
	-- Send_XSCRIPT()
end

--**********************************
--Tân phøc sung sß¾ng nguy®t cái nút lóe ra  -- hi®n tÕi ðúng m¯t thü sung sß¾ng nguy®t
--**********************************
function MiniMap_XinfuPlayWarning( )
	MiniMap_Xinfu : PlayWarning( 1 );
end

function MiniMap_RedPointShow( IsShow )
	if MiniMap_Xinfutips == nil then
		return
	end
	if IsShow == 1 then
		MiniMap_Xinfutips:Show()
	else
		MiniMap_Xinfutips:Hide()
	end
end

--**********************************
-- thü khai ca UI
--**********************************
function MiniMap_UpdateShouKaiKaUI( nIndex )

	-- c¤p b§c
	local nLevel = Player:GetLevel();
	if ( nLevel < 15 ) then
		MiniMap_Shouchong : Hide();
		return
	end

	-- ba ðáng thß·ng cho  cùng  hÕn khi thß·ng cho
	local Count = 0;
	for i = 1, table.getn( MiniMapMFShouKaiKaStep ) do
		if ( MiniMapMFShouKaiKaStep[ i ] == 1 ) then
			Count = Count + 1;
		end
	end
	if ( Count >= table.getn( MiniMapMFShouKaiKaStep ) ) then
		
		MiniMap_Shouchong : Hide();
		return
	end

	-- ti«n ba ðáng thß·ng cho lînh xong, hÕn khi thß·ng cho siêu khi
	if ( Count >= table.getn( MiniMapMFShouKaiKaStep ) - 1 and nShouChongLimitTime == -2 ) then
		
		MiniMap_Shouchong : Hide();
		return
	end
	-- ti«n ba ðáng thß·ng cho lînh xong, hÕn khi thß·ng cho chßa ðÕt thành
	if ( Count >= table.getn( MiniMapMFShouKaiKaStep ) - 1 and nShouChongLimitTime == 0 ) then
		MiniMap_Shouchong : Hide();
		return
	end

	-- bi¬u hi®n /che d¤u
	MiniMap_Xinfu:Hide()  --???????

	if IsTBFinalServer() <= 0 then
		MiniMap_Shouchong : Show();

		if DataPool:Lua_GetUpdateTipsFlag( 38 ) == 1 then
			MiniMap_Shouchongtips:Show()
		else
			MiniMap_Shouchongtips:Hide()
		end
	end

end

--**********************************
-- thïnh c¥u thü khai ca cái nút trÕng thái
--**********************************
function MiniMap_UpdateShouKaiButtonStateReq()

	-- c¤p b§c
	local nLevel = Player:GetLevel();
	if ( nLevel < 15 ) then
		return
	end

	-- ch¤p hành k¸ch bän g¯c
	-- Clear_XSCRIPT()
		-- Set_XSCRIPT_Function_Name( "UpdateBtnState" ); 		-- k¸ch bän g¯c hào
		-- Set_XSCRIPT_ScriptID( 889853 );						-- k¸ch bän g¯c ðánh s¯
		-- Set_XSCRIPT_ParamCount( 0 );						-- tham s¯ cái s±
	-- Send_XSCRIPT()

end

--**********************************
-- t£ng lÕi thü khai ca cái nút trÕng thái
--**********************************
function MiniMap_UpdateShouKaiButtonStateAck()

	-- ð±i m¾i UI
	MiniMap_UpdateShouKaiKaUI()
end

--**********************************
-- thü khai ca
--**********************************
function MiniMap_ShouKaiKa( )

	if IsInTServer() == 1 then
--		PushDebugMessage("#{BHKF_140909_327}")
		return
	end
	-- Tá Khai UI
	OpenShouKaiKaUI();

end

--**********************************
-- thïnh c¥u Tá Khai
--**********************************
function MiniMap_ClickFourLuckyBoy( )
	if(IsWindowShow("XinShouYue")) then
		CloseWindow("XinShouYue", true)
		return
	end
	if(IsWindowShow("XinShouNew")) then
		CloseWindow("XinShouNew", true)
		return
	end
	if(IsWindowShow("XinShouNew_Over")) then
		CloseWindow("XinShouNew_Over", true)
		return
	end
	if(IsWindowShow("PayReward")) then
		CloseWindow("PayReward", true)
		return
	end

	MiniMap_Xinfu:PlayWarning( 0 );
	MiniMap_XinShouNew:PlayWarning( 0 );
	PushEvent("UI_COMMAND",8889071)

end
--**********************************
--	Tá Khai di­n ðàn
--**********************************
function MiniMap_OpenForum()
    -- r29 (ui-fixes): the "Cong" button opens the universal teleport window (server 100010 ClientCall 9995 -> UI 20170503)
    Clear_XSCRIPT()
    Set_XSCRIPT_Function_Name("ClientCall")
    Set_XSCRIPT_ScriptID(100010)
    Set_XSCRIPT_Parameter(0, 9995)
    Set_XSCRIPT_ParamCount(1)
    Send_XSCRIPT()
	CloseFreshManGuide();
	MiniMap_Forum : PlayWarning( 0 )
	MiniMap_Forum : SetToolTip("Truy«n t¯ng vÕn nång: ch÷n n½i ðªn, dùng ðßþc · m÷i n½i")
end

--**********************************
--	Tá Khai di­n ðàn cái nút di ðµng tips
--**********************************
function MiniMap_OpenForumTips(srvTime)

	--if srvTime < 20141225 or srvTime > 20141231 then
	--	return
	--end

	local fX = 0
	local fY = 0

	fX, fY = this:GetChildOffset("MiniMap_Forum")

	fX = fX
	fY = fY + 10
	OpenFreshManGuide(1, 62, fX, fY, "MiniMap", "southwest")
	--ð° tiêu lóe ra
	MiniMap_Forum : PlayWarning( 1 )

	MiniMap_Forum : SetToolTip("")

	--thiªt trí lóe ra th¶i gian phøc h°i
	SetTimer("MiniMap", "MiniMap_PlayWarning()",g_BBSFlashdown)

end

--===============================================
-- lóe ra th¶i trß¾c kªt thúc ()
--===============================================
function MiniMap_PlayWarning()
	--ð° tiêu lóe ra biªn m¤t
	MiniMap_Forum : PlayWarning( 0 )
	MiniMap_Forum : SetToolTip("Truy«n t¯ng vÕn nång: ch÷n n½i ðªn, dùng ðßþc · m÷i n½i")
	--di ðµng tipsbiªn m¤t
	CloseFreshManGuide()
	--lóe ra th¶i trß¾c ðình chï
	KillTimer("MiniMap_PlayWarning()")
end

function MiniMap_XuanZhanList()

end

--phân tuyªn
function MiniMap_FenxianClicked()
	DataPool:OpenFenxianDlg()
	MiniMap_FenxianFlashUpdata(false)
end

function MiniMap_Questionnaire(nShow , nFlash)

	if nShow == 1 then
		MiniMap_PlayerAsk2_Bn:Show()

		if nFlash == 0 then
			MiniMap_PlayerAsk2:Show()
			MiniMap_PlayerAsk2:SetToolTip("#{TLDC_110512_02}")
			KillTimer("MiniMap_QuestionnaireTick()")
			SetTimer("MiniMap","MiniMap_QuestionnaireTick()", 10000)
			g_QuestionnaireTickCount = 0
		else
			MiniMap_PlayerAsk2:Hide()
		end
		g_Questionnaire = 1
	else
		MiniMap_PlayerAsk2_Bn:Hide()
		MiniMap_PlayerAsk2:Hide()
		g_Questionnaire = 0
	end
end

function MiniMap_QuestionnaireTick()

	g_QuestionnaireTickCount = g_QuestionnaireTickCount + 1
	if g_QuestionnaireTickCount >= 3 then
		MiniMap_PlayerAsk2:Hide()
		KillTimer("MiniMap_QuestionnaireTick()")

	end
end

function MiniMap_Questionnaire_OpenURL()
	MiniMap_PlayerAsk2:Hide()
	GameProduceLogin:OpenURL( GetWeblink("WEB_TLDIAOYAN") )
end

--vû khí  phòng ðü  võ ðü  Long Vån  Linh Bài  hào hi®p ¤n  võ h°n  trân thú
function MiniMap_EquipEnduranceToolTip(wuqi,fangju,wuju,longwen,lingpai,haoxiayin,wuhun,zhenshou)
	local tooltip=""
	local equipStr=""
	if wuqi>0 then
		equipStr="#{XHRYH_170608_03}"--??
	end
	if fangju>0 then
		if equipStr~="" then
			equipStr=equipStr.."#{XHRYH_170608_02}"
		end
		equipStr=equipStr..fangju.."#{XHRYH_170608_04}"
	end
	if wuju>0 then
		if equipStr~="" then
			equipStr=equipStr.."#{XHRYH_170608_02}"
		end
		equipStr=equipStr..wuju.."#{XHRYH_170608_05}"
	end
	if longwen>0 then
		if equipStr~="" then
			equipStr=equipStr.."#{XHRYH_170608_02}"
		end
		equipStr=equipStr.."#{XHRYH_170608_06}"
	end
	if lingpai>0 then
		if equipStr~="" then
			equipStr=equipStr.."#{XHRYH_170608_02}"
		end
		equipStr=equipStr.."#{XHRYH_170608_07}"
	end
	if equipStr~="" then
		tooltip=ScriptGlobal_Format("#{XHRYH_170608_01}",equipStr)
	end
	if haoxiayin>0 then
		if tooltip~="" then
			tooltip=tooltip.."#r"
		end
		tooltip=tooltip.."#{XHRYH_170608_08}"
	end
	if wuhun>0 then
		if tooltip~="" then
			tooltip=tooltip.."#r"
		end
		tooltip=tooltip.."#{XHRYH_170608_09}"
	end
	if zhenshou>0 then
		if tooltip~="" then
			tooltip=tooltip.."#r"
		end
		tooltip=tooltip.."#{XHRYH_170608_10}"
	end
	MiniMap_EquipEndurance:SetToolTip(tooltip);
end

function MiniMap_EquipRepair_MouseEnter()
	if((not this:IsVisible())) then
		return;
	end
	-- local wuqi,fangju,wuju,longwen,lingpai,haoxiayin,wuhun,zhenshou=LifeAbility:GetEquipRepairInfo()
	-- MiniMap_EquipEnduranceToolTip(wuqi,fangju,wuju,longwen,lingpai,haoxiayin,wuhun,zhenshou)
end

function MiniMap_MapName_MouseEnter()
	local full = GetCurrentSceneName() or ""
	if GetSceneID() == 999 then full = "" end
	MiniMap_Placename : SetToolTip(full)
end

function MiniMap_ZDZD_UpdateZdzdState()
	if BattleAssist:IsWorking() then
		local keystr = ScriptGlobal_Format("#{ZDZD_200724_04}",SystemSetup:GetAcceFullTip(56 + 10))
		MiniMap_AutoAttack_Button:SetToolTip("#{ZDZD_200724_03}")
		
		MiniMap_AutoAttack_Button:Show()
		MiniMap_AutoAttack_Button_Off:Hide()
	else
		local keystr = ScriptGlobal_Format("#{ZDZD_200724_02}",SystemSetup:GetAcceFullTip(56 + 10))
		MiniMap_AutoAttack_Button_Off:SetToolTip("#{ZDZD_200724_01}")
		MiniMap_AutoAttack_Button_Off:Show()
		MiniMap_AutoAttack_Button:Hide()
	end
end

-- m· ra tñ ðµng chiªn ð¤u
function MiniMap_ZDZD_OnClick()
    local nMenpai = Player:GetData("MEMPAI")
    
	if nMenpai== 9 then
        return
    end	
	
	if BattleAssist:IsWorking() then
		-- m· ra tñ ðµng chiªn ð¤u
		PushEvent("TRIGGER_ZIDONGZHANDOU","stop")
	else
		-- ðóng cØa tñ ðµng chiªn ð¤u
		PushEvent("TRIGGER_ZIDONGZHANDOU","start")
	end
end

--m· ra thu
function MiniMap_LuzhiFunc()
	-- StartTLBBRecorderByMain()
	Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("ClientCall");
			Set_XSCRIPT_ScriptID(100010);
			Set_XSCRIPT_Parameter(0,76);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
end

-- ki¬m tra m· ra tñ ðµng ðánh bän sao ði«u ki®n
function MiniMap_CheckOpenAutoFB()
	if not BattleAssist:CheckConditions("FB") then
		return 0
	end

	-- ki¬m tra Càn Khôn h° buff
	local left_time = Player:CheckBuffImpactExist(343)
	if left_time == nil then
		MessageBoxSelf3("MiniMap_OnComfirmed_QianKun", {
			["Content"] = "#{NGGZ_230511_3}", --???????????????????????????????????????
			["Type"] = "YesNo"
		})
		return 0
	elseif left_time < 1200 then
		MessageBoxSelf3("MiniMap_OnComfirmed_QianKun", {
			["Content"] = "Càn Khôn h° còn th×a th¶i gian không ðü 20 phút, quá hÕn sau s¨ không h« tñ ðµng nh£t v§t ph¦m, hay không xác nh§n tiªp tøc m· ra tñ ðµng chiªn ð¤u?",
			["Type"] = "YesNo"
		})
		return 0
	end
	
	return 1
end

-- ðÕn song H°i ði®u
function MiniMap_OnComfirmed_QianKun(strRet)
	if nil == strRet then
		return
	end
	if "Yes" == strRet or "Ok" == strRet then
		local fb_key, _ = AutoAttack_Button_GetFBKeyAndBranchName()
		if fb_key ~= nil then
			BattleAssist:Start("FB", fb_key)
		end
	end
end

function MiniMap_FenxianFlashUpdata(bshow)
	if bshow and  MiniMap_OpenButtons:IsVisible() then
		Minimap_Max()
	end

	if bshow then
		MiniMap_Fenxian_Flash:Show()	

		local fX = 0
		local fY = 0
		local nPosX = tonumber(MiniMap_Frame:GetProperty("AbsoluteXPosition"))
		local nPosY = tonumber(MiniMap_Frame:GetProperty("AbsoluteYPosition"))
		fX, fY = this:GetChildOffset("MiniMap_Fenxian")
		local fH = tonumber(MiniMap_Fenxian:GetProperty("AbsoluteHeight"))
		local fW = tonumber(MiniMap_Fenxian:GetProperty("AbsoluteWidth"))

		fX = math.floor(tonumber(fX + nPosX + fW / 2))
		fY = math.floor(tonumber(fY + nPosY + fH + 119))
		OpenFreshManGuideNew(1, fX, fY, fW, fH, 30, 0, "MiniMap")

	else
		MiniMap_Fenxian_Flash:Hide()
	end
end
local MAINMENUBAR_BUTTON_NUM = 30
local index_mainbar = -1 --20150701 - Nhi®m vø tß½ng tác Th¤t T¸ch - by yuanpeilong
local MAINMENUBAR_PAGENUM = 0;	-- 0, 1, 2
local MAINMENUBAR_BUTTONS = {};
local COMBOSKILL_FLASH_JUNIOR = {};
local COMBOSKILL_FLASH_SENIOR = {};
local g_switchmenpaiIdx = 0;
g_Skill = 0;
local bExchangeFlash = 0;
local iTeamInfoType = 0;	--- 1 : bi¬u th¸ không có thông tin t± ðµi
													--0 : bi¬u th¸ m· thông tin t± ðµi
													--1 : bi¬u th¸ có ngß¶i xin gia nh§p t± ðµi, m· danh sách xin vào.
													--2 : bi¬u th¸ có ngß¶i m¶i các hÕ gia nh§p t± ðµi, m· danh sách t± ðµi m¶i các hÕ.


local bTogleSelfEquip = 0;	--0 : trÕng thái hi®n tÕi là ðóng giao di®n
														--1 : trÕng thái hi®n tÕi là m· giao di®n
														--1 : trÕng thái hi®n tÕi là m· giao di®n

local bTogleTeam			= 0;  --0 : trÕng thái hi®n tÕi là ðóng giao di®n
														--1 : trÕng thái hi®n tÕi là m· giao di®n

local bIsTeamBnFlash	= 0;	--0 : nút t± ðµi không nh¤p nháy.
														--1 : nút t± ðµi nh¤p nháy.

local bIsPacketOpened = 0 --TrÕng thái túi ð° ( 0 ðóng, 1 m·)

local bMainMenuBar_2Open = 0--Main Menu Bar_ 2 có ðang m· không
local MAINMENUBAR_TIMER = {}
local g_TimerBZ = -1
local nIndexSk = -1
local nMenpaiSkillId = {};
nMenpaiSkillId[1] = {281,291,295,282,302};
nMenpaiSkillId[2] = {311,321,325,312,332};
nMenpaiSkillId[3] = {341,351,355,342,362};
nMenpaiSkillId[4] = {371,381,385,392};
nMenpaiSkillId[5] = {401,404,415,402,422,411};
nMenpaiSkillId[6] = {431,441,445,432,452};
nMenpaiSkillId[7] = {461,471,475,462,482};
nMenpaiSkillId[8] = {491,501,505,492,512};
nMenpaiSkillId[9] = {521,522,535,542};
--10 là không môn phái
nMenpaiSkillId[11] = {760,771,775,761,762};
nMenpaiSkillId[12] = {2900,2901,2902,2911,2915};
nMenpaiSkillId[13] = {3430,3431,3432,3441,3445};
nMenpaiSkillId[14] = {3800,3801,3802,3811,3815,3804}; --Ðào Hoa Ðäo
nMenpaiSkillId[15] = {3828,3830,3851}; --Tòng Nh§n
nMenpaiSkillId[16] = {3935,3946,3950,3936,3937}; --menpai15
nMenpaiSkillId[17] = {3000,3002,3001}; --menpai16 Con Lon (06/12/2026)

local MAINMENUBAR_ACCKEY = {};
local g_CharcaterFlash = falas;
--D¤u hi®u nh¡c nh· EXP ð¥y, có phäi l¥n ð¥u ðång nh§p
local g_bFirstLogin = true;

local g_ShowCharSelf = 0
local g_NeedTipID = -1

function MainMenuBar_PreLoad()
	this:RegisterEvent("PLAYER_ENTERING_WORLD",true);
	this:RegisterEvent("CHANGE_BAR",true);
	this:RegisterEvent("RECEIVE_EXCHANGE_APPLY",true);
	this:RegisterEvent("TEAM_NOTIFY_APPLY",true);					--Ðång ký sñ ki®n có ngß¶i xin gia nh§p t± ðµi.

	this:RegisterEvent("HAVE_MAIL",true);
	this:RegisterEvent("HAVE_IM_MSG",true);

	this:RegisterEvent("UNIT_EXP",true);
	this:RegisterEvent("UNIT_LEVEL",true);
	this:RegisterEvent("UNIT_MAX_EXP",true);
	this:RegisterEvent("ACCELERATE_KEYSEND",true);
	this:RegisterEvent("CHAT_ADJUST_MOVE_CTL",true);

	this:RegisterEvent("UPDATE_DUR",true);
	this:RegisterEvent("JOIN_NEW_MENPAI",true);
	this:RegisterEvent("ACTION_UPDATE",true);

	this:RegisterEvent("NEW_MISSION",true);

	this:RegisterEvent("UPDATESTATE_SUBMENUBAR",true);

	this:RegisterEvent("SHOW_GUILDWAR_ANIMI",true);
	this:RegisterEvent("UPDATE_GUILD_APPLY",true);
	this:RegisterEvent("BATTLE_SCOREFLASH",true);
	this:RegisterEvent("NOTIFY_NEW_SKILLS",true);

	--[xh 2009 - 07 - 09 ] Chï hi¬n th¸ nút tích phân bang phái chinh thäo khi có bang phái chinh thäo
	this:RegisterEvent("SCENE_TRANSED",true);
	this:RegisterEvent("FLASH_PACKET_BUTTON",true);
	this:RegisterEvent("PACKET_OPENED",true);

	this:RegisterEvent("UNINSTALL_CHAT_ACTION_BAR",true);					--GÞ bö nút hành ðµng trò chuy®n song nhân trên menu chính
	this:RegisterEvent("CLEAR_CHAT_ACTION_BAR",true);							--D÷n d©p nút hành ðµng trò chuy®n song nhân quá hÕn trên menu chính
	this:RegisterEvent("SKILL_UPDATE",true)									--D×ng nh¤p nháy nút t± ðµi
	this:RegisterEvent("SWITCHMENPAI",true)									--D×ng nh¤p nháy nút t± ðµi

	this:RegisterEvent("UNFLASH_TEAM_BUTTON",true)									--D×ng nh¤p nháy nút t± ðµi
	this:RegisterEvent("RAID_UPDATE_INVITATION",true)
	--Thêm h® th¯ng biªn thân
	--this:RegisterEvent("SWITCH_MENU_BUTTON")
	this:RegisterEvent("SHOW_TRANSFIGURATION_SKILL",true);
    --- Liên quan thª lñc

    --- Liên quan Chiªn Minh
	this:RegisterEvent("UPDATE_UNION_INVITE_APPLY",true);
	this:RegisterEvent("NOTIFY_POP_UITIP",true);
	this:RegisterEvent("UI_COMMAND",true)
	this:RegisterEvent("FINISH_MISSION",true)

	this:RegisterEvent("RESET_ALLUI",true)
	this:RegisterEvent("OPEN_UP_BAR_2",true)
	this:RegisterEvent("COMBO_SKILL",true)
	this:RegisterEvent("FLASH_COMBOSKILL",true)
	this:RegisterEvent("HIDE_THIS_UI",true)
	this:RegisterEvent("HAVE_GSIM_MSG",true)
	this:RegisterEvent("HAVE_GSIM_MSG_NEW",true)
	this:RegisterEvent("UPDATE_DOUBLE_EXP",true)
	this:RegisterEvent("ADJEST_UI_POS",false) 
	--Thiªt kª thông báo níu giæ khi bán nhân v§t
	this:RegisterEvent("PHONY_INFOBROWSER_OPEN",true);
	this:RegisterEvent("MARTIAL_UPDATE",true)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",true)
    this:RegisterEvent("UPDATE_REDPOINT_IN_UI",false)
	this:RegisterEvent("UPDATE_EXTERIOR_TIP", true)
	this:RegisterEvent("UPDATE_TOY_TIP", true)
	this:RegisterEvent("DYZCOMBO_SKILL",true)
	this:RegisterEvent("MPCOMBO_SKILL",true)
	
	this:RegisterEvent("NEIDAN_CHIP_UPDATE", true)

	this:RegisterEvent("CHAT_SIGN_RED_POINT", true)
	this:RegisterEvent("HIDE_CHATSIGN_REDPOINT", true)
	this:RegisterEvent("TLCJ_BASEATTRUPDATE", true)
end

function MainMenuBar_OnLoad()

	MAINMENUBAR_TIMER[1] = Button_Action_SkillTime_1
	MAINMENUBAR_TIMER[2] = Button_Action_SkillTime_2
	MAINMENUBAR_TIMER[3] = Button_Action_SkillTime_3
	MAINMENUBAR_TIMER[4] = Button_Action_SkillTime_4
	MAINMENUBAR_TIMER[5] = Button_Action_SkillTime_5
	MAINMENUBAR_TIMER[6] = Button_Action_SkillTime_6
	MAINMENUBAR_TIMER[7] = Button_Action_SkillTime_7
	MAINMENUBAR_TIMER[8] = Button_Action_SkillTime_8
	MAINMENUBAR_TIMER[9] = Button_Action_SkillTime_9
	MAINMENUBAR_TIMER[10] = Button_Action_SkillTime_10

	MAINMENUBAR_BUTTONS[1] = Button_Action1;
	MAINMENUBAR_BUTTONS[2] = Button_Action2;
	MAINMENUBAR_BUTTONS[3] = Button_Action3;
	MAINMENUBAR_BUTTONS[4] = Button_Action4;
	MAINMENUBAR_BUTTONS[5] = Button_Action5;
	MAINMENUBAR_BUTTONS[6] = Button_Action6;
	MAINMENUBAR_BUTTONS[7] = Button_Action7;
	MAINMENUBAR_BUTTONS[8] = Button_Action8;
	MAINMENUBAR_BUTTONS[9] = Button_Action9;
	MAINMENUBAR_BUTTONS[10] = Button_Action10;

	MAINMENUBAR_BUTTONS[11] = Button_Action11;
	MAINMENUBAR_BUTTONS[12] = Button_Action12;
	MAINMENUBAR_BUTTONS[13] = Button_Action13;
	MAINMENUBAR_BUTTONS[14] = Button_Action14;
	MAINMENUBAR_BUTTONS[15] = Button_Action15;
	MAINMENUBAR_BUTTONS[16] = Button_Action16;
	MAINMENUBAR_BUTTONS[17] = Button_Action17;
	MAINMENUBAR_BUTTONS[18] = Button_Action18;
	MAINMENUBAR_BUTTONS[19] = Button_Action19;
	MAINMENUBAR_BUTTONS[20] = Button_Action20;

	MAINMENUBAR_BUTTONS[21] = Button_Action21;
	MAINMENUBAR_BUTTONS[22] = Button_Action22;
	MAINMENUBAR_BUTTONS[23] = Button_Action23;
	MAINMENUBAR_BUTTONS[24] = Button_Action24;
	MAINMENUBAR_BUTTONS[25] = Button_Action25;
	MAINMENUBAR_BUTTONS[26] = Button_Action26;
	MAINMENUBAR_BUTTONS[27] = Button_Action27;
	MAINMENUBAR_BUTTONS[28] = Button_Action28;
	MAINMENUBAR_BUTTONS[29] = Button_Action29;
	MAINMENUBAR_BUTTONS[30] = Button_Action30;

	MAINMENUBAR_BUTTONS[51] = Button_Action51;
	MAINMENUBAR_BUTTONS[52] = Button_Action52;
	MAINMENUBAR_BUTTONS[53] = Button_Action53;
	MAINMENUBAR_BUTTONS[54] = Button_Action54;
	MAINMENUBAR_BUTTONS[55] = Button_Action55;
	MAINMENUBAR_BUTTONS[56] = Button_Action56;
	MAINMENUBAR_BUTTONS[57] = Button_Action57;
	MAINMENUBAR_BUTTONS[58] = Button_Action58;
	MAINMENUBAR_BUTTONS[59] = Button_Action59;
	MAINMENUBAR_BUTTONS[60] = Button_Action60;

	COMBOSKILL_FLASH_JUNIOR[1] = MainMenuBar_Button1_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[2] = MainMenuBar_Button2_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[3] = MainMenuBar_Button3_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[4] = MainMenuBar_Button4_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[5] = MainMenuBar_Button5_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[6] = MainMenuBar_Button6_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[7] = MainMenuBar_Button7_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[8] = MainMenuBar_Button8_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[9] = MainMenuBar_Button9_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[10] = MainMenuBar_Button10_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[11] = MainMenuBar_Button1_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[12] = MainMenuBar_Button2_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[13] = MainMenuBar_Button3_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[14] = MainMenuBar_Button4_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[15] = MainMenuBar_Button5_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[16] = MainMenuBar_Button6_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[17] = MainMenuBar_Button7_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[18] = MainMenuBar_Button8_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[19] = MainMenuBar_Button9_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[20] = MainMenuBar_Button10_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[21] = MainMenuBar_Button1_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[22] = MainMenuBar_Button2_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[23] = MainMenuBar_Button3_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[24] = MainMenuBar_Button4_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[25] = MainMenuBar_Button5_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[26] = MainMenuBar_Button6_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[27] = MainMenuBar_Button7_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[28] = MainMenuBar_Button8_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[29] = MainMenuBar_Button9_junior_Flash
	COMBOSKILL_FLASH_JUNIOR[30] = MainMenuBar_Button10_junior_Flash

	COMBOSKILL_FLASH_SENIOR[1] = MainMenuBar_Button1_senior_Flash
	COMBOSKILL_FLASH_SENIOR[2] = MainMenuBar_Button2_senior_Flash
	COMBOSKILL_FLASH_SENIOR[3] = MainMenuBar_Button3_senior_Flash
	COMBOSKILL_FLASH_SENIOR[4] = MainMenuBar_Button4_senior_Flash
	COMBOSKILL_FLASH_SENIOR[5] = MainMenuBar_Button5_senior_Flash
	COMBOSKILL_FLASH_SENIOR[6] = MainMenuBar_Button6_senior_Flash
	COMBOSKILL_FLASH_SENIOR[7] = MainMenuBar_Button7_senior_Flash
	COMBOSKILL_FLASH_SENIOR[8] = MainMenuBar_Button8_senior_Flash
	COMBOSKILL_FLASH_SENIOR[9] = MainMenuBar_Button9_senior_Flash
	COMBOSKILL_FLASH_SENIOR[10] = MainMenuBar_Button10_senior_Flash
	COMBOSKILL_FLASH_SENIOR[11] = MainMenuBar_Button1_senior_Flash
	COMBOSKILL_FLASH_SENIOR[12] = MainMenuBar_Button2_senior_Flash
	COMBOSKILL_FLASH_SENIOR[13] = MainMenuBar_Button3_senior_Flash
	COMBOSKILL_FLASH_SENIOR[14] = MainMenuBar_Button4_senior_Flash
	COMBOSKILL_FLASH_SENIOR[15] = MainMenuBar_Button5_senior_Flash
	COMBOSKILL_FLASH_SENIOR[16] = MainMenuBar_Button6_senior_Flash
	COMBOSKILL_FLASH_SENIOR[17] = MainMenuBar_Button7_senior_Flash
	COMBOSKILL_FLASH_SENIOR[18] = MainMenuBar_Button8_senior_Flash
	COMBOSKILL_FLASH_SENIOR[19] = MainMenuBar_Button9_senior_Flash
	COMBOSKILL_FLASH_SENIOR[20] = MainMenuBar_Button10_senior_Flash
	COMBOSKILL_FLASH_SENIOR[21] = MainMenuBar_Button1_senior_Flash
	COMBOSKILL_FLASH_SENIOR[22] = MainMenuBar_Button2_senior_Flash
	COMBOSKILL_FLASH_SENIOR[23] = MainMenuBar_Button3_senior_Flash
	COMBOSKILL_FLASH_SENIOR[24] = MainMenuBar_Button4_senior_Flash
	COMBOSKILL_FLASH_SENIOR[25] = MainMenuBar_Button5_senior_Flash
	COMBOSKILL_FLASH_SENIOR[26] = MainMenuBar_Button6_senior_Flash
	COMBOSKILL_FLASH_SENIOR[27] = MainMenuBar_Button7_senior_Flash
	COMBOSKILL_FLASH_SENIOR[28] = MainMenuBar_Button8_senior_Flash
	COMBOSKILL_FLASH_SENIOR[29] = MainMenuBar_Button9_senior_Flash
	COMBOSKILL_FLASH_SENIOR[30] = MainMenuBar_Button10_senior_Flash


	MAINMENUBAR_ACCKEY["acc_selfequip"] = MainMenuBar_SelfEquip_Clicked;
	MAINMENUBAR_ACCKEY["acc_packet"] = MainMenuBar_Packet_Clicked;
	MAINMENUBAR_ACCKEY["acc_skill"] = MainMenuBar_Skill_Clicked;
	MAINMENUBAR_ACCKEY["acc_pet"] = MainMenuBar_Pet_Acced;
	MAINMENUBAR_ACCKEY["acc_quest"] = MainMenuBar_Mission_Clicked;
	MAINMENUBAR_ACCKEY["acc_friend"] = MainMenuBar_Friend_Clicked;
	MAINMENUBAR_ACCKEY["acc_team"] = MainMenuBar_Team_Clicked;
	MAINMENUBAR_ACCKEY["acc_exchange"] = MainMenuBar_Exchange_Clicked;
	MAINMENUBAR_ACCKEY["acc_guild"] = nil;	--Bang hµi cüa nhân v§t

	MAINMENUBAR_ACCKEY["acc_MainMenuBarpageup"] = MainmenuBar_PageUp;	--Thanh shortcut l§t trang lên
	MAINMENUBAR_ACCKEY["acc_MainMenuBarpagedown"] = MainmenuBar_PageDown;	--Thanh shortcut l§t trang xu¯ng
	MAINMENUBAR_ACCKEY["acc_MainMenuBarPageOne"] = MainmenuBar_PageOne;	--Trang ð¥u thanh shortcut
	MAINMENUBAR_ACCKEY["acc_MainMenuBarPageTwo"] = MainmenuBar_PageTwo;	--Trang hai thanh shortcut
	MAINMENUBAR_ACCKEY["acc_MainMenuBarPageThree"] = MainmenuBar_PageThree;	--Trang ba thanh shortcut

	MainMenuBar_MainMenuBar_On:Show()
	MainMenuBar_MainMenuBar_Off:Hide()

	Button_ConfraternityPK_Ani:Hide();
	Button_GuildBattleScoreFlash:Hide();
	Button_Friend_Image:Hide()
	Button_Friend_Image2:Hide()
	Button_CharacterImage:Hide()
end

-- OnEvent
function MainMenuBar_OnEvent(event)
	if ZBS:IsViewerWatching() > 0 then
		this:Hide()
		return
	end
	
	--if arg0~=nil then
		--PushDebugMessage(event..arg0)
	--else
		--PushDebugMessage(event)
	--end
	if ( event == "PLAYER_ENTERING_WORLD" ) then
		-- TTL_CAMERA_PROFILE_FIX: character preferences override System.cfg.
		Variable:SetVariable("Camera_MaxDistance", "57.5", 1);
		Variable:SetVariable("View_DefaultCamera", "0", 1);
		Variable:SetVariable("Camera_Pitch_Min", "5.0", 1);
		Variable:SetVariable("Camera_Pitch_Max", "60.0", 1);
		Variable:SetVariable("Camera_RestoreView", "0", 1);
		Variable:SetVariable("View_UseSkyCamera", "0", 0);
		Variable:SetVariable("View_UseSkyCamera", "1", 1);
		local nWidth ,nHeight = GetCurClientSize()
		MainMenuBar_AdjustMoveCtl(nWidth,nHeight);
		this:Show();
		MainmenuBar_UpdateAll();
		--Hi¬n th¸ EXP
		MainMenuBar_ShowExperience();
		--Sau khi chuy¬n scene, ng×ng nh¤p nháy nút t± ðµi
		MainMenuBar_Stop_Flash_Team_Button();
	elseif( event == "UPDATESTATE_SUBMENUBAR" ) then
		local SubToolbarState = SystemSetup:GetSubMenubarState()
		if 0 == SubToolbarState then
			MainMenuBar_MainMenuBar_Off_Clk()
		else
			MainMenuBar_MainMenuBar_On_Clk()
		end
	elseif ( event == "SWITCHMENPAI" ) then
		g_switchmenpaiIdx = 1
	elseif ( event == "SKILL_UPDATE" and g_switchmenpaiIdx==1) then
		g_switchmenpaiIdx = 0
		local menpai = Player:GetData("MEMPAI") + 1;
		if menpai == 10 or menpai < 1 or menpai > 15 then
			return
		end
		PutSkillToMainmenuBar( nMenpaiSkillId[ menpai ][ 1 ],-1,-1,-1,-1,-1 );
	elseif( event == "CHANGE_BAR" and arg0 == "mainreset") then			
		local count=tonumber(arg1)+2;
		for i=3,count do
			local nIndex=tonumber(eventTable[i]);			
			if (nIndex > 0 and  nIndex <= 30) or (nIndex > 50 and  nIndex <= 60) then
				MAINMENUBAR_BUTTONS[nIndex]:SetActionItem(-1);
				MAINMENUBAR_BUTTONS[nIndex]:Bright();
			end
					
			if nIndex > 0 and  nIndex <= 30 and MAINMENUBAR_BUTTONS[nIndex]:IsVisible() then
				if 	COMBOSKILL_FLASH_JUNIOR[nIndex]:IsVisible() then
					COMBOSKILL_FLASH_JUNIOR[nIndex]:Hide()
				end
				if 	COMBOSKILL_FLASH_SENIOR[nIndex]:IsVisible() then
					COMBOSKILL_FLASH_SENIOR[nIndex]:Hide()
				end
			end
		end
	elseif( event == "CHANGE_BAR" and arg0 == "main") then		
		local nIndex = tonumber(arg1);
		if nIndex <=0 or (nIndex >30 and nIndex <= 50) or nIndex > 60 then	
			return
		end

		MAINMENUBAR_BUTTONS[nIndex]:SetActionItem(tonumber(arg2));
		MAINMENUBAR_BUTTONS[nIndex]:Bright();
		--KÛ nång ån gà còn phäi farm
		--Tuyªt Nhân ÐÕi Chiªn
		if  (nIndex > 50 and  nIndex <= 60)  then
			local actionId =MAINMENUBAR_BUTTONS[nIndex]:GetActionItem()
			if actionId > 0 then
				Lua_CheckChiJiSkillLevel(actionId)		
				Lua_CheckSnowManPVPAction(actionId)
			end
		end
		if arg3~=nil then
				local pet_num = tonumber(arg3);
				if pet_num >= 0 and pet_num < 6 then
					local isPresent = Pet : IsPresent(pet_num)
					local isFighting = Pet : GetIsFighting(pet_num)
					if isPresent == true and isFighting == true then
							MAINMENUBAR_BUTTONS[nIndex] : Bright();
					else
							MAINMENUBAR_BUTTONS[nIndex] : Gloom();
					end
				end
		end

		if nIndex > 0 and  nIndex <= 30 and MAINMENUBAR_BUTTONS[nIndex]:IsVisible() then
			if 	COMBOSKILL_FLASH_JUNIOR[nIndex]:IsVisible() then
				COMBOSKILL_FLASH_JUNIOR[nIndex]:Hide()
			end
			if 	COMBOSKILL_FLASH_SENIOR[nIndex]:IsVisible() then
				COMBOSKILL_FLASH_SENIOR[nIndex]:Hide()
			end
		end


	elseif( event == "CHANGE_BAR" and arg0 == "tip") then
	  --Thay ð±itip
	  local ButtonId = tonumber(arg1)
	  local key = tostring( arg2 )

	  MAINMENUBAR_BUTTONS[ButtonId]:SetProperty("CornerChar", key);
	  MAINMENUBAR_BUTTONS[ButtonId+10]:SetProperty("CornerChar", key);
	  MAINMENUBAR_BUTTONS[ButtonId+20]:SetProperty("CornerChar", key);
	elseif( event == "CHANGE_BAR" and arg0 == "ut") then
	--Thay ð±itip
	  MainMenuBar_UpdateButtonTip();

	elseif ( event == "RECEIVE_EXCHANGE_APPLY" )  then
		--Nh¤p nháy nút giao d¸ch, thông báo có ngß¶i yêu c¥u giao d¸ch
		MainMenuBar_Flash_Exchange();

	elseif( event == "TEAM_NOTIFY_APPLY" ) then

		iTeamInfoType = tonumber(arg0);
		if(iTeamInfoType == 1 or iTeamInfoType == 2 or iTeamInfoType == 5) then

			--Nh¤p nháy nút t± ðµi, thông báo có ngß¶i xin gia nh§p t± ðµi.
			MainMenuBar_Flash_Team_Button();

		end

	elseif( event == "UNIT_EXP" ) then
			local MaxLevel = 119
			--Hi¬n th¸ EXP
			MainMenuBar_ShowExperience();
			--EXP ð¥y, nh¤p nháy nh¡c nh·
			local nlevel = Player:GetData("LEVEL")
			if arg0 == "ExpIsFull" and nlevel ~= nil and nlevel > 0 and nlevel < MaxLevel then
				if arg1 == "LoginOrChangeScene" then
					if(g_bFirstLogin == true) then --Chï nh¤p nháy l¥n ð¥u ðång nh§p, chuy¬n scene không nh¤p nháy
						Button_Character:PlayWarning( 1 );
						g_bFirstLogin = false;
					end
				else
					Button_Character:PlayWarning( 1 );
				end
				if nlevel >= 10 and nlevel <= 29 then
				    local nCurExp = Player:GetData("EXP");
				    local nNeedExp = Player:GetData("NEEDEXP");
				    local nTimes = math.floor(tonumber(nCurExp / nNeedExp))
				    if nTimes == 1 or nTimes == 2 then
					    MainMenuBar_FreshManGuide(1, 18, 9)
					    g_ShowCharSelf = 1
				    end
				    --MainMenuBar_FreshManGuide(1, 18, 2)
				    --Notify Pop UITip("Self Equip", 19 , 1 ) --Thông báo giao di®n thuµc tính, nh¤n nút thång c¤p
				end
			end
	elseif( event == "UNIT_LEVEL" ) then

			--Hi¬n th¸ EXP
			MainMenuBar_ShowExperience();
	elseif( event == "UNIT_MAX_EXP" ) then

			--Hi¬n th¸ EXP
			MainMenuBar_ShowExperience();
	elseif( event =="HAVE_MAIL" ) then
		Sound:PlayUISound(27);
		MainMenuBar_UpdateFriendFlash()
	elseif( event == "UI_COMMAND" and tonumber(arg0) == 20160101) then
		Sound:PlayUISound(27);
		Button_Friend:PlayWarning(1);
		local nDate = Get_XParam_INT(0);
		local nGUIDH = Get_XParam_INT(1);
		local nGUIDL = Get_XParam_INT(2);
		local nName = Get_XParam_STR(0);
		--PushDebugMessage(nDate..","..nGUIDH..","..nGUIDL..","..nName);
		DataPool:AddSaleUserNotificationList(nDate,nGUIDH,nGUIDL,nName);
	elseif( event =="HAVE_IM_MSG" ) then
		local isPlaySound = tonumber(arg0)
		if isPlaySound == 1 then
			Sound:PlayUISound(27);
		end
		if( DataPool:GetMailNumber() == 0 and DataPool:GetImMsgNumber() == 0 and DataPool:GetSaleUserNumber() == 0) then
				Button_Friend:PlayWarning( 0 );
		else
				Button_Friend:PlayWarning( 1 );
		end
	elseif(event == "UPDATE_GUILD_APPLY") then
		local type = arg0;
		if type == "show" then
			Button_Reputation : PlayWarning(1);
		else
			Button_Reputation : PlayWarning(0);
		end
	elseif( event == "BATTLE_SCOREFLASH") then
		local type = arg0;
		if(type == "show") then
			Button_GuildBattleScoreFlash:Show();
		else
			Button_GuildBattleScoreFlash:Hide();
		end
	elseif( event =="NEW_MISSION" ) then
		if Player:GetData("LEVEL") > 10 then
			Button_Mission:PlayWarning( 1 );
			local missname = DataPool:GetPlayerMission_Name(tonumber(arg0))
			if missname == "Mission:1414" then  --Con ð¥u tiên Trân thú
				Button_Pet:PlayWarning(1)
				MainMenuBar_FreshManGuide(1, -1, 4)
			elseif missname == "Mission:1424" or  --Mß¶i nåm
				missname == "Mission:1400" then   --S½ nh§p giang h°
				Button_Mission:PlayWarning(0)
			end
		end

		local missname = DataPool:GetPlayerMission_Name(tonumber(arg0))
		if missname == "Mission:1414" then  --Con ð¥u tiên Trân thú
			MainMenuBar_FreshManGuide(1, -1, 4)
		elseif missname == "Mission:1401" then
			MainMenuBar_FreshManGuide(1, -1, 6)
		elseif missname == "Mission:1683" then
			PushEvent("OPEN_FRESHMAN_NEWNPCCHAT",  1)	--Chï dçn nh§n nhi®m vø
			MainMenuBar_FreshManGuide(1, -1, 6)
		end
	elseif( event == "ACCELERATE_KEYSEND" ) then

		--XØ lý phím t¡t bàn phím
		MainMenuBar_HandleAccKey(arg0);
	elseif (event == "CHAT_ADJUST_MOVE_CTL") then
		MainMenuBar_AdjustMoveCtl(arg0, arg1);

	--elseif ( event == "UPDATE_DUR" ) then
		--MainmenuBar_UpdateDur();

	--Cäi tÕo tân thü, tÕm th¶i bö logic thä nhi®m vø vào thanh kÛ nång
	elseif( event == "JOIN_NEW_MENPAI" ) then
		MainmenuBar_JoinMenpai();

	elseif( event == "ACTION_UPDATE" ) then
		MainmenuBar_ActionUpate();

	elseif(event == "SHOW_GUILDWAR_ANIMI") then
		local type = arg0;
		if(arg0=="show")then
			local szEnemyGuildID	= City:GetKServerEnemyInfo("xuanzhan", "GuildID");
			local szIntrudeGuildID	= City:GetKServerEnemyInfo("yingzhan", "GuildID");
			--Cái này · K phøc và bän phøc c¥n thiªt l§p hi®u Ñng hi¬n th¸ khác nhau
			if (( KVKInterface:IsInKVKServer() == 1 or IsInTServer() == 1) and ( szIntrudeGuildID ~= -1 or szEnemyGuildID ~= -1 ) )	then
				Button_ConfraternityPK_Ani:SetProperty("Animate","BangHui_XZ");
			else
				Button_ConfraternityPK_Ani:SetProperty("Animate","Animate_ConfraternityPK");
			end
			Button_ConfraternityPK_Ani:Show()
		else
			if(Button_ConfraternityPK_Ani:IsVisible())then
				Button_ConfraternityPK_Ani:Hide();
			end
		end
	 

	elseif(event == "NOTIFY_NEW_SKILLS") then
		MainMenuBar_NotifyNewSkills(1);

	elseif(event == "SCENE_TRANSED") then
		Button_GuildBattleScore : Hide();
		local curSceneID = GetSceneID();
		if (curSceneID == 270) then
			Button_GuildBattleScore : Show();
		end

	elseif(event == "FLASH_PACKET_BUTTON") then
		if bIsPacketOpened == 0 then
			Button_Pack:PlayWarning( 1);
		end

	elseif(event == "PACKET_OPENED") then
		bIsPacketOpened = tonumber(arg0);

	--Khi gÞ bö gói hành ðµng thß giãn song nhân, ð°ng th¶i xóa thông tin nút ðã kéo ðªn Main Menu Bar
	elseif (event == "UNINSTALL_CHAT_ACTION_BAR") then
		MainMenuBar_UnInstallChatActionButton(tonumber(arg0));

	--D÷n d©p nút cüa gói hành ðµng thß giãn song nhân quá hÕn trên menu chính
	elseif (event == "CLEAR_CHAT_ACTION_BAR") and (tostring(arg0)== "MainMenuBar") then
		MainMenuBar_ClearChatActionButton(tonumber(arg1), tonumber(arg2), tonumber(arg3));

	elseif event == "UNFLASH_TEAM_BUTTON" then  --D×ng nh¤p nháy nút t± ðµi
		MainMenuBar_Stop_Flash_Team_Button()
	elseif event == "RAID_UPDATE_INVITATION" then
		MainMenuBar_Flash_Team_Button()
	elseif event == "SHOW_TRANSFIGURATION_SKILL" then
		if arg0 == "2" then
			MainmenuBar_ShowTransfigureSkill( 1 )
			if (IsWindowShow("MainMenuBar_2")) == true or bMainMenuBar_2Open == 0 then
				MainMenuBar_MainMenuBar_Off:Disable()
				bMainMenuBar_2Open = 1
				TurnMenuBar("off")
			else
				MainMenuBar_MainMenuBar_On:Disable()
			end
			--MainMenuBar_MainMenuBar_On:Disable()
			--MainMenuBar_MainMenuBar_Off:Disable()
			MainMenuBar_ScrollBar_Up:Disable()
			MainMenuBar_ScrollBar_Down:Disable()
		elseif arg0 == "0" then
			MainmenuBar_ShowTransfigureSkill( 0 )
			if bMainMenuBar_2Open == 1 then
				MainMenuBar_MainMenuBar_Off:Enable()
				TurnMenuBar("on")
				bMainMenuBar_2Open = 0
			else
				MainMenuBar_MainMenuBar_On:Enable()
			end
			MainMenuBar_ScrollBar_Up:Enable()
			MainMenuBar_ScrollBar_Down:Enable()
		end

    elseif(event == "UPDATE_UNION_INVITE_APPLY") then
		local type = arg0;
		if type == "flash" then
			Button_Reputation : PlayWarning(1);
		else
			Button_Reputation : PlayWarning(0);
		end
    elseif event == "NOTIFY_POP_UITIP" then
        if "MainMenuBar" == arg0 and this:IsVisible() and Player:GetData("LEVEL") <= 10 then
            MainMenuBar_FreshManGuide(1, tonumber(arg1), tonumber(arg2))
        end
    elseif "UI_COMMAND" == event and tonumber(arg0) == 44 then
        if not this:IsVisible() then
            return
        end
        if 210273 == Get_XParam_INT(0) and Player:GetData("LEVEL") <= 10 then  --H¥u hoÕn Kiªm Các
            g_NeedTipID = Get_XParam_INT(1)
            MainMenuBar_FreshManGuide(1, Get_XParam_INT(2), 3)
            local action = EnumMainMenuBarAction(g_NeedTipID)
            if action ~= nil and action:GetID() ~= 0 then
                action:SetActionFlash(1)
                MAINMENUBAR_BUTTONS[g_NeedTipID + 1]:SetProperty("FlashAnimate", "BtnlightupAni")
                MAINMENUBAR_BUTTONS[g_NeedTipID + 1]:SetNewFlash()
            end
        elseif "JoinMenpai" == Get_XParam_STR(0) then  --V×a gia nh§p môn phái
            g_NeedTipID = Get_XParam_INT(0)
            MainMenuBar_FreshManGuide(1, 17, 3)
            local action = EnumMainMenuBarAction(g_NeedTipID)
            if action ~= nil and action:GetID() ~= 0 then
                action:SetActionFlash(1)
                MAINMENUBAR_BUTTONS[g_NeedTipID + 1]:SetProperty("FlashAnimate", "BtnlightupAni")
                MAINMENUBAR_BUTTONS[g_NeedTipID + 1]:SetNewFlash()
            end
        end
	elseif "UI_COMMAND" == event and tonumber(arg0) == 20130902 then
		NewFreshManPutSkillToMainmenuBar(244,248)
		PushEvent("OPEN_FRESHMAN_NEWNPCCHAT", 2)
	elseif "UI_COMMAND" == event and tonumber(arg0) == 20130911 then
		PushEvent("OPEN_FRESHMAN_NEWNPCCHAT", 3)
		MainMenuBar_FreshManGuide(1, -1, 4)
    elseif "FINISH_MISSION" == event then
        if "1415" == arg0 then  --"B¡t trân thú"
            Button_Pet:PlayWarning(1)
            NotifyPopUITip("Pet", 14, 3)  --Thông báo giao di®n Trân thú, tip "Phóng sinh"
		elseif tonumber(arg0) >= 1717 and tonumber(arg0) <= 1727 then	--2013 Q 3 tân thü chï dçn, ngß¶i ch½i hoàn thành nhi®m vø "Võ H÷c Áo Nhi®m", kÛ nång môn phái r½i vào khung kÛ nång
			MainmenuBar_JoinMenpai()
		elseif tonumber(arg0) == 1842 or  tonumber(arg0) == 1912  or tonumber(arg0) == 1962 or tonumber(arg0) == 3074 then --newmenpai, thêm nhi®m vø Võ H÷c Áo Nhi®m id menpai 15
			MainmenuBar_JoinMenpai()
		end
	elseif "UI_COMMAND" == event and tonumber(arg0) == 2015063001 then
		--Nhi®m vø hß¾ng dçn kªt bái, nút các hÕ t¯t nh¤p nháy 10 s

		if DataPool:Lua_IsHaveMission(1361) > 0 and DataPool:Lua_IsMissionHaveDone(1361) <= 0 then
			local fX, fY = this:GetChildOffset("Button_Friend")
	    OpenFreshManGuide(1, 74, fX, fY, "MainMenuBar", "northwest")
			--Button_Friend:PlayWarning( 1 );
			SetTimer("MainMenuBar", "MainMenuBar_Button_Friend_Close()", 10000)
		end
	elseif "RESET_ALLUI" == event then
		Button_Character	:PlayWarning(0)
		Button_Skills		:PlayWarning(0)
		Button_Pet			:PlayWarning(0)
		Button_Mission		:PlayWarning(0)
		Button_Exchange		:PlayWarning(0)
		Button_Pack			:PlayWarning(0)
		Button_Friend		:PlayWarning(0)
		Button_Team			:PlayWarning(0)
		Button_Reputation	:PlayWarning(0)
		Button_System		:PlayWarning(0)
	elseif "OPEN_UP_BAR_2" == event then
		if arg0 == "1" and arg1 == "MainBar" then
			MainMenuBar_MainMenuBar_On_Clk()
		end
	elseif event == "COMBO_SKILL" then
		local bookIndex = tonumber(arg0)
		local tempnum = tonumber(arg1)
		if tempnum == 1 then
			local skill1, skill2, skill3 = Player:GetComboBookInfo(bookIndex, "comboskill");
			local CurCombo = tostring(arg2)
			if(CurCombo == "1") then
				ActiveComboSkillToMainmenuBar(skill1,skill2,1);
			elseif (CurCombo == "2") then
				ActiveComboSkillToMainmenuBar(skill2,skill3,2);
			end
		elseif tempnum == -1  then
			local skill1, skill2, skill3 = Player:GetComboBookInfo(bookIndex, "comboskill");
			ActiveComboSkillToMainmenuBar(skill2,skill1,0);
			ActiveComboSkillToMainmenuBar(skill3,skill1,0);
		end
	elseif event == "MPCOMBO_SKILL" then
		local bookIndex = tonumber(arg0)
		local tempnum = tonumber(arg1)
		if tempnum == 1 then
			local skill1, skill2, skill3  = Player:GetMPComboBookInfo(bookIndex, "mpcomboskill");
			local CurCombo = tostring(arg2)
			if(CurCombo == "1") then
				ActiveComboSkillToMainmenuBar(skill1,skill2,1);
			elseif (CurCombo == "2") then
				ActiveComboSkillToMainmenuBar(skill2,skill3,2);
			elseif (CurCombo == "3") then
				ActiveComboSkillToMainmenuBar(skill3,skill3,2);
			end
		elseif tempnum == -1  then
			local skill1, skill2, skill3= Player:GetMPComboBookInfo(bookIndex, "mpcomboskill");
			ActiveComboSkillToMainmenuBar(skill2,skill1,0);
			ActiveComboSkillToMainmenuBar(skill3,skill1,0);
		end
	elseif event == "FLASH_COMBOSKILL" then
		local Index = tonumber(arg0)
		local flash = tonumber(arg1)

		if Index > 0 and Index <= 10 then  --1 ~ 10 Trang thÑ nh¤t
			if MAINMENUBAR_PAGENUM == 0 then
				MainmenuBar_UpdateComboFlash(Index, flash)
			end
		elseif Index > 10 and Index <= 20 then
			if MAINMENUBAR_PAGENUM == 1 then
				MainmenuBar_UpdateComboFlash(Index, flash)
			end
		elseif Index > 20 and Index <= 30 then
			if MAINMENUBAR_PAGENUM == 2 then
				MainmenuBar_UpdateComboFlash(Index, flash)
			end
		end
		
	elseif event == "DYZCOMBO_SKILL" then
		local bookIndex = tonumber(arg0)
		local tempnum = tonumber(arg1)

		if tempnum == 1 then
			local skill1, skill2= Player:GetDYZComboBookInfo(bookIndex, "dyzcomboskill");
			local CurCombo = tostring(arg2)
			if(CurCombo == "1") then
				ActiveCongRenComboSkillToMainmenuBar(skill1,skill2,1);
			end
		elseif tempnum == -1  then

			local skill1, skill2= Player:GetDYZComboBookInfo(bookIndex, "dyzcomboskill");
			ActiveCongRenComboSkillToMainmenuBar(skill2,skill1,0);
		end
	elseif event == "HIDE_THIS_UI" then
		if this:IsVisible() then
			this:Hide()
		else
			this:Show()
		end
	elseif event == "HAVE_GSIM_MSG" then
		local isPlaySound = tonumber(arg0)
		if isPlaySound == 1 then
			Sound:PlayUISound(27);
			Button_Friend:PlayWarning( 1 );
		else
			Button_Friend:PlayWarning( 0 );
		end
	elseif event == "HAVE_GSIM_MSG_NEW" then
		local isPlaySound = tonumber(arg0)
		if isPlaySound == 1 then
			Sound:PlayUISound(27);
			Button_Friend:PlayWarning( 1 );
		else
			Button_Friend:PlayWarning( 0 );
		end
	elseif(event == "UPDATE_DOUBLE_EXP" ) then

        local DT = SystemSetup : GetDoubleExp("remaintime");
		if DT > 0 then
			--MainMenuBar_Doub_Text:Show()
			MainMenuBar_Doub_Watch:Show()
			MainMenuBar_Doub:Show()
			MainMenuBar_Doub_Watch:SetProperty("Timer",DT);
			MainMenuBar_EXP2:Hide()
			MainMenuBar_EXP3:Show()
			MainMenuBar_DoubleExp_Flash:Show()
			--MainMenuBar_Doub_Text:SetText("#{IM2BEI_141114_01}")
		else
			--MainMenuBar_Doub_Text:Hide()
			MainMenuBar_Doub:Hide()
			MainMenuBar_Doub_Watch:Hide()
			MainMenuBar_EXP2:Show()
			MainMenuBar_EXP3:Hide()
			MainMenuBar_DoubleExp_Flash:Hide()
			--MainMenuBar_Doub_Text:SetText("")
		end
	elseif (event == "ADJEST_UI_POS") then
		PushEvent("UNIT_MAX_EXP")
	--20150701 - Nhi®m vø tß½ng tác Th¤t T¸ch - by yuanpeilong:start
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 8913671 or tonumber(arg0) == 8913681 
		or tonumber(arg0) == 8913361 or tonumber(arg0) == 8913371 or tonumber(arg0) == 8913391 or tonumber(arg0) == 8913401) then	

			local JieMina = Get_XParam_INT(0)
			index_mainbar = Get_XParam_INT(1)
			if JieMina == 99 then
				if index_mainbar == 51 or index_mainbar == 52 or index_mainbar == 53 then
					local action = EnumMainMenuBarAction(index_mainbar)
					if action ~= nil and action:GetID() ~= 0 then
						action:SetActionFlash(1)		
						MAINMENUBAR_BUTTONS[index_mainbar+1]:SetProperty("FlashAnimate", "BtnlightupAni")
						MAINMENUBAR_BUTTONS[index_mainbar+1]:SetFlash(1)
						SetTimer("MainMenuBar", "Button_Action_ShopGuide()", 5000)
					end
				end
			end

	--20150701 - Nhi®m vø tß½ng tác Th¤t T¸ch - by yuanpeilong:end
	elseif( event == "UI_COMMAND" and tonumber(arg0) == 8922941) then
		local flash = Get_XParam_INT(0);
		local nIndex = Get_XParam_INT(1);
		for i = 1,5 do
			COMBOSKILL_FLASH_JUNIOR[i]:Hide()
		end
		if flash == 1 then
			COMBOSKILL_FLASH_JUNIOR[nIndex]:Show()
		else
			COMBOSKILL_FLASH_JUNIOR[nIndex]:Hide()
		end
	elseif event == "CHAT_SIGN_RED_POINT" then
		Button_Friend_Image2:Show()
	elseif event == "HIDE_CHATSIGN_REDPOINT" then
		Button_Friend_Image2:Hide()
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 998633007) then	--Server truy«n dæ li®u
	
		local bIsShowHotPoint = Get_XParam_INT(0)	
		if bIsShowHotPoint == 1 then
			Button_Skills_Tips:Show()	
		else
			Button_Skills_Tips:Hide()		
		end
	elseif event == "TLCJ_BASEATTRUPDATE" then
		MainMenuBar_ShowExperience()
		if arg0 == "level" then
			MainmenuBar_CheckChiJiSkillLevel()
		end
	end
	
	if event == "NEIDAN_CHIP_UPDATE" then
		MainMenuBar_RefreshPetTip()
	end
end
--20150701 - Nhi®m vø tß½ng tác Th¤t T¸ch - by yuanpeilong
function Button_Action_ShopGuide()
	--Icon nh¤p nháy biªn m¤t
	if index_mainbar == 51 or index_mainbar == 52 or index_mainbar == 53 then
		local action = EnumMainMenuBarAction(index_mainbar)
		if action ~= nil and action:GetID() ~= 0 then
			action:SetActionFlash(0)
			MAINMENUBAR_BUTTONS[index_mainbar+1]:SetProperty("FlashAnimate", "BtnlightupAni")
			MAINMENUBAR_BUTTONS[index_mainbar+1]:SetFlash(0)		
		end
		--D×ng th¶i gian nh¤p nháy
		KillTimer("Button_Action_ShopGuide()")
	end
end

function LuaGetButton_nTimer(Index)
	local SkillID = LifeAbility : GetLifeAbility_Number(MAINMENUBAR_BUTTONS[Index]:GetActionItem())
	local nTimer = DataPool:LuaFnGetSkillTime(SkillID)
	return nTimer
end
function Button_ActionTimer1()
	local nIndex = 1
	MAINMENUBAR_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_nTimer(nIndex)))
end
function Button_ActionTimer2()
	local nIndex = 2
	MAINMENUBAR_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_nTimer(nIndex)))
end
function Button_ActionTimer3()
	local nIndex = 3
	MAINMENUBAR_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_nTimer(nIndex)))
end
function Button_ActionTimer4()
	local nIndex = 4
	MAINMENUBAR_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_nTimer(nIndex)))
end
function Button_ActionTimer5()
	local nIndex = 5
	MAINMENUBAR_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_nTimer(nIndex)))
end
function Button_ActionTimer6()
	local nIndex = 6
	MAINMENUBAR_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_nTimer(nIndex)))
end
function Button_ActionTimer7()
	local nIndex = 7
	MAINMENUBAR_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_nTimer(nIndex)))
end
function Button_ActionTimer8()
	local nIndex = 8
	MAINMENUBAR_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_nTimer(nIndex)))
end
function Button_ActionTimer9()
	local nIndex = 9
	MAINMENUBAR_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_nTimer(nIndex)))
end
function Button_ActionTimer10()
	local nIndex = 10
	MAINMENUBAR_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_nTimer(nIndex)))
end	
function MainmenuBar_UpdateComboFlash(Index,flash)
	--PushDebugMessage("MainmenuBar_UpdateComboFlash"..Index.."flash"..flash)
	local nIndex = tonumber(Index)
	local nflash = tonumber(flash)
	
	if MAINMENUBAR_BUTTONS[Index]:IsVisible() then
			if(nflash == 1) then
				if not COMBOSKILL_FLASH_JUNIOR[Index]:IsVisible() then
					COMBOSKILL_FLASH_JUNIOR[Index]:Show()
					COMBOSKILL_FLASH_SENIOR[Index]:Hide()
					local nLse = "Button_ActionTimer"..Index.."()"
					SetTimer("MainMenuBar", nLse, 100)
					MAINMENUBAR_TIMER[Index]:Show()
				end
			elseif (nflash == 2) then
				if not COMBOSKILL_FLASH_SENIOR[Index]:IsVisible() then
					COMBOSKILL_FLASH_JUNIOR[Index]:Hide()
					COMBOSKILL_FLASH_SENIOR[Index]:Show()
				end
			else
				COMBOSKILL_FLASH_JUNIOR[Index]:Hide()
				COMBOSKILL_FLASH_SENIOR[Index]:Hide()
				local nLse = "Button_ActionTimer"..Index.."()"
				KillTimer(nLse)
				MAINMENUBAR_TIMER[Index]:Hide()
			end
	end
end

function MainmenuBar_ActionUpate()
	for i=1,10 do
		MAINMENUBAR_BUTTONS[i]:SetNewFlash();
	end
end
--Khi gia nh§p môn phái, c¥n thêm kÛ nång vào thanh shortcut
function MainmenuBar_JoinMenpai()
	local menpai = Player:GetData("MEMPAI") + 1;
	--Phán ðoán nên ð¬ vào ô nào
	PutSkillToMainmenuBar( nMenpaiSkillId[ menpai ][ 1 ],nMenpaiSkillId[ menpai ][ 2 ],nMenpaiSkillId[ menpai ][ 3 ] );
end

function MainMenuBar_SelfEquip_Clicked()

	if(0 == bTogleSelfEquip) then

		bTogleSelfEquip = 1;
		OpenEquip(bTogleSelfEquip);

	elseif(1 == bTogleSelfEquip) then

		bTogleSelfEquip = 0;
		OpenEquip(bTogleSelfEquip);

	end
end

function MainMenuBar_Skill_Clicked()
	MainMenuBar_NotifyNewSkills(0);
	ToggleSkillBook();

end

function MainMenuBar_Packet_Clicked()
	Button_Pack:SetFlash( 0 );
	ToggleContainer();
end

function MainMenuBar_Mission_Clicked()
	Button_Mission:SetFlash( 0 );
	ToggleMission();
end

function MainMenuBar_Pet_Clicked()
	Button_Pet:SetFlash( 0 );
	TogglePetPage();
end

function MainMenuBar_Pet_Acced()
	Button_Pet:SetFlash( 0 );
end

function MainMenuBar_Button_Friend_Close()
	if DataPool:Lua_IsHaveMission(1361) > 0 and DataPool:Lua_IsMissionHaveDone(1361) <= 0 then
		CloseFreshManGuide()
		--Button_Friend:PlayWarning( 0 );
	end	
end

function MainMenuBar_Friend_Clicked()
	if DataPool:GetMailNumber() == 0 then
		if DataPool:HaveNewIMMsg() == 0 or IsWindowShow("FriendChat") then
			DataPool:OpenFriendList()
		else
			DataPool:OpenFirstFriendChatInMsgPool()
		end
	else
		if Variable:GetVariable("IsInfoBrowerShow") == "False" then
			DataPool:OpenMailRead()
		else
			if DataPool:HaveNewIMMsg() == 0 or IsWindowShow("FriendChat") then
				DataPool:OpenFriendList()
			else
				DataPool:OpenFirstFriendChatInMsgPool()
			end
		end
	end
end

function MainMenuBar_Friend_RBClicked()

	DataPool:OpenFriendList()

end
function MainMenuBar_JoinItemElementFailure()
	PushDebugMessage("Thêm v§t ph¦m th¤t bÕi.");
end

function MainMenuBar_ItemElementFull()
	PushDebugMessage("Không th¬ thêm thêm v§t ph¦m.");
end
function MainMenuBar_Exchange_Clicked()
	if( bExchangeFlash == 0 ) then
		PrepearExchange();
		return;
	else
		Exchange:OpenExchangeFrame();
	end

	if ( Exchange:IsStillAnyAppInList() == false ) then
		MainMenuBar_Stop_Flash_Exchange()
	end
end

function PlayerExp_Update()
	PlayerExp, PlayerMaxExp = Player:GetExp();
	PlayerExp_Exp:SetProgress(PlayerExp, PlayerMaxExp);
end

function PlayerExp_Exp_Text_MouseEnter()
	PlayerExp_Exp_Text:SetText(PlayerExp .. "/" .. PlayerMaxExp);
end

function PlayerExp_Exp_Text_MouseLeave()
	PlayerExp_Exp_Text:SetText("");
end

function MainMenuBar_Team_Clicked()
	ShowTeamInfoDlg(bIsTeamBnFlash);

	--Ng×ng nh¤p nháy
	if(bIsTeamBnFlash) then

		MainMenuBar_Stop_Flash_Team_Button();
	end;

end

---------------------------------------------------------------------------------------------
--Nh¤p nháy nút t± ðµi
function MainMenuBar_Flash_Team_Button()
	Button_Team:PlayWarning( 1 );
	bIsTeamBnFlash = 1;
end

---------------------------------------------------------------------------------------------
--Ng×ng nh¤p nháy nút t± ðµi
function MainMenuBar_Stop_Flash_Team_Button()
	Button_Team:PlayWarning( 0 );
	bIsTeamBnFlash = 0;
end

---------------------------------------------------------------------------------------------
--Nh¤p nháy yêu c¥u giao d¸ch
function MainMenuBar_Flash_Exchange()
	Button_Exchange:PlayWarning( 1 );
	bExchangeFlash = 1;

end

---------------------------------------------------------------------------------------------
--Ng×ng nh¤p nháy yêu c¥u giao d¸ch
function MainMenuBar_Stop_Flash_Exchange()
	Button_Exchange:PlayWarning( 0 );
	bExchangeFlash = 0;
end

---------------------------------------------------------------------------------------------
--Hi¬n th¸ EXP
function MainMenuBar_ShowExperience()
	if this:IsVisible()  then
	else
		return
	end
	local CurExperience, RequireExperience = 0, 1

		--Nh§n EXP hi®n tÕi
		CurExperience = Player:GetData("EXP");
		--Nh§n EXP c¥n ð¬ thång c¤p
		RequireExperience = Player:GetData("NEEDEXP");


	--Hi¬n th¸ tiªn ðµ
	MainMenuBar_EXP2:SetProgress(CurExperience / RequireExperience, 1.0);
	MainMenuBar_EXP3:SetProgress(CurExperience / RequireExperience, 1.0);
	local Width = MainMenuBar_EXP3:GetProperty("AbsoluteWidth")
	local Percent = tonumber(CurExperience / RequireExperience)
	if Percent > 1 then
		Percent = 1
	end

	MainMenuBar_DoubleExp_Flash:SetProperty("AbsoluteXPosition",Width*Percent-10)

end

function MainMenuBar_ShowExpTooltip()
	local exp = Player:GetData( "EXP" );
	local maxexp = Player:GetData( "NEEDEXP" );
	MainMenuBar_EXP2:SetToolTip( tostring( exp ).."/"..tostring( maxexp ) );
	MainMenuBar_EXP3:SetToolTip( tostring( exp ).."/"..tostring( maxexp ) );
end

function MainMenuBar_HideExpTooltip()
end

function MainMenuBar_Setup_Clicked()
	SystemSetup:OpenSetup();
end

function MainMenuBar_HandleAccKey( op )
	if(MAINMENUBAR_ACCKEY[op] ~= nil) then
		MAINMENUBAR_ACCKEY[op]();
	end
end

function MainMenuBar_Clicked(nIndex)

	local isCanDo = DataPool:IsCanDoAction()
	if isCanDo == true then
		MAINMENUBAR_BUTTONS[nIndex]:DoAction();
	else
		PushDebugMessage("các hÕ không th¬ làm v§y.")
		return;
	end

end

function MainMenuBar_AdjustMoveCtl( screenWidth, screenHeight )
    --- Nªu là Duy MÛ bän
   
    if(tonumber(screenWidth) >= 1020) then
	     MainMenuBar:SetProperty("UnifiedPosition", "{{0.500000,-481.000000},{1.000000,-71.000000}");
          MainMenuBar:SetProperty("UnifiedSize", "{{0.000000,962.000000},{0.000000,71.000000}");
          Button_Character:SetProperty("UnifiedSize", "{{0.000000,50.000000},{0.000000,50.000000}}");
          Button_Character:SetProperty("UnifiedPosition", "{{0.000000,31.000000},{0.000000,7.000000}}");
          Button_Skills:SetProperty("UnifiedSize", "{{0.000000,50.000000},{0.000000,50.000000}}");
          Button_Skills:SetProperty("UnifiedPosition", "{{0.000000,81.000000},{0.000000,7.000000}}");
          Button_Pet:SetProperty("UnifiedSize", "{{0.000000,50.000000},{0.000000,50.000000}}");
          Button_Pet:SetProperty("UnifiedPosition", "{{0.000000,131.000000},{0.000000,7.000000}}");
          Button_Mission:SetProperty("UnifiedSize", "{{0.000000,50.000000},{0.000000,50.000000}}");
          Button_Mission:SetProperty("UnifiedPosition", "{{0.000000,181.000000},{0.000000,7.000000}}");
          Button_Exchange:SetProperty("UnifiedSize", "{{0.000000,50.000000},{0.000000,50.000000}}");
          Button_Exchange:SetProperty("UnifiedPosition", "{{0.000000,231.000000},{0.000000,7.000000}}");
          Button_Pack:SetProperty("UnifiedSize", "{{0.000000,50.000000},{0.000000,50.000000}}");
          Button_Pack:SetProperty("UnifiedPosition", "{{1.000000,-281.000000},{0.000000,7.000000}}");
          Button_Friend:SetProperty("UnifiedSize", "{{0.000000,50.000000},{0.000000,50.000000}}");
          Button_Friend:SetProperty("UnifiedPosition", "{{1.000000,-231.000000},{0.000000,7.000000}}");
          Button_Team:SetProperty("UnifiedSize", "{{0.000000,50.000000},{0.000000,50.000000}}");
          Button_Team:SetProperty("UnifiedPosition", "{{1.000000,-181.000000},{0.000000,7.000000}}");
          Button_Reputation:SetProperty("UnifiedSize", "{{0.000000,50.000000},{0.000000,50.000000}}");
          Button_Reputation:SetProperty("UnifiedPosition", "{{1.000000,-131.000000},{0.000000,7.000000}}");
          Button_System:SetProperty("UnifiedSize", "{{0.000000,50.000000},{0.000000,50.000000}}");
          Button_System:SetProperty("UnifiedPosition", "{{1.000000,-81.000000},{0.000000,7.000000}}");
          Button_GuildBattleScore:SetProperty("UnifiedPosition", "{{1.000000,-188.000000},{0.000000,0.000000}}");
          Button_ConfraternityPK_Ani:SetProperty("UnifiedSize", "{{0.000000,50.000000},{0.000000,50.000000}}");
          Button_ConfraternityPK_Ani:SetProperty("UnifiedPosition", "{{1.000000,-131.000000},{0.000000,7.000000}}");
	else
	   	  MainMenuBar:SetProperty("UnifiedPosition", "{{0.500000,-431.000000},{1.000000,-71.000000}");
          MainMenuBar:SetProperty("UnifiedSize", "{{0.000000,862.000000},{0.000000,71.000000}");
          Button_Character:SetProperty("UnifiedSize", "{{0.000000,40.000000},{0.000000,40.000000}}");
          Button_Character:SetProperty("UnifiedPosition", "{{0.000000,31.000000},{0.000000,7.000000}}");
          Button_Skills:SetProperty("UnifiedSize", "{{0.000000,40.000000},{0.000000,40.000000}}");
          Button_Skills:SetProperty("UnifiedPosition", "{{0.000000,71.000000},{0.000000,7.000000}}");
          Button_Pet:SetProperty("UnifiedSize", "{{0.000000,40.000000},{0.000000,40.000000}}");
          Button_Pet:SetProperty("UnifiedPosition", "{{0.000000,111.000000},{0.000000,7.000000}}");
          Button_Mission:SetProperty("UnifiedSize", "{{0.000000,40.000000},{0.000000,40.000000}}");
          Button_Mission:SetProperty("UnifiedPosition", "{{0.000000,151.000000},{0.000000,7.000000}}");
          Button_Exchange:SetProperty("UnifiedSize", "{{0.000000,40.000000},{0.000000,40.000000}}");
          Button_Exchange:SetProperty("UnifiedPosition", "{{0.000000,191.000000},{0.000000,7.000000}}");
          Button_Pack:SetProperty("UnifiedSize", "{{0.000000,40.000000},{0.000000,40.000000}}");
          Button_Pack:SetProperty("UnifiedPosition", "{{1.000000,-231.000000},{0.000000,7.000000}}");
          Button_Friend:SetProperty("UnifiedSize", "{{0.000000,40.000000},{0.000000,40.000000}}");
          Button_Friend:SetProperty("UnifiedPosition", "{{1.000000,-191.000000},{0.000000,7.000000}}");
          Button_Team:SetProperty("UnifiedSize", "{{0.000000,40.000000},{0.000000,40.000000}}");
          Button_Team:SetProperty("UnifiedPosition", "{{1.000000,-151.000000},{0.000000,7.000000}}");
          Button_Reputation:SetProperty("UnifiedSize", "{{0.000000,40.000000},{0.000000,40.000000}}");
          Button_Reputation:SetProperty("UnifiedPosition", "{{1.000000,-111.000000},{0.000000,7.000000}}");
          Button_System:SetProperty("UnifiedSize", "{{0.000000,40.000000},{0.000000,40.000000}}");
          Button_System:SetProperty("UnifiedPosition", "{{1.000000,-71.000000},{0.000000,7.000000}}");
          Button_GuildBattleScore:SetProperty("UnifiedPosition", "{{1.000000,-161.000000},{0.000000,0.000000}}");
          Button_ConfraternityPK_Ani:SetProperty("UnifiedSize", "{{0.000000,40.000000},{0.000000,40.000000}}");
          Button_ConfraternityPK_Ani:SetProperty("UnifiedPosition", "{{1.000000,-111.000000},{0.000000,7.000000}}");
	end
  
end
function MainMenuBar_ItemElementFull()
	PushDebugMessage("Không th¬ thêm thêm v§t ph¦m.");
end
--M· thanh công cø thÑ hai
function MainMenuBar_MainMenuBar_On_Clk()
	TurnMenuBar("on")

	local Upbar2State = SystemSetup:GetUpBar2State()
	if 1 == Upbar2State then
		PushEvent( "OPEN_UP_BAR_2", 1, "UpBar2" )
	end

	PushEvent( "SWITCH_MENU_BUTTON", 1 )

	MainMenuBar_MainMenuBar_On:Hide()
	MainMenuBar_MainMenuBar_Off:Show()
	SystemSetup:SetSubMenubarState( 1 )
end

--Ðóng thanh công cø thÑ hai
function MainMenuBar_MainMenuBar_Off_Clk()
	TurnMenuBar("off")

	PushEvent( "OPEN_UP_BAR_2", 0, "UpBar2" )

	PushEvent( "SWITCH_MENU_BUTTON", 0 )

	MainMenuBar_MainMenuBar_On:Show()
	MainMenuBar_MainMenuBar_Off:Hide()
	SystemSetup:SetSubMenubarState( 0 )
end

function MainmenuBar_UpdateDur()
	local i = 1;
	local bFlash = false;
	for i=1,9 do
		local ActionIndex = EnumAction( i, "equip");
		if( ActionIndex:GetEquipDur() < 0.1 ) then
			bFlash = true;
		end
	end
	if( g_Character == bFlash ) then
		return;
	else
		if( bFlash ) then
			Button_Character:PlayWarning( 1 );
		else
			Button_Character:PlayWarning( 0 );
		end
	end
	g_Character = bFlash;

end

function MainmenuBar_PageUp()

	if MAINMENUBAR_PAGENUM == 0 then
		MAINMENUBAR_PAGENUM = 2;
	elseif MAINMENUBAR_PAGENUM == 1 then
		MAINMENUBAR_PAGENUM = 0;
	elseif MAINMENUBAR_PAGENUM == 2 then
		MAINMENUBAR_PAGENUM = 1;
	end

	MainmenuBar_UpdateAll();
end

function MainmenuBar_PageDown()

	if MAINMENUBAR_PAGENUM == 0 then
		MAINMENUBAR_PAGENUM = 1;
	elseif MAINMENUBAR_PAGENUM == 1 then
		MAINMENUBAR_PAGENUM = 2;
	elseif MAINMENUBAR_PAGENUM == 2 then
		MAINMENUBAR_PAGENUM = 0;
	end

	MainmenuBar_UpdateAll();
	MainMenuBar_CleanComboFlash();
end

function MainmenuBar_UpdateAll()
	MainMenuBar_ScrollBar_Number:SetText(tostring(MAINMENUBAR_PAGENUM+1));

	for i=0,2 do
		local bShow = (i==MAINMENUBAR_PAGENUM);
		for j=1,10 do
			if i==MAINMENUBAR_PAGENUM then
				MAINMENUBAR_BUTTONS[i*10+j]:Show();
			else
				MAINMENUBAR_BUTTONS[i*10+j]:Hide();
			end
		end
	end
	for k=1,10 do
		MAINMENUBAR_BUTTONS[50+k]:Hide();
	end

	SetMenuBarPageNumber(MAINMENUBAR_PAGENUM);

	MainMenuBar_UpdateButtonTip();
	MainMenuBar_CleanComboFlash();

end

function MainMenuBar_CleanComboFlash()
	for i=1,30 do
	   	COMBOSKILL_FLASH_JUNIOR[i]:Hide()
		COMBOSKILL_FLASH_SENIOR[i]:Hide()
	end
end

function MainmenuBar_EnableTransfigureSkillDrag(flag)

	local PropertyValue = "False"
	if flag == 1 then
		PropertyValue = "True"
	end
	for j=1,10 do
		MAINMENUBAR_BUTTONS[50+j]:SetProperty("DraggingEnabled", PropertyValue)
	end

end

function MainmenuBar_CheckChiJiSkillLevel()
	for j=1,10 do
		local actionbtn = MAINMENUBAR_BUTTONS[50+j]
		local actionId =actionbtn:GetActionItem()
		if  actionbtn:IsVisible() and  actionId > 0 then
			 Lua_CheckChiJiSkillLevel(actionId) 
		end
	end
end

function MainmenuBar_ShowTransfigureSkill( flag )
	local  isCJScene = TLCJ:IsInTLCJScene() 
	if flag == 1 then
		for j=1,10 do
			MAINMENUBAR_BUTTONS[50+j]:Show();
			MAINMENUBAR_BUTTONS[50+j]:SetActionItem(-1);
			for i=0,2 do
				MAINMENUBAR_BUTTONS[i*10+j]:Hide();
			end
		end
		local count =Transfiguration:GetTransfigeActionItemCount()
		local canbeCancel = Transfiguration:TransfigeActionCanbeCancel()
		if canbeCancel == 1 then
			if count >= 2 then --xác nh§n c¥n l¾n h½n 2 , vì có mµt kÛ nång hüy bö BUFF biªn thân
				local lastAction = count
				count = count - 1--Cái cu¯i c¯ ð¸nh · v¸ trí MAINMENUBAR_BUTTONS[ 60 ], là action kÛ nång hüy biªn thân
				if(count > 9)then
					count = 9
				end
				local idx = 1;
				for i=0,count-1 do
					local act = Transfiguration:EnumTransfigeAction(tonumber(i));
					if act and act:GetID() ~= 0 then
						MAINMENUBAR_BUTTONS[idx + 50]:SetActionItem(act:GetID());
						MAINMENUBAR_BUTTONS[idx + 50]:Bright()
						Lua_CheckSnowManPVPAction(act:GetID())
						PutActionToMainmenuBar( idx + 50 - 1, act:GetID(), 1 )
						idx = idx +1;
						if(idx>9)then
							break;
						end
					end
				end
				--V¸ trí MAIN_ 4 _BUTTONS[ 60 ] xØ lý ð£c bi®t
				if lastAction > 10 then
					lastAction = 10
				end
				local action = Transfiguration:EnumTransfigeAction(tonumber(lastAction) - 1);
				if action and action:GetID() ~= 0 then
					MAINMENUBAR_BUTTONS[60]:SetActionItem(action:GetID());
					MAINMENUBAR_BUTTONS[60]:Bright()
					PutActionToMainmenuBar( 59, action:GetID(), 1 )
				end
				SetMenuBarPageNumber(5);--Ð£c tä
			end
		else
			if (count <=0) then
				--
			else
				if(count > 10)then
						count = 10
				end
				local nSelfZoneWorldID = DataPool:GetSelfZoneWorldID();
				local idx = 1;
				for i=0,count-1 do
					local act = Transfiguration:EnumTransfigeAction(tonumber(i));
					if act and act:GetID() ~= 0 then
						if ( nSelfZoneWorldID == 9031 or nSelfZoneWorldID == 9015 ) then
							--Long Môn ð£c tä [Tø Bäo B°n: KÛ nång hüy biªn thân cüa BUFF biªn thân khoáng công ð£t · v¸ trí F 10 ]
							if ( act:GetDefineID() == 3109 ) then
								MAINMENUBAR_BUTTONS[60]:SetActionItem(act:GetID());
								MAINMENUBAR_BUTTONS[60]:Bright()
								PutActionToMainmenuBar( 59, act:GetID(), 1 )
							else
								MAINMENUBAR_BUTTONS[idx + 50]:SetActionItem(act:GetID());
								MAINMENUBAR_BUTTONS[idx + 50]:Bright()
								PutActionToMainmenuBar( idx + 50 - 1, act:GetID(), 1 )
								idx = idx +1;
								if(idx>10)then
									break;
								end
							end
						else
							MAINMENUBAR_BUTTONS[idx + 50]:SetActionItem(act:GetID());
							if isCJScene~=1 then
								MAINMENUBAR_BUTTONS[idx + 50]:Bright()
							end
							PutActionToMainmenuBar( idx + 50 - 1, act:GetID(), 1 )
							idx = idx +1;
							if(idx>10)then
								break;
							end
						end
					end
					SetMenuBarPageNumber(5);--Ð£c tä
				end
			end
		end
		if isCJScene > 0 then
			MainmenuBar_EnableTransfigureSkillDrag(1)
			--MainmenuBar_CheckChiJiSkillLevel()
		else
			MainmenuBar_EnableTransfigureSkillDrag(0)
		end
	else
		for j=1,10 do
			PutActionToMainmenuBar( 50 + j - 1, 0, 0 )
			--MAINMENUBAR_BUTTONS[50+j]:Hide();
		end
		MainmenuBar_UpdateAll();
	end
	
	MainMenuBar_UpdateButtonTip();
	MainMenuBar_CleanComboFlash();
end

--XØ lý phím t¡t Ctrl+ 1
function MainmenuBar_PageOne()
	MAINMENUBAR_PAGENUM = 0;
	MainmenuBar_UpdateAll();
end

--XØ lý phím t¡t Ctrl+ 2
function MainmenuBar_PageTwo()
	MAINMENUBAR_PAGENUM = 1;
	MainmenuBar_UpdateAll();
end

--XØ lý phím t¡t Ctrl+ 3
function MainmenuBar_PageThree()
	MAINMENUBAR_PAGENUM = 2;
	MainmenuBar_UpdateAll();
end

function MainMenuBar_UpdateButtonTip()
	local tip,str
	local AcceArryEx = 10   --Trong mäng phím t¡t tùy chïnh, 11 ph¥n tØ ð¥u không cho phép ngß¶i ch½i tùy chïnh
	for i=1,10 do
	   str = SystemSetup:GetAcceTip(i + AcceArryEx);
	   tip = string.format( "TopRight %s", str )
	   MAINMENUBAR_BUTTONS[i]:SetProperty("CornerChar", tip);
	   MAINMENUBAR_BUTTONS[i+10]:SetProperty("CornerChar", tip);
	   MAINMENUBAR_BUTTONS[i+20]:SetProperty("CornerChar", tip);
	   MAINMENUBAR_BUTTONS[i+50]:SetProperty("CornerChar", tip);
	end

		local noChatActiveMode = Variable:GetVariable("NonChatActive");
	if noChatActiveMode == "1" then
		Button_Character	:SetToolTip("#{JPYD_130822_1}")
		Button_Pet				:SetToolTip("#{JPYD_130822_3}")
		Button_Mission		:SetToolTip("#{JPYD_130822_4}")
		Button_Exchange	:SetToolTip("#{JPYD_130822_5}")
		Button_Friend		:SetToolTip("#{JPYD_130822_7}")
		Button_Team			:SetToolTip("#{JPYD_130822_8}")
		Button_Reputation:SetToolTip("#{JPYD_130822_9}")

		Button_Skills		:SetToolTip("#{JPYD_130822_2}")
		Button_Pack			:SetToolTip("#{JPYD_130822_6}")
	
	else
		Button_Character	:SetToolTip("#{INTERFACE_XML_566}")
		Button_Skills			:SetToolTip("#{INTERFACE_XML_346}")
		Button_Pet				:SetToolTip("#{INTERFACE_XML_855}")
		Button_Mission		:SetToolTip("#{INTERFACE_XML_572}" )
		Button_Exchange	:SetToolTip("#{INTERFACE_XML_368}")
		Button_Pack			:SetToolTip("#{INTERFACE_XML_725}" )
		Button_Friend		:SetToolTip("#{INTERFACE_XML_313}")
		Button_Team			:SetToolTip("#{XSYH_XML_44}")
		Button_Reputation:SetToolTip("#{INTERFACE_XML_125}")
	end
end

function MainMenuBar_BattleScore_Clicked()
	City:AskGuildBattleScore();
end

function MainMenuBar_NotifyNewSkills( flag )
	if (flag == 1 ) then
		Button_Skills:PlayWarning( 1 );
	else
		Button_Skills:PlayWarning( 0 );
	end
end

function MainMenuBar_UnInstallChatActionButton(index)

	if (index < 0) or (index > 10) then
		return
	end

	--L¤y thông tin gói hành ðµng c¥n gÞ bö
	local actionID, actionValidDate, actionCount, actionMinIndex, actionType = DataPool : Get_RMB_ChatActionInfo(index);
	local realActionID = DataPool : Get_RMB_ChatActionRealID(actionID);

	if realActionID > 0 and actionCount > 0 and actionMinIndex > 0 and actionType > 0 then
		local tmpItem = -1
		--Xóa tr¡ng thông tin cüa m²i nút có chÑa gói hành ðµng trên thanh shortcut
		for i = 1, MAINMENUBAR_BUTTON_NUM do
			--L¤y s¯ hi®u cüa Action Item hi®n tÕi trong bäng t±ng Action Item
		  tmpItem = MAINMENUBAR_BUTTONS[i]:GetActionItem();
		  if (tmpItem ~= -1) then
		  	--Duy®t m²i Action Item trong gói hành ðµng hi®n tÕi, xem có ID nào b¢ng v¾i Action Item hi®n tÕi không.
		  	for j = 1, actionCount do
					local theAction = nil
					if actionType == 2 then
						theAction = Talk : EnumDoubleChatMood(actionMinIndex + j - 2);
					else 
						theAction = Talk : EnumChatMood(actionMinIndex + j - 2);
					end
					if (theAction:GetID() ~= 0) and (theAction:GetID() == tmpItem) then
						MAINMENUBAR_BUTTONS[i] : SetActionItem(-1);						--Hüy Action Item trên nút
						DataPool : UnInstall_RMB_ChatAction_BarItem(i-1);			--Xóa bän ghi tß½ng Ñng Action Item ðßþc lßu trong Main Menu Bar (s¯ hi®u tß½ng Ñng Drag Name)
					end
				end
		  end
		end
		for i = 51, 60 do
			--L¤y s¯ hi®u cüa Action Item hi®n tÕi trong bäng t±ng Action Item
		  tmpItem = MAINMENUBAR_BUTTONS[i]:GetActionItem();
		  if (tmpItem ~= -1) then
		  	--Duy®t m²i Action Item trong gói hành ðµng hi®n tÕi, xem có ID nào b¢ng v¾i Action Item hi®n tÕi không.
		  	for j = 1, actionCount do
					local theAction = nil
					if actionType == 2 then
						theAction = Talk : EnumDoubleChatMood(actionMinIndex + j - 2);
					else 
						theAction = Talk : EnumChatMood(actionMinIndex + j - 2);
					end
					if (theAction:GetID() ~= 0) and (theAction:GetID() == tmpItem) then
						MAINMENUBAR_BUTTONS[i] : SetActionItem(-1);						--Hüy Action Item trên nút
						DataPool : UnInstall_RMB_ChatAction_BarItem(i-1);			--Xóa bän ghi tß½ng Ñng Action Item ðßþc lßu trong Main Menu Bar (s¯ hi®u tß½ng Ñng Drag Name)
					end
				end
		  end
		end		
	end

	--Tiªp ðó xóa control trên giao di®n Main Menu Bar_ 2
	DataPool : UnInstall_RMB_ChatAction(index , 2)

end

function MainMenuBar_ClearChatActionButton(index, nID, nData)

	if (index < 0) or (index > 10) then
		return
	end

	--L¤y thông tin gói hành ðµng c¥n gÞ bö
	local actionID, actionValidDate, actionCount, actionMinIndex, actionType = DataPool : Get_RMB_ChatActionInfo(index);
	local realActionID = DataPool : Get_RMB_ChatActionRealID(actionID);

	if realActionID > 0 and actionCount > 0 and actionMinIndex > 0 and actionType > 0 then
		local tmpItem = -1
		--Xóa tr¡ng thông tin cüa m²i nút có chÑa gói hành ðµng trên thanh shortcut
		for i = 1, MAINMENUBAR_BUTTON_NUM do
			--L¤y s¯ hi®u cüa Action Item hi®n tÕi trong bäng t±ng Action Item
		  tmpItem = MAINMENUBAR_BUTTONS[i]:GetActionItem();
		  if (tmpItem ~= -1) then
		  	--Duy®t m²i Action Item trong gói hành ðµng hi®n tÕi, xem có ID nào b¢ng v¾i Action Item hi®n tÕi không.
		  	for j = 1, actionCount do
					local theAction = nil
					if actionType == 2 then
						theAction = Talk : EnumDoubleChatMood(actionMinIndex + j - 2);
					else 
						theAction = Talk : EnumChatMood(actionMinIndex + j - 2);
					end
					local theActionID = theAction:GetID()
					if (theAction:GetID() ~= 0) and (theAction:GetID() == tmpItem) then
						MAINMENUBAR_BUTTONS[i] : SetActionItem(-1);						--Hüy Action Item trên nút
						DataPool : UnInstall_RMB_ChatAction_BarItem(i-1);			--Xóa bän ghi tß½ng Ñng Action Item ðßþc lßu trong Main Menu Bar (s¯ hi®u tß½ng Ñng Drag Name)
					end
				end
		  end
		end
		for i = 51, 60 do
			--L¤y s¯ hi®u cüa Action Item hi®n tÕi trong bäng t±ng Action Item
		  tmpItem = MAINMENUBAR_BUTTONS[i]:GetActionItem();
		  if (tmpItem ~= -1) then
		  	--Duy®t m²i Action Item trong gói hành ðµng hi®n tÕi, xem có ID nào b¢ng v¾i Action Item hi®n tÕi không.
		  	for j = 1, actionCount do
					local theAction = nil
					if actionType == 2 then
						theAction = Talk : EnumDoubleChatMood(actionMinIndex + j - 2);
					else 
						theAction = Talk : EnumChatMood(actionMinIndex + j - 2);
					end
					local theActionID = theAction:GetID()
					if (theAction:GetID() ~= 0) and (theAction:GetID() == tmpItem) then
						MAINMENUBAR_BUTTONS[i] : SetActionItem(-1);						--Hüy Action Item trên nút
						DataPool : UnInstall_RMB_ChatAction_BarItem(i-1);			--Xóa bän ghi tß½ng Ñng Action Item ðßþc lßu trong Main Menu Bar (s¯ hi®u tß½ng Ñng Drag Name)
					end
				end
		  end
		end		
	end

	--Tiªp tøc d÷n d©p nút gói hành ðµng trên giao di®n Main Menu Bar_ 2
	DataPool : Clear_ChatAction_Bar("MainMenuBar_2", index, nID, nData);

end


function MainMenuBar_OnOpenGruidClick()
	if TLCJ:IsInTLCJScene() > 0 then
		PushDebugMessage("#{TLCJ_20240709_69}")
		return 
	end
	if IsTBFinalServer() > 0 then
	--Nªu ngß¶i ch½i hi®n ðang · server ð£c bi®t chung kªt liên phøc, thì trñc tiªp m· giao di®n Hùng Bá Thiên HÕ, không c¥n xØ lý phán ðoán khác, vì ngß¶i ch½i xác nh§n có bang hµi
		Guild:AskGuildMembersInfo();		--Yêu c¥u dæ li®u bang hµi
		ZhanTuanInterface:GetZhanTuanInfo();
		return
	end
  	local guildID, clanID = DataPool:GetGuildClanID()
	local nAllianceID = Player:GetData("AllianceID")




    --- Cä không có thª lñc, cûng không có bang hµi
    if guildID < 0 and clanID < 0 then
        PushDebugMessage( "Chßa vào bang hµi. Hãy ðªn LÕc Dß½ng (237, 236) PhÕm Thu¥n Nhân xin gia nh§p Bang" )
        --- Nªu là · K phøc, còn c¥n hi®n mµt nh¡c nh· n±i b§t
        --if KVKInterface:IsInKVKServer() == 1 then
          --  PushDebugMessage( "#{KVKSL_110628_72}" )
        --end
        return
    end

    --- Nªu ngß¶i ch½i có cä thª lñc và bang hµi
    if guildID >= 0 and (clanID >= 0 or nAllianceID>=0) then
        --- Nªu là · K phøc, m· bäng thª lñc
        if KVKInterface:IsInKVKServer() == 1 then
        	if nAllianceID>=0 then --M· giao di®n Chiªn Minh
        		--Nªu ngß¶i ch½i có Chiªn Minh, khi ¤y · Thiên NgoÕi nh¤n nút bang hµi, m£c ð¸nh b§t ra giao di®n Chiªn Minh
			local alliancemark =0;
          end
        --- Nªu là · nguyên phøc, m· bäng bang hµi
        else
            Guild:ToggleGuildDetailInfo()
        end
        return
    end

    --- Nªu ngß¶i ch½i không có thª lñc, chï có bang hµi, b¤t lu§n thª nào, ð«u m· giao di®n bang hµi
    if guildID >= 0 and clanID < 0 then
        Guild:ToggleGuildDetailInfo()
        return
    end


    
end




--!!!reloadscript =MainMenuBar
function MainMenuBar_FreshManGuide(nType, nTextID, nPosID)
    if nType ~= 1 and      --1 is reset and open
        nType ~= 2 then    --2 is modify
        return
    end

    local fX = 0
    local fY = 0
    if 1 == nPosID then      --1 is Button_Pack
        fX, fY = this:GetChildOffset("Button_Pack")
        fX = fX + Button_Pack:GetProperty("AbsoluteWidth") / 2
    elseif 2 == nPosID then  --2 is Button_Character
        fX, fY = this:GetChildOffset("Button_Character")
        fX = fX + Button_Character:GetProperty("AbsoluteWidth") / 2
    elseif 3 == nPosID then  --3 is Button_Action
        if g_NeedTipID < 0 then
            return
        end
        fX, fY = this:GetChildOffset("MainMenuBar_Button_ActionFrame")
        fX = fX + MAINMENUBAR_BUTTONS[1]:GetProperty("AbsoluteWidth") * (g_NeedTipID + 0.5)
    elseif 4 == nPosID then  --4 is Button_Pet
 --       fX, fY = this:GetChildOffset("Button_Pet")
 --       fX = fX + Button_Pet:GetProperty("AbsoluteWidth") / 2
	local PosX = tonumber(MainMenuBar:GetProperty("AbsoluteXPosition"))
	local PosY = tonumber(MainMenuBar:GetProperty("AbsoluteYPosition"))
	fX, fY = this:GetChildOffset("Button_Pet")
	local fH = tonumber(Button_Pet:GetProperty("AbsoluteHeight"))
	local fW = tonumber(Button_Pet:GetProperty("AbsoluteWidth"))
	fX = math.floor(tonumber(fX + PosX + (fW * 0.5)))
	fY = math.floor(tonumber(fY + PosY ))
	OpenFreshManGuideNew(nType, fX, fY, fW, fH, 6, 0, "MainMenuBar")
	if nTextID == 21 then	--Chïnh sØa m¾i Q 3 - 2013
		DataPool:SetCurrentFreshManGuideItemValue(21);
	end
	return
    elseif 5 == nPosID then  --5 is Button_Mission
        fX, fY = this:GetChildOffset("Button_Mission")
        fX = fX + Button_Mission:GetProperty("AbsoluteWidth") / 2
        --Nh§n thêm chút vi®c
        Button_Mission:PlayWarning(1)
    elseif 6 == nPosID then
	local PosX = tonumber(MainMenuBar:GetProperty("AbsoluteXPosition"))
	local PosY = tonumber(MainMenuBar:GetProperty("AbsoluteYPosition"))
	fX, fY = this:GetChildOffset("Button_Mission")
	local fH = tonumber(Button_Mission:GetProperty("AbsoluteHeight"))
	local fW = tonumber(Button_Mission:GetProperty("AbsoluteWidth"))
	fX = math.floor(tonumber(fX + PosX + (fW * 0.5)))
	fY = math.floor(tonumber(fY + PosY ))
	OpenFreshManGuideNew(nType, fX, fY, fW, fH, 5, 0, "MainMenuBar")
	return
    elseif 7 == nPosID then
	local PosX = tonumber(MainMenuBar:GetProperty("AbsoluteXPosition"))
	local PosY = tonumber(MainMenuBar:GetProperty("AbsoluteYPosition"))
	fX, fY = this:GetChildOffset("Button_Pack")
	local fH = tonumber(Button_Pack:GetProperty("AbsoluteHeight"))
	local fW = tonumber(Button_Pack:GetProperty("AbsoluteWidth"))
	fX = math.floor(tonumber(fX + PosX + (fW * 0.5)))
	fY = math.floor(tonumber(fY + PosY ))
	OpenFreshManGuideNew(nType, fX, fY, fW, fH, 7, 0, "MainMenuBar")
	return
    elseif 8 == nPosID then
	local Action = EnumMainMenuBarAction(6)
	if Action ~= nil and Action:GetID() ~= 0 then
		--Hß¾ng dçn nhi®m vø tân thü Q 3 - 2013 , nªu ngß¶i ch½i di chuy¬n phím t¡t cüa t÷a kÜ ho£c l§t trang thanh kÛ nång thì s¨ không hi¬n th¸ mûi tên chï dçn
		if Action:GetDefineID() == 21 and MAINMENUBAR_PAGENUM == 0 then
			local PosX = tonumber(MainMenuBar:GetProperty("AbsoluteXPosition"))
			local PosY = tonumber(MainMenuBar:GetProperty("AbsoluteYPosition"))
			fX, fY = this:GetChildOffset("Button_Action7")
			local fH = tonumber(Button_Action7:GetProperty("AbsoluteHeight"))
			local fW = tonumber(Button_Action7:GetProperty("AbsoluteWidth"))
			fX = math.floor(tonumber(fX + PosX + (fW * 0.5)))
			fY = math.floor(tonumber(fY + PosY ))
			OpenFreshManGuideNew(nType, fX, fY, fW, fH, 9, 0, "MainMenuBar")
		end
	end
	PushEvent("OPEN_FRESHMAN_NEWNPCCHAT",5)
	return
    elseif 9 == nPosID then	--Khi EXP thång c¤p ð¥y
	local PosX = tonumber(MainMenuBar:GetProperty("AbsoluteXPosition"))
	local PosY = tonumber(MainMenuBar:GetProperty("AbsoluteYPosition"))
	fX, fY = this:GetChildOffset("Button_Character")
	local fH = tonumber(Button_Character:GetProperty("AbsoluteHeight"))
	local fW = tonumber(Button_Character:GetProperty("AbsoluteWidth"))
	fX = math.floor(tonumber(fX + PosX + (fW * 0.5)))
	fY = math.floor(tonumber(fY + PosY ))
	OpenFreshManGuideNew(nType, fX, fY, fW, fH, 4, 0, "MainMenuBar")
	local nLevel = Player:GetData("LEVEL")
	if nLevel == 10 then	--Hß¾ng dçn thång c¤p thü công tân thü Q 3 - 2013 , chï xu¤t hi®n bong bóng hµi thoÕi khi thång t× c¤p 10 lên c¤p 11
		PushEvent("OPEN_FRESHMAN_NEWNPCCHAT",12)
	end
	g_ShowCharSelf = 1
	return
	elseif 10 == nPosID then	--Hß¾ng dçn t÷a kÜ m¾i
	local PosX = tonumber(MainMenuBar:GetProperty("AbsoluteXPosition"))
	local PosY = tonumber(MainMenuBar:GetProperty("AbsoluteYPosition"))
	fX, fY = this:GetChildOffset("Button_Character")
	local fH = tonumber(Button_Character:GetProperty("AbsoluteHeight"))
	local fW = tonumber(Button_Character:GetProperty("AbsoluteWidth"))
	fX = math.floor(tonumber(fX + PosX + (fW * 0.5)))
	fY = math.floor(tonumber(fY + PosY ))
	OpenFreshManGuideNew(nType, fX, fY, fW, fH, 8, 0, "MainMenuBar")
	DataPool:SetCurrentFreshManGuideItemValue(20)		--Giao di®n hß¾ng dçn t÷a kÜ m¾i
	elseif 11 == nPosID then
	local PosX = tonumber(MainMenuBar:GetProperty("AbsoluteXPosition"))
	local PosY = tonumber(MainMenuBar:GetProperty("AbsoluteYPosition"))
	fX, fY = this:GetChildOffset("Button_Skills")
	local fH = tonumber(Button_Skills:GetProperty("AbsoluteHeight"))
	local fW = tonumber(Button_Skills:GetProperty("AbsoluteWidth"))
	fX = math.floor(tonumber(fX + PosX + (fW * 0.5)))
	fY = math.floor(tonumber(fY + PosY ))
	OpenFreshManGuideNew(nType, fX, fY, fW, fH, 24, 0, "MainMenuBar")
	return
	elseif 12 == nPosID then
		local PosX = tonumber(MainMenuBar:GetProperty("AbsoluteXPosition"))
		local PosY = tonumber(MainMenuBar:GetProperty("AbsoluteYPosition"))
		fX, fY = this:GetChildOffset("Button_System")
		local fH = tonumber(Button_System:GetProperty("AbsoluteHeight"))
		local fW = tonumber(Button_System:GetProperty("AbsoluteWidth"))
		fX = math.floor(tonumber(fX + PosX + (fW * 0.5)))
		fY = math.floor(tonumber(fY + PosY ))
		OpenFreshManGuideNew(nType, fX, fY, fW, fH, 27, 0, "MainMenuBar")
		return
    else
        return               --unkown position
    end
    OpenFreshManGuide(nType, nTextID, fX, fY, "MainMenuBar", "northeast")
end

function MainMenuBar_TimeReach()
	--MainMenuBar_Doub_Text:Hide()
	MainMenuBar_Doub:Hide()
	MainMenuBar_Doub_Watch:Hide()
	MainMenuBar_EXP2:Show()
	MainMenuBar_EXP3:Hide()
	MainMenuBar_DoubleExp_Flash:Hide()
	--MainMenuBar_Doub_Text:SetText("")
end

function MainMenuBar_ShowWatchTooltip()
	local timetips = ""
	local timewatch = MainMenuBar_Doub_Watch:GetProperty("Timer");
	local timecurrent = tonumber(timewatch)
	if(timecurrent == 0 or timecurrent < -1) then
		return
	end

	local  hour;
	local  minute;
	local  second;
	local  day;
	day = math.floor(timecurrent/86400);
	hour =  math.floor(timecurrent/3600);
	minute = math.floor(math.mod(timecurrent, 3600)/60);
	second = math.mod(math.mod(timecurrent, 3600), 60); --- ( 60 * minute)//Giá tr¸ hi®u chïnh chính xác + 1
	
	if day == 0 then
		if hour == 0  then
			if second < 10 then
				timetips = minute..":".."0"..second;
			else
				timetips = minute..":"..second;
			end
		else
			timetips = hour.."h"
		end
	else
		timetips = day.." Thiên"
	end
	--local tipsShow = ScriptGlobal_Format("#{IM2BEI_141114_02}", timetips)
	MainMenuBar_Doub_Watch:SetToolTip( "#{IM2BEI_141114_02}" );
end

function MainMenuBar_RefreshWuYiTip()
	
	
	Button_CharacterImage:Hide()

end

function MainMenuBar_RefreshPetTip()

	Button_Pet_Tips:Hide()

end

function MainMenuBar_UpdateFriendFlash()

	if DataPool:GetMailNumber() ~= 0 then
		Button_Friend:SetFlash(1)
		return
	end
	
	if DataPool:HaveNewIMMsg() == 1 then
		Button_Friend:SetFlash(1)
		return
	end
	
	Button_Friend:SetFlash(0)

end
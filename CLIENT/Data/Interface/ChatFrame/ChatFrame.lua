local g_KeepHeight = 105; --????????????????
local g_MinHeight = 112; --???????
local g_MaxHeight = 336; --???????
local g_Spin = 4
local g_FenpingMinHeight = 108; --????????
local g_FenpingMaxHeight = 192; --????????

local g_MinWidth	=	320;	--??????????
local g_MaxWidth	=	608;	--??????????

local g_MaxFrameHeight = 423   --?????????
local g_MinFrameHeight = 255   -- or 255 depend on buttonframe

local g_SpeakerHeight = 85
local g_CheckBoxHeight = 20
local g_ToggleButtonHeight = 19
local g_EditBarHeight = 19

local g_MoveUpHeight = 70; --?????????????
local g_CurSpeakerName = "";
local g_CurSpeakerZoneworldid = -1
local g_CurSpeakerDisplayName = "" --???@???
local channel_config = {};
local CHANNEL_DATA = {};

local channel_seltab = 0;		--????“??”
local channel_tab = {};
local CHANNEL_TAB_MAX = 7;	--???????Tab
local g_channel_fenping = 7; --??ID
local channel_tab_total = 6;	--???????Tab, 0 & 1

local channel_sendhis = 0;	--0 ?????????????
														--1 ÊÇ´Ó·¢ËÍÀúÊ·Àï»ñÈ¡µÄ×Ö´®
local channel_sendhis2 = 0;

local g_CurFlashTab = -1;

local channel_flash = {};

local g_CurSecretFlag = -1;

local g_TBlevel = 0;

local g_CurSecretType = -1;

local g_ChatFramePrivate = "";
--ÉèÖÃ
local CHANNEL_DATA_NEAR =
	{
		"set:Buttons image:Channelvicinity_Normal", 		-- ????????
		"set:Buttons image:ChannelVicinity_Hover", 		-- ????????
		"set:Buttons image:ChannelVicinity_Pushed",		-- ????????
		"#cFFFFFF",									-- ??????
		"#e010101#cFFFFFF",						-- ??????
--		"#91#e010101#cFFFFFF",
	};

local CHANNEL_DATA_SCENE =
	{
		"set:Buttons image:ChannelWorld_Normal",
		"set:Buttons image:ChannelWorld_Hover",
		"set:Buttons image:ChannelWorld_Pushed",
		"#cFFFFFF",
		"#e010101#c00FFCC",					--????
--		"#92#e010101#c00FF00",
	};

local CHANNEL_DATA_PRIVATE =
	{
		"set:Buttons image:ChannelPersonal_Normal",
		"set:Buttons image:ChannelPersonal_Hover",
		"set:Buttons image:ChannelPersonal_Pushed",
		"#cFFFFFF",
		"#e010101#cFF7C80",					--????
--		"#98#e010101#c99CC00",
	};

local CHANNEL_DATA_SYSTEM =
	{
		"set:Buttons image:ChannelPersonal_Normal",
		"set:Buttons image:ChannelPersonal_Hover",
		"set:Buttons image:ChannelPersonal_Pushed",
		"#cFF0000",
		"#e010101#cFF0000",					--????
--		"#96#e010101#cFFFF00",
	};

local CHANNEL_DATA_TEAM =
	{
		"set:Buttons image:ChannelTeam_Normal",
		"set:Buttons image:ChannelTeam_Hover",
		"set:Buttons image:ChannelTeam_Pushed",
		"#cFFFFFF",
		"#e010101#cCC99FF",					--????
--	"#93#e010101#cFFFF00",
	};

local CHANNEL_DATA_SELF =
	{
		"set:Buttons image:ChannelTeam_Normal",
		"set:Buttons image:ChannelTeam_Hover",
		"set:Buttons image:ChannelTeam_Pushed",
		"#e010101#cFFFFFF",
--		"#e010101#cFFFF00",				--¡¾×ÔÓÃ¡¿
		"nouse",
	};

local CHANNEL_DATA_HELP =
	{
		"set:Buttons image:ChannelTeam_Normal",
		"set:Buttons image:ChannelTeam_Hover",
		"set:Buttons image:ChannelTeam_Pushed",
		"#e010101#cFFFFFF",
--		"#e010101#cFFFF00",				--¡¾°ïÖú¡¿
		"nouse",
	};

local CHANNEL_DATA_MENPAI =
	{
		"set:Buttons image:ChannelMenpai_Normal",
		"set:Buttons image:ChannelMenpai_Hover",
		"set:Buttons image:ChannelMenpai_Pushed",
		"#cFFFFFF",
		"#e010101#cFFFF00",					--????
--		"#94#e010101#cFFFF00",
	};

local CHANNEL_DATA_GUILD =
	{
		"set:Buttons image:ChannelCorporative_Normal",
		"set:Buttons image:ChannelCorporative_Hover",
		"set:Buttons image:ChannelCorporative_Pushed",
		"#cFFFFFF",
		"#e010101#cFFCC99",					--????
--		"#95#e010101#cFFFF00",
	};

local CHANNEL_DATA_GUILD_LEAGUE =
	{
		"set:CommonFrame6 image:ChannelTongMeng_Normal",
		"set:CommonFrame6 image:ChannelTongMeng_Hover",
		"set:CommonFrame6 image:ChannelTongMeng_Pushed",
		"#cFFFFFF",
		"#e010101#c66c4fc",					--??????
--		"#95#e010101#cFFFF00",
	};

local CHANNEL_DATA_IPREGION =
	{
		"set:UIIcons image:ChannelCorporative_Normal",
		"set:UIIcons image:ChannelCorporative_Hover",
		"set:UIIcons image:ChannelCorporative_Pushed",
		"#e010101#cFFFFFF",
--		"#e010101#cFFFF00",				--¡¾Í¬³Ç¡¿
		"nouse",
	};

local CHANNEL_DATA_RAID =
	{
		"set:Union1 image:Union_Channel_Normal",
		"set:Union1 image:Union_Channel_Hover",
		"set:Union1 image:Union_Channel_Pushed",
		"#cFFFFFF",
		"#e010101#cff3300",					--????
	};

local CHANNEL_DATA_RAIDSQUAD =
	{
		"set:Buttons image:ChannelTeam_Normal",
		"set:Buttons image:ChannelTeam_Hover",
		"set:Buttons image:ChannelTeam_Pushed",
		"#cFFFFFF",
		"#e010101#cCC99FF",					--????
	};

local CHANNEL_DATA_BIGWORLD =
	{
		"set:Button12 image:ChannelOUT_Normal",
		"set:Button12 image:ChannelOUT_Hover",
		"set:Button12 image:ChannelOUT_Pushed",
		"#cFFFFFF",
		"#e010101#cFF0000",					--????
	};
--- 2014Q1´óÊÀ½ç¸ÄÔì£¬ÊÀ×å¹¦ÄÜÈ¥³ý¡£-- By Godwit. 2014.02.08
--- local CHANNEL_DATA_CLAN =
--- 	{
--- 		"set:Button12 image:ChannelShili_Normal",
--- 		"set:Button12 image:ChannelShili_Hover",
--- 		"set:Button12 image:ChannelShili_Pushed",
--- 		"#cFFFFFF",
--- 		"#e010101#cFF0000",					--¡¾ÊÆÁ¦¡¿
--- 	};
local CHANNEL_DATA_ZHENGZHAO =
	{
		"set:Button12 image:ChannelShili_Normal",
		"set:Button12 image:ChannelShili_Hover",
		"set:Button12 image:ChannelShili_Pushed",
		"#cFFFFFF",
		"#e010101#cFF0000",					--????
	};
	

local CHANNEL_DATA_T300 =
	{
		"set:Button12 image:ChannelOUT_Normal",
		"set:Button12 image:ChannelOUT_Hover",
		"set:Button12 image:ChannelOUT_Pushed",
		"#cFFFFFF",
		"#e010101#cFF0000",					--?T300?
	};
	
local CHANNEL_DATA_PAID_WORLD =
	{
		"set:Buttons image:ChannelJiangHu_Normal",
		"set:Buttons image:ChannelJiangHu_Hover",
		"set:Buttons image:ChannelJiangHu_Pushed",
		"#cFFFFFF",
		"#e010101#c00FFCC",					--????
--		"#92#e010101#c00FF00",
	};
	
local g_theCurrentChannel = "near";
local g_theCurrentChannelName = "";
local g_MoveCtl = nil;

-- ±£´æË«ÈËÁÄÌì¶¯×÷×Ö·û´®ÐÅÏ¢
local g_ChatActionTxt = "";
local g_InputLanguageIcon = {};

local m_UserIndex = {0,0,0}

function ChatFrame_GetCityRaw()
	local ret = {"Thành",0,1,0,1,0,0,1,0,0,0,0,1,1,1,1,0,0,0,0,0,0,0,0,0};
	return ret
end

function ChatFrame_PreLoad()
	this:RegisterEvent("APPLICATION_INITED",true);
	this:RegisterEvent("PLAYER_ENTERING_WORLD",true);
	this:RegisterEvent("CHAT_MESSAGE",true);
	this:RegisterEvent("CHAT_CHANNEL_CHANGED",true);
	this:RegisterEvent("CHAT_CHANGE_PRIVATENAME",true);
	this:RegisterEvent("CHAT_TAB_CREATE_FINISH",true);
	this:RegisterEvent("CHAT_TAB_CONFIG_FINISH",true);
	this:RegisterEvent("ACCELERATE_KEYSEND",true);
	this:RegisterEvent("CHAT_CONTEX_MENU",true);
	this:RegisterEvent("CHAT_ACTSET",true);							-- ??????
	this:RegisterEvent("CHAT_DOUBLE_ACTSET",true);				-- ??????
	this:RegisterEvent("CHAT_ADJUST_MOVE_CTL",true);
	this:RegisterEvent("CHAT_LOAD_TAB_CONFIG",true);
	this:RegisterEvent("CHAT_MENUBAR_ACTION",true);			-- ??????????
	this:RegisterEvent("RESET_ALLUI",true);
	this:RegisterEvent("SHOW_SPEAKER",true);
	this:RegisterEvent("FLASH_TAB",true);

	-- ×¢²áÍ¬³ÇÆµµÀÉÁË¸, µÇÂ¼ºóÉÁË¸XÃë
	this:RegisterEvent("UI_COMMAND",true);

	this:RegisterEvent("CHAT_FENPING_CREATE",true);
	this:RegisterEvent("CHAT_FENPING_CONFIG",true);
	this:RegisterEvent("CHAT_FENPING_CLOSE",true);
	this:RegisterEvent("OPEN_FENPING_DLG_CHATFRAME",true);
	this:RegisterEvent("HIDE_TLBB_MAIN",true);

	this:RegisterEvent("CHAT_ACCEPT_DOUBLE_ACTION_STRING",true);		-- ????????????????
	this:RegisterEvent("CHAT_INPUTLANGUAGE_CHANGE",true);
	this:RegisterEvent("CHAT_TEXTCOLOR_SELECT",true);
	this:RegisterEvent("CHAT_FACEMOTION_SELECT",true);
	this:RegisterEvent("ASK_MainMenuBar_EditBox_POS_SIZE",true);
	this:RegisterEvent("HIDE_THIS_UI",true);
	this:RegisterEvent("SHOW_SECRETSPEAKER",true);
	this:RegisterEvent("XUNZONG_GET_CURRENTCHANNEL",true);
	this:RegisterEvent("SHOW_TSPEAKER",true);
		
end

function ChatFrame_OnLoad()

	
	g_InputLanguageIcon[1] = "set:Button2 image:BtnE_Normal";
	g_InputLanguageIcon[2052] = "set:Buttons image:IME_Chinese";
	g_InputLanguageIcon[1033] = "set:Button2 image:BtnE_Normal";


	CHANNEL_DATA["near"] = CHANNEL_DATA_NEAR;
	CHANNEL_DATA["scene"] = CHANNEL_DATA_SCENE;
	CHANNEL_DATA["private"] = CHANNEL_DATA_PRIVATE;
	CHANNEL_DATA["system"] = CHANNEL_DATA_SYSTEM;
	CHANNEL_DATA["team"] = CHANNEL_DATA_TEAM;
	CHANNEL_DATA["self"] = CHANNEL_DATA_SELF;
	CHANNEL_DATA["menpai"] = CHANNEL_DATA_MENPAI;
	CHANNEL_DATA["guild"] = CHANNEL_DATA_GUILD;
	CHANNEL_DATA["guild_league"] = CHANNEL_DATA_GUILD_LEAGUE;
	CHANNEL_DATA["help"] = CHANNEL_DATA_HELP;
	CHANNEL_DATA["ipregion"] = CHANNEL_DATA_IPREGION;

	CHANNEL_DATA["raid"] = CHANNEL_DATA_RAID;
	CHANNEL_DATA["raidsquad"] = CHANNEL_DATA_RAIDSQUAD;
	CHANNEL_DATA["bigworld"] = CHANNEL_DATA_BIGWORLD;
---		CHANNEL_DATA["clan"] = CHANNEL_DATA_CLAN;
	CHANNEL_DATA["zhengyou"] = CHANNEL_DATA_ZHENGZHAO;
	CHANNEL_DATA["t300"] = CHANNEL_DATA_T300;
	CHANNEL_DATA["paid_world"] = CHANNEL_DATA_PAID_WORLD;


	--TABÒ³µÄÅäÖÃÐÅÏ¢
	channel_tab[2] = Chat_SelfChk;
	channel_tab[3] = Chat_City;
	channel_tab[4] = Chat_CreateChk1;
	channel_tab[5] = Chat_JiangHu;
	channel_tab[6] = Chat_CreateChk2;
	channel_tab[7] = Chat_CreateChk3;

	channel_flash[3] = Chat_City_Flash

	-- °´  GameDefine2.h ÖÐ ENUM_CHAT_TYPE Ë³Ðò
	channel_config[0] = {"Chung",1,1,1,1,1,1,1,1,0,1,0,0,1,1,1,0,1, 0,0,0,0,1,0,1,1};
	channel_config[1] = {"HT",0,0,0,1,1,0,0,0,1,0,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0};
	channel_config[2] = {"M§t",0,1,0,1,0,0,1,0,0,0,0,0,1,1,1,0,1, 1,0,0,0,0,0,1,0};
	channel_config[3] = ChatFrame_GetCityRaw();
	channel_config[4] = {"#{ZZDY_130131_85}",0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0, 0,1,0,0,0,0,0,0};
	channel_config[5] = {"Giang h°",0,1,0,1,0,0,0,0,0,0,0,0,0,0,1,0,0, 0,0,0,0,0,0,0,1};
	channel_config[6] = {"",1,1,1,1,1,1,1,1,1,1,0,0,1,1,1,0,1, 0,0,0,0,1,0,0,0};
	channel_config[7] = {"",1,1,1,1,1,1,1,1,1,1,0,0,1,1,1,0,1, 0,0,0,0,1,0,0,0};
	--·ÖÆÁ
	channel_config[8] = {"",1,1,1,1,1,1,1,1,0,1,0,0,1,1,1,0,1, 1,0,0,0,1,0,1,1};

	--Òþ²ØÐ¡À®°È
	Chat_ChatSpeaker_StarWindow:SetText( "" );
	Chat_ChatSpeaker_StarWindow:SetProperty( "Name","" );
	Chat_ChatSpeaker_StarWindow:Hide();
	Chat_ChatSpeaker_StarWindow2:Hide();

	Chat_Frame_FenpingFrame:Hide();
	NotFlashAllTab()

	Chat_Chat_ScaleBtn:SetProperty("MiniHeight" ,tostring(g_MinFrameHeight) )
	Chat_Chat_ScaleBtn:SetProperty("MaxHeight" ,tostring(g_MaxFrameHeight) )
	Chat_Chat_ScaleBtn:SetProperty("MinWidth" ,tostring(g_MinWidth) )
	Chat_Chat_ScaleBtn:SetProperty("MaxWidth" ,tostring(g_MaxWidth) )

end

function ChatFrame_OnEvent(event)

	
	if ( event == "PLAYER_ENTERING_WORLD" ) then
		
		--ÉèÖÃÀúÊ·ÏûÏ¢¼ÇÂ¼±£´æµÄ×î´óÖµ
		Talk:SetMaxSaveNumber(tonumber(Chat_Frame_History:GetProperty("ChatBoardNumber")));
		--ÉèÖÃÏµÍ³ÏûÏ¢µÄ×Ô¶¯ÏûÊ§Ê±¼ä¼ä¸ô
		Talk:SetDisappearTime(tonumber(Chat_Frame_History:GetProperty("BoardKillTimer")));
		Talk:SetCurTab(channel_seltab);

		ChatFrame_SetTabConfig( 0 );
		ChatFrame_SetTabConfig( 1 );
		ChatFrame_SetTabConfig( 2 );
		ChatFrame_SetTabConfig( 3 );
		ChatFrame_SetTabConfig( 4 );
		ChatFrame_SetTabConfig( 5 );
		channel_tab[3]:SetText("Thành");
		channel_tab[4]:SetText("Chiêu");
		channel_tab[5]:SetText("Giang h°");
		ChatFrame_SetChannelSel(g_theCurrentChannel, g_theCurrentChannelName);

		local noChatActiveMode = Variable:GetVariable("NonChatActive");
		if(noChatActiveMode==nil or noChatActiveMode=="0") then
			MainMenuBar_EditBox:SetProperty("DefaultEditBox", "True");
		end
		ChatFrame_InputLanguage_Changed();

		Chat_CheckBox_Frame:Hide()
		local _,_,_,_,_,_,_,_,_,f10,_,_,_,_,_,_,_,_,_,_,_,_,_,_ = SystemSetup:GameGetData();
		local alphaStr = string.format("%f" , f10 / 2 )
		Chat_Frame_HistoryFrame:SetProperty("Alpha" , alphaStr)
		Chat_Frame_FenpingFrame:SetProperty("Alpha" , alphaStr)
		this:Show();
	elseif (event == "UI_COMMAND") and (tonumber( arg0 ) == 870001002) then
		
	elseif (event == "CHAT_MESSAGE" ) then
		--ChatFrame_InsertChatContent(arg0, arg1, arg2);
	elseif (event == "CHAT_CHANNEL_CHANGED" ) then
		ChatFrame_ChannelChanged(arg0);
	elseif (event == "CHAT_TAB_CREATE_FINISH") then
		ChatFrame_CreateTabFinish(arg0,arg1,arg2);
	elseif (event == "CHAT_FENPING_CREATE") then
		ChatFrame_CreateFenping(arg0);
	elseif (event == "CHAT_FENPING_CLOSE") then
		ChatFrame_CloseFenping(arg0);
	elseif (event == "CHAT_FENPING_CONFIG") then
		ChatFrame_ConfigFenping(arg0);
	elseif (event == "OPEN_FENPING_DLG_CHATFRAME") then
		ChatFrame_OpenFenpingDlg(arg0);
	elseif (event == "CHAT_TAB_CONFIG_FINISH") then
		ChatFrame_ConfigTabFinish(arg0,arg1,arg2);
	elseif (event == "ACCELERATE_KEYSEND") then
		ChatFrame_HandleAccKey(arg0,arg1,arg2);
	elseif (event == "CHAT_CHANGE_PRIVATENAME") then
		ChatFrame_ChangePrivateName(arg0);
	elseif (event == "CHAT_CONTEX_MENU") then
		ChatFrame_ContexMenu_Open(arg0,arg1);
	elseif (event == "CHAT_ACTSET")	then							-- ??????
		ChatFrame_ActSetMessage(arg0, 1);
	elseif (event == "CHAT_DOUBLE_ACTSET")	then			-- ??????
		ChatFrame_ActSetMessage(arg0, 2);
	elseif (event == "CHAT_ADJUST_MOVE_CTL") then
	--	ChatFrame_AdjustMoveCtl(arg0, arg1);
	elseif (event == "CHAT_LOAD_TAB_CONFIG") then
		ChatFrame_LoadTabConfig(arg2,arg0,arg1);

	-- ½ÓÊÜÁÄÌìÀ¸ÊäÈë×Ö·û´®
	elseif (event == "CHAT_MENUBAR_ACTION") then
		ChatFrame_HandleMenuBarAction(arg0,arg1,arg2);
	-- elseif (event == "RESET_ALLUI") then
		-- -- Òþ²Ø¶àÓàµÄTab´°Ìå
		-- channel_tab_total = 5;
		-- for i= channel_tab_total, CHANNEL_TAB_MAX-1 do
			-- ChatFrame_SetTabMouseRButtonHollow(i, 1);
			-- channel_tab[i]:Hide();
		-- end
		-- g_theCurrentChannel = "near";
		-- g_theCurrentChannelName = "";
		-- channel_seltab = 0;
		-- --Òþ²ØÐ¡À®°È
		-- Chat_ChatSpeaker_StarWindow:SetText( "" );
		-- Chat_ChatSpeaker_StarWindow:SetProperty( "Name","" );
		-- Chat_ChatSpeaker_StarWindow:Hide();
		-- Chat_ChatSpeaker_StarWindow2:Hide();

		-- Chat_SystemChk : SetCheck(1)

		-- --ÏÈ¹Ø± ·ÖÆÁ TT:81898
		-- Talk:CloseFenping();

		-- NotFlashAllTab()
		-- ChatFrame_SetEditBoxTxt("");
		-- ChatFrame_SetChannelSel("near","");
		-- PushEvent("XUNZONG_CHANGE_CURRENTCHANNEL", g_theCurrentChannel)
		-- g_ChatFramePrivate = "";
	  	-- PushEvent("XUNZONG_CHANGE_PRIVATE", g_ChatFramePrivate);
	elseif (event == "SHOW_SPEAKER") then
		Chat_ChatSpeaker_StarWindow:SetProperty( "Font","SongTiBmp12" );
		g_CurSecretType = -1;
		g_CurSpeakerName = arg0;
		g_CurSpeakerContex = arg1;
		g_CurSpeakerZoneworldid = tonumber(arg2)
		g_CurSpeakerDisplayName = g_CurSpeakerName
		local selfZoneWorldID = DataPool:GetSelfZoneWorldID()
		local chatsymbol = tonumber(arg3)
		local strSymbol = ""
		if chatsymbol > 0 then
			local trs = Player:LuaFnGetChatSymbolData("Transfer_BYID",chatsymbol)
			if trs~=nil then
				strSymbol = "#+"..tostring(trs)
			end
		end
		
		if(Player:GetName() == g_CurSpeakerName and (selfZoneWorldID == g_CurSpeakerZoneworldid or selfZoneWorldID == -1 or g_CurSpeakerZoneworldid == -1) )then
			Chat_ChatSpeaker_StarWindow:SetText( strSymbol.."#e010101["..tostring( arg0 ).."]#W:"..tostring(arg1) );
		else
			if selfZoneWorldID ~= 0 and selfZoneWorldID ~= g_CurSpeakerZoneworldid and g_CurSpeakerZoneworldid ~= -1 then
				local serverName = DataPool:GetServerName( g_CurSpeakerZoneworldid )
				g_CurSpeakerDisplayName = g_CurSpeakerName.."@"..tostring(serverName)
				Chat_ChatSpeaker_StarWindow:SetText( strSymbol.."#e010101#c00ccff["..tostring( g_CurSpeakerDisplayName ).."]#W:"..tostring(arg1) )
			else
				Chat_ChatSpeaker_StarWindow:SetText( strSymbol.."#e010101#c00ccff["..tostring( arg0 ).."]#W:"..tostring(arg1) );
			end
		end
		
		Chat_ChatSpeaker_StarWindow:SetProperty( "Name",strSymbol..strSymbol.."["..tostring(arg0).."@"..g_CurSpeakerZoneworldid.."]" );
		Chat_ChatSpeaker_StarWindow:SetProperty( "Reset","false" );
		Chat_ChatSpeaker_StarWindow2:SetProperty( "Reset","false" );
		Talk:HideContexMenu4Speaker();
--	È¡ÏûÃ¿´ÎÔÚÍ¬³Ç·¢ÑÔÖÐ³öÏÖ°´Å¥ÉÁË¸
--	elseif (event == "FLASH_TAB") then
--
--		local showTab = tonumber(arg0);
--		local isShow  = tonumber(arg1);
--
--		if(showTab > 0 and showTab < CHANNEL_TAB_MAX -1) then
--			if(isShow > 0 ) then
--				FlashTab(showTab);
--			else
--				NotFlashTab(showTab);
--			end
--		end

	-- ÉÏÏßÍ¬³ÇÆµµÀÉÁË¸
	elseif (event == "UI_COMMAND") and (tonumber( arg0 ) == 870001001) then
			FlashTab(3);
			SetTimer("ChatFrame","StopFlashCityChannel()", 5000);		--?????10??????

	-- elseif(event == "CHAT_ACCEPT_DOUBLE_ACTION_STRING") then
		-- ChatFrame_DoubleChatActionMessageSend(tonumber(arg0), tostring(arg1));
	-- elseif (event == "CHAT_INPUTLANGUAGE_CHANGE") then
		-- ChatFrame_InputLanguage_Changed();
	-- elseif (event == "CHAT_TEXTCOLOR_SELECT") then
		-- ChatFrame_SelectColorFaceFinish(arg0, arg1);
	-- elseif (event == "CHAT_FACEMOTION_SELECT") then
		-- ChatFrame_SelectColorFaceFinish(arg0, arg1);
	-- elseif (event == "HIDE_THIS_UI") then
		-- if this:IsVisible() then
			-- this:Hide()
		-- else
			-- this:Show()
		-- end
	-- elseif (event == "ASK_MainMenuBar_EditBox_POS_SIZE") then
		-- ChatFrame_DispatchEditBoxPosSize()
	-- elseif (event == "SHOW_SECRETSPEAKER") then
		-- Chat_ChatSpeaker_StarWindow:SetProperty( "Font","SongTiBmp12" );
		-- g_CurSecretType = 1;
		-- g_CurSecretFlag = arg0;
		-- g_CurSpeakerContex = arg1;
		-- g_CurSpeakerZoneworldid = tonumber(arg2)
		-- local selfZoneWorldID = DataPool:GetSelfZoneWorldID()

		-- if (g_CurSecretFlag == "1") then
			-- Chat_ChatSpeaker_StarWindow:SetText( "#e010101#-63#GÄúµÄºÃÓÑ#W:"..tostring(arg1) );
		-- elseif (g_CurSecretFlag == "2") then
			-- Chat_ChatSpeaker_StarWindow:SetText( "#e010101#-60#cff0000ÄúµÄ³ðÈË#W:"..tostring(arg1) );
		-- elseif	(g_CurSecretFlag == "3") then
			-- Chat_ChatSpeaker_StarWindow:SetText( "#e010101#-61#WÄúµÄÏûÏ¢#W:"..tostring(arg1) );
		-- else
			-- Chat_ChatSpeaker_StarWindow:SetText( "#e010101#-62#cbe38ff½­ºþÆæÎÅ#W:"..tostring(arg1) );
		-- end
		-- Chat_ChatSpeaker_StarWindow:SetProperty( "Name","[speaker]" );
		-- Chat_ChatSpeaker_StarWindow:SetProperty( "Reset","false" );
		-- Chat_ChatSpeaker_StarWindow2:SetProperty( "Reset","false" );
		-- Talk:HideContexMenu4Speaker();
	-- elseif (event == "XUNZONG_GET_CURRENTCHANNEL") then
		-- PushEvent("XUNZONG_CHANGE_CURRENTCHANNEL", g_theCurrentChannel);
	  	-- PushEvent("XUNZONG_CHANGE_PRIVATE", g_ChatFramePrivate);
	end
end

function StopFlashCityChannel()
	NotFlashTab(3);
	KillTimer("StopFlashCityChannel()");		--?????
end

function ClenTBLevel()
	g_TBlevel = 0
	KillTimer("ClenTBLevel()");		--?????
end

function NotFlashTab(idx)
	for i =2, 6 do
		if(idx == i and channel_flash[i])then
			g_CurFlashTab = -1;
			channel_flash[i] : Play( false );
		end
	end
end

function FlashTab(idx)
	for i =2, 6 do
		if(idx == i and channel_flash[i])then
			g_CurFlashTab = idx;
			channel_flash[i] : Play( true );
		end
	end
end

function NotFlashAllTab()
	for i =2, 6 do
		if(channel_flash[i])then

			channel_flash[i] : Play( false );
		end

	end

	g_CurFlashTab = -1;
end

function ChatFrame_ChannelListSelect()
	Chat_Frame_ChannelFrame:Hide();
	
	local selCh = Chat_Frame_Channel:GetProperty("HoverChannel");
	local prv = Chat_Frame_Channel:GetHoverChannelName();
	
	ChatFrame_ChannelListChange( selCh, prv );
end

function ChatFrame_ChannelListChange( selChannel, prvtxt)

	if(CHANNEL_DATA[selChannel] == nil) then
		return;
	end

	g_theCurrentChannel = selChannel;
	g_theCurrentChannelName = prvtxt;

	ChatFrame_SetChannelSel(g_theCurrentChannel, g_theCurrentChannelName);
	local curtxt = MainMenuBar_EditBox:GetItemElementsString();
	local facetxt = Talk:ModifyChatTxt(g_theCurrentChannel, g_theCurrentChannelName, curtxt);
	ChatFrame_SetEditBoxTxt(facetxt);
	PushEvent("XUNZONG_CHANGE_CURRENTCHANNEL", g_theCurrentChannel)
	if(g_theCurrentChannel == "private") then
		g_ChatFramePrivate = facetxt;
	else
		g_ChatFramePrivate = "";
	end
	PushEvent("XUNZONG_CHANGE_PRIVATE", g_ChatFramePrivate);
end

function ChatFrame_ChangePrivateName( newname )
	if(ChatFrame_IsNameMySelf(newname) > 0) then
		return;
	end
	local curtxt = MainMenuBar_EditBox:GetItemElementsString();
	local facetxt = Talk:ModifyChatTxt("private", newname, curtxt);
	ChatFrame_SetEditBoxTxt(facetxt);
	g_ChatFramePrivate = facetxt;
	PushEvent("XUNZONG_CHANGE_PRIVATE", g_ChatFramePrivate);
end

function ChatFrame_InsertChatContent(chatType, chatTalkerName, chatContent)
	if(CHANNEL_DATA[chatType] == nil) then
		return
	end

	local strFinal;
	local strHeader = Talk:GetChannelHeader(chatType, chatTalkerName);
	if(nil == strHeader) then
		return
	end
	if(chatTalkerName == "" and chatType ~= "self") then
		strFinal = CHANNEL_DATA[chatType][5];
		strFinal = strFinal .. "[" .. strHeader .. "]";
		strFinal = strFinal .. CHANNEL_DATA[chatType][4] ..chatContent;
	else
		if(chatType ~= "self") then
			strFinal = CHANNEL_DATA[chatType][5];
			if(string.byte(chatContent, 1) ~= 64 and string.byte(chatContent, 1) ~= 42) then -- '@' ??????
				strFinal = strFinal .. "[" .. strHeader .. "]";
				if(ChatFrame_IsNameMySelf(chatTalkerName) > 0) then
					strFinal = strFinal .. "#W[" .. chatTalkerName .. "]";
				else
					strFinal = strFinal .. Talk:GetHyperLinkString(chatType,chatTalkerName);
				end
				strFinal = strFinal .. CHANNEL_DATA[chatType][4] .. ":" ..chatContent;
			else
				local strTemplate = Talk:GetTalkTemplateString(chatTalkerName, chatContent);
				strFinal = strFinal .. "[" .. strHeader .. "]";
				strFinal = strFinal .. strTemplate;
			end
		else
			strFinal = CHANNEL_DATA[chatType][4] .. chatContent;
		end
	end

	Chat_Frame_History:InsertChatString(strFinal);

end

function ChatFrame_DispatchEditBoxPosSize()

	local EditboxX= MainMenuBar_EditBox:GetProperty("AbsoluteXPosition") + Chat_ToolBar:GetProperty("AbsoluteXPosition") + Chat_Frame:GetProperty("AbsoluteXPosition")
	local EditboxY = MainMenuBar_EditBox:GetProperty("AbsoluteYPosition") + Chat_ToolBar:GetProperty("AbsoluteYPosition") + Chat_Frame:GetProperty("AbsoluteYPosition")
	local EditboxWidth = MainMenuBar_EditBox:GetProperty("AbsoluteWidth")
	local EditboxHeight = MainMenuBar_EditBox:GetProperty("AbsoluteHeight")
	PushEvent("REQ_MainMenuBar_EditBox_POS_SIZE", EditboxX, EditboxY, EditboxWidth,EditboxHeight)

end

function ChatFrame_PrepareMove()
	g_MoveCtl = {
					frame = Chat_Frame,
					check = Chat_CheckBox_Frame,
					history = Chat_Frame_HistoryFrame,
					toolbar1 = Chat_ToolBar,
					toolbar2 = Chat_Button_ChatFrame,
					fenping = Chat_Frame_FenpingFrame,
					speaker = Chat_ChatSpeaker,
				};
end

--ÉèÖÃÉÏÆÁ¸ß¶È
function ChatFrame_MoveCtl(dir)
	ChatFrame_PrepareMove();

	local absFrameHeight = g_MoveCtl.frame:GetProperty("AbsoluteHeight");
	local absFenpingHeight = g_MoveCtl.fenping:GetProperty("AbsoluteHeight");
	local absHistoryHeight = g_MoveCtl.history:GetProperty("AbsoluteHeight");
	local absCheckHeight = g_MoveCtl.check:GetProperty("AbsoluteHeight");
	local absToolBarHeight_1 = g_MoveCtl.toolbar1:GetProperty("AbsoluteHeight");
	local absToolBarHeight_2 = g_MoveCtl.toolbar2:GetProperty("AbsoluteHeight");
	local absToolBarHeight = absToolBarHeight_1 + absToolBarHeight_2
	local absSpeakerHeight = g_MoveCtl.speaker:GetProperty("AbsoluteHeight")
	local step = 28;

	if(dir > 0) then
		--·ÖÆÁ¿ª×Å
		if g_MoveCtl.fenping:IsVisible() then
			--×îÍâ¿òÒÑ´ï×î´óÖµ£¬ËõÐ¡·ÖÆÁ
			if tonumber(absFrameHeight) >= g_MaxFrameHeight then
				--·ÖÆÁÒÑ¾­×îÐ¡Öµ£¬²»ÄÜÔÙËõ
				if absFenpingHeight - step < g_FenpingMinHeight then
					return
				else
					--fenping
					local udimStr_fenping = string.format("{%f,%f}", 0.000000, absFenpingHeight - step );
					g_MoveCtl.fenping:SetProperty("UnifiedHeight", udimStr_fenping );
					udimStr_fenping= string.format("{%f,%f}", 1.000000, -(absToolBarHeight + absFenpingHeight - step));
					g_MoveCtl.fenping:SetProperty("UnifiedYPosition", udimStr_fenping);
				end
			--×îÍâ¿òÃ»ÓÐ´ïµ½×î´óÖµ£¬Ö±½ÓÔö¼Ó£¬·ÖÆÁ²»¶¯
			else
				if absFrameHeight + step > g_MaxFrameHeight then
					step = g_MaxFrameHeight - absFrameHeight
				end
				--frame
				g_MoveCtl.frame:SetProperty("AbsoluteHeight", absFrameHeight + step );
				local udimStr_frame= string.format("{%f,%f}", 1.000000, -(absFrameHeight + step + g_MoveUpHeight));
				g_MoveCtl.frame:SetProperty("UnifiedYPosition", udimStr_frame);
			end
		--·ÖÆÁ¹Ø×Å
		else
			--×îÍâ¿òÒÑ´ï×î´óÖµ
			if tonumber(absFrameHeight) >= g_MaxFrameHeight then
				return
			else
				if absFrameHeight + step > g_MaxFrameHeight then
					step = g_MaxFrameHeight - absFrameHeight
				end
				--frame
				g_MoveCtl.frame:SetProperty("AbsoluteHeight", absFrameHeight + step );
				local udimStr_frame= string.format("{%f,%f}", 1.000000, -(absFrameHeight + step + g_MoveUpHeight));
				g_MoveCtl.frame:SetProperty("UnifiedYPosition", udimStr_frame);
			end
		end
	else
		if tonumber(absHistoryHeight) <= g_MinHeight then
			return
		else
			if absHistoryHeight - step < g_MinHeight then
				step = absHistoryHeight - g_MinHeight
			end
			--frame
			g_MoveCtl.frame:SetProperty("AbsoluteHeight", absFrameHeight - step );
			local udimStr_frame= string.format("{%f,%f}", 1.000000, -(absFrameHeight - step + g_MoveUpHeight));
			g_MoveCtl.frame:SetProperty("UnifiedYPosition", udimStr_frame);
		end
	end
	--History
	if g_MoveCtl.fenping:IsVisible() then
		local new_absFenpingHeight = g_MoveCtl.fenping:GetProperty("AbsoluteHeight");
		local other_Height = absSpeakerHeight + absCheckHeight + new_absFenpingHeight + absToolBarHeight + g_Spin
		local udimStr_history = string.format("{%f,%f}", 1.000000, -other_Height);
		g_MoveCtl.history:SetProperty("UnifiedHeight" ,udimStr_history)

	else
		local other_Height = absSpeakerHeight + absCheckHeight + absToolBarHeight
		local udimStr_history = string.format("{%f,%f}", 1.000000, -other_Height);
		g_MoveCtl.history:SetProperty("UnifiedHeight" ,udimStr_history)
	end
	Chat_Frame_History:ScrollToEnd();
end

--ÉèÖÃÏÂÆÁ¸ß¶È
function ChatFrame_MoveCtl_Fenping(dir)
	ChatFrame_PrepareMove();

	local absFrameHeight = g_MoveCtl.frame:GetProperty("AbsoluteHeight");
	local absFenpingHeight = g_MoveCtl.fenping:GetProperty("AbsoluteHeight");
	local absHistoryHeight = g_MoveCtl.history:GetProperty("AbsoluteHeight");
	local absCheckHeight = g_MoveCtl.check:GetProperty("AbsoluteHeight");
	local absToolBarHeight_1 = g_MoveCtl.toolbar1:GetProperty("AbsoluteHeight");
	local absToolBarHeight_2 = g_MoveCtl.toolbar2:GetProperty("AbsoluteHeight");
	local absToolBarHeight = absToolBarHeight_1 + absToolBarHeight_2
	local absSpeakerHeight = g_MoveCtl.speaker:GetProperty("AbsoluteHeight")
	local step = 28;

	--ÏÂÃæ3Î»±íÊ¾ÊÇ·ñÐèÒªÒÆ¶¯¿Ø¼þµÄÎ»ÖÃ
	local bMoveFrame = 0
	local bMoveHistory = 0
	local bMoveFenping = 0
	--×¢Òâ£¬²ß»®ÒªÇó£ºÉÏÏÂÁ½¸öÆÁ×ÜºÍÓÐ×î´óÖµ£¬ÏÂÃæÆÁµÄ×î´ó¸ß¶ÈÎªg_FenpingMaxHeight,µ±Á½ÆÁ×ÜºÍ´ïµ½×î´óÖµµÄÊ±ºò£¬ÏÂÃæµÄÆÁ»á¶¥¿ªÉÏÃæµÄÆÁ
	if absFenpingHeight + step > g_FenpingMaxHeight then
		--ÏÂÆÁµÄ¸ß¶È³¬¹ý×î´óÖµ£¬Ëõ»ØÔ­ÓÐÖµ
		step = absFenpingHeight - g_FenpingMinHeight;
		--fenping
		local udimStr_fenping = string.format("{%f,%f}", 0.000000, absFenpingHeight - step );
		g_MoveCtl.fenping:SetProperty("UnifiedHeight", udimStr_fenping );
		udimStr_fenping= string.format("{%f,%f}", 1.000000, -(absToolBarHeight + absFenpingHeight - step));
		g_MoveCtl.fenping:SetProperty("UnifiedYPosition", udimStr_fenping);
		--frame
		g_MoveCtl.frame:SetProperty("AbsoluteHeight", absFrameHeight - step );
		local udimStr_frame= string.format("{%f,%f}", 1.000000, -(absFrameHeight - step + g_MoveUpHeight));
		g_MoveCtl.frame:SetProperty("UnifiedYPosition", udimStr_frame);
	else
		--ÏÂÆÁ¸ß¶ÈÃ»³¬¹ý×î´óÖµ,Ôö¼Ó·ÖÆÁ¸ß¶È
		--fenping
		local udimStr_fenping = string.format("{%f,%f}", 0.000000, absFenpingHeight + step );
		g_MoveCtl.fenping:SetProperty("UnifiedHeight", udimStr_fenping );
		udimStr_fenping= string.format("{%f,%f}", 1.000000, -(absToolBarHeight + absFenpingHeight + step));
		g_MoveCtl.fenping:SetProperty("UnifiedYPosition", udimStr_fenping);

		if absFrameHeight + step > g_MaxFrameHeight then
			--frame
			g_MoveCtl.frame:SetProperty("AbsoluteHeight", g_MaxFrameHeight );
			local udimStr_frame= string.format("{%f,%f}", 1.000000, -(g_MaxFrameHeight + g_MoveUpHeight));
			g_MoveCtl.frame:SetProperty("UnifiedYPosition", udimStr_frame);
		else
			--frame
			g_MoveCtl.frame:SetProperty("AbsoluteHeight", absFrameHeight + step );
			local udimStr_frame= string.format("{%f,%f}", 1.000000, -(absFrameHeight + step + g_MoveUpHeight));
			g_MoveCtl.frame:SetProperty("UnifiedYPosition", udimStr_frame);
		end
	end

	--History

	local new_absFenpingHeight = g_MoveCtl.fenping:GetProperty("AbsoluteHeight");
	local other_Height = absSpeakerHeight + absCheckHeight + new_absFenpingHeight + absToolBarHeight + g_Spin
	local udimStr_history = string.format("{%f,%f}", 1.000000, -other_Height);
	g_MoveCtl.history:SetProperty("UnifiedHeight" ,udimStr_history)

	Chat_Frame_History:ScrollToEnd();
	Chat_Frame_Fenping:ScrollToEnd();
end

--ÉèÖÃÁ½ÆÁµÄ¿í¶È
function ChatFrame_WidthCtl(dir)
	ChatFrame_PrepareMove();
	local absFrameWidth = g_MoveCtl.frame:GetProperty("AbsoluteWidth");

	local step;
	if(dir > 0) then
		step = -18
		if(absFrameWidth-step > g_MaxWidth) then
			return;
		end
	else
		step = 18;
		if(absFrameWidth-step < g_MinWidth) then
			return;
		end
	end

	--frame
	g_MoveCtl.frame:SetProperty("AbsoluteWidth", absFrameWidth-step);

	Chat_Frame_History:ScrollToEnd();
	Chat_Frame_Fenping:ScrollToEnd();
end

function ChatFrame_AdjustMoveCtl( screenWidth, screenHeight )
	ChatFrame_PrepareMove();
end

function ChatFrame_ChannelChanged(force)

	if(force == "force_near") then
		g_theCurrentChannel = "near"
		ChatFrame_SetChannelSel(g_theCurrentChannel, "");
	elseif(force == "close_team" and g_theCurrentChannel == "team") then
		g_theCurrentChannel = "near"
		ChatFrame_SetChannelSel(g_theCurrentChannel, "");
	elseif(force == "close_menpai" and g_theCurrentChannel == "menpai") then
		g_theCurrentChannel = "near"
		ChatFrame_SetChannelSel(g_theCurrentChannel, "");
	elseif(force == "close_guild" and g_theCurrentChannel == "guild") then
		g_theCurrentChannel = "near"
		ChatFrame_SetChannelSel(g_theCurrentChannel, "");
	elseif(force == "close_guild_league" and g_theCurrentChannel == "guild_league") then
		g_theCurrentChannel = "near"
		ChatFrame_SetChannelSel(g_theCurrentChannel, "");
	elseif(g_theCurrentChannel == "private") then
		g_theCurrentChannel = "near"
		ChatFrame_SetChannelSel(g_theCurrentChannel, "");
	elseif(force == "close_raid" and g_theCurrentChannel == "raid") then
		g_theCurrentChannel = "near"
		ChatFrame_SetChannelSel(g_theCurrentChannel, "");
	elseif(force == "close_raid" and g_theCurrentChannel == "raidsquad") then
		g_theCurrentChannel = "near"
		ChatFrame_SetChannelSel(g_theCurrentChannel, "");
	elseif(force == "close_bigworld" and g_theCurrentChannel == "bigworld") then
		g_theCurrentChannel = "near"
		ChatFrame_SetChannelSel(g_theCurrentChannel, "");
		--¹Ø± ÆµµÀÁÐ±í£¬²»È»ÔÝÁôµÄÏÔÊ¾´íÎó
		Chat_Frame_ChannelFrame:Hide()
	elseif(force == "close_t300" and g_theCurrentChannel == "t300") then
		g_theCurrentChannel = "near"
		ChatFrame_SetChannelSel(g_theCurrentChannel, "");
		--¹Ø± ÆµµÀÁÐ±í£¬²»È»ÔÝÁôµÄÏÔÊ¾´íÎó
		Chat_Frame_ChannelFrame:Hide()
	elseif(force == "add_t300" and (g_theCurrentChannel == "scene" or g_theCurrentChannel == "menpai" or g_theCurrentChannel == "ipregion" or g_theCurrentChannel == "paid_world") ) then
		if(Lua_GetServerID() ~= 100 and g_theCurrentChannel == "scene") then
			g_theCurrentChannel = "scene"
		else
			g_theCurrentChannel = "near"
			ChatFrame_SetChannelSel(g_theCurrentChannel, "");
			Chat_Frame_ChannelFrame:Hide()
		end
		
		if(Lua_GetServerID() ~= 100 and g_theCurrentChannel == "paid_world") then
			g_theCurrentChannel = "paid_world"
		else
			g_theCurrentChannel = "near"
			ChatFrame_SetChannelSel(g_theCurrentChannel, "");
			Chat_Frame_ChannelFrame:Hide()
		end
	end	
--- 2014Q1´óÊÀ½ç¸ÄÔì£¬ÊÀ×å¹¦ÄÜÈ¥³ý¡£-- By Godwit. 2014.02.08
---    elseif(force == "close_clan" and g_theCurrentChannel == "clan") then
---		g_theCurrentChannel = "near"
---		ChatFrame_SetChannelSel(g_theCurrentChannel, "");
---	end
	  PushEvent("XUNZONG_CHANGE_CURRENTCHANNEL", g_theCurrentChannel)
	  g_ChatFramePrivate = "";
	  PushEvent("XUNZONG_CHANGE_PRIVATE", g_ChatFramePrivate);
end

-- Ñ¡ÖÐÄ³Ò»¸öTab¶ÔÓ¦µÄÆµµÀ
function Chat_ChangeTabIndex( nIndex )
	Chat_Frame_History:RemoveAllChatString();
	channel_seltab = nIndex;
	Talk:SetCurTab(channel_seltab);
	
	ChatFrame_FixTabConfig()
	
	if channel_config[nIndex] == nil then
		Talk:InsertHistory( nIndex, "" );
	else
		local i = 2;
		local strConfig = "";
		while channel_config[nIndex][i] ~= nil do
			strConfig = strConfig .. tostring(channel_config[nIndex][i]);
			i = i+1;
		end
		Talk:InsertHistory( nIndex, strConfig);
	end

	Chat_Frame_History:ScrollToEnd();

	if(g_CurFlashTab == channel_seltab and channel_seltab > 0)then
		NotFlashTab(g_CurFlashTab);
	end
end

-- ²¶×½Tab°´Å¥Ê§°ÜÊ±µÄ²Ù×÷
-- ½â¾ö TT£º47859	¡¾ÆµµÀ¡¿×óÏÂ·½4¸öÆµµÀÀ¸£¬×ó¼ü°´×¡Ò»¸öÆµµÀÀ¸±êÌâ£¬ÍÏ¶¯µ½·ÇÆµµÀÀ¸±êÌâºóËÉÊÖ£¬ÆµµÀÀ¸±êÌâ¸Ä±ä£¬ÄÚÈÝ²»±ä
function Chat_OnTabCaptureLost (nIndex)
	if nIndex ~= channel_seltab then
		Chat_ChangeTabIndex(nIndex);
	end
end

function ChatFrame_CreateTabFinish(tabName,tabCfg, strFlg)
	if(tabName == nil or tabCfg == nil or strFlg == nil) then
		return;
	end

	if(strFlg == "cancel") then
		--channel_tab_total = channel_tab_total - 1;
	elseif(strFlg == "sucess") then
		channel_tab_total = channel_tab_total + 1;
		if(tabName == "") then
			tabName = "Tñ tÕo" .. tostring(channel_tab_total - 5);
		end

		channel_seltab = channel_tab_total-1;
		ChatFrame_ChangeTabConfig(tabCfg);
		channel_config[channel_seltab][1] = tabName;

		--±£´æÅäÖÃ
		Talk:SaveTab(channel_seltab, tabName, tabCfg);
		ChatFrame_SetTabConfig(channel_seltab);

		ChatFrame_SetTabMouseRButtonHollow(channel_seltab, 0);
		channel_tab[channel_seltab]:Show();
		channel_tab[channel_seltab]:SetCheck(1);
		channel_tab[channel_seltab]:SetText(channel_config[channel_seltab][1]);
		Chat_ChangeTabIndex(channel_seltab);
	end
end

function ChatFrame_ConfigTabFinish(tabName, tabCfg, strFlg)
	if(tabName == nil or tabCfg == nil or strFlg == nil) then
		return;
	end
	if(strFlg == "cancel") then
	elseif(strFlg == "delete") then
		Chat_DestoryTabIndex(channel_seltab);
	elseif(strFlg == "sucess") then
		if(channel_seltab ~= 0) then
			ChatFrame_ChangeTabConfig(tabCfg);

			--±£´æÅäÖÃ
			Talk:SaveTab(channel_seltab, channel_config[channel_seltab][1], tabCfg);
			ChatFrame_SetTabConfig(channel_seltab);
		end
	end
end

-- ¸ü¸ÄÁÄÌìÒ³ÃæTabÅäÖÃ
function ChatFrame_ChangeTabConfig( tabCfg )
	local k = 1;
	for i = 2, table.getn(channel_config[channel_seltab]) do
		if(string.byte(tabCfg, k) == 48) then -- 0
			channel_config[channel_seltab][i] = 0;
		elseif(string.byte(tabCfg, k) == 49) then -- 1
			channel_config[channel_seltab][i] = 1;
		else
			channel_config[channel_seltab][i] = 0;
		end

		k = k+1;
	end
	ChatFrame_PrintTabConfig(channel_seltab);
end

function ChatFrame_FixTabConfig()
	local fix = 0
	if channel_seltab == 3 then
		--Í¬³ÇÆµµÀÏÂ£¬Ö»ÓÐÏµÍ³¡¢Ë½ÁÄ¡¢¶ÓÎé¡¢°ï»á¡¢Í¬ÃËÊÇ¿ÉÑ¡µÄ
		--ÆäËûµÄ¶¼×ß³õÊ¼ÅäÖÃ
		local _ipRegionConfig = {3,5,6,8,14};
		local r = ChatFrame_GetCityRaw()
		for i, v in ipairs(r) do
			if i ~= 3 and i ~= 5 and i ~= 6 and i ~= 8 and i ~= 14 then
				if channel_config[3][i] ~= r[i] then
					channel_config[3][i] = r[i]
					fix = 1
				end
			end
		end
	end
	if fix == 1 then
		local i = 2
		local strConfig = ""
		while channel_config[channel_seltab][i] ~= nil do
			strConfig = strConfig .. tostring(channel_config[channel_seltab][i]);
			i = i+1;
		end
		Talk:SaveTab( channel_seltab, channel_config[channel_seltab][1], strConfig );
	end
end

-- É¾³ýÁÄÌìÒ³ÃæTab
function Chat_DestoryTabIndex( nIndex )
	if( nIndex <= 5) then
		PushDebugMessage("ThØ kênh không th¬ xóa bö");
		return;
	end

	if(channel_tab_total-1 == 4) then
		return;
	end

	channel_tab_total = channel_tab_total - 1;

	-- ÏòÇ°¿½±´ÅäÖÃ
	if( channel_tab_total ~= 4 ) then
		local i;
		for i=nIndex, channel_tab_total do
			local k=1;
			while channel_config[i][k] ~= nil and channel_config[i+1][k] ~= nil and i+1<CHANNEL_TAB_MAX do
				channel_config[i][k] = channel_config[i+1][k];
				k = k+1;
			end
			--±£´æÅäÖÃ
			local xxi = 2;
			local strConfig = "";
			while channel_config[i][xxi] ~= nil do
				strConfig = strConfig .. tostring(channel_config[i][xxi]);
				xxi = xxi+1;
			end

			if(nil ~= channel_config[i][1]) then
				Talk:SaveTab(i, channel_config[i][1], strConfig);
				ChatFrame_SetTabConfig(i);
			end
			--¸Ä±äÎÄ×Ö
			channel_tab[i]:SetText(channel_config[i][1]);
		end

		if(channel_seltab == channel_tab_total) then
			channel_seltab = channel_seltab - 1;
		end

		if(1 < channel_seltab) then
			channel_tab[channel_seltab]:SetText(channel_config[channel_seltab][1]);
			channel_tab[channel_seltab]:SetCheck(1);
		end
	else
		channel_seltab = 0;
		Chat_CommonChk:SetCheck(1);
	end

	-- Òþ²Ø¶àÓàµÄTab´°Ìå
	for i=channel_tab_total, CHANNEL_TAB_MAX-1 do
		ChatFrame_SetTabMouseRButtonHollow(i, 1);
		channel_tab[i]:Hide();
	end
	Talk:ClearTab(channel_tab_total);

	-- ¸üÐÂChatHistoryÀïµÄÄÚÈÝ
	Talk:MoveTabHisQue(nIndex, channel_tab_total);
	Chat_ChangeTabIndex(channel_seltab);
end

function ChatFrame_HandleAccKey( op, msg )
	if( nil == op ) then
		return;
	end

	if(channel_sendhis == 0 and op == "save_old") then
	elseif( op == "shift_up" or op == "shift_down") then
		local txt = MainMenuBar_EditBox:GetItemElementsString();
		Talk:SaveOldTalkMsg(g_theCurrentChannel, txt);
		ChatFrame_SetEditBoxTxt(msg);
	elseif( op == "acc_prevchannel") then
		ChatFrame_ChangeCurrentChannel(1); --?????????
	elseif( op == "acc_nextchannel") then
		ChatFrame_ChangeCurrentChannel(-1);	--?????????
	elseif( op == "acc_clearchat" ) then
		ChatFrame_extendRegionTest();
	elseif (op == "acc_chatmod") then
		ChatFrame_ChatMood()
	elseif (op == "acc_face") then
		ChatFrame_SelectFaceMotion()
	end
end

function ChatFrame_ClearSendHis()
	if(1 ~= channel_sendhis2) then
		channel_sendhis = 0;
	end

	channel_sendhis2 = 0;
end

function ChatFrame_ChangeCurrentChannel( dir )
	local newtype, newname = Talk:ChangeCurrentChannel( g_theCurrentChannel, g_theCurrentChannelName, dir );
	ChatFrame_ChannelListChange(newtype, newname);
end

function ChatFrame_ContexMenu_Open( strLink,msgid )
	if(nil == strLink or ChatFrame_IsNameMySelf(strLink)>0) then
		return;
	end

	Talk:ShowContexMenu( strLink,tonumber(msgid) );
end

function ChatFrame_ActSetMessage( strAct, type )

	if(strAct == nil or strAct == "") then
		return;
	end

	if (type <= 0) or (type > 2) then
	  return;
	end

	local strKey = "";
	if ( type == 1 ) then
		strKey = "*" .. strAct;					-- ??????
	elseif ( type ==2 ) then
		strKey = "*@" .. strAct;				-- ????????????"**"???'*'????‘*’?? )
	end

	Talk : SendChatMessage(g_theCurrentChannel, strKey);

end

function ChatFrame_IsNameMySelf( strName )
	if( strName == nil or strName == "") then
		return -1;
	end

	local myselfName = Player:GetName();
	if( myselfName == strName) then
		return 1;
	else
		return -1;
	end
end

function ChatFrame_LoadTabConfig(tabIdx, tabName, tabConfig)
	if(nil == tabIdx or nil == tabName or nil == tabConfig) then
		return;
	end

	local selbak = channel_seltab;

	local tabId = tonumber(tabIdx);
	if(tabId > 0 and tabId < CHANNEL_TAB_MAX) then
		channel_seltab = tabId;
		ChatFrame_ChangeTabConfig(tabConfig);
		channel_config[channel_seltab][1] = tabName;

		ChatFrame_SetTabMouseRButtonHollow(channel_seltab, 0);
		if(channel_seltab == 3) then	--????????
			channel_tab[channel_seltab]:SetText("Thành");
		elseif(channel_seltab == 4) then	--????????
			channel_tab[channel_seltab]:SetText("Chiêu");
		else
			channel_tab[channel_seltab]:SetText(channel_config[channel_seltab][1]);
		end
		channel_tab[channel_seltab]:Show();
		if(tabId > 3) then channel_tab_total = channel_tab_total + 1; end
		ChatFrame_SetTabConfig( tabId );
	elseif tabId == g_channel_fenping then
		--·ÖÆÁÉèÖÃload
		Talk:CreateFenping(tabConfig)
	end

	channel_seltab = selbak;
	
	ChatFrame_FixTabConfig()
end

function ChatFrame_SetTabConfig( tabIdx )
	if(channel_config[tabIdx] ~= nil) then
		local i = 2;
		local strConfig = "";
		while channel_config[tabIdx][i] ~= nil do
			strConfig = strConfig .. tostring(channel_config[tabIdx][i]);
			i = i+1;
		end
		Talk:SetTabCfg(tabIdx, strConfig);
	end
end

function ChatFrame_SetTabMouseRButtonHollow( tabIdx, op )
	if(nil == tabIdx or tabIdx < 3 or tabIdx >= CHANNEL_TAB_MAX) then return end;

	if(0 == tonumber(op)) then
		channel_tab[tabIdx]:SetProperty("MouseRButtonHollow", "False");
	elseif(1 == tonumber(op)) then
		channel_tab[tabIdx]:SetProperty("MouseRButtonHollow", "True");
	end
end

function ChatFrame_HandleMenuBarAction(op,arg,new)

	if(op == "chatbkg") then
		ChatFrame_ChangeChatBkgAlpha(arg);
	elseif(op == "infochannel") then
		ChatFrame_ChannelListChange(arg,new);
	end
end

function ChatFrame_ChannelSelect_ChangePosition(pos)
	Chat_Frame_Channel:SetProperty("AnchorPosition", "x:"..tostring(pos-2).." y:23.0");
end

function ChatFrame_ChangeChatBkgAlpha(val)
	Chat_Frame_HistoryFrame:SetProperty( "Alpha", val );
	Chat_Frame_FenpingFrame:SetProperty( "Alpha", val );
end

function ChatFrame_PrintTabConfig(idx)
	if(idx == nil or idx < 0 or idx > 6) then
		return;
	end

	local strMsg = "ChatTabConfig idx:"..tostring(idx).." config:";
	for i = 2, table.getn(channel_config[idx]) do
		strMsg = strMsg..tostring(channel_config[idx][i]);
	end
end

function Chat_ChatSpeaker_NameLClick()
	--ChatFrame_ChangePrivateName( g_CurSpeakerName );
	if (g_CurSecretType == 1) then
		return;
	end
	ChatFrame_ChangePrivateName( g_CurSpeakerDisplayName );
end
function Chat_ChatSpeaker_NameRClick()
	--if(nil == g_CurSpeakerName or ChatFrame_IsNameMySelf(g_CurSpeakerName)>0) then
	if (g_CurSecretType == 1 ) then
		if (g_CurSecretFlag ~="3") then
			Talk:ShowContexMenu4SecretSpeaker( g_CurSpeakerContex, g_CurSpeakerZoneworldid);
		end
	else
		if(nil == g_CurSpeakerDisplayName or ChatFrame_IsNameMySelf(g_CurSpeakerDisplayName)>0) then
			return;
		end
		--Talk:ShowContexMenu4Speaker( g_CurSpeakerName, g_CurSpeakerContex);
		Talk:ShowContexMenu4Speaker( g_CurSpeakerName, g_CurSpeakerContex, g_CurSpeakerZoneworldid);
	end
end

--´´½¨·ÖÆÁ added by zhanglei
--strCfg ·ÖÆÁÊôÐÔ
function ChatFrame_CreateFenping(strCfg)
	ChatFrame_PrepareMove();

	local absFrameHeight = g_MoveCtl.frame:GetProperty("AbsoluteHeight");
	local absFenpingHeight = g_FenpingMinHeight
	local absHistoryHeight = g_MoveCtl.history:GetProperty("AbsoluteHeight");
	local absCheckHeight = g_MoveCtl.check:GetProperty("AbsoluteHeight");
	local absToolBarHeight_1 = g_MoveCtl.toolbar1:GetProperty("AbsoluteHeight");
	local absToolBarHeight_2 = g_MoveCtl.toolbar2:GetProperty("AbsoluteHeight");
	local absToolBarHeight = absToolBarHeight_1 + absToolBarHeight_2
	local absSpeakerHeight = g_MoveCtl.speaker:GetProperty("AbsoluteHeight")

	g_MoveCtl.fenping:Show()
	--fenping
	local udimStr_fenping = string.format("{%f,%f}", 0.000000, absFenpingHeight );
	g_MoveCtl.fenping:SetProperty("UnifiedHeight", udimStr_fenping );
	udimStr_fenping= string.format("{%f,%f}", 1.000000, -(absToolBarHeight + absFenpingHeight));
	g_MoveCtl.fenping:SetProperty("UnifiedYPosition", udimStr_fenping);
	--frame
	if absFrameHeight + absFenpingHeight > g_MaxFrameHeight then
		--frame
		g_MoveCtl.frame:SetProperty("AbsoluteHeight", g_MaxFrameHeight );
		local udimStr_frame= string.format("{%f,%f}", 1.000000, -(g_MaxFrameHeight + g_MoveUpHeight));
		g_MoveCtl.frame:SetProperty("UnifiedYPosition", udimStr_frame);
	else
		--frame
		g_MoveCtl.frame:SetProperty("AbsoluteHeight", absFrameHeight + absFenpingHeight + g_Spin );
		local udimStr_frame= string.format("{%f,%f}", 1.000000, -(absFrameHeight + absFenpingHeight + g_Spin + g_MoveUpHeight));
		g_MoveCtl.frame:SetProperty("UnifiedYPosition", udimStr_frame);
	end
	--History
	local other_Height = absSpeakerHeight + absCheckHeight + absFenpingHeight + absToolBarHeight + g_Spin
	local udimStr_history = string.format("{%f,%f}", 1.000000, -other_Height);
	g_MoveCtl.history:SetProperty("UnifiedHeight" ,udimStr_history)

	ChatFrame_FenpingCreateConfig(strCfg);

	Chat_Frame_History:ScrollToEnd();
	Chat_Frame_Fenping:ScrollToEnd();

	-- local minHeight = tonumber(Chat_Chat_ScaleBtn:GetProperty("MiniHeight"))
	-- Chat_Chat_ScaleBtn:SetProperty("MiniHeight" , tostring(minHeight + g_FenpingMinHeight + g_Spin) )
end

--·ÖÆÁ´´½¨µÄÊ±ºòÉèÖÃµÄ±£´æ£¬ÀúÊ·Êý¾ÝµÄÐ´Èë
function ChatFrame_FenpingCreateConfig(tabCfg)
		local tabName = "FP";
		local old_channel = channel_seltab;
		channel_seltab = g_channel_fenping;
		ChatFrame_ChangeTabConfig(tabCfg);
		channel_config[channel_seltab][1] = tabName;

		--±£´æÅäÖÃ
		Talk:SaveTab(channel_seltab, tabName, tabCfg);
		ChatFrame_SetTabConfig(channel_seltab);

		ChatFrame_AddFenpingMsg(channel_seltab);

		channel_seltab = old_channel;
end

-- ·ÖÆÁ¶ÔÀúÊ·Êý¾ÝµÄ´¦Àí
-- ½«ÀúÊ·ÐÅÏ¢ÏÔÊ¾µ½·ÖÆÁ
function ChatFrame_AddFenpingMsg(nIndex)
	Chat_Frame_Fenping:RemoveAllChatString();
	
	if channel_config[nIndex] == nil then
		Talk:InsertHistory( nIndex, "" );
	else
		local i = 2;
		local strConfig = "";
		while channel_config[nIndex][i] ~= nil do
			strConfig = strConfig .. tostring(channel_config[nIndex][i]);
			i = i+1;
		end
		Talk:InsertHistory( nIndex, strConfig);
	end
	
	Chat_Frame_Fenping:ScrollToEnd();
end
--ÉèÖÃ·ÖÆÁÊôÐÔ added by zhanglei
--strCfg ·ÖÆÁÊôÐÔ
function ChatFrame_CloseFenping(strCfg)
	ChatFrame_PrepareMove();

	--ÏÈ¹Ø± ·ÖÆÁ
	g_MoveCtl.fenping:Hide();

	local absFrameHeight = g_MoveCtl.frame:GetProperty("AbsoluteHeight");
	local absFenpingHeight = g_MoveCtl.fenping:GetProperty("AbsoluteHeight");
	local absHistoryHeight = g_MoveCtl.history:GetProperty("AbsoluteHeight");
	local absCheckHeight = g_MoveCtl.check:GetProperty("AbsoluteHeight");
	local absToolBarHeight_1 = g_MoveCtl.toolbar1:GetProperty("AbsoluteHeight");
	local absToolBarHeight_2 = g_MoveCtl.toolbar2:GetProperty("AbsoluteHeight");
	local absToolBarHeight = absToolBarHeight_1 + absToolBarHeight_2
	local absSpeakerHeight = g_MoveCtl.speaker:GetProperty("AbsoluteHeight")


	--frame
	g_MoveCtl.frame:SetProperty("AbsoluteHeight", absFrameHeight - absFenpingHeight - g_Spin );
	local udimStr_frame= string.format("{%f,%f}", 1.000000, -(absFrameHeight - absFenpingHeight - g_Spin + g_MoveUpHeight));
	g_MoveCtl.frame:SetProperty("UnifiedYPosition", udimStr_frame);
	--History
	local other_Height = absSpeakerHeight + absCheckHeight + absToolBarHeight
	local udimStr_history = string.format("{%f,%f}", 1.000000, -other_Height);
	g_MoveCtl.history:SetProperty("UnifiedHeight" ,udimStr_history)

	Talk:ClearTab(g_channel_fenping);

	-- ¸üÐÂChatHistoryÀïµÄÄÚÈÝ
	Talk:ClearFenpingHisQue();
	Chat_Frame_History:ScrollToEnd();

	local minHeight = tonumber(Chat_Chat_ScaleBtn:GetProperty("MiniHeight"))
end

--¸Ä±ä·ÖÆÁÏÔÊ¾ÉèÖÃ
function ChatFrame_ConfigFenping(tabCfg)
	if(tabCfg == nil ) then
		return;
	end
	local old_channel = channel_seltab;
	channel_seltab = g_channel_fenping --??ID
	ChatFrame_ChangeTabConfig(tabCfg);

	--±£´æÅäÖÃ
	Talk:SaveTab(channel_seltab, channel_config[channel_seltab][1], tabCfg);
	ChatFrame_SetTabConfig(channel_seltab);

	channel_seltab = old_channel;
end

function ChatFrame_OpenFenpingDlg(isFenpingOpen)
	if tonumber(isFenpingOpen) == 0 then
		Talk:OpenFenpingConfigDlg("");
	else
		-- »ñµÃµ±Ç°ÅäÖÃ
		local i = 2;
		local strConfig = "";
		while channel_config[g_channel_fenping][i] ~= nil do
			strConfig = strConfig .. tostring(channel_config[g_channel_fenping][i]);
			i = i+1;
		end
		Talk:OpenFenpingConfigDlg(strConfig);
	end
end

function ChatFrame_PrepareBtnCtl()
	g_ChatBtn = {
					ime		= Chat_Chat_IME,
					color	= Chat_Chat_LetterColor,
					face	= Chat_Chat_Face,
					action	= Chat_Chat_Action,
					pingbi	= Chat_Chat_Screen,
					create	= Chat_Chat_User,
					config	= Chat_Chat_Config,
					select	= Chat_ChannelSelecter,
				};
end

function ChatFrame_GetBtnScreenPosX(btn)
	ChatFrame_PrepareBtnCtl();
	if btn == "ime" or btn == "color" or btn == "face" or btn == "action" then
		local barxpos = Chat_Frame:GetProperty("AbsoluteXPosition");
		local barmxpos = Chat_ToolBar:GetProperty("AbsoluteXPosition");
		local barmmxpos	= Chat_Button_LeftFrame:GetProperty("AbsoluteXPosition")
		local btnxpos = g_ChatBtn[btn]:GetProperty("AbsoluteXPosition");
		return barxpos + btnxpos + barmxpos + barmmxpos;
	else
		local barxpos = Chat_Frame:GetProperty("AbsoluteXPosition");
		local barmxpos = Chat_Button_ChatFrame:GetProperty("AbsoluteXPosition");
		local barmmxpos	= Chat_Button_Chat:GetProperty("AbsoluteXPosition")
		local btnxpos = g_ChatBtn[btn]:GetProperty("AbsoluteXPosition");
		return barxpos + btnxpos + barmxpos + barmmxpos;
	end
end
--µã»÷±£´æÁÄÌì¼ÇÂ¼
function ChatFrame_SaveTabTalkHistory()
	Talk:SaveChatHistory(channel_seltab);
end
--µã»÷ÆÁ±Î°´Å¥
function ChatFrame_PingBi()
	Talk:ShowPingBi(ChatFrame_GetBtnScreenPosX("pingbi"));
end
--µã»÷ÓÃ»§×Ô¶¨ÒåÆµµÀ
function ChatFrame_CreateTab()
	if(channel_tab_total+1 > CHANNEL_TAB_MAX) then
		PushDebugMessage("Không th¬ sáng tÕo nhi«u h½n kênh");
	else
		Talk:CreateTab(ChatFrame_GetBtnScreenPosX("create"));
	end
end
--µã»÷ÉèÖÃ
function ChatFrame_ConfigTab()
	if(channel_seltab == 0 or channel_seltab == 1 ) then
		PushDebugMessage("ThØ kênh không th¬ ph¯i trí");
		return;
	end
	if ( channel_seltab == 4 ) then
		PushDebugMessage("#{ZZDY_130131_51}");
		return;
	end
	-- »ñµÃµ±Ç°ÅäÖÃ
	local i = 2;
	local strConfig = "";
	while channel_config[channel_seltab][i] ~= nil do
		strConfig = strConfig .. tostring(channel_config[channel_seltab][i]);
		i = i+1;
	end
	ChatFrame_PrintTabConfig(channel_seltab);
	-- Í¨Öª³ÌÐò¿ªÊ¼ÅäÖÃ
	Talk:ConfigTab( channel_config[channel_seltab][1],strConfig,ChatFrame_GetBtnScreenPosX("config"));
end

--µã»÷·ÖÆÁ
function ChatFrame_Open_Fenping_Config()
	Talk:OpenFenpingConfigDlgChatFrame();
end
--µã»÷Ôö¼Ó¸ß¶È
function ChatFrame_AskFrameSizeUP()
	ChatFrame_MoveCtl(1);
end
--µã»÷¼õÉÙ¸ß¶È
function ChatFrame_AskFrameSizeDown()
	ChatFrame_MoveCtl(-1);
end
--µã»÷Ôö¼Ó¿í¶È
function ChatFrame_AskFrameWidthUP()
	ChatFrame_WidthCtl(1);
end
--µã»÷¼õÉÙ¿í¶È
function ChatFrame_AskFrameWidthDown()
	ChatFrame_WidthCtl(-1);
end
--µã»÷Ê²Ã´ÍæÒâ
function ChatFrame_extendRegionTest()
	Chat_Frame_History:ExtendClearRegion();
end
--µã»÷×ÖÌåÑ É«
function ChatFrame_SelectTextColor()
	local yPos = Chat_Frame:GetProperty("AbsoluteYPosition")
	yPos = yPos + Chat_ToolBar:GetProperty("AbsoluteYPosition")
	yPos = yPos + Chat_Button_LeftFrame:GetProperty("AbsoluteYPosition")
	yPos = yPos - 120
	Talk:SelectTextColor("select", ChatFrame_GetBtnScreenPosX("color") , yPos);
end
--µã»÷±íÇé
function ChatFrame_SelectFaceMotion()
	local yPos = Chat_Frame:GetProperty("AbsoluteYPosition")
	yPos = yPos + Chat_ToolBar:GetProperty("AbsoluteYPosition")
	yPos = yPos + Chat_Button_LeftFrame:GetProperty("AbsoluteYPosition")
	yPos = yPos - 310
	Talk:SelectFaceMotion("select", ChatFrame_GetBtnScreenPosX("face") , yPos);
end
--µã»÷¶¯×÷
function ChatFrame_ChatMood()
	Talk:ShowChatMood(ChatFrame_GetBtnScreenPosX("action"));
end
--µã»÷ÆµµÀÑ¡Ôñ
function ChatFrame_ChannelSelect()
	ChatFrame_ChannelSelect_ChangePosition(ChatFrame_GetBtnScreenPosX("select"));
	Chat_Frame_ChannelFrame:Show();
	
	local nChannelNum = Talk:GetChannelNumber();
	Chat_Frame_Channel:ClearAllChannel();
	
	m_UserIndex[1] = 0
	m_UserIndex[2] = 0
	m_UserIndex[3] = 0
	local channelIndex = 0
	local i=1;
	local FoundPrv=-1;
	while i<=nChannelNum do
		local strChannelType, strChannelName = Talk:GetChannel(i-1);
		if(strChannelType == "-" or CHANNEL_DATA[strChannelType] == nil) then
			return;
		end

		if(strChannelType ~= "private") then
			Chat_Frame_Channel:AddChannel(strChannelType, CHANNEL_DATA[strChannelType][1], strChannelName,false);
			channelIndex = channelIndex + 1
		else
			FoundPrv = i-1;
		end

		i = i+1;
	end
	-- Ë½ÁÄ¶ÔÏóÁÐ±í¼ÓÈë£¬todo_yangjun
	if(-1 ~= FoundPrv) then
		local strPrvType, strPrvName1, strPrvName2, strPrvName3 = Talk:GetChannel(FoundPrv);
		if(CHANNEL_DATA[strPrvType] == nil) then
			return;
		end
		if(strPrvName1 ~= "" and strPrvName1 ~= nil) then
			channelIndex = channelIndex + 1
			m_UserIndex[1] = channelIndex
			Chat_Frame_Channel:AddChannel(strPrvType, CHANNEL_DATA[strPrvType][1], strPrvName1,true);
		end
		if(strPrvName2 ~= "" and strPrvName2 ~= nil) then
			channelIndex = channelIndex + 1
			m_UserIndex[2] = channelIndex
			Chat_Frame_Channel:AddChannel(strPrvType, CHANNEL_DATA[strPrvType][1], strPrvName2,true);
		end
		if(strPrvName3 ~= "" and strPrvName3 ~= nil) then
			channelIndex = channelIndex + 1
			m_UserIndex[3] = channelIndex
			Chat_Frame_Channel:AddChannel(strPrvType, CHANNEL_DATA[strPrvType][1], strPrvName3,true);
		end
	end
end
--ÉèÖÃÑ¡ÔñµÄÆµµÀ
function ChatFrame_SetChannelSel(channel, channelname)
	if(CHANNEL_DATA[channel] == nil) then
		return;
	end
	Chat_ChannelSelecter:SetProperty("NormalImage", CHANNEL_DATA[channel][1]);
	Chat_ChannelSelecter:SetProperty("HoverImage", CHANNEL_DATA[channel][2]);
	Chat_ChannelSelecter:SetProperty("PushedImage", CHANNEL_DATA[channel][3]);
end

function ChatFrame_ChannelListDel()

	local sPos,ePos = string.find(arg0, "_delbtn_")
	local nIndex = tonumber(string.sub(arg0, ePos + 1, -1))
	
	if nIndex > 0 then
	
		for i = 1 ,3 do
			
			if nIndex == m_UserIndex[i] then
				local bChange , newtype, newname = Talk:DelUserByIndex(g_theCurrentChannel, g_theCurrentChannelName ,i - 1)	
				Chat_Frame_ChannelFrame:Hide()
				
				if bChange == 1 then				
					ChatFrame_ChannelListChange(newtype, newname)
				end
			end
			
		end
	end

end

-- ·¢ËÍË«ÈËÁÄÌì¶¯×÷ÐÅÏ¢
function ChatFrame_DoubleChatActionMessageSend(bEnable, talker)
	--  Ò²»µ½Ëµ»° ß
	if (talker == "") then
		return
	end

	-- Ëµ»°µÄ²»ÊÇ×Ô¼º
	local myName = Player:GetName()
	if (myName ~= talker) then
		return
	end

	-- ¶Ô·½¿ªÆôÁËÁÄÌì¶¯×÷ÉèÖÃ
	if (bEnable == 1) then
		local prvname,perColor = Talk : SendChatMessage(g_theCurrentChannel, g_ChatActionTxt);
		g_ChatActionTxt = "";

		if (nil == prvname ) then prvname = ""; end
		if( nil == perColor ) then perColor = ""; end
		local str = "";
		if (prvname == "")then
			str = str..perColor;
		else
			str = str.."/"..prvname.." "..perColor;
		end

		if("" ~= str) then
			ChatFrame_SetEditBoxTxt(str);		-- ??
		else
			ChatFrame_SetEditBoxTxt("");			-- ???
		end
	end

end
--¿ 
function ChatFrame_TextAccepted()

	-- µÃµ½ÊäÈëµÄ×Ö·û´®
	local txt = MainMenuBar_EditBox:GetItemElementsString();

	-- Ô¤ÏÈÅÐ¶ÏÊäÈë×Ö·û´®ÊÇ²»ÊÇÓÐÐ§µÄË«ÈËÁÄÌì¶¯×÷
	local bChatAction = 0

	-- ÓÐÐ§µÄË«ÈËÁÄÌì¶¯×÷
	if (bChatAction == 1) then
		-- Ñ¯ÎÊ¶Ô·½ÊÇ·ñ¿ÉÒÔ×ö¶¯×÷£¨ÔÝ²»·¢ËÍÁÄÌìÐÅÏ¢×Ö·û´®£¬Ò²²»¼ÇÂ¼ÀúÊ·ÁÄÌì¼ÇÂ¼£©
		g_ChatActionTxt = txt							-- ?????????????
		ChatFrame_SetEditBoxTxt("")			-- ?????
		Talk : CanDoDoubleAction_Bar()

	-- ÎÞÐ§µÄË«ÈËÁÄÌì¶¯×÷
	elseif (bChatAction == 2) then
		-- ²»·¢ËÍÁÄÌìÐÅÏ¢×Ö·û´®£¬Ò²²»¼ÇÂ¼ÀúÊ·ÁÄÌì¼ÇÂ¼£¬Ö»µ¯ÌáÊ¾ÐÅÏ¢
		g_ChatActionTxt = ""			-- ?????????
		ChatFrame_SetEditBoxTxt("")			-- ?????

	-- µ¥ÈËÁÄÌì¶¯×÷»ò ßÆ Í¨ÁÄÌìÏûÏ¢
	elseif (bChatAction == 0) then
		-- ·¢ËÍÆ Í¨ÁÄÌìÐÅÏ¢
		local prvname,perColor = Talk : SendChatMessage(g_theCurrentChannel, txt);
		if(nil == prvname ) then prvname = ""; end
		if(nil == perColor ) then perColor = ""; end
		local str = "";
		if(prvname == "")then
			str = str..perColor;
		else
			str = str.."/"..prvname.." "..perColor;
		end

		if("" ~= str) then
			ChatFrame_SetEditBoxTxt(str);		-- ??
		else
			ChatFrame_SetEditBoxTxt("");			-- ???
		end
	end
end

function ChatFrame_SetEditBoxTxt(txt)
	MainMenuBar_EditBox:SetProperty("ClearOffset", "True");
	MainMenuBar_EditBox:SetItemElementsString(txt);
	MainMenuBar_EditBox:SetProperty("CaratIndex", 1024);
end

function ChatFrame_InputLanguage_Changed()

	local langId = Talk:GetCurInputLanguage();

	if(g_InputLanguageIcon[langId] == nil)then
		Chat_Chat_IME:SetProperty("NormalImage", g_InputLanguageIcon[1]);
		Chat_Chat_IME:SetProperty("HoverImage", g_InputLanguageIcon[1]);
		Chat_Chat_IME:SetProperty("PushedImage", g_InputLanguageIcon[1]);
	else
		Chat_Chat_IME:SetProperty("NormalImage", g_InputLanguageIcon[langId]);
		Chat_Chat_IME:SetProperty("HoverImage", g_InputLanguageIcon[langId]);
		Chat_Chat_IME:SetProperty("PushedImage", g_InputLanguageIcon[langId]);
	end
end

function ChatFrame_SelectColorFaceFinish(act, strResult)
	if(act == "sucess") then
		local txt = MainMenuBar_EditBox:GetItemElementsString();
		local facetxt = txt .. strResult;
		ChatFrame_SetEditBoxTxt(facetxt);
	end
end

function ChatFrame_JoinItemElementFailure()
	PushDebugMessage("Tång thêm v§t ph¦m tin tÑc th¤t bÕi.");
end

function ChatFrame_ItemElementFull()
	PushDebugMessage("Không th¬ tång thêm nhi«u h½n v§t ph¦m tin tÑc.");
end

function ChatFrame_OpenSpeakerBox()
	local sceneLogicID = GetSceneID()
	if sceneLogicID == 842 or sceneLogicID == 868 or sceneLogicID == 937 then
		PushDebugMessage("#{WWSJ_230213_101}");
		return
	end
	Talk:OpenSpeakerDlg(0)
end

function ChatFrame_MouseEnter()
	Chat_CheckBox_Frame:Show()
	local _,_,_,_,_,_,_,_,_,f10,_,_,_,_,_,_,_,_,_,_,_,_,_,_ = SystemSetup:GameGetData();
	local alphaStr = string.format("%f" , f10 )
	Chat_Frame_HistoryFrame:SetProperty("Alpha" , alphaStr)
	Chat_Frame_FenpingFrame:SetProperty("Alpha" , alphaStr)
end

function ChatFrame_MouseLeave()
	Chat_CheckBox_Frame:Hide()
	local _,_,_,_,_,_,_,_,_,f10,_,_,_,_,_,_,_,_,_,_,_,_,_,_ = SystemSetup:GameGetData();
	local alphaStr = string.format("%f" , f10 / 2 )
	Chat_Frame_HistoryFrame:SetProperty("Alpha" , alphaStr)
	Chat_Frame_FenpingFrame:SetProperty("Alpha" , alphaStr)
end
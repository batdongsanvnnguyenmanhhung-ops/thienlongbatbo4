local g_InitiativeClose = 0;
local g_currentList = 0;
local g_currentIndex = 0;
--CØa s± nh¡c thuê ð¤t bày hàng. GØi tin xác nh§n b¡t ð¥u bày hàng ðªn máy chü.
local Recycle_Type = -1;
local Recycle_CurSelectItem = -1
local g_FrameInfo = -1;

local LUA_CODE = 0
local LUA_CODE_II = 0
local LUA_CODE_III = 0

local g_CurUintType = {
	YuanBao 	= 0,
	Bind		= 1,
}
local g_CurUint = g_CurUintType.YuanBao;
local g_MessageBox_Self_Frame_UnifiedPosition;

local g_newName = ""
local g_msgFrameVar = {
	[1] = 0,
	[2] = 0,
	[3] = 0,
	[4] = 0,
	[5] = 0,
	[6] = 0,
	[7] = 0,
	[8] = 0,
}


local FrameInfoList = {
	STALL_RENT_FRAME			= 1,
	DISCARD_ITEM_FRAME			= 2,
	CANNT_DISCARD_ITEM			= 3,
	TEAM_ASKJOIN				= 4,	--Hæu nhân m¶i các hÕ nh§p ðµi.
    TEAM_MEMBERINVERT			= 5,	--Ðµi hæu m¶i nhân sî nh§p ðµi, thïnh c¥u các hÕ ð°ng ý.
    TEAM_SOMEASK				= 6,	--Hæu nhân thân xin nh§p ðµi.
    TEAM_FOLLOW		 			= 7,	--Tiªn nh§p chª ðµ theo ðµi.
    FRAME_AFFIRM_SHOW 			= 8,	--Tiªn nh§p chª ðµ xác nh§n bö nhi®m vø.
    GUILD_CREATE_CONFIRM		= 9, 	--Chª ðµ xác nh§n tÕo bang hµi.
    SYSTEM_TIP_INFO 			= 10,	--Chª ðµ hµp thoÕi nh¡c nh· h® th¯ng.
    GUILD_QUIT_CONFIRM 			= 11,	--Chª ðµ xác nh§n r¶i bang hµi.
    GUILD_DESTORY_CONFIRM		= 12,	--Chª ðµ xác nh§n xóa bang hµi.
    CALL_OF						= 13,	--Kéo ngß¶i
    NET_CLOSE_MESSAGE			= 14,	--Ng¡t kªt n¯i mÕng
    PET_FREE_CONFIRM			= 15,	--Trân thúXác nh§n phóng sinh
    CITY_CONFIRM				= 16,	--Xác nh§n liên quan thành ph¯
    SAVE_STALL_INFO				= 17,	--Lßu thông tin bày bán
    PET_SYNC_CONFIRM			= 18,	--Trân thúXác nh§n sinh sän
    QUIT_GAME					= 19,	--Xác nh§n thoát game
    EQUIP_ITEM					= 20,	--Trang b¸ v§t ph¦m
    YUANBAO_BUY_ITEM		= 21, --Xác nh§n mua v§t ph¦m cØa hàng Nguyên bäo
    CONFIRM_REMOVE_STALL	= 22,--Xác nh§n rút sÕp add by zchw
    PET_PROCREATE_PROMPT			= 23, --Trân thúNh¡c nh· sinh sän zchw

	--Cái 24 này nh¤t ð¸nh không ðßþc sØa, sØa s¨ b¸ l²i!!!!!Chris
	SERVER_CONTROL				= 24,	--Khung thông báo do Server ði«u khi¬n
	DELETE_FRIEND_MESSAGE		= 25,	--Khung thông báo xác nh§n xóa các hÕ bè

		GUILD_DIS_FIRSTMAN    =87,  --Xác nh§n xóa ngß¶i th×a kª thÑ nh¤t
    GEM_COMBINED_CONFIRM		= 88,	--Xác nh§n hþp thành bäo thÕch
   	ENCHASE_CONFIRM					= 99,	--Xác nh§n khäm nÕm
   	ENCHASE_FOUR_CONFIRM		= 100,	--add:lby 20080527 Xác nh§n 4 Khäm nÕm

   	--CARVE_CONFIRM = 102 , -- Xác nh§n trÕm tr±



    PS_RENAME_MESSAGE			= 116,	--Ð±i tên cØa hàng ngß¶i ch½i
    PS_READ_MESSAGE				= 117,	--Thay ð±i gi¾i thi®u cØa hàng (quäng cáo)
    PS_ADD_BASE_MONEY			= 118,	--NÕp v¯n
    PS_ADD_GAIN_MONEY			= 119,	--NÕp ti«n lþi nhu§n
    PS_DEC_GAIN_MONEY			= 120,	--Rút ti«n lþi nhu§n
    PS_ADD_STALL				= 121,	--Tång qu¥y
    PS_DEL_STALL				= 122,	--Giäm qu¥y
    PS_INFO_PANCHU				= 123,	--Bán cØa hàng
    PS_INFO_PANRU				= 124,	--Mua cØa hàng
    PS_INFO_MODIFY_TYPE			= 125,	--Thay ð±i loÕi cØa hàng
    PS_INFO_PANCHU_YB				= 126,	--LoÕi bán cØa hàng: bán b¢ng Nguyên bäo
    FREEFORALL					= 201,	--FREEFORALL: Cá nhân h²n chiªn
    FREEFORTEAM					= 202,	--FREEFORTEAM: T± ðµi h²n chiªn
    FREEFORGUILD				= 203,	--FREEFORGUILD:Bang phái h²n chiªn
    MAKESUREPVPCHALLENGE		= 204,
    EXCHANGE_MONEY_OVERFLOW			= 205, --Thêm phán ðoán ngß¶i ch½i có ðÕt t¾i gi¾i hÕn bÕc sau giao d¸ch

    GUILD_DEMIS_CONFIRM		= 206, 			--Xác nh§n nhß¶ng ngôi

    COMMISION_BUY = 208, 							--Xác nh§n mua cØa hàng ký gØi

    Player_Give_Rose		= 209,
    RECYCLE_DEL_ITEM		=210, 				--Xác nh§n hüy thu mua

    OPEN_IS_SELL_TO_RECSHOP	= 211, 		--Xác nh§n bán v§t ph¦m

    CONFIRM_STENGTH = 212,

    CHAR_RANAME_CONFIRM = 213,

    CITY_RANAME_CONFIRM = 214,

    CONFIRM_RE_IDENTIFY = 215,

    KICK_MEMBER_MSGBOX = 216,

		SAFEBOX_LOCK_CONFIRM = 217,						--Khung xác nh§n khóa két s¡t
		SAFEBOX_UNLOCK_CONFIRM = 218,					--Khung xác nh§n m· khóa két s¡t

		LOCK_ITEM_CONFIRM_FRAME = 219,        --Xác nh§n khóa
    GUILD_LEAGUE_QUIT_CONFIRM = 220,			--Xác nh§n r¶i liên minh bang hµi
    GUILD_LEAGUE_CREATE_CONFIRM = 221,		--Xác nh§n thành l§p liên minh bang hµi
		PET_SKILL_STUDY_CONFIRM = 222,				--Xác nh§n thú cßng h÷c kÛ nång
		EXCHANGE_BANGGONG = 223,							--Xác nh§n ð±i bài c¯ng hiªn bang
		PUT_GUILDMONEY = 224,									--Quyên góp quÛ bang hµi
		TLZ_CONFIRM_SETPOS = 225,							--Xác nh§n ð¸nh v¸ lÕi Th± Linh Châu

		DISMISS_TEAM = 226,										--Giäi tán ðµi ngû WTT 20090212
		DART_ADJUST = 227,	--Ám khíÐi«u chïnh thuµc tính Vega 20090422
		TRUST_FRIEND = 228,
		NEED_USE_CONFIRM_ITEM = 229,
		GONGLIDAN_USE_CONFIRM = 230, --Xác nh§n sØ døng ðan công lñc fsy 20091027
		KFS_RESET_GROWRATE = 231,
		UNINSTALL_CHAT_FACE = 232 ,	--GÞ bö gói bi¬u cäm trä phí
		TEAMBOARD_OPEN_DEL_CHECK = 233,

		--add by FengLiang
		SERVER_CONTROL_EXT		= 255,  --Bän m· rµng cüa khung nh¡c nh· do Server ði«u khi¬n
		CHANGE_NAME_CONFIRM = 258,
		CHANGE_NAME_RETOK = 261,						--Ð±i tên nhân v§t thành công
		SONGLIAOWAR_XXS_CANCELBUF_CONFIRM 	= 262, 	--Xác nh§n hüy buf phòng nghï T¯ng-Liêu
		SONGLIAOWAR_REST_EXIT_CONFIRM 		= 263, 	--Xác nh§n thoát phòng nghï T¯ng-Liêu
		AUTOMOVE_CONFIRM_NOPKVALUE	   = 300,		--Xác nh§n tñ ðµng tìm ðß¶ng - khu vñc không tång sát khí
		AUTOMOVE_CONFIRM_UPPKVALUE     = 301,       --Xác nh§n tñ ðµng tìm ðß¶ng - khu vñc tång sát khí
		MESSAGE_AND_QUIT     = 302,       --Nh¡c nh· và thoát game
		MESSAGE_MONTH_CARD     = 303,       --Thë tháng
		HEROS_RETURNS_CONFIRM	 = 304,			--huynh hùng h°i lßu tái xu¤t

		HEXINCHUN_YBCONFIRM	 = 305,			--Di thñc - Sñ ki®n ði¬m danh Tân Xuân - Thiên Hï Xuân Hoa chiªn Giang H°
		ROSERANK_EXCHANGE_CONFIRM = 306, 					--Xác nh§n l¥n hai ð±i thß·ng Bäng xªp hÕng Valentine 2015
		RONGYU_BUY_ITEM		= 307, --Xác nh§n mua ði¬m Danh dñ
		WHWG_ACTIVE_CONFIRM = 308,			--Võ h°n Xác nh§n kích hoÕt ngoÕi hình
		QIXIRANK_EXCHANGE_CONFIRM = 342, --Xác nh§n ð±i thß·ng Th¤t T¸ch Valentine 2015
		CONFIRM_IMMIGRATION  = 352,				 --Di dân
		CONFIRM_CANCEL_IMMIGRATION  = 353,				 --Hüy di dân

		CONFIRM_QIXI_QUEQIANG		= 354, --Xác nh§n thiªt l§p lÕi c¥u Ô Thß¾c Th¤t T¸ch
		CONFIRM_KAIYANXI_DUIHUAN		= 355, --Niên yªn ±n hoÕt nguy®t khai yªn t¸ch - 2021 - by yuanpeilong
		
		EXTERIOR_RIDE_EQUIP_CONFIRM = 356,
		EXTERIOR_RIDE_ITEM_CONFIRM = 357,
		
		QINGRENJIERANK_EXCHANGE_CONFIRM = 356, --Xác nh§n trao ð±i Ngày tình nhân
		CONFIRM_FESTIVAL_SHOP			= 357,	--CØa hàng thë Xuân tiªt
		CONFIRM_EXTERIOR_FASHION001		= 358,	--Xác nh§n sách hß¾ng dçn th¶i trang
		CONFIRM_EXTERIOR_FASHION002		= 359,	--Xác nh§n sách hß¾ng dçn th¶i trang
		
		PETSOUL_ADDLIFE_CONFIRM = 360,
		PETSOUL_SMASH_CONFIRMLEVEL = 361,
		PETSOUL_SMASH_CONFIRMQUAL = 362,
		CONFIRM_QTESIGNIN_CLOSE = 363,	--Check-in thích Ñng mùa Q 1 22
		CONFIRM_2022_PETYURE = 364, --//Kh·i ðµng trß¾c bän Thú h°n 2022 - ypl

		FANLI_SHOP_CONFIRM		= 372,

		BUY_PLAYERSHOP_SECOND_CONFIRM = 373, --Xác nh§n l¥n thÑ hai mua cØa hàng ngß¶i ch½i

		UNLOCK_EXTERIOR_POSS_CONFIRM = 375,

		PETSOUL_LEVELDOWN_CONFIRM = 376,

		DISCARD_QUAL8ITEM_FRAME = 377,
		
		EXTERIOR_WEAPON_ITEM_CONFIRM = 378,

		QIXIDAKA_MISSIN_ABANDON = 379,
 
		JIYUAN_SHOP_CONFIRM		= 380,

		CONFIRM_ENTERDIGONG		= 381,
		
		CONFIRM_GUARDCONFIRM		= 382,--[ 2022 Q 3 ] Thiªt kª hoÕt ðµng thß¶ng tu¥n kéo tiêu - Xác nh§n v§n tiêu
		CONFIRM_SHAXINGGIVEUP		= 383,--Xác nh§n l¥n thÑ hai t× bö tân Sát tinh
		INFANT_HERO_CHOICE_CONFIRM = 384,
		SERVER_LUA = 385,
		
};

local PVPFLAG = { FREEFORALL = 201, FREEFORTEAM = 202, FREEFORGUILD = 203, MAKESUREPVPCHALLENGE = 204, ACCEPTDUEL = 205, DuelGUID = 0, DuelName = "" }
--FREEFORALL: Cá nhân h²n chiªn FREEFORTEAM: T± ðµi h²n chiªn FREEFORGUILD: Bang phái h²n chiªn

--
local g_szData;
local g_nData;
local g_nData1
--

local Quest_Number;
local Pet_Number;
local Server_Script_Function_Set = {};
local Server_Script_ID = "";
local Server_Return_1 = 0;
local Server_Return_2 = 0;
local Server_Return_3 = 0;

local g_CityData = {};						--Do hÕn chªupvalue,thành th¸ vàTrân thú

local strMessageString = "";		--Ký tñ hµp thoÕi
local strMessageData   = 0;			--Ki¬u hµp thoÕi (dùng ð¬ nh¡c nh·)
local strMessageArgs = 0;				--Tham s¯ nút
local strMessageType = "Normal";--Ki¬u nút
local strMessageArgs_2 = 0			--Tham s¯ nút 2

local GemCombinedData = {}

local EnchaseData = {}

local SplitData = {}

local CarveData = {}

local CommisionBuyData = {}  --Dæ li®u khung xác nh§n mua tÕi cØa hàng ký gØi

local MAX_OBJ_DISTANCE = 3.0;

local Client_ItemIndex = -1

local Dart_Data = {}			--Dæ li®u ám khí
local KFS_Data = {}         --Dæ li®u Võ h°n
local g_MessageBoxSelf_Data={0,0,0,0}

local g_HeXinChun_Data = 0--Di thñc - Sñ ki®n ði¬m danh Tân Xuân - Thiên Hï Xuân Hoa chiªn Giang H°
local g_KaiYanXiDuiHuan_Data = 0 --Niên yªn ±n hoÕt nguy®t khai yªn t¸ch - 2021 - by yuanpeilong
local g_2022PetYuRe_Data = 0 --//Kh·i ðµng trß¾c bän Thú h°n 2022 - ypl
local NeedUseConfirmItemData = {}	--Dæ li®u v§t ph¦m c¥n xác nh§n sØ døng
local UseConfirmItemShowTxt = {
	{idx = 30900074, txt = "#{QNG_XML_9}"}, --Ti«m nång quä
	{idx = 38000009, txt = "#{LYGL_090810_01}"}, --Lão Hæu Chúc Phúc
	{idx = 30900078, txt = "#{QNG_XML_9}"}, --Ti«m Nång Chân Ðan
}

local g_TeamBoardWindow = -1; --CØa s± xác nh§n xóa, n«n täng t± ðµi
local POS_GUILD_CHIEF = 9

--add by Feng Liang - Danh sách tham s¯ s¯ nguyên c¥n trä v« máy chü
--ThÑ tñ là target Id, param 1 , param 2 .....
local Server_Return_Params = {}
local g_LastEvent = ""--Báo cáo sñ c¯ v§n hành tÑc th¶i
local g_ImmigrationData ={}
g_ImmigrationData[0] = 0 --obj
g_ImmigrationData[1] = 0 --spouseobj
g_ImmigrationData[2] = 0 --Máy chü møc tiêu
function CancelLastOp(str)
	if(this:IsVisible() and str ~= g_FrameInfo) then
		MessageBox_Self_Cancel_Clicked(0);
	end
end
--===============================================
-- OnLoad()
--===============================================
function MessageBox_Self_PreLoad()
	--this:RegisterEvent("MSGBOX_ACCEPTDUEL");
	this:RegisterEvent("MSGBOX_MAKESUREPVPCHALLENGE");
    this:RegisterEvent("MENU_SHOWACCEPTCHANGEPVP");
	this:RegisterEvent("OPEN_STALL_RENT_FRAME");
	this:RegisterEvent("OPEN_DISCARD_ITEM_FRAME");
	this:RegisterEvent("OPEN_CANNT_DISCARD_ITEM");
	this:RegisterEvent("AFFIRM_SHOW");
	this:RegisterEvent("NET_CLOSE");
	this:RegisterEvent("DELETE_FRIEND");
	this:RegisterEvent("TIME_UPDATE");
	this:RegisterEvent("PET_PROCREATE_PROMPT"); -- zchw pet procreate

	-- zchw fix Transfer bug
	this:RegisterEvent("OBJECT_CARED_EVENT");
	---- Hæu nhân m¶i các hÕ nh§p ðµi.
	--this:RegisterEvent("SHOW_TEAM_YES_NO");
	---- Ðµi hæu m¶i nhân sî nh§p ðµi, thïnh c¥u các hÕ ð°ng ý..
	--this:RegisterEvent("TEAM_MEMBER_INVITE");
	---- Hæu nhân thân xin nh§p ðµi..
	--this:RegisterEvent("TEAM_APPLY");
	---- Ðµi trß·ng m¶i vào chª ðµ ði theo t± ðµi.
	--this:RegisterEvent("TEAM_FOLLOW_INVITE");

	--Xác nh§n thành l§p Bang hµi
	this:RegisterEvent("GUILD_CREATE_CONFIRM");
	--Xác nh§n xóa bö Bang hµi
	this:RegisterEvent("GUILD_DESTORY_CONFIRM");
	--Xác nh§n r¶i khöi Bang hµi
	this:RegisterEvent("GUILD_QUIT_CONFIRM");
	this:RegisterEvent("GUILD_LEAGUE_QUIT_CONFIRM");
	this:RegisterEvent("GUILD_LEAGUE_CREATE_CONFIRM");

	this:RegisterEvent("PET_FREE_CONFIRM");

	this:RegisterEvent("OPEN_PS_MESSAGE_FRAME");

	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("CITY_CONFIRM");
	--add by zchw
	this:RegisterEvent("OPEN_REMOVE_STALL");
	this:RegisterEvent("OPEN_SAVE_STALL_INFO");

	this:RegisterEvent("PET_SYNC_CONFIRM");
	this:RegisterEvent("QUEST_QUIT_GAME");

	this:RegisterEvent( "MESSAGE_BOX" );

	this:RegisterEvent( "GEM_COMBINED_CONFIRM" );
	this:RegisterEvent( "ENCHASE_CONFIRM" );
	this:RegisterEvent( "ENCHASE_FOUR_CONFIRM" );--add:lby 20080527 Xác nh§n 4 Khäm nÕm

	--this:RegisterEvent( "CARVE_CONFIRM" );
	this:RegisterEvent( "EXCHANGE_MONEY_OVERFLOW" );
	this:RegisterEvent( "GUILD_DEMIS_CONFIRM" );
	this:RegisterEvent("YUANBAO_BUY_ITEM_CONFIRM");

	this:RegisterEvent("JIYUAN_BUY_ITEM_CONFIRM");

	this:RegisterEvent("FANLI_BUY_ITEM_CONFIRM");

	this:RegisterEvent("CONFIRM_COMMISION_BUY"); --Xác nh§n mua cØa hàng ký gØi

	this:RegisterEvent("PLAYER_GIVE_ROSE");

	this:RegisterEvent( "RECYCLE_DEL_ITEM" );

	this:RegisterEvent( "OPEN_IS_SELL_TO_RECSHOP" );

	this:RegisterEvent( "CLOSE_PS_CHANGETYPE_MSG" );

	this:RegisterEvent( "CONFIRM_STENGTH" );

	this:RegisterEvent( "EXCHANGE_BANGGONG" );

	this:RegisterEvent( "PUT_GUILDMONEY" );

	this:RegisterEvent( "CLOSE_STRENGTH_MSGBOX" );

	this:RegisterEvent( "CLOSE_RECYCLESHOP_MSG" );

	this:RegisterEvent( "ENCHASE_CLOSE_MSGBOX" );

	this:RegisterEvent( "CITY_RANAME_CONFIRM" );

	this:RegisterEvent( "CHAR_RANAME_CONFIRM" );

	--Khi ðång nh§p m·, ðóng toàn bµ Message Box
	this:RegisterEvent( "GAMELOGIN_OPEN_COUNT_INPUT" );

	this:RegisterEvent( "CONFIRM_RE_IDENTIFY" );

	this:RegisterEvent( "CLOSE_RE_IDENTIFY_MSGBOX" );

	this:RegisterEvent( "KICK_MEMBER_MSGBOX" );

	this:RegisterEvent( "CLOSE_KICK_MEMBER_MSGBOX" );

	--Khung xác nh§n khóa két s¡t
	this:RegisterEvent( "SAFEBOX_LOCK_CONFIRM" );

	--Khung xác nh§n m· khóa két s¡t
	this:RegisterEvent( "SAFEBOX_UNLOCK_CONFIRM" );

	this:RegisterEvent( "CLOSE_SAFEBOX_CONFIRM" );

	--Xác nh§n khóa
	this:RegisterEvent( "LOCK_ITEM_CONFIRM" );
	this:RegisterEvent( "OPEN_PETSKILLSTUDY_MSGBOX" );
	this:RegisterEvent( "CLOSE_PETSKILLSTUDY_MSGBOX" );
	--Xác nh§n ð¸nh v¸ Th± Linh Châu
	this:RegisterEvent( "CONFIRM_SETPOS_TLZ" );

	--CØa s± xác nh§n l¥n hai khi giäi tán ðµi ngû, add by WTT 20090212
	this:RegisterEvent( "OPNE_DISMISS_TEAM_MSGBOX" );

	this:RegisterEvent("PACKAGE_ITEM_CHANGED");

	--Xác nh§n xóa bö các hÕ ð°ng hành tin c§y
	this:RegisterEvent("TRUST_FRIEND_OPEN_DEL_CHECK");

	this:RegisterEvent("SET_GUILD_FIRSTMAN_NAME");

	--CØa s± xác nh§n sØ døng v§t ph¦m
	this:RegisterEvent("NEED_USE_CONFIRM_ITEM");
	--Xác nh§n gÞ bö bi¬u cäm trä phí
	this:RegisterEvent("UNINSTALL_CHAT_FACE_CONFIRM");

	this:RegisterEvent("TEAMBOARD_OPEN_DEL_CHECK");
		--Kích thß¾c cØa s± game ðã thay ð±i
	this:RegisterEvent("ADJEST_UI_POS")
	--Ðµ phân giäi game ðã thay ð±i
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	--Giao d¸ch thành công
	this:RegisterEvent("SUCCEED_EXCHANGE_CLOSE")
	this:RegisterEvent("AUTOMOVE_CONFIRM_NOPKVALUE")
	this:RegisterEvent("AUTOMOVE_CONFIRM_UPPKVALUE")
	--Ð±i tên nhân v§t
	this:RegisterEvent("CHANGE_NAME_CONFIRM",true);
	--Tß½ng kh¡c v¾i giao di®n tü ð°
	this:RegisterEvent("YIGUI_OPEN",true);
	
	this:RegisterEvent("ROSERANK_EXCHANGE_CONFIRM",true);
	this:RegisterEvent("QINGRENJIERANK_EXCHANGE_CONFIRM",true);
	this:RegisterEvent("QIXIRANK_EXCHANGE_CONFIRM",true);
	this:RegisterEvent("RONGYU_BUY_ITEM_CONFIRM")	
	this:RegisterEvent("CONFIRM_QIXI_QUEQIANG")
	this:RegisterEvent("SPRINGFESTIVAL_SHOP_CONFIRM")
	this:RegisterEvent("EXTERIOR_FASHION_CONFIRM")
	this:RegisterEvent("ACT_QTE_SIGNIN_CONFIRM")
	this:RegisterEvent("CLOSE_PETSOULADDLIFE_MSGBOX")
  this:RegisterEvent("PLAYER_LEAVE_WORLD")
end

--===============================================
-- OnLoad()
--===============================================
function MessageBox_Self_OnLoad()
  g_MessageBox_Self_Frame_UnifiedPosition=MessageBox_Self_Frame:GetProperty("UnifiedPosition");
end

function  MessageBox_Self_UpdateRect()

	local nWidth, nHeight = MessageBox_Self_Text:GetWindowSize();
	local nTitleHeight = 36;
	local nBottomHeight = 75;
	nWindowHeight = nTitleHeight + nBottomHeight + nHeight;
	MessageBox_Self_Frame:SetProperty( "AbsoluteHeight", tostring( nWindowHeight ) );
end
--===============================================
-- OnEvent()
--===============================================
function MessageBox_Self_OnEventEx(event)
		--Kích thß¾c cØa s± game ðã thay ð±i
	if (event == "ADJEST_UI_POS" ) then
		MessageBox_Self_Frame_On_ResetPos()
		return 0
	--Ðµ phân giäi game ðã thay ð±i
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		MessageBox_Self_Frame_On_ResetPos()
		return 0
	end

	local objCaredID = -1; -- zchw fix Transfer bug
	if(event == "QUEST_QUIT_GAME") then
		this:Show();
		g_FrameInfo = FrameInfoList.QUIT_GAME;
	-- add by zchw
	elseif event == "OPEN_REMOVE_STALL" then
		CancelLastOp(FrameInfoList.CONFIRM_REMOVE_STALL);
		g_FrameInfo = FrameInfoList.CONFIRM_REMOVE_STALL;
	-- zchw for pet procreate
	elseif event == "PET_PROCREATE_PROMPT" then
		CancelLastOp(FrameInfoList.PET_PROCREATE_PROMPT);
		g_FrameInfo = FrameInfoList.PET_PROCREATE_PROMPT;
	--Th¤t T¸ch C¥u Ô Thß¾c
	elseif event == "CONFIRM_QIXI_QUEQIANG" then
		if(arg0 == "close") then
			if(g_FrameInfo == FrameInfoList.CONFIRM_QIXI_QUEQIANG and this:IsVisible())then
				this:Hide();
			end
			return -1;
		elseif(arg0 == "open") then
			CancelLastOp(FrameInfoList.CONFIRM_QIXI_QUEQIANG);
			g_FrameInfo = FrameInfoList.CONFIRM_QIXI_QUEQIANG;
		end
	elseif event == "OPEN_SAVE_STALL_INFO"    then
		CancelLastOp(FrameInfoList.SAVE_STALL_INFO);
		g_FrameInfo = FrameInfoList.SAVE_STALL_INFO;
	elseif event == "YUANBAO_BUY_ITEM_CONFIRM" then
		if(arg0 == "close") then
			if(g_FrameInfo == FrameInfoList.YUANBAO_BUY_ITEM and this:IsVisible())then
			--Chï ðóng nªu là cØa s± b§t ra v« mua s¡m
				g_CityData = {};
				this:Hide();
			end
			return -1;
		elseif(arg0 == "open") then
			g_CityData = {};
			g_CityData[1] = tonumber(arg2);	--TÕi v¸ trí trên k® hàng
			g_CityData[2] = tonumber(arg3);	--Giá bán tÕi cØa hàng
			g_CityData[3] = arg1;	--Tên hàng hóa

			if ( arg4 == "bind" ) then
				g_CurUint = g_CurUintType.Bind;
			else
				g_CurUint = g_CurUintType.YuanBao;
			end
			CancelLastOp(FrameInfoList.YUANBAO_BUY_ITEM);
			g_FrameInfo = FrameInfoList.YUANBAO_BUY_ITEM;
		end
	elseif event == "JIYUAN_BUY_ITEM_CONFIRM" then
		if(arg0 == "close") then
			if(g_FrameInfo == FrameInfoList.JIYUAN_SHOP_CONFIRM and this:IsVisible())then
			--Chï ðóng nªu là cØa s± b§t ra v« mua s¡m
				g_CityData = {};
				this:Hide();
			end
			return -1;
		elseif(arg0 == "open") then
			g_CityData = {}; 
			g_CityData[1] = tonumber(arg1);	--itemid
			g_CityData[2] = tonumber(arg2);	--yuanbao
			g_CityData[3] = tonumber(arg3);	--targetid  
			CancelLastOp(FrameInfoList.JIYUAN_SHOP_CONFIRM);
			g_FrameInfo = FrameInfoList.JIYUAN_SHOP_CONFIRM;
			local item_name = DataPool:LuaFnGetItemNameByTableIndex(g_CityData[1])	
			local szInfo = "Mua "..item_name.." C¥n tiêu t¯n "..tostring(g_CityData[2]).." Nguyên bäo, các hÕ xác nh§n không ?";  
			MessageBox_Self_DragTitle:SetText("#gFF0FA0Mua v§t ph¦m");
			MessageBox_Self_Text:SetText(szInfo);
			this:Show();
		end
	elseif event == "FANLI_BUY_ITEM_CONFIRM" then
		if(arg0 == "close") then
			if(g_FrameInfo == FrameInfoList.FANLI_SHOP_CONFIRM and this:IsVisible())then
			--Chï ðóng nªu là cØa s± b§t ra v« mua s¡m
				g_CityData = {};
				this:Hide();
			end
			return -1;
		elseif(arg0 == "open") then
			g_CityData = {}; 
			g_CityData[1] = tonumber(arg1);	--itemid
			g_CityData[2] = tonumber(arg2);	--yuanbao
			g_CityData[3] = tonumber(arg3);	--targetid  
			CancelLastOp(FrameInfoList.FANLI_SHOP_CONFIRM);
			g_FrameInfo = FrameInfoList.FANLI_SHOP_CONFIRM;
			local item_name = DataPool:LuaFnGetItemNameByTableIndex(g_CityData[1])	
			local szInfo = "Mua "..item_name.." C¥n tiêu t¯n "..tostring(g_CityData[2]).." Nguyên bäo, các hÕ xác nh§n không ? ";  
			MessageBox_Self_DragTitle:SetText("#gFF0FA0Mua v§t ph¦m");
			MessageBox_Self_Text:SetText(szInfo);
			this:Show();
		end
	elseif event == "RONGYU_BUY_ITEM_CONFIRM" then

		g_CityData = {};
		g_CityData[1] = tonumber(arg1);	--TÕi v¸ trí trên k® hàng
		g_CityData[2] = tonumber(arg2);	--Giá bán tÕi cØa hàng
		g_CityData[3] = arg0;	--Tên hàng hóa


		CancelLastOp(FrameInfoList.RONGYU_BUY_ITEM);
		g_FrameInfo = FrameInfoList.RONGYU_BUY_ITEM;
	
	elseif( event == "PET_SYNC_CONFIRM" ) then
		g_CityData[1] = tonumber(arg0);
		g_CityData[2] = tonumber(arg1);
		CancelLastOp(FrameInfoList.PET_SYNC_CONFIRM);
		g_FrameInfo = FrameInfoList.PET_SYNC_CONFIRM;
	--Tin nh¡n xác nh§n mua tÕi cØa hàng ký gØi
	elseif event == "CONFIRM_COMMISION_BUY" then
		if(arg0 == "close") then
			if(g_FrameInfo == FrameInfoList.COMMISION_BUY and this:IsVisible())then
			--Chï ðóng nªu là khung xác nh§n cüa cØa hàng ký gØi
				CommisionBuyData = {};
				this:Hide();
			end
			return -1;
		elseif(arg0 == "open") then
			CommisionBuyData = {};
			CommisionBuyData[1] = arg1;	--Tên v§t ph¦m
			CommisionBuyData[2] = arg2;	--Giá
			CancelLastOp(FrameInfoList.COMMISION_BUY);
			g_FrameInfo = FrameInfoList.COMMISION_BUY;
		end
	elseif event == "TIME_UPDATE" then
		if(this:IsVisible() and g_FrameInfo == FrameInfoList.STALL_RENT_FRAME ) then
			local xNow, yNow;
			xNow, yNow = Player:GetPos();

			local askPosX = Variable:GetVariable("AskBaiTanPosX");
			local askPosY = Variable:GetVariable("AskBaiTanPosY");

			if(tostring(xNow) ~= askPosX or tostring(yNow) ~= askPosY) then
				MessageBox_Self_Cancel_Clicked(1);
			end
		end

		return -1;
	end
	if g_FrameInfo == FrameInfoList.QUIT_GAME   then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0");
		local msg = "Các hÕ xác ð¸nh r¶i khöi thª gi¾i Tân Thiên Long Bát Bµ ";
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	end

	if ( event == "RECYCLE_DEL_ITEM" ) then
		Recycle_Type = tonumber(arg0);
		Recycle_CurSelectItem = tonumber(arg1);
		CancelLastOp(FrameInfoList.RECYCLE_DEL_ITEM);
		g_FrameInfo = FrameInfoList.RECYCLE_DEL_ITEM;
		MessageBox_Self_DragTitle:SetText("#gFF0FA0");
		local msg = "Các hÕ xác ð¸nh hüy bö l¥n thu mua này";
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	end

	if ( event == "OPEN_IS_SELL_TO_RECSHOP" ) then
		Recycle_Bag_idx = tonumber(arg0);
		Recycle_Shop_idx = tonumber(arg1);
		Recycle_Shop_Num =  tonumber(arg2);
		Recycle_Shop_AllPrice =  tonumber(arg3);
		CancelLastOp(FrameInfoList.OPEN_IS_SELL_TO_RECSHOP);
		g_FrameInfo = FrameInfoList.OPEN_IS_SELL_TO_RECSHOP;
		local name = PlayerShop:GetRecycleItem(Recycle_Shop_idx,3,"name");
		MessageBox_Self_DragTitle:SetText("#gFF0FA0");
		local msg = "#W Nguyên li®u mà các hÕ c¥n bán là #G"..name.."#W, s¯ lßþng là "..Recycle_Shop_Num.."#W, S¯ ti«n vàng nh§n ðßþc là #Y#{_MONEY"..Recycle_Shop_AllPrice.."}";
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	end
	if ( event == "CONFIRM_STENGTH" ) then
		Stength_Equip_Idx = tonumber(arg0);
		Stength_Item_Idx = tonumber(arg1);
		CancelLastOp(FrameInfoList.CONFIRM_STENGTH);
		g_FrameInfo = FrameInfoList.CONFIRM_STENGTH;
		MessageBox_Self_DragTitle:SetText("#gFF0FA0");
		--local msg = "Khi cß¶ng hóa s¨ ßu tiên kh¤u tr× tinh hoa cß¶ng hóa ðã khóa trong túi v§t ph¦m, trang b¸ sau cß¶ng hóa cûng s¨ b¸ khóa v¾i thiªu hi®p, xác ð¸nh tiªp tøc cß¶ng hóa không?#r Nh¡c nh·: Nªu không mu¯n trang b¸ sau cß¶ng hóa b¸ khóa, hãy bö tinh hoa cß¶ng hóa ðã khóa trong túi ð° vào kho r°i m¾i cß¶ng hóa.";
		MessageBox_Self_Text:SetText("#{CLXZ_220623_7}");
		MessageBox_Self_UpdateRect();
		this:Show();
	end

	if ( event == "EXCHANGE_BANGGONG" ) then
		BangGong_Value = tonumber(arg0);
		ObjCaredID = tonumber(arg1); --N½i này không c¥n dùng Get NPCIDBy Server ID næa
		if ObjCaredID ~= -1 then
			--B¡t ð¥u quan tâm NPC,
			this:CareObject(ObjCaredID, 1, "MsgBox");
		end
		local extravalue = math.floor(BangGong_Value*0.1)
		CancelLastOp(FrameInfoList.EXCHANGE_BANGGONG);
		g_FrameInfo = FrameInfoList.EXCHANGE_BANGGONG;
		MessageBox_Self_DragTitle:SetText("#gFF0FA0");
		local msg = "#{BGCH_8922_28}"..BangGong_Value.."#{BGCH_8922_29}"..extravalue.."#{BGCH_8922_30}";
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	end

	if ( event == "PUT_GUILDMONEY" ) then
		GuildMoney_Value = tonumber(arg0);
		ObjCaredID = tonumber(arg1); --N½i này không c¥n dùng Get NPCIDBy Server ID næa
		if ObjCaredID ~= -1 then
		--B¡t ð¥u quan tâm NPC,
			this:CareObject(ObjCaredID, 1, "MsgBox");
		end
		local value = math.floor(GuildMoney_Value*0.9)
		CancelLastOp(FrameInfoList.PUT_GUILDMONEY);
		g_FrameInfo = FrameInfoList.PUT_GUILDMONEY;
		MessageBox_Self_DragTitle:SetText("#gFF0FA0");
		local msg = "#{BPZJ_0801014_008}#{_EXCHG"..GuildMoney_Value.."}#{BPZJ_0801014_009}#{_EXCHG"..value.."}#{BPZJ_0801014_013}";
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	end

	if ( event == "CONFIRM_RE_IDENTIFY" ) then
		RID_Equip_Idx = tonumber(arg0);
		--Stength_Item_Idx = tonumber(arg1);
		CancelLastOp(FrameInfoList.CONFIRM_RE_IDENTIFY);
		g_FrameInfo = FrameInfoList.CONFIRM_RE_IDENTIFY;
		MessageBox_Self_DragTitle:SetText("#gFF0FA0");
		local msg = "Khi tái giám ð¸nh tß ch¤t trang b¸ s¨ ßu tiên kh¤u tr× Kim Cß½ng Sa ho£c Kim Thùy ðã khóa trong túi ð°, trang b¸ sau khi tái giám ð¸nh tß ch¤t cûng s¨ khóa v¾i ngài, xác ð¸nh tiªp tøc giám ð¸nh? #r#G Nh¡c nh·: Nªu không mu¯n trang b¸ sau giám ð¸nh b¸ khóa, hãy bö Kim Cß½ng Sa và Kim Thùy ðã khóa trong túi ð° vào kho r°i ðªn giám ð¸nh. #W";
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	end

	if ( event == "KICK_MEMBER_MSGBOX" ) then
		Member_Idx = tonumber(arg0);
		Member_Name = arg1;
		CancelLastOp(FrameInfoList.KICK_MEMBER_MSGBOX);
		g_FrameInfo = FrameInfoList.KICK_MEMBER_MSGBOX;
		MessageBox_Self_DragTitle:SetText("#gFF0FA0");
		local msg = "#cfff263Các hÕ ð°ng ý khai tr× ngß¶i ch½i#G"..Member_Name.."#cfff263ra khöi bang hµi phäi không?";
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	end

	--- Xác ð¸nh b¡t ð¥u tñ ðµng tìm ðß¶ng không?
	if ( event == "AUTOMOVE_CONFIRM_NOPKVALUE" ) then
	    MessageBox_Self_Text:SetText( tostring(arg0) )
        MessageBox_Self_DragTitle:SetText("#gFF0FA0 Tñ ðµng tìm ðß¶ng");
		MessageBox_Self_UpdateRect();
		g_FrameInfo = FrameInfoList.AUTOMOVE_CONFIRM_NOPKVALUE
		this:Show();
	end

	--- Xác ð¸nh b¡t ð¥u tñ ðµng tìm ðß¶ng không?
	if( event == "AUTOMOVE_CONFIRM_UPPKVALUE") then
	    MessageBox_Self_Text:SetText( tostring(arg0) )
        MessageBox_Self_DragTitle:SetText("#gFF0FA0 Tñ ðµng tìm ðß¶ng");
		MessageBox_Self_UpdateRect();
		g_FrameInfo = FrameInfoList.AUTOMOVE_CONFIRM_UPPKVALUE
	end

	--Xác nh§n l¥n hai ð±i thß·ng Bäng xªp hÕng Valentine 2015
	if ( event == "ROSERANK_EXCHANGE_CONFIRM" ) then
		MessageBox_Self_DragTitle:SetText("");			--Tiêu ð« cài ð£t
		g_msgFrameVar[1] = tonumber( arg0 );
		g_msgFrameVar[2] = tonumber( arg1 );
		g_msgFrameVar[3] = tostring( arg2 );
		MessageBox_Self_Text:SetText(g_msgFrameVar[3]);
		g_FrameInfo = FrameInfoList.ROSERANK_EXCHANGE_CONFIRM;
		MessageBox_Self_UpdateRect();																--Khôi phøc kích thß¾c cØa s± v« kích thß¾c ban ð¥u
		this:Show();
	end

	--Xác nh§n l¥n hai ð±i thß·ng Bäng xªp hÕng Valentine 2015
	if ( event == "QIXIRANK_EXCHANGE_CONFIRM" ) then
		MessageBox_Self_DragTitle:SetText("");			--Tiêu ð« cài ð£t
		g_msgFrameVar[1] = tonumber( arg0 );
		g_msgFrameVar[2] = tonumber( arg1 );
		g_msgFrameVar[3] = tostring( arg2 );
		MessageBox_Self_Text:SetText(g_msgFrameVar[3]);
		g_FrameInfo = FrameInfoList.QIXIRANK_EXCHANGE_CONFIRM;
		MessageBox_Self_UpdateRect();																--Khôi phøc kích thß¾c cØa s± v« kích thß¾c ban ð¥u
		this:Show();
	end

	--Xác nh§n l¥n hai trao ð±i bäng xªp hÕng L­ tình nhân
	if ( event == "QINGRENJIERANK_EXCHANGE_CONFIRM" ) then
		MessageBox_Self_DragTitle:SetText("");			--Tiêu ð« cài ð£t
		g_msgFrameVar[1] = tonumber( arg0 );
		g_msgFrameVar[2] = tonumber( arg1 );
		g_msgFrameVar[3] = tostring( arg2 );
		MessageBox_Self_Text:SetText(g_msgFrameVar[3]);
		g_FrameInfo = FrameInfoList.QINGRENJIERANK_EXCHANGE_CONFIRM;
		MessageBox_Self_UpdateRect();																--Khôi phøc kích thß¾c cØa s± v« kích thß¾c ban ð¥u
		this:Show();
	end

	return 1;
end

--===============================================
-- OnEvent()
--===============================================
function MessageBox_Self_OnEvent(event)
	if ( event == "PLAYER_LEAVE_WORLD" ) then
		return
	end
	
	if event == "GEM_COMBINED_CONFIRM" then

		GemCombinedData[1] = tonumber( arg0 )
		GemCombinedData[2] = tonumber( arg1 )
		GemCombinedData[3] = tonumber( arg2 )
		GemCombinedData[4] = tonumber( arg3 )
		GemCombinedData[5] = tonumber( arg4 )
		GemCombinedData[6] = tonumber( arg5 )
		GemCombinedData[7] = arg6
		CancelLastOp(FrameInfoList.GEM_COMBINED_CONFIRM);
		g_FrameInfo = FrameInfoList.GEM_COMBINED_CONFIRM
		MessageBox_Self_UpdateFrame()
		return
	end

	if event == "EXCHANGE_MONEY_OVERFLOW" then
		MessageBox_Self_Text:SetText( "#YBÕc cüa các hÕ ðã ðÕt ðªn gi¾i hÕn, hãy mau chóng xØ lý, trong th¶i gian này không ðßþc #R thoát game ho£c chuy¬n trß¶ng cänh, #Ynªu không bÕc vßþt quá gi¾i hÕn s¨ biªn m¤t." );

		MessageBox_Self_UpdateRect();
		CancelLastOp(FrameInfoList.EXCHANGE_MONEY_OVERFLOW);
		g_FrameInfo = FrameInfoList.EXCHANGE_MONEY_OVERFLOW

		this:Show();
	end
	if event == "GUILD_DEMIS_CONFIRM" then
		local TargetName = tostring( arg0 );
		local bType = tonumber(arg1);
		if bType == 0 then
			PushDebugMessage("#{BHCR_090727_01}")
			this:Hide();
			return
		elseif bType == 1 then
			MessageBox_Self_Text:SetText( "#{BHCR_090713_09}"..TargetName.."#{BHCR_090713_10}" );
		elseif bType == 2 then
			MessageBox_Self_Text:SetText( "Các hÕ có ch¡c mu¯n nhß¶ng chÑc Bang chü cho "..TargetName.."có ch¡c không? Sau khi nhß¶ng, chÑc v¸ cüa các hÕ s¨ là Phó bang chü." );
		end
		MessageBox_Self_UpdateRect();
		CancelLastOp(FrameInfoList.GUILD_DEMIS_CONFIRM);
		g_FrameInfo = FrameInfoList.GUILD_DEMIS_CONFIRM
		this:Show();
	end

	if event == "ENCHASE_CONFIRM" then
		MessageBox_Self_Text:SetText( "Không có v§t li®u ð£c bi®t s¨ khiªn khäm nÕm th¤t bÕi, bäo thÕch biªn m¤t. Các hÕ có ch¡c mu¯n tiªp tøc khäm nÕm không?" );
		EnchaseData[1] = tonumber( arg0 )
		EnchaseData[2] = tonumber( arg1 )
		EnchaseData[3] = tonumber( arg2 )
		EnchaseData[4] = tonumber( arg3 )
		CancelLastOp(FrameInfoList.ENCHASE_CONFIRM);
		g_FrameInfo = FrameInfoList.ENCHASE_CONFIRM
		this:Show();
	end

	if ( event == "SET_GUILD_FIRSTMAN_NAME" ) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0#{BHCR_xml_XX(01)}");													--Tiêu ð« cài ð£t
		local szMsg = Guild:GetMyGuildInfo("FirstManName");
		if szMsg ~= "" then
			MessageBox_Self_Text:SetText( "#{BHCR_090713_08}"..szMsg);	--Nµi dung cài ð£t
		else
			MessageBox_Self_Text:SetText( "#{BHCR_090713_07}");
		end
		--MessageBox_Self_Text:SetText(szMsg);
		MessageBox_Self_UpdateRect();																--Khôi phøc kích thß¾c cØa s± v« kích thß¾c ban ð¥u
		CancelLastOp(FrameInfoList.SET_GUILD_FIRSTMAN_NAME);
		g_FrameInfo = FrameInfoList.SET_GUILD_FIRSTMAN_NAME;
		this:Show();
		--g_currentIndex = tonumber( arg0 );
		return;
	end

	if event == "ENCHASE_FOUR_CONFIRM" then  --add:lby 20080527 Xác nh§n 4 Khäm nÕm
		MessageBox_Self_Text:SetText( "Không có v§t li®u ð£c bi®t s¨ khiªn khäm nÕm th¤t bÕi, bäo thÕch biªn m¤t. Các hÕ có ch¡c mu¯n tiªp tøc khäm nÕm không?" );
		EnchaseData[1] = tonumber( arg0 )
		EnchaseData[2] = tonumber( arg1 )
		EnchaseData[3] = tonumber( arg2 )
		EnchaseData[4] = tonumber( arg3 )
		CancelLastOp(FrameInfoList.ENCHASE_FOUR_CONFIRM);
		g_FrameInfo = FrameInfoList.ENCHASE_FOUR_CONFIRM
		this:Show();
	end

	--M·Trân thúgiao di®n xác nh§n l¥n hai h÷c kÛ nång
	if event == "OPEN_PETSKILLSTUDY_MSGBOX" then
		MessageBox_Self_Text:SetText( "Cüa các hÕ Trân thús¡p nh§n ðßþc hai kÛ nång thü ðµng, thao tác này c¥n tiêu hao#{_EXCHG990000}, các hÕ xác ð¸nh chÑ??" );
		CancelLastOp(FrameInfoList.PET_SKILL_STUDY_CONFIRM);
		g_FrameInfo = FrameInfoList.PET_SKILL_STUDY_CONFIRM
		this:Show();
	end

	--Ðóng Trân thúGiao di®n xác nh§n l¥n hai h÷c kÛ nång
	if(event == "CLOSE_PETSKILLSTUDY_MSGBOX" ) then
		if(this:IsVisible() and  g_FrameInfo == FrameInfoList.PET_SKILL_STUDY_CONFIRM) then
			CancelLastOp(-1);
			this:Hide();
		end
		return;
	end

--	if event == "CARVE_CONFIRM" then
--Message Box_Self_Text:Set Text( "Chú ý!#Các hÕ mu¯n chÕm kh¡c bäo thÕch ho£c phù chÕm kh¡c là v§t ph¦m ðã khóa, bäo thÕch sau khi chÕm kh¡c cûng s¨ b¸ khóa v¾i các hÕ, nªu xác nh§n tiªp tøc chÕm kh¡c thì xin m¶i nh¤n nút chÕm kh¡c l¥n næa." );
--		CarveData[1] = tostring( arg0 )
--		CarveData[2] = tonumber( arg1 )
--		CarveData[3] = tonumber( arg2 )
--		CarveData[4] = tonumber( arg3 )
--		CarveData[5] = tonumber( arg4 )
--		CancelLastOp(FrameInfoList.CARVE_CONFIRM);
--		g_FrameInfo = FrameInfoList.CARVE_CONFIRM
--		this:Show();
--	end

	if(event == "OPEN_STALL_RENT_FRAME") then
		CancelLastOp(FrameInfoList.STALL_RENT_FRAME);
		--Ghi lÕi v¸ trí hi®n tÕi
		local xPos, yPos;
		xPos, yPos = Player:GetPos();
		Variable:SetVariable("AskBaiTanPosX", tostring(xPos), 1);
		Variable:SetVariable("AskBaiTanPosY", tostring(yPos), 1);

		this:Show();
		g_InitiativeClose = 0;
		g_FrameInfo = FrameInfoList.STALL_RENT_FRAME;


	elseif ( event == "MSGBOX_MAKESUREPVPCHALLENGE" ) then
	    local TargetName = tostring( arg0 )
	    --AxTrace(0,0,"MSGBOX_MAKESUREPVPCHALLENGE");
		CancelLastOp(FrameInfoList.MAKESUREPVPCHALLENGE);
		g_FrameInfo = FrameInfoList.MAKESUREPVPCHALLENGE;
		local sceneLogicID = GetSceneID()
		if sceneLogicID == 602 or sceneLogicID == 603 or sceneLogicID == 604 or sceneLogicID == 605 then
			local str  = ScriptGlobal_Format("#{MJXZ_210510_232}", TargetName)
			MessageBox_Self_Text:SetText( str );
		else
			MessageBox_Self_Text:SetText( "Các hÕ xác nh§n hß¾ng t¾i "..TargetName.."tuyên chiªn? Giªt ð¯i phß½ng s¨ tång Sát khí cüa các hÕ, sát khí cao khi nhân v§t tØ vong s¨ gây thêm t±n th¤t" );
		end
		MessageBox_Self_UpdateRect();
		this:Show();

	elseif ( event == "MENU_SHOWACCEPTCHANGEPVP" ) then
		local Mode = tonumber( arg0 )
		local ModeText = ""
		if( 1 == Mode ) then
			CancelLastOp(FrameInfoList.FREEFORALL);
		    --AxTrace(0,0,FrameInfoList.FREEFORALL);
		    g_FrameInfo = FrameInfoList.FREEFORALL;
		    ModeText = "— chª ðµ này s¨ t¤n công t¤t cä ngß¶i ch½i tr× bän thân, xin xác nh§n m·"
		end
		if( 2 == Mode ) then
			CancelLastOp(FrameInfoList.FREEFORTEAM);
		    --AxTrace(0,0,FrameInfoList.FREEFORTEAM);
		    g_FrameInfo = FrameInfoList.FREEFORTEAM;
		    ModeText = "— chª ðµ này s¨ t¤n công t¤t cä ngß¶i ch½i tr× ð°ng ðµi, thïnh xác nh§n khai m·."
		end
		if( 3 == Mode ) then
			CancelLastOp(FrameInfoList.FREEFORGUILD)
		    --AxTrace(0,0,FrameInfoList.FREEFORGUILD);
		    g_FrameInfo = FrameInfoList.FREEFORGUILD;
		    ModeText = "#{TM_20080311_18}"
		end
		if( Mode >= 1 and Mode <= 3 ) then
		    MessageBox_Self_Text:SetText( ModeText );
			MessageBox_Self_UpdateRect();
		    this:Show();
		end

	elseif ( event == "MSGBOX_ACCEPTDUEL" ) then
	    local Name = tostring( arg0 )
	    local GUID = tostring( arg1 )
	    PVPFLAG.DuelName = Name
	    PVPFLAG.DuelGUID = GUID
	    g_FrameInfo = PVPFLAG.ACCEPTDUEL;
	    local MsgText = Name.." quyªt ð¤u v¾i các hÕ, ð°ng ý không? Chú ý: Khi tØ vong s¨ b¸ tr×ng phÕt."
	    MessageBox_Self_Text:SetText( MsgText )
		MessageBox_Self_UpdateRect();
	    this:Show();

	elseif(event == "OPEN_DISCARD_ITEM_FRAME") then
		argDISCARD_ITEM_FRAME0 = arg0;
		CancelLastOp(FrameInfoList.DISCARD_ITEM_FRAME);
		this:Show();
		g_InitiativeClose = 0;
		g_FrameInfo = FrameInfoList.DISCARD_ITEM_FRAME;

	elseif(event == "OPEN_CANNT_DISCARD_ITEM") then
		argCANNT_DISCARD_ITEM0 = arg0
		CancelLastOp(FrameInfoList.CANNT_DISCARD_ITEM);
		this:Show();
		g_InitiativeClose = 0;
		g_FrameInfo = FrameInfoList.CANNT_DISCARD_ITEM;

	elseif(event == "LOCK_ITEM_CONFIRM") then
		argLOCK_ITEM_FRAME0 = arg0;
		CancelLastOp(FrameInfoList.LOCK_ITEM_CONFIRM_FRAME);
		this:Show();
		g_InitiativeClose = 0;
		g_FrameInfo = FrameInfoList.LOCK_ITEM_CONFIRM_FRAME;

	elseif(event == "AFFIRM_SHOW") then
		this:Show();
		g_InitiativeClose = 0;
		Quest_Number = tonumber(arg2);
		argFRAME_AFFIRM_SHOW0 = arg0;
		CancelLastOp(FrameInfoList.FRAME_AFFIRM_SHOW);
		g_FrameInfo = FrameInfoList.FRAME_AFFIRM_SHOW;


	--Bang hµi thành l§p c¥n xác nh§n cüa ngß¶i ch½i
	elseif ( event == "GUILD_CREATE_CONFIRM" ) then
		argCREATE_CONFIRM0 = arg0
		CancelLastOp(FrameInfoList.GUILD_CREATE_CONFIRM);
		g_FrameInfo = FrameInfoList.GUILD_CREATE_CONFIRM;
		MessageBox_Self_Text:SetText("Mu¯n sáng l§p " .. argCREATE_CONFIRM0 .. " không?");
		MessageBox_Self_UpdateRect();
		this:Show();

	--Bang hµi xóa c¥n xác nh§n cüa ngß¶i ch½i
	elseif ( event == "GUILD_DESTORY_CONFIRM" ) then
		argDESTORY_CONFIRM0 = arg0
		CancelLastOp(FrameInfoList.GUILD_DESTORY_CONFIRM);
		g_FrameInfo = FrameInfoList.GUILD_DESTORY_CONFIRM;
		MessageBox_Self_Text:SetText("Mu¯n xóa? " .. argDESTORY_CONFIRM0 .. " không?");
		MessageBox_Self_UpdateRect();
		this:Show();

	--Bang hµi thoát c¥n xác nh§n cüa ngß¶i ch½i
	elseif ( event == "GUILD_QUIT_CONFIRM" ) then
		argQUIT_CONFIRM0 = arg0
		CancelLastOp(FrameInfoList.GUILD_QUIT_CONFIRM);
		g_FrameInfo = FrameInfoList.GUILD_QUIT_CONFIRM;
		MessageBox_Self_Text:SetText("Mu¯n thoát? " .. argQUIT_CONFIRM0 .. " không?");
		MessageBox_Self_UpdateRect();
		this:Show();

	--Xác nh§n thoát ð°ng minh bang hµi
	elseif event == "GUILD_LEAGUE_QUIT_CONFIRM" then
		argQUIT_LEAGUE_CONFIRM0 = arg0;
		CancelLastOp(FrameInfoList.GUILD_LEAGUE_QUIT_CONFIRM);
		g_FrameInfo = FrameInfoList.GUILD_LEAGUE_QUIT_CONFIRM
		MessageBox_Self_Text:SetText( "Các hÕ xác ð¸nh mu¯n thoát? "..argQUIT_LEAGUE_CONFIRM0.." Ð°ng minh" );
		MessageBox_Self_UpdateRect();
		this:Show();

	--Xác nh§n tÕo ð°ng minh bang hµi
	elseif event == "GUILD_LEAGUE_CREATE_CONFIRM" then
		argCREATE_LEAGUE_CONFIRM0 = arg0;
		argCREATE_LEAGUE_CONFIRM1 = arg1;
		CancelLastOp(FrameInfoList.GUILD_LEAGUE_CREATE_CONFIRM);
		g_FrameInfo = FrameInfoList.GUILD_LEAGUE_CREATE_CONFIRM
		MessageBox_Self_Text:SetText( "#{TM_20080331_09}#{_EXCHG1000000}#{TM_20080331_02}" );
		MessageBox_Self_UpdateRect();
		this:Show();


	--Máy chü b¸ ng¡t kªt n¯i
	elseif ( event == "NET_CLOSE" ) then
		argNET_CLOSE0 = arg0
		CancelLastOp(FrameInfoList.NET_CLOSE_MESSAGE);
		g_FrameInfo = FrameInfoList.NET_CLOSE_MESSAGE;
		g_LastEvent = event
		this:Show();

	elseif ( event == "PET_FREE_CONFIRM") then
		Pet_Number = tonumber(arg0);
		CancelLastOp(FrameInfoList.PET_FREE_CONFIRM);
		g_FrameInfo = FrameInfoList.PET_FREE_CONFIRM;
		this:Show();
			
	elseif ( event == "OPEN_PS_MESSAGE_FRAME" )  then


		AxTrace(0,0,"arg0 = " .. arg0);


		if( arg0 == "name" )    then
			g_szData = arg1;
			g_nData = tonumber(arg2);
			CancelLastOp(FrameInfoList.PS_RENAME_MESSAGE);
			g_FrameInfo = FrameInfoList.PS_RENAME_MESSAGE;

		elseif( arg0 == "ad" )  then
			g_szData = arg1;
			g_nData = tonumber(arg2);
			CancelLastOp(FrameInfoList.PS_READ_MESSAGE);
			g_FrameInfo = FrameInfoList.PS_READ_MESSAGE;

		elseif( arg0 == "immitbase" )		then --V¯n g¯c
			g_szData = arg1;
			g_nData  = tonumber(arg2);
			g_nData1 = tonumber(arg3);
			CancelLastOp(FrameInfoList.PS_ADD_BASE_MONEY);
			g_FrameInfo = FrameInfoList.PS_ADD_BASE_MONEY;

		elseif( arg0 == "immit" )				then --NÕp lþi nhu§n
			g_szData = arg1;
			g_nData  = tonumber(arg2);
			g_nData1 = tonumber(arg3);
			CancelLastOp(FrameInfoList.PS_ADD_GAIN_MONEY);
			g_FrameInfo = FrameInfoList.PS_ADD_GAIN_MONEY;

		elseif( arg0 == "draw" )				then --Rút lþi nhu§n
			g_szData = arg1;
			g_nData  = tonumber(arg2);
			g_nData1 = tonumber(arg3);
			CancelLastOp(FrameInfoList.PS_DEC_GAIN_MONEY);
			g_FrameInfo = FrameInfoList.PS_DEC_GAIN_MONEY;

		elseif( arg0 == "add_stall" )		then --
			g_szData = arg1;
			g_nData  = tonumber(arg2);
			CancelLastOp(FrameInfoList.PS_ADD_STALL);
			g_FrameInfo = FrameInfoList.PS_ADD_STALL;


		elseif( arg0 == "del_stall" )		then --
			g_szData = arg1;
			g_nData  = tonumber(arg2);
			CancelLastOp(FrameInfoList.PS_DEL_STALL);
			g_FrameInfo = FrameInfoList.PS_DEL_STALL;


		elseif( arg0 == "sale" )     	then 	--Bàn ra
			g_szData = tonumber(arg2);
			g_nData  = tonumber(arg3);
			CancelLastOp(FrameInfoList.PS_INFO_PANCHU);
			g_FrameInfo = FrameInfoList.PS_INFO_PANCHU;
		elseif( arg0 == "saleYB" )     	then 	--Nguyên bäo bàn ra
			g_szData = tonumber(arg2);
			g_nData  = tonumber(arg3);
			CancelLastOp(FrameInfoList.PS_INFO_PANCHU_YB);
			g_FrameInfo = FrameInfoList.PS_INFO_PANCHU_YB;


		elseif( arg0 == "back" )     	then	--Hüy bàn ra
			g_szData = tonumber(arg2);
			g_nData  = tonumber(arg3);
			CancelLastOp(FrameInfoList.PS_INFO_PANRU);
			g_FrameInfo = FrameInfoList.PS_INFO_PANRU;

		elseif( arg0 == "ps_type" )		then	--Ð±i thông báo danh møc con cØa hàng ngß¶i ch½i
			g_szData = tonumber(arg2);
			g_nData  = tonumber(arg3);
			CancelLastOp(FrameInfoList.PS_INFO_MODIFY_TYPE);
			g_FrameInfo = FrameInfoList.PS_INFO_MODIFY_TYPE;
		elseif (arg0 == "ps_buy") then
			g_FrameInfo = FrameInfoList.BUY_PLAYERSHOP_SECOND_CONFIRM	
			local bSaleType = tonumber(arg1)
			local nSaleOutMoney = tonumber(arg2)
			local szName = tostring(arg3)
			local shopIndex = tonumber(arg4)
			local str1 = ""
			if bSaleType == 0 then
				local gold = math.floor(nSaleOutMoney / 10000)
				local copper = math.mod(nSaleOutMoney, 100)
				local silver = math.mod(math.floor(nSaleOutMoney/100), 100)
				str1 = ScriptGlobal_Format("#{RCYH_180606_120}", gold, silver, copper, szName, shopIndex)
			elseif bSaleType == 1 then
				str1 = ScriptGlobal_Format("#{RCYH_180606_119}",nSaleOutMoney, szName, shopIndex)
			end
			MessageBox_Self_DragTitle:SetText("");
			MessageBox_Self_Text:SetText(str1)
			MessageBox_Self_UpdateRect()
			MessageBox_Self_OK_Button:Show()
			MessageBox_Self_Cancel_Button:Show()
		end
	elseif ( event == "UI_COMMAND" ) then
		if tonumber(arg0) == 1000000335 then
			LUA_CODE = tonumber(arg1)
			LUA_CODE_II = tonumber(arg2)
			local str = {
			[0]="#cfff263 Con cái cüa ngài chßa có chí hß¾ng huynh hùng, ngài có xác nh§n l¤y #G%s#cfff263 làm chí hß¾ng trß·ng thành cho con cái? #r #G Gþi ý nhö: Nªu ngài không hài lòng v¾i chí hß¾ng huynh hùng ðã ch÷n, có th¬ thay ð±i lÕi.",
			[1]="#cfff263 Con cái cüa ngài hi®n tÕi l¤y #G%s#cfff263 làm chí hß¾ng trß·ng thành, ngài xác nh§n mu¯n ð±i chí hß¾ng trß·ng thành cüa con cái thành #G%s#cfff263 không? Nªu xác nh§n, sau khi thanh toán #{_EXCHG1000000}#cfff263 thì có th¬ hoàn thành vi®c thay ð±i. #r #G Gþi ý nhö: Nªu ngài không hài lòng v¾i chí hß¾ng huynh hùng ðã ch÷n, có th¬ ch÷n lÕi.",			
			}
            local g_HeroName = {
	        [1] = "Ki«u Phong",
	        [2] = "Ðoàn Dñ",
	        [3] = "Hß Trúc",
	        [4] = "Vß½ng Ngæ Yên",
}			
            if LUA_CODE_II == 0 then
			MessageBox_Self_Text:SetText(string.format(str[LUA_CODE_II],g_HeroName[LUA_CODE]))
			else
			MessageBox_Self_Text:SetText(string.format(str[LUA_CODE_II],g_HeroName[tonumber(arg3)],g_HeroName[LUA_CODE]))
			end
			MessageBox_Self_UpdateRect()
			g_FrameInfo = FrameInfoList.INFANT_HERO_CHOICE_CONFIRM
			this:Show()
		end
		--AxTrace(0,1,"tonumber(arg0)="..tonumber(arg0))
		if tonumber(arg0) == FrameInfoList.SERVER_CONTROL then
				CancelLastOp(FrameInfoList.SERVER_CONTROL);
				g_FrameInfo = FrameInfoList.SERVER_CONTROL;
				if ( Get_XParam_INT_Count() > 1 ) then  --TT65894
					-- zchw fix Transfer bug
					local xx = Get_XParam_INT(1);
					ObjCaredID = DataPool : GetNPCIDByServerID(xx);
					if ObjCaredID ~= -1 then
						--B¡t ð¥u quan tâm NPC,
						this:CareObject(ObjCaredID, 1, "MsgBox");
					end
				end

				--Tìm ðß¶ng xuyên cänh ðã xØ lý cØa s± b§t lên r°i
				if (Get_XParam_INT(0) == 400999 and IsAcrossSceneMoveto() == 1) then
						Clear_XSCRIPT();
							Set_XSCRIPT_Function_Name(Get_XParam_STR(0));
							Set_XSCRIPT_ScriptID(Get_XParam_INT(0));
							Set_XSCRIPT_Parameter(0,Get_XParam_INT(1));
							Set_XSCRIPT_Parameter(1,Get_XParam_INT(2));
							Set_XSCRIPT_ParamCount(2);
						Send_XSCRIPT();
					return
				end

		elseif (tonumber(arg0) == 300039 ) then   --V§t ph¦m UI_COMMAND
			CancelLastOp(FrameInfoList.SERVER_CONTROL);
			g_FrameInfo = FrameInfoList.SERVER_CONTROL;
		elseif tonumber(arg0) == 332207 then
			g_FrameInfo = FrameInfoList.DART_ADJUST
			Dart_Data = {}
			Dart_Data[1] = Get_XParam_INT(0)
			Dart_Data[2] = Get_XParam_INT(1)
			MessageBox_Self_ShowDart()
			return
		elseif (tonumber(arg0) == 805047 ) then
			Guild:AskGuildFirstManName();
			this:Hide();
			return;
		elseif (tonumber(arg0) == 805048 ) then
			local myPos = Guild:GetMyPosition();
			if POS_GUILD_CHIEF ~= myPos	then
				PushDebugMessage("#{BHCR_090713_06}") --Phi bang chü b¤t nång sách tiêu ð® nh¤t kª th×a nhân
				this:Hide();
				return
			else
				argGUILD_DIS_FIRSTMAN0 = arg0
				CancelLastOp(FrameInfoList.GUILD_DIS_FIRSTMAN);
				g_FrameInfo = FrameInfoList.GUILD_DIS_FIRSTMAN;
				MessageBox_Self_Text:SetText("Các hÕ xác ð¸nh mu¯n hüy bö ngß¶i th×a kª thÑ nh¤t?");
				MessageBox_Self_UpdateRect();
				this:Show()
			end
		elseif (tonumber(arg0) == 335815 ) then
			CancelLastOp(FrameInfoList.GONGLIDAN_USE_CONFIRM);
			g_FrameInfo = FrameInfoList.GONGLIDAN_USE_CONFIRM;
			local nPower =  Player:GetData("POWER");
			local txt = "#{XLGLZHF_20091021_04}" .. nPower .. "/100".. "#{XLGLZHF_20091021_05}";
			MessageBox_Self_Text:SetText(txt);
			MessageBox_Self_DragTitle:SetText("#{QNG_XML_10}");
			MessageBox_Self_UpdateRect();
			this:Show();
			return;
        elseif (tonumber(arg0) == 809270 ) then--Võ h°n t¦y trß·ng thành su¤t
			g_FrameInfo = FrameInfoList.KFS_RESET_GROWRATE
			KFS_Data = {}
			KFS_Data[1] = Get_XParam_INT(0)
			KFS_Data[2] = Get_XParam_INT(1)
			if KFS_Data[1] == 1 then
				MessageBox_Self_Text:SetText( "#{WHXCZL_091026_09}" );--H°i Thiên Tinh ThÕch
			elseif KFS_Data[1] == 2 then
				MessageBox_Self_Text:SetText( "#{WHXCZL_091026_10}" );--H°i Thiên Th¥n ThÕch
			end
			MessageBox_Self_DragTitle:SetText("");
			MessageBox_Self_UpdateRect();

			this:Show();
			MessageBox_Self_OK_Button:Show();
			MessageBox_Self_Cancel_Button:Show();
			return
		elseif (tonumber(arg0) == 20150309) then
			CancelLastOp(FrameInfoList.MESSAGE_AND_QUIT);
			g_FrameInfo = FrameInfoList.MESSAGE_AND_QUIT;

			local nKckType = Get_XParam_INT(0)
			if (1 == nKckType) then		--Phòng tr¥m mê 1 . 5 gi¶ ðáo
				MessageBox_Self_Text:SetText("#{CMXT_191210_05}")
			elseif (2 == nKckType) then		--Phòng tr¥m mê vãn 10 ði¬m ðáo
				MessageBox_Self_Text:SetText("#{CMXT_191210_11}")
			elseif (3 == nKckType) then	--GM công cø thích hÕ tuyªn nh¡c th¸
				MessageBox_Self_Text:SetText("#{YCTS_20200721_01}")
			elseif (4 == nKckType) then	--CTU công cø thích hÕ tuyªn nh¡c th¸
				MessageBox_Self_Text:SetText("#{CTU_20200916_01}")
			end

			MessageBox_Self_OK_Button:Show()
			MessageBox_Self_Cancel_Button:Hide()
			MessageBox_Self_UpdateRect()
			this:Show();
			return
		elseif tonumber(arg0) == 5426 then
			g_FrameInfo = FrameInfoList.CHANGE_NAME_RETOK;
			g_newName = Get_XParam_STR(0)
			MessageBox_Self_UpdateFrame()
			return
		elseif tonumber(arg0) == FrameInfoList.SERVER_CONTROL_EXT then
			CancelLastOp(FrameInfoList.SERVER_CONTROL_EXT);
			g_FrameInfo = FrameInfoList.SERVER_CONTROL_EXT;
			--Nhß quä hæu ð® nh¸ cá chïnh hình tham s¯, bi¬u minh hæu nhu yªu quan tâm ðích NPC
			if  Get_XParam_INT_Count() > 1  then
				local npcId = Get_XParam_INT(1);
				local ObjCaredID = DataPool : GetNPCIDByServerID(npcId);
				if ObjCaredID ~= -1 then
					this:CareObject(ObjCaredID, 1, "MsgBox");
				end
			end
		elseif (tonumber(arg0) == 89266601) then
			CancelLastOp(FrameInfoList.MESSAGE_MONTH_CARD);
			g_FrameInfo = FrameInfoList.MESSAGE_MONTH_CARD; 
			MessageBox_Self_Text:SetText("#{HJYK_201223_05}") 
			MessageBox_Self_DragTitle:SetText("#{HJYK_201223_47}");
			MessageBox_Self_OK_Button:Show()
			MessageBox_Self_Cancel_Button:Show()
			MessageBox_Self_UpdateRect()
			this:Show();
			return	
		elseif (tonumber(arg0) == 80811033) then
			CancelLastOp(FrameInfoList.HEROS_RETURNS_CONFIRM);
			g_FrameInfo = FrameInfoList.HEROS_RETURNS_CONFIRM; 
			local strMsg = Get_XParam_STR(0)
			g_MessageBoxSelf_Data[1] = Get_XParam_INT(0);
			MessageBox_Self_Text:SetText( strMsg ) 
			MessageBox_Self_DragTitle:SetText("#gFF0FA0");
			MessageBox_Self_OK_Button:Show()
			MessageBox_Self_Cancel_Button:Show()
			MessageBox_Self_UpdateRect()
			this:Show();
			return
		elseif tonumber(arg0) == 201812311 then
		    Title_LUA = Get_XParam_STR(0)
			MessageBox_Self_DragTitle:SetText(Title_LUA);
			MessageBox_Self_DragTitle:Show();
			MessageBox_Self_Text:SetText(Get_XParam_STR(1))
			LUA_CODE = Get_XParam_INT(0)
			if LUA_CODE_III == nil then
				LUA_CODE_III = 0
			end
			MessageBox_Self_UpdateRect()
			MessageBox_Self_OK_Button:Show()
			MessageBox_Self_Cancel_Button:Show()
			g_FrameInfo = FrameInfoList.SERVER_LUA
			this:Show()
		elseif (tonumber(arg0) == 807012 ) then--Di dân
			g_FrameInfo = FrameInfoList.CONFIRM_IMMIGRATION;
			ImmigArg0 = Get_XParam_INT(0)
			ImmigArg1 = Get_XParam_INT(1)
			ImmigArg2 = Get_XParam_INT(2)
			local targetName = Get_XParam_STR(0);
			local targetServerName = Get_XParam_STR(1)	;		
			local msg =ScriptGlobal_Format( "#{FWQYM_160531_240}", targetName,targetServerName)
			MessageBox_Self_Text:SetText(msg);
			MessageBox_Self_DragTitle:SetText("Phu thê di dân");
			MessageBox_Self_UpdateRect();
		elseif (tonumber(arg0) == 20160601 ) then--Hüy di dân

			g_FrameInfo = FrameInfoList.CONFIRM_CANCEL_IMMIGRATION;
			ImmigArg0  = Get_XParam_INT(0)
			ImmigArg1  = Get_XParam_INT(1)
			ImmigArg2  = Get_XParam_INT(2)
			local targetName = Get_XParam_STR(0)
			local targetServerName = Get_XParam_STR(1)			
			local msg =ScriptGlobal_Format( "#{FWQYM_160601_252}", targetName,targetServerName)
			MessageBox_Self_Text:SetText(msg);
			MessageBox_Self_DragTitle:SetText("Phu thê di dân");
			MessageBox_Self_UpdateRect();

		elseif (tonumber(arg0) == 892663) then--Di thñc - Sñ ki®n ði¬m danh Tân Xuân - Thiên Hï Xuân Hoa chiªn Giang H°
			CancelLastOp(FrameInfoList.HEXINCHUN_YBCONFIRM);
			g_FrameInfo = FrameInfoList.HEXINCHUN_YBCONFIRM; 
			g_HeXinChun_Data = Get_XParam_INT(0);
			local strMsg = Get_XParam_STR(0)
			MessageBox_Self_DragTitle:SetText("#{CJYJ_201222_03}");
			MessageBox_Self_Text:SetText( strMsg ) 
			MessageBox_Self_OK_Button:Show()
			MessageBox_Self_Cancel_Button:Show()
			MessageBox_Self_UpdateRect()
			this:Show();
			return

		--Niên yªn ±n hoÕt nguy®t khai yªn t¸ch - 2021 - by yuanpeilong
		elseif (tonumber(arg0) == 891176) then
			CancelLastOp(FrameInfoList.CONFIRM_KAIYANXI_DUIHUAN);
			g_FrameInfo = FrameInfoList.CONFIRM_KAIYANXI_DUIHUAN; 
			g_KaiYanXiDuiHuan_Data = Get_XParam_INT(1);
			local need_daibi = Get_XParam_INT(0)
			local strMsg = Get_XParam_STR(0)
			MessageBox_Self_DragTitle:SetText("#{KYX_20210715_04}");
			MessageBox_Self_Text:SetText( ScriptGlobal_Format("#{KYX_20210715_61}",need_daibi,strMsg) ) 
			MessageBox_Self_OK_Button:Show()
			MessageBox_Self_Cancel_Button:Show()
			MessageBox_Self_UpdateRect()
			this:Show();
			return	

		--//Kh·i ðµng trß¾c bän Thú h°n 2022 - ypl
		elseif (tonumber(arg0) == 893108) then
			CancelLastOp(FrameInfoList.CONFIRM_2022_PETYURE);
			g_FrameInfo = FrameInfoList.CONFIRM_2022_PETYURE; 
			g_2022PetYuRe_Data = Get_XParam_INT(0);
			MessageBox_Self_DragTitle:SetText("");	
			MessageBox_Self_Text:SetText( "#{YRJDE_20220309_41}" ) 
			MessageBox_Self_OK_Button:Show()
			MessageBox_Self_Cancel_Button:Show()
			MessageBox_Self_UpdateRect()
			this:Show();
			return			

		elseif tonumber(arg0) == 5020192 then
			CancelLastOp(-1)
			
			MessageBox_Self_Text:SetText("#{XSLDZ_180424_10}")
			MessageBox_Self_UpdateRect()
			MessageBox_Self_OK_Button:Show()
			MessageBox_Self_Cancel_Button:Show()
			g_FrameInfo = FrameInfoList.SONGLIAOWAR_REST_EXIT_CONFIRM
		elseif tonumber(arg0) == 88880005 then
			g_FrameInfo = FrameInfoList.WHWG_ACTIVE_CONFIRM
			Dart_Data = {}
			Dart_Data[1] = Get_XParam_INT(0)
			MessageBox_Self_WHWG_Active_Confirm()
			return
		elseif tonumber(arg0) == 99980101 then
			CancelLastOp(-1)
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1] = Get_XParam_INT(0) --BagIndex
			g_msgFrameVar[2] = Get_XParam_INT(1) --itemid
			g_msgFrameVar[3] = Get_XParam_INT(2) --ExteriorID
			g_msgFrameVar[4] = Get_XParam_INT(3) --oriTime
			g_msgFrameVar[5] = Get_XParam_INT(4) --addTime 
			MessageBox_Self_ExteriorRide_Confirm(0)
		elseif tonumber(arg0) == 99990101 then
			CancelLastOp(-1)
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1] = Get_XParam_INT(0) --BagIndex
			g_msgFrameVar[2] = Get_XParam_INT(1) --itemid
			g_msgFrameVar[3] = Get_XParam_INT(2) --ExteriorID
			g_msgFrameVar[4] = Get_XParam_INT(3) --oriTime
			g_msgFrameVar[5] = Get_XParam_INT(4) --addTime 
			MessageBox_Self_ExteriorRide_Confirm(1)
		elseif tonumber(arg0) == 80012713 then
			CancelLastOp(-1)
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1] = Get_XParam_INT(0) --targetId
			g_msgFrameVar[2] = Get_XParam_INT(1) --BagIndex
			g_msgFrameVar[3] = Get_XParam_INT(2) --			
			MessageBox_Self_PetSoulAddlife_Confirm()
		elseif tonumber(arg0) == 80012716 then
			CancelLastOp(-1)
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1] = Get_XParam_INT(0) --BagIndex
			g_msgFrameVar[2] = Get_XParam_INT(1) --
			g_msgFrameVar[3] = Get_XParam_INT(2) --
			g_msgFrameVar[4] = Get_XParam_INT(3) --
			MessageBox_Self_PetPetSoulSmash_ConfirmLevel()
		elseif tonumber(arg0) == 80012726 then
			CancelLastOp(-1)
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1] = Get_XParam_INT(0) --BagIndex
			g_msgFrameVar[2] = Get_XParam_INT(1) --
			g_msgFrameVar[3] = Get_XParam_INT(2) --
			g_msgFrameVar[4] = Get_XParam_INT(3) --
			MessageBox_Self_PetPetSoulSmash_ConfirmQual()
		elseif tonumber(arg0) == 80012717 then
			CancelLastOp(-1)
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1] = Get_XParam_INT(0) --BagIndex
			g_msgFrameVar[2] = Get_XParam_INT(1) --
			g_msgFrameVar[3] = Get_XParam_INT(2) --
			g_msgFrameVar[4] = Get_XParam_INT(3) --
			MessageBox_Self_PetPetSoulLevelDown_Confirm()
		elseif tonumber(arg0) == 20211201 then
			MessageBox_Self_DragTitle:SetText("#{CJDB_211122_18}");			--Tiêu ð« cài ð£t
			local index = Get_XParam_INT(0);
			local targetId = Get_XParam_INT(1);
			iteminfo = DataPool:TBSearch_Index_EQU("DBC_FESTIVAL_SHOP_ITEM",index+1)

			g_msgFrameVar[1] = tonumber(index+1)
			g_msgFrameVar[2] = tonumber(targetId)

			local nID = DataPool : GetNPCIDByServerID( targetId )
			this:CareObject(nID, 1, "MsgBox");
			
			MessageBox_Self_Text:SetText(ScriptGlobal_Format("#{CJDB_211122_19}",
				DataPool:LuaFnGetItemNameByTableIndex(iteminfo.nItemID),iteminfo.nPrice));
			CancelLastOp(FrameInfoList.CONFIRM_FESTIVAL_SHOP);
			g_FrameInfo = FrameInfoList.CONFIRM_FESTIVAL_SHOP
			MessageBox_Self_OK_Button:Show()
			MessageBox_Self_Cancel_Button:Show()			
			MessageBox_Self_UpdateRect();	
			this:Show();
			return 
		elseif tonumber(arg0) == 99990302 then
			CancelLastOp(-1)
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1] = Get_XParam_INT(0) --PossID
			MessageBox_Self_UnlockExteriorPoss_Confirm()
		elseif tonumber(arg0) == 99990401 then
			CancelLastOp(-1)
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1] = Get_XParam_INT(0) --BagIndex
			g_msgFrameVar[2] = Get_XParam_INT(1) --itemid
			g_msgFrameVar[3] = Get_XParam_INT(2) --ExteriorID
			g_msgFrameVar[4] = Get_XParam_INT(3) --oriTime
			g_msgFrameVar[5] = Get_XParam_INT(4) --addTime 
			MessageBox_Self_ExteriorWeapon_Confirm()
		elseif tonumber(arg0) == 89324501 then
			CancelLastOp(-1)
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1] = Get_XParam_INT(0) --Có phäi là nhi®m vø hôm nay không?
			MessageBox_Self_QixidakaAbandon_Confirm()
		elseif tonumber(arg0) == 89331301 then--Xác nh§n l¥n thÑ hai t× bö tân Sát tinh
			CancelLastOp(-1)
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1]  = Get_XParam_INT(0)
			g_FrameInfo = FrameInfoList.CONFIRM_SHAXINGGIVEUP 
			MessageBox_Self_Text:SetText("#{XSX_220705_109}");	--Nµi dung cài ð£t
			MessageBox_Self_DragTitle:SetText("")			
			MessageBox_Self_OK_Button:Show();
			MessageBox_Self_Cancel_Button:Show()
			MessageBox_Self_UpdateRect()
			this:Show()
		elseif tonumber(arg0) == 88816001 then--[ 2022 Q 3 ] Thiªt kª hoÕt ðµng thß¶ng tu¥n kéo tiêu - Xác nh§n v§n tiêu
			CancelLastOp(-1)
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1]  = Get_XParam_INT(0)
			g_msgFrameVar[2]  = Get_XParam_INT(1)
			g_msgFrameVar[3]  = Get_XParam_INT(2)
			g_FrameInfo = FrameInfoList.CONFIRM_GUARDCONFIRM
			MessageBox_Self_Text:SetText(Get_XParam_STR(0));	--Nµi dung cài ð£t
			MessageBox_Self_DragTitle:SetText("")			
			MessageBox_Self_OK_Button:Show();
			MessageBox_Self_Cancel_Button:Show()
			MessageBox_Self_UpdateRect()
			this:Show()
		elseif tonumber(arg0) == 89337901 then
			CancelLastOp(-1)
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1]  = Get_XParam_INT(0)
			g_msgFrameVar[2]  = Get_XParam_INT(1)
			g_msgFrameVar[3]  = Get_XParam_INT(2)
			g_msgFrameVar[4]  = Get_XParam_INT(3)
			g_msgFrameVar[5]  = Get_XParam_INT(4)

			g_FrameInfo = FrameInfoList.CONFIRM_ENTERDIGONG
			if g_msgFrameVar[1] == 1 then
				MessageBox_Self_Text:SetText( "#{MJXZ_210510_199}" );	--Nµi dung cài ð£t
			elseif g_msgFrameVar[1] == 2 then
				MessageBox_Self_Text:SetText( "#{MJXZ_210510_167}" );	--Nµi dung cài ð£t
			else
				return
			end
			MessageBox_Self_DragTitle:SetText("")
			
			MessageBox_Self_OK_Button:Show();
			MessageBox_Self_Cancel_Button:Show()
			MessageBox_Self_UpdateRect()
			this:Show()
		else
			return
		end
	elseif (event == "PACKAGE_ITEM_CHANGED") then
		if g_FrameInfo == FrameInfoList.DART_ADJUST then
			Dart_Data = {}
			this:Hide()
			return
		elseif g_FrameInfo == FrameInfoList.KFS_RESET_GROWRATE then
			KFS_Data = {}
			this:Hide()
			return
		else
			return
		end
	-- zchw fix Transfer bug
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= ObjCaredID) then
			return;
		end
		--Nªu khoäng cách v¾i NPC vßþt quá gi¾i hÕn ho£c NPC b¸ xóa, tñ ðµng ðóng
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			if ObjCaredID ~= -1 then
				this:CareObject(ObjCaredID, 0, "MsgBox");
			end
			this:Hide();
		end
	elseif( event == "DELETE_FRIEND" ) then
		g_currentList = tonumber(arg0);
		g_currentIndex = tonumber(arg1);
		CancelLastOp(FrameInfoList.DELETE_FRIEND_MESSAGE);
		g_FrameInfo = FrameInfoList.DELETE_FRIEND_MESSAGE;
	elseif( event == "CITY_CONFIRM" ) then
		g_CityData[1] = tonumber(arg0);
		g_CityData[2] = tonumber(arg1);
		g_CityData[3] = arg2;
		g_CityData[4] = arg3;
		g_CityData[5] = arg4;
		g_CityData[6] = arg5;
		g_CityData[7] = arg6;
		g_CityData[8] = arg7;
		CancelLastOp(FrameInfoList.CITY_CONFIRM);
		g_FrameInfo = FrameInfoList.CITY_CONFIRM;
	elseif( event == "MESSAGE_BOX" ) then
		MeesageBox_Init();
		return;
	elseif(event == "PLAYER_GIVE_ROSE")then
		g_RoseArg0 = arg0;
		g_RoseArg1 = arg1;
		g_RoseArg2 = arg2;
		g_RoseArg3 = arg3;
		g_RoseArg4 = arg4;
		if(g_RoseArg0==nil or g_RoseArg1 == nil )then
			return;
		end
		CancelLastOp(FrameInfoList.Player_Give_Rose);
		g_FrameInfo = FrameInfoList.Player_Give_Rose;
		MessageBox_Self_Text:SetText("#cFFF263 có mu¯n t£ng #c00ff0099 9 ðóa h°ng #cFFF263 cho #c00ff00 không? "..g_RoseArg0.."#cFFF263?");
		MessageBox_Self_UpdateRect();
		this:Show();
		return;
	elseif( event == "NEED_USE_CONFIRM_ITEM" ) then
		NeedUseConfirmItemData[1] = arg0; --Møc tiêu obj ID
		NeedUseConfirmItemData[2] = arg1; --T÷a ðµ x møc tiêu
		NeedUseConfirmItemData[3] = arg2; --T÷a ðµ y møc tiêu
		NeedUseConfirmItemData[4] = arg3; --Chï møc trong túi ð°
		NeedUseConfirmItemData[5] = arg4; --Chï møc trong bäng v§t ph¦m
		if(NeedUseConfirmItemData[1] == nil)then
			return;
		end

		local itemTableIdx = tonumber(NeedUseConfirmItemData[5]);
		--L¤y nµi dung hi¬n th¸
		local txt = MessageBox_GetNeedUseConfirmItemShowTxt( itemTableIdx );
		if (txt == nil) then
			return;
		end
		CancelLastOp(FrameInfoList.NEED_USE_CONFIRM_ITEM);
		g_FrameInfo = FrameInfoList.NEED_USE_CONFIRM_ITEM;
		MessageBox_Self_Text:SetText(txt);
		MessageBox_Self_DragTitle:SetText("#{QNG_XML_10}");
		MessageBox_Self_UpdateRect();
		this:Show();
		return;
	end

	if(event == "CLOSE_PS_CHANGETYPE_MSG" ) then
		if(this:IsVisible() and g_FrameInfo == FrameInfoList.PS_INFO_MODIFY_TYPE)then
			this:Hide();
		end
		return;
	end
	if(event == "CLOSE_STRENGTH_MSGBOX" ) then
		if(this:IsVisible()) then
			if g_FrameInfo == FrameInfoList.CONFIRM_STENGTH  then
				this:Hide();
			elseif g_FrameInfo == FrameInfoList.SERVER_CONTROL or g_FrameInfo == FrameInfoList.SERVER_CONTROL_EXT then
				this:Hide();
			end
		end
		return;
	end

	if(event == "CLOSE_RE_IDENTIFY_MSGBOX" ) then
		if(this:IsVisible()) then
			if g_FrameInfo == FrameInfoList.CONFIRM_RE_IDENTIFY  then
				this:Hide();
			end
		end
		return;
	end

	if(event == "CLOSE_KICK_MEMBER_MSGBOX" ) then
		if(this:IsVisible()) then
			if g_FrameInfo == FrameInfoList.KICK_MEMBER_MSGBOX  then
				this:Hide();
			end
		end
		return;
	end

	if(event == "CLOSE_SAFEBOX_CONFIRM" ) then
		if(this:IsVisible()) then
			if (g_FrameInfo == FrameInfoList.SAFEBOX_LOCK_CONFIRM or g_FrameInfo == FrameInfoList.SAFEBOX_UNLOCK_CONFIRM) then
				this:Hide();
			end
		end
		return;
	end


	if(event == "CLOSE_RECYCLESHOP_MSG" ) then
		if(this:IsVisible()) then

			if g_FrameInfo == FrameInfoList.RECYCLE_DEL_ITEM  then
				CancelLastOp(-1);
				this:Hide();
			elseif g_FrameInfo == FrameInfoList.OPEN_IS_SELL_TO_RECSHOP then
				CancelLastOp(-1);
				this:Hide();
			end
		end
		return;
	end

	if(event == "ENCHASE_CLOSE_MSGBOX" ) then
		if(this:IsVisible() and  g_FrameInfo == FrameInfoList.ENCHASE_CONFIRM) then
			CancelLastOp(-1);
			this:Hide();
		end
		return;
	end



	--add:lby 20080527 Xác nh§n 4 Khäm nÕm ENCHASE_FOUR_CONFIRM
	if(event == "ENCHASE_CLOSE_MSGBOX" ) then
		if(this:IsVisible() and  g_FrameInfo == FrameInfoList.ENCHASE_FOUR_CONFIRM) then
			CancelLastOp(-1);
			this:Hide();
		end
		return;
	end

	if(event == "CHAR_RANAME_CONFIRM" ) then
		g_arg_chrc = arg0;
		MessageBox_Self_DragTitle:SetText("#gFF0FA0 ð±i tên nhân v§t");
		MessageBox_Self_Text:SetText("Chú ý, các hÕ chï có mµt c½ hµi ð±i tên.#r Các hÕ xác nh§n mu¯n ð±i tên thành #G "..g_arg_chrc.."#cFFF263không?");
		CancelLastOp(FrameInfoList.CHAR_RANAME_CONFIRM);
		g_FrameInfo = FrameInfoList.CHAR_RANAME_CONFIRM
		MessageBox_Self_UpdateRect();
		this:Show();
		return;
	end

	if(event == "CITY_RANAME_CONFIRM" ) then
		g_arg_circ = arg0;
		MessageBox_Self_DragTitle:SetText("#gFF0FA0 ð±i tên bang hµi");
		MessageBox_Self_Text:SetText("Chú ý, các hÕ chï có mµt c½ hµi ð±i tên.#r Các hÕ xác nh§n mu¯n ð±i tên bang hµi thành #G"..g_arg_circ.."#cFFF263 không?");
		CancelLastOp(FrameInfoList.CITY_RANAME_CONFIRM);
		g_FrameInfo = FrameInfoList.CITY_RANAME_CONFIRM
		MessageBox_Self_UpdateRect();
		this:Show();
		return;
	end
	
	if ( event == "CLOSE_PETSOULADDLIFE_MSGBOX" ) then
		if(this:IsVisible() and  g_FrameInfo == FrameInfoList.PETSOUL_ADDLIFE_CONFIRM) then
			CancelLastOp(-1);
			this:Hide();
		end
		return
	end

	if(event == "GAMELOGIN_OPEN_COUNT_INPUT") then
		if(this:IsVisible()) then
			CancelLastOp(-1);
			this:Hide();
		end
		return;
	end

	if(event == "SAFEBOX_LOCK_CONFIRM") then
		CancelLastOp(FrameInfoList.SAFEBOX_LOCK_CONFIRM);
		g_FrameInfo = FrameInfoList.SAFEBOX_LOCK_CONFIRM;
		MessageBox_Self_DragTitle:SetText("#gFF0FA0 khóa két s¡t");
		MessageBox_Self_Text:SetText("#{YHBXX_20071220_10}");
		MessageBox_Self_UpdateRect();
		this:Show();
		return;
	end

	if(event == "SAFEBOX_UNLOCK_CONFIRM") then
		CancelLastOp(FrameInfoList.SAFEBOX_UNLOCK_CONFIRM);
		g_FrameInfo = FrameInfoList.SAFEBOX_UNLOCK_CONFIRM;
		MessageBox_Self_DragTitle:SetText("#gFF0FA0 m· khóa két s¡t");
		MessageBox_Self_Text:SetText("#{YHBXX_20071220_07}");
		MessageBox_Self_UpdateRect();
		this:Show();
		return;
	end

	if (event == "CONFIRM_SETPOS_TLZ") then
		local itemIdx = tonumber(arg0)
		local szSceneName = tostring(arg1);
		local iPosX = tonumber(arg2);
		local iPosZ = tonumber(arg3);

		CancelLastOp(FrameInfoList.TLZ_CONFIRM_SETPOS);
		g_FrameInfo = FrameInfoList.TLZ_CONFIRM_SETPOS;

		Client_ItemIndex = itemIdx

		if (szSceneName ~= "") then
			MessageBox_Self_Text:SetText("#{TLZ_081114_1}"..szSceneName.." "..iPosX.." "..iPosZ.." ".."#{TLZ_081114_2}")
			MessageBox_Self_UpdateRect();
			this:Show();
		else
			MessageBox_Self_OK_Clicked()
			this:Hide()
			return
		end

	end

	--CØa s± xác nh§n l¥n hai khi giäi tán ðµi ngû, add by WTT 20090212
	if (event == "OPNE_DISMISS_TEAM_MSGBOX")	then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0 giäi tán ðµi ngû");			--Tiêu ð« cài ð£t
		MessageBox_Self_Text:SetText( "#{TeamDismiss_090912_1}" );	--Nµi dung cài ð£t
		CancelLastOp(FrameInfoList.DISMISS_TEAM);
		g_FrameInfo = FrameInfoList.DISMISS_TEAM;
		MessageBox_Self_UpdateRect();																--Khôi phøc kích thß¾c cØa s± v« kích thß¾c ban ð¥u
		this:Show();
		return;
	end

	if ( event == "TRUST_FRIEND_OPEN_DEL_CHECK" ) then
		MessageBox_Self_DragTitle:SetText("#{XRHB_09515_14}");													--Tiêu ð« cài ð£t
		MessageBox_Self_Text:SetText( "#{XRHB_09515_15}"..arg1.."#{XRHB_09515_16}");	--Nµi dung cài ð£t
		CancelLastOp(FrameInfoList.TRUST_FRIEND);
		g_FrameInfo = FrameInfoList.TRUST_FRIEND;
		MessageBox_Self_UpdateRect();																--Khôi phøc kích thß¾c cØa s± v« kích thß¾c ban ð¥u
		this:Show();
		g_currentIndex = tonumber( arg0 );
		return;
	end


	if ( event == "UNINSTALL_CHAT_FACE_CONFIRM" ) then
		MessageBox_Self_DragTitle:SetText("#{BQB_XML_10}");													--Tiêu ð« cài ð£t
		g_currentIndex = tonumber( arg0 );
		local faceID , faceValidDate , faceCount = DataPool:GetRMB_FaceInfo(g_currentIndex )
		local faceName = DataPool:GetRMB_FaceName(faceID)
		MessageBox_Self_Text:SetText( "#{BQB_091026_8}"..tostring(faceName).."#{BQB_091026_9}"); --Ngài có xác nh§n mu¯n gÞ bö gói bi¬u cäm &U không?
		g_FrameInfo = FrameInfoList.UNINSTALL_CHAT_FACE;
		MessageBox_Self_UpdateRect();																--Khôi phøc kích thß¾c cØa s± v« kích thß¾c ban ð¥u
		this:Show();
		return;
	end

	if ( event == "TEAMBOARD_OPEN_DEL_CHECK" ) then
		g_TeamBoardWindow = tonumber(arg0);
		MessageBox_Self_DragTitle:SetText("#{ZDPT_XML_24}");													--Tiêu ð« cài ð£t
		MessageBox_Self_Text:SetText( "#{ZDPT_XML_25}");	--Nµi dung cài ð£t
		g_FrameInfo = FrameInfoList.TEAMBOARD_OPEN_DEL_CHECK;
		MessageBox_Self_UpdateRect();																--Khôi phøc kích thß¾c cØa s± v« kích thß¾c ban ð¥u
		this:Show();
		return;
	end

	if ( event == "SUCCEED_EXCHANGE_CLOSE" ) then	--for TT:70792
		if(this:IsVisible() and  g_FrameInfo == FrameInfoList.PET_FREE_CONFIRM) then
			CancelLastOp(-1);
			this:Hide();
		end
		return;
	end

	if(event == "CHANGE_NAME_CONFIRM" ) then
		ObjCaredID = tonumber(arg2);
		if ObjCaredID ~= -1 then
			--B¡t ð¥u quan tâm NPC,
			this:CareObject(ObjCaredID, 1, "MsgBox");
		end

		g_arg_chrc = arg0;
		MessageBox_Self_DragTitle:SetText("#{GMT_20100811_3}"); --#gFF0FA0 ð±i tên nhân v§t
		local textStr = string.format("#{GMT_20100811_19}%s#{GMT_20100811_20}",g_arg_chrc)
		MessageBox_Self_Text:SetText(textStr);
		CancelLastOp(FrameInfoList.CHANGE_NAME_CONFIRM);
		g_FrameInfo = FrameInfoList.CHANGE_NAME_CONFIRM
		MessageBox_Self_UpdateRect();
		this:Show();
		return;
	end

	if(event =="YIGUI_OPEN") then
		if (g_FrameInfo == FrameInfoList.SERVER_CONTROL) and  (Server_Script_ID == 162)  then
			this:Hide();
		end
		return;
	end

	
	if (event == "SPRINGFESTIVAL_SHOP_CONFIRM") then
		MessageBox_Self_DragTitle:SetText("#{CJDB_211122_18}");			--Tiêu ð« cài ð£t
		local name = tostring( arg0 );
		local prize = tonumber(arg1)
		g_msgFrameVar[1] = tonumber(arg2)
		MessageBox_Self_Text:SetText(ScriptGlobal_Format("#{CJDB_211122_19}",name,prize));
		CancelLastOp(FrameInfoList.CONFIRM_FESTIVAL_SHOP);
		g_FrameInfo = FrameInfoList.CONFIRM_FESTIVAL_SHOP
		MessageBox_Self_UpdateRect();	
		this:Show();
		return 
	end

	if event == "EXTERIOR_FASHION_CONFIRM" then
		if tonumber(arg0) == 1 or tonumber(arg0) == 2 then
			--Lßu t¤t cä
			CancelLastOp(FrameInfoList.CONFIRM_EXTERIOR_FASHION001);
			g_FrameInfo = FrameInfoList.CONFIRM_EXTERIOR_FASHION001
			
			MessageBox_Self_Text:SetText("#{WGJM_210104_34}")
			MessageBox_Self_OK_Button:Show();
			MessageBox_Self_Cancel_Button:Show();
			MessageBox_Self_UpdateRect()
			this:Show()
		end	
		if tonumber(arg0) == 1000 then
			CancelLastOp(FrameInfoList.CONFIRM_EXTERIOR_FASHION002);
			g_FrameInfo = FrameInfoList.CONFIRM_EXTERIOR_FASHION002
			g_msgFrameVar[1]  = tonumber(arg1)
			g_msgFrameVar[2]  = tonumber(arg2)
			g_msgFrameVar[3]  = tonumber(arg3)
			g_msgFrameVar[4]  = tonumber(arg4)
			
			MessageBox_Self_Text:SetText("#{WGJM_210104_26}")
			MessageBox_Self_OK_Button:Show();
			MessageBox_Self_Cancel_Button:Show();
			MessageBox_Self_UpdateRect()
			this:Show()
		end
	end
	 

	if event == "ACT_QTE_SIGNIN_CONFIRM" then
		MessageBox_Self_QTESignInClose_Confirm()
	end
	
	if(MessageBox_Self_OnEventEx(event) > 0) then
		MessageBox_Self_UpdateFrame();
	end

end

function MeesageBox_Init()
	strMessageString = tostring( arg0 );
	strMessageData	= tostring( arg1 );
	strMessageArgs = tostring(arg2);
	strMessageType	= tostring(arg3);
	strMessageArgs_2 = tostring(arg4)
	CancelLastOp(FrameInfoList.EQUIP_ITEM);
	g_FrameInfo = FrameInfoList.EQUIP_ITEM;
	
	if strMessageData == "YiGuiDressBind" then     --Tü qu¥n áo c¥n NPC quan tâm
		ObjCaredID = tonumber(strMessageArgs_2)
		if ObjCaredID ~= -1 then
			--B¡t ð¥u quan tâm NPC,
			this:CareObject(ObjCaredID, 1, "MsgBox")
		end
	end
	
	MessageBox_Update();
end

function MessageBox_Update()
	this:Show();
	MessageBox_Self_OK_Button:Hide();
	MessageBox_Self_Cancel_Button:Hide();
	MessageBox_Self_Text:SetText( strMessageString );
	MessageBox_Self_DragTitle:SetText("#gFF0FA0#gFF0FA0Xác nh§n")
	if( strMessageType == "Normal" ) then
		MessageBox_Self_OK_Button:Show();
		MessageBox_Self_Cancel_Button:Show();
	elseif( strMessageType == "OK" ) then
		MessageBox_Self_OK_Button:Show();
	elseif( strMessageType == "Cancel" ) then
		MessageBox_Self_Cancel_Button:Show();
	elseif( strMessageType == "NoButton" ) then
	elseif( strMessageType == "Hide" ) then
		this:Hide();
	end
	MessageBox_Self_UpdateRect();
end
function MessageBox_Self_City_UpdateFrame()
	--AxTrace(0,0,"MessageBox_Self_City_UpdateFrame:"..tostring(g_CityData[1]));
	--Thông tin xác nh§n hüy xây dñng công trình hi®n tÕi
	if(g_CityData[1] == 0) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0 hüy xây dñng hi®n tÕi");
		local szName, bLevel, bId = City:GetCityManageInfo("CurBuilding");
		local szExist = City:GetBuildingInfo(bId, "exist");
		if(tonumber(szExist) > 0) then szExist = "Thång c¤p"; else szExist = "Xây dñng"; end
		local szCurPro = tostring(City:GetCityManageInfo("CurProgress"));
		local szAttr = (City:GetBuildingInfo(bId, "condattrname"));

		local msg = "B±n bang hi®n ðang "..szExist..szName.."trong, ðã hoàn thành tiªn ðµ "..szCurPro..". Sau khi kªt thúc,";
		msg = msg..szExist.."s¨ th¤t bÕi, toàn bµ tiªn ðµ s¨ v« 0 , không hoàn trä b¤t kÏ bang tß và "..szAttr..", các hÕ xác ð¸nh mu¯n kªt thúc hi®n tÕi";
		msg = msg..szExist.."không?";
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	--Thông tin xác nh§n xin c¤p lãnh ð¸a
	elseif(g_CityData[1] == 1) then
		local szPortName = City:GetPortInfo(g_CityData[2], "Name");
		MessageBox_Self_DragTitle:SetText("#gFF0FA0 xin lãnh ð¸a");
		--Các hÕ xác ð¸nh mu¯n xin lãnh ð¸a 'BB' t÷a lÕc tÕi AA? Hành ðµng này s¨ tiêu hao 1000 Vàng.
		local msg = "#cFFF263Các hÕ ð°ng ý ch÷n #cFE7E82"..tostring(szPortName).."#cFFF263 chi #H"..g_CityData[3].."#cFFF263";
		msg = msg.."Lãnh ð¸a sao? Hành vi này c¥n tiêu hao 1000 #- 14 ho£c mµt l®nh bài xây thành.";
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	--Xây dñng ho£c nâng c¤p công trình
	elseif(g_CityData[1] == 2 or g_CityData[1] == 3) then
		local szName, bLevel, bId = City:GetCityManageInfo("CurBuilding");
		if(bLevel == -1 or bId == -1) then
			local szExist = "";
			if(g_CityData[1] == 2) then
				MessageBox_Self_DragTitle:SetText("#gFF0FA0 xây dñng kiªn trúc m¾i");
				szExist = "Xây dñng";
			else
				MessageBox_Self_DragTitle:SetText("#gFF0FA0 nâng c¤p kiªn trúc");
				szExist = "Thång c¤p";
			end

			local szName = (City:GetBuildingInfo(g_CityData[2], "name"));
			--Ði«u ki®n xây dñng
			local cd = {City:GetBuildingInfo(g_CityData[2], "condition")};
			--0 .BÕc
			local money = cd[1];
			local txt = "";
			if(0 ~= tonumber(money)) then
				txt = txt.."#{_MONEY"..tostring(money).."}";
			else
				txt = txt.."0#-02";
			end
			money = txt;
			--1 . Giá tr¸ tiêu hao
			local szAttr = (City:GetBuildingInfo(g_CityData[2], "condattrname"));
			local szAttrVal = tostring(cd[4]);
			--2 . S¯ lßþng nhi®m vø
			local mn = tostring(cd[2]);

			local msg = szExist..szName.."C¥n bang hµi tß kim "..money..", tiêu hao "..szAttr..szAttrVal;
			msg = msg.."ði¬m, ð°ng th¶i phát nhi®m vø "..mn.." cái, các hÕ có ch¡c không?";
			MessageBox_Self_Text:SetText(msg);
			MessageBox_Self_UpdateRect();
			this:Show();
		else
			City:DoConfirm(0);	--Thông tin xác nh§n hüy bö công trình hi®n tÕi
		end
	--Giäm c¤p ho£c phá hüy công trình
	elseif(g_CityData[1] == 4 or g_CityData[1] == 5) then
		local szExist = "";
		if(g_CityData[1] == 4) then
			MessageBox_Self_DragTitle:SetText("#gFF0FA0 hÕ c¤p kiªn trúc");
			szExist = "Giáng c¤p";
		else
			MessageBox_Self_DragTitle:SetText("#gFF0FA0 phá hüy kiªn trúc");
			szExist = "Phá hüy";
		end

		local szName = (City:GetBuildingInfo(g_CityData[2], "name"));
		local szPreAttr = "";
		_,szPreAttr = City:GetBuildingInfo(g_CityData[2], "condattrname");
		local msg = szExist..szName.."S¨ làm giäm chÑc nång và tác døng cüa công trình, ð°ng th¶i không hoàn trä b¤t kÏ bang hµi tß kim nào";
		msg = msg..szPreAttr..", các hÕ có ch¡c mu¯n làm nhß v§y không?";
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	--Chïnh sØa sáu tÖ l® xu hß¾ng phát tri¬n thành ph¯
	elseif(g_CityData[1] == 6) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0 thay ð±i hß¾ng phát tri¬n");
		local msg = "SØa ð±i phß½ng hß¾ng phát tri¬n s¨ tiêu hao bang hµi tß kim 50 #- 02 , các hÕ có ch¡c mu¯n làm nhß v§y không?"
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	--Xác nh§n hüy nghiên cÑu
	elseif(g_CityData[1] == 7) then
		local rName, _, rIdx = City:GetResearchInfo("CurResearch");
		local szCurPro = tostring(City:GetResearchInfo("ResearchProcess"));

		MessageBox_Self_DragTitle:SetText("#gFF0FA0 ch¤m dÑt nghiên cÑu");
		local msg = "Bän bang hi®n ðang nghiên cÑu "..rName.."trong, ðã hoàn thành tiªn ðµ "..szCurPro..". Sau khi kªt thúc,";
		msg = msg.."Nghiên cÑu s¨ th¤t bÕi, m÷i tiªn ðµ s¨ tr· v« 0 , không hoàn trä b¤t kÏ bang hµi tß kim và thuµc tính ði¬m nào, các hÕ có ch¡c mu¯n ch¤m dÑt nghiên cÑu hi®n tÕi không?";
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	--Xác nh§n b¡t ð¥u nghiên cÑu
	elseif(g_CityData[1] == 8) then
		local rName = City:GetResearchInfo("CurResearch");
		if("" == rName) then
			local bIdx = tonumber(g_CityData[2]);
			local rIdx = tonumber(g_CityData[3]);
			MessageBox_Self_DragTitle:SetText("#gFF0FA0 nghiên cÑu ph¯i phß½ng");
			local szResearchName = City:GetResearchInfo("ResearchName", bIdx, rIdx);
			--Ði«u ki®n xây dñng
			local cd = {City:GetResearchInfo("ResearchCondition", bIdx, rIdx)};
			--0 .BÕc
			local money = cd[1];
			local txt = "";
			if(0 ~= tonumber(money)) then
				txt = txt.."#{_MONEY"..tostring(money).."}";
			else
				txt = txt.."0#-02";
			end
			money = txt;
			--1 . Giá tr¸ yêu c¥u
			local szAttr = City:GetResearchInfo("RCAttrName", bIdx, rIdx);
			local szAttrVal = tostring(cd[4]);
			--2 . S¯ lßþng nhi®m vø
			local mn = tostring(cd[2]);
			local msg = "Nghiên cÑu "..szResearchName.."C¥n bang hµi tß kim "..money..", tiêu hao";
			msg = msg..szAttr..szAttrVal..", ð°ng th¶i phát b¯ nhi®m vø "..mn.." cái, các hÕ có ch¡c không?";
			MessageBox_Self_Text:SetText(msg);
			MessageBox_Self_UpdateRect();
			this:Show();
		else
			City:DoConfirm(7);	--Xác nh§n hüy nghiên cÑu hi®n tÕi
		end
	--Xác nh§n tÕo tuyªn thß½ng mÕi
	elseif(g_CityData[1] == 9) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0TÕo tuyªn thß½ng mÕi");
		local msg = "Thao tác này v¾i mã là "..tostring(g_CityData[2]).." cüa bang hµi kiªn l§p thß½ng tuyªn, chï khi song phß½ng h² kiªn thß½ng tuyªn, thß½ng tuyªn m¾i có hi®u lñc, các hÕ xác ð¸nh mu¯n kiªn l§p?";
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	--Xác nh§n hüy tuyªn thß½ng mÕi
	elseif(g_CityData[1] == 10) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Hüy bö tuyªn thß½ng mÕi");
		local dt = {City:GetCityRoadInfo("RoadDetail", g_CityData[2])};
		local msg = "";
		if(dt[4]) then
			msg = "Thao tác này s¨ khiªn cho b±n bang và ð¯i phß½ng bang hµi thß½ng nghi®p hành vi ð½n phß½ng ch¤m dÑt, các hÕ xác ð¸nh mu¯n tiªp tøc thao tác?";
		else
			msg = "Thao tác này s¨ khiªn cho b±n bang và ð¯i phß½ng bang hµi không còn có khä nång h² kiªn thß½ng tuyªn, các hÕ xác ð¸nh mu¯n tiªp tøc thao tác?";
		end
		MessageBox_Self_Text:SetText(msg);
		MessageBox_Self_UpdateRect();
		this:Show();
	end
end

function MessageBox_Self_City_OK_Clicked()
	if(g_CityData[1] == 0) then
		local nBuildingId;
		_,_,nBuildingId = City:GetCityManageInfo("CurBuilding");
		City:DoBuilding(nBuildingId, "cancelup");
	elseif(g_CityData[1] == 1) then
		City:CreateCity(g_CityData[2],g_CityData[3]);
	elseif(g_CityData[1] == 2) then
		City:DoBuilding(g_CityData[2], "create");
	elseif(g_CityData[1] == 3) then
		City:DoBuilding(g_CityData[2], "up");
	elseif(g_CityData[1] == 4) then
		City:DoBuilding(g_CityData[2], "down");
	elseif(g_CityData[1] == 5) then
		City:DoBuilding(g_CityData[2], "destory");
	elseif(g_CityData[1] == 6) then
		local k;
		local valTab = {};
		for k = 2, 8 do
			valTab[k-1] = tonumber(g_CityData[k]);
		end
		City:FixCityTrend(
												valTab[1],valTab[2],valTab[3],valTab[4],
												valTab[5],valTab[6],valTab[7],valTab[8]
										 );
	elseif(g_CityData[1] == 7) then
		local rName, bIdx, rIdx = City:GetResearchInfo("CurResearch");
		City:DoResearch(bIdx, rIdx, "cancelresearch");
	elseif(g_CityData[1] == 8) then
		City:DoResearch(tonumber(g_CityData[2]), tonumber(g_CityData[3]), "research");
	elseif(g_CityData[1] == 9) then
		City:DoCityRoad("create", g_CityData[2]);
	elseif(g_CityData[1] == 10) then
		City:DoCityRoad("cancel", g_CityData[2]);
	end
	g_CityData = {};
end

function MessageBox_Self_City_Cancel_Clicked()
	g_CityData = {};
end


--===============================================
-- UpdateFrame
--===============================================
function MessageBox_Self_UpdateFrameEx()

	if( g_FrameInfo==FrameInfoList.SAVE_STALL_INFO) then

		MessageBox_Self_DragTitle:SetText("#gFF0FA0Lßu thiªt l§p gian hàng");
		local szInfo;
		szInfo = "#{INTERFACE_XML_681}";
		MessageBox_Self_Text:SetText(szInfo);
		this:Show();
	-- add by zchw
	elseif (g_FrameInfo == FrameInfoList.CONFIRM_REMOVE_STALL) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Thu qu¥y");
		local szInfo;
		szInfo = "Các hÕ quä thñc mu¯n thu quán sao?";
		MessageBox_Self_Text:SetText(szInfo);
		this:Show();
	-- zchw for pet procreate
	elseif (g_FrameInfo == FrameInfoList.PET_PROCREATE_PROMPT) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Chú ý");
		MessageBox_Self_Text:SetText("#{PET_FANZHI_20080313_01}");
		this:Show();
	--Th¤t T¸ch C¥u Ô Thß¾c
	elseif (g_FrameInfo == FrameInfoList.CONFIRM_QIXI_QUEQIANG) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Chú ý");
		MessageBox_Self_Text:SetText("#{QXWH_20210616_69}");
		this:Show();
	elseif(g_FrameInfo == FrameInfoList.YUANBAO_BUY_ITEM) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Mua v§t ph¦m");
		local szInfo;
		if ( g_CurUint == g_CurUintType.YuanBao ) then
			szInfo = "Mua "..g_CityData[3].." C¥n tiêu t¯n "..tostring(g_CityData[2]).." Nguyên bäo, các hÕ xác nh§n không?";
		elseif ( g_CurUint == g_CurUintType.Bind ) then
			szInfo = "#{BDYB_090720_01}"..g_CityData[3].."#{BDYB_090720_02}"..tostring(g_CityData[2]).."#{BDYB_090720_03}";
		end
		MessageBox_Self_Text:SetText(szInfo);
		this:Show();
		
	elseif(g_FrameInfo == FrameInfoList.RONGYU_BUY_ITEM) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Mua v§t ph¦m");
		local szInfo;
			szInfo = "Mua "..g_CityData[3].." C¥n tiêu t¯n "..tostring(g_CityData[2]).." Ði¬m danh v÷ng, các hÕ xác nh§n không?";
		MessageBox_Self_Text:SetText(szInfo);
		this:Show();
	elseif(g_FrameInfo == FrameInfoList.COMMISION_BUY) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Mua v§t ph¦m");
		local szInfo;
		szInfo = "Mua "..CommisionBuyData[1].." C¥n tiêu t¯n "..CommisionBuyData[2].." , các hÕ xác nh§n sao?";
		MessageBox_Self_Text:SetText(szInfo);
		this:Show();

	end

end

--===============================================
-- UpdateTitle
--===============================================
function UpdateTitle()
    --B·i vì trong hàm Message Box_Self_Update Frame, 'upvalue' quá täi nghiêm tr÷ng, ðã thêm hàm này ð¬ thay ð±i tiêu ð« msgbox
    if ( PVPFLAG.FREEFORALL == g_FrameInfo ) then
        MessageBox_Self_DragTitle:SetText("#gFF0FA0Ð±i chª ðµ PK");
    elseif ( PVPFLAG.FREEFORTEAM == g_FrameInfo ) then
        MessageBox_Self_DragTitle:SetText("#gFF0FA0Ð±i chª ðµ PK");
    elseif ( PVPFLAG.FREEFORGUILD == g_FrameInfo ) then
        MessageBox_Self_DragTitle:SetText("#gFF0FA0Ð±i chª ðµ PK");
    elseif ( PVPFLAG.MAKESUREPVPCHALLENGE == g_FrameInfo ) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Xác nh§n tuyên chiªn");
	elseif g_FrameInfo == FrameInfoList.SONGLIAOWAR_REST_EXIT_CONFIRM then
		MessageBox_Self_DragTitle:SetText("#{XSLDZ_180521_338}")
	elseif ( FrameInfoList.SERVER_LUA == g_FrameInfo ) then
	    MessageBox_Self_DragTitle:SetText("#gFF0FA0"..Title_LUA);
	end
	MessageBox_Self_UpdateRect();

end

--===============================================
-- UpdateFrame
--===============================================
function MessageBox_Self_UpdateFrame()

	MessageBox_Self_DragTitle:SetText("#gFF0FA0");
	UpdateTitle()

	if g_FrameInfo == FrameInfoList.GEM_COMBINED_CONFIRM then
		this : Show()
		MessageBox_Self_Text : SetText( GemCombinedData[7] )
		MessageBox_Self_UpdateRect();
		return
	end

	if(g_FrameInfo == FrameInfoList.STALL_RENT_FRAME) then
		--Phí nh¡c nh·
		local nPosTax = StallSale:GetPosTax();
		local nTradeTax = StallSale:GetTradeTax();

		local nGoldCoin;
		local nSilverCoin;
		local nCopperCoin;

		nGoldCoin, nSilverCoin, nCopperCoin = Bank:TransformCoin(nPosTax);

		local szMoneyPosTax = "";
		if(nGoldCoin ~= 0)   then
		 	szMoneyPosTax = tostring(nGoldCoin) .. "#-14";
		end
		if(nSilverCoin ~= 0)   then
		 	szMoneyPosTax = szMoneyPosTax .. tostring(nSilverCoin) .. "#-15";
		end
		if(nCopperCoin ~= 0)   then
			szMoneyPosTax = szMoneyPosTax .. tostring(nCopperCoin) .. "#-16";
		end

		local nCoinType = StallSale:GetStallType()
		if (nCoinType == 1) then --SÕp Nguyên bäo
			local szInfo = "#{YBBT_081031_1}".. szMoneyPosTax .."#{YBBT_081031_2}1#{YBBT_081031_3}";
			MessageBox_Self_Text:SetText(szInfo);
		else
			local szInfo = "#{YBBT_081031_4}".. szMoneyPosTax .."#{YBBT_081031_5}".. tostring(nTradeTax) .."#{YBBT_081031_6}";
			MessageBox_Self_Text:SetText(szInfo);
		end
	elseif ( FrameInfoList.SERVER_LUA == g_FrameInfo ) then
	    MessageBox_Self_DragTitle:SetText("#gFF0FA0"..Title_LUA);
	elseif(g_FrameInfo == FrameInfoList.DISCARD_ITEM_FRAME) then
		--Thông báo giäi phong töa
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Hüy v§t ph¦m");
		local szStr = "Các hÕ ð°ng ý hüy ".. argDISCARD_ITEM_FRAME0 .."?"
		MessageBox_Self_Text:SetText(szStr);
		
	elseif(g_FrameInfo == FrameInfoList.DISCARD_QUAL8ITEM_FRAME) then
		--Thông báo giäi phong töa
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Hüy v§t ph¦m");
		MessageBox_Self_Text:SetText(ScriptGlobal_Format("#{BXZBQR_210623_02}",g_msgFrameVar[1]))
	elseif (g_FrameInfo == FrameInfoList.INFANT_HERO_CHOICE_CONFIRM ) then
		MessageBox_Self_DragTitle:SetText("#{YXPY_20131118_15}");
	elseif(g_FrameInfo == FrameInfoList.CANNT_DISCARD_ITEM) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Hüy v§t ph¦m");
		local szStr = argCANNT_DISCARD_ITEM0.."V§t ph¦m nhi®m vø không th¬ hüy";
		MessageBox_Self_Text:SetText(szStr);

	elseif(g_FrameInfo == FrameInfoList.LOCK_ITEM_CONFIRM_FRAME) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Khóa");
		local szStr = "".."#cff0000Chú ý!#r#YÐ¬ bäo v® tài sän cüa các hÕ, Khi v§t ph¦m ho£c trân thú ðßþc khóa thành công, M· khóa lÕi c¥n ch¶ ðþi#G 3 ngày#Y, Các hÕ xác ð¸nh tiªp tøc khóa chÑ??";
		MessageBox_Self_Text:SetText(szStr);

	elseif(g_FrameInfo == FrameInfoList.FRAME_AFFIRM_SHOW) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0T× bö nhi®m vø");
		if Quest_Number==888767 then
			MessageBox_Self_Text:SetText("#{GEHJ_211015_22}");
		elseif Quest_Number==888779 then
			MessageBox_Self_Text:SetText("#{CCYXN_20211202_27}");
		elseif Quest_Number==893122 then
			local curDay = tonumber(DataPool:GetServerDayTime());
			if DataPool:GetPlayerMission_DataRound(710) == curDay then
				MessageBox_Self_Text:SetText("#{FYH_220407_52}");
		else
				MessageBox_Self_Text:SetText("#{FYH_220407_120}");
			end
		elseif Quest_Number==893186 or Quest_Number==893187 or Quest_Number==893188 or Quest_Number==893189 then
			MessageBox_Self_Text:SetText("#{ZQSS_220429_7}");
		elseif Quest_Number==893196 or Quest_Number==893197 or Quest_Number==893198 or Quest_Number==893199 then
			MessageBox_Self_Text:SetText("#{XZDZ_220428_7}");
		elseif Quest_Number==893206 or Quest_Number==893207 or Quest_Number==893208 or Quest_Number==893209 then
			MessageBox_Self_Text:SetText("#{LNQZ_220429_7}");
		elseif Quest_Number==893176 then
			MessageBox_Self_Text:SetText("#{XRDK_220428_167}");
		elseif Quest_Number==893177 then
			MessageBox_Self_Text:SetText("#{XRDK_220428_227}");
		elseif Quest_Number==893178 then
			MessageBox_Self_Text:SetText("#{XRDK_220428_228}");
		elseif Quest_Number==893179 then
			MessageBox_Self_Text:SetText("#{XRDK_220428_229}");
		elseif Quest_Number==893180 then
			MessageBox_Self_Text:SetText("#{XRDK_220428_230}");
		elseif Quest_Number==893181 then
			MessageBox_Self_Text:SetText("#{XRDK_220428_231}");
		elseif Quest_Number==893359 then
			MessageBox_Self_Text:SetText("#{ZNXY_220624_41}");
		elseif Quest_Number==893302 then
			MessageBox_Self_Text:SetText("#{ZNSC_220624_50}");
		else
			local szStr = "#cFFF263Hüy nhi®m vø: #R"..argFRAME_AFFIRM_SHOW0.."#cFFF263phäi không?";
			MessageBox_Self_Text:SetText(szStr);
		end
	elseif(g_FrameInfo == FrameInfoList.GUILD_CREATE_CONFIRM) then
		--Bang hµi thành l§p c¥n xác nh§n cüa ngß¶i ch½i
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Bang hµi thành l§p");
		local szStr = "Các hÕ xác nh§n thành l§p " .. argCREATE_CONFIRM0 .. " Bang hµi";
		MessageBox_Self_Text:SetText(szStr);
	elseif(g_FrameInfo == FrameInfoList.GUILD_DESTORY_CONFIRM) then
	  MessageBox_Self_DragTitle:SetText("#gFF0FA0Bang hµi giäi tán");
		local szStr = "Xóa " .. argDESTORY_CONFIRM0 .. " Bang hµi";
		MessageBox_Self_Text:SetText(szStr);
	elseif(g_FrameInfo == FrameInfoList.GUILD_DIS_FIRSTMAN) then
	  MessageBox_Self_DragTitle:SetText("#gFF0FA0#{BHCR_xml_XX(04)}");
		local szStr = "Các hÕ xác ð¸nh mu¯n hüy bö ngß¶i th×a kª thÑ nh¤t?";
		MessageBox_Self_Text:SetText(szStr);
	elseif(g_FrameInfo == FrameInfoList.GUILD_QUIT_CONFIRM) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Bang hµi rút lui");
		local szStr = "R¶i " .. argQUIT_CONFIRM0 .. " Bang hµi";
		MessageBox_Self_Text:SetText(szStr);
	elseif(g_FrameInfo == FrameInfoList.GUILD_LEAGUE_QUIT_CONFIRM) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Ð°ng minh r¶i khöi");
		local szStr = "R¶i " .. argQUIT_LEAGUE_CONFIRM0 .. " Ð°ng minh";
		MessageBox_Self_Text:SetText(szStr);
	elseif(g_FrameInfo == FrameInfoList.GUILD_LEAGUE_CREATE_CONFIRM) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Ð°ng minh sáng l§p");
		local szStr = "#{TM_20080331_09}#{_EXCHG1000000}#{TM_20080331_02}";
		MessageBox_Self_Text:SetText(szStr);
	elseif(g_FrameInfo == FrameInfoList.NET_CLOSE_MESSAGE) then
		MessageBox_Self_Text:SetText(argNET_CLOSE0);
	elseif(g_FrameInfo == FrameInfoList.PET_FREE_CONFIRM) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Trân thú Phóng sinh");
		local petname = Pet:GetPetList_Appoint(Pet_Number) ;
		local strname, pettype = Pet:GetName(Pet_Number);
		local szStr = "Có xác nh§n phóng sinh không ["..petname.."]("..pettype..")?" ;
		MessageBox_Self_Text:SetText(szStr);

	elseif(g_FrameInfo == FrameInfoList.PS_RENAME_MESSAGE)  then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0SØa tên ti®m");
		--S¯ bÕc ð±i tên cØa hàng ngß¶i ch½i
		local nGoldCoin;
		local nSilverCoin;
		local nCopperCoin;

		nGoldCoin, nSilverCoin, nCopperCoin = Bank:TransformCoin(g_nData);

		local szMoney = "";
		if(nGoldCoin ~= 0)   then
		 	szMoney = tostring(nGoldCoin) .. "#-02";
		end
		if(nSilverCoin ~= 0)   then
		 	szMoney = szMoney .. tostring(nSilverCoin) .. "#-03";
		end
		if(nCopperCoin ~= 0)   then
			szMoney = szMoney .. tostring(nCopperCoin) .. "#-04";
		end

		local szInfo = "SØa tên ti®m c¥n trä phí bäng hi®u mÕ vàng 2".."#-02".. "x Chï s¯ thß½ng mÕi, chï s¯ thß½ng mÕi hi®n tÕi là ".. PlayerShop:GetCommercialFactor()..", c¥n chi "..szMoney..", các hÕ có ch¡c mu¯n sØa không?"
		MessageBox_Self_Text:SetText(szInfo);

		this:Show()

	elseif(g_FrameInfo == FrameInfoList.PS_READ_MESSAGE)    then
		--S¯ bÕc thay ð±i mô tä cØa hàng ngß¶i ch½i
		MessageBox_Self_DragTitle:SetText("#gFF0FA0SØa mô tä ti®m");
		local nGoldCoin;
		local nSilverCoin;
		local nCopperCoin;

		nGoldCoin, nSilverCoin, nCopperCoin = Bank:TransformCoin(g_nData);

		local szMoney = "";
		if(nGoldCoin ~= 0)   then
		 	szMoney = tostring(nGoldCoin) .. "#-02";
		end
		if(nSilverCoin ~= 0)   then
		 	szMoney = szMoney .. tostring(nSilverCoin) .. "#-03";
		end
		if(nCopperCoin ~= 0)   then
			szMoney = szMoney .. tostring(nCopperCoin) .. "#-04";
		end

		local szInfo = "SØa miêu tä ti®m c¥n trä phí bút mñc".."50#-03".. "x Chï s¯ thß½ng mÕi, chï s¯ thß½ng mÕi hi®n tÕi là ".. PlayerShop:GetCommercialFactor()..", c¥n chi "..szMoney..", các hÕ có ch¡c mu¯n sØa không?"
		MessageBox_Self_Text:SetText(szInfo);

		this:Show()

	elseif(g_FrameInfo == FrameInfoList.PS_ADD_BASE_MONEY)    then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0NÕp v¯n");
		local nGoldCoin;
		local nSilverCoin;
		local nCopperCoin;

		nGoldCoin, nSilverCoin, nCopperCoin = Bank:TransformCoin(g_nData);

		local szMoney = "";
		if(nGoldCoin ~= 0)   then
		 	szMoney = tostring(nGoldCoin) .. "#-02";
		end
		if(nSilverCoin ~= 0)   then
		 	szMoney = szMoney .. tostring(nSilverCoin) .. "#-03";
		end
		if(nCopperCoin ~= 0)   then
			szMoney = szMoney .. tostring(nCopperCoin) .. "#-04";
		end

		nGoldCoin, nSilverCoin, nCopperCoin = Bank:TransformCoin(g_nData1);

		local szMoney1 = "";
		if(nGoldCoin ~= 0)   then
		 	szMoney1 = tostring(nGoldCoin) .. "#-02";
		end
		if(nSilverCoin ~= 0)   then
		 	szMoney1 = szMoney1 .. tostring(nSilverCoin) .. "#-03";
		end
		if(nCopperCoin ~= 0)   then
			szMoney1 = szMoney1 .. tostring(nCopperCoin) .. "#-04";
		end

		local szInfo = "Các hÕ s¨ nÕp vào " .. szMoney .. ", h® th¯ng s¨ còn thu thuª ð¥u tß 3 % cüa các hÕ, các hÕ s¨ c¥n trä thêm " .. szMoney1 .. ", các hÕ có ch¡c mu¯n nÕp vào không?";

		MessageBox_Self_Text:SetText(szInfo);

	elseif(g_FrameInfo == FrameInfoList.PS_ADD_GAIN_MONEY)    then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0NÕp ti«n lþi nhu§n");
		local nGoldCoin;
		local nSilverCoin;
		local nCopperCoin;

		nGoldCoin, nSilverCoin, nCopperCoin = Bank:TransformCoin(g_nData);

		local szMoney = "";
		if(nGoldCoin ~= 0)   then
		 	szMoney = tostring(nGoldCoin) .. "#-02";
		end
		if(nSilverCoin ~= 0)   then
		 	szMoney = szMoney .. tostring(nSilverCoin) .. "#-03";
		end
		if(nCopperCoin ~= 0)   then
			szMoney = szMoney .. tostring(nCopperCoin) .. "#-04";
		end

		nGoldCoin, nSilverCoin, nCopperCoin = Bank:TransformCoin(g_nData1);

		local szMoney1 = "";
		if(nGoldCoin ~= 0)   then
		 	szMoney1 = tostring(nGoldCoin) .. "#-02";
		end
		if(nSilverCoin ~= 0)   then
		 	szMoney1 = szMoney1 .. tostring(nSilverCoin) .. "#-03";
		end
		if(nCopperCoin ~= 0)   then
			szMoney1 = szMoney1 .. tostring(nCopperCoin) .. "#-04";
		end

		local szInfo = "Các hÕ s¨ nÕp vào " .. szMoney .. ", h® th¯ng s¨ còn thu thuª ð¥u tß 3 % cüa các hÕ, các hÕ s¨ c¥n trä thêm " .. szMoney1 .. ", các hÕ có ch¡c mu¯n nÕp vào không?";

		MessageBox_Self_Text:SetText(szInfo);



	elseif(g_FrameInfo == FrameInfoList.PS_DEC_GAIN_MONEY)    then

	elseif(g_FrameInfo == FrameInfoList.SERVER_CONTROL)    then
		Server_Script_Function_Set[1]  = Get_XParam_STR(0);
		Server_Script_ID = Get_XParam_INT(0);
		Server_Return_1 = Get_XParam_INT(1);
		Server_Return_2 = Get_XParam_INT(2);

		MessageBox_Self_Text:SetText(Get_XParam_STR(1));

		if Get_XParam_STR(2) ~= "" then
			Server_Script_Function_Set[2] = Get_XParam_STR(2)
		else
			Server_Script_Function_Set[2] = nil
		end

	elseif g_FrameInfo == FrameInfoList.SERVER_CONTROL_EXT then

		--Thiªt l§p tham s¯ chu²i t× máy chü
		Server_Script_Function_Set[1] = Get_XParam_STR(0)
		Server_Script_Function_Set[2] = nil
		MessageBox_Self_Text:SetText(Get_XParam_STR(1))

		--Cài ð£t tham s¯ nguyên do máy chü gØi t¾i, các tham s¯ này s¨ ðßþc gØi lÕi máy chü
		Server_Script_ID = Get_XParam_INT(0)
		local count = Get_XParam_INT_Count()
		Server_Return_Params[0]=count
		for i=1, count do
			Server_Return_Params[i] = Get_XParam_INT(i)
		end

	elseif(g_FrameInfo == FrameInfoList.PS_ADD_STALL)   then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0M· rµng qu¥y");
		local nGoldCoin;
		local nSilverCoin;
		local nCopperCoin;

		nGoldCoin, nSilverCoin, nCopperCoin = Bank:TransformCoin(g_nData);

		local szMoney = "";
		if(nGoldCoin ~= 0)   then
		 	szMoney = tostring(nGoldCoin) .. "#-02";
		end
		if(nSilverCoin ~= 0)   then
		 	szMoney = szMoney .. tostring(nSilverCoin) .. "#-03";
		end
		if(nCopperCoin ~= 0)   then
			szMoney = szMoney .. tostring(nCopperCoin) .. "#-04";
		end

		local szInfo = "M· rµng qu¥y c¥n chi 30 #- 02 xChï s¯ thß½ng mÕix 2 x 103 %, chï s¯ thß½ng mÕi hi®n tÕi là ".. PlayerShop:GetCommercialFactor() ..",, c¥n chi " .. szMoney .. ", các hÕ xác nh§n mu¯n m· rµng?"

		MessageBox_Self_Text:SetText(szInfo);

	elseif(g_FrameInfo == FrameInfoList.PS_DEL_STALL)   then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Thu nhö qu¥y");
		MessageBox_Self_Text:SetText("#{SJGT_090825_01}");

	elseif(g_FrameInfo == FrameInfoList.PS_INFO_PANCHU)  then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Bán lÕi cØa hàng");
		local nGoldCoin;
		local nSilverCoin;
		local nCopperCoin;

		nGoldCoin, nSilverCoin, nCopperCoin = Bank:TransformCoin(g_szData);

		local szMoney = "";
		if(nGoldCoin ~= 0)   then
		 	szMoney = tostring(nGoldCoin) .. "#-02";
		end
		if(nSilverCoin ~= 0)   then
		 	szMoney = szMoney .. tostring(nSilverCoin) .. "#-03";
		end
		if(nCopperCoin ~= 0)   then
			szMoney = szMoney .. tostring(nCopperCoin) .. "#-04";
		end

		local szInfo = "Bán cØa hi®u c¥n chi 15 #- 02 xChï s¯ thß½ng mÕi, chï s¯ thß½ng mÕi hi®n tÕi là ".. PlayerShop:GetCommercialFactor() ..",, c¥n chi " .. szMoney .. ", các hÕ xác nh§n mu¯n bán cØa hi®u?"
		MessageBox_Self_Text:SetText(szInfo);

	elseif(g_FrameInfo == FrameInfoList.PS_INFO_PANCHU_YB)  then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Bán lÕi cØa hàng");
		local nGoldCoin;
		local nSilverCoin;
		local nCopperCoin;

		nGoldCoin, nSilverCoin, nCopperCoin = Bank:TransformCoin(g_szData);

		local szMoney = "";
		if(nGoldCoin ~= 0)   then
		 	szMoney = tostring(nGoldCoin) .. "#-02";
		end
		if(nSilverCoin ~= 0)   then
		 	szMoney = szMoney .. tostring(nSilverCoin) .. "#-03";
		end
		if(nCopperCoin ~= 0)   then
			szMoney = szMoney .. tostring(nCopperCoin) .. "#-04";
		end

		local szInfo = "Bán cØa hi®u c¥n chi 15 #- 02 xChï s¯ thß½ng mÕi, chï s¯ thß½ng mÕi hi®n tÕi là ".. PlayerShop:GetCommercialFactor() ..",, c¥n chi " .. szMoney .. ", các hÕ xác nh§n mu¯n bán cØa hi®u?"
		MessageBox_Self_Text:SetText(szInfo);
	elseif(g_FrameInfo == FrameInfoList.PS_INFO_PANRU)  then   --Thu vào

		MessageBox_Self_DragTitle:SetText("#gFF0FA0Mua lÕi ti®m");
		local nGoldCoin;
		local nSilverCoin;
		local nCopperCoin;

		nGoldCoin, nSilverCoin, nCopperCoin = Bank:TransformCoin(g_szData);

		local szMoney = "";
		if(nGoldCoin ~= 0)   then
		 	szMoney = tostring(nGoldCoin) .. "#-02";
		end
		if(nSilverCoin ~= 0)   then
		 	szMoney = szMoney .. tostring(nSilverCoin) .. "#-03";
		end
		if(nCopperCoin ~= 0)   then
			szMoney = szMoney .. tostring(nCopperCoin) .. "#-04";
		end

		local szInfo = "Hüy bán qu¥y c¥n thanh toán 5 #- 02 x chï s¯ thß½ng mÕi, chï s¯ thß½ng mÕi hi®n tÕi là ".. PlayerShop:GetCommercialFactor() ..",, c¥n chi " .. szMoney .. ", các hÕ có ch¡c mu¯n mua vào cØa ti®m không?"

		MessageBox_Self_Text:SetText(szInfo);

	elseif( g_FrameInfo == FrameInfoList.PS_INFO_MODIFY_TYPE ) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0SØa loÕi ti®m");
		local nGoldCoin;
		local nSilverCoin;
		local nCopperCoin;

		nGoldCoin, nSilverCoin, nCopperCoin = Bank:TransformCoin(g_szData);
		local szMoney = "";
		if(nGoldCoin ~= 0)   then
		 	szMoney = tostring(nGoldCoin) .. "#-02";
		end
		if(nSilverCoin ~= 0)   then
		 	szMoney = szMoney .. tostring(nSilverCoin) .. "#-03";
		end
		if(nCopperCoin ~= 0)   then
			szMoney = szMoney .. tostring(nCopperCoin) .. "#-04";
		end

		local szInfo = "SØa loÕi cØa ti®m c¥n thanh toán phí v§n chuy¬n: 5 #- 02 x chï s¯ thß½ng mÕi, chï s¯ thß½ng mÕi hi®n tÕi là ".. PlayerShop:GetCommercialFactor() ..",, c¥n chi " .. szMoney .. ", các hÕ có ch¡c mu¯n sØa không?"

		MessageBox_Self_Text:SetText(szInfo);
	elseif( g_FrameInfo == FrameInfoList.DELETE_FRIEND_MESSAGE ) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Xác nh§n xóa");
		local szInfo;
		local relationtype = DataPool:GetFriend(g_currentList,g_currentIndex, "RELATION_TYPE" )
		if relationtype == 7 then
			szInfo = "#cFFF263Các hÕ xác ð¸nh mu¯n xóa".."#R"..DataPool:GetFriend(g_currentList,g_currentIndex, "NAME"  ) .."#cFFF263".."không? Sau khi xóa s¨ không th¬ b¤t kÏ hoÕt ðµng nào liên quan ðªn sß ð° v¾i ð¯i phß½ng.";
		else
			szInfo = "#cFFF263Các hÕ xác ð¸nh mu¯n xóa".."#R"..DataPool:GetFriend(g_currentList,g_currentIndex, "NAME"  ) .."#cFFF263".."không?";
		end
		MessageBox_Self_Text:SetText(szInfo);
	elseif( g_FrameInfo == FrameInfoList.CITY_CONFIRM ) then
		MessageBox_Self_City_UpdateFrame();
	elseif( g_FrameInfo == FrameInfoList.PET_SYNC_CONFIRM ) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Trân thú Hþp thành");
		local msg = "Các hÕ có ch¡c mu¯n hþp hai con Trân thú này thành mµt không?";
		MessageBox_Self_Text:SetText(msg);
	elseif( g_FrameInfo == FrameInfoList.EXCHANGE_BANGGONG ) then
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Ð±i thë bang c¯ng");
	elseif( g_FrameInfo == FrameInfoList.PUT_GUILDMONEY ) then
		MessageBox_Self_DragTitle:SetText("#{BPZJ_0801014_020}");
	elseif( g_FrameInfo == FrameInfoList.CHANGE_NAME_RETOK ) then
		MessageBox_Self_DragTitle:SetText("#{GMT_20100811_3}");
		local changenameMsg = string.format("#{GMT_20100811_29}%s#{GMT_20100811_30}",g_newName)
		MessageBox_Self_Text:SetText(changenameMsg);
	elseif( g_FrameInfo == FrameInfoList.HEXINCHUN_YBCONFIRM ) then--Di thñc - Sñ ki®n ði¬m danh Tân Xuân - Thiên Hï Xuân Hoa chiªn Giang H°
		MessageBox_Self_DragTitle:SetText("#{CJYJ_201222_03}");
	elseif( g_FrameInfo == FrameInfoList.CONFIRM_KAIYANXI_DUIHUAN ) then	--Niên yªn ±n hoÕt nguy®t khai yªn t¸ch - 2021 - by yuanpeilong
		MessageBox_Self_DragTitle:SetText("#{KYX_20210715_04}");
	elseif( g_FrameInfo == FrameInfoList.CONFIRM_2022_PETYURE ) then	--//Kh·i ðµng trß¾c bän Thú h°n 2022 - ypl
		MessageBox_Self_DragTitle:SetText("");		
	elseif( g_FrameInfo == FrameInfoList.JIYUAN_SHOP_CONFIRM ) then 
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Mua v§t ph¦m");
	elseif( g_FrameInfo == FrameInfoList.FANLI_SHOP_CONFIRM ) then 
		MessageBox_Self_DragTitle:SetText("#gFF0FA0Mua v§t ph¦m");			
	end

	MessageBox_Self_UpdateFrameEx();
	MessageBox_Self_UpdateRect();
	this:Show();
end

--===============================================
--B¤m Xác nh§n (IDOK)
--===============================================
function MessageBox_Self_OK_Clicked_Ex()
    AxTrace( 0, 0, "MessageBox_OnOKClick" )
	if( g_FrameInfo == FrameInfoList.FREEFORALL ) then --Ð°ng ý m· h²n chiªn cá nhân
        AxTrace( 0, 0, "FrameInfoList.FREEFORALL" )
        Player:ChangePVPMode( 1 );
    end
    if( g_FrameInfo == FrameInfoList.FREEFORTEAM ) then --Ð°ng ý m· h²n chiªn ðµi
        AxTrace( 0, 0, "FrameInfoList.FREEFORTEAM" )
        Player:ChangePVPMode( 3 );
    end
    if( g_FrameInfo == FrameInfoList.FREEFORGUILD ) then  --Ð°ng ý m· h²n chiªn bang hµi
        AxTrace( 0, 0, "FrameInfoList.FREEFORGUILD" )
        Player:ChangePVPMode( 4 );
    end
    if( g_FrameInfo == FrameInfoList.MAKESUREPVPCHALLENGE ) then  --Xác nh§n tuyên chiªn
        AxTrace( 0, 0, "FrameInfoList.MAKESUREPVPCHALLENGE" )
        Player:PVP_Challenge( 2 );     --2 là xác nh§n hµp thoÕi tuyên chiªn
    end

    if( PVPFLAG.ACCEPTDUEL == g_FrameInfo ) then
        DuelAccept( tostring( PVPFLAG.DuelName ),tostring( PVPFLAG.DuelGUID ), 1 )
    end
	if g_FrameInfo == FrameInfoList.SERVER_LUA then
	    Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("Operation");
			Set_XSCRIPT_ScriptID(990018);
			Set_XSCRIPT_Parameter(0,6);
			Set_XSCRIPT_Parameter(1,LUA_CODE);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
		this:Hide()
		return
	end	

	if( g_FrameInfo == FrameInfoList.SAVE_STALL_INFO ) then
		StallSale:CloseStall("ok");
	-- add by zchw
		StallSale:CloseStallMessage();
	elseif g_FrameInfo == FrameInfoList.CONFIRM_REMOVE_STALL then
		StallSale:CloseStall("ask");
	-- zchw for pet procreate
	elseif g_FrameInfo == FrameInfoList.PET_PROCREATE_PROMPT then
		PushEvent(462, 0); --PETPROCREATE_KEY_STATE
		Pet:ConfirmPetProcreate(1);
	--Xác nh§n Th¤t t¸ch Thß¾c c¥u
	elseif g_FrameInfo == FrameInfoList.CONFIRM_QIXI_QUEQIANG then
		PushEvent("RESET_QIXI_QUEQIANG");--Thiªt l§p lÕi
	elseif  g_FrameInfo == FrameInfoList.QUIT_GAME  then
		EnterQuitWait(0);
		--QuitApplication("quit");
	elseif(g_FrameInfo == FrameInfoList.PS_DEL_STALL)    then
		PlayerShop:ChangeShopNum("del_ok");
	elseif(g_FrameInfo == FrameInfoList.PS_INFO_PANCHU)    then
		PlayerShop:Transfer("apply", "sale", g_nData, 0);--0 : bán b¢ng Vàng
	elseif(g_FrameInfo == FrameInfoList.PS_INFO_PANCHU_YB)    then
		PlayerShop:Transfer("apply", "sale", g_nData, 1);--1 : bán b¢ng Nguyên bäo
	elseif(g_FrameInfo == FrameInfoList.PS_INFO_PANRU)    then
		PlayerShop:Transfer("apply", "back", g_nData);
	elseif( g_FrameInfo == FrameInfoList.PS_INFO_MODIFY_TYPE ) then
		PlayerShop:ModifySubType("ps_type_ok", tonumber(g_nData));
	elseif( g_FrameInfo == FrameInfoList.DELETE_FRIEND_MESSAGE ) then
		DataPool:DelFriend( g_currentList, g_currentIndex );
	elseif( g_FrameInfo == FrameInfoList.CITY_CONFIRM ) then
		MessageBox_Self_City_OK_Clicked();
	elseif( g_FrameInfo == FrameInfoList.PET_SYNC_CONFIRM ) then
		MessageBox_Self_PetSyn_OK_Clicked();
	elseif(g_FrameInfo ==FrameInfoList.GUILD_DEMIS_CONFIRM) then
		Guild:DemisGuildOK();
	elseif(g_FrameInfo ==FrameInfoList.GUILD_LEAGUE_QUIT_CONFIRM) then
		GuildLeague:Quit();
	elseif(g_FrameInfo ==FrameInfoList.GUILD_LEAGUE_CREATE_CONFIRM) then
		local r=GuildLeague:Create(argCREATE_LEAGUE_CONFIRM0,argCREATE_LEAGUE_CONFIRM1)
		if r==-1 then
			PushDebugMessage("#{TM_20080311_05}")
		elseif r==-2 then
			PushDebugMessage("#{TM_20080311_07}")
		end
	elseif(g_FrameInfo == FrameInfoList.YUANBAO_BUY_ITEM) then
		NpcShop:BulkBuyItem(g_CityData[1],1);
	elseif(g_FrameInfo == FrameInfoList.RONGYU_BUY_ITEM) then
		RongYuUI:DoRongYuShopBuy(g_CityData[1], 1)	
	elseif(g_FrameInfo == FrameInfoList.COMMISION_BUY) then
		CommisionShop:OnBuyConfrimed();
	end
	if( FrameInfoList.Player_Give_Rose == g_FrameInfo ) then
		Player:UseRose(tonumber(g_RoseArg1),tonumber(g_RoseArg2),tonumber(g_RoseArg3),tonumber(g_RoseArg4))
	end
	if( FrameInfoList.NEED_USE_CONFIRM_ITEM == g_FrameInfo ) then
		Player:UseItem(
		tonumber(NeedUseConfirmItemData[1]), --Møc tiêu obj ID
		tonumber(NeedUseConfirmItemData[2]), --T÷a ðµ x møc tiêu
		tonumber(NeedUseConfirmItemData[3]), --T÷a ðµ y møc tiêu
		tonumber(NeedUseConfirmItemData[4]), --Chï møc trong túi ð°
		tonumber(NeedUseConfirmItemData[5])  --Chï møc trong bäng v§t ph¦m
		);
	end

	if(g_FrameInfo == FrameInfoList.RECYCLE_DEL_ITEM) then
		if(Recycle_Type<0 or Recycle_CurSelectItem<0) then
			return
		end
		PlayerShop:SendCancelRecItemMsg(Recycle_Type,Recycle_CurSelectItem);
		Recycle_Type =-1;
		Recycle_CurSelectItem = -1;
	end

	if(g_FrameInfo == FrameInfoList.OPEN_IS_SELL_TO_RECSHOP) then
		if(Recycle_Bag_idx<0 or Recycle_Shop_idx<0) then
			return
		end
		PlayerShop:SendSellItem2RecycleShopMsg(Recycle_Bag_idx,Recycle_Shop_idx);
		Recycle_Bag_idx =-1;
		Recycle_Shop_idx = -1;
	end
	if(g_FrameInfo == FrameInfoList.CONFIRM_STENGTH) then
		if(Stength_Equip_Idx<0 or Stength_Item_Idx<0) then
			return
		end
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("FinishEnhance");
			Set_XSCRIPT_ScriptID(809262);
			Set_XSCRIPT_Parameter(0,tonumber(Stength_Equip_Idx));
			Set_XSCRIPT_Parameter(1,tonumber(Stength_Item_Idx));
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
		Stength_Equip_Idx =-1;
		Stength_Item_Idx = -1;
	end
	if(g_FrameInfo == FrameInfoList.EXCHANGE_BANGGONG) then
		if(BangGong_Value < 0) then
			return
		end
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("BanggongExchange");
			Set_XSCRIPT_ScriptID(805009);
			Set_XSCRIPT_Parameter(0,BangGong_Value);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
		BangGong_Value =-1;
	end
	if(g_FrameInfo == FrameInfoList.PUT_GUILDMONEY) then
		if(GuildMoney_Value < 0) then
			return
		end
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("PutGuildMoney");
			Set_XSCRIPT_ScriptID(805012);
			Set_XSCRIPT_Parameter(0,GuildMoney_Value);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
		GuildMoney_Value =-1;
	end
	if(g_FrameInfo == FrameInfoList.CONFIRM_RE_IDENTIFY) then
		if(RID_Equip_Idx<0) then
			return
		end
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("FinishReAdjust");
			Set_XSCRIPT_ScriptID(809261);
			Set_XSCRIPT_Parameter(0,tonumber(RID_Equip_Idx));
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
		RID_Equip_Idx =-1;
	end
	if(g_FrameInfo == FrameInfoList.KICK_MEMBER_MSGBOX) then
		if(Member_Idx < 0) then
			return
		end
		Guild:SureKickGuild(tonumber(Member_Idx));
		Member_Idx =-1;
		Member_Name = "";
	end

	if (g_FrameInfo == FrameInfoList.TLZ_CONFIRM_SETPOS) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("SetPosition");
			Set_XSCRIPT_ScriptID(330001);
			Set_XSCRIPT_Parameter(0, Client_ItemIndex);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	end

	if( g_FrameInfo == FrameInfoList.GONGLIDAN_USE_CONFIRM ) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("OnSetPower");
			Set_XSCRIPT_ScriptID(335815);
			Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
	end

	--Xóa bi¬u cäm trä phí
	if (g_FrameInfo == FrameInfoList.UNINSTALL_CHAT_FACE) then
		DataPool:UnInstallRMBFace(g_currentIndex  , 1)
		g_currentIndex = 0
		return
	end

	--Xác nh§n b¡t ð¥u tñ ðµng tìm ðß¶ng
	if(g_FrameInfo == FrameInfoList.AUTOMOVE_CONFIRM_NOPKVALUE) then
		StartAutoMove()
		this:Hide()
	end


	--Xác nh§n b¡t ð¥u tñ ðµng tìm ðß¶ng
	if(g_FrameInfo == FrameInfoList.AUTOMOVE_CONFIRM_UPPKVALUE) then
		StartAutoMove()
		this:Hide()
	end

	if( g_FrameInfo == FrameInfoList.ROSERANK_EXCHANGE_CONFIRM ) then
		if g_msgFrameVar[1] == 1 then
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name( "Qingrenjie_Exchange" )
				Set_XSCRIPT_ScriptID( 891056 )
				Set_XSCRIPT_Parameter(0,g_msgFrameVar[2])
				Set_XSCRIPT_ParamCount(1)
			Send_XSCRIPT()
		elseif g_msgFrameVar[1] == 2 then
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name( "Chiqingyu_Exchange" )
				Set_XSCRIPT_ScriptID( 891056 )
				Set_XSCRIPT_Parameter(0,g_msgFrameVar[2])
				Set_XSCRIPT_ParamCount(1)
			Send_XSCRIPT()
		end
	end

	--Xác nh§n l¥n hai ð±i thß·ng Bäng xªp hÕng Valentine 2015
	if( g_FrameInfo == FrameInfoList.QIXIRANK_EXCHANGE_CONFIRM ) then
		if g_msgFrameVar[1] == 1 then
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name( "Qingrenjie_Exchange" )
				Set_XSCRIPT_ScriptID( 891396 )
				Set_XSCRIPT_Parameter(0,g_msgFrameVar[2])
				Set_XSCRIPT_ParamCount(1)
			Send_XSCRIPT()
		end
	end

	--Xác nh§n l¥n hai trao ð±i bäng xªp hÕng L­ tình nhân
	if( g_FrameInfo == FrameInfoList.QINGRENJIERANK_EXCHANGE_CONFIRM ) then
		if g_msgFrameVar[1] == 1 then
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name( "Qingrenjie_Exchange" )
				Set_XSCRIPT_ScriptID( 892974 )
				Set_XSCRIPT_Parameter(0,g_msgFrameVar[2])
				Set_XSCRIPT_ParamCount(1)
			Send_XSCRIPT()
		end
	end

	
	--Thë tháng
	if(g_FrameInfo == FrameInfoList.MESSAGE_MONTH_CARD) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("OnUseMonthCard");
			Set_XSCRIPT_ScriptID(892666);
			Set_XSCRIPT_Parameter(0, 1);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	end 
	
	--huynh hùng h°i lßu tái xu¤t
	if(g_FrameInfo == FrameInfoList.HEROS_RETURNS_CONFIRM) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name( "OnBuyShopItem" )
			Set_XSCRIPT_ScriptID(808110)
			Set_XSCRIPT_Parameter(0,g_MessageBoxSelf_Data[1])
			Set_XSCRIPT_Parameter(1,1)
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT();
	end 

	--Di thñc - Sñ ki®n ði¬m danh Tân Xuân - Thiên Hï Xuân Hoa chiªn Giang H°
	if(g_FrameInfo == FrameInfoList.HEXINCHUN_YBCONFIRM) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("GetReward")
			Set_XSCRIPT_ScriptID(892663)
			Set_XSCRIPT_Parameter(0,g_HeXinChun_Data)
			Set_XSCRIPT_Parameter(1,1)
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	end
		 
	--Niên yªn ±n hoÕt nguy®t khai yªn t¸ch - 2021 - by yuanpeilong
	if(g_FrameInfo == FrameInfoList.CONFIRM_KAIYANXI_DUIHUAN) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("DuiHuan_True")
			Set_XSCRIPT_ScriptID(891176)
			Set_XSCRIPT_Parameter(0,g_KaiYanXiDuiHuan_Data)
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
	end	
	
	--//Kh·i ðµng trß¾c bän Thú h°n 2022 - ypl
	if(g_FrameInfo == FrameInfoList.CONFIRM_2022_PETYURE) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OnTwoSubmit")
			Set_XSCRIPT_ScriptID(893108)
			Set_XSCRIPT_Parameter(0,g_2022PetYuRe_Data)
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
	end		

	if (g_FrameInfo == FrameInfoList.CHANGE_NAME_RETOK ) then
		EnterQuitWait(1);
		return
	end 

	if g_FrameInfo == FrameInfoList.WHWG_ACTIVE_CONFIRM then	
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("ActiveWg")
			Set_XSCRIPT_ScriptID(888800)
			Set_XSCRIPT_Parameter(0, Dart_Data[1])
			Set_XSCRIPT_Parameter(1, 0)
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	end
	if g_FrameInfo == FrameInfoList.BUY_PLAYERSHOP_SECOND_CONFIRM then
		PlayerShop:BuyShop()
	end

	if g_FrameInfo == FrameInfoList.EXTERIOR_RIDE_EQUIP_CONFIRM then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OnConfirm")
			Set_XSCRIPT_ScriptID(999801)
			Set_XSCRIPT_Parameter(0,g_msgFrameVar[1])
			Set_XSCRIPT_Parameter(1,g_msgFrameVar[2])
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
		this:Hide()
	end
	
	if g_FrameInfo == FrameInfoList.EXTERIOR_RIDE_ITEM_CONFIRM then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OnConfirm")
			Set_XSCRIPT_ScriptID(999901)
			Set_XSCRIPT_Parameter(0,g_msgFrameVar[1])
			Set_XSCRIPT_Parameter(1,g_msgFrameVar[2])
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
		this:Hide()
	end
	
	if g_FrameInfo == FrameInfoList.PETSOUL_ADDLIFE_CONFIRM then
		Clear_XSCRIPT()
			Set_XSCRIPT_ScriptID( 800127 )
			Set_XSCRIPT_Function_Name( "OnPetSoulAddlife" )
			Set_XSCRIPT_Parameter(0, g_msgFrameVar[1])
			Set_XSCRIPT_Parameter(1, g_msgFrameVar[2])
			Set_XSCRIPT_Parameter(2, 1)
			Set_XSCRIPT_Parameter(3, g_msgFrameVar[3])
			Set_XSCRIPT_ParamCount(4)
		Send_XSCRIPT()
		this:Hide()
	end

	if g_FrameInfo == FrameInfoList.PETSOUL_SMASH_CONFIRMLEVEL then
		Clear_XSCRIPT()
			Set_XSCRIPT_ScriptID( 800128 )
			Set_XSCRIPT_Function_Name( "OnPetSoulSmash" )
			Set_XSCRIPT_Parameter(0, g_msgFrameVar[1])
			Set_XSCRIPT_Parameter(1, g_msgFrameVar[2])
			Set_XSCRIPT_Parameter(2, 1)
			Set_XSCRIPT_Parameter(3, 0)
			Set_XSCRIPT_ParamCount(4)
		Send_XSCRIPT()
		this:Hide()
	end

	if g_FrameInfo == FrameInfoList.PETSOUL_SMASH_CONFIRMQUAL then
		Clear_XSCRIPT()
			Set_XSCRIPT_ScriptID( 800128 )
			Set_XSCRIPT_Function_Name( "OnPetSoulSmash" )
			Set_XSCRIPT_Parameter(0, g_msgFrameVar[1])
			Set_XSCRIPT_Parameter(1, g_msgFrameVar[2])
			Set_XSCRIPT_Parameter(2, 1)
			Set_XSCRIPT_Parameter(3, 1)
			Set_XSCRIPT_ParamCount(4)
		Send_XSCRIPT()
		this:Hide()
	end

	if g_FrameInfo == FrameInfoList.PETSOUL_LEVELDOWN_CONFIRM then
		Clear_XSCRIPT()
			Set_XSCRIPT_ScriptID( 800128 )
			Set_XSCRIPT_Function_Name( "OnPetSoulLevelDown" )
			Set_XSCRIPT_Parameter(0, g_msgFrameVar[1])
			Set_XSCRIPT_Parameter(1, g_msgFrameVar[2])
			Set_XSCRIPT_Parameter(2, g_msgFrameVar[3])
			Set_XSCRIPT_Parameter(3, 1)
			Set_XSCRIPT_ParamCount(4)
		Send_XSCRIPT()
		this:Hide()
	end

	if g_FrameInfo == FrameInfoList.CONFIRM_QTESIGNIN_CLOSE then
		PushEvent("UI_COMMAND", 89308904)
		this:Hide()
	end
	
	if g_FrameInfo == FrameInfoList.UNLOCK_EXTERIOR_POSS_CONFIRM then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("UnlockExteriorPoss")
			Set_XSCRIPT_ScriptID(999903)
			Set_XSCRIPT_Parameter(0, g_msgFrameVar[1])
			Set_XSCRIPT_Parameter(1, 1)
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	end
	
	if g_FrameInfo == FrameInfoList.EXTERIOR_WEAPON_ITEM_CONFIRM then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OnConfirm")
			Set_XSCRIPT_ScriptID(999904)
			Set_XSCRIPT_Parameter(0,g_msgFrameVar[1])
			Set_XSCRIPT_Parameter(1,g_msgFrameVar[2])
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
		this:Hide()
	end

	if g_FrameInfo == FrameInfoList.QIXIDAKA_MISSIN_ABANDON then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OnAbandonConfirm")
			Set_XSCRIPT_ScriptID(893245)
			Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()
		this:Hide()
	end
	--[ 2022 Q 3 ] Thiªt kª hoÕt ðµng thß¶ng tu¥n kéo tiêu - Xác nh§n v§n tiêu
	if g_FrameInfo == FrameInfoList.CONFIRM_GUARDCONFIRM then
		if g_msgFrameVar[1] == 1 then--B¡t ð¥u
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name("AskAccept")
				Set_XSCRIPT_ScriptID(888160)
				Set_XSCRIPT_Parameter(0,g_msgFrameVar[2])
				Set_XSCRIPT_Parameter(1,g_msgFrameVar[3])
				Set_XSCRIPT_Parameter(2,1)
				Set_XSCRIPT_ParamCount(3)
			Send_XSCRIPT()
		elseif g_msgFrameVar[1] == 2 then--Kªt thúc
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name("AskSubmit")
				Set_XSCRIPT_ScriptID(888160)
				Set_XSCRIPT_Parameter(0,g_msgFrameVar[2])
				Set_XSCRIPT_Parameter(1,1)
				Set_XSCRIPT_ParamCount(2)
			Send_XSCRIPT()
		end
		this:Hide()
	end
	if g_FrameInfo == FrameInfoList.CONFIRM_SHAXINGGIVEUP then
		--Xác nh§n l¥n thÑ hai t× bö tân Sát tinh
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "GiveUpTheBoss" )
			Set_XSCRIPT_ScriptID( 893311)
			Set_XSCRIPT_Parameter( 0 ,g_msgFrameVar[1])
			Set_XSCRIPT_ParamCount( 1 )
		Send_XSCRIPT()
	end
	if g_FrameInfo == FrameInfoList.CONFIRM_ENTERDIGONG then
		Clear_XSCRIPT()
			if g_msgFrameVar[1] == 1 then
				Set_XSCRIPT_Function_Name("EnterScene")
				Set_XSCRIPT_ScriptID(893379)
				Set_XSCRIPT_Parameter(0,g_msgFrameVar[2] )
				Set_XSCRIPT_Parameter(1,g_msgFrameVar[3] )
				Set_XSCRIPT_Parameter(2,g_msgFrameVar[4] )
				Set_XSCRIPT_Parameter(3,g_msgFrameVar[5] )
				Set_XSCRIPT_Parameter(4,0 )
				Set_XSCRIPT_ParamCount(5)
			elseif g_msgFrameVar[1] == 2 then
				Set_XSCRIPT_Function_Name("EnterSceneSiCeng")
				Set_XSCRIPT_ScriptID(893379)
				Set_XSCRIPT_Parameter(0,g_msgFrameVar[2] )
				Set_XSCRIPT_Parameter(1,g_msgFrameVar[3] )
				Set_XSCRIPT_Parameter(2,g_msgFrameVar[4] )
				Set_XSCRIPT_Parameter(3,g_msgFrameVar[5] )
				Set_XSCRIPT_Parameter(4,0 )
				Set_XSCRIPT_ParamCount(5)
			else
				return
			end
		Send_XSCRIPT()
		this:Hide()
	end

end

function MessageBox_OnOKClick()
	if( strMessageData == "EquipBind" ) then --Khóa
		EquipItem( tonumber( strMessageArgs ),tonumber(strMessageArgs_2) );
	end

	if( strMessageData == "DressProtected" ) then --Khóa
		EquipItem( tonumber( strMessageArgs ),tonumber(strMessageArgs_2) );
	end
	
	if(strMessageData == "YiGuiDressBind" ) then
	    YiGui:EquipDressWithoutAskBind(tonumber( strMessageArgs ))
	end
	
	this:Hide();
end
--===============================================
--B¤m Xác nh§n (IDOK)
--===============================================
function MessageBox_Self_OK_Clicked()

	if g_FrameInfo == FrameInfoList.INFANT_HERO_CHOICE_CONFIRM then
		Clear_XSCRIPT()
		   Set_XSCRIPT_Function_Name("InfantSystem")
		   Set_XSCRIPT_ScriptID(229027)
		   Set_XSCRIPT_Parameter( 0, 2 );	
		   Set_XSCRIPT_Parameter( 1, LUA_CODE );	
		   Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
		this:Hide()
	end	
	if g_FrameInfo == FrameInfoList.SAFEBOX_LOCK_CONFIRM then
		SafeBox("reallock");
		this : Hide()
		return
	end

	if g_FrameInfo == FrameInfoList.SAFEBOX_UNLOCK_CONFIRM then
		SafeBox("realunlock");
		this : Hide()
		return
	end

	if g_FrameInfo == FrameInfoList.CITY_RANAME_CONFIRM then
		Guild : SendCityRnameMsg( g_arg_circ )
		this : Hide()
		return
	end

	if g_FrameInfo == FrameInfoList.CHAR_RANAME_CONFIRM then
		Target : SendCharRnameMsg( g_arg_chrc )
		this : Hide()
		return
	end

	if g_FrameInfo == FrameInfoList.CHANGE_NAME_CONFIRM then
		Target : SendChangeNameMsg( g_arg_chrc )
		this : Hide()
		return
	end

	if g_FrameInfo == FrameInfoList.GEM_COMBINED_CONFIRM then
		LifeAbility : Do_Combine( GemCombinedData[1], GemCombinedData[2],
			GemCombinedData[3], GemCombinedData[4],
			GemCombinedData[5], GemCombinedData[6], 1 )
		this : Hide()
		return
	end

	if g_FrameInfo == FrameInfoList.ENCHASE_CONFIRM then
		LifeAbility : Do_Enchase( EnchaseData[1], EnchaseData[2],EnchaseData[3], EnchaseData[4])
		this:Hide()
		return
	end

--add:lby 20080527 Xác nh§n 4 Khäm nÕm ENCHASE_FOUR_CONFIRM
	if g_FrameInfo == FrameInfoList.ENCHASE_FOUR_CONFIRM then
		LifeAbility : Do_Enchase_Four( EnchaseData[1], EnchaseData[2],EnchaseData[3], EnchaseData[4])
		this:Hide()
		return
	end

	--Xác nh§n süng v§t h÷c kÛ nång: H÷c hai kÛ nång thü ðµng
	if g_FrameInfo == FrameInfoList.PET_SKILL_STUDY_CONFIRM then
		Pet:ConfirmPetSkillStudy()
		this:Hide()
		return
	end

--	if g_FrameInfo == FrameInfoList.CARVE_CONFIRM then
--	  Clear_XSCRIPT();
--		Set_XSCRIPT_Function_Name(CarveData[1]);
--		Set_XSCRIPT_ScriptID(CarveData[2]);
--		Set_XSCRIPT_Parameter(0,CarveData[3]);
--		Set_XSCRIPT_Parameter(1,CarveData[4]);
--		Set_XSCRIPT_ParamCount(CarveData[5]);
--	  Send_XSCRIPT();
--		this:Hide()
--		return
--	end


	if(g_FrameInfo == FrameInfoList.STALL_RENT_FRAME) then
		--Thông báo máy chü quyªt ð¸nh b¡t ð¥u bày sÕp tÕi ðây
		StallSale:AgreeBeginStall();

	elseif(g_FrameInfo == FrameInfoList.DISCARD_ITEM_FRAME) then
		--Thông báo hüy v§t ph¦m
		local equipQual = DiscardEquipQual() --Ph¦m ch¤t trang b¸ phi trang b¸ trä v« 0
		local equipStar = equipQual
		if equipStar >= 8 then
			MessageBox_Self_ClearVar()
			g_msgFrameVar[1] = equipStar
			g_FrameInfo=FrameInfoList.DISCARD_QUAL8ITEM_FRAME
			MessageBox_Self_UpdateFrame()
			return
		else
			--Thông báo hüy v§t ph¦m
			DiscardItem();
		end

	elseif(g_FrameInfo == FrameInfoList.DISCARD_QUAL8ITEM_FRAME) then
		DiscardItem();
	elseif(g_FrameInfo == FrameInfoList.CANNT_DISCARD_ITEM) then
		--V§t ph¦m nhi®m vø không th¬ tiêu hüy
		g_InitiativeClose = 1;
		this:Hide();

	elseif(g_FrameInfo == FrameInfoList.LOCK_ITEM_CONFIRM_FRAME) then
		--Thông báo v§t ph¦m khóa
		LockAfterConfirm();

	elseif(g_FrameInfo == FrameInfoList.FRAME_AFFIRM_SHOW) then
		--T× bö nhi®m vø
		if(Quest_Number > -1) then
			QuestFrameMissionAbnegate(Quest_Number);
		end
		g_InitiativeClose = 1;
		this:Hide();


	elseif(g_FrameInfo == FrameInfoList.GUILD_CREATE_CONFIRM) then
		--Bang hµi thành l§p c¥n xác nh§n cüa ngß¶i ch½i
		Guild:CreateGuildConfirm(1);
		this:Hide();
	elseif(g_FrameInfo == FrameInfoList.GUILD_DESTORY_CONFIRM) then
		--Bang hµi thành l§p c¥n xác nh§n cüa ngß¶i ch½i
		Guild:CreateGuildConfirm(2);
		this:Hide();
	elseif(g_FrameInfo == FrameInfoList.GUILD_DIS_FIRSTMAN) then
		--Hüy bö xác nh§n ngß¶i th×a kª thÑ nh¤t
		Guild:UnSetFirstMan();
		this:Hide();
	elseif(g_FrameInfo == FrameInfoList.GUILD_QUIT_CONFIRM) then
		--Bang hµi thành l§p c¥n xác nh§n cüa ngß¶i ch½i
		Guild:CreateGuildConfirm(3);
		this:Hide();

	elseif(g_FrameInfo == FrameInfoList.NET_CLOSE_MESSAGE) then
		QuitApplication("quit");
		this:Hide();

	elseif(g_FrameInfo == FrameInfoList.PET_FREE_CONFIRM) then
		Pet : Go_Free(Pet_Number);
		this:Hide();

	elseif(g_FrameInfo == FrameInfoList.PS_RENAME_MESSAGE)  then
		--S¯ bÕc ð±i tên cØa hàng ngß¶i ch½i
		PlayerShop:Modify("name_ok",g_szData);

	elseif(g_FrameInfo == FrameInfoList.PS_READ_MESSAGE)    then
		--S¯ bÕc thay ð±i mô tä cØa hàng ngß¶i ch½i
		PlayerShop:Modify("ad_ok",g_szData);

	elseif(g_FrameInfo == FrameInfoList.PS_ADD_BASE_MONEY)    then
		PlayerShop:ApplyMoney("immitbase_ok", g_nData);

	elseif(g_FrameInfo == FrameInfoList.PS_ADD_GAIN_MONEY)    then
		PlayerShop:ApplyMoney("immit_ok", g_nData);

	elseif(g_FrameInfo == FrameInfoList.SERVER_CONTROL)    then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name(Server_Script_Function_Set[1])
			Set_XSCRIPT_ScriptID(Server_Script_ID);
			Set_XSCRIPT_Parameter(0,Server_Return_1);
			Set_XSCRIPT_Parameter(1,Server_Return_2);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();

	elseif(g_FrameInfo == FrameInfoList.SERVER_CONTROL_EXT)    then
		local count = Server_Return_Params[0]
		Clear_XSCRIPT()
			Set_XSCRIPT_ScriptID(Server_Script_ID)
			Set_XSCRIPT_Function_Name(Server_Script_Function_Set[1])
			Set_XSCRIPT_ParamCount(count)
			for i=1, count do
				Set_XSCRIPT_Parameter(i-1,Server_Return_Params[i])
			end
		Send_XSCRIPT()

	elseif(g_FrameInfo == FrameInfoList.PS_ADD_STALL)    then
		PlayerShop:ChangeShopNum("add_ok");
	end

	if( g_FrameInfo == FrameInfoList.EQUIP_ITEM ) then
		MessageBox_OnOKClick();
		return;
	end

	if g_FrameInfo == FrameInfoList.JIYUAN_SHOP_CONFIRM then
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("buyitem")
		Set_XSCRIPT_ScriptID( 893113 )
		Set_XSCRIPT_Parameter( 0, g_CityData[3] ); 
		Set_XSCRIPT_Parameter( 1, g_CityData[1]  );  
		Set_XSCRIPT_ParamCount( 2 ); 
		Send_XSCRIPT()
	end
	
	if g_FrameInfo == FrameInfoList.FANLI_SHOP_CONFIRM then
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("buyitem")
		Set_XSCRIPT_ScriptID( 181000 )
		Set_XSCRIPT_Parameter( 0, g_CityData[3] ); 
		Set_XSCRIPT_Parameter( 1, g_CityData[1]  );  
		Set_XSCRIPT_ParamCount( 2 ); 
		Send_XSCRIPT()
	end

	--Xác nh§n giäi tán ðµi ngû add by WTT 20090212
	if g_FrameInfo == FrameInfoList.DISMISS_TEAM then
		Player:ConfirmDismissTeam()
		this:Hide()
		return
	end

	if g_FrameInfo == FrameInfoList.DART_ADJUST then
		if IsWindowShow("AnqiShuxing") or IsWindowShow("AnqiShuxingNEW") then
			MessageBox_Self_AdjustDart()
		end
		this:Hide()
		return
	end

	if g_FrameInfo == FrameInfoList.TRUST_FRIEND then
		DataPool : DelTrustFriend( g_currentIndex );
		this:Hide()
		return
	end

	if g_FrameInfo == FrameInfoList.TEAMBOARD_OPEN_DEL_CHECK then
		if g_TeamBoardWindow ~= -1 then
			TeamBoardDataPool:DelInfo(g_TeamBoardWindow);
			if g_TeamBoardWindow == 1 then
				CloseWindow("TeamPTZhaomuWindow")
			else
				CloseWindow("TeamPTFindWindow")
			end
		end
		this:Hide()
		return
	end

	if g_FrameInfo == FrameInfoList.KFS_RESET_GROWRATE then
		if IsWindowShow("WuhunSkillStudy") then
			if KFS_Data[1] == 1 then
				PlayerPackage:Kfs_Op_Do(11 , KFS_Data[2],0,1)
			elseif KFS_Data[1] == 2 then
				PlayerPackage:Kfs_Op_Do(12 , KFS_Data[2],0,1)
			end
		end
		this:Hide()
		return
	end

	if g_FrameInfo == FrameInfoList.SONGLIAOWAR_XXS_CANCELBUF_CONFIRM then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("CancelImpact");
			Set_XSCRIPT_ScriptID(502019);
			Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
		this:Hide()
		return
	end

	if g_FrameInfo == FrameInfoList.SONGLIAOWAR_REST_EXIT_CONFIRM then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("ExitRest")
			Set_XSCRIPT_ScriptID(502019)
			Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT();
		this:Hide()
		return
	end
	if(g_FrameInfo == FrameInfoList.CONFIRM_IMMIGRATION)    then
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SpouseImmigrationCallBack")
		Set_XSCRIPT_ScriptID(807012)
		Set_XSCRIPT_Parameter(0,ImmigArg1)
		Set_XSCRIPT_Parameter(1,ImmigArg2)
		Set_XSCRIPT_Parameter(2,1)
		Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	end
	if(g_FrameInfo == FrameInfoList.CONFIRM_CANCEL_IMMIGRATION)    then
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SpuoseCancelImmg_confirm")
		Set_XSCRIPT_ScriptID(807012)
		Set_XSCRIPT_Parameter(0,ImmigArg1)
		Set_XSCRIPT_Parameter(1,ImmigArg2)
		Set_XSCRIPT_Parameter(2,1)
		Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	end

	if g_FrameInfo == FrameInfoList.CONFIRM_FESTIVAL_SHOP then

		Player:Lua_AskBuyFestivalShopItem(tonumber(g_msgFrameVar[1]),1,g_msgFrameVar[2])
	end
	if g_FrameInfo == FrameInfoList.CONFIRM_EXTERIOR_FASHION001 then
		Exterior:LuaFnSaveExteriorAllChange(0)
	end
	if g_FrameInfo == FrameInfoList.CONFIRM_EXTERIOR_FASHION002 then
		Exterior:LuaFnExteriorFashionOperation(g_msgFrameVar[1], g_msgFrameVar[2], g_msgFrameVar[3], g_msgFrameVar[4])
	end 

	MessageBox_Self_OK_Clicked_Ex();
	this:Hide();
end

function MessageBox_Self_PetSyn_OK_Clicked()
	Pet:Syn_Do(g_CityData[1], g_CityData[2]);
	g_CityData = {};
end
--===============================================
--T× bö bày sÕp(IDCONCEL)
--===============================================
function MessageBox_Self_Cancel_Clicked(bClick)
	if( 1 == bClick ) then
		--AxTrace( 0, 0, bClick )
		if( PVPFLAG.ACCEPTDUEL == g_FrameInfo ) then
			DuelAccept( tostring( PVPFLAG.DuelName ), tostring( PVPFLAG.DuelGUID ), 0 )
		end
    end

	if ( g_FrameInfo == FrameInfoList.DISCARD_ITEM_FRAME ) then
		--Thông báo giäi phong töa
		DiscardItemCancelLocked();
	elseif ( g_FrameInfo == FrameInfoList.DISCARD_QUAL8ITEM_FRAME ) then
		DiscardItemCancelLocked();

    elseif ( g_FrameInfo == FrameInfoList.LOCK_ITEM_CONFIRM_FRAME ) then
		--Thông báo giäi tr× khóa
		CancelLockAfterConfirm();

	elseif ( g_FrameInfo == FrameInfoList.GUILD_CREATE_CONFIRM ) then
		Guild:CreateGuildConfirm(0);
	elseif ( g_FrameInfo == FrameInfoList.GUILD_DESTORY_CONFIRM ) then
		Guild:CreateGuildConfirm(0);
	elseif ( g_FrameInfo == FrameInfoList.GUILD_DIS_FIRSTMAN ) then
		this:Hide();
	elseif ( g_FrameInfo == FrameInfoList.GUILD_QUIT_CONFIRM ) then
		Guild:CreateGuildConfirm(0);

	elseif(g_FrameInfo == FrameInfoList.NET_CLOSE_MESSAGE) then
		QuitApplication("quit");
	elseif( g_FrameInfo == FrameInfoList.CITY_CONFIRM ) then
		MessageBox_Self_City_Cancel_Clicked();
	elseif(g_FrameInfo == FrameInfoList.YUANBAO_BUY_ITEM) then
		g_CityData = {};
	-- add by zchw
	elseif g_FrameInfo == FrameInfoList.CONFIRM_REMOVE_STALL then
		this:Hide();
	-- zchw for pet procreate
	elseif g_FrameInfo == FrameInfoList.PET_PROCREATE_PROMPT then
		if bClick == 1 then
			PushEvent(462, 1); --PETPROCREATE_KEY_STATE
		end
		this:Hide();
	elseif g_FrameInfo == FrameInfoList.CONFIRM_QIXI_QUEQIANG then
		this:Hide();
	elseif( g_FrameInfo == FrameInfoList.SAVE_STALL_INFO ) then
		if bClick == 1 then
			StallSale:CloseStall("cancel");
			-- add by zchw
			StallSale:CloseStallMessage();
		end
		-- add by zchw
		StallSale:CloseStallMessage();
	elseif( g_FrameInfo == FrameInfoList.PET_SYNC_CONFIRM ) then
		g_CityData = {};
--	elseif( g_FrameInfo == FrameInfoList.SERVER_CONTROL ) then
--		Clear_XSCRIPT();
--			Set_XSCRIPT_Function_Name(Server_Script_Function);
--			Set_XSCRIPT_ScriptID(Server_Script_ID);
--			Set_XSCRIPT_Parameter(0,Server_Return_1);
--			Set_XSCRIPT_Parameter(1,-1);
--			Set_XSCRIPT_ParamCount(2);
--		Send_XSCRIPT();
	elseif(g_FrameInfo == FrameInfoList.OPEN_IS_SELL_TO_RECSHOP) then
		if(Recycle_Bag_idx ~=nil and tonumber(Recycle_Bag_idx)>0) then
			PlayerShop:CancelSellItem2RecycleShop(Recycle_Bag_idx);
		end
	end

	--Hüy bö xóa bi¬u cäm thu phí
	if (g_FrameInfo == FrameInfoList.UNINSTALL_CHAT_FACE) then
		g_currentIndex = 0
	end


	if("NET_CLOSE" == g_LastEvent) then
		local ServerName=Variable:GetVariable("Login_ServerName")
		local SceneId = GetSceneID()
		if(SceneId~=nil and ServerName~= nil) then
			local keyValue = Player:SendReportMsg(ServerName,tostring(SceneId))
			g_LastEvent = ""
		end
	end

	if g_FrameInfo == FrameInfoList.SERVER_CONTROL and bClick == 1 then
		--Hüy bö RPC
		if Server_Script_Function_Set[2] and Server_Script_Function_Set[2] ~= "" then
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name(Server_Script_Function_Set[2])
				Set_XSCRIPT_ScriptID(Server_Script_ID);
				Set_XSCRIPT_Parameter(0,Server_Return_1);
				Set_XSCRIPT_Parameter(1,Server_Return_2);
				Set_XSCRIPT_ParamCount(2);
			Send_XSCRIPT();
		end
	end

	if g_FrameInfo == FrameInfoList.CONFIRM_IMMIGRATION   and bClick == 1 then
		--Hüy di dân
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SpouseImmigrationCallBack")
		Set_XSCRIPT_ScriptID(807012)

		Set_XSCRIPT_Parameter(0,ImmigArg1)
		Set_XSCRIPT_Parameter(1,ImmigArg2)
		Set_XSCRIPT_Parameter(2,0)
		Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	end
	if g_FrameInfo == FrameInfoList.CONFIRM_CANCEL_IMMIGRATION   and bClick == 1 then
		--Hüy di dân
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SpuoseCancelImmg_confirm")
		Set_XSCRIPT_ScriptID(807012)
		Set_XSCRIPT_Parameter(0,ImmigArg1)
		Set_XSCRIPT_Parameter(1,ImmigArg2)
		Set_XSCRIPT_Parameter(2,0)
		Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	end

	this:Hide();


end

function MessageBox_Self_Help()
	if( g_FrameInfo == FrameInfoList.NET_CLOSE_MESSAGE ) then
		Helper:GotoHelper( "61" );
	else
		Helper:GotoHelper("*MessageBox_Self");
	end
end


function MessageBox_Self_ShowDart()
	if (Dart_Data[1] >=1 and Dart_Data[1] <= 5) then
		MessageBox_Self_Text:SetText( "#{FBSJ_090421_2}" ); --Th¥n Di®c ThÕch
	elseif (Dart_Data[1] == 6) then
		MessageBox_Self_Text:SetText( "#{FBSJ_090421_1}" ); --Vong Vô ThÕch
	elseif (Dart_Data[1] == 7) then
		MessageBox_Self_Text:SetText( "#{FBSJ_090421_5}" ); --Bách Thúy Th¥n Ng÷c
	elseif (Dart_Data[1] == 8) then
		MessageBox_Self_Text:SetText( "#{FBSJ_090421_4}" ); --Thiên Thúy Th¥n Ng÷c
	elseif (Dart_Data[1] == 9) then
		MessageBox_Self_Text:SetText( "#{FBSJ_090421_3}" ); --Døc Höa ThÕch
	end

	MessageBox_Self_DragTitle:SetText("");
	MessageBox_Self_UpdateRect();

	this:Show();
	MessageBox_Self_OK_Button:Show();
	MessageBox_Self_Cancel_Button:Show();
end


function MessageBox_Self_AdjustDart()
	if (Dart_Data[1] >=1 and Dart_Data[1] <= 5) then
		DataPool:DarkAdjustAttr(Dart_Data[2], Dart_Data[1], 1);	--Th¥n Di®c ThÕch
	elseif (Dart_Data[1] == 6) then
		--Data Pool:Dark Adjust Skill(Dart_Data[ 2 ] , 1 ); --Vong Vô ThÕch
		--T¦y kÛ nång
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("DarkSkillAdjustForBagItem");
			Set_XSCRIPT_ScriptID(332207);
			Set_XSCRIPT_Parameter(0,Dart_Data[2]);
			Set_XSCRIPT_Parameter(1,1);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
	elseif (Dart_Data[1] == 7) then
		DataPool:DarkResetQuality(Dart_Data[2], 1, 1);    --Bách Thúy Th¥n Ng÷c
	elseif (Dart_Data[1] == 8) then
		DataPool:DarkResetQuality(Dart_Data[2], 2, 1);    --Thiên Thúy Th¥n Ng÷c
	elseif (Dart_Data[1] == 9) then
		DataPool:DarkReset(Dart_Data[2], 1);		--Døc Höa ThÕch
	end
end

function MessageBox_GetNeedUseConfirmItemShowTxt( itemTblIdx )
	--L¤y nµi dung hi¬n th¸
	for _, item in UseConfirmItemShowTxt do
		if ( itemTblIdx == item.idx ) then
			return item.txt;
		end
	end
	return nil;
end

function MessageBox_Self_WHWG_Active_Confirm()

	MessageBox_Self_DragTitle:SetText("")

	local wgID = Dart_Data[1]
	
	local strName = DataPool:LuaFnGetWHWGInfo(wgID, "Name")
	local need_item = DataPool:LuaFnGetWHWGInfo(wgID, "ActiveItem")
	local need_item_count = DataPool:LuaFnGetWHWGInfo(wgID, "ActiveItemCount")
	local need_money = DataPool:LuaFnGetWHWGInfo(wgID, "ActiveCost")
	local item_name = DataPool:LuaFnGetItemNameByTableIndex(need_item)
	
	local strTemp = ScriptGlobal_Format("#{WH_210223_82}", tostring(strName), tostring(need_item_count), tostring(item_name), tostring(need_money))	
	MessageBox_Self_Text:SetText(strTemp)
	
	MessageBox_Self_UpdateRect()

	this:Show()
	MessageBox_Self_OK_Button:Show()
	MessageBox_Self_Cancel_Button:Show()
	
	
end

function MessageBox_Self_ExteriorRide_Confirm(flag)
	
	if flag == 0 then
		g_FrameInfo = FrameInfoList.EXTERIOR_RIDE_EQUIP_CONFIRM
	else
		g_FrameInfo = FrameInfoList.EXTERIOR_RIDE_ITEM_CONFIRM
	end
	
	MessageBox_Self_DragTitle:SetText("")
	
	local nExteriorID = g_msgFrameVar[3]
	local nLeftTime = g_msgFrameVar[4]
	local nAddLimitTime = g_msgFrameVar[5]
	
	local strName = Exterior:LuaFnGetExteriorRideInfo(nExteriorID, "Name")
	
	local strTemp = ""
	if nLeftTime > 0 then
		--T÷a kÜ vînh cØu
		if nAddLimitTime < 0 then
			--Sau khi sØ døng v§t ph¦m thành công, có th¬ biªn AAA thành t÷a kÏ vînh cØu, các hÕ xác ð¸nh mu¯n sØ døng?
			strTemp = ScriptGlobal_Format("#{WGTJ_200617_67}", strName)
		else
			if nLeftTime + nAddLimitTime*60 > 365*24*60*60 then			
				strTemp = ScriptGlobal_Format("#{WGTJ_201222_115}", strName)
			else
				local strAddTime = ""
				if nAddLimitTime >= 1440 then
					local nAddDay = math.floor(nAddLimitTime / 1440)
					strAddTime = ScriptGlobal_Format("#{WGTJ_201222_94}", tostring(nAddDay))
				elseif nAddLimitTime >= 60 then
					local nAddHour = math.floor(nAddLimitTime / 60)
					strAddTime = ScriptGlobal_Format("#{WGTJ_201222_95}", tostring(nAddHour))
				else
					strAddTime = "#{WGTJ_201222_96}"
				end
				strTemp = ScriptGlobal_Format("#{WGTJ_201222_36}", strName, strAddTime)
			end
		end
	else
		--T÷a kÜ vînh cØu
		if nAddLimitTime < 0 then
			--Sau khi sØ døng v§t ph¦m thành công, có th¬ biªn AAA thành t÷a kÏ vînh cØu, các hÕ xác ð¸nh mu¯n sØ døng?
			strTemp = ScriptGlobal_Format("#{WGTJ_200617_67}", strName)
		else
			local strAddTime = ""
			if nAddLimitTime >= 1440 then
				local nAddDay = math.floor(nAddLimitTime / 1440)
				strAddTime = ScriptGlobal_Format("#{WGTJ_201222_94}", tostring(nAddDay))
			elseif nAddLimitTime >= 60 then
				local nAddHour = math.floor(nAddLimitTime / 60)
				strAddTime = ScriptGlobal_Format("#{WGTJ_201222_95}", tostring(nAddHour))
			else
				strAddTime = "#{WGTJ_201222_96}"
			end
			strTemp = ScriptGlobal_Format("#{WGTJ_201222_38}", strName, strAddTime)
		end
	end	
	
	MessageBox_Self_Text:SetText(strTemp)
	
	this:Show()
end

function MessageBox_Self_PetSoulAddlife_Confirm()
	
	g_FrameInfo = FrameInfoList.PETSOUL_ADDLIFE_CONFIRM
	
	MessageBox_Self_DragTitle:SetText("")
	MessageBox_Self_Text:SetText("#{SHXT_20211230_105}")
	
	this:Show()
end

function MessageBox_Self_PetPetSoulSmash_ConfirmLevel()
	
	g_FrameInfo = FrameInfoList.PETSOUL_SMASH_CONFIRMLEVEL
	
	MessageBox_Self_DragTitle:SetText("")
	MessageBox_Self_Text:SetText("#{SHXT_221104_9}")
	
	this:Show()
end

function MessageBox_Self_PetPetSoulSmash_ConfirmQual()
	
	g_FrameInfo = FrameInfoList.PETSOUL_SMASH_CONFIRMQUAL
	
	MessageBox_Self_DragTitle:SetText("")
	MessageBox_Self_Text:SetText("#{SHXT_20211230_139}")
	
	this:Show()
end

function MessageBox_Self_PetPetSoulLevelDown_Confirm()
	
	g_FrameInfo = FrameInfoList.PETSOUL_LEVELDOWN_CONFIRM
	
	MessageBox_Self_DragTitle:SetText("")
	MessageBox_Self_Text:SetText("#{SHXT_20211230_286}")
	
	this:Show()
end

function MessageBox_Self_QTESignInClose_Confirm()
	
	g_FrameInfo = FrameInfoList.CONFIRM_QTESIGNIN_CLOSE
	
	MessageBox_Self_DragTitle:SetText("")
	MessageBox_Self_Text:SetText("#{BBYJ_220104_65}")
	MessageBox_Self_OK_Button:Show();
	MessageBox_Self_Cancel_Button:Show()
	MessageBox_Self_UpdateRect()
	this:Show()
end

function MessageBox_Self_UnlockExteriorPoss_Confirm()
	
	g_FrameInfo = FrameInfoList.UNLOCK_EXTERIOR_POSS_CONFIRM	
	MessageBox_Self_DragTitle:SetText("")
	
	local nExteriorID = g_msgFrameVar[1]

	local strName = Exterior:LuaFnGetExteriorRideInfo(nExteriorID, "Name")
	local need_item = Exterior:LuaFnGetExteriorPossInfo(nExteriorID, "NeedItem")
	local need_item_count = Exterior:LuaFnGetExteriorPossInfo(nExteriorID, "NeedCount")
	
	local name, icon = LifeAbility:GetPrescr_Material(need_item)
	
	local strTemp = ScriptGlobal_Format("#{SHRH_20220427_49}", tostring(need_item_count), name)
	
	MessageBox_Self_Text:SetText(strTemp)
	
	this:Show()
end

function MessageBox_Self_ExteriorWeapon_Confirm()

	g_FrameInfo = FrameInfoList.EXTERIOR_WEAPON_ITEM_CONFIRM
	
	MessageBox_Self_DragTitle:SetText("")
	
	local nExteriorID = g_msgFrameVar[3]
	local nLeftTime = g_msgFrameVar[4]
	local nAddLimitTime = g_msgFrameVar[5]
	
	local strName = Exterior:LuaFnGetExteriorWeaponInfo(nExteriorID, "Name")
	
	local bOverLoad = 0
	local nRealAddTime = nAddLimitTime
	--Huy­n Vû Hi®u lñc s¡p kªt thúc 365 ngày
	if nLeftTime + nAddLimitTime > 31536000 then
		nRealAddTime = 31536000 - nLeftTime
		bOverLoad = 1
	end
	
	local strTemp = ""
	if nLeftTime > 0 then
		--Vînh cØu
		if nAddLimitTime < 0 then
			strTemp = ScriptGlobal_Format("#{HSWQ_20220607_16}", strName)
		else			
			if bOverLoad == 1 then
				strTemp = ScriptGlobal_Format("#{HSWQ_20220607_62}", strName)			
			else
				local strAddTime = ""			
				if nAddLimitTime >= 86400 then
					local nAddDay = math.floor(nAddLimitTime / 86400)
					strAddTime = tostring(nAddDay)
				elseif nAddLimitTime >= 3600 then
				--	local nAddHour = math.floor(nAddLimitTime / 3600)
				--	strAddTime = ScriptGlobal_Format("#{WGTJ_201222_95}", tostring(nAddHour))
				else
				--	strAddTime = "#{WGTJ_201222_96}"
				end
				strTemp = ScriptGlobal_Format("#{HSWQ_20220607_10}", strName, strAddTime)			
			end
		end
	else
		--Vînh cØu
		if nAddLimitTime < 0 then
			strTemp = ScriptGlobal_Format("#{HSWQ_20220607_16}", strName)
		else
			local strAddTime = ""
			if nAddLimitTime >= 86400 then
				local nAddDay = math.floor(nAddLimitTime / 86400)
				strAddTime = tostring(nAddDay)
			elseif nAddLimitTime >= 3600 then
			--	local nAddHour = math.floor(nAddLimitTime / 3600)
			--	strAddTime = ScriptGlobal_Format("#{WGTJ_201222_95}", tostring(nAddHour))
			else
			--	strAddTime = "#{WGTJ_201222_96}"
			end
			strTemp = ScriptGlobal_Format("#{HSWQ_20220607_10}", strName, strAddTime)
		end
	end	
	
	MessageBox_Self_Text:SetText(strTemp)
	
	this:Show()
end

function MessageBox_Self_QixidakaAbandon_Confirm()
	g_FrameInfo = FrameInfoList.QIXIDAKA_MISSIN_ABANDON
	if g_msgFrameVar[1] == 1 then
		MessageBox_Self_Text:SetText("#{QXDK_20220623_67}")
	else
		MessageBox_Self_Text:SetText("#{QXDK_20220623_70}")
	end
	MessageBox_Self_DragTitle:SetText("")
	
	MessageBox_Self_OK_Button:Show();
	MessageBox_Self_Cancel_Button:Show()
	MessageBox_Self_UpdateRect()
	this:Show()
end

function MessageBox_Self_ClearVar()
	for i = 1,8 do
		g_msgFrameVar[i] = 0
	end
end

--================================================
--Khôi phøc v¸ trí tß½ng ð¯i m£c ð¸nh cüa giao di®n
--================================================
function MessageBox_Self_Frame_On_ResetPos()
  MessageBox_Self_Frame:SetProperty("UnifiedPosition", g_MessageBox_Self_Frame_UnifiedPosition);
end

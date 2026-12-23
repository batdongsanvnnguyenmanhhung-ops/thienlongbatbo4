-- s¯ li®u trong ao ð¸nh nghîa trang b¸ s¯ li®u.
--HEQUIP_WEAPON		=0,		//vû khí	WEAPON
--HEQUIP_CAP			=1,		//mû	DEFENCE
--HEQUIP_ARMOR		=2,		//Y Phøc	DEFENCE
--HEQUIP_CUFF			=3,		//Hµ Uy­n	DEFENCE
--HEQUIP_BOOT			=4,		//hài	DEFENCE
--HEQUIP_SASH			=5,		//ðai lßng	ADORN
--HEQUIP_RING			=6,		//nhçn	ADORN
--HEQUIP_NECKLACE	=7,		//vòng c±	ADORN
--HEQUIP_RIDER		=8,		//ám khí	ADORN
--HEQUIP_BAG			=9,		//b÷c hành lý
--HEQUIP_BOX			=10,	//tß½ng cách
--HEQUIP_RING_2		=11,	//ngß¶i thÑ hai nhçn	ADORN
--HEQUIP_CHARM		=12,	//Hµ Phù				ADORN
--HEQUIP_CHARM_2	=13,	//ngß¶i thÑ hai Hµ Phù	ADORN
--HEQUIP_WRIST		=14,	//Hµ Uy­n				ADORN
--HEQUIP_SHOULDER	=15,	//Hµ Kiên				DEFENCE
--HEQUIP_DRESS		=16,	//trang phøc m¯t				DEFENCE
--HEQUIP_RESERVE	=17,	//Dñ Lßu 1
--HEQUIP_RESERVE_2=18,	//Dñ Lßu 2


--------------------------------------------------------------------------------
-- trang b¸ cái nút s¯ li®u ð¸nh nghîa
--
local  g_WEAPON;		--??
local  g_ARMOR;			--??
local  g_CAP;				--??
local  g_CUFF;			--??
local  g_BOOT;			--?
local  g_RING;			--??
local  g_SASH;			--??
local  g_NECKLACE;	--??
local  g_Dark;			--??
local  g_RING_2;		--??2
local  g_CHARM;			--??
local  g_CHARM_2;		--??2
local  g_WRIST;			--??
local  g_SHOULDER;	--??
local  g_LONGWEN;			--??
local  g_RL;			--????

local  g_EquipMask ={}
---------------------------------------------------------------------------------
-- ðªm ð¸nh nghîa
--

local g_RemainPoint 			= 0;	-- ????
local g_CurExperience 	  = 0;	-- ??????
local g_RequireExperience = 0;  -- ??????

local g_AddStr = 0;					-- ???????????.
local g_AddSpr = 0;					-- ???????????.
local g_AddCon = 0;					-- ???????????.
local g_AddInt = 0;					-- ???????????.
local g_AddDex = 0;					-- ???????????.

local g_CurRemainPoint = 0;				-- ????????

-- hay không Tá Khai danh hi®u m£t biên
local g_bOpenTitleDlg = 0;
local SELFEQUIP_TAB_TEXT = {};
--modify by guochenshu for:82982
--local LEVEL_MAX_ENABLE =149;	--l¾n nh¤t cho phép c¤p b§c
local LEVEL_MAX_ENABLE =129;	--?????????119


local g_PropertyTable = {}

local g_XiulianTipTable = {"#{XL_XML_90}","#{XL_XML_91}","#{XL_XML_92}","#{XL_XML_93}","#{XL_XML_94}"
							,"#{XL_XML_95}","#{XL_XML_96}","#{XL_XML_97}","#{XL_XML_98}","#{XL_XML_99}"
							,"#{XL_XML_100}"}

local g_SelfEquip_Gem_Check_Buttons_red   = {}  --- ?????????
local g_SelfEquip_Gem_Check_Buttons_green = {}  --- ?????????
local g_SelfEquip_Gem_Check_Buttons_BK    = {}  --- ??????????????????
local g_SelfEquip_Gem_Contain_Num   = 16
--------------------------------------------
-- cung c¤p dài ¤n tä ki®n tiªn hành ngay cä thêm công nång	-- HenryFour@2010-04-16
local g_AutoClick_BtnFlag = -1			-- ????????????????
local g_AutoClickTimer_Step = 100		-- ????(??)???? Click ??
local g_AutoClick_FunList = {}			-- ????? Timer ?????????????
local g_AutoClick_Going = -1			-- ????????????(???LButton???X?Timer????, ????? g_AutoClickTimer_Step * X ??????????, ?????????????????????)

local g_SelfEquip_LevelLock_IsSetTimer = 0;

--m£t biên tß½ng ð¯i v¸ trí
local g_SelfEquip_Frame_UnifiedXPosition;
local g_SelfEquip_Frame_UnifiedYPosition;

local g_NeedTipID = -1
local g_NeedTipText = -1
local g_CurActFlashType = 0
local g_ShowLevelUp = 0

local g_CurSelInfantIndex = 0;			--????????????index

local m_EnchanceLevel =  { 360 , 480 , 600 , 720}

local m_ZhiZunAnimate = {}

local 	g_ElementsValueName = {

	[ 1 ] = {
		"#{ZZZB_150811_166}",
		"#{ZZZB_150811_167}",
		"#{ZZZB_150811_168}",
		"#{ZZZB_150811_169}",
	},

	[ 2 ] = {
		"#{ZZZB_150811_176}",
		"#{ZZZB_150811_177}",
		"#{ZZZB_150811_178}",
		"#{ZZZB_150811_179}",
		"#{ZZZB_150811_172}",
		"#{ZZZB_150811_173}",
		"#{ZZZB_150811_174}",
		"#{ZZZB_150811_175}",
	},

	[ 3 ] = {
		"#{ZYYH_120824_19}",
	},

	[ 4 ] = {
		"#{ZZZB_150811_182}",
		"#{ZZZB_150811_183}",
	},

	[ 5 ] = {
		"#{ZYYH_120824_18}",
	},

}

local g_SelfEquip_BW_Level = 
{
[0] = { name= "#{BWDH_210908_01}"},
[1] = { name= "#{BWPH_180815_03}"},
[2] = { name= "#{BWPH_180815_04}"},
}

local g_SelfEquip_BW_Image =
{
[0] = 
	{
		[1] = {HoverImage="set:BW_Match20 image:que1_Hover", NormalImage="set:BW_Match20 image:que1_Normal", PushedImage="set:BW_Match20 image:que1_Pushed",},
		[2] = {HoverImage="set:BW_Match20 image:que2_Hover", NormalImage="set:BW_Match20 image:que2_Normal", PushedImage="set:BW_Match20 image:que2_Pushed",},
		[3] = {HoverImage="set:BW_Match20 image:que3_Hover", NormalImage="set:BW_Match20 image:que3_Normal", PushedImage="set:BW_Match20 image:que3_Pushed",},
		[4] = {HoverImage="set:BW_Match20 image:que4_Hover", NormalImage="set:BW_Match20 image:que4_Normal", PushedImage="set:BW_Match20 image:que4_Pushed",},
		[5] = {HoverImage="set:BW_Match20 image:que5_Hover", NormalImage="set:BW_Match20 image:que5_Normal", PushedImage="set:BW_Match20 image:que5_Pushed",},
--		[6] = {HoverImage="set:BW_Match20 image:que6_Hover", NormalImage="set:BW_Match20 image:que6_Normal", PushedImage="set:BW_Match20 image:que6_Pushed",},
		[6] = {HoverImage="set:BW_Match20 image:que7_Hover", NormalImage="set:BW_Match20 image:que7_Normal", PushedImage="set:BW_Match20 image:que7_Pushed",},
	},
[1] = 
	{
		[1] = {HoverImage="set:BW_Match1 image:Eagle01_Hover", NormalImage="set:BW_Match1 image:Eagle01_Normal", PushedImage="set:BW_Match1 image:Eagle01_Pushed",},
		[2] = {HoverImage="set:BW_Match2 image:Eagle02_Hover", NormalImage="set:BW_Match2 image:Eagle02_Normal", PushedImage="set:BW_Match2 image:Eagle02_Pushed",},
		[3] = {HoverImage="set:BW_Match2 image:Eagle03_Hover", NormalImage="set:BW_Match2 image:Eagle03_Normal", PushedImage="set:BW_Match2 image:Eagle03_Pushed",},
		[4] = {HoverImage="set:BW_Match2 image:Eagle04_Hover", NormalImage="set:BW_Match2 image:Eagle04_Normal", PushedImage="set:BW_Match2 image:Eagle04_Pushed",},
		[5] = {HoverImage="set:BW_Match2 image:Eagle05_Hover", NormalImage="set:BW_Match2 image:Eagle05_Normal", PushedImage="set:BW_Match2 image:Eagle05_Pushed",},
--		[6] = {HoverImage="set:BW_Match2 image:Eagle06_Hover", NormalImage="set:BW_Match2 image:Eagle06_Normal", PushedImage="set:BW_Match2 image:Eagle06_Pushed",},
		[6] = {HoverImage="set:BW_Match2 image:Eagle07_Hover", NormalImage="set:BW_Match2 image:Eagle07_Normal", PushedImage="set:BW_Match2 image:Eagle07_Pushed",},
	},
	
[2] = 
	{
		[1] = {HoverImage="set:BW_Match1 image:Dragon01_Hover", NormalImage="set:BW_Match1 image:Dragon01_Normal", PushedImage="set:BW_Match1 image:Dragon01_Pushed",},
		[2] = {HoverImage="set:BW_Match1 image:Dragon02_Hover", NormalImage="set:BW_Match1 image:Dragon02_Normal", PushedImage="set:BW_Match1 image:Dragon02_Pushed",},
		[3] = {HoverImage="set:BW_Match1 image:Dragon03_Hover", NormalImage="set:BW_Match1 image:Dragon03_Normal", PushedImage="set:BW_Match1 image:Dragon03_Pushed",},
		[4] = {HoverImage="set:BW_Match1 image:Dragon04_Hover", NormalImage="set:BW_Match1 image:Dragon04_Normal", PushedImage="set:BW_Match1 image:Dragon04_Pushed",},
		[5] = {HoverImage="set:BW_Match1 image:Dragon05_Hover", NormalImage="set:BW_Match1 image:Dragon05_Normal", PushedImage="set:BW_Match1 image:Dragon05_Pushed",},
--		[6] = {HoverImage="set:BW_Match1 image:Dragon06_Hover", NormalImage="set:BW_Match1 image:Dragon06_Normal", PushedImage="set:BW_Match1 image:Dragon06_Pushed",},
		[6] = {HoverImage="set:BW_Match1 image:Dragon07_Hover", NormalImage="set:BW_Match1 image:Dragon07_Normal", PushedImage="set:BW_Match1 image:Dragon07_Pushed",},
	},
}

local g_SelfEquip_BW_Dw1_Name = 
{
[1] = "#{BWDH_180804_131}",
[2] = "#{BWDH_180804_132}",
[3] = "#{BWDH_180804_133}",
[4] = "#{BWDH_180804_134}",
[5] = "#{BWDH_180804_135}",
[6] = "#{BWDH_180804_136}",
}

local g_SelfEquip_BW_Dw2_Name = 
{
[1] = "#{BWDH_180804_141}",
[2] = "#{BWDH_180804_140}",
[3] = "#{BWDH_180804_139}",
[4] = "#{BWDH_180804_138}",
[5] = "#{BWDH_180804_137}",
}

local g_SelfEquip_BW_Dw2_NameYellow = 
{
[1] = "#{BWDH_180804_175}",
[2] = "#{BWDH_180804_174}",
[3] = "#{BWDH_180804_173}",
[4] = "#{BWDH_180804_172}",
[5] = "#{BWDH_180804_171}",
}

local g_SelfEquip_PrettyImage =
{
    [1] = {"set:Pretty01 image:Normal_1","set:Pretty01 image:Pushed_1","set:Pretty01 image:Hover_1"},
    [2] = {"set:Pretty01 image:Normal_2","set:Pretty01 image:Pushed_2","set:Pretty01 image:Hover_2"},
    [3] = {"set:Pretty01 image:Normal_3","set:Pretty01 image:Pushed_3","set:Pretty01 image:Hover_3"},
    [4] = {"set:Pretty01 image:Normal_4","set:Pretty01 image:Pushed_4","set:Pretty01 image:Hover_4"},
    [5] = {"set:Pretty01 image:Normal_5","set:Pretty01 image:Pushed_5","set:Pretty01 image:Hover_5"},
    [6] = {"set:Pretty01 image:Normal_6","set:Pretty01 image:Pushed_6","set:Pretty01 image:Hover_6"},
    [7] = {"set:Pretty01 image:Normal_7","set:Pretty01 image:Pushed_7","set:Pretty01 image:Hover_7"},
    [8] = {"set:Pretty01 image:Normal_8","set:Pretty01 image:Pushed_8","set:Pretty01 image:Hover_8"},
    [9] = {"set:Pretty01 image:Normal_9","set:Pretty01 image:Pushed_9","set:Pretty01 image:Hover_9"},
    [10] = {"set:Pretty01 image:Normal_10","set:Pretty01 image:Pushed_10","set:Pretty01 image:Hover_10"},
	[11] = {"set:Pretty01 image:Normal_11","set:Pretty01 image:Pushed_11","set:Pretty01 image:Hover_11"},
}

local g_SelfEquip_SectTitleLevel = 
{
	[0] = { tips = "0", image = "set:SectTitle image:SectTitle_M0_Normal", push = "set:SectTitle image:SectTitle_M0_Pushed", hover = "set:SectTitle image:SectTitle_M0_Hover" },
	[1] = { tips = "1", image = "set:SectTitle image:SectTitle_M1_Normal", push = "set:SectTitle image:SectTitle_M1_Pushed", hover = "set:SectTitle image:SectTitle_M1_Hover" },
	[2] = { tips = "2", image = "set:SectTitle image:SectTitle_M2_Normal", push = "set:SectTitle image:SectTitle_M2_Pushed", hover = "set:SectTitle image:SectTitle_M2_Hover" },
	[3] = { tips = "3", image = "set:SectTitle image:SectTitle_M3_Normal", push = "set:SectTitle image:SectTitle_M3_Pushed", hover = "set:SectTitle image:SectTitle_M3_Hover" },
	[4] = { tips = "4", image = "set:SectTitle image:SectTitle_M4_Normal", push = "set:SectTitle image:SectTitle_M4_Pushed", hover = "set:SectTitle image:SectTitle_M4_Hover" },
	[5] = { tips = "5", image = "set:SectTitle image:SectTitle_M5_Normal", push = "set:SectTitle image:SectTitle_M5_Pushed", hover = "set:SectTitle image:SectTitle_M5_Hover" },
	[6] = { tips = "6", image = "set:SectTitle image:SectTitle_M6_Normal", push = "set:SectTitle image:SectTitle_M6_Pushed", hover = "set:SectTitle image:SectTitle_M6_Hover" },
	[7] = { tips = "7", image = "set:SectTitle image:SectTitle_M7_Normal", push = "set:SectTitle image:SectTitle_M7_Pushed", hover = "set:SectTitle image:SectTitle_M7_Hover" },
	[8] = { tips = "8", image = "set:SectTitle image:SectTitle_M8_Normal", push = "set:SectTitle image:SectTitle_M8_Pushed", hover = "set:SectTitle image:SectTitle_M8_Hover" },
	[9] = { tips = "9", image = "set:SectTitle image:SectTitle_M9_Normal", push = "set:SectTitle image:SectTitle_M9_Pushed", hover = "set:SectTitle image:SectTitle_M9_Hover" },
	[10] = { tips = "10", image = "set:SectTitle image:SectTitle_M10_Normal", push = "set:SectTitle image:SectTitle_M10_Pushed", hover = "set:SectTitle image:SectTitle_M10_Hover" },
	[11] = { tips = "11", image = "set:SectTitle image:SectTitle_M11_Normal", push = "set:SectTitle image:SectTitle_M11_Pushed", hover = "set:SectTitle image:SectTitle_M11_Hover" },
	[12] = { tips = "12", image = "set:SectTitle image:SectTitle_M12_Normal", push = "set:SectTitle image:SectTitle_M12_Pushed", hover = "set:SectTitle image:SectTitle_M12_Hover" },
	[13] = { tips = "13", image = "set:SectTitle image:SectTitle_M13_Normal", push = "set:SectTitle image:SectTitle_M13_Pushed", hover = "set:SectTitle image:SectTitle_M13_Hover" },
	[14] = { tips = "14", image = "set:SectTitle image:SectTitle_M14_Normal", push = "set:SectTitle image:SectTitle_M14_Pushed", hover = "set:SectTitle image:SectTitle_M14_Hover" },
	[15] = { tips = "15", image = "set:SectTitle image:SectTitle_M15_Normal", push = "set:SectTitle image:SectTitle_M15_Pushed", hover = "set:SectTitle image:SectTitle_M15_Hover" },
	[16] = { tips = "16", image = "set:SectTitle image:SectTitle_M16_Normal", push = "set:SectTitle image:SectTitle_M16_Pushed", hover = "set:SectTitle image:SectTitle_M16_Hover" },
	[17] = { tips = "17", image = "set:SectTitle image:SectTitle_M17_Normal", push = "set:SectTitle image:SectTitle_M17_Pushed", hover = "set:SectTitle image:SectTitle_M17_Hover" },
	[18] = { tips = "18", image = "set:SectTitle image:SectTitle_M18_Normal", push = "set:SectTitle image:SectTitle_M18_Pushed", hover = "set:SectTitle image:SectTitle_M18_Hover" },
	[19] = { tips = "19", image = "set:SectTitle image:SectTitle_M19_Normal", push = "set:SectTitle image:SectTitle_M19_Pushed", hover = "set:SectTitle image:SectTitle_M19_Hover" },
	[20] = { tips = "20", image = "set:SectTitle image:SectTitle_M20_Normal", push = "set:SectTitle image:SectTitle_M20_Pushed", hover = "set:SectTitle image:SectTitle_M20_Hover" },
}


function SelfEquip_PreLoad()
	-- Tá Khai m£t biên
	this:RegisterEvent("OPEN_EQUIP",true);

	-- ðóng cØa m£t biên
	this:RegisterEvent("CLOSE_EQUIP",false);

	--r¶i ði trß¶ng cänh, tñ ðµng ðóng cØa
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);

	-- ð±i m¾i trang b¸
	this:RegisterEvent("REFRESH_EQUIP",false);

	this:RegisterEvent("UNIT_HP",false);
	this:RegisterEvent("UNIT_MAX_HP",false);
	this:RegisterEvent("UNIT_MP",false);
	this:RegisterEvent("UNIT_MAX_MP",false);
	this:RegisterEvent("UNIT_RAGE",false);			-- ????
	this:RegisterEvent("UNIT_ENG",false);			-- ????
	this:RegisterEvent("UNIT_MAX_ENG",false);			-- ????

	this:RegisterEvent("UNIT_EXP",false);
	this:RegisterEvent("UNIT_LEVEL",false);
	this:RegisterEvent("UNIT_MAX_EXP",false);
	this:RegisterEvent("UNIT_STR",false);
	this:RegisterEvent("UNIT_SPR",false);
	this:RegisterEvent("UNIT_CON",false);
	this:RegisterEvent("UNIT_INT",false);
	this:RegisterEvent("UNIT_DEX",false);
	this:RegisterEvent("UNIT_POINT_REMAIN",false);
	this:RegisterEvent("UNIT_XIULIAN_STR",false);
	this:RegisterEvent("UNIT_XIULIAN_SPR",false);
	this:RegisterEvent("UNIT_XIULIAN_CON",false);
	this:RegisterEvent("UNIT_XIULIAN_INT",false);
	this:RegisterEvent("UNIT_XIULIAN_DEX",false);

	this:RegisterEvent("UNIT_ATT_PHYSICS",false);
	this:RegisterEvent("UNIT_ATT_MAGIC",false);
	this:RegisterEvent("UNIT_DEF_PHYSICS",false);
	this:RegisterEvent("UNIT_DEF_MAGIC",false);
	this:RegisterEvent("UNIT_HIT",false);
	this:RegisterEvent("UNIT_MISS",false);
	this:RegisterEvent("UNIT_CRITICAL_ATTACK",false);
	this:RegisterEvent("UNIT_CRITICAL_DEFENCE",false);
	this:RegisterEvent("CUR_TITLE_CHANGED",false); 		--??????
	this:RegisterEvent("UNIT_XIULIAN_ATT_PHYSICS",false);
	this:RegisterEvent("UNIT_XIULIAN_ATT_MAGIC",false);
	this:RegisterEvent("UNIT_XIULIAN_DEF_PHYSICS",false);
	this:RegisterEvent("UNIT_XIULIAN_DEF_MAGIC",false);
	this:RegisterEvent("UNIT_XIULIAN_HIT",false);
	this:RegisterEvent("UNIT_XIULIAN_MISS",false);

	this:RegisterEvent("UNIT_DEF_COLD",false);				--????
	this:RegisterEvent("UNIT_DEF_FIRE",false);
	this:RegisterEvent("UNIT_DEF_LIGHT",false);
	this:RegisterEvent("UNIT_DEF_POSION",false);
	this:RegisterEvent("UNIT_MENPAI",false);

	this:RegisterEvent("UNIT_ATT_COLD",false);				--????
	this:RegisterEvent("UNIT_ATT_FIRE",false);
	this:RegisterEvent("UNIT_ATT_LIGHT",false);
	this:RegisterEvent("UNIT_ATT_POSION",false);

	this:RegisterEvent("UNIT_RESISTOTHER_COLD",false);			--????
	this:RegisterEvent("UNIT_RESISTOTHER_FIRE",false);
	this:RegisterEvent("UNIT_RESISTOTHER_LIGHT",false);
	this:RegisterEvent("UNIT_RESISTOTHER_POSION",false);

	this:RegisterEvent("UNIT_VIGOR",false);		-- ?????
	this:RegisterEvent("UNIT_ENERGY",false);	-- ?????


	this:RegisterEvent("GUILD_SHOW_MYGUILDNAME",false); --??????


	-- thü ðµng ði«u chïnh ðªm thành công
	this:RegisterEvent("MANUAL_ATTR_SUCCESS_EQUIP",false);

	this:RegisterEvent("UPDATE_DUR",false);

	this:RegisterEvent("SEX_CHANGED",false);

	-- FakeObjectmô hình m£t biên bài xích nhau
	this:RegisterEvent("OPEN_YB_SHOP_FITTING",false)
	this:RegisterEvent("OPEN_SHOP_FITTING",false);						-- ???????
	this:RegisterEvent("OPEN_DRESS_PAINT_FITTING",false);			-- ???????
	this:RegisterEvent("OPEN_DRESS_ENCHASE_FITTING",false);		-- ???????
	this:RegisterEvent("UI_COMMAND",true);  --??????
    this:RegisterEvent("GEM_CONTAINER_REFRESH",false);
	this:RegisterEvent("ONOPENBIEYEFURCREATE",false)

	this:RegisterEvent("ADJEST_UI_POS",false);
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);
    this:RegisterEvent("NOTIFY_POP_UITIP",false)

  this:RegisterEvent("HUMAN_BATTLE_SCORE",false);		--????
	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK",false);		--??

	this:RegisterEvent("TOGGLE_UPDATE_INFANT",false); --????? ??????

	this:RegisterEvent("FINISH_MISSION",false)
	this:RegisterEvent("FIVEELEMENTS_UPDATE",false)
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)
	
	this:RegisterEvent("FAKEOBJ_MYSELFEQUIP_CHANGE", false)
	this:RegisterEvent("FASHION_DEPOT_OP", false)
	this:RegisterEvent("FEIYUSHOW_WINDOW", false)
	this:RegisterEvent("OPEN_SPECIALDRESSPAINT", false)
	
	this:RegisterEvent("XBW_SELF_EQUIP_UPDATE_2018",false)
    this:RegisterEvent("UPDATE_REDPOINT_IN_UI",false)
  this:RegisterEvent("UPDATE_REDPOINT_IN_UI_EX",false)
	this:RegisterEvent("UPDATE_TOY_TIP", false)
	this:RegisterEvent("UPDATE_EXTERIOR_TIP", false)
	this:RegisterEvent("UPDATE_WG_LEVEL", false)
	this:RegisterEvent("UPDATE_ZONGMENTITLELEVEL", false)
end

function SelfEquip_OnLoad()

	-- action buttion cái nút
	g_WEAPON   = SelfEquip_11;		--??
	g_ARMOR    = SelfEquip_12;		--??
	g_CAP      = SelfEquip_1;		--??
	g_CUFF     = SelfEquip_4;		--??
	g_BOOT     = SelfEquip_6;		--?
	g_RING     = SelfEquip_7;		--??
	g_SASH     = SelfEquip_5;		--??
	g_NECKLACE = SelfEquip_13;		--??
	g_Dark	   = SelfEquip_14;		--??
	g_RING_2	 = SelfEquip_8;		--??2
	g_CHARM		 = SelfEquip_9;		--??
	g_CHARM_2	 = SelfEquip_10;		--??2
	g_WRIST		 = SelfEquip_3;		--??
	g_SHOULDER = SelfEquip_2;		--??
	g_LONGWEN    = SelfEquip_25;		--??
	g_RL					= SelfEquip_16;

	g_EquipMask[0]	= SelfEquip_11_Mask;
	g_EquipMask[1]	= SelfEquip_1_Mask;
	g_EquipMask[2]	= SelfEquip_12_Mask;
	g_EquipMask[3]	= SelfEquip_4_Mask;
	g_EquipMask[4]	= SelfEquip_6_Mask;
	g_EquipMask[5]	= SelfEquip_5_Mask;
	g_EquipMask[6]	= SelfEquip_7_Mask;
	g_EquipMask[7]	= SelfEquip_13_Mask;
	g_EquipMask[11]	= SelfEquip_8_Mask;
	g_EquipMask[12]	= SelfEquip_9_Mask;
	g_EquipMask[13]	= SelfEquip_10_Mask;
	g_EquipMask[14]	= SelfEquip_3_Mask;
	g_EquipMask[15]	= SelfEquip_2_Mask;
	g_EquipMask[17]	= SelfEquip_14_Mask;
	g_EquipMask[19]	= SelfEquip_25_Mask;
	g_EquipMask[20] =  SelfEquip_16_Mask;

    g_PropertyTable[1] = SelfEquip_Str_Plus;
    g_PropertyTable[2] = SelfEquip_Nimbus_Plus;
    g_PropertyTable[3] = SelfEquip_PhysicalStrength_Plus;
    g_PropertyTable[4] = SelfEquip_Stability_Plus;
    g_PropertyTable[5] = SelfEquip_Footwork_Plus;
    g_PropertyTable[6] = SelfEquip_Perporty1_Plus;
    g_PropertyTable[7] = SelfEquip_Perporty2_Plus;
    g_PropertyTable[8] = SelfEquip_Perporty3_Plus;
    g_PropertyTable[9] = SelfEquip_Perporty4_Plus;
    g_PropertyTable[10] = SelfEquip_Perporty7_Plus;
    g_PropertyTable[11] = SelfEquip_Perporty6_Plus;

	SELFEQUIP_TAB_TEXT = {
		[0] = "Tr.b¸",
		"Tình duyên",
		"Trân thú",
		"KÜ th×a",
		"Kinh mÕch",
		"M£t khác",
	};

	g_AutoClick_FunList[1] = SelfEquip_Add1_Click
	g_AutoClick_FunList[2] = SelfEquip_Add2_Click
	g_AutoClick_FunList[3] = SelfEquip_Add3_Click
	g_AutoClick_FunList[4] = SelfEquip_Add4_Click
	g_AutoClick_FunList[5] = SelfEquip_Add5_Click
	g_AutoClick_FunList[6] = SelfEquip_Dec1_Click
	g_AutoClick_FunList[7] = SelfEquip_Dec2_Click
	g_AutoClick_FunList[8] = SelfEquip_Dec3_Click
	g_AutoClick_FunList[9] = SelfEquip_Dec4_Click
	g_AutoClick_FunList[10] = SelfEquip_Dec5_Click

	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = -1

    --- bäo thÕch trang b¸ v¸
    g_SelfEquip_Gem_Check_Buttons_red[1]  = SelfEquip_BaoShiCheck_11red
    g_SelfEquip_Gem_Check_Buttons_red[2]  = SelfEquip_BaoShiCheck_03red
    g_SelfEquip_Gem_Check_Buttons_red[3]  = SelfEquip_BaoShiCheck_07red
    g_SelfEquip_Gem_Check_Buttons_red[4]  = SelfEquip_BaoShiCheck_08red
    g_SelfEquip_Gem_Check_Buttons_red[5]  = SelfEquip_BaoShiCheck_09red
    g_SelfEquip_Gem_Check_Buttons_red[6]  = SelfEquip_BaoShiCheck_10red
    g_SelfEquip_Gem_Check_Buttons_red[7]  = SelfEquip_BaoShiCheck_12red
    g_SelfEquip_Gem_Check_Buttons_red[8]  = SelfEquip_BaoShiCheck_01red
    g_SelfEquip_Gem_Check_Buttons_red[9]  = SelfEquip_BaoShiCheck_02red
    g_SelfEquip_Gem_Check_Buttons_red[10] = SelfEquip_BaoShiCheck_04red
    g_SelfEquip_Gem_Check_Buttons_red[11] = SelfEquip_BaoShiCheck_05red
    g_SelfEquip_Gem_Check_Buttons_red[12] = SelfEquip_BaoShiCheck_06red
    g_SelfEquip_Gem_Check_Buttons_red[13] = SelfEquip_BaoShiCheck_13red
    g_SelfEquip_Gem_Check_Buttons_red[14] = SelfEquip_BaoShiCheck_14red
    g_SelfEquip_Gem_Check_Buttons_red[15] = SelfEquip_BaoShiCheck_15red
	g_SelfEquip_Gem_Check_Buttons_red[16] = SelfEquip_BaoShiCheck_16red

    g_SelfEquip_Gem_Check_Buttons_green[1]  = SelfEquip_BaoShiCheck_11green
    g_SelfEquip_Gem_Check_Buttons_green[2]  = SelfEquip_BaoShiCheck_03green
    g_SelfEquip_Gem_Check_Buttons_green[3]  = SelfEquip_BaoShiCheck_07green
    g_SelfEquip_Gem_Check_Buttons_green[4]  = SelfEquip_BaoShiCheck_08green
    g_SelfEquip_Gem_Check_Buttons_green[5]  = SelfEquip_BaoShiCheck_09green
    g_SelfEquip_Gem_Check_Buttons_green[6]  = SelfEquip_BaoShiCheck_10green
    g_SelfEquip_Gem_Check_Buttons_green[7]  = SelfEquip_BaoShiCheck_12green
    g_SelfEquip_Gem_Check_Buttons_green[8]  = SelfEquip_BaoShiCheck_01green
    g_SelfEquip_Gem_Check_Buttons_green[9]  = SelfEquip_BaoShiCheck_02green
    g_SelfEquip_Gem_Check_Buttons_green[10] = SelfEquip_BaoShiCheck_04green
    g_SelfEquip_Gem_Check_Buttons_green[11] = SelfEquip_BaoShiCheck_05green
    g_SelfEquip_Gem_Check_Buttons_green[12] = SelfEquip_BaoShiCheck_06green
    g_SelfEquip_Gem_Check_Buttons_green[13] = SelfEquip_BaoShiCheck_13green
    g_SelfEquip_Gem_Check_Buttons_green[14] = SelfEquip_BaoShiCheck_14green
    g_SelfEquip_Gem_Check_Buttons_green[15] = SelfEquip_BaoShiCheck_15green
	g_SelfEquip_Gem_Check_Buttons_green[16] = SelfEquip_BaoShiCheck_16green

    g_SelfEquip_Gem_Check_Buttons_BK[1]  = SelfEquip_BaoShiCheckBK1
    g_SelfEquip_Gem_Check_Buttons_BK[2]  = SelfEquip_BaoShiCheckBK2
    g_SelfEquip_Gem_Check_Buttons_BK[3]  = SelfEquip_BaoShiCheckBK3
    g_SelfEquip_Gem_Check_Buttons_BK[4]  = SelfEquip_BaoShiCheckBK4
    g_SelfEquip_Gem_Check_Buttons_BK[5]  = SelfEquip_BaoShiCheckBK5
    g_SelfEquip_Gem_Check_Buttons_BK[6]  = SelfEquip_BaoShiCheckBK6
    g_SelfEquip_Gem_Check_Buttons_BK[7]  = SelfEquip_BaoShiCheckBK7
    g_SelfEquip_Gem_Check_Buttons_BK[8]  = SelfEquip_BaoShiCheckBK8
    g_SelfEquip_Gem_Check_Buttons_BK[9]  = SelfEquip_BaoShiCheckBK9
    g_SelfEquip_Gem_Check_Buttons_BK[10] = SelfEquip_BaoShiCheckBK10
    g_SelfEquip_Gem_Check_Buttons_BK[11] = SelfEquip_BaoShiCheckBK11
    g_SelfEquip_Gem_Check_Buttons_BK[12] = SelfEquip_BaoShiCheckBK12
    g_SelfEquip_Gem_Check_Buttons_BK[13] = SelfEquip_BaoShiCheckBK13
    g_SelfEquip_Gem_Check_Buttons_BK[14] = SelfEquip_BaoShiCheckBK14
    g_SelfEquip_Gem_Check_Buttons_BK[15] = SelfEquip_BaoShiCheckBK15
	g_SelfEquip_Gem_Check_Buttons_BK[16] = SelfEquip_BaoShiCheckBK16
	-- Kham Van Bao da bo (29/10/2026): an nut bao thach du bi, giu vach toi
	for i = 1, g_SelfEquip_Gem_Contain_Num do
		g_SelfEquip_Gem_Check_Buttons_red[i]:Hide()
		g_SelfEquip_Gem_Check_Buttons_green[i]:Hide()
	end

	g_SelfEquip_Frame_UnifiedXPosition = SelfEquip_Frame:GetProperty("UnifiedXPosition");
	g_SelfEquip_Frame_UnifiedYPosition = SelfEquip_Frame:GetProperty("UnifiedYPosition");

	m_ZhiZunAnimate[1]	= SelfEquip_1_Animate
	m_ZhiZunAnimate[2]	= SelfEquip_12_Animate
	m_ZhiZunAnimate[3]	= SelfEquip_4_Animate
	m_ZhiZunAnimate[4]	= SelfEquip_6_Animate
	m_ZhiZunAnimate[5]	= SelfEquip_5_Animate
	m_ZhiZunAnimate[6]	= SelfEquip_7_Animate
	m_ZhiZunAnimate[7]	= SelfEquip_13_Animate
	m_ZhiZunAnimate[11]	= SelfEquip_8_Animate
	m_ZhiZunAnimate[12]	= SelfEquip_9_Animate
	m_ZhiZunAnimate[13]	= SelfEquip_10_Animate
	m_ZhiZunAnimate[14]	= SelfEquip_3_Animate
	m_ZhiZunAnimate[15]	= SelfEquip_2_Animate

end

-- OnEvent
function SelfEquip_OnEvent(event)

	-- bi¬u hi®n tooltip
	SelfEquip_SetStateTooltip();

	-- FakeObjectmô hình m£t biên bài xích nhau
	if ( event == "OPEN_SHOP_FITTING" ) or								-- ?????
		(event == "OPEN_YB_SHOP_FITTING") or							--???????
		 ( event == "OPEN_DRESS_PAINT_FITTING" ) or					-- ???????
		 ( event == "OPEN_DRESS_ENCHASE_FITTING" ) or			-- ???????
		 ( event == "UI_COMMAND" and tonumber(arg0) == 201411210 ) or --Add By YuanPeiLong 20141121 [???????]
		 ( event == "UI_COMMAND" and tonumber(arg0) == 20120406 ) or --??
		 ( event == "UI_COMMAND" and tonumber(arg0) == 120203161 ) or --????
		 ( event == "UI_COMMAND" and tonumber(arg0) == 2024082101 ) or
		 (event == "FEIYUSHOW_WINDOW" and tonumber(arg0) >= 0) or
		 (event == "OPEN_SPECIALDRESSPAINT" and tonumber(arg0) >= 0) then
		if (this:IsVisible()) then
			SelfEquip_CloseUI();
			return
		end
	end
	if (event == "FASHION_DEPOT_OP" and tonumber(arg0) == 1) then
		local opType = tonumber(arg0)
		if opType == 1 then --????
			if (this:IsVisible()) then
				SelfEquip_CloseUI();
				return
			end
		end
	end


	
	if ( event == "UPDATE_WILLGET_MISSION_TRACK" ) or (event=="TOGGLE_UPDATE_INFANT") or (event == "FINISH_MISSION") then
		local nLevel =Player:GetData("LEVEL")
		SelfEquip_Refresh_Page_Button(nLevel)
	end

    if ( event == "GEM_CONTAINER_REFRESH" ) then
		Equip_RefreshEquip()
        return
    end

   if ( event == "UI_COMMAND" and tonumber(arg0) == 20150119) then
				local targetId = Get_XParam_INT(0)
				SelfEquip_Individuation_Clicked(targetId);
	 end
	 
	 if (event == "UI_COMMAND" and tonumber(arg0) == "80080102") then
		-- SelfEquip_LevelupLock_Update();
		 return
	 end
	
	if (event == "UPDATE_ZONGMENTITLELEVEL") then
		if (this:IsVisible()) then	
			local sectLevel = Player:GetData("ZONEMENTITLELEVEL");
			local sectStr = g_SelfEquip_SectTitleLevel[0].tips
			local sectImg = g_SelfEquip_SectTitleLevel[0].image
			local sectPush = g_SelfEquip_SectTitleLevel[0].push
			local sectHover = g_SelfEquip_SectTitleLevel[0].hover
			if g_SelfEquip_SectTitleLevel[sectLevel].tips ~= nil then
				sectStr = g_SelfEquip_SectTitleLevel[sectLevel].tips
				sectImg = g_SelfEquip_SectTitleLevel[sectLevel].image
				sectPush = g_SelfEquip_SectTitleLevel[sectLevel].push
				sectHover = g_SelfEquip_SectTitleLevel[sectLevel].hover
			end
			
			local fixRate, expAdd, curState = LuaFnGetCurZongmenTitleInfo()	
	
			SelfEquip_SectTitle:SetToolTip(ScriptGlobal_Format("#{TXYZ_230710_02}",sectStr, expAdd, fixRate))

			SelfEquip_SectTitle:SetProperty("NormalImage", sectImg)
			SelfEquip_SectTitle:SetProperty("PushedImage", sectPush)
			SelfEquip_SectTitle:SetProperty("HoverImage", sectHover)		
		
			if curState == 1 then
				SelfEquip_SectTitle_tips:Show()
			else
				SelfEquip_SectTitle_tips:Hide()
			end		
		
			return
		end
	end	
	
	 if (event == "UI_COMMAND" and tonumber(arg0) == 99887901) then
		local fixRate, expAdd, curState = LuaFnGetCurZongmenTitleInfo()	
		if curState == 1 then
			SelfEquip_SectTitle_tips:Show()
		else
			SelfEquip_SectTitle_tips:Hide()
		end	
		return
	 end
	 
	 if (event == "FAKEOBJ_MYSELFEQUIP_CHANGE") then
	 		SetFakeObjDataEx("Player")
	 end

	if ( event == "OPEN_EQUIP" ) then
		
		if(this:IsVisible()) then
			SelfEquip_Close();
			return;
		end
		SelfEquip_Open()
		
		
		if(IsWindowShow("SelectFacestyle")) then
			CloseWindow("SelectFacestyle", true);
		end
		if(IsWindowShow("SelectHairstyle")) then
			CloseWindow("SelectHairstyle", true);
		end
		if(IsWindowShow("SelectHairColor")) then
			CloseWindow("SelectHairColor", true);
		end
		PushEvent( "CLOSE_GEMEFFECTPREVIEW")

		SelfEquip_FakeObject:SetFakeObject("Player");
		
		local selfUnionPos = Variable:GetVariable("SelfUnionPos");
		if(selfUnionPos ~= nil) then
			SelfEquip_Frame:SetProperty("UnifiedPosition", selfUnionPos);
		end

		Equip_OnUpdateShow();
		Equip_RefreshEquip();

		--· Tá Khai th¶i ði¬m, s¨ thuµc tính trang thiªu tïnh trang tiªn hành ði«u chïnh
		SelfEquip_SelfEquip:SetCheck(1);
		SelfEquip_SelfData:SetCheck(0);
		SelfEquip_Pet:SetCheck(0);

		-- bi¬u hi®n tinh lñc
		SelfEquip_ShowVigor();

		-- bi¬u hi®n sÑc s¯ng
		SelfEquip_ShowEnergy();
		SelfEquip_SetTabColor(0);
		--	Hay không bi¬u hi®n dçn ðß¶ng UI
--		local nLevel = tonumber(Player:GetData("LEVEL"));
--		local nCurExp = tonumber(Player:GetData("EXP"));
--		local nNeedExp = tonumber(Player:GetData("NEEDEXP"));
--		local nTimes = math.floor(tonumber(nCurExp / nNeedExp));
--		if nLevel == 10 then
--			if nTimes == 1 or nTimes == 2 or nTimes == 5 then
--				if g_ShowLevelUp == 1 then
--					SelfEquip_FreshManGuide(1, 18, 2);
--					g_ShowLevelUp = 0
--				end
--			end
--		end


		g_WEAPON:SetProperty("FlashAnimate", "BtnlightupAni")
		-- local nProcess = DataPool:GetCurrentFreshManGuideItemValue()
		-- if nProcess == 4 then
			-- CloseFreshManGuide()
			-- SetTimer("SelfEquip", "SelfEquip_FirstWeaponGuide()", 5000)
		-- end

		-- if nProcess == 20 then		--Tân t÷a kÜ chï dçn
			-- --SelfEquip_FreshManGuide(1,1,4)
		-- end

		local nLevel =Player:GetData("LEVEL")
		SelfEquip_Refresh_Page_Button(nLevel)

	end

	-- ðóng cØa m£t biên
	if ( event == "CLOSE_EQUIP" ) then
		if (this:IsVisible()) then
			SelfEquip_CloseUI();
			return
		end
	end

	if( event == "HIDE_ON_SCENE_TRANSED") then
		SelfEquip_Close();
		return;
	end
--[[
	if("CUR_TITLE_CHANGED" == event) then
		GetCurTitle();
		return;
	end

	if(event == "GUILD_SHOW_MYGUILDNAME") then
		GetGuildTitle();
		return;
	end
	--]]
	-- trang b¸ biªn hóa khi näy sinh cái m¾i trang b¸.
	if("REFRESH_EQUIP" == event) then

		Equip_RefreshEquip();
		return;
	end

	if("MANUAL_ATTR_SUCCESS_EQUIP" == event) then

		-- phân ph¯i thuµc tính thành công.
		SelfEquip_ManualAttr_Success();

		-- thiªt trí thü ðµng ði«u tiªt ðªm cái nút trÕng thái.
		SetAcceptButtonState();

		Equip_OnUpdateShow();
		return;
	end
	if "NOTIFY_POP_UITIP" == event then
	    if "SelfEquip" == arg0 then
	        g_NeedTipText = tonumber(arg1)
	        g_NeedTipID = tonumber(arg2)
	        if this:IsVisible() then
			SelfEquip_FreshManGuide(1, g_NeedTipText, g_NeedTipID)
                end
            end
	    return
	end

	--dß¾i sñ ki®n gi¾i hÕn trong cØa s± Tá Khai khi
	if(this:IsVisible()) then

		local nNumber=0;
		local nMaxnumber=0;
		local strName;

		-- c¤p b§c
		if ((event == "UNIT_LEVEL" or event == "UNIT_MAX_EXP") and arg0 == "player") then
			nNumber = Player:GetData( "LEVEL" );
			SelfEquip_Level:SetText( "Level " .. tostring( nNumber ) );
			nNumber = Player:GetData("NEEDEXP");
			SelfEquip_Exp1:SetText( tostring( nNumber ) );
			-- näy sinh cái m¾i t¤t cä tin tÑc
			Equip_OnUpdateShow();
			--	B¡n ra ðóng cØa tân thü nêu lên. . . . . Th§t sñ thñc hãm hÕi cha. . .
			-- if event == "UNIT_LEVEL" then
				-- local nLevel = Player:GetData("LEVEL")
				-- if nLevel > 10 and nLevel <= 30 then
					-- if "SelfEquip" == GetFreshManGuideOwner() then
						-- CloseFreshManGuide()
					-- end
					-- SelfEquip_FreshManGuide(1, 18, 3)
				-- end
			-- end

		-- huyªt
		elseif((event == "UNIT_HP" or event == "UNIT_MAX_HP")  and arg0 == "player") then
			nNumber = Player:GetData("HP");
			nMaxnumber = Player:GetData( "MAXHP" );

			local strHpText = tostring( nNumber ).."/"..tostring( nMaxnumber );
			strHpText = "#cFAFFA4"..strHpText;
			SelfEquip_HP:SetText( strHpText );
		-- mana
		elseif((event == "UNIT_MP" or event == "UNIT_MAX_MP")  and arg0 == "player") then
			nNumber = Player:GetData( "MP" );
			nMaxnumber = Player:GetData( "MAXMP" );

			local strMpText = tostring( nNumber ).."/"..tostring( nMaxnumber ) ;
			strMpText = "#cFAFFA4"..strMpText;
			SelfEquip_MP:SetText( strMpText );

		-- tÑc gi§n
		elseif((event == "UNIT_RAGE" )  and arg0 == "player") then
			-- tÑc gi§n
		local menpai = Player:GetData("MEMPAI");
		  if 13 ~= menpai then 
			nNumber = Player:GetData("RAGE");
			nMaxnumber = Player:GetData("MAXRAGE");

			local strRageText = tostring( nNumber ).."/"..tostring( nMaxnumber );
			strRageText = "#cFAFFA4"..strRageText;
			SelfEquip_SP:SetText(strRageText );
		  end
		  if menpai == 13 then--menpai15
			nNumber = math.mod(DataPool:GetPlayerMission_DataRound(328), 10000)
			nMaxnumber = math.floor(DataPool:GetPlayerMission_DataRound(328)/10000)

			local strRageText = tostring( nNumber ).."/"..tostring( nMaxnumber );
			strRageText = "#cFAFFA4"..strRageText;
			SelfEquip_SP:SetText(strRageText );
		  
		  end
		-- Ðào Hoa Ðäo nång lßþng
		elseif((event == "UNIT_ENG" or event == "UNIT_MAX_ENG")  and arg0 == "player") then
			-- tÑc gi§n
			local menpai = Player:GetData("MEMPAI");
			if 13 == menpai then 
				
			  nNumber = math.mod(DataPool:GetPlayerMission_DataRound(328), 10000)
			nMaxnumber = math.floor(DataPool:GetPlayerMission_DataRound(328)/10000)

			  local strRageText = tostring( nNumber ).."/"..tostring( nMaxnumber );
			  strRageText = "#cFAFFA4"..strRageText;
				SelfEquip_SP:SetText(strRageText );
			end
		--kinh nghi®m giá tr¸
		elseif(event == "UNIT_EXP" and arg0 == "player") then
			nNumber = Player:GetData("EXP");
			SelfEquip_Exp2:SetText( "#cC8B88E"..tostring( nNumber ) );

			-- nh§n ðßþc thång c¤p c¥n kinh nghi®m
			g_RequireExperience = Player:GetData("NEEDEXP");
			SelfEquip_Exp1:SetText( "#cC8B88E"..tostring( g_RequireExperience ) );

			-- cån cÑ kinh nghi®m c¤m ho£c là Tá Khai thång c¤p
			if(nNumber >= g_RequireExperience and tonumber(Player:GetData("LEVEL"))<LEVEL_MAX_ENABLE) then

				SelfEquip_UpLevel:Enable();
			else

				SelfEquip_UpLevel:Disable();
			end


		--STR
		elseif(event == "UNIT_STR" and arg0 == "player") then
			nNumber = Player:GetData("STR");
			SelfEquip_Str:SetText( tostring( nNumber ) );
			if DataPool:Lua_GetXiuLianData("XIULIANFLAG") > 0 then
				nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_STR");
				local StrText = "#H+" .. tostring( nNumber );
				SelfEquip_Str_Plus:SetText( StrText );
			else
				SelfEquip_Str_Plus:SetText("");
			end

		elseif(event == "UNIT_XIULIAN_STR" and arg0 == "player") then
		--SPR
		elseif(event == "UNIT_SPR" and arg0 == "player") then
			nNumber = Player:GetData("SPR");
			SelfEquip_Nimbus:SetText( tostring( nNumber ) );
			if DataPool:Lua_GetXiuLianData("XIULIANFLAG") > 0 then
				nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_SPR");
				local StrText = "#H+" .. tostring( nNumber );
				SelfEquip_Nimbus_Plus:SetText( StrText );
			else
				SelfEquip_Nimbus_Plus:SetText("");
			end
	
		elseif(event == "UNIT_XIULIAN_SPR" and arg0 == "player" ) then

		--CON
		elseif(event == "UNIT_CON" and arg0 == "player") then
			nNumber = Player:GetData("CON");
			SelfEquip_PhysicalStrength:SetText( tostring( nNumber ) );
			if DataPool:Lua_GetXiuLianData("XIULIANFLAG") > 0 then
				nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_CON");
				local StrText = "#H+" .. tostring( nNumber );
				SelfEquip_PhysicalStrength_Plus:SetText( StrText );
			else
				SelfEquip_PhysicalStrength_Plus:SetText("");
			end
		elseif(event == "UNIT_XIULIAN_CON" and arg0 == "player" ) then

		--INT
		elseif(event == "UNIT_INT" and arg0 == "player") then
			nNumber = Player:GetData("INT");
			SelfEquip_Stability:SetText( tostring( nNumber ) );
			if DataPool:Lua_GetXiuLianData("XIULIANFLAG") > 0 then
				nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_INT");
				local StrText = "#H+" .. tostring( nNumber );
				SelfEquip_Stability_Plus:SetText( StrText );
			else
				SelfEquip_Stability_Plus:SetText("");
			end
		elseif(event == "UNIT_XIULIAN_INT" and arg0 == "player" ) then

		--DEX
		elseif(event == "UNIT_DEX" and arg0 == "player") then
			nNumber = Player:GetData("DEX");
			SelfEquip_Footwork:SetText( tostring( nNumber ) );
			if DataPool:Lua_GetXiuLianData("XIULIANFLAG") > 0 then
				nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_DEX");
				local StrText = "#H+" .. tostring( nNumber );
				SelfEquip_Footwork_Plus:SetText( StrText );
			else
				SelfEquip_Footwork_Plus:SetText("");
			end
		elseif(event == "UNIT_XIULIAN_DEX" and arg0 == "player" ) then

		--POINT_REMAIN
		elseif(event == "UNIT_POINT_REMAIN" and arg0 == "player") then
			-- trùng trí thuµc tính ði¬m phân ph¯i
			SelfEquip_ResetCharRemainPoint();

		--ATT_PHYSICS
		elseif(event == "UNIT_ATT_PHYSICS" and arg0 == "player") then
			nNumber = Player:GetData("ATT_PHYSICS");
			SelfEquip_Perporty1:SetText( tostring( nNumber ) );
			if DataPool:Lua_GetXiuLianData("XIULIANFLAG") > 0 then
				nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_ATTP");
				local StrText = "#H+" .. tostring( nNumber );
				SelfEquip_Perporty1_Plus:SetText( StrText );
			else
				SelfEquip_Perporty1_Plus:SetText("");
			end
		elseif(event == "UNIT_XIULIAN_ATT_PHYSICS" and arg0 == "player") then

		--DEF_PHYSICS
		elseif(event == "UNIT_DEF_PHYSICS" and arg0 == "player") then
			nNumber = Player:GetData("DEF_PHYSICS");
			if nNumber > 999999 then --?????? modified by hukai
				SelfEquip_Perporty3:SetText( "??????" );
			else
				SelfEquip_Perporty3:SetText( tostring( nNumber ) );
			end
			if DataPool:Lua_GetXiuLianData("XIULIANFLAG") > 0 then
				nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_DEFP");
				local StrText = "#H+" .. tostring( nNumber );
				SelfEquip_Perporty3_Plus:SetText( StrText );
			else
				SelfEquip_Perporty3_Plus:SetText("");
			end
		elseif(event == "UNIT_XIULIAN_DEF_PHYSICS" and arg0 == "player") then
			
		--ATT_MAGIC
		elseif(event == "UNIT_ATT_MAGIC" and arg0 == "player") then
			nNumber = Player:GetData("ATT_MAGIC");
			SelfEquip_Perporty2:SetText( tostring( nNumber ) );
			if DataPool:Lua_GetXiuLianData("XIULIANFLAG") > 0 then
				nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_ATTM");
				local StrText = "#H+" .. tostring( nNumber );
				SelfEquip_Perporty2_Plus:SetText( StrText );
			else
				SelfEquip_Perporty2_Plus:SetText("");
			end
		elseif(event == "UNIT_XIULIAN_ATT_MAGIC" and arg0 == "player" ) then
	

		--DEF_MAGIC
		elseif(event == "UNIT_DEF_MAGIC" and arg0 == "player") then
			nNumber = Player:GetData("DEF_MAGIC");
			if nNumber > 999999 then --?????? modified by hukai
				SelfEquip_Perporty4:SetText( "??????" );
			else
				SelfEquip_Perporty4:SetText( tostring( nNumber ) );
			end
			if DataPool:Lua_GetXiuLianData("XIULIANFLAG") > 0 then
				nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_DEFM");
				local StrText = "#H+" .. tostring( nNumber );
				SelfEquip_Perporty4_Plus:SetText( StrText );
			else
				SelfEquip_Perporty4_Plus:SetText("");
			end
		elseif(event == "UNIT_XIULIAN_DEF_MAGIC" and arg0 == "player" ) then
	
		--UNIT_HUIXINFANGYU
--		elseif(event == "UNIT_MISS" and arg0 == "player") then
--			nNumber = Player:GetData("MISS");
--			SelfEquip_Perporty5:SetText( tostring( nNumber ) );

		--UNIT_MISS
		elseif(event == "UNIT_MISS" and arg0 == "player") then
			nNumber = Player:GetData("MISS");
			SelfEquip_Perporty6:SetText( tostring( nNumber ) );
			if DataPool:Lua_GetXiuLianData("XIULIANFLAG") > 0 then
				nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_MISS");
				local StrText = "#H+" .. tostring( nNumber );
				SelfEquip_Perporty6_Plus:SetText( StrText );
			else
				SelfEquip_Perporty6_Plus:SetText("");
			end
		elseif(event == "UNIT_XIULIAN_MISS" and arg0 == "player" ) then
	

		--UNIT_HIT
		elseif(event == "UNIT_HIT" and arg0 == "player") then
			nNumber = Player:GetData("HIT");
			SelfEquip_Perporty7:SetText( tostring( nNumber ) );
			if DataPool:Lua_GetXiuLianData("XIULIANFLAG") > 0 then
				nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_HIT");
				local StrText = "#H+" .. tostring( nNumber );
				SelfEquip_Perporty7_Plus:SetText( StrText );
			else
				SelfEquip_Perporty7_Plus:SetText("");
			end
		elseif(event == "UNIT_XIULIAN_HIT" and arg0 == "player" ) then
	

		--UNIT_CRITICAL_ATTACK
		elseif(event == "UNIT_CRITICAL_ATTACK" and arg0 == "player") then
			nNumber = Player:GetData("CRITICALATTACK");
			SelfEquip_Perporty8:SetText( tostring( nNumber ) );

		--UNIT_CRITICAL_DEFENCE
		elseif(event == "UNIT_CRITICAL_DEFENCE" and arg0 == "player") then
			nNumber = Player:GetData("CRITICALDEFENCE");
			SelfEquip_Perporty9:SetText( tostring( nNumber ) );

		--bång phòng ngñ
		elseif(event == "UNIT_DEF_COLD" and arg0 == "player") then
			SelfEquip_SetStateTooltip();

		--hoä phòng ngñ
		elseif(event == "UNIT_DEF_FIRE" and arg0 == "player") then
			SelfEquip_SetStateTooltip();

		--ði®n phòng ngñ
		elseif(event == "UNIT_DEF_LIGHT" and arg0 == "player") then
			SelfEquip_SetStateTooltip();

		--ðµc phòng ngñ
		elseif(event == "UNIT_DEF_POSION" and arg0 == "player") then
			SelfEquip_SetStateTooltip();

		--giäm Kháng Bång
		elseif(event == "UNIT_RESISTOTHER_COLD" and arg0 == "player") then
			SelfEquip_SetStateTooltip();

		--giäm Kháng Höa
		elseif(event == "UNIT_RESISTOTHER_FIRE" and arg0 == "player") then
			SelfEquip_SetStateTooltip();

		--giäm ði®n kháng
		elseif(event == "UNIT_RESISTOTHER_LIGHT" and arg0 == "player") then
			SelfEquip_SetStateTooltip();

		--giäm Kháng Ðµc
		elseif(event == "UNIT_RESISTOTHER_POSION" and arg0 == "player") then
			SelfEquip_SetStateTooltip();

		--Bång Công ðánh
		elseif(event == "UNIT_ATT_COLD" and arg0 == "player") then
			SelfEquip_SetStateTooltip();
		--Hoä Công ðánh
		elseif(event == "UNIT_ATT_FIRE" and arg0 == "player") then
			SelfEquip_SetStateTooltip();
		--ði®n công kích
		elseif(event == "UNIT_ATT_LIGHT" and arg0 == "player") then
			SelfEquip_SetStateTooltip();
		--Ðµc Công ðánh
		elseif(event == "UNIT_ATT_POSION" and arg0 == "player") then
			SelfEquip_SetStateTooltip();
		--trñc tiªp công kích (cß¶ng hóa)
		elseif(event == "UNIT_ENCHANCE_ATT" and arg0 == "player") then
			SelfEquip_SetStateTooltip();
		--trñc tiªp phòng ngñ (cß¶ng hóa)
		elseif(event == "UNIT_ENCHANCE_DEF" and arg0 == "player") then
			SelfEquip_SetStateTooltip();

		--ngß¶i ch½i chiªn ð¤u cho ði¬m
		elseif(event == "HUMAN_BATTLE_SCORE" and arg0 == "player") then
			nNumber = Player:GetData("BATTLESCORE");
			--SelfEquip_FightScore:SetText( "#{ZDPF_130115_01}"..tostring(nNumber) );
			local equipScoreHH = Player:GetData("EQUIPSCOREHH");
			SelfEquip_FightScore_Text:SetText( "#{ZDPF_130115_01}"..tostring(nNumber) );
			--SelfEquip_FightScore:SetToolTip("#{PFZY_140613_199}")
			SelfEquip_FightScore_Text:SetToolTip(ScriptGlobal_Format("#{ZDPF_130115_02}",equipScoreHH))

		elseif(event == "UNIT_VIGOR" and arg0 == "player") then

			SelfEquip_ShowVigor();

		elseif(event == "UNIT_ENERGY" and arg0 == "player") then

			SelfEquip_ShowEnergy();
		elseif( event == "UPDATE_DUR" ) then
			SelfEquip_UpdateMask();

	        elseif (event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED") then
		        SelfEquip_Frame_On_ResetPos();
            elseif event == "UPDATE_REDPOINT_IN_UI" then
		SelfEquip_Exterior_Tips()
		-- SelfEquip_YR_Tips()
	elseif event == "UPDATE_REDPOINT_IN_UI_EX" then
		-- SelfEquip_YR_Tips()
	elseif event == "UPDATE_WG_LEVEL" then
		Equip_OnUpdateShow()
	elseif event == "UPDATE_EXTERIOR_TIP" then
		SelfEquip_Exterior_Tips()
		else
			-- không c¥n cam ch¸u ðích tình hu¯ng hÕ thuyên chuy¬n này hàm s¯, hµi tÕo thành thuµc tính ðªm mÕc danh kÏ di®u näy sinh cái m¾i.
			-- 2006-3-23
			--Equip_OnUpdateShow();
		end

	end

	if event == "FIVEELEMENTS_UPDATE"  and this:IsVisible() then
		--SelfEquip_UpdateFiveElementsTip()
		return
	end
	
	if(event == "ONOPENBIEYEFURCREATE" and this:IsVisible()) then
		SelfEquip_CloseUI()
	end
	
	if event == "XBW_SELF_EQUIP_UPDATE_2018" then
		--SelfEquip_UpdateXbwInfo()
		return
	end
	
	
	
	-- cái khác sñ ki®n ð«u ð±i m¾i nhân v§t c½ bän tin tÑc.
	--Equip_OnUpdateShow();
end

-- ð±i m¾i di­n viên c½ bän tin tÑc
function Equip_OnUpdateShow()

	g_RemainPoint 			= 0;	-- ????
	g_CurExperience 	  = 0;	-- ??????
	g_RequireExperience = 0;  -- ??????

	g_AddStr = 0;					-- ???????????.
	g_AddSpr = 0;					-- ???????????.
	g_AddCon = 0;					-- ???????????.
	g_AddInt = 0;					-- ???????????.
	g_AddDex = 0;					-- ???????????.
	g_CurRemainPoint = 0;	-- ????????


	local nNumber=0;
	local nMaxnumber=0;
	local strName;

	-- c¤m gia tång ti«m nång cái nút.
	Equip_Addition_Button1:Disable();
	Equip_Decrease_Button1:Disable();

	Equip_Addition_Button2:Disable();
	Equip_Decrease_Button2:Disable();

	Equip_Addition_Button3:Disable();
	Equip_Decrease_Button3:Disable();

	Equip_Addition_Button4:Disable();
	Equip_Decrease_Button4:Disable();

	Equip_Addition_Button5:Disable();
	Equip_Decrease_Button5:Disable();

	-- cho phép cái nút
	-- SelfEquip_Accept:Enalbe();

	-- c¤m gia tång cái nút
	-- SelfEquip_Accept:Disable();

	-- nh§n ðßþc chính mình tên
  strName = Player:GetName();
	SelfEquip_PageHeader:SetText("#gFF0FA0".. strName );

	-- nh§n ðßþc huyªt giá tr¸
	nNumber = Player:GetData("HP");
	nMaxnumber = Player:GetData( "MAXHP" );
	local HPText = tostring( nNumber ).."/"..tostring( nMaxnumber );
	HPText = "#cFAFFA4"..HPText;
	SelfEquip_HP:SetText( HPText );


	-- nh§n ðßþc ma pháp giá tr¸
	nNumber = Player:GetData( "MP" );
	nMaxnumber = Player:GetData( "MAXMP" );

	local MPText = tostring( nNumber ).."/"..tostring( nMaxnumber );
	MPText = "#cFAFFA4"..MPText;
	SelfEquip_MP:SetText( MPText );
	
	
	-- tÑc gi§n
	local menpai = Player:GetData("MEMPAI");
	if 13 ~= menpai then
	  nNumber = Player:GetData("RAGE");
	  nMaxnumber = Player:GetData("MAXRAGE");
	  local RageText = tostring( nNumber ).."/"..tostring( nMaxnumber );
	  RageText = "#cFAFFA4"..RageText;
		SelfEquip_SP:SetText( RageText );	
		SelfEquip_SP_Text:SetText("#{INTERFACE_XML_481}")
	else
	  nNumber = math.mod(DataPool:GetPlayerMission_DataRound(328), 10000)
	  nMaxnumber = math.floor(DataPool:GetPlayerMission_DataRound(328)/10000)
	  local RageText = tostring( nNumber ).."/"..tostring( nMaxnumber );
	  RageText = "#cFAFFA4"..RageText;
		SelfEquip_SP:SetText( RageText );	
		SelfEquip_SP_Text:SetText("Cµng tình:")
		SelfEquip_SP_Text:SetToolTip("#{THJN_191001_01}")
	end


	-- nh§n ðßþc trß¾c m£t kinh nghi®m
	g_CurExperience = Player:GetData("EXP");
	local CurExpText = tostring( g_CurExperience );
	CurExpText = "#cC8B88E"..CurExpText;
	SelfEquip_Exp2:SetText( CurExpText );

	-- nh§n ðßþc thång c¤p c¥n kinh nghi®m
	g_RequireExperience = Player:GetData("NEEDEXP");
	local NeedExpText =  tostring( g_RequireExperience );
	NeedExpText = "#cC8B88E"..NeedExpText;
	SelfEquip_Exp1:SetText( NeedExpText );

	-- cån cÑ kinh nghi®m c¤m ho£c là Tá Khai thång c¤p
	if(g_CurExperience >= g_RequireExperience) then

		SelfEquip_UpLevel:Enable();
	else

		SelfEquip_UpLevel:Disable();
	end

	-- nh§n ðßþc c¤p b§c
	nNumber = Player:GetData( "LEVEL" );
	local LevelText = "C¤p "..tostring( nNumber );
	LevelText = "#cC8B88E"..LevelText;
	SelfEquip_Level:SetText( LevelText );

  local cur = AppearanceLevel()
  if cur.cur_level >= 1 and cur.cur_level <= table.getn(g_SelfEquip_PrettyImage) then
		SelfEquip_Pretty:SetToolTip(ScriptGlobal_Format("#{WGPF_191106_10}", cur.name))
		SelfEquip_Pretty:SetProperty("NormalImage", g_SelfEquip_PrettyImage[cur.cur_level][1])
		SelfEquip_Pretty:SetProperty("PushedImage", g_SelfEquip_PrettyImage[cur.cur_level][2])
		SelfEquip_Pretty:SetProperty("HoverImage", g_SelfEquip_PrettyImage[cur.cur_level][3])
	end

	-- if nNumber >= 10 then
		-- local nExpTimes = tonumber(g_CurExperience / g_RequireExperience)
		-- if nExpTimes == 1 or nExpTimes == 2 or nExpTimes == 5 then
			-- g_ShowLevelUp = 1
		-- end
	-- end

	-- nªu c¤p b§c l¾n h½n m² giá tr¸ c¤m cái nút.
	if( LEVEL_MAX_ENABLE <= nNumber ) then
		SelfEquip_UpLevel:Disable();
	end

  -- lñc lßþng
  nNumber = Player:GetData("STR");
  local StrText = tostring( nNumber );
  --StrText = "#DED784"..StrText;
	SelfEquip_Str:SetText( StrText );

	-- Linh Khí
  nNumber = Player:GetData("SPR");
  local SprText = tostring( nNumber );
  --SprText = "#DED784"..SprText;
	SelfEquip_Nimbus:SetText( SprText );

	-- th¬ ch¤t
	nNumber = Player:GetData("CON");
	local ConText = tostring( nNumber );
	SelfEquip_PhysicalStrength:SetText( ConText );


	-- ð¸nh lñc
	nNumber = Player:GetData("INT");
	SelfEquip_Stability:SetText( tostring( nNumber ) );

	-- thân pháp
	nNumber = Player:GetData("DEX");
	SelfEquip_Footwork:SetText( tostring( nNumber ) );

	-- còn th×a ðªm
	g_RemainPoint = Player:GetData("POINT_REMAIN");
	SelfEquip_Potential:SetText( tostring( g_RemainPoint ) );
	g_CurRemainPoint = g_RemainPoint;

	if(g_CurRemainPoint > 0) then

		Equip_Addition_Button1:Enable();
		Equip_Addition_Button2:Enable();
		Equip_Addition_Button3:Enable();
		Equip_Addition_Button4:Enable();
		Equip_Addition_Button5:Enable();

	end;


	-- v§t lý công kích
	nNumber = Player:GetData("ATT_PHYSICS");
	SelfEquip_Perporty1:SetText( tostring( nNumber ) );

	-- v§t lý phòng ngñ
	nNumber = Player:GetData("DEF_PHYSICS");
	if nNumber > 999999 then --?????? modified by hukai
		SelfEquip_Perporty3:SetText( "??????" );
	else
		SelfEquip_Perporty3:SetText( tostring( nNumber ) );
	end

	-- ma pháp công kích
	nNumber = Player:GetData("ATT_MAGIC");
	SelfEquip_Perporty2:SetText( tostring( nNumber ) );

	-- ma pháp phòng ngñ
	nNumber = Player:GetData("DEF_MAGIC");
	if nNumber > 999999 then --?????? modified by hukai
		SelfEquip_Perporty4:SetText( "??????" );
	else
		SelfEquip_Perporty4:SetText( tostring( nNumber ) );
	end

	-- Thi¬m T¸ dçn
	nNumber = Player:GetData("MISS");
	SelfEquip_Perporty6:SetText( tostring( nNumber ) );

	-- M®nh Trung dçn
	nNumber = Player:GetData("HIT");
	SelfEquip_Perporty7:SetText( tostring( nNumber ) );

	--zhangqiang, tu luy®n thuµc tính thêm thành ==============================
	if DataPool:Lua_GetXiuLianData("XIULIANFLAG") > 0 then
		nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_STR");
		local StrText = "#H+" .. tostring( nNumber );
		SelfEquip_Str_Plus:SetText( StrText );

		nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_SPR");
		local StrText = "#H+" .. tostring( nNumber );
		SelfEquip_Nimbus_Plus:SetText( StrText );

		nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_CON");
		local StrText = "#H+" .. tostring( nNumber );
		SelfEquip_PhysicalStrength_Plus:SetText( StrText );

		nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_INT");
		local StrText = "#H+" .. tostring( nNumber );
		SelfEquip_Stability_Plus:SetText( StrText );

		nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_DEX");
		local StrText = "#H+" .. tostring( nNumber );
		SelfEquip_Footwork_Plus:SetText( StrText );

		nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_HIT");
		local StrText = "#H+" .. tostring( nNumber );
		SelfEquip_Perporty7_Plus:SetText( StrText );

		nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_ATTP");
		local StrText = "#H+" .. tostring( nNumber );
		SelfEquip_Perporty1_Plus:SetText( StrText );

		nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_DEFP");
		local StrText = "#H+" .. tostring( nNumber );
		SelfEquip_Perporty3_Plus:SetText( StrText );

		nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_ATTM");
		local StrText = "#H+" .. tostring( nNumber );
		SelfEquip_Perporty2_Plus:SetText( StrText );

		nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_DEFM");
		local StrText = "#H+" .. tostring( nNumber );
		SelfEquip_Perporty4_Plus:SetText( StrText );

		nNumber = DataPool:Lua_GetXiuLianData("XIULIAN_MISS");
		local StrText = "#H+" .. tostring( nNumber );
		SelfEquip_Perporty6_Plus:SetText( StrText );
	else
		SelfEquip_Str_Plus:SetText( "" );
		SelfEquip_Nimbus_Plus:SetText( "" );
		SelfEquip_PhysicalStrength_Plus:SetText( "" );
		SelfEquip_Stability_Plus:SetText( "" );
		SelfEquip_Footwork_Plus:SetText( "" );
		SelfEquip_Perporty7_Plus:SetText( "" );
		SelfEquip_Perporty1_Plus:SetText( "" );
		SelfEquip_Perporty3_Plus:SetText( "" );
		SelfEquip_Perporty2_Plus:SetText( "" );
		SelfEquip_Perporty4_Plus:SetText( "" );
		SelfEquip_Perporty6_Plus:SetText( "" );
	 end
	--=======================================================

	-- hi¬u ý công kích
	nNumber = Player:GetData("CRITICALATTACK");
	SelfEquip_Perporty8:SetText( tostring( nNumber ) );

	SelfEquip_Perporty8_Plus:SetText( "" );

	-- hi¬u ý phòng ngñ
	nNumber = Player:GetData("CRITICALDEFENCE");
	SelfEquip_Perporty9:SetText( tostring( nNumber ) );

	SelfEquip_Perporty9_Plus:SetText( "" );

	-- sÑc s¯ng
	SelfEquip_ShowVigor();

	-- tinh lñc
	SelfEquip_ShowEnergy();

	-- môn phái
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
		strName = "#{THDXG_190705_03}";--???
	elseif(14== menpai) then
		strName = "#{XMPHM_210604_01}";
	elseif(15== menpai) then--menpai15 mptodo
		strName = "#{GMGameInterface_Script_DataPool_Info_ERenGu}";
	elseif(16== menpai) then--menpai16 Con Lon
		strName = "Côn Lôn";
			
	end

	-- thiªt trí bi¬u hi®n môn phái.
	SelfEquip_MenPai:SetText(strName);

	
	SelfEquip_UpdateXbwInfo()

	local sectLevel = DataPool:LuaFnGetZongMenData("ZONEMENTITLELEVEL");
	local sectStr = g_SelfEquip_SectTitleLevel[0].tips
	local sectImg = g_SelfEquip_SectTitleLevel[0].image
	local sectPush = g_SelfEquip_SectTitleLevel[0].push
	local sectHover = g_SelfEquip_SectTitleLevel[0].hover
	if g_SelfEquip_SectTitleLevel[sectLevel].tips ~= nil then
		sectStr = g_SelfEquip_SectTitleLevel[sectLevel].tips
		sectImg = g_SelfEquip_SectTitleLevel[sectLevel].image
		sectPush = g_SelfEquip_SectTitleLevel[sectLevel].push
		sectHover = g_SelfEquip_SectTitleLevel[sectLevel].hover
	end
	
	local fixRate, expAdd, curState = LuaFnGetCurZongmenTitleInfo()	
	
	SelfEquip_SectTitle:SetToolTip(ScriptGlobal_Format("#{TXYZ_230710_02}",sectStr, expAdd, fixRate))

	SelfEquip_SectTitle:SetProperty("NormalImage", sectImg)
	SelfEquip_SectTitle:SetProperty("PushedImage", sectPush)
	SelfEquip_SectTitle:SetProperty("HoverImage", sectHover)	
	
	if curState == 1 then
		SelfEquip_SectTitle_tips:Show()
	else
		SelfEquip_SectTitle_tips:Hide()
	end
	
	local nLevel =Player:GetData("LEVEL")	
	-- K4 #25/#30: Game.exe 15p has no XunzhangSysScript (Thien Huan system), the button only shows if the exe has it
	if nLevel >= 60 and XunzhangSysScript ~= nil then
		SelfEquip_Shoulder_Visual_Icon:Show()
	else
		SelfEquip_Shoulder_Visual_Icon:Hide()
	end
	
	-- thiªt trí bang hµi bi¬u hi®n
--	GetGuildTitle();

	-- nh§n ðßþc danh hi®u
--	GetCurTitle();

	-- thiªt trí thü ðµng ði«u tiªt ðªm cái nút trÕng thái.
	SetAcceptButtonState();

end
function LuaFnGetCurZongmenTitleInfo()
	local sectLevel = DataPool:LuaFnGetZongMenData("ZONEMENTITLELEVEL");
	local nData = {
	[0]={0,0,100},
	[1]={2,0,101},
	[2]={4,0,102},
	[3]={6,0,103},
	[4]={10,25,105},
	[5]={14,25,106},
	[6]={18,25,107},
	[7]={22,25,109},
	[8]={29,45,115},
	[9]={36,45,119},
	[10]={43,45,123},
	[11]={50,45,127},
	[12]={62,65,137},
	[13]={74,65,144},
	[14]={86,65,151},
	[15]={98,65,158},
	[16]={117,85,170},
	[17]={136,85,178},
	[18]={155,85,184},
	[19]={174,85,192},
	[20]={200,85,200},	
	}
	local nDataA = nData[sectLevel][1]
	local nDataB = nData[sectLevel][3]
	return nDataA,nDataB,1
end
function SelfEquip_SectTitle_Clicked()
	PushEvent("UI_COMMAND",2023100333)
end

-- näy sinh cái m¾i trang b¸
function Equip_RefreshEquip()


	--  thanh Không cái nút bi¬u hi®n ð° tiêu
	g_WEAPON:SetActionItem(-1);			--??
	g_CAP:SetActionItem(-1);				--??
	g_ARMOR:SetActionItem(-1);			--??
	g_CUFF:SetActionItem(-1);				--??
	g_BOOT:SetActionItem(-1);				--?
	g_SASH:SetActionItem(-1);				--??
	g_RING:SetActionItem(-1);				--??
	g_NECKLACE:SetActionItem(-1);		--??
	g_Dark:SetActionItem(-1);			--??
	g_RING_2:SetActionItem(-1);			--??2
	g_CHARM:SetActionItem(-1);			--??
	g_CHARM_2:SetActionItem(-1);		--??2
	g_WRIST:SetActionItem(-1);			--??
	g_SHOULDER:SetActionItem(-1);		--??
	g_LONGWEN:SetActionItem(-1);		--??
	g_RL:SetActionItem(-1);					--????

	local ActionWeapon 		= EnumAction(0, "equip");
	local ActionCap    		= EnumAction(1, "equip");
	local ActionArmor  		= EnumAction(2, "equip");
	local ActionCuff   		= EnumAction(3, "equip");
	local ActionBoot   		= EnumAction(4, "equip");
	local ActionSash   		= EnumAction(5, "equip");
	local ActionRing    	= EnumAction(6, "equip");
	local ActionNecklace	= EnumAction(7, "equip");
	local ActionMount			= EnumAction(17, "equip");
	local ActionRing_2		= EnumAction(11, "equip");
	local ActionCharm 		= EnumAction(12, "equip");
	local ActionCharm_2   = EnumAction(13, "equip");
	local ActionWrist  		= EnumAction(14, "equip");
	local ActionShoulder  = EnumAction(15, "equip");
	local ActionLongwen   	= EnumAction(9,"equip")
	local AciontRL			= EnumAction(10,"equip")

	-- bi¬u hi®n nhân thân thßþng vû khí trang b¸
	g_WEAPON:SetActionItem(ActionWeapon:GetID());			--??
	g_CAP:SetActionItem(ActionCap:GetID());						--??
	g_ARMOR:SetActionItem(ActionArmor:GetID());				--??
	g_CUFF:SetActionItem(ActionCuff:GetID());					--??
	g_BOOT:SetActionItem(ActionBoot:GetID());					--?
	g_SASH:SetActionItem(ActionSash:GetID());					--??
	g_RING:SetActionItem(ActionRing:GetID());					--??
	g_NECKLACE:SetActionItem(ActionNecklace:GetID());	--??
	g_Dark:SetActionItem(ActionMount:GetID());				--??
	g_RING_2:SetActionItem(ActionRing_2:GetID());			--??2
	g_CHARM:SetActionItem(ActionCharm:GetID());			--??
	g_CHARM_2:SetActionItem(ActionCharm_2:GetID());		--??2
	g_WRIST:SetActionItem(ActionWrist:GetID());			--??
	g_SHOULDER:SetActionItem(ActionShoulder:GetID());		--??
	g_LONGWEN:SetActionItem(ActionLongwen:GetID());		--??
	g_RL:SetActionItem(AciontRL:GetID());		--????

  --- bi¬u hi®n nhân thân thßþng bäo thÕch trang b¸ v¸


	SelfEquip_UpdateMask();
	SelfEquip_UpdateZhiZunAnimate()

	local nMinAttactLevel = DataPool:Lua_GetEnchanceMinLevel(0)
	local nMinDefenceLevel = DataPool:Lua_GetEnchanceMinLevel(1)
	local nSumLevel = 6 * (nMinAttactLevel + nMinDefenceLevel)

	if nSumLevel < m_EnchanceLevel[1] then
		SelfEquip_Effect:SetProperty("Image" , "set:UIIcons1 image:Equip_qianghua1" )
	elseif nSumLevel < m_EnchanceLevel[2] then
		SelfEquip_Effect:SetProperty("Image" , "set:UIIcons1 image:Equip_qianghua2" )
	elseif nSumLevel < m_EnchanceLevel[3] then
		SelfEquip_Effect:SetProperty("Image" , "set:UIIcons1 image:Equip_qianghua3" )
	elseif nSumLevel < m_EnchanceLevel[4] then
		SelfEquip_Effect:SetProperty("Image" , "set:UIIcons1 image:Equip_qianghua4" )
	else
		SelfEquip_Effect:SetProperty("Image" , "set:UIIcons1 image:Equip_qianghua5" )
	end

	SelfEquip_UpdateFiveElementsTip()
	
	--SelfEquip_UpdateXbwInfo()

end

function SelfEquip_Equip_Click( nTypeIn,buttonIn )

	local nType = tonumber( nTypeIn );
	local button = tonumber( buttonIn );
	if( nType == 11 ) then
		if( button == 1 ) then
			g_WEAPON:DoAction();	--??
		else
			g_WEAPON:DoSubAction();	--??
		end
	elseif( nType == 12 ) then
		if( button == 1 ) then
			g_ARMOR:DoAction();	--??
		else
			g_ARMOR:DoSubAction();	--??
		end
	elseif( nType == 1 ) then
		if( button == 1 ) then
			g_CAP:DoAction();	--??
		else
			g_CAP:DoSubAction();	--??
		end
	elseif( nType == 4 ) then
		if( button == 1 ) then
			g_CUFF:DoAction();	--??
		else
			g_CUFF:DoSubAction();	--??
		end
	elseif( nType == 6 ) then
		if( button == 1 ) then
			g_BOOT:DoAction();	--?
		else
			g_BOOT:DoSubAction();	--?
		end
	elseif( nType == 7 ) then
		if( button == 1 ) then
			g_RING:DoAction();	--??
		else
			g_RING:DoSubAction();	--??
		end
	elseif( nType == 5 ) then
		if( button == 1 ) then
			g_SASH:DoAction();	--??
		else
			g_SASH:DoSubAction();	--??
		end
	elseif( nType == 13) then
		if( button == 1 ) then
			g_NECKLACE:DoAction();	--??
		else
			g_NECKLACE:DoSubAction();	--??
		end
	elseif( nType == 14 ) then
		if( button == 1 ) then
			g_Dark:DoAction();	--??
		else
			g_Dark:DoSubAction();	--??
		end
	elseif( nType == 2 ) then
		if( button == 1 ) then
			g_SHOULDER:DoAction();	--??
		else
			g_SHOULDER:DoSubAction();	--??
		end
	elseif( nType == 3 ) then
		if( button == 1 ) then
			g_WRIST:DoAction();	--??
		else
			g_WRIST:DoSubAction();	--??
		end
	elseif( nType == 8 ) then
		if( button == 1 ) then
			g_RING_2:DoAction();	--??2
		else
			g_RING_2:DoSubAction();	--??
		end
	elseif( nType == 9 ) then
		if( button == 1 ) then
			g_CHARM:DoAction();	--??
		else
			g_CHARM:DoSubAction();	--??
		end
	elseif( nType == 10 ) then
		if( button == 1 ) then
			g_CHARM_2:DoAction();	--??2
		else
			g_CHARM_2:DoSubAction();	--??2
		end
	elseif( nType == 25 ) then
		if( button == 1 ) then
			g_LONGWEN:DoAction();	--??
		else
			g_LONGWEN:DoSubAction();	--??
		end
	elseif( nType == 16 ) then
		if( button == 1 ) then
			g_RL:DoAction();	--????
		else
			g_RL:DoSubAction();	--????
		end

	end
end


----------------------------------------------------------------------------
-- lñc lßþng ðªm cái nút
--
-- giäm b¾t lñc lßþng ðªm cái nút
function SelfEquip_Dec1_Click()

	if (g_AddStr > 0) then
		g_CurRemainPoint = g_CurRemainPoint + 1;
		if(g_CurRemainPoint > 0) then
			EanblePointAddButtion();
		end;

		g_AddStr = g_AddStr - 1;
	end

	if(g_AddStr <= 0) then
		g_AddStr = 0;
		Equip_Decrease_Button1:Disable();
	end

	-- bi¬u hi®n trß¾c m£t còn th×a ðªm
	ShowCurRemainPoint();

	-- thiªt trí còn th×a ðªm cái nút trÕng thái
	SetAcceptButtonState();

	-- bi¬u hi®n lñc lßþng
	ShowCurStr();

end

-- gia tång lñc lßþng ðªm cái nút
function SelfEquip_Add1_Click()

	if (g_CurRemainPoint > 0) then
		g_AddStr = g_AddStr + 1;
		if(g_AddStr > 0) then
			Equip_Decrease_Button1:Enable();
		end

		g_CurRemainPoint = g_CurRemainPoint - 1;
	end

	if(g_CurRemainPoint <= 0) then
		g_CurRemainPoint = 0;
		DisablePointAddButtion();
	end

	-- bi¬u hi®n trß¾c m£t còn th×a ðªm
	ShowCurRemainPoint();

	-- thiªt trí còn th×a ðªm cái nút trÕng thái
	SetAcceptButtonState();

	-- bi¬u hi®n lñc lßþng
	ShowCurStr();

end


-----------------------------------------------------------------------------
-- Linh Khí ðªm cái nút
--
-- giäm b¾t Linh Khí ðªm cái nút
function SelfEquip_Dec2_Click()

	if (g_AddSpr > 0) then
		g_CurRemainPoint = g_CurRemainPoint + 1;
		if(g_CurRemainPoint > 0) then
			EanblePointAddButtion();
		end

		g_AddSpr = g_AddSpr - 1;
	end

	if(g_AddSpr <= 0) then

		g_AddSpr = 0;
		Equip_Decrease_Button2:Disable();
	end

	-- bi¬u hi®n trß¾c m£t còn th×a ðªm
	ShowCurRemainPoint();

	-- thiªt trí còn th×a ðªm cái nút trÕng thái
	SetAcceptButtonState();

	-- bi¬u hi®n Linh Khí
	ShowCurSpr();

end

-- gia tång Linh Khí ðªm cái nút
function SelfEquip_Add2_Click()

	if (g_CurRemainPoint > 0) then
		g_AddSpr = g_AddSpr + 1;
		if(g_AddSpr > 0) then
			Equip_Decrease_Button2:Enable();
		end

		g_CurRemainPoint = g_CurRemainPoint - 1;
	end

	if(g_CurRemainPoint <= 0) then
		g_CurRemainPoint = 0;
		DisablePointAddButtion();
	end

	-- bi¬u hi®n trß¾c m£t còn th×a ðªm
	ShowCurRemainPoint();

	-- thiªt trí còn th×a ðªm cái nút trÕng thái
	SetAcceptButtonState();

	-- bi¬u hi®n Linh Khí
	ShowCurSpr();

end


-----------------------------------------------------------------------------
-- th¬ ch¤t ðªm cái nút
--
-- giäm b¾t th¬ ch¤t ðªm cái nút
function SelfEquip_Dec3_Click()

	if (g_AddCon > 0) then
		g_CurRemainPoint = g_CurRemainPoint + 1;
		if(g_CurRemainPoint > 0) then
			EanblePointAddButtion();
		end

		g_AddCon = g_AddCon - 1;
	end

	if(g_AddCon <= 0) then

		g_AddCon = 0;
		Equip_Decrease_Button3:Disable();
	end

	-- bi¬u hi®n trß¾c m£t còn th×a ðªm
	ShowCurRemainPoint();

	-- thiªt trí còn th×a ðªm cái nút trÕng thái
	SetAcceptButtonState();

	-- bi¬u hi®n th¬ ch¤t
	ShowCurCon();


end

-- gia tång th¬ ch¤t ðªm cái nút
function SelfEquip_Add3_Click()

	if (g_CurRemainPoint > 0) then
		g_AddCon = g_AddCon + 1;
		if(g_AddCon > 0) then
			Equip_Decrease_Button3:Enable();
		end

		g_CurRemainPoint = g_CurRemainPoint - 1;
	end

	if(g_CurRemainPoint <= 0) then
		g_CurRemainPoint = 0;
		DisablePointAddButtion();
	end

	-- bi¬u hi®n trß¾c m£t còn th×a ðªm
	ShowCurRemainPoint();

	-- thiªt trí còn th×a ðªm cái nút trÕng thái
	SetAcceptButtonState();

	-- bi¬u hi®n th¬ ch¤t
	ShowCurCon();

end


-------------------------------------------------------------------------------
-- ð¸nh lñc ðªm cái nút
--
-- giäm b¾t ð¸nh lñc ðªm cái nút
function SelfEquip_Dec4_Click()

	if (g_AddInt > 0) then
		g_CurRemainPoint = g_CurRemainPoint + 1;
		if(g_CurRemainPoint > 0) then
			EanblePointAddButtion();
		end

		g_AddInt = g_AddInt - 1;
	end

	if(g_AddInt <= 0) then

		g_AddInt = 0;
		Equip_Decrease_Button4:Disable();
	end

	-- bi¬u hi®n trß¾c m£t còn th×a ðªm
	ShowCurRemainPoint();

	-- thiªt trí còn th×a ðªm cái nút trÕng thái
	SetAcceptButtonState();

	-- bi¬u hi®n ð¸nh lñc
	ShowCurInt();

end

-- gia tång ð¸nh lñc ðªm cái nút
function SelfEquip_Add4_Click()

	if (g_CurRemainPoint > 0) then
		g_AddInt = g_AddInt + 1;
		if(g_AddInt > 0) then
			Equip_Decrease_Button4:Enable();
		end

		g_CurRemainPoint = g_CurRemainPoint - 1;
	end

	if(g_CurRemainPoint <= 0) then

		g_CurRemainPoint = 0;
		DisablePointAddButtion();
	end

	-- bi¬u hi®n trß¾c m£t còn th×a ðªm
	ShowCurRemainPoint();

	-- thiªt trí còn th×a ðªm cái nút trÕng thái
	SetAcceptButtonState();

	-- bi¬u hi®n ð¸nh lñc
	ShowCurInt();

end



--------------------------------------------------------------------------------
-- thân pháp ðªm cái nút
--
-- giäm b¾t thân pháp ðªm cái nút
function SelfEquip_Dec5_Click()

	if (g_AddDex > 0) then
		g_CurRemainPoint = g_CurRemainPoint + 1;
		if(g_CurRemainPoint > 0) then
			EanblePointAddButtion();
		end

		g_AddDex = g_AddDex - 1;
	end

	if(g_AddDex <= 0) then

		g_AddDex = 0;
		Equip_Decrease_Button5:Disable();
	end

	-- bi¬u hi®n trß¾c m£t còn th×a ðªm
	ShowCurRemainPoint();

	-- thiªt trí còn th×a ðªm cái nút trÕng thái
	SetAcceptButtonState();

	-- bi¬u hi®n thân pháp
	ShowCurDex();

end

-- gia tång thân pháp ðªm cái nút
function SelfEquip_Add5_Click()

	if (g_CurRemainPoint > 0) then
		g_AddDex = g_AddDex + 1;
		if(g_AddDex > 0) then
			Equip_Decrease_Button5:Enable();
		end

		g_CurRemainPoint = g_CurRemainPoint - 1;
	end

	if(g_CurRemainPoint <= 0) then

		g_CurRemainPoint = 0;
		DisablePointAddButtion();
	end

	-- bi¬u hi®n trß¾c m£t còn th×a ðªm
	ShowCurRemainPoint();

	-- thiªt trí còn th×a ðªm cái nút trÕng thái
	SetAcceptButtonState();

	-- bi¬u hi®n thân pháp
	ShowCurDex();

end

--------------------------------------------------------------------------------
--
-- Tá Khai t¤t cä ðªm gia tång cái nút
--
function EanbleAskAttrBn(bEnable)

	Equip_Addition_Button1:Enable();
	Equip_Addition_Button2:Enable();
	Equip_Addition_Button3:Enable();
	Equip_Addition_Button4:Enable();
	Equip_Addition_Button5:Enable();
end

--------------------------------------------------------------------------------
--
-- Tá Khai t¤t cä ðªm gia tång cái nút
--
function EanblePointAddButtion()

	Equip_Addition_Button1:Enable();
	Equip_Addition_Button2:Enable();
	Equip_Addition_Button3:Enable();
	Equip_Addition_Button4:Enable();
	Equip_Addition_Button5:Enable();
end


--------------------------------------------------------------------------------
--
-- c¤m t¤t cä ðªm gia tång cái nút
--
function DisablePointAddButtion()

	Equip_Addition_Button1:Disable();
	Equip_Addition_Button2:Disable();
	Equip_Addition_Button3:Disable();
	Equip_Addition_Button4:Disable();
	Equip_Addition_Button5:Disable();
end


--------------------------------------------------------------------------------
--
-- Tá Khai t¤t cä ðªm gia tång cái nút
--
function EanblePointDecButtion()

	Equip_Decrease_Button1:Enable();
	Equip_Decrease_Button2:Enable();
	Equip_Decrease_Button3:Enable();
	Equip_Decrease_Button4:Enable();
	Equip_Decrease_Button5:Enable();
end


--------------------------------------------------------------------------------
--
-- c¤m t¤t cä ðªm gia tång cái nút
--
function DisablePointDecButtion()

	Equip_Decrease_Button1:Disable();
	Equip_Decrease_Button2:Disable();
	Equip_Decrease_Button3:Disable();
	Equip_Decrease_Button4:Disable();
	Equip_Decrease_Button5:Disable();
end

function SelfEquip_Close()
	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = -1
	KillTimer("SelfEquip_AutoClick_Timer()")
	this:Hide();
end
---------------------------------------------------------------------------------
--
-- bi¬u hi®n trß¾c m£t ti«m nång
--
function ShowCurRemainPoint()

	SelfEquip_Potential:SetText( tostring( g_CurRemainPoint ) );

end

---------------------------------------------------------------------------------
--
-- bi¬u hi®n lñc lßþng
--
function ShowCurStr()

	SelfEquip_Str:SetText( tostring( g_AddStr + Player:GetData("STR") ) );

end

---------------------------------------------------------------------------------
--
-- bi¬u hi®n Linh Khí
--
function ShowCurSpr()

	SelfEquip_Nimbus:SetText( tostring( g_AddSpr + Player:GetData("SPR"))  );

end

---------------------------------------------------------------------------------
--
-- bi¬u hi®n th¬ ch¤t
--
function ShowCurCon()

	SelfEquip_PhysicalStrength:SetText( tostring( g_AddCon + Player:GetData("CON"))  );

end

---------------------------------------------------------------------------------
--
-- bi¬u hi®n ð¸nh lñc
--
function ShowCurInt()

	SelfEquip_Stability:SetText( tostring( g_AddInt + Player:GetData("INT"))  );

end

---------------------------------------------------------------------------------
--
-- bi¬u hi®n thân pháp
--
function ShowCurDex()

	SelfEquip_Footwork:SetText( tostring( g_AddDex + Player:GetData("DEX"))  );

end



---------------------------------------------------------------------------------
--
-- c¤m, Tá Khai xin ti«m nång cái nút ti«m nång cái nút
--
function SetAcceptButtonState()

	if(g_CurRemainPoint == g_RemainPoint) then

		SelfEquip_Accept:Disable();
	else

		SelfEquip_Accept:Enable();
	end;

end

---------------------------------------------------------------------------------
--
-- xin gia tång ti«m nång
--
function SelfEquip_Accept_Click()

	-- gæi ði sØa ð±i thuµc tính thïnh c¥u.
	Player:SendAskManualAttr(g_AddStr, g_AddSpr, g_AddCon, g_AddInt, g_AddDex);

	-- thí nghi®m sØ døng, hß¾ng phøc vø khí phäi trang b¸ k¬ lÕi tin tÑc
	--AskEquipDetial();

end

---------------------------------------------------------------------------------
--
-- trang ði¬m thai công nång
--
function SelfEquip_Individuation_Clicked(targetId)

-- 	if IsInTServer() == 1 then
-- --		PushDebugMessage("#{BHKF_140909_327}")
-- 		return
-- 	end
	--ðóng cØa m£t hình ki¬u tóc phát s¡c gi¾i m£t
	if(IsWindowShow("SelectFacestyle")) then
		CloseWindow("SelectFacestyle", true)
	end
	if(IsWindowShow("SelectHairstyle")) then
		CloseWindow("SelectHairstyle", true)
	end
	if(IsWindowShow("SelectHairColor")) then
		CloseWindow("SelectHairColor", true)
	end
	--Tá Khai trang ði¬m thai m£t biên
	PushEvent("OPEN_SHOP_DRESSER", "SelfEquip_Frame", targetId)
end

---------------------------------------------------------------------------------
--
-- thü ðµng ði«u chïnh thành công
--
function SelfEquip_ManualAttr_Success()

	g_AddStr = 0;					-- ???????????.
	g_AddSpr = 0;					-- ???????????.
	g_AddCon = 0;					-- ???????????.
	g_AddInt = 0;					-- ???????????.
	g_AddDex = 0;					-- ???????????.

	-- c¤m t¤t cä giäm b¾t ðªm cái nút
	DisablePointDecButtion();

	-- còn th×a không có phân ph¯i ðªm
	g_RemainPoint = g_CurRemainPoint;
	if(g_CurRemainPoint > 0) then

		EanblePointAddButtion();
	end


end

---------------------------------------------------------------------------------
--
-- ði¬m ðánh danh hi®u cái nút
--
function TitleButton_Click()

	g_bOpenTitleDlg = 1;
	-- Tá Khai danh hi®u m£t biên
	OpenTitleList();

end

----------------------------------------------------------------------------------
--
-- ði¬m ðánh bang hµi cái nút
--
function OpenConfraternity_click()

	-- Tá Khai ho£c ðóng cØa bang hµi m£t biên
	Guild:ToggleGuildDetailInfo();
end


----------------------------------------------------------------------------------
--
-- nh§n ðßþc trß¾c m£t title
--
--[[
function GetCurTitle()

	-- nh§n ðßþc trß¾c m£t danh hi®u.
	local strCurTitle = Player:GetCurTitle();
	SelfEquip_Agname:SetText(strCurTitle);

end

function GetGuildTitle()
	local szGuildName = Guild:GetMyGuildInfo("Name");
	if(nil ~= szGuildName and "" ~= szGuildName) then
		SelfEquip_Confraternity:SetText(szGuildName);
	else
		SelfEquip_Confraternity:SetText("");
	end
end
--]]
----------------------------------------------------------------------------------
--
-- ch÷n trang ngß¶i ch½i mô hình (hß¾ng tä)
--
function SelfEquip_Modle_TurnLeft(start)
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n b¡t ð¥u
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		SelfEquip_FakeObject:RotateBegin(-0.3);
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n kªt thúc
	else
		SelfEquip_FakeObject:RotateEnd();
	end
end

----------------------------------------------------------------------------------
--
-- ch÷n trang ngß¶i ch½i mô hình (hß¾ng hæu)
--
function SelfEquip_Modle_TurnRight(start)
	--hß¾ng hæu xoay tròn b¡t ð¥u
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		SelfEquip_FakeObject:RotateBegin(0.3);
	--hß¾ng hæu xoay tròn kªt thúc
	else
		SelfEquip_FakeObject:RotateEnd();
	end
end

---------------------------------------------------------------------------------
--
-- thiªt trí trÕng thái tooltip
--
function SelfEquip_SetStateTooltip()


	-- nh§n ðßþc trÕng thái thuµc tính
	local iIceDefine  		= Player:GetData( "DEFENCECOLD" );
	local iFireDefine 		= Player:GetData( "DEFENCEFIRE" );
	local iThunderDefine	= Player:GetData( "DEFENCELIGHT" );
	local iPoisonDefine		= Player:GetData( "DEFENCEPOISON" );

	--không hi®n th¸ phø kháng tính
	if (iIceDefine ~= nil and iIceDefine < 0) then
		iIceDefine = 0
	end
	if (iFireDefine ~= nil and iFireDefine < 0) then
		iFireDefine = 0
	end
	if (iThunderDefine ~= nil and iThunderDefine < 0) then
		iThunderDefine = 0
	end
	if (iPoisonDefine ~= nil and iPoisonDefine < 0) then
		iPoisonDefine = 0
	end

	local iIceAttack  		= Player:GetData( "ATTACKCOLD" );
	local iFireAttack 		= Player:GetData( "ATTACKFIRE" );
	local iThunderAttack	= Player:GetData( "ATTACKLIGHT" );
	local iPoisonAttack		= Player:GetData( "ATTACKPOISON" );

	local iIceResistOther	= Player:GetData( "RESISTOTHERCOLD" );
	local iFireResistOther= Player:GetData( "RESISTOTHERFIRE" );
	local iThunderResistOther	= Player:GetData( "RESISTOTHERLIGHT" );
	local iPoisonResistOther= Player:GetData( "RESISTOTHERPOISON" );

	local iIceResistLimit = Player:GetData("SUBRESISTLIMITCOLD")
	local iFireResistLimit = Player:GetData("SUBRESISTLIMITFIRE")
	local iThunderResistLimit = Player:GetData("SUBRESISTLIMITLIGHT")
	local iPoisonResistLimit = Player:GetData("SUBRESISTLIMITPOISON")

	local iEnchanceAtt,iEnchanceDef = DataPool:GetChuanCi()


	SelfEquip_IceFastness:SetToolTip("Bång công: "..tostring(iIceAttack).."#rKháng Bång: "..tostring(iIceDefine)..LuaGetInFanSkill(2).."#rGiäm kháng Bång: "..tostring(iIceResistOther)..LuaGetInFanSkill(6).."#{JKXX_091228_1}"..tostring(iIceResistLimit) );
	SelfEquip_FireFastness:SetToolTip("Höa công: "..tostring(iFireAttack).."#rKháng Höa: "..tostring(iFireDefine)..LuaGetInFanSkill(1).."#rGiäm kháng Höa: "..tostring(iFireResistOther)..LuaGetInFanSkill(5).."#{JKXX_091228_2}"..tostring(iFireResistLimit) );
	SelfEquip_ThunderFastness:SetToolTip("Huy«n công: "..tostring(iThunderAttack).."#rKháng Huy«n: "..tostring(iThunderDefine)..LuaGetInFanSkill(4).."#rGiäm kháng Huy«n: "..tostring(iThunderResistOther)..LuaGetInFanSkill(8).."#{JKXX_091228_3}"..tostring(iThunderResistLimit) );
	SelfEquip_PoisonFastness:SetToolTip("Ðµc công: "..tostring(iPoisonAttack).."#rKháng Ðµc: "..tostring(iPoisonDefine)..LuaGetInFanSkill(5).."#rGiäm kháng Ðµc: "..tostring(iPoisonResistOther)..LuaGetInFanSkill(7).."#{JKXX_091228_4}"..tostring(iPoisonResistLimit) );

	--Thiên nhu®  Ð¸a bàn
	if iEnchanceAtt ~= nil and iEnchanceDef ~= nil then
		local nMinAttackLevel = DataPool:Lua_GetEnchanceMinLevel(0)
		local nMinDefenceLevel = DataPool:Lua_GetEnchanceMinLevel(1)
		
		local nAttackValue = DataPool:Lua_GetEnchanceSetInfo( 0 , 3, nMinAttackLevel )
		local nDefenceValue = DataPool:Lua_GetEnchanceSetInfo( 1 , 3, nMinDefenceLevel )
		local nAttackValueAdd = math.ceil(( iEnchanceAtt * nAttackValue ) / ( 100 + nAttackValue ))
		local nDefenceValueAdd = math.ceil(( iEnchanceDef * nDefenceValue ) / ( 100 + nDefenceValue ))
	
		
		local strAttackTip = ScriptGlobal_Format("#{ZBQH_130521_28}" ,tostring(iEnchanceAtt) , tostring(nAttackValueAdd))
		local strDefenceTip = ScriptGlobal_Format("#{ZBQH_130521_30}" ,tostring(iEnchanceDef) , tostring(nDefenceValueAdd))

		SelfEquip_HurtFastness:SetToolTip(strAttackTip.."#r#{ZBQH_130521_29}" )
		SelfEquip_DefenceFastness:SetToolTip(strDefenceTip.."#r#{ZBQH_130521_31}" )
	end

	--Th¥n Mµc Vß½ng Ðïnh
	local nLevel = Player:GetData("LEVEL")
	if nLevel == nil or nLevel < 15 then
		SelfEquip_ShenDing_Icon:SetToolTip("#{XLDL_140606_01}");
	else
		--th¬ lñc
		local nConValue = DataPool:GetDataShenDing("LIANDANLUCONVALUE")+DataPool:GetDataShenDing("RongHeConValue")
		local strConText = "#{XLDL_140606_02}";
		if nConValue ~= nil and nConValue > 0 then
			strConText = strConText.."#rth¬ lñc: +"..tostring(nConValue)
		end
		--thuµc tính công
		local nIce, nFire, nThunder, nPoison = DataPool:GetDataShenDing("Attack_IFTPValue")
		if nIce ~= nil and nIce > 0 then
			strConText = strConText.."#rBång Công: +"..tostring(nIce);
		end
		if nFire ~= nil and nFire > 0 then
			strConText = strConText.."#rHöa Công: +"..tostring(nFire);
		end
		if nThunder ~= nil and nThunder > 0 then
			strConText = strConText.."#rHuy«n Công: +"..tostring(nThunder);
		end
		if nPoison ~= nil and nPoison > 0 then
			strConText = strConText.."#rÐµc Công ðánh: +"..tostring(nPoison);
		end

		SelfEquip_ShenDing_Icon:SetToolTip(strConText);
	end
	
	-- thiªt trí chiªn ð¤u ðánh giá
	local nNumberE = DataPool:GetZDPingFeng(0)
	-- SelfEquip_FightScore:SetText( "#{ZDPF_130115_01}"..tostring(nNumber) );
	local equipScoreHH = DataPool:GetZDPingFeng(1)
	SelfEquip_FightScore_Text:SetText( "#{ZDPF_130115_01}"..tostring(nNumberE) );
	SelfEquip_FightScore_Text:SetToolTip(ScriptGlobal_Format("#{ZDPF_130115_02}",equipScoreHH))
	--thång c¤p khóa
	 --SelfEquip_LevelupLock_Update()
		
end

function SelfEquip_CheckLevelupLock()
	local nDeltaTime = 0;
	local bLock = Pneuma:GetMF( 3506 );
	local nUnlockTime = DataPool:GetPlayerMission_DataRound( 2477 )
	local nCurTime =  DataPool:GetCurrentServerTime();
	if nUnlockTime > 0 and (nCurTime - nUnlockTime) < 3600*24*3 then
		nDeltaTime = nUnlockTime + 3600*24*3 - nCurTime;
	end
	if nUnlockTime > 0 and (nCurTime - nUnlockTime) >= 3600*24*3 then
		bLock = 0;
	end
		
	if bLock >= 1 and nDeltaTime <= 0 then	--??
		return 2, 0;
	elseif bLock >= 1 and nDeltaTime > 0 then	--???
		return 3, nDeltaTime;		
	end	
	
	--chßa khóa lÕi
	return 1, 0;
end

function SelfEquip_LevelupLock_Update()

	-- local nLevel = Player:GetData("LEVEL");
	-- if ( nLevel >= 30 and nLevel < 119 ) then
		-- local nLockState, nDeltaTime = SelfEquip_CheckLevelupLock();	
		-- if nLockState == 1 then	--chßa khóa lÕi
			-- SelfEquip_LevelUpLock:SetToolTip("#{JSSJ_220303_01}")
			-- SelfEquip_LevelUpLock:Hide();
			-- SelfEquip_LevelUpLock_SuoLian:Hide();
			-- SelfEquip_LevelUpLock_Opening:Hide();
			-- SelfEquip_LevelUpLock_Open:Show();
		
		-- elseif nLockState == 2 then	--b¸ khóa
			-- SelfEquip_LevelUpLock:SetToolTip("#{JSSJ_220303_02}")
			-- SelfEquip_LevelUpLock:Show();
			-- SelfEquip_LevelUpLock_Open:Hide();
			-- SelfEquip_LevelUpLock_Opening:Hide();
			-- SelfEquip_LevelUpLock_SuoLian:Show();			
		
		-- elseif nLockState == 3 then	--giäi khóa trung
			-- local szTooltip="";
			-- if nDeltaTime > 3600*24 then
				-- local nDeltaHour = math.floor( nDeltaTime / 3600 );
				-- szTooltip = ScriptGlobal_Format( "#{JSSJ_220303_03}", math.floor(nDeltaHour/24), math.mod(nDeltaHour,24) )
			-- elseif nDeltaTime >= 3600 then
				-- local nDeltaHour = math.floor( nDeltaTime / 3600 );
				-- szTooltip = ScriptGlobal_Format( "#{JSSJ_220303_04}", math.mod(nDeltaHour,24) )
			-- else
				-- szTooltip = ScriptGlobal_Format( "#{JSSJ_220303_05}", math.floor(nDeltaTime/60)+1 )
			-- end
		
			-- SelfEquip_LevelUpLock:SetToolTip(szTooltip);
			-- SelfEquip_LevelUpLock:Show();
			-- SelfEquip_LevelUpLock_Open:Hide();
			-- SelfEquip_LevelUpLock_SuoLian:Show();
			-- SelfEquip_LevelUpLock_Opening:Show();

			-- if g_SelfEquip_LevelLock_IsSetTimer == 0 then			
				-- SetTimer("SelfEquip","SelfEquip_LevelupLock_Update()", 1000)
				-- g_SelfEquip_LevelLock_IsSetTimer = 1;
			-- end
		-- end
		
	-- else
		SelfEquip_LevelUpLock:Hide();
		SelfEquip_LevelUpLock_Open:Hide();
		SelfEquip_LevelUpLock_SuoLian:Hide();
		SelfEquip_LevelUpLock_Opening:Hide();
	-- end	
end
---------------------------------------------------------------------------------
--
-- bi¬u hi®n sÑc s¯ng
--
function SelfEquip_ShowVigor()
	--

	local iVigor = Player:GetData("VIGOR");
	local iVigorMax = Player:GetData("MAXVIGOR");
	local VigorText = tostring(iVigor).."/"..tostring(iVigorMax);
	SelfEquip_Vigor:SetText( VigorText );

end

---------------------------------------------------------------------------------
--
-- bi¬u hi®n sÑc s¯ng
--
function SelfEquip_ShowEnergy()
	--

	local iEnergy 	 = Player:GetData("ENERGY");
	local iEnergyMax = Player:GetData("MAXENERGY");
	local EnergyText = tostring(iEnergy).."/"..tostring(iEnergyMax);
	SelfEquip_Energy:SetText(EnergyText);


end


----------------------------------------------------------------------------------------
--
-- ðóng cØa m£t biên
--

function SelfEquip_CloseUI()
	-- Tá Khai ho£c là ðóng cØa danh hi®u m£t biên
	CloseTitleList();
	SelfEquip_FakeObject:SetFakeObject("")
	SelfEquip_Close();

    if "SelfEquip" == GetFreshManGuideOwner() then
        CloseFreshManGuide()
    end
    g_NeedTipID = -1
    
  if g_SelfEquip_LevelLock_IsSetTimer == 1 then
   	g_SelfEquip_LevelLock_IsSetTimer = 0;
   	--KillTimer("SelfEquip_LevelupLock_Update()");
  end
end





function SelfEquip_SetTabColor(idx)
	-- if(idx == nil or idx < 0 or idx > 5) then
		-- return;
	-- end

	-- local i = 0;
	-- local selColor = "#Y";
	-- local noselColor = "";
	-- local tab = {
								-- [0] = SelfEquip_SelfEquip,
								-- SelfEquip_SelfData,
								-- SelfEquip_Pet,
								-- SelfEquip_Ride,
								-- SelfEquip_JingMai,
								-- SelfEquip_OtherInfo,
							-- };

	-- while i < 6 do
		-- if(i == idx) then
			-- tab[i]:SetText(selColor..SELFEQUIP_TAB_TEXT[i]);
		-- else
			-- tab[i]:SetText(noselColor..SELFEQUIP_TAB_TEXT[i]);
		-- end
		-- i = i + 1;
	-- end
	return
end





function SelfEquip_LevelUpLock_Clicked()
	local nLockState, nDeltaTime = SelfEquip_CheckLevelupLock();
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnLevelupLock")
		Set_XSCRIPT_ScriptID(800801)
		Set_XSCRIPT_Parameter(0, nLockState)
		Set_XSCRIPT_Parameter(1, 0)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end



function Ride_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	OpenRidePage();
	SelfEquip_SetTabColor(0);

	if (g_CurActFlashType == 4) then
		PushEvent("OPEN_FRESHMAN_NEWNPCCHAT",4)
	end
end

function Other_Info_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	OtherInfoPage();
    UpdateDoubleExpData();

end

function SelfEquip_UpdateMask()

	local i
	for i=0,22 do
		if i ~= 9 and i ~=10 and i~= 8 and i~= 18 and i~= 21 and i~= 16 and i ~= 22 then   --8:?? 9:?? 10:?? 18:??
			SelfEquip_UpdateMaskByIndex( i );
		end
	end
end
function SelfEquip_UpdateMaskByIndex( index )
	local ActionIndex = EnumAction(index, "equip");
	if( ActionIndex:GetEquipDur() < 0.1   ) then
		if index ~= 17 then
			g_EquipMask[ index ]:Show();
		end
	else
		g_EquipMask[ index ]:Hide();
	end
end

function SelfEquip_UpdateZhiZunAnimate()

	for i = 1 , 15 do
		if i ~= 8 and i ~= 9 and i ~= 10 then			--8:?? 9:?? 10:??
			local ActionEquip = EnumAction(i, "equip")
			if ActionEquip ~= nil and ActionEquip:GetDefineID() ~= -1 then
				if DataPool:Lua_GetEquipZhiZunType(i) == 1 then
					m_ZhiZunAnimate[ i ]:Show()
					m_ZhiZunAnimate[ i ]:SetProperty("Animate" , "ZhiZun_Flash_Big")
				elseif DataPool:Lua_GetEquipZhiZunType(i) == 2 then
					m_ZhiZunAnimate[ i ]:Show()
					m_ZhiZunAnimate[ i ]:SetProperty("Animate" , "JunXian_Flash3")
				elseif DataPool:Lua_GetEquipZhiZunType(i) == -1 then
					m_ZhiZunAnimate[ i ]:Hide()
				end
			else
				m_ZhiZunAnimate[ i ]:Hide()
			end
		end
	end

end


function SelfEquip_Open()

	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = -1
	SetTimer("SelfEquip", "SelfEquip_AutoClick_Timer()", g_AutoClickTimer_Step)

	SelfEquip_CloseSameGroupWindow()
	LEVEL_MAX_ENABLE = 129
	-- local nSpecKaJi89 = Player : GetData("SPECKAJI89") 
	-- if KaJi:LuaFnIsKaJiServer() == 1 then
		-- LEVEL_MAX_ENABLE = KaJi:LuaFnGetKaJiLeveL()	
	-- elseif nSpecKaJi89 == 1 or nSpecKaJi89 == 2 then
		-- LEVEL_MAX_ENABLE = 89
	-- end
	this:Show();
	SelfEquip_Exterior_Tips()
	-- SelfEquip_YR_Tips()
end

function SelfEquip_AskLevelup()
		-- thång c¤p l¥n thÑ hai xác nh§n khuông s¯ li®u trí mµt chút
		-- AskLevelUpAfterSec(1);
  local PlayerLevel = Player:GetData( "LEVEL" )
    local EvaluateLevelList = { 30, 45, 65, 75, 85 }

    local strMasterName = GetMasterName()

    if "" ~= strMasterName then   --??????????????????,?????
        local ListSize = table.getn( EvaluateLevelList )
		for i = 1, ListSize do
			if EvaluateLevelList[ i ] == ( PlayerLevel+1 ) and PlayerLevel < 45 then
				--Tá Khai ðánh giá m£t biên

				AskEvaluateAndLevelup()
				return
			end
		end
    end

    AskLevelUp( tonumber(0) )



end



function SelfEquip_ShowTooltip(Subject)
	if (g_PropertyTable[Subject] ~= nil) then
		if g_PropertyTable[Subject]:GetText() == "" then
			g_PropertyTable[Subject]:SetToolTip("")
		else
			if (g_XiulianTipTable[Subject] ~= nil) then
				g_PropertyTable[Subject]:SetToolTip( g_XiulianTipTable[Subject] )
			end
		end
	end
end

-- trùng trí nhân v§t vai di­n còn th×a thuµc tính ði¬m cùng ðã phân ph¯i thuµc tính ði¬m
function SelfEquip_ResetCharRemainPoint()
	g_AddStr = 0;					-- ???????????.
	g_AddSpr = 0;					-- ???????????.
	g_AddCon = 0;					-- ???????????.
	g_AddInt = 0;					-- ???????????.
	g_AddDex = 0;					-- ???????????.

	-- c¤m dùng thuµc tính ði¬m gia tång cùng giäm b¾t thao tác
	DisablePointAddButtion();
	DisablePointDecButtion();

	-- thu hoÕch còn th×a thuµc tính ði¬m
	local nNumber 		= Player:GetData("POINT_REMAIN");
	g_CurRemainPoint 	= nNumber;
	g_RemainPoint   	= nNumber;

	-- ð±i m¾i bi¬u hi®n
	ShowCurStr();
	ShowCurSpr();
	ShowCurCon();
	ShowCurInt();
	ShowCurDex();
	ShowCurRemainPoint();

	if(g_CurRemainPoint > 0) then
		EanblePointAddButtion();
	end

	-- thiªt trí thü ðµng ði«u tiªt ðªm cái nút trÕng thái.
	SetAcceptButtonState();
end

--***************************************************
-- thanh Không thØ tiêu dài ¤n d¤u hi®u
--***************************************************
function SelfEquip_AutoClick_Clear(id)
	id = tonumber(id)
	if (id == g_AutoClick_BtnFlag) then
		g_AutoClick_BtnFlag = -1
	end
end

--***************************************************
-- ðúng gi¶ khí H°i công hàm thuyên chuy¬n công tác s±
--    thñc hi®n ch§m kh·i ðµng, v« sau có th¬ lo l¡ng gia t¯c (sñ t¤t yªu không l¾n)
--***************************************************
function SelfEquip_AutoClick_Timer()
	if (g_AutoClick_BtnFlag ~= -1) then
		-- l¥n ð¥u tiên LButtonsau träi qua Xcái Timerm¾i tính b¡t ð¥u, nói cách khác là  g_AutoClickTimer_Step * X th¶i ði¬m b¡t ð¥u tiªn hành tñ ðµng thêm, nhß v§y vì phòng ng×a v¯n yªu ði¬m ðánh mµt chút kªt quä ði¬m thi®t nhi«u hÕ
		if (g_AutoClick_Going < 4) then
			g_AutoClick_Going = g_AutoClick_Going + 1
			--trß¾c m¡t trß¾c thiªt trí  6 Step  ch¶ ðþi th¶i gian, phía dß¾i chú thích s¯ hi®u có th¬ sau lÕi dùng cho thñc hi®n ch§m kh·i ðµng, ðu±i d¥n gia t¯c hi®u quä.
			--if (g_AutoClick_Going == 2 or g_AutoClick_Going == 5) then
				--g_AutoClick_FunList[g_AutoClick_BtnFlag]()
			--end
		else
			g_AutoClick_FunList[g_AutoClick_BtnFlag]()
		end
	end
end

--***************************************************
-- thØ tiêu tä ki®n buông ra thao tác
--    chú ý n½i này kÏ th§t là thay thª  Click, cho nên c¥n ch¤p hành mµt l¥n  Click thao tác
--***************************************************
function SelfEquip_AutoClick_LButtonUp(id)
	id = tonumber(id)
	SelfEquip_AutoClick_Clear(id)
	g_AutoClick_FunList[id]()
end

--***************************************************
-- thiªt trí ðúng gi¶ khí
--    thiªt trí d¤u hi®u thuyªt minh thØ tiêu ðã ¤n hÕ
--***************************************************
function SelfEquip_AutoClick_SetTimer(id)
	id = tonumber(id)
	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = id
end

--***************************************************
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--***************************************************
function SelfEquip_Frame_On_ResetPos()
	SelfEquip_Frame:SetProperty("UnifiedXPosition", g_SelfEquip_Frame_UnifiedXPosition);
	SelfEquip_Frame:SetProperty("UnifiedYPosition", g_SelfEquip_Frame_UnifiedYPosition);
end

--!!!reloadscript =SelfEquip
function SelfEquip_FreshManGuide(nType, nTextID, nPosID)
    CloseFreshManGuide()
    if nType ~= 1 and      --1 is reset and open
        nType ~= 2 then    --2 is modify
        return
    end
--    if g_NeedTipID < 1 then
--        return
--    end

    local fX = 0
    local fY = 0
    local nPosX = tonumber(SelfEquip_Frame:GetProperty("AbsoluteXPosition"))
    local nPosY = tonumber(SelfEquip_Frame:GetProperty("AbsoluteYPosition"))

    if 1 == nPosID then
        fX, fY = this:GetChildOffset("SelfEquip_UpLevel")
        fX = fX + SelfEquip_UpLevel:GetProperty("AbsoluteWidth") / 2
        fY = fY + SelfEquip_UpLevel:GetProperty("AbsoluteHeight") / 2
	OpenFreshManGuide(nType, nTextID, fX, fY, "SelfEquip", "northeast")
    elseif 2 == nPosID then
	fX, fY = this:GetChildOffset("SelfEquip_UpLevel")
	local fH = tonumber(SelfEquip_UpLevel:GetProperty("AbsoluteHeight"))
	local fW = tonumber(SelfEquip_UpLevel:GetProperty("AbsoluteWidth"))
	fX = tonumber(fX + nPosX + fW - 30)
	fY = math.floor(tonumber(fY + nPosY + (fH * 0.5)) + 10)
	OpenFreshManGuideNew(nType, fX, fY, fW, fH, 16, 3, "SelfEquip")
	g_CurActFlashType = nPosID
	local nLevel = Player:GetData("LEVEL")
	if nLevel == 10 then		--2013Q3??????????10?????11?????????
		PushEvent("OPEN_FRESHMAN_NEWNPCCHAT",13)
	end
    elseif 3 == nPosID then
	fX, fY = this:GetChildOffset("SelfEquip_Close")
	local fH = tonumber(SelfEquip_Close:GetProperty("AbsoluteHeight"))
	local fW = tonumber(SelfEquip_Close:GetProperty("AbsoluteWidth"))
	fX = tonumber(fX + nPosX + fW)
	fY = math.floor(tonumber(fY + nPosY + (fH * 0.5)))
	OpenFreshManGuideNew(nType, fX, fY, fW, fH, 14, 3, "SelfEquip")
	local nLevel = Player:GetData("LEVEL")
	if nLevel == 11 then		--2013Q3??????????10?????11?????????
		PushEvent("OPEN_FRESHMAN_NEWNPCCHAT",14)
	end
	g_CurActFlashType = nPosID
	elseif 4 == nPosID then
	fX, fY = this:GetChildOffset("SelfEquip_Ride")
	local fH = tonumber(SelfEquip_Ride:GetProperty("AbsoluteHeight"))
	local fW = tonumber(SelfEquip_Ride:GetProperty("AbsoluteWidth"))
	fX = tonumber(fX + nPosX + fW - 120)
	fY = math.floor(tonumber(fY + nPosY + (fH * 0.5)) + 40)
	OpenFreshManGuideNew(nType, fX, fY, fW, fH, 22, 3, "SelfEquip")--xjc
	g_CurActFlashType = nPosID
    else
        return
    end

end

--	M¾i b¡t ð¥u vû khí chï dçn. . . . Quä thñc chính là hãm hÕi cha thôi. . .
function SelfEquip_FirstWeaponGuide()
	Equip_RefreshEquip()
	g_WEAPON:SetProperty("FlashAnimateEnable", 0)
	SelfEquip_FreshManGuide(1, 18, 3)
	KillTimer("SelfEquip_FirstWeaponGuide()")
	--SelfEquip_11:SetActionFlash(0)
end

--2011Q3 tân thü nhi®m vø uichï dçn
function SelfEquip_OnShown()
    if g_NeedTipID > 0 then
        SelfEquip_FreshManGuide(1, g_NeedTipText, g_NeedTipID)
    end
end
function SelfEquip_OnMoved()
    if "SelfEquip" == GetFreshManGuideOwner() then
	    SelfEquip_FreshManGuide(2, -1, g_CurActFlashType)
--        OpenFreshManGuide(2, -1, -1, -1)
    end
end


function SelfEquip_BaoShiCheck_Clicked( btnIndex )
    if btnIndex < 0 or btnIndex > 17 then
        return
    end
    PushEvent( "GEM_CONTAINER_CHECK", btnIndex, 0 )
end

local g_SelfEuip_TypeList =
{
	[1]  = { name="#{WBSS_120727_34}", gemConIndex=0,  equipIndex=0,  },    --- ??
	[2]  = { name="#{WBSS_120727_26}", gemConIndex=11, equipIndex=14, },    --- ??
	[3]  = { name="#{WBSS_120727_30}", gemConIndex=6,  equipIndex=6,  },    --- ?????
	[4]  = { name="#{WBSS_120727_31}", gemConIndex=8,  equipIndex=11, },    --- ?????
	[5]  = { name="#{WBSS_120727_32}", gemConIndex=9,  equipIndex=12, },    --- ?????
	[6]  = { name="#{WBSS_120727_33}", gemConIndex=10, equipIndex=13, },    --- ?????
	[7]  = { name="#{WBSS_120727_35}", gemConIndex=2,  equipIndex=2,  },    --- ??
	[8]  = { name="#{WBSS_120727_24}", gemConIndex=1,  equipIndex=1,  },    --- ??
	[9]  = { name="#{WBSS_120727_25}", gemConIndex=12, equipIndex=15, },    --- ??
	[10] = { name="#{WBSS_120727_27}", gemConIndex=3,  equipIndex=3,  },    --- ??
	[11] = { name="#{WBSS_120727_28}", gemConIndex=5,  equipIndex=5,  },    --- ??
	[12] = { name="#{WBSS_120727_29}", gemConIndex=4,  equipIndex=4,  },    --- ??
	[13] = { name="#{WBSS_120727_36}", gemConIndex=7,  equipIndex=7,  },    --- ??
	[14] = { name="#{WBSS_120727_37}", gemConIndex=13, equipIndex=17, },    --- ??
	[15] = { name="#{WBSS_120727_39}", gemConIndex=15, equipIndex=9, },    --- ??
	[16] = { name="#{WBSS_120727_38}", gemConIndex=14, equipIndex=18, },    --- ??
	[17] = { name="#{BHZB_140521_241}", gemConIndex=16, equipIndex=10, },    --- ?? 
	[18] = { name="#{HXYSJ_141031_131}", gemConIndex=17, equipIndex=21, },    --- ???
	[19] = { name="#{WBSS_230829_01}", gemConIndex=18, equipIndex=23, },    --- ????
}

--- TODO: Chú ý: Ðß½ng ngß¶i ch½i ð±i trang b¸ th¶i ði¬m, cûng mu¯n sØa chæa này ð¸a phß½ng bi¬u hi®n
function SelfEquip_UpdateGemContainer( )
    --- ðß½ng ngß¶i ch½i chßa h÷c ðßþc M£c trong bäo kh¯ tùy thân trao ð±i khi, trang b¸ v¸ bäo thÕch xem xét cái nút Vi bøi thái
    local gemSwitchSkillID = 278


	if( Player:GetSkillInfo( gemSwitchSkillID, "learn") ) then
	else
        for i = 1, g_SelfEquip_Gem_Contain_Num do

			g_SelfEquip_Gem_Check_Buttons_green[i] : Hide()
			g_SelfEquip_Gem_Check_Buttons_red[i]   : Hide()
			g_SelfEquip_Gem_Check_Buttons_BK[i]    : Show()

        end
        return
	end

    local ret = 0
    for i = 1, g_SelfEquip_Gem_Contain_Num do
        g_SelfEquip_Gem_Check_Buttons_BK[i]    : Hide()
        ret = SelfEquip_Can_SwitchGem( i )
        if ret == 1 then
            --- bình thß¶ng thái: Ngß¶i ch½i h÷c ðßþc M£c trong bäo kh¯ tùy thân trao ð±i, trang b¸ v¸ thßþng t°n tÕi trang b¸ thä t¤t cä trang b¸ v¸ thßþng bäo thÕch ð«u có th¬ tiªn hành trao ð±i khi
            g_SelfEquip_Gem_Check_Buttons_green[i] : Enable()
            g_SelfEquip_Gem_Check_Buttons_green[i] : Show()
            g_SelfEquip_Gem_Check_Buttons_green[i] : SetToolTip( "#{WBSS_120727_44}" )
            g_SelfEquip_Gem_Check_Buttons_red[i]   : Hide()
        else
            --- d¸ thß¶ng thái: Ngß¶i ch½i h÷c ðßþc M£c trong bäo kh¯ tùy thân trao ð±i, trang b¸ v¸ thßþng không t°n tÕi trang b¸ ho£c phi t¤t cä trang b¸ v¸ thßþng bäo thÕch ð«u có th¬ tiªn hành trao ð±i khi
            g_SelfEquip_Gem_Check_Buttons_red[i]   : Enable()
            g_SelfEquip_Gem_Check_Buttons_red[i]   : Show()
            g_SelfEquip_Gem_Check_Buttons_red[i]   : SetToolTip( "#{WBSS_120727_44}" )
            g_SelfEquip_Gem_Check_Buttons_green[i] : Hide()
        end
    end
end

function SelfEquip_Can_SwitchGem( curSel )

	if curSel == 16 then
		curSel = 17
	end
	local conPos     = g_SelfEuip_TypeList[curSel].gemConIndex
    local equipPoint = g_SelfEuip_TypeList[curSel].equipIndex

    --- nh§n ðßþc trang b¸ thßþng bäo thÕch
    local equipTypeList = {}
    local isHaveEquip, gemIndex1, gemIndex2, gemIndex3, gemIndex4 = 0,0,0,0,0--PlayerPackage : SplitWearedEquipGem( equipPoint )
    local gemIndexList  = {}
    gemIndexList[1] = gemIndex1
    gemIndexList[2] = gemIndex2
    gemIndexList[3] = gemIndex3
    gemIndexList[4] = gemIndex4
    if isHaveEquip == 1 then
        for i = 1, 4 do
            if gemIndexList[i] > 0 then
                equipTypeList[i] = SelfEquip_GetGemTypeByIndex( gemIndexList[i] )
            else
                equipTypeList[i] = -1
            end
        end
    else
        --- không có trang b¸
        return 0
    end

    --- tiªp theo nh§n ðßþc trang b¸ v¸ thßþng bäo thÕch loÕi hình
    local gemConTypeList  = { }
    local bHaveGemCon     = 0       --- ?????????
   -- LifeAbility : GemContainer_Update()
    for i = 1, 4 do
        local nItemID, tmpGemType
        nItemID, _, tmpGemType = 0,0,0--LifeAbility : GetGemContainer_Gem( conPos, i - 1 )
        if nItemID ~= -1 then
            gemConTypeList[i] = tmpGemType
            bHaveGemCon       = 1
        else
            gemConTypeList[i] = -1
        end
    end
    if bHaveGemCon == 0 then
        return 0
    end

    --- phán ðoán trang b¸ v¸ thßþng t¤t cä bäo thÕch ð¯i Ñng ðích mßu ti«n trang b¸ thßþng kh±ng v¸ hay không ð«u t°n tÕi bäo thÕch
    for i = 1, 4 do
        --- nªu trang b¸ v¸ thßþng có bäo thÕch
        if gemConTypeList[i] > 0 then
            -- phán ðoán trang b¸ v¸ thßþng t¤t cä bäo thÕch ð¯i Ñng ðích mßu ti«n trang b¸ thßþng kh±ng v¸ hay không ð«u t°n tÕi bäo thÕch
            if equipTypeList[i] <= 0 then
                return 0
            end
            equipTypeList[i] = gemConTypeList[i]
        end
    end

    --- phán ðoán trao ð±i sau, trß¾c m£t trang b¸ ti«n ba kh±ng hay không s¨ xu¤t hi®n ð°ng loÕi hình bäo thÕch
    if equipTypeList[1] > 0 then
        if ( equipTypeList[1] == equipTypeList[2] ) or ( equipTypeList[1] == equipTypeList[3] ) then
            return 0
        end
    end

    if equipTypeList[2] > 0 then
        if ( equipTypeList[1] == equipTypeList[2] ) or ( equipTypeList[2] == equipTypeList[3] ) then
            return 0
        end
    end

    if equipTypeList[3] > 0 then
        if ( equipTypeList[1] == equipTypeList[3] ) or ( equipTypeList[2] == equipTypeList[3] ) then
            return 0
        end
    end

    return 1
end

--- cån cÑ v§t ph¦m danh sách hào ðªn nh§n ðßþc v§t ph¦m loÕi hình
function SelfEquip_GetGemTypeByIndex( itemTblIdx )
    if itemTblIdx == nil or itemTblIdx <= 0 then
        return -1
    end

    local tmpValue = math.mod( itemTblIdx, 100000 )
    local itemType = math.floor( tmpValue / 1000 )
    return itemType
end

--2014:yuanpeilong:EquipScoreConduct:start
function SelfEquip_FightScore_Clicked()
	if Player:GetData("LEVEL") >= 30 then
		PushEvent("OPEN_EQUIP_SCORE_CONDUCT")
	else
		PushDebugMessage("#{PFZY_140613_174}")
	end
end
--2014:yuanpeilong:EquipScoreConduct:end

function SelfEquip_EnchanceSetAttr_MouseEnter()
	local SetX= SelfEquip_Effect:GetProperty("AbsoluteXPosition") + SelfEquip_FakeObject_Frame:GetProperty("AbsoluteXPosition")+SelfEquip_Frame_Client:GetProperty("AbsoluteXPosition")+SelfEquip_MainFrame:GetProperty("AbsoluteXPosition")+SelfEquip_Frame:GetProperty("AbsoluteXPosition")
	local SetY = SelfEquip_Effect:GetProperty("AbsoluteYPosition")  + SelfEquip_FakeObject_Frame:GetProperty("AbsoluteYPosition")+SelfEquip_Frame_Client:GetProperty("AbsoluteYPosition")+SelfEquip_MainFrame:GetProperty("AbsoluteYPosition")+SelfEquip_Frame:GetProperty("AbsoluteYPosition")
	local SetWidth = SelfEquip_Effect:GetProperty("AbsoluteWidth")
	local SetHeight = SelfEquip_Effect:GetProperty("AbsoluteHeight")
	PushEvent("UI_COMMAND",201901201, SetX,SetY,SetWidth,SetHeight)

end

function SelfEquip_EnchanceSetAttr_MouseLeave()
	PushEvent("UI_COMMAND",201901202)
end
function SelfEquip_ZongMenSkill_Icon_CLicked()
	ToggleTalentPage()
	this:Hide()
end
function ToggleTalentPage()

	PushEvent("UI_COMMAND",998633017)
end
function SelfEquip_Refresh_Page_Button( nLevel)
	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		SelfEquip_ShenDing:Disable()
		SelfEquip_ShenDing_tips:Show()
	--	SelfEquip_ShenDing_tips:SetToolTip("#{RWYQ_150707_07}")
	else
		SelfEquip_ShenDing:Enable()
		SelfEquip_ShenDing_tips:Hide()
	end
	--ðÑa con
	-- local InfantCount = Infant:GetInfantCount();
	if ( nLevel < 50  and DataPool:GetInfantLevel() > 0) then
		SelfEquip_Infant:Disable()
		SelfEquip_Infant_tips:Show()
	--	SelfEquip_Infant_tips:SetToolTip("#{RWYQ_150707_01}")
	else
		SelfEquip_Infant:Enable()
		SelfEquip_Infant_tips:Hide()
	end
	--võ h°n
--	if ( nLevel < 65 ) then
--		SelfEquip_Wuhun:Disable()
--		SelfEquip_Wuhun_tips:Show()
	--	SelfEquip_Wuhun_tips:SetToolTip("#{RWYQ_150707_02}")
--	else
		SelfEquip_Wuhun:Enable()
		SelfEquip_Wuhun_tips:Hide()
--	end
	--tu luy®n
	if ( nLevel < 70 ) then
		SelfEquip_Xiulian:Disable()
		SelfEquip_Xiulian_tips:Show()
	--	SelfEquip_Xiulian_tips:SetToolTip("#{RWYQ_150707_03}")
	else
		SelfEquip_Xiulian:Enable()
		SelfEquip_Xiulian_tips:Hide()
	end
	--bí t¸ch

	if nLevel < 75 then
		SelfEquip_Miji:Disable()
		SelfEquip_Miji_tips:Show()
	--	SelfEquip_Miji_tips:SetToolTip("#{RWYQ_150707_04}")
	else
		SelfEquip_Miji:Enable()
		SelfEquip_Miji_tips:Hide()
	end
	--chân nguyên

	if  nLevel < 80  then
		SelfEquip_ZhenYuan:Disable()
		SelfEquip_ZhenYuan_tips:Show()
	--	SelfEquip_ZhenYuan_tips:SetToolTip("#{RWYQ_150707_05}")
	else
		SelfEquip_ZhenYuan:Enable()
		SelfEquip_ZhenYuan_tips:Hide()
	end
	--hi®p ¤n
	if ( nLevel < 85 ) then
		SelfEquip_JunXian:Disable()
		SelfEquip_JunXian_tips:Show()
	--	SelfEquip_JunXian_tips:SetToolTip("#{RWYQ_150707_08}")
	else
		SelfEquip_JunXian:Enable()
		SelfEquip_JunXian_tips:Hide()
	end
	--kinh mÕch

	if ( nLevel < 90 )  then
		SelfEquip_JingMai:Disable()
		SelfEquip_JingMai_tips:Show()
	--	SelfEquip_JingMai_tips:SetToolTip("#{RWYQ_150707_06}")
	else
		SelfEquip_JingMai:Enable()
		SelfEquip_JingMai_tips:Hide()
	end

	if ( nLevel < 85 ) then
		SelfEquip_BaoJian:Disable()
		SelfEquip_BaoJian_tips:Show()
	else
		SelfEquip_BaoJian:Enable()
		SelfEquip_BaoJian_tips:Hide()
	end
	--võ ý
	if(nLevel >= 85) then
		SelfEquip_WuYi:Enable()
		SelfEquip_WuYi_tips:Hide()
	else
		SelfEquip_WuYi:Disable()
		SelfEquip_WuYi_tips:Show()
	end
	--chín tinh th¥n khí DIYkÛ nång
	if(nLevel > 90) then
		SelfEquip_ShenQi:Enable()
		SelfEquip_ShenQi_tips:Hide()
	else
		SelfEquip_ShenQi:Disable()
		SelfEquip_ShenQi_tips:Show()
	end
	if nLevel >= 85  then
		SelfEquip_Armor:Enable()
		SelfEquip_Armor_tips:Hide()
	else
		SelfEquip_Armor:Disable()
		SelfEquip_Armor_tips:Show()
	end
end


function SelfEquip_ZhiZunEquipSet_MouseEnter()

--	if SystemSetup:IsClassic() == 1 then
--		local SetX= SelfEquip_ZhiZun_Icon:GetProperty("AbsoluteXPosition") + SelfEquip_FakeObject_Frame:GetProperty("AbsoluteXPosition")+SelfEquip_Frame_Client:GetProperty("AbsoluteXPosition")+SelfEquip_MainFrame:GetProperty("AbsoluteXPosition")+SelfEquip_Frame:GetProperty("AbsoluteXPosition")
--		local SetY = SelfEquip_ZhiZun_Icon:GetProperty("AbsoluteYPosition")  + SelfEquip_FakeObject_Frame:GetProperty("AbsoluteYPosition")+SelfEquip_Frame_Client:GetProperty("AbsoluteYPosition")+SelfEquip_MainFrame:GetProperty("AbsoluteYPosition")+SelfEquip_Frame:GetProperty("AbsoluteYPosition")
--		local SetWidth = SelfEquip_ZhiZun_Icon:GetProperty("AbsoluteWidth")
--		local SetHeight = SelfEquip_ZhiZun_Icon:GetProperty("AbsoluteHeight")
--		PushEvent("SELF_ZHIZUN_EQUIPSET_TIP_OPEN", SetX,SetY,SetWidth,SetHeight)
--	else
--		local SetX= SelfEquip_ZhiZun_Icon:GetProperty("AbsoluteXPosition") + SelfEquip_Effect_BK:GetProperty("AbsoluteXPosition")+SelfEquip_FakeObject_Frame:GetProperty("AbsoluteXPosition")+SelfEquip_Frame_Client:GetProperty("AbsoluteXPosition")+SelfEquip_MainFrame:GetProperty("AbsoluteXPosition") +SelfEquip_Frame:GetProperty("AbsoluteXPosition")
--		local SetY = SelfEquip_ZhiZun_Icon:GetProperty("AbsoluteYPosition")  + SelfEquip_Effect_BK:GetProperty("AbsoluteYPosition")+SelfEquip_FakeObject_Frame:GetProperty("AbsoluteYPosition")+SelfEquip_Frame_Client:GetProperty("AbsoluteYPosition")+SelfEquip_MainFrame:GetProperty("AbsoluteYPosition") +SelfEquip_Frame:GetProperty("AbsoluteXPosition")
--		local SetWidth = SelfEquip_ZhiZun_Icon:GetProperty("AbsoluteWidth")
--		local SetHeight = SelfEquip_ZhiZun_Icon:GetProperty("AbsoluteHeight")
--		PushEvent("SELF_ZHIZUN_EQUIPSET_TIP_OPEN", SetX,SetY,SetWidth,SetHeight)
--	end

end

function SelfEquip_ZhiZunEquipSet_MouseLeave()
--	PushEvent("SELF_ZHIZUN_EQUIPSET_TIP_CLOSE")
end

function SelfEquip_ZhiZunEquipSet_MouseClick()

	local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1)
	Lua_OpenFiveElementsPage()
	SelfEquip_SetTabColor(0)

end



function SelfEquip_UpdateFiveElementsTip()
local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		SelfEquip_ZhiZun_Icon:SetToolTip("#{ZZZB_150811_115}")
		return
	end
	local strTips = {}

	for i = 1 , 5 do

		strTips[ i ] = ""

		local bElementsActive 	= DataPool:IsFiveElements_ElementsActive( i - 1 )
		local bElementsLevel	= DataPool:GetFiveElements_ElementsLevel( i - 1 )
		local bElementsType		= DataPool:GetFiveElements_ElementsType( i - 1 )

		if bElementsLevel > 0 then

			if i == 3 or i == 5 then

				local nElementsValue = DataPool:Lua_GetFiveElementsValueWithEquipAndJade( i - 1 )

				local nValueText = tostring(g_ElementsValueName[ i ][ 1 ]).." +"..tostring(nElementsValue)
				strTips[ i ] = strTips[ i ]..tostring(nValueText)

			end

			if i == 1 or i == 2 or i == 4 then
				if g_ElementsValueName[ i ][ bElementsType ] ~= nil then

					local nElementsValue = DataPool:Lua_GetFiveElementsValueWithEquipAndJade( i - 1 )

					local nValueText = tostring(g_ElementsValueName[ i ][ bElementsType ]).." +"..tostring(nElementsValue)

					strTips[ i ] = strTips[ i ]..tostring(nValueText)

				end
			end

		else
			strTips[ i ] = strTips[ i ].."#{ZZZB_150811_117}"
		end
	end

	local stringToolTip = "#YLoan Kim Bäo Ng÷c: "..strTips[ 1 ].."#rVân Thüy Bäo Ng÷c: "..strTips[ 2 ].."#rKiªn Mµc Bäo Ng÷c: "..strTips[ 3 ].."#rThiên Höa Bäo Ng÷c: "..strTips[ 4 ].."#rTÑc Th± Bäo Ng÷c: "..strTips[ 5 ]	-- ui-fixes-20261121 r21: no nested #{..} in ScriptGlobal_Format

	SelfEquip_ZhiZun_Icon:SetToolTip(stringToolTip)


end

function SelfEquip_OnYirong()
	--Clear_XSCRIPT()
	--	Set_XSCRIPT_Function_Name("OnUseYiRongGe")
	--	Set_XSCRIPT_ScriptID(889644)
	--	Set_XSCRIPT_ParamCount(0)
	--Send_XSCRIPT()	
	
	Exterior:LuaFnInitExteriorFashionList(1, 1)
	--PushEvent("OPEN_EXTERIOR_FASHION", 1, 1)
end








function SelfEquip_Xunzhang_Open()

	--PushEvent("SHOULDERDECO_OPEN", 1)	
	if XunzhangSysScript == nil then return end -- K4 #25/#30: no Thien Huan system in Game.exe 15p
	XunzhangSysScript:AskNameBoardExInfo()
end



function SelfEquip_ShowXbwInfo()
	
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("XBW_SELF_DETAIL_UPDATE_2018")
end

function SelfEquip_UpdateXbwInfo()
	local levelIndex = 2
		
	if levelIndex >= 0 and levelIndex < 3 then
	
		local nCurDuanWei1 = 6
		local nCurDuanWei2 = 1
		local nCurDuanWei3 = 1
		
		local szNormalImage = g_SelfEquip_BW_Image[levelIndex][nCurDuanWei1].NormalImage
		local szHoverImage = g_SelfEquip_BW_Image[levelIndex][nCurDuanWei1].HoverImage
		local szPushedImage = g_SelfEquip_BW_Image[levelIndex][nCurDuanWei1].PushedImage
		
		local dw1Name = g_SelfEquip_BW_Dw1_Name[nCurDuanWei1]
		local dw2Name = g_SelfEquip_BW_Dw2_Name[nCurDuanWei2]
		local dw2NameYellow = g_SelfEquip_BW_Dw2_NameYellow[nCurDuanWei2]
		
		if nCurDuanWei1 >= 6 then
			SelfEquip_BW_Match1:Show()
			SelfEquip_BW_Match:Hide()
			SelfEquip_BW_Match1_Button:SetProperty("NormalImage", szNormalImage)
			SelfEquip_BW_Match1_Button:SetProperty("HoverImage", szHoverImage)
			SelfEquip_BW_Match1_Button:SetProperty("PushedImage", szPushedImage)
			local tips = "#YB§c Thí Kiªm Thiên HÕ: #r#G"..tostring(g_SelfEquip_BW_Level[levelIndex].name).." "..dw1Name..nCurDuanWei3.."#{BWPH_180815_27}".."#Y.#rNh¤p xem thông tin chi tiªt #Gb§c #Yvà #Gmùa giäi#Y."
			SelfEquip_BW_Match1_Button:SetToolTip(tips)
			SelfEquip_BW_Match1_Text:SetText(nCurDuanWei3)
		else
			SelfEquip_BW_Match1:Hide()
			SelfEquip_BW_Match:Show()
			SelfEquip_BW_Match_Button:SetProperty("NormalImage", szNormalImage)
			SelfEquip_BW_Match_Button:SetProperty("HoverImage", szHoverImage)
			SelfEquip_BW_Match_Button:SetProperty("PushedImage", szPushedImage)
			local tips = "#YB§c Thí Kiªm Thiên HÕ: #r#G"..tostring(g_SelfEquip_BW_Level[levelIndex].name).." "..dw1Name..dw2Name.."#{BWDH_180804_142}".."#Y.#rNh¤p xem thông tin chi tiªt #Gb§c #Yvà #Gmùa giäi#Y."
			SelfEquip_BW_Match_Button:SetToolTip(tips)
			SelfEquip_BW_Match_Text:SetText(dw2NameYellow.."#{BWDH_180804_176}")
		end
	else
		-- SelfEquip_BW_Match:Hide()
		-- SelfEquip_BW_Match1:Hide()
	end
end

function SelfEquip_YR_Tips()
	if DataPool:Lua_IsRedPointInUIShow(26) == 1 or DataPool:Lua_IsRedPointInUIShow(43) == 1 then
        SelfEquip_Pretty_tips:Show()
    else
        SelfEquip_Pretty_tips:Hide()
	end
end

function SelfEquip_Exterior_Tips()

	
	
	SelfEquip_Yirong_Icontips:Hide()

end

function SelfEquip_CloseSameGroupWindow()
	--CloseWindow("SelfEquip", true)
	CloseWindow("NewExterior_Ride", true)
	CloseWindow("NewExterior_Weapon", true)
	CloseWindow("NewExterior_PetPossJian", true)
	CloseWindow("NewExterior_Facestyle", true)
	CloseWindow("NewExterior_HairStyle", true)
	CloseWindow("NewExterior_PlayerFrame", true)
	CloseWindow("NewExterior_DressBox", true)
	CloseWindow("NewExterior_Widget", true)
	CloseWindow("NewExterior_Headdress", true)
	CloseWindow("NewExterior_DressStyle", true)
	CloseWindow("NewExterior_GemEffect", true)
end

function SelfEquip_ShowWGCJUI()
	Clear_XSCRIPT()
    Set_XSCRIPT_ScriptID(830244)
    Set_XSCRIPT_Function_Name("Pretty_Achievement")
    Set_XSCRIPT_Parameter(0, 3)
    Set_XSCRIPT_Parameter(1, 1)
    Set_XSCRIPT_ParamCount(2)
    Send_XSCRIPT()
end


--Tá Khai chính mình tß li®u trang m£t
function Pet_Page_SelfData()
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("self");

end
--bi¬u hi®n trân thú
function Pet_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	TogglePetPage();
	SelfEquip_SetTabColor(0);
end

--bi¬u hi®n ðÑa nhö UI
function SelfEquip_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		SelfEquip_SetTabColor(0);
	else
		PushDebugMessage("Chßa kích hoÕt ðÑa con")
	end
end

--bi¬u hi®n võ h°n UI
function SelfEquip_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
	SelfEquip_SetTabColor(0);
end
--bi¬u hi®n tu luy®n
function XiuLian_Page_Switch()
	local nLevel = Player:GetData("LEVEL")
	if(nLevel >= 70) then
		Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
		XiuLianPage();
		SelfEquip_SetTabColor(0);
	else
		SelfEquip_Xiulian : SetCheck(0)
		PushDebugMessage("#{XL_090707_62}")
	end
end
--bi¬u hi®n bí t¸ch
function SelfEquip_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end
--bi¬u hi®n chân nguyên
function SelfEquip_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end
--bi¬u hi®n kinh mÕch
function Other_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end
--Th¥n Mµc Vß½ng Ðïnh
function Other_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end
--quân hàm
function Other_JunXian_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetData("LEVEL") < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
--trong bäo kh¯ giám
function SelfEquip_OpenBaoJian()

	local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	SelfEquip_SetTabColor(0)

end
--bi¬u hi®n võ ý
function SelfEquip_OpenWuYi()
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()	
end
-- chín tinh th¥n khí DIYkÛ nång
function SelfEquip_OpenShenQi()

	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1);
	--PushEvent("SUPERWEAPONDIYSKILL_OPENUI")	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
end
--tinh bàn
function SelfEquip_Armor_Page_Switch()
	local nLevel = Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{NJBZ_220816_13}")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfEquip_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022110701)

end

function AppearanceLevel()
	local cur =  DataPool:GetZDPingFeng(0)
	local nAppearPoint ={
	{1,350000,"Thanh nhã"},	
	{2,450000,"Tu¤n d§t"},	
	{3,650000,"Lâm Phong"},	
	{4,800000,"Lßu vân"},	
	{5,950000,"Kh·i hà"},	
	{6,1100000,"Tinh màu"},	
	{7,1300000,"Ánh trång"},	
	{8,1500000,"Kinh h°ng"},	
	{9,88000000,"Tuy®t ðÕi"},	
	}
	local tablecur = {}
	for i = 1,9 do
		if cur < nAppearPoint[i][2] then
			tablecur = {cur_level=nAppearPoint[i][1],name=nAppearPoint[i][3],nextlvName=nAppearPoint[i+1][3],max_value=nAppearPoint[i][2]}
			break
		end
	end
	return tablecur
end

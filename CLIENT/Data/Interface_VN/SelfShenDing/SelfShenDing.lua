--SelfShenDing.lua

-- ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
local g_SelfShenDing_Frame_UnifiedXPosition=nil;
local g_SelfShenDing_Frame_UnifiedYPosition=nil;

local g_SelfShenDing_YuanbaoPay = 1

local g_DanYaoCtrl = {};
local g_DanYaoAttack = {};

local g_ZongConValue=0;
local g_RongHeConValue=0;
local g_CurRongHeCount=0;
local g_MaxRongHeCount=0;
local g_nDanYaoCount=0;
local g_bFlasgTimer=0;

local g_JinDanEffect  = 100	-- ½ðµ¤Ð§¹û
local g_AttackJinDanEffect = 80		--ÊôÐÔ¹¥½ðµ¤Ð§¹û
local g_MaxEffect = 9999		-- ÊôÐÔµÄÉÏÏÞÖµ

--Ìá¹©³¤°´×ó¼ü½øÐÐÁ¬¼ÓÁ¬¼õ¹¦ÄÜ
local g_AutoClick_BtnFlag = -1		-- ¼ÇÂ¼µ±Ç°Êó±ê×ó¼üÊÇÔÚÄÄ¸ö°´Å¥°´ÏÂ
local g_AutoClickTimer_Step = 100		-- ¶àÉÙÊ±¼ä(ºÁÃë)Ä£ÄâÒ»´Î Click ²Ù×÷
local g_AutoClick_FunList = {}			-- ½«¹«ÓÃÒ»¸ö Timer µÄ»Øµ÷¹¦ÄÜº¯Êý·Åµ½Ò»¸öÊý×é
local g_AutoClick_Going = -1			-- ±êÖ¾ÊÇ·ñ¿ªÊ¼×Ô¶¯µã»÷²Ù×÷(µÚÒ»´ÎLButtonºó¾­¹ýX¸öTimer²ÅËã¿ªÊ¼, Ò²¾ÍÊÇËµÊÇ g_AutoClickTimer_Step * X µÄÊ±ºò¿ªÊ¼½øÐÐ×Ô¶¯¼Ó, ÕâÑùÎªÁË·ÀÖ¹±¾À´Òªµã»÷Ò»ÏÂµÄ½á¹ûµãÁËºÃ¶àÏÂ)

--´æ´¢ÊôÐÔ¹¥µÄÔ­ÉèÖÃÖµ ºÍ ÐÂµ÷ÕûÖµ
local g_AttackValue={
	[0] = { DBValue=0, SettingValue=0 },	--Ç±ÄÜ
	[1] = { DBValue=0, SettingValue=0 },	--±ù
	[2] = { DBValue=0, SettingValue=0 },	--»ð
	[3] = { DBValue=0, SettingValue=0 },	--Ðþ
	[4] = { DBValue=0, SettingValue=0 },	--¶¾
};

--ÊôÐÔ¹¥½çÃæµÄ±ù»ðÐþ¶¾°´Å¥
local g_AttackIFTPButtons={};

local g_ChengDanParam={
	[1] = { MaxCount=1, NingLianValue=200,   ConEffect=15, Name="#{XLDL_140606_72}" },
	[2] = { MaxCount=2, NingLianValue=500,   ConEffect=17, Name="#{XLDL_140606_73}" },
	[3] = { MaxCount=3, NingLianValue=1000,  ConEffect=19, Name="#{XLDL_140606_74}" },
	[4] = { MaxCount=4, NingLianValue=2500,  ConEffect=24, Name="#{XLDL_140606_75}" },
	[5] = { MaxCount=5, NingLianValue=5000,  ConEffect=29, Name="#{XLDL_140606_76}" },
	[6] = { MaxCount=6, NingLianValue=10000, ConEffect=34, Name="#{XLDL_140606_77}" },
	[7] = { MaxCount=7, NingLianValue=30000, ConEffect=39, Name="#{XLDL_140606_78}" },
	[8] = { MaxCount=8, NingLianValue=80000, ConEffect=45, Name="#{XLDL_140606_79}" },
	[9] = { MaxCount=9, NingLianValue=150000,ConEffect=51, Name="#{XLDL_140606_80}" },
	}

function SelfShenDing_PreLoad()
	-- ´ò¿ª½çÃæ
	this:RegisterEvent("OPEN_SHENDING_PAGE");
	--Àë¿ª³¡¾°£¬×Ô¶¯¹Ø±Õ
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

	--Êý¾Ý±ä»¯
	this:RegisterEvent("UPDATE_LIANDANLU_CON_VALUE")
	this:RegisterEvent("UPDATE_RONGHE_CON_VALUE")
	this:RegisterEvent("UPDATE_LIANDAN_COUNT")
	this:RegisterEvent("UPDATE_LIANDANLU_YAOCHEN_VALUE")
	this:RegisterEvent("UPDATE_JINDAN_RONGHE_COUNT")
	this:RegisterEvent("UPDATE_JINDAN_RONGHE_MAXCOUNT")
	this:RegisterEvent("UI_COMMAND");

	this:RegisterEvent("UPDATE_SMWD_ATTACK");
	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK");		--Éý¼¶
	this:RegisterEvent("TOGGLE_UPDATE_INFANT"); --×ÓÅ®ÓÐ±ä»¯ Ë¢ÐÂ°´Å¥×´Ì¬
	this:RegisterEvent("FINISH_MISSION");
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)
	this:RegisterEvent("UPDATE_TOY_TIP", false)
end

function SelfShenDing_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_SelfShenDing_Frame_UnifiedXPosition	= SelfShenDing_Frame : GetProperty("UnifiedXPosition");
	g_SelfShenDing_Frame_UnifiedYPosition	= SelfShenDing_Frame : GetProperty("UnifiedYPosition");

	g_DanYaoCtrl[1] = { count=1,
		Index = {
			[1] = { ctrl = SelfShenDing_BK_1_Item1, Hover = SelfShenDing_BK_1_Item1_Hover },
			};
		};
	g_DanYaoCtrl[2] = { count=2,
		Index = {
			[1] = { ctrl = SelfShenDing_BK_2_Item1, Hover = SelfShenDing_BK_2_Item1_Hover },
			[2] = { ctrl = SelfShenDing_BK_2_Item2, Hover = SelfShenDing_BK_2_Item2_Hover },
			 };
		};
	g_DanYaoCtrl[3] = { count=3,
		Index = {
			[1] = { ctrl = SelfShenDing_BK_3_Item1, Hover = SelfShenDing_BK_3_Item1_Hover },
			[2] = { ctrl = SelfShenDing_BK_3_Item2, Hover = SelfShenDing_BK_3_Item2_Hover },
			[3] = { ctrl = SelfShenDing_BK_3_Item3, Hover = SelfShenDing_BK_3_Item3_Hover },
			};
		};
	g_DanYaoCtrl[4] = { count=4,
		Index = {
			[1] = { ctrl = SelfShenDing_BK_4_Item1, Hover = SelfShenDing_BK_4_Item1_Hover },
			[2] = { ctrl = SelfShenDing_BK_4_Item2, Hover = SelfShenDing_BK_4_Item2_Hover },
			[3] = { ctrl = SelfShenDing_BK_4_Item3, Hover = SelfShenDing_BK_4_Item3_Hover },
			[4] = { ctrl = SelfShenDing_BK_4_Item4, Hover = SelfShenDing_BK_4_Item4_Hover },
			};
		};
	g_DanYaoCtrl[5] = { count=5,
		Index = {
			[1] = { ctrl = SelfShenDing_BK_5_Item1, Hover = SelfShenDing_BK_5_Item1_Hover },
			[2] = { ctrl = SelfShenDing_BK_5_Item2, Hover = SelfShenDing_BK_5_Item2_Hover },
			[3] = { ctrl = SelfShenDing_BK_5_Item3, Hover = SelfShenDing_BK_5_Item3_Hover },
			[4] = { ctrl = SelfShenDing_BK_5_Item4, Hover = SelfShenDing_BK_5_Item4_Hover },
			[5] = { ctrl = SelfShenDing_BK_5_Item5, Hover = SelfShenDing_BK_5_Item5_Hover },
			};
		};
	g_DanYaoCtrl[6] = { count=6,
		Index = {
			[1] = { ctrl = SelfShenDing_BK_6_Item1, Hover = SelfShenDing_BK_6_Item1_Hover },
			[2] = { ctrl = SelfShenDing_BK_6_Item2, Hover = SelfShenDing_BK_6_Item2_Hover },
			[3] = { ctrl = SelfShenDing_BK_6_Item3, Hover = SelfShenDing_BK_6_Item3_Hover },
			[4] = { ctrl = SelfShenDing_BK_6_Item4, Hover = SelfShenDing_BK_6_Item4_Hover },
			[5] = { ctrl = SelfShenDing_BK_6_Item5, Hover = SelfShenDing_BK_6_Item5_Hover },
			[6] = { ctrl = SelfShenDing_BK_6_Item6, Hover = SelfShenDing_BK_6_Item6_Hover },
			};
		};
	g_DanYaoCtrl[7] = { count=7,
		Index = {
			[1] = { ctrl = SelfShenDing_BK_7_Item1, Hover = SelfShenDing_BK_7_Item1_Hover },
			[2] = { ctrl = SelfShenDing_BK_7_Item2, Hover = SelfShenDing_BK_7_Item2_Hover },
			[3] = { ctrl = SelfShenDing_BK_7_Item3, Hover = SelfShenDing_BK_7_Item3_Hover },
			[4] = { ctrl = SelfShenDing_BK_7_Item4, Hover = SelfShenDing_BK_7_Item4_Hover },
			[5] = { ctrl = SelfShenDing_BK_7_Item5, Hover = SelfShenDing_BK_7_Item5_Hover },
			[6] = { ctrl = SelfShenDing_BK_7_Item6, Hover = SelfShenDing_BK_7_Item6_Hover },
			[7] = { ctrl = SelfShenDing_BK_7_Item7, Hover = SelfShenDing_BK_7_Item7_Hover },
			};
		};
	g_DanYaoCtrl[8] = { count=8,
		Index = {
			[1] = { ctrl = SelfShenDing_BK_8_Item1, Hover = SelfShenDing_BK_8_Item1_Hover },
			[2] = { ctrl = SelfShenDing_BK_8_Item2, Hover = SelfShenDing_BK_8_Item2_Hover },
			[3] = { ctrl = SelfShenDing_BK_8_Item3, Hover = SelfShenDing_BK_8_Item3_Hover },
			[4] = { ctrl = SelfShenDing_BK_8_Item4, Hover = SelfShenDing_BK_8_Item4_Hover },
			[5] = { ctrl = SelfShenDing_BK_8_Item5, Hover = SelfShenDing_BK_8_Item5_Hover },
			[6] = { ctrl = SelfShenDing_BK_8_Item6, Hover = SelfShenDing_BK_8_Item6_Hover },
			[7] = { ctrl = SelfShenDing_BK_8_Item7, Hover = SelfShenDing_BK_8_Item7_Hover },
			[8] = { ctrl = SelfShenDing_BK_8_Item8, Hover = SelfShenDing_BK_8_Item8_Hover },
			};
		};
	g_DanYaoCtrl[9] = { count=9,
		Index = {
			[1] = { ctrl = SelfShenDing_BK_9_Item1, Hover = SelfShenDing_BK_9_Item1_Hover },
			[2] = { ctrl = SelfShenDing_BK_9_Item2, Hover = SelfShenDing_BK_9_Item2_Hover },
			[3] = { ctrl = SelfShenDing_BK_9_Item3, Hover = SelfShenDing_BK_9_Item3_Hover },
			[4] = { ctrl = SelfShenDing_BK_9_Item4, Hover = SelfShenDing_BK_9_Item4_Hover },
			[5] = { ctrl = SelfShenDing_BK_9_Item5, Hover = SelfShenDing_BK_9_Item5_Hover },
			[6] = { ctrl = SelfShenDing_BK_9_Item6, Hover = SelfShenDing_BK_9_Item6_Hover },
			[7] = { ctrl = SelfShenDing_BK_9_Item7, Hover = SelfShenDing_BK_9_Item7_Hover },
			[8] = { ctrl = SelfShenDing_BK_9_Item8, Hover = SelfShenDing_BK_9_Item8_Hover },
			[9] = { ctrl = SelfShenDing_BK_9_Item9, Hover = SelfShenDing_BK_9_Item9_Hover },
			};
		};

	--ÊôÐÔ¹¥µÄ¿Ø¼þ
	g_DanYaoAttack[1] = { ctrl=SelfShenDing2_BK_1_Item1, Hover=SelfShenDing2_BK_1_Item1_Hover, Level=1, Count=1, ConEffect=10, Image="set:SMWD_Icon image:SMWD_Icon_1"};

	g_DanYaoAttack[2] = { ctrl=SelfShenDing2_BK_2_Item1, Hover=SelfShenDing2_BK_2_Item1_Hover, Level=2, Count=1, ConEffect=14, Image="set:SMWD_Icon image:SMWD_Icon_2"};
	g_DanYaoAttack[3] = { ctrl=SelfShenDing2_BK_2_Item2, Hover=SelfShenDing2_BK_2_Item2_Hover, Level=2, Count=2, ConEffect=14, Image="set:SMWD_Icon image:SMWD_Icon_2"};

	g_DanYaoAttack[4] = { ctrl=SelfShenDing2_BK_3_Item1, Hover=SelfShenDing2_BK_3_Item1_Hover, Level=3, Count=1, ConEffect=18, Image="set:SMWD_Icon image:SMWD_Icon_3"};
	g_DanYaoAttack[5] = { ctrl=SelfShenDing2_BK_3_Item2, Hover=SelfShenDing2_BK_3_Item2_Hover, Level=3, Count=2, ConEffect=18, Image="set:SMWD_Icon image:SMWD_Icon_3"};
	g_DanYaoAttack[6] = { ctrl=SelfShenDing2_BK_3_Item3, Hover=SelfShenDing2_BK_3_Item3_Hover, Level=3, Count=3, ConEffect=18, Image="set:SMWD_Icon image:SMWD_Icon_3"};

	g_DanYaoAttack[7] = { ctrl=SelfShenDing2_BK_4_Item1, Hover=SelfShenDing2_BK_4_Item1_Hover, Level=4, Count=1, ConEffect=22, Image="set:SMWD_Icon image:SMWD_Icon_4"};
	g_DanYaoAttack[8] = { ctrl=SelfShenDing2_BK_4_Item2, Hover=SelfShenDing2_BK_4_Item2_Hover, Level=4, Count=2, ConEffect=22, Image="set:SMWD_Icon image:SMWD_Icon_4"};
	g_DanYaoAttack[9] = { ctrl=SelfShenDing2_BK_4_Item3, Hover=SelfShenDing2_BK_4_Item3_Hover, Level=4, Count=3, ConEffect=22, Image="set:SMWD_Icon image:SMWD_Icon_4"};
	g_DanYaoAttack[10] = { ctrl=SelfShenDing2_BK_4_Item4, Hover=SelfShenDing2_BK_4_Item4_Hover, Level=4, Count=4, ConEffect=22, Image="set:SMWD_Icon image:SMWD_Icon_4"};

	g_DanYaoAttack[11] = { ctrl=SelfShenDing2_BK_5_Item1, Hover=SelfShenDing2_BK_5_Item1_Hover, Level=5, Count=1, ConEffect=26, Image="set:SMWD_Icon image:SMWD_Icon_5"};
	g_DanYaoAttack[12] = { ctrl=SelfShenDing2_BK_5_Item2, Hover=SelfShenDing2_BK_5_Item2_Hover, Level=5, Count=2, ConEffect=26, Image="set:SMWD_Icon image:SMWD_Icon_5"};
	g_DanYaoAttack[13] = { ctrl=SelfShenDing2_BK_5_Item3, Hover=SelfShenDing2_BK_5_Item3_Hover, Level=5, Count=3, ConEffect=26, Image="set:SMWD_Icon image:SMWD_Icon_5"};
	g_DanYaoAttack[14] = { ctrl=SelfShenDing2_BK_5_Item4, Hover=SelfShenDing2_BK_5_Item4_Hover, Level=5, Count=4, ConEffect=26, Image="set:SMWD_Icon image:SMWD_Icon_5"};
	g_DanYaoAttack[15] = { ctrl=SelfShenDing2_BK_5_Item5, Hover=SelfShenDing2_BK_5_Item5_Hover, Level=5, Count=5, ConEffect=26, Image="set:SMWD_Icon image:SMWD_Icon_5"};

	g_DanYaoAttack[16] = { ctrl=SelfShenDing2_BK_6_Item1, Hover=SelfShenDing2_BK_6_Item1_Hover, Level=6, Count=1, ConEffect=31, Image="set:SMWD_Icon image:SMWD_Icon_6"};
	g_DanYaoAttack[17] = { ctrl=SelfShenDing2_BK_6_Item2, Hover=SelfShenDing2_BK_6_Item2_Hover, Level=6, Count=2, ConEffect=31, Image="set:SMWD_Icon image:SMWD_Icon_6"};
	g_DanYaoAttack[18] = { ctrl=SelfShenDing2_BK_6_Item3, Hover=SelfShenDing2_BK_6_Item3_Hover, Level=6, Count=3, ConEffect=31, Image="set:SMWD_Icon image:SMWD_Icon_6"};
	g_DanYaoAttack[19] = { ctrl=SelfShenDing2_BK_6_Item4, Hover=SelfShenDing2_BK_6_Item4_Hover, Level=6, Count=4, ConEffect=31, Image="set:SMWD_Icon image:SMWD_Icon_6"};
	g_DanYaoAttack[20] = { ctrl=SelfShenDing2_BK_6_Item5, Hover=SelfShenDing2_BK_6_Item5_Hover, Level=6, Count=5, ConEffect=31, Image="set:SMWD_Icon image:SMWD_Icon_6"};
	g_DanYaoAttack[21] = { ctrl=SelfShenDing2_BK_6_Item6, Hover=SelfShenDing2_BK_6_Item6_Hover, Level=6, Count=6, ConEffect=31, Image="set:SMWD_Icon image:SMWD_Icon_6"};

	g_DanYaoAttack[22] = { ctrl=SelfShenDing2_BK_7_Item1, Hover=SelfShenDing2_BK_7_Item1_Hover, Level=7, Count=1, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	g_DanYaoAttack[23] = { ctrl=SelfShenDing2_BK_7_Item2, Hover=SelfShenDing2_BK_7_Item2_Hover, Level=7, Count=2, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	g_DanYaoAttack[24] = { ctrl=SelfShenDing2_BK_7_Item3, Hover=SelfShenDing2_BK_7_Item3_Hover, Level=7, Count=3, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	g_DanYaoAttack[25] = { ctrl=SelfShenDing2_BK_7_Item4, Hover=SelfShenDing2_BK_7_Item4_Hover, Level=7, Count=4, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	g_DanYaoAttack[26] = { ctrl=SelfShenDing2_BK_7_Item5, Hover=SelfShenDing2_BK_7_Item5_Hover, Level=7, Count=5, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	g_DanYaoAttack[27] = { ctrl=SelfShenDing2_BK_7_Item6, Hover=SelfShenDing2_BK_7_Item6_Hover, Level=7, Count=6, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	g_DanYaoAttack[28] = { ctrl=SelfShenDing2_BK_7_Item7, Hover=SelfShenDing2_BK_7_Item7_Hover, Level=7, Count=7, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};

	g_DanYaoAttack[29] = { ctrl=SelfShenDing2_BK_8_Item1, Hover=SelfShenDing2_BK_8_Item1_Hover, Level=8, Count=1, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[30] = { ctrl=SelfShenDing2_BK_8_Item2, Hover=SelfShenDing2_BK_8_Item2_Hover, Level=8, Count=2, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[31] = { ctrl=SelfShenDing2_BK_8_Item3, Hover=SelfShenDing2_BK_8_Item3_Hover, Level=8, Count=3, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[32] = { ctrl=SelfShenDing2_BK_8_Item4, Hover=SelfShenDing2_BK_8_Item4_Hover, Level=8, Count=4, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[33] = { ctrl=SelfShenDing2_BK_8_Item5, Hover=SelfShenDing2_BK_8_Item5_Hover, Level=8, Count=5, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[34] = { ctrl=SelfShenDing2_BK_8_Item6, Hover=SelfShenDing2_BK_8_Item6_Hover, Level=8, Count=6, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[35] = { ctrl=SelfShenDing2_BK_8_Item7, Hover=SelfShenDing2_BK_8_Item7_Hover, Level=8, Count=7, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[36] = { ctrl=SelfShenDing2_BK_8_Item8, Hover=SelfShenDing2_BK_8_Item8_Hover, Level=8, Count=8, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};

	g_DanYaoAttack[37] = { ctrl=SelfShenDing2_BK_9_Item1, Hover=SelfShenDing2_BK_9_Item1_Hover, Level=9, Count=1, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[38] = { ctrl=SelfShenDing2_BK_9_Item2, Hover=SelfShenDing2_BK_9_Item2_Hover, Level=9, Count=2, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[39] = { ctrl=SelfShenDing2_BK_9_Item3, Hover=SelfShenDing2_BK_9_Item3_Hover, Level=9, Count=3, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[40] = { ctrl=SelfShenDing2_BK_9_Item4, Hover=SelfShenDing2_BK_9_Item4_Hover, Level=9, Count=4, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[41] = { ctrl=SelfShenDing2_BK_9_Item5, Hover=SelfShenDing2_BK_9_Item5_Hover, Level=9, Count=5, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[42] = { ctrl=SelfShenDing2_BK_9_Item6, Hover=SelfShenDing2_BK_9_Item6_Hover, Level=9, Count=6, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[43] = { ctrl=SelfShenDing2_BK_9_Item7, Hover=SelfShenDing2_BK_9_Item7_Hover, Level=9, Count=7, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[44] = { ctrl=SelfShenDing2_BK_9_Item8, Hover=SelfShenDing2_BK_9_Item8_Hover, Level=9, Count=8, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[45] = { ctrl=SelfShenDing2_BK_9_Item9, Hover=SelfShenDing2_BK_9_Item9_Hover, Level=9, Count=9, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};


	--Á¬¼Ó¡¢Á¬¼õ¹¦ÄÜ
	g_AutoClick_FunList[1] = SelfShenDing2_IceAttack_Add_Click
	g_AutoClick_FunList[2] = SelfShenDing2_IceAttack_Dec_Click
	g_AutoClick_FunList[3] = SelfShenDing2_FireAttack_Add_Click
	g_AutoClick_FunList[4] = SelfShenDing2_FireAttack_Dec_Click
	g_AutoClick_FunList[5] = SelfShenDing2_ThunderAttack_Add_Click
	g_AutoClick_FunList[6] = SelfShenDing2_ThunderAttack_Dec_Click
	g_AutoClick_FunList[7] = SelfShenDing2_PoisonAttack_Add_Click
	g_AutoClick_FunList[8] = SelfShenDing2_PoisonAttack_Dec_Click

	g_AutoClick_BtnFlag = -1
	g_AutoClick_Going = -1

	--°´Å¥
	g_AttackIFTPButtons[1] = { AddBtn=SelfShenDing2_ShuXingGong_Bing_Add, SubBtn=SelfShenDing2_ShuXingGong_Bing_Sub };
	g_AttackIFTPButtons[2] = { AddBtn=SelfShenDing2_ShuXingGong_Huo_Add, 	SubBtn=SelfShenDing2_ShuXingGong_Huo_Sub };
	g_AttackIFTPButtons[3] = { AddBtn=SelfShenDing2_ShuXingGong_Xuan_Add, SubBtn=SelfShenDing2_ShuXingGong_Xuan_Sub };
	g_AttackIFTPButtons[4] = { AddBtn=SelfShenDing2_ShuXingGong_Du_Add, 	SubBtn=SelfShenDing2_ShuXingGong_Du_Sub };

	--Ä¬ÈÏ²»ÏÔÊ¾
	SelfShenDing2_ShuXingGong_Reset_Tips : Hide();
	
	g_SelfShenDing_YuanbaoPay = 1;		--Ôª±¦Ö§¸¶È·ÈÏ Ä¬ÈÏÑ¡ÖÐ
	SelfShenDing_querengoumai:SetCheck(g_SelfShenDing_YuanbaoPay)
end

-- OnEvent
function SelfShenDing_OnEvent(event)

	if ( event == "UPDATE_WILLGET_MISSION_TRACK" ) or (event=="TOGGLE_UPDATE_INFANT")  or (event == "FINISH_MISSION") then
		local nLevel =Player:GetLevel()
		SelfShenDing_Refresh_Page_Button(nLevel)
	end
	--ÏÔÊ¾½çÃæ
	if ( event == "OPEN_SHENDING_PAGE" ) then
		if(this:IsVisible()) then
			SelfShenDing_CloseFunction()
			return;
		end

		g_AutoClick_Going = -1
		g_AutoClick_BtnFlag = -1
		SetTimer("SelfShenDing", "SelfShenDing_AutoClick_Timer()", g_AutoClickTimer_Step)

		--¸üÐÂÊý¾Ý
		SelfShenDing_OnUpdateShow();

		SelfShenDing_SetTabColor(9);
		SelfShenDing_ShenDing:SetCheck(1);
		SelfShenDing_OnShown();
		local nLevel =Player:GetLevel()
		SelfShenDing_Refresh_Page_Button(nLevel)

	end

	if ( event == "UI_COMMAND" and tonumber(arg0) == 201406072) then

		--Ê¹ÓÃ½ðµ¤
		local isSuccess = tonumber(Get_XParam_INT(0));
		local nType = tonumber(Get_XParam_INT(1))

		--³É¹¦
		if isSuccess == 1 then
			if nType == 0 then		--ÌåÁ¦
				--¸üÐÂÊý¾Ý
				SelfShenDing_OnUpdateShow();

				SelfShenDing_SetTabColor(9);
				SelfShenDing_ShenDing:SetCheck(1);
				SelfShenDing_OnShown();
			elseif nType == 1 then	--ÊôÐÔ¹¥
				SelfShenDing_OnUpdateShow_Attack( 1 );
				SelfShenDing_OnShown();
			end
		end
	end

	if( event == "HIDE_ON_SCENE_TRANSED") then
		SelfShenDing_CloseFunction()
		return;
	end

	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	if (event == "ADJEST_UI_POS" ) then
		SelfShenDing_Frame_On_ResetPos()

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		SelfShenDing_Frame_On_ResetPos()
	end

	--Êý¾Ý±ä»¯ÊÂ¼þÏÞÓÚ´°¿Ú´ò¿ªÊ±
	if(this:IsVisible()) then
		if ( event == "UPDATE_LIANDANLU_CON_VALUE" ) then
			g_ZoneConValue=Player:GetData("LIANDANLUCONVALUE");
			SelfShenDing_UpdateRongHeData();

		elseif ( event == "UPDATE_RONGHE_CON_VALUE" ) then
			g_RongHeConValue=Player:GetData("RongHeConValue");
			SelfShenDing_UpdateRongHeData();

		elseif ( event == "UPDATE_LIANDAN_COUNT" ) then
			g_nDanYaoCount = tonumber(Player:GetData("LianDanCount"));
			SelfShenDing_UpdateDanYaoUI();

		elseif ( event == "UPDATE_LIANDANLU_YAOCHEN_VALUE" ) then
			local nYaoChen = Player:GetData("YaoChenValue");
			local strText = ScriptGlobal_Format("#{XLDL_140606_30}",nYaoChen)
			SelfShenDing_YaoChen:SetText( strText );
		elseif ( event == "UPDATE_JINDAN_RONGHE_COUNT" ) then
			g_CurRongHeCount=Player:GetData("JinDanRongHeCount");
			SelfShenDing_UpdateRongHeData();

		elseif ( event == "UPDATE_JINDAN_RONGHE_MAXCOUNT" ) then
			g_MaxRongHeCount=Player:GetData("MaxJinDanRongHeCount");
			SelfShenDing_UpdateRongHeData();

		elseif ( event == "UPDATE_SMWD_ATTACK" ) then
			SelfShenDing_OnUpdateShow_Attack( 0 );

		end

		if ( event == "UI_COMMAND" and tonumber(arg0) == 201406071) then

			--´¦ÀíÄýÁ¶½á¹û
			local isSuccess = tonumber(Get_XParam_INT(0));
			local nType = tonumber(Get_XParam_INT(1));

			--³É¹¦
			if isSuccess == 1 then
				SelfShenDing_SetFlashState(2, nType);
			end
		end

	end
	if(event == "MARTIAL_UPDATE" or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		SelfShenDing_RefreshWuYiTip()
	end

	if event == "UPDATE_TOY_TIP" then
		SelfShenDing_RefreshOtherInfoTip()
	end
end

--ÌåÁ¦¼°ÈÚºÏÊý¾Ý
function SelfShenDing_UpdateRongHeData()

	--×ÜÌåÁ¦
	local strText = ScriptGlobal_Format("#{XLDL_140606_18}",g_ZoneConValue,g_RongHeConValue);
	SelfShenDing_ZongTiLi:SetText(strText);

	--×ÜÌåÁ¦Tips
	local strTipText = ScriptGlobal_Format("#{XLDL_140606_54}",
			g_ZoneConValue-g_RongHeConValue, g_RongHeConValue );
	SelfShenDing_ZongTiLi:SetToolTip( strTipText );

	--ÈÚºÏµÄTips
	if g_MaxRongHeCount > 0 then
		SelfShenDing_Btn_RongHe_Text:SetToolTip( "#{XLDL_140606_65}" );
	else
		SelfShenDing_Btn_RongHe_Text:SetToolTip( "#{XLDL_140606_55}" );
	end

	--ÈÚºÏÊý¾Ý
	local strRongHeText = ScriptGlobal_Format("#{XLDL_140606_56}",g_CurRongHeCount, g_MaxRongHeCount);
	SelfShenDing_Btn_RongHe_Text:SetText(strRongHeText);

	--ÈÚºÏÐ§Á¦
	local strRongHeEffText = ScriptGlobal_Format("#{XLDL_140606_66}", g_RongHeConValue );
	SelfShenDing_Btn_RongHe_Text2:SetText( strRongHeEffText );

end

--¸üÐÂÊôÐÔ¹¥ÈÚºÏÊý¾Ý
function SelfShenDing_UpdateAttackRongHeData()

	local nMaxRongHe = Player:GetData("Attack_MaxJinDanCount");
	local nCurRongHe = Player:GetData("Attack_JinDanCount");
	local nRongHeAttackValue = nCurRongHe * g_AttackJinDanEffect;

	--ÈÚºÏµÄTips
	if nMaxRongHe > 0 then
		SelfShenDing2_Btn_RongHe_Text:SetToolTip( "#{XLDL_140606_161}" );
	else
		SelfShenDing2_Btn_RongHe_Text:SetToolTip( "#{XLDL_140606_160}" );
	end

	--ÈÚºÏÊý¾Ý
	local strRongHeText = ScriptGlobal_Format("#{XLDL_140606_156}",nCurRongHe, nMaxRongHe);
	SelfShenDing2_Btn_RongHe_Text:SetText(strRongHeText);

	--ÈÚºÏÐ§Á¦
	local strRongHeEffText = ScriptGlobal_Format("#{XLDL_140606_67}", nRongHeAttackValue );
	SelfShenDing2_Btn_RongHe_Text2:SetText( strRongHeEffText );

end

function SelfShenDing_CalcChengDanLevelAndPosByCount( nDanYaoCount )
	local level = 0;
	local pos = 0;

	if nDanYaoCount ~= nil then
		local lvl=0;
		for lvl=1, 9 do
			if nDanYaoCount <= g_ChengDanParam[lvl].MaxCount then
				level = lvl;
				pos = nDanYaoCount;
				break;
			end

			nDanYaoCount = nDanYaoCount - g_ChengDanParam[lvl].MaxCount;
		end
	end

	return level, pos;
end

function SelfShenDing_UpdateDanYaoUI()

	local nLevel, nPos = SelfShenDing_CalcChengDanLevelAndPosByCount( g_nDanYaoCount );
	local nNextLevel, nNextPos = SelfShenDing_CalcChengDanLevelAndPosByCount( g_nDanYaoCount+1 );

	local strToolTip = "";
	for lvl=1, 9 do	--µÈ¼¶
		for count=1, g_ChengDanParam[lvl].MaxCount do
			--ÒÑÓÐÒ©µ¤µÄ¿Ø¼þÏÔÊ¾
			if lvl < nLevel or
				(lvl == nLevel and count <= nPos) then
				g_DanYaoCtrl[lvl].Index[count].ctrl:SetProperty( "BackImage", "set:SMWD_Icon image:SMWD_Icon_"..lvl )
				g_DanYaoCtrl[lvl].Index[count].Hover:Hide();
				strToolTip = ScriptGlobal_Format("#{XLDL_140606_19}",g_ChengDanParam[lvl].ConEffect)
				g_DanYaoCtrl[lvl].Index[count].ctrl:SetToolTip(strToolTip);
			end

			--ÒªÑ¡ÖÐµÄÄÇ¸ö
			if (lvl==nNextLevel and count ==nNextPos ) then
				g_DanYaoCtrl[lvl].Index[count].ctrl:SetProperty( "BackImage", "set:SMWD_1 image:SMWD_BK" )
				g_DanYaoCtrl[lvl].Index[count].Hover:Show();
				strToolTip = ScriptGlobal_Format("#{XLDL_140606_20}",g_ChengDanParam[lvl].ConEffect)
				g_DanYaoCtrl[lvl].Index[count].Hover:SetToolTip(strToolTip);
			end

			--Ã»ÓÐÒ©µ¤µÄ¿Ø¼þÏÔÊ¾(tips)
			if (lvl==nNextLevel and count >nNextPos ) or (lvl > nNextLevel and nNextLevel>0) then
				g_DanYaoCtrl[lvl].Index[count].ctrl:SetProperty( "BackImage", "set:SMWD_1 image:SMWD_BK" )
				g_DanYaoCtrl[lvl].Index[count].Hover:Hide();
				strToolTip = ScriptGlobal_Format("#{XLDL_140606_20}",g_ChengDanParam[lvl].ConEffect)
				g_DanYaoCtrl[lvl].Index[count].ctrl:SetToolTip(strToolTip);
			end

		end
	end

	--ÐèÒªÒ©³¾Êý
	if g_nDanYaoCount >= 45 then
		SelfShenDing_XuYaoYaoChen_Text:SetText( "#{XLDL_140606_70}" );
	else
		local strYCText = ScriptGlobal_Format("#{XLDL_140606_69}",g_ChengDanParam[nNextLevel].NingLianValue)
		SelfShenDing_XuYaoYaoChen_Text:SetText( strYCText );
	end

end

--ÏÔÊ¾µ¤Ò©¿Ø¼þ
function SelfShenDing_UpdateDanYaoCtrl( DanYaoCount, DanYaoCtrl )

	local strToolTip = "";

	for cnt=1, 45 do

		--ÒÑÓÐµ¤Ò©
		if cnt <= DanYaoCount then
			DanYaoCtrl[cnt].ctrl:SetProperty( "BackImage", DanYaoCtrl[cnt].Image );
			DanYaoCtrl[cnt].Hover:Hide();
			strToolTip = ScriptGlobal_Format("#{XLDL_140606_123}",DanYaoCtrl[cnt].ConEffect)
			DanYaoCtrl[cnt].ctrl:SetToolTip(strToolTip);

		else		--»¹Ã»ÓÐµ¤Ò©
			DanYaoCtrl[cnt].ctrl:SetProperty( "BackImage", "set:SMWD_1 image:SMWD_BK" );
			DanYaoCtrl[cnt].Hover:Hide();
			strToolTip = ScriptGlobal_Format("#{XLDL_140606_124}",DanYaoCtrl[cnt].ConEffect)
			DanYaoCtrl[cnt].ctrl:SetToolTip(strToolTip);

		end

	end

	--´¦ÀíÑ¡ÖÐµÄÄÇ¸ö
	if DanYaoCount >= 0 and DanYaoCount < 45 then
		DanYaoCtrl[DanYaoCount+1].Hover:Show();
		strToolTip = ScriptGlobal_Format("#{XLDL_140606_124}",DanYaoCtrl[DanYaoCount+1].ConEffect)
		DanYaoCtrl[DanYaoCount+1].Hover:SetToolTip(strToolTip);
	end

end

--ÏÔÊ¾ÌåÁ¦Ò³Ãæ
function SelfShenDing_OnUpdateShow()

	SelfShenDing_Frame_Part:Show();
	SelfShenDing2_Frame_Part:Hide();
	SelfShenDing_FenYe1:SetCheck(1)
	SelfShenDing_FenYe2:SetCheck(0)

	SelfShenDing_SetFlashState(0, 0);

	--ÌåÁ¦
	g_ZoneConValue=Player:GetData("LIANDANLUCONVALUE");
	g_RongHeConValue=Player:GetData("RongHeConValue");

	--Ò©µ¤µÈ¼¶
	g_nDanYaoCount = tonumber(Player:GetData("LianDanCount"));

	--Ò©³¾
	local nYaoChen = Player:GetData("YaoChenValue");
	local strText = ScriptGlobal_Format("#{XLDL_140606_30}",nYaoChen)
	SelfShenDing_YaoChen:SetText( strText );

	--ÈÚºÏ
	g_CurRongHeCount=Player:GetData("JinDanRongHeCount");
	g_MaxRongHeCount=Player:GetData("MaxJinDanRongHeCount");

	SelfShenDing_UpdateDanYaoUI();
	SelfShenDing_UpdateRongHeData();

end

--ÏÔÊ¾µ±Ç°¸÷ÊôÐÔ¹¥¼°Ç±ÄÜµãµÄÖµ
function SelfShenDing_UpdateAttackPoints()

	--ÏÔÊ¾ÊýÖµ
	SelfShenDing2_ShuXingGong_QianNeng_Text2:SetText( "#cfff263"..tostring(g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue) );

	SelfShenDing2_ShuXingGong_Bing_Text2:SetText( "#H"..tostring(g_AttackValue[1].DBValue + g_AttackValue[1].SettingValue) );
	SelfShenDing2_ShuXingGong_Huo_Text2:SetText( "#H"..tostring(g_AttackValue[2].DBValue + g_AttackValue[2].SettingValue) );
	SelfShenDing2_ShuXingGong_Xuan_Text2:SetText( "#H"..tostring(g_AttackValue[3].DBValue + g_AttackValue[3].SettingValue) );
	SelfShenDing2_ShuXingGong_Du_Text2:SetText( "#H"..tostring(g_AttackValue[4].DBValue + g_AttackValue[4].SettingValue) );

	--ËÄ¶Ô¼Ó¼õ°´Å¥×´Ì¬
	for idx=1, 4 do

		if g_AttackIFTPButtons[idx] == nil or
				g_AttackIFTPButtons[idx].AddBtn == nil or
				g_AttackIFTPButtons[idx].SubBtn == nil then
			continue;
		end

		--¼Ó°´Å¥
		if g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue > 0 then	--ÈÔÓÐÇ±ÄÜµã
			g_AttackIFTPButtons[idx].AddBtn : Enable();
		else
			g_AttackIFTPButtons[idx].AddBtn : Disable();
		end

		--¼õ°´Å¥
		if g_AttackValue[idx].SettingValue > 0 then
			g_AttackIFTPButtons[idx].SubBtn : Enable();
		else
			g_AttackIFTPButtons[idx].SubBtn : Disable();
		end
	end

	--È·¶¨°´Å¥
	if g_AttackValue[0].SettingValue == 0 then	--Ã»ÓÐ±ä»¯
		SelfShenDing2_ShuXingGong_Accept : Disable();
	else
		SelfShenDing2_ShuXingGong_Accept : Enable();
	end

	--ÖØÖÃ°´Å¥
	if (g_AttackValue[1].DBValue + g_AttackValue[2].DBValue +
		g_AttackValue[3].DBValue + g_AttackValue[4].DBValue) > 0 then
		SelfShenDing2_ShuXingGong_Reset : Enable();
		SelfShenDing2_ShuXingGong_Reset_Tips : Hide();
	else
		SelfShenDing2_ShuXingGong_Reset : Disable();
		SelfShenDing2_ShuXingGong_Reset_Tips : Show();
	end

end

--ÏÔÊ¾ÊôÐÔ¹¥Ò³Ãæ
function SelfShenDing_OnUpdateShow_Attack( IsSwitch )

	if IsSwitch == 1 then
		SelfShenDing_Frame_Part:Hide();
		SelfShenDing2_Frame_Part:Show();
		SelfShenDing_FenYe1:SetCheck(0)
		SelfShenDing_FenYe2:SetCheck(1)

		SelfShenDing_SetFlashState(0, 1);
	end

	--Ò©µ¤µÈ¼¶
	local nAttackDanYaoCount = tonumber(Player:GetData("Attack_DanYaoCount"));

	SelfShenDing_UpdateDanYaoCtrl( nAttackDanYaoCount, g_DanYaoAttack );

	--ÐèÒªÒ©³¾Êý
	if nAttackDanYaoCount < 0 or nAttackDanYaoCount >= 45 then
		SelfShenDing2_XuYaoYaoChen_Text:SetText( "#{XLDL_140606_70}" );
	else
		local strYCText = ScriptGlobal_Format("#{XLDL_140606_69}",g_ChengDanParam[g_DanYaoAttack[nAttackDanYaoCount+1].Level].NingLianValue)
		SelfShenDing2_XuYaoYaoChen_Text:SetText( strYCText );
	end

	--ÈÚºÏ½çÃæ
	SelfShenDing_UpdateAttackRongHeData();

	--¸÷ÏîÊôÐÔ¼°Ç±ÄÜµã
	g_AttackValue[0].DBValue = tonumber(Player:GetData("Attack_QianNengPoint"));
	local nIce, nFire, nThunder, nPoison = Player:GetData("Attack_IFTPValue");
	g_AttackValue[1].DBValue = nIce;
	g_AttackValue[2].DBValue = nFire;
	g_AttackValue[3].DBValue = nThunder;
	g_AttackValue[4].DBValue = nPoison;

	for idx=0, 4 do
		g_AttackValue[idx].SettingValue = 0;
	end

	SelfShenDing_UpdateAttackPoints();

	--Ôö¼Ó½çÃæÇ±ÄÜÊýÖµÏÔÊ¾²¿·ÖÊó±êÐü¸¡tips
	local nCurRongHe = Player:GetData("Attack_JinDanCount");
	local nRongHeAttackValue = nCurRongHe * g_AttackJinDanEffect;

	local strToolTip = ScriptGlobal_Format( "#{XLDL_140606_147}",
			(g_AttackValue[0].DBValue+nIce+nFire+nThunder+nPoison - nRongHeAttackValue) );
	local strToolTip2 = ScriptGlobal_Format( "#{XLDL_140606_148}", nRongHeAttackValue );
	SelfShenDing2_ShuXingGong_QianNeng_Text1:SetToolTip( strToolTip.."#r"..strToolTip2 );
	SelfShenDing2_ShuXingGong_QianNeng_Text2:SetToolTip( strToolTip.."#r"..strToolTip2 );

end

--ÄýÁ¶
function SelfShenDing_NingLian()

	-- ¼ì²â°²È«Ê±¼ä
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	-- ¶þ¼¶ÃÜÂë µç»°ÃÜ±£¼ì²é
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end

	--¾àÀëÇ°Ò»´ÎÄýÁ¶ÊÇ·ñ´óÓÚµÈÓÚ0.5Ãë£¨¸Ã0.5ÃëÎªÉñÄ¾Íõ¶¦µÄÄýÁ¶¹ý³Ì¶¯»­µÄÊ±¼ä³¤¶È£© XLDL_140606_34
	if g_bFlasgTimer > 0 then
		PushDebugMessage( "#{XLDL_140606_34}" );
		return
	end
	
	SelfShenDing_SetFlashState(1, 0);
	
	--¿ªÊ¼ÄýÁ¶
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnLianDanLuNingLian");
		Set_XSCRIPT_ScriptID(339008);
		Set_XSCRIPT_Parameter(0, tonumber(SelfShenDing_querengoumai:GetCheck()) )
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();

end

--ÊôÐÔ¹¥ÄýÁ¶
function SelfShenDing2_NingLian()

	-- ¼ì²â°²È«Ê±¼ä
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	-- ¶þ¼¶ÃÜÂë µç»°ÃÜ±£¼ì²é
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end

	--¾àÀëÇ°Ò»´ÎÄýÁ¶ÊÇ·ñ´óÓÚµÈÓÚ0.5Ãë£¨¸Ã0.5ÃëÎªÉñÄ¾Íõ¶¦µÄÄýÁ¶¹ý³Ì¶¯»­µÄÊ±¼ä³¤¶È£© XLDL_140606_34
	if g_bFlasgTimer > 0 then
		PushDebugMessage( "#{XLDL_140606_34}" );
		return
	end

	SelfShenDing_SetFlashState(1, 1);
	
	--¿ªÊ¼ÄýÁ¶
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnLianDanLuNingLian");
		Set_XSCRIPT_ScriptID(339011);
		Set_XSCRIPT_Parameter(0, tonumber(SelfShenDing_querengoumai:GetCheck()) )
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
		
end

--ÈÚºÏ
function SelfShenDing_RongHe()

	-- ¼ì²â°²È«Ê±¼ä
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	-- ¶þ¼¶ÃÜÂë µç»°ÃÜ±£¼ì²é
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end

	--¿ªÊ¼ÈÚºÏ
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnLianDanLuRongHe");
		Set_XSCRIPT_ScriptID(339008);
		Set_XSCRIPT_ParamCount(0);
	Send_XSCRIPT();
end

--ÊôÐÔ¹¥ÈÚºÏ
function SelfShenDing2_RongHe()

	-- ¼ì²â°²È«Ê±¼ä
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	-- ¶þ¼¶ÃÜÂë µç»°ÃÜ±£¼ì²é
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end

	--¿ªÊ¼ÈÚºÏ
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnLianDanLuRongHe");
		Set_XSCRIPT_ScriptID(339011);
		Set_XSCRIPT_ParamCount(0);
	Send_XSCRIPT();
end

--²é¿´°ïÖú
function SelfShenDing_BangZhu()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnLianDanLuHelp");
		Set_XSCRIPT_ScriptID(339008);
		Set_XSCRIPT_ParamCount(0);
	Send_XSCRIPT();
end

--·ÖÒ³
function SelfShenDing_ChangeTabIndex( page )

	if page == 0 then
		SelfShenDing_OnUpdateShow();
	elseif page == 1 then
		SelfShenDing_OnUpdateShow_Attack( 1 );
	end

end

--ÊôÐÔ¹¥È·¶¨ÊÂ¼þ
function SelfShenDing2_Accept_Click()

	-- ¼ì²â°²È«Ê±¼ä
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	-- ¶þ¼¶ÃÜÂë µç»°ÃÜ±£¼ì²é
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end

	--Ç±ÄÜµãÊÇ·ñ·ÖÅä
	if g_AttackValue[0].SettingValue <= 0 then
		PushDebugMessage("#{XLDL_140606_102}")
		return
	end

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnLianDanLuQianNengAccept");
		Set_XSCRIPT_ScriptID(339011);
		Set_XSCRIPT_Parameter(0, tonumber(g_AttackValue[1].DBValue + g_AttackValue[1].SettingValue) )
		Set_XSCRIPT_Parameter(1, tonumber(g_AttackValue[2].DBValue + g_AttackValue[2].SettingValue) )
		Set_XSCRIPT_Parameter(2, tonumber(g_AttackValue[3].DBValue + g_AttackValue[3].SettingValue) )
		Set_XSCRIPT_Parameter(3, tonumber(g_AttackValue[4].DBValue + g_AttackValue[4].SettingValue) )
		Set_XSCRIPT_ParamCount(4);
	Send_XSCRIPT();
end

--ÊôÐÔ¹¥ÖØÖÃÊÂ¼þ
function SelfShenDing2_Reset_Click()

	--Ç±ÄÜµãÊÇ·ñ·ÖÅä
	if (g_AttackValue[1].DBValue+g_AttackValue[2].DBValue+g_AttackValue[3].DBValue+g_AttackValue[4].DBValue) <= 0 then
		PushDebugMessage("#{XLDL_140606_103}")
		return
	end

	-- ¼ì²â°²È«Ê±¼ä
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	-- ¶þ¼¶ÃÜÂë µç»°ÃÜ±£¼ì²é
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end

	PushEvent( "SHENDING_RESET_CONFIRM", 339011 );
end

--ÊôÐÔ¹¥¼Ó¼õµã MouseLeave & MouseEnter£ºindexÈ¡Öµ(1~8)
function SelfShenDing2_AutoClick_Clear( index )

	local id = tonumber(index)
	if (id == g_AutoClick_BtnFlag) then
		g_AutoClick_BtnFlag = -1
	end

end

--ÊôÐÔ¹¥¼Ó¼õµã Clicked £ºindexÈ¡Öµ(1~8)
function SelfShenDing2_AutoClick_LButtonUp( index )
	local id = tonumber( index )
	SelfShenDing2_AutoClick_Clear( index )
	if g_AutoClick_FunList[id] ~= nil then
		g_AutoClick_FunList[id]( 1 )
	end
end

--ÊôÐÔ¹¥¼Ó¼õµã MouseLButtonDown £ºindexÈ¡Öµ(1~8)
function SelfShenDing2_AutoClick_SetTimer( index )

	local id = tonumber(index);
	g_AutoClick_Going = -1;
	g_AutoClick_BtnFlag = id;

end

--================================================
--×Ô¶¯¼Ó¼õµãº¯ÊýÃÇ
function SelfShenDing_AutoClick_Timer()
	if (g_AutoClick_BtnFlag ~= -1) then
		-- µÚÒ»´ÎLButtonºó¾­¹ýX¸öTimer²ÅËã¿ªÊ¼, Ò²¾ÍÊÇËµÊÇ g_AutoClickTimer_Step * X µÄÊ±ºò¿ªÊ¼½øÐÐ×Ô¶¯¼Ó, ÕâÑùÎªÁË·ÀÖ¹±¾À´Òªµã»÷Ò»ÏÂµÄ½á¹ûµãÁËºÃ¶àÏÂ
		if (g_AutoClick_Going < 4) then
			g_AutoClick_Going = g_AutoClick_Going + 1
		elseif (g_AutoClick_Going < 10) then
			if g_AutoClick_FunList[g_AutoClick_BtnFlag] ~= nil then
				g_AutoClick_FunList[g_AutoClick_BtnFlag]( 10 )
			end
			g_AutoClick_Going = g_AutoClick_Going + 1;
		else
			if g_AutoClick_FunList[g_AutoClick_BtnFlag] ~= nil then
				g_AutoClick_FunList[g_AutoClick_BtnFlag]( 50 )
			end
			g_AutoClick_Going = g_AutoClick_Going + 1;
		end
	end
end

function SelfShenDing2_IceAttack_Add_Click( nStep )

	--Ã»ÓÐÇ±ÄÜµã¿É¼Ó
	if (g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue) <= 0 then
		PushDebugMessage( "#{XLDL_140606_100}" );
		return
	end

	if (g_AttackValue[1].DBValue + g_AttackValue[1].SettingValue) >= g_MaxEffect then
		PushDebugMessage( "#{XLDL_140606_101}" );
		return
	end

	if (g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue) < nStep then
		nStep = g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue;
	end

	g_AttackValue[1].SettingValue = g_AttackValue[1].SettingValue + nStep;
	g_AttackValue[0].SettingValue = g_AttackValue[0].SettingValue + nStep;

	SelfShenDing_UpdateAttackPoints()

end

function SelfShenDing2_IceAttack_Dec_Click( nStep )

	--Ã»ÓÐÇ±ÄÜµã¿É¼õ
	if g_AttackValue[1].SettingValue <= 0 then
		return
	end

	if g_AttackValue[1].SettingValue < nStep then
		nStep = g_AttackValue[1].SettingValue;
	end

	g_AttackValue[1].SettingValue = g_AttackValue[1].SettingValue - nStep;
	g_AttackValue[0].SettingValue = g_AttackValue[0].SettingValue - nStep;

	SelfShenDing_UpdateAttackPoints()

end
function SelfShenDing2_FireAttack_Add_Click( nStep )
	--Ã»ÓÐÇ±ÄÜµã¿É¼Ó
	if (g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue) <= 0 then
		PushDebugMessage( "#{XLDL_140606_100}" );
		return
	end

	if (g_AttackValue[2].DBValue + g_AttackValue[2].SettingValue) >= g_MaxEffect then
		PushDebugMessage( "#{XLDL_140606_101}" );
		return
	end

	if (g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue) < nStep then
		nStep = g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue;
	end

	g_AttackValue[2].SettingValue = g_AttackValue[2].SettingValue + nStep;
	g_AttackValue[0].SettingValue = g_AttackValue[0].SettingValue + nStep;

	SelfShenDing_UpdateAttackPoints()

end
function SelfShenDing2_FireAttack_Dec_Click( nStep )
	--Ã»ÓÐÇ±ÄÜµã¿É¼õ
	if g_AttackValue[2].SettingValue <= 0 then
		return
	end

	if g_AttackValue[2].SettingValue < nStep then
		nStep = g_AttackValue[2].SettingValue;
	end

	g_AttackValue[2].SettingValue = g_AttackValue[2].SettingValue - nStep;
	g_AttackValue[0].SettingValue = g_AttackValue[0].SettingValue - nStep;

	SelfShenDing_UpdateAttackPoints()
end
function SelfShenDing2_ThunderAttack_Add_Click( nStep )
	--Ã»ÓÐÇ±ÄÜµã¿É¼Ó
	if (g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue) <= 0 then
		PushDebugMessage( "#{XLDL_140606_100}" );
		return
	end

	if (g_AttackValue[3].DBValue + g_AttackValue[3].SettingValue) >= g_MaxEffect then
		PushDebugMessage( "#{XLDL_140606_101}" );
		return
	end

	if (g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue) < nStep then
		nStep = g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue;
	end

	g_AttackValue[3].SettingValue = g_AttackValue[3].SettingValue + nStep;
	g_AttackValue[0].SettingValue = g_AttackValue[0].SettingValue + nStep;

	SelfShenDing_UpdateAttackPoints()
end
function SelfShenDing2_ThunderAttack_Dec_Click( nStep )
	--Ã»ÓÐÇ±ÄÜµã¿É¼õ
	if g_AttackValue[3].SettingValue <= 0 then
		return
	end

	if g_AttackValue[3].SettingValue < nStep then
		nStep = g_AttackValue[3].SettingValue;
	end

	g_AttackValue[3].SettingValue = g_AttackValue[3].SettingValue - nStep;
	g_AttackValue[0].SettingValue = g_AttackValue[0].SettingValue - nStep;

	SelfShenDing_UpdateAttackPoints()
end
function SelfShenDing2_PoisonAttack_Add_Click( nStep )
	--Ã»ÓÐÇ±ÄÜµã¿É¼Ó
	if (g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue) <= 0 then
		PushDebugMessage( "#{XLDL_140606_100}" );
		return
	end

	if (g_AttackValue[4].DBValue + g_AttackValue[4].SettingValue) >= g_MaxEffect then
		PushDebugMessage( "#{XLDL_140606_101}" );
		return
	end

	if (g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue) < nStep then
		nStep = g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue;
	end

	g_AttackValue[4].SettingValue = g_AttackValue[4].SettingValue + nStep;
	g_AttackValue[0].SettingValue = g_AttackValue[0].SettingValue + nStep;

	SelfShenDing_UpdateAttackPoints()
end
function SelfShenDing2_PoisonAttack_Dec_Click( nStep )
	--Ã»ÓÐÇ±ÄÜµã¿É¼õ
	if g_AttackValue[4].SettingValue <= 0 then
		return
	end

	if g_AttackValue[4].SettingValue < nStep then
		nStep = g_AttackValue[4].SettingValue;
	end

	g_AttackValue[4].SettingValue = g_AttackValue[4].SettingValue - nStep;
	g_AttackValue[0].SettingValue = g_AttackValue[0].SettingValue - nStep;

	SelfShenDing_UpdateAttackPoints()
end

--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function SelfShenDing_Frame_On_ResetPos()

	SelfShenDing_Frame : SetProperty("UnifiedXPosition", g_SelfShenDing_Frame_UnifiedXPosition);
	SelfShenDing_Frame : SetProperty("UnifiedYPosition", g_SelfShenDing_Frame_UnifiedYPosition);

end

function SelfShenDing_OnMoved()
	if "SelfEquip" == GetFreshManGuideOwner() then
  end
end

function SelfShenDing_CloseFunction()
	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = -1
	KillTimer("SelfShenDing_AutoClick_Timer()")
	
	g_SelfShenDing_YuanbaoPay = SelfShenDing_querengoumai:GetCheck();
	this:Hide();
end

--×°±¸
function SelfShenDing_SelfEquip_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);

	OpenEquip(1);
	SelfShenDing_CloseFunction();
end

--×ÊÁÏ
function SelfShenDing_SelfData_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("self");
	SelfShenDing_CloseFunction();
end

--ÕäÊÞ
function SelfShenDing_Pet_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	TogglePetPage();
	SelfShenDing_CloseFunction();
end

--×ÓÅ®
function SelfShenDing_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = Infant:ToggleInfantPage();
	if bRet == 1 then
		SelfShenDing_CloseFunction();
	end
end

--Îä»ê
function SelfShenDing_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
	SelfShenDing_CloseFunction();
end

--ÐÞÁ¶
function SelfShenDing_Xiulian_Switch()
  local nLevel = Player:GetData("LEVEL")
	if(nLevel >= 70) then
		Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
		XiuLianPage();
		SelfShenDing_CloseFunction();
	else
		SelfShenDing_SetTabColor(9);
	  PushDebugMessage("#{XL_090707_62}")
	end
end

--ÃØ¼®
function SelfShenDing_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = OpenMijiPage();
	if bRet == 1 then
		SelfShenDing_CloseFunction();
	else
		SelfShenDing_SetTabColor(9);
	end
end

--ÕæÔª
function SelfShenDing_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = Pneuma:ToggleZhenYuanPage();
	if bRet == 1 then
		SelfShenDing_CloseFunction();
	else
		SelfShenDing_SetTabColor(9);
	end
end

--¾­Âö
function SelfShenDing_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	local nRet = OpenJingMaiPage();
	if nRet == 1 then
		SelfShenDing_CloseFunction();
	else
		SelfShenDing_SetTabColor(9)
	end
end

--Éñ¶¦
function SelfShenDing_ShenDing_Page_Switch()
end

--Æï³Ë
function SelfShenDing_Ride_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);

	OpenRidePage();
	SelfShenDing_CloseFunction();
end

--ÆäËû
function SelfShenDing_Other_Info_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);

	OtherInfoPage();
	SelfShenDing_CloseFunction();
end

--=======================================================
--Äýµ¤µÄFlash¿ØÖÆ
--=======================================================
function SelfShenDing_SetFlashState(idx, type)
	if( idx == nil or idx < 0 or idx > 3 ) then
		return
	end

	if( type < 0 or type > 1 ) then
		return
	end

	local FlashProc={
		[0]="SelfShenDing_ConFlashTimerProc()",
		[1]="SelfShenDing_AttackFlashTimerProc()",
		}

	if g_bFlasgTimer > 0 then
		KillTimer( FlashProc[type] );
		g_bFlasgTimer = 0;
	end

	local tab = {};

	if type == 0 then
		tab[0] = SelfShenDing_Flash2_PingShi;
		tab[1] = SelfShenDing_Flash2_GuoCheng;
		tab[2] = SelfShenDing_Flash2_ChengGong;
	elseif type == 1 then
		tab[0] = SelfShenDing2_Flash2_PingShi;
		tab[1] = SelfShenDing2_Flash2_GuoCheng;
		tab[2] = SelfShenDing2_Flash2_ChengGong;
	end

		local i = 0;
		while i < 3 do
			if i == idx then
				tab[i]:Show();
			else
				tab[i]:Hide();
			end

			i = i + 1;
		end

		--Òª°Ñ×´Ì¬»Ö¸´³ÉÕý³££¬ÐèÒªTimer
		if idx ~= 0 then
			SetTimer("SelfShenDing", FlashProc[type], 500)
			g_bFlasgTimer = 1;
		end

end

function SelfShenDing_ConFlashTimerProc()
	SelfShenDing_SetFlashState(0, 0);
end
function SelfShenDing_AttackFlashTimerProc()
	SelfShenDing_SetFlashState(0, 1);
end

--===============================================
-- SetTabColor
--===============================================
function SelfShenDing_SetTabColor(idx)
	if(idx == nil or idx < 0 or idx > 11) then
		return;
	end

	local i = 0;
	local selColor = "#Y";
	local noselColor = "";
	local tab = {
								[0] = SelfShenDing_SelfEquip,
								SelfShenDing_SelfData,
								SelfShenDing_Pet,
								SelfShenDing_Infant,
								SelfShenDing_Wuhun,
								SelfShenDing_Xiulian,
								SelfShenDing_Miji,
								SelfShenDing_ZhenYuan,
								SelfShenDing_JingMai,
								SelfShenDing_ShenDing,
								SelfShenDing_JueWei,
								SelfShenDing_Ride,
								SelfShenDing_OtherInfo,
							};

	while i < 13 do
		if(i == idx) then
			tab[i]:SetCheck(1);
		else
			tab[i]:SetCheck(0);
		end
		i = i + 1;
	end
end

function SelfShenDing_JueWei_Page_Switch()
	-- µÈ¼¶ÏÞÖÆ
	if ( Player:GetLevel() < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = OpenJunXianPage();
	if ( bRet == 1 ) then
		SelfShenDing_CloseFunction()
	end
end

function SelfShenDing_OpenBaoJian()

	local nLevel =Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1)
	Lua_OpenFiveElementsPage()

end

function SelfShenDing_Refresh_Page_Button( nLevel)


	--Éñ¶¦
	if ( nLevel < 15 ) then
		SelfShenDing_ShenDing:Disable()
		SelfShenDing_ShenDing_tips:Show()
--		SelfShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		SelfShenDing_ShenDing:Enable()
		SelfShenDing_ShenDing_tips:Hide()
	end
	--×ÓÅ®
	local InfantCount = Infant:GetInfantCount();
	if ( nLevel < 50 ) or InfantCount<=0 then
		SelfShenDing_Infant:Disable()
		SelfShenDing_Infant_tips:Show()
	--	SelfShenDing_Infant:SetToolTip("#{RWYQ_150707_01}")
	else
		SelfShenDing_Infant:Enable()
		SelfShenDing_Infant_tips:Hide()
	end
	--Îä»ê
--	if ( nLevel < 65 ) then
--		SelfShenDing_Wuhun:Disable()
--		SelfShenDing_Wuhun_tips:Show()
	--	SelfShenDing_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		SelfShenDing_Wuhun:Enable()
		SelfShenDing_Wuhun_tips:Hide()
--	end
	--ÐÞÁ¶
	if ( nLevel < 70 ) then
		SelfShenDing_Xiulian:Disable()
		SelfShenDing_Xiulian_tips:Show()
	--	SelfShenDing_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		SelfShenDing_Xiulian:Enable()
		SelfShenDing_Xiulian_tips:Hide()
	end
	--ÃØ¼®
	local ret=DataPool:Lua_IsMissionHaveDone(1651)
	if ( nLevel < 75 ) or ret==0 then
		SelfShenDing_Miji:Disable()
		SelfShenDing_Miji_tips:Show()
	--	SelfShenDing_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		SelfShenDing_Miji:Enable()
		SelfShenDing_Miji_tips:Hide()
	end
	--ÕæÔª
	local ret=DataPool:Lua_IsMissionHaveDone(1600)
	if ( nLevel < 40 ) or ret==0 then
		SelfShenDing_ZhenYuan:Disable()
		SelfShenDing_ZhenYuan_tips:Show()
	--	SelfShenDing_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		SelfShenDing_ZhenYuan:Enable()
		SelfShenDing_ZhenYuan_tips:Hide()
	end
	--ÏÀÓ¡
	if ( nLevel < 85 ) then
		SelfShenDing_JueWei:Disable()
	--	SelfShenDing_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		SelfShenDing_JueWei:Enable()
		SelfShenDing_JueWei_tips:Hide()
	end
	--¾­Âö
	local ret=DataPool:Lua_IsMissionHaveDone(1554)
	if ( nLevel < 90 ) or ret==0  then
		SelfShenDing_JingMai:Disable()
	--	SelfShenDing_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		SelfShenDing_JingMai:Enable()
		SelfShenDing_JingMai_tips:Hide()
	end

	if ( nLevel < 85 ) then
		SelfShenDing_BaoJian:Disable()
		SelfShenDing_BaoJian_tips:Show()
	else
		SelfShenDing_BaoJian:Enable()
		SelfShenDing_BaoJian_tips:Hide()
	end

	--ÎäÒâ
	if(MaritialSys:HasFinishWuYiMisson() == 1 and nLevel >= 85) then
		SelfShenDing_WuYi:Enable()
		SelfShenDing_WuYi_tips:Hide()
	else
		SelfShenDing_WuYi:Disable()
		SelfShenDing_WuYi_tips:Show()
	end
	SelfShenDing_RefreshWuYiTip()
	--¾ÅÐÇÉñÆ÷DIY¼¼ÄÜ
	if(DataPool:Lua_IsMissionHaveDone(1950) == 1) then
		SelfShenDing_ShenQi:Enable()
		SelfShenDing_ShenQi_tips:Hide()
	else
		SelfShenDing_ShenQi:Disable()
		SelfShenDing_ShenQi_tips:Show()
	end
	SelfShenDing_RefreshOtherInfoTip()
	
	if nLevel >= 85 and DataPool:Lua_IsMissionHaveDone(1564) == 1 then
		SelfShenDing_Armor:Enable()
		SelfShenDing_Armor_tips:Hide()
	else
		SelfShenDing_Armor:Disable()
		SelfShenDing_Armor_tips:Show()
	end
end

function SelfShenDing_OpenWuYi()
	local nLevel =Player:GetLevel()
	if(MaritialSys:HasFinishWuYiMisson() ~= 1 or nLevel < 85) then
		PushDebugMessage("Chßa m· H® Th¯ng Võ Ý")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("MARTIAL_SHOWWUYI")
end

function SelfShenDing_OnShown()
	--yuanbaoPay
	if g_SelfShenDing_YuanbaoPay == 1 or g_SelfShenDing_YuanbaoPay == 0 then
		SelfShenDing_querengoumai:SetCheck(g_SelfShenDing_YuanbaoPay)
	end
	this:Show();
end

--È·ÈÏ¹ºÂò
function SelfShenDing_querengoumai_Clicked()
end

-- ¾ÅÐÇÉñÆ÷DIY¼¼ÄÜ
function SelfShenDing_OpenShenQi()
	local nLevel =Player:GetLevel()
	if(DataPool:Lua_IsMissionHaveDone(1950) ~= 1) then
		PushDebugMessage("#{JXSQ_170804_85}")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	--PushEvent("SUPERWEAPONDIYSKILL_OPENUI")	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function SelfShenDing_RefreshWuYiTip()
	local nMonsterNum,nReward = MaritialSys:GetLastDayMonster()
	local nLastTip = MaritialSys:GetLastDayMonsterTip()
	if(MaritialSys:HasFinishWuYiMisson() == 1 and nMonsterNum > 0 and nLastTip == 1) then
		SelfShenDing_WuYi_Buttontips:Show()
	else
		SelfShenDing_WuYi_Buttontips:Hide()
	end
end

function SelfShenDing_RefreshOtherInfoTip()
	local flag = 0
	if Exterior:LuaFnIsHaveToyShowTip() == 1 then
		flag = 1
	end
	
	if flag == 1 then
		SelfShenDing_OtherInfo_ButtonTips:Show()
	else
		SelfShenDing_OtherInfo_ButtonTips:Hide()
	end
end

--ÄÚ¼×
function SelfShenDing_Armor_Page_Switch()
	local nLevel = Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{NJBZ_220816_13}")
		return
	end
	
	if DataPool:Lua_IsMissionHaveDone(1564) ~= 1 then
		PushDebugMessage("#{NJBZ_220816_14}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1)
	LuaFnOpenUnderArmour("self")
end


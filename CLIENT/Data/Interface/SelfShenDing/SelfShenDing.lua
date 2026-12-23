--SelfShenDing.lua

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_SelfShenDing_Frame_UnifiedXPosition=nil;
local g_SelfShenDing_Frame_UnifiedYPosition=nil;

local g_SelfShenDing_YuanbaoPay = 1

local g_DanYaoCtrl = {};
local g_DanYaoAttack = {};

local g_ZongConValue=0;
local g_bFlasgTimer=0;
local g_YaoChengNum=0;

local g_JinDanEffect  = 100	-- ????
local g_AttackJinDanEffect = 80		--???????
local g_MaxEffect = 9999		-- ??????

--cung c¤p dài ¤n tä ki®n tiªn hành ngay cä thêm ngay cä giäm công nång
local g_AutoClick_BtnFlag = -1		-- ????????????????
local g_AutoClickTimer_Step = 100		-- ????(??)???? Click ??
local g_AutoClick_FunList = {}			-- ????? Timer ?????????????
local g_AutoClick_Going = -1			-- ????????????(???LButton???X?Timer????, ????? g_AutoClickTimer_Step * X ??????????, ?????????????????????)

--t°n træ thuµc tính công nguyên thiªt trí giá tr¸  cùng  Tân ði«u chïnh giá tr¸
local g_AttackValue={
	[0] = { DBValue=0, SettingValue=0 },	--??
	[1] = { DBValue=0, SettingValue=0 },	--?
	[2] = { DBValue=0, SettingValue=0 },	--?
	[3] = { DBValue=0, SettingValue=0 },	--?
	[4] = { DBValue=0, SettingValue=0 },	--?
};

--thuµc tính công m£t biên bång hoä huy«n ðµc cái nút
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
	--r¶i ði trß¶ng cänh, tñ ðµng ðóng cØa
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	--s¯ li®u biªn hóa
	this:RegisterEvent("UI_COMMAND");

	this:RegisterEvent("FINISH_MISSION");
end

function SelfShenDing_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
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

	--thuµc tính công kh±ng ki®n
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


	--ngay cä thêm, ngay cä giäm công nång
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

	--cái nút
	g_AttackIFTPButtons[1] = { AddBtn=SelfShenDing2_ShuXingGong_Bing_Add, SubBtn=SelfShenDing2_ShuXingGong_Bing_Sub };
	g_AttackIFTPButtons[2] = { AddBtn=SelfShenDing2_ShuXingGong_Huo_Add, 	SubBtn=SelfShenDing2_ShuXingGong_Huo_Sub };
	g_AttackIFTPButtons[3] = { AddBtn=SelfShenDing2_ShuXingGong_Xuan_Add, SubBtn=SelfShenDing2_ShuXingGong_Xuan_Sub };
	g_AttackIFTPButtons[4] = { AddBtn=SelfShenDing2_ShuXingGong_Du_Add, 	SubBtn=SelfShenDing2_ShuXingGong_Du_Sub };

	--cam ch¸u không hi®n th¸
	SelfShenDing2_ShuXingGong_Reset_Tips : Hide();
	
	g_SelfShenDing_YuanbaoPay = 1;		--?????? ????
end

-- OnEvent
function SelfShenDing_OnEvent(event)
	if (event == "FINISH_MISSION") then
		local nLevel =Player:GetData("LEVEL")
		SelfShenDing_Refresh_Page_Button(nLevel)
	end
	--bi¬u hi®n m£t biên
	if ( event == "UI_COMMAND" and tonumber(arg0) == 2019020801) then
		if(this:IsVisible()) then
			SelfShenDing_CloseFunction()
			return;
		end

		g_AutoClick_Going = -1
		g_AutoClick_BtnFlag = -1
		SetTimer("SelfShenDing", "SelfShenDing_AutoClick_Timer()", g_AutoClickTimer_Step)

		--ð±i m¾i s¯ li®u
		SelfShenDing_OnUpdateShow();

		SelfShenDing_SetTabColor(9);
		SelfShenDing_ShenDing:SetCheck(1);
		SelfShenDing_OnShown();
		local nLevel =Player:GetData("LEVEL")
		SelfShenDing_Refresh_Page_Button(nLevel)

	end

	if ( event == "UI_COMMAND" and tonumber(arg0) == 2019020802) then

		--sØ døng kim ðan
		local isSuccess = tonumber(Get_XParam_INT(0));
		local nType = tonumber(Get_XParam_INT(1))

		--thành công
		if isSuccess == 1 then
			if nType == 0 then		--??
				--ð±i m¾i s¯ li®u
				SelfShenDing_OnUpdateShow();

				SelfShenDing_SetTabColor(9);
				SelfShenDing_ShenDing:SetCheck(1);
				SelfShenDing_OnShown();
			elseif nType == 1 then	--???
				SelfShenDing_OnUpdateShow_Attack( 1 );
				SelfShenDing_OnShown();
			end
		end
	end

	if( event == "HIDE_ON_SCENE_TRANSED") then
		SelfShenDing_CloseFunction()
		return;
	end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		SelfShenDing_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		SelfShenDing_Frame_On_ResetPos()
	end
	
	--s¯ li®u biªn hóa sñ ki®n gi¾i hÕn trong cØa s± Tá Khai khi
	if(this:IsVisible()) then
        if ( event == "UI_COMMAND" and tonumber(arg0) == 2019020803) then	
			local strText = string.format("#cfff263Dßþc Tr¥n hi®n có: %s",DataPool:GetDataShenDing("YaoChenValue"))
			SelfShenDing_YaoChen:SetText( strText );
		end
		if ( event == "UI_COMMAND" and tonumber(arg0) == 2019020805) then	
			SelfShenDing_UpdateDanYaoUI();
		end
		if ( event == "UI_COMMAND" and tonumber(arg0) == 2019020804) then
			SelfShenDing_UpdateRongHeData();
		end
		
        		
		if ( event == "UI_COMMAND" and tonumber(arg0) == 2019020806) then
			--xØ lý ngßng luy®n kªt quä
			local isSuccess = tonumber(Get_XParam_INT(0));
			local nType = tonumber(Get_XParam_INT(1));
			--thành công
			if isSuccess == 1 then
				SelfShenDing_SetFlashState(2, nType);
			end
		end
		
		if ( event == "UI_COMMAND" and tonumber(arg0) == 2019020807) then
			SelfShenDing_OnUpdateShow_Attack( 0 );
		end
	end
	return;

end

--th¬ lñc c§p dung hþp s¯ li®u
function SelfShenDing_UpdateRongHeData()
	--t±ng th¬ lñc
	local strText = string.format("#cfff263T±ng th¬ lñc: +%s(#H+%s#cfff263)",DataPool:GetDataShenDing("LIANDANLUCONVALUE")+DataPool:GetDataShenDing("RongHeConValue"),DataPool:GetDataShenDing("RongHeConValue"));
	SelfShenDing_ZongTiLi:SetText(strText);

	--t±ng th¬ lñc Tips
	
	local strTipText = string.format("#YÐan m¡t: +%s#rkim ðan hi®u lñc: +%s",DataPool:GetDataShenDing("LIANDANLUCONVALUE")+DataPool:GetDataShenDing("RongHeConValue")-DataPool:GetDataShenDing("RongHeConValue"), DataPool:GetDataShenDing("RongHeConValue") );
	SelfShenDing_ZongTiLi:SetToolTip( strTipText );
    
	--dung hþp Tips

	if DataPool:GetDataShenDing("MaxJinDanRongHeCount") > 0 then
		SelfShenDing_Btn_RongHe_Text:SetToolTip( "#{XLDL_140606_65}" );
	else
		SelfShenDing_Btn_RongHe_Text:SetToolTip( "#{XLDL_140606_55}" );
	end

	--dung hþp s¯ li®u
	local strRongHeText = string.format("#cfff263Dung hþp Ki«n Nguyên Kim Ðan: %s/%s",DataPool:GetDataShenDing("JinDanRongHeCount"), 10);
	SelfShenDing_Btn_RongHe_Text:SetText(strRongHeText);

	--dung hþp hi®u lñc
	local strRongHeEffText = string.format("#cfff263Hi®u lñc Kim Ðan ðã dung hþp: +%s", DataPool:GetDataShenDing("RongHeConValue") );
	SelfShenDing_Btn_RongHe_Text2:SetText( strRongHeEffText );

end

--ð±i m¾i thuµc tính công dung hþp s¯ li®u
function SelfShenDing_UpdateAttackRongHeData()

	local nRongHeAttackValue = DataPool:GetDataShenDing("Attack_JinDanCount") * g_AttackJinDanEffect;

	--dung hþp Tips
	if DataPool:GetDataShenDing("Attack_MaxJinDanCount") > 0 then
		SelfShenDing2_Btn_RongHe_Text:SetToolTip( "#{XLDL_140606_161}" );
	else
		SelfShenDing2_Btn_RongHe_Text:SetToolTip( "#{XLDL_140606_160}" );
	end

	--dung hþp s¯ li®u
	local strRongHeText = string.format("#cfff263Dung hþp Khôn Võ Kim Ðan: %s/%s",DataPool:GetDataShenDing("Attack_JinDanCount"), 10);
	SelfShenDing2_Btn_RongHe_Text:SetText(strRongHeText);

	--dung hþp hi®u lñc
	local strRongHeEffText = string.format("#cfff263Hi®u lñc Kim Ðan: +%s", nRongHeAttackValue );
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

	local nLevel, nPos = SelfShenDing_CalcChengDanLevelAndPosByCount( DataPool:GetDataShenDing("LianDanCount") );
	local nNextLevel, nNextPos = SelfShenDing_CalcChengDanLevelAndPosByCount( DataPool:GetDataShenDing("LianDanCount")+1 );

	local strToolTip = "";
	for lvl=1, 9 do	--??
		for count=1, g_ChengDanParam[lvl].MaxCount do
			--ðã có dßþc ðan kh±ng ki®n bi¬u hi®n
			if lvl < nLevel or
				(lvl == nLevel and count <= nPos) then
				g_DanYaoCtrl[lvl].Index[count].ctrl:SetProperty( "BackImage", "set:SMWD_Icon image:SMWD_Icon_"..lvl )
				g_DanYaoCtrl[lvl].Index[count].Hover:Hide();
				strToolTip = string.format("#YNên ðan m¡t ðã ngßng ðan hoàn thành, nh§n ðßþc th¬ lñc +%s",g_ChengDanParam[lvl].ConEffect)
				g_DanYaoCtrl[lvl].Index[count].ctrl:SetToolTip(strToolTip);
			end

			--mu¯n ch÷n trung cái kia
			if (lvl==nNextLevel and count ==nNextPos ) then
				g_DanYaoCtrl[lvl].Index[count].ctrl:SetProperty( "BackImage", "set:SMWD_1 image:SMWD_BK" )
				g_DanYaoCtrl[lvl].Index[count].Hover:Show();
				strToolTip = string.format("#YNên ðan m¡t chßa ngßng ðan, ðan dßþc ngßng tø thành sau th¬ lñc +%s",g_ChengDanParam[lvl].ConEffect)
				g_DanYaoCtrl[lvl].Index[count].Hover:SetToolTip(strToolTip);
			end

			--không có dßþc ðan kh±ng ki®n bi¬u hi®n (tips)
			if (lvl==nNextLevel and count >nNextPos ) or (lvl > nNextLevel and nNextLevel>0) then
				g_DanYaoCtrl[lvl].Index[count].ctrl:SetProperty( "BackImage", "set:SMWD_1 image:SMWD_BK" )
				g_DanYaoCtrl[lvl].Index[count].Hover:Hide();
				strToolTip = string.format("#YNên ðan m¡t chßa ngßng ðan, ðan dßþc ngßng tø thành sau th¬ lñc +%s",g_ChengDanParam[lvl].ConEffect)
				g_DanYaoCtrl[lvl].Index[count].ctrl:SetToolTip(strToolTip);
			end

		end
	end

	--c¥n dßþc tr¥n s±
	if DataPool:GetDataShenDing("LianDanCount") >= 45 then
		SelfShenDing_XuYaoYaoChen_Text:SetText( "#{XLDL_140606_70}" );
	else
		local strYCText = string.format("#cfff263C¥n Dßþc Tr¥n: %s",g_ChengDanParam[nNextLevel].NingLianValue)
		SelfShenDing_XuYaoYaoChen_Text:SetText( strYCText );
	end

end

--bi¬u hi®n ðan dßþc kh±ng ki®n
function SelfShenDing_UpdateDanYaoCtrl( DanYaoCount, DanYaoCtrl )

	local strToolTip = "";

	for cnt=1, 45 do

		--ðã có ðan dßþc
		if cnt <= DanYaoCount then
			DanYaoCtrl[cnt].ctrl:SetProperty( "BackImage", DanYaoCtrl[cnt].Image );
			DanYaoCtrl[cnt].Hover:Hide();
			strToolTip = string.format("#YNên ðan m¡t ðã ngßng ðan hoàn thành, nh§n ðßþc Khôn võ ðªm: %s",DanYaoCtrl[cnt].ConEffect)
			DanYaoCtrl[cnt].ctrl:SetToolTip(strToolTip);

		else		--?????
			DanYaoCtrl[cnt].ctrl:SetProperty( "BackImage", "set:SMWD_1 image:SMWD_BK" );
			DanYaoCtrl[cnt].Hover:Hide();
			strToolTip = string.format("#YNên ðan m¡t chßa ngßng ðan, ðan dßþc ngßng tø thành sau Khôn võ ðªm +%s",DanYaoCtrl[cnt].ConEffect)
			DanYaoCtrl[cnt].ctrl:SetToolTip(strToolTip);

		end

	end

	--xØ lý lña ch÷n cái kia
	if DanYaoCount >= 0 and DanYaoCount < 45 then
		DanYaoCtrl[DanYaoCount+1].Hover:Show();
		strToolTip = string.format("#YNên ðan m¡t chßa ngßng ðan, ðan dßþc ngßng tø thành sau Khôn võ ðªm +%s",DanYaoCtrl[DanYaoCount+1].ConEffect)
		DanYaoCtrl[DanYaoCount+1].Hover:SetToolTip(strToolTip);
	end

end

function SelfShenDing_GetMaxNum(Num)
	if Num >= 15 and Num < 21 then
		return 1
	elseif Num >= 21 and Num < 28 then
		return 3
	elseif Num >= 28 and Num < 36 then
		return 5
	elseif Num >= 36 and Num < 45 then
		return 10
	else
        return 0
	end
end

--bi¬u hi®n th¬ lñc trang m£t
function SelfShenDing_OnUpdateShow()

	SelfShenDing_Frame_Part:Show();
	SelfShenDing2_Frame_Part:Hide();
	SelfShenDing_FenYe1:SetCheck(1)
	SelfShenDing_FenYe2:SetCheck(0)

	SelfShenDing_SetFlashState(0, 0);
	local strText = string.format("#cfff263Dßþc Tr¥n hi®n có: %s",DataPool:GetDataShenDing("YaoChenValue"))
	SelfShenDing_YaoChen:SetText( strText );
	SelfShenDing_UpdateDanYaoUI();
	SelfShenDing_UpdateRongHeData();
end

--bi¬u hi®n trß¾c m£t các thuµc tính công c§p ti«m nång ði¬m giá tr¸
function SelfShenDing_UpdateAttackPoints()

	--bi¬u hi®n tr¸ s¯
	SelfShenDing2_ShuXingGong_QianNeng_Text2:SetText( "#cfff263"..tostring(g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue) );

	SelfShenDing2_ShuXingGong_Bing_Text2:SetText( "#H"..tostring(g_AttackValue[1].DBValue + g_AttackValue[1].SettingValue) );
	SelfShenDing2_ShuXingGong_Huo_Text2:SetText( "#H"..tostring(g_AttackValue[2].DBValue + g_AttackValue[2].SettingValue) );
	SelfShenDing2_ShuXingGong_Xuan_Text2:SetText( "#H"..tostring(g_AttackValue[3].DBValue + g_AttackValue[3].SettingValue) );
	SelfShenDing2_ShuXingGong_Du_Text2:SetText( "#H"..tostring(g_AttackValue[4].DBValue + g_AttackValue[4].SettingValue) );

	--b¯n v¾i thêm giäm cái nút trÕng thái
	for idx=1, 4 do

		if g_AttackIFTPButtons[idx] == nil or
			g_AttackIFTPButtons[idx].AddBtn == nil or
			g_AttackIFTPButtons[idx].SubBtn == nil then
			continue;
		end

		--thêm cái nút
		if g_AttackValue[0].DBValue - g_AttackValue[0].SettingValue > 0 then	--?????
			g_AttackIFTPButtons[idx].AddBtn : Enable();
		else
			g_AttackIFTPButtons[idx].AddBtn : Disable();
		end

		--giäm cái nút
		if g_AttackValue[idx].SettingValue > 0 then
			g_AttackIFTPButtons[idx].SubBtn : Enable();
		else
			g_AttackIFTPButtons[idx].SubBtn : Disable();
		end
	end

	--xác ð¸nh cái nút
	if g_AttackValue[0].SettingValue == 0 then	--????
		SelfShenDing2_ShuXingGong_Accept : Disable();
	else
		SelfShenDing2_ShuXingGong_Accept : Enable();
	end

	--trùng trí cái nút
	if (g_AttackValue[1].DBValue + g_AttackValue[2].DBValue +
		g_AttackValue[3].DBValue + g_AttackValue[4].DBValue) > 0 then
		SelfShenDing2_ShuXingGong_Reset : Enable();
		SelfShenDing2_ShuXingGong_Reset_Tips : Hide();
	else
		SelfShenDing2_ShuXingGong_Reset : Disable();
		SelfShenDing2_ShuXingGong_Reset_Tips : Show();
	end

end

--bi¬u hi®n thuµc tính công trang m£t
function SelfShenDing_OnUpdateShow_Attack( IsSwitch )

	if IsSwitch == 1 then
		SelfShenDing_Frame_Part:Hide();
		SelfShenDing2_Frame_Part:Show();
		SelfShenDing_FenYe1:SetCheck(0)
		SelfShenDing_FenYe2:SetCheck(1)

		SelfShenDing_SetFlashState(0, 1);
	end

	SelfShenDing_UpdateDanYaoCtrl( DataPool:GetDataShenDing("Attack_DanYaoCount"), g_DanYaoAttack );

	--c¥n dßþc tr¥n s±
	if DataPool:GetDataShenDing("Attack_DanYaoCount") < 0 or DataPool:GetDataShenDing("Attack_DanYaoCount") >= 45 then
		SelfShenDing2_XuYaoYaoChen_Text:SetText( "#{XLDL_140606_70}" );
	else
		local strYCText = string.format("#cfff263C¥n Dßþc Tr¥n: %s",g_ChengDanParam[g_DanYaoAttack[DataPool:GetDataShenDing("Attack_DanYaoCount")+1].Level].NingLianValue)
		SelfShenDing2_XuYaoYaoChen_Text:SetText( strYCText );
	end

	--dung hþp m£t biên
	SelfShenDing_UpdateAttackRongHeData();

	--các hÕng thuµc tính c§p ti«m nång ði¬m
	g_AttackValue[0].DBValue = DataPool:GetDataShenDing("Attack_QianNengPoint")
	local nIce, nFire, nThunder, nPoison = DataPool:GetDataShenDing("Attack_IFTPValue")
	g_AttackValue[1].DBValue = nIce;
	g_AttackValue[2].DBValue = nFire;
	g_AttackValue[3].DBValue = nThunder;
	g_AttackValue[4].DBValue = nPoison;

	for idx=0, 4 do
		g_AttackValue[idx].SettingValue = 0;
	end

	SelfShenDing_UpdateAttackPoints();

	--gia tång m£t biên ti«m nång tr¸ s¯ bi¬u hi®n bµ ph§n thØ tiêu huy«n phù tips
	local nRongHeAttackValue = DataPool:GetDataShenDing("Attack_JinDanCount") * g_AttackJinDanEffect;

	local strToolTip = string.format( "#YÐan m¡t: +%s",(g_AttackValue[0].DBValue+nIce+nFire+nThunder+nPoison - nRongHeAttackValue) );
	local strToolTip2 = string.format( "#YÐã dung hþp kim ðan hi®u lñc: +%s", nRongHeAttackValue );
	SelfShenDing2_ShuXingGong_QianNeng_Text1:SetToolTip( strToolTip.."#r"..strToolTip2 );
	SelfShenDing2_ShuXingGong_QianNeng_Text2:SetToolTip( strToolTip.."#r"..strToolTip2 );
end

--ngßng luy®n
function SelfShenDing_NingLian()


	if DataPool:GetDataShenDing("LianDanCount") >= 45 then
		PushDebugMessage( "#{XLDL_140606_36}" );
		return
	end
	-- ki¬m tra ðo lß¶ng an toàn th¶i gian
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end
	--khoäng cách ti«n mµt l¥n ngßng luy®n hay không l¾n h½n tß½ng ðß½ng 0. 5 giây (nên 0. 5 giây Vi Th¥n Mµc Vß½ng Ðïnh ngßng luy®n quá trình ðµng bÑc tranh th¶i gian chi«u dài)  XLDL_140606_34
	if g_bFlasgTimer > 0 then
		PushDebugMessage( "#{XLDL_140606_34}" );
		return
	end
	SelfShenDing_SetFlashState(1, 0);
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnConNingLian");
		Set_XSCRIPT_ScriptID(901000);
		Set_XSCRIPT_ParamCount(0);
	Send_XSCRIPT();
end

--thuµc tính công ngßng luy®n
function SelfShenDing2_NingLian()
	if DataPool:GetDataShenDing("Attack_DanYaoCount") >= 45 then
		PushDebugMessage( "#{XLDL_140606_36}" );
		return
	end
	-- ki¬m tra ðo lß¶ng an toàn th¶i gian
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	--khoäng cách ti«n mµt l¥n ngßng luy®n hay không l¾n h½n tß½ng ðß½ng 0. 5 giây (nên 0. 5 giây Vi Th¥n Mµc Vß½ng Ðïnh ngßng luy®n quá trình ðµng bÑc tranh th¶i gian chi«u dài)  XLDL_140606_34
	if g_bFlasgTimer > 0 then
		PushDebugMessage( "#{XLDL_140606_34}" );
		return
	end

	SelfShenDing_SetFlashState(1, 1);
	
	--b¡t ð¥u ngßng luy®n
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnAttrNingLian");
		Set_XSCRIPT_ScriptID(901000);
		Set_XSCRIPT_ParamCount(0);
	Send_XSCRIPT();
		
end

--dung hþp
function SelfShenDing_RongHe()

	-- ki¬m tra ðo lß¶ng an toàn th¶i gian
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	--b¡t ð¥u dung hþp
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("ComposeQYJD");
		Set_XSCRIPT_ScriptID(901000);
		Set_XSCRIPT_ParamCount(0);
	Send_XSCRIPT();
end

--thuµc tính công dung hþp
function SelfShenDing2_RongHe()

	-- ki¬m tra ðo lß¶ng an toàn th¶i gian
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	--b¡t ð¥u dung hþp
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("ComposeKWJD");
		Set_XSCRIPT_ScriptID(901000);
		Set_XSCRIPT_ParamCount(0);
	Send_XSCRIPT();
end

--xem xét trþ giúp
function SelfShenDing_BangZhu()
	PushEvent("UI_COMMAND",201406073)
    --OpenYBShopReference("#{XLDL_140606_33}")
end

--phân trang
function SelfShenDing_ChangeTabIndex( page )

	if page == 0 then
		SelfShenDing_OnUpdateShow();
	elseif page == 1 then
		SelfShenDing_OnUpdateShow_Attack( 1 );
	end

end

--thuµc tính công xác ð¸nh sñ ki®n
function SelfShenDing2_Accept_Click()

	-- ki¬m tra ðo lß¶ng an toàn th¶i gian
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	--ti«m nång ði¬m hay không phân ph¯i
	if g_AttackValue[0].SettingValue <= 0 then
		PushDebugMessage("#{XLDL_140606_102}")
		return
	end
    
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnAttrPointAccept");
		Set_XSCRIPT_ScriptID(901000);
		Set_XSCRIPT_Parameter(0, tonumber(g_AttackValue[1].DBValue + g_AttackValue[1].SettingValue) )
		Set_XSCRIPT_Parameter(1, tonumber(g_AttackValue[2].DBValue + g_AttackValue[2].SettingValue) )
		Set_XSCRIPT_Parameter(2, tonumber(g_AttackValue[3].DBValue + g_AttackValue[3].SettingValue) )
		Set_XSCRIPT_Parameter(3, tonumber(g_AttackValue[4].DBValue + g_AttackValue[4].SettingValue) )
		Set_XSCRIPT_ParamCount(4);
	Send_XSCRIPT();
	
end

--thuµc tính công trùng trí sñ ki®n
function SelfShenDing2_Reset_Click()

	--ti«m nång ði¬m hay không phân ph¯i
	if (g_AttackValue[1].DBValue+g_AttackValue[2].DBValue+g_AttackValue[3].DBValue+g_AttackValue[4].DBValue) <= 0 then
		PushDebugMessage("#{XLDL_140606_103}")
		return
	end

	-- ki¬m tra ðo lß¶ng an toàn th¶i gian
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnAttrPointReset");
		Set_XSCRIPT_ScriptID(901000);
		Set_XSCRIPT_ParamCount(0);
	Send_XSCRIPT();
end

--thuµc tính công thêm giäm ði¬m  MouseLeave & MouseEnter: Indexthü giá tr¸ (1~8)
function SelfShenDing2_AutoClick_Clear( index )

	local id = tonumber(index)
	if (id == g_AutoClick_BtnFlag) then
		g_AutoClick_BtnFlag = -1
	end

end

--thuµc tính công thêm giäm ði¬m  Clicked: Indexthü giá tr¸ (1~8)
function SelfShenDing2_AutoClick_LButtonUp( index )
	local id = tonumber( index )
	SelfShenDing2_AutoClick_Clear( index )
	if g_AutoClick_FunList[id] ~= nil then
		g_AutoClick_FunList[id]( 1 )
	end
end

--thuµc tính công thêm giäm ði¬m  MouseLButtonDown: Indexthü giá tr¸ (1~8)
function SelfShenDing2_AutoClick_SetTimer( index )

	local id = tonumber(index);
	g_AutoClick_Going = -1;
	g_AutoClick_BtnFlag = id;

end

--================================================
--tñ ðµng thêm giäm ði¬m hàm s¯ nhóm
function SelfShenDing_AutoClick_Timer()
	if (g_AutoClick_BtnFlag ~= -1) then
		-- l¥n ð¥u tiên LButtonsau träi qua Xcái Timerm¾i tính b¡t ð¥u, nói cách khác là  g_AutoClickTimer_Step * X th¶i ði¬m b¡t ð¥u tiªn hành tñ ðµng thêm, nhß v§y vì phòng ng×a v¯n yªu ði¬m ðánh mµt chút kªt quä ði¬m thi®t nhi«u hÕ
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

	--không có ti«m nång ði¬m khä thêm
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

	--không có ti«m nång ði¬m khä giäm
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
	--không có ti«m nång ði¬m khä thêm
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
	--không có ti«m nång ði¬m khä giäm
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
	--không có ti«m nång ði¬m khä thêm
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
	--không có ti«m nång ði¬m khä giäm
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
	--không có ti«m nång ði¬m khä thêm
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
	--không có ti«m nång ði¬m khä giäm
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
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function SelfShenDing_Frame_On_ResetPos()

	SelfShenDing_Frame : SetProperty("UnifiedXPosition", g_SelfShenDing_Frame_UnifiedXPosition);
	SelfShenDing_Frame : SetProperty("UnifiedYPosition", g_SelfShenDing_Frame_UnifiedYPosition);

end

function SelfShenDing_OnMoved()

end

function SelfShenDing_CloseFunction()
	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = -1
	KillTimer("SelfShenDing_AutoClick_Timer()")
	
	this:Hide();
end

--trang b¸
function SelfShenDing_SelfEquip_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);

	OpenEquip(1);
	SelfShenDing_CloseFunction();
end

--tß li®u
function SelfShenDing_SelfData_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("self");
	SelfShenDing_CloseFunction();
end

--trân thú
function SelfShenDing_Pet_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	TogglePetPage();
	SelfShenDing_CloseFunction();
end

--ðÑa con
function SelfShenDing_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		this:Hide()
	else
		PushDebugMessage("Chßa kích hoÕt ðÑa con")
	end
end

--võ h°n
function SelfShenDing_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
	this:Hide()
end

--tu luy®n
function SelfShenDing_Xiulian_Switch()
  local nLevel = Player:GetData("LEVEL")
	if(nLevel >= 70) then
		Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
		XiuLianPage()
		SelfShenDing_CloseFunction();
	else
		SelfShenDing_SetTabColor(9);
	  PushDebugMessage("#{XL_090707_62}")
	end
end

--bí t¸ch
function SelfShenDing_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

--chân nguyên
function SelfShenDing_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

--kinh mÕch
function SelfShenDing_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

--Th¥n Ðïnh
function SelfShenDing_ShenDing_Page_Switch()
end

--kÜ th×a
function SelfShenDing_Armor_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end

--m£t khác
function SelfShenDing_Other_Info_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);

	OtherInfoPage();
	SelfShenDing_CloseFunction();
end

--=======================================================
--ngßng ðan Flashkh¯ng chª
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

		--mu¯n ðem trÕng thái tr¸ li®u thành bình thß¶ng, c¥n Timer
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
	
end

function SelfShenDing_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetData("LEVEL") < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();
end

function SelfShenDing_OpenBaoJian()

	local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();

end

function SelfShenDing_Refresh_Page_Button( nLevel)


	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		SelfShenDing_ShenDing:Disable()
		SelfShenDing_ShenDing_tips:Show()
--		SelfShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		SelfShenDing_ShenDing:Enable()
		SelfShenDing_ShenDing_tips:Hide()
	end
	--võ h°n
--	if ( nLevel < 65 ) then
--		SelfShenDing_Wuhun:Disable()
--		SelfShenDing_Wuhun_tips:Show()
	--	SelfShenDing_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		SelfShenDing_Wuhun:Enable()
		SelfShenDing_Wuhun_tips:Hide()
--	end
	--tu luy®n
	if ( nLevel < 70 ) then
		SelfShenDing_Xiulian:Disable()
		SelfShenDing_Xiulian_tips:Show()
	--	SelfShenDing_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		SelfShenDing_Xiulian:Enable()
		SelfShenDing_Xiulian_tips:Hide()
	end
	
	--bí t¸ch
	if ( nLevel < 75 ) then
		SelfShenDing_Miji:Disable()
		SelfShenDing_Miji_tips:Show()
	--	SelfShenDing_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		SelfShenDing_Miji:Enable()
		SelfShenDing_Miji_tips:Hide()
	end
	--chân nguyên
	if ( nLevel < 80 ) then
		SelfShenDing_ZhenYuan:Disable()
		SelfShenDing_ZhenYuan_tips:Show()
	--	SelfShenDing_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		SelfShenDing_ZhenYuan:Enable()
		SelfShenDing_ZhenYuan_tips:Hide()
	end
	
	--kinh mÕch
	if ( nLevel < 90 ) then
		SelfShenDing_JingMai:Disable()
	--	SelfShenDing_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		SelfShenDing_JingMai:Enable()
		SelfShenDing_JingMai_tips:Hide()
	end

	--võ ý
	if nLevel >= 85 then
		SelfShenDing_WuYi:Enable()
		SelfShenDing_WuYi_tips:Hide()
	else
		SelfShenDing_WuYi:Disable()
		SelfShenDing_WuYi_tips:Show()
	end
	--chín tinh th¥n khí DIYkÛ nång
	if (nLevel >= 85) then
		SelfShenDing_ShenQi:Enable()
		SelfShenDing_ShenQi_tips:Hide()
	else
		SelfShenDing_ShenQi:Disable()
		SelfShenDing_ShenQi_tips:Show()
	end
	
	if ( nLevel < 85 ) then
		SelfShenDing_BaoJian:Disable()
		SelfShenDing_BaoJian_tips:Show()
	else
		SelfShenDing_BaoJian:Enable()
		SelfShenDing_BaoJian_tips:Hide()
	end
	
	--hi®p ¤n
	if ( nLevel < 85 ) then
		SelfShenDing_JueWei:Disable()
	--	SelfShenDing_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		SelfShenDing_JueWei:Enable()
		SelfShenDing_JueWei_tips:Hide()
	end
	SelfShenDing_RefreshWuYiTip()

end

function SelfShenDing_OpenWuYi()
	local nLevel =Player:GetData("LEVEL")
	if(nLevel < 85) then
		PushDebugMessage("Chßa m· ra võ ý h® th¯ng")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();	
end

function SelfShenDing_OnShown()
	--yuanbaoPay
	this:Show();
end

-- chín tinh th¥n khí DIYkÛ nång
function SelfShenDing_OpenShenQi()
    local nLevel =Player:GetData("LEVEL")
	if(nLevel < 85) then
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

function SelfShenDing_RefreshWuYiTip()

end
--TargetShenDing.lua
--build 2019-8-12 16: 47: 45  Tiêu Dao TØ
local g_TargetShenDing_Frame_UnifiedPosition = nil;

local g_DanYaoCtrl = {};

local g_ZongConValue=0;
local g_RongHeConValue=0;
local g_CurRongHeCount=0;
local g_MaxRongHeCount=0;
local g_nDanYaoCount=0;

local g_DanYaoAttack = {};

local g_ChengDanParam={
	[1] = { ConEffect=15,  MaxCount=1 },
	[2] = { ConEffect=17,  MaxCount=2 },
	[3] = { ConEffect=19, MaxCount=3 },
	[4] = { ConEffect=24, MaxCount=4 },
	[5] = { ConEffect=29, MaxCount=5 },
	[6] = { ConEffect=34, MaxCount=6 },
	[7] = { ConEffect=39, MaxCount=7 },
	[8] = { ConEffect=45, MaxCount=8 },
	[9] = { ConEffect=51, MaxCount=9 },
	};
	
function TargetShenDing_PreLoad()
	-- Tá Khai m£t biên
	this:RegisterEvent("UI_COMMAND");
	--r¶i ði trß¶ng cänh, tñ ðµng ðóng cØa
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function TargetShenDing_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_TargetShenDing_Frame_UnifiedPosition = TargetShenDing_Frame:GetProperty("UnifiedPosition")
		
	g_DanYaoCtrl[1] = { count=1, 
		Index = { 
			[1] = { ctrl = TargetShenDing_BK_1_Item1, Hover = TargetShenDing_BK_1_Item1_Hover }, 
			};
		};
	g_DanYaoCtrl[2] = { count=2, 
		Index = { 
			[1] = { ctrl = TargetShenDing_BK_2_Item1, Hover = TargetShenDing_BK_2_Item1_Hover }, 
			[2] = { ctrl = TargetShenDing_BK_2_Item2, Hover = TargetShenDing_BK_2_Item2_Hover }, 
			 };
		};
	g_DanYaoCtrl[3] = { count=3, 
		Index = { 
			[1] = { ctrl = TargetShenDing_BK_3_Item1, Hover = TargetShenDing_BK_3_Item1_Hover }, 
			[2] = { ctrl = TargetShenDing_BK_3_Item2, Hover = TargetShenDing_BK_3_Item2_Hover }, 
			[3] = { ctrl = TargetShenDing_BK_3_Item3, Hover = TargetShenDing_BK_3_Item3_Hover }, 
			};
		};
	g_DanYaoCtrl[4] = { count=4, 
		Index = { 
			[1] = { ctrl = TargetShenDing_BK_4_Item1, Hover = TargetShenDing_BK_4_Item1_Hover }, 
			[2] = { ctrl = TargetShenDing_BK_4_Item2, Hover = TargetShenDing_BK_4_Item2_Hover }, 
			[3] = { ctrl = TargetShenDing_BK_4_Item3, Hover = TargetShenDing_BK_4_Item3_Hover }, 
			[4] = { ctrl = TargetShenDing_BK_4_Item4, Hover = TargetShenDing_BK_4_Item4_Hover }, 
			};
		};
	g_DanYaoCtrl[5] = { count=5, 
		Index = { 
			[1] = { ctrl = TargetShenDing_BK_5_Item1, Hover = TargetShenDing_BK_5_Item1_Hover }, 
			[2] = { ctrl = TargetShenDing_BK_5_Item2, Hover = TargetShenDing_BK_5_Item2_Hover }, 
			[3] = { ctrl = TargetShenDing_BK_5_Item3, Hover = TargetShenDing_BK_5_Item3_Hover }, 
			[4] = { ctrl = TargetShenDing_BK_5_Item4, Hover = TargetShenDing_BK_5_Item4_Hover }, 
			[5] = { ctrl = TargetShenDing_BK_5_Item5, Hover = TargetShenDing_BK_5_Item5_Hover }, 
			};
		};
	g_DanYaoCtrl[6] = { count=6, 
		Index = { 
			[1] = { ctrl = TargetShenDing_BK_6_Item1, Hover = TargetShenDing_BK_6_Item1_Hover }, 
			[2] = { ctrl = TargetShenDing_BK_6_Item2, Hover = TargetShenDing_BK_6_Item2_Hover }, 
			[3] = { ctrl = TargetShenDing_BK_6_Item3, Hover = TargetShenDing_BK_6_Item3_Hover }, 
			[4] = { ctrl = TargetShenDing_BK_6_Item4, Hover = TargetShenDing_BK_6_Item4_Hover }, 
			[5] = { ctrl = TargetShenDing_BK_6_Item5, Hover = TargetShenDing_BK_6_Item5_Hover }, 
			[6] = { ctrl = TargetShenDing_BK_6_Item6, Hover = TargetShenDing_BK_6_Item6_Hover }, 
			};
		};
	g_DanYaoCtrl[7] = { count=7, 
		Index = { 
			[1] = { ctrl = TargetShenDing_BK_7_Item1, Hover = TargetShenDing_BK_7_Item1_Hover }, 
			[2] = { ctrl = TargetShenDing_BK_7_Item2, Hover = TargetShenDing_BK_7_Item2_Hover }, 
			[3] = { ctrl = TargetShenDing_BK_7_Item3, Hover = TargetShenDing_BK_7_Item3_Hover }, 
			[4] = { ctrl = TargetShenDing_BK_7_Item4, Hover = TargetShenDing_BK_7_Item4_Hover }, 
			[5] = { ctrl = TargetShenDing_BK_7_Item5, Hover = TargetShenDing_BK_7_Item5_Hover }, 
			[6] = { ctrl = TargetShenDing_BK_7_Item6, Hover = TargetShenDing_BK_7_Item6_Hover }, 
			[7] = { ctrl = TargetShenDing_BK_7_Item7, Hover = TargetShenDing_BK_7_Item7_Hover }, 
			};
		};
	g_DanYaoCtrl[8] = { count=8, 
		Index = { 
			[1] = { ctrl = TargetShenDing_BK_8_Item1, Hover = TargetShenDing_BK_8_Item1_Hover }, 
			[2] = { ctrl = TargetShenDing_BK_8_Item2, Hover = TargetShenDing_BK_8_Item2_Hover }, 
			[3] = { ctrl = TargetShenDing_BK_8_Item3, Hover = TargetShenDing_BK_8_Item3_Hover }, 
			[4] = { ctrl = TargetShenDing_BK_8_Item4, Hover = TargetShenDing_BK_8_Item4_Hover }, 
			[5] = { ctrl = TargetShenDing_BK_8_Item5, Hover = TargetShenDing_BK_8_Item5_Hover }, 
			[6] = { ctrl = TargetShenDing_BK_8_Item6, Hover = TargetShenDing_BK_8_Item6_Hover }, 
			[7] = { ctrl = TargetShenDing_BK_8_Item7, Hover = TargetShenDing_BK_8_Item7_Hover }, 
			[8] = { ctrl = TargetShenDing_BK_8_Item8, Hover = TargetShenDing_BK_8_Item8_Hover }, 
			};
		};
	g_DanYaoCtrl[9] = { count=9, 
		Index = { 
			[1] = { ctrl = TargetShenDing_BK_9_Item1, Hover = TargetShenDing_BK_9_Item1_Hover }, 
			[2] = { ctrl = TargetShenDing_BK_9_Item2, Hover = TargetShenDing_BK_9_Item2_Hover }, 
			[3] = { ctrl = TargetShenDing_BK_9_Item3, Hover = TargetShenDing_BK_9_Item3_Hover }, 
			[4] = { ctrl = TargetShenDing_BK_9_Item4, Hover = TargetShenDing_BK_9_Item4_Hover }, 
			[5] = { ctrl = TargetShenDing_BK_9_Item5, Hover = TargetShenDing_BK_9_Item5_Hover }, 
			[6] = { ctrl = TargetShenDing_BK_9_Item6, Hover = TargetShenDing_BK_9_Item6_Hover }, 
			[7] = { ctrl = TargetShenDing_BK_9_Item7, Hover = TargetShenDing_BK_9_Item7_Hover }, 
			[8] = { ctrl = TargetShenDing_BK_9_Item8, Hover = TargetShenDing_BK_9_Item8_Hover }, 
			[9] = { ctrl = TargetShenDing_BK_9_Item9, Hover = TargetShenDing_BK_9_Item9_Hover }, 
			};
		};
		
		--thuµc tính công kh±ng ki®n	
	g_DanYaoAttack[1] = { ctrl=TargetShenDing2_BK_1_Item1, Hover=TargetShenDing2_BK_1_Item1_Hover, Level=1, Count=1, ConEffect=10, Image="set:SMWD_Icon image:SMWD_Icon_1"};
	
	g_DanYaoAttack[2] = { ctrl=TargetShenDing2_BK_2_Item1, Hover=TargetShenDing2_BK_2_Item1_Hover, Level=2, Count=1, ConEffect=14, Image="set:SMWD_Icon image:SMWD_Icon_2"};
	g_DanYaoAttack[3] = { ctrl=TargetShenDing2_BK_2_Item2, Hover=TargetShenDing2_BK_2_Item2_Hover, Level=2, Count=2, ConEffect=14, Image="set:SMWD_Icon image:SMWD_Icon_2"};
	
	g_DanYaoAttack[4] = { ctrl=TargetShenDing2_BK_3_Item1, Hover=TargetShenDing2_BK_3_Item1_Hover, Level=3, Count=1, ConEffect=18, Image="set:SMWD_Icon image:SMWD_Icon_3"};
	g_DanYaoAttack[5] = { ctrl=TargetShenDing2_BK_3_Item2, Hover=TargetShenDing2_BK_3_Item2_Hover, Level=3, Count=2, ConEffect=18, Image="set:SMWD_Icon image:SMWD_Icon_3"};
	g_DanYaoAttack[6] = { ctrl=TargetShenDing2_BK_3_Item3, Hover=TargetShenDing2_BK_3_Item3_Hover, Level=3, Count=3, ConEffect=18, Image="set:SMWD_Icon image:SMWD_Icon_3"};
	
	g_DanYaoAttack[7] = { ctrl=TargetShenDing2_BK_4_Item1, Hover=TargetShenDing2_BK_4_Item1_Hover, Level=4, Count=1, ConEffect=22, Image="set:SMWD_Icon image:SMWD_Icon_4"};
	g_DanYaoAttack[8] = { ctrl=TargetShenDing2_BK_4_Item2, Hover=TargetShenDing2_BK_4_Item2_Hover, Level=4, Count=2, ConEffect=22, Image="set:SMWD_Icon image:SMWD_Icon_4"};
	g_DanYaoAttack[9] = { ctrl=TargetShenDing2_BK_4_Item3, Hover=TargetShenDing2_BK_4_Item3_Hover, Level=4, Count=3, ConEffect=22, Image="set:SMWD_Icon image:SMWD_Icon_4"};
	g_DanYaoAttack[10] = { ctrl=TargetShenDing2_BK_4_Item4, Hover=TargetShenDing2_BK_4_Item4_Hover, Level=4, Count=4, ConEffect=22, Image="set:SMWD_Icon image:SMWD_Icon_4"};
	
	g_DanYaoAttack[11] = { ctrl=TargetShenDing2_BK_5_Item1, Hover=TargetShenDing2_BK_5_Item1_Hover, Level=5, Count=1, ConEffect=26, Image="set:SMWD_Icon image:SMWD_Icon_5"};
	g_DanYaoAttack[12] = { ctrl=TargetShenDing2_BK_5_Item2, Hover=TargetShenDing2_BK_5_Item2_Hover, Level=5, Count=2, ConEffect=26, Image="set:SMWD_Icon image:SMWD_Icon_5"};
	g_DanYaoAttack[13] = { ctrl=TargetShenDing2_BK_5_Item3, Hover=TargetShenDing2_BK_5_Item3_Hover, Level=5, Count=3, ConEffect=26, Image="set:SMWD_Icon image:SMWD_Icon_5"};
	g_DanYaoAttack[14] = { ctrl=TargetShenDing2_BK_5_Item4, Hover=TargetShenDing2_BK_5_Item4_Hover, Level=5, Count=4, ConEffect=26, Image="set:SMWD_Icon image:SMWD_Icon_5"};
	g_DanYaoAttack[15] = { ctrl=TargetShenDing2_BK_5_Item5, Hover=TargetShenDing2_BK_5_Item5_Hover, Level=5, Count=5, ConEffect=26, Image="set:SMWD_Icon image:SMWD_Icon_5"};
	
	g_DanYaoAttack[16] = { ctrl=TargetShenDing2_BK_6_Item1, Hover=TargetShenDing2_BK_6_Item1_Hover, Level=6, Count=1, ConEffect=31, Image="set:SMWD_Icon image:SMWD_Icon_6"};
	g_DanYaoAttack[17] = { ctrl=TargetShenDing2_BK_6_Item2, Hover=TargetShenDing2_BK_6_Item2_Hover, Level=6, Count=2, ConEffect=31, Image="set:SMWD_Icon image:SMWD_Icon_6"};
	g_DanYaoAttack[18] = { ctrl=TargetShenDing2_BK_6_Item3, Hover=TargetShenDing2_BK_6_Item3_Hover, Level=6, Count=3, ConEffect=31, Image="set:SMWD_Icon image:SMWD_Icon_6"};
	g_DanYaoAttack[19] = { ctrl=TargetShenDing2_BK_6_Item4, Hover=TargetShenDing2_BK_6_Item4_Hover, Level=6, Count=4, ConEffect=31, Image="set:SMWD_Icon image:SMWD_Icon_6"};
	g_DanYaoAttack[20] = { ctrl=TargetShenDing2_BK_6_Item5, Hover=TargetShenDing2_BK_6_Item5_Hover, Level=6, Count=5, ConEffect=31, Image="set:SMWD_Icon image:SMWD_Icon_6"};
	g_DanYaoAttack[21] = { ctrl=TargetShenDing2_BK_6_Item6, Hover=TargetShenDing2_BK_6_Item6_Hover, Level=6, Count=6, ConEffect=31, Image="set:SMWD_Icon image:SMWD_Icon_6"};
	
	g_DanYaoAttack[22] = { ctrl=TargetShenDing2_BK_7_Item1, Hover=TargetShenDing2_BK_7_Item1_Hover, Level=7, Count=1, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	g_DanYaoAttack[23] = { ctrl=TargetShenDing2_BK_7_Item2, Hover=TargetShenDing2_BK_7_Item2_Hover, Level=7, Count=2, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	g_DanYaoAttack[24] = { ctrl=TargetShenDing2_BK_7_Item3, Hover=TargetShenDing2_BK_7_Item3_Hover, Level=7, Count=3, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	g_DanYaoAttack[25] = { ctrl=TargetShenDing2_BK_7_Item4, Hover=TargetShenDing2_BK_7_Item4_Hover, Level=7, Count=4, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	g_DanYaoAttack[26] = { ctrl=TargetShenDing2_BK_7_Item5, Hover=TargetShenDing2_BK_7_Item5_Hover, Level=7, Count=5, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	g_DanYaoAttack[27] = { ctrl=TargetShenDing2_BK_7_Item6, Hover=TargetShenDing2_BK_7_Item6_Hover, Level=7, Count=6, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	g_DanYaoAttack[28] = { ctrl=TargetShenDing2_BK_7_Item7, Hover=TargetShenDing2_BK_7_Item7_Hover, Level=7, Count=7, ConEffect=36, Image="set:SMWD_Icon image:SMWD_Icon_7"};
	
	g_DanYaoAttack[29] = { ctrl=TargetShenDing2_BK_8_Item1, Hover=TargetShenDing2_BK_8_Item1_Hover, Level=8, Count=1, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[30] = { ctrl=TargetShenDing2_BK_8_Item2, Hover=TargetShenDing2_BK_8_Item2_Hover, Level=8, Count=2, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[31] = { ctrl=TargetShenDing2_BK_8_Item3, Hover=TargetShenDing2_BK_8_Item3_Hover, Level=8, Count=3, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[32] = { ctrl=TargetShenDing2_BK_8_Item4, Hover=TargetShenDing2_BK_8_Item4_Hover, Level=8, Count=4, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[33] = { ctrl=TargetShenDing2_BK_8_Item5, Hover=TargetShenDing2_BK_8_Item5_Hover, Level=8, Count=5, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[34] = { ctrl=TargetShenDing2_BK_8_Item6, Hover=TargetShenDing2_BK_8_Item6_Hover, Level=8, Count=6, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[35] = { ctrl=TargetShenDing2_BK_8_Item7, Hover=TargetShenDing2_BK_8_Item7_Hover, Level=8, Count=7, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	g_DanYaoAttack[36] = { ctrl=TargetShenDing2_BK_8_Item8, Hover=TargetShenDing2_BK_8_Item8_Hover, Level=8, Count=8, ConEffect=41, Image="set:SMWD_Icon image:SMWD_Icon_8"};
	
	g_DanYaoAttack[37] = { ctrl=TargetShenDing2_BK_9_Item1, Hover=TargetShenDing2_BK_9_Item1_Hover, Level=9, Count=1, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[38] = { ctrl=TargetShenDing2_BK_9_Item2, Hover=TargetShenDing2_BK_9_Item2_Hover, Level=9, Count=2, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[39] = { ctrl=TargetShenDing2_BK_9_Item3, Hover=TargetShenDing2_BK_9_Item3_Hover, Level=9, Count=3, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[40] = { ctrl=TargetShenDing2_BK_9_Item4, Hover=TargetShenDing2_BK_9_Item4_Hover, Level=9, Count=4, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[41] = { ctrl=TargetShenDing2_BK_9_Item5, Hover=TargetShenDing2_BK_9_Item5_Hover, Level=9, Count=5, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[42] = { ctrl=TargetShenDing2_BK_9_Item6, Hover=TargetShenDing2_BK_9_Item6_Hover, Level=9, Count=6, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[43] = { ctrl=TargetShenDing2_BK_9_Item7, Hover=TargetShenDing2_BK_9_Item7_Hover, Level=9, Count=7, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[44] = { ctrl=TargetShenDing2_BK_9_Item8, Hover=TargetShenDing2_BK_9_Item8_Hover, Level=9, Count=8, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	g_DanYaoAttack[45] = { ctrl=TargetShenDing2_BK_9_Item9, Hover=TargetShenDing2_BK_9_Item9_Hover, Level=9, Count=9, ConEffect=46, Image="set:SMWD_Icon image:SMWD_Icon_9"};
	
end

-- OnEvent
function TargetShenDing_OnEvent(event)

	--bi¬u hi®n m£t biên
	if ( event == "UI_COMMAND" and arg0 == "1000000086" ) then		
		if(this:IsVisible()) then
			this:Hide();
			return;
		end
		
--		local obj_id = CachedTarget:GetData("NPCID", 1)
--		if (type(obj_id) ~="number") then
--			PushDebugMessage ("#{JSCK_90507_1}")				-- khoäng cách nên ngß¶i ch½i quá xa, không th¬ xem xét tß li®u.
--			return
--		end
--		this:CareObject(obj_id , 1, "TargetShenDing")
--		
		--ð±i m¾i s¯ li®u
		TargetShenDing_OnUpdateShow();
		TargetShenDing_SetTabColor(8);
		local OtherUnionPos = Variable:GetVariable("OtherUnionPos");
	    if(OtherUnionPos ~= nil) then
		    TargetShenDing_Frame:SetProperty("UnifiedPosition", OtherUnionPos);
    	end
		this:Show();
	end
	
	if( event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide();
		return;
	end
	
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		TargetShenDing_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		TargetShenDing_ResetPos()
	end

	return;

end

function TargetShenDing_CalcChengDanLevelAndPosByCount( nDanYaoCount )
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

function TargetShenDing_UpdateDanYaoUI()

	local nLevel, nPos = TargetShenDing_CalcChengDanLevelAndPosByCount( DataPool:GetTargetShenDing("LianDanCount") );
	local nNextLevel, nNextPos = TargetShenDing_CalcChengDanLevelAndPosByCount( DataPool:GetTargetShenDing("LianDanCount")+1 );
	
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
			
end

--bi¬u hi®n th¬ lñc m£t biên
function TargetShenDing_OnUpdateShow()
	--bi¬u hi®n &che d¤u
	TargetShenDing_Frame_Part:Show();
	TargetShenDing2_Frame_Part:Hide();
	TargetShenDing_FenYe1:SetCheck(1);
	TargetShenDing_FenYe2:SetCheck(0);
		
	local strText = string.format("#cfff263T±ng th¬ lñc: +%s(#H+%s#cfff263)",DataPool:GetTargetShenDing("LIANDANLUCONVALUE")+DataPool:GetTargetShenDing("RongHeConValue"),DataPool:GetTargetShenDing("RongHeConValue"));
	TargetShenDing_ZongTiLi:SetText(strText);
		
	local strTipText = string.format("#YÐan m¡t: +%s#rkim ðan hi®u lñc: +%s",DataPool:GetTargetShenDing("LIANDANLUCONVALUE")+DataPool:GetTargetShenDing("RongHeConValue")-DataPool:GetTargetShenDing("RongHeConValue"), DataPool:GetTargetShenDing("RongHeConValue") );
	TargetShenDing_ZongTiLi:SetToolTip( strTipText );
	
	TargetShenDing_UpdateDanYaoUI();
end

--bi¬u hi®n thuµc tính công trang m£t
function TargetShenDing_OnUpdateShow_Attack()
	--bi¬u hi®n &che d¤u
	TargetShenDing_Frame_Part:Hide();
	TargetShenDing2_Frame_Part:Show();
	TargetShenDing_FenYe1:SetCheck(0);
	TargetShenDing_FenYe2:SetCheck(1);
		
	TargetShenDing_UpdateDanYaoCtrl( DataPool:GetTargetShenDing("Attack_DanYaoCount"), g_DanYaoAttack );
	
	--các thuµc tính giá tr¸
	local nIce, nFire, nThunder, nPoison = DataPool:GetTargetShenDing("Attack_IFTPValue")
	TargetShenDing2_ShuXingGong_Bing_Text2:SetText( "#H"..tostring(nIce));
	TargetShenDing2_ShuXingGong_Huo_Text2:SetText( "#H"..tostring(nFire));
	TargetShenDing2_ShuXingGong_Xuan_Text2:SetText( "#H"..tostring(nThunder));
	TargetShenDing2_ShuXingGong_Du_Text2:SetText( "#H"..tostring(nPoison));
	
end

--bi¬u hi®n ðan dßþc kh±ng ki®n
function TargetShenDing_UpdateDanYaoCtrl( DanYaoCount, DanYaoCtrl )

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
		strToolTip = string.format("#YNên ðan m¡t chßa ngßng ðan, ðan dßþc ngßng tø thành sau Khôn võ ðªm +%s", DanYaoCtrl[DanYaoCount+1].ConEffect)
		DanYaoCtrl[DanYaoCount+1].Hover:SetToolTip(strToolTip);
	end
	
end

function TargetShenDing_ResetPos()
	TargetShenDing_Frame:SetProperty("UnifiedPosition",g_TargetShenDing_Frame_UnifiedPosition)
end

function TargetShenDing_OnMoved()
end

function TargetShenDing_CloseFunction()
	this:Hide();
end

--xem xét trþ giúp
function TargetShenDing_BangZhu()
	PushEvent("UI_COMMAND",201406073)
end

--phân trang
function TargetShenDing_ChangeTabIndex( page )
	if page == 0 then
		TargetShenDing_OnUpdateShow();
	elseif page == 1 then
		TargetShenDing_OnUpdateShow_Attack();
	end
end

--trang b¸
function TargetShenDing_SelfEquip_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201810071)
	TargetShenDing_CloseFunction()
end

--tß li®u
function TargetShenDing_SelfData_Switch()
	Variable:SetVariable("OtherUnionPos", TargetShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("other")
	TargetShenDing_CloseFunction()
end

--trân thú
function TargetShenDing_Pet_Switch()
	Variable:SetVariable("OtherUnionPos", TargetShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPetFrame("other");
	TargetShenDing_CloseFunction()
end
--ðÑa con
function TargetShenDing_Infant_Switch() 
	PushEvent("UI_COMMAND",89014543)
	this:Hide()
end 
--võ h°n
function TargetShenDing_Wuhun_Switch()
	Variable:SetVariable("OtherUnionPos", TargetShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenOtherWuhun();
	this:Hide()
end

--bí t¸ch
function TargetShenDing_Miji_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201304023)
	this:Hide()
end

--chân nguyên
function TargetShenDing_ZhenYuan_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",1000000092)
	this:Hide()
end

--kinh mÕch
function TargetShenDing_JingMai_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019012102)
	this:Hide()
end

--hi®p ¤n
function TargetShenDing_JueWei_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022031381);
	this:Hide()
end

--Th¥n Ðïnh
function TargetShenDing_ShenDing_Page_Switch()
end

--kÜ th×a
function TargetShenDing_OtherArmor_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetShenDing_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110901)
	this:Hide()
end

--===============================================
-- SetTabColor
--===============================================
function TargetShenDing_SetTabColor(idx)
--	if(idx == nil or idx < 0 or idx > 9) then
--		return;
--	end
--
--
--	local i = 0;
--	local selColor = "#Y";
--	local noselColor = "";
--	local tab = {
--								[0] = TargetShenDing_SelfEquip,
--								TargetShenDing_SelfData,
--								TargetShenDing_Pet,
--								TargetShenDing_Infant,
--								TargetShenDing_Wuhun,
--								TargetShenDing_Miji,
--								TargetShenDing_ZhenYuan,
--								TargetShenDing_JingMai,
--								TargetShenDing_ShenDing,
--								TargetShenDing_JueWei,
--								TargetShenDing_Ride,
--							};
--
--	while i < 11 do
--		if(i == idx) then
--			tab[i]:SetCheck(1);
--		else
--			tab[i]:SetCheck(0);
--		end
--		i = i + 1;
--	end
end

function TargetShenDing_OpenBaoJian()
	Variable:SetVariable("OtherUnionPos", TargetShenDing_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",1000000083)
	this:Hide()
end

function TargetShenDing_OpenWuYi()
	Variable:SetVariable("OtherUnionPos", TargetShenDing_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019012005)
	this:Hide()
end

function TargetShenDing_OpenShenQi()
	Variable:SetVariable("OtherUnionPos", TargetShenDing_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI_Target")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_Parameter(0,GetTargetMenuGUID())
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
	this:Hide()
end


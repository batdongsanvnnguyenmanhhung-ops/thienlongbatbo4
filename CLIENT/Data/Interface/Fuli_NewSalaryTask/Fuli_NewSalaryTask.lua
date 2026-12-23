
--- ti«n lß½ng nhi®m vø cäi tÕo lúc sau Tân m£t biên
--- Author: David Gao 2012.05.17

local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;

local g_Fuli_NewSalaryTask_ObjCared = -1
local g_Fuli_NewSalaryTask_MAX_OBJ_DISTANCE = 3.0
local g_changeUI = 0

local g_Fuli_NewSalaryTask_ImageList  = {}        --- ??????
local g_Fuli_NewSalaryTask_ButtonList = {}        --- ToolTips
local g_Fuli_NewSalaryTask_NameList   = {}        --- ????
local g_Fuli_NewSalaryTask_ProgList   = {}        --- ??????

local g_Fuli_NewSalaryTask_Value_Count = 100000000  --- ????MD1???

local CreateDate = 904691712			-- 2013?08?22?08:00:00
local nCharCreateDate = 0;
local g_bIsNewServerGiftsForLevelUpValid = 0
local g_ButtonPos = {
											[1] = {x =0, y = 0, tipx =0, tipy =0},
											[2] = {x =0, y = 0, tipx =0, tipy =0},
											[3] = {x =0, y = 0, tipx =0, tipy =0},
											[4] = {x =0, y = 0, tipx =0, tipy =0},
											[5] = {x =0, y = 0, tipx =0, tipy =0},
											[6] = {x =0, y = 0, tipx =0, tipy =0},
											[7] = {x =0, y = 0, tipx =0, tipy =0},
										}
										
local g_Fuli_NewSalaryTask_MaxValueByInedx = {
    [1] = { 2, 2, 40, 40,  4,  2,  3,  3 },     --- ?1????
    [2] = { 2, 2, 40,  4,  4,  3,  3,  3 },     --- ?2????
    [3] = { 2, 2, 40,  4,  4,  3,  3,  3 },     --- ?3????
}

local g_Fuli_NewSalaryTask_Level_Desc_Old = {
    [1] = "#{GZGZ_120514_05}", 
    [2] = "#{GZGZ_120514_06}", 
    [3] = "#{GZGZ_120514_07}",
}

local g_Fuli_NewSalaryTask_Level_Desc_New = {
    [1] = "#{GZGZ_171114_60}", 
    [2] = "#{GZGZ_171114_61}", 
    [3] = "#{GZGZ_171114_62}",
}

local Fuli_NewSalaryTask_ActList = {
    [1] = {
			[1] = { name="#{GZRW_XML_6}",     prog="/2",  tip="#{GZGZ_120514_10}", sImage="set:SalaryMission2 image:SalaryMission2_11", eImage="set:SalaryMission image:SalaryMission_11", }, --- ????
			[2] = { name="#{GZRW_XML_7}",     prog="/2",  tip="#{GZGZ_120514_22}", sImage="set:SalaryMission2 image:SalaryMission2_6",  eImage="set:SalaryMission image:SalaryMission_6",  }, --- ??????
			[3] = { name="#{GZRW_XML_8}",     prog="/40", tip="#{GZGZ_120514_12}", sImage="set:SalaryMission2 image:SalaryMission2_3",  eImage="set:SalaryMission image:SalaryMission_3",  }, --- ??????
			[4] = { name="#{GZRW_XML_9}",     prog="/40", tip="#{GZGZ_120514_14}", sImage="set:SalaryMission2 image:SalaryMission2_8",  eImage="set:SalaryMission image:SalaryMission_8",  }, --- ?????
			[5] = { name="#{GZRW_XML_10}",    prog="/4",  tip="#{GZGZ_120514_16}", sImage="set:SalaryMission2 image:SalaryMission2_13", eImage="set:SalaryMission image:SalaryMission_13", }, --- ???????
			[6] = { name="#{GZRW_XML_11}",    prog="/2",  tip="#{GZGZ_120514_18}", sImage="set:SalaryMission2 image:SalaryMission2_10", eImage="set:SalaryMission image:SalaryMission_10", }, --- ????
            [7] = { name="#{GZRW_XML_12}",    prog="/3",  tip="#{GZGZ_120514_20}", sImage="set:SalaryMission2 image:SalaryMission2_4",  eImage="set:SalaryMission image:SalaryMission_4",  }, --- ????
            [8] = { name="#{GZGZ_120514_33}", prog="/3",  tip="#{GZGZ_120514_34}", sImage="set:SalaryMission2 image:SalaryMission2_1",  eImage="set:SalaryMission image:SalaryMission_1",  }, --- ???????
          },																																   
    [2] = {																																	   
			[1] = { name="#{GZRW_XML_6}",     prog="/2",  tip="#{GZGZ_120514_10}", sImage="set:SalaryMission2 image:SalaryMission2_11", eImage="set:SalaryMission image:SalaryMission_11", }, --- ????
			[2] = { name="#{GZGZ_120514_31}", prog="/2",  tip="#{GZGZ_120514_32}", sImage="set:SalaryMission2 image:SalaryMission2_5",  eImage="set:SalaryMission image:SalaryMission_5",  }, --- ????
			[3] = { name="#{GZRW_XML_8}",     prog="/40", tip="#{GZGZ_120514_12}", sImage="set:SalaryMission2 image:SalaryMission2_3",  eImage="set:SalaryMission image:SalaryMission_3",  }, --- ??????
			[4] = { name="#{GZGZ_120514_23}", prog="/4",  tip="#{GZGZ_120514_24}", sImage="set:SalaryMission2 image:SalaryMission2_2",  eImage="set:SalaryMission image:SalaryMission_2",  }, --- ???
			[5] = { name="#{GZRW_XML_10}",    prog="/4",  tip="#{GZGZ_120514_16}", sImage="set:SalaryMission2 image:SalaryMission2_13", eImage="set:SalaryMission image:SalaryMission_13", }, --- ???????
			[6] = { name="#{GZGZ_120514_25}", prog="/3",  tip="#{GZGZ_120514_26}", sImage="set:SalaryMission2 image:SalaryMission2_12", eImage="set:SalaryMission image:SalaryMission_12", }, --- ??
			[7] = { name="#{GZGZ_120514_27}", prog="/3",  tip="#{GZGZ_120514_28}", sImage="set:SalaryMission2 image:SalaryMission2_7",  eImage="set:SalaryMission image:SalaryMission_7",  }, --- ???
            [8] = { name="#{GZGZ_120514_33}", prog="/3",  tip="#{GZGZ_120514_34}", sImage="set:SalaryMission2 image:SalaryMission2_1",  eImage="set:SalaryMission image:SalaryMission_1",  }, --- ???????
          },																																   
    [3] = {																																	   
			[1] = { name="#{GZGZ_120514_29}", prog="/2",  tip="#{GZGZ_120514_30}", sImage="set:SalaryMission2 image:SalaryMission2_9",  eImage="set:SalaryMission image:SalaryMission_9",  }, --- ????
			[2] = { name="#{GZGZ_120514_31}", prog="/2",  tip="#{GZGZ_120514_32}", sImage="set:SalaryMission2 image:SalaryMission2_5",  eImage="set:SalaryMission image:SalaryMission_5",  }, --- ????
			[3] = { name="#{GZRW_XML_8}",     prog="/40", tip="#{GZGZ_120514_12}", sImage="set:SalaryMission2 image:SalaryMission2_3",  eImage="set:SalaryMission image:SalaryMission_3",  }, --- ??????
			[4] = { name="#{GZGZ_120514_23}", prog="/4",  tip="#{GZGZ_120514_24}", sImage="set:SalaryMission2 image:SalaryMission2_2",  eImage="set:SalaryMission image:SalaryMission_2",  }, --- ???
			[5] = { name="#{GZRW_XML_10}",    prog="/4",  tip="#{GZGZ_120514_16}", sImage="set:SalaryMission2 image:SalaryMission2_13", eImage="set:SalaryMission image:SalaryMission_13", }, --- ???????
			[6] = { name="#{GZGZ_120514_25}", prog="/3",  tip="#{GZGZ_120514_26}", sImage="set:SalaryMission2 image:SalaryMission2_12", eImage="set:SalaryMission image:SalaryMission_12", }, --- ??
			[7] = { name="#{GZGZ_120514_27}", prog="/3",  tip="#{GZGZ_120514_28}", sImage="set:SalaryMission2 image:SalaryMission2_7",  eImage="set:SalaryMission image:SalaryMission_7",  }, --- ???
            [8] = { name="#{GZGZ_120514_33}", prog="/3",  tip="#{GZGZ_120514_34}", sImage="set:SalaryMission2 image:SalaryMission2_1",  eImage="set:SalaryMission image:SalaryMission_1",  }, --- ???????
          },																			   
}																						   

---------------------------------------
--- công tác th¯ng kê ti«n lß½ng nhi®m vø s¯ l¥n
--- tham s¯ thuyªt minh:
--- taskLevel: 1, Index: 1:  Trân Lung KÏ Cøc		0/2	    --- 401001  --- 1110
---                      2:  Mµt cái cûng không có th¬ chÕy	0/2	    --- 050102  --- 2100
---                      3:  Sß môn nhi®m vø		0/40                --- 3111
---                      4:  Tr× ác thiên kiªp lâu		0/40                --- 4100
---                      5:  May m¡n khoái hoÕt ba		0/4                 --- 5111
---                      6:  L¤y Tàng Bäo Ð°		0/2                 --- 6100
---                      7:  Kë trµm Binh xâm l¤n		0/3                 --- 7100
---                      8:  Mµt ngàn linh mµt cái nguy®n v÷ng	0/3                 --- 8111
---
--- taskLevel: 2, Index: 1:  Trân Lung KÏ Cøc		0/2     --- 401001  --- 1110
---                      2:  Hoàng Kim Chi Li®m		0/2     --- 050220  --- 2011
---                      3:  Sß môn nhi®m vø		0/40                --- 3111
---                      4:  B¯n tuy®t trang			0/4     --- 402052  --- 4011
---                      5:  May m¡n khoái hoÕt ba		0/4                 --- 5111
---                      6:  Sát tinh			0/3     --- 402048  --- 6011
---                      7:  Tø Bäo B°n lînh		0/3                 --- 7011
---                      8:  Mµt ngàn linh mµt cái nguy®n v÷ng	0/3                 --- 8111
--- 
--- taskLevel: 3, Index: 1:  Lâu Lan t¥m bäo		0/2     --- 808039  --- 1001
---                      2:  Hoàng Kim Chi Li®m		0/2     --- 050220  --- 2011
---                      3:  Sß môn nhi®m vø		0/40                --- 3111
---                      4:  B¯n tuy®t trang			0/4     --- 402052  --- 4011
---                      5:  May m¡n khoái hoÕt ba		0/4                 --- 5111
---                      6:  Sát tinh			0/3     --- 402048  --- 6011
---                      7:  Tø Bäo B°n lînh		0/3                 --- 7011
---                      8:  Mµt ngàn linh mµt cái nguy®n v÷ng	0/3                 --- 8111
--- 
---------------------------------------

--2014 Niên 5 nguy®t 20 ngày: Ti«n lß½ng nhi®m vø ßu hoá: Start
local g_Fuli_NewSalaryTask_MaxValueByInedx_New = {	
	[1] = { 2, 2, 40, 3,  4,  2,  2,  2 },     --- ?1???? 
    [2] = { 2, 2, 2,  3,  4,  3,  10,  4 },     --- ?2????
    [3] = { 2, 2, 4,  3,  4,  4,  15,  4 },     --- ?3????	
}
local g_Fuli_NewSalaryTask_MaxValueByInedx_Old = {
    [1] = { 2, 2, 40, 40,  4,  2,  3,  3 },     --- ?1????
    [2] = { 2, 2, 40,  4,  4,  3,  3,  3 },     --- ?2????
    [3] = { 2, 2, 40,  4,  4,  3,  3,  3 },     --- ?3????	
}
local Fuli_NewSalaryTask_ActList_New = {
    [1] = {
			[1] = { name="#{GZRW_XML_6}",     prog="/2",  tip="#{GZGZ_120514_10}", sImage="set:SalaryMission2 image:SalaryMission2_11", eImage="set:SalaryMission image:SalaryMission_11", }, --- ????
			[2] = { name="#{GZRW_XML_7}",     prog="/2",  tip="#{GZGZ_120514_22}", sImage="set:SalaryMission2 image:SalaryMission2_6",  eImage="set:SalaryMission image:SalaryMission_6",  }, --- ??????
			[3] = { name="#{GZRW_XML_8}",     prog="/40", tip="#{GZGZ_120514_12}", sImage="set:SalaryMission2 image:SalaryMission2_3",  eImage="set:SalaryMission image:SalaryMission_3",  }, --- ??????
			[4] = { name="#{GZGZ_120514_27}", prog="/3",  tip="#{GZGZ_120514_28}", sImage="set:SalaryMission2 image:SalaryMission2_7",  eImage="set:SalaryMission image:SalaryMission_7",  }, --- ???
			[5] = { name="#{GZRW_XML_10}",    prog="/4",  tip="#{GZGZ_120514_16}", sImage="set:SalaryMission2 image:SalaryMission2_13", eImage="set:SalaryMission image:SalaryMission_13", }, --- ???????
			[6] = { name="#{GZRW_XML_11}",    prog="/2",  tip="#{GZGZ_120514_18}", sImage="set:SalaryMission2 image:SalaryMission2_10", eImage="set:SalaryMission image:SalaryMission_10", }, --- ????			
            [7] = { name="#{GZGZ_120514_52}",    prog="/2",  tip="#{GZGZ_120514_53}", sImage="set:SalaryMission2 image:SalaryMission2_14",  eImage="set:SalaryMission image:SalaryMission_14",  }, --- ????
            [8] = { name="#{GZGZ_120514_33}", prog="/2",  tip="#{GZGZ_120514_34}", sImage="set:SalaryMission2 image:SalaryMission2_1",  eImage="set:SalaryMission image:SalaryMission_1",  }, --- ???????							
          },																																   
    [2] = {																								   
			[1] = { name="#{GZGZ_120514_29}", prog="/2",  tip="#{GZGZ_120514_30}", sImage="set:SalaryMission2 image:SalaryMission2_9",  eImage="set:SalaryMission image:SalaryMission_9",  }, --- ????		
			[2] = { name="#{GZGZ_120514_31}", prog="/2",  tip="#{GZGZ_120514_32}", sImage="set:SalaryMission2 image:SalaryMission2_5",  eImage="set:SalaryMission image:SalaryMission_5",  }, --- ????			
			[3] = { name="#{GZGZ_120514_54}",     prog="/2", tip="#{GZGZ_120514_55}", sImage="set:SalaryMission2 image:SalaryMission2_15",  eImage="set:SalaryMission image:SalaryMission_15",  }, --- ?????
			[4] = { name="#{GZGZ_120514_27}", prog="/3",  tip="#{GZGZ_120514_28}", sImage="set:SalaryMission2 image:SalaryMission2_7",  eImage="set:SalaryMission image:SalaryMission_7",  }, --- ???
			[5] = { name="#{GZGZ_120514_56}",    prog="/4",  tip="#{GZGZ_120514_57}", sImage="set:LongZhengWuZai_Icon3 image:LongZhengWuZai_Icon3_8", eImage="set:LongZhengWuZai_Icon1 image:LongZhengWuZai_Icon1_16", }, --- ?????
			[6] = { name="#{GZGZ_120514_25}", prog="/3",  tip="#{GZGZ_120514_26}", sImage="set:SalaryMission2 image:SalaryMission2_12", eImage="set:SalaryMission image:SalaryMission_12", }, --- ??
            [7] = { name="#{GZGZ_120514_52}",    prog="/10",  tip="#{GZGZ_120514_53}", sImage="set:SalaryMission2 image:SalaryMission2_14",  eImage="set:SalaryMission image:SalaryMission_14",  }, --- ????
			[8] = { name="#{GZGZ_120514_23}", prog="/4",  tip="#{GZGZ_120514_24}", sImage="set:SalaryMission2 image:SalaryMission2_2",  eImage="set:SalaryMission image:SalaryMission_2",  }, --- ???					
          },																																   
    [3] = {	
			[1] = { name="#{GZGZ_120514_29}", prog="/2",  tip="#{GZGZ_120514_30}", sImage="set:SalaryMission2 image:SalaryMission2_9",  eImage="set:SalaryMission image:SalaryMission_9",  }, --- ????
			[2] = { name="#{GZGZ_120514_31}", prog="/2",  tip="#{GZGZ_120514_32}", sImage="set:SalaryMission2 image:SalaryMission2_5",  eImage="set:SalaryMission image:SalaryMission_5",  }, --- ????		
			[3] = { name="#{GZGZ_120514_54}",     prog="/4", tip="#{GZGZ_120514_55}", sImage="set:SalaryMission2 image:SalaryMission2_15",  eImage="set:SalaryMission image:SalaryMission_15",  }, --- ?????
			[4] = { name="#{GZGZ_120514_27}", prog="/3",  tip="#{GZGZ_120514_28}", sImage="set:SalaryMission2 image:SalaryMission2_7",  eImage="set:SalaryMission image:SalaryMission_7",  }, --- ???
			[5] = { name="#{GZGZ_120514_56}",    prog="/4",  tip="#{GZGZ_120514_57}", sImage="set:LongZhengWuZai_Icon3 image:LongZhengWuZai_Icon3_8", eImage="set:LongZhengWuZai_Icon1 image:LongZhengWuZai_Icon1_16", }, --- ?????
			[6] = { name="#{GZGZ_120514_58}", prog="/4",  tip="#{GZGZ_120514_59}", sImage="set:SalaryMission2 image:SalaryMission2_16", eImage="set:SalaryMission image:SalaryMission_16", }, --- ????
            [7] = { name="#{GZGZ_120514_52}",    prog="/15",  tip="#{GZGZ_120514_53}", sImage="set:SalaryMission2 image:SalaryMission2_14",  eImage="set:SalaryMission image:SalaryMission_14",  }, --- ????
			[8] = { name="#{GZGZ_120514_23}", prog="/4",  tip="#{GZGZ_120514_24}", sImage="set:SalaryMission2 image:SalaryMission2_2",  eImage="set:SalaryMission image:SalaryMission_2",  }, --- ???					
          },																			   
}	
local Fuli_NewSalaryTask_ActList_Old = {
    [1] = {
			[1] = { name="#{GZRW_XML_6}",     prog="/2",  tip="#{GZGZ_120514_10}", sImage="set:SalaryMission2 image:SalaryMission2_11", eImage="set:SalaryMission image:SalaryMission_11", }, --- ????
			[2] = { name="#{GZRW_XML_7}",     prog="/2",  tip="#{GZGZ_120514_22}", sImage="set:SalaryMission2 image:SalaryMission2_6",  eImage="set:SalaryMission image:SalaryMission_6",  }, --- ??????
			[3] = { name="#{GZRW_XML_8}",     prog="/40", tip="#{GZGZ_120514_12}", sImage="set:SalaryMission2 image:SalaryMission2_3",  eImage="set:SalaryMission image:SalaryMission_3",  }, --- ??????
			[4] = { name="#{GZRW_XML_9}",     prog="/40", tip="#{GZGZ_120514_14}", sImage="set:SalaryMission2 image:SalaryMission2_8",  eImage="set:SalaryMission image:SalaryMission_8",  }, --- ?????
			[5] = { name="#{GZRW_XML_10}",    prog="/4",  tip="#{GZGZ_120514_16}", sImage="set:SalaryMission2 image:SalaryMission2_13", eImage="set:SalaryMission image:SalaryMission_13", }, --- ???????
			[6] = { name="#{GZRW_XML_11}",    prog="/2",  tip="#{GZGZ_120514_18}", sImage="set:SalaryMission2 image:SalaryMission2_10", eImage="set:SalaryMission image:SalaryMission_10", }, --- ????
            [7] = { name="#{GZRW_XML_12}",    prog="/3",  tip="#{GZGZ_120514_20}", sImage="set:SalaryMission2 image:SalaryMission2_4",  eImage="set:SalaryMission image:SalaryMission_4",  }, --- ????
            [8] = { name="#{GZGZ_120514_33}", prog="/3",  tip="#{GZGZ_120514_34}", sImage="set:SalaryMission2 image:SalaryMission2_1",  eImage="set:SalaryMission image:SalaryMission_1",  }, --- ???????
          },																																   
    [2] = {																																	   
			[1] = { name="#{GZRW_XML_6}",     prog="/2",  tip="#{GZGZ_120514_10}", sImage="set:SalaryMission2 image:SalaryMission2_11", eImage="set:SalaryMission image:SalaryMission_11", }, --- ????
			[2] = { name="#{GZGZ_120514_31}", prog="/2",  tip="#{GZGZ_120514_32}", sImage="set:SalaryMission2 image:SalaryMission2_5",  eImage="set:SalaryMission image:SalaryMission_5",  }, --- ????
			[3] = { name="#{GZRW_XML_8}",     prog="/40", tip="#{GZGZ_120514_12}", sImage="set:SalaryMission2 image:SalaryMission2_3",  eImage="set:SalaryMission image:SalaryMission_3",  }, --- ??????
			[4] = { name="#{GZGZ_120514_23}", prog="/4",  tip="#{GZGZ_120514_24}", sImage="set:SalaryMission2 image:SalaryMission2_2",  eImage="set:SalaryMission image:SalaryMission_2",  }, --- ???
			[5] = { name="#{GZRW_XML_10}",    prog="/4",  tip="#{GZGZ_120514_16}", sImage="set:SalaryMission2 image:SalaryMission2_13", eImage="set:SalaryMission image:SalaryMission_13", }, --- ???????
			[6] = { name="#{GZGZ_120514_25}", prog="/3",  tip="#{GZGZ_120514_26}", sImage="set:SalaryMission2 image:SalaryMission2_12", eImage="set:SalaryMission image:SalaryMission_12", }, --- ??
			[7] = { name="#{GZGZ_120514_27}", prog="/3",  tip="#{GZGZ_120514_28}", sImage="set:SalaryMission2 image:SalaryMission2_7",  eImage="set:SalaryMission image:SalaryMission_7",  }, --- ???
            [8] = { name="#{GZGZ_120514_33}", prog="/3",  tip="#{GZGZ_120514_34}", sImage="set:SalaryMission2 image:SalaryMission2_1",  eImage="set:SalaryMission image:SalaryMission_1",  }, --- ???????
          },																																   
    [3] = {																																	   
			[1] = { name="#{GZGZ_120514_29}", prog="/2",  tip="#{GZGZ_120514_30}", sImage="set:SalaryMission2 image:SalaryMission2_9",  eImage="set:SalaryMission image:SalaryMission_9",  }, --- ????
			[2] = { name="#{GZGZ_120514_31}", prog="/2",  tip="#{GZGZ_120514_32}", sImage="set:SalaryMission2 image:SalaryMission2_5",  eImage="set:SalaryMission image:SalaryMission_5",  }, --- ????
			[3] = { name="#{GZRW_XML_8}",     prog="/40", tip="#{GZGZ_120514_12}", sImage="set:SalaryMission2 image:SalaryMission2_3",  eImage="set:SalaryMission image:SalaryMission_3",  }, --- ??????
			[4] = { name="#{GZGZ_120514_23}", prog="/4",  tip="#{GZGZ_120514_24}", sImage="set:SalaryMission2 image:SalaryMission2_2",  eImage="set:SalaryMission image:SalaryMission_2",  }, --- ???
			[5] = { name="#{GZRW_XML_10}",    prog="/4",  tip="#{GZGZ_120514_16}", sImage="set:SalaryMission2 image:SalaryMission2_13", eImage="set:SalaryMission image:SalaryMission_13", }, --- ???????
			[6] = { name="#{GZGZ_120514_25}", prog="/3",  tip="#{GZGZ_120514_26}", sImage="set:SalaryMission2 image:SalaryMission2_12", eImage="set:SalaryMission image:SalaryMission_12", }, --- ??
			[7] = { name="#{GZGZ_120514_27}", prog="/3",  tip="#{GZGZ_120514_28}", sImage="set:SalaryMission2 image:SalaryMission2_7",  eImage="set:SalaryMission image:SalaryMission_7",  }, --- ???
            [8] = { name="#{GZGZ_120514_33}", prog="/3",  tip="#{GZGZ_120514_34}", sImage="set:SalaryMission2 image:SalaryMission2_1",  eImage="set:SalaryMission image:SalaryMission_1",  }, --- ???????
          },																			   
}

--- taskLevel: 1, Index: 1:  Trân Lung KÏ Cøc		0/2	    --- 401001  --- 1100
---                      2:  Mµt cái cûng không có th¬ chÕy	0/2	    --- 050102  --- 2100
---                      3:  Sß môn nhi®m vø		0/40                --- 3100
---                      4:  Tø Bäo B°n lînh		0/3                 --- 4111
---                      5:  May m¡n khoái hoÕt ba		0/4                 --- 5100
---                      6:  L¤y Tàng Bäo Ð°		0/2                 --- 6100
---                      7:  Luy®n kim nhi®m vø		0/2                 --- 7111
---                      8:  Mµt ngàn linh mµt cái nguy®n v÷ng	0/2                 --- 8100
---
--- taskLevel: 2, Index: 1:  Lâu Lan t¥m bäo		0/2     --- 401001  --- 1011
---                      2:  Hoàng Kim Chi Li®m		0/2     --- 050220  --- 2011
---                      3:  Tr§n chiªn m· màn Phiêu Mi­u Phong		0/2                 --- 3011
---                      4:  Tø Bäo B°n lînh		0/3     --- 402052  --- 4111
---                      5:  Thäo phÕt Yên TØ ‘		0/4                 --- 5011
---                      6:  Sát tinh			0/3     --- 402048  --- 6010
---                      7:  Luy®n kim nhi®m vø		0/10                --- 7111
---                      8:  B¯n tuy®t trang			0/4                 --- 8011
---
--- taskLevel: 3, Index: 1:  Lâu Lan t¥m bäo		0/2     --- 808039  --- 1011
---                      2:  Hoàng Kim Chi Li®m		0/2     --- 050220  --- 2011
---                      3:  Tr§n chiªn m· màn Phiêu Mi­u Phong		0/4                 --- 3011
---                      4:  Tø Bäo B°n lînh		0/3     --- 402052  --- 4111
---                      5:  Thäo phÕt Yên TØ ‘		0/4                 --- 5011
---                      6:  Phßþng minh vß½ng lång		0/4     --- 402048  --- 6001
---                      7:  Luy®n kim nhi®m vø		0/15                --- 7111
---                      8:  B¯n tuy®t trang			0/4                 --- 8011														
--2014 Niên 5 nguy®t 20 ngày: Ti«n lß½ng nhi®m vø ßu hoá: End

function Fuli_NewSalaryTask_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("OPEN_NEWSALARYTASK");
end

function Fuli_NewSalaryTask_OnLoad()
    g_Fuli_NewSalaryTask_ImageList[1] = Fuli_NewSalaryTask_StaticImageFrame1
    g_Fuli_NewSalaryTask_ImageList[2] = Fuli_NewSalaryTask_StaticImageFrame2
    g_Fuli_NewSalaryTask_ImageList[3] = Fuli_NewSalaryTask_StaticImageFrame3
    g_Fuli_NewSalaryTask_ImageList[4] = Fuli_NewSalaryTask_StaticImageFrame4
    g_Fuli_NewSalaryTask_ImageList[5] = Fuli_NewSalaryTask_StaticImageFrame5
    g_Fuli_NewSalaryTask_ImageList[6] = Fuli_NewSalaryTask_StaticImageFrame6
    g_Fuli_NewSalaryTask_ImageList[7] = Fuli_NewSalaryTask_StaticImageFrame7
    g_Fuli_NewSalaryTask_ImageList[8] = Fuli_NewSalaryTask_StaticImageFrame8
    
    g_Fuli_NewSalaryTask_ButtonList[1] = Fuli_NewSalaryTask_ButtonNULL1
    g_Fuli_NewSalaryTask_ButtonList[2] = Fuli_NewSalaryTask_ButtonNULL2
    g_Fuli_NewSalaryTask_ButtonList[3] = Fuli_NewSalaryTask_ButtonNULL3
    g_Fuli_NewSalaryTask_ButtonList[4] = Fuli_NewSalaryTask_ButtonNULL4
    g_Fuli_NewSalaryTask_ButtonList[5] = Fuli_NewSalaryTask_ButtonNULL5
    g_Fuli_NewSalaryTask_ButtonList[6] = Fuli_NewSalaryTask_ButtonNULL6
    g_Fuli_NewSalaryTask_ButtonList[7] = Fuli_NewSalaryTask_ButtonNULL7
    g_Fuli_NewSalaryTask_ButtonList[8] = Fuli_NewSalaryTask_ButtonNULL8

    g_Fuli_NewSalaryTask_NameList[1] = Fuli_NewSalaryTask_ItemName1
    g_Fuli_NewSalaryTask_NameList[2] = Fuli_NewSalaryTask_ItemName2
    g_Fuli_NewSalaryTask_NameList[3] = Fuli_NewSalaryTask_ItemName3
    g_Fuli_NewSalaryTask_NameList[4] = Fuli_NewSalaryTask_ItemName4
    g_Fuli_NewSalaryTask_NameList[5] = Fuli_NewSalaryTask_ItemName5
    g_Fuli_NewSalaryTask_NameList[6] = Fuli_NewSalaryTask_ItemName6
    g_Fuli_NewSalaryTask_NameList[7] = Fuli_NewSalaryTask_ItemName7
    g_Fuli_NewSalaryTask_NameList[8] = Fuli_NewSalaryTask_ItemName8

    g_Fuli_NewSalaryTask_ProgList[1] = Fuli_NewSalaryTask_completedinfo1
    g_Fuli_NewSalaryTask_ProgList[2] = Fuli_NewSalaryTask_completedinfo2
    g_Fuli_NewSalaryTask_ProgList[3] = Fuli_NewSalaryTask_completedinfo3
    g_Fuli_NewSalaryTask_ProgList[4] = Fuli_NewSalaryTask_completedinfo4
    g_Fuli_NewSalaryTask_ProgList[5] = Fuli_NewSalaryTask_completedinfo5
    g_Fuli_NewSalaryTask_ProgList[6] = Fuli_NewSalaryTask_completedinfo6
    g_Fuli_NewSalaryTask_ProgList[7] = Fuli_NewSalaryTask_completedinfo7
    g_Fuli_NewSalaryTask_ProgList[8] = Fuli_NewSalaryTask_completedinfo8
	
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_Frame_UnifiedXPosition	= Fuli_NewSalaryTask_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition	= Fuli_NewSalaryTask_Frame:GetProperty("UnifiedYPosition");
	
	g_ButtonPos[1].x	= Fuli_NewSalaryTask_Button3:GetProperty("UnifiedXPosition");
	g_ButtonPos[1].y	= Fuli_NewSalaryTask_Button3:GetProperty("UnifiedYPosition");
	g_ButtonPos[1].tipx	= Fuli_NewSalaryTask_Button3tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[1].tipy	= Fuli_NewSalaryTask_Button3tips:GetProperty("UnifiedYPosition");		
	
	g_ButtonPos[2].x	= Fuli_NewSalaryTask_Button6:GetProperty("UnifiedXPosition");
	g_ButtonPos[2].y	= Fuli_NewSalaryTask_Button6:GetProperty("UnifiedYPosition");
	g_ButtonPos[2].tipx	= Fuli_NewSalaryTask_Button6tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[2].tipy	= Fuli_NewSalaryTask_Button6tips:GetProperty("UnifiedYPosition");
	
	g_ButtonPos[3].x	= Fuli_NewSalaryTask_Button5:GetProperty("UnifiedXPosition");
	g_ButtonPos[3].y	= Fuli_NewSalaryTask_Button5:GetProperty("UnifiedYPosition");
	g_ButtonPos[3].tipx	= Fuli_NewSalaryTask_Button5tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[3].tipy	= Fuli_NewSalaryTask_Button5tips:GetProperty("UnifiedYPosition");

	g_ButtonPos[4].x	= Fuli_NewSalaryTask_Button7:GetProperty("UnifiedXPosition");
	g_ButtonPos[4].y	= Fuli_NewSalaryTask_Button7:GetProperty("UnifiedYPosition");
	g_ButtonPos[4].tipx	= Fuli_NewSalaryTask_Button7tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[4].tipy	= Fuli_NewSalaryTask_Button7tips:GetProperty("UnifiedYPosition");

	g_ButtonPos[5].x	= Fuli_NewSalaryTask_Button8:GetProperty("UnifiedXPosition");
	g_ButtonPos[5].y	= Fuli_NewSalaryTask_Button8:GetProperty("UnifiedYPosition");
	g_ButtonPos[5].tipx	= Fuli_NewSalaryTask_Button8tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[5].tipy	= Fuli_NewSalaryTask_Button8tips:GetProperty("UnifiedYPosition");	
	
	g_ButtonPos[6].x	= Fuli_NewSalaryTask_Button9:GetProperty("UnifiedXPosition");
	g_ButtonPos[6].y	= Fuli_NewSalaryTask_Button9:GetProperty("UnifiedYPosition");
	g_ButtonPos[6].tipx	= Fuli_NewSalaryTask_Button9tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[6].tipy	= Fuli_NewSalaryTask_Button9tips:GetProperty("UnifiedYPosition");

	g_ButtonPos[7].x	= Fuli_NewSalaryTask_Button10:GetProperty("UnifiedXPosition");
	g_ButtonPos[7].y	= Fuli_NewSalaryTask_Button10:GetProperty("UnifiedYPosition");
	g_ButtonPos[7].tipx	= Fuli_NewSalaryTask_Button10tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[7].tipy	= Fuli_NewSalaryTask_Button10tips:GetProperty("UnifiedYPosition");
	
end

-- OnEvent
function Fuli_NewSalaryTask_OnEvent(event)
    if( event == "UI_COMMAND" and tonumber(arg0) == 20170605 ) then
		--2014 Niên 5 nguy®t 20 ngày: Ti«n lß½ng nhi®m vø ßu hoá: Start
		g_changeUI = Get_XParam_INT(3)
		if g_changeUI == 1 then
			--Fuli_NewSalaryTask_DetailDesc:ClearAllElement()
			Fuli_NewSalaryTask_DetailDesc:SetText( "#{GZYH_140526_7}" )		
			g_Fuli_NewSalaryTask_MaxValueByInedx = g_Fuli_NewSalaryTask_MaxValueByInedx_New
			Fuli_NewSalaryTask_ActList = Fuli_NewSalaryTask_ActList_New
		else
			--Fuli_NewSalaryTask_DetailDesc:ClearAllElement()
			Fuli_NewSalaryTask_DetailDesc:SetText( "#{GZGZ_120514_08}" )		
			g_Fuli_NewSalaryTask_MaxValueByInedx = g_Fuli_NewSalaryTask_MaxValueByInedx_Old
			Fuli_NewSalaryTask_ActList = Fuli_NewSalaryTask_ActList_Old		
		end
		Fuli_NewSalaryTask_DetailDesc:Show()	
		--2014 Niên 5 nguy®t 20 ngày: Ti«n lß½ng nhi®m vø ßu hoá: End	
		Fuli_NewSalaryTask_Init()
		local SelfFuliUnionIPos = Variable:GetVariable("SelfFuliUIPos")
		if( SelfFuliUnionIPos ~= nil) then
			Fuli_NewSalaryTask_Frame:SetProperty("UnifiedPosition", SelfFuliUnionIPos )
		end
			
		this:Show()
	elseif( event == "ADJEST_UI_POS" ) then
		Fuli_NewSalaryTask_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		Fuli_NewSalaryTask_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		Fuli_NewSalaryTask_OnClosed()
	elseif event == "OPEN_NEWSALARYTASK" then
		if(tonumber(arg0) == 0) then
			Fuli_NewSalaryTask_ResetPos()
		else
			Fuli_NewSalaryTask_SetLastPos()
		end
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("AskFuliSalaryTaskData")
		Set_XSCRIPT_ScriptID(889855)
		Set_XSCRIPT_Parameter(0, 0); --??????
		Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
	elseif tonumber(arg0) == 8889072 then
		nCharCreateDate = Get_XParam_INT( 8 );
		g_bIsNewServerGiftsForLevelUpValid = Get_XParam_INT( 9 );
	end

end

--================================================
-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Fuli_NewSalaryTask_ResetPos()
	Fuli_NewSalaryTask_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	Fuli_NewSalaryTask_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end

function Fuli_NewSalaryTask_SetLastPos()
	local SelfFuliUnionIPos = Variable:GetVariable("SelfFuliUIPos")
	if( SelfFuliUnionIPos ~= nil) then
	    Fuli_NewSalaryTask_Frame:SetProperty("UnifiedPosition", SelfFuliUnionIPos )
	end
end

function Fuli_NewSalaryTask_Init()
    local stData1 = Get_XParam_INT( 1 )
	local stData2 = Get_XParam_INT( 2 )

    local salaryLevel = math.floor( stData1 / g_Fuli_NewSalaryTask_Value_Count )
    if salaryLevel <= 0 then
        salaryLevel = 1
    end

	if g_changeUI == 1 then
		Fuli_NewSalaryTask_thelevel:SetText( g_Fuli_NewSalaryTask_Level_Desc_New[salaryLevel] )
	else
		Fuli_NewSalaryTask_thelevel:SetText( g_Fuli_NewSalaryTask_Level_Desc_Old[salaryLevel] )
	end
	
    --- tempData[1-8]  gØi chính là trß¾c m£t nhi®m vø [1-8] ðªm hªt
	local tempData = {}
	local nIndex = 0
	for i = 1, 4 do
		nIndex =  nIndex + 1
		tempData[nIndex] = math.mod( stData1, 100 ) 
		stData1 = math.floor( stData1 / 100 )
	end
	
	for i = 1, 4 do
		nIndex =  nIndex + 1
		tempData[nIndex] = math.mod( stData2, 100 ) 
		stData2 = math.floor( stData2 / 100 )
	end

    for i = 1, 8 do
        --- nªu nhi®m vø ðã hoàn thành, thiªt trí ð° tiêu
        if tempData[i] == g_Fuli_NewSalaryTask_MaxValueByInedx[salaryLevel][i] then
            g_Fuli_NewSalaryTask_ImageList[i]:SetProperty("Image", Fuli_NewSalaryTask_ActList[salaryLevel][i].eImage );
        else
            g_Fuli_NewSalaryTask_ImageList[i]:SetProperty("Image", Fuli_NewSalaryTask_ActList[salaryLevel][i].sImage );
        end

        --- thiªt trí nhi®m vø tên
        g_Fuli_NewSalaryTask_NameList[i]:SetText( Fuli_NewSalaryTask_ActList[salaryLevel][i].name )

        --- thiªt trí hoàn thành tin tÑc
        g_Fuli_NewSalaryTask_ProgList[i]:SetText( tostring( tempData[i] )..Fuli_NewSalaryTask_ActList[salaryLevel][i].prog )

        --- thiªt trí ToolTips
        g_Fuli_NewSalaryTask_ButtonList[i]:SetToolTip( Fuli_NewSalaryTask_ActList[salaryLevel][i].tip )
    end

	local text1 = ScriptGlobal_Format("#{FLJM_170527_06}", Get_XParam_INT( 4 ))
	Fuli_NewSalaryTask_Text:SetText( text1 )
	--local text2 = ScriptGlobal_Format("#{FLJM_170527_07}", Get_XParam_INT( 5 ))
	--Fuli_NewSalaryTask_Text1:SetText( text2 )
	
	local nSalaryTask = 2
	local nShaoDang = 3
	local nOneDay = 4
	local nHuiGui 			= 5
	local nSuperSave		= 6
	local nZhanLing = 7
		
	-- vai di­n sáng tÕo ngày
	if ( nCharCreateDate < CreateDate ) or ( g_bIsNewServerGiftsForLevelUpValid == 1 ) then
		Fuli_NewSalaryTask_Button3 : Hide();
		
		nSalaryTask = nSalaryTask - 1
		nShaoDang = nShaoDang-1
		nOneDay = nOneDay-1
		nHuiGui   = nHuiGui - 1
		nSuperSave = nSuperSave -1
		nZhanLing = nZhanLing -1
	--	return
	else
		Fuli_NewSalaryTask_Button3 : Show();
			
	end
	
	local nLevel = Player:GetLevel();
	if ( nLevel < 35 ) then
		Fuli_NewSalaryTask_Button6:Hide()
		nSalaryTask = - 1
		nShaoDang = nShaoDang-1
		nOneDay = nOneDay-1
		nHuiGui   = nHuiGui - 1
		nSuperSave = nSuperSave -1
		nZhanLing = nZhanLing -1
	else
		Fuli_NewSalaryTask_Button6:Show()
	end
	
	Fuli_NewSalaryTask_Button5:Show()
	if ( nLevel < 60 ) then
		Fuli_NewSalaryTask_Button5:Hide()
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
		Fuli_NewSalaryTask_Button7:Hide()
	end

	-- tr· v« häo l­	
	if DataPool:Lua_GetUpdateTipsFlag( 2 ) == 1 then
		Fuli_NewSalaryTask_Button8 : Show()
	elseif DataPool:Lua_GetUpdateTipsFlag( 2 ) == 0 then
		Fuli_NewSalaryTask_Button8 : Hide()
		nHuiGui   =  - 1
		nSuperSave = nSuperSave -1 
		nZhanLing = nZhanLing -1
	end
	
	-- m®t sung
	if DataPool:Lua_GetUpdateTipsFlag( 3 ) == 1 then
		Fuli_NewSalaryTask_Button9 : Show()
	elseif DataPool:Lua_GetUpdateTipsFlag( 3 ) == 0 then
		Fuli_NewSalaryTask_Button9 : Hide()
		nSuperSaveUp =-1; 
		nZhanLing = nZhanLing -1
	end

	Fuli_NewSalaryTask_Button10:Show()
		if ( nLevel < 30 ) then
			Fuli_NewSalaryTask_Button10:Hide()
			nZhanLing = nZhanLing -1
		end
	
	
	if nSalaryTask ~= -1 then
		Fuli_NewSalaryTask_Button6:SetProperty("UnifiedXPosition", g_ButtonPos[nSalaryTask].x);
		Fuli_NewSalaryTask_Button6:SetProperty("UnifiedYPosition", g_ButtonPos[nSalaryTask].y);
		Fuli_NewSalaryTask_Button6tips:SetProperty("UnifiedXPosition", g_ButtonPos[nSalaryTask].tipx);
		Fuli_NewSalaryTask_Button6tips:SetProperty("UnifiedYPosition", g_ButtonPos[nSalaryTask].tipy);
	end
	
	if nShaoDang ~= -1 then
		Fuli_NewSalaryTask_Button5:SetProperty("UnifiedXPosition", g_ButtonPos[nShaoDang].x);
		Fuli_NewSalaryTask_Button5:SetProperty("UnifiedYPosition", g_ButtonPos[nShaoDang].y);
		Fuli_NewSalaryTask_Button5tips:SetProperty("UnifiedXPosition", g_ButtonPos[nShaoDang].tipx);
		Fuli_NewSalaryTask_Button5tips:SetProperty("UnifiedYPosition", g_ButtonPos[nShaoDang].tipy);
		
	end
	
	if nOneDay ~= -1 then
		Fuli_NewSalaryTask_Button7:SetProperty("UnifiedXPosition", g_ButtonPos[nOneDay].x);
		Fuli_NewSalaryTask_Button7:SetProperty("UnifiedYPosition", g_ButtonPos[nOneDay].y);
		Fuli_NewSalaryTask_Button7tips:SetProperty("UnifiedXPosition", g_ButtonPos[nOneDay].tipx);
		Fuli_NewSalaryTask_Button7tips:SetProperty("UnifiedYPosition", g_ButtonPos[nOneDay].tipy);
		
	end	
	
	if nHuiGui ~= -1 then
		Fuli_NewSalaryTask_Button8:SetProperty("UnifiedXPosition", g_ButtonPos[nHuiGui].x);
		Fuli_NewSalaryTask_Button8:SetProperty("UnifiedYPosition", g_ButtonPos[nHuiGui].y);
		Fuli_NewSalaryTask_Button8tips:SetProperty("UnifiedXPosition", g_ButtonPos[nHuiGui].tipx);
		Fuli_NewSalaryTask_Button8tips:SetProperty("UnifiedYPosition", g_ButtonPos[nHuiGui].tipy);
	end
	
	if nSuperSave ~= -1 then
		Fuli_NewSalaryTask_Button9:SetProperty("UnifiedXPosition", g_ButtonPos[nSuperSave].x);
		Fuli_NewSalaryTask_Button9:SetProperty("UnifiedYPosition", g_ButtonPos[nSuperSave].y);
		Fuli_NewSalaryTask_Button9tips:SetProperty("UnifiedXPosition", g_ButtonPos[nSuperSave].tipx);
		Fuli_NewSalaryTask_Button9tips:SetProperty("UnifiedYPosition", g_ButtonPos[nSuperSave].tipy);
	end

	if nZhanLing ~= -1 then
		Fuli_NewSalaryTask_Button10:SetProperty("UnifiedXPosition", g_ButtonPos[nZhanLing].x);
		Fuli_NewSalaryTask_Button10:SetProperty("UnifiedYPosition", g_ButtonPos[nZhanLing].y);
		Fuli_NewSalaryTask_Button10tips:SetProperty("UnifiedXPosition", g_ButtonPos[nZhanLing].tipx);
		Fuli_NewSalaryTask_Button10tips:SetProperty("UnifiedYPosition", g_ButtonPos[nZhanLing].tipy);
	end
	
	Fuli_NewSalaryTask_Button1:SetCheck(0)
	Fuli_NewSalaryTask_Button2:SetCheck(0)
	Fuli_NewSalaryTask_Button3:SetCheck(0)
	Fuli_NewSalaryTask_Button5:SetCheck(0)
	Fuli_NewSalaryTask_Button6:SetCheck(1)
	Fuli_NewSalaryTask_Button7:SetCheck(0)
	Fuli_NewSalaryTask_Button8:SetCheck(0)
	Fuli_NewSalaryTask_Button9:SetCheck(0)
	
	-- ð±i m¾i ti¬u ði¬m ðö
	if DataPool:Lua_GetUpdateTipsFlag( 0 ) == 0 then
		Fuli_NewSalaryTask_Button7tips : Hide()
	elseif DataPool:Lua_GetUpdateTipsFlag( 0 ) == 1 then
		Fuli_NewSalaryTask_Button7tips : Hide()
	end
	

	--näy sinh cái m¾i ði¬m ðö
	if DataPool:Lua_IsRedPointInUIShow( 41 ) == 1 then
		Fuli_NewSalaryTask_Button1tips : Show()
	elseif DataPool:Lua_IsRedPointInUIShow( 41 ) == 0 then
		Fuli_NewSalaryTask_Button1tips : Hide()
	end

	if DataPool:Lua_IsRedPointInUIShow( 40 ) == 1 then
		Fuli_NewSalaryTask_Button2tips : Show()
	elseif DataPool:Lua_IsRedPointInUIShow( 40 ) == 0 then
		Fuli_NewSalaryTask_Button2tips : Hide()
	end

	if DataPool:Lua_IsRedPointInUIShow( 39 ) == 1 then
		if ( nCharCreateDate < CreateDate ) or ( g_bIsNewServerGiftsForLevelUpValid == 1 )then
			DataPool:Lua_SetRedPointInUIShow(39, 0)
			Fuli_NewSalaryTask_Button3tips : Hide()
		else
			Fuli_NewSalaryTask_Button3tips : Show()
		end
	elseif DataPool:Lua_IsRedPointInUIShow( 39 ) == 0 then
		Fuli_NewSalaryTask_Button3tips : Hide()
	end
	
	if DataPool:Lua_GetDailySeckillFlag() == 1 then
		Fuli_NewSalaryTask_Button5tips : Show()
	else
		Fuli_NewSalaryTask_Button5tips : Hide()
	end
	--Fuli_NewSalaryTask_Button5tips : Hide()
	Fuli_NewSalaryTask_Button6tips : Hide()
	
	
	if DataPool:Lua_GetUpdateTipsFlag( 1 ) == 1 then
		Fuli_NewSalaryTask_Button8tips : Show()
	elseif DataPool:Lua_GetUpdateTipsFlag( 1 ) == 0 then
		Fuli_NewSalaryTask_Button8tips : Hide()		
	end	
	
	if DataPool:Lua_GetUpdateTipsFlag( 4 ) == 1 then
		Fuli_NewSalaryTask_Button9tips : Show()
	elseif DataPool:Lua_GetUpdateTipsFlag( 4 ) == 0 then
		Fuli_NewSalaryTask_Button9tips : Hide()
	end

	if DataPool:Lua_GetUpdateTipsFlag( 5 ) == 1 then
		Fuli_NewSalaryTask_Button10tips : Show()
	elseif DataPool:Lua_GetUpdateTipsFlag( 5 ) == 0 then
		Fuli_NewSalaryTask_Button10tips : Hide()
	end
	
    return
end

function Fuli_NewSalaryTask_OnClosed()
    this:Hide()
    return
end

function Fuli_NewSalaryTask_Button1_Click()
	OpenMonthlySign(1)
	Variable:SetVariable("SelfFuliUIPos", Fuli_NewSalaryTask_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_NewSalaryTask_Button2_Click()
	local nLevel = Player:GetLevel();
	if ( nLevel < 15 ) then
		PushDebugMessage("#{FLRK_160608_10}")
		return
	end
	
	OpenStrongRoadDiaoWen(1)
	
	Variable:SetVariable("SelfFuliUIPos", Fuli_NewSalaryTask_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_NewSalaryTask_Button3_Click()
	OpenQianKunDai(1)
	Variable:SetVariable("SelfFuliUIPos", Fuli_NewSalaryTask_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_NewSalaryTask_Button4_Click()

end

function Fuli_NewSalaryTask_Button5_Click()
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
	Variable:SetVariable("SelfFuliUIPos", Fuli_NewSalaryTask_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_NewSalaryTask_Button6_Click()
	
end

function Fuli_NewSalaryTask_Button7_Click()
	local nLevel = Player:GetLevel();
	if ( nLevel < 15 ) then
		PushDebugMessage("#{MRLB_170623_03}")
		return
	end
	Variable:SetVariable("SelfFuliUIPos", Fuli_NewSalaryTask_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_NewSalaryTask_Button8_Click()
	OpenHuiGui(1)
	Variable:SetVariable("SelfFuliUIPos", Fuli_NewSalaryTask_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_NewSalaryTask_Button9_Click()
	OpenSuperSaveUp(1)
	Variable:SetVariable("SelfFuliUIPos", Fuli_NewSalaryTask_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_NewSalaryTask_Button10_Click()
	local nLevel = Player:GetLevel();
	if( nLevel < 30 ) then
		PushDebugMessage("#{TLZL_190802_03}")	
		return
	end
	OpenZhanLing(1)
	Variable:SetVariable("SelfFuliUIPos", Fuli_NewSalaryTask_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_NewSalaryTask_Bk_Help_Click()
	--PushEvent("OPEN_QUESTFALSE","Fuli_NewSalaryTask")
	PushEvent("OPEN_SWEEPPAGE_QUEST", "Fuli_NewSalaryTask", g_changeUI)
end
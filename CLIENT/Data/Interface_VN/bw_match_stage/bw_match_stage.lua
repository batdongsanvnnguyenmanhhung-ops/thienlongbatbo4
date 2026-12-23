local g_BW_Match_Stage_Frame_UnifiedPosition;

local g_BW_Match_Stage_Star3 = {} --3¿ÅÐÇÐÇ
local g_BW_Match_Stage_Star4 = {} --4¿ÅÐÇÐÇ
--local g_BW_Match_Stage_Star2 = {} --2¿ÅÐÇÐÇ
local g_BW_Match_Stage_Star6 = {} --6¿ÅÐÇÐÇ
local g_BW_Match_Stage_Star8 = {} --8¿ÅÐÇÐÇ
local g_BW_Match_Stage_Star5 = {} --5¿ÅÐÇÐÇ

local g_BW_Match_Stage_Award_DW2_Button = {} --¶ÎÎ»½±Àø°´Å¥
local g_BW_Match_Stage_Award_DW2_ButtonText = {} --¶ÎÎ»½±Àø°´Å¥
local g_BW_Match_Stage_Award_DW2_Tips = {} --¶ÎÎ»½±Àø°´Å¥
local g_BW_Match_Stage_Award_Item_Button = {} --¶ÎÎ»½±Àø°´Å¥
local g_BW_Match_Stage_Award_Item_ButtonEx = {} --¶ÎÎ»½±Àø°´Å¥

local g_Duanwei1_Image = {

	[0] = {
		[1] = "set:BW_Match20 image:BW_que1",
		[2] = "set:BW_Match20 image:BW_que2",
		[3] = "set:BW_Match20 image:BW_que3",
		[4] = "set:BW_Match20 image:BW_que4",
		[5] = "set:BW_Match20 image:BW_que5",
		--[6] = "set:BW_Match20 image:BW_que6",
		[6] = "set:BW_Match20 image:BW_que7",
	},

	[1] = {
		[1] = "set:BW_Match5 image:Match_Eagle1",
		[2] = "set:BW_Match5 image:Match_Eagle2",
		[3] = "set:BW_Match4 image:Match_Eagle3",
		[4] = "set:BW_Match4 image:Match_Eagle4",
		[5] = "set:BW_Match4 image:Match_Eagle5",
	--	[6] = "set:BW_Match4 image:Match_Eagle6",
		[6] = "set:BW_Match3 image:Match_Eagle7",
	},

	[2] = {
		[1] = "set:BW_Match7 image:Match_Dragon1",
		[2] = "set:BW_Match6 image:Match_Dragon2",
		[3] = "set:BW_Match6 image:Match_Dragon3",
		[4] = "set:BW_Match6 image:Match_Dragon4",
		[5] = "set:BW_Match6 image:Match_Dragon5",
	--	[6] = "set:BW_Match5 image:Match_Dragon6",
		[6] = "set:BW_Match5 image:Match_Dragon7",
	},
}

local g_Duanwei1_name = {
	[1] = "#{BWDH_180804_131}",
	[2] = "#{BWDH_180804_132}",
	[3] = "#{BWDH_180804_133}",
	[4] = "#{BWDH_180804_134}",
	[5] = "#{BWDH_180804_135}",
	[6] = "#{BWDH_180804_136}",
}

local g_Duanwei2_Info = {
	[1] = {image="set:BW_Match1 image:Number1", name="#{BWDH_180804_153}"},
	[2] = {image="set:BW_Match1 image:Number2", name="#{BWDH_180804_152}"},
	[3] = {image="set:BW_Match1 image:Number3", name="#{BWDH_180804_151}"},
	[4] = {image="set:BW_Match1 image:Number4", name="#{BWDH_180804_150}"},
	[5] = {image="set:BW_Match1 image:Number5", name="#{BWDH_180804_149}"},
}

local g_FightLevel = {
	[0] = {nameNoColor = "#{BWDH_210908_01}", image="set:BW_Match20 image:queLevel"},
	[1] = {nameNoColor = "#{BWDH_180804_13}", image="set:BW_Match6 image:EagleLevle"},
	[2] = {nameNoColor = "#{BWDH_180804_14}", image="set:BW_Match6 image:DragonLevel"},
	}


local g_Bright_Stars = "set:BW_Match1 image:Bright_Stars"
local g_Gray_Stars = "set:BW_Match1 image:Gray_Stars"

local g_Button_Hover = "set:GuiShiBase image:GuiShiButton02_Hover"
local g_Button_Normal = "set:GuiShiBase image:GuiShiButton02_Normal"

local g_DuanWei_Value =
{
	ShiJian = 1, -- ÊÔ½£
	TingJian = 2, -- Ìý½£
	DouJian = 3, -- ¶·½£
	YuJian = 4, -- Óù½£
	YiJian = 5, -- Òâ½£
	ShenJian = 6, -- Éñ½£
}

local g_WeekAward_Type =
{
	invalid = 0,
	part = 1, -- ²ÎÓë½±Àø
	win = 2, -- Ê¤³¡½±Àø
	--buchang = 3, -- ²¹³¥½±Àø
}
local g_WeekAward_Click = g_WeekAward_Type.invalid
local g_DuanWeiAward_Define = --¶ÎÎ»½±Àø
{
	XBW_DUANWEI_REWARD_INVALID = 0,	--//³õÊ¼Öµ
	
	no_item = -1,	--//Ã»ÓÐ½±Àø
	no_reached = -2,	--//Ã»ÓÐ×Ê¸ñ
	have_get = -3,	--//ÒÑ¾­Áì¹ýÁË
	can_get = 1,	--//¿ÉÒÔÁìÈ¡
}

local g_Item_XuanJiaLing = 39923715 --Ðþ¼×Áî
local g_Item_ChangGeFu = 39923714 --³¤¸ê·û

local g_WeekAward_Part = {  --²ÎÓë½±Àø²ÎÓë´ÎÊý
	[1] = {
		need_cnt=6,
		award = {
			[0]=120, --60-69
			[1]=160, --70-89
			[2]=200, --90-119
		},
		text = "#{BWDH_240315_54}",
	},
	[2] = {
		need_cnt=12,
		award = {
			[0]=180, --60-69
			[1]=240, --70-89
			[2]=300, --90-119
		},	
		text = "#{BWDH_240315_55}",
	},
}

local g_WeekAward_WinCnt = {
	[1] = {
		need_cnt=5,
		text = "#{BWDH_240315_59}",
	},
	[2]	= {
		need_cnt=8,
		text = "#{BWDH_240315_60}",
	},
}
local g_WeekAward_WinInfo = --½±Àø±Ò ³¤¸ê·û Ê¤³¡½±Àø
{
	[1] = -- ÊÔ½£
	{
		[0]={[1]=0, [2]=0}, --60-69
		[1]={[1]=0, [2]=0}, --70-89
		[2]={[1]=0, [2]=0}, --90-119
	},
	[2] = -- Ìý½£
	{
		[0]={[1]=0, [2]=0}, --60-69
		[1]={[1]=0, [2]=0}, --70-89
		[2]={[1]=0, [2]=0}, --90-119
	},
	[3] = -- ¶·½£
	{
		[0]={[1]=0, [2]=3}, --60-69
		[1]={[1]=0, [2]=6}, --70-89
		[2]={[1]=0, [2]=9}, --90-119
	},
	[4] = -- Óù½£
	{
		[0]={[1]=2, [2]=3}, --60-69
		[1]={[1]=4, [2]=6}, --70-89
		[2]={[1]=6, [2]=9}, --90-119
	},
	[5] = -- Òâ½£
	{
		[0]={[1]=4, [2]=6}, --60-69
		[1]={[1]=6, [2]=9}, --70-89
		[2]={[1]=8, [2]=12}, --90-119
	},
	[6] = -- Éñ½£
	{
		[0]={[1]=6, [2]=9}, --60-69
		[1]={[1]=8, [2]=12}, --70-89
		[2]={[1]=10, [2]=15}, --90-119
	},
}

local g_WeekAwardNeedCnt_Ex = 8 --±¾ÖÜÊ¤Àû8³¡¿ÉÒÔÁìÈ¡²¹³¥½±Àø
local g_WeekAward_Ex = --½±Àø±Ò ³¤¸ê·û 
{
	[0]=3, --60-69
	[1]=6, --70-89
	[2]=9, --90-119
}

local g_DuanWeiAward_dw1 = 0
local g_DuanWeiAward_dw2 = 0

local g_DuanWeiAward_Info = {}
--60-69¼¶
g_DuanWeiAward_Info[0] = {
	[1] = { --ÊÃ½£
		[1] = { -- Ò»½×
			item = {
				{id=38001553, num=2,},
				{id=20310168, num=3,},
			},
			PropertySpace=1, --µÀ¾ßÀ¸
			MaterialSpace=1, --²ÄÁÏÀ¸
		},	
	},
	[2] = { --Ìý½£
		[1] = { -- Ò»½×
			item = {
				{id=38001553, num=4,},
				{id=30008034, num=3,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[2] = { -- ¶þ½×
			item = {
				{id=38001553, num=4,},
				{id=30008034, num=3,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[3] = { -- Èý½×
			item = {
				{id=38001553, num=4,},
				{id=30008034, num=3,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
	[3] = { --¶·½£
		[1] = { -- Ò»½×
			item = {
				{id=30503188, num=3,},
				{id=20310175, num=2,},
			},
			PropertySpace=1, --µÀ¾ßÀ¸
			MaterialSpace=1, --²ÄÁÏÀ¸
		},
		[2] = { -- ¶þ½×
			item = {
				{id=30503188, num=3,},
				{id=20310175, num=2,},
			},
			PropertySpace=1, --µÀ¾ßÀ¸
			MaterialSpace=1, --²ÄÁÏÀ¸
		},
		[3] = { -- Èý½×
			item = {
				{id=30503188, num=3,},
				{id=20310175, num=2,},
			},
			PropertySpace=1, --µÀ¾ßÀ¸
			MaterialSpace=1, --²ÄÁÏÀ¸
		},
	},
	[4] = { --Óù½£
		[1] = { -- Ò»½×
			item = {
				{id=20310149, num=5,},
				{id=20310140, num=5,},
			},
			PropertySpace=0, --µÀ¾ßÀ¸
			MaterialSpace=2, --²ÄÁÏÀ¸
		},
		[2] = { -- ¶þ½×
			item = {
				{id=20310131, num=5,},
				{id=20310122, num=5,},
			},
			PropertySpace=0, --µÀ¾ßÀ¸
			MaterialSpace=2, --²ÄÁÏÀ¸
		},
		[3] = { -- Èý½×
			item = {
				{id=20310149, num=5,},
				{id=20310140, num=5,},
			},
			PropertySpace=0, --µÀ¾ßÀ¸
			MaterialSpace=2, --²ÄÁÏÀ¸
		},
		[4] = { -- ËÄ½×
			item = {
				{id=20310131, num=5,},
				{id=20310122, num=5,},
			},
			PropertySpace=0, --µÀ¾ßÀ¸
			MaterialSpace=2, --²ÄÁÏÀ¸
		},
	},
	[5] = { --Òâ½£
		[1] = { -- Ò»½×
			item = {
				{id=38004038, num=1,},
				{id=38000571, num=10,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[2] = { -- ¶þ½×
			item = {
				{id=38004038, num=1,},
				{id=38000571, num=5,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[3] = { -- Èý½×
			item = {
				{id=38004038, num=1,},
			},
			PropertySpace=1, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[4] = { -- ËÄ½×
			item = {
				{id=38004038, num=1,},
			},
			PropertySpace=1, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
	[6] = { --Éñ½£
		[1] = { -- Ò»½×
			item = {
				{id=39910142, num=1,},
				{id=38010095, num=1,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
}


--70-89¼¶
g_DuanWeiAward_Info[1] = {
	[1] = { --ÊÃ½£
		[1] = { -- Ò»½×
			item = {
				{id=38001553, num=3,},
				{id=20310168, num=4,},
			},
			PropertySpace=1, --µÀ¾ßÀ¸
			MaterialSpace=1, --²ÄÁÏÀ¸
		},	
	},
	[2] = { --Ìý½£
		[1] = { -- Ò»½×
			item = {
				{id=38001553, num=5,},
				{id=30008034, num=5,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[2] = { -- ¶þ½×
			item = {
				{id=38001553, num=5,},
				{id=30008034, num=5,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[3] = { -- Èý½×
			item = {
				{id=38001553, num=5,},
				{id=30008034, num=5,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
	[3] = { --¶·½£
		[1] = { -- Ò»½×
			item = {
				{id=38004358, num=3,},
				{id=38004354, num=5,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[2] = { -- ¶þ½×
			item = {
				{id=38004358, num=3,},
				{id=38004354, num=5,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[3] = { -- Èý½×
			item = {
				{id=38004358, num=3,},
				{id=38004354, num=5,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
	[4] = { --Óù½£
		[1] = { -- Ò»½×
			item = {
				{id=38007521, num=5,},
				{id=38007502, num=10,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[2] = { -- ¶þ½×
			item = {
				{id=38007521, num=5,},
				{id=38007502, num=10,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[3] = { -- Èý½×
			item = {
				{id=38007521, num=5,},
				{id=38007502, num=10,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[4] = { -- ËÄ½×
			item = {
				{id=38007521, num=5,},
				{id=38007502, num=10,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
	[5] = { --Òâ½£
		[1] = { -- Ò»½×
			item = {
				{id=38005556, num=1,},
				{id=38004734, num=20,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[2] = { -- ¶þ½×
			item = {
				{id=38005556, num=1,},
				{id=38004734, num=10,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[3] = { -- Èý½×
			item = {
				{id=38005556, num=1,},
			},
			PropertySpace=1, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[4] = { -- ËÄ½×
			item = {
				{id=38005556, num=1,},
			},
			PropertySpace=1, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
	[6] = { --Éñ½£
		[1] = { -- Ò»½×
			item = {
				{id=39910142, num=1,},
				{id=38010095, num=1,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
}


--90-119¼¶
g_DuanWeiAward_Info[2] = {
	[1] = { --ÊÃ½£
		[1] = { -- Ò»½×
			item = {
				{id=38001553, num=4,},
				{id=20310168, num=5,},
			},
			PropertySpace=1, --µÀ¾ßÀ¸
			MaterialSpace=1, --²ÄÁÏÀ¸
		},	
	},
	[2] = { --Ìý½£
		[1] = { -- Ò»½×
			item = {
				{id=38001553, num=8,},
				{id=30008034, num=8,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[2] = { -- ¶þ½×
			item = {
				{id=38001553, num=8,},
				{id=30008034, num=8,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[3] = { -- Èý½×
			item = {
				{id=38001553, num=8,},
				{id=30008034, num=8,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
	[3] = { --¶·½£
		[1] = { -- Ò»½×
			item = {
				{id=38004358, num=5,},
				{id=38004354, num=10,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[2] = { -- ¶þ½×
			item = {
				{id=38004358, num=5,},
				{id=38004354, num=10,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[3] = { -- Èý½×
			item = {
				{id=38004358, num=5,},
				{id=38004354, num=10,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
	[4] = { --Óù½£
		[1] = { -- Ò»½×
			item = {
				{id=38007521, num=8,},
				{id=38007502, num=15,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[2] = { -- ¶þ½×
			item = {
				{id=38007521, num=8,},
				{id=38007502, num=15,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[3] = { -- Èý½×
			item = {
				{id=38007521, num=8,},
				{id=38007502, num=15,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[4] = { -- ËÄ½×
			item = {
				{id=38007521, num=8,},
				{id=38007502, num=15,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
	[5] = { --Òâ½£
		[1] = { -- Ò»½×
			item = {
				{id=38005556, num=1,},
				{id=38004734, num=20,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[2] = { -- ¶þ½×
			item = {
				{id=38005556, num=1,},
				{id=38004734, num=10,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[3] = { -- Èý½×
			item = {
				{id=38005556, num=1,},
			},
			PropertySpace=1, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
		[4] = { -- ËÄ½×
			item = {
				{id=38005556, num=1,},
			},
			PropertySpace=1, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
	[6] = { --Éñ½£
		[1] = { -- Ò»½×
			item = {
				{id=39910142, num=1,},
				{id=38010095, num=1,},
			},
			PropertySpace=2, --µÀ¾ßÀ¸
			MaterialSpace=0, --²ÄÁÏÀ¸
		},
	},
}


function BW_Match_Stage_PreLoad()
	this:RegisterEvent("XBW_SELF_DETAIL_UPDATE_2018", true)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function BW_Match_Stage_OnLoad()
	g_BW_Match_Stage_Frame_UnifiedPosition = BW_Match_Stage_Frame:GetProperty("UnifiedPosition");

	g_BW_Match_Stage_Star3[1] = BW_Match_Stage_Star1
	g_BW_Match_Stage_Star3[2] = BW_Match_Stage_Star2
	g_BW_Match_Stage_Star3[3] = BW_Match_Stage_Star3

	g_BW_Match_Stage_Star4[1] = BW_Match_Stage_Star1_1
	g_BW_Match_Stage_Star4[2] = BW_Match_Stage_Star1_2
	g_BW_Match_Stage_Star4[3] = BW_Match_Stage_Star1_3
	g_BW_Match_Stage_Star4[4] = BW_Match_Stage_Star1_4

  -- g_BW_Match_Stage_Star2[1] = BW_Match_Stage_Star2_1
  -- g_BW_Match_Stage_Star2[2] = BW_Match_Stage_Star2_2

	g_BW_Match_Stage_Star6[1] = BW_Match_Stage_Star6_1
	g_BW_Match_Stage_Star6[2] = BW_Match_Stage_Star6_2
	g_BW_Match_Stage_Star6[3] = BW_Match_Stage_Star6_3
	g_BW_Match_Stage_Star6[4] = BW_Match_Stage_Star6_4
	g_BW_Match_Stage_Star6[5] = BW_Match_Stage_Star6_5
	g_BW_Match_Stage_Star6[6] = BW_Match_Stage_Star6_6

	g_BW_Match_Stage_Star8[1] = BW_Match_Stage_Star8_1
	g_BW_Match_Stage_Star8[2] = BW_Match_Stage_Star8_2
	g_BW_Match_Stage_Star8[3] = BW_Match_Stage_Star8_3
	g_BW_Match_Stage_Star8[4] = BW_Match_Stage_Star8_4
	g_BW_Match_Stage_Star8[5] = BW_Match_Stage_Star8_5
	g_BW_Match_Stage_Star8[6] = BW_Match_Stage_Star8_6
	g_BW_Match_Stage_Star8[7] = BW_Match_Stage_Star8_7
	g_BW_Match_Stage_Star8[8] = BW_Match_Stage_Star8_8

	g_BW_Match_Stage_Star5[1] = BW_Match_Stage_Star5_1
	g_BW_Match_Stage_Star5[2] = BW_Match_Stage_Star5_2
	g_BW_Match_Stage_Star5[3] = BW_Match_Stage_Star5_3
	g_BW_Match_Stage_Star5[4] = BW_Match_Stage_Star5_4
	g_BW_Match_Stage_Star5[5] = BW_Match_Stage_Star5_5

	g_BW_Match_Stage_Award_DW2_Button[1] = BW_Match_Stage_StageRight_RewardTitle1
	g_BW_Match_Stage_Award_DW2_Button[2] = BW_Match_Stage_StageRight_RewardTitle2
	g_BW_Match_Stage_Award_DW2_Button[3] = BW_Match_Stage_StageRight_RewardTitle3
	g_BW_Match_Stage_Award_DW2_Button[4] = BW_Match_Stage_StageRight_RewardTitle4
	
	g_BW_Match_Stage_Award_DW2_ButtonText[1] = BW_Match_Stage_StageRight_RewardTitle1_Text
	g_BW_Match_Stage_Award_DW2_ButtonText[2] = BW_Match_Stage_StageRight_RewardTitle2_Text
	g_BW_Match_Stage_Award_DW2_ButtonText[3] = BW_Match_Stage_StageRight_RewardTitle3_Text
	g_BW_Match_Stage_Award_DW2_ButtonText[4] = BW_Match_Stage_StageRight_RewardTitle4_Text

	g_BW_Match_Stage_Award_DW2_Tips[1] = BW_Match_Stage_StageRight_RewardTitle1_Tips
	g_BW_Match_Stage_Award_DW2_Tips[2] = BW_Match_Stage_StageRight_RewardTitle2_Tips
	g_BW_Match_Stage_Award_DW2_Tips[3] = BW_Match_Stage_StageRight_RewardTitle3_Tips
	g_BW_Match_Stage_Award_DW2_Tips[4] = BW_Match_Stage_StageRight_RewardTitle4_Tips

	g_BW_Match_Stage_Award_Item_Button[1] = BW_Match_Stage_StageRight_Reward_Icon1
	g_BW_Match_Stage_Award_Item_Button[2] = BW_Match_Stage_StageRight_Reward_Icon2
	g_BW_Match_Stage_Award_Item_ButtonEx[1] = BW_Match_Stage_StageRight_Reward_Icon3
  
	BW_Match_Stage_StageRight_Reward_Select:ComboBoxAddItem( "Thí Kiªm", 0);--ÊÔ½£
	BW_Match_Stage_StageRight_Reward_Select:ComboBoxAddItem( "Thính Kiªm", 1);--Ìý½£
	BW_Match_Stage_StageRight_Reward_Select:ComboBoxAddItem( "Ð¤u Kiªm", 2);--¶·½£
	BW_Match_Stage_StageRight_Reward_Select:ComboBoxAddItem( "Ngñ Kiªm", 3);--Óù½£
	BW_Match_Stage_StageRight_Reward_Select:ComboBoxAddItem( "Ý Kiªm", 4);--Òâ½£
	BW_Match_Stage_StageRight_Reward_Select:ComboBoxAddItem( "Th¥n Kiªm", 5);--Éñ½£
end

-- OnEvent
function BW_Match_Stage_OnEvent(event)
	--
	if (event == "XBW_SELF_DETAIL_UPDATE_2018") then

		local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )
		if levelIndex < 0 or levelIndex >= BWDH2018:GetMaxLevelIndex() then
			return
		end

		local isUpdate = 0
		if this:IsVisible() == true then
			isUpdate = 1
		end

		BW_Match_Stage_UpdateSelf_Top(isUpdate)
		BW_Match_Stage_UpdateSelf_Other(isUpdate)
		this:Show()

	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		BW_Match_StageFrame_CloseWindow()
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	elseif (event == "ADJEST_UI_POS" ) then
		BW_Match_Stage_Frame_On_ResetPos()
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		BW_Match_Stage_Frame_On_ResetPos()
	end
end

function BW_Match_Stage_Init( )
	BW_Match_Stage_DragTitleBK:SetText("")

	BW_Match_Stage_StageLeft_Text1:SetText("")
	BW_Match_Stage_StageLeft_Text2:SetText("")
	BW_Match_Stage_StarSet:Hide()
	BW_Match_Stage_StarSet1:Hide()
	BW_Match_Stage_StarSet3:Hide()
	--BW_Match_Stage_StarSet2:Hide()
	BW_Match_Stage_StarSet6:Hide()
	BW_Match_Stage_StarSet8:Hide()
	BW_Match_Stage_StarSet5:Hide()

	BW_Match_Stage_StageRight_Text1_1:SetText("")
	BW_Match_Stage_StageRight_Text2_1:SetText("")
	BW_Match_Stage_StageRight_Text3_1:SetText("")
	BW_Match_Stage_StageRight_Text4_1:SetText("")
end

function BW_Match_Stage_UpdateSelf_Other( isUpdate )

	BW_Match_Stage_Init()

	local name = Player:GetName( )
	local text = ScriptGlobal_Format("#{BWDH_180804_26}", name)
	BW_Match_Stage_DragTitle:SetText(text)

	local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )
	BW_Match_Stage_Client_FrameLeftTitle:SetProperty("Image", g_FightLevel[levelIndex].image)

	--´ó¶ÎÎ»
	local nCurDuanWei1 = Player:Lua_GetXbwData_2018( "CuruanWei1" )
	BW_Match_Stage_StageLeft_Image:SetProperty("Image", g_Duanwei1_Image[levelIndex][nCurDuanWei1])

	--Ð¡¶ÎÎ»
	local nCurDuanWei2 = Player:Lua_GetXbwData_2018( "CuruanWei2" )
	if nCurDuanWei1 ~= g_DuanWei_Value.ShenJian then
		BW_Match_Stage_StageLeft_Text1:SetProperty("Image", g_Duanwei2_Info[nCurDuanWei2].image)
		BW_Match_Stage_StageLeft_Text1:Show()
	else
		BW_Match_Stage_StageLeft_Text1:Hide()
	end

	local text2 = ""
	if nCurDuanWei1 < g_DuanWei_Value.ShenJian then
		text2 = ScriptGlobal_Format("#{BWDH_180804_154}", g_Duanwei1_name[nCurDuanWei1], g_Duanwei2_Info[nCurDuanWei2].name)
	else
		text2 = "#{BWDH_180804_155}"
	end
	BW_Match_Stage_StageLeft_Text2:SetText(text2)

	--ÐÇÐÇ
	local nCurDuanWei3 = Player:Lua_GetXbwData_2018( "CuruanWei3" )
	if nCurDuanWei3 == nil then
		return
	end

	local nMaxDuanWei3 = BWDH2018:GetXbwDuanweinfo2018(nCurDuanWei1, nCurDuanWei2)
	if  nCurDuanWei1 == g_DuanWei_Value.ShenJian then --ÍõÕß
		BW_Match_Stage_StarSet3:Show()
		BW_Match_Stage_Star3_1:SetProperty("Image", g_Bright_Stars)
		BW_Match_Stage_Star3_1:SetToolTip("#{BWDH_180804_31}")
		BW_Match_Stage_Star3Text:SetText(tostring(nCurDuanWei3))

	-- elseif nMaxDuanWei3 == 2 then
		-- BW_Match_Stage_StarSet2:Show()
		-- for i=1,nMaxDuanWei3 do
			-- if i <= nCurDuanWei3 then
				-- g_BW_Match_Stage_Star2[i]:SetProperty("Image", g_Bright_Stars)
			-- else
				-- g_BW_Match_Stage_Star2[i]:SetProperty("Image", g_Gray_Stars)
			-- end
			-- g_BW_Match_Stage_Star2[i]:SetToolTip("#{BWDH_180804_31}")
		-- end

	elseif nMaxDuanWei3 == 3 then
		BW_Match_Stage_StarSet:Show()
		for i=1,nMaxDuanWei3 do
			if i <= nCurDuanWei3 then
				g_BW_Match_Stage_Star3[i]:SetProperty("Image", g_Bright_Stars)
			else
				g_BW_Match_Stage_Star3[i]:SetProperty("Image", g_Gray_Stars)
			end
			g_BW_Match_Stage_Star3[i]:SetToolTip("#{BWDH_180804_31}")
		end

	elseif nMaxDuanWei3 == 4 then
		BW_Match_Stage_StarSet1:Show()
		for i=1,nMaxDuanWei3 do
			if i <= nCurDuanWei3 then
				g_BW_Match_Stage_Star4[i]:SetProperty("Image", g_Bright_Stars)
			else
				g_BW_Match_Stage_Star4[i]:SetProperty("Image", g_Gray_Stars)
			end
			g_BW_Match_Stage_Star4[i]:SetToolTip("#{BWDH_180804_31}")
		end
	elseif nMaxDuanWei3 == 6 then
		BW_Match_Stage_StarSet6:Show()
		for i=1,nMaxDuanWei3 do
			if i <= nCurDuanWei3 then
				g_BW_Match_Stage_Star6[i]:SetProperty("Image", g_Bright_Stars)
			else
				g_BW_Match_Stage_Star6[i]:SetProperty("Image", g_Gray_Stars)
			end
			g_BW_Match_Stage_Star6[i]:SetToolTip("#{BWDH_180804_31}")
		end
	elseif nMaxDuanWei3 == 8 then
		BW_Match_Stage_StarSet8:Show()
		for i=1,nMaxDuanWei3 do
			if i <= nCurDuanWei3 then
				g_BW_Match_Stage_Star8[i]:SetProperty("Image", g_Bright_Stars)
			else
				g_BW_Match_Stage_Star8[i]:SetProperty("Image", g_Gray_Stars)
			end
			g_BW_Match_Stage_Star8[i]:SetToolTip("#{BWDH_180804_31}")
		end
	elseif nMaxDuanWei3 == 5 then
		BW_Match_Stage_StarSet5:Show()
		for i=1,nMaxDuanWei3 do
			if i <= nCurDuanWei3 then
				g_BW_Match_Stage_Star5[i]:SetProperty("Image", g_Bright_Stars)
			else
				g_BW_Match_Stage_Star5[i]:SetProperty("Image", g_Gray_Stars)
			end
			g_BW_Match_Stage_Star5[i]:SetToolTip("#{BWDH_180804_31}")
		end
	end

	--±¾ÖÜ²ÎÓë´ÎÊý
	local nCurWeekTotalCnt = Player:Lua_GetXbwData_2018( "CurWeekTotalCnt" )
	local text = ScriptGlobal_Format("#{SXTZ_210510_24}", nCurWeekTotalCnt)
	BW_Match_Stage_StageRight_Text1_1:SetText( text )

	--Èü¼¾µÄ²ÎÓë´ÎÊý
	local nSeasonPartCnt = Player:Lua_GetXbwData_2018( "SeasonPartCnt" )
	local text = ScriptGlobal_Format("#{SXTZ_210510_24}", nSeasonPartCnt)
	BW_Match_Stage_StageRight_Text2_1:SetText( text )

	--Èü¼¾Ê¤ÂÊ
	if nSeasonPartCnt == 0 then
		local text = ScriptGlobal_Format("#{SXTZ_210510_24}", "Không")
		BW_Match_Stage_StageRight_Text3_1:SetText(text)
	else
		local nSeasonWinCnt = Player:Lua_GetXbwData_2018( "SeasonWinCnt" )
		local result = math.floor( (nSeasonWinCnt/nSeasonPartCnt) * 100 )
		local text6 = ScriptGlobal_Format("#{BWDH_180804_35}", tostring(result))
		BW_Match_Stage_StageRight_Text3_1:SetText(text6)
	end

	--Èü¼¾×î¸ßÁ¬Ê¤³¡´Î
	local nSeasonConWinCnt = Player:Lua_GetXbwData_2018( "SeasonConWinCnt" )
	local text = ScriptGlobal_Format("#{SXTZ_210510_24}", nSeasonConWinCnt)
	BW_Match_Stage_StageRight_Text4_1:SetText(text)

	--Ãû½£±Ò
	local nDaiBi = 0
	if nCurDuanWei1 == g_DuanWei_Value.ShenJian then
		if nCurDuanWei3 >= 3 then
			nDaiBi = math.floor(nCurDuanWei3/3)
		end
	end
	local textDaiBi = ScriptGlobal_Format("#{BWDH_240315_50}", tostring(nDaiBi))
	BW_Match_Stage_StageRight_Text6:SetText(textDaiBi)

	--ÖÜ½±Àø
	BW_Match_Stage_Show_WeekAward(isUpdate)

	--¶ÎÎ»½±Àø
	BW_Match_Stage_ShowDuanWeiReward()
end

function BW_Match_Stage_UpdateSelf_Top( isUpdate )

	--BW_Match_Stage_StageRight_Image7:Show()
	--BW_Match_Stage_StageRight_Image8:Hide()

	BW_Match_Stage_Client_FrameTitle:SetText("")
	BW_Match_Stage_StageRight_Text7:SetText("")
	--BW_Match_Stage_StageRight_Text7_1:SetText("")
	--BW_Match_Stage_StageRightTop_Help:Hide()
	--BW_Match_Stage_Have:Show()

	local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )

	--±¾Èü¼¾½«ÓÚxÄêxÔÂxÈÕ½áÊø
	local curDay = tonumber(DataPool:GetServerDayTime());
	local nIndex,seasonBeg,weekAwardExEnd,seasonEnd = BWDH2018:GetXbwGetRecentSeasonInfo2018(curDay)

	if nIndex == nil then
		local textTitle = ScriptGlobal_Format("#{BWDH_180804_192}", tostring(1))
		BW_Match_Stage_Client_FrameTitle:SetText(textTitle)
		BW_Match_Stage_StageRight_Text7:SetText("#{BWDH_180804_184}")

	elseif curDay <= seasonEnd then
		local year = math.floor(seasonEnd/10000)
		local month = math.mod( math.floor( seasonEnd / 100 ), 100 )
		local day = math.mod( seasonEnd, 100 )

		local textTitle = ScriptGlobal_Format("#{BWDH_180804_192}", tostring(nIndex+1))
		BW_Match_Stage_Client_FrameTitle:SetText(textTitle)

		local text3 = ScriptGlobal_Format("#{BWDH_180804_27}", tostring(year), tostring(month), tostring(day))
		BW_Match_Stage_StageRight_Text7:SetText(text3)
		--BW_Match_Stage_StageRight_Text7:SetText("")
	else
		local textTitle = ScriptGlobal_Format("#{BWDH_180804_192}", tostring(nIndex+1))
		BW_Match_Stage_Client_FrameTitle:SetText(textTitle)

		local text4 = ScriptGlobal_Format("#{BWDH_180804_156}", tostring(nIndex+1))
		BW_Match_Stage_StageRight_Text7:SetText(text4)
	end
end


function BW_Match_Stage_Show_WeekAward(isUpdate)
	-- local isButton = BW_Match_Stage_IsShowButton_WeekEx()
	-- if isButton == 0 then
		-- BW_Match_Stage_StageLeft_RewardTitle3:Hide()
		-- BW_Match_Stage_StageLeft_RewardTitle3_Text:Hide()
	-- else
		-- BW_Match_Stage_StageLeft_RewardTitle3:Show()
		-- BW_Match_Stage_StageLeft_RewardTitle3_Text:Show()
	-- end
	
	-- local isTips = BW_Match_Stage_IsShowTips_WeekEx()
	-- if isTips == 0 then
		-- BW_Match_Stage_StageLeft_RewardTitle3_Tips:Hide()
	-- else
		-- BW_Match_Stage_StageLeft_RewardTitle3_Tips:Show()
	-- end
	
	local isTips = BW_Match_Stage_IsShowTips_WeekPart(1)
	local isTips2 = BW_Match_Stage_IsShowTips_WeekPart(2)
	if isTips == 1 or isTips2 == 1 then
		BW_Match_Stage_StageLeft_RewardTitle1_Tips:Show()
	else
		BW_Match_Stage_StageLeft_RewardTitle1_Tips:Hide()
	end
	
	local isTips = BW_Match_Stage_IsShowTips_WeekWin(1)
	local isTips2 = BW_Match_Stage_IsShowTips_WeekWin(2)
	if isTips == 1 or isTips2 == 1 then
		BW_Match_Stage_StageLeft_RewardTitle2_Tips:Show()
	else
		BW_Match_Stage_StageLeft_RewardTitle2_Tips:Hide()
	end
	
	if isUpdate == 1 then
		-- if g_WeekAward_Click == g_WeekAward_Type.buchang then
			-- BW_Match_Stage_Show_WeekEx_Clicked()
		if g_WeekAward_Click == g_WeekAward_Type.win then
			BW_Match_Stage_Show_WeekWin_Clicked()
		elseif g_WeekAward_Click == g_WeekAward_Type.part then
			BW_Match_Stage_Show_WeekPart_Clicked()
		else
			BW_Match_Stage_Show_WeekPart_Clicked()
		end
	else
		BW_Match_Stage_Show_WeekPart_Clicked()
	end	
end

--Êó±êµã»÷ÊÂ¼þ
function BW_Match_Stage_Show_WeekPart_Clicked()
	local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )
	if levelIndex < 0 or levelIndex >= BWDH2018:GetMaxLevelIndex() then
		return
	end
	
	BW_Match_Stage_StageLeft_RewardTitle1:SetProperty("NormalImage", g_Button_Hover)
	BW_Match_Stage_StageLeft_RewardTitle2:SetProperty("NormalImage", g_Button_Normal)
	--BW_Match_Stage_StageLeft_RewardTitle3:SetProperty("NormalImage", g_Button_Normal)
	
	BW_Match_Stage_StageLeft_RewardBk:Show()
	BW_Match_Stage_StageLeft_RewardBk_One:Hide()

	local isTips = BW_Match_Stage_IsShowTips_WeekPart(1)
	if isTips == 1 then
		BW_Match_Stage_StageLeft_RewardBtn01_Tips:Show()
	else
		BW_Match_Stage_StageLeft_RewardBtn01_Tips:Hide()
	end

	local isTips2 = BW_Match_Stage_IsShowTips_WeekPart(2)
	if isTips2 == 1 then
		BW_Match_Stage_StageLeft_RewardBtn02_Tips:Show()
	else
		BW_Match_Stage_StageLeft_RewardBtn02_Tips:Hide()
	end

	local itemNum = g_WeekAward_Part[1].award[levelIndex]
	BW_Match_Stage_StageLeft_Reward_Icon2_Num:SetText(itemNum)
	local theAction = DataPool:CreateActionItemForShow(g_Item_XuanJiaLing, 1)
	if theAction:GetID() ~= 0 then
		BW_Match_Stage_StageLeft_Reward_Icon2:SetActionItem(theAction:GetID())
	end
	
	local itemNum = g_WeekAward_Part[2].award[levelIndex]
	BW_Match_Stage_StageLeft_Reward_Icon1_Num:SetText(itemNum)
	local theAction = DataPool:CreateActionItemForShow(g_Item_XuanJiaLing, 1)
	if theAction:GetID() ~= 0 then
		BW_Match_Stage_StageLeft_Reward_Icon1:SetActionItem(theAction:GetID())
	end
		
	BW_Match_Stage_StageLeft_Reward_Icon1_Text:SetText(g_WeekAward_Part[1].text)
	BW_Match_Stage_StageLeft_Reward_Icon2_Text:SetText(g_WeekAward_Part[2].text)
	
	--ÄúÒÑÁìÈ¡¹ý½±ÀøÁË
	local total_6, total_12, win_4, win_8, ex_8 = BW_Match_Stage_GetWeekRewardData()
	if total_6 >= 1 then
		BW_Match_Stage_StageLeft_RewardBtn01:SetText("#{BWDH_240315_71}")
		BW_Match_Stage_StageLeft_RewardBtn01:Disable()
	else
		BW_Match_Stage_StageLeft_RewardBtn01:SetText("#{BWDH_240315_70}")
		BW_Match_Stage_StageLeft_RewardBtn01:Enable()
	end

	if total_12 >= 1 then
		BW_Match_Stage_StageLeft_RewardBtn02:SetText("#{BWDH_240315_71}")
		BW_Match_Stage_StageLeft_RewardBtn02:Disable()
	else
		BW_Match_Stage_StageLeft_RewardBtn02:SetText("#{BWDH_240315_70}")
		BW_Match_Stage_StageLeft_RewardBtn02:Enable()
	end
	g_WeekAward_Click = g_WeekAward_Type.part
end

function BW_Match_Stage_Show_WeekWin_Clicked()
	local nCurDuanWei1 = Player:Lua_GetXbwData_2018( "CuruanWei1" )
	if nCurDuanWei1 < g_DuanWei_Value.DouJian then
		PushDebugMessage("#{BWDH_240315_86}")
		return
	end

	local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )
	if levelIndex < 0 or levelIndex >= BWDH2018:GetMaxLevelIndex() then
		return
	end
	
	local dw_award_info = g_WeekAward_WinInfo[nCurDuanWei1]
	if dw_award_info == nil then
		return
	end

	local level_award_info = dw_award_info[levelIndex]
	if level_award_info == nil then
		return
	end
	
	BW_Match_Stage_StageLeft_RewardTitle1:SetProperty("NormalImage", g_Button_Normal)
	BW_Match_Stage_StageLeft_RewardTitle2:SetProperty("NormalImage", g_Button_Hover)
	--BW_Match_Stage_StageLeft_RewardTitle3:SetProperty("NormalImage", g_Button_Normal)
	
	if nCurDuanWei1 == g_DuanWei_Value.DouJian then
		BW_Match_Stage_StageLeft_RewardBk:Hide()
		BW_Match_Stage_StageLeft_RewardBk_One:Show()

		local isTips = BW_Match_Stage_IsShowTips_WeekWin(2)
		if isTips == 1 then
			BW_Match_Stage_StageLeft_RewardBtn_Tips:Show()
		else
			BW_Match_Stage_StageLeft_RewardBtn_Tips:Hide()
		end

		local addChangGeFu = level_award_info[2]
		local theAction = DataPool:CreateActionItemForShow(g_Item_ChangGeFu, addChangGeFu)
		if theAction:GetID() ~= 0 then
			BW_Match_Stage_StageLeft_Reward_Icon:SetActionItem(theAction:GetID())
		end
		
		--ÄúÒÑÁìÈ¡¹ý½±ÀøÁË
		local total_6, total_12, win_4, win_8, ex_8 = BW_Match_Stage_GetWeekRewardData()
		if win_8 >= 1 then
			BW_Match_Stage_StageLeft_RewardBtn:SetText("#{BWDH_240315_71}")
			BW_Match_Stage_StageLeft_RewardBtn:Disable()
		else
			BW_Match_Stage_StageLeft_RewardBtn:SetText("#{BWDH_240315_70}")
			BW_Match_Stage_StageLeft_RewardBtn:Enable()
		end
	else
		BW_Match_Stage_StageLeft_RewardBk:Show()
		BW_Match_Stage_StageLeft_RewardBk_One:Hide()

		local isTips = BW_Match_Stage_IsShowTips_WeekWin(1)
		if isTips == 1 then
			BW_Match_Stage_StageLeft_RewardBtn01_Tips:Show()
		else
			BW_Match_Stage_StageLeft_RewardBtn01_Tips:Hide()
		end

		local isTips2 = BW_Match_Stage_IsShowTips_WeekWin(2)
		if isTips2 == 1 then
			BW_Match_Stage_StageLeft_RewardBtn02_Tips:Show()
		else
			BW_Match_Stage_StageLeft_RewardBtn02_Tips:Hide()
		end

		local addChangGeFu = level_award_info[1]
		BW_Match_Stage_StageLeft_Reward_Icon2_Num:SetText(addChangGeFu)
		local theAction = DataPool:CreateActionItemForShow(g_Item_ChangGeFu, 1)
		if theAction:GetID() ~= 0 then
			BW_Match_Stage_StageLeft_Reward_Icon2:SetActionItem(theAction:GetID())
		end
	
		local addChangGeFu = level_award_info[2]
		BW_Match_Stage_StageLeft_Reward_Icon1_Num:SetText(addChangGeFu)
		local theAction = DataPool:CreateActionItemForShow(g_Item_ChangGeFu, 1)
		if theAction:GetID() ~= 0 then
			BW_Match_Stage_StageLeft_Reward_Icon1:SetActionItem(theAction:GetID())
		end
	
		BW_Match_Stage_StageLeft_Reward_Icon1_Text:SetText(g_WeekAward_WinCnt[1].text)
		BW_Match_Stage_StageLeft_Reward_Icon2_Text:SetText(g_WeekAward_WinCnt[2].text)
	
		--ÄúÒÑÁìÈ¡¹ý½±ÀøÁË
		local total_6, total_12, win_4, win_8, ex_8 = BW_Match_Stage_GetWeekRewardData()
		if win_4 >= 1 then
			BW_Match_Stage_StageLeft_RewardBtn01:SetText("#{BWDH_240315_71}")
			BW_Match_Stage_StageLeft_RewardBtn01:Disable()
		else
			BW_Match_Stage_StageLeft_RewardBtn01:SetText("#{BWDH_240315_70}")
			BW_Match_Stage_StageLeft_RewardBtn01:Enable()
		end

		if win_8 >= 1 then
			BW_Match_Stage_StageLeft_RewardBtn02:SetText("#{BWDH_240315_71}")
			BW_Match_Stage_StageLeft_RewardBtn02:Disable()
		else
			BW_Match_Stage_StageLeft_RewardBtn02:SetText("#{BWDH_240315_70}")
			BW_Match_Stage_StageLeft_RewardBtn02:Enable()
		end
	end
	g_WeekAward_Click = g_WeekAward_Type.win
end

-- function BW_Match_Stage_Show_WeekEx_Clicked()
	-- local nCurDuanWei1 = Player:Lua_GetXbwData_2018( "CuruanWei1" )
	-- if nCurDuanWei1 >= g_DuanWei_Value.DouJian then
		-- return
	-- end
	
	-- local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )
	-- if levelIndex < 0 or levelIndex >= BWDH2018:GetMaxLevelIndex() then
		-- return
	-- end

	-- BW_Match_Stage_StageLeft_RewardTitle1:SetProperty("NormalImage", g_Button_Normal)
	-- BW_Match_Stage_StageLeft_RewardTitle2:SetProperty("NormalImage", g_Button_Normal)
	-- BW_Match_Stage_StageLeft_RewardTitle3:SetProperty("NormalImage", g_Button_Hover)
	
	-- BW_Match_Stage_StageLeft_RewardBk:Hide()
	-- BW_Match_Stage_StageLeft_RewardBk_One:Show()

	-- local isTips = BW_Match_Stage_IsShowTips_WeekEx()
	-- if isTips == 1 then
		-- BW_Match_Stage_StageLeft_RewardBtn_Tips:Show()
	-- else
		-- BW_Match_Stage_StageLeft_RewardBtn_Tips:Hide()
	-- end

	-- local addChangGeFu = g_WeekAward_Ex[levelIndex]
	-- local theAction = DataPool:CreateActionItemForShow(g_Item_ChangGeFu, addChangGeFu)
	-- if theAction:GetID() ~= 0 then
		-- BW_Match_Stage_StageLeft_Reward_Icon:SetActionItem(theAction:GetID())
	-- end
		
	-- --ÄúÒÑÁìÈ¡¹ý½±ÀøÁË
	-- local total_6, total_12, win_4, win_8, ex_8 = BW_Match_Stage_GetWeekRewardData()
	-- if ex_8 >= 1 then
		-- BW_Match_Stage_StageLeft_RewardBtn:SetText("#{BWDH_240315_71}")
		-- BW_Match_Stage_StageLeft_RewardBtn:Disable()
	-- else
		-- BW_Match_Stage_StageLeft_RewardBtn:SetText("#{BWDH_240315_70}")
		-- BW_Match_Stage_StageLeft_RewardBtn:Enable()
	-- end

	-- g_WeekAward_Click = g_WeekAward_Type.buchang
-- end

function BW_Match_Stage_GetWeekAward_Clicked(index)
	-- if g_WeekAward_Click == g_WeekAward_Type.buchang then
		-- BW_Match_Stage_GetWeekAwardEx(index)
	if g_WeekAward_Click == g_WeekAward_Type.win then
		BW_Match_Stage_GetWeekWin(index)
	elseif g_WeekAward_Click == g_WeekAward_Type.part then
		BW_Match_Stage_GetWeekPart(index)
	end
end

function BW_Match_Stage_GetWeekPart(index)
	--- ½ÇÉ«µ±Ç°Î´´¦ÓÚÈ«³ÁÃÔ»ò°ë³ÁÃÔ×´Ì¬£»
	if IsInFatigueState() <= 0 then
		PushDebugMessage( "#{FCMX_90609_22}" )
		return
	end

	local curDay = tonumber(DataPool:GetServerDayTime())
	local nIndex,seasonBeg,weekAwardExEnd,seasonEnd = BWDH2018:GetXbwGetRecentSeasonInfo2018(curDay)
	if nIndex == nil then
		PushDebugMessage("#{BWDH_180804_209}")
		return
	end
	if curDay > seasonEnd then
		local tips = ScriptGlobal_Format("#{BWDH_180804_107}", tostring(nIndex+1))
		PushDebugMessage(tips)
		return
	end

	local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )
	if levelIndex < 0 or levelIndex >= BWDH2018:GetMaxLevelIndex() then
		PushDebugMessage( "#{BWDH_180804_114}" )
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("TryToTakePrize_Week_Part")
		Set_XSCRIPT_ScriptID(999246)
		Set_XSCRIPT_Parameter(0, index)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end


function BW_Match_Stage_GetWeekWin(index)
	--- ½ÇÉ«µ±Ç°Î´´¦ÓÚÈ«³ÁÃÔ»ò°ë³ÁÃÔ×´Ì¬£»
	if IsInFatigueState() <= 0 then
		PushDebugMessage( "#{FCMX_90609_22}" )
		return
	end

	local curDay = tonumber(DataPool:GetServerDayTime())
	local nIndex,seasonBeg,weekAwardExEnd,seasonEnd = BWDH2018:GetXbwGetRecentSeasonInfo2018(curDay)
	if nIndex == nil then
		PushDebugMessage("#{BWDH_180804_209}")
		return
	end
	if curDay > seasonEnd then
		local tips = ScriptGlobal_Format("#{BWDH_180804_107}", tostring(nIndex+1))
		PushDebugMessage(tips)
		return
	end

	local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )
	if levelIndex < 0 or levelIndex >= BWDH2018:GetMaxLevelIndex() then
		PushDebugMessage( "#{BWDH_180804_114}" )
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("TryToTakePrize_Week_Win")
		Set_XSCRIPT_ScriptID(999246)
		Set_XSCRIPT_Parameter(0, index)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end


-- function BW_Match_Stage_GetWeekAwardEx(index)
	-- --- ½ÇÉ«µ±Ç°Î´´¦ÓÚÈ«³ÁÃÔ»ò°ë³ÁÃÔ×´Ì¬£»
	-- if IsInFatigueState() <= 0 then
		-- PushDebugMessage( "#{FCMX_90609_22}" )
		-- return
	-- end

	-- local curDay = tonumber(DataPool:GetServerDayTime())
	-- local nIndex,seasonBeg,weekAwardExEnd,seasonEnd = BWDH2018:GetXbwGetRecentSeasonInfo2018(curDay)
	-- if nIndex == nil then
		-- return
	-- end
	-- if curDay > weekAwardExEnd then
		-- return
	-- end

	-- local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )
	-- if levelIndex < 0 or levelIndex >= BWDH2018:GetMaxLevelIndex() then
		-- PushDebugMessage( "#{BWDH_180804_114}" )
		-- return
	-- end

	-- Clear_XSCRIPT()
		-- Set_XSCRIPT_Function_Name("TryToTakePrize_Week_Ex")
		-- Set_XSCRIPT_ScriptID(999246)
		-- Set_XSCRIPT_ParamCount(0)
	-- Send_XSCRIPT()
-- end


--³¡´Î½±Àø
function BW_Match_Stage_IsShowTips_WeekPart(index)
	local curDay = tonumber(DataPool:GetServerDayTime());
	local nIndex,seasonBeg,weekAwardExEnd,seasonEnd = BWDH2018:GetXbwGetRecentSeasonInfo2018(curDay)
	if curDay > seasonEnd then
		return 0
	end

	--ÄúÒÑÁìÈ¡¹ý½±ÀøÁË
	local total_6, total_12, win_4, win_8, ex_8 = BW_Match_Stage_GetWeekRewardData()
	local total_flag = total_12
	if index == 1 then
		total_flag = total_6
	end
	if total_flag >= 1 then
		return 0
	end

	-- Íæ¼ÒÉÏÖÜÀÛ¼Æ²ÎÓë³¡´ÎÊÇ·ñ¡Ý6 12 ³¡
	local nCurWeekTotalCnt = Player:Lua_GetXbwData_2018( "CurWeekTotalCnt" )
	if nCurWeekTotalCnt < g_WeekAward_Part[index].need_cnt then
		return 0
	end

	return 1
end

--Ê¤³¡½±Àø
function BW_Match_Stage_IsShowTips_WeekWin(index)
	local curDay = tonumber(DataPool:GetServerDayTime());
	local nIndex,seasonBeg,weekAwardExEnd,seasonEnd = BWDH2018:GetXbwGetRecentSeasonInfo2018(curDay)
	if curDay > seasonEnd then
		return 0
	end

	local nDuanWei1 = Player:Lua_GetXbwData_2018( "CuruanWei1" )
	if nDuanWei1 < g_DuanWei_Value.DouJian then
		return 0
	end
	
	if nDuanWei1==g_DuanWei_Value.DouJian and index==1 then
		return 0
	end

	--ÄúÒÑÁìÈ¡¹ý½±ÀøÁË
	local total_6, total_12, win_4, win_8, ex_8 = BW_Match_Stage_GetWeekRewardData()
	local total_flag = win_8
	if index == 1 then
		total_flag = win_4
	end
	if total_flag >= 1 then
		return 0
	end

	-- Íæ¼ÒÉÏÖÜÀÛ¼Æ²ÎÓë³¡´ÎÊÇ·ñ¡Ý6 12 ³¡
	local CurWeekWinCnt = Player:Lua_GetXbwData_2018( "CurWeekWinCnt" )
	if CurWeekWinCnt < g_WeekAward_WinCnt[index].need_cnt then
		return 0
	end

	return 1
end


--Èü¼¾³õ²¹³¥½±Àø
-- function BW_Match_Stage_IsShowTips_WeekEx()

	-- local curDay = tonumber(DataPool:GetServerDayTime());
	-- local nIndex,seasonBeg,weekAwardExEnd,seasonEnd = BWDH2018:GetXbwGetRecentSeasonInfo2018(curDay)
	-- if curDay > weekAwardExEnd then
		-- return 0
	-- end

	-- local flag = Player:Lua_GetXbwData_2018("IsCanGetWeekRewardEx")
	-- if flag~=1 and nIndex~=0 then
		-- return 0
	-- end

	-- local nDuanWei1 = Player:Lua_GetXbwData_2018( "CuruanWei1" )
	-- if nDuanWei1 >= g_DuanWei_Value.DouJian then
		-- return 0
	-- end

	-- -- Íæ¼ÒÊ¤³¡´ÎÊýÊÇ·ñ¡Ý8 ³¡
	-- local CurWeekWinCnt = Player:Lua_GetXbwData_2018( "CurWeekWinCnt" )
	-- if CurWeekWinCnt < g_WeekAwardNeedCnt_Ex then
		-- return 0
	-- end

	-- --ÄúÒÑÁìÈ¡¹ý½±ÀøÁË
	-- local total_6, total_12, win_4, win_8, ex_8 = BW_Match_Stage_GetWeekRewardData()
	-- if ex_8 >= 1 then
		-- return 0
	-- end

	-- return 1
-- end

-- --Èü¼¾³õ²¹³¥½±Àø
-- function BW_Match_Stage_IsShowButton_WeekEx()
	-- local curDay = tonumber(DataPool:GetServerDayTime());
	-- local nIndex,seasonBeg,weekAwardExEnd,seasonEnd = BWDH2018:GetXbwGetRecentSeasonInfo2018(curDay)
	-- if curDay > weekAwardExEnd then
		-- return 0
	-- end

	-- local flag = Player:Lua_GetXbwData_2018("IsCanGetWeekRewardEx")
	-- if flag~=1 and nIndex~=0 then
		-- return 0
	-- end

	-- local nDuanWei1 = Player:Lua_GetXbwData_2018( "CuruanWei1" )
	-- if nDuanWei1 >= g_DuanWei_Value.DouJian then
		-- return 0
	-- end

	-- return 1
-- end

function BW_Match_Stage_ShowDuanWeiReward()
	local is_find,dest_duanwei1,dest_duanwei2 = BW_Match_Stage_GetDestDuanWei(g_DuanWeiAward_Define.can_get)
	if is_find == 1 then
		BW_Match_Stage_StageRight_Reward_Select:SetCurrentSelect(dest_duanwei1-1) --ÊÔ½£
		BW_Match_Stage_SelectDuanWeiReward(dest_duanwei1, dest_duanwei2)
		BW_Match_Stage_StageRight_Reward_Select_Tips:Show()
		return
	end

	--Ã»ÓÐ¿ÉÁìÈ¡µÄ½±Àø ÔòÄ¬ÈÏÑ¡ÖÐÏÂÒ»¼¶½±Àø
	local is_find,dest_duanwei1,dest_duanwei2 = BW_Match_Stage_GetDestDuanWei(g_DuanWeiAward_Define.no_reached)
	if is_find == 1 then
		BW_Match_Stage_StageRight_Reward_Select:SetCurrentSelect(dest_duanwei1-1) --ÊÔ½£
		BW_Match_Stage_SelectDuanWeiReward(dest_duanwei1, dest_duanwei2)
		BW_Match_Stage_StageRight_Reward_Select_Tips:Hide()
		return
	end
	
	--¶¼ÁìÈ¡ÁË ÏÔÊ¾Éñ½£
	BW_Match_Stage_StageRight_Reward_Select:SetCurrentSelect(g_DuanWei_Value.ShenJian-1) --ÊÔ½£
	BW_Match_Stage_SelectDuanWeiReward(g_DuanWei_Value.ShenJian, 1)
	BW_Match_Stage_StageRight_Reward_Select_Tips:Hide()
end

function BW_Match_Stage_GetDestDuanWei(dest_state)
	local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )
	local level_award = g_DuanWeiAward_Info[levelIndex]
	if level_award == nil then
		return 0,0,0
	end

	local dest_duanwei1 = 0
	local dest_duanwei2 = 0
	local is_find = 0

	for duanwei1=g_DuanWei_Value.ShiJian, g_DuanWei_Value.ShenJian do
		local duanwei1_award = level_award[duanwei1]
		local count = table.getn(duanwei1_award)
		for duanwei2=count, 1, -1 do
			local state = BW_Match_Stage_DuanWeiRewardState(duanwei1, duanwei2)
			if state == dest_state then
				dest_duanwei1 = duanwei1
				dest_duanwei2 = duanwei2
				is_find = 1
				return is_find, dest_duanwei1, dest_duanwei2
			end
		end
	end
	return is_find, dest_duanwei1, dest_duanwei2
end

function BW_Match_Stage_DuanWei1_LineChanged()
	local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )
	local level_award = g_DuanWeiAward_Info[levelIndex]
	if level_award == nil then
		return
	end

	local __txt, id = BW_Match_Stage_StageRight_Reward_Select:GetCurrentSelect()
	local duanwei1 = id + 1

	local duanwei1_award = level_award[duanwei1]
	local count = table.getn(duanwei1_award)
	BW_Match_Stage_SelectDuanWeiReward(duanwei1, count)
end

function BW_Match_Stage_DuanWeiAward_DuanWei2_Clicked(duanwei2)
	BW_Match_Stage_SelectDuanWeiReward(g_DuanWeiAward_dw1, duanwei2)
end

function BW_Match_Stage_SelectDuanWeiReward(duanwei1, duanwei2)
	local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )
	local level_award = g_DuanWeiAward_Info[levelIndex]
	if level_award == nil then
		return
	end

	local duanwei1_award = level_award[duanwei1]
	local count = table.getn(duanwei1_award)
	for index=1, table.getn(g_BW_Match_Stage_Award_DW2_Button) do
		if index<=count and duanwei1~=g_DuanWei_Value.ShenJian then
			g_BW_Match_Stage_Award_DW2_Button[index]:Show()
			g_BW_Match_Stage_Award_DW2_Button[index]:SetProperty("NormalImage", g_Button_Normal)
			g_BW_Match_Stage_Award_DW2_ButtonText[index]:Show()
			local state = BW_Match_Stage_DuanWeiRewardState(duanwei1, index)
			if state == g_DuanWeiAward_Define.can_get then
				g_BW_Match_Stage_Award_DW2_Tips[index]:Show()
			else
				g_BW_Match_Stage_Award_DW2_Tips[index]:Hide()
			end
		else
			g_BW_Match_Stage_Award_DW2_Button[index]:Hide()
			g_BW_Match_Stage_Award_DW2_Tips[index]:Hide()
			g_BW_Match_Stage_Award_DW2_ButtonText[index]:Hide()
		end
	end

	g_BW_Match_Stage_Award_DW2_Button[duanwei2]:SetProperty("NormalImage", g_Button_Hover)
	
	--ÌîÎïÆ·
	for index=1, table.getn(g_BW_Match_Stage_Award_Item_Button) do
		g_BW_Match_Stage_Award_Item_Button[index]:Hide()
	end
	for index=1, table.getn(g_BW_Match_Stage_Award_Item_ButtonEx) do
		g_BW_Match_Stage_Award_Item_ButtonEx[index]:Hide()
	end

	local duanwei2_award = duanwei1_award[duanwei2]
	local awardItemNum = table.getn(duanwei2_award.item)
	if awardItemNum == table.getn(g_BW_Match_Stage_Award_Item_Button) then
		for index=1, awardItemNum do
			local itemId = duanwei2_award.item[index].id
			local itemNum = duanwei2_award.item[index].num
			local theAction = DataPool:CreateActionItemForShow(itemId, itemNum)
			if theAction:GetID() ~= 0 then
				g_BW_Match_Stage_Award_Item_Button[index]:SetActionItem(theAction:GetID())
				g_BW_Match_Stage_Award_Item_Button[index]:Show()
			end
		end
	else
		for index=1, awardItemNum do
			local itemId = duanwei2_award.item[index].id
			local itemNum = duanwei2_award.item[index].num
			local theAction = DataPool:CreateActionItemForShow(itemId, itemNum)
			if theAction:GetID() ~= 0 then
				g_BW_Match_Stage_Award_Item_ButtonEx[index]:SetActionItem(theAction:GetID())
				g_BW_Match_Stage_Award_Item_ButtonEx[index]:Show()
			end
		end
	end

	local state = BW_Match_Stage_DuanWeiRewardState(duanwei1, duanwei2)
	if state == g_DuanWeiAward_Define.can_get then
		BW_Match_Stage_StageRight_RewardBtn_Tips:Show()
	else
		BW_Match_Stage_StageRight_RewardBtn_Tips:Hide()
	end

	if state == g_DuanWeiAward_Define.have_get then
		BW_Match_Stage_StageRight_RewardBtn:SetText("#{BWDH_240315_71}")
		BW_Match_Stage_StageRight_RewardBtn:Disable()
	else
		BW_Match_Stage_StageRight_RewardBtn:SetText("#{BWDH_240315_70}")
		BW_Match_Stage_StageRight_RewardBtn:Enable()
	end
	g_DuanWeiAward_dw1 = duanwei1
	g_DuanWeiAward_dw2 = duanwei2
end

--»ñµÃ¶ÎÎ»½±ÀøµÄÁìÈ¡×´Ì¬
function BW_Match_Stage_DuanWeiRewardState(duanwei1, duanwei2)

	if duanwei1 == g_DuanWei_Value.ShiJian and duanwei2==2 then
		return g_DuanWeiAward_Define.no_item
	end

	local getFlag, firstFlag, secondFlag, thirdFlag, fourthFlag = BW_Match_Stage_GetDuanWeiRewardData(duanwei1)
	if getFlag == g_DuanWeiAward_Define.XBW_DUANWEI_REWARD_INVALID then
		return g_DuanWeiAward_Define.no_reached
	end

	if getFlag > duanwei2 then
		return g_DuanWeiAward_Define.no_reached
	end
	
	if duanwei2 == 1 and firstFlag == 1 then
		return g_DuanWeiAward_Define.have_get
	end

	if duanwei2 == 2 and secondFlag == 1 then
		return g_DuanWeiAward_Define.have_get
	end

	if duanwei2 == 3 and thirdFlag == 1 then
		return g_DuanWeiAward_Define.have_get
	end

	if duanwei2 == 4 and fourthFlag == 1 then
		return g_DuanWeiAward_Define.have_get
	end

	return g_DuanWeiAward_Define.can_get
end

function BW_Match_Stage_GetDuanWeiAward( )
	--- ½ÇÉ«µ±Ç°Î´´¦ÓÚÈ«³ÁÃÔ»ò°ë³ÁÃÔ×´Ì¬£»
	if IsInFatigueState() <= 0 then
		PushDebugMessage( "#{FCMX_90609_22}" )
		return
	end

	local curDay = tonumber(DataPool:GetServerDayTime())
	local nIndex,seasonBeg,weekAwardExEnd,seasonEnd = BWDH2018:GetXbwGetRecentSeasonInfo2018(curDay)
	if nIndex == nil then
		return
	end

	local levelIndex = Player:Lua_GetXbwData_2018( "LevelIndex" )
	if levelIndex < 0 or levelIndex >= BWDH2018:GetMaxLevelIndex() then
		PushDebugMessage( "#{BWDH_180804_114}" )
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("TryToTakePrize_DuanWei")
		Set_XSCRIPT_ScriptID(999246)
		Set_XSCRIPT_Parameter(0, g_DuanWeiAward_dw1)
		Set_XSCRIPT_Parameter(1, g_DuanWeiAward_dw2)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

--»ñµÃ¶ÎÎ»½±ÀøÊý¾Ý
function BW_Match_Stage_GetDuanWeiRewardData(duanwei1)
	local data = Player:Lua_GetXbwData_2018("DuanWeiReward", duanwei1)
	local getFlag = math.mod(data, 10)
	local firstFlag = math.mod(math.floor(data/10), 10)
	local secondFlag = math.mod(math.floor(data/100), 10)
	local thirdFlag = math.mod(math.floor(data/1000), 10)
	local fourthFlag = math.mod(math.floor(data/10000), 10)
	return getFlag, firstFlag, secondFlag, thirdFlag, fourthFlag
end

--»ñµÃÖÜ½±ÀøÊý¾Ý
function BW_Match_Stage_GetWeekRewardData()
	local data = Player:Lua_GetXbwData_2018("WeekReward")
	local total_6 = math.mod(data, 10)
	local total_12 = math.mod(math.floor(data/10), 10)
	local win_4 = math.mod(math.floor(data/100), 10)
	local win_8 = math.mod(math.floor(data/1000), 10)
	local ex_8 = math.mod(math.floor(data/10000), 10)
	return total_6, total_12, win_4, win_8, ex_8
end


function BW_Match_StageFrame_CloseWindow()
  this:Hide()
end

--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function BW_Match_Stage_Frame_On_ResetPos()
  BW_Match_Stage_Frame:SetProperty("UnifiedPosition", g_BW_Match_Stage_Frame_UnifiedPosition);
end



-- function BW_Match_Stage_HelpAward_Clicked()
-- 	Clear_XSCRIPT()
-- 		Set_XSCRIPT_Function_Name("ClientCallFunction")
-- 		Set_XSCRIPT_ScriptID(892895)
-- 		Set_XSCRIPT_Parameter(0, -1)
-- 		Set_XSCRIPT_Parameter(1, 2)
-- 		Set_XSCRIPT_ParamCount(2)
-- 	Send_XSCRIPT()
-- end

-- function BW_Match_Stage_HelpScore_Clicked()
	-- Clear_XSCRIPT()
		-- Set_XSCRIPT_Function_Name("ClientCallFunction")
		-- Set_XSCRIPT_ScriptID(892895)
		-- Set_XSCRIPT_Parameter(0, -1)
		-- Set_XSCRIPT_Parameter(1, 1)
		-- Set_XSCRIPT_ParamCount(2)
	-- Send_XSCRIPT()
-- end

function BW_Match_Stage_HelpLevel_Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ClientCallFunction")
		Set_XSCRIPT_ScriptID(892895)
		Set_XSCRIPT_Parameter(0, -1)
		Set_XSCRIPT_Parameter(1, 3)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

-- function BW_Match_Stage_HelpDaibi_Clicked()
-- 	Clear_XSCRIPT()
-- 		Set_XSCRIPT_Function_Name("ClientCallFunction")
-- 		Set_XSCRIPT_ScriptID(892895)
-- 		Set_XSCRIPT_Parameter(0, -1)
-- 		Set_XSCRIPT_Parameter(1, 4)
-- 		Set_XSCRIPT_ParamCount(2)
-- 	Send_XSCRIPT()
-- end

-- T300t¯ng liêu   thß·ng cho tri¬n lãm m£t biên

-- tri¬n lãm kh±ng ki®n
local CampPVP2023_Prize_CtrlList_Win = nil
local CampPVP2023_Prize_CtrlList_Lose = nil
local CampPVP2023_Prize_CtrlList_DaiBi = nil
local CampPVP2023_Prize_CtrlList_FlagDaiBi = nil

-- bäo t°n UIcam ch¸u v¸ trí
local CampPVP2023_Prize_UnifiedPosition = nil

-- cùng s· hæu m¤y ðáng thß·ng cho
local CampPVP2023_Prize_Stage = 4

-- thß·ng cho v§t ph¦m
local CampPVP2023_Prize_AwardList =
{
    -- th¡ng lþi thß·ng cho
	Win =
	{
		-- nh¤t ðÆng
		[1] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- l­ bao
				[1] = {id1 = 39924164, id2 = 39924165, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- l­ bao
				[1] = {id1 = 39924175, id2 = 39924176, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},

			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- l­ bao
				[1] = {id1 = 39924186, id2 = 39924187, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
			
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- l­ bao
				[1] = {id1 = 39924197, id2 = 39924198, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 80},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- l­ bao
				[1] = {id1 = 39924208, id2 = 39924209, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 100},
				
			},
		},
		-- nh¸ ðÆng
		[2] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- l­ bao
				[1] = {id = 39924167, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- l­ bao
				[1] = {id = 39924178, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- l­ bao
				[1] = {id = 39924189, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- l­ bao
				[1] = {id = 39924200, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 80},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- l­ bao
				[1] = {id = 39924211, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 100},
				
			},
		},
		-- ba ch¶
		[3] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- l­ bao
				[1] = {id = 39924169, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- l­ bao
				[1] = {id = 39924180, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- l­ bao
				[1] = {id = 39924191, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- l­ bao
				[1] = {id = 39924202, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 80},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- l­ bao
				[1] = {id = 39924213, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 100},
				
			},
		},
		-- b¯n ch¶
		[4] =
		{
				-- 60 - 69 c¤p
			[1] =
			{
				-- l­ bao
				[1] = {id = 39924171, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- l­ bao
				[1] = {id = 39924182, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- l­ bao
				[1] = {id = 39924193, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- l­ bao
				[1] = {id = 39924204, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 80},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- l­ bao
				[1] = {id = 39924215, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 100},
				
			},
		},
		-- nåm ch¶
		[5] =
		{
				-- 60 - 69 c¤p
			[1] =
			{
				-- l­ bao
				[1] = {id = 39924173, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- l­ bao
				[1] = {id = 39924184, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- l­ bao
				[1] = {id = 39924195, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 60},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- l­ bao
				[1] = {id = 39924206, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 80},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- l­ bao
				[1] = {id = 39924217, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 100},
				
			},
		},
	},

	-- th¤t bÕi thß·ng cho
	Lose =
	{
		-- nh¤t ðÆng
		[1] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- l­ bao
				[1] = {id1 = 39924166, id2 = 39924283, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- l­ bao
				[1] = {id1 = 39924177, id2 = 39924284, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- l­ bao
				[1] = {id1 = 39924188, id2 = 39924285, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- l­ bao
				[1] = {id1 = 39924199, id2 = 39924286, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 40},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- l­ bao
				[1] = {id1 = 39924210, id2 = 39924287, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 50},
				
			},
		},
		-- nh¸ ðÆng
		[2] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- l­ bao
				[1] = {id = 39924168, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- l­ bao
				[1] = {id = 39924179, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- l­ bao
				[1] = {id = 39924190, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- l­ bao
				[1] = {id = 39924201, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 40},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- l­ bao
				[1] = {id = 39924212, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 50},
				
			},
		},
		-- ba ch¶
		[3] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- l­ bao
				[1] = {id = 39924170, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- l­ bao
				[1] = {id = 39924181, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- l­ bao
				[1] = {id = 39924192, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- l­ bao
				[1] = {id = 39924203, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 40},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- l­ bao
				[1] = {id = 39924214, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 50},
				
			},
		},
		-- b¯n ch¶
		[4] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- l­ bao
				[1] = {id = 39924172, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- l­ bao
				[1] = {id = 39924183, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- l­ bao
				[1] = {id = 39924194, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- l­ bao
				[1] = {id = 39924205, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 40},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- l­ bao
				[1] = {id = 39924216, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 50},
				
			},
		},
		-- nåm ch¶
		[5] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- l­ bao
				[1] = {id = 39924174, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- l­ bao
				[1] = {id = 39924185, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- l­ bao
				[1] = {id = 39924196, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 30},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- l­ bao
				[1] = {id = 39924207, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 40},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- l­ bao
				[1] = {id = 39924218, num = 1},
				-- huy«n giáp l®nh
				[2] = {id = 39923715, num = 50},
				
			},
		},
	},
	
	 -- ðÕi t® thß·ng cho
	DaiBi =
	{
		-- nh¤t ðÆng
		[1] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 210},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 11},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 210},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 11},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 210},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 11},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 280},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 16},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 350},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 21},
				
			},
		},
		-- nh¸ ðÆng
		[2] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 168},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 7},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 168},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 7},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 168},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 7},
			
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 224},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 11},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 280},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 14},
				
			},
		},
		-- ba ch¶
		[3] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 126},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 3},
			
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 126},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 3},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 126},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 3},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 168},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 5},
			
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 210},
				-- danh kiªm t®
				[2] = {id = 39923714, num = 6},
			
			},
		},
		-- b¯n ch¶
		[4] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 84},

			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 84},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 84},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 112},
			
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 140},
				
			},
		},
		-- nåm ch¶
		[5] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 21},
			
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 21},
			
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 21},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 28},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- chiªn công phù
				[1] = {id = 39923715, num = 35},
				
			},
		},
	},
	
	 -- c¶ xí ðÕi t® thß·ng cho
	FlagDaiBi =
	{
		-- nh¤t ðÆng
		[1] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- chiªn công phù
				[1] = {id = 39924156, num = "0-168"},
				-- danh kiªm t®
				[2] = {id = 39924161, num = "0-9"},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- chiªn công phù
				[1] = {id = 39924148, num = "0-168"},
				-- danh kiªm t®
				[2] = {id = 39924153, num = "0-9"},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- chiªn công phù
				[1] = {id = 39924140, num = "0-168"},
				-- danh kiªm t®
				[2] = {id = 39924145, num = "0-9"},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- chiªn công phù
				[1] = {id = 39924132, num = "0-224"},
				-- danh kiªm t®
				[2] = {id = 39924137, num = "0-13"},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- chiªn công phù
				[1] = {id = 39924124, num = "0-280"},
				-- danh kiªm t®
				[2] = {id = 39924129, num = "0-17"},
				
			},
		},
		-- nh¸ ðÆng
		[2] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- chiªn công phù
				[1] = {id = 39924157, num = "0-135"},
				-- danh kiªm t®
				[2] = {id = 39924162, num = "0-6"},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- chiªn công phù
				[1] = {id = 39924149, num = "0-135"},
				-- danh kiªm t®
				[2] = {id = 39924154, num = "0-6"},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- chiªn công phù
				[1] = {id = 39924141, num = "0-135"},
				-- danh kiªm t®
				[2] = {id = 39924146, num = "0-6"},
			
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- chiªn công phù
				[1] = {id = 39924133, num = "0-180"},
				-- danh kiªm t®
				[2] = {id = 39924138, num = "0-9"},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- chiªn công phù
				[1] = {id = 39924125, num = "0-224"},
				-- danh kiªm t®
				[2] = {id = 39924130, num = "0-12"},
				
			},
		},
		-- ba ch¶
		[3] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- chiªn công phù
				[1] = {id = 39924158, num = "0-101"},
				-- danh kiªm t®
				[2] = {id = 39924163, num = "0-3"},
			
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- chiªn công phù
				[1] = {id = 39924150, num = "0-101"},
				-- danh kiªm t®
				[2] = {id = 39924155, num = "0-3"},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- chiªn công phù
				[1] = {id = 39924142, num = "0-101"},
				-- danh kiªm t®
				[2] = {id = 39924147, num = "0-3"},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- chiªn công phù
				[1] = {id = 39924134, num = "0-135"},
				-- danh kiªm t®
				[2] = {id = 39924139, num = "0-4"},
			
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- chiªn công phù
				[1] = {id = 39924126, num = "0-168"},
				-- danh kiªm t®
				[2] = {id = 39924131, num = "0-5"},
			
			},
		},
		-- b¯n ch¶
		[4] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- chiªn công phù
				[1] = {id = 39924159, num = "0-68"},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- chiªn công phù
				[1] = {id = 39924151, num = "0-68"},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- chiªn công phù
				[1] = {id = 39924143, num = "0-68"},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- chiªn công phù
				[1] = {id = 39924135, num = "0-90"},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- chiªn công phù
				[1] = {id = 39924127, num = "0-112"},
				
			},
		},
		-- nåm ch¶
		[5] =
		{
			-- 60 - 69 c¤p
			[1] =
			{
				-- chiªn công phù
				[1] = {id = 39924160, num = "0-17"},
				
			},
			-- 70 - 79 c¤p
			[2] = 
			{
				-- chiªn công phù
				[1] = {id = 39924152, num = "0-17"},
				
			},
			-- 80 - 89 c¤p
			[3] =
			{
				-- chiªn công phù
				[1] = {id = 39924144, num = "0-17"},
				
			},
			-- 90 - 109 c¤p
			[4] =
			{
				-- chiªn công phù
				[1] = {id = 39924136, num = "0-23"},
				
			},
			-- 110 - 119 c¤p
			[5] =
			{
				-- chiªn công phù
				[1] = {id = 39924128, num = "0-28"},
			
			},
		},
	},
} -- end CampPVP2023_Prize_AwardList

local CampPVP2023_Prize_LevelStage =
{
    StageError = -1,
	Stage60 = 0,            -- 60 - 69?
	Stage70 = 1,			-- 70 - 79?
    Stage80 = 2,            -- 80 - 89?
    Stage90 = 3,            -- 90 - 109?
    Stage110 = 4,           -- 110???
} -- end CampPVP2023_Prize_LevelStage


function CampPVP2023_Prize_PreLoad()
    this:RegisterEvent("UI_COMMAND", true)
	this:RegisterEvent("SCENE_TRANSED", true)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)     -- ?????????
    this:RegisterEvent("ADJEST_UI_POS",false)               -- ????????
end -- end func CampPVP2023_Prize_PreLoad()

function CampPVP2023_Prize_OnLoad()
    CampPVP2023_Prize_UnifiedPosition = CampPVP2023_Prize_Frame:GetProperty("UnifiedPosition")
    CampPVP2023_Prize_InitCtrlList()
end -- end func CampPVP2023_Prize_OnLoad()

function CampPVP2023_Prize_OnEvent(event)
    if (event=="UI_COMMAND" and arg0 == "20230615") then
        CampPVP2023_Prize_Show()
        CampPVP2023_Prize_ShowAwardList()
    elseif (event == "SCENE_TRANSED") then
        CampPVP2023_Prize_Hide()
    elseif (event == "VIEW_RESOLUTION_CHANGED") then
        CampPVP2023_Prize_UnifiedPos()
    elseif (event == "ADJEST_UI_POS") then
        CampPVP2023_Prize_UnifiedPos()
    end
end -- end func CampPVP2023_Prize_OnEvent()

-- m£t biên cam ch¸u v¸ trí
function CampPVP2023_Prize_UnifiedPos()
    if (this:IsVisible()) then
        if (CampPVP2023_Prize_UnifiedPosition ~= nil) then
            CampPVP2023_Prize_Frame:SetProperty("UnifiedPosition", CampPVP2023_Prize_UnifiedPosition)
        end
    end
end -- end func CampPVP2023_Prize_UnifiedPos()

-- m¾i b¡t ð¥u hoá tri¬n lãm kh±ng ki®n li®t bi¬u
function CampPVP2023_Prize_InitCtrlList()
    -- th¡ng lþi phß½ng
    CampPVP2023_Prize_CtrlList_Win = {}
    -- 1 danh
    CampPVP2023_Prize_CtrlList_Win[1] = {}
    CampPVP2023_Prize_CtrlList_Win[1][1] = {}
    CampPVP2023_Prize_CtrlList_Win[1][1].showCtrl = CampPVP2023_Prize_List1_RewardBK4Frame_Item1
    CampPVP2023_Prize_CtrlList_Win[1][1].showNum = CampPVP2023_Prize_List1_RewardBK4Frame_Item1Number
    CampPVP2023_Prize_CtrlList_Win[1][2] = {}
    CampPVP2023_Prize_CtrlList_Win[1][2].showCtrl = CampPVP2023_Prize_List1_RewardBK4Frame_Item2
    CampPVP2023_Prize_CtrlList_Win[1][2].showNum = CampPVP2023_Prize_List1_RewardBK4Frame_Item2Number
    -- 2 ~ 3  danh
    CampPVP2023_Prize_CtrlList_Win[2] = {}
    CampPVP2023_Prize_CtrlList_Win[2][1] = {}
    CampPVP2023_Prize_CtrlList_Win[2][1].showCtrl = CampPVP2023_Prize_List2_RewardBK4Frame_Item1
    CampPVP2023_Prize_CtrlList_Win[2][1].showNum = CampPVP2023_Prize_List2_RewardBK4Frame_Item1Number
    CampPVP2023_Prize_CtrlList_Win[2][2] = {}
    CampPVP2023_Prize_CtrlList_Win[2][2].showCtrl = CampPVP2023_Prize_List2_RewardBK4Frame_Item2
    CampPVP2023_Prize_CtrlList_Win[2][2].showNum = CampPVP2023_Prize_List2_RewardBK4Frame_Item2Number
    -- 4 ~ 10  danh
    CampPVP2023_Prize_CtrlList_Win[3] = {}
    CampPVP2023_Prize_CtrlList_Win[3][1] = {}
    CampPVP2023_Prize_CtrlList_Win[3][1].showCtrl = CampPVP2023_Prize_List3_RewardBK4Frame_Item1
    CampPVP2023_Prize_CtrlList_Win[3][1].showNum = CampPVP2023_Prize_List3_RewardBK4Frame_Item1Number
    CampPVP2023_Prize_CtrlList_Win[3][2] = {}
    CampPVP2023_Prize_CtrlList_Win[3][2].showCtrl = CampPVP2023_Prize_List3_RewardBK4Frame_Item2
    CampPVP2023_Prize_CtrlList_Win[3][2].showNum = CampPVP2023_Prize_List3_RewardBK4Frame_Item2Number
    -- 11 ~ 20  danh
    CampPVP2023_Prize_CtrlList_Win[4] = {}
    CampPVP2023_Prize_CtrlList_Win[4][1] = {}
    CampPVP2023_Prize_CtrlList_Win[4][1].showCtrl = CampPVP2023_Prize_List4_RewardBK4Frame_Item1
    CampPVP2023_Prize_CtrlList_Win[4][1].showNum = CampPVP2023_Prize_List4_RewardBK4Frame_Item1Number
    CampPVP2023_Prize_CtrlList_Win[4][2] = {}
    CampPVP2023_Prize_CtrlList_Win[4][2].showCtrl = CampPVP2023_Prize_List4_RewardBK4Frame_Item2
    CampPVP2023_Prize_CtrlList_Win[4][2].showNum = CampPVP2023_Prize_List4_RewardBK4Frame_Item2Number
    -- 21 ~ 30  danh
    CampPVP2023_Prize_CtrlList_Win[5] = {}
    CampPVP2023_Prize_CtrlList_Win[5][1] = {}
    CampPVP2023_Prize_CtrlList_Win[5][1].showCtrl = CampPVP2023_Prize_List5_RewardBK4Frame_Item1
    CampPVP2023_Prize_CtrlList_Win[5][1].showNum = CampPVP2023_Prize_List5_RewardBK4Frame_Item1Number
    CampPVP2023_Prize_CtrlList_Win[5][2] = {}
    CampPVP2023_Prize_CtrlList_Win[5][2].showCtrl = CampPVP2023_Prize_List5_RewardBK4Frame_Item2
    CampPVP2023_Prize_CtrlList_Win[5][2].showNum = CampPVP2023_Prize_List5_RewardBK4Frame_Item2Number

    -- th¤t bÕi phß½ng
    CampPVP2023_Prize_CtrlList_Lose = {}
    -- 1 danh
    CampPVP2023_Prize_CtrlList_Lose[1] = {}
    CampPVP2023_Prize_CtrlList_Lose[1][1] = {}
    CampPVP2023_Prize_CtrlList_Lose[1][1].showCtrl = CampPVP2023_Prize_List1_RewardBK5Frame_Item1
    CampPVP2023_Prize_CtrlList_Lose[1][1].showNum = CampPVP2023_Prize_List1_RewardBK5Frame_Item1Number
    CampPVP2023_Prize_CtrlList_Lose[1][2] = {}
    CampPVP2023_Prize_CtrlList_Lose[1][2].showCtrl = CampPVP2023_Prize_List1_RewardBK5Frame_Item2
    CampPVP2023_Prize_CtrlList_Lose[1][2].showNum = CampPVP2023_Prize_List1_RewardBK5Frame_Item2Number
    -- 2 ~ 3  danh
    CampPVP2023_Prize_CtrlList_Lose[2] = {}
    CampPVP2023_Prize_CtrlList_Lose[2][1] = {}
    CampPVP2023_Prize_CtrlList_Lose[2][1].showCtrl = CampPVP2023_Prize_List2_RewardBK5Frame_Item1
    CampPVP2023_Prize_CtrlList_Lose[2][1].showNum = CampPVP2023_Prize_List2_RewardBK5Frame_Item1Number
    CampPVP2023_Prize_CtrlList_Lose[2][2] = {}
    CampPVP2023_Prize_CtrlList_Lose[2][2].showCtrl = CampPVP2023_Prize_List2_RewardBK5Frame_Item2
    CampPVP2023_Prize_CtrlList_Lose[2][2].showNum = CampPVP2023_Prize_List2_RewardBK5Frame_Item2Number
    -- 4 ~ 10  danh
    CampPVP2023_Prize_CtrlList_Lose[3] = {}
    CampPVP2023_Prize_CtrlList_Lose[3][1] = {}
    CampPVP2023_Prize_CtrlList_Lose[3][1].showCtrl = CampPVP2023_Prize_List3_RewardBK5Frame_Item1
    CampPVP2023_Prize_CtrlList_Lose[3][1].showNum = CampPVP2023_Prize_List3_RewardBK5Frame_Item1Number
    CampPVP2023_Prize_CtrlList_Lose[3][2] = {}
    CampPVP2023_Prize_CtrlList_Lose[3][2].showCtrl = CampPVP2023_Prize_List3_RewardBK5Frame_Item2
    CampPVP2023_Prize_CtrlList_Lose[3][2].showNum = CampPVP2023_Prize_List3_RewardBK5Frame_Item2Number
    -- 11 ~ 20  danh
    CampPVP2023_Prize_CtrlList_Lose[4] = {}
    CampPVP2023_Prize_CtrlList_Lose[4][1] = {}
    CampPVP2023_Prize_CtrlList_Lose[4][1].showCtrl = CampPVP2023_Prize_List4_RewardBK5Frame_Item1
    CampPVP2023_Prize_CtrlList_Lose[4][1].showNum = CampPVP2023_Prize_List4_RewardBK5Frame_Item1Number
    CampPVP2023_Prize_CtrlList_Lose[4][2] = {}
    CampPVP2023_Prize_CtrlList_Lose[4][2].showCtrl = CampPVP2023_Prize_List4_RewardBK5Frame_Item2
    CampPVP2023_Prize_CtrlList_Lose[4][2].showNum = CampPVP2023_Prize_List4_RewardBK5Frame_Item2Number
    -- 21 ~ 30  danh
    CampPVP2023_Prize_CtrlList_Lose[5] = {}
    CampPVP2023_Prize_CtrlList_Lose[5][1] = {}
    CampPVP2023_Prize_CtrlList_Lose[5][1].showCtrl = CampPVP2023_Prize_List5_RewardBK5Frame_Item1
    CampPVP2023_Prize_CtrlList_Lose[5][1].showNum = CampPVP2023_Prize_List5_RewardBK5Frame_Item1Number
    CampPVP2023_Prize_CtrlList_Lose[5][2] = {}
    CampPVP2023_Prize_CtrlList_Lose[5][2].showCtrl = CampPVP2023_Prize_List5_RewardBK5Frame_Item2
    CampPVP2023_Prize_CtrlList_Lose[5][2].showNum = CampPVP2023_Prize_List5_RewardBK5Frame_Item2Number
	
	 -- ðÕi t®
    CampPVP2023_Prize_CtrlList_DaiBi = {}
    -- 1 danh
    CampPVP2023_Prize_CtrlList_DaiBi[1] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[1][1] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[1][1].showCtrl = CampPVP2023_Prize_List1_RewardBK2Frame_Item1
    CampPVP2023_Prize_CtrlList_DaiBi[1][1].showNum = CampPVP2023_Prize_List1_RewardBK2Frame_Item1Number
    CampPVP2023_Prize_CtrlList_DaiBi[1][2] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[1][2].showCtrl = CampPVP2023_Prize_List1_RewardBK2Frame_Item2
    CampPVP2023_Prize_CtrlList_DaiBi[1][2].showNum = CampPVP2023_Prize_List1_RewardBK2Frame_Item2Number
    -- 2 ~ 3  danh
    CampPVP2023_Prize_CtrlList_DaiBi[2] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[2][1] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[2][1].showCtrl = CampPVP2023_Prize_List2_RewardBK2Frame_Item1
    CampPVP2023_Prize_CtrlList_DaiBi[2][1].showNum = CampPVP2023_Prize_List2_RewardBK2Frame_Item1Number
    CampPVP2023_Prize_CtrlList_DaiBi[2][2] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[2][2].showCtrl = CampPVP2023_Prize_List2_RewardBK2Frame_Item2
    CampPVP2023_Prize_CtrlList_DaiBi[2][2].showNum = CampPVP2023_Prize_List2_RewardBK2Frame_Item2Number
    -- 4 ~ 10  danh
    CampPVP2023_Prize_CtrlList_DaiBi[3] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[3][1] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[3][1].showCtrl = CampPVP2023_Prize_List3_RewardBK2Frame_Item1
    CampPVP2023_Prize_CtrlList_DaiBi[3][1].showNum = CampPVP2023_Prize_List3_RewardBK2Frame_Item1Number
    CampPVP2023_Prize_CtrlList_DaiBi[3][2] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[3][2].showCtrl = CampPVP2023_Prize_List3_RewardBK2Frame_Item2
    CampPVP2023_Prize_CtrlList_DaiBi[3][2].showNum = CampPVP2023_Prize_List3_RewardBK2Frame_Item2Number
    -- 11 ~ 20  danh
    CampPVP2023_Prize_CtrlList_DaiBi[4] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[4][1] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[4][1].showCtrl = CampPVP2023_Prize_List4_RewardBK2Frame_Item1
    CampPVP2023_Prize_CtrlList_DaiBi[4][1].showNum = CampPVP2023_Prize_List4_RewardBK2Frame_Item1Number
    CampPVP2023_Prize_CtrlList_DaiBi[4][2] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[4][2].showCtrl = CampPVP2023_Prize_List4_RewardBK2Frame_Item2
    CampPVP2023_Prize_CtrlList_DaiBi[4][2].showNum = CampPVP2023_Prize_List4_RewardBK2Frame_Item2Number
    -- 21 ~ 30  danh
    CampPVP2023_Prize_CtrlList_DaiBi[5] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[5][1] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[5][1].showCtrl = CampPVP2023_Prize_List5_RewardBK2Frame_Item1
    CampPVP2023_Prize_CtrlList_DaiBi[5][1].showNum = CampPVP2023_Prize_List5_RewardBK2Frame_Item1Number
    CampPVP2023_Prize_CtrlList_DaiBi[5][2] = {}
    CampPVP2023_Prize_CtrlList_DaiBi[5][2].showCtrl = CampPVP2023_Prize_List5_RewardBK2Frame_Item2
    CampPVP2023_Prize_CtrlList_DaiBi[5][2].showNum = CampPVP2023_Prize_List5_RewardBK2Frame_Item2Number
	
	 -- cån cÑ Chiªn Linh KÏ tØ di ðµng ðÕi t®
    CampPVP2023_Prize_CtrlList_FlagDaiBi = {}
    -- 1 danh
    CampPVP2023_Prize_CtrlList_FlagDaiBi[1] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[1][1] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[1][1].showCtrl = CampPVP2023_Prize_List1_RewardBK3Frame_Item1
    CampPVP2023_Prize_CtrlList_FlagDaiBi[1][1].showNum = CampPVP2023_Prize_List1_RewardBK3Frame_Item1Number
    CampPVP2023_Prize_CtrlList_FlagDaiBi[1][2] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[1][2].showCtrl = CampPVP2023_Prize_List1_RewardBK3Frame_Item2
    CampPVP2023_Prize_CtrlList_FlagDaiBi[1][2].showNum = CampPVP2023_Prize_List1_RewardBK3Frame_Item2Number
    -- 2 ~ 3  danh
    CampPVP2023_Prize_CtrlList_FlagDaiBi[2] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[2][1] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[2][1].showCtrl = CampPVP2023_Prize_List2_RewardBK3Frame_Item1
    CampPVP2023_Prize_CtrlList_FlagDaiBi[2][1].showNum = CampPVP2023_Prize_List2_RewardBK3Frame_Item1Number
    CampPVP2023_Prize_CtrlList_FlagDaiBi[2][2] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[2][2].showCtrl = CampPVP2023_Prize_List2_RewardBK3Frame_Item2
    CampPVP2023_Prize_CtrlList_FlagDaiBi[2][2].showNum = CampPVP2023_Prize_List2_RewardBK3Frame_Item2Number
    -- 4 ~ 10  danh
    CampPVP2023_Prize_CtrlList_FlagDaiBi[3] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[3][1] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[3][1].showCtrl = CampPVP2023_Prize_List3_RewardBK3Frame_Item1
    CampPVP2023_Prize_CtrlList_FlagDaiBi[3][1].showNum = CampPVP2023_Prize_List3_RewardBK3Frame_Item1Number
    CampPVP2023_Prize_CtrlList_FlagDaiBi[3][2] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[3][2].showCtrl = CampPVP2023_Prize_List3_RewardBK3Frame_Item2
    CampPVP2023_Prize_CtrlList_FlagDaiBi[3][2].showNum = CampPVP2023_Prize_List3_RewardBK3Frame_Item2Number
    -- 11 ~ 20  danh
    CampPVP2023_Prize_CtrlList_FlagDaiBi[4] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[4][1] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[4][1].showCtrl = CampPVP2023_Prize_List4_RewardBK3Frame_Item1
    CampPVP2023_Prize_CtrlList_FlagDaiBi[4][1].showNum = CampPVP2023_Prize_List4_RewardBK3Frame_Item1Number
    CampPVP2023_Prize_CtrlList_FlagDaiBi[4][2] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[4][2].showCtrl = CampPVP2023_Prize_List4_RewardBK3Frame_Item2
    CampPVP2023_Prize_CtrlList_FlagDaiBi[4][2].showNum = CampPVP2023_Prize_List4_RewardBK3Frame_Item2Number
    -- 21 ~ 30  danh
    CampPVP2023_Prize_CtrlList_FlagDaiBi[5] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[5][1] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[5][1].showCtrl = CampPVP2023_Prize_List5_RewardBK3Frame_Item1
    CampPVP2023_Prize_CtrlList_FlagDaiBi[5][1].showNum = CampPVP2023_Prize_List5_RewardBK3Frame_Item1Number
    CampPVP2023_Prize_CtrlList_FlagDaiBi[5][2] = {}
    CampPVP2023_Prize_CtrlList_FlagDaiBi[5][2].showCtrl = CampPVP2023_Prize_List5_RewardBK3Frame_Item2
    CampPVP2023_Prize_CtrlList_FlagDaiBi[5][2].showNum = CampPVP2023_Prize_List5_RewardBK3Frame_Item2Number
end -- end CampPVP2023_Prize_InitCtrlList()

function CampPVP2023_Prize_Show()
    if (not this:IsVisible()) then
        this:Show()

        -- nªu tri¬n lãm kh±ng ki®n li®t bi¬u không có m¾i b¡t ð¥u hoá  li«n m¾i b¡t ð¥u ð±i mµt chút
        if (CampPVP2023_Prize_CtrlList_Win == nil or CampPVP2023_Prize_CtrlList_Lose == nil or CampPVP2023_Prize_CtrlList_DaiBi == nil or CampPVP2023_Prize_CtrlList_FlagDaiBi == nil) then
            CampPVP2023_Prize_InitCtrlList()
        end
    end
end -- end func CampPVP2023_Prize_Show()

function CampPVP2023_Prize_Hide()
    this:Hide()
end -- end func CampPVP2023_Prize_Hide()

-- ðóng cØa cái nút sñ ki®n
function CampPVP2023_Prize_CloseClicked()
    CampPVP2023_Prize_Hide()
end -- end func CampPVP2023_Prize_CloseClicked()

-- näy sinh cái m¾i thß·ng cho v§t ph¦m
function CampPVP2023_Prize_ShowAwardList()
    -- nªu tri¬n lãm kh±ng ki®n li®t bi¬u không có m¾i b¡t ð¥u hoá  li«n m¾i b¡t ð¥u ð±i mµt chút
    if (CampPVP2023_Prize_CtrlList_Win == nil or CampPVP2023_Prize_CtrlList_Lose == nil or CampPVP2023_Prize_CtrlList_DaiBi == nil or CampPVP2023_Prize_CtrlList_FlagDaiBi == nil) then
        CampPVP2023_Prize_InitCtrlList()
    end

    local levelStage = CampPVP2023_Prize_GetLevelStage() + 1
    if (levelStage < 1) then
        return
    end
	
	-- ðÕi t®
    for i=1, table.getn(CampPVP2023_Prize_CtrlList_DaiBi), 1 do
        for j=1, table.getn(CampPVP2023_Prize_CtrlList_DaiBi[i]), 1 do
            if (CampPVP2023_Prize_AwardList.DaiBi[i][levelStage] ~= nil) then
                local award = CampPVP2023_Prize_AwardList.DaiBi[i][levelStage][j]
                if (award ~= nil) then
                    if (CampPVP2023_Prize_CtrlList_DaiBi[i][j] ~= nil) then
                        local theAction = DataPool:CreateActionItemForShow(award.id, 1)
						CampPVP2023_Prize_CtrlList_DaiBi[i][j].showCtrl:SetActionItem(theAction)
						local numText = ScriptGlobal_Format("#{SLDZ_220216_130}", award.num)
                        CampPVP2023_Prize_CtrlList_DaiBi[i][j].showNum:SetText(numText)
                        CampPVP2023_Prize_CtrlList_DaiBi[i][j].showCtrl:Show()
                    end
                else
                    CampPVP2023_Prize_CtrlList_DaiBi[i][j].showCtrl:Hide()
                end
            end
        end -- end for
    end -- end for
	
	-- c¶ xí ðÕi t®
    for i=1, table.getn(CampPVP2023_Prize_CtrlList_FlagDaiBi), 1 do
        for j=1, table.getn(CampPVP2023_Prize_CtrlList_FlagDaiBi[i]), 1 do
            if (CampPVP2023_Prize_AwardList.FlagDaiBi[i][levelStage] ~= nil) then
                local award = CampPVP2023_Prize_AwardList.FlagDaiBi[i][levelStage][j]
                if (award ~= nil) then
                    if (CampPVP2023_Prize_CtrlList_FlagDaiBi[i][j] ~= nil) then
                        local theAction = DataPool:CreateActionItemForShow(award.id, 1)
						CampPVP2023_Prize_CtrlList_FlagDaiBi[i][j].showCtrl:SetActionItem(theAction)
						local numText = ScriptGlobal_Format("#{SLDZ_220216_130}", award.num)
                        CampPVP2023_Prize_CtrlList_FlagDaiBi[i][j].showNum:SetText(numText)
                        CampPVP2023_Prize_CtrlList_FlagDaiBi[i][j].showCtrl:Show()
                    end
                else
                    CampPVP2023_Prize_CtrlList_FlagDaiBi[i][j].showCtrl:Hide()
                end
            end
        end -- end for
    end -- end for
	-- local myCamp = ZYPVP_RankList:Lua_ZYPVPVGetMyCamp()
	local myCamp = 1
    -- th¡ng lþi phß½ng
    for i=1, table.getn(CampPVP2023_Prize_CtrlList_Win), 1 do
        for j=1, table.getn(CampPVP2023_Prize_CtrlList_Win[i]), 1 do
            if (CampPVP2023_Prize_AwardList.Win[i][levelStage] ~= nil) then
                local award = CampPVP2023_Prize_AwardList.Win[i][levelStage][j]
                if (award ~= nil) then
                    if (CampPVP2023_Prize_CtrlList_Win[i][j] ~= nil) then
						if i == 1 and j == 1 then
							if myCamp == 1 then
								local theAction = DataPool:CreateActionItemForShow(award.id1, 1)
								CampPVP2023_Prize_CtrlList_Win[i][j].showCtrl:SetActionItem(theAction)
								local numText = ScriptGlobal_Format("#{SLDZ_220216_130}", award.num)
								CampPVP2023_Prize_CtrlList_Win[i][j].showNum:SetText(numText)
								CampPVP2023_Prize_CtrlList_Win[i][j].showCtrl:Show()
							else
								local theAction = DataPool:CreateActionItemForShow(award.id2, 1)
								CampPVP2023_Prize_CtrlList_Win[i][j].showCtrl:SetActionItem(theAction)
								local numText = ScriptGlobal_Format("#{SLDZ_220216_130}", award.num)
								CampPVP2023_Prize_CtrlList_Win[i][j].showNum:SetText(numText)
								CampPVP2023_Prize_CtrlList_Win[i][j].showCtrl:Show()
							end
						else
							local theAction = DataPool:CreateActionItemForShow(award.id, 1)
							CampPVP2023_Prize_CtrlList_Win[i][j].showCtrl:SetActionItem(theAction)
							local numText = ScriptGlobal_Format("#{SLDZ_220216_130}", award.num)
							CampPVP2023_Prize_CtrlList_Win[i][j].showNum:SetText(numText)
							CampPVP2023_Prize_CtrlList_Win[i][j].showCtrl:Show()
						end
                    end
                else
                    CampPVP2023_Prize_CtrlList_Win[i][j].showCtrl:Hide()
                end
            end
        end -- end for
    end -- end for

    -- th¤t bÕi phß½ng
    for i=1, table.getn(CampPVP2023_Prize_CtrlList_Lose), 1 do
        for j=1, table.getn(CampPVP2023_Prize_CtrlList_Lose[i]), 1 do
            if (CampPVP2023_Prize_AwardList.Lose[i][levelStage] ~= nil) then
                local award = CampPVP2023_Prize_AwardList.Lose[i][levelStage][j]
                if (award ~= nil) then
                    if (CampPVP2023_Prize_CtrlList_Lose[i][j] ~= nil) then
                        
						if i == 1 and j == 1 then
							if myCamp == 1 then
								local theAction = DataPool:CreateActionItemForShow(award.id1, 1)
								CampPVP2023_Prize_CtrlList_Lose[i][j].showCtrl:SetActionItem(theAction)
								local numText = ScriptGlobal_Format("#{SLDZ_220216_130}", award.num)
								CampPVP2023_Prize_CtrlList_Lose[i][j].showNum:SetText(numText)
								CampPVP2023_Prize_CtrlList_Lose[i][j].showCtrl:Show()
							else
								local theAction = DataPool:CreateActionItemForShow(award.id2, 1)
								CampPVP2023_Prize_CtrlList_Lose[i][j].showCtrl:SetActionItem(theAction)
								local numText = ScriptGlobal_Format("#{SLDZ_220216_130}", award.num)
								CampPVP2023_Prize_CtrlList_Lose[i][j].showNum:SetText(numText)
								CampPVP2023_Prize_CtrlList_Lose[i][j].showCtrl:Show()
							end
						else
							local theAction = DataPool:CreateActionItemForShow(award.id, 1)
							CampPVP2023_Prize_CtrlList_Lose[i][j].showCtrl:SetActionItem(theAction)
							local numText = ScriptGlobal_Format("#{SLDZ_220216_130}", award.num)
							CampPVP2023_Prize_CtrlList_Lose[i][j].showNum:SetText(numText)
							CampPVP2023_Prize_CtrlList_Lose[i][j].showCtrl:Show()
						end
                    end
                else
                    CampPVP2023_Prize_CtrlList_Lose[i][j].showCtrl:Hide()
                end
            end
        end -- end for
    end -- end for
end -- end func CampPVP2023_Prize_ShowAwardList()

-- thu hoÕch c¤p b§c ðoÕn
function CampPVP2023_Prize_GetLevelStage()
    local level = Player:GetData("LEVEL")

    if (level >= 60 and level <= 69) then
		return CampPVP2023_Prize_LevelStage.Stage60
	elseif (level >= 70 and level <= 79) then
        return CampPVP2023_Prize_LevelStage.Stage70
    elseif (level >= 80 and level <= 89) then
        return CampPVP2023_Prize_LevelStage.Stage80
    elseif (level >= 90 and level <= 109) then
        return CampPVP2023_Prize_LevelStage.Stage90
    elseif (level >= 110) then
        return CampPVP2023_Prize_LevelStage.Stage110
    end

    return CampPVP2023_Prize_LevelStage.StageError
end -- end func CampPVP2023_Prize_GetLevelStage()
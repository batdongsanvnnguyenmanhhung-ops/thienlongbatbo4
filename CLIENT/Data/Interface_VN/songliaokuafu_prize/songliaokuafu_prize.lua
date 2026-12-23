-- T300宋辽 奖励展示界面

-- 展示控件
local SongliaoKuafu_Prize_CtrlList_Win = nil
local SongliaoKuafu_Prize_CtrlList_Lose = nil

-- 保存UI默认位置
local SongliaoKuafu_Prize_UnifiedPosition = nil

-- 共有几档奖励
local SongliaoKuafu_Prize_Stage = 4

-- 奖励物品
local SongliaoKuafu_Prize_AwardList =
{
    -- 胜利奖励
	Win =
	{
		-- 一等
		[1] =
		{
			-- 60 - 69 级
			[1] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 300},
				-- 名剑币
				[2] = {id = 39923714, num = 15},
				-- 胜利礼包
				[3] = {id = 38005809, num = 1},
			},
			-- 70 - 79 级
			[2] = 
			{
				-- 战功符
				[1] = {id = 39923715, num = 400},
				-- 名剑币
				[2] = {id = 39923714, num = 22},
				-- 胜利礼包
				[3] = {id = 38005862, num = 1},
			},
			-- 80 - 89 级
			[3] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 400},
				-- 名剑币
				[2] = {id = 39923714, num = 22},
				-- 胜利礼包
				[3] = {id = 38005807, num = 1},
			},
			-- 90 - 109 级
			[4] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 500},
				-- 名剑币
				[2] = {id = 39923714, num = 30},
				-- 胜利礼包
				[3] = {id = 38005805, num = 1},
			},
			-- 110 - 119 级
			[5] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 500},
				-- 名剑币
				[2] = {id = 39923714, num = 30},
				-- 胜利礼包
				[3] = {id = 38005794, num = 1},
			},
		},
		-- 二等
		[2] =
		{
			-- 60 - 69 级
			[1] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 240},
				-- 名剑币
				[2] = {id = 39923714, num = 10},
				-- 胜利礼包
				[3] = {id = 38005809, num = 1},
			},
			-- 70 - 79 级
			[2] = 
			{
				-- 战功符
				[1] = {id = 39923715, num = 320},
				-- 名剑币
				[2] = {id = 39923714, num = 15},
				-- 胜利礼包
				[3] = {id = 38005862, num = 1},
			},
			-- 80 - 89 级
			[3] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 320},
				-- 名剑币
				[2] = {id = 39923714, num = 15},
				-- 胜利礼包
				[3] = {id = 38005807, num = 1},
			},
			-- 90 - 109 级
			[4] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 400},
				-- 名剑币
				[2] = {id = 39923714, num = 20},
				-- 胜利礼包
				[3] = {id = 38005805, num = 1},
			},
			-- 110 - 119 级
			[5] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 400},
				-- 名剑币
				[2] = {id = 39923714, num = 20},
				-- 胜利礼包
				[3] = {id = 38005794, num = 1},
			},
		},
		-- 三等
		[3] =
		{
			-- 60 - 69 级
			[1] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 180},
				-- 名剑币
				[2] = {id = 39923714, num = 6},
				-- 胜利礼包
				[3] = {id = 38005809, num = 1},
			},
			-- 70 - 79 级
			[2] = 
			{
				-- 战功符
				[1] = {id = 39923715, num = 240},
				-- 名剑币
				[2] = {id = 39923714, num = 8},
				-- 胜利礼包
				[3] = {id = 38005862, num = 1},
			},
			-- 80 - 89 级
			[3] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 240},
				-- 名剑币
				[2] = {id = 39923714, num = 8},
				-- 胜利礼包
				[3] = {id = 38005807, num = 1},
			},
			-- 90 - 109 级
			[4] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 300},
				-- 名剑币
				[2] = {id = 39923714, num = 10},
				-- 胜利礼包
				[3] = {id = 38005805, num = 1},
			},
			-- 110 - 119 级
			[5] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 300},
				-- 名剑币
				[2] = {id = 39923714, num = 10},
				-- 胜利礼包
				[3] = {id = 38005794, num = 1},
			},
		},
		-- 四等
		[4] =
		{
			-- 60 - 69 级
			[1] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 120},
				-- 胜利礼包
				[2] = {id = 38005809, num = 1},
			},
			-- 70 - 79 级
			[2] = 
			{
				-- 战功符
				[1] = {id = 39923715, num = 160},
				-- 胜利礼包
				[2] = {id = 38005862, num = 1},
			},
			-- 80 - 89 级
			[3] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 160},
				-- 胜利礼包
				[2] = {id = 38005807, num = 1},
			},
			-- 90 - 109 级
			[4] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 200},
				-- 胜利礼包
				[2] = {id = 38005805, num = 1},
			},
			-- 110 - 119 级
			[5] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 200},
				-- 胜利礼包
				[2] = {id = 38005794, num = 1},
			},
		},
		-- 五等
		[5] =
		{
			-- 60 - 69 级
			[1] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 60},
				-- 胜利礼包
				[2] = {id = 38005809, num = 1},
			},
			-- 70 - 79 级
			[2] = 
			{
				-- 战功符
				[1] = {id = 39923715, num = 80},
				-- 胜利礼包
				[2] = {id = 38005862, num = 1},
			},
			-- 80 - 89 级
			[3] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 80},
				-- 胜利礼包
				[2] = {id = 38005807, num = 1},
			},
			-- 90 - 109 级
			[4] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 100},
				-- 胜利礼包
				[2] = {id = 38005805, num = 1},
			},
			-- 110 - 119 级
			[5] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 100},
				-- 胜利礼包
				[2] = {id = 38005794, num = 1},
			},
		},
	},

	-- 失败奖励
	Lose =
	{
		-- 一等
		[1] =
		{
			-- 60 - 69 级
			[1] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 300},
				-- 名剑币
				[2] = {id = 39923714, num = 15},
				-- 胜利礼包
				[3] = {id = 38005810, num = 1},
			},
			-- 70 - 79 级
			[2] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 400},
				-- 名剑币
				[2] = {id = 39923714, num = 22},
				-- 胜利礼包
				[3] = {id = 38005863, num = 1},
			},
			-- 80 - 89 级
			[3] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 400},
				-- 名剑币
				[2] = {id = 39923714, num = 22},
				-- 胜利礼包
				[3] = {id = 38005808, num = 1},
			},
			-- 90 - 109 级
			[4] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 500},
				-- 名剑币
				[2] = {id = 39923714, num = 30},
				-- 胜利礼包
				[3] = {id = 38005806, num = 1},
			},
			-- 110 - 119 级
			[5] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 500},
				-- 名剑币
				[2] = {id = 39923714, num = 30},
				-- 胜利礼包
				[3] = {id = 38005795, num = 1},
			},
		},
		-- 二等
		[2] =
		{
			-- 60 - 69 级
			[1] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 240},
				-- 名剑币
				[2] = {id = 39923714, num = 10},
				-- 胜利礼包
				[3] = {id = 38005810, num = 1},
			},
			-- 70 - 79 级
			[2] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 320},
				-- 名剑币
				[2] = {id = 39923714, num = 15},
				-- 胜利礼包
				[3] = {id = 38005863, num = 1},
			},
			-- 80 - 89 级
			[3] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 320},
				-- 名剑币
				[2] = {id = 39923714, num = 15},
				-- 胜利礼包
				[3] = {id = 38005808, num = 1},
			},
			-- 90 - 109 级
			[4] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 400},
				-- 名剑币
				[2] = {id = 39923714, num = 20},
				-- 胜利礼包
				[3] = {id = 38005806, num = 1},
			},
			-- 110 - 119 级
			[5] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 400},
				-- 名剑币
				[2] = {id = 39923714, num = 20},
				-- 胜利礼包
				[3] = {id = 38005795, num = 1},
			},
		},
		-- 三等
		[3] =
		{
			-- 60 - 69 级
			[1] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 180},
				-- 名剑币
				[2] = {id = 39923714, num = 6},
				-- 胜利礼包
				[3] = {id = 38005810, num = 1},
			},
			-- 70 - 79 级
			[2] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 240},
				-- 名剑币
				[2] = {id = 39923714, num = 8},
				-- 胜利礼包
				[3] = {id = 38005863, num = 1},
			},
			-- 80 - 89 级
			[3] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 240},
				-- 名剑币
				[2] = {id = 39923714, num = 8},
				-- 胜利礼包
				[3] = {id = 38005808, num = 1},
			},
			-- 90 - 109 级
			[4] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 300},
				-- 名剑币
				[2] = {id = 39923714, num = 10},
				-- 胜利礼包
				[3] = {id = 38005806, num = 1},
			},
			-- 110 - 119 级
			[5] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 300},
				-- 名剑币
				[2] = {id = 39923714, num = 10},
				-- 胜利礼包
				[3] = {id = 38005795, num = 1},
			},
		},
		-- 四等
		[4] =
		{
			-- 60 - 69 级
			[1] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 120},
				-- 胜利礼包
				[2] = {id = 38005810, num = 1},
			},
			-- 70 - 79 级
			[2] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 160},
				-- 胜利礼包
				[2] = {id = 38005863, num = 1},
			},
			-- 80 - 89 级
			[3] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 160},
				-- 胜利礼包
				[2] = {id = 38005808, num = 1},
			},
			-- 90 - 109 级
			[4] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 200},
				-- 胜利礼包
				[2] = {id = 38005806, num = 1},
			},
			-- 110 - 119 级
			[5] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 200},
				-- 胜利礼包
				[2] = {id = 38005795, num = 1},
			},
		},
		-- 五等
		[5] =
		{
			-- 60 - 69 级
			[1] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 60},
				-- 胜利礼包
				[2] = {id = 38005810, num = 1},
			},
			-- 70 - 79 级
			[2] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 80},
				-- 胜利礼包
				[2] = {id = 38005863, num = 1},
			},
			-- 80 - 89 级
			[3] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 80},
				-- 胜利礼包
				[2] = {id = 38005808, num = 1},
			},
			-- 90 - 109 级
			[4] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 100},
				-- 胜利礼包
				[2] = {id = 38005806, num = 1},
			},
			-- 110 - 119 级
			[5] =
			{
				-- 战功符
				[1] = {id = 39923715, num = 100},
				-- 胜利礼包
				[2] = {id = 38005795, num = 1},
			},
		},
	},
} -- end SongliaoKuafu_Prize_AwardList

local SongliaoKuafu_Prize_LevelStage =
{
    StageError = -1,
	Stage60 = 0,            -- 60 - 69级
	Stage70 = 1,			-- 70 - 79级
    Stage80 = 2,            -- 80 - 89级
    Stage90 = 3,            -- 90 - 109级
    Stage110 = 4,           -- 110级以上
} -- end SongliaoKuafu_Prize_LevelStage


function SongliaoKuafu_Prize_PreLoad()
    this:RegisterEvent("TSL_SHOWAWARD", true)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", true)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)     -- 窗口分辨率发生变化
    this:RegisterEvent("ADJEST_UI_POS",false)               -- 窗口尺寸发生变化
end -- end func SongliaoKuafu_Prize_PreLoad()

function SongliaoKuafu_Prize_OnLoad()
    SongliaoKuafu_Prize_UnifiedPosition = SongliaoKuafu_Prize_Frame:GetProperty("UnifiedPosition")
    SongliaoKuafu_Prize_InitCtrlList()
end -- end func SongliaoKuafu_Prize_OnLoad()

function SongliaoKuafu_Prize_OnEvent(event)
    if (event == "TSL_SHOWAWARD") then
        SongliaoKuafu_Prize_Show()
        SongliaoKuafu_Prize_ShowAwardList()
    elseif (event == "HIDE_ON_SCENE_TRANSED") then
        SongliaoKuafu_Prize_Hide()
    elseif (event == "VIEW_RESOLUTION_CHANGED") then
        SongliaoKuafu_Prize_UnifiedPos()
    elseif (event == "ADJEST_UI_POS") then
        SongliaoKuafu_Prize_UnifiedPos()
    end
end -- end func SongliaoKuafu_Prize_OnEvent()

-- 界面默认位置
function SongliaoKuafu_Prize_UnifiedPos()
    if (this:IsVisible()) then
        if (SongliaoKuafu_Prize_UnifiedPosition ~= nil) then
            SongliaoKuafu_Prize_Frame:SetProperty("UnifiedPosition", SongliaoKuafu_Prize_UnifiedPosition)
        end
    end
end -- end func SongliaoKuafu_Prize_UnifiedPos()

-- 初始化展示控件列表
function SongliaoKuafu_Prize_InitCtrlList()
    -- 胜利方
    SongliaoKuafu_Prize_CtrlList_Win = {}
    -- 1名
    SongliaoKuafu_Prize_CtrlList_Win[1] = {}
    SongliaoKuafu_Prize_CtrlList_Win[1][1] = {}
    SongliaoKuafu_Prize_CtrlList_Win[1][1].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem1
    SongliaoKuafu_Prize_CtrlList_Win[1][1].showNum = SongliaoKuafu_Prize_Reward_BasicItem1Number
    SongliaoKuafu_Prize_CtrlList_Win[1][2] = {}
    SongliaoKuafu_Prize_CtrlList_Win[1][2].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem2
    SongliaoKuafu_Prize_CtrlList_Win[1][2].showNum = SongliaoKuafu_Prize_Reward_BasicItem2Number
    SongliaoKuafu_Prize_CtrlList_Win[1][3] = {}
    SongliaoKuafu_Prize_CtrlList_Win[1][3].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem3
    SongliaoKuafu_Prize_CtrlList_Win[1][3].showNum = SongliaoKuafu_Prize_Reward_BasicItem3Number
    -- 2 ~ 3 名
    SongliaoKuafu_Prize_CtrlList_Win[2] = {}
    SongliaoKuafu_Prize_CtrlList_Win[2][1] = {}
    SongliaoKuafu_Prize_CtrlList_Win[2][1].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem12
    SongliaoKuafu_Prize_CtrlList_Win[2][1].showNum = SongliaoKuafu_Prize_Reward_BasicItem12Number
    SongliaoKuafu_Prize_CtrlList_Win[2][2] = {}
    SongliaoKuafu_Prize_CtrlList_Win[2][2].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem22
    SongliaoKuafu_Prize_CtrlList_Win[2][2].showNum = SongliaoKuafu_Prize_Reward_BasicItem22Number
    SongliaoKuafu_Prize_CtrlList_Win[2][3] = {}
    SongliaoKuafu_Prize_CtrlList_Win[2][3].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem32
    SongliaoKuafu_Prize_CtrlList_Win[2][3].showNum = SongliaoKuafu_Prize_Reward_BasicItem32Number
    -- 4 ~ 10 名
    SongliaoKuafu_Prize_CtrlList_Win[3] = {}
    SongliaoKuafu_Prize_CtrlList_Win[3][1] = {}
    SongliaoKuafu_Prize_CtrlList_Win[3][1].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem13
    SongliaoKuafu_Prize_CtrlList_Win[3][1].showNum = SongliaoKuafu_Prize_Reward_BasicItem13Number
    SongliaoKuafu_Prize_CtrlList_Win[3][2] = {}
    SongliaoKuafu_Prize_CtrlList_Win[3][2].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem23
    SongliaoKuafu_Prize_CtrlList_Win[3][2].showNum = SongliaoKuafu_Prize_Reward_BasicItem23Number
    SongliaoKuafu_Prize_CtrlList_Win[3][3] = {}
    SongliaoKuafu_Prize_CtrlList_Win[3][3].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem33
    SongliaoKuafu_Prize_CtrlList_Win[3][3].showNum = SongliaoKuafu_Prize_Reward_BasicItem33Number
    -- 11 ~ 20 名
    SongliaoKuafu_Prize_CtrlList_Win[4] = {}
    SongliaoKuafu_Prize_CtrlList_Win[4][1] = {}
    SongliaoKuafu_Prize_CtrlList_Win[4][1].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem14
    SongliaoKuafu_Prize_CtrlList_Win[4][1].showNum = SongliaoKuafu_Prize_Reward_BasicItem14Number
    SongliaoKuafu_Prize_CtrlList_Win[4][2] = {}
    SongliaoKuafu_Prize_CtrlList_Win[4][2].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem24
    SongliaoKuafu_Prize_CtrlList_Win[4][2].showNum = SongliaoKuafu_Prize_Reward_BasicItem24Number
    SongliaoKuafu_Prize_CtrlList_Win[4][3] = {}
    SongliaoKuafu_Prize_CtrlList_Win[4][3].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem34
    SongliaoKuafu_Prize_CtrlList_Win[4][3].showNum = SongliaoKuafu_Prize_Reward_BasicItem34Number
    -- 21 ~ 30 名
    SongliaoKuafu_Prize_CtrlList_Win[5] = {}
    SongliaoKuafu_Prize_CtrlList_Win[5][1] = {}
    SongliaoKuafu_Prize_CtrlList_Win[5][1].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem15
    SongliaoKuafu_Prize_CtrlList_Win[5][1].showNum = SongliaoKuafu_Prize_Reward_BasicItem15Number
    SongliaoKuafu_Prize_CtrlList_Win[5][2] = {}
    SongliaoKuafu_Prize_CtrlList_Win[5][2].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem25
    SongliaoKuafu_Prize_CtrlList_Win[5][2].showNum = SongliaoKuafu_Prize_Reward_BasicItem25Number
    SongliaoKuafu_Prize_CtrlList_Win[5][3] = {}
    SongliaoKuafu_Prize_CtrlList_Win[5][3].showCtrl = SongliaoKuafu_Prize_Reward_BasicItem35
    SongliaoKuafu_Prize_CtrlList_Win[5][3].showNum = SongliaoKuafu_Prize_Reward_BasicItem35Number

    -- 失败方
    SongliaoKuafu_Prize_CtrlList_Lose = {}
    -- 1 名
    SongliaoKuafu_Prize_CtrlList_Lose[1] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[1][1] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[1][1].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem1
    SongliaoKuafu_Prize_CtrlList_Lose[1][1].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem1Number
    SongliaoKuafu_Prize_CtrlList_Lose[1][2] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[1][2].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem2
    SongliaoKuafu_Prize_CtrlList_Lose[1][2].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem2Number
    SongliaoKuafu_Prize_CtrlList_Lose[1][3] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[1][3].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem3
    SongliaoKuafu_Prize_CtrlList_Lose[1][3].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem3Number
    -- 2 ~ 3 名
    SongliaoKuafu_Prize_CtrlList_Lose[2] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[2][1] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[2][1].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem12
    SongliaoKuafu_Prize_CtrlList_Lose[2][1].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem12Number
    SongliaoKuafu_Prize_CtrlList_Lose[2][2] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[2][2].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem22
    SongliaoKuafu_Prize_CtrlList_Lose[2][2].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem22Number
    SongliaoKuafu_Prize_CtrlList_Lose[2][3] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[2][3].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem32
    SongliaoKuafu_Prize_CtrlList_Lose[2][3].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem32Number
    -- 4 ~ 10 名
    SongliaoKuafu_Prize_CtrlList_Lose[3] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[3][1] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[3][1].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem13
    SongliaoKuafu_Prize_CtrlList_Lose[3][1].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem13Number
    SongliaoKuafu_Prize_CtrlList_Lose[3][2] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[3][2].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem23
    SongliaoKuafu_Prize_CtrlList_Lose[3][2].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem23Number
    SongliaoKuafu_Prize_CtrlList_Lose[3][3] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[3][3].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem33
    SongliaoKuafu_Prize_CtrlList_Lose[3][3].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem33Number
    -- 11 ~ 20 名
    SongliaoKuafu_Prize_CtrlList_Lose[4] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[4][1] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[4][1].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem14
    SongliaoKuafu_Prize_CtrlList_Lose[4][1].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem14Number
    SongliaoKuafu_Prize_CtrlList_Lose[4][2] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[4][2].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem24
    SongliaoKuafu_Prize_CtrlList_Lose[4][2].showNum= SongliaoKuafu_Prize_Reward_AdvancedItem24Number
    SongliaoKuafu_Prize_CtrlList_Lose[4][3] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[4][3].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem34
    SongliaoKuafu_Prize_CtrlList_Lose[4][3].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem34Number
    -- 21 ~ 30 名
    SongliaoKuafu_Prize_CtrlList_Lose[5] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[5][1] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[5][1].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem15
    SongliaoKuafu_Prize_CtrlList_Lose[5][1].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem15Number
    SongliaoKuafu_Prize_CtrlList_Lose[5][2] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[5][2].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem25
    SongliaoKuafu_Prize_CtrlList_Lose[5][2].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem25Number
    SongliaoKuafu_Prize_CtrlList_Lose[5][3] = {}
    SongliaoKuafu_Prize_CtrlList_Lose[5][3].showCtrl = SongliaoKuafu_Prize_Reward_AdvancedItem35
    SongliaoKuafu_Prize_CtrlList_Lose[5][3].showNum = SongliaoKuafu_Prize_Reward_AdvancedItem35Number
end -- end SongliaoKuafu_Prize_InitCtrlList()

function SongliaoKuafu_Prize_Show()
    if (not this:IsVisible()) then
        this:Show()

        -- 如果展示控件列表没有初始化 就初始换一下
        if (SongliaoKuafu_Prize_CtrlList_Win == nil or SongliaoKuafu_Prize_CtrlList_Lose == nil) then
            SongliaoKuafu_Prize_InitCtrlList()
        end
    end
end -- end func SongliaoKuafu_Prize_Show()

function SongliaoKuafu_Prize_Hide()
    this:Hide()
end -- end func SongliaoKuafu_Prize_Hide()

-- 关闭按钮事件
function SongliaoKuafu_Prize_CloseClicked()
    SongliaoKuafu_Prize_Hide()
end -- end func SongliaoKuafu_Prize_CloseClicked()

-- 刷新奖励物品
function SongliaoKuafu_Prize_ShowAwardList()
    -- 如果展示控件列表没有初始化 就初始换一下
    if (SongliaoKuafu_Prize_CtrlList_Win == nil or SongliaoKuafu_Prize_CtrlList_Lose == nil) then
        SongliaoKuafu_Prize_InitCtrlList()
    end

    local levelStage = SongliaoKuafu_Prize_GetLevelStage() + 1
    if (levelStage < 1) then
        return
    end

    -- 胜利方
    for i=1, table.getn(SongliaoKuafu_Prize_CtrlList_Win), 1 do
        for j=1, table.getn(SongliaoKuafu_Prize_CtrlList_Win[i]), 1 do
            if (SongliaoKuafu_Prize_AwardList.Win[i][levelStage] ~= nil) then
                local award = SongliaoKuafu_Prize_AwardList.Win[i][levelStage][j]
                if (award ~= nil) then
                    if (SongliaoKuafu_Prize_CtrlList_Win[i][j] ~= nil) then
                        local theAction = DataPool:CreateActionItemForShow(award.id, 1)
						SongliaoKuafu_Prize_CtrlList_Win[i][j].showCtrl:SetActionItem(theAction:GetID())
						local numText = ScriptGlobal_Format("#{SLDZ_220216_130}", award.num)
                        SongliaoKuafu_Prize_CtrlList_Win[i][j].showNum:SetText(numText)
                        SongliaoKuafu_Prize_CtrlList_Win[i][j].showCtrl:Show()
                    end
                else
                    SongliaoKuafu_Prize_CtrlList_Win[i][j].showCtrl:Hide()
                end
            end
        end -- end for
    end -- end for

    -- 失败方
    for i=1, table.getn(SongliaoKuafu_Prize_CtrlList_Lose), 1 do
        for j=1, table.getn(SongliaoKuafu_Prize_CtrlList_Lose[i]), 1 do
            if (SongliaoKuafu_Prize_AwardList.Lose[i][levelStage] ~= nil) then
                local award = SongliaoKuafu_Prize_AwardList.Lose[i][levelStage][j]
                if (award ~= nil) then
                    if (SongliaoKuafu_Prize_CtrlList_Lose[i][j] ~= nil) then
                        local theAction = DataPool:CreateActionItemForShow(award.id, 1)
						SongliaoKuafu_Prize_CtrlList_Lose[i][j].showCtrl:SetActionItem(theAction:GetID())
						local numText = ScriptGlobal_Format("#{SLDZ_220216_130}", award.num)
                        SongliaoKuafu_Prize_CtrlList_Lose[i][j].showNum:SetText(numText)
                        SongliaoKuafu_Prize_CtrlList_Lose[i][j].showCtrl:Show()
                    end
                else
                    SongliaoKuafu_Prize_CtrlList_Lose[i][j].showCtrl:Hide()
                end
            end
        end -- end for
    end -- end for
end -- end func SongliaoKuafu_Prize_ShowAwardList()

-- 获取等级段
function SongliaoKuafu_Prize_GetLevelStage()
    local level = Player:GetLevel()

    if (level >= 60 and level <= 69) then
		return SongliaoKuafu_Prize_LevelStage.Stage60
	elseif (level >= 70 and level <= 79) then
        return SongliaoKuafu_Prize_LevelStage.Stage70
    elseif (level >= 80 and level <= 89) then
        return SongliaoKuafu_Prize_LevelStage.Stage80
    elseif (level >= 90 and level <= 109) then
        return SongliaoKuafu_Prize_LevelStage.Stage90
    elseif (level >= 110) then
        return SongliaoKuafu_Prize_LevelStage.Stage110
    end

    return SongliaoKuafu_Prize_LevelStage.StageError
end -- end func SongliaoKuafu_Prize_GetLevelStage()
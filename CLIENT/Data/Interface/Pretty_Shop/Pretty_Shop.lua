local adjest_pos
local frame -- for shop content
local selected_catalog
local catalog_btns
local catalog_btns2
local catalog_btns_red
local catalog_btns_red2
local catalog_btns_lock
local catalog_btns_lock2
local actions = {}
local cur_list =
{
    -- id in config
    -- name, show id, time_type, time_start, time_end, num, price
}

local Pretty_Shop_CoinAItem = {}

local level_images =
{
    "set:Pretty01 image:Normal_1",
    "set:Pretty01 image:Normal_2",
    "set:Pretty01 image:Normal_3",
    "set:Pretty01 image:Normal_4",
    "set:Pretty01 image:Normal_5",
    "set:Pretty01 image:Normal_6",
    "set:Pretty01 image:Normal_7",
    "set:Pretty01 image:Normal_8",
    "set:Pretty01 image:Normal_9",
    "set:Pretty01 image:Normal_10",
}

local pretty_shop_money_images = {
	"set:Pretty01 image:Small_Yuanbao",			-- ??
	"set:CommonFrame38 image:Lace_JiaoziJin2",	-- ??
	"set:Pretty01 image:Small_Yubi",			-- ??
}


local pretty_shop_zhekou_images = {
	"set:Jincheng01 image:Zhe_BK",   -- ?????
	"set:Pretty01 image:Discount_BK", --???
}



local g_Pretty_Shop_Limit_BeginDay = 20210409
local g_Pretty_Shop_Limit_EndDay = 20210411


--trang phøc m¯t ðÕi t® mua
local g_wg_coinbind = 38005274
local g_wg_coin = 38005275
-------------------------------------------------
--dß¾i là ð¥y nåm Khánh ð£c tä tham s¯ ---------------------------
-------------------------------------------------

--ð¥y nåm Khánh thä ra tiêu c¯t trang phøc m¯t  ZNQ_ITEMIDS
 
local g_ZNQ_ITEMIDS = {20307227,30008212,10126219,38005256}
local g_ZNQ_TIPS_CHECKID =  38005256

--ð¥y nåm Khánh trang phøc m¯t tß cách hoÕt ðµng ch¯t m·
local g_ZNQ_OPEN = 1
--ð¥y nåm Khánh th¶i gian
local g_ZNQ_LimitDate = {
	20210422,
	20210512,
}
--lâm th¶i kích hoÕt cØa hàng c¤p b§c
local g_ZNQ_ShopUIInd = 4

--lâm th¶i chiªt kh¤u l¾n nh¤t ðµ mÕnh yªu
local g_DiscountMax = 5

local g_Pretty_Shop_Limit_ItemTimers = {
	20210422,
	20210423
}

local function findItemByID(ID)
	for i, itemID in g_ZNQ_ITEMIDS do
		if itemID == ID then
			return true
		end
	end
	return false
end

--**********************************
--hay không lâm th¶i kích hoÕt
--**********************************
local function ZNQ_IsTempActiveTempShop()
	local curData = WGAch:GetCJMaxCur()
	local today = tonumber(GetServerDayTime())
	if today >= g_ZNQ_LimitDate[1] and today <= g_ZNQ_LimitDate[2]  then
		if curData.param0 == 1 and curData.cur_level < g_ZNQ_ShopUIInd  then
			return 1
		end
	end	
	return 0
end



--**********************************
--hay không vînh cØu kích hoÕt
--**********************************
local function ZNQ_IsNotActiveTempShop()
	local curData = WGAch:GetCJMaxCur()
	if curData.param0 ~= 1 and curData.cur_level < g_ZNQ_ShopUIInd then
		return 1
	end
	return 0
end


--**********************************
--hay không kích hoÕt lâm th¶i mua tß cách  
--**********************************
local function ZNQ_IsActiveTempShop()
	local curData = WGAch:GetCJMaxCur()
	if curData.param0 == 1 or curData.cur_level >= g_ZNQ_ShopUIInd then
		return 1
	end
	return 0
end

--***************************************************
--thu hoÕch chiªt kh¤u tr¸ s¯ cùng nhö nh¤t giá tr¸, cñc ðÕi, chiªt kh¤u s¯ l¥n ðã dùng hªt t¡c Vi 1
--***************************************************
local function ZNQ_OnGetDiscount()
	local nowday = tonumber(GetServerDayTime())
	local curData = WGAch:GetCJMaxCur()
	local nMDData = curData.param1
	local nMDDay = math.floor(nMDData/10000)
	local nTodaySHFlag = 0
	if nowday == nMDDay then
		nTodaySHFlag = 1
	end
	local nMDCurDiscount = math.mod(nMDData,100)
	return 100-nMDCurDiscount, 100-g_DiscountMax, nTodaySHFlag
end

--**********************************
--hay không b¸ vây hoÕt ðµng th¶i gian  
--**********************************
local function ZNQ_CheckRightTime()
	local today = tonumber(GetServerDayTime())
	if today >= g_ZNQ_LimitDate[1] and today <= g_ZNQ_LimitDate[2]  then
		return 1
	end
	
	if today < g_ZNQ_LimitDate[1] then
		return -1
	end
	
	if today > g_ZNQ_LimitDate[2] then
		return -2
	end
	return 0
end
--tÕm th¶i ðóng cØa hÕn khi cØa hàng, dùng không ðªn
local function isShowLimitShop()
	local curTime2Day = tonumber(GetServerDayTime())
	if curTime2Day >= g_Pretty_Shop_Limit_BeginDay and curTime2Day <= g_Pretty_Shop_Limit_EndDay then
		return 0
	end
	return 0
end


local function update_red_point()
	for k,v in pairs(catalog_btns_red) do
		v:Hide()
	end
	local cur = AppearanceLevel()
	-- if isShowLimitShop() == 1 then
		-- for k, v in pairs(catalog_btns_red) do
        	-- v:Hide()
    	-- end
		-- if DataPool:Lua_IsRedPointInUIShow(26) == 1 then
			-- catalog_btns_red[cur.cur_level]:Show()
		-- end
			
		-- for k, v in pairs(catalog_btns_lock) do
			-- if k <= cur.cur_level or (ZNQ_IsTempActiveTempShop() == 1 and k == g_ZNQ_ShopUIInd) then
				-- v:Hide()
			-- else
				-- v:Show()	
			-- end
		-- end
	-- else
		for k, v in pairs(catalog_btns_red2) do
        	v:Hide()
    	end
		-- if DataPool:Lua_IsRedPointInUIShow(26) == 1 then
			-- catalog_btns_red2[cur.cur_level]:Show()
		-- end
	
		for k, v in pairs(catalog_btns_lock2) do
			if k <= cur.cur_level  then
				v:Hide()
			else
				v:Show()
			end
		end
	-- end
end

local function clean()
    selected_catalog = nil
    cur_list = {}
    for k, v in pairs(actions) do
        actions[k]:SetActionItem(-1)
        actions[k] = nil
    end
    actions = {}
end

function Pretty_Shop_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OPEN_WG_SHOP")
	this:RegisterEvent("UPDATE_WG_SHOP")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("UPDATE_YUANBAO", false)
	this:RegisterEvent("UPDATE_REDPOINT_IN_UI",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	-- this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
end

function Pretty_Shop_OnLoad()
	adjest_pos = Pretty_Shop_Frame:GetProperty("UnifiedPosition")
    frame = Pretty_Shop_Lace
    catalog_btns =
    {
		[0] = Pretty_Shop_ButtonTime,
        [1] = Pretty_Shop_Button01,
        [2] = Pretty_Shop_Button02,
        [3] = Pretty_Shop_Button03,
        [4] = Pretty_Shop_Button04,
        [5] = Pretty_Shop_Button05,
        [6] = Pretty_Shop_Button06,
        [7] = Pretty_Shop_Button07,
        [8] = Pretty_Shop_Button08,
        [9] = Pretty_Shop_Button09,
        [10] = Pretty_Shop_Button10,
    }
    
    catalog_btns2 = {
    	[1] = Pretty_Shop_Button01_0,
    	[2] = Pretty_Shop_Button02_0,
    	[3] = Pretty_Shop_Button03_0,
    	[4] = Pretty_Shop_Button04_0,
    	[5] = Pretty_Shop_Button05_0,
    	[6] = Pretty_Shop_Button06_0,
    	[7] = Pretty_Shop_Button07_0,
    	[8] = Pretty_Shop_Button08_0,
    	[9] = Pretty_Shop_Button09_0,
    	[10] = Pretty_Shop_Button10_0,
    }
    
    catalog_btns_red = {
		[0] = Pretty_Shop_ButtonTime_tips,
        [1] = Pretty_Shop_Button01_tips,
        [2] = Pretty_Shop_Button02_tips,
        [3] = Pretty_Shop_Button03_tips,
        [4] = Pretty_Shop_Button04_tips,
        [5] = Pretty_Shop_Button05_tips,
        [6] = Pretty_Shop_Button06_tips,
        [7] = Pretty_Shop_Button07_tips,
        [8] = Pretty_Shop_Button08_tips,
        [9] = Pretty_Shop_Button09_tips,
        [10] = Pretty_Shop_Button10_tips,
    }
    
    catalog_btns_red2 = {
    	[1] = Pretty_Shop_Button01_0_tips,
    	[2] = Pretty_Shop_Button02_0_tips,
    	[3] = Pretty_Shop_Button03_0_tips,
    	[4] = Pretty_Shop_Button04_0_tips,
    	[5] = Pretty_Shop_Button05_0_tips,
    	[6] = Pretty_Shop_Button06_0_tips,
    	[7] = Pretty_Shop_Button07_0_tips,
    	[8] = Pretty_Shop_Button08_0_tips,
    	[9] = Pretty_Shop_Button09_0_tips,
    	[10] = Pretty_Shop_Button10_0_tips,
    }
    
    catalog_btns_lock = {
		[0] = Pretty_Shop_ButtonTimeLock,
        [1] = Pretty_Shop_Button01Lock,
        [2] = Pretty_Shop_Button02Lock,
        [3] = Pretty_Shop_Button03Lock,
        [4] = Pretty_Shop_Button04Lock,
        [5] = Pretty_Shop_Button05Lock,
        [6] = Pretty_Shop_Button06Lock,
        [7] = Pretty_Shop_Button07Lock,
        [8] = Pretty_Shop_Button08Lock,
        [9] = Pretty_Shop_Button09Lock,
        [10] = Pretty_Shop_Button10Lock,
    }
    
    catalog_btns_lock2 = {
    	[1] = Pretty_Shop_Button01_0Lock,
    	[2] = Pretty_Shop_Button02_0Lock,
    	[3] = Pretty_Shop_Button03_0Lock,
    	[4] = Pretty_Shop_Button04_0Lock,
    	[5] = Pretty_Shop_Button05_0Lock,
    	[6] = Pretty_Shop_Button06_0Lock,
    	[7] = Pretty_Shop_Button07_0Lock,
    	[8] = Pretty_Shop_Button08_0Lock,
    	[9] = Pretty_Shop_Button09_0Lock,
    	[10] = Pretty_Shop_Button10_0Lock,
    }
	
	for i = 1,16 do
		Pretty_Shop_CoinAItem[i] = {
		_G[string.format("Pretty_Shop_CoinAItem%d_TimeBK",i)],
		_G[string.format("Pretty_Shop_CoinAItem%dBtn",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_Icon",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_NumBK",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_Num",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_IconMark",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_IconMark2",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_IconMark3",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_DiscountSign",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_EyeSign",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_Discount",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_DiscountBK",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_CostSign",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_Cost",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d_Name",i)],
		_G[string.format("Pretty_Shop_CoinAItem%d",i)],
		}
	end
end

local res_names =
{
    ["price"] = "Pretty_Shop_CoinAItem1_Cost",
    ["leftnum"] = "Pretty_Shop_CoinAItem1_Num",
    ["leftnumbk"] = "Pretty_Shop_CoinAItem1_NumBK",
    ["name"] = "Pretty_Shop_CoinAItem1_Name",
	["action"] = "Pretty_Shop_CoinAItem1_Icon",
	["look"]  = "Pretty_Shop_CoinAItem1_EyeSign",
    ["btn"] = "Pretty_Shop_CoinAItem1Btn",
    ["imageqin"] = "Pretty_Shop_CoinAItem1_IconMark",
    ["imagezhou"] = "Pretty_Shop_CoinAItem1_IconMark2",
    ["imagexian"] = "Pretty_Shop_CoinAItem1_IconMark3",
    ["sellcutnum"] = "Pretty_Shop_CoinAItem1_Discount",
    ["sellcutbk"] = "Pretty_Shop_CoinAItem1_DiscountBK",
    ["imagetime"] = "Pretty_Shop_CoinAItem1_DiscountSign",
    ["imagetimebk"] = "Pretty_Shop_CoinAItem1_TimeBK",
    ["moneyicon"] = "Pretty_Shop_CoinAItem1_CostSign"
}

local time_type =
{
    normal = 0,
    week   = 1,
    specify= 2,
}

local function GetLvScore(lv)
	local nAppearPoint ={
	{1,350000,"Thanh nhã"},	
	{2,450000,"Tu¤n d§t"},	
	{3,650000,"Lâm Phong"},	
	{4,800000,"Lßu vân"},	
	{5,950000,"Kh·i hà"},	
	{6,1100000,"Tinh màu"},	
	{7,1300000,"Ánh trång"},	
	{8,1500000,"Kinh h°ng"},	
	{9,8800000,"Tuy®t ðÕi"},	
	}
	if nAppearPoint[lv] == nil then
		return 0
	end
	return nAppearPoint[lv][2]
end

local function level_show()
    local text = Pretty_Shop_Text
    local cur = AppearanceLevel()
	local cur_value = DataPool:GetZDPingFeng(0)
    assert(type(cur) == "table")
    -- local max_value = WGAch:GetMaxVal()
    if cur.cur_level == cur.max_level then
		text:SetText(string.format("#cffe1b8trang b¸ cho ði¬m: %s/%s",cur_value))
    else
        text:SetText(string.format("#cffe1b8trang b¸ cho ði¬m: %s/%s", cur_value, cur.max_value))
    end

    text = Pretty_Shop_Text2
   	local textIcon = Pretty_Shop_PicDOT
    if cur.cur_level >= selected_catalog then
        text:Hide()
        textIcon:Hide()
    else
        text:Show()
        textIcon:Show()
        local val = GetLvScore(selected_catalog-1)
        text:SetText(string.format("#cffe1b8ðÕt t¾i %s trang b¸ cho ði¬m có th¬ giäi khóa bän giai cØa hàng", val))
    end

    local pic = Pretty_Shop_Pic
    pic:SetProperty("Image", level_images[cur.cur_level] or "")
end

local function date(t)
		local year = math.floor(t/10000)
    local month_day = math.mod(t,10000)
    local month = math.floor(month_day/100)
    local day = math.mod(month_day,100)
    return year, month, day
end

--: !!!reloadscript =Pretty_Shop
local function cur_show()
		-- local curTime2Day = tonumber(GetServerDayTime())
		-- if isShowLimitShop() == 1 then
			-- Pretty_Shop_Bk1:Hide()
			-- Pretty_Shop_Bk2:Show()
		-- else
			Pretty_Shop_Bk1:Show()
			Pretty_Shop_Bk2:Hide()
		-- end
    local cnt = table.getn(cur_list)
	for i = 1,16 do
		Pretty_Shop_CoinAItem[i][16]:Hide()
		Pretty_Shop_CoinAItem[i][10]:Hide()
		Pretty_Shop_CoinAItem[i][9]:Hide()
		Pretty_Shop_CoinAItem[i][10]:Hide()
		Pretty_Shop_CoinAItem[i][12]:Hide()
		Pretty_Shop_CoinAItem[i][11]:Hide()
		Pretty_Shop_CoinAItem[i][5]:Hide()
		Pretty_Shop_CoinAItem[i][4]:Hide()
		Pretty_Shop_CoinAItem[i][8]:Hide()
		Pretty_Shop_CoinAItem[i][7]:Hide()
		Pretty_Shop_CoinAItem[i][6]:Hide()
	end
	--v§t ph¦m tin tÑc
    for i = 1, cnt do
        local item = cur_list[i]
		Pretty_Shop_CoinAItem[i][1]:SetProperty("Image","set:Pretty01 image:Item_BK_LT")
		-- PushDebugMessage(""..item.id);
		if item.id > 0 then
			local theAction = DataPool:CreateActionItemForShow(tonumber(item.id),1)
			if theAction:GetID() ~= 0 then
				Pretty_Shop_CoinAItem[i][3]:SetActionItem( theAction:GetID() );
				Pretty_Shop_CoinAItem[i][16]:Show()
			end
		end

		-- local theAction = DataPool:CreateActionItemForShow(item.id,1)
		-- if theAction:GetID() ~= 0 then
			-- Pretty_Shop_CoinAItem[i][3]:SetActionItem( theAction:GetID() );
			-- -- Pretty_Shop_CoinAItem[i][3]:SetProperty("CornerChar", string.format( "BotRight %s", item.num ));
			-- Pretty_Shop_CoinAItem[i][16]:Show()
			-- -- Pretty_Shop_CoinAItem[i][15]:SetText("#cffe1b8"..PlayerPackage:GetItemName(item.id))
		-- end
		local fmtCut = item.zhekou/100
		local sellCutNum = Pretty_Shop_CoinAItem[i][11]
		local sellCutBk = Pretty_Shop_CoinAItem[i][12]
		if (fmtCut > 0 and fmtCut < 1) then
        	if math.mod(fmtCut*100,10) ~= 0 then
        		sellCutNum:SetText("#cffe1b8" .. string.format("%.1f",fmtCut*10) .. " Thi®t")
        	else
        		sellCutNum:SetText("#cffe1b8" .. fmtCut*10 .. " Thi®t")
			end
			sellCutBk:Show()
			sellCutNum:Show()		
		end
		local leftnum = Pretty_Shop_CoinAItem[i][5]
		local leftnumbk = Pretty_Shop_CoinAItem[i][4]
		--ti«n loÕi hình
		local moneyimage = pretty_shop_money_images[item.hb]
		Pretty_Shop_CoinAItem[i][13]:SetProperty("Image", moneyimage)
        if item.hb == 1 then
        	strPrice = string.format("#cffe1b8%s", math.floor(item.jg*fmtCut))
        elseif item.hb == 2 then
        	strPrice = string.format("#cffe1b8%s",math.floor(item.jg*fmtCut))
        elseif item.hb == 3 then
        	strPrice = string.format("#cffe1b8%s", math.floor(item.jg*fmtCut))
        end		
		Pretty_Shop_CoinAItem[i][14]:SetText("#cffe1b8" .. strPrice)
		--hÕn c¤u xØ lý (trß¾c không viªt)
		-- if item.xg ~= 0 then
			-- leftnum:Show()
			-- leftnumbk:Show()
		-- end
		
    end
end

local function select_catalog(which)
    	-- assert(selected_catalog)
		-- if isShowLimitShop() == 1 then
			for k, v in pairs(catalog_btns) do
				v:Hide()
				v:SetToolTip("")
			end
    		-- catalog_btns[which]:SetCheck(1)
		-- else
			for k, v in pairs(catalog_btns2) do
				v:SetCheck(0)
				v:SetToolTip("")
    		end
    		catalog_btns2[which]:SetCheck(1)
		-- end

		-- cur_list = WGAch:GetShopByLv(selected_catalog)
		-- assert(type(cur_list) == "table")
		-- table.sort(cur_list,function(a, b) return a.sortnum > b.sortnum end) 
		
		level_show()
		cur_show()
		local sYuanBaoNum = string.format("#cffe1b8có ðßþc nguyên bäo: %s",Player:GetData("YUANBAO"))	
		Pretty_Shop_TextYuanbao:SetText(sYuanBaoNum)
   	
   	-- local itemcount = PlayerPackage:CountAvailableItemByIDTable(g_wg_coin)
		-- local itemcountBind = PlayerPackage:CountAvailableItemByIDTable(g_wg_coinbind)
		-- local sDBNum = string. Format("#cffe1b8có ðßþc dao hoa bích: %s", 0)	
		-- Pretty_Shop_Text_Daibi:SetText(sDBNum)
		
		--ð¥y nåm Khánh hoÕt ðµng ð£c tä
		-- if g_ZNQ_OPEN == 1 and ZNQ_CheckRightTime() == 1 then
		-- 	Pretty_Shop_Text_Daibi:SetToolTip("#{ZNFCSZ_210316_57}")
		-- end
		-- if g_ZNQ_OPEN == 1 and ZNQ_CheckRightTime() == 1  then

			-- if ZNQ_IsTempActiveTempShop() == 1  then -- lâm th¶i kích hoÕt
				-- Pretty_Shop_Text_Fanchang:Hide()
				-- catalog_btns_lock2[g_ZNQ_ShopUIInd]:Hide()
				-- catalog_btns_lock[g_ZNQ_ShopUIInd]:Hide()
				-- catalog_btns2[g_ZNQ_ShopUIInd]: SetToolTip("#Y các hÕ ðã nh§n ðßþc #Gnhi­m la y ·tiêu c¯t #Y, #GKhuynh Qu¯c Lßþng Tßþng Hoan #Y, #GÐ¸nh Nhan Châu: Ngßng lµ #Y, #Gquª linh ki¬u tóc ð° #Ylâm th¶i mua tß cách, hªt hÕn t¾i #G2021Niên 5 nguy®t 12 ngày 24 khi #Y. ")
			-- elseif ZNQ_IsNotActiveTempShop() == 1 then  -- không có gì tß cách
				-- Pretty_Shop_Text_Fanchang:Show()
				-- Pretty_Shop_Text_Fanchang: SetText("#M5nguy®t 12 ngày 24 khi #cffe1b8ti«n tham dñ #Mtrß¶ng kiªm cùng quân ði #cffe1b8thu hoÕch lßu vân ph¦m giai cØa hàng #Mbµ ph§n thß½ng ph¦m #cffe1b8lâm th¶i mua tß cách. ")
				-- catalog_btns2[g_ZNQ_ShopUIInd]: SetToolTip("#G5 nguy®t 12 ngày 24 khi #Yti«n khä tham dñ #Gtrß¶ng kiªm cùng quân ði #YhoÕt ðµng thu hoÕch #Gdao hoa phøng la khoán #Y, Khä kích hoÕt lßu vân ph¦m giai cØa hàng #Gnhi­m la y ·tiêu c¯t #Y, #GKhuynh Qu¯c Lßþng Tßþng Hoan #Y, #GÐ¸nh Nhan Châu: Ngßng lµ #Y, #Gquª linh ki¬u tóc ð° #Ylâm th¶i mua tß cách. ")
			-- else
				-- Pretty_Shop_Text_Fanchang:Hide()
				-- catalog_btns2[g_ZNQ_ShopUIInd]:SetToolTip("")
			-- end
		-- else
			Pretty_Shop_Text_Fanchang:Hide()
		-- end
end

local function send_request(idx)
    -- assert(idx)
    Clear_XSCRIPT()
    Set_XSCRIPT_ScriptID(830244)
    Set_XSCRIPT_Function_Name("Pretty_Achievement")
	Set_XSCRIPT_Parameter(0, 4)
	Set_XSCRIPT_Parameter(1, selected_catalog)
	Set_XSCRIPT_Parameter(2, idx)
    Set_XSCRIPT_ParamCount(3)
    Send_XSCRIPT()
end

function PS_OnButton(idx)
	--phán ðoán tài li®u  cùng ðÕo cø lan
	-- local cnt = table.getn(cur_list)
	-- local itemCgn = nil
	-- for i = 1, cnt do
		-- if cur_list[i].id == idx then
			-- itemCgn = cur_list[i]
		-- end
	-- end

	-- local nBagType = itemCgn.bagType
    send_request(idx)
end

--ði¬m ðánh dñ lãm
function Pretty_Shop_Look_OnButton(idx)
	-- trß¾c phán ðoán hay không Vi tri¬n lãm ðÕo cø
	--local showitem = 1
	--if showitem < 1 then
	--	return
	--end

	-- cån cÑ IDnh§n ðßþc trß¾c m£t c¥n tri¬n lãm
	local dressid,hairid,faceid = Exterior:LuaFnGetPrettyShopPreviewDressInfo(idx)
	if dressid < 0 and hairid < 0 and faceid < 0 then
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID(888051)
		Set_XSCRIPT_Function_Name("DressPreview")
		Set_XSCRIPT_Parameter(0, dressid)
		Set_XSCRIPT_Parameter(1, hairid)
		Set_XSCRIPT_Parameter(2, faceid)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end


function PS_Select_Catalog(which)
		-- if isShowLimitShop() == 1 then
			selected_catalog = which
			--bi¬u hi®n hÕn khi cØa hàng th¶i gian nêu lên
			-- if selected_catalog == 0 then
				-- local year_s, month_s, day_s = date(g_Pretty_Shop_Limit_BeginDay)
				-- local year_e, month_e, day_e = date(g_Pretty_Shop_Limit_EndDay)
				-- local sMsg = string.format("#{WGPF_210226_06}", year_s, month_s, day_s, year_e, month_e, day_e)
				-- Pretty_Shop_TimeText:Show()
				-- Pretty_Shop_TimeText:SetText(sMsg)
			-- else
				-- Pretty_Shop_TimeText:Hide()
			-- end
		-- else
			-- selected_catalog = (which or selected_catalog) or 1
			--che d¤u hÕn khi cØa hàng th¶i gian nêu lên
			Pretty_Shop_TimeText:Hide()
		-- end
     Clear_XSCRIPT()
    Set_XSCRIPT_ScriptID(830244)
    Set_XSCRIPT_Function_Name("Pretty_Achievement")
    Set_XSCRIPT_Parameter(0, 3)
    Set_XSCRIPT_Parameter(1, selected_catalog)
    Set_XSCRIPT_ParamCount(2)
    Send_XSCRIPT()   
    -- 
    -- local cur = WGAch:GetCJMaxCur()
    -- if cur.cur_level == selected_catalog then
    	-- if DataPool:Lua_IsRedPointInUIShow(26) == 1 then
    		-- DataPool:Lua_SetRedPointInUIShow(26, 0)
    		-- PushEvent("UPDATE_REDPOINT_IN_UI_EX")
    	-- end
    -- end
    update_red_point()
end

function Pretty_Shop_OnEvent(event)
    if event == "UI_COMMAND" then
        local cmd = tonumber(arg0)
		if cmd == 88805101 then
			if Get_XParam_STR(0) == "REFERES_YAOHUABI_SHOW" then
				if this:IsVisible() then
					local huayaobi = Get_XParam_INT(1)		
					local sYuanBaoNum = string.format("#cffe1b8có ðßþc dao hoa bích: %s",huayaobi)	
					Pretty_Shop_Text_Daibi:SetText(sYuanBaoNum)
				end
			else
				clean()
				--tiªp thu v§t ph¦m tin tÑc
				cur_list = {}
				local shoe_list = Split(Get_XParam_STR(1),"\r")
				for i = 1,table.getn(shoe_list) do
					if shoe_list[i] ~= nil and shoe_list[i] ~= "" then
						local nInfo = Split(shoe_list[i],",")
						table.insert(cur_list,{id=tonumber(nInfo[1],16),zhekou=tonumber(nInfo[2]),xg=tonumber(nInfo[3]),hb=tonumber(nInfo[4]),jg=tonumber(nInfo[5]),index=tonumber(nInfo[6]),num=tonumber(nInfo[7])})
					end
				end				
				this:Show()
				update_red_point()
				selected_catalog = Get_XParam_INT(0)
				select_catalog(selected_catalog)
				local seleLevel = Get_XParam_INT(2)	
				-- select_catalog(which)		
				OpenWindow("Packet")

				local huayaobi = Get_XParam_INT(1)		
				local sYuanBaoNum = string.format("#cffe1b8có ðßþc dao hoa bích: %s",huayaobi)	
				Pretty_Shop_Text_Daibi:SetText(sYuanBaoNum)

			end	
        end
    elseif event == "OPEN_WG_SHOP" then
        clean()
        this:Show()
        update_red_point()
        PS_Select_Catalog()
        OpenWindow("Packet")
    elseif event == "UPDATE_WG_SHOP" then
        if this:IsVisible() == false then
            return
        end
        assert(selected_catalog)
        local oldScrollPos = frame:GetScrollPosition()	--??????????
        PS_Select_Catalog()
        frame:SetScrollPosition(oldScrollPos)
    elseif event == "UPDATE_YUANBAO" then
    	local sYuanBaoNum = string.format("#{WGPF_210226_07}",Player:GetData("YUANBAO"))	
    	Pretty_Shop_TextYuanbao:SetText(sYuanBaoNum)
    elseif event == "PACKAGE_ITEM_CHANGED_EX" then
    	-- local itemcount = PlayerPackage:CountAvailableItemByIDTable(g_wg_coin)
		-- 	local itemcountBind = PlayerPackage:CountAvailableItemByIDTable(g_wg_coinbind)
		-- 	local sDBNum = string.format("#{ZNFCSZ_210316_56}",itemcount+itemcountBind)	
		-- 	Pretty_Shop_Text_Daibi:SetText(sDBNum)
    elseif event == "UPDATE_REDPOINT_IN_UI" then
    	update_red_point()
    end

    if this:IsVisible() then
        if event == "ADJEST_UI_POS" or
			event == "VIEW_RESOLUTION_CHANGED" then
				Pretty_Shop_ResetPos()
        elseif event == "HIDE_ON_SCENE_TRANSED" then
            this:Hide()
        end
    end
end

function Pretty_Shop_ResetPos()
    Pretty_Shop_Frame:SetProperty("UnifiedPosition", adjest_pos)
end

function Pretty_Shop_OnClosed()
    this:Hide()
	clean()
end

function Pretty_Shop_OnHiden()
	Pretty_Shop_OnClosed()
	PushEvent("CLOSE_MYSELF_PRETTYBUY")
end

function PS_Help()
    Clear_XSCRIPT()
    Set_XSCRIPT_ScriptID(888051)
    Set_XSCRIPT_Function_Name("help")
    Set_XSCRIPT_Parameter(0, 2)
    Set_XSCRIPT_ParamCount(1)
    Send_XSCRIPT()
end

function Pretty_Shop_OpenWaiGuanAch()
	PushEvent("OPEN_WG_ACHIEVEMENT")
end


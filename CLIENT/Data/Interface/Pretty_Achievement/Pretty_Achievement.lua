local adjest_pos
local frame -- for achievement content
local choice_item
local last_choice
local selected_level1 = 1
local level1s = {} -- res
local save_position = -1
local selected_Page =  0
local Achievement_MaxPage =  0
local res_names = 
{
"Pretty_Achievement_CoinAItem%d_Num",
"Pretty_Achievement_CoinAItem%d_Name",
"Pretty_Achievement_CoinAItem%d_Score",
"Pretty_Achievement_CoinAItem%d_Icon",
"Pretty_Achievement_CoinAItem%d_ProcessImage",
}

local res_Property = {}
local table_pretty = {}
local proc_msg =
{
    [0] = "0/1",
    [1] = "1/1",
}

local list_name =
{
    [1] = "Pretty_Achievement_CoinAItem1",
    [2] = "Pretty_Achievement_CoinAItem1",
    [3] = "Pretty_Achievement_CoinAItem2",
}
local cur_list =
{
    -- level, ach_idx, ach
    -- icon, name, score(or sum), prog, status(for level1, opened or closed)
    -- desc
}
local item_list=
{
}
local bigItem_list=
{
--[cur_list.index]=[bigchidindex]
}
local smallItem_list=
{
}
local enum_level =
{
    common  = 1,
    catalog = 2,
    child   = 3,
}

local enum_ach =
{
    realized   = 1,
    unrealized = 0,
}

local enum_status =
{
    closed = false,
    opened = true,
}

local enum_choice =
{
    all       = 0,
    actived   = 1,
    unactived = 2,
}
local offset=9;
local enableClick=false;
local enableTips=true;
local function update_red_point()
	if DataPool:Lua_IsRedPointInUIShow(26) == 1 then
     Pretty_Achievement_Shop_tips:Show()
  else
     Pretty_Achievement_Shop_tips:Hide()
	end
end

local function clean()
	selected_level1 = 1
	last_choice = nil
	cur_list = {}
	-- choice_item:ResetList()
	-- choice_item:ResetText()
	-- choice_item:ResetLastSelectIndex()
	--:frame:Clear()
	item_list=	{}
	bigItem_list={}
	smallItem_list={}	
end

local body_images =
{
    "set:Pretty01 image:Logo_01",
    "set:Pretty01 image:Logo_02",
    "set:Pretty01 image:Logo_03",
    "set:Pretty01 image:Logo_04",
    "set:Pretty01 image:Logo_05",
    "set:Pretty01 image:Logo_06",
    "set:Pretty01 image:Logo_07",
    "set:Pretty01 image:Logo_08",
    "set:Pretty01 image:Logo_09",
    "set:Pretty01 image:Logo_10",
}

local arrow_image = {
	[1] = {"set:Pretty01 image:BtnDown_Pushed", "set:Pretty01 image:BtnDown_Normal", "set:Pretty01 image:BtnDown_Hover"},
	[2] = {"set:Pretty01 image:BtnUp_Pushed", "set:Pretty01 image:BtnUp_Normal", "set:Pretty01 image:BtnUp_Hover"},
}

local function choice_default() --???
    Pretty_Achievement_Choice:ResetList()
    Pretty_Achievement_Choice:AddTextItem("Bi¬u hi®n toàn bµ", 0)
    Pretty_Achievement_Choice:AddTextItem("Ðã hoàn thành", 1)
    Pretty_Achievement_Choice:AddTextItem("Chßa xong thành", 2)
    Pretty_Achievement_Choice:SetCurrentSelect(0)
end

function Pretty_Achievement_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OPEN_WG_ACHIEVEMENT")
	this:RegisterEvent("UPDATE_WG_ACHIEVEMENT")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("UPDATE_REDPOINT_IN_UI",false)
	this:RegisterEvent("UPDATE_REDPOINT_IN_UI_EX",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function Pretty_Achievement_OnLoad()
	adjest_pos = Pretty_Achievement_Frame:GetProperty("UnifiedPosition")
    frame = Pretty_Achievement_Lace --???
    
    level1s = --????
    {
        Pretty_Achievement_Dress,
        Pretty_Achievement_Peishi,
        Pretty_Achievement_Decore,
        Pretty_Achievement_ZuoQi,
        Pretty_Achievement_Hair,
        Pretty_Achievement_Face,
        Pretty_Achievement_Futi,
        Pretty_Achievement_Pet,
        Pretty_Achievement_Zinv,
    }

    choice_item = Pretty_Achievement_Choice --?????
    choice_default()
	for i = 1,6 do
		res_Property[i]= {_G[string.format("Pretty_Achievement_CoinAItem%d_Num",i)],_G[string.format("Pretty_Achievement_CoinAItem%d_Name",i)],_G[string.format("Pretty_Achievement_CoinAItem%d_Score",i)],_G[string.format("Pretty_Achievement_CoinAItem%d_Icon",i)],_G[string.format("Pretty_Achievement_CoinAItem%d_ProcessImage",i)],_G[string.format("Pretty_Achievement_CoinAItem%d",i)],_G[string.format("Pretty_Achievement_CoinAItem%dBK",i)],}
	end	
	
	for i = 1,5 do
		res_Property[i][6]:Hide()
		res_Property[i][5]:Hide()
	end
	
end

function Lua_IsAchievementPage(nLvel)

	return 20
end

local function make_icon(icon)
    local ret
	if icon then
		local pos1, pos2 = string.find(icon, "._%d+$")
		if pos1 then
			local fn = string.sub(icon, 0, pos1)
			ret = string.format("set:%s image:%s", fn, icon)
		end
	end
	return ret 
end


local function left_show()
    local text = Pretty_Achievement_TopStage
    local cur = DataPool:GetZDPingFeng(0)
    local tablecur = AppearanceLevel()
    local max_value =tablecur.max_value
	local cur_level = tablecur.cur_level
	local max_level = 9
    if cur_level >= max_level then
        text:SetText(string.format("#cffe1b8trang b¸ cho ði¬m: %s/%s", cur, max_value))
        Pretty_Achievement_ScoreEXP:SetProgress(cur, max_value)

    else
        text:SetText(string.format("#cffe1b8trang b¸ cho ði¬m: %s/%s", cur, max_value))
        Pretty_Achievement_ScoreEXP:SetProgress(cur, max_value)
    end

    local image_bk = Pretty_Achievement_ImageBk
    image_bk:SetProperty("Image", body_images[cur_level] or "")
    
    if cur_level >= max_level then
        Pretty_Achievement_TopStageRank:Show()
        Pretty_Achievement_TopStageRank:SetText("#cffe1b8Ðã ðÕt b§c cao nh¤t")
    else
    	Pretty_Achievement_TopStageRank:Show()
    	local nextlvName =  tablecur.nextlvName
    	nextlvName = string.format("#cffe1b8tiªp theo giai: %s", nextlvName)
    	Pretty_Achievement_TopStageRank:SetText(nextlvName)
    end
   
end

function Pretty_Achievement_Page(Index)
	selected_Page = selected_Page + Index
	if selected_Page <= 0 then
		selected_Page = 0
	end
	if selected_Page >= Achievement_MaxPage then
		selected_Page = Achievement_MaxPage - 1
	end
	Pretty_Achievement_CurrentlyPage:SetText((selected_Page+1).."/"..Achievement_MaxPage)
	cur_show(selected_level1)
end	
--: ! ! ! reloadscript =Pretty_Achievement  proc: Tiªn ðµ ði«u    ach: Ðã ðÕt thành
function cur_show(selected1)

    left_show()
	local nJinDuHave = 0
	for i = 1,table.getn(table_pretty) do
		if table_pretty[i] == 1 then
			nJinDuHave = nJinDuHave + 1
		end
	end
    Pretty_Achievement_JinDu_Text:SetText(string.format("#cffe1b8trang b¸ cho ði¬m: %s/%s",nJinDuHave,table.getn(table_pretty)))
                                        --actived_cnt,
                                       -- all_cnt))
	for i = 1,5 do
		res_Property[i][6]:Hide()
		res_Property[i][5]:Hide()
	end
	--nµi dung chuyên ch·
	for i =  1 + selected_Page * 5,5 + selected_Page * 5 do
		local item = curAchievementlist(i,selected1)
		if item.name == nil then
			res_Property[i-selected_Page * 5][6]:Hide()	
		else
			local StrIcon = make_icon(item.icon)
			res_Property[i-selected_Page * 5][4]:SetProperty("Image",StrIcon)
			res_Property[i-selected_Page * 5][7]:SetToolTip(item.tip)
			res_Property[i-selected_Page * 5][2]:SetText("#cffe1b8"..item.name)
			res_Property[i-selected_Page * 5][3]:SetText("#cffe1b8"..item.score)
			res_Property[i-selected_Page * 5][6]:Show()
			if table_pretty[i] == 0 then
				res_Property[i-selected_Page * 5][5]:Hide()
			else
				res_Property[i-selected_Page * 5][5]:Show()
			end
		end
	end
end

--!!!reloadscript =Pretty_Achievement
function PA_Select_Lv1(lv)
    -- if selected_level1 ~= nil then
    	-- if selected_level1 == lv then
    		-- save_position = 1
    	-- else
    		-- save_position = 0
    	-- end
    -- end
    
    selected_level1 = lv
	for k, v in pairs(level1s) do
        v:SetCheck(0)
    end
    level1s[selected_level1]:SetCheck(1)
		
	last_choice = 0
	Achievement_MaxPage = math.ceil(Lua_IsAchievementPage(lv)/5)
	Pretty_Achievement_CurrentlyPage:SetText("1/"..Achievement_MaxPage)
	selected_Page = 0		
    -- cur_list = WGAch:GetCfgByLv(selected_level1)
    -- table.sort(cur_list,function(a, b) return a.weight > b.weight end)
    -- local cnt = table.getn(cur_list)
    -- for idx = 1, cnt do
        -- local item = cur_list[idx]

        -- if item.children ~= nil then
            -- local function sortTale(a, b)
                -- return a.weight > b.weight
            -- end
            -- table.sort(cur_list[idx].children,sortTale)
        -- end
    -- end

    -- assert(type(cur_list) == "table")
    
    choice_default()
    Clear_XSCRIPT()
    Set_XSCRIPT_ScriptID(830244)
    Set_XSCRIPT_Function_Name("Pretty_Achievement")
    Set_XSCRIPT_Parameter(0, 2)
    Set_XSCRIPT_Parameter(1, selected_level1)
    Set_XSCRIPT_ParamCount(2)
    Send_XSCRIPT()
end

function PA_Choice()

end

function Pretty_Achievement_OnEvent(event)
    if event == "UI_COMMAND" then
        local cmd = tonumber(arg0)
        if cmd == 172001 then
			table_pretty = {}
			local ServerEconh = Get_XParam_STR(0)
			for i = 1,string.len(ServerEconh) do
				local nInfo = string.sub(ServerEconh,i,i) 
				table_pretty[i] = tonumber(nInfo)
			end
			Achievement_MaxPage = math.ceil(Lua_IsAchievementPage(Get_XParam_INT(0))/5)
			Pretty_Achievement_CurrentlyPage:SetText("1/"..Achievement_MaxPage)
			selected_Page = 0
            this:Show()
			PA_Select_Lv1(Get_XParam_INT(0))
        end
        if cmd == 172002 then
			table_pretty = {}
			local ServerEconh = Get_XParam_STR(0)
			for i = 1,string.len(ServerEconh) do
				local nInfo = string.sub(ServerEconh,i,i) 
				table_pretty[i] = tonumber(nInfo)
			end
			cur_show(selected_level1)
        end
    elseif event == "OPEN_WG_ACHIEVEMENT" then
        this:Show()
        PA_Select_Lv1()
    elseif event == "UPDATE_WG_ACHIEVEMENT" then
        if this:IsVisible() == false then
            return
        end
        assert(selected_level1)
        PA_Select_Lv1()
    elseif event == "UPDATE_REDPOINT_IN_UI" then
    		 update_red_point()
    elseif event == "UPDATE_REDPOINT_IN_UI_EX" then
    		update_red_point()
    end

    if this:IsVisible() then
        if event == "ADJEST_UI_POS" or
            event == "VIEW_RESOLUTION_CHANGED" then
                Pretty_Achievement_ResetPos()
        elseif event == "HIDE_ON_SCENE_TRANSED" then
            this:Hide()
        end
    end
end

function Pretty_Achievement_ResetPos()
    Pretty_Achievement_Frame:SetProperty("UnifiedPosition", adjest_pos)
end

function Pretty_Achievement_OnClosed()
    this:Hide()
    clean()
end

function Pretty_Achievement_OnHiden()
    Pretty_Achievement_OnClosed()
end

function PA_OnButton(idx)
    assert(idx)	
	local item = assert(cur_list[idx])
	if item.level ~= enum_level.catalog then
		return;
	end
	
	if enableClick then
		if enableTips then
			enableTips=false;
			PushDebugMessage( "#{WGPF_210226_52}" )			
		end			
		return;
	end
    
    if item.level == enum_level.catalog then
        item.status = not item.status	
		enableClick=true;
		SetTimer("Pretty_Achievement","Pretty_Achievement_SH_Timer()", 1000)
        cur_showlist(last_choice, 1,idx)
    end
end

function PA_Help()
    -- Clear_XSCRIPT()
    -- Set_XSCRIPT_ScriptID(888051)
    -- Set_XSCRIPT_Function_Name("help")
    -- Set_XSCRIPT_Parameter(0, 1)
    -- Set_XSCRIPT_ParamCount(1)
    -- Send_XSCRIPT()
end

function Pretty_Achievement_OpenShop()
    -- PushEvent("OPEN_WG_SHOP")
    Clear_XSCRIPT()
    Set_XSCRIPT_ScriptID(830244)
    Set_XSCRIPT_Function_Name("Pretty_Achievement")
    Set_XSCRIPT_Parameter(0, 3)
    Set_XSCRIPT_Parameter(1, 1)
    Set_XSCRIPT_ParamCount(2)
    Send_XSCRIPT()
end

function cur_showlist(choice,fixscroll,idx)
	local item = cur_list[idx]
	
	local res_name
	local parent =frame:GetListItemAt(bigItem_list[idx]);
	if parent==nil then
		return; 
	end
	res_name = res_names[item.level]
	if item.level == enum_level.catalog then
		if item.sum_count == item.sum_ach then
			parent:GetSubItem(res_name["ach"]):Show()
			parent:GetSubItem(res_name["proc"]):Hide()
		else
			parent:GetSubItem(res_name["ach"]):Hide()
			parent:GetSubItem(res_name["proc"]):Show()
		end
		parent:GetSubItem(res_name["proc"]):SetText("#cffe1b8" .. item.sum_ach .. "/" .. item.sum_count) -- fix
		
		
		if item.status == enum_status.opened then	
			parent:GetSubItem(res_name["arrow"]):SetProperty("PushedImage" , arrow_image[2][1])
			parent:GetSubItem(res_name["arrow"]):SetProperty("NormalImage" , arrow_image[2][2])
			parent:GetSubItem(res_name["arrow"]):SetProperty("HoverImage" , arrow_image[2][3])
			parent:GetSubItem(res_name["arrow"]):Show()	
			local pos=1;		
			for k, v in pairs(item.children) do
				if last_choice == enum_choice.actived and
					v.ach ~= enum_ach.realized
				then
					continue
				end
				if last_choice == enum_choice.unactived and
					v.ach ~= enum_ach.unrealized
				then
					continue
				end												
																
				local child = frame:AddChild2Item(list_name[v.level],bigItem_list[idx]+pos-1)
				child:Show()
				res_name = res_names[v.level]
				child:GetSubItem(res_name["desc"]):SetText(v.desc)
				child:GetSubItem(res_name["score"]):SetText("#cffe1b8" .. v.score)
				child:GetSubItem(res_name["proc"]):SetText("#cffe1b8" .. proc_msg[v.ach])
				if v.ach == enum_ach.realized then
					child:GetSubItem(res_name["ach"]):Show()
					child:GetSubItem(res_name["proc"]):Hide()
				else
					child:GetSubItem(res_name["ach"]):Hide()
					child:GetSubItem(res_name["proc"]):Show()
				end
				pos=pos+1;
			end	
									
		else
			parent:GetSubItem(res_name["arrow"]):SetProperty("PushedImage" , arrow_image[1][1])
			parent:GetSubItem(res_name["arrow"]):SetProperty("NormalImage" , arrow_image[1][2])
			parent:GetSubItem(res_name["arrow"]):SetProperty("HoverImage" , arrow_image[1][3])
			parent:GetSubItem(res_name["arrow"]):Show()	
			
			for  k, v in pairs(item.children) do
				if last_choice == enum_choice.actived and
					v.ach ~= enum_ach.realized
				then
					continue
				end
				if last_choice == enum_choice.unactived and
					v.ach ~= enum_ach.unrealized
				then
					continue
				end						
				frame:EraseChild(bigItem_list[idx]+1);
			end
		end			
    end
		
    if fixscroll == 1 then
    	frame:SetScrollPosition(oldScrollPos)
	else 
		frame:SetScrollPosition(0)
    end
	refresh_BigItemBtn();
end


function refresh_BigItemBtn()
	local frameListCount=frame:GetListItemCount();
	local index=1;	
	bigItem_list={};
	if frameListCount>0 then
		for i=1,frameListCount do
			local bar =	frame:GetListItemAt(i)
			if bar then
				local count=bar:GetListItemCount()
				if count<9 then
					--smallitem	
				else
					--bigitem
					if index<=table.getn(cur_list) then
						bigItem_list[index]=i;--position
						index=index+1
					end					
				end	
			end	
		end
	end
end

function clean_SmallItem()
	local cnt = table.getn(cur_list)
	for idx = 1, cnt do
		local itemdata = cur_list[idx]
		if itemdata.level == enum_level.catalog then
			itemdata.status = enum_status.closed				
		end
	end
	
	local frameListCount=frame:GetListItemCount();	
	if frameListCount>0 then
		for i=1,frameListCount do
			local bar =	frame:GetListItemAt(i)
			if bar then
				local count=bar:GetListItemCount()
				if count<9 then
					frame:EraseChild(i);										
					clean_SmallItem();
				end	
			end						
		end
	end		
		
end
	
function Pretty_Achievement_SH_Timer()
	enableClick=false;
	enableTips=true;
	KillTimer("Pretty_Achievement_SH_Timer()")
end	
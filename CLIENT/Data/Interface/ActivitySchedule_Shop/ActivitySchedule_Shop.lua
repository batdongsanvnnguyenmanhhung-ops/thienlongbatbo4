-- sinh ðµng vi tích phân cØa hàng  
-- hoa ng÷c t§p  phân trang 2

-- SHZJ_241220_04	Vân c¦m ði
-- SHZJ_241220_05	Hoa ng÷c t§p
-- SHZJ_241220_06	Tø hi®p ðß¶ng
-- SHZJ_241220_07	Thiên hoang cØa hàng
-- XKSD_250110_05    hi®p khách cØa hàng

-- local g_ActivitySchedule_Shop_Frame_UnifiedXPosition
-- local g_ActivitySchedule_Shop_Frame_UnifiedYPosition 
local g_ActivitySchedule_Shop_listitem ={}
local g_ActivitySchedule_Shop_Type = 1
local g_ActivitySchedule_Shop_CurPage = 1
local g_ActivitySchedule_Shop_PerPageCount = 15
function ActivitySchedule_Shop_PreLoad()
	-- kích hoÕt m£t biên sñ ki®n
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OPEN_HUOYUESHOP_H", true)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--???????
	this:RegisterEvent("ADJEST_UI_POS",false) 
	this:RegisterEvent("UPDATE_HUOYUE_SHOP_H",true) 
	
end

function ActivitySchedule_Shop_OnLoad() 
	-- g_ActivitySchedule_Shop_Frame_UnifiedXPosition = ActivitySchedule_Shop_Frame:GetProperty("UnifiedXPosition") 
    -- g_ActivitySchedule_Shop_Frame_UnifiedYPosition = ActivitySchedule_Shop_Frame:GetProperty("UnifiedYPosition") 
    
    local curWorldBank_UIPos = Variable:GetVariable("WorldBank_UIPos")
	if( curWorldBank_UIPos ~= nil) then
        ActivitySchedule_Shop_Frame : SetProperty("UnifiedPosition", curWorldBank_UIPos )
    else
        Variable : SetVariable("WorldBank_UIPos", ActivitySchedule_Shop_Frame : GetProperty("UnifiedPosition"), 1)
    end
    
    ActivitySchedule_Shop_ItemList:Clear();   
end
 
--=========
-- Event
--=========
function ActivitySchedule_Shop_OnEvent(event) 
	if event == "OPEN_HUOYUESHOP_H"  then -- 
		if this:IsVisible() then
			ActivitySchedule_Shop_Close()
			return
        end         
        g_ActivitySchedule_Shop_CurPage = 1
    elseif event == "UI_COMMAND" and tonumber(arg0) == 202509091 then  
		if this:IsVisible() then
			ActivitySchedule_Shop_Close()
			return
        end 
		g_ActivitySchedule_Shop_CurPage = 1
        ActivitySchedule_Shop_Open(g_ActivitySchedule_Shop_CurPage)
        this:Show()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		ActivitySchedule_Shop_On_ResetPos()
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		ActivitySchedule_Shop_Close()
	elseif event == "ADJEST_UI_POS" then
		ActivitySchedule_Shop_On_ResetPos() 		
	end

end
 
--=========
-- trùng trí
--=========
function ActivitySchedule_Shop_On_ResetPos()

	-- ActivitySchedule_Shop_Frame:SetProperty("UnifiedXPosition", g_ActivitySchedule_Shop_Frame_UnifiedXPosition)
    -- ActivitySchedule_Shop_Frame:SetProperty("UnifiedYPosition", g_ActivitySchedule_Shop_Frame_UnifiedYPosition)
    
    local curWorldBank_UIPos = Variable:GetVariable("WorldBank_UIPos")
	if( curWorldBank_UIPos ~= nil) then
        ActivitySchedule_Shop_Frame : SetProperty("UnifiedPosition", curWorldBank_UIPos )
	end

end

function ActivitySchedule_Shop_OnHiden()
    ActivitySchedule_Shop_Close()
end
--=========
-- ðóng cØa
--=========
function ActivitySchedule_Shop_Close() 
    g_ActivitySchedule_Shop_CurPage = 1
	this:Hide()
end


--=========
-- Tá Khai
--=========
function ActivitySchedule_Shop_Open()  

    -- t±ng m£t biên kh¯ng chª
    -- ðóng cØa m£t khác t¤t cä m£t biên t±  trang ký cao lßþng
    ActivitySchedule_Shop_CloseSameGroupWindow()

    for i = 1, table.getn(g_ActivitySchedule_Shop_listitem) do
		if g_ActivitySchedule_Shop_listitem[i] ~= nil then
			g_ActivitySchedule_Shop_listitem[i] = nil
		end
    end
    
    ActivitySchedule_Shop_ItemList:Clear()
    local tblinfo= DataPool:GetHuoYueShopData(g_ActivitySchedule_Shop_Type)
	if tblinfo == 0 then
		PushDebugMessage("error")
		return
    end 
    for i = 1, tblinfo do
		--thÑ nh¤t li®t
		local bar1 = ActivitySchedule_Shop_ItemList:AddChild("ActivitySchedule_Shop_ItemFrame")
		if not bar1 then
    	   break
        end
		if g_ActivitySchedule_Shop_CurPage == 2 then
			i = i +15
		end
        local itemid 	    	= DataPool:GetShangHangShop(g_ActivitySchedule_Shop_Type,i,"itemid")
		local itemnum 	    	= DataPool:GetShangHangShop(g_ActivitySchedule_Shop_Type,i,"itemnum")
		local daibitype     	= 1
		local daibinum      	= DataPool:GetShangHangShop(g_ActivitySchedule_Shop_Type,i,"limitweek")
		local limitday      	= 0	 --?????
		local limitday_self 	= 0  --?????
		local limitweek     	= 0  --?????
		local limitweek_self	= 0	 --?????
		local limitmonth    	= 0  --?????
		local limitmonth_self	= 0  --?????
		local limitfov      	= 0	 --??????	
		local limitfov_self 	= 0  --??????
		local yulan         	= 0
        local huoyueweek    	= 0
        local isshowunbind      = 0

        --set:ActivitySchedule image:ActivitySchedule_ShopTips_Forever
        --set:ActivitySchedule image:ActivitySchedule_ShopTips_Day
        --set:ActivitySchedule image:ActivitySchedule_ShopTips_Week
        --set:ActivitySchedule image:ActivitySchedule_ShopTips_Month

        if limitday == 0 and limitweek == 0 and limitmonth == 0 and limitfov == 0 then
            bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNumBK"):Hide()
            bar1:GetSubItem("ActivitySchedule_Shop_Item_Mask"):Hide()  
            bar1:GetSubItem("ActivitySchedule_Shop_ItemInfo_Limit"):Hide()  

        elseif limitday ~= 0 then      
            bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNum"):SetText(limitday_self)   
            bar1:GetSubItem("ActivitySchedule_Shop_ItemInfo_Limit"):SetProperty("Image", "set:ActivitySchedule image:ActivitySchedule_ShopTips_Day") 
            bar1:GetSubItem("ActivitySchedule_Shop_ItemInfo_Limit"):Show()
            if limitday_self ~= 0 then 
                bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNumBK"):Show()  
                bar1:GetSubItem("ActivitySchedule_Shop_Item_Mask"):Hide()  
            else
                bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNumBK"):Hide()  
                bar1:GetSubItem("ActivitySchedule_Shop_Item_Mask"):Show()  
            end
        elseif limitweek ~= 0 then
            bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNumBK"):Show()        
            bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNum"):SetText(limitweek_self)  
            bar1:GetSubItem("ActivitySchedule_Shop_ItemInfo_Limit"):SetProperty("Image", "set:ActivitySchedule image:ActivitySchedule_ShopTips_Week") 
            bar1:GetSubItem("ActivitySchedule_Shop_ItemInfo_Limit"):Show()     
            if limitweek_self ~= 0 then 
                bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNumBK"):Show()  
                bar1:GetSubItem("ActivitySchedule_Shop_Item_Mask"):Hide()  
            else
                bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNumBK"):Hide()  
                bar1:GetSubItem("ActivitySchedule_Shop_Item_Mask"):Show()  
            end
        elseif limitmonth ~= 0 then
            bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNumBK"):Show()        
            bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNum"):SetText(limitmonth_self)    
            bar1:GetSubItem("ActivitySchedule_Shop_ItemInfo_Limit"):SetProperty("Image", "set:ActivitySchedule image:ActivitySchedule_ShopTips_Month") 
            bar1:GetSubItem("ActivitySchedule_Shop_ItemInfo_Limit"):Show()     
            if limitmonth_self ~= 0 then 
                bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNumBK"):Show()  
                bar1:GetSubItem("ActivitySchedule_Shop_Item_Mask"):Hide()  
            else
                bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNumBK"):Hide()  
                bar1:GetSubItem("ActivitySchedule_Shop_Item_Mask"):Show()  
            end

        elseif limitfov ~= 0 then
            bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNumBK"):Show()        
            bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNum"):SetText(limitfov_self)    
            bar1:GetSubItem("ActivitySchedule_Shop_ItemInfo_Limit"):SetProperty("Image", "set:ActivitySchedule image:ActivitySchedule_ShopTips_Forever") 
            bar1:GetSubItem("ActivitySchedule_Shop_ItemInfo_Limit"):Show()      
            if limitfov_self ~= 0 then 
                bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNumBK"):Show()  
                bar1:GetSubItem("ActivitySchedule_Shop_Item_Mask"):Hide()  
            else
                bar1:GetSubItem("ActivitySchedule_Shop_Item_BuyLimitNumBK"):Hide()  
                bar1:GetSubItem("ActivitySchedule_Shop_Item_Mask"):Show()  
            end
        end
		-- ðÕo cø tri¬n lãm khu vñc
	    local theAction = DataPool:CreateBindActionItemForShow(itemid, itemnum)
	    if theAction:GetID() ~= 0 then
            bar1:GetSubItem("ActivitySchedule_Shop_Item"):SetActionItem(theAction:GetID())
        end
        
        if yulan == 0 then
            bar1:GetSubItem("ActivitySchedule_Shop_ItemPreview"):Hide()
        else
            bar1:GetSubItem("ActivitySchedule_Shop_ItemPreview"):Show()
            bar1:GetSubItem("ActivitySchedule_Shop_ItemPreview"):SetEvent("MouseLClick", string.format("ActivitySchedule_Shop_YuLan(%d)", i))  
        end
        bar1:GetSubItem("ActivitySchedule_Shop_ItemText"):SetText(DataPool:Lua_GetItemNameByIndex(itemid))   

        if huoyueweek == 0 then
            bar1:GetSubItem("ActivitySchedule_Shop_ItemInfo_Dynamic"):Hide()
        else
            bar1:GetSubItem("ActivitySchedule_Shop_ItemInfo_Dynamic"):Show()
            bar1:GetSubItem("ActivitySchedule_Shop_ItemInfo_Dynamic"):SetText(huoyueweek)
        end

        if daibitype == 1 then
            bar1:GetSubItem("ActivitySchedule_Shop_ItemPrice"):SetText(ScriptGlobal_Format("#{HYCT_20210629_05}",daibinum))
        else            
            bar1:GetSubItem("ActivitySchedule_Shop_ItemPrice"):SetText(ScriptGlobal_Format("#{HYCT_20210629_04}",daibinum))
        end

        if isshowunbind == 1 then
            bar1:GetSubItem("ActivitySchedule_Shop_Item_Feibang"):Show()
        else
            bar1:GetSubItem("ActivitySchedule_Shop_Item_Feibang"):Hide()
        end

        bar1:SetEvent("MouseLClick", string.format("ActivitySchedule_Shop_Clicked(%d)", i))  
         
		g_ActivitySchedule_Shop_listitem[i] = bar1
    end
    
	local nhigh_total, nDaiBi_L, nDaiBi_H_week, nDaiBi_L_Day  = DataPool:GetDataEx("ACTIVEPOINT_DAIBI")
    ActivitySchedule_Shop_Currency1:SetText(ScriptGlobal_Format("#{HYCT_20210629_09}",nhigh_total)) 

    if g_ActivitySchedule_Shop_CurPage == 1 then
        ActivitySchedule_Shop_UpPage:Disable()
    else
        ActivitySchedule_Shop_UpPage:Enable()
    end
    
    if g_ActivitySchedule_Shop_CurPage*g_ActivitySchedule_Shop_PerPageCount >= tblinfo then
        ActivitySchedule_Shop_DownPage:Disable()
    else
        ActivitySchedule_Shop_DownPage:Enable()
    end

    local npagecount = 0
    if tblinfo <= g_ActivitySchedule_Shop_PerPageCount then
        npagecount = 1
    elseif math.mod(tblinfo, g_ActivitySchedule_Shop_PerPageCount) == 0  then
        npagecount = math.floor(tblinfo/g_ActivitySchedule_Shop_PerPageCount)
    else
        npagecount = math.floor(tblinfo/g_ActivitySchedule_Shop_PerPageCount) + 1
    end
    ActivitySchedule_Shop_CurrentlyPage:SetText( ScriptGlobal_Format("#{HYCT_20210629_105}",g_ActivitySchedule_Shop_CurPage, npagecount) )
end

function ActivitySchedule_Shop_Clicked(index)
    local nLevel = Player:GetLevel();
    if nLevel < 10  then        
		PushDebugMessage("#{HYCT_20210629_26}")
		return
    end
    -- phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end
	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
    end
    local tblinfo= DataPool:GetHuoYueShopData(g_ActivitySchedule_Shop_Type)
	
	if tblinfo  == 0 then
		PushDebugMessage("error")
		return
    end 
    local itemid 	    = DataPool:GetShangHangShop(g_ActivitySchedule_Shop_Type,index,"itemid")
	local itemnum 	    = DataPool:GetShangHangShop(g_ActivitySchedule_Shop_Type,index,"itemnum")
	local daibitype     = 1
	local daibinum      = DataPool:GetShangHangShop(g_ActivitySchedule_Shop_Type,index,"limitweek")
	local limitday      = 0
	local limitday_self = 0
	local limitweek     = 0
	local limitweek_self= 0
	local limitmonth    = 0
	local limitmonth_self=0
	local limitfov      = 0
	local limitfov_self = 0
	local yulan         = 0
    local huoyueweek    = 0
    if  (limitday  ~= 0 and limitday_self  <= 0) or
        (limitweek ~= 0 and limitweek_self <= 0) or
        (limitmonth~= 0 and limitmonth_self<= 0) or
        (limitfov  ~= 0 and limitfov_self  <= 0)  
      then
        PushDebugMessage("#{HYCT_20210629_28}")
		return
    end
    local active_week = DataPool:GetDataEx("WEEKACTIVEPOINT")
    if huoyueweek >= 0 and huoyueweek > active_week then
        PushDebugMessage("#{HYCT_20210629_29}")
		return
    end   
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "HuoYuanShop" ); 	    -- ???
		Set_XSCRIPT_ScriptID( 888393 );						-- ????
		Set_XSCRIPT_Parameter( 0,g_ActivitySchedule_Shop_CurPage );	
        Set_XSCRIPT_Parameter( 1,index);	
		Set_XSCRIPT_ParamCount( 2 );						-- ????
	Send_XSCRIPT()
end

function ActivitySchedule_Shop_PageDown()
    if g_ActivitySchedule_Shop_CurPage*g_ActivitySchedule_Shop_PerPageCount < DataPool:GetHuoYueShopData(g_ActivitySchedule_Shop_Type) then
        g_ActivitySchedule_Shop_CurPage = g_ActivitySchedule_Shop_CurPage + 1
        ActivitySchedule_Shop_Open()
    end
end


function ActivitySchedule_Shop_PageUp()
    if g_ActivitySchedule_Shop_CurPage > 1 then
        g_ActivitySchedule_Shop_CurPage = g_ActivitySchedule_Shop_CurPage - 1
        ActivitySchedule_Shop_Open()
    end
end

-- hoa ng÷c t§p  phân trang 2

-- SHZJ_241220_04	Vân c¦m ði
-- SHZJ_241220_05	Hoa ng÷c t§p
-- SHZJ_241220_06	Tø hi®p ðß¶ng
-- SHZJ_241220_07	Thiên hoang cØa hàng
function ActivitySchedule_Shop_ChangeWorldBankPage(nPageIndex)

	ActivitySchedule_Shop_HuaYu     :   SetCheck(1)
    ActivitySchedule_Shop_TianHuang :   SetCheck(0)

    Variable : SetVariable("WorldBank_UIPos", ActivitySchedule_Shop_Frame : GetProperty("UnifiedPosition"), 1)

    if 1 == nPageIndex then

        return
    end

    if 2 == nPageIndex then
        PushEvent("UI_COMMAND",202509092,0)
        return
    end
end

function ActivitySchedule_Shop_CloseSameGroupWindow()

    ActivitySchedule_Shop_On_ResetPos()
	
    CloseWindow("ActivitySchedule_Shop2", true)
    -- CloseWindow("ActivitySchedule_Shop", true)
    CloseWindow("Fenzheng_Shop", true)
    CloseWindow("FengmingShop", true)
    CloseWindow("Xiake_Shop", true)
    
	ActivitySchedule_Shop_HuaYu     :   SetCheck(1)
    ActivitySchedule_Shop_TianHuang :   SetCheck(0)


end

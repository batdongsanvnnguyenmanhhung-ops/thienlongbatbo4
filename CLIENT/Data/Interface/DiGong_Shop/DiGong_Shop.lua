local g_DiGong_Shop_Frame_UnifiedPosition

local g_PageItem_Num = 12

local g_UI_Items = {}

local g_UICOMMAND = 89115701

local g_ExeScript = 891157

local g_CurShopID = 0 --1,2,4

local g_ShopInfo = {} --[i] = itemIndex,itemID,itemName,shopID,onceNum,countLimit,countNow,needNum


local g_objCared = -1

local g_objID = -1

local MAX_OBJ_DISTANCE = 3.0

local g_PriceFormat = {
    [1] = {ItemID =38002256,price="#{MJXZ_210510_104}",show="#{MJXZ_210510_91}"},
    [2] = {ItemID =38002257,price="#{MJXZ_210510_105}",show="#{MJXZ_210510_92}"},
    [4] = {ItemID =38002262,price="#{MJXZ_210510_106}",show="#{MJXZ_210510_93}"},
}



function DiGong_Shop_PreLoad()
    this:RegisterEvent("UI_COMMAND",true)
	this:RegisterEvent("UPDATE_DIGONG_SHOP",false)
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
    this:RegisterEvent("PACKAGE_ITEM_CHANGED",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
    this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
    this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
end

function DiGong_Shop_OnLoad()
    g_DiGong_Shop_Frame_UnifiedPosition = DiGong_Shop_Frame:GetProperty("UnifiedPosition")
    g_UI_Items.ItemInfo  = {}
    for i=1,g_PageItem_Num do
        g_UI_Items.ItemInfo[i]={}
        g_UI_Items.ItemInfo[i].actionBtn = _G["DiGong_Shop_Item"..i]
        g_UI_Items.ItemInfo[i].itemName = _G[string.format("DiGong_Shop_ItemInfo%d_Text",i )]
        g_UI_Items.ItemInfo[i].itemPrice = _G[string.format("DiGong_Shop_ItemInfo%d_Price",i )]
        g_UI_Items.ItemInfo[i].quota = _G[string.format("DiGong_Shop_ItemInfo%d_Quota",i )]
    end
    g_UI_Items.Daibi = DiGong_Shop_Num_Text
end

--ð¸a cung cØa hàng  shopid: 1, 2, 4  ð¯i Ñng ch¤m ð¤t cung ðÕi t® 1, 2, 4   không có 3
local function OpenShop(shopId,daibiNum)
    if shopId < 1 or shopId > 4 or shopId == 3 then
        return 
    end
    DiGong_Shop_F5_Text:Hide()
    g_CurShopID = shopId
    g_UI_Items.Daibi:SetText(ScriptGlobal_Format(g_PriceFormat[shopId].show,daibiNum))
    g_ShopInfo = DiGongShop:Lua_GetDiGongShop(shopId)
    local cnt = table.getn(g_ShopInfo)
    for i = 1, g_PageItem_Num do
        if i <= cnt then
            local itemInfo = g_ShopInfo[i]
            if itemInfo.shopID == shopId then
                local itemID = itemInfo.itemID
                local itemName = itemInfo.itemName
                local countLimit = itemInfo.countLimit
                local countNow = itemInfo.countNow
                local needNum = itemInfo.needNum
                local onceNum = itemInfo.onceNum
                if countLimit == -1 then
                    --không s¯ lßþng
                    g_UI_Items.ItemInfo[i].quota:Hide()
                    local theAction = DataPool:CreateBindActionItemForShow(itemID,onceNum)
                    if theAction:GetID() ~= 0 then
                        g_UI_Items.ItemInfo[i].actionBtn:SetActionItem(theAction:GetID())
                    end
                else
                    g_UI_Items.ItemInfo[i].quota:Show()
                    local countLeft = countLimit-countNow --????
                    if countLeft < 0 or countLeft > 255 then
                        countLeft = 0
                    end
                    --ð° tiêu cùng v¾i còn th×a s¯ lßþng
                    local theAction = DataPool:CreateBindActionItemForShowWithMaxNum(itemID,onceNum,countLeft)
                    if theAction:GetID() ~= 0 then
                        g_UI_Items.ItemInfo[i].actionBtn:SetActionItem(theAction:GetID())
                    end
                    if countLeft == 0 then
                        g_UI_Items.ItemInfo[i].actionBtn:SetProperty("Gloom", "true")
                    else
                        g_UI_Items.ItemInfo[i].actionBtn:SetProperty("Gloom", "False")
                    end
                end
                --giá cä
                g_UI_Items.ItemInfo[i].itemPrice:SetText(ScriptGlobal_Format(g_PriceFormat[shopId].price,needNum))
                --thß½ng ph¦m danh
                g_UI_Items.ItemInfo[i].itemName:SetText(itemName)
            end
        else
            --Không btn
            g_UI_Items.ItemInfo[i].itemPrice:SetText("")
            g_UI_Items.ItemInfo[i].itemName:SetText("")
            g_UI_Items.ItemInfo[i].quota:Hide()
        end
    end
    if nil ~= g_objCared and g_objCared > 0 then
		this:CareObject(g_objCared, 1, "DiGong_Shop")
    end
    this:Show()

end

local function AskOpenShop()
    Clear_XSCRIPT()
    Set_XSCRIPT_ScriptID(g_ExeScript)
    Set_XSCRIPT_Function_Name("OpenShop")
    Set_XSCRIPT_Parameter(0, g_CurShopID)
    Set_XSCRIPT_Parameter(1, g_objID)
    Set_XSCRIPT_ParamCount(2)
    Send_XSCRIPT()
end

local function CleanShop()
    g_CurShopID = 0
    g_ShopInfo = {}
    for k, v in pairs(g_UI_Items.ItemInfo) do
        v.actionBtn:SetActionItem(-1)
    end
end

function DiGong_Shop_CloseShop()
    CleanShop()
    if nil ~= g_objCared and g_objCared > 0 then
		this:CareObject(g_objCared, 0, "DiGong_Shop")
    end
    g_objID = -1
    g_objCared= -1
    this:Hide()
end


function DiGong_Shop_OnEvent(event)
    if event == "UI_COMMAND" and tonumber(arg0) == g_UICOMMAND then
        --Tá Khai ð¸a cung cØa hàng
        local shopId = Get_XParam_INT(0)
        local daibiNum = Get_XParam_INT(1)
        g_objID = Get_XParam_INT(2)
        g_objCared = DataPool : GetNPCIDByServerID(tonumber(g_objID))
        CleanShop()
        OpenShop(shopId,daibiNum)
        OpenWindow("Packet")
    elseif event == "UPDATE_DIGONG_SHOP" and this:IsVisible() then
        AskOpenShop()
    elseif ( event == "OBJECT_CARED_EVENT" and this:IsVisible() ) then
		if(tonumber(arg0) ~= g_objCared) then
			return
		end
		-- nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
        if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
            DiGong_Shop_CloseShop()
        end
    elseif event == "PACKAGE_ITEM_CHANGED"  and this:IsVisible() then
        if (arg0 == nil or -1 == tonumber(arg0)) then
			return
        end
        local changeItem = tonumber(arg0)
        if changeItem == g_PriceFormat[g_CurShopID].itemID then
            AskOpenShop()
        end
    end

    if this:IsVisible() then
        if event == "ADJEST_UI_POS" or
			event == "VIEW_RESOLUTION_CHANGED" then
				DiGong_Shop_ResetPos()
        elseif event == "HIDE_ON_SCENE_TRANSED" then
            this:Hide()
        end
    end
end



function DiGong_Shop_ItemClicked(index)
    if g_ShopInfo[index] ~= nil then
        Clear_XSCRIPT()
        Set_XSCRIPT_ScriptID(g_ExeScript)
        Set_XSCRIPT_Function_Name("BuyItem")
        Set_XSCRIPT_Parameter(0, g_ShopInfo[index].itemIndex)
        Set_XSCRIPT_Parameter(1, g_ShopInfo[index].itemID)
        Set_XSCRIPT_Parameter(2, g_ShopInfo[index].shopID)
        Set_XSCRIPT_Parameter(3, g_objID)
        Set_XSCRIPT_ParamCount(4)
        Send_XSCRIPT()
    end
end

function DiGong_Shop_ResetPos()
    DiGong_Shop_Frame:SetProperty("UnifiedPosition", g_DiGong_Shop_Frame_UnifiedPosition)
end
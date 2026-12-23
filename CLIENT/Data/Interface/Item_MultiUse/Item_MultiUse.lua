--phê lßþng sØ døng thông døng m£t biên
--Author:XiongJiaCheng
--Time:2021-05-12
--chú ý:
--1. Xin · chính mình v§t ph¦m k¸ch bän g¯c trung gia nh§p chính mình H°i công hàm thuyên chuy¬n công tác s± xXXXXXX_MultiUseConfirm(sceneId, selfId, g_ItemID, defaultNum)
--2. Thuyên chuy¬n thØ m£t biên xin truy«n vào 3 cái tham s¯ g_ItemID, g_max, g_MultiIseUse_ScriptId
--g_ItemID: V§t ph¦m ID
--g_max: Trß¾c m£t tay nãi trung g_ItemIDl¾n nh¤t s¯ lßþng
--g_MultiIseUse_ScriptId: G_ItemIDk¸ch bän g¯c hào

--kh±ng ki®n li®t bi¬u
local m_Controls = {} 				--????
local g_Frame_UnifiedPosition
local g_MultiIseUse_ScriptId = -1
local g_nItemBagPos = -1

local g_ItemID = -1

local g_max = 1 --??????
local defaultNum = 1 --??????
local indexc = 0 -- ?? 
local ID = -1 -- ?? 
local NumK = -1 -- ????? 
function Item_MultiUse_PreLoad()

    this:RegisterEvent("UI_COMMAND")
    this:RegisterEvent("ADJEST_UI_POS",false)           -- ???????????
    this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	-- ??????????
    this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)		    -- ????
    this:RegisterEvent("UPDATE_Item_MultiUse_NAME",false )

end

function Item_MultiUse_OnLoad()

    m_Controls = 
    {
		m_Frame = Item_MultiUse_Frame,
	}
    
    g_Frame_UnifiedPosition=m_Controls.m_Frame:GetProperty("UnifiedPosition")

end

function Item_MultiUse_OnEvent(event)

    if ( event == "UI_COMMAND" and tonumber(arg0) == 20210512 ) then
	this:Show()
	XJd_Itemkp() 
	Item_MultiUse_TextChanged()
		if(IsWindowShow("MessageBox_Self")) then
			CloseWindow("MessageBox_Self", true)
		end
	XJd_Itemkp() 	
 
    elseif (event == "ADJEST_UI_POS") then
		Item_MultiUse_Frame_On_ResetPos()    
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
        Item_MultiUse_Frame_On_ResetPos()
    elseif (event == "HIDE_ON_SCENE_TRANSED") then
        Item_MultiUse_Close_Clicked()
    end
    
end

--===============================================
-- ResetPos()
--===============================================
function XJd_Itemkp() 
	indexc = Get_XParam_INT(0)
	ID = Get_XParam_INT(1)
	NumK = Get_XParam_INT(2)
	-- quan sát phía chính phü  không c¥n ðông lÕi linh tinh . . 
	local theAction = GemMelting:UpdateProductAction(ID)
	Item_MultiUse_Item:SetActionItem(theAction:GetID())
	Item_MultiUse_ItemInfo_Text:SetText("#G"..theAction:GetName())
	Item_MultiUse_ItemInfo_GB:SetText("#cfff263có sÇn s¯ lßþng: "..NumK)

end 
function Item_MultiUse_Frame_On_ResetPos()
    m_Controls.m_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
end

--===============================================
-- Show()
--===============================================
function Item_MultiUse_Open(g_ItemID, g_ItemCount, g_max)

	local theAction1 = DataPool:CreateActionItemForShow(g_ItemID, 1)
	local g_ActionItemID = theAction1:GetID()
	if g_ActionItemID ~= 0 then
        Item_MultiUse_Item:SetActionItem(g_ActionItemID) --????
    end

	local g_ActionItemName = theAction1:GetName()
	
	Item_MultiUse_ItemInfo_Text:SetText(g_ActionItemName) --????
	Item_MultiUse_ItemInfo_GB:SetText(ScriptGlobal_Format("#{CLDHDB_210510_48}",g_max)) --??????

	Item_MultiUse_InputNum:SetProperty("DefaultEditBox", "True")
	Item_MultiUse_InputNum:SetSelected(0, -1)

	this:Show()
end

--===============================================
-- Max¤n phím ()
--===============================================
function Item_MultiUse_CalMax()
	if NumK > 99999 then 
		Numk = 99999 
	end 
	Item_MultiUse_InputNum:SetText(NumK)
end

--===============================================
-- xác ð¸nh ¤n phím (H°i ði®u ð«u tñ hàm s¯)
--===============================================
function Item_MultiUse_BuyMulti_Clicked()

	if defaultNum <= 0 then
        PushDebugMessage("Phê lßþng sØ døng s¯ lßþng không th¬ Vi linh")
        return
	end
	this:Hide()
	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("CanPiLaing")
		Set_XSCRIPT_ScriptID(900042)
		Set_XSCRIPT_Parameter(0, indexc)
		Set_XSCRIPT_Parameter(1, ID)
		Set_XSCRIPT_Parameter(2, defaultNum)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT();
	
	return

end

--===============================================
-- Close()
--===============================================
function Item_MultiUse_Close_Clicked()
	
	this:Hide()
end

--===============================================
-- TextChanged()
--===============================================
function Item_MultiUse_TextChanged()
	local nString = Item_MultiUse_InputNum:GetText() -- ?????????? 


	--cam ch¸u Vi MAX
    if nString == nil or nString == "" then  -- ?nil????? 
		defaultNum = 0
		--Item_MultiUse_InputNum:SetText(defaultNum)
		return
	end

	local nBuysNum = tonumber(nString)
    if nBuysNum == nil then
		defaultNum = 0
		--Item_MultiUse_InputNum:SetText(defaultNum)
		return
	end

	--nhö 0 khi
	if nBuysNum <= 0 then
		defaultNum = 1
		Item_MultiUse_InputNum:SetText(defaultNum)
		return
	end
	
	--l¾n h½n l¾n nh¤t sØ døng s¯ lßþng
    if nBuysNum > NumK then
        defaultNum = NumK
        Item_MultiUse_InputNum:SetText(defaultNum)
        return
    end
    if nBuysNum > 9999999 then   --????????250? .. 
        defaultNum = 9999999
        Item_MultiUse_InputNum:SetText(defaultNum)	
	end 
	
	defaultNum = nBuysNum
	
end
--TreasureBox2
local g_TreasureBox2_UnifiedPosition;

local g_TreasureBox2_ActionButton = {}
local g_TreasureBox2_ItemName = {}
local g_TreasureBox2_ItemCost = {}
local g_TreasureBox2_BuyItem_Num = {}
local g_TreasureBox2_ShowItemInfo = {}
local g_TreasureBox2_Item_Num = {}
local g_TreasureBox2_pagebuttonleft = {}

local g_TreasureBox2_ItemNumMax = 999

local g_curShopType = 0
local g_curDaibi1 = 0
local g_curDaibi2 = 0
local g_curTBIndex = 0

local g_DuiHuan_MD_List1 = {}
local g_DuiHuan_MD_List2 = {}
local g_TreasureBox2_ItemID = {}
local g_TreasureBox2_ItemMoney = {}
local g_TreasureBox2_ItemNum = {}

local g_CurPageIndex = 1
local g_CurPageItemMax = 9
local g_CurItemIndex = 0
local g_MaxItemCount = 36
local g_RedPointIsShow = 0
local g_MaxYS = 0
function TreasureBox2_PreLoad()
	this:RegisterEvent("UI_COMMAND",true);

	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--???????

	this:RegisterEvent("UPDATE_YUANBAO",false)
end

function TreasureBox2_OnLoad()
	g_TreasureBox2_UnifiedPosition = TreasureBox2_FrameNULL:GetProperty("UnifiedPosition")

	g_TreasureBox2_ActionButton[1] = TreasureBox2_Item1_Icon
	g_TreasureBox2_ActionButton[2] = TreasureBox2_Item2_Icon
	g_TreasureBox2_ActionButton[3] = TreasureBox2_Item3_Icon
	g_TreasureBox2_ActionButton[4] = TreasureBox2_Item4_Icon
	g_TreasureBox2_ActionButton[5] = TreasureBox2_Item5_Icon
	g_TreasureBox2_ActionButton[6] = TreasureBox2_Item6_Icon
	g_TreasureBox2_ActionButton[7] = TreasureBox2_Item7_Icon
	g_TreasureBox2_ActionButton[8] = TreasureBox2_Item8_Icon
	g_TreasureBox2_ActionButton[9] = TreasureBox2_Item9_Icon

	g_TreasureBox2_ItemName[1] = TreasureBox2_Item1_Text
	g_TreasureBox2_ItemName[2] = TreasureBox2_Item2_Text
	g_TreasureBox2_ItemName[3] = TreasureBox2_Item3_Text
	g_TreasureBox2_ItemName[4] = TreasureBox2_Item4_Text
	g_TreasureBox2_ItemName[5] = TreasureBox2_Item5_Text
	g_TreasureBox2_ItemName[6] = TreasureBox2_Item6_Text
	g_TreasureBox2_ItemName[7] = TreasureBox2_Item7_Text
	g_TreasureBox2_ItemName[8] = TreasureBox2_Item8_Text
	g_TreasureBox2_ItemName[9] = TreasureBox2_Item9_Text

	g_TreasureBox2_ItemCost[1] = TreasureBox2_Item1_Text2
	g_TreasureBox2_ItemCost[2] = TreasureBox2_Item2_Text2
	g_TreasureBox2_ItemCost[3] = TreasureBox2_Item3_Text2
	g_TreasureBox2_ItemCost[4] = TreasureBox2_Item4_Text2
	g_TreasureBox2_ItemCost[5] = TreasureBox2_Item5_Text2
	g_TreasureBox2_ItemCost[6] = TreasureBox2_Item6_Text2
	g_TreasureBox2_ItemCost[7] = TreasureBox2_Item7_Text2
	g_TreasureBox2_ItemCost[8] = TreasureBox2_Item8_Text2
	g_TreasureBox2_ItemCost[9] = TreasureBox2_Item9_Text2

	g_TreasureBox2_BuyItem_Num[1] = TreasureBox2_Item1_Text3
	g_TreasureBox2_BuyItem_Num[2] = TreasureBox2_Item2_Text3
	g_TreasureBox2_BuyItem_Num[3] = TreasureBox2_Item3_Text3
	g_TreasureBox2_BuyItem_Num[4] = TreasureBox2_Item4_Text3
	g_TreasureBox2_BuyItem_Num[5] = TreasureBox2_Item5_Text3
	g_TreasureBox2_BuyItem_Num[6] = TreasureBox2_Item6_Text3
	g_TreasureBox2_BuyItem_Num[7] = TreasureBox2_Item7_Text3
	g_TreasureBox2_BuyItem_Num[8] = TreasureBox2_Item8_Text3
	g_TreasureBox2_BuyItem_Num[9] = TreasureBox2_Item9_Text3

	g_TreasureBox2_ShowItemInfo[1] = TreasureBox2_Item1_Image
	g_TreasureBox2_ShowItemInfo[2] = TreasureBox2_Item2_Image
	g_TreasureBox2_ShowItemInfo[3] = TreasureBox2_Item3_Image
	g_TreasureBox2_ShowItemInfo[4] = TreasureBox2_Item4_Image
	g_TreasureBox2_ShowItemInfo[5] = TreasureBox2_Item5_Image
	g_TreasureBox2_ShowItemInfo[6] = TreasureBox2_Item6_Image
	g_TreasureBox2_ShowItemInfo[7] = TreasureBox2_Item7_Image
	g_TreasureBox2_ShowItemInfo[8] = TreasureBox2_Item8_Image
	g_TreasureBox2_ShowItemInfo[9] = TreasureBox2_Item9_Image

	g_TreasureBox2_pagebuttonleft[1] = TreasureBox2_Buttontab01
	g_TreasureBox2_pagebuttonleft[2] = TreasureBox2_Buttontab02
	g_TreasureBox2_pagebuttonleft[3] = TreasureBox2_Buttontab03
	g_TreasureBox2_Item_Num = {
		TreasureBox2_Item_Text1,
		TreasureBox2_Item_Text2,
		TreasureBox2_Item_Text3,
		TreasureBox2_Item_Text4,
		TreasureBox2_Item_Text5,
		TreasureBox2_Item_Text6,
		TreasureBox2_Item_Text7,
		TreasureBox2_Item_Text8,
		TreasureBox2_Item_Text9,
	}

end

function TreasureBox2_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 88814304 ) then
		g_TreasureBox2_ItemID = {}
		g_TreasureBox2_ItemMoney = {}
		g_TreasureBox2_ItemNum = {}
		g_curShopType = Get_XParam_INT(0)
		g_MaxYS = Get_XParam_INT(1)
		local TempData = Split(Get_XParam_STR(0),",")
		local TempData1 = Split(Get_XParam_STR(1),",")
		local TempData2 = Split(Get_XParam_STR(2),",")
		for i=1,table.getn(TempData) do
			table.insert(g_TreasureBox2_ItemID,tonumber(TempData[i]))
			table.insert(g_TreasureBox2_ItemMoney,tonumber(TempData1[i]))
			table.insert(g_TreasureBox2_ItemNum,tonumber(TempData2[i]))
		end
		TreasureBox2_YuanBaoNum2:SetText(ScriptGlobal_Format( "#{RCLS_200731_92}", Get_XParam_INT(2)))
		TreasureBox2_YuanBaoNum3:SetText(ScriptGlobal_Format( "#{RCLS_200731_94}", Get_XParam_INT(3)))
		this:Show()
		TreasureBox2_Update()
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 2023031413 ) then
		if this:IsVisible() then
			TreasureBox2_YuanBaoNum2:SetText(ScriptGlobal_Format( "#{RCLS_200731_92}", Get_XParam_INT(0)))
			TreasureBox2_YuanBaoNum3:SetText(ScriptGlobal_Format( "#{RCLS_200731_94}", Get_XParam_INT(1)))
			TreasureBox2_YuanBaoNum:SetText(ScriptGlobal_Format( "#{RCLS_200731_91}", Player:GetData("YUANBAO")))
		end
	elseif (event == "ADJEST_UI_POS" ) then
		TreasureBox2_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		TreasureBox2_On_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		if IsWindowShow("TreasureBox_MBuy") then
			CloseWindow("TreasureBox_MBuy", true)
		end
		if IsWindowShow("TreasureBox_Preview") then
			CloseWindow("TreasureBox_Preview", true)
		end
		if IsWindowShow("TreasureBox_AwardPreview") then
			CloseWindow("TreasureBox_AwardPreview", true)
		end
		if IsWindowShow("TreasureBox_Award") then
			CloseWindow("TreasureBox_Award", true)
		end
		this:Hide()
	elseif (event == "UPDATE_YUANBAO" and this:IsVisible()) then
		TreasureBox2_YuanBaoNum:SetText(ScriptGlobal_Format( "#{RCLS_200731_45}", Player:GetData("YUANBAO")))
	end
end

--=========================================================
--näy sinh cái m¾i v¸ trí
--=========================================================
function TreasureBox2_On_ResetPos()
	TreasureBox2_FrameNULL:SetProperty("UnifiedPosition", g_TreasureBox2_UnifiedPosition);
end

--===============================================
-- thiªt trí cùng chung v¸ trí tin tÑc
--===============================================
function TreasureBox2_On_SetLastPos()
	local CurUIPos = Variable:GetVariable("TreasureBoxUIPos")
	if( CurUIPos ~= nil) then
	    TreasureBox2_FrameNULL:SetProperty("UnifiedPosition", CurUIPos )
	end
end

--=========================================================
--ð±i m¾i m£t biên
--=========================================================
function TreasureBox2_Update()
	if g_curShopType == 1 then
		TreasureBox2_ButtonPage(2)
	elseif g_curShopType == 2 then
		TreasureBox2_ButtonPage(3)
	end

	for i = 1, table.getn(g_TreasureBox2_ActionButton) do
		if g_TreasureBox2_ActionButton[i] ~= nil then
			g_TreasureBox2_ActionButton[i]:SetActionItem(-1)
			g_TreasureBox2_ActionButton[i]:Disable()
			g_TreasureBox2_Item_Num[i]:SetText("")
			g_TreasureBox2_ItemName[i]:SetText("")
			g_TreasureBox2_ItemCost[i]:SetText("")
			g_TreasureBox2_BuyItem_Num[i]:SetText("")
			g_TreasureBox2_ShowItemInfo[i]:Hide()
		end
	end
		-- g_TreasureBox2_ItemID = {}
		-- g_TreasureBox2_ItemMoney = {}
		-- g_TreasureBox2_ItemNum = {}
		-- g_curShopType = Get_XParam_INT(0)
	-- local nCount = GetLashouShopDuihuanCount( g_curTBIndex, g_curShopType )
	-- local maxpagenum = math.floor(nCount/g_CurPageItemMax)+1

	for i = 1, table.getn(g_TreasureBox2_ActionButton) do
		if g_TreasureBox2_ItemID[i] <= 0 then
			break
		end

		local theAction = DataPool:CreateActionItemForShow(g_TreasureBox2_ItemID[i],1)
		g_TreasureBox2_ActionButton[i]:SetActionItem(theAction:GetID())
		g_TreasureBox2_ActionButton[i]:Enable()
		g_TreasureBox2_ItemName[i]:SetText("#c784439"..theAction:GetName())
		local num = tonumber(g_TreasureBox2_ItemNum[i])
		if num > 1 then
			g_TreasureBox2_Item_Num[i]:SetText(tostring(num))
		end
-- 114261	RCLS_200731_80	#LNgân linh sß½ng: #M%s0					
-- 114262	RCLS_200731_81	#LVàng ng÷c lµ: #M%s0			
		if g_curShopType == 1 then
			g_TreasureBox2_ItemCost[i]:SetText(ScriptGlobal_Format( "#{RCLS_200731_173}",g_TreasureBox2_ItemMoney[i]))
		else
			g_TreasureBox2_ItemCost[i]:SetText(ScriptGlobal_Format( "#{RCLS_200731_174}",g_TreasureBox2_ItemMoney[i]))
		end

	end
	
	TreasureBox2_YuanBaoNum:SetText(ScriptGlobal_Format( "#{RCLS_200731_91}", Player:GetData("YUANBAO")))
	-- TreasureBox2_YuanBaoNum2:SetText(ScriptGlobal_Format( "#{RCLS_200731_46}", g_curDaibi1))
	-- TreasureBox2_YuanBaoNum3:SetText(ScriptGlobal_Format( "#{RCLS_200731_48}", g_curDaibi2))
	TreasureBox2_CurrentlyPage:SetText(ScriptGlobal_Format( "#{RCLS_200731_169}", g_CurPageIndex, g_MaxYS ) )

	if g_CurPageIndex <= 1 then
		TreasureBox2_UpPage:Disable()
		TreasureBox2_DownPage:Enable()
	elseif g_CurPageIndex >= g_MaxYS then
		TreasureBox2_UpPage:Enable()
		TreasureBox2_DownPage:Disable()
	else
		TreasureBox2_UpPage:Enable()
		TreasureBox2_DownPage:Enable()
	end

	if g_RedPointIsShow == 0 then
		TreasureBox2_Buttontab01_Tips:Hide()
	else
		TreasureBox2_Buttontab01_Tips:Show()
	end

	this:Show()
end

function TreasureBox2_PageUp()
	g_CurPageIndex = g_CurPageIndex - 1
	if g_CurPageIndex < 1 then
		g_CurPageIndex = 1
	end
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "QiongZhenGe" )
			Set_XSCRIPT_ScriptID( 910001 )
			Set_XSCRIPT_Parameter(0,3)
			Set_XSCRIPT_Parameter(1,g_curShopType)
			Set_XSCRIPT_Parameter(2,g_CurPageIndex)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
end

function TreasureBox2_PageDown()
	g_CurPageIndex = g_CurPageIndex + 1
	if g_CurPageIndex > g_MaxYS then
		g_CurPageIndex = g_MaxYS
	end
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "QiongZhenGe" )
			Set_XSCRIPT_ScriptID( 910001 )
			Set_XSCRIPT_Parameter(0,3)
			Set_XSCRIPT_Parameter(1,g_curShopType)
			Set_XSCRIPT_Parameter(2,g_CurPageIndex)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
end

--=========================================================
--cØa hàng thuyªt minh
--=========================================================
function TreasureBox2_Help_Clicked()
	PushEvent("CCSHOP_HELP", 119)
end

--=========================================================
--ðóng cØa
--=========================================================
function TreasureBox2_Close()
	if IsWindowShow("TreasureBox_MBuy") then
		CloseWindow("TreasureBox_MBuy", true)
	end
	if IsWindowShow("TreasureBox_Preview") then
		CloseWindow("TreasureBox_Preview", true)
	end
	if IsWindowShow("TreasureBox_AwardPreview") then
		CloseWindow("TreasureBox_AwardPreview", true)
	end
	if IsWindowShow("TreasureBox_Award") then
		CloseWindow("TreasureBox_Award", true)
	end
	this:Hide()
end

function TreasureBox2_OnHiden()
	TreasureBox2_Close()
end

function TreasureBox2_Item_Click(nIndex)
	if nIndex > 9 or nIndex < 1 then
		return
	end
	if g_TreasureBox2_ItemID[nIndex] < 1 then
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "QiongZhenGe" )
		Set_XSCRIPT_ScriptID( 910001 )
		Set_XSCRIPT_Parameter(0,4)
		Set_XSCRIPT_Parameter(1,g_curShopType)
		Set_XSCRIPT_Parameter(2,g_CurPageIndex)
		Set_XSCRIPT_Parameter(3,nIndex)
		Set_XSCRIPT_Parameter(4,g_TreasureBox2_ItemID[nIndex])
		Set_XSCRIPT_ParamCount(5)
	Send_XSCRIPT()
end

-- thu hoÕch ðã ð±i s±
function TreasureBox2_GetLimitCount(nIndex)
	local ret = -1

	if g_curShopType == 1 then
		local MDData = nil
		for i = 1, 11 do
			if nIndex > 4*(i-1) and nIndex <= 4*i then
				MDData = g_DuiHuan_MD_List1[i]
				break
			end
		end

		if MDData ~= nil then
			local temp = math.mod(nIndex-1, 4) --0,1,2,3

			if temp == 0 then
				ret = math.mod(MDData, 100)
			elseif temp == 1 then
				ret = math.mod(math.floor(MDData/100), 100)
			elseif temp == 2 then
				ret = math.mod(math.floor(MDData/10000), 100)
			elseif temp == 3 then
				ret = math.mod(math.floor(MDData/1000000), 100)
			end
		end
	elseif g_curShopType == 2 then
		local MDData = nil
		for i = 1, 6 do
			if nIndex > 4*(i-1) and nIndex <= 4*i then
				MDData = g_DuiHuan_MD_List2[i]
				break
			end
		end

		if MDData ~= nil then
			local temp = math.mod(nIndex-1, 4) --0,1,2,3

			if temp == 0 then
				ret = math.mod(MDData, 100)
			elseif temp == 1 then
				ret = math.mod(math.floor(MDData/100), 100)
			elseif temp == 2 then
				ret = math.mod(math.floor(MDData/10000), 100)
			elseif temp == 3 then
				ret = math.mod(math.floor(MDData/1000000), 100)
			end
		end
	end

	return ret
end

function TreasureBox2_Page_Clicked(index)
	if index == 1 then
		PushEvent( "UI_COMMAND", 2023022501 )
	elseif index == 2 then
		if g_curShopType == 1 then
			return
		end

		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "QiongZhenGe" )
			Set_XSCRIPT_ScriptID( 910001 )
			Set_XSCRIPT_Parameter(0,3)
			Set_XSCRIPT_Parameter(1,index-1)
			Set_XSCRIPT_Parameter(2,1)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	elseif index == 3 then
		if g_curShopType == 2 then
			return
		end

		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "QiongZhenGe" )
			Set_XSCRIPT_ScriptID( 910001 )
			Set_XSCRIPT_Parameter(0,3)
			Set_XSCRIPT_Parameter(1,index-1)
			Set_XSCRIPT_Parameter(2,1)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	end

	Variable:SetVariable("TreasureBoxUIPos", TreasureBox2_FrameNULL:GetProperty("UnifiedPosition"), 1)
end

-- lña ch÷n trang ký
function TreasureBox2_ButtonPage(index)
	for i = 1, 3 do
		if index == i then
			g_TreasureBox2_pagebuttonleft[i]:SetProperty("Selected", "True")
		else
			g_TreasureBox2_pagebuttonleft[i]:SetProperty("Selected", "False")
		end
	end
end



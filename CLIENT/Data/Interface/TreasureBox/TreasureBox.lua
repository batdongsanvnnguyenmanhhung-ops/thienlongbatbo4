--TreasureBox
local g_TreasureBox_UnifiedPosition;

local TreasureBox_BuyItem_Num = {}
local g_TreasureBox_ItemNumMax = 999
local g_TreasureBox_ShowItemInfo = {}
local TreasureBox_ActionButton = {}
local TreasureBox_ItemName = {}
local TreasureBox_ItemButton = {}
local TreasureBox_ItemText1 = {}
local TreasureBox_Num = {}
local TreasureBox_Cost = {}
local TreasureBox_Cost2 = {}
local TreasureBox_Mark = {}
local TreasureBox_Mark2 = {}
local TreasureBox_pagebuttonleft = {}

local g_curDaibi1 = 0
local g_curDaibi2 = 0

local g_LibaoBuy_MD_List = {}

local g_curTBIndex = 0
local g_RedPointIsShow = 0
local g_CurItemIndex = 0
local g_MaxLibaoCount = 3

function TreasureBox_PreLoad()
	this:RegisterEvent("UI_COMMAND",true);
	
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--???????
	this:RegisterEvent("UPDATE_YUANBAO",false)
end

function TreasureBox_OnLoad()

	for i = 1, 3 do
		TreasureBox_ActionButton[i] = "TreasureBox_Item".. i .. "_Icon"
		TreasureBox_ItemName[i] = "TreasureBox_Item".. i .. "_Text"
		TreasureBox_ItemText1[i] = "TreasureBox_Item".. i .. "_Text2"
		TreasureBox_Cost[i] = "TreasureBox_Item".. i .. "_Text3"
		TreasureBox_Cost2[i] = "TreasureBox_Item".. i .. "_Text4"
		--TreasureBox_Mark[i] = "TreasureBox_Item".. i .. "_Mark"
		--TreasureBox_Mark2[i] = "TreasureBox_Item".. i .. "_Mark2"
	end
	for i = 1, 3 do
		g_TreasureBox_ShowItemInfo[i] = {
			ActionButton = _G[TreasureBox_ActionButton[i]],
			NameStr = _G[TreasureBox_ItemName[i]],
			LimitText = _G[TreasureBox_ItemText1[i]],			
			CostText = _G[TreasureBox_Cost[i]],
			NormalCost = _G[TreasureBox_Cost2[i]],
			--Mark = _G[TreasureBox_Mark[i]],
			--Mark2 = _G[TreasureBox_Mark2[i]],
		}
	end
	
	TreasureBox_pagebuttonleft[1] = TreasureBox_Buttontab01
	TreasureBox_pagebuttonleft[2] = TreasureBox_Buttontab02
	TreasureBox_pagebuttonleft[3] = TreasureBox_Buttontab03

	g_TreasureBox_UnifiedPosition = TreasureBox_FrameNULL:GetProperty("UnifiedPosition")
	
end

function TreasureBox_OnEvent(event)

	if ( event == "UI_COMMAND" and tonumber(arg0) == 2023022501 ) then
		TreasureBox_Update()

	elseif (event == "ADJEST_UI_POS" ) then
		TreasureBox_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		TreasureBox_On_ResetPos()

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
	--elseif (event == "UPDATE_YUANBAO" and this:IsVisible()) then
		--TreasureBox_YuanBaoNum:SetText(ScriptGlobal_Format( "#{RCLS_200731_45}", Player:GetData("YUANBAO")))
	end

end

--=========================================================
--ð±i m¾i m£t biên
--=========================================================
function TreasureBox_Update(optype)
	TreasureBox_ButtonPage(1)
	local nCost = {1,5,50}
	local theAction = DataPool:CreateActionItemForShow(38004878,1)
	for i = 1, 3 do
		TreasureBox_pagebuttonleft[i]:Show()
		g_TreasureBox_ShowItemInfo[i].ActionButton:SetActionItem(theAction:GetID())
		g_TreasureBox_ShowItemInfo[i].NameStr:SetText("#cfff263"..theAction:GetName())
		g_TreasureBox_ShowItemInfo[i].LimitText:SetText(tostring(nCost[i]))
		
		local nYuanBao = nCost[i]*4000
		g_TreasureBox_ShowItemInfo[i].NormalCost:SetText("#c13CD13"..tostring(nYuanBao).." Nguyên bäo")

		-- g_TreasureBox_ShowItemInfo[i].CostText:SetText("")
		--chiªt kh¤u
		if i == 2 then
			local iNeedYuanBao = math.floor(nYuanBao*0.9)
			g_TreasureBox_ShowItemInfo[i].CostText:SetText("#c13CD13"..tostring(iNeedYuanBao).." Nguyên bäo")
		elseif i == 3 then
			local iNeedYuanBao = math.floor(nYuanBao*0.8)
			g_TreasureBox_ShowItemInfo[i].CostText:SetText("#c13CD13"..tostring(iNeedYuanBao).." Nguyên bäo")
		end

	end


	this:Show()
end	

--=========================================================
--ðóng cØa
--=========================================================
function TreasureBox_Close()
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

function TreasureBox_OnHiden()
	TreasureBox_Close()
end
--=========================================================
--näy sinh cái m¾i v¸ trí
--=========================================================
function TreasureBox_On_ResetPos()
	TreasureBox_FrameNULL:SetProperty("UnifiedPosition", g_TreasureBox_UnifiedPosition);
end

--===============================================
-- thiªt trí cùng chung v¸ trí tin tÑc
--===============================================
function TreasureBox_On_SetLastPos()
	local CurUIPos = Variable:GetVariable("TreasureBoxUIPos")
	if( CurUIPos ~= nil) then
	    TreasureBox_FrameNULL:SetProperty("UnifiedPosition", CurUIPos )
	end
end

function TreasureBox_Item_Click(nIndex)
	local ItemIndex = nIndex
	if ItemIndex < 1 or ItemIndex > g_MaxLibaoCount then
		return;
	end
	--mua
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "QiongZhenGe" )
		Set_XSCRIPT_ScriptID( 910001 )
		Set_XSCRIPT_Parameter(0,1)
		Set_XSCRIPT_Parameter(1,nIndex)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()

end


function TreasureBox_Help_Clicked()
	PushEvent("CCSHOP_HELP", 118)
end
--xem xét giæ g¯c
function TreasureBox_Baodi_Clicked()

	PushEvent( "UI_COMMAND", 88814303 )

end

function TreasureBox_Page_Clicked(index)
	if index > 1 and index <= 3 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "QiongZhenGe" )
			Set_XSCRIPT_ScriptID( 910001 )
			Set_XSCRIPT_Parameter(0,3)
			Set_XSCRIPT_Parameter(1,index-1)
			Set_XSCRIPT_Parameter(2,1)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	end

	Variable:SetVariable("TreasureBoxUIPos", TreasureBox_FrameNULL:GetProperty("UnifiedPosition"), 1)
end

--lña ch÷n trang ký
function TreasureBox_ButtonPage(index)
	for i = 1, 3 do
		if index == i then
			TreasureBox_pagebuttonleft[i]:SetProperty("Selected", "True")
		else
			TreasureBox_pagebuttonleft[i]:SetProperty("Selected", "False")
		end
	end

end


-- thß·ng cho dñ lãm
function TreasureBox_ItemShow()
	
	PushEvent( "UI_COMMAND", 88819005 )
	-- this:Show()
end

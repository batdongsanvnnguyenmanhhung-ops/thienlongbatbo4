--TreasureBox_Award
local g_TreasureBox_Award_UnifiedPosition;

local TreasureBox_Award_BuyItem_Num = {}
local g_TreasureBox_Award_ShowItemInfo = {}
local TreasureBox_Award_ActionButton = {}
local TreasureBox_Award_ItemName = {}
local TreasureBox_Award_ItemButton = {}
local TreasureBox_Award_ItemText1 = {}
local TreasureBox_Award_Num = {}
local TreasureBox_Award_Cost = {}
local TreasureBox_Award_Mark = {}
local TreasureBox_Award_Mark2 = {}
local TreasureBox_Award_ScrollBar = {}

local g_curTBIndex = 0
local g_CurItemIndex = 0
local g_CurLibaoUseCnt = {}
local g_BaodiFlag = 0
local g_BaodiReward = 0

local g_TreasureBox_Award_LiBaoUseCount = 5
local g_ItemList = { --???????
	{38004683,1},
	{38004684,1},
	{38004685,1},
	{38004686,1},
	{38004551,2},
}
local g_NeedCount = {
	50,100,300,500,1000 --??????
}
function TreasureBox_Award_PreLoad()
	this:RegisterEvent("UI_COMMAND",true);
	
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--???????
	this:RegisterEvent("UPDATE_YUANBAO",false)
end

function TreasureBox_Award_OnLoad()	
	g_TreasureBox_Award_UnifiedPosition = TreasureBox_Award_Frame:GetProperty("UnifiedPosition")
	TreasureBox_Award_ItemButton = {
		TreasureBox_Award_GetCondition_Btn,
		TreasureBox_Award_GetCondition_Btn_2,
		TreasureBox_Award_GetCondition_Btn_3,
		TreasureBox_Award_GetCondition_Btn_4,
		TreasureBox_Award_GetCondition_Btn_5,
	}
	TreasureBox_Award_ItemText1 = {
		TreasureBox_Award_GetCondition,
		TreasureBox_Award_GetCondition_2,
		TreasureBox_Award_GetCondition_3,
		TreasureBox_Award_GetCondition_4,
		TreasureBox_Award_GetCondition_5,
	}
	TreasureBox_Award_ActionButton = {
		TreasureBox_Award_GetCondition_Icon1,
		TreasureBox_Award_GetCondition_Icon_2_1,
		TreasureBox_Award_GetCondition_Icon_3_1,
		TreasureBox_Award_GetCondition_Icon_4_1,
		TreasureBox_Award_GetCondition_Icon_5_1,
	}
	TreasureBox_Award_Mark = {
		TreasureBox_Award_GetCondition_BtnImage,
		TreasureBox_Award_GetCondition_BtnImage_2,
		TreasureBox_Award_GetCondition_BtnImage_3,
		TreasureBox_Award_GetCondition_BtnImage_4,
		TreasureBox_Award_GetCondition_BtnImage_5,
	}
	TreasureBox_Award_Mark2 = {
		TreasureBox_Award_GetCondition_BtnImage2,
		TreasureBox_Award_GetCondition_BtnImage2_2,
		TreasureBox_Award_GetCondition_BtnImage2_3,
		TreasureBox_Award_GetCondition_BtnImage2_4,
		TreasureBox_Award_GetCondition_BtnImage2_5,
	}
	TreasureBox_Award_Num = {
		TreasureBox_Award_Text1,
		TreasureBox_Award_Text2,
		TreasureBox_Award_Text3,
		TreasureBox_Award_Text4,
		TreasureBox_Award_Text5,
	}
	
	
end
-- giæ g¯c thß·ng cho tri¬n lãm, ðêm nay tr· v« tiªp tøc
function TreasureBox_Award_OnEvent(event)

	if ( event == "UI_COMMAND" and tonumber(arg0) == 88814303 ) then
		-- ði phøc vø ðoan thu hoÕch
		-- tham s¯ 1  ðã m· ra s¯ l¥n
		-- tham s¯ 2 5 loÕi thß·ng cho m· ra trình ðµ
		g_curTBIndex = DataPool:GetPlayerMission_DataRound(351)
		local ID = DataPool:GetPlayerMission_DataRound(352)
		g_CurLibaoUseCnt = {
			math.mod(math.floor(ID/10000),10),
			math.mod(math.floor(ID/1000),10),
			math.mod(math.floor(ID/100),10),
			math.mod(math.floor(ID/10),10),
			math.mod(ID,10) ,
		}
		TreasureBox_Award_Update()
	elseif (event == "ADJEST_UI_POS" ) then
		TreasureBox_Award_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		TreasureBox_Award_On_ResetPos()

	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide()
	end

end

--=========================================================
--ð±i m¾i m£t biên
--=========================================================
function TreasureBox_Award_Update()
	for i=1,5 do
		TreasureBox_Award_Mark[i]:Hide()
		TreasureBox_Award_Mark2[i]:Hide()
		TreasureBox_Award_ItemButton[i]:Hide()
	end

	for i=1,5 do
		local theAction = DataPool:CreateActionItemForShow(g_ItemList[i][1],1)
		TreasureBox_Award_ActionButton[i]:SetActionItem(theAction:GetID())
		TreasureBox_Award_Num[i]:SetText(tostring(g_ItemList[i][2]))
		local Num = g_curTBIndex
		local Str = "#cfff263m· ra #GChâu la trong bäo kh¯ hÕp #cfff263"..tostring(Num).."/#G"..tostring(g_NeedCount[i]).."#cfff263thÑ khä nh§n ðßþc:"
		if Num > g_NeedCount[i] then
			Num = g_NeedCount[i]
			Str = "#cfff263m· ra #GChâu la trong bäo kh¯ hÕp #G"..tostring(Num).."#cfff263/#G"..tostring(g_NeedCount[i]).."#cfff263thÑ khä nh§n ðßþc:"
		end
		TreasureBox_Award_ItemText1[i]:SetText(Str)
		if g_curTBIndex >= g_NeedCount[i] then
			if g_CurLibaoUseCnt[i] == 1 then
				TreasureBox_Award_ItemButton[i]:Show()
			end
			if g_CurLibaoUseCnt[i] == 2 then
				TreasureBox_Award_Mark[i]:Show()
			end
		else
			--chßa ðÕt thành
			TreasureBox_Award_Mark2[i]:Show()
		end
	end

	this:Show()
end	





--=========================================================
--cØa hàng thuyªt minh
--=========================================================
function TreasureBox_Award_Help_Clicked()
	PushEvent("CCSHOP_HELP", 118)
end

--=========================================================
--ðóng cØa
--=========================================================
function TreasureBox_Award_Close()

	
	this:Hide()
end

function TreasureBox_Award_OnHiden()
	TreasureBox_Award_Close()
end

--=========================================================
--näy sinh cái m¾i v¸ trí
--=========================================================
function TreasureBox_Award_On_ResetPos()
	TreasureBox_Award_Frame:SetProperty("UnifiedPosition", g_TreasureBox_Award_UnifiedPosition);
end

-- lînh cái nút
function TreasureBox_Award_Item_Clicked(nIndex)
	if nIndex < 1 or nIndex > 5 then
		return
	end


	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "QiongZhenGe" )
		Set_XSCRIPT_ScriptID( 910001 )
		Set_XSCRIPT_Parameter(0,2)
		Set_XSCRIPT_Parameter(1,nIndex)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()

end

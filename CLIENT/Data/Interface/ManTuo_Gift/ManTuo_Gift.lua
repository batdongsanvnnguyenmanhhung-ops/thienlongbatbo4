local g_ManTuo_Gift_Frame_UnifiedPosition =nil
local g_MAX_OBJ_DISTANCE 		= 5.0
local g_nObjCaredIDClient 	= -1
local g_nServerObjID 		= -1
local bCaredObj 			= 1
local g_MissionTimes = -1
local g_giftState = {
	[1] = 0,
	[2] = 0,
	[3] = 0,
}
local g_MissionTimesLevel = {3,7,12}
local g_UI_Item = {}
local g_ShowItems = {
	{itemID=20310168,num=8},
	{itemID=50313004,num=1},
	{itemID=38002615,num=1},
}
local g_UICOMMAND = 88998901
--=========================================================
-- PreLoad
--=========================================================
function ManTuo_Gift_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

--=========================================================
-- OnLoad
--=========================================================
function ManTuo_Gift_OnLoad()
	g_ManTuo_Gift_Frame_UnifiedPosition = ManTuo_Gift_Frame:GetProperty("UnifiedPosition")
	g_UI_Item.gift = {}
	for i = 1, table.getn(g_giftState) do
		g_UI_Item.gift[i] = {
			btn = _G["ManTuo_Gift_Award"..i],
			got = _G[string.format( "ManTuo_Gift_Award%dOK",i)],
			times = _G[string.format( "ManTuo_Gift_Award%dText",i)],
			available = _G[string.format( "ManTuo_Gift_Award%dAnimate",i)],
		}
	end
	g_UI_Item.acculateText = ManTuo_Gift_TakeOn_Text2

end

--=========================================================
-- OnEvent
--=========================================================
function ManTuo_Gift_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == g_UICOMMAND ) then
		-- 0  ðóng cØa, 1  Tá Khai, 2  näy sinh cái m¾i, 3  l¥n thÑ hai xác nh§n khuông
		local nOpType 	= Get_XParam_INT(0)

		-- ðóng cØa m£t biên
		if 0 == nOpType then	
			if this:IsVisible() then
				ManTuo_Gift_Close()
			end
		end

		-- Tá Khai m£t biên
		if 1 == nOpType then
			-- bi¬u hi®n m£t biên
			-- vì giäi quyªt m£t biên b¸ che v¤n ð«, trß¾c ðem m£t biên ðóng
			-- if this:IsVisible() then
			-- 	ManTuo_Gift_Close()
			-- end
			ManTuo_Gift_Reset()
			ManTuo_Gift_Frame_On_ResetPos()
			this:Show()
			ManTuo_Gift_ParamInit()
			ManTuo_Gift_Show()
		end
			
		

	-- ============================================
	-- thông døng ån kh¾p
	elseif ( event == "OBJECT_CARED_EVENT" ) and 1 == bCaredObj then
		if(tonumber(arg0) ~= g_nObjCaredIDClient) then
			return
		end
		-- nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>g_MAX_OBJ_DISTANCE or arg1=="destroy") then
			-- ðóng cØa m£t biên
			ManTuo_Gift_Close()
		end	



	elseif event == "HIDE_ON_SCENE_TRANSED" then
		ManTuo_Gift_Close()
	
	elseif (event == "ADJEST_UI_POS" ) then
		ManTuo_Gift_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ManTuo_Gift_Frame_On_ResetPos()

	end
end

--=========================================================
-- m£t biên tham s¯ m¾i b¡t ð¥u hoá
--=========================================================
function ManTuo_Gift_ParamInit()
	g_MissionTimes =  Get_XParam_INT(1)
	if 1 == bCaredObj then
		local nServerObjID 	= Get_XParam_INT(2)
		if nServerObjID == nil or nServerObjID < 0 then
			if this:IsVisible() then
				ManTuo_Gift_Close()
			end
		end
		g_nServerObjID = nServerObjID
		g_nObjCaredIDClient = DataPool : GetNPCIDByServerID(tonumber(nServerObjID))
		BeginCareObject_ManTuo_Gift()
	end
	for i=1,3 do
		g_giftState[i] = Get_XParam_INT(2+i)
	end
end

function ManTuo_Gift_Show()

	for i = 1, table.getn(g_giftState) do
		--thiªt trí tri¬n lãm ðÕo cø
		local theAction = DataPool:CreateBindActionItemForShow(g_ShowItems[i].itemID,g_ShowItems[i].num)
		if theAction:GetID() ~= 0 then
			g_UI_Item.gift[i].btn:SetActionItem(theAction:GetID())
		end
		g_UI_Item.gift[i].times:SetText(ScriptGlobal_Format("#{XMPWH_20220906_14}",g_MissionTimesLevel[i]))
		if g_MissionTimes >= g_MissionTimesLevel[i] then
			--ðÕt t¾i 
			if g_giftState[i] == 1 then
				--lînh qua
				g_UI_Item.gift[i].got:Show()
				g_UI_Item.gift[i].available:Hide()
			else
				--không lînh qua
				g_UI_Item.gift[i].got:Hide()
				g_UI_Item.gift[i].available:Show()
			end
		else
			--không ðÕt t¾i
			g_UI_Item.gift[i].got:Hide()
			g_UI_Item.gift[i].available:Hide()
		end
	end
	g_UI_Item.acculateText:SetText(ScriptGlobal_Format("#{XMPWH_20220906_13}",g_MissionTimes))
end


function ManTuo_Gift_Award_Item_Clicked(index)
	if index >=1 and index <= table.getn(g_giftState) then
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnGetPrize" )
		Set_XSCRIPT_ScriptID(889989)
		Set_XSCRIPT_Parameter(0, index)
		Set_XSCRIPT_Parameter(1, g_nServerObjID)
		Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	end
end

function ManTuo_Gift_Help_Click()
	PushEvent("CCSHOP_HELP", 12)
end

--=========================================================
-- trùng trí m£t biên
--=========================================================
function ManTuo_Gift_Reset()
	g_MissionTimes = -1
	g_giftState = {
		[1] = 0,
		[2] = 0,
		[3] = 0,
	} 
	g_nServerObjID = -1
end





--=========================================================
-- ðóng cØa m£t biên
--=========================================================
function ManTuo_Gift_Close()	
	this:Hide()
	StopCareObject_ManTuo_Gift()
	-- trùng trí
	ManTuo_Gift_Reset()
end

--=========================================================
-- m£t biên che d¤u
-- <Event Name="Hidden" Function="ManTuo_Gift_OnHiden();" />
--=========================================================
function ManTuo_Gift_OnHiden()
	StopCareObject_ManTuo_Gift()
	-- trùng trí
	ManTuo_Gift_Reset()
end

--=========================================================
-- quan tâm thao tác
--=========================================================
function BeginCareObject_ManTuo_Gift()
	-- quan tâm
	this:CareObject(g_nObjCaredIDClient, 1, "ManTuo_Gift")
end

function StopCareObject_ManTuo_Gift()
	-- hüy bö quan tâm
	if nil ~= g_nObjCaredIDClient and g_nObjCaredIDClient > 0 then
		this:CareObject(g_nObjCaredIDClient, 0, "ManTuo_Gift")
	end
	g_nServerObjID = -1
end



--=========================================================
-- m£t biên v¸ trí
--=========================================================
function ManTuo_Gift_Frame_On_ResetPos()
	ManTuo_Gift_Frame:SetProperty("UnifiedPosition", g_ManTuo_Gift_Frame_UnifiedPosition)
end
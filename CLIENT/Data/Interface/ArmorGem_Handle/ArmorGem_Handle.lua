--¾ýÎÊÐÄQ137094888¶À¼ÒÖÆ×÷ArmorGem_Handle
--¾ýÎÊÐÄQ137094888¶À¼ÒÖÆ×÷!!!reloadscript =ArmorGem_Handle

local g_ArmorGem_Handle_Frame_UnifiedPosition = ""
local m_ObjServerId = -1

local g_UI_Type = 1
local g_Jewel_BagIndex = -1
local g_CompoundChipId = -1
local UnderArmourJewelCompound =  ---??????
{
--¾ýÎÊÐÄQ137094888¶À¼ÒÖÆ×÷ID	æ˜ŸçŸ³ID	ç¢Žç‰‡ID	æ•°é‡?	é’?æ‹†è§£ç¢Žç‰‡ID	æ•°é‡?	éœ€è¦?é’±
[1]= {38007008,38007026,30,1000000,38007026,30,2000000},
[2]= {38007009,38007027,30,1000000,38007027,30,2000000},
[3]= {38007010,38007028,30,1000000,38007028,30,2000000},
[4]= {38007011,38007029,30,1000000,38007029,30,2000000},
[5]= {38007012,38007030,30,1000000,38007030,30,2000000},
[6]= {38007013,38007031,30,1000000,38007031,30,2000000},
[7]= {38007014,38007032,30,1000000,38007032,30,2000000},
[8]= {38007015,38007033,30,1000000,38007033,30,2000000},
[9]= {38007016,38007034,30,1000000,38007034,30,2000000},
[10]={38007017,38007035,50,1000000,38007035,50,2000000},
[11]={38007018,38007036,50,1000000,38007036,50,2000000},
[12]={38007019,38007037,50,1000000,38007037,50,2000000},
[13]={38007020,38007038,50,1000000,38007038,50,2000000},
[14]={38007021,38007039,50,1000000,38007039,50,2000000},
[15]={38007022,38007040,50,1000000,38007040,50,2000000},
[16]={38007023,38007041,50,1000000,38007041,50,2000000},
[17]={38007024,38007042,50,1000000,38007042,50,2000000},
[18]={38007025,38007043,50,1000000,38007043,50,2000000},
}


function ArmorGem_Handle_PreLoad()
	this:RegisterEvent("UI_COMMAND", true)
	this:RegisterEvent("ADJEST_UI_POS", false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED", false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", false)
	this:RegisterEvent("MONEY_CHANGE_EX", false)
	this:RegisterEvent("MONEYJZ_CHANGE_EX", false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX", false)
	
	this:RegisterEvent("UA_JEWEL_COMPOUND_PUTIN", false)
	this:RegisterEvent("UA_JEWEL_COMPOUND_RCLICK", false)
	this:RegisterEvent("UA_JEWEL_COMPOUND_REMOVE", false)
end

function ArmorGem_Handle_OnLoad()
	g_ArmorGem_Handle_Frame_UnifiedPosition = ArmorGem_Handle_Frame:GetProperty("UnifiedPosition")
end

function ArmorGem_Handle_OnEvent(event)
	
	if event == "UI_COMMAND" and tonumber(arg0) == 55500109 then
		if not this:IsVisible() then
			g_UI_Type = 1
			ArmorGem_Handle_CleanUp(g_UI_Type)
			this:Show()
			ArmorGem_Handle_Update()
			--ArmorGem_Handle_BeginCareObj(Get_XParam_INT(0))
		end
		return
	end
	
	if event == "UI_COMMAND" and tonumber(arg0) == 55500111 then
		ArmorGem_Handle_CleanUp(g_UI_Type)
		ArmorGem_Handle_Update()
		return
	end
	
	if event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		ArmorGem_Handle_Frame_On_ResetPos()
	end
	
	if event == "HIDE_ON_SCENE_TRANSED" then
		this:Hide()
		return
	end
	
	if event == "MONEY_CHANGE_EX" or event == "MONEYJZ_CHANGE_EX" then
		ArmorGem_Handle_Compose_Currency2Num:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
		ArmorGem_Handle_Compose_Currency3Num:SetProperty("MoneyNumber", Player:GetData("MONEY"))
		
		ArmorGem_Handle_Split_Currency2Num:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
		ArmorGem_Handle_Split_Currency3Num:SetProperty("MoneyNumber", Player:GetData("MONEY"))
		return
	end
	
	if event == "UA_JEWEL_COMPOUND_PUTIN" then
		if tonumber(arg0) ~= nil then
			ArmorGem_Handle_OnItemDragedDropFromBag(tonumber(arg0))
		end
		return
	end
	
	if event == "UI_COMMAND" and tonumber(arg0) == 201107281 and  this:IsVisible()  then
		if tonumber(arg1) ~= nil then
			ArmorGem_Handle_OnBagItemRClicked(tonumber(arg1))
		end
		return
	end
	
	if event == "UA_JEWEL_COMPOUND_REMOVE" then
		ArmorGem_Handle_OnItemDragedDropAway()
		return
	end
	
	if event == "PACKAGE_ITEM_CHANGED_EX" then
		ArmorGem_Handle_Update()
		return
	end
	
end
 
function DataPool_LuaFnGetUnderArmourJewelCompoundInfo(nCompoundChipId)
	for i=1  ,18 do
		if UnderArmourJewelCompound[i][2]==nCompoundChipId then
			return UnderArmourJewelCompound[i][1],UnderArmourJewelCompound[i][3],UnderArmourJewelCompound[i][4]
		end
	end
end

function DataPool_LuaFnGetUnderArmourJewelRecycleInfo(njewel_ItemId)
	for i=1  ,18 do
		if UnderArmourJewelCompound[i][1]==njewel_ItemId then
			return UnderArmourJewelCompound[i][5],UnderArmourJewelCompound[i][6],UnderArmourJewelCompound[i][7]
		end
	end
end





function PlayerPackage_LuaFnIsUnderArmourJewel(nBagIndex)
	local itemID = PlayerPackage:GetItemTableIndex(nBagIndex)
	for i=1  ,18 do
		if  UnderArmourJewelCompound[i][1]==itemID   then
			return 1
		end
		if UnderArmourJewelCompound[i][2]==itemID  then
			return 2
		end
	end
	
	if itemID >=38669011 and itemID <=38669185 then 
	    return 1
	end

	if itemID >=38710111 and itemID <=38718573 then 
	    return 1
	end
 

	return 0
end




function ArmorGem_Handle_Update()
	
	local strTemp = ""
	
	ArmorGem_Handle_Compose_Currency2Num:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
	ArmorGem_Handle_Compose_Currency3Num:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	
	ArmorGem_Handle_Split_Currency2Num:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
	ArmorGem_Handle_Split_Currency3Num:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	
	if g_UI_Type == 1 then
		ArmorGem_Handle_DragTitle:SetText("#{NJBZ_220816_295}")
		ArmorGem_Handle_Page1:SetCheck(1)
		ArmorGem_Handle_Page2:SetCheck(0)
		ArmorGem_Handle_ComposeFrame:Show()
		ArmorGem_Handle_SplitFrame:Hide()
		
		ArmorGem_Handle_Compose_FragGemItemNum:SetText("")
		ArmorGem_Handle_Compose_FragGemItem:SetActionItem(-1)
		ArmorGem_Handle_Compose_CompleteGemItem:SetActionItem(-1)
		
		if g_CompoundChipId ~= -1 then
			LifeAbility_Lock_Packet_ItemByID(g_CompoundChipId, 1)
			
			local jewel_id, need_item_count, need_money = DataPool_LuaFnGetUnderArmourJewelCompoundInfo(g_CompoundChipId)
			ArmorGem_Handle_Compose_Currency1Num:SetProperty("MoneyNumber", tostring(need_money))
			
			local have_count = PlayerPackage_Lua_GetUnLockItemCount(g_CompoundChipId)
		 
				local itemActi = DataPool_CreateActionItemForShow(g_CompoundChipId, 1)
				local itemAction = GemMelting:UpdateProductAction(itemActi)
				ArmorGem_Handle_Compose_FragGemItem:SetActionItem(itemAction:GetID())
				
				itemActi = DataPool_CreateActionItemForShow(jewel_id, 1)
				itemAction = GemMelting:UpdateProductAction(itemActi)
				ArmorGem_Handle_Compose_CompleteGemItem:SetActionItem(itemAction:GetID())
			 
			
			strTemp = string.format("#e000001%s", tostring(have_count))
			ArmorGem_Handle_Compose_FragGemItemNum:SetText(strTemp)
		end
	else
		ArmorGem_Handle_DragTitle:SetText("#{NJBZ_220816_306}")
		ArmorGem_Handle_Page1:SetCheck(0)
		ArmorGem_Handle_Page2:SetCheck(1)
		ArmorGem_Handle_ComposeFrame:Hide()
		ArmorGem_Handle_SplitFrame:Show()
		
		ArmorGem_Handle_Split_FragGemItem:SetActionItem(-1)
		ArmorGem_Handle_Split_CompleteGemItem:SetActionItem(-1)
		
		if g_Jewel_BagIndex ~= -1 then
			
			LifeAbility:Lock_Packet_Item(g_Jewel_BagIndex, 1)
			local theAction = EnumAction(g_Jewel_BagIndex, "packageitem")
			ArmorGem_Handle_Split_FragGemItem:SetActionItem(theAction:GetID())
			
			local jewel_id = PlayerPackage:GetItemTableIndex(g_Jewel_BagIndex)
			 
			    local gain_item, gain_item_count, need_money = DataPool_LuaFnGetUnderArmourJewelRecycleInfo(jewel_id)
			    ArmorGem_Handle_Split_Currency1Num:SetProperty("MoneyNumber", tostring(need_money))
				local itemAction = DataPool_CreateActionItemForShow(gain_item)
				ArmorGem_Handle_Split_CompleteGemItem:SetActionItem(itemAction:GetID())
				ArmorGem_Handle_Split_CompleteGemItem:SetProperty("CornerChar","BotRight "..tostring(gain_item_count))
			 
		end
	end
end

--¾ýÎÊÐÄQ137094888¶À¼ÒÖÆ×÷ä»ŽèƒŒåŒ…æ‹–æ‹½åˆ°UI
function ArmorGem_Handle_OnItemDragedDropFromBag(iBagIndex)
	
	if g_UI_Type == 1 then
		if PlayerPackage_LuaFnIsUnderArmourJewel(iBagIndex) ~= 2 then
			return
		end
		
		--åŠ é”?
		if PlayerPackage:IsLock(iBagIndex) == 1 then
			PushDebugMessage("#{NJBZ_220816_252}")
			return
		end
		
		local item_table_index = PlayerPackage:GetItemTableIndex(iBagIndex)
		if g_CompoundChipId > 0 then
			LifeAbility_Lock_Packet_ItemByID(g_CompoundChipId, 0)
			
		end
		g_CompoundChipId = item_table_index
		ArmorGem_Handle_Update()
	end
	
	if g_UI_Type == 2 then
		if PlayerPackage_LuaFnIsUnderArmourJewel(iBagIndex) ~= 1 then
			return
		end
		
		--åŠ é”?
		if PlayerPackage:IsLock(iBagIndex) == 1 then
			PushDebugMessage("#{NJBZ_220816_252}")
			return
		end
		
		if g_Jewel_BagIndex > 0 then
			LifeAbility:Lock_Packet_Item(g_Jewel_BagIndex, 0)
		end
		g_Jewel_BagIndex = iBagIndex
		
		ArmorGem_Handle_Update()
	end
end

 
function ArmorGem_Handle_OnBagItemRClicked(iBagIndex)
	ArmorGem_Handle_OnItemDragedDropFromBag(iBagIndex)
end

function ArmorGem_Handle_Split_FragGemItem_OnRBClicked()
	if g_Jewel_BagIndex ~= -1 then
		LifeAbility:Lock_Packet_Item(g_Jewel_BagIndex, 0)
		g_Jewel_BagIndex = -1
		ArmorGem_Handle_Update()
	end
end

function ArmorGem_Handle_Compose_FragGemItem_OnRBClicked()
	if g_CompoundChipId ~= -1 then
		LifeAbility_Lock_Packet_ItemByID(g_CompoundChipId, 0)
		g_CompoundChipId = -1
		ArmorGem_Handle_Update()
	end
end

function ArmorGem_Handle_OnItemDragedDropAway()
	if g_Jewel_BagIndex ~= -1 then
		LifeAbility:Lock_Packet_Item(g_Jewel_BagIndex, 0)
		g_Jewel_BagIndex = -1
		ArmorGem_Handle_Update()
	end
end

function ArmorGem_Handle_PageClicked(iIndex)
	if g_UI_Type ~= iIndex then
		ArmorGem_Handle_CleanUp(g_UI_Type)
		g_UI_Type = iIndex
		ArmorGem_Handle_Update()
	end
end

function ArmorGem_Handle_CloseClicked()
	this:Hide()
end

function ArmorGem_Handle_CleanUp(iType)
	
	if iType == 0 or iType == 1 then
		ArmorGem_Handle_Compose_Currency1Num:SetProperty("MoneyNumber", "0")
		ArmorGem_Handle_Compose_Currency2Num:SetProperty("MoneyNumber", "0")
		ArmorGem_Handle_Compose_Currency3Num:SetProperty("MoneyNumber", "0")
		
		ArmorGem_Handle_Compose_FragGemItemNum:SetText("")
		ArmorGem_Handle_Compose_FragGemItem:SetActionItem(-1)
		ArmorGem_Handle_Compose_CompleteGemItem:SetActionItem(-1)
		if g_CompoundChipId ~= -1 then
			LifeAbility_Lock_Packet_ItemByID(g_CompoundChipId, 0)
		end
		g_CompoundChipId = -1
	end
	
	if iType == 0 or iType == 2 then
		ArmorGem_Handle_Split_Currency1Num:SetProperty("MoneyNumber", "0")
		ArmorGem_Handle_Split_Currency2Num:SetProperty("MoneyNumber", "0")
		ArmorGem_Handle_Split_Currency3Num:SetProperty("MoneyNumber", "0")
		
		ArmorGem_Handle_Split_FragGemItem:SetActionItem(-1)
		ArmorGem_Handle_Split_CompleteGemItem:SetActionItem(-1)
		
		if g_Jewel_BagIndex ~= -1 then
			LifeAbility:Lock_Packet_Item(g_Jewel_BagIndex, 0)
		end
		g_Jewel_BagIndex = -1
	end
end

function ArmorGem_Handle_OnHidden()
	ArmorGem_Handle_CleanUp(0)
	m_ObjServerId = -1
end

function ArmorGem_Handle_Compse_OKClicked()
	if g_CompoundChipId == -1 then
		return
	end
	
	Clear_XSCRIPT()
	Set_XSCRIPT_ScriptID(555001)
	Set_XSCRIPT_Function_Name("UnderArmourJewelCompound")
	Set_XSCRIPT_Parameter(0, g_CompoundChipId)
	Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

function ArmorGem_Handle_Split_OKClicked()
	if g_Jewel_BagIndex == -1 then
		PushDebugMessage("#{NJBZ_220816_313}")
		return
	end
	
	Clear_XSCRIPT()
	Set_XSCRIPT_ScriptID(555001)
	Set_XSCRIPT_Function_Name("UnderArmourJewelRecycle")
	Set_XSCRIPT_Parameter(0, g_Jewel_BagIndex)
	Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

function ArmorGem_Handle_HelpClicked()
	
end
--¾ýÎÊÐÄQ137094888¶À¼ÒÖÆ×÷Care Obj
function ArmorGem_Handle_BeginCareObj(obj_id)
	m_ObjServerId = obj_id
	local npc_id = DataPool:GetNPCIDByServerID(obj_id)
	this:CareObject(npc_id, 1)
end

function ArmorGem_Handle_Frame_On_ResetPos()
	if g_ArmorGem_Handle_Frame_UnifiedPosition ~= nil then
		ArmorGem_Handle_Frame:SetProperty("UnifiedPosition", g_ArmorGem_Handle_Frame_UnifiedPosition)
	end
end
function DataPool_LuaFnGetUnderArmourPlateEffectDesc(iPlate,iPlateLevel)
	local retStr = ""
	local JewelPlateEffectDesc = {
	[1]={{10,15,20},{100,150,200},"Ðã b¸ hi¬u ý thß½ng t±n sau, có #G%s#WtÖ l® gia tång tñ thân hi¬u ý phòng ngñ #G%s#W, Liên tøc #G10#Wgiây, th¶i gian phøc h°i #G60#Wgiây."},
	[2]={{5,8,10},{5,8,10},"Thi¬m T¸ thành công sau, có #G%s#WtÖ l® gia tång #G%s#Wmi­n thß½ng dçn, liên tøc #G5#Wgiây, th¶i gian phøc h°i #G20#Wgiây."},
	
	[3]={{1.2,1.8,2.5},{6,8,10},"Ðã b¸ thß½ng t±n sau, có #G%s#WtÖ l® gây ra m²i giây h°i phøc tñ thân Huyªt Thßþng HÕn #G2%%#Wsinh m®nh giá tr¸ hi®u quä, liên tøc #G%s#Wgiây, th¶i gian phøc h°i #G60#Wgiây."},
	
	[4]={{10,15,20},{12,18,25},"Ðã b¸ tän công, Phong Huy®t, Th¤t Minh, Tê Li®t, phong ¤n, ngÕnh thÆng, thÑ tám bän tâm pháp kÛ nång kh¯ng chª khi, có #G%s#WtÖ l® gia tång #G%s#Wmi­n thß½ng dçn, liên tøc #G10#Wgiây, th¶i gian phøc h°i #G60#Wgiây."},
	
	
	[5]={{10,15,20},{5,8,10},"Ðã b¸ hi¬u ý thß½ng t±n sau, có #G%s#WtÖ l® nh§n ðßþc mµt cái tñ thân Huyªt Thßþng HÕn #G%s#Whµ thuçn, hµ thuçn khä h¤p thu ðã b¸ thß½ng t±n #G100%%#W, Liên tøc #G10#Wgiây, th¶i gian phøc h°i #G60#Wgiây."},
	
	
	[6]={{15,20,30},{150,200,300},"Ðß½ng #G2#Wgiây nµi ðiªu huyªt l¾n h½n #G30%%#W, L§p tÑc h°i phøc Huyªt Thßþng HÕn #G%s#Wsinh m®nh giá tr¸, th¶i gian phøc h°i #G30#Wgiây."},
	[7]={{50,75,100},{500,750,1000},"M²i t±n th¤t #G1%%#Wsinh m®nh giá tr¸, hi¬u ý phòng ngñ gia tång #G2%%#W, Nhi«u nh¤t gia tång #G%s#Whi¬u ý phòng ngñ."},
	}
	iPlate = tonumber(iPlate)
	iPlateLevel = tonumber(iPlateLevel)
	if iPlate <1 or  iPlateLevel <1 then
		return retStr
	end
	if iPlateLevel >3 then iPlateLevel=3 end
	local a = JewelPlateEffectDesc[iPlate]
	if a then
		local a1 = a[1][iPlateLevel].."%"
		local a2 = a[2][iPlateLevel].."%"
		if iPlate==3 then 
		    a2 = a[2][iPlateLevel] 
		end
		retStr = string.format(a[3],a1,a2)
		if retStr~=nil then
			return retStr
		end
	end
	return retStr
end
---ÉýÒ«ÐèÒªµÄ²ÄÁÏ
function DataPool_LuaFnGetUnderArmourPlateLevelUpInfo(iPlate, iPlateLevel)
	iPlate = tonumber(iPlate)
	iPlateLevel = tonumber(iPlateLevel)
	local PlateLevelUpCost ={
	[1]={ {38007044,50,4000000},{38007044,50,6000000}},
	[2]={ {38007045,50,4000000},{38007045,50,6000000}},
	[3]={ {38007046,50,4000000},{38007046,50,6000000}},
	[4]={ {38007047,50,4000000},{38007047,50,6000000}},
	[5]={ {38007048,50,4000000},{38007048,50,6000000}},
	[6]={ {38007049,50,4000000},{38007049,50,6000000}},
	[7]={ {38007050,50,4000000},{38007050,50,6000000}},
	}
	local need_item = PlateLevelUpCost[iPlate][iPlateLevel][1]
	local need_item_count = PlateLevelUpCost[iPlate][iPlateLevel][2]
	local costMoney = PlateLevelUpCost[iPlate][iPlateLevel][3]
	return need_item,need_item_count,costMoney
end
function DataPool_CreateActionItemForShow(Item)
	local nLest = 
	{
		[38007008] = 38007026,
[38007009] = 38007027,
[38007010] = 38007028,
[38007011] = 38007029,
[38007012] = 38007030,
[38007013] = 38007031,
[38007014] = 38007032,
[38007015] = 38007033,
[38007016] = 38007034,
[38007017] = 38007035,
[38007018] = 38007036,
[38007019] = 38007037,
[38007020] = 38007038,
[38007021] = 38007039,
[38007022] = 38007040,
[38007023] = 38007041,
[38007024] = 38007042,
[38007025] = 38007043,
[38007026] =38007008,
[38007027] =38007009,
[38007028] =38007010,
[38007029] =38007011,
[38007030] =38007012,
[38007031] =38007013,
[38007032] =38007014,
[38007033] =38007015,
[38007034] =38007016,
[38007035] =38007017,
[38007036] =38007018,
[38007037] =38007019,
[38007038] =38007020,
[38007039] =38007021,
[38007040] =38007022,
[38007041] =38007023,
[38007042] =38007024,
[38007043] =38007025,
	
	
	}

return nLest[Item]



end
function LifeAbility_Lock_Packet_ItemByID(Item,Index)
	local nPos = 0;
	for i  = 0,56 do
		local item_table_index = PlayerPackage:GetItemTableIndex(i)
		if  item_table_index == Item then
			nPos = i
		end
	end
	LifeAbility:Lock_Packet_Item(nPos,Index)
end
function PlayerPackage_Lua_GetUnLockItemCount(Item)
	local nData = 0;
	for i  = 0,56 do
		local item_table_index = PlayerPackage:GetItemTableIndex(i)
		if  item_table_index == Item then
			nData = nData + LifeAbility:GetEquip_GemCount(i)
		end
	end
	return nData
end
--!!!reloadscript =Synthesize_Lingyu

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_Synthesize_Lingyu_Frame_UnifiedXPosition
local g_Synthesize_Lingyu_Frame_UnifiedYPosition

local g_Current_Ability = 0
local g_Special_Item_BagIndex = -1

local g_Recipe_Group_Outlining = {1, 1}

local g_Recipe_Group = {
	[1] = {31},
	[2] = {32},
	[3] = {33},
}

local g_UI_Index = 0
local g_CurrentRecipe = 0
local g_CurrentRecipeShow = 0

local g_YuPei_ItemIndex = {20600000, 20600001, 20600002, 20600003, 20600004}

function Synthesize_Lingyu_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OPEN_COMPOSE_GEM")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	
	this:RegisterEvent("BAG_ITEM_DRAGDROP_TO_UI")
	this:RegisterEvent("BAG_ITEM_RBCLICK_TO_UI")
	this:RegisterEvent("BAG_ITEM_DRAGAWAY_FROM_UI")
	this:RegisterEvent("UPDATE_TODAY_LINGYU_DOTIMES")
end

function Synthesize_Lingyu_OnLoad()
	g_Synthesize_Lingyu_Frame_UnifiedXPosition = Synthesize_Lingyu_Frame:GetProperty("UnifiedXPosition")
	g_Synthesize_Lingyu_Frame_UnifiedYPosition = Synthesize_Lingyu_Frame:GetProperty("UnifiedYPosition")
end

function Synthesize_Lingyu_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 2023030101) then
		PushDebugMessage("111")
		if g_Current_Ability ~= tonumber(arg1) then
			
			if this:IsVisible() then
				Synthesize_Lingyu_OnHidden()
				g_Current_Ability = tonumber(arg1)
				Synthesize_Lingyu_OnShown()
			else
				g_Current_Ability = tonumber(arg1)
				Synthesize_Lingyu_OnShown()
				this:Show()
			end
			Synthesize_Lingyu_Update()
		else
			this:Hide()
		end
		return
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201401111 and this:IsVisible()) then
		if arg1 ~= nil then
			Synthesize_Lingyu_OnBagItemRClicked(tonumber(arg1))
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 2023030401 and this:IsVisible()) then
		Synthesize_Lingyu_RealDo_Clicked()
	elseif event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() then
		Synthesize_Lingyu_UpdateItem()
		Synthesize_Lingyu_ItemCheck()
		Synthesize_Lingyu_UpdateInfo()
		return
	elseif event == "OPEN_COMPOSE_GEM" then
		this:Hide()
		return
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa  or trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		Synthesize_Lingyu_Frame_On_ResetPos()
	end
end

function Synthesize_Lingyu_OnShown()
	if g_Current_Ability == 15 then
		g_UI_Index = 1
	elseif g_Current_Ability == 16 then
		g_UI_Index = 2
	elseif g_Current_Ability == 17 then
		g_UI_Index = 3
	end
end

function Synthesize_Lingyu_Update()
	Synthesize_Lingyu_UpdateList()
	Synthesize_Lingyu_UpdateInfo()
	Synthesize_Lingyu_SpecialMaterial_Text:SetText("Ðúc s¯ l¥n không hÕn chª, xin vui vë ðúc!")
end

function Synthesize_Lingyu_UpdateList()

	local strTemp = ""
	Synthesize_Lingyu_Item_List:ClearListBox()
	
	local nPrescrNum = DataPool:GetPrescrList_Num()
	
	g_CurrentRecipeShow = 0
	
	for j = 1, 1 do
		local bAddGroup = 0
		local now_group = g_Recipe_Group[g_UI_Index][j]
		for	i = 1, nPrescrNum do
			local nPrescr = LifeAbility:GetPrescrList_Item_FromNum(i - 1)
			local need_ability, group = DataPool:GetPrescrList_Item_LifeAbility(nPrescr)
			if need_ability == g_Current_Ability and group == now_group then
				if g_Recipe_Group_Outlining[j] == 1 then
					
					if bAddGroup == 0 then
						local str = "- #gFE7E82" .. LifeAbility:GetPrescription_Kind(now_group)
						Synthesize_Lingyu_Item_List:AddItem(str, 10000 + j)
						bAddGroup = 1
					end

					local szPrescrName = DataPool:GetPrescrList_Item(nPrescr)
					local nMaxAmount = LifeAbility:GetPrescr_Item_Maximum(nPrescr)

					if nMaxAmount > 0 then
						szPrescrName = szPrescrName.."[".. nMaxAmount .. "]"
					end

					Synthesize_Lingyu_Item_List:AddItem(" "..szPrescrName, nPrescr)
					
					if g_CurrentRecipe == 0 then
						g_CurrentRecipe = nPrescr
					end
					
					if g_CurrentRecipe == nPrescr then
						g_CurrentRecipeShow = 1
						Synthesize_Lingyu_Item_List:SetItemSelectByItemID(g_CurrentRecipe)
					end

				else
					if bAddGroup == 0 then
						local str = "+ #gFE7E82"..LifeAbility:GetPrescription_Kind(now_group)
						Synthesize_Lingyu_Item_List:AddItem(str, 10000 + j)
						bAddGroup = 1
					end
				end
			end
		end
	end
end

function Synthesize_Lingyu_UpdateItem()

	local nItemCount = Synthesize_Lingyu_Item_List:GetItemNumber()
	local nPrescrNum = DataPool:GetPrescrList_Num()

	for i = 1, nItemCount do
		local szItemText, nItemID = Synthesize_Lingyu_Item_List:GetItem(i)

		if nItemID >= 10000 then
			continue
		end

		local szPrescrName = DataPool:GetPrescrList_Item(nItemID)
		local nLevel = DataPool:GetPrescrList_Item_LifeAbilityLevel(nItemID)
		local nMaxAmount = LifeAbility:GetPrescr_Item_Maximum(nItemID)

		if nMaxAmount > 0 then
			szPrescrName = szPrescrName.."[".. nMaxAmount .. "]"
		end
		
		Synthesize_Lingyu_Item_List:SetListItemText(i - 1, " "..szPrescrName)
	end
end

function Synthesize_Lingyu_ItemCheck()	
	if g_Special_Item_BagIndex ~= -1 then
		local need_remove = 0
		
		--thêm khóa
		if PlayerPackage:IsLock(g_Special_Item_BagIndex) == 1 then
			need_remove = 1
		end
		
		local bag_item_index = PlayerPackage:GetItemTableIndex(g_Special_Item_BagIndex)
		local isYuPei = 0	
		for i = 1, 5 do
			if bag_item_index == g_YuPei_ItemIndex[i] then
				isYuPei = 1
			end
		end
		if isYuPei == 0 then
			need_remove = 1
		end
		
		if need_remove == 1 then
			LifeAbility:Lock_Packet_Item(g_Special_Item_BagIndex, 0)
			g_Special_Item_BagIndex = -1
		end
	end
end

function Synthesize_Lingyu_UpdateInfo()
	Synthesize_Lingyu_Item:SetActionItem(-1)
	Synthesize_Lingyu_Amount:SetText("")
	Synthesize_Lingyu_Item_Name_Text:SetText("")
	
	Synthesize_Lingyu_MaterialIcon1:SetActionItem(-1)
	Synthesize_Lingyu_MaterialIcon1_Mask:Hide()
	Synthesize_Lingyu_MaterialIcon1_Amount:SetText("")
	Synthesize_Lingyu_Material1_Name_Text:SetText("")
	
	Synthesize_Lingyu_MaterialIcon2:SetActionItem(-1)
	Synthesize_Lingyu_MaterialIcon2_Mask:Hide()
	Synthesize_Lingyu_MaterialIcon2_Amount:SetText("")
	Synthesize_Lingyu_Material2_Name_Text:SetText("")
	
	if g_CurrentRecipe > 0 then
		if g_CurrentRecipeShow == 1 then
			local lingyu_bind = 0			
			
			local stuffid, stuffnum = DataPool:GetPrescrList_Item_Requirement(g_CurrentRecipe, 1)
			local have_stuff_count = LifeAbility : GetPrescr_Material_Hold_Count(g_CurrentRecipe, 1);
			local actionStuff = GemMelting:UpdateProductAction(stuffid)
			Synthesize_Lingyu_MaterialIcon1:SetActionItem(actionStuff:GetID())
			if have_stuff_count > 99 then
				Synthesize_Lingyu_MaterialIcon1_Amount:SetText("#e010101?/" .. stuffnum)
			else
				Synthesize_Lingyu_MaterialIcon1_Amount:SetText("#e010101"..tostring(have_stuff_count).."/".."#e010101"..tostring(stuffnum))
			end
			
			if have_stuff_count < stuffnum then
				Synthesize_Lingyu_MaterialIcon1_Mask:Show()
			end
			local stuff_name,_ = LifeAbility:GetPrescr_Material(stuffid)
			Synthesize_Lingyu_Material1_Name_Text:SetText(stuff_name)
			
			if g_Special_Item_BagIndex ~= -1 then
				local theAction = EnumAction(g_Special_Item_BagIndex, "packageitem")
				Synthesize_Lingyu_MaterialIcon2:SetActionItem(theAction:GetID())
				
				local ypBindStatus = GetItemBindStatus(g_Special_Item_BagIndex)
				if ypBindStatus == 1 then
					lingyu_bind = 1
				end
			end
			
			local lingyu_id, _ = DataPool:GetPrescrList_Item_Result(g_CurrentRecipe)
			local actionLingYu = GemMelting:UpdateProductAction(lingyu_id)
			Synthesize_Lingyu_Item:SetActionItem(actionLingYu:GetID())
			Synthesize_Lingyu_Amount:SetText("#e010101" .. "1")
			local lingyu_name,_ = LifeAbility:GetPrescr_Material(lingyu_id)
			Synthesize_Lingyu_Item_Name_Text:SetText(lingyu_name)
		else
			if g_Special_Item_BagIndex ~= -1 then
				LifeAbility:Lock_Packet_Item(g_Special_Item_BagIndex, 0)
			end
		end
	end
	
end

function Synthesize_Lingyu_ListBox_Selected()
	local nSelIndex = Synthesize_Lingyu_Item_List:GetFirstSelectItem()
	local nPrescrNum = DataPool:GetPrescrList_Num()

	if nSelIndex > 10000 then
		if g_Recipe_Group_Outlining[nSelIndex - 10000] == 1 then
			g_Recipe_Group_Outlining[nSelIndex - 10000] = 0
		else
			g_Recipe_Group_Outlining[nSelIndex - 10000] = 1
		end
		Synthesize_Lingyu_UpdateList()
		Synthesize_Lingyu_UpdateInfo()
		return
	end
	
	if g_CurrentRecipe ~= nSelIndex then
		g_CurrentRecipe = nSelIndex
		if g_Special_Item_BagIndex ~= -1 then
			LifeAbility:Lock_Packet_Item(g_Special_Item_BagIndex, 0)
			g_Special_Item_BagIndex = -1
		end		
		Synthesize_Lingyu_UpdateInfo()
	end

end

function Synthesize_Lingyu_Do_Clicked()
	if g_CurrentRecipe == 0 then
		PushDebugMessage("#{SZXT_221216_92}")
		return
	end

	if g_Special_Item_BagIndex == -1 then
		PushDebugMessage("#{SZXT_221216_98}")
		return
	end
	Clear_XSCRIPT()
	Set_XSCRIPT_Function_Name("LingWu_Operation")
	Set_XSCRIPT_ScriptID(888808);
	Set_XSCRIPT_Parameter(0, 1)
	Set_XSCRIPT_Parameter(1, g_Special_Item_BagIndex)
	Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

function Synthesize_Lingyu_RealDo_Clicked()
	ComposeItem_Begin(g_CurrentRecipe,1,g_Special_Item_BagIndex)
end


function Synthesize_Lingyu_Cancel_Clicked()
	this:Hide()
end

function Synthesize_Lingyu_OnItemDragedDropFromBag(iBagIndex)

	
	local bag_item_index = PlayerPackage:GetItemTableIndex(iBagIndex)
	PushDebugMessage(""..iBagIndex.."-"..bag_item_index)
	local isYuPei = 0	
	for i = 1, 5 do
		if bag_item_index == g_YuPei_ItemIndex[i] then
			isYuPei = 1
		end
	end
	if isYuPei == 0 then
		PushDebugMessage("#{SZXT_221216_88}")
		return
	end
	
	if g_Special_Item_BagIndex ~= -1 then
		LifeAbility:Lock_Packet_Item(g_Special_Item_BagIndex, 0)
	end
	g_Special_Item_BagIndex = iBagIndex
	Synthesize_Lingyu_UpdateInfo()
end

function Synthesize_Lingyu_OnBagItemRClicked(iBagIndex)
	Synthesize_Lingyu_OnItemDragedDropFromBag(iBagIndex)
end

function Synthesize_Lingyu_OnItemDragedDropAway()
	Synthesize_Lingyu_OnSpecialItemRClicked()
end

function Synthesize_Lingyu_OnSpecialItemRClicked()	
	if g_Special_Item_BagIndex ~= -1 then
		LifeAbility:Lock_Packet_Item(g_Special_Item_BagIndex, 0)
		g_Special_Item_BagIndex = -1
		Synthesize_Lingyu_UpdateInfo()
	end
end

function Synthesize_Lingyu_OnHidden()
	if g_Special_Item_BagIndex ~= -1 then
		LifeAbility:Lock_Packet_Item(g_Special_Item_BagIndex, 0)
	end
	g_Special_Item_BagIndex	= -1
	Synthesize_Lingyu_MaterialIcon2:SetActionItem(-1)
	Synthesize_Lingyu_MaterialIcon1:SetActionItem(-1)
	Synthesize_Lingyu_Item:SetActionItem(-1)
	g_Current_Ability = 0
	Synthesize_Lingyu_Item_List:ClearListBox()
	
	g_UI_Index = 0
	g_CurrentRecipe = 0
	g_CurrentRecipeShow = 0
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Synthesize_Lingyu_Frame_On_ResetPos()
	Synthesize_Lingyu_Frame:SetProperty("UnifiedXPosition", g_Synthesize_Lingyu_Frame_UnifiedXPosition)
	Synthesize_Lingyu_Frame:SetProperty("UnifiedYPosition", g_Synthesize_Lingyu_Frame_UnifiedYPosition)
end
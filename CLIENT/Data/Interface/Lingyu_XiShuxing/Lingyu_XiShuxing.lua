--!!!reloadscript =Lingyu_XiShuxing

local g_Lingyu_XiShuxing_Frame_UnifiedPosition = ""
local m_ObjServerId = -1
local g_LingYu_Author = ""
local g_LingYu_BagIndex = -1
local g_Item_BagIndex = -1

local g_Attr_Before_Text = {}
local g_Attr_After_Text = {}

local g_NeedItemTableIndex = {20600005, 20600006, 20600045, 20600046}

local g_ExtraWashItem1 = 20600007
local g_ExtraWashItem2 = 20600008

local g_Need_Mondy = {10000, 20000, 30000, 50000}

function Lingyu_XiShuxing_PreLoad()
	this:RegisterEvent("UI_COMMAND")	
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")
	this:RegisterEvent("UNIT_MONEY")
	this:RegisterEvent("MONEYJZ_CHANGE")

	this:RegisterEvent("BAG_ITEM_DRAGDROP_TO_UI")
	this:RegisterEvent("BAG_ITEM_RBCLICK_TO_UI")
	this:RegisterEvent("BAG_ITEM_DRAGAWAY_FROM_UI")
	
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function Lingyu_XiShuxing_OnLoad()
	g_Lingyu_XiShuxing_Frame_UnifiedPosition = Lingyu_XiShuxing_Frame:GetProperty("UnifiedPosition")
	
	g_Attr_Before_Text[1] = Lingyu_XiShuxing_BeforeAttr1
	g_Attr_Before_Text[2] = Lingyu_XiShuxing_BeforeAttr2
	g_Attr_Before_Text[3] = Lingyu_XiShuxing_BeforeAttr3
	
	g_Attr_After_Text[1] = Lingyu_XiShuxing_AfterAttr1
	g_Attr_After_Text[2] = Lingyu_XiShuxing_AfterAttr2
	g_Attr_After_Text[3] = Lingyu_XiShuxing_AfterAttr3
end

function Lingyu_XiShuxing_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 88880801 then
		if not this:IsVisible() then
			Lingyu_XiShuxing_CleanUp()
			this:Show()
			Lingyu_XiShuxing_Update()
			Lingyu_XiShuxing_BeginCareObj(Get_XParam_INT(0))
		end
		return
	end
	if event == "UI_COMMAND" and tonumber(arg0) == 310918488 then
		if this:IsVisible() then
			g_LingYu_Author = Get_XParam_STR(0)
			Lingyu_XiShuxing_Update()
		end
		return
	end
	if (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible() ) then
		Lingyu_XiShuxing_OnBagItemRClicked(tonumber(arg1))
	end
	
	
	if event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() then
		Lingyu_XiShuxing_ItemCheck()
		Lingyu_XiShuxing_Update()
		return
	end
	
	if event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		Lingyu_XiShuxing_Frame_On_ResetPos()
		return
	end
	
	if event == "HIDE_ON_SCENE_TRANSED" and this:IsVisible() then
		this:Hide()
		return
	end
	
	if event == "UNIT_MONEY" or event == "MONEYJZ_CHANGE" then
		if this:IsVisible() then
			Lingyu_XiShuxing_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
			Lingyu_XiShuxing_SelfMoney:SetProperty("MoneyNumber", Player:GetData("MONEY"))
		end
		return
	end
	
	if event == "BAG_ITEM_DRAGDROP_TO_UI" and this:IsVisible() then
		if tonumber(arg0) == 36 then
			Lingyu_XiShuxing_OnItemDragedDropFromBag(tonumber(arg1), 0)
		end
		
		if tonumber(arg0) == 37 then		
			Lingyu_XiShuxing_OnItemDragedDropFromBag(tonumber(arg1), 1)
		end
		return
	end
end

function Lingyu_XiShuxing_ItemCheck()
	if g_LingYu_BagIndex ~= -1 then
		local need_remove = 0
		if LuaFnIsBagItemLingYu(g_LingYu_BagIndex) ~= 1 then
			need_remove = 1
		end

		--thêm khóa
		if PlayerPackage:IsLock(g_LingYu_BagIndex) == 1 then
			need_remove = 1
		end
		
		if need_remove == 1 then
			LifeAbility:Lock_Packet_Item(g_LingYu_BagIndex, 0)
			g_LingYu_BagIndex = -1
		end
	end
	
	if g_Item_BagIndex ~= -1 then
		local need_remove = 0
		if g_LingYu_BagIndex == -1 then
			need_remove = 1
		end
		
		--thêm khóa
		if PlayerPackage:IsLock(g_Item_BagIndex) == 1 then
			need_remove = 1
		end
		
		if g_LingYu_BagIndex ~= -1 then
			local iQual = LuaFnGetBagLingYuData(g_LingYu_BagIndex, "QUAL")
			if iQual < 1 or iQual > 4 then
				iQual = 1
			end
			
			local bag_item_index = PlayerPackage:GetItemTableIndex(g_Item_BagIndex)
			
			if bag_item_index == g_ExtraWashItem1 then
				if iQual ~= 3 then
					need_remove = 1
				end
			elseif bag_item_index == g_ExtraWashItem2 then
				if iQual ~= 4 then
					need_remove = 1
				end
			else
				if bag_item_index ~= g_NeedItemTableIndex[iQual] then
					need_remove = 1
				end
			end
		end
		
		if need_remove == 1 then
			LifeAbility:Lock_Packet_Item(g_Item_BagIndex, 0)
			g_Item_BagIndex = -1
		end
	end
end

function LuaFnGetBagLingYuData(nBagIndex, nDataName, nDataIndex, nCustomAuthor)
	local nAuthor = g_LingYu_Author
	if nCustomAuthor and string.find(nCustomAuthor, "&LY") then
		nAuthor = nCustomAuthor
	end
	if nDataName == "QUAL" then
		local nItemID = PlayerPackage:GetItemTableIndex(nBagIndex)
		return math.ceil((nItemID - 10156999) / 36)
	end
	local nAttrType1, nAttrValue1, nAttrScale1, nAttrScaleValue1, nAttrType2, nAttrValue2, nAttrScale2, nAttrScaleValue2, nAttrType3, nAttrValue3, nAttrScale3, nAttrScaleValue3, nAttrSort1, nAttrSort2, nAttrSort3 = 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	if nAuthor then
		nAttrType1, nAttrValue1, nAttrScale1, nAttrScaleValue1, nAttrType2, nAttrValue2, nAttrScale2, nAttrScaleValue2, nAttrType3, nAttrValue3, nAttrScale3, nAttrScaleValue3, nAttrSort1, nAttrSort2, nAttrSort3  = LuaFnParseLingYuAttrData(nAuthor)
	end
	if nDataName == "EX_COUNT" then
		local nExCount = 0
		local function nCheckExFunc(nAttrType, nAttrValue)
			if nAttrType and nAttrValue and nAttrType > 0 and nAttrValue > 0 then
				return 1
			end
			return 0
		end
		nExCount = nExCount + nCheckExFunc(nAttrType1, nAttrValue1)
		nExCount = nExCount + nCheckExFunc(nAttrType2, nAttrValue2)
		nExCount = nExCount + nCheckExFunc(nAttrType3, nAttrValue3)
		return nExCount
	end
	if nDataName == "FIXRATE" then
		local nFixRateList = {nAttrScale1, nAttrScale2, nAttrScale3}
		if nFixRateList[nDataIndex] then
			return nFixRateList[nDataIndex]
		end
		return 0
	end
	if nDataName == "NEWFIXRATE" then
		local function LuaFnParseNewFixRateData(attrData)
			local _, _, nAttrScale1, nAttrScale2, nAttrScale3 = string.find(attrData, "&SX(%w%w)(%w%w)(%w%w)")
			if nAttrScale1 and nAttrScale2 and nAttrScale3 then
				local function LuaFnBase32To10(str)
					str = string.upper(str)
		    		local digits = "0123456789ABCDEFGHIJKLMNOPQRSTUV"
		    		local num = 0
		    		local weight = 1
		    		for i = string.len(str), 1, -1 do
		    			local digit = string.find(digits, string.sub(str, i, i), 1, true)
		    			if digit then
		    				num = num + (digit - 1) * weight
		    				weight = weight * 32
		    			else
		    				return 0
		    			end
		    		end
		    		return num
		    	end
		    	nAttrScale1 = LuaFnBase32To10(nAttrScale1)
		    	nAttrScale2 = LuaFnBase32To10(nAttrScale2)
		    	nAttrScale3 = LuaFnBase32To10(nAttrScale3)
		    end
		    return nAttrScale1, nAttrScale2, nAttrScale3
		end
		local nAttrScale1, nAttrScale2, nAttrScale3 = LuaFnParseNewFixRateData(nAuthor)
		local nFixRateList = {nAttrScale1, nAttrScale2, nAttrScale3}
		local nFixRateSort = {nAttrSort1, nAttrSort2, nAttrSort3}
		if nFixRateSort[nDataIndex] and nFixRateList[nFixRateSort[nDataIndex]] then
			return nFixRateList[nFixRateSort[nDataIndex]]
		end
		return 0
	end
end

function LuaFnGetBagItemLingYuExAttrDesc(nBagIndex, nIndex, nFixRate)
	local nAttrType1, nAttrValue1, nAttrScale1, nAttrScaleValue1, nAttrType2, nAttrValue2, nAttrScale2, nAttrScaleValue2, nAttrType3, nAttrValue3, nAttrScale3, nAttrScaleValue3 = 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	if g_LingYu_Author then
		nAttrType1, nAttrValue1, nAttrScale1, nAttrScaleValue1, nAttrType2, nAttrValue2, nAttrScale2, nAttrScaleValue2, nAttrType3, nAttrValue3, nAttrScale3, nAttrScaleValue3 = LuaFnParseLingYuAttrData(g_LingYu_Author)
	end
	local nAttrTypeList = {nAttrType1, nAttrType2, nAttrType3}
	local nAttrValueList = {nAttrValue1, nAttrValue2, nAttrValue3}
	if nAttrTypeList[nIndex] and nAttrTypeList[nIndex] >= 1 and nAttrTypeList[nIndex] <= 30 then
		local nAttrName = {"Huyªt Thßþng HÕn","Khí hÕn mÑc cao nh¤t","Bång Công ðánh","Kháng Bång","Xem nh© Kháng Bång","Hoä Công ðánh","Kháng Höa","Xem nh© Kháng Höa","Huy«n Công ðánh","Kháng Huy«n","Xem nh© Kháng Huy«n","Ðµc Công ðánh","Kháng Ðµc","Xem nh© Kháng Ðµc","NgoÕi công công kích","NgoÕi công phòng ngñ","Nµi công công kích","Nµi công phòng ngñ","Chính xác","Thi¬m T¸","Hi¬u ý","Lñc lßþng","Nµi Lñc","Th¬ lñc","Ð¸nh lñc","Thân pháp","Hi¬u ý phòng ngñ","T¤t cä thuµc tính","TÕo thành thß½ng t±n gia tång","Ðã b¸ thß½ng t±n r½i ch§m lÕi"}
		if nFixRate and nFixRate > 0 then
    		return string.format("#cffcc00%s +%d #c00ffff+%d%%", nAttrName[nAttrTypeList[nIndex]], nAttrValueList[nIndex], nFixRate)
    	else
    		return string.format("#cffcc00%s +%d #c00ffff+0%%", nAttrName[nAttrTypeList[nIndex]], nAttrValueList[nIndex])
    	end
	end
	return ""
end

function LuaFnIsBagItemLingYu(nBagIndex)
	local nItemID = PlayerPackage:GetItemTableIndex(nBagIndex)
	if nItemID >= 10157000 and nItemID <= 10157143 then
		return 1
	end
	return 0
end

function Lingyu_XiShuxing_Update()
	
	Lingyu_XiShuxing_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
	Lingyu_XiShuxing_SelfMoney:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	
	for i = 1, 3 do
		g_Attr_Before_Text[i]:SetText("")
		g_Attr_After_Text[i]:SetText("")
	end
	
	Lingyu_XiShuxing_Item:SetActionItem(-1)
	Lingyu_XiShuxing_Need_Item:SetActionItem(-1)
	Lingyu_XiShuxing_DemandMoney:SetProperty("MoneyNumber", "0")

	if g_LingYu_BagIndex ~= -1 then		
		LifeAbility:Lock_Packet_Item(g_LingYu_BagIndex, 1)
		local theAction = EnumAction(g_LingYu_BagIndex, "packageitem")
		Lingyu_XiShuxing_Item:SetActionItem(theAction:GetID())
		
		local lyQual = LuaFnGetBagLingYuData(g_LingYu_BagIndex, "QUAL")
		
		local need_money = g_Need_Mondy[1]
		if g_Need_Mondy[lyQual] ~= nil then
			need_money = g_Need_Mondy[lyQual]
		end
		Lingyu_XiShuxing_DemandMoney:SetProperty("MoneyNumber", tostring(need_money))
		
		local ex_count = LuaFnGetBagLingYuData(g_LingYu_BagIndex, "EX_COUNT")
		
		for i = 1, 3 do
			if i > ex_count then
				break
			end
			
			local before_rate = LuaFnGetBagLingYuData(g_LingYu_BagIndex, "FIXRATE", i)
			local after_rate = LuaFnGetBagLingYuData(g_LingYu_BagIndex, "NEWFIXRATE", i)

			local before_attr_str = LuaFnGetBagItemLingYuExAttrDesc(g_LingYu_BagIndex, i, before_rate)
			g_Attr_Before_Text[i]:SetText(before_attr_str)
			
			if after_rate ~= 0 then
				local after_attr_str = LuaFnGetBagItemLingYuExAttrDesc(g_LingYu_BagIndex, i, after_rate)
				g_Attr_After_Text[i]:SetText(after_attr_str)
			end			
		end
		
		if g_Item_BagIndex ~= -1 then
			LifeAbility:Lock_Packet_Item(g_Item_BagIndex, 1)
			local theAction = EnumAction(g_Item_BagIndex, "packageitem")
			Lingyu_XiShuxing_Need_Item:SetActionItem(theAction:GetID())
		end
	end	
end

function Lingyu_XiShuxing_CloseClicked()
	this:Hide()
end

--theo tay nãi tha túm ðªn UI
function Lingyu_XiShuxing_OnItemDragedDropFromBag(iBagIndex, flag)
	
	--kéo dài t¾i linh ng÷c khuông
	if flag == 0 then
		if LuaFnIsBagItemLingYu(iBagIndex) ~= 1 then
			PushDebugMessage("#{SZXT_221216_105}")
			return
		end

		--thêm khóa
		if PlayerPackage:IsLock(iBagIndex) == 1 then
			PushDebugMessage("#{Item_Locked}")
			return
		end
		
		if g_LingYu_BagIndex ~= -1 then
			LifeAbility:Lock_Packet_Item(g_LingYu_BagIndex, 0)
		end
		g_LingYu_BagIndex = iBagIndex
		
		--nªu ti¬n luy®n tài li®u không phù hþp, thanh Không
		if g_Item_BagIndex ~= -1 then
			local iQual = LuaFnGetBagLingYuData(g_LingYu_BagIndex, "QUAL")
			if iQual < 1 or iQual > 4 then
				iQual = 1
			end
			
			local bag_item_index = PlayerPackage:GetItemTableIndex(g_Item_BagIndex)
			if bag_item_index == g_ExtraWashItem1 then
				if iQual ~= 3 then
					LifeAbility:Lock_Packet_Item(g_Item_BagIndex, 0)
					g_Item_BagIndex = -1
				end
			elseif bag_item_index == g_ExtraWashItem2 then
				if iQual ~= 4 then
					LifeAbility:Lock_Packet_Item(g_Item_BagIndex, 0)
					g_Item_BagIndex = -1
				end
			else
				if bag_item_index ~= g_NeedItemTableIndex[iQual] then
					LifeAbility:Lock_Packet_Item(g_Item_BagIndex, 0)
					g_Item_BagIndex = -1
				end
			end
		end
		g_LingYu_Author = SuperTooltips:GetAuthorInfo()
		Lingyu_XiShuxing_Update()
	end
	
	--kéo dài t¾i tài li®u khuông
	if flag == 1 then
		if g_LingYu_BagIndex == -1 then
			PushDebugMessage("#{SZXT_221216_140}")
			return
		end
		
		local iQual = LuaFnGetBagLingYuData(g_LingYu_BagIndex, "QUAL")
		if iQual < 1 or iQual > 4 then
			iQual = 1
		end
		
		local bag_item_index = PlayerPackage:GetItemTableIndex(iBagIndex)
		
		if bag_item_index == g_ExtraWashItem1 then
			if iQual ~= 3 then
				PushDebugMessage("#{SZXT_221216_142}")
				return
			end
		elseif bag_item_index == g_ExtraWashItem2 then
			if iQual ~= 4 then
				PushDebugMessage("#{SZXT_221216_141}")
				return
			end
		else
			if bag_item_index ~= g_NeedItemTableIndex[iQual] then
				local need_item_name = LuaFnGetItemName(g_NeedItemTableIndex[iQual])
				local strTemp = string.format("#HXin ð¬ vào%s.", need_item_name)
				PushDebugMessage(strTemp)
				return
			end
		end

		--thêm khóa
		if PlayerPackage:IsLock(iBagIndex) == 1 then
			PushDebugMessage("#{Item_Locked}")
			return
		end
		
		if g_Item_BagIndex ~= -1 then
			LifeAbility:Lock_Packet_Item(g_Item_BagIndex, 0)
		end
		g_Item_BagIndex = iBagIndex
		Lingyu_XiShuxing_Update()
	end
	
end

function Lingyu_XiShuxing_OnBagItemRClicked(iBagIndex)
	if LuaFnIsBagItemLingYu(iBagIndex) == 1 then
		Lingyu_XiShuxing_OnItemDragedDropFromBag(iBagIndex, 0)
		return
	end
	
	if g_LingYu_BagIndex == -1 then
		PushDebugMessage("#{SZXT_221216_105}")
	else
		Lingyu_XiShuxing_OnItemDragedDropFromBag(iBagIndex, 1)	
	end	
end

function Lingyu_XiShuxing_LingYu_OnRBClicked()
	if g_LingYu_BagIndex ~= -1 then
		LifeAbility:Lock_Packet_Item(g_LingYu_BagIndex, 0)
		g_LingYu_BagIndex = -1
		if g_Item_BagIndex ~= -1 then
			LifeAbility:Lock_Packet_Item(g_Item_BagIndex, 0)
			g_Item_BagIndex = -1
		end
		Lingyu_XiShuxing_Update()
	end	
end

function Lingyu_XiShuxing_Need_Item_OnRBClicked()
	if g_Item_BagIndex ~= -1 then
		LifeAbility:Lock_Packet_Item(g_Item_BagIndex, 0)
		g_Item_BagIndex = -1
		Lingyu_XiShuxing_Update()
	end
end

function Lingyu_XiShuxing_CleanUp()
	g_LingYu_Author = ""
	for i = 1, 3 do
		g_Attr_Before_Text[i]:SetText("")
		g_Attr_After_Text[i]:SetText("")
	end

	Lingyu_XiShuxing_DemandMoney:SetProperty("MoneyNumber", "0")
	Lingyu_XiShuxing_SelfJiaozi:SetProperty("MoneyNumber", "0")
	Lingyu_XiShuxing_SelfMoney:SetProperty("MoneyNumber", "0")
	
	Lingyu_XiShuxing_Item:SetActionItem(-1)
	if g_LingYu_BagIndex ~= -1 then	
		LifeAbility:Lock_Packet_Item(g_LingYu_BagIndex, 0)
		g_LingYu_BagIndex = -1
	end
	
	Lingyu_XiShuxing_Need_Item:SetActionItem(-1)
	if g_Item_BagIndex ~= -1 then	
		LifeAbility:Lock_Packet_Item(g_Item_BagIndex, 0)
		g_Item_BagIndex = -1
	end

end

function Lingyu_XiShuxing_OnHidden()
	Lingyu_XiShuxing_CleanUp()
	m_ObjServerId = -1
end

function Lingyu_XiShuxing_OK_Clicked()
	
	local my_level = Player:GetData("LEVEL")
	if my_level < 85 then
		PushDebugMessage("#{SZXT_221216_114}")
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID(888808)
		Set_XSCRIPT_Function_Name("LingWu_Operation")
		Set_XSCRIPT_Parameter(0, 3)
		Set_XSCRIPT_Parameter(1, g_LingYu_BagIndex)
		Set_XSCRIPT_Parameter(2, g_Item_BagIndex)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

function Lingyu_XiShuxing_Switch()
	local my_level = Player:GetData("LEVEL")
	if my_level < 85 then
		PushDebugMessage("#{SZXT_221216_133}")
		return
	end
	g_LingYu_Author = ""
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID(888808)
		Set_XSCRIPT_Function_Name("LingWu_Operation")
		Set_XSCRIPT_Parameter(0, 4)
		Set_XSCRIPT_Parameter(1, g_LingYu_BagIndex)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

function Lingyu_XiShuxing_HelpClicked()

end
--Care Obj
function Lingyu_XiShuxing_BeginCareObj(obj_id)	
	m_ObjServerId = obj_id
	local npc_id = DataPool:GetNPCIDByServerID(obj_id)
	this:CareObject(npc_id, 1)
end

function Lingyu_XiShuxing_Frame_On_ResetPos()
	if g_Lingyu_XiShuxing_Frame_UnifiedPosition ~= nil then
		Lingyu_XiShuxing_Frame:SetProperty("UnifiedPosition", g_Lingyu_XiShuxing_Frame_UnifiedPosition)
	end
end
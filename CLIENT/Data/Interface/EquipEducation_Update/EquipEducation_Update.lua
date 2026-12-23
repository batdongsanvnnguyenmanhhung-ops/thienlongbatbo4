if TLBB_JT_TAB == nil then
TLBB_JT_TAB = {
	["A"] = { "B\229ng c\244ng", { 21, 29, 43, 53, 71, 96, 129, 177, 238 } },
	["B"] = { "H\246a c\244ng", { 21, 29, 43, 53, 71, 96, 129, 177, 238 } },
	["C"] = { "Huy\171n c\244ng", { 21, 29, 43, 53, 71, 96, 129, 177, 238 } },
	["D"] = { "\208\181c c\244ng", { 21, 29, 43, 53, 71, 96, 129, 177, 238 } },
	["E"] = { "Gi\190i h\213n kh\237", { 694, 945, 1385, 1702, 2268, 3087, 4096, 5670, 6237 } },
	["F"] = { "Ngo\213i c\244ng", { 238, 324, 475, 584, 778, 1059, 1416, 1945, 2140 } },
	["G"] = { "N\181i c\244ng", { 238, 324, 475, 584, 778, 1059, 1416, 1945, 2140 } },
	["H"] = { "Ch\237nh x\225c", { 132, 180, 264, 325, 433, 589, 781, 1082, 1190 } },
	["I"] = { "Ch\237 m\213ng", { 2, 2, 3, 4, 5, 6, 8, 11, 13 } },
	["J"] = { "Th\226n ph\225p", { 6, 9, 13, 16, 21, 29, 39, 54, 60 } },
	["K"] = { "Th\172 l\241c", { 12, 16, 24, 30, 40, 55, 73, 101, 111 } },
	["L"] = { "Gi\190i h\213n sinh l\241c", { 1647, 1812, 2471, 3624, 4776, 5930, 8071, 10706, 13341 } },
	["M"] = { "Ngo\213i th\252", { 237, 322, 473, 581, 774, 1054, 1409, 1936, 2130 } },
	["N"] = { "N\181i th\252", { 237, 322, 473, 581, 774, 1054, 1409, 1936, 2130 } },
	["O"] = { "Tr\237 l\241c", { 12, 16, 24, 30, 40, 55, 73, 101, 111 } },
	["P"] = { "C\223\182ng l\241c", { 12, 16, 24, 30, 40, 55, 73, 101, 111 } },
	["Q"] = { "N\181i l\241c", { 12, 16, 24, 30, 40, 55, 73, 101, 111 } },
	["R"] = { "N\233 tr\225nh", { 44, 60, 88, 108, 144, 196, 260, 360, 396 } },
	["S"] = { "Kh\225ng ch\237 m\213ng", { 2, 2, 3, 4, 5, 6, 8, 11, 13 } },
	["T"] = { "T\164t c\228 thu\181c t\237nh", { 2, 3, 4, 5, 7, 10, 13, 18, 20 } },
}
end
if TLBB_JT_Calc == nil then
-- 02/12/2026: Tinh Thong tu chuoi creator "&T" (giong may chu HumanAttr::jingtong_get_int_attr)
function TLBB_JT_Parse(creator)
	if type(creator) ~= "string" then return nil end
	local _, _, k1, k2, k3, l1, l2, l3 = string.find(creator, "&T(%u)(%u)(%u)(%x%x)(%x%x)(%x%x)")
	if k1 == nil then return nil end
	return { k1, k2, k3 }, { tonumber(l1, 16) or 0, tonumber(l2, 16) or 0, tonumber(l3, 16) or 0 }
end
function TLBB_JT_Qual(q)
	q = tonumber(q) or 1
	if q > 100 then q = 9 elseif q > 10 then q = math.floor(q / 10) end
	if q < 1 then q = 1 end
	if q > 9 then q = 9 end
	return q
end
-- name, level, base, percent, value cua dong i (0..2)
function TLBB_JT_Calc(creator, qual, i)
	local ks, ls = TLBB_JT_Parse(creator)
	if ks == nil then return nil end
	local k = ks[i + 1]
	local t = TLBB_JT_TAB[k]
	if t == nil then return nil end
	local lv = ls[i + 1]
	local base = t[2][TLBB_JT_Qual(qual)] or 0
	return t[1], lv, base, lv, math.floor(base * lv / 100)
end
function TLBB_JT_IsWuju(creator)
	local ks = TLBB_JT_Parse(creator)
	if ks == nil then return 0 end
	for j = 1, 3 do
		if string.find("ABCDEFJ", ks[j], 1, 1) then return 1 end
	end
	return 0
end
function TLBB_JT_GetProp(bag, i)
	local a, b, c, d, e = PlayerPackage:GetEquipAttaProperty(bag, i)
	if a ~= nil and a ~= "" and b ~= nil then return a, b, c, d, e end
	local creator = PlayerPackage:GetAuthorInfoCreator(bag)
	local qual = PlayerPackage:LuaFnGetBagEquipQual(bag)
	local n, lv, base, pc, val = TLBB_JT_Calc(creator, qual, i)
	if n == nil then return a, b, c, d, e end
	return n, lv, base, pc, val
end
end

--×°±¸´ãÁ¶Éý¼¶
--build 2019-7-20 11:37:34 åÐÒ£×Ó
local MAX_OBJ_DISTANCE = 3.0
local g_CaredNpc = -1
local g_EquipEducation_Update_Item = -1
local g_EquipEducation_Update_DemandMoney = 0
local g_EquipEducation_Update_GRID_SKIP = 96


local g_EquipEducation_Update_Frame_UnifiedPosition;
local g_EquipEducation_Update_binditem = 20700055
local g_EUAttr_list = {};
local g_Select_Property = -1;
local nCostNum = {1,1,1,1,1,1,1,1,1,6,6,6,6,6,6,6,6,6,6,12,12,12,12,12,12,12,12,12,12,14,14,14,14,14,14,14,14,14,14,16,16,16,16,16,16,16,16,16,16,18,18,18,18,18,18,18,18,18,18,20,20,20,20,20,20,20,20,20,20,22,22,22,22,22,22,22,22,22,22,24,24,24,24,24,24,24,24,24,24,25,25,25,25,25,25,25,25,25,25,25}


local g_IsExtra_ItemPos = -1	--?????????
local g_EquipEducation_Transfer_Confirm = -1;
local g_EquipEducation_Transfer_ExConfirm = -1;
local g_ItemX = 20700055;
local g_ItemA = 20700057;
local g_ItemB = 20700059;
local g_ItemC = 20700061;

local g_EquipData = ""
local g_EquipQual = 0

local g_ItemUnBindA = 20700056;
local g_ItemUnBindB = 20700058;
local g_ItemUnBindC = 20700060;

--=========================================================
-- ×¢²á´°¿Ú¹ØÐÄµÄËùÓÐÊÂ¼þ
--=========================================================
function EquipEducation_Update_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("SHOUGONG_ATTALEVELUP")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	this:RegisterEvent("UNIT_MONEY",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)	
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("EQUIP_UPDATE_SENDMSG")
end

--=========================================================
-- ÔØÈë³õÊ¼»¯
--=========================================================
function EquipEducation_Update_OnLoad()
	g_EquipEducation_Update_Item = -1
	g_IsExtra_ItemPos = 1
	g_EquipEducation_Update_DemandMoney = 0
	-- Ê¼Ö ¿ÉÒÔµã»÷ OK °´Å¥, ÎªÁË·½±ãÌáÊ¾Íæ¼ÒÐÅÏ¢
	EquipEducation_Update_OK:Enable()
	EquipEducation_Update_OK1:Enable()
	g_EquipEducation_Update_Frame_UnifiedPosition=EquipEducation_Update_Frame:GetProperty("UnifiedPosition");
	g_EUAttr_list[1] = EquipEducation_Update_AttrFirst
	g_EUAttr_list[2] = EquipEducation_Update_AttrSecond
	g_EUAttr_list[3] = EquipEducation_Update_AttrThird
end

--=========================================================
-- ÊÂ¼þ´¦Àí
--=========================================================
function EquipEducation_Update_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 20130528) then
		local xx = Get_XParam_INT(0)
		g_CaredNpc = DataPool:GetNPCIDByServerID(xx)
		if g_CaredNpc == -1 then
			PushDebugMessage("Dæ li®u máy chü có v¤n ð«")
			return
		end
		BeginCareObject_EquipEducation_Update()
		EquipEducation_Update_Clear()
		EquipEducation_Update_UpdateBasic()
		EquipEducation_Update_Hide_Extra()
		this:Show()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 20130728 and this:IsVisible() ) then
		g_EquipData = Get_XParam_STR(0)
		local bagIndex = Get_XParam_INT(0)
		EquipEducation_Update_Update(bagIndex,0)
		EquipEducation_Update_UpdateBasic()
		EquipEducation_Update_SetExtraAfterSuccess()
		--EquipEducation_Update_Select_Click(g_Select_Property)
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if (tonumber(arg0) ~= g_CaredNpc) then
			return
		end
		if ((arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE) or arg1=="destroy") then
			EquipEducation_Update_Close()
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if arg1 == nil then
			return
		end
		local itemID = PlayerPackage:GetItemTableIndex(tonumber(arg1));
		if itemID < 19999999 and itemID > 10000000 then
			--Îª×°±¸
			g_EquipData = SuperTooltips:GetAuthorInfo();
			g_EquipQual = tonumber(SuperTooltips:GetEquipQual())
			EquipEducation_Update_Update(tonumber(arg1),1)
			EquipEducation_Update_UpdateBasic()
			return
		end
		if itemID < 50000000 and itemID > 20000000 then
			--Îª²ÄÁÏ
			EquipEducation_Update_Update_Extra(tonumber(arg1))
			EquipEducation_Update_UpdateBasic()
			return
		end
	elseif (event == "UNIT_MONEY" or event =="MONEYJZ_CHANGE") then
		EquipEducation_Update_UpdateBasic()
	elseif (event == "RESUME_ENCHASE_GEM_EX" and this:IsVisible()) then
		if( tonumber(arg0) == 133 ) then
			EquipEducation_Update_Clear()
			EquipEducation_Update_UpdateBasic()
		elseif ( tonumber(arg0) == 134 ) then
			EquipEducation_Update_Clean_Extra()
		end		
	elseif (event == "ADJEST_UI_POS" ) then
		EquipEducation_Update_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		EquipEducation_Update_Frame_On_ResetPos()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 1000000049 ) then		
		if(tonumber(arg1) == 0) then
			g_EquipEducation_Transfer_Confirm = 1
		elseif(tonumber(arg2) == 1) then
			g_EquipEducation_Transfer_ExConfirm = 1
		end
	end
end

--=========================================================
-- ¸üÐÂ»ù±¾ÏÔÊ¾ÐÅÏ¢
-- ÔÚ âÀï¼ÆËã½ðÇ®²¢ÏÔÊ¾
--=========================================================
function EquipEducation_Update_UpdateBasic()
	EquipEducation_Update_HaveGoldNum:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	EquipEducation_Update_HaveNum:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
end

--=========================================================
-- ÖØÖÃ½çÃæ
--=========================================================
function EquipEducation_Update_Clear()
	if g_EquipEducation_Update_Item ~= -1 then
		EquipEducation_Update_InputIcon:SetActionItem(-1)
		LifeAbility:Lock_Packet_Item(g_EquipEducation_Update_Item, 0)
		g_EquipEducation_Update_Item = -1
	end

	g_EquipEducation_Update_DemandMoney = 0
	g_Select_Property = -1
	for i = 0, 2 do
		g_EUAttr_list[i+1]:SetText("")
		g_EUAttr_list[i+1]:SetCheck(0)
		g_EUAttr_list[i+1]:SetProperty("Disabled", "True");
		--g_ETAfter_Attr[i+1]:SetText(szStr)
	end
	EquipEducation_Update_OK:SetProperty("Disabled", "True");
	EquipEducation_Update_OK1:SetProperty("Disabled", "True");
	EquipEducation_Update_NeedItem:SetText("")
	EquipEducation_Update_Pro:SetText("#{ZBSX_130625_24}")
	EquipEducation_Update_ExtraText:SetText("")
	EquipEducation_Update_Clean_Extra()
	g_EquipEducation_Transfer_Confirm = -1
	g_EquipEducation_Transfer_ExConfirm = -1
end

--=========================================================
-- ¸üÐÂ½çÃæ
--=========================================================
function EquipEducation_Update_Update(itemIndex,updateExtra)
	local index = tonumber(itemIndex)
	local theAction = EnumAction(index, "packageitem")

	if theAction:GetID() ~= 0 then
		-- Èç¹û¿ ¸ñÄÚÒÑ¾­ÓÐ¶ÔÓ¦ÎïÆ·ÁË, Ìæ»»Ö®
		if g_EquipEducation_Update_Item ~= -1 and index ~= g_EquipEducation_Update_Item then
			EquipEducation_Update_Clear()
		end

		EquipEducation_Update_InputIcon:SetActionItem(theAction:GetID())
		LifeAbility:Lock_Packet_Item(index, 1)
		g_EquipEducation_Update_Item = index
		EquipEducation_Update_OK:SetProperty("Disabled", "False");
		EquipEducation_Update_OK1:SetProperty("Disabled", "False");
		for i = 0, 2 do
			g_EUAttr_list[i+1]:SetProperty("Disabled", "False");
			local pName, pLevel, pBValue, pPercent, pRValue = TLBB_JT_GetProp(g_EquipEducation_Update_Item,i)
			local perStr = "#cfff264("..pLevel.." C¤p) +"..pRValue.."(cµng "..pBValue..", ðã giäi phong "..pPercent.."%)"
			local szStr = "#cfff264"..pName..perStr;
			g_EUAttr_list[i+1]:SetText(szStr)
		end
		if updateExtra > 0 then
			if g_Select_Property < 0 then
				EquipEducation_Update_Select_Click(1)
			else
				EquipEducation_Update_Select_Click(g_Select_Property)
			end
		end
		-- Éè¶¨ OK Îª×ÜÊÇ¿ÉÒÔµã»÷,  âÑù·½±ã¼ìÑé
		-- ÅÐ¶ÏÎïÆ·ÊÇ·ñÂú×ãÒªÇóÀ´Éè¶¨¹¦ÄÜbutton
		-- EquipEducation_Update_Check_AllItem()
	else
		EquipEducation_Update_Clear()
	end
end

function EquipEducation_Update_SetExtraAfterSuccess()

	if( g_EquipEducation_Update_Item < 0 or g_Select_Property < 0) then
		return
	end
	
	local nLevel, nCost,nSuccPer, nItemX, nItemA, nItemB, nIteamC = Lua_GetEquipLevelUpInfo(g_EquipEducation_Update_Item,g_Select_Property);
	if(nLevel >= 0 ) then
		EquipEducation_Update_WantNum:SetProperty("MoneyNumber", tostring(nCost))
		local str = string.format("#G%s#cfff263cái #G%s#cfff263, mµt ki®n thång ð¥y c¥n #G%s#cfff263cái #G%s#cfff263", nItemX,PlayerPackage:GetItemName(g_ItemX),Lua_Get_CostNum(g_EquipEducation_Update_Item,g_Select_Property),PlayerPackage:GetItemName(g_ItemX))
		EquipEducation_Update_NeedItem:SetText(str)
		local SuccPerStr = string.format("%d",nSuccPer/100);	
		if(nLevel >= 100) then
			EquipEducation_Update_Pro:SetText("#{ZBSX_130625_25}")
			EquipEducation_Update_OK:Disable()
			EquipEducation_Update_OK1:Disable()
			EquipEducation_Update_Clean_Extra()
			EquipEducation_Update_Hide_Extra()
			return
		end
		if(nIteamC ~= nil and nIteamC > 0  ) then
			--PushDebugMessage("!!!!!!!!!!!!!")
			local Str = string.format("#cfff263ð¬ vào #G%s#cfff263cái #G%s#r#cfff263có th¬ xác xu¤t thành công tång lên t¾i #G100%#cfff263:", nIteamC, PlayerPackage:GetItemName(g_ItemC))
			EquipEducation_Update_ExtraText:SetText(Str)
			if(nSuccPer < 10000) then
				EquipEducation_Update_AfterSuccess(nIteamC,g_ItemC, g_ItemUnBindC)
			end
		elseif(nItemB > 0 ) then
			local Str = string.format("#cfff263ð¬ vào #G%s#cfff263cái #G%s#r#cfff263có th¬ xác xu¤t thành công tång lên t¾i #G100%#cfff263:", nItemB, PlayerPackage:GetItemName(g_ItemB))
			EquipEducation_Update_ExtraText:SetText(Str)
			if(nSuccPer < 10000) then
				EquipEducation_Update_AfterSuccess(nItemB,g_ItemB, g_ItemUnBindB)
			end
		elseif(nItemA > 0 ) then
			local Str = string.format("#cfff263ð¬ vào #G%s#cfff263cái #G%s#r#cfff263có th¬ xác xu¤t thành công tång lên t¾i #G100%#cfff263:", nItemA, PlayerPackage:GetItemName(g_ItemA))
			EquipEducation_Update_ExtraText:SetText(Str)
			if(nSuccPer < 10000) then
				EquipEducation_Update_AfterSuccess(nItemA,g_ItemA, g_ItemUnBindA)
			end
		else
			EquipEducation_Update_Clean_Extra()
		end	
	end
end
--=========================================================
-- È¡³ö´°¿ÚÄÚ·ÅÈëµÄÎïÆ·
--=========================================================
function EquipEducation_Update_Resume_Equip()
	if this:IsVisible() then
		if g_EquipEducation_Update_Item ~= -1 then
			LifeAbility:Lock_Packet_Item(g_EquipEducation_Update_Item, 0)
			EquipEducation_Update_InputIcon:SetActionItem(-1)
			g_EquipEducation_Update_Item = -1
		end
	end


end



local EB_FREE_BIND = 0;				-- ?????
local EB_BINDED = 1;				-- ????
local EB_GETUP_BIND =2			-- ????
local EB_EQUIP_BIND =3			-- ????
--=========================================================
-- È·¶¨Ö´ÐÐ¹¦ÄÜ
--=========================================================
function EquipEducation_Update_OK_Clicked()
	if g_EquipEducation_Update_Item < 0 then
		return
	end
	if g_EquipEducation_Transfer_Confirm == 1 and g_IsExtra_ItemPos < 0 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("EquipLevelupAtta");
			Set_XSCRIPT_ScriptID(890088);
			Set_XSCRIPT_Parameter(0,g_EquipEducation_Update_Item);
			Set_XSCRIPT_Parameter(1, tonumber(g_Select_Property))
			Set_XSCRIPT_Parameter(2, tonumber(g_IsExtra_ItemPos));	--
			Set_XSCRIPT_ParamCount(3);
		Send_XSCRIPT();
		return
	elseif g_EquipEducation_Transfer_ExConfirm == 1 then
		if g_EquipEducation_Transfer_Confirm == 1 then
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("EquipLevelupAtta");
				Set_XSCRIPT_ScriptID(890088);
				Set_XSCRIPT_Parameter(0,g_EquipEducation_Update_Item);
				Set_XSCRIPT_Parameter(1, tonumber(g_Select_Property))
				Set_XSCRIPT_Parameter(2, tonumber(g_IsExtra_ItemPos));	--
				Set_XSCRIPT_ParamCount(3);
			Send_XSCRIPT();	
			return			
		end
	end
	
	
	if(PlayerPackage:GetItemBindStatusByIndex(g_EquipEducation_Update_Item) == 1 ) then		--????????????
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("EquipLevelupAtta");
			Set_XSCRIPT_ScriptID(890088);
			Set_XSCRIPT_Parameter(0,g_EquipEducation_Update_Item);
			Set_XSCRIPT_Parameter(1, tonumber(g_Select_Property))
			Set_XSCRIPT_Parameter(2, tonumber(g_IsExtra_ItemPos));	--
			Set_XSCRIPT_ParamCount(3);
		Send_XSCRIPT();
		return
	end
	if(g_IsExtra_ItemPos >= 0) then
		if(PlayerPackage:GetItemBindStatusByIndex(g_IsExtra_ItemPos) == 1 ) then
			PushEvent("UI_COMMAND",1000000048,1, PlayerPackage:GetItemTableIndex(g_IsExtra_ItemPos));
			return
		else
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("EquipLevelupAtta");
				Set_XSCRIPT_ScriptID(890088);
				Set_XSCRIPT_Parameter(0,g_EquipEducation_Update_Item);
				Set_XSCRIPT_Parameter(1, tonumber(g_Select_Property))
				Set_XSCRIPT_Parameter(2, tonumber(g_IsExtra_ItemPos));	--
				Set_XSCRIPT_ParamCount(3);
			Send_XSCRIPT();			
		end
	else
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("EquipLevelupAtta");
			Set_XSCRIPT_ScriptID(890088);
			Set_XSCRIPT_Parameter(0,g_EquipEducation_Update_Item);
			Set_XSCRIPT_Parameter(1, tonumber(g_Select_Property))
			Set_XSCRIPT_Parameter(2, tonumber(g_IsExtra_ItemPos));	--
			Set_XSCRIPT_ParamCount(3);
		Send_XSCRIPT();			
	end
end

function EquipEducation_Update_OK_Clicked1()
	if g_EquipEducation_Update_Item < 0 then
		return
	end
	if g_EquipEducation_Transfer_Confirm == 1 and g_IsExtra_ItemPos < 0 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("EquipLevelupAtta2");
			Set_XSCRIPT_ScriptID(890088);
			Set_XSCRIPT_Parameter(0,g_EquipEducation_Update_Item);
			Set_XSCRIPT_Parameter(1, tonumber(g_Select_Property))
			Set_XSCRIPT_Parameter(2, tonumber(g_IsExtra_ItemPos));
			Set_XSCRIPT_Parameter(3, 1);
			Set_XSCRIPT_ParamCount(4);
		Send_XSCRIPT();
		return
	elseif g_EquipEducation_Transfer_ExConfirm == 1 then
		if g_EquipEducation_Transfer_Confirm == 1 then
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("EquipLevelupAtta2");
				Set_XSCRIPT_ScriptID(890088);
				Set_XSCRIPT_Parameter(0,g_EquipEducation_Update_Item);
				Set_XSCRIPT_Parameter(1, tonumber(g_Select_Property))
				Set_XSCRIPT_Parameter(2, tonumber(g_IsExtra_ItemPos));
				Set_XSCRIPT_Parameter(3, 1);
				Set_XSCRIPT_ParamCount(4);
			Send_XSCRIPT();	
			return			
		end
	end
	
	
	if(PlayerPackage:GetItemBindStatusByIndex(g_EquipEducation_Update_Item) == 1 ) then		--????????????
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("EquipLevelupAtta2");
			Set_XSCRIPT_ScriptID(890088);
			Set_XSCRIPT_Parameter(0,g_EquipEducation_Update_Item);
			Set_XSCRIPT_Parameter(1, tonumber(g_Select_Property))
			Set_XSCRIPT_Parameter(2, tonumber(g_IsExtra_ItemPos));
			Set_XSCRIPT_Parameter(3, 1);
			Set_XSCRIPT_ParamCount(4);
		Send_XSCRIPT();
		return
	end
	if(g_IsExtra_ItemPos >= 0) then
		if(PlayerPackage:GetItemBindStatusByIndex(g_IsExtra_ItemPos) == 1 ) then
			PushEvent("UI_COMMAND",1000000048,1, PlayerPackage:GetItemTableIndex(g_IsExtra_ItemPos));
			return
		else
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("EquipLevelupAtta2");
				Set_XSCRIPT_ScriptID(890088);
				Set_XSCRIPT_Parameter(0,g_EquipEducation_Update_Item);
				Set_XSCRIPT_Parameter(1, tonumber(g_Select_Property))
				Set_XSCRIPT_Parameter(2, tonumber(g_IsExtra_ItemPos));
				Set_XSCRIPT_Parameter(3, 1);
				Set_XSCRIPT_ParamCount(3);
			Send_XSCRIPT();			
		end
	else
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("EquipLevelupAtta2");
			Set_XSCRIPT_ScriptID(890088);
			Set_XSCRIPT_Parameter(0,g_EquipEducation_Update_Item);
			Set_XSCRIPT_Parameter(1, tonumber(g_Select_Property))
			Set_XSCRIPT_Parameter(2, tonumber(g_IsExtra_ItemPos));
			Set_XSCRIPT_Parameter(3, 1);
			Set_XSCRIPT_ParamCount(4);
		Send_XSCRIPT();			
	end
end
--=========================================================
-- ¹Ø± ½çÃæ
--=========================================================
function EquipEducation_Update_Closed()
	this:Hide()
	return
end

--=========================================================
-- ½çÃæÒþ²Ø
--=========================================================
function EquipEducation_Update_OnHiden()
	StopCareObject_EquipEducation_Update()
	EquipEducation_Update_Clear()
	return
end

--=========================================================
-- ¿ªÊ¼¹ØÐÄNPC£¬
-- ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨ â¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
-- Èç¹ûÓÐµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓÐµÄ¡°¹ØÐÄ¡±
--=========================================================
function BeginCareObject_EquipEducation_Update()

	this:CareObject(g_CaredNpc, 1, "EquipEducation_Update")
	return
end

--=========================================================
-- Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function StopCareObject_EquipEducation_Update()
	this:CareObject(g_CaredNpc, 0, "EquipEducation_Update")
	g_CaredNpc = -1
	return
end

--=========================================================
-- Íæ¼Ò½ðÇ®±ä»¯
--=========================================================
function EquipEducation_Update_UserMoneyChanged()
	local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	-- ÅÐ¶Ï½ðÇ®¹»²»¹»
	if selfMoney < g_EquipEducation_Update_DemandMoney then
		--EquipEducation_Update_OK:Disable()
		return -1
	end
	return 1
end

function EquipEducation_Update_Frame_On_ResetPos()
  EquipEducation_Update_Frame:SetProperty("UnifiedPosition", g_EquipEducation_Update_Frame_UnifiedPosition);
end

function EquipEducation_Update_Select_Click(num) --??????
	if g_EquipEducation_Update_Item < 0 then
		return 
	end
	
	if(g_Select_Property == num) then
		return
	end
	
	EquipEducation_Update_Hide_Extra()
	EquipEducation_Update_OK:Enable()
	EquipEducation_Update_OK1:Enable()
	g_EUAttr_list[num]:SetCheck(1)		--???????
	g_Select_Property = num;
	local nLevel, nCost,nSuccPer, nItemX, nItemA, nItemB, nIteamC = Lua_GetEquipLevelUpInfo(g_EquipEducation_Update_Item,num);
	local SuccPerStr = string.format("%d",nSuccPer/100);	
	if(nLevel >= 0 ) then
		EquipEducation_Update_WantNum:SetProperty("MoneyNumber", tostring(nCost))
		local str = string.format("#G%s#cfff263cái #G%s#cfff263", nItemX,PlayerPackage:GetItemName(g_ItemX))
		EquipEducation_Update_NeedItem:SetText(str)
		if(nLevel >= 100) then
			EquipEducation_Update_Pro:SetText("#{ZBSX_130625_25}")
			EquipEducation_Update_OK:Disable()
			EquipEducation_Update_OK1:Disable()
			return
		elseif(nSuccPer >= 10000) then
			local Str = "#GXác xu¤t thành công: "..SuccPerStr.."%"
			EquipEducation_Update_Pro:SetText(Str)
		elseif(nSuccPer < 10000) then
			local Str = "#cFF0000xác xu¤t thành công: "..SuccPerStr.."%"
			EquipEducation_Update_Pro:SetText(Str)
			EquipEducation_Update_Show_Extra()
		end	
		
		EquipEducation_Update_SetExtraAfterSuccess()
	end	
end

function EquipEducation_Update_AfterSuccess(nNeedItem,ItemBindindex,ItemUnBindindex)
	if(g_IsExtra_ItemPos > 0)then
		if(PlayerPackage:GetBagItemNum(g_IsExtra_ItemPos) >= nNeedItem and 
		( PlayerPackage:GetItemTableIndex(g_IsExtra_ItemPos) == ItemBindindex or PlayerPackage:GetItemTableIndex(g_IsExtra_ItemPos) == ItemUnBindindex)) then
			EquipEducation_Update_Update_Extra(g_IsExtra_ItemPos)
			EquipEducation_Update_Extra:Show()
			EquipEducation_Update_Frame:SetProperty("AbsoluteSize","w:430 h:540")
		else
			EquipEducation_Update_Show_Extra()
		end
	else
		EquipEducation_Update_Show_Extra()
	end
end
function EquipEducation_Update_Update_Extra(ExtraItem)
	local index = tonumber(ExtraItem)
	local theAction = EnumAction(index, "packageitem")

	if theAction:GetID() ~= 0 then

		-- Èç¹û¿ ¸ñÄÚÒÑ¾­ÓÐ¶ÔÓ¦ÎïÆ·ÁË, Ìæ»»Ö®
		if g_IsExtra_ItemPos ~= -1 and index ~= g_IsExtra_ItemPos then
			EquipEducation_Update_Clean_Extra()
		end
		g_IsExtra_ItemPos = index --??????
		EquipEducation_Update_ExtraIcon:SetActionItem(theAction:GetID())
		LifeAbility:Lock_Packet_Item(index, 1)
		
		local Str = string.format("#GXác xu¤t thành công: %s%", 100) --??100%
		EquipEducation_Update_Pro:SetText(Str)
	else
		EquipEducation_Update_Clear()
	end
end

function EquipEducation_Update_Clean_Extra()
	if g_IsExtra_ItemPos ~= -1 then
		EquipEducation_Update_ExtraIcon:SetActionItem(-1)
		LifeAbility:Lock_Packet_Item(g_IsExtra_ItemPos, 0)
		g_IsExtra_ItemPos = -1
		g_EquipEducation_Transfer_ExConfirm = -1
		g_EquipEducation_Transfer_Confirm = -1
	end
	if(g_EquipEducation_Update_Item >= 0 and g_Select_Property > 0) then
		local nLevel, nCost,nSuccPer, nItemX, nItemA, nItemB, nIteamC = Lua_GetEquipLevelUpInfo(g_IsExtra_ItemPos,g_Select_Property);
		local SuccPerStr = string.format("%d",nSuccPer/100);
		local Str = "#cFF0000xác xu¤t thành công: "..SuccPerStr.."%"
		if(nLevel >= 100) then
			EquipEducation_Update_Pro:SetText("#cFF0000c¤p b§c ðã ðÕt hÕn mÑc cao nh¤t")
		elseif(nSuccPer >= 10000) then
			local Str = "#GXác xu¤t thành công: "..SuccPerStr.."%"
			EquipEducation_Update_Pro:SetText(Str)
		elseif(nSuccPer < 10000) then
			local Str = "#cFF0000xác xu¤t thành công: "..SuccPerStr.."%"
			EquipEducation_Update_Pro:SetText(Str)
		end	
	end
end


function EquipEducation_Update_Hide_Extra()
	EquipEducation_Update_Extra:Hide()
	EquipEducation_Update_Frame:SetProperty("AbsoluteSize","w:430 h:485")
end

function EquipEducation_Update_Show_Extra()
	EquipEducation_Update_Clean_Extra()
	EquipEducation_Update_Extra:Show()
	EquipEducation_Update_Frame:SetProperty("AbsoluteSize","w:430 h:540")
end

function Lua_GetEquipLevelUpInfo(nEquipData,nSelect)
	local nLevel, nCost,nSuccPer, nItemX, nItemA, nItemB, nIteamC = 0,0,0,0,0,0,0
	if nEquipData ~= nil and nEquipData ~= "" then
		local _,pLevel = TLBB_JT_GetProp(nEquipData,nSelect - 1)
		nSuccPer = 10000
		nCost = 500000--20000
		if nCostNum[pLevel] ~= nil then
			nItemX = nCostNum[pLevel]
		end
	end
	return nLevel, nCost,nSuccPer, nItemX, nItemA, nItemB, nIteamC
end

function Lua_Get_CostNum(nEquipData,nSelect)
	local num = 0
	if nEquipData ~= nil and nEquipData ~= "" then
		local _,pLevel = TLBB_JT_GetProp(nEquipData,nSelect - 1)
		for i=tonumber(pLevel),100 do
			num = num + nCostNum[i]
		end
	end
	return num
end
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

--2015 VIP tùy thân di công nång  By YuanPeiLong
local Enchange_Item1 = -1;
local Enchange_Item2 = -1;
--local g_Object = -1;
local g_check = -1;--??????

local EB_FREE_BIND = 0;				-- ?????
local EB_BINDED = 1;				-- ????
local	EB_GETUP_BIND =2			-- ????
local	EB_EQUIP_BIND =3			-- ????

local g_ETBefore_Attr= {};
local g_ETAfter_Attr = {};

local g_ETBefore_bagIndex = -1;
local g_ETAfter_bagIndex = -1;
local g_NeedMoney =100000

local g_VIP_EquipEducation_Transfer_SourceAction = nil;
local g_VIP_EquipEducation_Transfer_TargetAction = nil;
local g_VIP_EquipEducation_Transfer_Confirm = -1;

local g_VIP_EquipEducation_Transfer_Frame_UnifiedPosition;

function VIP_EquipEducation_Transfer_PreLoad()

	this:RegisterEvent("UI_COMMAND")

	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("MONEY_CHANGE_EX",false);
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false);
	this:RegisterEvent("SHOUGONG_ZHUANYI");
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	this:RegisterEvent("EQUIP_TRANSFER_SENDMSG")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)--TT:192064
end

function VIP_EquipEducation_Transfer_OnLoad()
	g_VIP_EquipEducation_Transfer_SourceAction = VIP_EquipEducation_Transfer_BeforeIcon;
	g_VIP_EquipEducation_Transfer_TargetAction = VIP_EquipEducation_Transfer_AfterIcon;
	g_VIP_EquipEducation_Transfer_Frame_UnifiedPosition=VIP_EquipEducation_Transfer_Frame:GetProperty("UnifiedPosition");
	
	g_ETBefore_Attr[1] = VIP_EquipEducation_Transfer_BeforeAttrFirst
	g_ETBefore_Attr[2] = VIP_EquipEducation_Transfer_BeforeAttrSecond
	g_ETBefore_Attr[3] = VIP_EquipEducation_Transfer_BeforeAttrThird
	
	g_ETAfter_Attr[1] = VIP_EquipEducation_Transfer_AfterAttrFirst
	g_ETAfter_Attr[2] = VIP_EquipEducation_Transfer_AfterAttrSecond
	g_ETAfter_Attr[3] = VIP_EquipEducation_Transfer_AfterAttrThird
	
	
	
	
end

function VIP_EquipEducation_Transfer_OnEvent(event)
	if ( event == "UI_COMMAND" ) and tonumber(arg0) == 98760004 then	--????
		--if tonumber(arg0) == 20130628 then	--Tá Khai m£t biên
		
			-- local xx = Get_XParam_INT(0);
			-- if tonumber(xx) == -1 then
				-- return
			-- end
			-- objCared = -1
			-- objCared = DataPool : GetNPCIDByServerID(xx);
			-- if tonumber(objCared)==nil or  tonumber(objCared)== -1 then
				-- PushDebugMessage("servertruy®n t¾i s¯ li®u có v¤n ð«. ");
				-- return;
			-- end
			VIP_EquipEducation_Transfer_OnHiden()
			local GemUnionPos = Variable:GetVariable("2014SuiShenUnionPos");
			if(GemUnionPos ~= nil) then
				VIP_EquipEducation_Transfer_Frame:SetProperty("UnifiedPosition", GemUnionPos);
			end
			VIP_EquipEducation_Transfer_FenYe4:SetCheck(1)			
			
			this:Show();
			--VIP_EquipEducation_Transfer_BeginCareObject(objCared);
			VIP_EquipEducation_Transfer_UpdateMoney()
			VIP_EquipEducation_Transfer_OK:Disable()
	elseif ( event == "UI_COMMAND" ) and tonumber(arg0) == 20130731 and this:IsVisible() then	--????
			VIP_EquipEducation_Transfer_SetSourceData(Get_XParam_INT(0))
			VIP_EquipEducation_Transfer_SetTargetAfterData(Get_XParam_INT(1))
			VIP_EquipEducation_Transfer_KKKK()

	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide()
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if g_ETBefore_bagIndex ==-1 then
			VIP_EquipEducation_Transfer_SetSourceData(tonumber(arg1))
		else
			VIP_EquipEducation_Transfer_SetTargetData(tonumber(arg1))
		end
	elseif	( event == "PACKAGE_ITEM_CHANGED_EX" ) then
		if (tonumber(Enchange_Item1) == tonumber(arg0)) then
		end
		if (tonumber(Enchange_Item2) == tonumber(arg0)) then
		end
	elseif (event == "ADJEST_UI_POS" ) then
		VIP_EquipEducation_Transfer_Frame_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		VIP_EquipEducation_Transfer_Frame_On_ResetPos()
	elseif	( event == "MONEY_CHANGE_EX" ) then
		VIP_EquipEducation_Transfer_UpdateMoney()
	elseif (event == "MONEYJZ_CHANGE_EX") then
		VIP_EquipEducation_Transfer_UpdateMoney()
	elseif (event == "RESUME_ENCHASE_GEM_EX") then
		if( tonumber(arg0) == 135 ) then
			VIP_EquipEducation_Transfer_CleanSourceData()
		elseif (tonumber(arg0) == 136) then
			VIP_EquipEducation_Transfer_CleanTargetData()
		end
	elseif (event == "EQUIP_TRANSFER_SENDMSG" and this:IsVisible()) then
		g_VIP_EquipEducation_Transfer_Confirm = 1;	
	end
end

-- function VIP_EquipEducation_Transfer_BeginCareObject(objCared)
	-- g_Object = objCared;
	-- this:CareObject(tonumber(g_Object), 1, "VIP_EquipEducation_Transfer");
-- end

function VIP_EquipEducation_Transfer_SetSourceData(pos)

	if(g_ETBefore_bagIndex >= 0 ) then  --????????	
		VIP_EquipEducation_Transfer_CleanSourceData()	
	end
	
	local pos_packet = tonumber(pos)
	local theAction = EnumAction(pos_packet, "packageitem")
	
	if theAction == nil or theAction:GetID() < 0 then
		return
	end
	
	local ItemID = PlayerPackage : GetItemTableIndex(pos_packet)
	g_ETBefore_bagIndex = pos;
	g_VIP_EquipEducation_Transfer_SourceAction:SetActionItem(theAction:GetID())
	local EquipQua = PlayerPackage :GetItemQual(pos_packet)
	local EquipData =PlayerPackage : GetAuthorInfoCreator(pos_packet)
	for i = 0, 2 do
		local pName,pLevel,pBValue,pPercent,pRValue = TLBB_JT_GetProp(pos_packet,i)
		if(pLevel == nil or pLevel <= 0) then
			g_ETBefore_Attr[i+1]:SetText("#{ZBSX_130625_14}")
		else
			--local perStr = ScriptGlobal_Format("#{ZBSX_130625_15}", pPercent, pRValue)
			local perStr = ScriptGlobal_Format("#{ZBSX_130625_127}", pLevel, pRValue,pBValue,pPercent)
			local szStr = "#cfff263#{"..pName.."}"..perStr;
			g_ETBefore_Attr[i+1]:SetText(szStr)
		end
	end
	LifeAbility:Lock_Packet_Item(pos_packet,1);
	-- g_ShouGongFenpei_ItemPos = pos_packet;
end

function VIP_EquipEducation_Transfer_SetTargetData(pos)

	if(g_ETAfter_bagIndex >= 0 ) then  --????????	
		VIP_EquipEducation_Transfer_CleanTargetData()	
	end
	local pos_packet = tonumber(pos)
	local theAction = EnumAction(pos_packet, "packageitem")
	local ItemID = PlayerPackage : GetItemTableIndex(pos_packet)
	
	local pSourcePacket = tonumber(g_ETBefore_bagIndex)
	local SourcetheAction = EnumAction(pSourcePacket, "packageitem")
	if SourcetheAction == nil or SourcetheAction:GetID() < 0 then
		return
	end
	
	g_ETAfter_bagIndex = pos; 
	g_VIP_EquipEducation_Transfer_TargetAction:SetActionItem(theAction:GetID())
	local EquipQua = PlayerPackage :GetItemQual(pos_packet)
	local EquipData =PlayerPackage : GetAuthorInfoCreator(pos_packet)
	for i = 0, 2 do
		local pName,pLevel,pBValue,pPercent,pRValue = TLBB_JT_GetProp(pos_packet,i)
		if(pLevel == nil or pLevel <= 0) then
			g_ETAfter_Attr[i+1]:SetText("#{ZBSX_130625_14}")
		else
			--local perStr = ScriptGlobal_Format("#{ZBSX_130625_15}", pPercent, pRValue)
			local perStr = ScriptGlobal_Format("#{ZBSX_130625_127}", pLevel, pRValue,pBValue,pPercent)
			local szStr = "#cfff263#{"..pName.."}"..perStr;
			g_ETAfter_Attr[i+1]:SetText(szStr)
		end
	end
	LifeAbility:Lock_Packet_Item(pos_packet,1);
	
	VIP_EquipEducation_Transfer_OK:Enable()
	VIP_EquipEducation_Transfer_WantNum:SetProperty("MoneyNumber",tostring(g_NeedMoney))
	
end

function VIP_EquipEducation_Transfer_SetTargetAfterData(pos)

	if(g_ETAfter_bagIndex >= 0 ) then  --????????	
		VIP_EquipEducation_Transfer_CleanTargetData()	
	end
	
	local pos_packet = tonumber(pos)
	local theAction = EnumAction(pos_packet, "packageitem")
	local ItemID = PlayerPackage : GetItemTableIndex(pos_packet)
	g_ETAfter_bagIndex = pos;
	g_VIP_EquipEducation_Transfer_TargetAction:SetActionItem(theAction:GetID())
	for i = 0, 2 do
		local pName,pLevel,pBValue,pPercent,pRValue = TLBB_JT_GetProp(pos_packet,i);
		if(pLevel == nil or pLevel <= 0) then
			g_ETAfter_Attr[i+1]:SetText("#{ZBSX_130625_14}")
		else
			--local perStr = ScriptGlobal_Format("#{ZBSX_130625_15}", pPercent, pRValue)
			local perStr = ScriptGlobal_Format("#{ZBSX_130625_127}", pLevel, pRValue,pBValue,pPercent)
			local szStr = "#cfff263#{"..pName.."}"..perStr;
			g_ETAfter_Attr[i+1]:SetText(szStr)
		end
	end
	LifeAbility:Lock_Packet_Item(pos_packet,1);
	
end


function VIP_EquipEducation_Transfer_Buttons_Clicked()
	if(g_ETBefore_bagIndex < 0) or (g_ETAfter_bagIndex < 0) then
		return
	end
	
	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("EquipAttaZhuanyi");
		Set_XSCRIPT_ScriptID(890088);
		Set_XSCRIPT_Parameter(0,g_ETBefore_bagIndex);
		Set_XSCRIPT_Parameter(1,g_ETAfter_bagIndex);
		Set_XSCRIPT_Parameter(2,1);--2015 VIP????? By YuanPeiLong
		Set_XSCRIPT_ParamCount(3);--2015 VIP????? By YuanPeiLong
	Send_XSCRIPT();	

	VIP_EquipEducation_Transfer_OnHiden()
end



function VIP_EquipEducation_Transfer_OnHiden()

	if g_ETBefore_bagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_ETBefore_bagIndex,0)
			g_VIP_EquipEducation_Transfer_SourceAction:SetActionItem(-1)
			g_ETBefore_bagIndex = -1	
	end	
	
	if g_ETAfter_bagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_ETAfter_bagIndex,0)
			g_VIP_EquipEducation_Transfer_TargetAction:SetActionItem(-1)
			g_ETAfter_bagIndex = -1	
	end
	for i = 0, 2 do
		g_ETBefore_Attr[i+1]:SetText("")
		g_ETAfter_Attr[i+1]:SetText("")
	end
	
	g_VIP_EquipEducation_Transfer_Confirm = -1
end


function VIP_EquipEducation_Transfer_Frame_On_ResetPos()
  VIP_EquipEducation_Transfer_Frame:SetProperty("UnifiedPosition", g_VIP_EquipEducation_Transfer_Frame_UnifiedPosition);
end

function VIP_EquipEducation_Transfer_UpdateMoney()
	VIP_EquipEducation_Transfer_HaveNum:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	VIP_EquipEducation_Transfer_HaveGoldNum:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
end

function VIP_EquipEducation_Transfer_CleanSourceData()
	if g_ETBefore_bagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_ETBefore_bagIndex,0)
			g_VIP_EquipEducation_Transfer_SourceAction:SetActionItem(-1)
			g_ETBefore_bagIndex = -1	
	end
	for i = 0, 2 do
		g_ETBefore_Attr[i+1]:SetText("")
	end	
	g_VIP_EquipEducation_Transfer_Confirm = -1
	VIP_EquipEducation_Transfer_CleanTargetData()		--????????????????
end

function VIP_EquipEducation_Transfer_CleanTargetData()
	if g_ETAfter_bagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_ETAfter_bagIndex,0)
			g_VIP_EquipEducation_Transfer_TargetAction:SetActionItem(-1)
			g_ETAfter_bagIndex = -1	
	end
	
	for i = 0, 2 do
		g_ETAfter_Attr[i+1]:SetText("")
	end	
	g_VIP_EquipEducation_Transfer_Confirm = -1
end

--2015 VIP tùy thân di công nång  By YuanPeiLong
function VIP_EquipEducation_Transfer_FenYe_Clicked( nIndex )

	if not(nIndex==1 or nIndex==2 or nIndex==3 or nIndex==4) then
		return
	end

	local nUI = 0
	if 1 == nIndex then
		nUI = 98760001
	elseif 2 == nIndex then
		nUI = 98760002
	elseif 3 == nIndex then
		nUI = 98760003
	elseif 4 == nIndex then
		return
	else
		return
	end
	if nUI ~= 0 then
		Variable:SetVariable("2014SuiShenUnionPos", VIP_EquipEducation_Transfer_Frame:GetProperty("UnifiedPosition"), 1)
		PushEvent("UI_COMMAND", nUI)
		VIP_EquipEducation_Transfer_OnHiden()
		this:Hide()
	end	
	
end

function VIP_EquipEducation_Transfer_KKKK()

	if g_ETBefore_bagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_ETBefore_bagIndex,0)
			g_VIP_EquipEducation_Transfer_SourceAction:SetActionItem(-1)
			g_ETBefore_bagIndex = -1	
	end	
	
	if g_ETAfter_bagIndex ~= -1 then
			LifeAbility : Lock_Packet_Item(g_ETAfter_bagIndex,0)
			g_VIP_EquipEducation_Transfer_TargetAction:SetActionItem(-1)
			g_ETAfter_bagIndex = -1	
	end
	for i = 0, 2 do
		g_ETBefore_Attr[i+1]:SetText("")
		g_ETAfter_Attr[i+1]:SetText("")
	end
	
	g_VIP_EquipEducation_Transfer_Confirm = -1

end

function VIP_EquipEducation_Transfer_OpenVipZZEquipTransfer()

	Variable:SetVariable("2014SuiShenUnionPos", VIP_EquipEducation_Transfer_Frame:GetProperty("UnifiedPosition"), 1)
	VIP_EquipEducation_Transfer_OnHiden()
	this:Hide()
	Lua_OpenVipZZEquipTransfer()
end
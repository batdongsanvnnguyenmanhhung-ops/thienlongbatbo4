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

--×°±¸´ãÁ¶
--build 2019-7-19 08:13:33 åÐÒ£×Ó
local MAX_OBJ_DISTANCE = 3.0
local g_CaredNpc = -1
local g_EquipEducation_Temper_Item = -1
local g_EquipEducation_Temper_IsBind = 0
local g_EquipEducation_Temper_HaveGoldNum = 0
local g_EquipEducation_Temper_Confirm = -1
local g_EquipEducation_Temper_QueRenConfirm = -1
local g_EquipEducation_Temper_QueRenConfirmState = 0 
local g_EquipEducation_Temper_binditem = 20700063
local g_EquipEducation_Temper_unbinditem = 20700062
local g_ItemNeed = 20700062
local g_LockState = {}
local g_IsHaveAttaPro = 0
local g_QuerenLockState = {}
local g_EquipData = ""
local g_EquipQual = 0
local g_EquipEducation_Temper_KNB = 0 -- toiluyen-knb 11/12: 1 = thieu Ly Hoa mua bang KNB


local g_EquipEducation_Temper_Frame_UnifiedPosition;

local g_ETemper_Attr = {};

--=========================================================
-- ×¢²á´°¿Ú¹ØÐÄµÄËùÓÐÊÂ¼þ
--=========================================================
function EquipEducation_Temper_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("SHOUGONG_FUZHUO")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	this:RegisterEvent("UNIT_MONEY",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)

	this:RegisterEvent("CONFIRM_EquipEducation_Temper")
	
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("EQUIP_TEMPER_SENDMSG")
	this:RegisterEvent("EQUIP_TEMPER_QUERENSENDMSG")
end

--=========================================================
-- ÔØÈë³õÊ¼»¯
--=========================================================
function EquipEducation_Temper_OnLoad()
	g_EquipEducation_Temper_Item = -1
	g_EquipEducation_Temper_HaveGoldNum = 0
	EquipEducation_Temper_HaveGoldNum:SetProperty("MoneyNumber", tostring(g_EquipEducation_Temper_HaveGoldNum))

	-- Ê¼Ö ¿ÉÒÔµã»÷ OK °´Å¥, ÎªÁË·½±ãÌáÊ¾Íæ¼ÒÐÅÏ¢
	EquipEducation_Temper_OK:Enable()
	
	g_EquipEducation_Temper_Frame_UnifiedPosition=EquipEducation_Temper_Frame:GetProperty("UnifiedPosition");
	g_ETemper_Attr[1] = EquipEducation_Temper_AttrFirstText
	g_ETemper_Attr[2] = EquipEducation_Temper_AttrSecondText
	g_ETemper_Attr[3] = EquipEducation_Temper_AttrThirdText
	
	g_LockState[1] = {Button = EquipEducation_Temper_AttrFirstButton, State = 0}	--?????
	g_LockState[2] = {Button = EquipEducation_Temper_AttrSecondButton, State = 0}
	g_LockState[3] = {Button = EquipEducation_Temper_AttrThirdButton, State = 0}
	g_QuerenLockState[1] = {Button = EquipEducation_Temper_Queren,State = 0}
	
	--Ä¬ÈÏÉèÖÃ¹´Ñ¡ÓëÆäËû¹¦ÄÜ·ÖÀë
	g_QuerenLockState[1].Button:SetCheck(1)
	g_QuerenLockState[1].State = 1
	EquipEducation_Temper_KNB:SetCheck(0)
	g_EquipEducation_Temper_KNB = 0
	EquipEducation_Temper_KNB_Text:SetText("Mua Ly Höa b¢ng KNB")
	EquipEducation_Temper_KNB_Text:SetToolTip("Tích ô này: thiªu Ly Höa s¨ tñ mua ph¥n còn thiªu b¢ng Kim Nguyên Bäo (500 KNB/viên) r°i tôi luy®n luôn.")
end

--=========================================================
-- ÊÂ¼þ´¦Àí
--=========================================================
function EquipEducation_Temper_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 20130604) then
		local xx = Get_XParam_INT(0)
		g_CaredNpc = DataPool:GetNPCIDByServerID(xx)
		if g_CaredNpc == -1 then
			PushDebugMessage("Dæ li®u máy chü có v¤n ð«")
			return
		end
		BeginCareObject_EquipEducation_Temper()
		EquipEducation_Temper_Clear()
		EquipEducation_Temper_UpdateBasic()
		this:Show()
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 20130724 and this:IsVisible()) then
		--´ãÁ¶³É¹¦Ë¢ÐÂÊôÐÔ
		g_EquipData = Get_XParam_STR(0)
		local bagIndex = Get_XParam_INT(0)
		BeginCareObject_EquipEducation_Temper()
		EquipEducation_Temper_UpdateBasic()
		EquipEducation_Temper_Update(tonumber(bagIndex))
		g_EquipEducation_Temper_QueRenConfirmState = 0;
		g_EquipEducation_Temper_QueRenConfirm = -1
		this:Show()
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if (tonumber(arg0) ~= g_CaredNpc) then
			return
		end
		if ((arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE) or arg1=="destroy") then
			EquipEducation_Temper_Close()
		end
	elseif (event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible()) then
			EquipEducation_Temper_UpdateBasic()
	elseif (event == "UI_COMMAND" and arg0 == "201107281" and this:IsVisible()) then
		if arg1 ~= nil then
			g_EquipData = SuperTooltips:GetAuthorInfo();
			g_EquipQual = tonumber(SuperTooltips:GetEquipQual())
			EquipEducation_Temper_Update(tonumber(arg1))
			EquipEducation_Temper_UpdateBasic()
		end
	elseif (event == "UNIT_MONEY" or event =="MONEYJZ_CHANGE") then
		EquipEducation_Temper_UpdateBasic()
	elseif (event == "CONFIRM_EquipEducation_Temper") then
		EquipEducation_Temper_OK_Clicked(1)
		
	elseif (event == "ADJEST_UI_POS" ) then
		EquipEducation_Temper_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		EquipEducation_Temper_Frame_On_ResetPos()
	elseif (event == "RESUME_ENCHASE_GEM_EX") then
		EquipEducation_Temper_Clear()
	elseif (event == "UI_COMMAND" and arg0 == "1000000047") then
		g_EquipEducation_Temper_Confirm = 1;
	elseif (event == "UI_COMMAND" and arg0 == "1000000045") then
		g_EquipEducation_Temper_QueRenConfirm = 1;
	end
end

--=========================================================
-- ¸üÐÂ»ù±¾ÏÔÊ¾ÐÅÏ¢
-- ÔÚ âÀï¼ÆËã½ðÇ®²¢ÏÔÊ¾
--=========================================================
function EquipEducation_Temper_UpdateBasic()
	 EquipEducation_Temper_HaveGoldNum:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	 EquipEducation_Temper_HaveNum:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
end

--=========================================================
-- ÖØÖÃ½çÃæ
--=========================================================
function EquipEducation_Temper_Clear()
	if g_EquipEducation_Temper_Item ~= -1 then
		EquipEducation_Temper_InputIcon:SetActionItem(-1)
		LifeAbility:Lock_Packet_Item(g_EquipEducation_Temper_Item, 0)
		g_EquipEducation_Temper_Item = -1
	end

	g_EquipEducation_Temper_HaveGoldNum = 0
	for i=1,3 do
		g_ETemper_Attr[i]:SetText("")
		g_LockState[i].State = 0;
		g_LockState[i].Button:SetProperty("Selected", "False");
		--g_LockState[i].Button:SetProperty("Disabled", "True");
	end
	--g_QuerenLockState[1].Button:SetCheck(0)
	--g_QuerenLockState[1].State = 0
	g_IsHaveAttaPro = 0	
	EquipEducation_Temper_NeedItem:SetText("");	
	EquipEducation_Temper_WantNum:SetProperty("MoneyNumber", 0)
	EquipEducation_Temper_OK:SetProperty("Disabled", "True")
	
	g_EquipEducation_Temper_Confirm = -1
	g_EquipEducation_Temper_QueRenConfirm = -1
	g_EquipEducation_Temper_QueRenConfirmState = 0
	-- EquipEducation_Temper_NumericalValue:SetProperty("DefaultEditBox", "True")
	-- EquipEducation_Temper_NumericalValue:SetSelected(0, -1)
end

--=========================================================
-- ¸üÐÂ½çÃæ
--=========================================================
function EquipEducation_Temper_Update(itemIndex)
	local index = tonumber(itemIndex)
	local theAction = EnumAction(index, "packageitem")

	if theAction:GetID() ~= 0 then
		-- Èç¹û¿ ¸ñÄÚÒÑ¾­ÓÐ¶ÔÓ¦ÎïÆ·ÁË, Ìæ»»Ö®
		if g_EquipEducation_Temper_Item ~= -1 and index ~= g_EquipEducation_Temper_Item then
			EquipEducation_Temper_Clear()
		end

		EquipEducation_Temper_InputIcon:SetActionItem(theAction:GetID())
		LifeAbility:Lock_Packet_Item(index, 1)
		g_EquipEducation_Temper_Item = index
		
		for i = 0, 2 do
			local pName, pLevel, pBValue, pPercent, pRValue = TLBB_JT_GetProp(index,i)
			if(pLevel == nil or pLevel <= 0) then
				g_ETemper_Attr[i+1]:SetText("#{ZBSX_130625_14}")
			else
				local perStr = "#cfff264("..pLevel.." C¤p) +"..pRValue.."(cµng "..pBValue..", ðã giäi phong "..pPercent.."%)"
				local szStr = "#cfff263"..pName..perStr;
				g_ETemper_Attr[i+1]:SetText(szStr)
				g_IsHaveAttaPro = 1
			end
		end
		
		g_EquipEducation_Temper_IsBind = GetItemBindStatus(g_EquipEducation_Temper_Item)	--??????
		local LockedNum = 0
		for i=1,3 do
			if( g_LockState[i].Button:GetCheck() == 1) then
				LockedNum = LockedNum + 1;
			end
		end	
		local itemneed,cost = Lua_GetEquipChangerate(LockedNum);
		local  strInfo = string.format("#G%s #cfff263cái #G%s",itemneed,PlayerPackage:GetItemName(g_ItemNeed))
		EquipEducation_Temper_NeedItem:SetText(strInfo);
		EquipEducation_Temper_WantNum:SetProperty("MoneyNumber", cost)
		EquipEducation_Temper_OK:SetProperty("Disabled", "False")
		g_EquipEducation_Temper_Confirm = -1
		g_EquipEducation_Temper_QueRenConfirm = -1
		-- Éè¶¨ OK Îª×ÜÊÇ¿ÉÒÔµã»÷,  âÑù·½±ã¼ìÑé
		-- ÅÐ¶ÏÎïÆ·ÊÇ·ñÂú×ãÒªÇóÀ´Éè¶¨¹¦ÄÜbutton
		-- EquipEducation_Temper_Check_AllItem()
	else
		EquipEducation_Temper_Clear()
	end
end
--=========================================================
-- ¼ì²éÊÇ·ñÓÐÁ½ÌõÏàÍ¬µÄÊôÐÔ£¬²¢ÇÒÎ´ÉÏËø
-- ·µ»ØÏàÍ¬ÊôÐÔÊýÁ¿ÊýÄ¿£¬Î´ÉÏËøÊýÄ¿,ÊôÐÔÃû
--=========================================================
function EquipEducation_Temper_CheckSameProp()
	local AllProp = {}
	if(nil == g_EquipEducation_Temper_Item or -1 == g_EquipEducation_Temper_Item) then
		return -1
	end
	local theAction = EnumAction(g_EquipEducation_Temper_Item, "packageitem")
	for i = 0, 2 do
		local pName, pLevel, pBValue, pPercent, pRValue = TLBB_JT_GetProp(g_EquipEducation_Temper_Item,i)
		if(pLevel ~= nil and pLevel > 0) then
			AllProp[i] = {name = pName,level = pLevel,bvalue = pBValue,percent = pPercent,rvalue = pRValue}
		end
	end
	for i = 0,2 do
		local nCount = 0
		local nSameCount = 1
		local ProName = ""
		for j = i + 1,2 do
			if(AllProp[i] ~= nil and AllProp[j] ~= nil) then
				if( AllProp[i].name == AllProp[j].name )then
					ProName = AllProp[i].name
					nSameCount = nSameCount + 1
					if(g_LockState[j + 1].Button:GetCheck() ~= 1) then
						nCount = nCount + 1
					end
					--return nCount,"#{"..AllProp[i].name.."}"
				end
			end
		end
		if((nSameCount ~= 1) and (g_LockState[i + 1].Button:GetCheck() ~=1)) then
			nCount = nCount + 1
		end
		if(nCount ~= 0) then
			return nSameCount,nCount,ProName
		end
	end
	return 0,0,""
end


--=========================================================
-- È¡³ö´°¿ÚÄÚ·ÅÈëµÄÎïÆ·
--=========================================================
function EquipEducation_Temper_Resume_Equip()
	if this:IsVisible() then
		if g_EquipEducation_Temper_Item ~= -1 then
			LifeAbility:Lock_Packet_Item(g_EquipEducation_Temper_Item, 0)
			EquipEducation_Temper_InputIcon:SetActionItem(-1)
			g_EquipEducation_Temper_Item = -1
		end
	end
end

--=========================================================
-- ÅÐ¶ÏÊÇ·ñËùÓÐÎïÆ·¶¼ÒÑ·ÅºÃ
-- Ö»ÔÚµã»÷ OK °´Å¥µÄÊ±ºòµ÷ÓÃ â¸öº¯Êý
--=========================================================
function EquipEducation_Temper_Check_AllItem()
	EquipEducation_Temper_UpdateBasic()

	if g_EquipEducation_Temper_Item == -1 then
		g_EquipEducation_Temper_HaveGoldNum = 0
		EquipEducation_Temper_HaveGoldNum:SetProperty("MoneyNumber", tostring(g_EquipEducation_Temper_HaveGoldNum))
		return 1
	end

	-- ÅÐ¶Ï×°±¸ÊÇ·ñÄÜ¹»Ç¿»¯(Ã»ÓÐÊ´¿ÌµñÎÆ»ò ßÇ¿»¯µ½¶¥¼¶ÁË·µ»Ø < 0)
--	local ret = LifeAbility:CanEquipDiaowen_Enchase(g_EquipEducation_Temper_Item)
--	if ret == -1 or ret == -2 then
--		return 2
--	end
--	if ret < 0 then
--		return 3
--	end

	-- ÅÐ¶Ï½ð²ÏË¿ÊýÁ¿, ÊäÈëµÄ½ð²ÏË¿ÊýÁ¿
	-- ÔÚ Server ÅÐ¶Ï

	-- ÅÐ¶Ï½ðÇ®ÊÇ·ñ×ã¹»
	local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	if selfMoney < g_EquipEducation_Temper_HaveGoldNum then
		return 44
	end

	EquipEducation_Temper_OK:Enable()
	return 0
end


local EB_FREE_BIND = 0;				-- ?????
local EB_BINDED = 1;				-- ????
local EB_GETUP_BIND =2			-- ????
local EB_EQUIP_BIND =3			-- ????
--=========================================================
-- È·¶¨Ö´ÐÐ¹¦ÄÜ
--=========================================================
local g_Temper_LastTick = nil
function EquipEducation_Temper_OK_Clicked()
	-- tlknb2 11/12: chong bam nhanh
	local nNowTick = OSAPI:GetTickCount()
	if g_Temper_LastTick ~= nil and nNowTick >= g_Temper_LastTick and nNowTick - g_Temper_LastTick < 1200 then
		return
	end
	g_Temper_LastTick = nNowTick
--	local curTime = OSAPI:GetTickCount()
	--È·ÈÏ¿òÃ»ÓÐ·µ»ØµÄÊ±ºòµã»÷ÎÞÐ§
--	if g_EquipEducation_Temper_QueRenConfirmState ~= 0 and curTime - g_EquipEducation_Temper_QueRenConfirmState < 1000 then
--		return
--	end
	local lockstr = {}
	for i = 1,3 do
		if(g_LockState[i].Button:GetCheck() == 1) then
			lockstr[i] =1 
		else
			lockstr[i] =0 
		end		
	end
	
	local LockedNum = 0
	for i=1,3 do
		if( g_LockState[i].Button:GetCheck() == 1) then
			LockedNum = LockedNum+1;
		end
	end


		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("EquipCuiLian");
			Set_XSCRIPT_ScriptID(890088);
			Set_XSCRIPT_Parameter(0,g_EquipEducation_Temper_Item);
			Set_XSCRIPT_Parameter(1,lockstr[1])
			Set_XSCRIPT_Parameter(2,lockstr[2])
			Set_XSCRIPT_Parameter(3,lockstr[3])
			Set_XSCRIPT_Parameter(4,g_EquipEducation_Temper_KNB)
			Set_XSCRIPT_ParamCount(5);
		Send_XSCRIPT();

end
--=========================================================
-- ¹Ø± ½çÃæ
--=========================================================
function EquipEducation_Temper_Close()
	this:Hide()
	g_EquipEducation_Temper_QueRenConfirm = -1
	return
end

--=========================================================
-- ½çÃæÒþ²Ø
--=========================================================
function EquipEducation_Temper_OnHiden()
	StopCareObject_EquipEducation_Temper()
	EquipEducation_Temper_Clear()
	this:Hide()
	return
end

--=========================================================
-- ¿ªÊ¼¹ØÐÄNPC£¬
-- ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨ â¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
-- Èç¹ûÓÐµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓÐµÄ¡°¹ØÐÄ¡±
--=========================================================
function BeginCareObject_EquipEducation_Temper()

	this:CareObject(g_CaredNpc, 1, "EquipEducation_Temper")
	return
end

--=========================================================
-- Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function StopCareObject_EquipEducation_Temper()
	this:CareObject(g_CaredNpc, 0, "EquipEducation_Temper")
	g_CaredNpc = -1
	return
end

--=========================================================
-- Íæ¼Ò½ðÇ®±ä»¯
--=========================================================
function EquipEducation_Temper_UserMoneyChanged()
	local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	-- ÅÐ¶Ï½ðÇ®¹»²»¹»
	if selfMoney < g_EquipEducation_Temper_HaveGoldNum then
		--EquipEducation_Temper_OK:Disable()
		return -1
	end
	return 1
end

function EquipEducation_Temper_Frame_On_ResetPos()
  EquipEducation_Temper_Frame:SetProperty("UnifiedPosition", g_EquipEducation_Temper_Frame_UnifiedPosition);
end

function EquipEducation_Temper_Lock_Attr(index)
	if(EquipEducation_Temper_InputIcon:GetActionItem() == -1) then

		g_LockState[index].Button:SetCheck(0);
	else
		if(g_IsHaveAttaPro == 0) then
			PushDebugMessage("#{ZBSX_130625_17}");
			g_LockState[index].Button:SetCheck(0);
		else
			local LockedNum = 0
			for i=1,3 do
				if( g_LockState[i].Button:GetCheck() == 1) then
					LockedNum = LockedNum + 1;
				end
			end
			if(LockedNum == 3) then
				PushDebugMessage("#{ZBSX_130625_18}");
				g_LockState[index].Button:SetCheck(0);	
			else
				g_LockState[index].State = 1;
				local itemneed,cost = Lua_GetEquipChangerate(LockedNum);
				local  strInfo = string.format("#G%s #cfff263cái #G%s",itemneed,PlayerPackage:GetItemName(g_ItemNeed))
				EquipEducation_Temper_NeedItem:SetText(strInfo);
				EquipEducation_Temper_WantNum:SetProperty("MoneyNumber", cost)
			end
		end
	end
	

end

function EquipEducation_Temper_AttrQueRenButton()
	if(0 == g_QuerenLockState[1].State) then
		g_QuerenLockState[1].Button:SetCheck(1)
		g_QuerenLockState[1].State = 1
	else
		g_QuerenLockState[1].Button:SetCheck(0)
		g_QuerenLockState[1].State = 0
	end
end

function Lua_GetEquipChangerate(nLockNum)
	local nEquipChangerate = {
		[0] = {10,20000},
		[1] = {15,30000},
		[2] = {20,50000},
	}
	local nNeedItem,nNeedMoney = 0,0
	if nEquipChangerate[nLockNum] ~= nil then
		nNeedItem = nEquipChangerate[nLockNum][1]
		nNeedMoney = nEquipChangerate[nLockNum][2]
	end
	--
	nNeedMoney = 50000
	return nNeedItem,nNeedMoney
end

-- toiluyen-knb 11/12/2026
function EquipEducation_Temper_KNB_Clicked()
	if g_EquipEducation_Temper_KNB == 1 then
		g_EquipEducation_Temper_KNB = 0
	else
		g_EquipEducation_Temper_KNB = 1
	end
	EquipEducation_Temper_KNB:SetCheck(g_EquipEducation_Temper_KNB)
end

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

--¾«Í¨ÊôÐÔ¸´¿Ì
--build 2019-7-20 15:36:30 åÐÒ£×Ó

local MAX_OBJ_DISTANCE = 3.0
local g_CaredNpc = -1
local g_EquipAttributeTransfer_Item = -1  


local g_EquipAttributeTransfer_Frame_UnifiedPosition;
local g_EquipAttributeTransfer_binditem = 20700055
local g_EUAttrBefore_Textlist = {};
local g_EUAttrBefore_Check 		= {};
local g_EUAttrAfter_Textlist 	= {};
local g_EUAttrAfter_Check 		= {};
local g_EUAttr_Property 	= {-1,-1,-1}; 
 
local g_EquipAttributeTransfer_Confirm = -1; 
local g_EquipData = ""
local g_EquipQual = 0
local g_ItemX = 20700055;
local g_ItemA = 20700057;
local g_ItemB = 20700059;
local g_ItemC = 20700061;

local g_ItemUnBindA = 20700056;
local g_ItemUnBindB = 20700058;
local g_ItemUnBindC = 20700060;

local g_BeforCheckIndex = -1;
local g_AfterCheckIndex = {-1,-1};
local g_AfterCkeckNum 	= 0;
local g_TotalCkeckNum 	= 2;    --?????
local g_TheSameProperty = -1;
local g_CurNeedItem = -1;
local JT_NAME = {-1,-1,-1}

local g_ItemInfo = {
	[1] = {text="#{JTFK_1117_10}",BindItemID=38001521,UnBindItemID=38001522, num=1,IsSpecial= 0,Msg="#{JTFK_1117_29}", },	--???          	#H???????????????
	[2] = {text="#{JTFK_1117_11}",BindItemID=38001523,UnBindItemID=38001524, num=1,IsSpecial= 0,Msg="#{JTFK_1117_30}", },	--????			#H?????????????????????????
	[3] = {text="#{JTFK_1117_12}",BindItemID=38001521,UnBindItemID=38001522, num=1,IsSpecial= 1,Msg="#{JTFK_1117_30}", },	--???????? 	#H?????????????????????????
};
local g_ItemInfoSpecial = { 
	[1] = {text="#{JTFK_1117_12}",BindItemID=38001523,UnBindItemID=38001524, num=1,Msg="#{JTFK_1117_30}",},	--???????? 					#H?????????????????????????
};

--=========================================================
-- ×¢²á´°¿Ú¹ØÐÄµÄËùÓÐÊÂ¼þ
--=========================================================
function EquipAttributeTransfer_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("SHOUGONG_FUKE")			--??????
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("EQUIP_ATTRFUKE_SENDMSG")			--??????
end

--=========================================================
-- ÔØÈë³õÊ¼»¯
--=========================================================
function EquipAttributeTransfer_OnLoad()
	g_EquipAttributeTransfer_Item = -1 
	-- Ê¼Ö ¿ÉÒÔµã»÷ OK °´Å¥, ÎªÁË·½±ãÌáÊ¾Íæ¼ÒÐÅÏ¢
	EquipAttributeTransfer_OK:Enable()
	
	g_EquipAttributeTransfer_Frame_UnifiedPosition=EquipAttributeTransfer_Frame:GetProperty("UnifiedPosition");
	
	g_EUAttrBefore_Check[1] 	 = EquipAttributeTransfer_BeforeCheck1
	g_EUAttrBefore_Check[2] 	 = EquipAttributeTransfer_BeforeCheck2
	g_EUAttrBefore_Check[3] 	 = EquipAttributeTransfer_BeforeCheck3
	
	g_EUAttrBefore_Textlist[1] = EquipAttributeTransfer_BeforeText1
	g_EUAttrBefore_Textlist[2] = EquipAttributeTransfer_BeforeText2
	g_EUAttrBefore_Textlist[3] = EquipAttributeTransfer_BeforeText3
	
	g_EUAttrAfter_Check[1]		 = EquipAttributeTransfer_AfterCheck1
	g_EUAttrAfter_Check[2]		 = EquipAttributeTransfer_AfterCheck2
	g_EUAttrAfter_Check[3]		 = EquipAttributeTransfer_AfterCheck3
	
	g_EUAttrAfter_Textlist[1]  = EquipAttributeTransfer_AfterText1
	g_EUAttrAfter_Textlist[2]  = EquipAttributeTransfer_AfterText2
	g_EUAttrAfter_Textlist[3]  = EquipAttributeTransfer_AfterText3 
end

--=========================================================
-- ÊÂ¼þ´¦Àí
--=========================================================
function EquipAttributeTransfer_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 20151119) then
		local xx = Get_XParam_INT(0)
		g_CaredNpc = DataPool:GetNPCIDByServerID(xx)
		if g_CaredNpc == -1 then
			PushDebugMessage("Dæ li®u máy chü có v¤n ð«")
			return
		end
		BeginCareObject_EquipAttributeTransfer()
		EquipAttributeTransfer_Clear() 
		this:Show()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 20151123 and this:IsVisible() ) then
		local bagIndex = Get_XParam_INT(0)
		g_EquipData = Get_XParam_STR(0)
		g_EquipQual = Get_XParam_INT(1)
		EquipAttributeTransfer_Update(bagIndex)  
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if (tonumber(arg0) ~= g_CaredNpc) then
			return
		end
		if ((arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE) or arg1=="destroy") then
			EquipAttributeTransfer_Close()
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if(arg1 ~= nil) then
			g_EquipData = SuperTooltips:GetAuthorInfo();
			g_EquipQual = tonumber(SuperTooltips:GetEquipQual())
			EquipAttributeTransfer_Update(tonumber(arg1)) 
		end
	elseif (event == "RESUME_ENCHASE_GEM_EX" and this:IsVisible()) then 
			EquipAttributeTransfer_Clear()  
	elseif (event == "ADJEST_UI_POS" ) then
		EquipAttributeTransfer_Frame_On_ResetPos() 
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		EquipAttributeTransfer_Frame_On_ResetPos()
	elseif (event == "UI_COMMAND" and arg0 == "1000000053") then	 
	  g_EquipAttributeTransfer_Confirm = 1 
	  EquipAttributeTransfer_OK_Clicked();
	end
end
  
--=========================================================
-- ÖØÖÃ½çÃæ
--=========================================================
function EquipAttributeTransfer_Clear() 
	if g_EquipAttributeTransfer_Item ~= -1 then
		EquipAttributeTransfer_ItemIcon:SetActionItem(-1)
		LifeAbility:Lock_Packet_Item(g_EquipAttributeTransfer_Item, 0)
		g_EquipAttributeTransfer_Item = -1
	end
  
	for i = 0, 2 do
		g_EUAttrBefore_Textlist[i+1]:SetText("");
		g_EUAttrBefore_Textlist[i+1]:Hide();
		g_EUAttrBefore_Check[i+1]:SetCheck(0);
		g_EUAttrBefore_Check[i+1]:SetProperty("Disabled", "True");
		g_EUAttrBefore_Check[i+1]: Hide();
		
		
		g_EUAttrAfter_Textlist[i+1]:SetText("");
		g_EUAttrAfter_Textlist[i+1]:Hide();
		g_EUAttrAfter_Check[i+1]:SetCheck(0);
		g_EUAttrAfter_Check[i+1]:SetProperty("Disabled", "True"); 
		g_EUAttrAfter_Check[i+1]: Hide();
		g_EUAttr_Property[i+1] = -1;
	end
	EquipAttributeTransfer_OK:SetProperty("Disabled", "True");
	EquipAttributeTransfer_Cost:SetText("")   
	g_EquipAttributeTransfer_Confirm = -1;
	g_AfterCkeckNum 	= 0;
	g_TheSameProperty = -1;
	g_BeforCheckIndex = -1;
	g_CurNeedItem 		= -1;
end

--=========================================================
-- ¸üÐÂ½çÃæ
--=========================================================
function EquipAttributeTransfer_Update(itemIndex)
	local index = tonumber(itemIndex)
	local theAction = EnumAction(index, "packageitem")

	if theAction:GetID() ~= 0 then
		-- Èç¹û¿ ¸ñÄÚÒÑ¾­ÓÐ¶ÔÓ¦ÎïÆ·ÁË, Ìæ»»Ö®
		if g_EquipAttributeTransfer_Item ~= -1 then  --and index ~= g_EquipAttributeTransfer_Item  
			EquipAttributeTransfer_Clear()
		end
		EquipAttributeTransfer_ItemIcon:SetActionItem(theAction:GetID())
		LifeAbility:Lock_Packet_Item(index, 1)
		g_EquipAttributeTransfer_Item = index
		EquipAttributeTransfer_OK:SetProperty("Disabled", "False");
		for i = 0, 2 do
			local pName, pLevel, pBValue, pPercent, pRValue = TLBB_JT_GetProp(index,i)
			local pproperty = i 
			g_EUAttr_Property[i+1] = pproperty;
			local perStr = "#cfff264("..pLevel.." C¤p) +"..pRValue.."(cµng "..pBValue..", ðã giäi phong "..pPercent.."%)"
			local szStr = "#cfff264"..pName..perStr;
			g_EUAttrBefore_Textlist[i+1]:SetText(szStr)
			g_EUAttrBefore_Textlist[i+1]:Show();
			g_EUAttrAfter_Textlist[i+1]:SetText(szStr)
			g_EUAttrBefore_Check[i+1]:SetProperty("Disabled", "False");
			g_EUAttrBefore_Check[i+1]: Show();
			g_EUAttrAfter_Check[i+1]:SetProperty("Disabled", "False"); 
			
		end 
		--¼ÇÂ¼ÏàÍ¬ÊôÐÔ
		GetTheSameProperty();
	else
		EquipAttributeTransfer_Clear()
	end
end
 

 
--=========================================================
-- È¡³ö´°¿ÚÄÚ·ÅÈëµÄÎïÆ·
--=========================================================
function EquipAttributeTransfer_Resume_Equip()
	if this:IsVisible() then
		if g_EquipAttributeTransfer_Item ~= -1 then
			LifeAbility:Lock_Packet_Item(g_EquipAttributeTransfer_Item, 0)
			EquipAttributeTransfer_ItemIcon:SetActionItem(-1)
			g_EquipAttributeTransfer_Item = -1
		end
	end 
end



local EB_FREE_BIND 	= 0;		-- ?????
local EB_BINDED 	= 1;		-- ????
local EB_GETUP_BIND =2			-- ????
local EB_EQUIP_BIND =3			-- ????
--=========================================================
-- È·¶¨Ö´ÐÐ¹¦ÄÜ
--=========================================================
function EquipAttributeTransfer_OK_Clicked() 
	if g_BeforCheckIndex <= -1 or g_AfterCkeckNum <= 0 and g_CurNeedItem <= 0 then
		PushDebugMessage("#{JTFK_1117_27}");	--#H???????????????????????????
		return;
	end 
 	local idx = 1; 
	for i = 1, 3 do  
		if g_EUAttrAfter_Check[i]:GetCheck() == 1 then  
			g_AfterCheckIndex[idx] = i-1;
			idx = idx + 1;  
		elseif i ~= g_BeforCheckIndex then 
			g_AfterCheckIndex[idx] = -1;
			idx = idx + 1;  
		end 
	end  
	if(PlayerPackage:GetItemBindStatusByIndex(g_EquipAttributeTransfer_Item) == 1 ) then	--??????????????? 
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("EquipAttaFuke");
			Set_XSCRIPT_ScriptID(890088);
			Set_XSCRIPT_Parameter(0,g_EquipAttributeTransfer_Item);
			Set_XSCRIPT_Parameter(1,g_BeforCheckIndex-1);
			Set_XSCRIPT_Parameter(2,g_AfterCkeckNum); 
			Set_XSCRIPT_Parameter(3,g_AfterCheckIndex[1]);
			Set_XSCRIPT_Parameter(4,g_AfterCheckIndex[2]); 
			Set_XSCRIPT_ParamCount(5); 
		Send_XSCRIPT();	  
	elseif g_EquipAttributeTransfer_Confirm == 1 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("EquipAttaFuke");
			Set_XSCRIPT_ScriptID(890088);
			Set_XSCRIPT_Parameter(0,g_EquipAttributeTransfer_Item);
			Set_XSCRIPT_Parameter(1,g_BeforCheckIndex-1);
			Set_XSCRIPT_Parameter(2,g_AfterCkeckNum); 
			Set_XSCRIPT_Parameter(3,g_AfterCheckIndex[1]);
			Set_XSCRIPT_Parameter(4,g_AfterCheckIndex[2]); 
			Set_XSCRIPT_ParamCount(5); 
		Send_XSCRIPT();	 
	else
		--±¯¾ç¿ªÊ¼£¬µ¯³öÌáÊ¾
		PushEvent("UI_COMMAND",1000000052); 
	end
end

--=========================================================
-- ¹Ø± ½çÃæ
--=========================================================
function EquipAttributeTransfer_Closed()
	StopCareObject_EquipAttributeTransfer()
	EquipAttributeTransfer_Clear()
	this:Hide()
	return
end

--=========================================================
-- ½çÃæÒþ²Ø
--=========================================================
function EquipAttributeTransfer_OnHiden()
	StopCareObject_EquipAttributeTransfer()
	EquipAttributeTransfer_Clear()
	return
end

--=========================================================
-- ¿ªÊ¼¹ØÐÄNPC£¬
-- ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨ â¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
-- Èç¹ûÓÐµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓÐµÄ¡°¹ØÐÄ¡±
--=========================================================
function BeginCareObject_EquipAttributeTransfer()

	this:CareObject(g_CaredNpc, 1, "EquipAttributeTransfer")
	return
end

--=========================================================
-- Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function StopCareObject_EquipAttributeTransfer()
	this:CareObject(g_CaredNpc, 0, "EquipAttributeTransfer")
	g_CaredNpc = -1
	return
end
 

function EquipAttributeTransfer_Frame_On_ResetPos()
  EquipAttributeTransfer_Frame:SetProperty("UnifiedPosition", g_EquipAttributeTransfer_Frame_UnifiedPosition);
end

--=========================================================
--Ñ¡ÖÐ¸´ÖÆµÄ¾«Í¨ÊôÐÔÀàÐÍ
--========================================================= 
function EquipAttributeTransfer_Before_Clicked(num)  
	--ÏÈÖØÖÃËùÓÐµÄcheck ÒòÎª»¥³âµÄ
	for i = 1, 3 do   
		g_EUAttrBefore_Check[i]:SetCheck(0);
	end 
	g_EUAttrBefore_Check[num]:SetCheck(1);
	--ÉèÖÃÑ¡ÖÐÏî
	g_BeforCheckIndex = num;
	--Ñ¡ÖÐÖ®ºó²ÅÄÜÏÔÊ¾Ìæ»»µÄÀàÐÍÁÐ±í
	local beforePro = g_EUAttr_Property[num];
	local theAction = EnumAction(g_EquipAttributeTransfer_Item, "packageitem") 
	--ÖØÖÃÒ»ÏÂ½çÃæ¼°ÁÙÊ±±äÁ¿
	g_AfterCkeckNum	 = 0;
	g_CurNeedItem    = -1;
	EquipAttributeTransfer_Cost:SetText("");
	
	for j = 0, 2 do 
		local pName, pLevel, pBValue, pPercent, pRValue = TLBB_JT_GetProp(g_EquipAttributeTransfer_Item,j)
		local perStr = "#cfff264("..pLevel.." C¤p) +"..pRValue.."(cµng "..pBValue..", ðã giäi phong "..pPercent.."%)"
		local szStr = "#cfff264"..pName..perStr;
		g_EUAttrAfter_Textlist[j+1]:SetText(szStr)
		JT_NAME[j+1] = pName
	end 
	
	for i = 1, 3 do   
		if beforePro == g_EUAttr_Property[i] then
			g_EUAttrAfter_Check[i]:SetCheck(0);
			g_EUAttrAfter_Check[i]:SetProperty("Disabled", "True");  
		else
			g_EUAttrAfter_Check[i]:SetProperty("Disabled", "False"); 
			g_EUAttrAfter_Check[i]:SetCheck(0);
		end  
		g_EUAttrAfter_Check[i]: Show();
		g_EUAttrAfter_Textlist[i]:Show();
	end 
 
end
 
 
--========================================================= 
----Ñ¡ÖÐÌæ»»µÄ¾«Í¨ÊôÐÔÀàÐÍ 
--========================================================= 
function EquipAttributeTransfer_After_Clicked(num) 
	 --ÅÐ¶ÏÒ»ÏÂ ÊÇ·ñ¸ú¸´ÖÆµÄÊôÐÔÀàÐÍÒ»Ñù Èç¹ûÒ»Ñù²»¿ÉÒÔÑ¡ÁË 
	 local bBeforeStatus = g_EUAttrBefore_Check[num]:GetCheck();
	 if bBeforeStatus == 1 then
		PushDebugMessage("Không nên có th¬ set b·i vì t¾i bøi ")
		return 
	 end
	 -- Èç¹ûÒÑ¾­¹´Ñ¡Á½¸öÁË ¾Í²»×¼ÔÙ¹´Ñ¡ÁË
	 local bAfterStatus = g_EUAttrAfter_Check[num]:GetCheck();
	 if bAfterStatus == 1 and g_AfterCkeckNum == g_TotalCkeckNum then
	 		PushDebugMessage("#{JTFK_1117_28}")		--#H?????2????????????
	 		g_EUAttrAfter_Check[num]:SetCheck(0);
	 		return;
	 end
	 local theAction = EnumAction(g_EquipAttributeTransfer_Item, "packageitem") 
	 --Èç¹ûµ±Ç°ÊÇÑ¡ÖÐ×´Ì¬  ÔÙµã»÷  â¸ÄÎª²»ÊÇÑ¡ÖÐ×´Ì¬
	 if bAfterStatus == 1 then
		local pName,pLevel,pBValue,pPercent,pRValue = TLBB_JT_GetProp(g_EquipAttributeTransfer_Item,num-1);  
		local perStr = "#cfff264("..pLevel.." C¤p) +"..pRValue.."(cµng "..pBValue..", ðã giäi phong "..pPercent.."%)"
		local szStr = "#cfff264"..pName..perStr;
		g_EUAttrAfter_Textlist[num]:SetText(szStr)
		g_AfterCkeckNum = g_AfterCkeckNum + 1;
		g_AfterCheckIndex[g_AfterCkeckNum] = num;
		CalcNeedItemType();
	else 
		local pName, pLevel, pBValue, pPercent, pRValue = TLBB_JT_GetProp(g_EquipAttributeTransfer_Item,num-1)
		local perStr = "#cfff264("..pLevel.." C¤p) +"..pRValue.."(cµng "..pBValue..", ðã giäi phong "..pPercent.."%)"
		local szStr = "#cfff264"..pName..perStr;
		g_EUAttrAfter_Textlist[num]:SetText(szStr)
		g_AfterCkeckNum = g_AfterCkeckNum -1;
		CalcNeedItemType();
	end  
end

--========================================================= 
----Ñ¡ÖÐÌæ»»µÄ¾«Í¨ÊôÐÔÀàÐÍ 
--========================================================= 
function GetTheSameProperty() 
	 for i = 1, 3 do   
		 local iProperty = g_EUAttr_Property[i];
		 for j = 1, 3 do
		 	local jProperty = g_EUAttr_Property[j];
		 	if i ~= j and iProperty == jProperty then
		 		g_TheSameProperty = iProperty;
		 	end
		 end
	end   
end
 
--========================================================= 
----Ñ¡ÖÐÌæ»»µÄ¾«Í¨ÊôÐÔÀàÐÍ 
--========================================================= 
function CalcNeedItemType() 
	--ÏÈÅÐ¶ÏËùÐèÒª¸´¿ÌµÄ×°±¸ÊÇ·ñÓÐÈýÖÖ²»Í¬ÊôÐÔ  âÀïÖØÐÂ¼ÆËãÒ»ÏÂ
	GetTheSameProperty();
	 
	--Èç¹ûÓÐÈýÖÖ²»Í¬ÊôÐÔ
	if g_TheSameProperty == -1 then 
		--Î´Ñ¡Ôñ ÏëÌæ»»µÄÊôÐÔ
		if g_AfterCkeckNum == 0 then		-- ??
			EquipAttributeTransfer_Cost:SetText("");
			g_CurNeedItem = -1; 
			return;
		end
		--Ñ¡ÖÐÒ»¸ö ÏëÌæ»»µÄÊôÐÔ
		if g_AfterCkeckNum == 1 then		-- 1????
			if JT_NAME[1] ==JT_NAME[2] or JT_NAME[2] ==JT_NAME[3]  or JT_NAME[1] == JT_NAME[3] then
				EquipAttributeTransfer_Cost:SetText("#{JTFK_1117_09}".."#{JTFK_1117_11}");  -- #cfff263???????#G1#cfff263?#G????
				g_CurNeedItem = 1;
			else
				EquipAttributeTransfer_Cost:SetText("#{JTFK_1117_09}".."#{JTFK_1117_10}");
				g_CurNeedItem = 1;	--???????
			end
		end
		--Ñ¡ÖÐÁ½¸ö ÏëÌæ»»µÄÊôÐÔ
		if g_AfterCkeckNum == 2 then	  -- 1?????-- 1????
			EquipAttributeTransfer_Cost:SetText("#{JTFK_1117_09}".."#{JTFK_1117_12}");
			g_CurNeedItem = 3;
		end
	end
	--Èç¹ûÓÐÁ½ÖÖÏàÍ¬ÊôÐÔ
	if g_TheSameProperty > -1 then 
		--Î´Ñ¡Ôñ ÏëÌæ»»µÄÊôÐÔ
		if g_AfterCkeckNum == 0 then		-- ??
			EquipAttributeTransfer_Cost:SetText("");
			return;
		end  
		--Ñ¡ÖÐÁ½ÌõÏàÍ¬µÄ¾«Í¨ÊôÐÔ ½«ÁíÍâÒ»Ìõ¾«Í¨ÊôÐÔ¿Ì³ÉÈý¸öÒ»ÑùµÄ  ÐèÒªÒ»¸öÎÞÏàÁéÊ¯
		-- PushDebugMessage("g_EUAttr_Property[g_BeforCheckIndex]"..g_EUAttr_Property[g_BeforCheckIndex])
		-- PushDebugMessage("g_TheSameProperty"..g_TheSameProperty)
		if g_EUAttr_Property[g_BeforCheckIndex] == g_TheSameProperty then 
			EquipAttributeTransfer_Cost:SetText("#{JTFK_1117_09}".."#{JTFK_1117_11}");  -- #cfff263???????#G1#cfff263?#G????
			g_CurNeedItem = 2;
		end
		--Ñ¡Ôñ²»Í¬ÓÚÆäËûÁ½Ìõ¾«Í¨ÊôÐÔµÄÀàÐÍ  
		if g_EUAttr_Property[g_BeforCheckIndex] ~= g_TheSameProperty then
			--½«ÁíÍâÒ»Ìõ¾«Í¨ÊôÐÔÀàÐÍ¸´¿Ì³ÉÎªËùÑ¡ÖÐÀàÐÍÊ±  
			if g_AfterCkeckNum == 1 then		-- 1????
				EquipAttributeTransfer_Cost:SetText("#{JTFK_1117_09}".."#{JTFK_1117_10}");	--#cfff263???????#G1#cfff263?#G???
				g_CurNeedItem = 1;
			end
			if g_AfterCkeckNum == 2 then	  -- 1????? 1????
				EquipAttributeTransfer_Cost:SetText("#{JTFK_1117_09}".."#{JTFK_1117_12}");	--#cfff263???????#G1#cfff263?#G???#cfff263?#G1#cfff263?#G????
				g_CurNeedItem = 3;
			end	 
		end 
	end
	
	
end 
 
 
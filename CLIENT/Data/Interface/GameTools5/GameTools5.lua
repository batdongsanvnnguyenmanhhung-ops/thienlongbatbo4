--×°±¸ÐÞ¸ÄÆ÷ V5 ²ÔÉ½Ñ©¶¨ÖÆ°æ
--Ñ©Îè@WAYLEE 2024-2-14 23:51:04
local g_GameTools5_Frame_UnifiedPosition;
local g_AttrSecond = {};
local g_Conut = 0
local g_max = 0
local StarId = -1
local KongShuId = -1

local StarNameList = {"0 Sao","1 Sao","2 Sao","3 Sao","4 Sao","5 Sao","6 Sao","7 Sao","8 Sao","9 Sao"}
local KongShuNameList = {"0 Kh±ng","1 Kh±ng","2 Kh±ng","3 Kh±ng","4 Kh±ng"}--,"5¿×","6¿×"

local g_Equip_ID = -1 --×°±¸ÏÔÊ¾ID
local g_posBag = -1 --×°±¸Î»ÖÃ

function GameTools5_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("UPDATE_NOTIFY");
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED" ); -- Àë¿ª³¡¾°
end

function GameTools5_OnLoad()
	g_GameTools5_Frame_UnifiedPosition=GameTools5_Frame:GetProperty("UnifiedPosition");
	-- ³õÊ¼»¯±í
	for i = 1, 41 do
		g_AttrSecond[i] = _G["GameTools5_AttrSecondButton"..i]
	end
end

-- »ñÈ¡×°±¸ÀàÐÍºÍ×Ö·û´®
function GameTools5_LuaFnGetBagEquipType(nPos)
    -- ÏÈÈ¡×°±¸µã
    local EquipPoint = LifeAbility:Get_Equip_Point(nPos)
    local EquipNames = {
        [0]  = "Vû khí",
        [1]  = "MÕo TØ",
        [2]  = "Trang phøc th¶i trang",
        [3]  = "Hµ Thü",
        [4]  = "Giày",
        [5]  = "Ðai lßng",
        [6]  = "Nhçn",
        [7]  = "HÕng Liên",
        [8]  = "T÷a kÜ",
        [9]  = "L®nh Bá Vß½ng",-- L®nh bài
        [10] = "Võ h°n",
        [11] = "Nhçn",-- Gi¾i chï thÑ hai
        [12] = "Hµ phù",
        [13] = "Hµ phù",-- Hµ phù thÑ hai
        [14] = "Hµ uy¬n",
        [15] = "Hµ Kiên",
        [16] = "Y phøc",
        [17] = "Ám khí",
        [18] = "Long Vån",
        [21] = "„n Hào Hi®p",
    }
    local Str = EquipNames[EquipPoint] or "Vô danh"
    return EquipPoint, Str
end


function GameTools5_OnEvent(event)
	if(event == "UI_COMMAND" and arg0 == "202004275") then
		GameTools5_Init()
		this:Show();
		
	elseif ( event=="UI_COMMAND" and tonumber(arg0) == 201107281 ) and this:IsVisible() then
		
		--¶þ´Î·ÅÈëµÄ»°£¬ÏÈ½âËøÒÔÇ°µÄ×°±¸
		if g_posBag ~= -1 then
			LifeAbility:Lock_Packet_Item(g_posBag,0); 
		end
		GameTools5_FenYe5:SetCheck(1)
		g_posBag = tonumber(arg1)
		local theAction = EnumAction(g_posBag, "packageitem")
		if theAction:GetID() ~= 0 then
			g_Equip_ID = theAction:GetID()
			GameTools5_Item:SetActionItem(g_Equip_ID)
			--ÏÔÊ¾µÀ¾ßÃû×Ö
			local ItemName = LifeAbility:GetPrescr_Material(theAction:GetDefineID())
			GameTools5_Name:SetText("#c0066ffTên:#G"..ItemName)
--C¤p mang theo
			local nItemLevel = LifeAbility:Get_Equip_Level(g_posBag);
			GameTools5_Level:SetText("#c0066ffC¤p ðµ:#G"..nItemLevel)
--Ði¬m trang b¸
			local EqType1,EqType2 = GameTools5_LuaFnGetBagEquipType(g_posBag)
			GameTools5_EqType:SetText("#c0066ffLoÕi:#G"..EqType2)
			--Type
			GameTools5_EqType2:SetText("#c0066ffÐi¬m trang b¸:#G"..EqType1)
			
			--Ë¢ÐÂµñÎÆÐÅÏ¢
			GameTools5_reDWinfo(g_posBag)
			
			--Ëø¶¨ÎïÆ·
			LifeAbility:Lock_Packet_Item(g_posBag,1);
			
			--´´½¨ÕßÐÅÏ¢
			GameTools5_CreatEdix:SetText( PlayerPackage:GetItemCreator(g_posBag) )
		end
	--µ¥¶ÀË¢ÐÂ±¦Ê¯ÐÅÏ¢
	elseif ( event=="UI_COMMAND" and tonumber(arg0) == 202402112 ) and this:IsVisible() then
		-- ±¦Ê¯ÐÅÏ¢ÏÔÊ¾
		local gems = { PlayerPackage:GetEquipGemInfo(g_posBag) }
		local gemUI = {
			{ btn = GameTools5_Gem1, txt = GameTools5_GeminfoTxt1, edix = GameTools5_GeminfoEdix1 },
			{ btn = GameTools5_Gem2, txt = GameTools5_GeminfoTxt2, edix = GameTools5_GeminfoEdix2 },
			{ btn = GameTools5_Gem3, txt = GameTools5_GeminfoTxt3, edix = GameTools5_GeminfoEdix3 },
			{ btn = GameTools5_Gem4, txt = GameTools5_GeminfoTxt4, edix = GameTools5_GeminfoEdix4 },
		}

		for i, ui in ipairs(gemUI) do
			local gemId = gems[i]
			if gemId ~= nil and gemId > 0 then
				local action = DataPool:CreateActionItemForShow(gemId, 1)
				ui.btn:SetActionItem(action:GetID())
				ui.txt:SetText(LuaFnGetItemName(gemId))
				ui.edix:SetText(gemId)
			else
				ui.btn:SetActionItem(-1)
				ui.txt:SetText("L² tr¯ng không bäo thÕch")
				ui.edix:SetText("")
			end
		end
				
	elseif ( event=="UI_COMMAND" and tonumber(arg0) == 202402111 ) and this : IsVisible() then
	
		--ÐÇ¼¶
		StarId = PlayerPackage:GetItemQual(g_posBag) 
		GameTools5_StarEdix:SetCurrentSelect(StarId)
		
		--Ç¿»¯
		local nEnhanceLevel = PlayerPackage:GetEnhanceLevel(g_posBag) 
		GameTools5_strengthenEdix:SetText(nEnhanceLevel);
		
		--¿×Êý
		KongShuId = PlayerPackage:GetEquipSlot(g_posBag)
		GameTools5_KongShuEdix:SetCurrentSelect(KongShuId);
		
		--Íâ¹ÛID
		local nVisual = PlayerPackage:GetVisualID(g_posBag);
		GameTools5_VisualEdix:SetText(nVisual)
		
		--¸¡¶¯Öµ
		local nFuDong = Get_XParam_INT(2)--PlayerPackage:GetEquipAttrHidden(g_posBag)
		GameTools5_FuDongEdix:SetText(nFuDong)
		
		--µñÎÆÊ£ÓàÊýÁ¿»ñÈ¡
		local DWMaxNum = Get_XParam_INT(0)
		if DWMaxNum > 0 then
			local dwmax = math.floor(DWMaxNum / 10000)
			local dwneed = math.mod(DWMaxNum, 10000)
			GameTools5_DWSum:SetText("#G"..tostring(dwneed).."/"..tostring(dwmax))
			GameTools5_DWSumEdix1:SetText(dwneed)
		else
			GameTools5_DWSumEdix1:SetText(0)
			GameTools5_DWSum:SetText("#GKO/KO")
		end
		
		--×°±¸ID
		local nItemID = PlayerPackage:GetItemTableIndex(g_posBag)
		GameTools5_IDEdix:SetText(nItemID)
		
		--×°±¸¼ø¶¨/°ó¶¨/Ëø¶¨×´Ì¬/Ãú¿Ì/×ÊÖÊ¼ø¶¨
		local status = PlayerPackage:GetItemStatus(g_posBag)
		if LuaFnHasBit(status, 0) == 1 then 
			GameTools5_ZhuangTaiButton1:SetCheck(1) 
		else
			GameTools5_ZhuangTaiButton1:SetCheck(0) 
		end -- °ó¶¨
		if LuaFnHasBit(status, 1) == 1 then 
			GameTools5_ZhuangTaiButton2:SetCheck(1) 
		else
			GameTools5_ZhuangTaiButton2:SetCheck(0) 
		end -- ¼ø¶¨
		if LuaFnHasBit(status, 2) == 1 then 
			GameTools5_ZhuangTaiButton3:SetCheck(1) 
		else
			GameTools5_ZhuangTaiButton3:SetCheck(0) 
		end -- Ëø¶¨
		if LuaFnHasBit(status, 6) == 1 then 
			GameTools5_ZhuangTaiButton4:SetCheck(1) 
		else
			GameTools5_ZhuangTaiButton4:SetCheck(0) 
		end -- Ãú¿Ì
		if LuaFnHasBit(status, 5) == 1 then 
			GameTools5_ZhuangTaiButton5:SetCheck(1) 
		else
			GameTools5_ZhuangTaiButton5:SetCheck(0) 
		end -- ×ÊÖÊ¼ø¶¨
		
		--ÊÇ·ñ¹óÖØ
		local Goods = "#cFF0000Quý tr÷ng"
		if Get_XParam_INT(1) == 0 then
			Goods = "#GKhông quý tr÷ng"
		end
		GameTools5_Goods:SetText("#c0066ffPh¦m ch¤t: "..Goods)
			
		--ÄÍ¾Ã¶È
		local nDurValue,nDurMaxValue = PlayerPackage:GetEquipDurValue(g_posBag)
		GameTools5_DurValueEdix:SetText(nDurValue)
		GameTools5_MaxDurValueEdix:SetText(nDurMaxValue)
		
		--Ê£Óà¿ÉÐÞÀí´ÎÊý
		local nXiuLi = PlayerPackage:GetFaileTimes(g_posBag)
		GameTools5_XiuLiCountEdix:SetText(nXiuLi)
		
		--ÊôÐÔÌõÊý
		local nTiaoShu = PlayerPackage:GetEquipAttrCount(g_posBag)
		GameTools5_ChongXiEdix:SetText(nTiaoShu)
		
		--ÊôÐÔÀàÐÍ
		local nDataValueA, nDataValueB = PlayerPackage:GetEquipAttr(g_posBag)
		local _, _, AllValueA = LuaFnCalculateAttributesAEx(nDataValueA)
		local _, _, AllValueB = LuaFnCalculateAttributesBEx(nDataValueB)
		g_Conut = 0

		for i = 1, 26 do
			if AllValueA[i] ~= nil then
				g_AttrSecond[i]:SetCheck(1)
				g_Conut = g_Conut + 1
			else
				g_AttrSecond[i]:SetCheck(0)
			end
		end

		for i = 1, 15 do
			if AllValueB[i] ~= nil then
				g_AttrSecond[26 + i]:SetCheck(1)
				g_Conut = g_Conut + 1
			else
				g_AttrSecond[26 + i]:SetCheck(0)
			end
		end

		if g_Conut <= 16 then
			GameTools5_YiXuanTXT:SetText("#GÐã ch÷n " .. g_Conut .. " LoÕi thuµc tính")
		else
			GameTools5_YiXuanTXT:SetText("#cFF0000Ðã ch÷n " .. g_Conut .. " LoÕi thuµc tính")
		end
		
		local apt1 = PlayerPackage:GetAptitude(g_posBag, 0)
		local apt2 = PlayerPackage:GetAptitude(g_posBag, 1)
		local apt3 = PlayerPackage:GetAptitude(g_posBag, 2)
		local apt4 = PlayerPackage:GetAptitude(g_posBag, 3)
		local apt5 = PlayerPackage:GetAptitude(g_posBag, 4)
		local apt6 = PlayerPackage:GetAptitude(g_posBag, 5)

		GameTools5_ZiZhiPinZhi_NumericalValue1:SetText(apt1)
		GameTools5_ZiZhiPinZhi_NumericalValue2:SetText(apt2)
		GameTools5_ZiZhiPinZhi_NumericalValue3:SetText(apt3)
		GameTools5_ZiZhiPinZhi_NumericalValue4:SetText(apt4)
		GameTools5_ZiZhiPinZhi_NumericalValue5:SetText(apt5)
		GameTools5_ZiZhiPinZhi_NumericalValue6:SetText(apt6)

		GameTools5_ZiZhiPinZhi1:SetPosition(apt1 / 255)
		GameTools5_ZiZhiPinZhi2:SetPosition(apt2 / 255)
		GameTools5_ZiZhiPinZhi3:SetPosition(apt3 / 255)
		GameTools5_ZiZhiPinZhi4:SetPosition(apt4 / 255)
		GameTools5_ZiZhiPinZhi5:SetPosition(apt5 / 255)
		GameTools5_ZiZhiPinZhi6:SetPosition(apt6 / 255)
		
		--´´½¨ÕßÐÅÏ¢
		nStr = PlayerPackage:GetItemCreator(g_posBag)	
		GameTools5_CreatEdix:SetText(nStr)
		
		-- ±¦Ê¯ÐÅÏ¢ÏÔÊ¾
		local gems = { PlayerPackage:GetEquipGemInfo(g_posBag) }
		local gemUI = {
			{ btn = GameTools5_Gem1, txt = GameTools5_GeminfoTxt1, edix = GameTools5_GeminfoEdix1 },
			{ btn = GameTools5_Gem2, txt = GameTools5_GeminfoTxt2, edix = GameTools5_GeminfoEdix2 },
			{ btn = GameTools5_Gem3, txt = GameTools5_GeminfoTxt3, edix = GameTools5_GeminfoEdix3 },
			{ btn = GameTools5_Gem4, txt = GameTools5_GeminfoTxt4, edix = GameTools5_GeminfoEdix4 },
		}

		for i, ui in ipairs(gemUI) do
			local gemId = gems[i]
			if gemId and gemId > 0 then
				local action = DataPool:CreateActionItemForShow(gemId, 1)
				ui.btn:SetActionItem(action:GetID())
				ui.txt:SetText(LuaFnGetItemName(gemId))
				ui.edix:SetText(gemId)
			else
				ui.btn:SetActionItem(-1)
				ui.txt:SetText("L² tr¯ng không bäo thÕch")
				ui.edix:SetText("")
			end
		end
		
		--Ë¢ÐÂµñÎÆÐÅÏ¢
		GameTools5_reDWinfo(g_posBag)
	end
	local theAction = EnumAction(g_posBag, "packageitem")
	if theAction:GetID() ~= 0 then
		g_Equip_ID = theAction:GetID()
		GameTools5_Item:SetActionItem(g_Equip_ID)
	end
	if (event == "ADJEST_UI_POS" ) then
		GameTools5_Frame_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		GameTools5_Frame_On_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED" ) then
        this:Hide()	
	end
end

function GameTools5_Init()
	--ÏÈÇå¿Õµ±Ç°ÁÐ±í
	GameTools5_StarEdix:ResetList()
	for i = 1, table.getn(StarNameList) do
		GameTools5_StarEdix:AddTextItem(StarNameList[i], i)
	end	
	
	GameTools5_KongShuEdix:ResetList()
	for i = 1, table.getn(KongShuNameList) do
		GameTools5_KongShuEdix:AddTextItem(KongShuNameList[i], i)
	end	
end

-- Ë¢ÐÂµñÎÆÐÅÏ¢
function GameTools5_reDWinfo(g_posBag)
	local dwId,dwlevel = LifeAbility:GetEquitDiaowenID(g_posBag)
	local DWname = "Không ðiêu vån"
	local str = "Không gia tång"
	if tonumber(dwId) == -2 then
		dwId = "Ðiêu Vån ID tr¯ng"
	else
		DWname = LuaFnGetItemName( dwId )
		local msg1,msg2 = LifeAbility:GetEquipDiaowen_AttrName(g_posBag)
		local attrnum = LifeAbility:GetDWAttrbyDWID(dwId - 30110000)
		str = ScriptGlobal_Format("#{DWSJ_141202_59}",msg1,attrnum)-- Thuµc Tính Ðiêu Vån
	end
	GameTools5_DWinfoEdix1:SetText(dwId)--ID ðiêu vån
	GameTools5_DWinfoTxt1:SetText("#G"..DWname.."#r C¤p B§c: "..dwlevel)-- Tên Ðiêu Vån
	GameTools5_DWattrTxt1:SetText(str)
end

function GameTools5_ListBox_Selected()
	local str
	str,StarId = GameTools5_StarEdix:GetCurrentSelect()
	StarId = StarId - 1
end
function VIP_EquipItem_KongShuListBox_Selected()
	local str
	str,KongShuId = GameTools5_KongShuEdix:GetCurrentSelect()
	KongShuId = KongShuId - 1
end

function GameTools5_Frame_On_ResetPos()
	GameTools5_Frame:SetProperty("UnifiedPosition", g_GameTools5_Frame_UnifiedPosition);
end

--Ë¢ÐÂÊôÐÔÌõÊý
function GameTools5_Clicked()
	g_Conut = 0
	for i = 1,41 do
		if g_AttrSecond[i]:GetCheck() == 1 then
			g_Conut = g_Conut + 1
		end
	end
	if g_Conut <= 16 then
		GameTools5_YiXuanTXT:SetText("#G ðã ch÷n "..g_Conut.." LoÕi thuµc tính");
	else
		GameTools5_YiXuanTXT:SetText("#cFF0000 ðã ch÷n "..g_Conut.." LoÕi thuµc tính");
	end
end


--SØa c¤p sao
function GameTools5_Star_Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,2)--Type loÕi sØa ð±i
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,tonumber(StarId))
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
	PushDebugMessage("sØa ð±i c¤p sao thành công")
end


--ÐÞ¸ÄÇ¿»¯
function GameTools5_strengthen_Clicked()
	local nNum = GameTools5_strengthenEdix:GetText()
	if nNum == nil or nNum == ""  then
		PushDebugMessage("hãy viªt c¤p cß¶ng hóa ngß½i c¥n trß¾c")
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,3)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,tonumber(nNum))
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
	PushDebugMessage("sØa ð±i cß¶ng hóa thành công")
end


--SØa ð±i s¯ l²
function GameTools5_KongShu_Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,4)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,tonumber(KongShuId))
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
	PushDebugMessage("SØa s¯ l² thành công")
end

function GameTools5_ZiZhiPinZhi_OK_Clicked()
	
	local a1 = GameTools5_ZiZhiPinZhi_NumericalValue1:GetText()
	local b1 = GameTools5_ZiZhiPinZhi_NumericalValue2:GetText()
	local a2 = GameTools5_ZiZhiPinZhi_NumericalValue3:GetText()
	local b2 = GameTools5_ZiZhiPinZhi_NumericalValue4:GetText()
	local a3 = GameTools5_ZiZhiPinZhi_NumericalValue5:GetText()
	local b3 = GameTools5_ZiZhiPinZhi_NumericalValue6:GetText()
		
	local num1 = merge_numbers(a1, b1)
	local num2 = merge_numbers(a2, b2)
	local num3 = merge_numbers(a3, b3)

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,5)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,num1)
		Set_XSCRIPT_Parameter(3,num2)
		Set_XSCRIPT_Parameter(4,num3)
		Set_XSCRIPT_ParamCount(5)
	Send_XSCRIPT()
	PushDebugMessage("SØa tß ch¤t thành công")
end

function merge_numbers(a, b)
    local a_str = string.format("%03d", a)-- Thao tác b± sung s¯ không,Ðäm bäo a có hai chæ s¯
    local b_str = string.format("%03d", b)-- Thao tác b± sung s¯ không,Ðäm bäo b là s¯ có hai chæ s¯
    local merged_number =a_str .. b_str -- Chuy¬n hai s¯ thành chu²i ký tñ r°i ghép lÕi
    if string.len(merged_number) > 6 then
        return "Ðµ dài s¯ sau khi hþp nh¤t vßþt quá phÕm vi" 
    else
        return tonumber(merged_number)
    end
end

--SØa ð±i ID ngoÕi hình
function GameTools5_Visual_Clicked()
	local nVisual = GameTools5_VisualEdix:GetText()
	if nVisual == nil or nVisual == ""  then
		PushDebugMessage("ID ngoÕi quan ði«n sai")
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,6)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,tonumber(nVisual))
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
	PushDebugMessage("Chïnh sØa ngoÕi quan trang b¸ thành công")
end

--SØa thông tin ngß¶i tÕo
function GameTools5_Creat_Clicked(index)
	if index == 1 then
	
	elseif index == 2 then
		local text = GameTools5_CreatEdix:GetText()
-- Ch£n t× khóa phòng thü @WAYLEE
		Talk:SendChatMessage("near", 
		string.format("&SYSDATA&,%s,%s,%s,%s,%s",
			("666660"),
			("ModifyEquip"),
			("7"),
			(g_posBag),
			(text)
			)
		);
	end
end

--SØa ð±i dao ðµng thuµc tính
function GameTools5_FuDong_Clicked()
	local text = GameTools5_FuDongEdix:GetText()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,8)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,tonumber(text))
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
	PushDebugMessage("Chïnh sØa ngoÕi quan trang b¸ thành công")
end

--SØa ID trang b¸
function GameTools5_ID_Clicked()
	local text = GameTools5_IDEdix:GetText()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,10)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,tonumber(text))
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
	PushDebugMessage("Thay ð±i ID trang b¸ thành công")
end

--SØa bäo thÕch
function GameTools5_Geminfo_Clicked(nIndex)
	local GemID = 0
	if nIndex == 1 then
		GemID = tonumber(GameTools5_GeminfoEdix1:GetText())
	elseif nIndex == 2 then
		GemID = tonumber(GameTools5_GeminfoEdix2:GetText())
	elseif nIndex == 3 then
		GemID = tonumber(GameTools5_GeminfoEdix3:GetText())
	elseif nIndex == 4 then
		GemID = tonumber(GameTools5_GeminfoEdix4:GetText())
	end
	if GemID == nil then
		GemID = 0
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,11)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,nIndex)
		Set_XSCRIPT_Parameter(3,GemID)-- bäo thÕch ID
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

--SØa ðµ b«n trang b¸
function GameTools5_DurValue_Clicked()
	local nNum = tonumber(GameTools5_DurValueEdix:GetText())
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,12)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,nNum)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

--SØa gi¾i hÕn ðµ b«n
function GameTools5_MaxDurValue_Clicked()
	local nNum = tonumber(GameTools5_MaxDurValueEdix:GetText())
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,14)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,nNum)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

--Nhân bän trang b¸
function GameTools5_KeLong_Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,15)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

--T¦y luy®n trang b¸
function GameTools5_ChongXi_Clicked(index)
	if index == 1 then
		local nNum = tonumber(GameTools5_ChongXiEdix:GetText())
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("ModifyEquip")
			Set_XSCRIPT_ScriptID(666660)
			Set_XSCRIPT_Parameter(0,16)--Type sØa ð±i loÕi hình
			Set_XSCRIPT_Parameter(1,g_posBag)
			Set_XSCRIPT_Parameter(2,nNum)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	elseif index == 2 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("ModifyEquip")
			Set_XSCRIPT_ScriptID(666660)
			Set_XSCRIPT_Parameter(0,17)--Type sØa ð±i loÕi hình
			Set_XSCRIPT_Parameter(1,g_posBag)
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	end
end

--S¯ l¥n sØa chæa
function GameTools5_XiuLiCount_Clicked()
	local nNum = tonumber(GameTools5_XiuLiCountEdix:GetText())
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,13)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,nNum)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

--SØa ID ðiêu vån
function GameTools5_DWinfo_Clicked(nIdnex)
	if nIdnex == 1 then
		local nNum = tonumber(GameTools5_DWinfoEdix1:GetText())
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("ModifyEquip")
			Set_XSCRIPT_ScriptID(666660)
			Set_XSCRIPT_Parameter(0,18)--Type sØa ð±i loÕi hình
			Set_XSCRIPT_Parameter(1,g_posBag)
			Set_XSCRIPT_Parameter(2,nNum)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	else
-- SØa ð±i s¯ lßþng ðiêu vån còn lÕi
		local nNum = tonumber(GameTools5_DWSumEdix1:GetText())
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("ModifyEquip")
			Set_XSCRIPT_ScriptID(666660)
			Set_XSCRIPT_Parameter(0,19)--Type sØa ð±i loÕi hình
			Set_XSCRIPT_Parameter(1,g_posBag)
			Set_XSCRIPT_Parameter(2,nNum)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	end
end

--Làm m¾i ði¬m bäo thÕch
-- function GameTools5_Geminfo_ShuaXin_Clicked()
	-- PushDebugMessage("ChÑc nång chßa ðßþc viªt")
-- end

--Ð÷c thông tin trang b¸
function GameTools5_DuQu_Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ReadiEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,g_posBag) --Pos
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
	PushDebugMessage("Ð÷c dæ li®u trang b¸ thành công")
end

function GameTools5_ZhuangTaiClicked()
-- Tích ch÷n,TÕm th¶i không c¥n thao tác gì
end

function GameTools5_ZhuangTai_Clicked()
-- Phß½ng án ßu hóa
	local CheckA, CheckB = 0, 1
	local nCheck1 = tonumber(GameTools5_ZhuangTaiButton1:GetCheck())-- ðã ràng buµc
	local nCheck2 = tonumber(GameTools5_ZhuangTaiButton2:GetCheck())--Ðã giám ð¸nh
	local nCheck3 = tonumber(GameTools5_ZhuangTaiButton3:GetCheck())-- ðã khóa
	CheckA = nCheck1 * 1 + nCheck2 * 2 + nCheck3 * 4

	local nCheck4 = tonumber(GameTools5_ZhuangTaiButton4:GetCheck())-- ðã kh¡c minh
	local nCheck5 = tonumber(GameTools5_ZhuangTaiButton5:GetCheck())--Tß ch¤t ðã giám ð¸nh
	CheckB = 1 + nCheck4 * 4 + nCheck5 * 2

	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,9)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,CheckA)
		Set_XSCRIPT_Parameter(3,CheckB)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
	PushDebugMessage("TrÕng thái ðã lßu thành công")
end

--hüy bö t¤t cä hÕng møc ðã ch÷n
function GameTools5_QuXiao_Clicked()
-- Hüy tích ch÷n
	for i = 1,41 do
		g_AttrSecond[i]:SetCheck(0)
	end
	GameTools5_YiXuanTXT:SetText("#G Ðã ch÷n 0 loÕi thuµc tính");
	PushDebugMessage("Ðã hüy t¤t cä lña ch÷n")
end

function GameTools5ZiZhiPinZhi1_Change()
	local temp = GameTools5_ZiZhiPinZhi_NumericalValue1:GetText();
	if(temp == "" ) then
		return;
	end;
	if(tonumber(temp) > 255) then
		temp = 255;
	end
	temp = tonumber(temp);
	GameTools5_ZiZhiPinZhi1:SetPosition(temp/255);
end
function GameTools5ZiZhiPinZhi2_Change()
	local temp = GameTools5_ZiZhiPinZhi_NumericalValue2:GetText();
	if(temp == "" ) then
		return;
	end;
	if(tonumber(temp) > 255) then
		temp = 255;
	end
	temp = tonumber(temp);
	GameTools5_ZiZhiPinZhi2:SetPosition(temp/255);
end
function GameTools5ZiZhiPinZhi3_Change()
	local temp = GameTools5_ZiZhiPinZhi_NumericalValue3:GetText();
	if(temp == "" ) then
		return;
	end;
	if(tonumber(temp) > 255) then
		temp = 255;
	end
	temp = tonumber(temp);
	GameTools5_ZiZhiPinZhi3:SetPosition(temp/255);
end
function GameTools5ZiZhiPinZhi4_Change()
	local temp = GameTools5_ZiZhiPinZhi_NumericalValue4:GetText();
	if(temp == "" ) then
		return;
	end;
	if(tonumber(temp) > 255) then
		temp = 255;
	end
	temp = tonumber(temp);
	GameTools5_ZiZhiPinZhi4:SetPosition(temp/255);
end
function GameTools5ZiZhiPinZhi5_Change()
	local temp = GameTools5_ZiZhiPinZhi_NumericalValue5:GetText();
	if(temp == "" ) then
		return;
	end;
	if(tonumber(temp) > 255) then
		temp = 255;
	end
	temp = tonumber(temp);
	GameTools5_ZiZhiPinZhi5:SetPosition(temp/255);
end
function GameTools5ZiZhiPinZhi6_Change()
	local temp = GameTools5_ZiZhiPinZhi_NumericalValue6:GetText();
	if(temp == "" ) then
		return;
	end;
	if(tonumber(temp) > 255) then
		temp = 255;
	end
	temp = tonumber(temp);
	GameTools5_ZiZhiPinZhi6:SetPosition(temp/255);
end

function GameTools5_SliderChanged1()
	local temp = GameTools5_ZiZhiPinZhi1:GetPosition();
	temp = temp * 255;
	GameTools5_ZiZhiPinZhi_NumericalValue1:SetText(temp);
end
function GameTools5_SliderChanged2()
	local temp = GameTools5_ZiZhiPinZhi2:GetPosition();
	temp = temp * 255;
	GameTools5_ZiZhiPinZhi_NumericalValue2:SetText(temp);
end
function GameTools5_SliderChanged3()
	local temp = GameTools5_ZiZhiPinZhi3:GetPosition();
	temp = temp * 255;
	GameTools5_ZiZhiPinZhi_NumericalValue3:SetText(temp);
end
function GameTools5_SliderChanged4()
	local temp = GameTools5_ZiZhiPinZhi4:GetPosition();
	temp = temp * 255;
	GameTools5_ZiZhiPinZhi_NumericalValue4:SetText(temp);
end
function GameTools5_SliderChanged5()
	local temp = GameTools5_ZiZhiPinZhi5:GetPosition();
	temp = temp * 255;
	GameTools5_ZiZhiPinZhi_NumericalValue5:SetText(temp);
end
function GameTools5_SliderChanged6()
	local temp = GameTools5_ZiZhiPinZhi6:GetPosition();
	temp = temp * 255;
	GameTools5_ZiZhiPinZhi_NumericalValue6:SetText(temp);
end

--Tháo trang b¸
function GameTools5_XieXia()
	GameTools5_Item:SetActionItem(-1)
	LifeAbility:Lock_Packet_Item(g_posBag,0); 
end
function GameTools5_Close()
-- m· khóa
	LifeAbility:Lock_Packet_Item(g_posBag,0); 
	this:Hide()
end

--Chuy¬n ð±i giao di®n TAB
function GameTools5_ChangeTabIndex( nIndex )
 local nUI = 0
	if 1 == nIndex then
		nUI = 20200427
	elseif 2 == nIndex then
		nUI = 202004272
	elseif 3 == nIndex then
		nUI = 202004273
	elseif 4 == nIndex then
		nUI = 202004274
	elseif 5 == nIndex then
		-- nUI = 202004275
		return
	elseif 6 == nIndex then
		nUI = 202004276
	elseif 7 == nIndex then
		nUI = 316022021
	end
	if nUI ~= 0 then
		PushEvent("UI_COMMAND", nUI)
		this:Hide();
	end
end

-- tính t±ng h® th§p løc phân cüa thuµc tính A và thuµc tính B
function LuaFnCalculateAttributesHex(g_AttrSecond)
	local attributesA = {
		[1] = 0x1,-- Huyªt thßþng hÕn (Gi¾i hÕn máu)
		[2] = 0x2,-- TÖ l® ph¥n tråm máu t¯i ða
		[3] = 0x8,-- Gi¾i hÕn khí
		[4] = 0x10,-- ph¥n tråm khí thßþng hÕn
		[5] = 0x40,-- Bång công kích
		[6] = 0x80,-- Kháng bång
		[7] = 0x200,-- Höa công
		[8] = 0x400,-- Kháng Höa
		[9] = 0x1000,-- Huy«n công
		[10] = 0x2000,-- Kháng huy«n
		[11] = 0x8000,-- Ðµc công
		[12] = 0x10000,-- Kháng ðµc
		[13] = 0x40000,-- T¤t cä kháng tính
		[14] = 0x80000,-- T¤n công ngoÕi công
		[15] = 0x100000,-- TÖ l® ph¥n tråm ngoÕi công công kích c½ bän
		[16] = 0x200000,-- TÖ l® ph¥n tråm t¤n công ngoÕi công c½ bän cüa vû khí
		[17] = 0x400000,-- Phòng thü ngoÕi công
		[18] = 0x800000,-- c½ bän ngoÕi công phòng ngñ ph¥n tråm
		[19] = 0x1000000,-- TÖ l® ph¥n tråm phòng thü ngoÕi công c½ bän cüa phòng cø
		[20] = 0x2000000,-- TÖ l® ph¥n tråm giäm thß½ng t±n ngoÕi công
		[21] = 0x4000000,-- Nµi công công kích
		[22] = 0x8000000,-- TÖ l® ph¥n tråm t¤n công nµi công c½ bän
		[23] = 0x10000000,-- TÖ l® ph¥n tråm t¤n công nµi công c½ bän cüa vû khí
		[24] = 0x20000000,-- nµi công phòng ngñ
		[25] = 0x40000000,-- TÖ l® ph¥n tråm phòng thü nµi công c½ bän
		[26] = 0x80000000,-- TÖ l® ph¥n tråm phòng ngñ nµi công c½ bän cüa phòng cø
	}
	local attributesB = {
		[1] = 0x1,-- Tri®t tiêu nµi công sát thß½ng
		[2] = 0x8,-- M®nh trung (Chính xác)
		[3] = 0x10,-- né tránh
		[4] = 0x20,-- Hµi tâm
		[5] = 0x400,-- Lñc lßþng
		[6] = 0x800,-- Linh khí
		[7] = 0x1000,-- Th¬ lñc
		[8] = 0x2000,-- Ð¸nh lñc
		[9] = 0x4000,-- Thân pháp
		[10] = 0x8000,-- Hµi tâm phòng ngñ
		[11] = 0x10000,-- T¤t cä thuµc tính
		[12] = 0x400000,-- Bö qua kháng bång cüa møc tiêu
		[13] = 0x800000,-- Bö qua kháng höa cüa møc tiêu
		[14] = 0x1000000,-- Bö qua kháng huy«n cüa møc tiêu
		[15] = 0x2000000,-- Bö qua kháng ðµc cüa møc tiêu
	}

	g_max = 0
	g_Conut = 0
    local sumA, sumB = 0, 0
-- Tính t±ng thuµc tính A
    for i = 1, 26 do
        if g_AttrSecond[i] and g_AttrSecond[i]:GetCheck() == 1 then
            sumA = LuaFnBitOr(sumA, attributesA[i])
			g_Conut = g_Conut + 1
			if i == 26 then
				g_max = 9999
			end
        end
    end

-- Tính t±ng thuµc tính B
    for i = 27, 41 do
        if g_AttrSecond[i] and g_AttrSecond[i]:GetCheck() == 1 then
            sumB = LuaFnBitOr(sumB, attributesB[i - 26]) 
			g_Conut = g_Conut + 1
        end
    end
    return sumA, sumB
end

--GØi dæ li®u
function GameTools5_OK_Clicked()
	if g_Conut == 0 then
		PushDebugMessage("Ít nh¤t ch÷n mµt loÕi thuµc tính")
		return
	elseif g_Conut > 16 then
		PushDebugMessage("T¯i ða ch÷n 16 thuµc tính, Hãy hüy bö mµt s¯ thuµc tính.")
		return
	end
	
	local sumA, sumB = LuaFnCalculateAttributesHex(g_AttrSecond)

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ModifyEquip")
		Set_XSCRIPT_ScriptID(666660)
		Set_XSCRIPT_Parameter(0,1)--Type sØa ð±i loÕi hình
		Set_XSCRIPT_Parameter(1,g_posBag)
		Set_XSCRIPT_Parameter(2,sumA)
		Set_XSCRIPT_Parameter(3,sumB)
		Set_XSCRIPT_Parameter(4,g_max)-- Ðánh d¤u vßþt 2,1 tÖ
		Set_XSCRIPT_ParamCount(5)
	Send_XSCRIPT()
	
end


--Thuµc tính A: Tính toán thuµc tính trang b¸ tß½ng Ñng h® th§p løc phân
function LuaFnCalculateAttributesAEx(hexInputA)
-- V¸ trí loÕi thuµc tính: 225-232
-- Giá tr¸ th§p løc phân tß½ng Ñng v¾i thuµc tính
    local attributesA = {
        {name = "Gi¾i hÕn máu", value = 1},
        {name = "Ph¥n tråm gi¾i hÕn máu", value = 2},
        {name = "Gi¾i hÕn khí", value = 8},
        {name = "Ph¥n tråm gi¾i hÕn khí", value = 22},
        {name = "Bång công", value = 64},
        {name = "Kháng Bång", value = 128},
        {name = "Höa công", value = 512},
        {name = "Kháng Höa", value = 1024},
        {name = "Công kích Huy«n", value = 4096},
        {name = "Kháng Huy«n", value = 8192},
        {name = "Ðµc công", value = 32768},
        {name = "Kháng Ðµc", value = 65536},
        {name = "T¤t cä kháng tính", value = 262144},
        {name = "NgoÕi công t¤n công", value = 524288},
        {name = "Ph¥n tråm t¤n công ngoÕi công c½ bän", value = 1048576},
        {name = "Ph¥n tråm t¤n công ngoÕi công c½ bän vû khí", value = 2097152},
        {name = "NgoÕi thü", value = 4194304},
        {name = "TÖ l® ph¥n tråm Phòng ngñ NgoÕi công c½ bän", value = 8388608},
        {name = "Ph¥n tråm phòng ngñ ngoÕi công c½ bän cüa phòng cø", value = 16777216},
        {name = "Ph¥n tråm tri®t tiêu sát thß½ng ngoÕi công", value = 33554432},
        {name = "Nµi công t¤n công", value = 67108864},
        {name = "Ph¥n tråm t¤n công nµi công c½ bän", value = 134217728},
        {name = "TÖ l® ph¥n tråm T¤n công Nµi công c½ bän cüa vû khí", value = 268435456},
        {name = "Nµi thü", value = 536870912},
        {name = "Tï l® phòng ngñ nµi công c½ bän", value = 1073741824},
        {name = "TÖ l® % Phòng ngñ Nµi công c½ bän cüa Phòng cø", value = 2147483648},
    }

    local num = hexInputA
    local count =0 -- Dùng ð¬ ðªm thuµc tính ðã bao g°m
	local ReturnValue = {}
	local AllValue = {}
    for i = 1, table.getn(attributesA) do
        local attr = attributesA[i]
        if LuaFnBitAnd(num, attr.value) ~= 0 then
            count = count + 1
			ReturnValue[count] = attr.name
			AllValue[i] = attr.name
		else
			AllValue[i] = nil
        end
		
    end
	return ReturnValue,count,AllValue
end

-- Thuµc tính B: Tính toán thuµc tính trang b¸ tß½ng Ñng v¾i h® th§p løc phân
--Lßu ý loÕi thuµc tính,s¯ dòng thuµc tính phäi tß½ng Ñng mµt mµt
function LuaFnCalculateAttributesBEx(hexInputB)
-- V¸ trí loÕi thuµc tính: 225-232
-- Giá tr¸ th§p løc phân tß½ng Ñng v¾i thuµc tính
	local attributesB = {
        {name = "Tri®t tiêu nµi công sát thß½ng", value = 1},
        {name = "Chính xác", value = 8},
        {name = "Né tránh", value = 16},
        {name = "Hµi tâm", value = 32},
        {name = "Cß¶ng lñc", value = 1024},
        {name = "Nµi lñc", value = 2048},
        {name = "Th¬ lñc", value = 4096},
        {name = "Trí lñc", value = 8192},
        {name = "Thân pháp", value = 16384},
        {name = "Phòng thü hµi tâm", value = 32768},
        {name = "T¤t cä thuµc tính", value = 65536},
        {name = "Bö qua kháng bång cüa møc tiêu", value = 4194304},
        {name = "Bö qua kháng höa cüa møc tiêu", value = 8388608},
        {name = "Bö qua Kháng Huy«n cüa møc tiêu", value = 16777216},
        {name = "Bö qua kháng ðµc cüa møc tiêu", value = 33554432},
       
    }

    local num = hexInputB
    local count =0 -- Dùng ð¬ ðªm thuµc tính ðã bao g°m
	local ReturnValue = {}
	local AllValue = {}
    for i = 1, table.getn(attributesB) do
        local attr = attributesB[i]
        if LuaFnBitAnd(num, attr.value) ~= 0 then
            count = count + 1
			ReturnValue[count] = attr.name
			AllValue[i] = attr.name
		else
			AllValue[i] = nil	
        end
    end
	return ReturnValue,count,AllValue
end

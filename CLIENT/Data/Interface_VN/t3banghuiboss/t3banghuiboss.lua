-- author: wanghongao

local MAX_OBJ_DISTANCE = 5.0
local g_Item_Pos = -1
local g_ObjCared = -1
local g_T3BangHuiBoss_Frame_UnifiedPosition
local g_UI_Type = 0   -- 1£ºÎïÆ·¶Ò»»£»2£ºÎïÆ·ÉÏ¼Ü

local g_Confirm_Flags = {
	0,  -- ¶Ò»»¶þ´ÎÈ·ÈÏ±ê¼Ç
	0   -- ÉÏ¼Ü¶þ´ÎÈ·ÈÏ±ê¼Ç
}

local g_UsableItemIDs = {
	{
		38005010,  -- Ä§×ð»êÎä¶Ò»»È¯
		38005011,  -- ÐÇÑÒÐþ¾§¶Ò»»È¯
		38005012,  -- ¹¥ÊØ¼æ±¸²ÐÓ¡¶Ò»»È¯
		38005013,  -- Á÷¹âÇ§»ú¶Ò»»È¯
		38005014,  -- ÖØÂ¥Óñ¶Ò»»È¯
		38005015,  -- ÖØÂ¥½ä¶Ò»»È¯
		38005016   -- ½ðÉ«ÃØ¼¼£º¹¥ÊØ¼æ±¸¶Ò»»È¯
	},
	-- ¿ÉÉÏ¼ÜÎïÆ·Õ¹Ê¾ID£¨Ë³ÐòÐëÓëÉÏ±íÒ»Ò»¶ÔÓ¦£©
	{
		39920319,  -- Ä§×ð»êÎä
		39922899,  -- ÐÇÑÒÐþ¾§
		39922900,  -- ¹¥ÊØ¼æ±¸²ÐÓ¡
		39922423,  -- Á÷¹âÇ§¼«
		39922901,  -- ÖØÂ¥Óñ
		39922902,  -- ÖØÂ¥½ä
		39922634,  -- ½ðÉ«ÃØ¼¼£º¹¥ÊØ¼æ±¸
	},
	-- ¶Ò»»ºó/Êµ¼ÊÉÏ¼Ü µÄÎïÆ·ID£¨Ë³ÐòÐëÓëÉÏ±íÒ»Ò»¶ÔÓ¦£©
	{
		38000539,  -- Ä§×ð»êÎä
	    38004960,  -- ÐÇÑÒÐþ¾§
		38005055,  -- ÃØ¼¼ËéÆ¬
		34000050,  -- Á÷¹âÇ§»ú
		10423026,  -- ÖØÂ¥Óñ
		10422150,  -- ÖØÂ¥½ä
		38004620  -- ½ðÉ«ÃØ¼¼£º¹¥ÊØ¼æ±¸
	}
}


function T3BangHuiBoss_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT", false)
	this:RegisterEvent("UPDATE_T3BANGHUIBOSS_PAINT", false)
	-- this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	-- this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)

	-- this:RegisterEvent("PROGRESSBAR_SHOW")
	-- this:RegisterEvent("OPEN_STALL_SALE")

	this:RegisterEvent("ADJEST_UI_POS", false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED", false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", false)
end

function T3BangHuiBoss_OnLoad()
	g_T3BangHuiBoss_Frame_UnifiedPosition = T3BangHuiBoss_Frame:GetProperty("UnifiedPosition")
end

function T3BangHuiBoss_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 79005601 then
		local op = Get_XParam_INT(0)

		-- ·ÅÈëµÀ¾ß
		if op == 100 then
			T3BangHuiBoss_PutInItem(Get_XParam_INT(1), Get_XParam_INT(2))
			return
		-- ¶Ò»»¶þ´ÎÈ·ÈÏ
		elseif op == 201 then
			local str = Get_XParam_STR(0)
			MessageBoxSelf3("T3BangHuiBoss_OnComfirmedBack1", {["Content"] = str, ["Type"] = "Ok"})
			return
		-- ÉÏ¼Ü¶þ´ÎÈ·ÈÏ
		elseif op == 202 then
			local str = Get_XParam_STR(0)
			MessageBoxSelf3("T3BangHuiBoss_OnComfirmedBack2", {["Content"] = str, ["Type"] = "Ok"})
			return
		-- Çå¿ÕÎïÆ·
		elseif op == 300 then
			T3BangHuiBoss_ClearItem()
			return
		end

		-- ´ò¿ª½çÃæ
		local objCared = DataPool:GetNPCIDByServerID(Get_XParam_INT(1))
		T3BangHuiBoss_Init(op, objCared)
		this:Show()
		-- ´ò¿ª±³°üµÀ¾ßÀ¸
	    if IsWindowShow("Packet") == false then
		    ToggleContainer()
	    end
		if objCared == -1 then
			return
		end
		BeginCareObject_T3BangHuiBoss(objCared)

	-- ·ÅÈëµÀ¾ß
	elseif event ==	"UPDATE_T3BANGHUIBOSS_PAINT" then
		if arg0 ~= nil then
			T3BangHuiBoss_TryPutItem(tonumber(arg0))
		end

	elseif event == "OBJECT_CARED_EVENT" then
		if(arg0 ~= nil and tonumber(arg0) ~= objCared) then
			return
		end
		if(arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE or arg1=="destroy") then
			T3BangHuiBoss_OnHide()
		end

	elseif (event == "ADJEST_UI_POS" ) then
		T3BangHuiBoss_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		T3BangHuiBoss_Frame_On_ResetPos()

	-- Àë¿ªÓÎÏ·ÊÀ½ç
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		T3BangHuiBoss_OnHide()
	end

end

-- ³¢ÊÔ·ÅÈëµÀ¾ß
function T3BangHuiBoss_TryPutItem(pos)

	local item_index = T3BangHuiBoss_IsUsableItem(pos)
	if item_index == nil then
		PushDebugMessage("Tham s¯ g_UI_Type l²i")
		return
	end

    if item_index == 0 then
		PushDebugMessage("#{SHQX_200903_97}")
		return
	end

	if PlayerPackage:IsLock(pos) == 1 then
		PushDebugMessage("#{SHQX_200903_98}")
		return
	end

	-- Èç¹ûÄÜ·Å£¬·µ»ØUICommand arg0=100
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("CanItemBePutIn")
		Set_XSCRIPT_ScriptID(790056)
		Set_XSCRIPT_Parameter(0, g_UsableItemIDs[1][item_index])
		Set_XSCRIPT_Parameter(1, pos)
		Set_XSCRIPT_Parameter(2, g_UI_Type)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()

end

-- µÀ¾ßÊÇ·ñ¿ÉÓÃ
function T3BangHuiBoss_IsUsableItem(pos)
	if g_UI_Type ~= 1 and g_UI_Type ~= 2 then
		return nil
	end
    local table_id = PlayerPackage:GetItemTableIndex(pos)
    for i = 1, table.getn(g_UsableItemIDs[1]) do
        if table_id == g_UsableItemIDs[1][i] then
            return i
        end
	end
	return 0
end

-- ·ÅÈëµÀ¾ß
function T3BangHuiBoss_PutInItem(pos, item_index)
	if PlayerPackage:GetItemTableIndex(pos) ~= item_index then
		PushDebugMessage("PutItem: ID v§t ph¦m trên ô thÑ "..pos.."có sñ thay ð±i")
		return
	end

	local idx = T3BangHuiBoss_IsUsableItem(pos)
	if idx == nil then
		PushDebugMessage("Tham s¯ g_UI_Type l²i")
		return
	end

	local action_id = EnumAction(pos, "packageitem"):GetID()
	local action_id_show = DataPool:CreateActionItemForShow(g_UsableItemIDs[2][idx], 1):GetID()

	if action_id ~= 0 and action_id_show ~= 0 then
		if g_Item_Pos >= 0 then
			T3BangHuiBoss_ClearItem()
		end
		g_Item_Pos = pos

		LifeAbility:Lock_Packet_Item(pos, 1)
		T3BangHuiBoss_Text2_But:SetActionItem(action_id)
		T3BangHuiBoss_Text1_But:SetActionItem(action_id_show)

		-- ÌáÊ¾ÉÏ¼ÜµÄÆðÅÄ¼Û
		if g_UI_Type == 2 then
			local prize = DataPool:LuaFnGetBianJingBiddingBonusInfo(g_UsableItemIDs[3][idx], "BASEPRICE")
			if prize == 0 then
				PushDebugMessage("Nh§n giá sàn th¤t bÕi")
			else
				T3BangHuiBoss_Text3:SetText(ScriptGlobal_Format("#{SHQX_200903_133}", tostring(prize)))
			end
		end
	else
		T3BangHuiBoss_ClearItem()
	end
end

-- Çå³ýµÀ¾ßÀ¸
function T3BangHuiBoss_ClearItem()
	T3BangHuiBoss_Text3:SetText("")
	g_Confirm_Flags = {0, 0}
	if g_Item_Pos ~= -1 then
		T3BangHuiBoss_Text2_But:SetActionItem(-1)
		T3BangHuiBoss_Text1_But:SetActionItem(-1)
		LifeAbility:Lock_Packet_Item(g_Item_Pos, 0)
		g_Item_Pos = -1
	end
end

-- ³õÊ¼»¯½çÃæ
function T3BangHuiBoss_Init(type_id, obj_cared)
	SetDefaultMouse()
	StopCareObject_T3BangHuiBoss(obj_cared)
	T3BangHuiBoss_ClearItem()
	g_UI_Type = type_id
	g_ObjCared = obj_cared

	if type_id == 1 then
		T3BangHuiBoss_DragTitle:SetText("#{SHQX_200903_92}")
		T3BangHuiBoss_Text:SetText("#{SHQX_200903_93}")
		T3BangHuiBoss_Text1:SetText("#{SHQX_200903_94}")
		T3BangHuiBoss_Text2:SetText("#{SHQX_200903_95}")
		T3BangHuiBoss_Btn:SetText("#{SHQX_200903_96}")
	elseif type_id == 2 then
		T3BangHuiBoss_DragTitle:SetText("#{SHQX_200903_110}")
		T3BangHuiBoss_Text:SetText("#{SHQX_200903_131}")
		T3BangHuiBoss_Text1:SetText("#{SHQX_200903_111}")
		T3BangHuiBoss_Text2:SetText("#{SHQX_200903_112}")
		T3BangHuiBoss_Btn:SetText("#{SHQX_200903_113}")
	end
end

-- Çå¿Õ½çÃæ
function T3BangHuiBoss_Clear(objCared)
	SetDefaultMouse()
	StopCareObject_T3BangHuiBoss(objCared)
	T3BangHuiBoss_ClearItem()
	g_UI_Type = 0
	g_ObjCared = -1
	T3BangHuiBoss_DragTitle:SetText("")
	T3BangHuiBoss_Text:SetText("")
	T3BangHuiBoss_Text1:SetText("")
	T3BangHuiBoss_Text2:SetText("")
	T3BangHuiBoss_Btn:SetText("")
end

-- Òþ²Ø½çÃæ
function T3BangHuiBoss_OnHide()
	T3BangHuiBoss_Clear()
	this:Hide()
end

-- ¹ØÐÄNPC
function BeginCareObject_T3BangHuiBoss(objCaredId)
	g_ObjCared = objCaredId
	this:CareObject(g_ObjCared, 1, "T3BangHuiBoss")
end
function StopCareObject_T3BangHuiBoss(objCaredId)
	this:CareObject(g_ObjCared, 0, "T3BangHuiBoss")
	g_ObjCared = -1
end

-- ÖØÖÃ½çÃæÎ»ÖÃ
function T3BangHuiBoss_Frame_On_ResetPos()
  T3BangHuiBoss_Frame:SetProperty("UnifiedPosition", g_T3BangHuiBoss_Frame_UnifiedPosition);
end

-- µã»÷È·ÈÏ°´Å¥
function T3BangHuiBoss_OKClick()
	-- ÊÇ·ñ·ÅÈë¶Ò»»È¯
	if g_Item_Pos == -1 then
		PushDebugMessage("#{SHQX_200903_102}")
		return
	end

	-- ÎïÆ·ÀàÐÍÅÐ¶Ï
	local item_id = PlayerPackage:GetItemTableIndex(g_Item_Pos)
	local idx = T3BangHuiBoss_IsUsableItem(g_Item_Pos)
	if idx == nil or idx == 0 or item_id ~= g_UsableItemIDs[1][idx] then
		return
	end

	-- ¶Ò»»È¯ÊÇ·ñ¼ÓËø
	if PlayerPackage:IsLock(g_Item_Pos) == 1 then
		PushDebugMessage("#{SHQX_200903_98}")
		return
	end

	local func_name = ""
	if g_UI_Type == 1 then
		func_name = "DoExChangeItem"
	elseif g_UI_Type == 2 then
		func_name = "DoAuctionItem"
	end

	-- Ã»¿´¹ý¶þ´ÎÈ·ÈÏ£¬µ¯³ö¶þ´ÎÈ·ÈÏ¿ò
	if func_name ~= "" and g_Confirm_Flags[g_UI_Type] == 0 then
		local prize = DataPool:LuaFnGetBianJingBiddingBonusInfo(g_UsableItemIDs[3][idx], "BASEPRICE")
		if prize > 0 then
		    Clear_XSCRIPT()
			    Set_XSCRIPT_Function_Name(func_name)
		        Set_XSCRIPT_ScriptID(790056)
		        Set_XSCRIPT_Parameter(0, g_Item_Pos)
		        Set_XSCRIPT_Parameter(1, item_id)
		        Set_XSCRIPT_Parameter(2, prize)
		        Set_XSCRIPT_ParamCount(3)
			Send_XSCRIPT()
		end

	-- ÒÑ¾­¿´¹ý¶þ´ÎÈ·ÈÏÌáÊ¾£¬Ö±½ÓÖ´ÐÐ¶Ò»»/ÉÏ¼Ü¡£
	elseif func_name ~= "" and g_Confirm_Flags[g_UI_Type] == 1 then
		Clear_XSCRIPT()
		    Set_XSCRIPT_Function_Name(func_name)
		    Set_XSCRIPT_ScriptID(790056)
		    Set_XSCRIPT_Parameter(0, g_Item_Pos)
		    Set_XSCRIPT_Parameter(1, item_id)
		    Set_XSCRIPT_Parameter(2, 0)
		    Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	end
end

-- ¶Ò»»¶þ´ÎÈ·ÈÏ»Øµ÷
function T3BangHuiBoss_OnComfirmedBack1(strRet)
	if nil == strRet then
		return
	end
	local item_id = PlayerPackage:GetItemTableIndex(g_Item_Pos)
	if "Yes" == strRet or "Ok" == strRet then
		if g_UI_Type == 1 then
			g_Confirm_Flags[g_UI_Type] = 1
		end
	end
end

-- ÉÏ¼Ü¶þ´ÎÈ·ÈÏ»Øµ÷
function T3BangHuiBoss_OnComfirmedBack2(strRet)
	if nil == strRet then
		return
	end
	local item_id = PlayerPackage:GetItemTableIndex(g_Item_Pos)
	if "Yes" == strRet or "Ok" == strRet then
		if g_UI_Type == 2 then
			g_Confirm_Flags[g_UI_Type] = 1
		end
	end
end
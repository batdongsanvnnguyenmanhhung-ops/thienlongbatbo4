-- ÊÖ¹¤×°±¸ÊôÐÔÖØÖý 2019-2-19
-- !!!reloadscript =EquipAttributeChange

local g_ContralList = {}
local g_IsWashed = 0
local g_EquipAttributeChange_Item = -1
local g_EquipAttributeChange_Confirm = -1	--????????
-- Type1 = 38002727, --×Ï½ðÓñ¡¡1	°ó¶¨
-- Type2 = 38002728, --×Ï½ðÓñ¡¡1	·Ç°ó¶¨
-- Type3 = 38002729, --×Ï½ðÓñ¡¡1	Ôª±¦½»Ò×
-- Name  = "×Ï½ðÓñ",
local g_binditem 	= {38000953, 38000956, 38002727}
local g_unbinditem 	= {38000954, 38000957, 38002728}
local g_yuanbaoitem = {38000955, 38000958, 38002729}

local g_EquipAttributeChange_NPCID = -1
local g_EquipAttributeChange_objCared = -1
local g_EquipAttributeChange_OBJDISTANCE =3.0;

local g_EquipAttributeChange_Frame_UnifiedPosition = nil

-- ·ÅÈë×°±¸µÄ´íÎóÌáÊ¾ ·Ö±ð¶ÔÓ¦ 1¡¢²»ÊÇÊÖ¹¤×°±¸ 2¡¢ÊÇÎäÆ÷Ò²²»ÐÐ 3¡¢µÈ¼¶ 4¡¢Î´¼ø¶¨;
local strInputErrorMsgFor9 	= {"#{JXCZ_190213_61}", "#{ZBCZ_140618_18}", "#{JXCZ_190213_61}", "#{ZBCZ_140618_30}"}
local strInputErrorMsgFor78 = {"#{ZBCZ_140618_17}", "#{ZBCZ_140618_18}", "#{ZBCZ_140618_19}", "#{ZBCZ_140618_20}"}

-- ¼ì²â×°±¸µÄ´íÎóÌáÊ¾ ·Ö±ð¶ÔÓ¦ 1¡¢²»ÊÇÊÖ¹¤×°±¸ 2¡¢ÊÇÎäÆ÷Ò²²»ÐÐ 3¡¢µÈ¼¶ 4¡¢Î´¼ø¶¨;
local strCheckErrorMsgFor9 	= {"#{JXCZ_190213_61}", "#{ZBCZ_140618_18}", "#{JXCZ_190213_61}", "#{ZBCZ_140618_30}"}
local strCheckErrorMsgFor78 = {"#{ZBCZ_140618_28}", "#{ZBCZ_140618_29}", "#{ZBCZ_140618_28}", "#{ZBCZ_140618_30}"}
local g_EquipAttributeChange_tempstr = ""
-- ½çÃæÀàÐÍ£¬1:9ÐÇ£¬ÆäËû7¡¢8ÐÇ
local g_nUIType		= 0

function EquipAttributeChange_PreLoad()

	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("EQUIP_CHANGE_ATTR");
	this:RegisterEvent("EQUIPATTR_CHANGEEQUIP_CONFIRM_OK")
	this:RegisterEvent("RESUME_ENCHASE_GEM")
	this:RegisterEvent("EQUIPATTR_BIND_CONFIRM_OK")
	this:RegisterEvent("EUQIPATTR_UPDATE_RECOIN")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	--Íæ¼ÒÇÐ³¡¾°
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function EquipAttributeChange_OnLoad()
	g_ContralList = {
								ActionButton = EquipAttributeChange_Object,
								TextBefore = EquipAttributeChange_Bk1_Text2,
								TextAfter = EquipAttributeChange_Bk2_Text2,
								recoinButton = EquipAttributeChange_OK,
								obj2 = EquipAttributeChange_Object2,
							}
	g_EquipAttributeChange_Frame_UnifiedPosition = EquipAttributeChange_Frame:GetProperty("UnifiedPosition");

end

function EquipAttributeChange_OnEvent(event)
	if (event == "UI_COMMAND") and  tonumber(arg0) == 20140618 then
		g_EquipAttributeChange_NPCID = Get_XParam_INT(0);
		g_nUIType	= Get_XParam_INT(1) 
		if nil == g_nUIType then
			g_nUIType = 0
		end
		g_EquipAttributeChange_objCared = DataPool:GetNPCIDByServerID(g_EquipAttributeChange_NPCID);
		EquipAttributeChange_BeginCareObject(g_EquipAttributeChange_objCared)
		-- ¸ù¾Ý½çÃæÀàÐÍÉèÖÃ±êÌâºÍ½éÉÜ
		if 1 == g_nUIType then
			-- 9ÐÇ
			EquipAttributeChange_Title 		: SetText("#{JXCZ_190213_10}")
			EquipAttributeChange_Info		: SetText("#{JXCZ_190213_11}")
			EquipAttributeChange_PutText	: SetText("#{JXCZ_190213_12}")
		else
			-- 7¡¢8ÐÇ
			EquipAttributeChange_Title 		: SetText("#{ZBCZ_140618_03}")
			EquipAttributeChange_Info		: SetText("#{ZBCZ_140618_04}")
			EquipAttributeChange_PutText	: SetText("#{ZBCZ_140618_05}")
		end

		EquipAttributeChange_Clear(1)
		-- ¹Øµô²ÄÁÏÉý¼¶½çÃæºÍÉÌµê½çÃæ
		if(IsWindowShow("Shop")) then
			CloseWindow("Shop", true)
		end
		if(IsWindowShow("StarsNineSJ")) then
			CloseWindow("StarsNineSJ", true)
		end
		this:Show()
	elseif (event == "UI_COMMAND" ) and tonumber(arg0) == 201406181 then
		EquipAttributeChange_Clear(0)
		EquipAttributeChange_Update(g_EquipAttributeChange_Item)	
	elseif(event == "EQUIP_CHANGE_ATTR") then
		-- ·ÅÈëÊÂ¼þ ActionÂß¼­
		if this:IsVisible() then
			EquipAttributeChange_Input(tonumber(arg0), tonumber(arg1), tonumber(arg2))
		end
		
	elseif (event == "UI_COMMAND") and tonumber(arg0) == 201107281 and this:IsVisible() then
			EquipAttributeChange_Clear(1) --????????	
			EquipAttributeChange_Update(arg1) --?????~
	elseif (event == "RESUME_ENCHASE_GEM") then
		EquipAttributeChange_TryClear()
	elseif (event == "EQUIPATTR_BIND_CONFIRM_OK") then
		g_EquipAttributeChange_Confirm = 1
	elseif (event == "UI_COMMAND") and tonumber(arg0) == 202003201 and this:IsVisible() then
		--¸üÐÂÖØÆôµÄÊôÐÔ
		g_EquipAttributeChange_tempstr =  Get_XParam_STR(0)	
		EquipAttributeChange_UpDateRecoin()
	elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= g_EquipAttributeChange_objCared) then
			return;
		end
		
		if(arg1 == "distance" and tonumber(arg2) > g_EquipAttributeChange_OBJDISTANCE or arg1=="destroy" ) then
			EquipAttributeChange_Clear(1) --????????
			this:Hide()
		end	
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
			EquipAttributeChange_Clear(1) --????????
			this:Hide()
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	elseif (event == "ADJEST_UI_POS" ) then
		EquipAttributeChange_ResetPos()
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		EquipAttributeChange_ResetPos()
	end
end

--=========================================================
-- ·ÅÈëÊÂ¼þ ´¦Àí´íÎóÌáÊ¾
--=========================================================
function EquipAttributeChange_Input(nErrorNo, nBagPos, nEquipQual)
	if nil == nErrorNo or nil == nBagPos or nil == nEquipQual then
		return
	end

	-- PushDebugMessage("nErrorNo"..nErrorNo.."nBagPos"..nBagPos.."nEquipQual"..nEquipQual)

	-- ¸÷ÖÖ´íÎóÌáÊ¾
	if 1 == g_nUIType then
		-- 9ÐÇ½çÃæ
		if nErrorNo > 0 then
			local strErrorMsg = strInputErrorMsgFor9[nErrorNo]
			if nil == strErrorMsg then
				strErrorMsg = tostring(nErrorNo)
			end
			PushDebugMessage(strErrorMsg)
			return
		end

		if nEquipQual ~= 9 then
			PushDebugMessage("#{JXCZ_190213_62}")
			return
		end
	else
		-- ·Ç¾ÅÐÇ½çÃæ
		if nErrorNo > 0 then
			local strErrorMsg = strInputErrorMsgFor78[nErrorNo]
			if nil == strErrorMsg then
				strErrorMsg = tostring(nErrorNo)
			end
			PushDebugMessage(strErrorMsg)
			return
		end

		if nEquipQual ~= 7 and nEquipQual ~= 8 then
			PushDebugMessage("#{ZBCZ_140618_21}")
			return
		end
	end

	-- ¸üÐÂActionButton
	EquipAttributeChange_Update(nBagPos)

end

function EquipAttributeChange_UpDateRecoin()

	local str = DataPool:Lua_GetRecoinEnumAttr()

	g_ContralList.TextAfter:SetText("#cFFCC00"..str)
	EquipAttributeChange_Bk1_Btn:Enable()
	EquipAttributeChange_Bk2_Btn:Enable()
end


function EquipAttributeChange_OnHiden()
	EquipAttributeChange_Clear(1) --????????
end


function EquipAttributeChange_Close()
	--¹Ø± Ç°Ò²ÒªÀ´¸ö¶þ´ÎÈ·ÈÏ
	if g_EquipAttributeChange_Item ~= -1 and  g_IsWashed == 88888888 then
		EquipEducation_SendChageEquipConfirm(g_EquipAttributeChange_Item,0)
		return
	end
	EquipAttributeChange_Clear(1)
	this:Hide()
end

function EquipAttributeChange_Clear(cleanaction)

	g_IsWashed = 0
	g_EquipAttributeChange_Confirm = -1
	g_ContralList.TextBefore:SetText("")
	g_ContralList.TextAfter:SetText("")
	EquipAttributeChange_CaiLiaoText:SetText("")
	g_ContralList.recoinButton:Disable()
	g_ContralList.obj2:SetProperty("Image","")
	EquipAttributeChange_Bk1_Btn:Disable()
	EquipAttributeChange_Bk2_Btn:Disable()
	if cleanaction == 1 then
		if g_EquipAttributeChange_Item ~= -1 then
			g_ContralList.ActionButton:SetActionItem(-1)
			LifeAbility:Lock_Packet_Item(g_EquipAttributeChange_Item, 0)
			g_EquipAttributeChange_Item = -1
		end
	end
end

function EquipAttributeChange_Update(pageIndex)
	local index = tonumber(pageIndex)
	
	local theAction = EnumAction(index, "packageitem")
	
	if theAction:GetID() ~= 0 then
	
		-- Èç¹û¿ ¸ñÄÚÒÑ¾­ÓÐ¶ÔÓ¦ÎïÆ·ÁË,ÐèÒªµ¯Ò»¸ö¶þ´ÎÈ·ÈÏ¡­¡­
		if g_EquipAttributeChange_Item ~= -1 and index ~= g_EquipAttributeChange_Item and  g_IsWashed == 88888  then
			EquipEducation_SendChageEquipConfirm(index,1)			
			return
		end	
		
		EquipAttributeChange_Clear(1)
		
		g_ContralList.ActionButton:SetActionItem(theAction:GetID())
		LifeAbility:Lock_Packet_Item(index, 1)
		g_EquipAttributeChange_Item = index
		
		local icon =  SuperTooltips:GetIconName()
		g_ContralList.obj2:SetProperty("Image",icon)
		
		local num = DataPool:GetEquipAttrCount(index)
		
		local str = ""
		if num > 0 then
			 str = DataPool:GetEnumEquipExtAttr(index)
		end
		g_ContralList.TextBefore:SetText("#cFFCC00"..str)
		g_ContralList.recoinButton:Enable()
		
		local nErrorNo, nEquipQual = 0, (tonumber(PlayerPackage:LuaFnGetBagEquipQual(index)) or 8) 
		-- ¸÷ÖÖ´íÎóÌáÊ¾
		if 1 == g_nUIType then
			-- 9ÐÇ½çÃæ
			if nErrorNo > 0 then
				local strErrorMsg = strCheckErrorMsgFor9[nErrorNo]
				if nil == strErrorMsg then
					strErrorMsg = tostring(nErrorNo)
				end
				PushDebugMessage(strErrorMsg)
				return
			end

			if nEquipQual ~= 9 then
				PushDebugMessage("#{JXCZ_190213_61}")
				return
			end
		else
			-- ·Ç¾ÅÐÇ½çÃæ
			if nErrorNo > 0 then
				local strErrorMsg = strCheckErrorMsgFor78[nErrorNo]
				if nil == strErrorMsg then
					strErrorMsg = tostring(nErrorNo)
				end
				PushDebugMessage(strErrorMsg)
				return
			end

			if nEquipQual ~= 7 and nEquipQual ~= 8 then
				PushDebugMessage("#{ZBCZ_140618_28}")
				return
			end
		end

		local nItemIndex = 1
		if nEquipQual ~= 7 and nEquipQual ~= 8 and nEquipQual ~= 9 then
			return
		end
		if nEquipQual == 7 then
			nItemIndex = 1
		elseif nEquipQual == 8 then
			nItemIndex = 2
		elseif nEquipQual == 9 then
			nItemIndex = 3
		end	
		
		local itemname = PlayerPackage:GetItemName(tonumber(g_binditem[nItemIndex]))
		if nItemIndex == 1 then itemname = itemname .. " (ho£c " .. PlayerPackage:GetItemName(tonumber(g_binditem[2])) .. ")" end
		local needinfo = string.format("#cfff263bän thÑ ðúc lÕi c¥n: #G%s#cfff263cái #G%s", 1,itemname)
		EquipAttributeChange_CaiLiaoText:SetText(needinfo)
		
		
	end
end

--±£ÁôÔ­ÓÐÊôÐÔ
function EquipAttributeChange_Bk1_Btn_Clicked()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("EquipAttrReplace");
		Set_XSCRIPT_ScriptID(890089);
		Set_XSCRIPT_Parameter(0,g_EquipAttributeChange_Item);
		Set_XSCRIPT_Parameter(1,1)
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();		
	--Çå¿ recoin±íÊ¾
	EquipAttributeChange_Clear(0)
	EquipAttributeChange_Update(g_EquipAttributeChange_Item)
end

--±£ÁôÐÂÊôÐÔ
function EquipAttributeChange_Bk2_Btn_Clicked()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("EquipAttrReplace");
		Set_XSCRIPT_ScriptID(890089);
		Set_XSCRIPT_Parameter(0,g_EquipAttributeChange_Item);
		Set_XSCRIPT_Parameter(1,0)
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();		
end

--·¢ËÍÌæ»»×°±¸¶þ´ÎÈ·ÈÏ
function EquipEducation_SendChageEquipConfirm(nIndex,keepopen)
	PushEvent("EQUIPATTR_CHANGEEQUIP_CONFIRM",tostring(nIndex),tostring(keepopen))
end

function EquipAttributeChange_TryClear()
	if g_EquipAttributeChange_Item ~= -1 and g_IsWashed == 88888  then
		EquipEducation_SendChageEquipConfirm(g_EquipAttributeChange_Item,2)			
		return
	end	
	
	EquipAttributeChange_Clear(1) --????????
	
end

--ÖØÖý
function EquipAttributeChange_Buttons_Clicked()
	
	-- °²È«Ê±¼ä
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZBCZ_140618_22}")
		return
	end	
	

	
	if g_EquipAttributeChange_Item < 0 then
		PushDebugMessage("#{ZBCZ_140618_27}")
		return	
	end
	
	local theAction = EnumAction(g_EquipAttributeChange_Item, "packageitem")
	
	local nErrorNo, nEquipQual = 0, (tonumber(PlayerPackage:LuaFnGetBagEquipQual(g_EquipAttributeChange_Item)) or 8)
	-- ¸÷ÖÖ´íÎóÌáÊ¾
	if 1 == g_nUIType then
		-- 9ÐÇ½çÃæ
		if nErrorNo > 0 then
			local strErrorMsg = strCheckErrorMsgFor9[nErrorNo]
			if nil == strErrorMsg then
				strErrorMsg = tostring(nErrorNo)
			end
			PushDebugMessage(strErrorMsg)
			return
		end

		if nEquipQual ~= 9 then
			PushDebugMessage("#{JXCZ_190213_61}")
			return
		end
	else
		-- ·Ç¾ÅÐÇ½çÃæ
		if nErrorNo > 0 then
			local strErrorMsg = strCheckErrorMsgFor78[nErrorNo]
			if nil == strErrorMsg then
				strErrorMsg = tostring(nErrorNo)
			end
			PushDebugMessage(strErrorMsg)
			return
		end

		if nEquipQual ~= 7 and nEquipQual ~= 8 then
			PushDebugMessage("#{ZBCZ_140618_28}")
			return
		end
	end
	local index = 1
	if nEquipQual ~= 7 and nEquipQual ~= 8 and nEquipQual ~= 9 then
		return
	end
	if nEquipQual == 7 then
		index = 1
	elseif nEquipQual == 8 then
		index = 2
	elseif nEquipQual == 9 then
		index = 3
	end
	Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("EquipAttributeChange");
				Set_XSCRIPT_ScriptID(890089);
				Set_XSCRIPT_Parameter(0,g_EquipAttributeChange_Item);
				Set_XSCRIPT_ParamCount(1);
			Send_XSCRIPT();				

	

	
	
	g_ContralList.recoinButton:Disable()
	g_IsWashed = 1
end

function EquipAttributeChange_BeginCareObject(objID)
	g_Object = objID;
	this:CareObject(g_Object, 1, "EquipAttributeChange");
end

function EquipAttributeChange_ResetPos()
	EquipAttributeChange_Frame:SetProperty("UnifiedPosition", g_EquipAttributeChange_Frame_UnifiedPosition)
end
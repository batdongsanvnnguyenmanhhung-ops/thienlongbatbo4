--¹íÊÐÅúÁ¿Ê¹ÓÃ½çÃæ
--Author:XiongJiaCheng
--Time:2021-07-23
--g_ItemID:ÎïÆ·ID
--g_max£ºµ±Ç°±³°üÖÐg_ItemID×î´óÊýÁ¿

--¿Ø¼þÁÐ±í
local m_Controls = {} 				--¿Ø¼þÁÐ±í
local g_Frame_UnifiedPosition

local g_ItemID = -1

local g_max = 1 --×î´óÊ¹ÓÃÊýÁ¿
local defaultNum = 1 --Ä¬ÈÏÊ¹ÓÃÊýÁ¿

local g_objID = -1
local g_objCared = -1

local function clean()
    g_objID = -1
    g_objCared= -1

end

function GuiShi_Exchange_PreLoad()

    this:RegisterEvent("UI_COMMAND")
    this:RegisterEvent("ADJEST_UI_POS",false)           -- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
    this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)		    -- Àë¿ª³¡¾°
	this:RegisterEvent("OBJECT_CARED_EVENT",false)

end

function GuiShi_Exchange_OnLoad()

    m_Controls = 
    {
		m_Frame = GuiShi_Exchange_Frame,
	}
    
    g_Frame_UnifiedPosition=m_Controls.m_Frame:GetProperty("UnifiedPosition")

end

function GuiShi_Exchange_OnEvent(event)

	if ( event == "UI_COMMAND" and tonumber(arg0) == 40213301 ) then
		clean()
		g_objID = Get_XParam_INT(0) --targetId
		g_objCared = DataPool : GetNPCIDByServerID(tonumber(g_objID))
		if g_objCared == -1 then
			PushDebugMessage("Dæ li®u máy chü có v¤n ð«")
			return
		end
		if nil ~= g_objCared and g_objCared > 0 then
			this:CareObject(g_objCared, 1, "GuiShi_Exchange")
		end

		g_ItemID = Get_XParam_INT(1) --¶Ò»»ÎïÆ·ID
		g_max = Get_XParam_INT(2)	--¿ÉÒÔÊ¹ÓÃ×î´óÊý
		defaultNum = g_max --Ä¬ÈÏÊ¹ÓÃÊýÁ¿
		GuiShi_Exchange_NumberInput:SetText(defaultNum)

		-- Ôö¼Ó½çÃæ»¥³â¹Ø±ÕÂß¼­MessageBox_Self
		if(IsWindowShow("MessageBox_Self")) then
			CloseWindow("MessageBox_Self", true)
		end
		
		GuiShi_Exchange_Open(g_ItemID, g_max)
		OpenWindow("Packet")
		
    elseif (event == "ADJEST_UI_POS") then
		GuiShi_Exchange_Frame_On_ResetPos()    
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
        GuiShi_Exchange_Frame_On_ResetPos()
    elseif (event == "HIDE_ON_SCENE_TRANSED") then
		GuiShi_Exchange_Close_Clicked()
	elseif ( event == "OBJECT_CARED_EVENT" and this:IsVisible() ) then
		if(tonumber(arg0) ~= g_objCared) then
			return
        end
		-- Èç¹ûºÍNPCµÄ¾àÀë´óÓÚÒ»¶¨¾àÀë»òÕß±»É¾³ý£¬×Ô¶¯¹Ø±Õ
        if(arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE or arg1=="destroy") then
            GuiShi_Exchange_Close_Clicked()
        end
    end
    
end

--===============================================
-- ResetPos()
--===============================================
function GuiShi_Exchange_Frame_On_ResetPos()
    m_Controls.m_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
end

--===============================================
-- Show()
--===============================================
function GuiShi_Exchange_Open(g_ItemID, g_max)
	--ÎïÆ·Ãû×Ö
	--local itemname1 = DataPool:Lua_GetItemNameByIndex(38004042)	
	local itemname = DataPool:Lua_GetItemNameByIndex(g_ItemID)
	--#cfff263Äúµ±Ç°ÓµÓÐ#G3¼¶±¦Ê¯ËéÆ¬¶Ò»»È¯#cfff263µÄÊýÁ¿Îª#G%s0#cfff263¸ö£¬¿ÉÒÔ¶Ò»»#G%s1#cfff263µÄÊýÁ¿Îª#G%s2#cfff263¸ö¡£	
	GuiShi_Exchange_Info:SetText(ScriptGlobal_Format("#{HSBSSP_210714_01}",g_max,itemname,g_max)) 

	GuiShi_Exchange_NumberInput:SetProperty("DefaultEditBox", "True")
	GuiShi_Exchange_NumberInput:SetSelected(0, -1)

	this:Show()
end

--===============================================
-- È·¶¨°´¼ü£¨»Øµ÷¸÷×Ôº¯Êý£©xjc
--===============================================
function GuiShi_Exchange_Buy_Clicked()
	if defaultNum <= 0 then
        PushDebugMessage("#{HSBSSP_210714_05}")
        return
	end
	this:Hide()
	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GUISHIClicked")
		Set_XSCRIPT_ScriptID(402133)
		Set_XSCRIPT_Parameter(0, g_ItemID)
		Set_XSCRIPT_Parameter(1, defaultNum)
		Set_XSCRIPT_Parameter(2, g_objID)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT();
	
	return

end

--===============================================
-- Close() xjc
--===============================================
function GuiShi_Exchange_Close_Clicked()
	if nil ~= g_objCared and g_objCared > 0 then
		this:CareObject(g_objCared, 0, "GuiShi_Exchange")
    end
    
	clean()
	
	this:Hide()
end

--===============================================
-- TextChanged() xjc
--===============================================
function GuiShi_Exchange_TextChanged()
	local nString = GuiShi_Exchange_NumberInput:GetText()
	
	--Ä¬ÈÏÎªMAX
    if nString == nil or nString == "" then
		defaultNum = 0
		--GuiShi_Exchange_NumberInput:SetText(defaultNum)
		return
	end

	local nBuysNum = tonumber(nString)
    if nBuysNum == nil then
		defaultNum = 0
		--GuiShi_Exchange_NumberInput:SetText(defaultNum)
		return
	end

	--Ð¡ÓÚ0Ê±
	if nBuysNum <= 0 then
		defaultNum = 1
		GuiShi_Exchange_NumberInput:SetText(defaultNum)
		return
	end
	
	--´óÓÚ×î´óÊ¹ÓÃÊýÁ¿
    if nBuysNum > g_max then
        defaultNum = g_max
        GuiShi_Exchange_NumberInput:SetText(defaultNum)
        return
    end

	defaultNum = nBuysNum
	
end
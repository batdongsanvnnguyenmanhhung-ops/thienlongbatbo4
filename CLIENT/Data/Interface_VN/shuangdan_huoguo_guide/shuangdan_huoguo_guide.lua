--******************************************************************************
-- »Îø⁄ΩÁ√Ê
--******************************************************************************
local g_ShuangDan_Huoguo_Guide_Frame_UnifiedXPosition;
local g_ShuangDan_Huoguo_Guide_Frame_UnifiedYPosition;

--UI
local g_ShuangDan_Huoguo_Guide_Btn  --∞¥≈•

--NPC
local g_ShuangDan_Huoguo_Guide_NPCPosX = 311
local g_ShuangDan_Huoguo_Guide_NPCPosZ = 269
local g_ShuangDan_Huoguo_Guide_Name = "H·ch HÊu V∏"

--===============================================
-- OnLoad()
--===============================================
function ShuangDan_Huoguo_Guide_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	--«–≥°æ∞ ¬º˛
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",true);
end

function ShuangDan_Huoguo_Guide_OnLoad()

	-- ±£¥ÊΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
	g_ShuangDan_Huoguo_Guide_Frame_UnifiedXPosition = ShuangDan_Huoguo_Guide_Frame:GetProperty("UnifiedXPosition");
	g_ShuangDan_Huoguo_Guide_Frame_UnifiedYPosition = ShuangDan_Huoguo_Guide_Frame:GetProperty("UnifiedYPosition");
	
	--∞¥≈•
	g_ShuangDan_Huoguo_Guide_Btn = ShuangDan_Huoguo_Guide_Goto
	
end


--===============================================Shuangdan_Huoguo_Guide

-- OnEvent()
--===============================================

function ShuangDan_Huoguo_Guide_OnEvent(event)
	if(event == "UI_COMMAND") then
		
		local arg = tonumber(arg0)
		
		--¥Úø™ΩÁ√Ê
		if arg == 88881201 then
			local param = Get_XParam_INT(0)
			if param == 1 then
				this:Show()
			elseif param == 2 then
				ShuangDan_Huoguo_Guide_FindNPC()
			elseif param == 0 then
				ShuangDan_Huoguo_Guide_Close()
				return				
			end
		end
		return
	end


	-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	if (event == "ADJEST_UI_POS"  and this:IsVisible()) then
		ShuangDan_Huoguo_Guide_Frame_On_ResetPos()
	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	elseif (event == "VIEW_RESOLUTION_CHANGED" and this:IsVisible()) then
		ShuangDan_Huoguo_Guide_Frame_On_ResetPos()
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		ShuangDan_Huoguo_Guide_Close()
	end
end

function ShuangDan_Huoguo_Guide_FindNPC(id)
	AutoRuntoTargetExWithName(g_ShuangDan_Huoguo_Guide_NPCPosX, g_ShuangDan_Huoguo_Guide_NPCPosZ, 0, g_ShuangDan_Huoguo_Guide_Name)
	ShuangDan_Huoguo_Guide_Close()
end


function ShuangDan_Huoguo_Guide_Goto_Click(id)	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnGuideGoto")
		Set_XSCRIPT_ScriptID(888812)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function ShuangDan_Huoguo_Guide_Close()
	ShuangDan_Huoguo_Guide_OnHiden()
end

function ShuangDan_Huoguo_Guide_OnClickedHelp()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenHelp")
		Set_XSCRIPT_ScriptID(888812)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--===============================================
-- OnHiden
--===============================================
function ShuangDan_Huoguo_Guide_OnHiden()

	this:Hide()
end

--================================================
-- ª÷∏¥ΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
--================================================
function ShuangDan_Huoguo_Guide_Frame_On_ResetPos()
	ShuangDan_Huoguo_Guide_Frame : SetProperty("UnifiedXPosition", g_ShuangDan_Huoguo_Guide_Frame_UnifiedXPosition);
	ShuangDan_Huoguo_Guide_Frame : SetProperty("UnifiedYPosition", g_ShuangDan_Huoguo_Guide_Frame_UnifiedYPosition);
end

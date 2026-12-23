--******************************************************************************
-- »Îø⁄ΩÁ√Ê
--******************************************************************************
local g_XiQu_Guide_Frame_UnifiedXPosition;
local g_XiQu_Guide_Frame_UnifiedYPosition;

--UI
local g_XiQu_Guide_Btn  --∞¥≈•

--NPC
local g_XiQu_Guide_NPCPosX = 398
local g_XiQu_Guide_NPCPosZ = 216
local g_XiQu_Guide_Name = "Kh˙c Mµ HÌ"

--===============================================
-- OnLoad()
--===============================================
function XiQu_Guide_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	--«–≥°æ∞ ¬º˛
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",true);
end

function XiQu_Guide_OnLoad()

	-- ±£¥ÊΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
	g_XiQu_Guide_Frame_UnifiedXPosition = XiQu_Guide_Frame:GetProperty("UnifiedXPosition");
	g_XiQu_Guide_Frame_UnifiedYPosition = XiQu_Guide_Frame:GetProperty("UnifiedYPosition");
	
	--∞¥≈•
	g_XiQu_Guide_Btn = XiQu_Guide_GoBtn
	
end


--===============================================Shuangdan_Huoguo_Guide

-- OnEvent()
--===============================================

function XiQu_Guide_OnEvent(event)
	if(event == "UI_COMMAND") then
		
		local arg = tonumber(arg0)
		
		--¥Úø™ΩÁ√Ê
		if arg == 99812001 then
			local param = Get_XParam_INT(0)
			if param == 1 then
				this:Show()
			elseif param == 2 then
				XiQu_Guide_FindNPC()
			elseif param == 0 then
				XiQu_Guide_Close()
				return				
			end
		end
		return
	end


	-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	if (event == "ADJEST_UI_POS"  and this:IsVisible()) then
		XiQu_Guide_Frame_On_ResetPos()
	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	elseif (event == "VIEW_RESOLUTION_CHANGED" and this:IsVisible()) then
		XiQu_Guide_Frame_On_ResetPos()
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		XiQu_Guide_Close()
	end
end

function XiQu_Guide_FindNPC(id)
	AutoRuntoTargetExWithName(g_XiQu_Guide_NPCPosX, g_XiQu_Guide_NPCPosZ, 0, g_XiQu_Guide_Name)
	XiQu_Guide_Close()
end


function XiQu_Guide_Goto(id)	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnGuideGoto")
		Set_XSCRIPT_ScriptID(998120)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function XiQu_Guide_Close()
	XiQu_Guide_OnHide()
end

function XiQu_Guide_ShowHelp()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenHelp")
		Set_XSCRIPT_ScriptID(998120)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--===============================================
-- OnHiden
--===============================================
function XiQu_Guide_OnHide()

	this:Hide()
end

--================================================
-- ª÷∏¥ΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
--================================================
function XiQu_Guide_Frame_On_ResetPos()
	XiQu_Guide_Frame : SetProperty("UnifiedXPosition", g_XiQu_Guide_Frame_UnifiedXPosition);
	XiQu_Guide_Frame : SetProperty("UnifiedYPosition", g_XiQu_Guide_Frame_UnifiedYPosition);
end

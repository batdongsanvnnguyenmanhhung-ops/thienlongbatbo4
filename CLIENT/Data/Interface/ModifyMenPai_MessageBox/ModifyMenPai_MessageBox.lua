-- è½¬é—¨æ´¾é¡»çŸ¥ç•Œé?¢--äºŒæ¬¡ç¡®è®¤æ¡†

local g_Frame_UnifiedXPosition
local g_Frame_UnifiedYPosition
local g_menpaiId = -1
local g_targetId = -1
local g_switch = -1

--===============================================
-- PreLoad()
--===============================================
function ModifyMenPai_MessageBox_PreLoad()

	--? k¸ch ?? quýnh ? ? ? ?
	this:RegisterEvent("UI_COMMAND",true)	
	-- æ¸¸æˆ?çª—å?£å°ºå¯¸å?‘ç”Ÿäº†å?˜åŒ–
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- vî cáo ? ? ô kình ? quýnh ? ? ? giän ? hoa ?
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	
	
end

--===============================================
-- OnLoad()
--===============================================
function ModifyMenPai_MessageBox_OnLoad()

	g_Frame_UnifiedXPosition	= ModifyMenPai_MessageBox_Frame:GetProperty("UnifiedXPosition")
	g_Frame_UnifiedYPosition	= ModifyMenPai_MessageBox_Frame:GetProperty("UnifiedYPosition")	
	
end

--===============================================
-- OnEvent()
--===============================================
function ModifyMenPai_MessageBox_OnEvent(event)

	if (event == "UI_COMMAND" and tonumber(arg0) == 2115) then
		g_switch = Get_XParam_INT(0)
		if g_switch == 44 then
			local strMsg = Get_XParam_STR(0)
			g_targetId = Get_XParam_INT(1)
			g_menpaiId = Get_XParam_INT(2)
			ModifyMenPai_MessageBox_Info:SetText(strMsg)
			
      local g_objCared = DataPool : GetNPCIDByServerID(tonumber(g_targetId))
      this:CareObject(g_objCared, 1, "ModifyMenPai_MessageBox");
      if (this:IsVisible()) then  
      	return
      end
            
			this:Show();
		end
		if g_switch == 6 then
			local strMsg = Get_XParam_STR(0)
			g_targetId = Get_XParam_INT(1)
			g_menpaiId = Get_XParam_INT(2)
			ModifyMenPai_MessageBox_Info:SetText(strMsg)
			
      local g_objCared = DataPool : GetNPCIDByServerID(tonumber(g_targetId))
      this:CareObject(g_objCared, 1, "ModifyMenPai_MessageBox");
      if (this:IsVisible()) then  
      	return
      end
            
			this:Show();
		end
	elseif( event == "ADJEST_UI_POS" ) then
		ModifyMenPai_MessageBox_Frame_On_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		ModifyMenPai_MessageBox_Frame_On_ResetPos()
	end
	
end

--===============================================
-- vân ??
--===============================================
function ModifyMenPai_MessageBox_OK_Clicked()

	-- gia kh¤m ? su¯i ? ? ? ? hµi
	if g_switch == 44 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OnConfirmSwitch")
			Set_XSCRIPT_ScriptID(002115)
			Set_XSCRIPT_Parameter(0, g_targetId) 
			Set_XSCRIPT_Parameter(1, g_menpaiId) 
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()	
	elseif g_switch == 6 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OnRegretContinueSwitch" );
      Set_XSCRIPT_ScriptID(002115);
      Set_XSCRIPT_Parameter(0, g_targetId);
      Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT()
	end
	
	-- ? tr×u ? khiên kh¤m thi®n ? ? hµi
	ModifyMenPai_MessageBox_Cancel_Clicked()
	
end

--===============================================
-- ? thÑ ?
--===============================================
function ModifyMenPai_MessageBox_Cancel_Clicked()

	-- vî ping ?
	ModifyMenPai_MessageBox_Clear()
	
	-- ? ? ?
	this:Hide()
	
end

--===============================================
-- vî ping ?
--===============================================
function ModifyMenPai_MessageBox_Clear()

  g_targetId = -1
  g_menpaiId = -1
  
end

--================================================
-- æ?¢å¤?ç•Œé?¢çš„é»˜è®¤ç›¸å¯¹ä½?ç½®
--================================================
function ModifyMenPai_MessageBox_Frame_On_ResetPos()

  ModifyMenPai_MessageBox_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition)
	ModifyMenPai_MessageBox_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition)
	
end

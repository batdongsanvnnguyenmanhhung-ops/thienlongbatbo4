
local 	g_ObjServerID = -1
local	g_WindowType = 0		-- 0 ??? 1???

local 	g_ElementsValueName = {
	
		"#{ZZZB_150811_166}",
		"#{ZZZB_150811_167}",
		"#{ZZZB_150811_168}",
		"#{ZZZB_150811_169}",
		
	}
	
local 	g_EquipBaoJian_YuLuan_Tips_Frame_UnifiedXPosition
local	g_EquipBaoJian_YuLuan_Tips_Frame_UnifiedYPosition	
local g_EquipBaoJian_YuLuan_YuanBaoPay = 1

--=========
--PreLoad==
--=========
function EquipBaoJian_YuLuan_Tips_PreLoad()
	
	this:RegisterEvent("FIVE_ELEMENTS_SELECTTYPE")
	this:RegisterEvent("FIVE_ELEMENTS_SWITCHTYPE")
	this:RegisterEvent("FIVEELEMENTS_UPDATE")
	this:RegisterEvent("UI_COMMAND")
	
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	
end
--=========
--OnLoad
--=========
function EquipBaoJian_YuLuan_Tips_OnLoad()

	g_EquipBaoJian_YuLuan_Tips_Frame_UnifiedXPosition = EquipBaoJian_YuLuan_Tips_Frame:GetProperty("UnifiedXPosition")
	g_EquipBaoJian_YuLuan_Tips_Frame_UnifiedYPosition = EquipBaoJian_YuLuan_Tips_Frame:GetProperty("UnifiedYPosition")
	g_EquipBaoJian_YuLuan_YuanBaoPay = 1;
	
end
--=========
--OnEvent
--=========
function EquipBaoJian_YuLuan_Tips_OnEvent(event)
	
	if event == "UI_COMMAND" and tonumber(arg0) == 2019032703 then
		EquipBaoJian_YuLuan_YuanBaoPay:Hide()
		EquipBaoJian_YuLuan_YuanBaoPay_TXT:Hide()
		this:Show()
		g_WindowType = 0
		EquipBaoJian_YuLuan_Tips_Update()
		return
	end
	
	if event == "UI_COMMAND" and tonumber(arg0) == 2019032704 then		
		EquipBaoJian_YuLuan_YuanBaoPay:Show()
		EquipBaoJian_YuLuan_YuanBaoPay_TXT:Show()
		if g_EquipBaoJian_YuLuan_YuanBaoPay == 1 or g_EquipBaoJian_YuLuan_YuanBaoPay == 0 then
			EquipBaoJian_YuLuan_YuanBaoPay:SetCheck(g_EquipBaoJian_YuLuan_YuanBaoPay)
		end
		this:Show()
		g_WindowType = 1
		EquipBaoJian_YuLuan_Tips_Update()
		return
	end
	
	if event == "UI_COMMAND" and tonumber(arg0) == 2019032704  and this:IsVisible() then
		EquipBaoJian_YuLuan_Tips_Update()
		return
	end
	
	if ( event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" ) and this:IsVisible() then
		EquipBaoJian_YuLuan_Tips_Frame_On_ResetPos()
		return
	end

end
--=========
--Update UI
--=========
function EquipBaoJian_YuLuan_Tips_Update()
	
	if g_WindowType == 0 then
	
		EquipBaoJian_YuLuan_Tips_DragTitle:SetText("#{ZZZB_150811_164}")
		EquipBaoJian_YuLuan_Tips_Info:SetText("#{ZZZB_150811_165}")
	
	elseif g_WindowType == 1 then
		
		EquipBaoJian_YuLuan_Tips_DragTitle:SetText("#{ZZZB_150811_198}")
		
		local bElementsType = DataPool:GetFiveElements_ElementsType( 0 )
		if bElementsType >= 1 and bElementsType <=4 then
			local strTemp = string.format( "    #cfff263Các hÕ có th¬ ch÷n lÕi #Gmµt thuµc tính #cfff263cho #GLoan Kim Bäo Ng÷c#cfff263, m²i l¥n #Gt¦y luy®n #cfff263s¨ tiêu hao #G1#cfff263cái #GCØu Thiên Ti¬n Luy®n Phù #cfff263. #r    #GLoan Kim Bäo Ng÷c #cfff263thuµc tính hi®n tÕi: #G%s", g_ElementsValueName[ bElementsType ] )
			EquipBaoJian_YuLuan_Tips_Info:SetText(strTemp)
		end
	
	end
	
	
end

--µã»÷"X"
function EquipBaoJian_YuLuan_Tips_OnCloseClicked()

	this:Hide()
	
end

--µã»÷¡°ÊôÐÔ¡±
function EquipBaoJian_YuLuan_Tips_OnSelect(nIndex)
	
	if g_WindowType == 0 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "Operation" )
			Set_XSCRIPT_ScriptID( 990018 )
			Set_XSCRIPT_Parameter( 0, 2 ) 
			Set_XSCRIPT_Parameter( 1, nIndex ) 
			Set_XSCRIPT_Parameter( 2, 0 ) 
			Set_XSCRIPT_ParamCount( 3 )
		Send_XSCRIPT()
		
		this:Hide()
	elseif g_WindowType == 1 then
		
		--ÅÐ¶ÏÊÇ·ñÎª°²È«Ê±¼ä
		if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
			PushDebugMessage("#{ZZZB_150811_184}")
			return
		end
		
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "Operation" )
			Set_XSCRIPT_ScriptID( 990018 )
			Set_XSCRIPT_Parameter( 0, 3 ) 
			Set_XSCRIPT_Parameter( 1, nIndex )
			Set_XSCRIPT_Parameter( 2, 0 ) 
			Set_XSCRIPT_Parameter( 3, tonumber(EquipBaoJian_YuLuan_YuanBaoPay:GetCheck()) )
			Set_XSCRIPT_ParamCount( 4 )
		Send_XSCRIPT()
		this:Hide()
	end
	
end

function EquipBaoJian_YuLuan_Tips_Frame_On_ResetPos()
	
	EquipBaoJian_YuLuan_Tips_Frame:SetProperty("UnifiedXPosition", g_EquipBaoJian_YuLuan_Tips_Frame_UnifiedXPosition)
	EquipBaoJian_YuLuan_Tips_Frame:SetProperty("UnifiedYPosition", g_EquipBaoJian_YuLuan_Tips_Frame_UnifiedYPosition)
	
end

function EquipBaoJian_YuLuan_Yuanbao_Click()
	if g_EquipBaoJian_YuLuan_YuanBaoPay == nil or g_EquipBaoJian_YuLuan_YuanBaoPay == 0 then
		g_EquipBaoJian_YuLuan_YuanBaoPay = 1;
	else
		g_EquipBaoJian_YuLuan_YuanBaoPay = 0;
	end
end

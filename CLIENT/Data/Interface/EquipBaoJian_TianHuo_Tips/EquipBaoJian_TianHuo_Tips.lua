
local 	g_ObjServerID = -1
local	g_WindowType = 0		-- 0 ??? 1???

local 	g_ElementsValueName = {
	
		"#{ZZZB_150811_182}",
		"#{ZZZB_150811_183}",
		
	}
	
local 	g_EquipBaoJian_TianHuo_Tips_Frame_UnifiedXPosition
local	g_EquipBaoJian_TianHuo_Tips_Frame_UnifiedYPosition
local g_EquipBaoJian_TianHuo_YuanBaoPay = 1

--=========
--PreLoad==
--=========
function EquipBaoJian_TianHuo_Tips_PreLoad()
	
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
function EquipBaoJian_TianHuo_Tips_OnLoad()

	g_EquipBaoJian_TianHuo_Tips_Frame_UnifiedXPosition = EquipBaoJian_TianHuo_Tips_Frame:GetProperty("UnifiedXPosition")
	g_EquipBaoJian_TianHuo_Tips_Frame_UnifiedYPosition = EquipBaoJian_TianHuo_Tips_Frame:GetProperty("UnifiedYPosition")
	g_EquipBaoJian_TianHuo_YuanBaoPay = 1;
	
end
--=========
--OnEvent
--=========
function EquipBaoJian_TianHuo_Tips_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 2019032707 then
		EquipBaoJian_TianHuo_YuanBaoPay:Hide();
		EquipBaoJian_TianHuo_YuanBaoPay_TXT:Hide();
		this:Show()
		g_WindowType = 0
		EquipBaoJian_TianHuo_Tips_Update()
		return
	end
	
	if event == "UI_COMMAND" and tonumber(arg0) == 2019032708 then
		EquipBaoJian_TianHuo_YuanBaoPay:Show();
		EquipBaoJian_TianHuo_YuanBaoPay_TXT:Show();
		if g_EquipBaoJian_TianHuo_YuanBaoPay == 1 or g_EquipBaoJian_TianHuo_YuanBaoPay == 0 then
			EquipBaoJian_TianHuo_YuanBaoPay:SetCheck(g_EquipBaoJian_TianHuo_YuanBaoPay)
		end
		this:Show()
		g_WindowType = 1
		EquipBaoJian_TianHuo_Tips_Update()	
		return
	end
	
	if event == "UI_COMMAND" and tonumber(arg0) == 2019032704  and this:IsVisible() then
		EquipBaoJian_TianHuo_Tips_Update()
		return
	end
	
	if ( event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" ) and this:IsVisible() then
		EquipBaoJian_TianHuo_Tips_Frame_On_ResetPos()
		return
	end
	
end
--=========
--Update UI
--=========
function EquipBaoJian_TianHuo_Tips_Update()

	if g_WindowType == 0 then
	
		EquipBaoJian_TianHuo_Tips_DragTitle:SetText("#{ZZZB_150811_180}")
		EquipBaoJian_TianHuo_Tips_Info:SetText("#{ZZZB_150811_181}")
	
	elseif g_WindowType == 1 then
		
		EquipBaoJian_TianHuo_Tips_DragTitle:SetText("#{ZZZB_150811_202}")
		
		local bElementsType = GetFiveElements_ElementsType( 3 )
		if bElementsType >= 1 and bElementsType <= 2 then
			local strTemp = string.format( "    #cfff263Các hÕ có th¬ ch÷n lÕi #Gmµt thuµc tính #cfff263cho #GThiên Höa Bäo Ng÷c#cfff263, m²i l¥n #Gt¦y luy®n #cfff263s¨ tiêu hao #G1#cfff263cái #GCØu Thiên Ti¬n Luy®n Phù #cfff263. #r    #GThiên Höa Bäo Ng÷c #cfff263thuµc tính hi®n tÕi: #G%s", g_ElementsValueName[ bElementsType ] )
			EquipBaoJian_TianHuo_Tips_Info:SetText(strTemp)
		end
	
	end
	
end


--µã»÷"X"
function EquipBaoJian_TianHuo_Tips_OnCloseClicked()

	this:Hide()
	
end

--µã»÷¡°ÊôÐÔ¡±
function EquipBaoJian_TianHuo_Tips_OnSelect(nIndex)

	if g_WindowType == 0 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "Operation" )
			Set_XSCRIPT_ScriptID( 990018 )
			Set_XSCRIPT_Parameter( 0, 2 )
			Set_XSCRIPT_Parameter( 1, nIndex ) 
			Set_XSCRIPT_Parameter( 2, 3 ) 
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
			Set_XSCRIPT_Parameter( 2, 3 ) 
			Set_XSCRIPT_Parameter( 3, tonumber(EquipBaoJian_TianHuo_YuanBaoPay:GetCheck()) )
			Set_XSCRIPT_ParamCount( 4 )
		Send_XSCRIPT()
		this:Hide()
	end
	
end

function EquipBaoJian_TianHuo_Tips_Frame_On_ResetPos()
	
	EquipBaoJian_TianHuo_Tips_Frame:SetProperty("UnifiedXPosition", g_EquipBaoJian_TianHuo_Tips_Frame_UnifiedXPosition)
	EquipBaoJian_TianHuo_Tips_Frame:SetProperty("UnifiedYPosition", g_EquipBaoJian_TianHuo_Tips_Frame_UnifiedYPosition)
	
end

function EquipBaoJian_TianHuo_Yuanbao_Click()
	if g_EquipBaoJian_TianHuo_YuanBaoPay == nil or g_EquipBaoJian_TianHuo_YuanBaoPay == 0 then
		g_EquipBaoJian_TianHuo_YuanBaoPay = 1;
	else
		g_EquipBaoJian_TianHuo_YuanBaoPay = 0;
	end
end
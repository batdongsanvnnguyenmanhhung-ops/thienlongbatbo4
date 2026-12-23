-- Ä¬ÈÏÑ¡Ôñ·½Ê½
local g_SelectType = -1

-- ÅÌ³ö·½Ê½
local SALETYPE_MONEY = 0
local SALETYPE_YUANBAO = 1

-- ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
local g_New_Input_Frame_UnifiedXPosition
local g_New_Input_Frame_UnifiedYPosition

-- npc¹Ø×¢
local objCared = -1
local MAX_OBJ_DISTANCE = 3.0

--===============================================
-- PreLoad()
--===============================================
function New_Input_PreLoad()
	this:RegisterEvent("OPEN_NEW_INPUT")
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("CLOSE_NEW_INPUT")
	this:RegisterEvent("PS_CLOSE_SHOP_MAG")
end

--===============================================
-- OnLoad()
--===============================================
function New_Input_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_New_Input_Frame_UnifiedXPosition	= New_InputFrame : GetProperty("UnifiedXPosition")
	g_New_Input_Frame_UnifiedYPosition	= New_InputFrame : GetProperty("UnifiedYPosition")
end

--===============================================
-- OnEvent
--===============================================
function New_Input_OnEvent(event)
	-- ´ò¿ª½çÃæ
	if(event == "OPEN_NEW_INPUT") then
		this:Show()			
		-- npc¹Ø×¢
		objCared = PlayerShop:GetNpcId()
		this:CareObject(objCared, 1, "New_Input")
		-- ÉèÖÃ½çÃæ
		New_Input_ChangeMode(SALETYPE_MONEY)--Ä¬ÈÏ½ğ±ÒÅÌ³ö·½Ê½
	end
	
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	if (event == "ADJEST_UI_POS" ) then
		New_Input_ResetPos()
	end
	
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	if (event == "VIEW_RESOLUTION_CHANGED") then
		New_Input_ResetPos()
	end
	
	-- Àë¿ªnpc¹Ø±Õ½çÃæ
	if ( event == "OBJECT_CARED_EVENT" )   then
		if(tonumber(arg0) ~= objCared) then
			return
		end		
		-- Èç¹ûºÍNPCµÄ¾àÀë´óÓÚÒ»¶¨¾àÀë»òÕß±»É¾³ı£¬×Ô¶¯¹Ø±Õ
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			New_Input_Clicked_Cancel()
		end	
	end
	
	-- ¹Ø±Õ½çÃæ
	if( event == "CLOSE_NEW_INPUT")	 then
		New_Input_Clicked_Cancel()
	end
	
	-- ¹Ø±Õ½çÃæ
	if( event == "PS_CLOSE_SHOP_MAG")	 then
		New_Input_Clicked_Cancel()
	end

end

--===============================================
-- Òş²Ø
--===============================================
function New_Input_OnHiden()
	--±äÁ¿ÖØÖÃ
	g_SelectType = -1
	--¿Ø¼şÇå¿Õ
	New_Input_Clear()
end

--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function New_Input_ResetPos()
	New_InputFrame : SetProperty("UnifiedXPosition", g_New_Input_Frame_UnifiedXPosition)
	New_InputFrame : SetProperty("UnifiedYPosition", g_New_Input_Frame_UnifiedYPosition)
end

--===============================================
-- Çå¿Õ
--===============================================
function New_Input_Clear()
	--ÎÄ×ÖÄÚÈİÇå¿Õ
	New_InputGold:SetText("")
	New_InputSilver:SetText("")
	New_InputCopperCoin:SetText("")
	New_InputText3:SetText("")
	--¹â±êÄ¬ÈÏÎ»ÖÃ
	New_InputGold:SetProperty("DefaultEditBox", "False")
	New_InputSilver:SetProperty("DefaultEditBox", "False")	
	New_InputCopperCoin:SetProperty("DefaultEditBox", "False")
	New_InputText3:SetProperty("DefaultEditBox", "False")	
	--È·ÈÏ°´Å¥Ä¬ÈÏ½ûÓÃ
	New_InputAccept:Disable()	
end

--===============================================
-- È·¶¨
--===============================================
function New_Input_Clicked_Accept()
	--²ÎÊı¼ì²â
	if g_SelectType ~= SALETYPE_MONEY and g_SelectType ~= SALETYPE_YUANBAO then
		return
	end

	--½ğ±ÒÅÌ³ö
	if g_SelectType == SALETYPE_MONEY then
		local szGold = New_InputGold:GetText()
		local szSilver = New_InputSilver:GetText()
		local szCopperCoin = New_InputCopperCoin:GetText()
		--ÔÚ³ÌĞòÀïÍ·ÔÙ¼ì²âÊäÈë×Ö·ûµÄÓĞĞ§ĞÔºÍÊıÖµ
		local bAvailability,nMoney = Bank:GetInputMoney(szGold,szSilver,szCopperCoin)		
		--???Ê²Ã´Çé¿öÏÂÊ§°ÜĞèÒªÔÙ¶¨
		if(bAvailability == true) then
			--ÊäÈë²»ºÏ·¨
			if (tonumber(nMoney) < 1) then
				New_InputGold:SetText("")
				New_InputSilver:SetText("")
				New_InputCopperCoin:SetText("")
				New_InputGold:SetProperty("DefaultEditBox", "True")
				PushDebugMessage("Giá sang ti®m Thß½ng ğiªm không ğßşc th¤p h½n 1 ğ°ng")
				return
			elseif (tonumber(nMoney) > 100000000) then
				New_InputGold:SetText("")
				New_InputSilver:SetText("")
				New_InputCopperCoin:SetText("")
				New_InputGold:SetProperty("DefaultEditBox", "True")
				PushDebugMessage("Giá cä thß½ng ğiªm bày bán không ğßşc quá 10000 vàng, xin hãy nh§p lÕi.")
				return
			end
			--È·ÈÏÅÌ³ö
			PlayerShop:Transfer("info", "sale", nMoney, g_SelectType)
			--¹Ø±Õ½çÃæ
			New_Input_Clicked_Cancel()
		end
	elseif g_SelectType == SALETYPE_YUANBAO then
		local szYuanbao = New_InputText3:GetText()
		--ÊäÈë²»ºÏ·¨
		if (tonumber(szYuanbao) < 1) then
			New_InputText3:SetText("")
			New_InputText3:SetProperty("DefaultEditBox", "True")		
			PushDebugMessage("Giá sang ti®m Thß½ng ğiªm không ğßşc th¤p h½n 1 Kim Nguyên Bäo")
			return
		elseif (tonumber(szYuanbao) > 100000) then
			New_InputText3:SetText("")
			New_InputText3:SetProperty("DefaultEditBox", "True")		
			PushDebugMessage("Giá sang ti®m Thß½ng ğiªm không ğßşc cao h½n 100000 Kim Nguyên Bäo")
			return
		end
		--È·ÈÏÅÌ³ö
		PlayerShop:Transfer("info", "sale", tonumber(szYuanbao), g_SelectType)
		--¹Ø±Õ½çÃæ
		New_Input_Clicked_Cancel()		
	end
end

--===============================================
-- È¡Ïû
--===============================================
function New_Input_Clicked_Cancel()
	--½çÃæÒş²Ø
	this:Hide()
	--È¡Ïû¹ØĞÄ
	this:CareObject(objCared, 0, "New_Input")
end

--===============================================
-- ÊäÈë¸Ä±ä
--===============================================
function New_Input_ChangeMoney()	
	--½ğ±ÒÅÌ³ö
	if g_SelectType == SALETYPE_MONEY then
		local szGold = New_InputGold:GetText()
		local szSilver = New_InputSilver:GetText()
		local szCopperCoin = New_InputCopperCoin:GetText()		
		if szGold == "" and szSilver == "" and szCopperCoin == "" then
			New_InputAccept:Disable()
		else
			New_InputAccept:Enable()
		end
	--Ôª±¦ÅÌ³ö
	elseif g_SelectType == SALETYPE_YUANBAO then
		local szYuanbao = New_InputText3:GetText()	
		if szYuanbao == "" then
			New_InputAccept:Disable()
		else
			New_InputAccept:Enable()
		end
	end
end

--===============================================
-- Ñ¡Ïî¸Ä±ä
--===============================================
function New_Input_ChangeMode(type)
	--²ÎÊı¼ì²â
	if type ~= SALETYPE_MONEY and type ~= SALETYPE_YUANBAO then
		return
	end
	
	--Ä£Ê½ÉèÖÃ
	if g_SelectType == type then
		return
	end
	g_SelectType = type
	
	--¿Ø¼şÇå¿Õ
	New_Input_Clear()
		
	--×´Ì¬ĞŞ¸Ä
	if g_SelectType == SALETYPE_MONEY then
		--µ¥Ñ¡°´Å¥
		New_Input_Bind2:SetCheck(0)
		New_Input_Bind1:SetCheck(1)
		--¹â±êÄ¬ÈÏÎ»ÖÃ
		New_InputGold:SetProperty("DefaultEditBox", "True")		
	elseif g_SelectType == SALETYPE_YUANBAO then
		--µ¥Ñ¡°´Å¥
		New_Input_Bind1:SetCheck(0)
		New_Input_Bind2:SetCheck(1)
		--¹â±êÄ¬ÈÏÎ»ÖÃ
		New_InputText3:SetProperty("DefaultEditBox", "True")
	end
end

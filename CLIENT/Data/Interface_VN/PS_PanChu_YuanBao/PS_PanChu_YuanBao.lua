-- cam ch¸u lña ch÷n phß½ng thÑc
local g_SelectType = -1

-- bàn ra phß½ng thÑc
local SALETYPE_MONEY = 0
local SALETYPE_YUANBAO = 1

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_PS_PanChu_YuanBao_Frame_UnifiedXPosition
local g_PS_PanChu_YuanBao_Frame_UnifiedYPosition

-- npcchú ý
local objCared = -1
local MAX_OBJ_DISTANCE = 3.0

--===============================================
-- PreLoad()
--===============================================
function PS_PanChu_YuanBao_PreLoad()
	this:RegisterEvent("PLAYERSHOP_PANCHU_INPUT_OPEN")
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("PLAYERSHOP_PANCHU_INPUT_CLOSE")
	this:RegisterEvent("PS_CLOSE_SHOP_MAG")
end

--===============================================
-- OnLoad()
--===============================================
function PS_PanChu_YuanBao_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_PS_PanChu_YuanBao_Frame_UnifiedXPosition	= PS_PanChu_YuanBao_Frame : GetProperty("UnifiedXPosition")
	g_PS_PanChu_YuanBao_Frame_UnifiedYPosition	= PS_PanChu_YuanBao_Frame : GetProperty("UnifiedYPosition")
end

--===============================================
-- OnEvent
--===============================================
function PS_PanChu_YuanBao_OnEvent(event)
	-- Tá Khai m£t biên
	if(event == "PLAYERSHOP_PANCHU_INPUT_OPEN") then
		this:Show()			
		-- npcchú ý
		objCared = PlayerShop:GetNpcId()
		this:CareObject(objCared, 1, "PS_PanChu_YuanBao")
		-- thiªt trí m£t biên
		PS_PanChu_YuanBao_ChangeMode(SALETYPE_MONEY)--????????
	end
	
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		PS_PanChu_YuanBao_ResetPos()
	end
	
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	if (event == "VIEW_RESOLUTION_CHANGED") then
		PS_PanChu_YuanBao_ResetPos()
	end
	
	-- r¶i ði npcðóng cØa m£t biên
	if ( event == "OBJECT_CARED_EVENT" )   then
		if(tonumber(arg0) ~= objCared) then
			return
		end		
		-- nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			PS_PanChu_YuanBao_OnHiden()
		end	
	end
	
	-- ðóng cØa m£t biên
	if( event == "PLAYERSHOP_PANCHU_INPUT_CLOSE")	 then
		PS_PanChu_YuanBao_OnHiden()
	end
	
	-- ðóng cØa m£t biên
	if( event == "PS_CLOSE_SHOP_MAG")	 then
		PS_PanChu_YuanBao_OnHiden()
	end

end

--===============================================
-- che d¤u
--===============================================
function PS_PanChu_YuanBao_OnHiden()
	--lßþng biªn ð±i trùng trí
	g_SelectType = -1
	--kh±ng ki®n thanh Không
	PS_PanChu_YuanBao_Clear()
	--m£t biên che d¤u
	this:Hide()
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "PS_PanChu_YuanBao")
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function PS_PanChu_YuanBao_ResetPos()
	PS_PanChu_YuanBao_Frame : SetProperty("UnifiedXPosition", g_PS_PanChu_YuanBao_Frame_UnifiedXPosition)
	PS_PanChu_YuanBao_Frame : SetProperty("UnifiedYPosition", g_PS_PanChu_YuanBao_Frame_UnifiedYPosition)
end

--===============================================
-- thanh Không
--===============================================
function PS_PanChu_YuanBao_Clear()
	--vån tñ nµi dung thanh Không
	PS_PanChu_YuanBao_Gold:SetText("")
	PS_PanChu_YuanBao_Silver:SetText("")
	PS_PanChu_YuanBao_CopperCoin:SetText("")
	PS_PanChu_YuanBao_InputYuanBao:SetText("")
	--con trö cam ch¸u v¸ trí
	PS_PanChu_YuanBao_Gold:SetProperty("DefaultEditBox", "False")
	PS_PanChu_YuanBao_Silver:SetProperty("DefaultEditBox", "False")	
	PS_PanChu_YuanBao_CopperCoin:SetProperty("DefaultEditBox", "False")
	PS_PanChu_YuanBao_InputYuanBao:SetProperty("DefaultEditBox", "False")	
	--xác nh§n cái nút cam ch¸u c¤m dùng
	PS_PanChu_YuanBao_Accept:Disable()	
end

--===============================================
-- xác ð¸nh
--===============================================
function PS_PanChu_YuanBao_Accept_Clicked()
	--tham s¯ ki¬m tra ðo lß¶ng
	if g_SelectType ~= SALETYPE_MONEY and g_SelectType ~= SALETYPE_YUANBAO then
		return
	end

	--Kim T® bàn ra
	if g_SelectType == SALETYPE_MONEY then
		local szGold = PS_PanChu_YuanBao_Gold:GetText()
		local szSilver = PS_PanChu_YuanBao_Silver:GetText()
		local szCopperCoin = PS_PanChu_YuanBao_CopperCoin:GetText()
		--· trình tñ bên trong Tái ki¬m tra ðo lß¶ng ðßa vào tñ phù hæu hi®u tính t±ng s¯ giá tr¸
		local bAvailability,nMoney = Bank:GetInputMoney(szGold,szSilver,szCopperCoin)		
		--cái gì dß¾i tình hu¯ng th¤t bÕi c¥n Tái ð¸nh
		if(bAvailability == true) then
			--ðßa vào không hþp pháp
			if (tonumber(nMoney) < 1) then
				PS_PanChu_YuanBao_Gold:SetText("")
				PS_PanChu_YuanBao_Silver:SetText("")
				PS_PanChu_YuanBao_CopperCoin:SetText("")
				PS_PanChu_YuanBao_Gold:SetProperty("DefaultEditBox", "True")
				PushDebugMessage("Giá sang ti®m Thß½ng ðiªm không ðßþc th¤p h½n 1 ð°ng")
				return
			elseif (tonumber(nMoney) > 100000000) then
				PS_PanChu_YuanBao_Gold:SetText("")
				PS_PanChu_YuanBao_Silver:SetText("")
				PS_PanChu_YuanBao_CopperCoin:SetText("")
				PS_PanChu_YuanBao_Gold:SetProperty("DefaultEditBox", "True")
				PushDebugMessage("Bàn ra cØa hàng giá cä không th¬ vßþt qua 10000 Kim, xin mµt l¥n næa ðßa vào")
				return
			end
			--xác nh§n bàn ra
			PlayerShop:Transfer("info", "sale", nMoney, g_SelectType)
			--ðóng cØa m£t biên
			PS_PanChu_YuanBao_OnHiden()
		end
	elseif g_SelectType == SALETYPE_YUANBAO then
		local szYuanbao = PS_PanChu_YuanBao_InputYuanBao:GetText()
		--ðßa vào không hþp pháp
		if (tonumber(szYuanbao) < 1) then
			PS_PanChu_YuanBao_InputYuanBao:SetText("")
			PS_PanChu_YuanBao_InputYuanBao:SetProperty("DefaultEditBox", "True")		
			PushDebugMessage("Giá sang ti®m Thß½ng ðiªm không ðßþc th¤p h½n 1 Kim Nguyên Bäo")
			return
		elseif (tonumber(szYuanbao) > 100000) then
			PS_PanChu_YuanBao_InputYuanBao:SetText("")
			PS_PanChu_YuanBao_InputYuanBao:SetProperty("DefaultEditBox", "True")		
			PushDebugMessage("Bàn ra cØa hàng giá cä không th¬ vßþt qua 100000 nguyên bäo, xin mµt l¥n næa ðßa vào")
			return
		end
		--xác nh§n bàn ra
		PlayerShop:Transfer("info", "sale", tonumber(szYuanbao), g_SelectType)
		--ðóng cØa m£t biên
		PS_PanChu_YuanBao_OnHiden()		
	end
end

--===============================================
-- hüy bö
--===============================================
function PS_PanChu_YuanBao_Cancel_Clicked()
	PS_PanChu_YuanBao_OnHiden();
end

--===============================================
-- ðßa vào thay ð±i
--===============================================
function PS_PanChu_YuanBao_ChangeMoney()	
	--Kim T® bàn ra
	if g_SelectType == SALETYPE_MONEY then
		local szGold = PS_PanChu_YuanBao_Gold:GetText()
		local szSilver = PS_PanChu_YuanBao_Silver:GetText()
		local szCopperCoin = PS_PanChu_YuanBao_CopperCoin:GetText()		
		if szGold == "" and szSilver == "" and szCopperCoin == "" then
			PS_PanChu_YuanBao_Accept:Disable()
		else
			PS_PanChu_YuanBao_Accept:Enable()
		end
	--nguyên bäo bàn ra
	elseif g_SelectType == SALETYPE_YUANBAO then
		local szYuanbao = PS_PanChu_YuanBao_InputYuanBao:GetText()	
		if szYuanbao == "" then
			PS_PanChu_YuanBao_Accept:Disable()
		else
			PS_PanChu_YuanBao_Accept:Enable()
		end
	end
end

--===============================================
-- ch÷n hÕng thay ð±i
--===============================================
function PS_PanChu_YuanBao_ChangeMode(type)
	--tham s¯ ki¬m tra ðo lß¶ng
	if type ~= SALETYPE_MONEY and type ~= SALETYPE_YUANBAO then
		return
	end
	
	--hình thÑc thiªt trí
	if g_SelectType == type then
		return
	end
	g_SelectType = type
	
	--kh±ng ki®n thanh Không
	PS_PanChu_YuanBao_Clear()
		
	--trÕng thái sØa chæa
	if g_SelectType == SALETYPE_MONEY then
		--ðan ch÷n cái nút
		PS_PanChu_YuanBao_YuanBao:SetCheck(0)
		PS_PanChu_YuanBao_Money:SetCheck(1)

		PS_PanChu_YuanBao_Gold:SetText("")
		PS_PanChu_YuanBao_Silver:SetText("")
		PS_PanChu_YuanBao_CopperCoin:SetText("")
		PS_PanChu_YuanBao_InputYuanBao:SetText("")
		--con trö cam ch¸u v¸ trí
		PS_PanChu_YuanBao_Gold:SetProperty("DefaultEditBox", "True")		
	elseif g_SelectType == SALETYPE_YUANBAO then
		--ðan ch÷n cái nút
		PS_PanChu_YuanBao_Money:SetCheck(0)
		PS_PanChu_YuanBao_YuanBao:SetCheck(1)

		PS_PanChu_YuanBao_Gold:SetText("")
		PS_PanChu_YuanBao_Silver:SetText("")
		PS_PanChu_YuanBao_CopperCoin:SetText("")
		PS_PanChu_YuanBao_InputYuanBao:SetText("")
		--con trö cam ch¸u v¸ trí
		PS_PanChu_YuanBao_InputYuanBao:SetProperty("DefaultEditBox", "True")
	end
end
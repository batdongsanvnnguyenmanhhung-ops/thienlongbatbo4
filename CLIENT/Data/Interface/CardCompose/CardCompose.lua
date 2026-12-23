local g_CurSelInfantIndex= 0
local g_MaxInfantCount = 1
local g_targetId = -1

local g_CardCompose_Frame_UnifiedXPosition;
local g_CardCompose_Frame_UnifiedYPosition;

local g_SrcCard = -1
local g_DestCard = -1

local g_SrcBagIndex = -1
local g_DestBagIndex = -1

local g_NotifyBind = 1

local g_MoneyCost = 10000

local g_SuccRate = {
	[1] = 65,
	[2] = 45,
	[3] = 35,
	[4] = 100,
}
local ItemIDQual = -1
function CardCompose_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)

	this:RegisterEvent("UPDATE_INFANT_CARD_COMPOSE");
	this:RegisterEvent("INFANT_CARD_COMPOSE_CONFIRM")
	this:RegisterEvent("INFANT_CARD_COMPOSE_CONFIRM_OK")
	this:RegisterEvent("TOGGLE_UPDATE_INFANT");
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false);
	this:RegisterEvent("MONEY_CHANGE_EX",false);
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false);
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
end

function CardCompose_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_CardCompose_Frame_UnifiedXPosition	= CardCompose_Frame:GetProperty("UnifiedXPosition");
	g_CardCompose_Frame_UnifiedYPosition	= CardCompose_Frame:GetProperty("UnifiedYPosition");
	g_SrcCard = CardCompose_Object1
	g_DestCard = CardCompose_Object2
end

function CardCompose_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 2013111801 then
		local xx = Get_XParam_INT(0);
		g_targetId = DataPool : GetNPCIDByServerID(xx);
		if g_targetId == -1 then
			return
		end
		CardCompose_BeginCareObject()
		CardCompose_UpdateInfo(-1, -1)
		this:Show()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible() then   
            -------------------///////////////////ÅÐ¶ÏÏÂÊÇ·ñÊÇµä¼®31001000 - 31004023
            local itemId = PlayerPackage:GetItemTableIndex(tonumber(arg1))
			if itemId < 10230011 or itemId > 10233064 then
			   PushDebugMessage("#{KPWFS_131112_14}"..itemId)
			   return
			end
			local srcQual = -1
			local destQual = -1
			if g_SrcBagIndex == -1 then --????
				if g_DestBagIndex ~= -1 then
					srcQual = GetInfantCard_Qual(tonumber(arg1))
					destQual = GetInfantCard_Qual(g_DestBagIndex)
					if srcQual ~= destQual then
						PushDebugMessage("#{KPWFS_131112_15}")
						return 
					end
				end
			else --????
				srcQual = GetInfantCard_Qual(g_SrcBagIndex)
				destQual = GetInfantCard_Qual(tonumber(arg1))
				if srcQual ~= destQual then
					PushDebugMessage("#{KPWFS_131112_15}")
					return 
				end
			end
			if srcQual >= 4 then
			   PushDebugMessage("Nên ði¬n t¸ch ðã ð¥y c¤p! Không th¬ lÕi thång c¤p.")
			   return
			end
			if g_SrcBagIndex == -1 then --????
				CardCompose_UpdateInfo(tonumber(arg1), 1)
			else --????
				CardCompose_UpdateInfo(tonumber(arg1), 2)
			end
	elseif (event == "INFANT_CARD_COMPOSE_CONFIRM_OK") and this:IsVisible() then
		g_NotifyBind = 0
	-- elseif (event=="TOGGLE_UPDATE_INFANT") then
	-- 	CardCompose_UpdateInfo();
	elseif (event=="PACKAGE_ITEM_CHANGED_EX") and this:IsVisible() then
		if not arg0 or tonumber( arg0 ) == -1 then
			return
		end
		if g_SrcBagIndex == tonumber(arg0) then
			CardCompose_Resume_Gem(21)
		end
		if g_DestBagIndex == tonumber(arg0) then
			CardCompose_Resume_Gem(22)
		end
	elseif (event == "RESUME_ENCHASE_GEM_EX") then
		if arg0 then
			if tonumber(arg0) == 21 then
				CardCompose_Resume_Gem( 21 )
			elseif tonumber(arg0) == 22 then
				CardCompose_Resume_Gem( 22 )
			end
			
		end
	elseif (event=="MONEY_CHANGE_EX") then
		CardCompose_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	elseif (event=="MONEYJZ_CHANGE_EX") then
		CardCompose_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	elseif( event == "ADJEST_UI_POS" ) then
		CardCompose_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		CardCompose_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		CardCompose_OnHiden()
	end
end
--bagIndexÎª±³°üÖÐµÄË÷ÒýºÅ£¬type 1Îª×ó²à¿¨ÅÆ 2ÎªÓÒ²à¿¨ÅÆ
function CardCompose_UpdateInfo(bagIndex, type)
	g_NotifyBind = 1

	g_SrcCard:SetActionItem(-1)
	g_DestCard:SetActionItem(-1)
		
	if bagIndex ~= -1 or type ~= -1 then
		if type == 1 then
			LifeAbility : Lock_Packet_Item( g_SrcBagIndex, 0 )
			g_SrcBagIndex = bagIndex
		elseif type == 2 then
			LifeAbility : Lock_Packet_Item( g_DestBagIndex, 0 )
			g_DestBagIndex = bagIndex
		end
	end	
	if g_SrcBagIndex == -1 or g_DestBagIndex == -1 then

		CardCompose_Info1:SetText("#{KPWFS_131112_11}")
		CardCompose_Money:SetProperty("MoneyNumber", tostring(0));
	else
		local qual = GetInfantCard_Qual(g_SrcBagIndex)
		CardCompose_Info1:SetText("#GXác xu¤t thành công: "..g_SuccRate[qual].."%")
		CardCompose_Money:SetProperty("MoneyNumber", tostring(g_MoneyCost));
	end
	
	local srcCard = -1
	local destCard = -1
	if g_SrcBagIndex ~= -1 then
		srcCard = EnumAction(g_SrcBagIndex, "packageitem")
		g_SrcCard:SetActionItem(srcCard:GetID())
		LifeAbility : Lock_Packet_Item( g_SrcBagIndex, 1 )
	end
	if g_DestBagIndex ~= -1 then
		destCard = EnumAction(g_DestBagIndex, "packageitem")
		g_DestCard:SetActionItem(destCard:GetID())
		LifeAbility : Lock_Packet_Item( g_DestBagIndex, 1 )
	end

	CardCompose_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	CardCompose_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));

	if g_SrcBagIndex == -1 or g_DestBagIndex == -1 then
		CardCompose_OK:Disable()
	else
		CardCompose_OK:Enable()
	end

end
function GetInfantCard_Qual(PaketPos)
   local itemId = PlayerPackage:GetItemTableIndex(tonumber(PaketPos))
   local Qual = math.mod(itemId,10)
   return Qual
end
function CardCompose_Buttons_Clicked()

	--ÊÇ·ñ¾ùÒÑ·ÅÈë¿¨ÅÆ
	if g_SrcBagIndex == -1 or g_DestBagIndex == -1 then
		PushDebugMessage("#{KPWFS_131112_24}")
		return
	end
	-- Æ·ÖÊÊÇ·ñÏàÍ¬
	local srcQual = GetInfantCard_Qual(g_SrcBagIndex)
	local destQual = GetInfantCard_Qual(g_DestBagIndex)
	if srcQual ~= destQual then
		PushDebugMessage("#{KPWFS_131112_24}")
		return
	end

	--ÎïÆ·ÊÇ·ñÒÑ¾­¼ÓËø
	if PlayerPackage:IsLock(g_SrcBagIndex) == 1 or PlayerPackage:IsLock(g_DestBagIndex) == 1 then
		PushDebugMessage("#{KPWFS_131112_25}")
		return
	end
	-- ¼ì²éÉíÉÏµÄ½ðÇ®ÊÇ·ñ×ã¹»
	local selfMoney = Player : GetData( "MONEY" ) + Player : GetData( "MONEY_JZ" )
	if selfMoney < g_MoneyCost then
		PushDebugMessage("#{KPWFS_131112_26}")
		return
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("InfantSystem");
		Set_XSCRIPT_ScriptID(229027);
		Set_XSCRIPT_Parameter(0,3);
		Set_XSCRIPT_Parameter(1,g_SrcBagIndex);
		Set_XSCRIPT_Parameter(2,g_DestBagIndex);
		Set_XSCRIPT_ParamCount(3);
	Send_XSCRIPT();
	CardCompose_Resume_Gem(21)
	CardCompose_Resume_Gem(22)
end

function CardCompose_Resume_Gem(index)
	if not this : IsVisible() then
		return
	end

	if index == 21 then
		LifeAbility : Lock_Packet_Item( g_SrcBagIndex, 0 )
		g_SrcCard:SetActionItem(-1)
		g_SrcBagIndex = -1
		CardCompose_UpdateInfo(-1, 1)
	elseif index == 22 then
		LifeAbility : Lock_Packet_Item( g_DestBagIndex, 0 )
		g_DestCard:SetActionItem(-1)
		g_DestBagIndex = -1
		CardCompose_UpdateInfo(-1, 2)
	end

	
end

--================================================
-- ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function CardCompose_ResetPos()
	CardCompose_Frame:SetProperty("UnifiedXPosition", g_CardCompose_Frame_UnifiedXPosition);
	CardCompose_Frame:SetProperty("UnifiedYPosition", g_CardCompose_Frame_UnifiedYPosition);
end

function CardCompose_OnHiden()
	g_NotifyBind = 1
	CardCompose_StopCareObject()
	LifeAbility : Lock_Packet_Item( g_SrcBagIndex, 0 )
	LifeAbility : Lock_Packet_Item( g_DestBagIndex, 0 )
	g_SrcBagIndex = -1
	g_DestBagIndex = -1
	this:Hide();
end

--=========================================================
--¿ªÊ¼¹ØÐÄNPC£¬
--ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨ â¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
--Èç¹ûÓÐµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓÐµÄ¡°¹ØÐÄ¡±
--=========================================================
function CardCompose_BeginCareObject()
	this:CareObject(g_targetId, 1, "CardCompose")
end


--=========================================================
--Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function CardCompose_StopCareObject()
	this:CareObject(g_targetId, 0, "CardCompose")
end
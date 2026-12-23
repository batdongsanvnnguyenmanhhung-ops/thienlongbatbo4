local g_CurSelInfantIndex= 0
local g_MaxInfantCount = 1
local g_targetId = -1

local g_BagIndex = -1
local g_Card = -1
local g_MoneyCost =10000

local g_NotifyBind = 1

local g_CardStrengthen_Frame_UnifiedXPosition;
local g_CardStrengthen_Frame_UnifiedYPosition;

local g_Stars

local g_ItemID_1 = 38000807 --°ó¶¨
local g_ItemID_2 = 38000808 --·Ç°ó¶¨

local g_CardStrengthen_YuanBaoPay = 1

local BaseValueString = {
	[0] = "Ðµc công",
	[1] = "Huy«n công",
	[2] = "Höa công",
	[3] = "Bång công",
	[4] = "Th¬ lñc",
	[5] = "Thân pháp",
	[6] = "Né tránh",
	[7] = "Chí mÕng",
	[8] = "Chính xác",
}

local SteppedUp_Yuanbao = {
	[0] = 39432,
	[1] = 39332,
	[2] = 39166,
	[3] = 38916,
	[4] = 38250,
	[5] = 37000,
	[6] = 35000,
	[7] = 30000,
	[8] = 20000,
}

function CardStrengthen_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)

	this:RegisterEvent("UPDATE_INFANT_CARD_STRENGTH");
	this:RegisterEvent("INFANT_CARD_STRENGTH_CONFIRM");
	this:RegisterEvent("INFANT_CARD_STRENGTH_CONFIRM_OK");
	this:RegisterEvent("TOGGLE_UPDATE_INFANT");
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false);
	this:RegisterEvent("MONEY_CHANGE_EX",false);
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false);
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
end

function CardStrengthen_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_CardStrengthen_Frame_UnifiedXPosition	= CardStrengthen_Frame:GetProperty("UnifiedXPosition");
	g_CardStrengthen_Frame_UnifiedYPosition	= CardStrengthen_Frame:GetProperty("UnifiedYPosition");

	g_Card = CardStrengthen_Object

	g_Stars={
			CardStrengthen_StaticPart_Star1,
			CardStrengthen_StaticPart_Star2,
			CardStrengthen_StaticPart_Star3,
			CardStrengthen_StaticPart_Star4,
			CardStrengthen_StaticPart_Star5,
			CardStrengthen_StaticPart_Star6,
			CardStrengthen_StaticPart_Star7,
			CardStrengthen_StaticPart_Star8,
			CardStrengthen_StaticPart_Star9,
	};
	for i=1,9 do
		g_Stars[i]:Hide();
	end;
	
	g_CardStrengthen_YuanBaoPay = 1;
	CardStrengthen_YuanBaoPay:SetCheck(g_CardStrengthen_YuanBaoPay)
end

function CardStrengthen_OnEvent(event)
	
	if event == "UI_COMMAND" and tonumber(arg0) == 2013111802 then
		local xx = Get_XParam_INT(0);
		g_targetId = DataPool : GetNPCIDByServerID(xx);
		if g_targetId == -1 then
			return
		end
		CardStrengthen_BeginCareObject()
		CardStrengthen_UpdateInfo(g_BagIndex)
		
		if g_CardStrengthen_YuanBaoPay == 1 or g_CardStrengthen_YuanBaoPay == 0 then
			CardStrengthen_YuanBaoPay:SetCheck(g_CardStrengthen_YuanBaoPay)
		end
		this:Show()
	elseif event == "UPDATE_INFANT_CARD_STRENGTH" and this:IsVisible() then
		local enhancelevel = PlayerPackage:GetInfantCard_EnhanceLevel(tonumber(arg0))
		if enhancelevel >=9 then
			PushDebugMessage("#{KPWFS_131112_45}")
			return
		end

		if g_BagIndex ~= -1 then
			LifeAbility:Lock_Packet_Item(g_BagIndex, 0)
		end

		CardStrengthen_UpdateInfo(tonumber(arg0))
	elseif event == "INFANT_CARD_STRENGTH_CONFIRM_OK" and this:IsVisible() then
		g_NotifyBind = 0; 
	-- elseif (event=="TOGGLE_UPDATE_INFANT") then
	-- 	CardStrengthen_UpdateInfo();
	elseif (event=="PACKAGE_ITEM_CHANGED_EX") then
		if( arg0~= nil and -1 == tonumber(arg0)) then
			return;
		end
		if g_BagIndex == tonumber(arg0) then
			local enhancelevel = PlayerPackage:GetInfantCard_EnhanceLevel(g_BagIndex)
			if enhancelevel >= 9 then
				CardStrengthen_Resume_Gem(21)
			else
				CardStrengthen_UpdateInfo(g_BagIndex)
			end
			
		end
	elseif (event=="RESUME_ENCHASE_GEM_EX") then
		if arg0 then
			if tonumber(arg0) == 31 then
				CardStrengthen_Resume_Gem( 21 )
			end
			
		end
	elseif (event=="MONEY_CHANGE_EX") then
		CardStrengthen_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	elseif (event=="MONEYJZ_CHANGE_EX") then
		CardStrengthen_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	elseif( event == "ADJEST_UI_POS" ) then
		CardStrengthen_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		CardStrengthen_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		CardStrengthen_OnHiden()
	end
end

function CardStrengthen_UpdateInfo(bagIndex)
	g_NotifyBind = 1
	g_Card:SetActionItem(-1)

	g_BagIndex = bagIndex

	if bagIndex == -1 then
		CardStrengthen_Info4:SetText("")
		CardStrengthen_Info6:SetText("#{KPWFS_131112_40}")
		CardStrengthen_Money:SetProperty("MoneyNumber", tostring(0));
		for i=1, 9 do
			g_Stars[i]:SetProperty("Animate", "Animate_Card_DarkStar");
			g_Stars[i]:Show();
		end
	else
		local rate = PlayerPackage:GetInfantCard_SuccRate(g_BagIndex) /10
		--³É¹¦ÂÊ
		CardStrengthen_Info4:SetText(rate.."%")
		local curvalue = PlayerPackage:GetInfantCard_CurValue(g_BagIndex)
		local nextvalue = PlayerPackage:GetInfantCard_NextValue(g_BagIndex)
		local cardtype = PlayerPackage:GetInfatnCard_CardType(g_BagIndex)
		--ÊýÖµÌáÉý
		CardStrengthen_Info6:SetText(BaseValueString[cardtype]..": +"..curvalue.."->".."#H+"..nextvalue)
		--»¨·Ñ½ðÇ®
		CardStrengthen_Money:SetProperty("MoneyNumber", tostring(g_MoneyCost));
		--ÐÇÐÇ
		local enhancelevel = PlayerPackage:GetInfantCard_EnhanceLevel(g_BagIndex)
		for i=1,enhancelevel do
			g_Stars[i]:SetProperty("Animate", "Animate_Card_NoFlashStar");
			g_Stars[i]:Show();
		end
		for i=enhancelevel+1, 9 do
			g_Stars[i]:SetProperty("Animate", "Animate_Card_DarkStar");
			g_Stars[i]:Show();
		end
	end


	local card = -1
	if bagIndex ~= -1 then
		card = EnumAction(bagIndex, "packageitem")
		g_Card:SetActionItem(card:GetID())
		LifeAbility : Lock_Packet_Item( bagIndex, 1 )
	end



	CardStrengthen_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	CardStrengthen_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));

	if g_BagIndex == -1 then
		CardStrengthen_OK:Disable()
		CardStrengthen_SteppedUp:Disable()
		CardStrengthen_SteppedUp_Animate:Play(false)
	else
		CardStrengthen_OK:Enable()
		CardStrengthen_SteppedUp:Enable()
		CardStrengthen_SteppedUp_Animate:Play(true)
	end
end
function CardStrengthen_Resume_Gem( index )
	if not this : IsVisible() then
		return
	end

	if index == 21 then
		LifeAbility : Lock_Packet_Item( g_BagIndex, 0 )
		g_Card:SetActionItem(-1)
		g_BagIndex = -1
	end

	CardStrengthen_UpdateInfo(g_BagIndex)

end

function CardStrengthen_SteppedUp_Clicked()

	if  Player:GetData("LEVEL") < 15 then
		PushDebugMessage("#{ZSJX_140707_04}") --µ±ÄãµÄµÈ¼¶´ïµ½15¼¶Ê±£¬²ÅÄÜÊ¹ÓÃ¸Ã¹¦ÄÜ¡£
		return
	end
	
	--ÅÐ¶Ïµç»°ÃÜ±£ºÍ¶þ¼¶ÃÜÂë±£»¤
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then		
		return
	end
	-- ÅÐ¶ÏÊÇ·ñÎª°²È«Ê±¼ä
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end
	
	--¸ñ×ÓÖÐÊÇ·ñÓÐÎïÆ·
	if g_BagIndex == -1 then
		PushDebugMessage("#{ZSJX_140707_05}")
		return
	end
	
		--Ç¿»¯µÈ¼¶ÊÇ·ñÒÑÂú
	local enhancelevel = PlayerPackage:GetInfantCard_EnhanceLevel(g_BagIndex)
	if enhancelevel >= 9 then
		PushDebugMessage("#{KPWFS_131112_45}")
		return
	end
	
	local needyuanbao = SteppedUp_Yuanbao[enhancelevel] 
	PushEvent( "INFANT_CARD_STEPUP_CONFIRM", g_BagIndex, enhancelevel,needyuanbao )	
	
end

function CardStrengthen_Buttons_Clicked()
	--¸ñ×ÓÖÐÊÇ·ñÓÐÎïÆ·
	if g_BagIndex == -1 then
		PushDebugMessage("#{KPWFS_131112_44}")
		return
	end
	--Ç¿»¯µÈ¼¶ÊÇ·ñÒÑÂú
	local enhancelevel = PlayerPackage:GetInfantCard_EnhanceLevel(g_BagIndex)
	if enhancelevel >= 9 then
		PushDebugMessage("#{KPWFS_131112_45}")
		return
	end
	--ÊÇ·ñÓÐµä¼®×¢½â
	--local itemNum = PlayerPackage:CountAvailableItemByIDTable(g_ItemID_1) + PlayerPackage:CountAvailableItemByIDTable(g_ItemID_2)
	--if itemNum <= 0 then
	--	PushDebugMessage("#{KPWFS_131112_46}")
	--	return 
	--end
	-- ¼ì²éÉíÉÏµÄ½ðÇ®ÊÇ·ñ×ã¹»
	local selfMoney = Player : GetData( "MONEY" ) + Player : GetData( "MONEY_JZ" )
	if selfMoney < g_MoneyCost then
		PushDebugMessage("#{KPWFS_131112_26}")
		return
	end

	if PlayerPackage:CountAvailableItemByIDTable(g_ItemID_1) >= 1 and PlayerPackage:GetItemBindStatusByIndex(g_BagIndex) ~= 1 
		and g_NotifyBind == 1 then
		PushEvent( "INFANT_CARD_STRENGTH_CONFIRM", g_BagIndex, g_targetId )	
		--ShowSystemInfo("KPWFS_131112_49")
		return
	end
	
	local index, bindState = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(g_ItemID_2))
	if bindState == 1 and PlayerPackage:GetItemBindStatusByIndex(g_BagIndex) ~= 1 
		and g_NotifyBind == 1 then
		PushEvent( "INFANT_CARD_STRENGTH_CONFIRM", g_BagIndex, g_targetId )	
		--ShowSystemInfo("KPWFS_131112_49")
		return
	end

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("StudyBooks");
		Set_XSCRIPT_ScriptID(890630);
		Set_XSCRIPT_Parameter(0,g_BagIndex);
		Set_XSCRIPT_Parameter(1,tonumber(CardStrengthen_YuanBaoPay:GetCheck()));
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();
end

--================================================
-- ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function CardStrengthen_ResetPos()
	CardStrengthen_Frame:SetProperty("UnifiedXPosition", g_CardStrengthen_Frame_UnifiedXPosition);
	CardStrengthen_Frame:SetProperty("UnifiedYPosition", g_CardStrengthen_Frame_UnifiedYPosition);
end

function CardStrengthen_OnHiden()
	g_NotifyBind = 1
	LifeAbility : Lock_Packet_Item( g_BagIndex, 0 )
	for i=1,9 do
		g_Stars[i]:Hide();
	end;
	g_BagIndex = -1
	g_CardStrengthen_YuanBaoPay = CardStrengthen_YuanBaoPay:GetCheck();
	this:Hide();
end

--=========================================================
--¿ªÊ¼¹ØÐÄNPC£¬
--ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨Õâ¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
--Èç¹ûÓÐµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓÐµÄ¡°¹ØÐÄ¡±
--=========================================================
function CardStrengthen_BeginCareObject()
	this:CareObject(g_targetId, 1, "CardStrengthen")
end

--=========================================================
--Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function CardStrengthen_StopCareObject()
	this:CareObject(g_targetId, 0, "CardStrengthen")
end
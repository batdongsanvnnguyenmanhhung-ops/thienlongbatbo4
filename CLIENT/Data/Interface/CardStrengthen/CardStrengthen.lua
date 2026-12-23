local g_CurSelInfantIndex= 0
local g_MaxInfantCount = 1
local g_targetId = -1

local g_BagIndex = -1
local g_Card = -1
local g_MoneyCost =10000

local g_NotifyBind = 1

local g_NotifyYuanBao = 1

local g_CardStrengthen_Frame_UnifiedXPosition;
local g_CardStrengthen_Frame_UnifiedYPosition;

local g_Stars

local g_ItemID_1 = 38000807 --??
local g_ItemID_2 = 38000808 --???

local g_CardStrengthen_YuanBaoPay = 1

local BaseValueString = {
	[0] = "Ðµc Công ðánh",
	[1] = "Huy«n Công ðánh",
	[2] = "Höa công",
	[3] = "Bång Công ðánh",
	[4] = "Th¬ lñc",
	[5] = "Thân pháp",
	[6] = "Thi¬m T¸",
	[7] = "Hi¬u ý",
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

function GetInfantCard_EnhanceLevel(nIndex)
	local  nStr = PlayerPackage:GetAuthorInfoCreator(nIndex)
    local nlevel = 0
	if nStr ~= "" then
	   local Pos1_top,Pos2_top,level = string.find(nStr, "&ZNDJ(%w)")
		return tonumber(level)
	end
	return nlevel	 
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
	elseif event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible() then
		local enhancelevel = GetInfantCard_EnhanceLevel(tonumber(arg1))
		
		if enhancelevel >=9 then
			PushDebugMessage("#{KPWFS_131112_45}")
			return
		end

		if g_BagIndex ~= -1 then
			LifeAbility:Lock_Packet_Item(g_BagIndex, 0)
		end
		g_NotifyYuanBao = 0
		CardStrengthen_UpdateInfo(tonumber(arg1))
	elseif event == "INFANT_CARD_STRENGTH_CONFIRM_OK" and this:IsVisible() then
		g_NotifyBind = 0; 
	 elseif event == "UI_COMMAND" and tonumber(arg0) == 20210321 then
	 	CardStrengthen_UpdateInfo(Get_XParam_INT(0));
	elseif (event=="PACKAGE_ITEM_CHANGED_EX") then
		if( arg0~= nil and -1 == tonumber(arg0)) then
			return;
		end
		if g_BagIndex == tonumber(arg0) then
			local enhancelevel = GetInfantCard_EnhanceLevel(g_BagIndex)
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
		local rate = {[0]=100,[1]=70,[2]=60,[3]=50,[4]=40,[5]=30,[6]=20,[7]=10,[8]=5}
		--³É¹¦ÂÊ
		local ncurvalue = GetInfantCard_EnhanceLevel(bagIndex)
		local  nStr = PlayerPackage:GetAuthorInfoCreator(bagIndex)
		local _,_,cardtype,_,_,tcurvalue= Infant_GetCardData9(nStr)
		CardStrengthen_Info4:SetText(rate[ncurvalue].."%")
		local nextvalue = (tcurvalue*ncurvalue)+tcurvalue--?????????*???+????
		--ÊýÖµÌáÉý
		CardStrengthen_Info6:SetText(BaseValueString[cardtype]..": +"..tonumber(tcurvalue).."?".."#H+"..nextvalue)
		--»¨·Ñ½ðÇ®
		CardStrengthen_Money:SetProperty("MoneyNumber", tostring(g_MoneyCost));
		--ÐÇÐÇ
		local enhancelevel = GetInfantCard_EnhanceLevel(g_BagIndex)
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
		PushDebugMessage("#{ZSJX_140707_04}") --???????15???????????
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
	local enhancelevel = GetInfantCard_EnhanceLevel(g_BagIndex)
	if enhancelevel >= 9 then
		PushDebugMessage("#{KPWFS_131112_45}")
		return
	end
	if g_NotifyYuanBao == 0 then
	   ShowSystemInfo("ZSJX_140720_0"..enhancelevel)
	   g_NotifyYuanBao = 1 
	   return
	end
	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("InfantSystem");
		Set_XSCRIPT_ScriptID(229027);
		Set_XSCRIPT_Parameter(0,5);
		Set_XSCRIPT_Parameter(1,g_BagIndex);
		--Set_XSCRIPT_Parameter(2,tonumber(CardStrengthen_YuanBaoPay:GetCheck()));
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();	
	
end

function CardStrengthen_Buttons_Clicked()
	--¸ñ×ÓÖÐÊÇ·ñÓÐÎïÆ·
	if g_BagIndex == -1 then
		PushDebugMessage("#{KPWFS_131112_44}")
		return
	end
	--Ç¿»¯µÈ¼¶ÊÇ·ñÒÑÂú
	local enhancelevel = GetInfantCard_EnhanceLevel(g_BagIndex)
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


	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("InfantSystem");
		Set_XSCRIPT_ScriptID(229027);
		Set_XSCRIPT_Parameter(0,4);
		Set_XSCRIPT_Parameter(1,g_BagIndex);
		--Set_XSCRIPT_Parameter(2,tonumber(CardStrengthen_YuanBaoPay:GetCheck()));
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
--ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨ â¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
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

function Infant_GetCardData9(nData)
	--local nData3 = "10230011"
	--local quchang = string.len(nData3)
	--local quchang2 = string.len(nData)
	if nData == nil or string.len(nData) < 8 then
	--if 1 == 1 then
		return "set:Card_Shenbing3 image:Card_Shenbing3_3",1,1,1,0,5,1,"Sai l¥m v§t 2ph¦m ."		
	end
   --×Ö·û´®Êýs¾Ý×ª»»
--OpenYBShopReference("kk"..nData.."#r"..quchang.."#r"..quchang2)
   local str = string.sub(nData,string.len(nData)-7,string.len(nData))   
   nData = str
	

   --Í¼±ê£¬Ó¢ÐÛÀàÐÍ£¨1-4£©£¬¿¨Æ¬ÀàÐÍ£¨1-6£©£¬Æ·ÖÊ£¬ÐÇ¼¶£¬³õÊ¼ÊôÐÔ£¬ÐÇ¼¶ÌáÉýÊôÐÔ£¬¿¨Æ¬µÄ¼¤»îÐ§¹ûËµÃ÷£¬¼¤»îÓ¢ÐÛÐ§¹û
   local nDataTable = {
   --////ÐéÖñ
   ["10230011"] = {"set:Card_Shenbing3 image:Card_Shenbing3_3",1,1,1,0,5,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230012"] = {"set:Card_Shenbing3 image:Card_Shenbing3_2",1,1,2,0,13,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230013"] = {"set:Card_Shenbing4 image:Card_Shenbing4_2",1,1,3,0,26,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230014"] = {"set:Card_Shenbing2 image:Card_Shenbing2_3",1,1,4,0,50,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10230021"] = {"set:Card_Jinzhuang3 image:Card_Jinzhuang3_1",1,5,1,0,5,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230022"] = {"set:Card_Jinzhuang2 image:Card_Jinzhuang2_4",1,5,2,0,15,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230023"] = {"set:Card_Jinzhuang4 image:Card_Jinzhuang4_2",1,5,3,0,32,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230024"] = {"set:Card_Jinzhuang3 image:Card_Jinzhuang3_2",1,5,4,0,60,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10230031"] = {"set:Card_Mingshi1 image:Card_Mingshi1_4",1,6,1,0,65,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230032"] = {"set:Card_Mingshi4 image:Card_Mingshi4_1",1,6,2,0,182,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230033"] = {"set:Card_Mingshi4 image:Card_Mingshi4_4",1,6,3,0,360,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230034"] = {"set:Card_Mingshi2 image:Card_Mingshi2_2",1,6,4,0,652,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10230041"] = {"set:Card_Wujue4 image:Card_Wujue4_2",1,9,1,0,1,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230042"] = {"set:Card_Wujue4 image:Card_Wujue4_1",1,9,2,0,2,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230043"] = {"set:Card_Wujue3 image:Card_Wujue3_3",1,9,3,0,3,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230044"] = {"set:Card_Wujue1 image:Card_Wujue1_1",1,9,4,0,5,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
 
   ["10230051"] = {"set:Card_Qinggong4 image:Card_Qinggong4_4",1,7,1,0,2,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230052"] = {"set:Card_Qinggong3 image:Card_Qinggong3_4",1,7,2,0,8,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230053"] = {"set:Card_Qinggong2 image:Card_Qinggong2_4",1,7,3,0,16,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230054"] = {"set:Card_Qinggong4 image:Card_Qinggong4_2",1,7,4,0,31,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10230061"] = {"set:Card_Mingju2 image:Card_Mingju2_4",1,8,1,0,20,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230062"] = {"set:Card_Mingju1 image:Card_Mingju1_3",1,8,2,0,60,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230063"] = {"set:Card_Mingju2 image:Card_Mingju2_3",1,8,3,0,120,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10230064"] = {"set:Card_Mingju4 image:Card_Mingju4_3",1,8,4,0,216,1,"L¤y Hß Trúc Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   --////¶ÎÓþ
   ["10231011"] = {"set:Card_Shenbing2 image:Card_Shenbing2_2",2,2,1,0,5,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231012"] = {"set:Card_Shenbing4 image:Card_Shenbing4_4",2,2,2,0,13,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231013"] = {"set:Card_Shenbing3 image:Card_Shenbing3_1",2,2,3,0,26,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231014"] = {"set:Card_Shenbing3 image:Card_Shenbing3_4",2,2,4,0,50,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10231021"] = {"set:Card_Jinzhuang2 image:Card_Jinzhuang2_2",2,5,1,0,5,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231022"] = {"set:Card_Jinzhuang1 image:Card_Jinzhuang1_2",2,5,2,0,15,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231023"] = {"set:Card_Jinzhuang4 image:Card_Jinzhuang4_4",2,5,3,0,32,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231024"] = {"set:Card_Jinzhuang2 image:Card_Jinzhuang2_1",2,5,4,0,60,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10231031"] = {"set:Card_Mingshi1 image:Card_Mingshi1_2",2,6,1,0,65,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231032"] = {"set:Card_Mingshi2 image:Card_Mingshi2_4",2,6,2,0,182,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231033"] = {"set:Card_Mingshi4 image:Card_Mingshi4_3",2,6,3,0,360,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231034"] = {"set:Card_Mingshi1 image:Card_Mingshi1_3",2,6,4,0,652,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10231041"] = {"set:Card_Wujue1 image:Card_Wujue1_3",2,9,1,0,1,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231042"] = {"set:Card_Wujue1 image:Card_Wujue1_4",2,9,2,0,2,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231043"] = {"set:Card_Wujue4 image:Card_Wujue4_3",2,9,3,0,3,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231044"] = {"set:Card_Wujue2 image:Card_Wujue2_3",2,9,4,0,5,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10231051"] = {"set:Card_Qinggong1 image:Card_Qinggong1_3",2,7,1,0,2,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231052"] = {"set:Card_Qinggong2 image:Card_Qinggong2_1",2,7,2,0,8,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231053"] = {"set:Card_Qinggong1 image:Card_Qinggong1_4",2,7,3,0,16,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231054"] = {"set:Card_Qinggong2 image:Card_Qinggong2_3",2,7,4,0,31,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10231061"] = {"set:Card_Mingju3 image:Card_Mingju3_1",2,8,1,0,20,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231062"] = {"set:Card_Mingju3 image:Card_Mingju3_2",2,8,2,0,60,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231063"] = {"set:Card_Mingju1 image:Card_Mingju1_2",2,8,3,0,120,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10231064"] = {"set:Card_Mingju2 image:Card_Mingju2_2",2,8,4,0,216,1,"L¤y ÐoÕn Dñ Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
    --////ÍõÓïæÌ
   ["10232011"] = {"set:Card_Shenbing1 image:Card_Shenbing1_2",3,3,1,0,5,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232012"] = {"set:Card_Shenbing1 image:Card_Shenbing1_3",3,3,2,0,13,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232013"] = {"set:Card_Shenbing4 image:Card_Shenbing4_1",3,3,3,0,26,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232014"] = {"set:Card_Shenbing4 image:Card_Shenbing4_3",3,3,4,0,50,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10232021"] = {"set:Card_Jinzhuang2 image:Card_Jinzhuang2_3",3,5,1,0,5,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232022"] = {"set:Card_Jinzhuang4 image:Card_Jinzhuang4_1",3,5,2,0,15,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232023"] = {"set:Card_Jinzhuang4 image:Card_Jinzhuang4_3",3,5,3,0,32,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232024"] = {"set:Card_Jinzhuang3 image:Card_Jinzhuang3_3",3,5,4,0,60,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10232031"] = {"set:Card_Mingshi1 image:Card_Mingshi1_1",3,6,1,0,65,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232032"] = {"set:Card_Mingshi2 image:Card_Mingshi2_1",3,6,2,0,182,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232033"] = {"set:Card_Mingshi4 image:Card_Mingshi4_2",3,6,3,0,360,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232034"] = {"set:Card_Mingshi3 image:Card_Mingshi3_4",3,6,4,0,652,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10232041"] = {"set:Card_Wujue3 image:Card_Wujue3_2",3,9,1,0,1,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232042"] = {"set:Card_Wujue3 image:Card_Wujue3_1",3,9,2,0,2,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232043"] = {"set:Card_Wujue4 image:Card_Wujue4_4",3,9,3,0,3,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232044"] = {"set:Card_Wujue2 image:Card_Wujue2_2",3,9,4,0,5,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10232051"] = {"set:Card_Qinggong3 image:Card_Qinggong3_2",3,7,1,0,2,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232052"] = {"set:Card_Qinggong4 image:Card_Qinggong4_3",3,7,2,0,8,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232053"] = {"set:Card_Qinggong1 image:Card_Qinggong1_2",3,7,3,0,16,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232054"] = {"set:Card_Qinggong4 image:Card_Qinggong4_1",3,7,4,0,31,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10232061"] = {"set:Card_Mingju4 image:Card_Mingju4_4",3,8,1,0,20,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232062"] = {"set:Card_Mingju4 image:Card_Mingju4_1",3,8,2,0,60,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232063"] = {"set:Card_Mingju2 image:Card_Mingju2_1",3,8,3,0,120,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10232064"] = {"set:Card_Mingju1 image:Card_Mingju1_1",3,8,4,0,216,1,"L¤y Vß½ng Ngæ Yên Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
    --////ÇÇ·å
   ["10233011"] = {"set:Card_Shenbing1 image:Card_Shenbing1_4",4,4,1,0,5,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233012"] = {"set:Card_Shenbing2 image:Card_Shenbing2_1",4,4,2,0,13,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233013"] = {"set:Card_Shenbing2 image:Card_Shenbing2_4",4,4,3,0,26,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233014"] = {"set:Card_Shenbing1 image:Card_Shenbing1_1",4,4,4,0,50,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10233021"] = {"set:Card_Jinzhuang1 image:Card_Jinzhuang1_4",4,5,1,0,5,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233022"] = {"set:Card_Jinzhuang1 image:Card_Jinzhuang1_3",4,5,2,0,15,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233023"] = {"set:Card_Jinzhuang1 image:Card_Jinzhuang1_1",4,5,3,0,32,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233024"] = {"set:Card_Jinzhuang3 image:Card_Jinzhuang3_4",4,5,4,0,60,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10233031"] = {"set:Card_Mingshi3 image:Card_Mingshi3_1",4,6,1,0,65,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233032"] = {"set:Card_Mingshi2 image:Card_Mingshi2_3",4,6,2,0,182,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233033"] = {"set:Card_Mingshi3 image:Card_Mingshi3_2",4,6,3,0,360,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233034"] = {"set:Card_Mingshi3 image:Card_Mingshi3_3",4,6,4,0,652,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10233041"] = {"set:Card_Wujue3 image:Card_Wujue3_4",4,9,1,0,1,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233042"] = {"set:Card_Wujue2 image:Card_Wujue2_4",4,9,2,0,2,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233043"] = {"set:Card_Wujue1 image:Card_Wujue1_2",4,9,3,0,3,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233044"] = {"set:Card_Wujue2 image:Card_Wujue2_1",4,9,4,0,5,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10233051"] = {"set:Card_Qinggong2 image:Card_Qinggong2_2",4,7,1,0,2,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233052"] = {"set:Card_Qinggong1 image:Card_Qinggong1_1",4,7,2,0,8,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233053"] = {"set:Card_Qinggong3 image:Card_Qinggong3_3",4,7,3,0,16,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233054"] = {"set:Card_Qinggong3 image:Card_Qinggong3_1",4,7,4,0,31,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},

   ["10233061"] = {"set:Card_Mingju3 image:Card_Mingju3_3",4,8,1,0,20,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233062"] = {"set:Card_Mingju1 image:Card_Mingju1_4",4,8,2,0,60,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233063"] = {"set:Card_Mingju4 image:Card_Mingju4_2",4,8,3,0,120,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   ["10233064"] = {"set:Card_Mingju3 image:Card_Mingju3_4",4,8,4,0,216,1,"L¤y Ki«u Phong Vi chí hß¾ng ðÑa con trang b¸ sau, trø cµt thuµc tính gia tång 35%.",},
   }
	if nDataTable[nData] == nil then
		return "set:Card_Shenbing3 image:Card_Shenbing3_3",1,1,1,0,5,1,"Sai l¥m v§t ph¦m, trø cµt thuµc tính gia tång 3%."
	end
   return nDataTable[nData][1],nDataTable[nData][2],nDataTable[nData][3],nDataTable[nData][4],nDataTable[nData][5],nDataTable[nData][6],nDataTable[nData][7],nDataTable[nData][8]
end
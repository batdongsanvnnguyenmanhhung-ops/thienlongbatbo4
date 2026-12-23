--Cardtip
local g_CurSelInfantIndex= 0
local g_pos1;
local g_pos2;

local g_Stars;	
local g_FitTxt; 
local g_FitTitle;

local g_nUnlockingTimeNeeded = 259200;
local y_offset = 25
local g_left , g_top , g_right , g_bottom

local g_HeroType_Icon = {
	[1] = "set:Card_JD1 image:Card_JD1_Feng", 
	[2] = "set:Card_JD1 image:Card_JD1_Yu", 
	[3] = "set:Card_JD1 image:Card_JD1_Zhu", 
	[4] = "set:Card_JD1 image:Card_JD1_Yan", 
}
local g_HeroType_Icon_WM = {
	[1] = "set:WM_Card1 image:WM_Card1_Feng", 
	[2] = "set:WM_Card1 image:WM_Card1_Yu", 
	[3] = "set:WM_Card1 image:WM_Card1_Zhu", 
	[4] = "set:WM_Card1 image:WM_Card1_Yan", 
}
local g_CardType_Icon = {
	[1] = "set:Card_JD2 image:Card_JD2_Shenbing", 
	[2] = "set:Card_JD2 image:Card_JD2_Shenbing", 
	[3] = "set:Card_JD2 image:Card_JD2_Shenbing", 
	[4] = "set:Card_JD2 image:Card_JD2_Shenbing", 
	[5] = "set:Card_JD2 image:Card_JD2_Jinzhuang", 
	[6] = "set:Card_JD2 image:Card_JD2_Qinggong", 
	[7] = "set:Card_JD2 image:Card_JD2_Mingju", 
	[8] = "set:Card_JD2 image:Card_JD2_Wujue", 
	[9] = "set:Card_JD2 image:Card_JD2_Mingshi", 
}
local g_CardType_Icon_WM = {
	[1] = "set:WM_Card1 image:WM_Card1_Shenbing", 
	[2] = "set:WM_Card1 image:WM_Card1_Shenbing", 
	[3] = "set:WM_Card1 image:WM_Card1_Shenbing", 
	[4] = "set:WM_Card1 image:WM_Card1_Shenbing", 
	[5] = "set:WM_Card1 image:WM_Card1_Jinzhuang", 
	[6] = "set:WM_Card1 image:WM_Card1_Qinggong", 
	[7] = "set:WM_Card1 image:WM_Card1_Mingju", 
	[8] = "set:WM_Card1 image:WM_Card1_Wujue", 
	[9] = "set:WM_Card1 image:WM_Card1_Mingshi", 
}
local g_ValueType_String = {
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
function Cardtip_PreLoad(  )
	this:RegisterEvent("SHOW_SUPERTOOLTIP");

	this:RegisterEvent("INFANT_SHOW_CARD_TIPS");
	this:RegisterEvent("UPDATE_SUPERTOOLTIP")
	-- this:RegisterEvent("INFANT_SHOW_CARD_TIPS_2");
end

function Cardtip_OnLoad(  )

	g_Stars={
			Cardtip_Star1,
			Cardtip_Star2,
			Cardtip_Star3,
			Cardtip_Star4,
			Cardtip_Star5,
			Cardtip_Star6,
			Cardtip_Star7,
			Cardtip_Star8,
			Cardtip_Star9,
	};
	for i=1,9 do
		g_Stars[i]:Hide();
	end;

	g_left = 0;
	g_top  = 0;
	g_right = 0;
	g_bottom = 0;	
end

function Cardtip_OnEvent( event )

	if event == "SHOW_SUPERTOOLTIP" then
		local open = tonumber(arg0)
		if open == 0 then
			Cardtip_OnHide()
		end
	end

	if event == "INFANT_SHOW_CARD_TIPS" then
		local isAsk = SuperTooltips:SendAskItemInfoMsg();
		g_pos1, g_pos2 = _Cardtip_:PositionSelf(arg2, arg3, arg4, arg5);
		g_left = arg2;
		g_top  = arg3;
		g_right = arg4;
		g_bottom = arg5;
		if Cardtip_Update(0) == 1 then
			this:Show()
		end
	end

	if event == "INFANT_SHOW_CARD_TIPS_2" then
		if arg0 == "1" then
			SuperTooltips:SendAskItemInfoMsg();
			_Cardtip_:PositionSelf(0, 0, 1, 1);
			Cardtip_Update(1);
		-- elseif arg0 == "2" and this:IsVisible() then
  --           --- ÕâÖÖÇé¿öÊÇ£¬°´ÏÂAlt¼ü£¬ÒªÏÔÊ¾ÁÄÌìÆµµÀµÄ×°±¸ÊôÐÔ¶Ô±È
  --           SuperTooltips2:ShowToolTips2WithAlt( 1 )
  --           return		
		-- elseif arg0 == "3" and this:IsVisible() then
		--     --- ÕâÖÖÇé¿öÊÇ£ºÌ§ÆðAlt¼ü£¬Òª¹Ø±ÕÁÄÌìÆµµÀµÄ×°±¸ÊôÐÔ¶Ô±È
  --           SuperTooltips2:ShowToolTips2WithAlt( 0 )
  --           return
		end
	end

	if event == "UPDATE_SUPERTOOLTIP" and this:IsVisible() then
		Cardtip_Update(0);
	end

end
--Çå¿ÕÎÄ±¾
function Cardtip_ClearText( )
	Cardtip_Frame_Title:SetText("")
	Cardtip_Frame_Pic1:SetImage("")
	Cardtip_Frame_Bk1_Pic1:SetImage("")
	Cardtip_Frame_Bk1_Pic2:SetImage("")
	Cardtip_Frame_lock:SetImage("")
	Cardtip_Frame_lock_Text:SetText("")

	Cardtip_Frame_Bk2_Text1:SetText("")
	--Cardtip_Frame_Bk2_Text2:SetText("")
	-- Cardtip_Frame_Bk2_Text3:SetText("")
	Cardtip_Frame_Bk2_Text4:SetText("")

	Cardtip_Frame_Bk3_List2_Text1:SetText("")
	Cardtip_Frame_Bk3_List2_Text2:SetText("")
	Cardtip_Frame_Bk3_List2_Text3:SetText("")

	Cardtip_Frame_Bk3_List3_Text:SetText("")
	Cardtip_Frame_Bk3_List4_Text:SetText("")

	for i=1,9 do
		g_Stars[i]:Hide();
	end;

end

function Cardtip_Update( index )
	Cardtip_ClearText()
 
	local title, icon, herotype, cardtype, qual, enhancelevel, basevalue, enhanceValue, herobless, story, sellprice, isActivate 
	if index == 0 then
		title, icon, herotype, cardtype, qual, enhancelevel, basevalue, enhanceValue, herobless, story, sellprice, isActivate = SuperTooltips:Infant_GetCardData()
	elseif index == 1 then
		title, icon, herotype, cardtype, qual, enhancelevel, basevalue, enhanceValue, herobless, story, sellprice, isActivate = SuperTooltips2:Infant_GetCardData()
	end
	
	local unLockingElapsedTime = SuperTooltips:GetPUnlockElapsedTime();
	local IsProtectd = SuperTooltips:GetDesc5();
	local bindinfo = SuperTooltips:GetPropertys();
	local nMoney1, szMoneyDesc1 = SuperTooltips:GetMoney1();

	local toDisplay = ""

	if title ~= nil then
		toDisplay = toDisplay.."Cardtip_Frame"
		toDisplay = toDisplay..";Cardtip_Frame_Title"
	end
	if herotype ~= 0 then
		toDisplay = toDisplay..";Cardtip_Frame_Pic1"
	end


	if cardtype >= 0 and cardtype <= 8 then
		toDisplay = toDisplay..";Cardtip_Frame_Bk1"
		toDisplay = toDisplay..";Cardtip_Frame_Bk1_Pic1"
	end
	if icon ~= nil then
		toDisplay = toDisplay..";Cardtip_Frame_Bk1_Pic2"
	end
	if IsProtectd == "1" and unLockingElapsedTime ~= 0 then
		toDisplay = toDisplay..";Cardtip_Frame_lock_Text"
	end

	if nMoney1 ~= nil then
		toDisplay = toDisplay..";Cardtip_Frame_Bk2"
		toDisplay = toDisplay..";Cardtip_Frame_Bk2_Text3"
		toDisplay = toDisplay..";Cardtip_Frame_Bk2_Text4"
	end

	toDisplay = toDisplay..";Cardtip_Frame_Bk3"
	--ÏÔÊ¾×é¼þÄÚÈÝ
	if(toDisplay=="") then
		this:Hide();
		return 0;
	end;

	_Cardtip_:SetProperty("PageElements",  toDisplay);
-----------------------------------------
-----------------------------------------
	--µÀ¾ßÃû
	Cardtip_Frame_Title:SetText(title)
	--Ó¢ÐÛÀàÐÍ ¿¨ÅÆÀàÐÍ
	if SystemSetup:IsClassic() == 1 then 
		Cardtip_Frame_Pic1:SetProperty("Image", g_HeroType_Icon[herotype])
		Cardtip_Frame_Bk1_Pic1:SetProperty("Image", g_CardType_Icon[cardtype+1])
	elseif SystemSetup:IsClassic() == 0 then
		Cardtip_Frame_Bk1_Pic1:SetProperty("Image", g_CardType_Icon_WM[cardtype+1])
		Cardtip_Frame_Pic1:SetProperty("Image", g_HeroType_Icon_WM[herotype])
	end
	--Í¼±ê
	Cardtip_Frame_Bk1_Pic2:SetProperty("Image", icon)
	--Æ·ÖÊ±³¾°
	Cardtip_UpdateCardQual( qual )

	--Ëø¶¨±êÖ¾¼°Ê±¼ä
	if IsProtectd == "1" and unLockingElapsedTime ~= 0 then
		Cardtip_Frame_lock:SetProperty("Image","set:CommonFrame6 image:NewLock");
		Cardtip_Frame_lock:Show()
		local strLeftTime = g_CardTip_GetUnlockingStr(unLockingElapsedTime);
		Cardtip_Frame_lock_Text:SetText(strLeftTime)
		Cardtip_Frame_lock_Text:Show()
	elseif IsProtectd == "1" then
		Cardtip_Frame_lock:SetProperty("Image","set:UIIcons image:Icon_Lock");
		Cardtip_Frame_lock:Show()
		Cardtip_Frame_lock_Text:Hide()
	else
		Cardtip_Frame_lock:Hide()
		Cardtip_Frame_lock_Text:Hide()
	end
	--°ó¶¨
	if bindinfo ~= nil then
		Cardtip_Frame_Bk2_Text1:SetText(""..bindinfo)
	end
	--¹óÖØ
	if enhancelevel >= 5 then
		Cardtip_Frame_Bk2_Text2:Show()
	else
		Cardtip_Frame_Bk2_Text2:Hide()
	end
	--Âôµê¼Û¸ñ
	if nMoney1 ~= nil then
		Cardtip_Frame_Bk2_Text3:Show()
		Cardtip_Frame_Bk2_Text4:Show()
		Cardtip_Frame_Bk2_Text4:SetProperty("MoneyNumber", tostring(nMoney1))
		--UIÎ»ÖÃµ÷Õû
		g_CardTip_ReallocateSize(1)
	else
		Cardtip_Frame_Bk2_Text3:Hide()
		Cardtip_Frame_Bk2_Text4:Hide()
		--UIÎ»ÖÃµ÷Õû
		g_CardTip_ReallocateSize(0)
	end
	--ÐÇÐÇ
	for i=1,enhancelevel do
		if enhancelevel <=5 then
			g_Stars[i]:SetProperty("Animate", "Animate_Card_NoFlashStar");
		else
			g_Stars[i]:SetProperty("Animate", "Animate_Card_LightStar");
		end
		g_Stars[i]:Show();
	end
	for i=enhancelevel+1, 9 do
		g_Stars[i]:SetProperty("Animate", "Animate_Card_DarkStar");
		g_Stars[i]:Show();
	end
	--»ù´¡ÊôÐÔ
	Cardtip_Frame_Bk3_List2_Text1:SetText(g_ValueType_String[cardtype])
	Cardtip_Frame_Bk3_List2_Text2:SetText("+"..basevalue)
	--Ç¿»¯ÊôÐÔ
	if enhancelevel > 0 then
		Cardtip_Frame_Bk3_List2_Text3:SetText("#H+"..enhanceValue)
		Cardtip_Frame_Bk3_List2_Text3:Show()
	else
		Cardtip_Frame_Bk3_List2_Text3:Hide()
	end
	
	--Ó¢ÐÛ×£¸£
	--¼¤»îÐ§¹ûÊÇ·ñ¿ªÆô
	local infantHeroType = nil
	if isActivate == 0 then
		infantHeroType = Infant:GetHeroType(g_CurSelInfantIndex)
	elseif isActivate == 1 then
		
	elseif isActivate == 2 then
		infantHeroType = Infant:Other_GetHeroType(g_CurSelInfantIndex)
	elseif isActivate == 3 then
		infantHeroType = Infant:Target_GetHeroType(g_CurSelInfantIndex)
	end

	if infantHeroType == nil then
		Cardtip_Frame_Bk3_List3_Text:SetText("#c777777"..herobless.."(Chßa m·)")
	elseif infantHeroType == herotype then
		Cardtip_Frame_Bk3_List3_Text:SetText(herobless)
	else
		Cardtip_Frame_Bk3_List3_Text:SetText("#c777777"..herobless.."(Chßa m·)")
	end
	--µä¹Ê
	Cardtip_Frame_Bk3_List4_Text:SetText(story)

	return 1
end

function Cardtip_UpdateCardQual( index )
	Cardtip_Green:Hide()
	Cardtip_Blue:Hide()
	Cardtip_Purple:Hide()
	Cardtip_Orange:Hide()
	if index == 0 then
		Cardtip_Green:Show()
	elseif index == 1 then
		Cardtip_Blue:Show()
	elseif index == 2 then
		Cardtip_Purple:Show()
	elseif index == 3 then
		Cardtip_Orange:Show()
	end
end

function Cardtip_OnHide()
	g_left = 0;
	g_top  = 0;
	g_right = 0;
	g_bottom = 0;
	for i=1,9 do
		g_Stars[i]:Hide();
	end;
	this:Hide();
end

function g_CardTip_GetUnlockingStr ( nUnlockElapsedTime )
	local nLeftTime = g_nUnlockingTimeNeeded - nUnlockElapsedTime;
	local strLeftTime = "";
		
	if( nLeftTime <= 0 ) then
		strLeftTime = "Giäi khóa thành công! Xin ðång nh§p lÕi ho£c di chuy¬n sang vùng ð¤t khác m¾i có th¬ giäi khóa ðßþc";
	else
		nLeftTime = math.ceil( nLeftTime/3600 );
		if( nLeftTime >= 24 ) then
			strLeftTime = ""..math.floor(nLeftTime/24).." Ngày";
			nLeftTime = math.mod(nLeftTime,24);
		end
		if( nLeftTime > 0 ) then 
			strLeftTime = strLeftTime.." "..nLeftTime.."  gi¶ ";					
		end
		
		strLeftTime = strLeftTime.." sau chính thÑc giäi khóa";
	end
	
	return strLeftTime;
end
-- 0±íÊ¾Ã»ÓÐÂôµê¼Û¸ñ£¬1±íÊ¾ÓÐÂôµê¼Û¸ñ
-- Ã»ÓÐÂôµê¼Û¸ñÊ±£¬UIÐèÒªÏòÉÏÒÆ¶¯
function g_CardTip_ReallocateSize( index )
	if index == 0 then
		if SystemSetup:IsClassic() == 1 then
			Cardtip_Frame_Bk2:SetProperty("UnifiedSize", "{{0.000000,273.000000},{0.000000,20.000000}")
			Cardtip_Frame_Bk3:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,283.000000}}")
			_Cardtip_:SetProperty("AbsoluteSize", "w:288 h:451")
		elseif SystemSetup:IsClassic() == 0 then
			Cardtip_Frame_Bk2:SetProperty("UnifiedSize", "{{0.000000,271.000000},{0.000000,22.000000}}")
			Cardtip_Frame_Bk3:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,287.000000}}")
			_Cardtip_:SetProperty("AbsoluteSize", "w:298 h:460")
			Cardtip_Bk2_Green:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,287.000000}}")
			Cardtip_Bk2_Blue:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,287.000000}}")
			Cardtip_Bk2_Purple:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,287.000000}}")
			Cardtip_Bk2_Orange:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,287.000000}}")
		end
	elseif index == 1 then
		if SystemSetup:IsClassic() == 1 then
			Cardtip_Frame_Bk2:SetProperty("UnifiedSize", "{{0.000000,273.000000},{0.000000,40.000000}}")
			Cardtip_Frame_Bk3:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,303.000000}}")
			_Cardtip_:SetProperty("AbsoluteSize", "w:288 h:471")
		elseif SystemSetup:IsClassic() == 0 then
			Cardtip_Frame_Bk2:SetProperty("UnifiedSize", "{{0.000000,271.000000},{0.000000,44.000000}}")
			Cardtip_Frame_Bk3:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,307.000000}}")
			_Cardtip_:SetProperty("AbsoluteSize", "w:298 h:480")
			Cardtip_Bk2_Green:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,307.000000}}")
			Cardtip_Bk2_Blue:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,307.000000}}")
			Cardtip_Bk2_Purple:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,307.000000}}")
			Cardtip_Bk2_Orange:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,307.000000}}")
		end
	end
end
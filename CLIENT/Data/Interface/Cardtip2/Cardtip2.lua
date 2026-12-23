--Cardtip2
local g_CurSelInfantIndex= 0
local g_pos1;
local g_pos2;

local g_Stars;	
local g_FitTxt; 
local g_FitTitle;

local g_nUnlockingTimeNeeded = 259200;
local y_offset = 25
local g_left , g_top , g_right , g_bottom

local g_AbsoluteHeight = 0

local g_HeroType_Icon_WM = {
	[4] = "set:Card_JD1 image:Card_JD1_Feng", 
	[2] = "set:Card_JD1 image:Card_JD1_Yu", 
	[1] = "set:Card_JD1 image:Card_JD1_Zhu", 
	[3] = "set:Card_JD1 image:Card_JD1_Yan", 
}

local g_CardType_Icon_WM = {
	[1] = "set:Card_JD2 image:Card_JD2_Shenbing", 
	[2] = "set:Card_JD2 image:Card_JD2_Shenbing", 
	[3] = "set:Card_JD2 image:Card_JD2_Shenbing", 
	[4] = "set:Card_JD2 image:Card_JD2_Shenbing", 
	[5] = "set:Card_JD2 image:Card_JD2_Jinzhuang", 
	[6] = "set:Card_JD2 image:Card_JD2_Mingshi", 
	[7] = "set:Card_JD2 image:Card_JD2_Wujue", 
	[8] = "set:Card_JD2 image:Card_JD2_Qinggong", 
	[9] = "set:Card_JD2 image:Card_JD2_Mingju", 
	

}
local g_ValueType_String = {
	[1] = "Bång Công ðánh", 
	[2] = "Hoä Công ðánh", 
	[3] = "Huy«n Công ðánh", 
	[4] = "Ðµc Công ðánh", 
	[5] = "Th¬ lñc", 
	[6] = "Chính xác", 
	[7] = "Thân pháp", 
	[8] = "Thi¬m T¸", 
	[9] = "Hi¬u ý", 
}
function Cardtip2_PreLoad(  )
	-- this:RegisterEvent("SHOW_SUPERTOOLTIP");

	-- this:RegisterEvent("INFANT_SHOW_CARD_TIPS");
	this:RegisterEvent("SHOW_SUPERTOOLTIP2");
end

function Cardtip2_OnLoad(  )

	g_Stars={
			Cardtip2_Star1,
			Cardtip2_Star2,
			Cardtip2_Star3,
			Cardtip2_Star4,
			Cardtip2_Star5,
			Cardtip2_Star6,
			Cardtip2_Star7,
			Cardtip2_Star8,
			Cardtip2_Star9,
	};
	for i=1,9 do
		g_Stars[i]:Hide();
	end;

	g_left = 0;
	g_top  = 0;
	g_right = 0;
	g_bottom = 0;	
end

function Cardtip2_OnEvent( event )

	-- if event == "SHOW_SUPERTOOLTIP" then
	-- 	local open = tonumber(arg0)
	-- 	if open == 0 then
	-- 		Cardtip2_OnHide()
	-- 	end
	-- end

	-- if event == "INFANT_SHOW_CARD_TIPS" then
	-- 	local isAsk = SuperTooltips:SendAskItemInfoMsg();
	-- 	g_pos1, g_pos2 = _Cardtip2_:PositionSelf(arg2, arg3, arg4, arg5);
	-- 	g_left = arg2;
	-- 	g_top  = arg3;
	-- 	g_right = arg4;
	-- 	g_bottom = arg5;
	-- 	Cardtip2_Update(0)
	-- end
	if event == "SHOW_SUPERTOOLTIP2" then
		local open = tonumber(arg0)
		if open == 0 then
			Cardtip2_OnHide()
		end
	end
	if event == "SHOW_SUPERTOOLTIP2" and  tonumber(arg0) == 2 and SuperTooltips2:IsPresent() then
		SuperTooltips2:SendAskItemInfoMsg();
		g_pos1, g_pos2 = _Cardtip2_:PositionSelf(arg2, arg3, arg4, arg5);
		g_left = arg2;
		g_top  = arg3;
		g_right = arg4;
		g_bottom = arg5;
		if Cardtip2_Update(0) == 1 then
			_Cardtip2_:Show()
		end

	end

end
--Çå¿ ÎÄ±¾
function Cardtip2_ClearText( )
	Cardtip2_Frame_Title:SetText("")
	Cardtip2_Frame_Pic1:SetImage("")
	Cardtip2_Frame_Bk1_Pic1:SetImage("")
	Cardtip2_Frame_Bk1_Pic2:SetImage("")
	Cardtip2_Frame_lock:SetImage("")
	Cardtip2_Frame_lock_Text:SetText("")

	Cardtip2_Frame_Bk2_Text1:SetText("")
	--Cardtip2_Frame_Bk2_Text2:SetText("")
	-- Cardtip2_Frame_Bk2_Text3:SetText("")
	Cardtip2_Frame_Bk2_Text4:SetText("")

	Cardtip2_Frame_Bk3_List2_Text1:SetText("")
	Cardtip2_Frame_Bk3_List2_Text2:SetText("")
	Cardtip2_Frame_Bk3_List2_Text3:SetText("")

	Cardtip2_Frame_Bk3_List3_Text:SetText("")
	Cardtip2_Frame_Bk3_List4_Text:SetText("")

	for i=1,9 do
		g_Stars[i]:Hide();
	end;

end

function Cardtip2_Update( index )
	Cardtip2_ClearText()

	local title, icon, herotype, cardtype, qual, enhancelevel, basevalue, enhanceValue, herobless
	
	local unLockingElapsedTime = SuperTooltips2:GetPUnlockElapsedTime();
	local IsProtectd = SuperTooltips2:GetDesc5();
	local bindinfo = SuperTooltips2:GetPropertys();
	local nMoney1, szMoneyDesc1 = SuperTooltips2:GetMoney1();
	local szExplain = SuperTooltips2:GetExplain();
	local typeDesc = SuperTooltips2:GetTypeDesc();
	local szAuthor = SuperTooltips2:GetAuthorInfo()
	title = SuperTooltips2:GetTitle()
	if index == 0 and typeDesc ~= nil and string.len(typeDesc) > 7 then
		icon, herotype, cardtype, qual, enhancelevel, basevalue, enhanceValue, herobless = Infant_GetCardData9(tostring(typeDesc))
		--OpenYBShopReference("kkkkk"..cardtype)
	else
		icon, herotype, cardtype, qual, enhancelevel, basevalue, enhanceValue, herobless = "set:Card_Shenbing3 image:Card_Shenbing3_3",1,1,1,0,5,1,"Sai l¥m v§t ph¦m, trø cµt thuµc tính gia tång 35%."
	end
	local toDisplay = ""
	if szAuthor ~= nil then
	   local Pos_1,Pos_2,nqual = string.find(szAuthor,"&ZNDJ(%w)")
	   if Pos_1 ~= nil and Pos_2 ~= nil then
	     enhancelevel = tonumber(nqual)
	   end	  
	end
	if title ~= nil then
		toDisplay = toDisplay.."Cardtip2_Frame_Bk"
		toDisplay = toDisplay..";Cardtip2_Frame_Title"
		toDisplay = toDisplay..";Cardtip2_Frame_del"
	end
	if herotype ~= 0 then
		toDisplay = toDisplay..";Cardtip2_Frame_Pic1"
	end

	toDisplay = toDisplay..";Cardtip2_Frame_Bk1"
	if cardtype >= 0 and cardtype <= 8 then
		toDisplay = toDisplay..";Cardtip2_Frame_Bk1_Pic1"
	end
	if icon ~= nil then
		toDisplay = toDisplay..";Cardtip2_Frame_Bk1_Pic2"
	end
	if IsProtectd == "1" and unLockingElapsedTime ~= 0 then
		toDisplay = toDisplay..";Cardtip2_Frame_lock_Text"
	end
	toDisplay = toDisplay..";Cardtip2_Frame_Bk2"
	if nMoney1 ~= nil then
		toDisplay = toDisplay..";Cardtip2_Frame_Bk2_Text3"
		toDisplay = toDisplay..";Cardtip2_Frame_Bk2_Text4"
	end

	toDisplay = toDisplay..";Cardtip2_Frame_Bk3"
	--ÏÔÊ¾×é¼þÄÚÈÝ
	if(toDisplay=="") then
		this:Hide();
		return;
	end;

	_Cardtip2_:SetProperty("PageElements",  toDisplay);
-----------------------------------------
-----------------------------------------
	--µÀ¾ßÃû
	Cardtip2_Frame_Title:SetText(title)
	--Ó¢ÐÛÀàÐÍ ¿¨ÅÆÀàÐÍ
	Cardtip2_Frame_Pic1:SetProperty("Image", g_HeroType_Icon_WM[herotype])
	Cardtip2_Frame_Bk1_Pic1:SetProperty("Image", g_CardType_Icon_WM[cardtype])

	--Í¼±ê
	Cardtip2_Frame_Bk1_Pic2:SetProperty("Image", icon)
	--Æ·ÖÊ±³¾°
	Cardtip2_UpdateCardQual( qual )

	--Ëø¶¨±êÖ¾¼°Ê±¼ä
	if IsProtectd == "1" and unLockingElapsedTime ~= 0 then
		Cardtip2_Frame_lock:SetProperty("Image","set:CommonFrame6 image:NewLock");
		Cardtip2_Frame_lock:Show()
		local strLeftTime = g_Cardtip2_GetUnlockingStr(unLockingElapsedTime);
		Cardtip2_Frame_lock_Text:SetText(strLeftTime)
		Cardtip2_Frame_lock_Text:Show()
	elseif IsProtectd == "1" then
		Cardtip2_Frame_lock:SetProperty("Image","set:UIIcons image:Icon_Lock");
		Cardtip2_Frame_lock:Show()
		Cardtip2_Frame_lock_Text:Hide()
	else
		Cardtip2_Frame_lock:Hide()
		Cardtip2_Frame_lock_Text:Hide()
	end
	--°ó¶¨
	if bindinfo ~= nil then
		--///bindinfoÊý¾ÝÖØ×é
		local _,Pos_BD =  string.find(bindinfo,"Ðã khóa")
		if Pos_BD == nil then
		   bindinfo = "#c66ffffSØ døng s¨ khóa"
		else
  		   bindinfo = "#c66ffffÐã khóa"
		end
		Cardtip2_Frame_Bk2_Text1:SetText(""..bindinfo)
	end
	--¹óÖØ
	if enhancelevel >= 5 then
		Cardtip2_Frame_Bk2_Text2:Show()
	else
		Cardtip2_Frame_Bk2_Text2:Hide()
	end

	--Âôµê¼Û¸ñ
	if nMoney1 ~= nil then
		Cardtip2_Frame_Bk2_Text3:Show()
		Cardtip2_Frame_Bk2_Text4:Show()
		Cardtip2_Frame_Bk2_Text4:SetProperty("MoneyNumber", tostring(nMoney1))
		--UIÎ»ÖÃµ÷ û
		--g_CardTip2_ReallocateSize( 1 )

	else
		Cardtip2_Frame_Bk2_Text3:Hide()
		Cardtip2_Frame_Bk2_Text4:Hide()
		--UIÎ»ÖÃµ÷ û
		--g_CardTip2_ReallocateSize( 0 )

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
	for i = enhancelevel+1, 9 do
		g_Stars[i]:SetProperty("Animate", "Animate_Card_DarkStar");
		g_Stars[i]:Show();
	end
	--»ù´¡ÊôÐÔ
	Cardtip2_Frame_Bk3_List2_Text1:SetText(g_ValueType_String[cardtype])
	Cardtip2_Frame_Bk3_List2_Text2:SetText("+"..basevalue)
	--Ç¿»¯ÊôÐÔ
	if enhancelevel > 0 then
		Cardtip2_Frame_Bk3_List2_Text3:SetText("#H"..basevalue*enhancelevel)
		Cardtip2_Frame_Bk3_List2_Text3:Show()
	else
		Cardtip2_Frame_Bk3_List2_Text3:Hide()
	end
	
	--Ó¢ÐÛ×£¸£
	--¼¤»îÐ§¹ûÊÇ·ñ¿ªÆô
    local infantHeroType = 0

	if infantHeroType == 0 then
		Cardtip2_Frame_Bk3_List3_Text:SetText("#c777777"..herobless.."(chßa kích hoÕt)")
	elseif HeroTypeTable[infantHeroType] == herotype then
		Cardtip2_Frame_Bk3_List3_Text:SetText(herobless)
	else 
		Cardtip2_Frame_Bk3_List3_Text:SetText("#c777777"..herobless.."(chßa kích hoÕt)")
	end
	--µä¹Ê
	Cardtip2_Frame_Bk3_List4_Text:SetText(szExplain)
	this:Show();
	
end

function Cardtip2_UpdateCardQual( index )
	Cardtip2_Green:Hide()
	Cardtip2_Blue:Hide()
	Cardtip2_Purple:Hide()
	Cardtip2_Orange:Hide()
	if index == 1 then
		Cardtip2_Green:Show()
	elseif index == 2 then
		Cardtip2_Blue:Show()
	elseif index == 3 then
		Cardtip2_Purple:Show()
	elseif index == 4 then
		Cardtip2_Orange:Show()
	end
end

function Cardtip2_OnHide()
	g_left = 0;
	g_top  = 0;
	g_right = 0;
	g_bottom = 0;
	for i=1,9 do
		g_Stars[i]:Hide();
	end;
	_Cardtip2_:Hide();
end

function Cardtip2_OnMoved()
	--Ó¦¸ÃÊÇ×°±¸±È½Ï½çÃæÓÃµÄ£¬¿¨ÅÆÃ»ÓÐ£¬ÏÈÁô¸ö¿ µÄº¯Êý°É
end

function g_Cardtip2_GetUnlockingStr ( nUnlockElapsedTime )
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
			strLeftTime = strLeftTime.." "..nLeftTime.." gi¶";					
		end
		
		strLeftTime = strLeftTime.."Sau chính thÑc giäi khóa";
	end
	
	return strLeftTime;
end
function Cardtip2_Close_Clicked( )
	Cardtip2_ClearText()
	this:Hide()
end


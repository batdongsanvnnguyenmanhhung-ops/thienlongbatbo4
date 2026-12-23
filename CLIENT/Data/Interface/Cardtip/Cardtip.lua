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

local Infant_HeroInfoSet  = -1
local InfantHZx  = -1
function Cardtip_PreLoad(  )
	this:RegisterEvent("SHOW_SUPERTOOLTIP");
	this:RegisterEvent("UPDATE_SUPERTOOLTIP")
	this:RegisterEvent("UI_COMMAND")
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
	
	if event == "SHOW_SUPERTOOLTIP" and tonumber(arg0) == 2 and SuperTooltips:IsPresent() then
		SuperTooltips:SendAskItemInfoMsg();	
		g_pos1, g_pos2 = _Cardtip_:PositionSelf(arg2, arg3, arg4, arg5);
		g_left = arg2;
		g_top  = arg3;
		g_right = arg4;
		g_bottom = arg5;
		--PushDebugMessage(arg1)
		if Cardtip_Update(0) == 1 then
			_Cardtip_:Show()
		end
		return
	end
	if event == "UPDATE_SUPERTOOLTIP" and this:IsVisible() then
		Cardtip_Update(0);
	end
	if event == "UI_COMMAND" and tonumber(arg0) == 2020032121 then
		Infant_HeroInfoSet = tonumber(arg1)
		InfantHZx = tonumber(arg2)
	end

end
--Çå¿ ÎÄ±¾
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
 
	local title, icon, herotype, cardtype, qual, enhancelevel, basevalue, enhanceValue, herobless

	title = SuperTooltips:GetTitle()
	local unLockingElapsedTime = SuperTooltips:GetPUnlockElapsedTime();
	local IsProtectd = SuperTooltips:GetDesc5();
	local bindinfo = SuperTooltips:GetPropertys();
	local nMoney1, szMoneyDesc1 = SuperTooltips:GetMoney1();
	local szExplain = SuperTooltips:GetExplain();
	local typeDesc = SuperTooltips:GetTypeDesc();
	local szAuthor = SuperTooltips:GetAuthorInfo()
	--if index == 0 and typeDesc ~= nil and string.len(typeDesc) > 7 then
	icon, herotype, cardtype, qual, enhancelevel, basevalue, enhanceValue, herobless = Infant_GetCardData9(typeDesc)
	---else
	
	--icon, herotype, cardtype, qual, enhancelevel, basevalue, enhanceValue, herobless = "set:Card_Shenbing3 image:Card_Shenbing3_3",1,1,1,0,5,1,"´íÎóÎïÆ·£¬»ù´¡ÊôÐÔÔö¼Ó35%¡£"
	--end
	if szAuthor ~= nil then
	   local Pos_1,Pos_2,nqual = string.find(szAuthor,"&ZNDJ(%w)")
	   if Pos_1 ~= nil and Pos_2 ~= nil then
	     enhancelevel = tonumber(nqual)
	   end	  
	end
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
	Cardtip_Frame_Bk1_Pic1:SetProperty("Image", g_CardType_Icon_WM[cardtype])
	Cardtip_Frame_Pic1:SetProperty("Image", g_HeroType_Icon_WM[herotype])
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
	    --///bindinfoÊý¾ÝÖØ×é
		local _,Pos_BD =  string.find(bindinfo,"Ðã khóa")
		if Pos_BD == nil then
		   bindinfo = "#c66ffffSØ døng s¨ khóa"
		else
  		   bindinfo = "#c66ffffÐã khóa"
		end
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
		--UIÎ»ÖÃµ÷ û
		--g_CardTip_ReallocateSize(1)
	else
		Cardtip_Frame_Bk2_Text3:Hide()
		Cardtip_Frame_Bk2_Text4:Hide()
		--UIÎ»ÖÃµ÷ û
		--g_CardTip_ReallocateSize(0)
	end
	if IsWindowShow("Infant") == true and Infant_HeroInfoSet ~= -1  then
		local xing = {231,232,233,234,235,236}
	  enhancelevel = Infant_HeroInfoSet
	
	   Cardtip_Frame_Bk2_Text1:SetText("#c66ffffðã buµc ð¸nh")
	   Infant_HeroInfoSet = -1
	end
	if IsWindowShow("TargetInfant") == true and Infant_HeroInfoSet ~= -1  then
		enhancelevel = Infant_HeroInfoSet
	   Cardtip_Frame_Bk2_Text1:SetText("#c66ffffðã buµc ð¸nh")
	   Infant_HeroInfoSet = -1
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
		Cardtip_Frame_Bk3_List2_Text3:SetText("#H+"..basevalue*enhancelevel)
		Cardtip_Frame_Bk3_List2_Text3:Show()
	else
		Cardtip_Frame_Bk3_List2_Text3:Hide()
	end
	
	--Ó¢ÐÛ×£¸£
	--¼¤»îÐ§¹ûÊÇ·ñ¿ªÆô
	local infantHeroType = InfantHZx
	local HeroTypeTable = {[1]=4,[2]=2,[3]=1,[4]=3}
	if infantHeroType == 0 then
		Cardtip_Frame_Bk3_List3_Text:SetText("#c777777"..herobless.."(chßa kích hoÕt)")
	elseif HeroTypeTable[infantHeroType] == herotype then
		Cardtip_Frame_Bk3_List3_Text:SetText(herobless)
	else 
	    Cardtip_Frame_Bk3_List3_Text:SetText("#c777777"..herobless.."(chßa kích hoÕt)")
	end
	--µä¹Ê
	Cardtip_Frame_Bk3_List4_Text:SetText(szExplain)

	return 1
end

function Cardtip_UpdateCardQual( index )
	Cardtip_Green:Hide()
	Cardtip_Blue:Hide()
	Cardtip_Purple:Hide()
	Cardtip_Orange:Hide()
	if index == 1 then
		Cardtip_Green:Show()
	elseif index == 2 then
		Cardtip_Blue:Show()
	elseif index == 3 then
		Cardtip_Purple:Show()
	elseif index == 4 then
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
	_Cardtip_:Hide();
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
			strLeftTime = strLeftTime.." "..nLeftTime.." gi¶";					
		end
		
		strLeftTime = strLeftTime.."Sau chính thÑc giäi khóa";
	end
	
	return strLeftTime;
end
-- 0±íÊ¾Ã»ÓÐÂôµê¼Û¸ñ£¬1±íÊ¾ÓÐÂôµê¼Û¸ñ
-- Ã»ÓÐÂôµê¼Û¸ñÊ±£¬UIÐèÒªÏòÉÏÒÆ¶¯
function g_CardTip_ReallocateSize( index )
	if index == 0 then
			Cardtip_Frame_Bk2:SetProperty("UnifiedSize", "{{0.000000,271.000000},{0.000000,22.000000}}")
			Cardtip_Frame_Bk3:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,287.000000}}")
			_Cardtip_:SetProperty("AbsoluteSize", "w:298 h:460")
			Cardtip_Bk_Green:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,287.000000}}")
			Cardtip_Bk_Blue:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,287.000000}}")
			Cardtip_Bk_Purple:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,287.000000}}")
			Cardtip_Bk_Orange:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,287.000000}}")
	elseif index == 1 then
			Cardtip_Frame_Bk2:SetProperty("UnifiedSize", "{{0.000000,271.000000},{0.000000,44.000000}}")
			Cardtip_Frame_Bk3:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,307.000000}}")
			_Cardtip_:SetProperty("AbsoluteSize", "w:298 h:480")
			Cardtip_Bk_Green:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,307.000000}}")
			Cardtip_Bk_Blue:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,307.000000}}")
			Cardtip_Bk_Purple:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,307.000000}}")
			Cardtip_Bk_Orange:SetProperty("UnifiedPosition", "{{0.500000,-136.000000},{0.000000,307.000000}}")
	end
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
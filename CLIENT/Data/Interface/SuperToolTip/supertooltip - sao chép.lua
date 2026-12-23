local CU_MONEY			= 1	-- ?
local CU_GOODBAD		= 2	-- ???
local CU_MORALPOINT	= 3	-- ???
local CU_TICKET			= 4 -- ???
local CU_YUANBAO		= 5	-- ??
local CU_ZENGDIAN		= 6 -- ??
local CU_MENPAI_POINT	= 7 -- ?????
local CU_MONEYJZ		= 8 -- ??
local CU_BIND_YUANBAO	= 9 -- ????
local CU_GIFTTOKEN	= 10 -- ??
local CU_LIJIN			= 11 --??

local g_NewAuthorInfo = ""
local g_pos1;
local g_pos2;
local g_PurpleColor = "#c9107e1";
local g_BlueColor   = "#c00ccff";
local g_YellowColor = "#cfeff95";
local g_GreenColor	= "#c5bc257";
local g_FitTxt; 
local g_FitTitle;
local g_Fit9Txt; 
local g_Fit9Title;
local g_Stars;		
local g_StarsNum = 0;
local nJingCuiType  = 0
local nJingCui = {0,0,0,0,0,0,0,0,0,0}
local g_nUnlockingTimeNeeded = 259200;
local Descinfo_x = {}
StrongEquipPoint = {
[0] = { Tooltip = "Hoan sÑc vû khí" },
[1] = { Tooltip = "Phiªn" },
[2] = { Tooltip = "Ð½n Ðoän" },
[3] = { Tooltip = "Song Ðoän" },
[4] = { Tooltip = "Ðao Búa" },
[5] = { Tooltip = "Thß½ng B±ng" },
[6] = { Tooltip = "Khuyên" },
[7] = { Tooltip = "Nõ loÕi" },
[8] = { Tooltip = "LoÕi Trß¶ng Trßþng" },
[9] = { Tooltip = "Long Vån" },
[10] = { Tooltip = "Ám Khí" },
[11] = { Tooltip = "Gi¾i Chï" },
[12] = { Tooltip = "Hµ Phù" },
[13] = { Tooltip = "Hµ Uy¬n" },
[14] = { Tooltip = "HÕng Liên" },
[15] = { Tooltip = "Võ H°n" },
[16] = { Tooltip = "Hµ Kiên" },
[17] = { Tooltip = "Hài" },
[18] = { Tooltip = "Mão" },
[19] = { Tooltip = "Hµ Thü" },
[20] = { Tooltip = "Y Phøc" },
[21] = { Tooltip = "Yêu Ðai" },
[22] = { Tooltip = "Hào Hi®p „n" },
}

xSrtong = {
[0] = { Tooltip = "Hoan sÑc vû khí" },
[1] = { Tooltip = "Phiªn" },
[2] = { Tooltip = "Ð½n Ðoän" },
[3] = { Tooltip = "Song Ðoän" },
[4] = { Tooltip = "Ðao Búa" },
[5] = { Tooltip = "Thß½ng B±ng" },
[6] = { Tooltip = "Khuyên" },
[7] = { Tooltip = "Nõ loÕi" },
[8] = { Tooltip = "LoÕi Trß¶ng Trßþng" },
[9] = { Tooltip = "Long Vån" },
[10] = { Tooltip = "Ám Khí" },
[11] = { Tooltip = "Gi¾i Chï" },
[12] = { Tooltip = "Hµ Phù" },
[13] = { Tooltip = "Hµ Uy¬n" },
[14] = { Tooltip = "HÕng Liên" },
[15] = { Tooltip = "Võ H°n" },
[16] = { Tooltip = "Hµ Kiên" },
[17] = { Tooltip = "Hài" },
[18] = { Tooltip = "Mão" },
[19] = { Tooltip = "Hµ Thü" },
[20] = { Tooltip = "Y Phøc" },
[21] = { Tooltip = "Yêu Ðai" },
[22] = { Tooltip = "Hào Hi®p „n" },
}

local nLPGemMsg = {} --????
nLPGemMsg["A"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Huyªt Thßþng HÕn","Huyªt Thßþng HÕn  + ",2069,210}
nLPGemMsg["B"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Lñc Lßþng","Lñc lßþng  + ",20,2}
nLPGemMsg["C"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Linh Khí","Linh Khí  + ",20,2}
nLPGemMsg["D"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Th¬ Lñc","Th¬ lñc  + ",20,2}
nLPGemMsg["E"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Ð¸nh Lñc","Ð¸nh lñc  + ",20,2}
nLPGemMsg["F"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Thân Pháp","Thân pháp  + ",20,2}
nLPGemMsg["G"]={"#-55#GThanh Long Bäo Châu - Bång Công Kích","Bång Công ðánh  + ",25,3}
nLPGemMsg["H"]={"#-55#GThanh Long Bäo Châu - Hoä Công Kích","Hoä Công ðánh  + ",25,3}
nLPGemMsg["I"]={"#-55#GThanh Long Bäo Châu - Huy«n Công Kích","Huy«n Công ðánh  + ",25,3}
nLPGemMsg["J"]={"#-55#GThanh Long Bäo Châu - Ðµc Công Kích","Ðµc Công ðánh  + ",25,3}
nLPGemMsg["K"]={"#-54#BHuy«n Võ Bäo Châu - Kháng Bång","Kháng Bång  + ",4,1}
nLPGemMsg["L"]={"#-54#BHuy«n Võ Bäo Châu - Kháng Höa","Kháng Höa  + ",4,1}
nLPGemMsg["M"]={"#-54#BHuy«n Võ Bäo Châu - Kháng Huy«n","Kháng Huy«n  + ",4,1}
nLPGemMsg["N"]={"#-54#BHuy«n Võ Bäo Châu - Kháng Ðµc","Kháng Ðµc  + ",4,1}
nLPGemMsg["O"]={"#-56#YBÕch H± Bäo Châu - Nµi Công Công Kích","Nµi công công kích  + ",148,24}
nLPGemMsg["P"]={"#-56#YBÕch H± Bäo Châu - NgoÕi Công Công Kích","NgoÕi công công kích  + ",148,24}
nLPGemMsg["Q"]={"#-56#YBÕch H± Bäo Châu - Nµi Công Phòng Ngñ","Nµi công phòng ngñ  + ",162,28}
nLPGemMsg["R"]={"#-56#YBÕch H± Bäo Châu - NgoÕi Công Phòng Ngñ","NgoÕi công phòng ngñ  + ",162,28}
nLPGemMsg["S"]={"#-56#YBÕch H± Bäo Châu - M®nh Trung","M®nh Trung  + ",155,26}
nLPGemMsg["T"]={"#-56#YBÕch H± Bäo Châu - Thi¬m T¸","Thi¬m T¸  + ",42,10}
local HXY_EffectTime = {"0.1","0.2","0.3","0.4","0.5","0.6","0.7","0.8","0.9","1.0","1.1","1.2","1.3","1.4","1.5","1.6","1.7","1.8","1.9","2.0"}

local EquipAttrDataTab = {
	{"{equip_attr_maxhp}","A"},
	{"{equip_attr_maxmp}","B"},
	{"{equip_attr_attack_cold}","C"},
	{"{equip_attr_attack_fire}","D"},
	{"{equip_attr_attack_light}","E"},
	{"{equip_attr_attack_poison}","F"},
	{"{equip_attr_attack_p}","G"},
	{"{equip_attr_attack_m}","H"},
	{"{equip_attr_defence_p}","I"},
	{"{equip_attr_defence_m}","J"},
	{"{equip_attr_hit}","K"},
	{"{equip_attr_miss}","L"},
	{"{equip_attr_2attack}","M"},
	{"{equip_attr_str}","N"},
	{"{equip_attr_spr}","O"},
	{"{equip_attr_con}","P"},
	{"{equip_attr_int}","Q"},
	{"{equip_attr_dex}","R"},
	{"{equip_yuliu}","T"},
	{"{equip_attr_all}","S"},
	{"{equip_attr_resistother_cold}","U"},--??????
	{"{equip_attr_resistother_fire}","V"},
	{"{equip_attr_resistother_light}","W"},
	{"{equip_attr_resistother_poison}","X"}
}

function g_GetUnlockingStr ( nUnlockElapsedTime )
	local nLeftTime = g_nUnlockingTimeNeeded - nUnlockElapsedTime;
	local strLeftTime = "";
		
	if( nLeftTime <= 0 ) then
		strLeftTime = "Giäi khóa thành công! Xin mµt l¥n næa ðång ký ho£c c¡t trß¶ng cänh chính thÑc giäi khóa.";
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

function SuperTooltip_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("SHOW_SUPERTOOLTIP");
	this:RegisterEvent("UPDATE_SUPERTOOLTIP");
	
end

function SuperTooltip_OnLoad()
	SuperTooltip_StaticPart_Money:SetClippedByParent(0);
	SuperTooltip_StaticPart_Money_JiaoZi:SetClippedByParent(0);
	g_Stars={
				SuperTooltip_StaticPart_Star1,
				SuperTooltip_StaticPart_Star2,
				SuperTooltip_StaticPart_Star3,
				SuperTooltip_StaticPart_Star4,
				SuperTooltip_StaticPart_Star5,
				SuperTooltip_StaticPart_Star6,
				SuperTooltip_StaticPart_Star7,
				SuperTooltip_StaticPart_Star8,
				SuperTooltip_StaticPart_Star9,
		};
	for i=1,9 do
		g_Stars[i]:Hide();
	end;
	Descinfo_x[1] = "Hµ Kiên"
	Descinfo_x[2] = "Hài"
	Descinfo_x[3] = "Mão"
	Descinfo_x[4] = "Hµ Thü"
	Descinfo_x[5] = "Y Phøc"
	Descinfo_x[6] = "Yêu Ðai"

	Descinfo_x[21] = "Phiªn"
	Descinfo_x[22] = "Ð½n Ðoän"
	Descinfo_x[23] = "Song Ðoän"
	Descinfo_x[24] = "Ðao Búa"
	Descinfo_x[25] = "Thß½ng B±ng"
	Descinfo_x[26] = "Khuyên"
	Descinfo_x[27] = "Ám Khí"
	Descinfo_x[28] = "Gi¾i Chï"
	Descinfo_x[29] = "Hµ Phù"
	Descinfo_x[30] = "Hµ Uy¬n"
	Descinfo_x[31] = "Long Vån"
	Descinfo_x[32] = "C¥m loÕi"
	Descinfo_x[33] = "HÕng Liên"
	Descinfo_x[34] = "Võ H°n"
	Descinfo_x[35] = "Th¤t tình nhçn"
	
	g_FitTxt = SuperTooltip_StaticPart_QH2;
	g_FitTitle = SuperTooltip_StaticPart_QH1
	g_FitTxt:Hide();
	g_FitTitle:Hide();
	g_Fit9Title = SuperTooltip_StaticPart_QL1
	g_Fit9Txt = SuperTooltip_StaticPart_QL2;
	g_Fit9Title:Hide();
	g_Fit9Txt:Hide();
	--AxTrace(0, 2, "LoadSuperTooltips");
end										
function SuperTooltip_GetDescLx(typeDesc)
	if not typeDesc or typeDesc == "" then
		return 0,""
	end
	local descpos = 0
	local lxval = ""
	local curdesc = string.sub(typeDesc,9)
	for i,j in Descinfo_x do
		if j == curdesc then
			descpos = i
			if descpos <= 20 then
				lxval = "FC"
			elseif descpos <= 50 then
				lxval = "CC"
			end
			break
		end
	end
	return descpos,lxval;
end
function SuperTooltip_OnEvent(event)

--	SuperTooltip_StaticPart_Money:Hide();
	if(event == "SHOW_SUPERTOOLTIP") then
		if( arg0 == "1" and SuperTooltips:IsPresent()) then
			
			SuperTooltips:SendAskItemInfoMsg();
			if(SuperTooltip_Update()==1) then
				g_pos1, g_pos2 = _SuperTooltip_:PositionSelf(arg2, arg3, arg4, arg5);	
				g_left = arg2;
				g_top  = arg3;
				g_right = arg4;
				g_bottom = arg5;

				this:Show();
			end;
			return;
		elseif ( arg0 == "4" and SuperTooltips:IsPresent()) then
			nStarsRunesType = tonumber(arg1)
			g_mCmpWndCount = tonumber(arg2)
			
			 if nStarsRunesType == 1 then
			 	 PushEvent("UI_COMMAND",2021122502,g_mCmpWndCount,g_left, g_top, g_right, g_bottom)
				 this:Hide();
			 	 return;
			 elseif nStarsRunesType == 2 then
			 	PushEvent("UI_COMMAND",2021122504,g_mCmpWndCount,g_left, g_top, g_right, g_bottom)
				this:Hide();
			 	return;
			 elseif nStarsRunesType == 3 then
			 	PushEvent("UI_COMMAND",2021122503,g_mCmpWndCount,g_left, g_top, g_right, g_bottom)
				this:Hide();
			 	return;
			elseif nStarsRunesType == 4 then
				
			 	PushEvent("UI_COMMAND",2022122555,g_mCmpWndCount,g_left, g_top, g_right, g_bottom)
				this:Hide();
			 	return;
			elseif nStarsRunesType == 5 then
			 	PushEvent("UI_COMMAND",2021122556,g_mCmpWndCount,g_left, g_top, g_right, g_bottom)
				this:Hide();
			 	return;
			 end
		else
			this:Hide();
			return;

		end
	end
	if(event == "UPDATE_SUPERTOOLTIP") then
		if(this:IsVisible() and SuperTooltips:IsPresent()) then
			SuperTooltip_Update();
			_SuperTooltip_:PositionSelf(0, 0, g_pos1, g_pos2);
			return;
		end;
	end
	
end

function SuperTooltip_Update()
		-- trß¾c thanh Khï¿½ng trß¾c kia biï¿½u hiï¿½n vï¿½n tï¿½
		SuperTooltip_ClearText();
		
		local typeDesc = SuperTooltips:GetTypeDesc();
		local descpos,Desctype = SuperTooltip_GetDescLx(typeDesc);
		local nGemHoleCounts = SuperTooltips:GetGemHoleCounts();
		local nMoney1, szMoneyDesc1 = SuperTooltips:GetMoney1();
		local nMoney2, szMoneyDesc2 = SuperTooltips:GetMoney2();
		local szPropertys = SuperTooltips:GetPropertys();
		local szAuthor = SuperTooltips:GetAuthorInfo();
		local szExplain = SuperTooltips:GetExplain();
		local Newlx = SuperTooltips:GetDesc1();
		local unLockingElapsedTime	=SuperTooltips:GetPUnlockElapsedTime();
		local IsProtectd	=SuperTooltips:GetDesc5();
		local nYuanbaotrade = SuperTooltips:GetYuanbaoTradeFlag();
		local ItemTitle = SuperTooltips:GetTitle()
		local nGoodsProtect = SuperTooltips:GetGoodsProtect_Goods();
		local Item = SuperTooltips:LuaFnGetItemTips()
		local bShowExplainExtra = SuperTooltips:LuaFnIsShowExplainExtra()
		local nItemLevel = SuperTooltips:LuaFnGetItemLevelTips()
		local nXinZhen,XinZhenID = SuperTooltips:LuaFnGetItemXinZhen()
		--ban ï¿½u khï¿½ng tï¿½n tï¿½i bï¿½ phï¿½n
		local nEquipMasterFlag = 0
		if DataPool:GetPlayerMission_DataRound(347) > 0 then
			nEquipMasterFlag = 1
		end
		
		local nEquiMasterText = ""
		if nXinZhen ~= 0 then
			PushEvent("SHOW_SUPERTOOLTIP",4,nXinZhen,XinZhenID)
			return
		end
		
		local infantpos1,infantxpos1 = string.find(ItemTitle, "Ði¬n t¸ch ·")
		if  infantpos1 ~= nil and  infantxpos1 ~= nil then
			PushEvent("SHOW_SUPERTOOLTIP",2,ItemTitle)
			return
		end	
		
		local nIsSectTalent = SuperTooltips:IsSectTalent();
		if nIsSectTalent == 1 then
			return SuperTooltip_ShowSectTalent()
		end
		
		----------------------------------------------------------------------
		--biï¿½u hiï¿½n trï¿½ng thï¿½i tï¿½nh ï¿½u
		local toDisplay = "";
		
		if(SuperTooltips:GetTitle()~="" and SuperTooltips:GetIconName()~="")then
			toDisplay = toDisplay .."SuperTooltip_PageHeader";
		end
		
		--cï¿½n thï¿½a giï¿½i khï¿½a thï¿½i gian
		if( IsProtectd == "1" and unLockingElapsedTime ~= 0) then
			toDisplay = toDisplay .. ";SuperTooltip_UnlockingTimePart";
		end

		
		--hï¿½n nï¿½a loï¿½i hï¿½nh miï¿½u tï¿½
		if( typeDesc ~= nil) then 
			local ZYPos1,ZYPos2 = string.find(ItemTitle, "Chân nguyên ·")
			local ZYPos3,ZYPos4 = string.find(ItemTitle, "H°n nguyên ·")	
			if  ZYPos1 == nil and ZYPos2 == nil and ZYPos3 == nil and ZYPos4 == nil then
				toDisplay = toDisplay .. ";SuperTooltip_ShortDesc";
			end
		end
		
		--nguyï¿½n bï¿½o giao dï¿½ch
		if (nYuanbaotrade == 0) then
			toDisplay = toDisplay .. ";SuperTooltip_StaticPart_Yuanbaojiaoyi";
			SuperTooltip_StaticPart_Yuanbaojiaoyi:SetText("#{YBSC_100111_87}");
		elseif (nYuanbaotrade == 2) then
			toDisplay = toDisplay .. ";SuperTooltip_StaticPart_Yuanbaojiaoyi";
			SuperTooltip_StaticPart_Yuanbaojiaoyi:SetText("#{YBSC_100111_88}");
		end
		
		--bï¿½o thï¿½ch bï¿½ phï¿½n
		if( type(nGemHoleCounts) == "number" and nGemHoleCounts>0 ) then 
			toDisplay = toDisplay .. ";SuperTooltip_GemPart";
		end
		--tiï¿½n tï¿½i 1
		if( nMoney1 ~= nil) then 
			toDisplay = toDisplay .. ";SuperTooltip_MoneyPart";
		end

		--tiï¿½n tï¿½i 2
		if(nMoney2 ~= nil) then 
			toDisplay = toDisplay .. ";SuperTooltip_MoneyPart_2";
		end
		
		--cao cï¿½p bï¿½o hï¿½
		if nGoodsProtect == 1 then
			toDisplay = toDisplay .. ";SuperTooltip_Protect_Text";
		end
		if  nEquipMasterFlag == 1 then
			toDisplay = toDisplay .. ";SuperTooltip_Notice";
		end
		if nEquipMasterFlag == 1 and nItemLevel > 10 then
			local nNeedLevel = nItemLevel - 10
			if nNeedLevel <= 0 then
				nNeedLevel = 1
			end
			nEquiMasterText = string.format("#c00ccffC¤p trang b¸ giäm xu¯ng %d ( Bách Binh Tinh Thông )",nNeedLevel)
		end
		if nEquipMasterFlag == 1 then
			SuperTooltip_BaiBingJingTong_Text:SetText(nEquiMasterText)
		else
			SuperTooltip_BaiBingJingTong_Text:SetText("")
		end
		local nShowSkillID = SuperTooltips:LuaGetShowSkillID();
		if nShowSkillID ~= nil and nShowSkillID ~= -1 then
			local nMenPai = Player:GetData("MEMPAI")
			local nCheck,nLestTseid,szLevelDes = DataPool:Lua_CheckSectSkillDesc(nShowSkillID,nMenPai);
			if nCheck > 0 then
				local nDATE = Split(szLevelDes,";")
				local nTab = table.getn(nDATE) 
				local nTeb = ""
				if nTab == 2 then
					nTeb = string.format(nLestTseid,tonumber(nDATE[1]),tonumber(nDATE[2]))
				elseif nTab == 3 then
					nTeb = string.format(nLestTseid,tonumber(nDATE[1]),tonumber(nDATE[2]),tonumber(nDATE[3]))
				else
					nTeb = string.format(nLestTseid,tonumber(nDATE[1]))
				end
				szPropertys = szExplain;
				szExplain = "Bí kÛ hi®u quä #r"..nTeb
			end
		end
		if nShowSkillID >= 3216 and  nShowSkillID <= 3221 then
			local nSectId, nLogicType, nAddSkill, nSectLevel, nName, nSubTalentType = DataPool:GetSectEquipSkill()
			szExplain = Lua_GetSectDesc(0,nSectLevel-1, 2,nSectId)
		end
		--thuï¿½c tï¿½nh
		if(szPropertys ~= nil or bShowExplainExtra == 1) then 
			toDisplay = toDisplay .. ";SuperTooltip_Property";
		else
			local ZYPos1,ZYPos2 = string.find(ItemTitle, "Chân nguyên ·")
			local ZYPos3,ZYPos4 = string.find(ItemTitle, "H°n nguyên ·")
			if  ZYPos1 ~= nil and ZYPos2 ~= nil then
				toDisplay = toDisplay .. ";SuperTooltip_Property";
			end
			if  ZYPos3 ~= nil and ZYPos4 ~= nil then
				toDisplay = toDisplay .. ";SuperTooltip_Property";
			end
		end

		--tï¿½c giï¿½
		if(szAuthor ~= nil) then 
			toDisplay = toDisplay .. ";SuperTooltip_Manufacturer_Frame";
		end
		if bShowExplainExtra == 1 then
			toDisplay = toDisplay .. ";SuperTooltip_Armor"
		end
		--kï¿½ lï¿½i giï¿½i thï¿½ch
		toDisplay = toDisplay .. ";SuperTooltip_Explain";

		--biï¿½u hiï¿½n lï¿½p rï¿½p nï¿½i dung
		if(toDisplay=="") then
			this:Hide();
			return 0;
		end;
		-- --thu hoï¿½ch vï¿½t phï¿½m cï¿½p bï¿½c
		-- local nItemLevel = 1
		-- local nLevelPos1, nLevelPos2 = string. Find(Newlx, " cï¿½p bï¿½c: ")
		-- if nLevelPos1 ~= nil and nLevelPos2 ~= nil then
			-- LEVEL_SPLIT_DATA = Split(Newlx,":")
			-- nItemLevel = tonumber(LEVEL_SPLIT_DATA[2])
		-- end
		AxTrace( 8,0,toDisplay );
		_SuperTooltip_:SetProperty("PageElements",  toDisplay);
		
		----------------------------------------------------------------------
		--biï¿½u hiï¿½n Tï¿½n nï¿½i dung
		SuperTooltip_StaticPart_Title:SetText(SuperTooltips:GetTitle());
		SuperTooltip_StaticPart_Item1:SetText(SuperTooltips:GetDesc1());
		SuperTooltip_StaticPart_Item2:SetText(SuperTooltips:GetDesc2());
		SuperTooltip_StaticPart_Item3:SetText(SuperTooltips:GetDesc3());
		SuperTooltip_StaticPart_Item4:SetText(SuperTooltips:GetDesc4());
		--SuperTooltip_StaticPart_Item5:SetText(SuperTooltips:GetDesc5());
		local szDesc6 = SuperTooltips:GetDesc6();
		if szDesc6 then
   		 szDesc6 = string.gsub(szDesc6, "´©´ÌÉËº¦", "Sát thß½ng xuyên th¤u")
   		 szDesc6 = string.gsub(szDesc6, "´©´Ì·ÀÓù", "Phòng thü xuyên th¤u")

		end
		
		SuperTooltip_StaticPart_Item6:SetText(szDesc6);
		SuperTooltip_StaticPart_Icon:SetImage(SuperTooltips:GetIconName());
		SuperTooltip_ShortDesc_Text:SetText(typeDesc);
		-- biï¿½u hiï¿½n ï¿½iï¿½u vï¿½n
		local dwIcon = SuperTooltips:GetDiaowenIcon1()
		if (dwIcon ~= nil and dwIcon ~= "") then
			SuperTooltip_StaticPart_DW:Show()
			SuperTooltip_StaticPart_DW:SetProperty("Image", dwIcon)
		end
		local dwIconEx = SuperTooltips:GetDiaowenIcon2()
		if (dwIconEx ~= nil and dwIconEx ~= "") then
			SuperTooltip_StaticPart_DW1:Show()
			SuperTooltip_StaticPart_DW1:SetProperty("Image", dwIconEx)
		end
		
		if( T300Func:IsNoDifOpen(0) == 1) then--??
			SuperTooltip_StaticPart_Gem1BK:Show()
			SuperTooltip_StaticPart_Gem2BK:Show()
			SuperTooltip_StaticPart_Gem3BK:Show()
			SuperTooltip_StaticPart_Gem4BK:Show()
		else
			SuperTooltip_StaticPart_Gem1BK:Hide()
			SuperTooltip_StaticPart_Gem2BK:Hide()
			SuperTooltip_StaticPart_Gem3BK:Hide()
			SuperTooltip_StaticPart_Gem4BK:Hide()
		end

		if( T300Func:IsNoDifOpen(1) == 1) then--??
			SuperTooltip_StaticPart_DWBK:Show()
		else
			SuperTooltip_StaticPart_DWBK:Hide()
		end
		if (IsProtectd == "1" and unLockingElapsedTime ~= 0) then		
			local strLeftTime = g_GetUnlockingStr(unLockingElapsedTime);		
			SuperTooltip_UnlockingTimePart:SetText("#b#cFFFF00"..strLeftTime);
			SuperTooltip_StaticPart_Icon_Protected : SetProperty("Image","set:CommonFrame6 image:NewLock");
		else
			SuperTooltip_UnlockingTimePart:SetText("");
			SuperTooltip_StaticPart_Icon_Protected : SetProperty("Image","set:UIIcons image:Icon_Lock");
		end
		
		if nGoodsProtect == 1 then
			SuperTooltip_Protect_Text:SetText("#{GDWPBH_090507_4}")
		else
			SuperTooltip_Protect_Text:SetText("")
		end
	
		
		--tongxi modify biï¿½u hiï¿½n sao
		--AxTrace( 5,0,StrongLevel );
		local qual =SuperTooltips:GetEquipQual();
	
		if(type(qual) == "number" and tonumber(qual)>0)then
			g_StarsNum = tonumber(qual);
			local nByQual = tonumber(qual);
			local starNum = 0;
			local nFit = 0;
			if nByQual > 100 then
				starNum = 8
				nFit = math.mod(nByQual,100)
				g_Fit9Txt:SetText("" .. nFit .. "/20")
				g_Fit9Title:Show();
				g_Fit9Txt:Show();
				g_FitTitle:Hide()
				g_FitTxt:Hide()
			elseif nByQual > 10 then
				starNum = math.floor(nByQual / 10);
				nFit = math.mod(nByQual, 10)
				if starNum < 8 then
					g_FitTxt:SetText("" .. nFit .. "/9")
					g_FitTitle:Show();
					g_FitTxt:Show();
				else
					g_FitTitle:Hide();
					g_FitTxt:Hide();
				end
				g_Fit9Title:Hide();
				g_Fit9Txt:Hide();
			else
				starNum = nByQual
				g_FitTitle:Hide()
				g_FitTxt:Hide()
				g_Fit9Title:Hide();
				g_Fit9Txt:Hide();
			end
			if(starNum<10) then
				for i=1,starNum do
					--AxTrace( 5,0,StrongLevel.."hehe" );
					if starNum <=4 then
						g_Stars[i]:SetProperty("Animate", "Animate_StarNoFlash");
					else
						g_Stars[i]:SetProperty("Animate", "Animate_Star");
					end
					g_Stars[i]:Show();
				end;
				for i=starNum+1, 9 do
					g_Stars[i]:SetProperty("Animate", "Animate_StarDark");
					g_Stars[i]:Show();
				end
			end;
		end;
		if(IsProtectd=="1") then
			SuperTooltip_StaticPart_Icon_Protected:Show();
		end;
		--ï¿½m khï¿½ chuyï¿½n dï¿½ng
		 local Darks = SuperTooltips:GetDarks()
		 if Darks == 1 then
			local StarsNum,nDarkLYDuAttr = SuperTooltips:GetDarkPropertys()
			SuperTooltip_ShowStar(StarsNum);
		 end
		--modify end
		if( type(nGemHoleCounts) == "number" and nGemHoleCounts>0) then
			AxTrace(5,1,"nGemHoleCounts="..nGemHoleCounts)
			if(nGemHoleCounts > 0) then 
				SuperTooltip_StaticPart_Gem1:Show();
			end
			
			if(nGemHoleCounts > 1) then 
				SuperTooltip_StaticPart_Gem2:Show();
			end
			
			if(nGemHoleCounts > 2) then 
				SuperTooltip_StaticPart_Gem3:Show();
			end
			
			if(nGemHoleCounts > 3) then 
				SuperTooltip_StaticPart_Gem4:Show();
			end
			
			
			local gemIcon = SuperTooltips:GetGemIcon1();
			AxTrace(5,5,"gemIcon="..gemIcon)
			if(gemIcon ~= "") then
				SuperTooltip_StaticPart_Gem1:SetProperty("ShortImage", gemIcon);
			end
			
			gemIcon = SuperTooltips:GetGemIcon2();
			AxTrace(5,5,"gemIcon="..gemIcon)
			if(gemIcon ~= "") then
				SuperTooltip_StaticPart_Gem2:SetProperty("ShortImage", gemIcon);
			end
			
			gemIcon = SuperTooltips:GetGemIcon3();
			AxTrace(5,5,"gemIcon="..gemIcon)
			if(gemIcon ~= "") then
				SuperTooltip_StaticPart_Gem3:SetProperty("ShortImage", gemIcon);
			end
			
			gemIcon = SuperTooltips:GetGemIcon4();
			
			AxTrace(5,5,"gemIcon="..gemIcon)
			if(gemIcon ~= "") then
				SuperTooltip_StaticPart_Gem4:SetProperty("ShortImage", gemIcon);
			end
			
		end
		if(nMoney1 ~= nil)  then
			SuperTooltip_StaticPart_Money_Text:SetText(szMoneyDesc1);
			SetupMoneyPart(1,nMoney1);
			
		end		
		if(nMoney2 ~= nil)  then
			SuperTooltip_StaticPart_Money_Text_2:SetText(szMoneyDesc2);
			SetupMoneyPart(2,nMoney2);
		end
		
		
		if(szAuthor ~= nil) then
			SuperTooltip_Manufacturer:SetText(szAuthor);
		end
		if( szAuthor ~= nil) then
    	local agname = string.find(szAuthor, "&")	
			if agname ~= nil then
				local mytypeDesc = string.sub(szAuthor,1,agname-1)
				SuperTooltip_Manufacturer:SetText(mytypeDesc);
				SuperTooltip_Manufacturer_Frame:Show()
			else
				SuperTooltip_Manufacturer:SetText(szAuthor);
			end	
		end
		
		local Is_Equip_SL = 0
		if typeDesc ~= nil then
			for i= 10,21 do
				if i ~= 15 and i ~= 10 then
					local Pos1_SL,Pos2_SL = string.find(typeDesc, StrongEquipPoint[i].Tooltip)
					if Pos1_SL ~= nil and Pos2_SL ~= nil then
						Is_Equip_SL = 1
					end
				end
			end
		end
		
		local nZhiZunEquipType,nZhiZunAddPer,nZhiZunLevel = SuperTooltips:GetEquipZhiZunType();
		SuperTooltip_StaticPart_ZhiZun:SetText("")
		SuperTooltip_StaticPart_Title:Show()
		SuperTooltip_StaticPart_Title1:Hide()
		SuperTooltip_StaticPart_Title2:Hide()
		SuperTooltip_StaticPart_Animate:Hide()
			
		if nZhiZunEquipType == 1 then
			SuperTooltip_StaticPart_Title:Hide()
			SuperTooltip_StaticPart_Title2:Hide()
			SuperTooltip_StaticPart_Animate:Show()
			SuperTooltip_StaticPart_Title1:Show()
			SuperTooltip_StaticPart_Title1:SetText("#W#b[vß½ng quy«n]"..SuperTooltips:GetTitle())
			SuperTooltip_StaticPart_Animate:SetProperty("Animate" , "ZhiZun_Flash_Small")
		elseif nZhiZunEquipType == 2 then
			SuperTooltip_StaticPart_Title:Hide()
			SuperTooltip_StaticPart_Title2:Show()
			SuperTooltip_StaticPart_Animate:Show()
			SuperTooltip_StaticPart_Title1:Hide()
			SuperTooltip_StaticPart_Title2:SetText("#Y#b[thiên ðÕo]"..SuperTooltips:GetTitle())
			SuperTooltip_StaticPart_Animate:SetProperty("Animate" , "SuperEquip_Big")		
		else
			SuperTooltip_StaticPart_Title:Show()
			SuperTooltip_StaticPart_Title1:Hide()
			SuperTooltip_StaticPart_Title2:Hide()
			SuperTooltip_StaticPart_Animate:Hide()
		end
		if nZhiZunAddPer > 0 and nZhiZunAddPer < 60 then
			SuperTooltip_StaticPart_ZhiZun:SetText(string.format("#HThång linh ðµ: #cfff263%d/9#H(+%d%%)",tonumber(nZhiZunLevel),nZhiZunAddPer));
		elseif nZhiZunAddPer >= 60 then
			SuperTooltip_StaticPart_ZhiZun:SetText("#HThiên ðÕo: (+60%)");
		end
		--Long Vån bi¬u hi®n
		if( szPropertys ~= nil) then 
			if typeDesc == "#cffcc99Long vån" then
				SuperTooltip_StaticPart_Item2:SetText("#cC8B88EÐµ B«n: 200/200");
				SuperTooltip_StaticPart_Item3:SetText("#cC8B88ES¯ l¥n có th¬ sØa: 3/3");
			end
		end	
		--tu luyï¿½n biï¿½u hiï¿½n
		local nXiuLian,MIJI_code = SuperTooltips:GetItemXiuLian()
		if nXiuLian == 1 then
			SuperTooltip_StaticPart_Item1:SetText("#{XL_XML_29}");
			SuperTooltip_StaticPart_Item3:Hide()
			typeDesc = ""
			SuperTooltip_Explain:SetText(szExplain);
			SuperTooltip_ShortDesc:Hide()
			return 1;
		end
		if nXiuLian == 2 then
			if MIJI_code < 12 then
				local MIJI_StrCode = {}
				local MIJI_Add = DataPool:GetXiuLianMiJiInfo(MIJI_code,3)
				local MIJI_Add_Next = DataPool:GetXiuLianMiJiInfo(MIJI_code,4)
				local MIJI_Add_Fina = GetXiuLianMiJiInfoEx(MIJI_code)
				local MIJI_Name = {"Lñc lßþng","Nµi Lñc","Th¬ lñc","Ð¸nh lñc","Thân pháp","NgoÕi công công kích","Nµi công công kích","NgoÕi công phòng ngñ","Nµi công phòng ngñ","Chính xác","Thi¬m T¸"}
				MIJI_StrCode[1] = "#WTrø cµt"..MIJI_Name[MIJI_code].."Tång lên: #H"..MIJI_Add.."%"
				MIJI_StrCode[2] = "#WTrø cµt"..MIJI_Name[MIJI_code].."Tång lên: #H"..MIJI_Add_Fina.."%"
				MIJI_StrCode[3] = "#WTrø cµt"..MIJI_Name[MIJI_code].."Tång lên: #H"..MIJI_Add_Next.."%"
				szExplain = "#WTrß¾c m£t c¤p b§c hi®u quä: \n"..MIJI_StrCode[1].."\n \n".."#WCh¸u tâm pháp cùng nhân v§t c¤p b§c änh hß·ng hi®u quä v« sau quä:".."\n"..MIJI_StrCode[2].."\n \n".."#WTiªp theo c¤p b§c hi®u quä: \n"..MIJI_StrCode[3].."\n \n".."#W"..szExplain
			end
			local nMiJi_JingJie,nMijiLevel,nMijiLevelMax,nNeedMoney,nNeedExp = DataPool:GetXiuLianMiJiInfo(MIJI_code,1)
			SuperTooltip_StaticPart_Item1:SetText(string.format("#cfff263C¤p: %d/%d",nMijiLevel,nMijiLevelMax));
			SuperTooltip_StaticPart_Item2:SetText(string.format("#cfff263tu luy®n cänh gi¾i: Ð®%dtrùng",nMiJi_JingJie));
			SuperTooltip_StaticPart_Item3:Hide()
			SuperTooltip_Explain:SetText(szExplain);
			SuperTooltip_ShortDesc:Hide()
			return 1;
		end
			--*************************************************chï¿½n nguyï¿½n hï¿½ thï¿½ng *************************************************
		if( szExplain ~= nil ) then 
			local ZYPos1,ZYPos2 = string.find(ItemTitle, "Chân nguyên ·")
			local ZYPos3,ZYPos4 = string.find(ItemTitle, "H°n nguyên ·")
			if (ZYPos1 ~= nil and ZYPos2 ~= nil) or (ZYPos3 ~= nil and ZYPos4 ~= nil) then
				local nameColor = ""
				local nZhenYuanData = tonumber(string.sub(typeDesc,9,16))
				if nZhenYuanData ~= nil and nZhenYuanData >= 38000000 then
					local Index = nZhenYuanData-38000000 
					local nZhenYuanType = DataPool:GetPneumaProperty( Index, 3 )
					local nLevel_ZhenYuan = DataPool:GetPneumaProperty( Index, 4 )
					local strXiaoGuo = DataPool:GetPneumaProperty( Index, 8 )
					if nLevel_ZhenYuan < 9 then
						szPropertys = strXiaoGuo.."#r#cffcc99tiªp theo c¤p #r#W" ..DataPool:GetPneumaProperty( Index+1, 8 )
					else
						szPropertys = strXiaoGuo.."#r#cffcc99tiªp theo c¤p: #r#WTrß¾c m£t chân nguyên ðã ðÕt cao nh¤t c¤p b§c."
					end
					local nLevel_ZhenYuan_Color = DataPool:GetPneumaProperty(Index,2)
					ItemTitle = Lua_GetPneumaColor(nLevel_ZhenYuan_Color)..ItemTitle
					SuperTooltip_Property:SetText(szPropertys);
					SuperTooltip_Explain:SetText(szExplain);
					return 1;
				end
			end
		end
		---hï¿½o hiï¿½p ï¿½n  
		if szPropertys ~= nil then
			local sPos1, ePos1 = string.find(szPropertys, "#XY=")
			if sPos1 ~=nil and ePos1 ~= nil then
				local nHXYId = string.sub(szPropertys,ePos1+1,ePos1+8)
				nHXYId = tonumber(nHXYId)
				--trï¿½m Binh tinh thï¿½ng
				if nEquipMasterFlag == 1 then
					SuperTooltip_BaiBingJingTong_Text:SetText(string.format("#c00ccffC¤p trang b¸ giäm xu¯ng %s ( Bách Binh Tinh Thông ) ",75))
				end
				SuperTooltip_StaticPart_Title:SetText("#cFF0000"..SuperTooltips:GetTitle());
				local nHXYShowData,nGrowLevel,nJudgeMsg,nIsKM,nDWPropertys = "",0,nil,0,""
				if g_NewAuthorInfo ~= 0 then
				--	szAuthor = DataPool:GetJunXieSuperTooltip()
				end
				
				nHXYShowData,nGrowLevel = Lua_GetHXYShowInBags(szAuthor,nHXYId)
				
				local tmp1 = string.find(szPropertys, "Buµc ð¸nh #r")
				local tmp3 = string.find(szPropertys, "Kh¡c minh #r")	
				if tmp3~=nil then
					szPropertys = string.gsub(szPropertys, "Kh¡c minh #r", "Kh¡c minh #r"..string.format(nDWPropertys.."#GL¾n d¥n c¤p b§c: %d\n",nGrowLevel));
				elseif tmp1~=nil then
					szPropertys = string.gsub(szPropertys, "Buµc ð¸nh #r", "Buµc ð¸nh #r"..string.format(nDWPropertys.."#GL¾n d¥n c¤p b§c: %d\n",nGrowLevel));
				end	
				for i = 1,9 do
					g_Stars[i]:Hide();
				end;
				szPropertys = string.gsub(szPropertys,"#XY="..tostring(nHXYId),nHXYShowData)
				szPropertys = string.gsub(szPropertys, "Nh£t khi buµc ð¸nh", "Ðã buµc ð¸nh");
				if nJudgeMsg ~= nil and nJudgeMsg ~= "" then
					szPropertys = string.gsub(szPropertys, "#PTß ch¤t chßa xem xét", nJudgeMsg);
				end
				--kh¡c minh
				if nIsKM ~= nil and nIsKM == 1 then
					local nKMpos = string.find(szPropertys, "Buµc ð¸nh #r")
					if nKMpos ~= nil then
						szPropertys = string.gsub(szPropertys, "Buµc ð¸nh #r", "Buµc ð¸nh #r#{GMItem_Equip_6}");
					end
				end
			end
		end
		if typeDesc ~= nil and szPropertys ~= nil then
			local Pos1_LP,Pos2_LP = string.find(typeDesc, "LP_")
			if Pos1_LP ~= nil and Pos2_LP ~= nil then
				LP_Data = Split(typeDesc,"_")
				local LP_Level = tonumber(LP_Data[2])
				if LP_Level == nil then
					LP_Level = 1
				end
				SuperTooltip_StaticPart_Item2:SetText("#cC8B88EÐµ B«n: 200/200");
				SuperTooltip_StaticPart_Item3:SetText("#cC8B88ES¯ l¥n có th¬ sØa: 3/3");
				SuperTooltip_ShortDesc_Text:SetText("#cC8B88EBang Hµi Linh Bài");
	
				local ShowLPMsg,nStarNum_LP = Lua_GetLingPaiPropertys(szAuthor,LP_Level)
				local sPos1, ePos1 = string.find(szPropertys, "# LP=")
				if sPos1 ~=nil and ePos1 ~= nil then
					local str = string.sub(szPropertys,ePos1+1,ePos1+8)
					szPropertys= string.gsub(szPropertys,"# LP="..str,""..ShowLPMsg)
				end
				SuperTooltip_ShowStar(nStarNum_LP)
	

			end
		end
		--===========================Linh Bài Bäo Châu
		local LS_Pos1,LS_Pos2 = string.find(ItemTitle, "Bäo Châu ·") -------????????????
		if  LS_Pos1 ~= nil and LS_Pos2 ~= nil then
			if szAuthor ~= nil then
				local starpos1,endpos1,nLSLevel = string.find(szAuthor,"&RS(%w%w)")
				if starpos1 ~= nil and  endpos1 ~= nil then
					szPropertys = szPropertys.."#c009933l¾n d¥n c¤p b§c:"..tonumber(nLSLevel).."\n"
					local LS_Sign = string.sub(typeDesc,string.len(typeDesc),string.len(typeDesc))
					local nFinalAdd_LS = nLPGemMsg[LS_Sign][3]
					for i = 1,tonumber(nLSLevel)-1 do
						nFinalAdd_LS = nFinalAdd_LS + nLPGemMsg[LS_Sign][4]
					end
					szPropertys = szPropertys.."#cfabf8fLinh Bài ðßþc khäm:"..nLPGemMsg[LS_Sign][2]..nFinalAdd_LS.."\n"
					szPropertys = szPropertys
					SuperTooltip_Property:SetText(szPropertys);
				end
			else
				szPropertys = szPropertys.."#c009933l¾n d¥n c¤p b§c: 1".."\n"
				local LS_Sign = string.sub(typeDesc,string.len(typeDesc),string.len(typeDesc))
				szPropertys = szPropertys.."#cfabf8fLinh Bài ðßþc khäm:"..nLPGemMsg[LS_Sign][2]..nLPGemMsg[LS_Sign][3].."\n"
				szPropertys = szPropertys
				SuperTooltip_Property:SetText(szPropertys);
				--trñc tiªp cam ch¸u mµt b§c
			end
			SuperTooltip_ShortDesc_Text:SetText("#cC8B88ETÑ Tßþng Bäo Châu");
			SuperTooltip_Explain:SetText(szExplain);
			return 1;
		end
		
		
		--Newthï¿½n khï¿½ thuï¿½c tï¿½nh thu hoï¿½ch
		if szPropertys ~= nil then
			local sPos1, ePos1 = string.find(szPropertys, "#SQ=")
			if sPos1 ~= nil and ePos1 ~= nil then
				local nSuperChar = string.sub(szPropertys,ePos1+1,ePos1+8)
				local nWeaponAttr = Lua_GetSuperWeaponSX(szAuthor)
				szPropertys= string.gsub(szPropertys,"#SQ="..nSuperChar,""..nWeaponAttr)
			end
		end
		if typeDesc ~= nil and string.find(SuperTooltips:GetTitle(),"Trùng Lâu") ~= nil then
			if string.find(typeDesc,"Gi¾i Chï") ~= nil 
			or string.find(typeDesc,"HÕng Liên") ~= nil 
			or string.find(typeDesc,"Hµ Phù") ~= nil then
				if string.find(SuperTooltips:GetTitle(),"Thñc ·") == nil then
					if string.find(szPropertys,"(2/3)") ~= nil then
						szPropertys = string.gsub(szPropertys,"{equip_attr_restorehp}%s%p1","Mi­n d¸ch kh¯ng chª tÖ l®  +5%%")
					elseif string.find(szPropertys,"(3/3)") ~= nil then
						szPropertys = string.gsub(szPropertys,"{equip_attr_restorehp}%s%p1","Mi­n d¸ch kh¯ng chª tÖ l®  +5%%")
						szPropertys = string.gsub(szPropertys,"{equip_attr_restorehp}%s%p2","Mi­n d¸ch kh¯ng chª tÖ l®  +5%%")
					end			
					SuperTooltip_Property:SetText(szPropertys);
					SuperTooltip_Explain:SetText(szExplain);
					return 1	
				end
			end		
		end
		
		if bShowExplainExtra == 1 then
		
			local m_Level = 1;
			local m_Lestl = 0;
			local m_nLevel = 0;
			local m_RuZhen = 0;
			local nQuan = 0;
			local szIcon = SuperTooltips:GetIconName()
			SuperTooltip_StaticPart_Item3:SetText("");
			if szAuthor ~= nil then
				local Pos3,Pos4,Level,nLest,nLevel,RuZhen,rnQuan = string.find(szAuthor,"&XS(%w)(%w%w)(%w)(%w)(%w)")
				m_Level = tonumber(Level)
				m_Lestl = tonumber(nLest)
				m_nLevel = tonumber(nLevel)
				if RuZhen ~= nil then
					m_RuZhen  = tonumber(RuZhen)
					nQuan  = tonumber(rnQuan)
				end
			end
			local szName = DataPool:LuaFnGetUnderArmourJewelName(Item, m_Lestl)
			local szDesc1,szDesc2,nData1,ArmorType,Quan = DataPool:LuaFnGetAmourszDesc1(Item,m_Level-1,nQuan)
			local szPropertys =  "#G"..m_Level.."Giai tinh thÕch: #r#W"..string.format(szDesc1,Armor_JunWenXin_GetPercentageString(nData1)).."%#r"
			local typeDesc = "#cffcc99c¯ h°n tinh thÕch"
			if ArmorType == 4 then
				typeDesc = "#cffcc99hµ th¬ tinh thÕch"
			end
			if m_Lestl > 0 then--and
				szIcon = DataPool:LuaFnGetUnderArmourJewelzIcon(Item, m_Lestl)
				SuperTooltip_StaticPart_Item3:SetText("#cC8B88Edi®u giai:"..m_nLevel.."Giai" );
				szPropertys = szPropertys.."#G"..m_nLevel.."Giai di®u thÕch: #r#W"..DataPool_LuaFnGetUnderArmourPlateEffectDesc(m_Lestl, m_nLevel)
			end
			SuperTooltip_StaticPart_Title:SetText(szName);
			SuperTooltip_StaticPart_Icon:SetImage(szIcon);
			SuperTooltip_StaticPart_Item1:SetText("#cC8B88ETinh giai:"..m_Level.."Giai");
			SuperTooltip_StaticPart_Item2:SetText("");
			SuperTooltip_ShortDesc_Text:SetText(typeDesc);

			SuperTooltip_Armor:SetText( "#GC¯ h°n tinh thÕch cùng hi®u quä loÕi hình tinh thÕch chï có th¬ vào tr§n 1 khöa; Hµ th¬ tinh thÕch chï có th¬ vào tr§n 1 khöa." )
			if m_RuZhen == 0 then
				SuperTooltip_Explain:SetText("#c00ccfftinh tr§n tinh c¤p thêm thành #r#GTinh tr§n tinh c¤p #WðÕt #G3#W, #G6#W, #G9#Wtinh khi, s¨ v¾i #Ytinh thÕch #Whi®u quä tiªn hành thêm thành.");
			end
			if m_RuZhen == 1 and nQuan > 0 then
				nData1 = nData1+Quan
				SuperTooltip_Explain:SetText("#c00ccfftinh tr§n tinh c¤p thêm thành #r#G"..nQuan.."#WTinh thêm thành: #r"..string.format(szDesc2,Armor_JunWenXin_GetPercentageString(nData1)).."%");
			end
			SuperTooltip_Property:SetText(szPropertys);
			return 1
		end
		
		szPropertys = string.gsub(szPropertys, "°µÆ÷Á¬»÷¼¼ÄÜ", "Ám khí KÛ nång Liên Kích");
		szPropertys = string.gsub(szPropertys, "Éý¼¶ËùÐè", "Yêu c¥u nâng c¤p");
		szPropertys = string.gsub(szPropertys, "´ËµñÎÆÒÑ´ïµ½Âú¼¶¡£", "Ðiêu Vån ðã ðÕt c¤p t¯i ða.");
		szPropertys = string.gsub(szPropertys, "µÄÐþ¹¥»÷", " Huy«n công kích");
		szPropertys = string.gsub(szPropertys, "µÄ»ð¹¥»÷", " Hoä công kích");
		szPropertys = string.gsub(szPropertys, "µÄ¶¾¹¥»÷", " Ðµc công kích");
		szPropertys = string.gsub(szPropertys, "µÄ±ù¹¥»÷", " Bång công kích");
		szPropertys = string.gsub(szPropertys, "µÄ´©´Ì¹¥»÷", "T¤n công xuyên th¤u");
		szPropertys = string.gsub(szPropertys, "ÑªÉÏÏÞ", "Gi¾i hÕn máu");
		szPropertys = string.gsub(szPropertys, "±ù¹¥»÷", "Bång công kích");
		szPropertys = string.gsub(szPropertys, "»ð¹¥»÷", "Hoä công kích");
		szPropertys = string.gsub(szPropertys, "Ðþ¹¥»÷", "Huy«n công kích");
		szPropertys = string.gsub(szPropertys, "¶¾¹¥»÷", "Ðµc công kích");
		szPropertys = string.gsub(szPropertys, "ÃüÖÐ", "Chính xác");
		szPropertys = string.gsub(szPropertys, "ÉÐÎ´´ã¶¾", "Chßa t¦m ðµc");
		szPropertys = string.gsub(szPropertys, "Ë«¼«", "Song Cñc");
		szPropertys = string.gsub(szPropertys, "¹²", "T±ng ");
		szPropertys = string.gsub(szPropertys, "ÒÑ½â·â", "Ðã giäi phong ");

		
		szPropertys = string.gsub(szPropertys, "Ôö¼Ó", " Tång thêm ");
		szPropertys = string.gsub(szPropertys, "²ÔäéÒ»Ê½", "Thß½ng Minh Nh¤t ThÑc");
		szPropertys = string.gsub(szPropertys, "²Ôäé¶þÊ½", "Thß½ng Minh Nh¸ ThÑc");
		szPropertys = string.gsub(szPropertys, "²ÔäéÈýÊ½", "Thß½ng Minh Tam ThÑc");
		szPropertys = string.gsub(szPropertys, "²ÔäéËÄÊ½", "Thß½ng Minh TÑ ThÑc");
		szPropertys = string.gsub(szPropertys, "²ÔäéÎåÊ½", "Thß½ng Minh Ngû ThÑc");
		
		szPropertys = string.gsub(szPropertys, "1¼¶", " C¤p 1");
		szPropertys = string.gsub(szPropertys, "2¼¶", " C¤p 2");
		szPropertys = string.gsub(szPropertys, "3¼¶", " C¤p 3");
		szPropertys = string.gsub(szPropertys, "4¼¶", " C¤p 4");
		szPropertys = string.gsub(szPropertys, "5¼¶", " C¤p 5");
		szPropertys = string.gsub(szPropertys, "6¼¶", " C¤p 6");
		szPropertys = string.gsub(szPropertys, "7¼¶", " C¤p 7");
		szPropertys = string.gsub(szPropertys, "8¼¶", " C¤p 8");
		szPropertys = string.gsub(szPropertys, "9¼¶", " C¤p 9");
		szPropertys = string.gsub(szPropertys, "10¼¶", " C¤p 10");

		szPropertys = string.gsub(szPropertys, "£¨", " ( ");
		szPropertys = string.gsub(szPropertys, "£©", " ) ");
		szPropertys = string.gsub(szPropertys, "£º", " + ");
		szPropertys = string.gsub(szPropertys, "¡¤Ú¤Ê¯", "");
        szPropertys = string.gsub(szPropertys, "¡¤¾§Ê¯", "");
        szPropertys = string.gsub(szPropertys, "¡¤", " - ");
		szPropertys = string.gsub(szPropertys, "£¬", ",");

		if( szPropertys ~= nil) then
			SuperTooltip_Property:SetText(szPropertys);
		end
		SuperTooltip_Explain:SetText(szExplain);
		AxTrace( 8,0,"Show tooltip  "..szExplain);
		return 1;
		
end

--vï¿½ ï¿½ï¿½o biï¿½u hiï¿½n
function SuperTooltip_ShowSectTalent()
	local isValid,Level,desc1,nLestTseid,szLevelDes = SuperTooltips:GetSectTalentShowData();
	if isValid == nil then
		PushDebugMessage("SuperTooltip_ShowSectTalent typeDesc == nil")
		return 0
	end
	--biï¿½u hiï¿½n trï¿½ng thï¿½i tï¿½nh ï¿½u
	local toDisplay = "";
	if(SuperTooltips:GetTitle()~="" and SuperTooltips:GetIconName()~="")then
		toDisplay = toDisplay .."SuperTooltip_PageHeader";
	end
	local nDATE = Split(szLevelDes,";")
	local nTab = table.getn(nDATE) 
	local szExplain = ""
	if nTab == 2 then
		szExplain = string.format(nLestTseid,tonumber(nDATE[1]),tonumber(nDATE[2]))
	elseif nTab == 3 then
		szExplain = string.format(nLestTseid,tonumber(nDATE[1]),tonumber(nDATE[2]),tonumber(nDATE[3]))
	else
		szExplain = string.format(nLestTseid,tonumber(nDATE[1]))
	end
	if string.len(szExplain) > 1 then
		toDisplay = toDisplay .. ";SuperTooltip_Explain";
	end
	--biï¿½u hiï¿½n lï¿½p rï¿½p nï¿½i dung
	if(toDisplay=="") then
		this:Hide();
		return 0
	end
	
	_SuperTooltip_:SetProperty("PageElements",  toDisplay);
	
	--tiï¿½u ï¿½ tin tï¿½c
	SuperTooltip_StaticPart_Title:SetText("#cFF9900"..SuperTooltips:GetTitle());
	--ï¿½ tiï¿½u tin tï¿½c biï¿½u hiï¿½n
	SuperTooltip_StaticPart_Icon:SetImage(SuperTooltips:GetIconName());
	if Level == 0 then--and
		SuperTooltip_Property:SetText("C¤p 1 hi®u quä (kích hoÕt có hi®u lñc) #r");
	end

		    szExplain = string.gsub(szExplain, "£º", " :");
        desc1 = string.gsub(desc1, "£º", " :");
		    szExplain = string.gsub(szExplain, "µ±Ç°µÈ¼¶", "C¤p hi®n tÕi");
        desc1 = string.gsub(desc1, "µ±Ç°µÈ¼¶", "C¤p hi®n tÕi");
	SuperTooltip_Explain:SetText(szExplain);

	
	SuperTooltip_StaticPart_Item1:SetText("");
	SuperTooltip_StaticPart_Item2:SetText(desc1);
	
	return 1
end
function Armor_JunWenXin_GetPercentageString(num)
	if tonumber(num) == nil then
		return ""
	end
	
	local intPart = math.floor(num / 100)
	local floatPart = math.floor(math.mod(num, 100) / 10)
	
	if floatPart == 0 then
		return intPart
	else
		return intPart.."."..floatPart
	end
end
function DataPool_LuaFnGetUnderArmourPlateEffectDesc(iPlate,iPlateLevel)
	local retStr = ""
	local JewelPlateEffectDesc = {
	[1]={{10,15,20},{100,150,200},"Ðã b¸ hi¬u ý thß½ng t±n sau, có #G%s#WtÖ l® gia tång tñ thân hi¬u ý phòng ngñ #G%s#W, Liên tøc #G10#Wgiây, th¶i gian phøc h°i #G60#Wgiây."},
	[2]={{5,8,10},{5,8,10},"Thi¬m T¸ thành công sau, có #G%s#WtÖ l® gia tång #G%s#Wmi­n thß½ng dçn, liên tøc #G5#Wgiây, th¶i gian phøc h°i #G20#Wgiây."},
	
	[3]={{1.2,1.8,2.5},{6,8,10},"Ðã b¸ thß½ng t±n sau, có #G%s#WtÖ l® gây ra m²i giây h°i phøc tñ thân Huyªt Thßþng HÕn #G2%%#Wsinh m®nh giá tr¸ hi®u quä, liên tøc #G%s#Wgiây, th¶i gian phøc h°i #G60#Wgiây."},
	
	[4]={{10,15,20},{12,18,25},"Ðã b¸ tän công, Phong Huy®t, Th¤t Minh, Tê Li®t, phong ¤n, ngÕnh thÆng, thÑ tám bän tâm pháp kÛ nång kh¯ng chª khi, có #G%s#WtÖ l® gia tång #G%s#Wmi­n thß½ng dçn, liên tøc #G10#Wgiây, th¶i gian phøc h°i #G60#Wgiây."},
	
	
	[5]={{10,15,20},{5,8,10},"Ðã b¸ hi¬u ý thß½ng t±n sau, có #G%s#WtÖ l® nh§n ðßþc mµt cái tñ thân Huyªt Thßþng HÕn #G%s#Whµ thuçn, hµ thuçn khä h¤p thu ðã b¸ thß½ng t±n #G100%%#W, Liên tøc #G10#Wgiây, th¶i gian phøc h°i #G60#Wgiây."},
	
	
	[6]={{15,20,30},{150,200,300},"Ðß½ng #G2#Wgiây nµi ðiªu huyªt l¾n h½n #G30%%#W, L§p tÑc h°i phøc Huyªt Thßþng HÕn #G%s#Wsinh m®nh giá tr¸, th¶i gian phøc h°i #G30#Wgiây."},
	[7]={{50,75,100},{500,750,1000},"M²i t±n th¤t #G1%%#Wsinh m®nh giá tr¸, hi¬u ý phòng ngñ gia tång #G2%%#W, Nhi«u nh¤t gia tång #G%s#Whi¬u ý phòng ngñ."},
	}
	iPlate = tonumber(iPlate)
	iPlateLevel = tonumber(iPlateLevel)
	if iPlate <1 or  iPlateLevel <1 then
		return retStr
	end
	if iPlateLevel >3 then iPlateLevel=3 end
	local a = JewelPlateEffectDesc[iPlate]
	if a then
		local a1 = a[1][iPlateLevel].."%"
		local a2 = a[2][iPlateLevel].."%"
		if iPlate==3 then 
		    a2 = a[2][iPlateLevel] 
		end
		retStr = string.format(a[3],a1,a2)
		if retStr~=nil then
			return retStr
		end
	end
	return retStr
end
--*******************************
--thu hoï¿½ch trang bï¿½ kï¿½ lï¿½i thï¿½m thï¿½nh [Client]
--*******************************
function Lua_GetBagZZItemExtAttr(szPropertys,nIndex,Level)
	if szPropertys == nil or szPropertys == "" then
	    return
	end
	local EffectTableName = {}
	local EffectTableValue = {}
	for i = 1,table.getn(EquipAttrDataTab) do
	    local Pos1,Pos2,EquipAttr = string.find(szPropertys,EquipAttrDataTab[i][1].."%s%p(%d+)".."\n")  
		if EquipAttr ~= nil then
			table.insert(EffectTableName,"#"..EquipAttrDataTab[i][1])
			table.insert(EffectTableValue,tonumber(EquipAttr))
		end
	end
	return EffectTableName[nIndex],EffectTableValue[nIndex],tonumber(math.ceil(EffectTableValue[nIndex] * (Level/100)))
end
function Lua_GetBagZZItemExtAttrCount(szPropertys)
    if szPropertys == nil or szPropertys == "" then
	    return
	end
	local Num = 0
	for i = 1,table.getn(EquipAttrDataTab) do
	    local Pos1,Pos2,EquipAttr = string.find(szPropertys,EquipAttrDataTab[i][1].."%s%p(%d+)".."\n")  
		if EquipAttr ~= nil then
			Num = Num + 1
		end
	end
	return Num
end
--biï¿½u hiï¿½n chï¿½ ï¿½nh sï¿½ lï¿½ï¿½ng sao
function SuperTooltip_ShowStar(starNum)
	for i=1,starNum do
		if starNum <=4 then
			g_Stars[i]:SetProperty("Animate", "Animate_StarNoFlash");
		else
			g_Stars[i]:SetProperty("Animate", "Animate_Star");
		end
		g_Stars[i]:Show();
	end;
	for i=starNum+1, 9 do
		g_Stars[i]:SetProperty("Animate", "Animate_StarDark");
		g_Stars[i]:Show();
	end
end

function Lua_GetSuperWeaponSX(nCreator)
	local nWeaponAttr = ""
	if nCreator ~= nil then
		local nSkillName = {"Bång","Höa","Huy«n","Ðµc"}
		local nSkillName_Add_A = {500,600,740,920,1140,1410,1730,2100,2520,3000}
		local nSkillName_Add_B = {8,12,16,21,26,32,38,45,52,60} 
		local Pos3,Pos4,nType_1,nLevel_1,nType_2,nLevel_2,nType_3,nLevel_3 = string.find(nCreator,"&ZX(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)")
		if Pos3 ~= nil and Pos4 ~= nil then
			nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_177}#r"
			if tonumber(nLevel_1) == 0 then
				nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_171}#r"
			elseif tonumber(nLevel_1) > 0 and tonumber(nType_1) == 0 then
				nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_172}#r"
			else
				nWeaponAttr = nWeaponAttr.."#c009933m®nh h°n v¸ ("..tonumber(nLevel_1).."C¤p):"..nSkillName[tonumber(nType_1)].."Công kích thß½ng t±n gia tång"..nSkillName_Add_A[tonumber(nLevel_1)].."Ði¬m #r"
			end
			if tonumber(nLevel_2) == 0 then
				nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_174}#r"
			elseif tonumber(nLevel_2) > 0 and tonumber(nType_2) == 0 then
				nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_172}#r"
			else
				nWeaponAttr = nWeaponAttr.."#c009933Ð¸a h°n v¸ ("..tonumber(nLevel_2).."C¤p): Giäm"..nSkillName[tonumber(nType_2)].."Kháng gia tång"..nSkillName_Add_B[tonumber(nLevel_2)].."Ði¬m, liên tøc 5 giây #r"
			end
			if tonumber(nLevel_3) == 0 then
				nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_176}#r"
			elseif tonumber(nLevel_3) > 0 and tonumber(nType_3) == 0 then
				nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_172}#r"
			else
				nWeaponAttr = nWeaponAttr.."#c009933Thiên h°n v¸ ("..tonumber(nLevel_3).."C¤p): Giäm"..nSkillName[tonumber(nType_3)].."Kháng hÕn cu¯i gia tång"..tonumber(nLevel_3).."%, liên tøc 5 giây #r"
			end
		end
	end
	return nWeaponAttr
end

--bang hï¿½i Linh Bï¿½i biï¿½u hiï¿½n
function Lua_GetLingPaiPropertys(szAuthor,nGrade)
	if szAuthor == nil then
		szAuthor = ""
	end
	local nLPExAttr = {--????
		["A"]= {5070,5710,6350,6990,7630,8270,8910,9550,10190,"#c009933Huyªt Thßþng HÕn"},
		["B"]= {4196,4846,5496,6146,6796,7446,8096,8746,9396,"#c009933khí hÕn mÑc cao nh¤t"},
		["C"]= {18,22,26,20,24,28,32,36,40,"#c009933xem nh© møc tiêu Kháng Bång"},
		["D"]= {18,22,26,20,24,28,32,36,40,"#c009933xem nh© møc tiêu Kháng Höa"},
		["E"]= {18,22,26,20,24,28,32,36,40,"#c009933xem nh© møc tiêu Kháng Huy«n"},
		["F"]= {18,22,26,20,24,28,32,36,40,"#c009933xem nh© møc tiêu Kháng Ðµc"},
		["G"]= {10,14,18,22,26,30,34,38,42,"#c009933t¤t cä thuµc tính"},
		["H"]= {2,3,4,5,6,8,10,11,12,"#c009933hi¬u ý công kích"},
		["I"]= {2,3,4,5,6,7,8,9,10,"#c009933hi¬u ý phòng ngñ"},
		["J"]= {2,3,4,5,6,7,8,9,10,"#c009933trø cµt ngoÕi công công kích"},
		["K"]= {2,3,4,5,6,7,8,9,10,"#c009933trø cµt nµi công công kích"},
		}
	local nFinadlData = ""
	local nStarNum = 0 --??
	local nNoGem = "#-57 #{BHZB_140521_149}" --?????
	local nNoJiHuo_Gem = {"#-58 #{BHZB_140521_146}","#-58 #{BHZB_140521_147}","#-58 #{BHZB_140521_148}"}
	local nExAttr_Null = {"#{BHZB_140521_152}","#{BHZB_140521_154}","#{BHZB_140521_156}"}
	local nExAttr_NoAct = {"#{BHZB_140521_151}","#{BHZB_140521_153}","#{BHZB_140521_155}"}
	local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr,nSkill = string.find(szAuthor,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 ~= nil and nLP_Pos2 ~= nil then
		nStarNum = tonumber(nStarNum_LP) --????
		local nDefRsTable = {-2,-2,-2,-2} --???????
		for i = 1,nGrade do --????????
			nDefRsTable[i] = 0
		end
		local nLP_LS_Num = 0
		if nGemType_1 == "0" then
			if nDefRsTable[1] == 0 then
				nFinadlData = nFinadlData..nNoGem.."\n"
			end
		else
			local nFinalAdd = nLPGemMsg[nGemType_1][3]
			for i = 1,tonumber(nGemData_1)-1 do
				nFinalAdd = nFinalAdd + nLPGemMsg[nGemType_1][4]
			end
			nFinadlData = nFinadlData..nLPGemMsg[nGemType_1][1].."("..tonumber(nGemData_1).."C¤p)"..nLPGemMsg[nGemType_1][2]..nFinalAdd.."\n"
			nDefRsTable[1] = nFinalAdd
			nLP_LS_Num = nLP_LS_Num + 1
		end
		--
		if nGemType_2 == "0" then
			if nDefRsTable[2] == -2 then
				nFinadlData = nFinadlData..nNoJiHuo_Gem[1].."\n"
			elseif nDefRsTable[2] == 0 then
				nFinadlData = nFinadlData..nNoGem.."\n"
			end
		else
			local nFinalAdd = nLPGemMsg[nGemType_2][3]
			for i = 1,tonumber(nGemData_2)-1 do
				nFinalAdd = nFinalAdd + nLPGemMsg[nGemType_2][4]
			end
			nFinadlData = nFinadlData..nLPGemMsg[nGemType_2][1].."("..tonumber(nGemData_2).."C¤p)"..nLPGemMsg[nGemType_2][2]..nFinalAdd.."\n"
			nDefRsTable[2] = nFinalAdd
			nLP_LS_Num = nLP_LS_Num + 1
		end
		--
		if nGemType_3 == "0" then
			if nDefRsTable[3] == -2 then
				nFinadlData = nFinadlData..nNoJiHuo_Gem[2].."\n"
			elseif nDefRsTable[3] == 0 then
				nFinadlData = nFinadlData..nNoGem.."\n"
			end
		else
			local nFinalAdd = nLPGemMsg[nGemType_3][3]
			for i = 1,tonumber(nGemData_3)-1 do
				nFinalAdd = nFinalAdd + nLPGemMsg[nGemType_3][4]
			end
			nFinadlData = nFinadlData..nLPGemMsg[nGemType_3][1].."("..tonumber(nGemData_3).."C¤p)"..nLPGemMsg[nGemType_3][2]..nFinalAdd.."\n"
			nDefRsTable[3] = nFinalAdd
			nLP_LS_Num = nLP_LS_Num + 1
		end
		--
		if nGemType_4 == "0" then
			if nDefRsTable[4] == -2 then
				nFinadlData = nFinadlData..nNoJiHuo_Gem[3].."\n"
			elseif nDefRsTable[4] == 0 then
				nFinadlData = nFinadlData..nNoGem.."\n"
			end
		else
			local nFinalAdd = nLPGemMsg[nGemType_4][3]
			for i = 1,tonumber(nGemData_4)-1 do
				nFinalAdd = nFinalAdd + nLPGemMsg[nGemType_4][4]
			end
			nFinadlData = nFinadlData..nLPGemMsg[nGemType_4][1].."("..tonumber(nGemData_4).."C¤p)"..nLPGemMsg[nGemType_4][2]..nFinalAdd.."\n"
			nDefRsTable[4] = nFinalAdd
			nLP_LS_Num = nLP_LS_Num + 1
		end
		--
		--mï¿½ rï¿½ng thuï¿½c tï¿½nh biï¿½u hiï¿½n
		local nExAttrType,nExAttrData = {},{}
		local nExAttrNum = 0
		for i = 1,3 do
			nExAttrType[i] = string.sub(nExAttr, (i*2) - 1,(i*2) - 1);
			if nExAttrType[i] ~= "0" then
				nExAttrNum = nExAttrNum + 1
			end
			nExAttrData[i] = tonumber(string.sub(nExAttr, i*2,i*2));
		end
		nFinadlData = nFinadlData.."#ccc33ccm· rµng thuµc tính  ("..nExAttrNum.."/3)".."\n"
		for i = 2,4 do --?????????? nLP_LS_Num
			if nDefRsTable[i] > 0 then
				if nExAttrType[i - 1] ~= "0" then
					if nLP_LS_Num >= i then
						if nExAttrType[i - 1] == "J" or nExAttrType[i - 1] == "K" then
							nFinadlData = nFinadlData..nLPExAttr[nExAttrType[i - 1]][10].." +"..nLPExAttr[nExAttrType[i - 1]][tonumber(nExAttrData[i - 1])].."%%".."\n"
						else
							nFinadlData = nFinadlData..nLPExAttr[nExAttrType[i - 1]][10].." +"..nLPExAttr[nExAttrType[i - 1]][tonumber(nExAttrData[i - 1])].."\n"
						end
					else
						nFinadlData = nFinadlData..nExAttr_NoAct[i - 1].."\n"
					end
				else
					nFinadlData = nFinadlData..nExAttr_NoAct[i - 1].."\n"
				end
			elseif nDefRsTable[i] == 0 then --?????
				nFinadlData = nFinadlData..nExAttr_NoAct[i - 1].."\n"
			elseif nDefRsTable[i] == -2 then --?????
				nFinadlData = nFinadlData..nExAttr_Null[i - 1].."\n"
			end
		end
		--Linh Bï¿½i kï¿½ nï¿½ng biï¿½u hiï¿½n
		if nGrade >= 5 then
			nFinadlData = nFinadlData.."#{BHZB_140521_157}".."\n"
			if nSkill ~= "0" then
				local _,_,_, nBuffBaseString = Lua_GetRlBuffFromTable_Super(nSkill,nStarNum)
				nFinadlData = nFinadlData.."#c009933"..nBuffBaseString
			end
		else
			nFinadlData = nFinadlData.."#{BHZB_140521_157}".."\n".."#{BHZB_140521_161}"
		end
	else
		--cam chï¿½u trï¿½ng thï¿½i, khï¿½ng cï¿½ sï¿½ liï¿½u
		nFinadlData = nNoGem.."\n"
		for i = 1,3 do
			nFinadlData = nFinadlData..nNoJiHuo_Gem[i].."\n"
		end
		nFinadlData = nFinadlData.."#ccc33ccm· rµng thuµc tính  (0/3)".."\n"
		for i = 1,3 do
			nFinadlData = nFinadlData..nExAttr_Null[i].."\n"
		end
		nStarNum = 1
		nFinadlData = nFinadlData.."#{BHZB_140521_157}".."\n".."#{BHZB_140521_161}"
	end
	return nFinadlData,nStarNum
end
function Lua_GetHXYShowInBags(szAuthor,nHXYId)
	local nFinalData,nGrowLevel = "",0;
	local nHaveExMag = 0;
	if szAuthor ~= nil then
		local Pos1,Pos2 = string.find(szAuthor,"&XY")
		if Pos1 ~= nil and Pos2 ~= nil then
			nHaveExMag = 1;
		end
	end
	local nExAttrData = {18199,281,1775,592,166,31,51}
	local nExAttrType = {"#{equip_attr_maxhp} +%d","","#{equip_attr_hit} +%d","#{equip_attr_miss} +%d","#{equip_attr_con} +%d","#{equip_attr_all} +%d","#{equip_attr_all} +%d"}
	local nExAttrType_2 = {"#{equip_attr_attack_poison} +%d","#{equip_attr_attack_light} +%d","#{equip_attr_attack_fire} +%d","#{equip_attr_attack_cold} +%d"}
	local nExAttrType_3 = {"#{equip_attr_resistother_poison} +%d","#{equip_attr_resistother_light} +%d","#{equip_attr_resistother_fire} +%d","#{equip_attr_resistother_cold} +%d"}
	local nHXYType = Lua_GetBagItemHxyType(nHXYId);
	--Khï¿½ng biï¿½u hiï¿½n
		
	nFinalData = "#{HXYSJ_141031_23}\n"
	local nActiveLevel = {10,25,40,55,70,85,100}
	local nExEffect = ""
	if nHaveExMag == 0 then
		nGrowLevel = 1;
		--thø ¤n hi®u quä
		nExEffect = "#ccc33cchào hi®p thø ¤n hi®u quä  (0/7) \n"
		for i = 1,7 do
			nExEffect = nExEffect..string.format("#c605C4F(chßa kích hoÕt) hào hi®p ¤n ðÕt%dc¤p sau khä kích hoÕt",nActiveLevel[i]).."\n"
		end
	else
	
		local Pos1,Pos2,nLevel,nEffect_1,nEffect_2,nEffect_3,nEffect_4,nEffect_5,nEffect_6,nEffect_7 = string.find(szAuthor,"&XY(%w%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)")
		if Pos1 ~= nil and Pos2 ~= nil then
			nGrowLevel = tonumber(nLevel)
			local nActiveNum = 0;
			for i = 1,7 do
				if nGrowLevel >= nActiveLevel[i] then
					nActiveNum = i;
				end
			end
			nExEffect = string.format("#ccc33cchào hi®p thø ¤n hi®u quä  (%d/7) \n",nActiveNum)
			local nEffectName = {"#GS· ch¸u tän công th¶i gian giäm b¾t%sgiây","#GS· thø phong ¤n th¶i gian giäm b¾t%sgiây","#GS· ch¸u Vi Kh¯n th¶i gian giäm b¾t%sgiây","#GS· ch¸u Th¤t Minh th¶i gian giäm b¾t%sgiây","#GS· ch¸u Tê Li®t th¶i gian giäm b¾t%sgiây","#GS· thø phong huy®t th¶i gian giäm b¾t%sgiây","#GS· ch¸u mê man th¶i gian giäm b¾t%sgiây"}
			local nEffectTime = {nEffect_1,nEffect_2,nEffect_3,nEffect_4,nEffect_5,nEffect_6,nEffect_7}
			for i = 1,7 do
				if tonumber(nEffectTime[i]) ~= 0 then
					nEffectTime[i] = string.format(nEffectName[i],HXY_EffectTime[tonumber(nEffectTime[i])])
				else
					nEffectTime[i] = string.format("#c605C4F(chßa kích hoÕt) hào hi®p ¤n ðÕt%dc¤p sau khä kích hoÕt",nActiveLevel[i])
				end
			end
			for i = 1,6 do
				nExEffect = nExEffect..nEffectTime[i].."\n";
			end
			nExEffect = nExEffect..nEffectTime[7]
		end
	end
	for i = 1,table.getn(nExAttrData) do
		if i == 2 then
			nFinalData = nFinalData..string.format(nExAttrType_2[nHXYType],math.ceil(nExAttrData[i] * (nGrowLevel/100))).."\n"
		elseif i == 7 then
			nFinalData = nFinalData..string.format(nExAttrType_3[nHXYType],math.ceil(nExAttrData[i] * (nGrowLevel/100))).."\n"
		else
			nFinalData = nFinalData..string.format(nExAttrType[i],math.ceil(nExAttrData[i] * (nGrowLevel/100))).."\n"
		end
	end
	return nFinalData..nExEffect,nGrowLevel
end

function Lua_GetHXYExAttrInfo(nHXYType,nGrowLevel,nIndex)
	local nExAttrData = {18199,281,1775,592,166,31,51}
	local nExAttrType = {"#{equip_attr_maxhp} +%d","","#{equip_attr_hit} +%d","#{equip_attr_miss} +%d","#{equip_attr_con} +%d","#{equip_attr_all} +%d","#{equip_attr_all} +%d"}
	local nExAttrType_2 = {"#{equip_attr_attack_poison} +%d","#{equip_attr_attack_light} +%d","#{equip_attr_attack_fire} +%d","#{equip_attr_attack_cold} +%d"}
	local nExAttrType_3 = {"#{equip_attr_resistother_poison} +%d","#{equip_attr_resistother_light} +%d","#{equip_attr_resistother_fire} +%d","#{equip_attr_resistother_cold} +%d"}
	local nFinalData = ""
	if nIndex == 2 then
		nFinalData = string.format(nExAttrType_2[nHXYType],math.ceil(nExAttrData[nIndex] * (nGrowLevel/100)))..""
	elseif nIndex == 7 then
		nFinalData = string.format(nExAttrType_3[nHXYType],math.ceil(nExAttrData[nIndex] * (nGrowLevel/100)))..""
	else
		nFinalData = string.format(nExAttrType[nIndex],math.ceil(nExAttrData[nIndex] * (nGrowLevel/100)))..""
	end
	return nFinalData
end

function Split(szFullString, szSeparator)
    local nFindStartIndex = 1
    local nSplitIndex = 1
    local nSplitArray = {}
    while true do
        local nFindLastIndex = string.find(szFullString, szSeparator, nFindStartIndex)
		if not nFindLastIndex then
			nSplitArray[nSplitIndex] = string.sub(szFullString, nFindStartIndex, string.len(szFullString))
			break
		end
		nSplitArray[nSplitIndex] = string.sub(szFullString, nFindStartIndex, nFindLastIndex - 1)
		nFindStartIndex = nFindLastIndex + string.len(szSeparator)
        nSplitIndex = nSplitIndex + 1
    end
    return nSplitArray
end

function SuperTooltip_OnHide()
	g_left = 0;
	g_top  = 0;
	g_right = 0;
	g_bottom = 0;
	g_mCmpWndCount = 0;
	-- SuperTooltips:CloseCmpWindowMain()
	-- SuperTooltips:CloseCmpWindowSub()
end
-------------------------------------------------------------------------------------------------------------------------------
--
-- thanh Khï¿½ng biï¿½u hiï¿½n vï¿½n bï¿½n
--
function SuperTooltip_ClearText()
		SuperTooltip_StaticPart_Title1:Hide()
        SuperTooltip_StaticPart_Title2:Hide()
		SuperTooltip_StaticPart_QL1:Hide()
		SuperTooltip_StaticPart_QL2:Hide()
		SuperTooltip_StaticPart_Animate:Hide()
		SuperTooltip_Notice:Hide()
		SuperTooltip_StaticPart_Title:SetText("");
		SuperTooltip_StaticPart_Item1:SetText("");
		SuperTooltip_StaticPart_Item2:SetText("");
		SuperTooltip_StaticPart_Item3:SetText("");
		SuperTooltip_StaticPart_Item4:SetText("");
		SuperTooltip_StaticPart_Item6:SetText("");

		SuperTooltip_Protect_Text:SetText("");
		SuperTooltip_StaticPart_DW:SetImage("")
		SuperTooltip_StaticPart_DW:Hide()
		SuperTooltip_StaticPart_DW1:SetImage("")
		SuperTooltip_StaticPart_DW1:Hide()
		g_FitTitle:Hide()	--	???
		g_FitTxt:Hide()		--	???
		g_Fit9Title:Hide()	--	???
		g_Fit9Txt:Hide()		--	???
		
		local starNum=9
		for i=1,starNum do
			g_Stars[i]:Hide();
		end;
		SuperTooltip_StaticPart_Gem1:SetImage("");
		SuperTooltip_StaticPart_Gem2:SetImage("");
		SuperTooltip_StaticPart_Gem3:SetImage("");
		SuperTooltip_StaticPart_Gem4:SetImage("");
		SuperTooltip_StaticPart_Gem1:Hide();
		SuperTooltip_StaticPart_Gem2:Hide()
		SuperTooltip_StaticPart_Gem3:Hide()
		SuperTooltip_StaticPart_Gem4:Hide()
		SuperTooltip_Explain:SetText("");
		SuperTooltip_Property:SetText("");
		SuperTooltip_Manufacturer:SetText("");
		SuperTooltip_StaticPart_Icon_Protected:Hide();
end

function SetupMoneyPart(type,nPrice)
	local StaticPart_GB_Ctl;
	local StaticPart_Money_Ctl;
		--sï¿½ dï¿½ng cï¿½i gï¿½ lï¿½m tiï¿½n
	local nUnit =  SuperTooltips:GetMoney1Type();
	if(type==1)then
		StaticPart_GB_Ctl = SuperTooltip_StaticPart_GB;
		local isShowJiaoZi = SuperTooltips:GetIsShowJiaoZi();
		if ( CU_MONEYJZ == nUnit ) then
			isShowJiaoZi = 1;
		end
		if (isShowJiaoZi == 1) then
			SuperTooltip_StaticPart_Money:Hide();
			StaticPart_Money_Ctl = SuperTooltip_StaticPart_Money_JiaoZi;
		else
			SuperTooltip_StaticPart_Money_JiaoZi:Hide()
			StaticPart_Money_Ctl = SuperTooltip_StaticPart_Money;
		end
	else
		StaticPart_GB_Ctl = SuperTooltip_StaticPart_GB_2;
		StaticPart_Money_Ctl = SuperTooltip_StaticPart_Money_2;
	end

	if(nUnit==nil)then
		nUnit = CU_MONEY;
	end;
	if(CU_MONEY	== nUnit or CU_TICKET == nUnit or CU_MONEYJZ == nUnit)       then      --?????, ??
			StaticPart_GB_Ctl:Hide()
			StaticPart_Money_Ctl:Show();
			StaticPart_Money_Ctl:SetProperty("MoneyNumber", tostring(nPrice));

	elseif(CU_GOODBAD == nUnit) then			--???
			
			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("Thi®n ác giá tr¸:" .. tostring(nPrice) .. " Ði¬m")


	elseif(CU_MORALPOINT == nUnit)  then	--???

			StaticPart_GB_Ctl:Show()
			SuperTooltip_StaticPart_Money:Hide();
			StaticPart_GB_Ctl:SetText("Sß ðÑc ði¬m:" .. tostring(nPrice) .. " Ði¬m")

	elseif(CU_BIND_YUANBAO == nUnit) then	--????

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("#{YBFQ_XML_1}" .. tostring(nPrice))
			
	elseif(CU_GIFTTOKEN == nUnit) then	--??

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("#{YBFQ_XML_1}" .. tostring(nPrice))

	elseif(CU_YUANBAO == nUnit) then	--??

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("Nguyên bäo:" .. tostring(nPrice))

	elseif(CU_ZENGDIAN == nUnit) then	--??

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			if g_YuanShopnIndex == 0 then
				StaticPart_GB_Ctl:SetText("T£ng ði¬m:" .. tostring(nPrice))
			elseif g_YuanShopnIndex == 1 then
				StaticPart_GB_Ctl:SetText("#{YBFQ_XML_1}" .. tostring(nPrice))
			elseif g_YuanShopnIndex == 2 then
				StaticPart_GB_Ctl:SetText("#{LJSD_120508_38}" .. tostring(nPrice))
			end

	elseif(CU_MENPAI_POINT == nUnit) then	--?????

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("Môn phái c¯ng hiªn ðµ:" .. tostring(nPrice))
	elseif(CU_LIJIN == nUnit) then	--??

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("#{LJSD_120508_38}" .. tostring(nPrice))
	end	
	
end;
function GetXiuLianMiJiInfoEx(nIndex,DataType)
	local nLowXinFaLevel = 150
	for i = 1,6 do
		local theAction = EnumAction(i-1, "xinfa");
		if Player:GetData("MENPAI") ~= 9 then --????
			local nXinfaId = LifeAbility : GetLifeAbility_Number(theAction:GetID());
			local nXinfa_level = Player:GetXinfaInfo(nXinfaId,"level");
			if nXinfa_level ~= nil and nLowXinFaLevel > nXinfa_level then
				nLowXinFaLevel = nXinfa_level
			end
		else
			nLowXinFaLevel = 0
		end
	end
	local nMijiAdd = DataPool:GetXiuLianMiJiInfo(nIndex,3)
	local FinalImpact = nMijiAdd * (Player:GetData("LEVEL")/100) * (nLowXinFaLevel/100)
	return tonumber(string.format("%.1f", FinalImpact))
end
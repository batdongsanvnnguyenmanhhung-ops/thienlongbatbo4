
local g_NewBangHui_Xuanzhan_Frame_UnifiedPosition

local g_CtrlNewBanHui = {}
--k¸ch bän g¯c toàn cøc lßþng biªn ð±i, dùng ð¬ ðánh d¤u trß¾c m£t ngß¶i ch½i hay không lña ch÷n khoa phøc bang hµi tin tÑc
local g_IsAcrossServer = 0 ;
--phøc vø khí bang hµi li®t bi¬u bi¬u hi®n tß½ng quan toàn cøc lßþng biªn ð±i ð¸nh nghîa
local g_GuildNumPerPage = 5;
--bän phøc bang hµi li®t bi¬u bi¬u hi®n tß½ng quan toàn cøc lßþng biªn ð±i ð¸nh nghîa
local g_GuildCurPageIndex = 0;
local g_GuildTotalPageNum = 0;
--khoa phøc bang hµi li®t bi¬u bi¬u hi®n tß½ng quan toàn cøc lßþng biªn ð±i ð¸nh nghîa
local g_GuildCurPageIndex_KServer = 0;
local g_GuildTotalPageNum_KServer = 0;

--khoa phøc tuyên chiªn m£t biên trß¾c m£t lña ch÷n phøc vø khí ZoneWorldID(thØ lßþng biªn ð±i · ngß½i ch½i khoa phøc tuyên chiªn khi làm tham s¯ thuyên chuy¬n tß½ng Ñng C++tiªp l¶i)
local g_CurrentSelectedServer = 0;
local g_MatchTestBeginTime = 20141218			--???????????????,????????2014?12?18?0???
local g_MatchTestBeg_LM	= 20141128				-- ?????????

--===============================================
-- OnLoad()
--===============================================
function NewBangHui_Xuanzhan_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("NEW_BANGHUI_BHXZ_OPEN")
	this:RegisterEvent("GUILD_SHOW_GUILDBATTLE")
	this:RegisterEvent("GUILD_SHOW_ENEMYLIST");
	this:RegisterEvent("GUILD_UPDATE_ENEMYLIST");
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("GUILD_SHOW_MEMBERINFO")
	this:RegisterEvent("GUILD_SHOW_DETAILINFO")
	this:RegisterEvent("GUILD_LEAGUE_INFO")
	this:RegisterEvent("OPEN_BUILD_INTRODUCE")
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("SHOW_GUILDWAR_ANIMI")
	this:RegisterEvent("ZHANTUAN_LIST_DATA");
	this:RegisterEvent("OPENMYALLIANCE");
	this:RegisterEvent("OPEN_GUILD_GIFT")
	this:RegisterEvent("GUILD_BIDDING_SHOWLIST")
	--this:RegisterEvent("TCITYWARLIMIT_OPENCANDIDATE")
end

function NewBangHui_Xuanzhan_OnLoad()
	g_CtrlNewBanHui = {	xuanzhan_name=NewBangHui_Xuanzhan_Frame2_Lace1_Title1_Text,
									list=NewBangHui_Xuanzhan_BenfuMember_List1,
									banghuilist = NewBangHui_Xuanzhan_BenfuMember_List,
									KListText = NewBangHui_Xuanzhan_XuanFuYD,
									KComboList = NewBangHui_Xuanzhan_Xuanfu,
									xuanzhanid = NewBangHui_Xuanzhan_Id,

	};
	g_NewBangHui_Xuanzhan_Frame_UnifiedPosition = NewBangHui_Xuanzhan_Frame:GetProperty("UnifiedPosition");
end

--===============================================
-- OnEvent()
--===============================================
function NewBangHui_Xuanzhan_OnEvent( event )

	if event == "NEW_BANGHUI_BHXZ_OPEN" then
		NewBangHui_Xuanzhan_Bhxz:SetCheck(1)
		City:AskBattleList(0);
		City:AskBattleList(1);
		City:AskEnemyList(0);
		City:AskEnemyList(1);
		Guild:CloseKickGuildBox();

		NewBangHui_Xuanzhan_InitDlg()
		NewBangHui_Xuanzhan_SetTitle()
	elseif event == "GUILD_SHOW_GUILDBATTLE" then
		local nType = tonumber(arg0)
		if nType == 1 then
			NewBangHui_Xuanzhan_UpDate(nType)
		elseif nType == 0 then
			NewBangHui_Xuanzhan_UpDate(nType)
		end
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 20081010 ) then
		NewBangHui_Xuanzhan_SetDynamic_Pos()

			NewBangHui_Xuanzhan_Kuafu:Disable();
			if g_IsAcrossServer == 1 then
				g_IsAcrossServer=0;
			end


		NewBangHui_Xuanzhan_UpdateEnemylist()
		this:Show()

		-- -- Bá ngß¶i thiên hÕ ti¬u ði¬m ðö
		-- local bztxApplyNum = DataPool:TCWLGetAssistApplyNum()
		-- if (bztxApplyNum <= 0) then
		-- 	NewBangHui_Xuanzhan_BZTX_Tips:Hide()
		-- else
		-- 	local isChiefOrAss = Guild:IsChieforAss()
		-- 	if (isChiefOrAss ~= 1) then
		-- 		NewBangHui_Xuanzhan_BZTX_Tips:Hide()
		-- 	else
		-- 		NewBangHui_Xuanzhan_BZTX_Tips:Show()
		-- 	end
		-- end
	elseif event == "GUILD_UPDATE_ENEMYLIST" then
		if( this:IsVisible() ) then
			NewBangHui_Xuanzhan_UpdateEnemylist();
		end
	elseif event == "GUILD_SHOW_MEMBERINFO" then
		NewBangHui_Xuanzhan_Closed()
	elseif event == "GUILD_SHOW_DETAILINFO" then
		NewBangHui_Xuanzhan_Closed()
	elseif event == "GUILD_LEAGUE_INFO" then
		NewBangHui_Xuanzhan_Closed()
	elseif event == "OPEN_BUILD_INTRODUCE" then
		NewBangHui_Xuanzhan_Closed()
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		NewBangHui_Xuanzhan_Closed()
	elseif event == "ADJEST_UI_POS" then
		NewBangHui_Xuanzhan_Frame_On_ResetPos()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		NewBangHui_Xuanzhan_Frame_On_ResetPos()
	elseif ( event == "ZHANTUAN_LIST_DATA" ) then
		this:Hide();
	elseif (event == "SHOW_GUILDWAR_ANIMI" ) then
		local type = arg0;
		if (arg0 == "show") then
			NewBangHui_Xuanzhan_Bhxz:SetText("#g0071BF#{BHJM_140520_04}")
			NewBangHui_Xuanzhan_Bhxz:SetToolTip("Bang hµi cüa b¢ng hæu ðang bang chiªn");
		else
		    NewBangHui_Xuanzhan_Bhxz:SetText("#{BHJM_140520_04}");
			NewBangHui_Xuanzhan_Bhxz:SetToolTip("");
		end
	elseif (event == "OPENMYALLIANCE") then
		NewBangHui_Xuanzhan_Closed()
	elseif (event == "OPEN_GUILD_GIFT" ) then
		NewBangHui_Xuanzhan_Closed()
	elseif event == "GUILD_BIDDING_SHOWLIST" then
		NewBangHui_Xuanzhan_Closed()
	elseif event == "TCITYWARLIMIT_OPENCANDIDATE" then
		NewBangHui_Xuanzhan_Closed()
	end
end

function NewBangHui_Xuanzhan_KVKLeague_Clicked()
	local alliancemark = 0;
end

function NewBangHui_Xuanzhan_UpdateEnemylist()
	NewBangHui_Xuanzhan_Id:SetText("");
	if g_IsAcrossServer==0 then
		NewBangHui_Xuanzhan_RefreshInterface_LocalServer();
	else
		NewBangHui_Xuanzhan_RefreshInterface_KServer();
	end
end

function NewBangHui_Xuanzhan_BenfuMember_Button( Index )
		local nCount 	 = g_CtrlNewBanHui.list:GetItemCount();
		if nCount <= Index then
			return
		end
		local nGuildID = 0;
		if g_IsAcrossServer==0 then
			nGuildID  = g_CtrlNewBanHui.list:GetItemText(Index, 0 );
		else
			nGuildID  = NewBangHui_Xuanzhan_Xuanfu:GetItemText(Index, 0 );
		end
		--local nGulidid = City:EnumCityEnemy(0,0,"guildid");
		--PushDebugMessage(nGuildID)
		nGuildID = nGuildID + 0 ;
		City:AskBattleRankListByGuild(nGuildID);
end


function NewBangHui_Xuanzhan_RefreshInterface_LocalServer()
	--thiªt trí hai cái cái nút bi¬u hi®n hi®u quä, hai cái chï có mµt là ¤n hÕ hi®u quä
	NewBangHui_Xuanzhan_Kuafu:SetProperty("Selected","False");
	NewBangHui_Xuanzhan_Benfu:SetProperty("Selected","True");

	g_CtrlNewBanHui.xuanzhan_name:SetText("#{BHJM_140520_110}");
	g_CtrlNewBanHui.list:RemoveAllItem();

	NewBangHui_Xuanzhan_Help2:Show()
	NewBangHui_Xuanzhan_Initiator:SetToolTip("#{BHJM_140520_182}")

	local nNum = City:GetEnemyNum(0);
	local ListIndex = nNum;
	local ButtonIndex;
	for i = 0, nNum-1 do
		local nGulidid = City:EnumCityEnemy(0,i,"guildid");
		local szGuildName = City:EnumCityEnemy(0,i,"name");
		local szLeftTime = City:EnumCityEnemy(0,i,"lefttime");

		--· bang hµi IDphía trß¾c c¥n thêm hai cái Không cách, nhß v§y tØ m£t biên hµi ð©p mµt ít
		g_CtrlNewBanHui.list:AddNewItem("  "..nGulidid, 0, i);
		g_CtrlNewBanHui.list:AddNewItem(szGuildName, 1, i);
		g_CtrlNewBanHui.list:AddNewItem("Tuyên chiªn", 2, i);
		g_CtrlNewBanHui.list:AddNewItem(szLeftTime, 3, i);

		ButtonIndex = i+1;


	end

	nNum = City:GetEnemyNum(1);
	for j=0 , nNum-1 do
		local nGulidid = City:EnumCityEnemy(1,j,"guildid");
		local szGuildName = City:EnumCityEnemy(1,j,"name");
		local szLeftTime = City:EnumCityEnemy(1,j,"lefttime");

		--· bang hµi IDphía trß¾c c¥n thêm hai cái Không cách, nhß v§y tØ m£t biên hµi ð©p mµt ít
		g_CtrlNewBanHui.list:AddNewItem("  "..nGulidid, 0, ListIndex+j);
		g_CtrlNewBanHui.list:AddNewItem(szGuildName, 1, ListIndex+j);
		g_CtrlNewBanHui.list:AddNewItem("ºng chiªn", 2, ListIndex+j);
		g_CtrlNewBanHui.list:AddNewItem(szLeftTime, 3, ListIndex+j);
		ButtonIndex = j+1;

	end

	g_CtrlNewBanHui.banghuilist:RemoveAllItem();

	local TotalGuildNum = Guild:GetGuildNum();

	local PageStart = g_GuildCurPageIndex * g_GuildNumPerPage;
	local PageEnd
	if	( PageStart + g_GuildNumPerPage - 1 ) < ( TotalGuildNum - 1 ) then
		PageEnd = PageStart + g_GuildNumPerPage - 1;
	else
		PageEnd = TotalGuildNum - 1;
	end

	for i = PageStart, PageEnd do
		local GuildName 		= Guild:GetGuildInfo(i, "Name");
		local GuildId			= Guild:GetGuildInfo(i, "ID");
		local GuildChiefName 	= Guild:GetGuildInfo(i, "ChiefName");
		local GuildCityName 	= Guild:GetGuildInfo(i, "CityName");

		--· bang hµi IDphía trß¾c c¥n thêm hai cái Không cách, nhß v§y tØ m£t biên hµi ð©p mµt ít
		g_CtrlNewBanHui.banghuilist:AddNewItem("  "..GuildId, 0, i - PageStart);
		g_CtrlNewBanHui.banghuilist:AddNewItem(GuildName, 1, i - PageStart);
		g_CtrlNewBanHui.banghuilist:AddNewItem(GuildChiefName, 2, i - PageStart);
	end

	g_GuildTotalPageNum = math.floor((TotalGuildNum-1)/g_GuildNumPerPage) + 1;

	--phòng ng×a xu¤t hi®n không có bang hµi th¶i ði¬m, trang m£t chï th¸"1/0" ðích tình hu¯ng
	--theo lý thuyªt bän phøc s¨ không xu¤t hi®n này tình hu¯ng, b·i vì ngß¶i ch½i không có bang hµi trong l¶i nói ðánh không ra nên m£t biên
	if g_GuildTotalPageNum == 0 then
		g_GuildTotalPageNum = 1;
	end

	NewBangHui_Xuanzhan_CurrentlyPage:SetText((g_GuildCurPageIndex+1).."/"..g_GuildTotalPageNum);


	if g_GuildCurPageIndex <= 0 then
		NewBangHui_Xuanzhan_UpPage:Disable();
	else
		NewBangHui_Xuanzhan_UpPage:Enable();
	end

	if g_GuildCurPageIndex >= g_GuildTotalPageNum-1 then
		NewBangHui_Xuanzhan_DownPage:Disable();
	else
		NewBangHui_Xuanzhan_DownPage:Enable();
	end

	g_CtrlNewBanHui.KListText:Hide()
	g_CtrlNewBanHui.KComboList:Hide()

end

function NewBangHui_Xuanzhan_UpDate(nType)
	if nType == 0 then
		NewBangHui_Xuanzhan_Zhengtao_List:RemoveAllItem();
		local nNum = City:GetBattleNum(nType)

		for i = 0 , nNum - 1 do
			local nGulidid 		= City:EnumBattleGuild(nType,i,"guildid");
			local szGuildName = City:EnumBattleGuild(nType,i,"name");
			local szLeftTime 	= City:EnumBattleGuild(nType,i,"lefttime");
			NewBangHui_Xuanzhan_Zhengtao_List:AddNewItem(nGulidid, 0, i);
			NewBangHui_Xuanzhan_Zhengtao_List:AddNewItem(szGuildName, 1, i);
			NewBangHui_Xuanzhan_Zhengtao_List:AddNewItem(szLeftTime, 2, i);
		end

	elseif nType == 1 then
		NewBangHui_Xuanzhan_ZhengtaoYingzhan_List:RemoveAllItem();
		local nNum = City:GetBattleNum(nType)

		for i = 0 , nNum - 1 do
			local nGulidid 		= City:EnumBattleGuild(nType,i,"guildid");
			local szGuildName = City:EnumBattleGuild(nType,i,"name");
			local szLeftTime 	= City:EnumBattleGuild(nType,i,"lefttime");
			NewBangHui_Xuanzhan_ZhengtaoYingzhan_List:AddNewItem(nGulidid, 0, i);
			NewBangHui_Xuanzhan_ZhengtaoYingzhan_List:AddNewItem(szGuildName, 1, i);
			NewBangHui_Xuanzhan_ZhengtaoYingzhan_List:AddNewItem(szLeftTime, 2, i);
		end

	end
end

function NewBangHui_Xuanzhan_Zhengtao_Click()

	local guid = NewBangHui_Xuanzhan_Zhengtao_Id:GetText();
	if(tonumber(guid)==nil)then
		PushDebugMessage("Bang hµi idkhông th¬ Vi Không!");
		return;
	end
	City:SendAddGuildBattleMsg(tonumber(guid));
end

function NewBangHui_Xuanzhan_InitDlg()
	-- NewBangHui_Xuanzhan_Id:SetProperty("DefaultEditBox", "True");
	g_CtrlNewBanHui.xuanzhanid:SetText("");
end

function NewBangHui_Xuanzhan_Member_List_On_SelectionChanged()
	--thu hoÕch trß¾c m£t lña ch÷n ch÷n hÕng Index
	local selectedIndex = NewBangHui_Xuanzhan_BenfuMember_List:GetSelectItem()
	--sai l¥m xØ lý
	if selectedIndex < 0 then
		return
	end

	local guildIndex 	= 0
	local guildID		= 0
	if g_IsAcrossServer == 0 then		--????????????
		guildIndex 	=	g_GuildCurPageIndex * g_GuildNumPerPage + selectedIndex;
		guildID    	=	Guild:GetGuildInfo(guildIndex, "ID");
	else								--????????????
		guildIndex	=	g_GuildCurPageIndex_KServer * g_GuildNumPerPage + selectedIndex;
		guildID		= 	City:GetGuildInfoBigWorld(g_CurrentSelectedServer, guildIndex, "GuildID");
	end
	g_CtrlNewBanHui.xuanzhanid:SetText(guildID);
end

function NewBangHui_Xuanzhan_Closed()
	g_CurrentSelectedServer = 0
	this:Hide()
end

function NewBangHui_Xuanzhan_XuanzhanBtn_Click()
	local guid = NewBangHui_Xuanzhan_Id:GetText();
	if(tonumber(guid)==nil)then
		PushDebugMessage("Bang hµi idkhông th¬ Vi Không!");
		return;
	end

	if g_IsAcrossServer==0 then
		--City:SendAddEnemyMsg(tonumber(guid));
		City:OpenAddEnemyDlg("BenFu",tonumber(guid));
	else
		--thuyên chuy¬n hµ khách ðoan C++tiªp l¶i, tiªn hành khoa phøc tuyên chiªn
		--City:AddKServerEnemyList(g_CurrentSelectedServer, tonumber(guid));
		City:OpenAddEnemyDlg("KuaFu",tonumber(guid),g_CurrentSelectedServer);
	end
end

function NewBangHui_Xuanzhan_Hygl_Clicked()
    Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Xuanzhan_Frame:GetProperty("UnifiedPosition"), 1);
    Guild:ToggleGuildDetailInfo()
end

function NewBangHui_Xuanzhan_Bhxx_Clicked()
    Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Xuanzhan_Frame:GetProperty("UnifiedPosition"), 1);
    Guild:AskGuildDetailInfo();
	Guild:CloseKickGuildBox();
end

function NewBangHui_Xuanzhan_Bhxz_Clicked()

end

function NewBangHui_Xuanzhan_Tmxx_Clicked()
	--· Kphøc chï có phøc vø khí ph¯i trí giæ lÕi nguyên phøc"bang hµi ð°ng minh"tin tÑc th¶i ði¬m, m¾i hß·ng Ñng tß½ng Ñng cái nút sñ ki®n
	if KVKInterface:IsInKVKServer() == 1 and KVKInterface:IsEnableGuildLeagueInKServer() <= 0 then
		PushDebugMessage("#{KVKBH_140124_66}")
		return;
	end
    local id=Player:GetData("GUILDLEAGUE")
	if id == nil or id < 0 then
        PushDebugMessage( "#{KVKSL_110628_305}" )
        return
	end
    Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Xuanzhan_Frame:GetProperty("UnifiedPosition"), 1);
    GuildLeague:ShowInfoWindow()
end

function NewBangHui_Xuanzhan_JZWJS_Clicked()
    Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Xuanzhan_Frame:GetProperty("UnifiedPosition"), 1);
    Guild:ShowCityBuildIntroduce()
end

function NewBangHui_Xuanzhan_DownPage_Click()
	--nªu là · bän phøc bang hµi ð¯i Ñng Ðích"tiªp theo trang cái nút"
	if g_IsAcrossServer == 0 then
		if g_GuildCurPageIndex >= g_GuildTotalPageNum - 1 then
			return
		else
			g_GuildCurPageIndex = g_GuildCurPageIndex + 1
			if g_GuildCurPageIndex >= g_GuildTotalPageNum - 1 then
				NewBangHui_Xuanzhan_DownPage:Disable()
			end
			if g_GuildCurPageIndex > 0 then
				NewBangHui_Xuanzhan_UpPage:Enable()
			end
		end
	else
		if g_GuildCurPageIndex_KServer >= g_GuildTotalPageNum_KServer - 1 then
			return
		else
			g_GuildCurPageIndex_KServer = g_GuildCurPageIndex_KServer + 1
			if g_GuildCurPageIndex_KServer >= g_GuildTotalPageNum_KServer - 1 then
				NewBangHui_Xuanzhan_DownPage:Disable()
			end
			if g_GuildCurPageIndex_KServer > 0 then
				NewBangHui_Xuanzhan_UpPage:Enable()
			end
		end
	end
	NewBangHui_Xuanzhan_UpdateEnemylist();
end

function NewBangHui_Xuanzhan_UpPage_Click()
	--nªu là · bän phøc bang hµi ð¯i Ñng Ðích"thßþng mµt t¶ cái nút"
	if g_IsAcrossServer == 0 then
		if g_GuildCurPageIndex <= 0 then
			return
		else
			g_GuildCurPageIndex = g_GuildCurPageIndex - 1
			if g_GuildCurPageIndex <= 0 then
				NewBangHui_Xuanzhan_UpPage:Disable();
			end
			if g_GuildCurPageIndex < g_GuildTotalPageNum - 1 then
				NewBangHui_Xuanzhan_DownPage:Enable();
			end
		end
	else
		if g_GuildCurPageIndex_KServer <= 0 then
			return
		else
			g_GuildCurPageIndex_KServer = g_GuildCurPageIndex_KServer - 1
			if	g_GuildCurPageIndex_KServer <=0 then
				NewBangHui_Xuanzhan_UpPage:Disable();
			end
			if g_GuildCurPageIndex_KServer < g_GuildTotalPageNum_KServer - 1 then
				NewBangHui_Xuanzhan_DownPage:Enable();
			end
		end
	end
	NewBangHui_Xuanzhan_UpdateEnemylist();
end

function NewBangHui_Xuanzhan_RefreshInterface_KServer()

	g_CtrlNewBanHui.KListText:Show()
	g_CtrlNewBanHui.KComboList:Show()

	g_CtrlNewBanHui.xuanzhan_name:SetText("#{BHJM_140520_101}");

	NewBangHui_Xuanzhan_Help2:Hide()
	NewBangHui_Xuanzhan_Initiator:SetToolTip("#{BHJM_180623_188}")
	--1. Thiªt trí cûng näy sinh cái m¾i m£t biên trung phøc vø khí lña ch÷n bµ ph§n
	--l¥n ð¥u tiên Tá Khai m£t biên, không có lña ch÷n c¥n xem xét phøc vø khí t±, t¡c cam ch¸u lña ch÷n ngß¶i thÑ nh¤t

	local WorldNum = City:GetKServerWorldNum();

	--nªu không có m£t khác phøc vø khí t± (ðß½ng nhiên, dña theo bình thß¶ng ån kh¾p khi không có khä nång xu¤t hi®n loÕi tình hu¯ng này Ðích), t¡c s¨ cä trang m£t loát Vi Không
	if WorldNum == 0 then
		NewBangHui_Xuanzhan_Xuanfu:Show()
		NewBangHui_Xuanzhan_Xuanfu:ResetList();
		NewBangHui_Xuanzhan_BenfuMember_List1:RemoveAllItem();
		NewBangHui_Xuanzhan_BenfuMember_List:RemoveAllItem();
		NewBangHui_Xuanzhan_CurrentlyPage:SetText("0/0");
		NewBangHui_Xuanzhan_UpPage:Disable();
		NewBangHui_Xuanzhan_DownPage:Disable();
		return
	end

	if g_CurrentSelectedServer == 0 then
		NewBangHui_Xuanzhan_Xuanfu:ResetList();
		for i= 0, WorldNum - 1 do
			local WorldName = City:GetKServerZoneWorldNameByIndex(i);
			NewBangHui_Xuanzhan_Xuanfu:AddTextItem(WorldName ,i + 1)
		end
		g_CurrentSelectedServer = City:GetKServerZoneWorldIdByIndex(0);
		NewBangHui_Xuanzhan_Xuanfu:SetCurrentSelect(0)
	end

	--2. Thiªt trí m£t biên trung bang hµi tuyên chiªn li®t bi¬u bµ ph§n
	NewBangHui_Xuanzhan_BenfuMember_List1:RemoveAllItem();

		--trß¾c tång thêm tuyên chiªn bang hµi
	local szGuildName = City:GetKServerEnemyInfo("xuanzhan", "GuildName");
	local szLeftTime  = City:GetKServerEnemyInfo("xuanzhan", "LeftTime");
	local szGuildID   = City:GetKServerEnemyInfo("xuanzhan", "GuildID");

	local Index = 0;
	if( szGuildID ~= -1 ) then
		--· bang hµi IDphía trß¾c c¥n thêm hai cái Không cách, nhß v§y tØ m£t biên hµi ð©p mµt ít
		NewBangHui_Xuanzhan_BenfuMember_List1:AddNewItem("  "..szGuildID, 0, Index);
		NewBangHui_Xuanzhan_BenfuMember_List1:AddNewItem(szGuildName, 1, Index);
		NewBangHui_Xuanzhan_BenfuMember_List1:AddNewItem("Tuyên chiªn", 2, Index);
		NewBangHui_Xuanzhan_BenfuMember_List1:AddNewItem(szLeftTime, 3, Index);
		Index = Index + 1;
	end
		--thêm næa thêm Ñng chiªn bang hµi
	szGuildName = City:GetKServerEnemyInfo("yingzhan", "GuildName");
	szLeftTime  = City:GetKServerEnemyInfo("yingzhan", "LeftTime");
	szGuildID   = City:GetKServerEnemyInfo("yingzhan", "GuildID");
	if( szGuildID ~= -1) then
		--· bang hµi IDphía trß¾c c¥n thêm hai cái Không cách, nhß v§y tØ m£t biên hµi ð©p mµt ít
		NewBangHui_Xuanzhan_BenfuMember_List1:AddNewItem("  "..szGuildID, 0, Index);
		NewBangHui_Xuanzhan_BenfuMember_List1:AddNewItem(szGuildName, 1, Index);
		NewBangHui_Xuanzhan_BenfuMember_List1:AddNewItem("ºng chiªn", 2, Index);
		NewBangHui_Xuanzhan_BenfuMember_List1:AddNewItem(szLeftTime, 3, Index);
	end
	--3. Tång thêm näy sinh cái m¾i bang hµi tin tÑc li®t bi¬u
	NewBangHui_Xuanzhan_BenfuMember_List:RemoveAllItem();
	local TotalGuildNum = City:GetGuildNumByZoneWorldId( g_CurrentSelectedServer );
	local PageStart = g_GuildCurPageIndex_KServer * g_GuildNumPerPage;
	local PageEnd
	if	( PageStart + g_GuildNumPerPage - 1 ) < ( TotalGuildNum - 1 ) then
		PageEnd = PageStart + g_GuildNumPerPage - 1;
	else
		PageEnd = TotalGuildNum - 1;
	end

	for i = PageStart, PageEnd do
		local GuildName 		= City:GetGuildInfoBigWorld(g_CurrentSelectedServer, i, "GuildName");
		local GuildId 			= City:GetGuildInfoBigWorld(g_CurrentSelectedServer, i, "GuildID");
		local GuildChiefName 	= City:GetGuildInfoBigWorld(g_CurrentSelectedServer, i, "ChiefName");
		--· bang hµi IDphía trß¾c c¥n thêm hai cái Không cách, nhß v§y tØ m£t biên hµi ð©p mµt ít
		NewBangHui_Xuanzhan_BenfuMember_List:AddNewItem("  "..GuildId, 0, i-PageStart);
		NewBangHui_Xuanzhan_BenfuMember_List:AddNewItem(GuildName, 1, i-PageStart);
		NewBangHui_Xuanzhan_BenfuMember_List:AddNewItem(GuildChiefName, 2, i-PageStart);
	end

	g_GuildTotalPageNum_KServer = math.floor((TotalGuildNum-1)/g_GuildNumPerPage) + 1;

		--phòng ng×a xu¤t hi®n không có bang hµi th¶i ði¬m, trang m£t chï th¸"1/0" ðích tình hu¯ng
	if g_GuildTotalPageNum_KServer == 0 then
		g_GuildTotalPageNum_KServer = 1;
	end

	NewBangHui_Xuanzhan_CurrentlyPage:SetText((g_GuildCurPageIndex_KServer+1).."/"..g_GuildTotalPageNum_KServer);

	if g_GuildCurPageIndex_KServer <= 0 then
		NewBangHui_Xuanzhan_UpPage:Disable();
	else
		NewBangHui_Xuanzhan_UpPage:Enable();
	end

	if g_GuildCurPageIndex_KServer >= g_GuildTotalPageNum_KServer-1 then
		NewBangHui_Xuanzhan_DownPage:Disable();
	else
		NewBangHui_Xuanzhan_DownPage:Enable();
	end

	--bi¬u hi®n phøc vø khí lña ch÷n kh±ng ki®n
	NewBangHui_Xuanzhan_Xuanfu:Show();
	--bi¬u hi®n phøc vø khí lña ch÷n kh±ng ki®n nêu lên ngæ
	NewBangHui_Xuanzhan_XuanFuYD:Show();

end

function NewBangHui_Xuanzhan_ZY_SelectionChanged()
end

function NewBangHui_Xuanzhan_Zhengtao_List_On_SelectionChanged()
end

function NewBangHui_Xuanzhan_Tiaozhan_ButtonClick()
	local nSelected = NewBangHui_Xuanzhan_ZhengtaoYingzhan_List:GetSelectItem();
	if(nSelected >= 0) then
		City:SelectGuildBattle(nSelected);
	end
end

function NewBangHui_Xuanzhan_KuafuBtn_Click()
	if DataPool:Lua_IsNewServerPlayer() == 1 or KaJi:LuaFnIsKaJiServer() == 1 then
		PushDebugMessage( "#{XFZQ_220120_02}" )
		return
	end

	if  Lua_GetAnonymousSceneInfo() == 1 then
		NewBangHui_Xuanzhan_Kuafu:SetProperty("Selected", "False");
		NewBangHui_Xuanzhan_Benfu:SetProperty("Selected", "True");
		PushDebugMessage( "#{YCXX_20220712_09}" )
		return
	end

	g_IsAcrossServer=1;
	g_GuildCurPageIndex_KServer = 0

	NewBangHui_Xuanzhan_UpdateEnemylist();
end

function NewBangHui_Xuanzhan_CurrentSelectedServer__Changed()
	--thu hoÕch ngß¶i ch½i lña ch÷n phøc vø khí t± hß¾ng dçn tra cÑu Index
	local _, nIndex = NewBangHui_Xuanzhan_Xuanfu:GetCurrentSelect()
	--cån cÑ thu hoÕch hß¾ng dçn tra cÑu, thiªt trí trß¾c m£t lña ch÷n phøc vø khí t± ID
	g_CurrentSelectedServer = City:GetKServerZoneWorldIdByIndex(nIndex-1);
	--mµt l¥n næa thiªt trí trß¾c m£t Kphøc bi¬u hi®n bang hµi trang m£t c¥m ð¥u trang
	g_GuildCurPageIndex_KServer = 0;
	--näy sinh cái m¾i trang m£t
	NewBangHui_Xuanzhan_UpdateEnemylist();
end

function NewBangHui_Xuanzhan_BenfuBtn_Click()
	g_IsAcrossServer=0;
	g_GuildCurPageIndex = 0;

	NewBangHui_Xuanzhan_UpdateEnemylist();
end

function NewBangHui_Xuanzhan_Frame_On_ResetPos()
	 NewBangHui_Xuanzhan_Frame:SetProperty("UnifiedPosition", g_NewBangHui_Xuanzhan_Frame_UnifiedPosition)
end

function NewBangHui_Xuanzhan_SetDynamic_Pos()
    local selfGuildClanUnionPos = Variable:GetVariable("SelfGuildClanUnionPos")
	if( selfGuildClanUnionPos ~= nil) then
	    NewBangHui_Xuanzhan_Frame:SetProperty("UnifiedPosition", selfGuildClanUnionPos )
	end
end

function NewBangHui_Xuanzhan_SetTitle()
	local title = "#gFF0FA0cüa ta bang hµi"
	NewBangHui_Xuanzhan_PageHeader:SetText(title)
end

--bang hµi league  by wangbin
function NewBangHui_Xuanzhan_BHLS_Clicked()
	local nCurTime = tonumber(DataPool:GetServerDayTime());
	local selfZoneWorldID = DataPool:GetSelfZoneWorldID();
	if selfZoneWorldID == 9031 or selfZoneWorldID == 9015 then
		if ( nCurTime < g_MatchTestBeg_LM ) then
			PushDebugMessage( "#{BHKF_140909_419}" );
			NewBangHui_Xuanzhan_Bhxz:SetCheck(1);
			Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Xuanzhan_Frame:GetProperty("UnifiedPosition"), 1);
			return
		end
	else
		if ( nCurTime < g_MatchTestBeginTime ) then
			PushDebugMessage( "#{BHKF_140909_419}" );
			NewBangHui_Xuanzhan_Bhxz:SetCheck(1);
			Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Xuanzhan_Frame:GetProperty("UnifiedPosition"), 1);
			return
		end
	end

	local nStatus = ZhanTuanInterface:GetZhanTuanInfo();
	if(0 == tonumber(nStatus)) then
		NewBangHui_Xuanzhan_Bhxz:SetCheck(1)
	end
    Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Xuanzhan_Frame:GetProperty("UnifiedPosition"), 1);
end

function NewBangHui_Xuanzhan_HB_OnClicked()
	Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Xuanzhan_Frame:GetProperty("UnifiedPosition"), 1)
	Guild:OpentGuildGiftUI()
end

function NewBangHui_Xuanzhan_CD_OnClicked()
	PushEvent("OPEN_XUANZHANCD_HELP")
end

--bán ð¤u giá
function NewBangHui_Xuanzhan_Auction_Clicked()
  --if KaJi:LuaFnIsKaJiServer() == 1 then
  --	PushDebugMessage("#{SCBHPM_20220815_143}")
--	return
 -- end
  if GetSceneID() ~= 850 then
	PushDebugMessage("#{SCBHPM_20220815_02}")
	return
  end

  if Player:GetLevel() < 85 then
	PushDebugMessage("#{SCBHPM_20220815_03}")
	return
  end

  if( -1 == Player:GetData("GUILD")) then
	PushDebugMessage("#{SCBHPM_20220815_04}")
	return
  end
  Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Xuanzhan_Frame:GetProperty("UnifiedPosition"), 1);
  Guild:AskGuildBiddingInfo(0, 1, -1)
end

function NewBangHui_Xuanzhan_BZTX_Clicked()
	-- if (Player:GetData("TCWLSvrOpenFlag") < 0) then
	-- 	NewBangHui_Xuanzhan_BZTX:SetCheck(0)
	-- 	NewBangHui_Xuanzhan_Bhxz:SetCheck(1)

	-- 	PushDebugMessage("#{GCQH_240429_161}")
	-- elseif (Player:GetData("TCWLSvrOpenFlag") == 0) then
	-- 	NewBangHui_Xuanzhan_BZTX:SetCheck(0)
	-- 	NewBangHui_Xuanzhan_Bhxz:SetCheck(1)

	-- 	PushDebugMessage("#{GCQH_240429_154}")
	-- else
	-- 	Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Xuanzhan_Frame:GetProperty("UnifiedPosition"), 1);
	-- 	Guild:TCWLOpenLCandidateUI()
	-- end
end -- end func NewBangHui_Xuanzhan_BZTX_Clicked()
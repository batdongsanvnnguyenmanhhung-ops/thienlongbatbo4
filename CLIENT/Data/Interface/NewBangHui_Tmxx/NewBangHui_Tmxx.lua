
local g_NewBangHui_Tmxx_Frame_UnifiedPosition = nil
local g_NewBH_Ctrl = {}
local g_MatchTestBeginTime = 20141218			--???????????????,????????2014?12?18?0???
local g_MatchTestBeg_LM	= 20141128				-- ?????????

-- thành Chiªn thay phiên (Bá ngß¶i thiên hÕ) trþ chiªn thao tác th¶i gian
local NewBangHui_Tmxx_AssistOpTime =
{
    [1] = {weekday = 5, begintime = 213000},
    [2] = {weekday = 6, endtime = 202000},
} -- end NewBangHui_Tmxx_AssistOpTim

--===============================================
-- OnLoad()
--===============================================
function NewBangHui_Tmxx_PreLoad()

	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("GUILD_LEAGUE_INFO")
	this:RegisterEvent("UPDATE_GUILD_LEAGUE_INFO")
    this:RegisterEvent("ACCELERATE_KEYSEND")
    this:RegisterEvent("SHOW_GUILDWAR_ANIMI");
	this:RegisterEvent("OPEN_GUILD_GIFT")


    this:RegisterEvent( "GUILD_SHOW_DETAILINFO" )
    this:RegisterEvent( "GUILD_SHOW_MEMBERINFO" )
	this:RegisterEvent("GUILD_SHOW_ENEMYLIST")
	this:RegisterEvent("OPEN_BUILD_INTRODUCE")
	--ngß¶i ch½i thiªt trß¶ng cänh
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	
	this:RegisterEvent("ZHANTUAN_LIST_DATA");
	this:RegisterEvent("OPENMYALLIANCE");
	this:RegisterEvent("GUILD_BIDDING_SHOWLIST")
	--this:RegisterEvent("TCITYWARLIMIT_OPENCANDIDATE")
end

function NewBangHui_Tmxx_OnLoad()
	g_NewBangHui_Tmxx_Frame_UnifiedPosition = NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition")
	g_NewBH_Ctrl = { name = NewBangHui_Tmxx_Frame2_TMMC_Lace_Text,
								learder = NewBangHui_Tmxx_Frame2_XRBZ_Lace_Text,
								ID = NewBangHui_Tmxx_Frame2_TMID_Lace_Text,
								MemberNum = NewBangHui_Tmxx_Frame2_TMRS_Lace_Text,
								Creator = NewBangHui_Tmxx_Frame2_TMCSR_Lace_Text,
								CreatorTime = NewBangHui_Tmxx_Frame2_CJSJ_Lace_Text,
								desc = NewBangHui_Tmxx_Desc,
								descedit = NewBangHui_Tmxx_Desc_Edit,
								list = NewBangHui_Tmxx_Member_List,
								changeButton = NewBangHui_Tmxx_ChangeDesc_Button,
								applylistButton = NewBangHui_Tmxx_ApplyList,
								quitButton = NewBangHui_Tmxx_Quit,
								OutButton = NewBangHui_Tmxx_Out,
	}
end

--===============================================
-- OnEvent()
--===============================================
function NewBangHui_Tmxx_OnEvent( event )

	if event == "UPDATE_GUILD_LEAGUE_INFO" then
		NewBangHui_Tmxx_SetDynamic_Pos()
		NewBangHui_Tmxx_Tmxx:SetCheck(1) 
		NewBangHui_Tmxx_SetTitle()
		this:Show()
		NewBangHui_Tmxx_DoUpdate()

		-- -- Bá ngß¶i thiên hÕ ti¬u ði¬m ðö
		-- local bztxApplyNum = DataPool:TCWLGetAssistApplyNum()
		-- local bztxIsInTime = NewBangHui_Tmxx_Check_BZTXAssistEnrollTime()
		-- if (bztxIsInTime > 0) then
		-- 	if (bztxApplyNum <= 0) then
		-- 		NewBangHui_Tmxx_BZTX_Tips:Hide()
		-- 	else
		-- 		local isChiefOrAss = Guild:IsChieforAss()
		-- 		if (isChiefOrAss ~= 1) then
		-- 			NewBangHui_Tmxx_BZTX_Tips:Hide()
		-- 		else
		-- 			NewBangHui_Tmxx_BZTX_Tips:Show()
		-- 		end
		-- 	end
		-- else
		-- 	NewBangHui_Tmxx_BZTX_Tips:Hide()
		-- end
	elseif event == "GUILD_LEAGUE_INFO" or
	(event == "UI_COMMAND" and tonumber(arg0)==1208) then
		NewBangHui_Tmxx_SetTitle()
		NewBangHui_Tmxx_Desc_Edit:Disable()
		g_NewBH_Ctrl.applylistButton:Disable()
		g_NewBH_Ctrl.quitButton:Disable()
		g_NewBH_Ctrl.changeButton:Disable()
		g_NewBH_Ctrl.OutButton:Disable()
		NewBangHui_Tmxx_SetDynamic_Pos()
		NewBangHui_Tmxx_DoReset()
		this:Show()
		GuildLeague:RequestInfo()

		-- -- Bá ngß¶i thiên hÕ ti¬u ði¬m ðö
		-- local bztxApplyNum = DataPool:TCWLGetAssistApplyNum()
		-- local bztxIsInTime = NewBangHui_Tmxx_Check_BZTXAssistEnrollTime()
		-- if (bztxIsInTime > 0) then
		-- 	if (bztxApplyNum <= 0) then
		-- 		NewBangHui_Tmxx_BZTX_Tips:Hide()
		-- 	else
		-- 		local isChiefOrAss = Guild:IsChieforAss()
		-- 		if (isChiefOrAss ~= 1) then
		-- 			NewBangHui_Tmxx_BZTX_Tips:Hide()
		-- 		else
		-- 			NewBangHui_Tmxx_BZTX_Tips:Show()
		-- 		end
		-- 	end
		-- else
		-- 	NewBangHui_Tmxx_BZTX_Tips:Hide()
		-- end
	elseif event == "GUILD_SHOW_ENEMYLIST" then
		NewBangHui_Tmxx_Closed()
	elseif event == "GUILD_SHOW_MEMBERINFO" then
		NewBangHui_Tmxx_Closed()
	elseif event == "GUILD_SHOW_DETAILINFO" then
		NewBangHui_Tmxx_Closed()
	elseif event == "OPEN_BUILD_INTRODUCE" then
		NewBangHui_Tmxx_Closed()
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		NewBangHui_Tmxx_Closed()
	elseif ( event == "ZHANTUAN_LIST_DATA" ) then
		NewBangHui_Tmxx_Closed()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		NewBangHui_Tmxx_Frame_On_ResetPos()
	elseif event == "ADJEST_UI_POS" then
		NewBangHui_Tmxx_Frame_On_ResetPos()
	elseif (event == "SHOW_GUILDWAR_ANIMI" ) then
		local type = arg0;
		if (arg0 == "show") then
			NewBangHui_Tmxx_Bhxz:SetText("#g0071BF#{BHJM_140520_04}")
			NewBangHui_Tmxx_Bhxz:SetToolTip("Bang hµi cüa b¢ng hæu ðang bang chiªn");
		else
		    NewBangHui_Tmxx_Bhxz:SetText("#{BHJM_140520_04}");
			NewBangHui_Tmxx_Bhxz:SetToolTip("");
		end
	elseif (event == "OPENMYALLIANCE") then
		NewBangHui_Tmxx_Closed()
	elseif (event == "OPEN_GUILD_GIFT" ) then
		NewBangHui_Tmxx_Closed()
	elseif event == "GUILD_BIDDING_SHOWLIST" then
		NewBangHui_Tmxx_Closed()
	elseif event == "TCITYWARLIMIT_OPENCANDIDATE" then
		NewBangHui_Tmxx_Closed()
	end
end

function NewBangHui_Tmxx_Frame_On_ResetPos()
	NewBangHui_Tmxx_Frame:SetProperty("UnifiedPosition", g_NewBangHui_Tmxx_Frame_UnifiedPosition)
end

function NewBangHui_Tmxx_DoReset()
	NewBangHui_Tmxx_Desc_Edit:Hide()
	
end

function NewBangHui_Tmxx_DoUpdate()

	g_NewBH_Ctrl.name:SetText(GuildLeague:GetName())
	g_NewBH_Ctrl.learder:SetText(GuildLeague:GetChieftain())
	g_NewBH_Ctrl.ID:SetText(tostring(GuildLeague:GetID()))
	local ct=GuildLeague:GetUserCount()
	g_NewBH_Ctrl.MemberNum:SetText(tostring(ct))
	g_NewBH_Ctrl.Creator:SetText(GuildLeague:GetCreator())
	g_NewBH_Ctrl.CreatorTime:SetText(GuildLeague:GetCreateTime())
	
	g_NewBH_Ctrl.desc:SetText(GuildLeague:GetDescription())
	g_NewBH_Ctrl.descedit:SetText(GuildLeague:GetDescription())
	g_NewBH_Ctrl.descedit:Enable()
	
	
	g_NewBH_Ctrl.list:RemoveAllItem()
	
	local isGuildChieftain=0
	for i = 0, GuildLeague:GetMemberCount()-1 do
		g_NewBH_Ctrl.list:AddNewItem( GuildLeague:GetMemberName(i), 0, i )
		g_NewBH_Ctrl.list:AddNewItem( GuildLeague:GetMemberID(i), 1, i )
		g_NewBH_Ctrl.list:AddNewItem( GuildLeague:GetMemberChieftain(i), 2, i )
		g_NewBH_Ctrl.list:AddNewItem( tostring(GuildLeague:GetMemberUserCount(i)), 3, i )

		g_NewBH_Ctrl.list:AddNewItem( 1, 4, i )
		g_NewBH_Ctrl.list:AddNewItem( "Không biªt", 5, i )
		g_NewBH_Ctrl.list:AddNewItem( "Không biªt", 6, i )
		g_NewBH_Ctrl.list:AddNewItem( GuildLeague:GetMemberEnterTime(i), 7, i )
		
		if GuildLeague:GetMemberChieftainGUID(i)==Player:GetGUID() then
			isGuildChieftain=1
		end
		
	end
	
	if GuildLeague:GetChieftainGUID()==Player:GetGUID() then
		g_NewBH_Ctrl.changeButton:Enable()
		g_NewBH_Ctrl.applylistButton:Enable()
		g_NewBH_Ctrl.quitButton:Enable()
		g_NewBH_Ctrl.OutButton:Enable()
	end
	
	
	if isGuildChieftain>0 then
		g_NewBH_Ctrl.quitButton:Enable()
	end
	
	
end

function NewBangHui_Tmxx_DoApplyList()
	GuildLeague:ShowApplyListWindow()
end

function NewBangHui_Tmxx_DoQuit()
	GuildLeague:ShowQuitConfirmWindow()
	this:Hide()
end

function NewBangHui_Tmxx_Fire()
	local index=g_NewBH_Ctrl.list:GetSelectItem()
	if index==-1 then
		PushDebugMessage("Xin trß¾c lña ch÷n mµt cái ð°ng minh thành viên!")
		return
	end

	GuildLeague:FireGuild( GuildLeague:GetID(), GuildLeague:GetMemberID(index) )
end



function NewBangHui_Tmxx_Tmxx_Clicked()
	--· Kphøc chï có phøc vø khí ph¯i trí giæ lÕi nguyên phøc"bang hµi ð°ng minh"tin tÑc th¶i ði¬m, m¾i hß·ng Ñng ð¯i Ñng ði¬m ðánh cái nút chuy®n ki®n
	if KVKInterface:IsInKVKServer() == 1 and KVKInterface:IsEnableGuildLeagueInKServer() <= 0 then
		PushDebugMessage("#{KVKBH_140124_66}")
		return;
	end
    Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition"), 1);
    GuildLeague:ShowInfoWindow()
end

function NewBangHui_Tmxx_Hygl_Clicked()
    Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition"), 1);
    Guild:ToggleGuildDetailInfo()
end


function NewBangHui_Tmxx_Hygl_Clicked()
    Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition"), 1);
    Guild:ToggleGuildDetailInfo()
end

function NewBangHui_Tmxx_ClickChangeDesc_Button()
	if NewBangHui_Tmxx_Desc:IsVisible() then
		local txt=GuildLeague:GetDescription()
		NewBangHui_Tmxx_Desc_Edit:SetText(txt)
		
		NewBangHui_Tmxx_Desc:Hide()
		NewBangHui_Tmxx_Desc_Edit:Show()
		
		g_NewBH_Ctrl.changeButton:SetText("#{TM_20080331_04}")
	else
		local txt=NewBangHui_Tmxx_Desc_Edit:GetText()
		NewBangHui_Tmxx_Desc:SetText(txt)
		
		if txt==nil or txt=="" then
			PushDebugMessage("Các hÕ không có bÕi nh§p ð°ng minh tuyên ngôn")
			return
		end		
		
		local r=GuildLeague:ChangeDescription(txt)
		
		if r==-1 then
			PushDebugMessage("#{TM_20080311_07}")
			return
		end

		NewBangHui_Tmxx_Desc_Edit:Hide()
		NewBangHui_Tmxx_Desc:Show()
		
		NewBangHui_Tmxx_Desc_Edit:Disable()
		g_NewBH_Ctrl.changeButton:Disable()
		GuildLeague:RequestInfo()
		
		g_NewBH_Ctrl.changeButton:SetText("#{TM_20080318_10}")
		
		
		
	end
		
		
end

function NewBangHui_Tmxx_Closed()
	this:Hide()
end

function NewBangHui_Tmxx_Bhxx_Clicked()
    Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition"), 1);
    Guild:AskGuildDetailInfo();
	Guild:CloseKickGuildBox();	
end

function NewBangHui_Tmxx_Bhxz_Clicked()
	Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition"), 1);
	City:OpenGuildWarDlg();
	Guild:CloseKickGuildBox();
	NewBangHui_Tmxx_Tmxx:SetCheck(1) 
end

function NewBangHui_Tmxx_JZWJS_Clicked()
    Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition"), 1);
    Guild:ShowCityBuildIntroduce()
end
function NewBangHui_Tmxx_Member_List_OnMouseRClick()

end

function NewBangHui_Tmxx_SetDynamic_Pos()
    local selfGuildClanUnionPos = Variable:GetVariable("SelfGuildClanUnionPos")
	if( selfGuildClanUnionPos ~= nil) then
	    NewBangHui_Tmxx_Frame:SetProperty("UnifiedPosition", selfGuildClanUnionPos )
	end
end

function NewBangHui_Tmxx_SetTitle()
	local title = "#gFF0FA0cüa ta bang hµi"
	NewBangHui_Tmxx_PageHeader:SetText(title)
end

--bang hµi league  by wangbin
function NewBangHui_Tmxx_BHLS_Clicked()
	local nCurTime = tonumber(DataPool:GetServerDayTime());
	local selfZoneWorldID = DataPool:GetSelfZoneWorldID();
	if selfZoneWorldID == 9031 or selfZoneWorldID == 9015 then
		if ( nCurTime < g_MatchTestBeg_LM ) then
			PushDebugMessage( "#{BHKF_140909_419}" );
			NewBangHui_Tmxx_Tmxx:SetCheck(1);
			Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition"), 1);
			return
		end
	else
		if ( nCurTime < g_MatchTestBeginTime ) then
			PushDebugMessage( "#{BHKF_140909_419}" );
			NewBangHui_Tmxx_Tmxx:SetCheck(1);
			Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition"), 1);
			return
		end
	end
	
	local nStatus = ZhanTuanInterface:GetZhanTuanInfo();
	if(0 == tonumber(nStatus)) then
		NewBangHui_Tmxx_Tmxx:SetCheck(1)
	end
    Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition"), 1);
end


function NewBangHui_Tmxx_KVKLeague_Clicked()
	local alliancemark = 0;
end

function NewBangHui_Tmxx_HB_OnClicked()
	Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition"), 1)
	Guild:OpentGuildGiftUI()
end

--bán ð¤u giá
function NewBangHui_Tmxx_Auction_Clicked()
  --if KaJi:LuaFnIsKaJiServer() == 1 then
  --	PushDebugMessage("#{SCBHPM_20220815_143}")
	--return
  --end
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
  Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition"), 1);
  Guild:AskGuildBiddingInfo(0, 1, -1)
end

function NewBangHui_Tmxx_BZTX_Clicked()
	-- if (Player:GetData("TCWLSvrOpenFlag") < 0) then
	-- 	NewBangHui_Tmxx_BZTX:SetCheck(0)
	-- 	NewBangHui_Tmxx_Tmxx:SetCheck(1)

	-- 	PushDebugMessage("#{GCQH_240429_161}")
	-- elseif (Player:GetData("TCWLSvrOpenFlag") == 0) then
	-- 	NewBangHui_Tmxx_BZTX:SetCheck(0)
	-- 	NewBangHui_Tmxx_Tmxx:SetCheck(1)
		
	-- 	PushDebugMessage("#{GCQH_240429_154}")
	-- else
	-- 	Variable:SetVariable("SelfGuildClanUnionPos", NewBangHui_Tmxx_Frame:GetProperty("UnifiedPosition"), 1)
	-- 	Guild:TCWLOpenLCandidateUI()
	-- end
end -- end func NewBangHui_Tmxx_BZTX_Clicked()

--*****************************************************************************
-- thành Chiªn thay phiên (Bá ngß¶i thiên hÕ) hay không · trþ chiªn xin th¶i gian nµi
--*****************************************************************************
function NewBangHui_Tmxx_Check_BZTXAssistEnrollTime()
	local curWeekDay = DataPool:GetServerWeekDay()
	if (curWeekDay == 0) then
		-- cu¯i tu¥n Thiên ð£c thù xØ lý mµt chút
		curWeekDay = 7
	end

	local beginDay = NewBangHui_Tmxx_AssistOpTime[1].weekday
	local beginTime = NewBangHui_Tmxx_AssistOpTime[1].begintime
	local endDay = NewBangHui_Tmxx_AssistOpTime[2].weekday
	local endTime = NewBangHui_Tmxx_AssistOpTime[2].endtime

	if (curWeekDay >= beginDay and curWeekDay <= endDay) then
		local curMinTime = DataPool:GetServerMinuteTime()
		if (curWeekDay == beginDay) then
			if (curMinTime >= beginTime) then
				return 1
			else
				return -1
			end
		elseif (curWeekDay == endDay) then
			if (curMinTime < endTime) then
				return 1
			else
				return -1
			end
		else
			return 1
		end
	end

    return -1
end -- end func NewBangHui_Tmxx_Check_BZTXAssistEnrollTime()
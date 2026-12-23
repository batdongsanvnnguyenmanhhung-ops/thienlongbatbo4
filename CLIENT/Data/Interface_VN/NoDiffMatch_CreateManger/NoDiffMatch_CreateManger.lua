-- ’Ω∂”π‹¿ÌUI
-- ΩÁ√Êµƒƒ¨»œŒª÷√
local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;
local g_clientNpcId = -1

--±Íº«µ±«∞’Ω∂” «∑Ò”–∏±∂”≥§
local g_CorpsHaveAssist = 0
--’‚∏ˆ±‰¡ø”√µƒ ±∫Ú£¨“™+1£ª±£÷§∏˙g_MemberList¿Ô√ÊµƒÀ˜“˝∂‘”¶
local g_CorpsMemListIndex = -1
local g_MaxCropsMemCount = 6
local g_MinCropsMemCount = 3
local g_AtcalCropsMemCount = 0
local g_TimersInviteCorps = 0;

local g_MenPaiNameList =
{
	[0]  ="#{WCBZ_180128_59}",	--…Ÿ¡÷
	[1]  ="#{WCBZ_180128_65}",	--√˜ΩÃ
	[2]  ="#{WCBZ_180128_67}",	--ÿ§∞Ô
	[3]  ="#{WCBZ_180128_61}",	--Œ‰µ±
	[4]  ="#{WCBZ_180128_68}",	--∂Î·“
	[5]  ="#{WCBZ_180128_66}",	--–«Àﬁ
	[6]  ="#{WCBZ_180128_60}",	--ÃÏ¡˙
	[7]  ="#{WCBZ_180128_63}",	--ÃÏ…Ω
	[8]  ="#{WCBZ_180128_64}",	--Â–“£
	[9]  ="#{WCBZ_180128_57}",	--Œﬁ√≈≈…
	[10] ="#{WCBZ_180128_62}",	--ƒΩ»›
	[11] ="#{WCBZ_180128_69}",	--Ã∆√≈
	[12] ="#{WCBZ_180128_70}",	--πÌπ»
	[13] ="#{WCBZ_180516_646}",	--Ã“ª®µ∫
	[14] ="#{XMPHM_210604_01}",
	[15] ="#{GMGameInterface_Script_DataPool_Info_ERenGu}", --menpai15 mptodo
}
--g_MemberList÷–µƒ ˝æ›£¨√ø¥ŒINIT–Ë“™«Âø’
--∂˛’ﬂµƒ ˝æ›∑«÷ª∂¡£ª“≤ø…“‘∂¡£¨“≤ø…“‘–¥

local g_MemberList =  --pos:1∂”‘± 2∏±∂”≥§ 3∂”≥§
{
	[1]  ={Name="",MP=9,Level=0,pos=0,Guid="",TarMp=9},
	[2]  ={Name="",MP=9,Level=0,pos=0,Guid="",TarMp=9},
	[3]  ={Name="",MP=9,Level=0,pos=0,Guid="",TarMp=9},
	[4]  ={Name="",MP=9,Level=0,pos=0,Guid="",TarMp=9},
	[5]  ={Name="",MP=9,Level=0,pos=0,Guid="",TarMp=9},
	[6]  ={Name="",MP=9,Level=0,pos=0,Guid="",TarMp=9},
}

--»®œﬁœ∏∑÷
--»®œﬁ «’‚—˘£∫
--1°¢—˚«Î’Ω∂”°™°™∂”≥§+∏±∂”≥§ø…“‘
--2°¢»Œ√¸/Ω‚≥˝∏±∂”≥§°™°™÷ª”–∂”≥§ø…“‘
--3°¢Ω‚…¢’Ω∂”°™°™÷ª”–∂”≥§ø…“‘
--4°¢«Î¿Î’Ω∂”°™°™∂”≥§
--5°¢ÕÀ≥ˆ’Ω∂”°™°™∏±∂”≥§+∂”‘±

--
local g_CorpsAuthShowList =
{
	[1] = {InviteCorps=0,Assign=0,Dismiss=0,Kick=0,Leave=1,ChangeMp=0},	--1¥˙±Ì∂”‘±
	[2] = {InviteCorps=1,Assign=0,Dismiss=0,Kick=0,Leave=1,ChangeMp=1},	--2¥˙±Ì∏±∂”≥§
	[3] = {InviteCorps=1,Assign=1,Dismiss=1,Kick=1,Leave=0,ChangeMp=1},	--3¥˙±Ì∂”≥§
}


local g_CorpsMem_Name = {}
local g_CorpsMem_Captain = {}
local g_CorpsMem_Menpai = {}
local g_CorpsMem_Level = {}
local g_CorpsMem_TarMp = {}
local g_CorpsMem_ChooseMp = {}
local g_CorpsMemDragItems = {}
local g_CorpsMemDragTargets = {}

local g_CorpsLeaderIcon = "set:Union1 image:Union_LeaderIcon_L"
local g_CorpsAssistantIcon = "set:Union1 image:Union_MemberIcon_L"

local g_ChangeMenpai_Clicked = 0

function NoDiffMatch_CreateManger_PreLoad()

	this:RegisterEvent("CLOSE_WINDOW");
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("UI_COMMAND")
	--œ‘ æ’Ω∂”–≈œ¢
	this:RegisterEvent("CORPS_INFO_SHOW_2018")
	--’Ω∂”Ãﬂ»À»∑»œ
	this:RegisterEvent("CORPS_KICK_MEMBER_CONFIRMED_2018")
	--’Ω∂”¿Îø™»∑»œ
	this:RegisterEvent("CORPS_MEMBER_LEAVE_CONFIRMED_2018")
	--’Ω∂”–≈œ¢À¢–¬
	this:RegisterEvent("CORPS_INFO_LIST_REFRESH_2018")
	this:RegisterEvent("DISMISS_CORPS_CONFIRMED_2018")
	--’Ω∂”œ‡πÿµƒUI∂º“™πÿ±’
	this:RegisterEvent("CORPS_ALL_UI_CLOSED_2018")
	-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

end

function NoDiffMatch_CreateManger_OnLoad()
	-- ±£¥ÊΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
	g_Frame_UnifiedXPosition	= NoDiffMatch_CreateManger_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition	= NoDiffMatch_CreateManger_Frame:GetProperty("UnifiedYPosition");


	--ÕÊº“√˚◊÷
	g_CorpsMem_Name = {NoDiffMatch_CreateManger_List1_1, NoDiffMatch_CreateManger_List2_1, NoDiffMatch_CreateManger_List3_1, NoDiffMatch_CreateManger_List4_1,
									NoDiffMatch_CreateManger_List5_1, NoDiffMatch_CreateManger_List6_1, }

	-- «∑Ò «∂”≥§
	g_CorpsMem_Captain = {NoDiffMatch_CreateManger_List1_Pic, NoDiffMatch_CreateManger_List2_Pic, NoDiffMatch_CreateManger_List3_Pic, NoDiffMatch_CreateManger_List4_Pic,
										NoDiffMatch_CreateManger_List5_Pic, NoDiffMatch_CreateManger_List6_Pic, }

	--√≈≈…
	g_CorpsMem_Menpai = {NoDiffMatch_CreateManger_List1_2, NoDiffMatch_CreateManger_List2_2, NoDiffMatch_CreateManger_List3_2, NoDiffMatch_CreateManger_List4_2,
										NoDiffMatch_CreateManger_List5_2, NoDiffMatch_CreateManger_List6_2, }

	--µ»º∂
	g_CorpsMem_Level = {NoDiffMatch_CreateManger_List1_3, NoDiffMatch_CreateManger_List2_3, NoDiffMatch_CreateManger_List3_3, NoDiffMatch_CreateManger_List4_3,
										NoDiffMatch_CreateManger_List5_3, NoDiffMatch_CreateManger_List6_3, }


	--ƒø±Í√≈≈…
	g_CorpsMem_TarMp = {NoDiffMatch_CreateManger_List1_4, NoDiffMatch_CreateManger_List2_4, NoDiffMatch_CreateManger_List3_4, NoDiffMatch_CreateManger_List4_4,
										NoDiffMatch_CreateManger_List5_4, NoDiffMatch_CreateManger_List6_4, }

	--—°‘Ò√≈≈…
	g_CorpsMem_ChooseMp = {NoDiffMatch_CreateManger_MPCPlay1_Choice, NoDiffMatch_CreateManger_MPCPlay2_Choice, NoDiffMatch_CreateManger_MPCPlay3_Choice, NoDiffMatch_CreateManger_MPCPlay4_Choice,
										NoDiffMatch_CreateManger_MPCPlay5_Choice, NoDiffMatch_CreateManger_MPCPlay6_Choice,}

	g_CorpsMemDragItems = {NoDiffMatch_CreateManger_List1_Btn, NoDiffMatch_CreateManger_List2_Btn, NoDiffMatch_CreateManger_List3_Btn, NoDiffMatch_CreateManger_List4_Btn,
							NoDiffMatch_CreateManger_List5_Btn, NoDiffMatch_CreateManger_List6_Btn, }
							
	g_CorpsMemDragTargets = {NoDiffMatch_CreateManger_List1_Bk, NoDiffMatch_CreateManger_List2_Bk, NoDiffMatch_CreateManger_List3_Bk, NoDiffMatch_CreateManger_List4_Bk,
							NoDiffMatch_CreateManger_List5_Bk, NoDiffMatch_CreateManger_List6_Bk, }
							
	--≥ı ºªØ
	NoDiffMatch_CreateManger_InitUIData();
end

function NoDiffMatch_CreateManger_InitOperButtons()

	local pos = CorpsUI_2018:GetCorpsMemberPost()
	if pos == nil or g_CorpsAuthShowList[pos] == nil then --’‚ «≤Èø¥±»À’Ω∂”µƒ«Èøˆ
        return
	end


	local hasAssist = CorpsUI_2018:Corps_HasAssist()
	if hasAssist and hasAssist == 1 then
		g_CorpsHaveAssist = 1
	end

	if g_CorpsAuthShowList[pos].InviteCorps == 1 then
		NoDiffMatch_CreateManger_AddMember:Enable()
	end

	if g_CorpsAuthShowList[pos].Assign == 1 then
		if g_CorpsHaveAssist == 0 then --∏±∂”≥§≤ª¥Ê‘⁄‘Úœ‘ æ£∫»Œ√¸£ª∑Ò‘Ú£∫Ω‚≥˝
			NoDiffMatch_CreateManger_ViceLeader:SetText("#{ZBS16_160511_58}")
		else
			NoDiffMatch_CreateManger_ViceLeader:SetText("#{ZBS16_160511_59}")
		end
		NoDiffMatch_CreateManger_ViceLeader:Enable()
	end

	if g_CorpsAuthShowList[pos].Dismiss == 1 then
		NoDiffMatch_CreateManger_Dissolve:Enable()
	end

	if g_CorpsAuthShowList[pos].Kick == 1 then
		NoDiffMatch_CreateManger_Fire:Enable()
	end

	if g_CorpsAuthShowList[pos].Leave == 1 then
		NoDiffMatch_CreateManger_Leave:Enable()
	end

	if g_CorpsAuthShowList[pos].ChangeMp == 1 then
		NoDiffMatch_CreateManger_MenPaiChange:Enable()
	end
	NoDiffMatch_CreateManger_MenPaiChange:SetText("#{WCBZ_180128_96}")
end

--≥ı ºªØøÿº˛ ˝æ›
function NoDiffMatch_CreateManger_InitUIData()

	NoDiffMatch_CreateManger_PageHeader_Name:SetText("")
	
	local szEqhhSumTips = ScriptGlobal_Format("#{WCBZ_180128_616}", 0 );
	NoDiffMatch_CreateManger_TeamScore:SetText(szEqhhSumTips)
	
	g_CorpsMemListIndex = -1
	g_AtcalCropsMemCount = 0
	g_ChangeMenpai_Clicked = 0

	--’Ω∂”≤Ÿ◊˜œ‡πÿ∞¥≈•
	NoDiffMatch_CreateManger_AddMember:Disable() --—˚«Îº”»Î
	NoDiffMatch_CreateManger_ViceLeader:Disable() --»Œ√¸∏±∂”≥§
	NoDiffMatch_CreateManger_Dissolve:Disable() --Ω‚…¢’Ω∂”
	NoDiffMatch_CreateManger_Fire:Disable() --«Î¿Î’Ω∂”
	NoDiffMatch_CreateManger_Leave:Disable() --ÕÀ≥ˆ’Ω∂”
	NoDiffMatch_CreateManger_MenPaiChange:Disable() --∏¸∏ƒƒø±Í√≈≈…

	g_CorpsHaveAssist = 0

	for i=1, g_MaxCropsMemCount do

		g_CorpsMem_Name[i]:SetText("")
		g_CorpsMem_Captain[i]:Hide()
		g_CorpsMem_Menpai[i]:SetText("")
		g_CorpsMem_Level[i]:SetText("")
		g_CorpsMem_TarMp[i]:SetText("")
		g_CorpsMem_TarMp[i]:Show()
		g_CorpsMem_ChooseMp[i]:ResetList()
		g_CorpsMem_ChooseMp[i]:Hide()
		g_CorpsMemDragTargets[i]:SetProperty("HoverState", "False")
		g_CorpsMemDragItems[i]:SetProperty("DraggingEnabled", "False")
		g_CorpsMemDragItems[i]:SetProperty("DragAlpha", 0)
		
		g_MemberList[i].Name = ""
		g_MemberList[i].Guid = ""
		g_MemberList[i].pos = 0
		g_MemberList[i].TarMp = 9
	end

	NoDiffMatch_CreateManger_MenPaiChangeClient:Hide()
end

function NoDiffMatch_CreateManger_InitMemberListData()

	--’Ω∂”√˚◊÷
	local CorpsName = CorpsUI_2018:GetDetailCorpsInfo("Name")
	if CorpsName ==nil then
		return 0
	end
	local colorname = ScriptGlobal_Format("#{ZBS16_160511_47}" , CorpsName );
	NoDiffMatch_CreateManger_PageHeader_Name:SetText( colorname )
	
	local eqhhSum = CorpsUI_2018:GetDetailCorpsInfo("EqhhSum")
	local szEqhhSumTips = ScriptGlobal_Format("#{WCBZ_180128_616}", eqhhSum );
	NoDiffMatch_CreateManger_TeamScore:SetText(szEqhhSumTips)

	g_AtcalCropsMemCount = CorpsUI_2018:GetCorpsMemberCount()
	for i=1, g_AtcalCropsMemCount do
		local post, name, level, menpai, guid, tarmenpai = CorpsUI_2018:GetCorpsMemberInfoByIdx(i-1)
		if post == nil or post <= 0 then
			break --√ª”– ˝æ›
		else
			g_CorpsMem_Name[i]:SetText(name)
			if post == 3 then --∂”≥§
				g_CorpsMem_Captain[i]:SetProperty("Image", g_CorpsLeaderIcon)
				g_CorpsMem_Captain[i]:Show()
			elseif post == 2 then --∏±∂”≥§
				g_CorpsMem_Captain[i]:SetProperty("Image", g_CorpsAssistantIcon)
				g_CorpsMem_Captain[i]:Show()
			else
				g_CorpsMem_Captain[i]:Hide()
			end
			g_CorpsMem_Menpai[i]:SetText(g_MenPaiNameList[menpai])
			g_CorpsMem_Level[i]:SetText(tostring(level))
			g_CorpsMem_TarMp[i]:SetText(g_MenPaiNameList[tarmenpai])

			g_MemberList[i].Name = name
			g_MemberList[i].Guid = guid
			g_MemberList[i].pos = post
			g_MemberList[i].TarMp = tarmenpai

			CorpsUI_2018:SelectMpInfo(i-1, guid, tarmenpai)
		end
	end

	--øÿ÷∆œ‘ æ≤Ÿ◊˜∞¥≈•
	NoDiffMatch_CreateManger_InitOperButtons()

	return 1

end


function NoDiffMatch_CreateManger_OnEvent(event)

	if( event == "ADJEST_UI_POS" ) then
		NoDiffMatch_CreateManger_ResetPos()

	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		NoDiffMatch_CreateManger_ResetPos()

	elseif(event == "CLOSE_WINDOW") then
		if( arg0 == "NoDiffMatch_CreateManger") then
			this:Hide();
		end
	elseif(event == "UI_COMMAND") then
	  if tonumber(arg0) == 8927012 then
			g_clientNpcId = -1
			local serverNpcId = -1

			if Get_XParam_INT(0) > 0 then
				serverNpcId = Get_XParam_INT(0);
			else
				serverNpcId = tonumber(arg1);
			end
			g_clientNpcId = Target:GetServerId2ClientId(serverNpcId);
		end
	elseif(event == "HIDE_ON_SCENE_TRANSED")	 then
		this:Hide();
	elseif(event == "CORPS_INFO_SHOW_2018") then
		local pos = CorpsUI_2018:GetCorpsMemberPost()
		if pos == nil then --’‚ «≤Èø¥±»À’Ω∂”µƒ«Èøˆ
			return
		end
		
		local stage = CorpsUI_2018:GetZbsStage()
		if stage ~= 1 then
			return
		end
		--œ»≥ı ºªØ“ªœ¬
		NoDiffMatch_CreateManger_InitUIData()
		--ÃÓ≥‰’Ω∂”–≈œ¢
		if 1 == NoDiffMatch_CreateManger_InitMemberListData() then
		    if g_clientNpcId and g_clientNpcId > 0 then
			    this:CareObject(g_clientNpcId, 1, "NoDiffMatch_CreateManger")
			end
			this:Show()
		end
	elseif(event == "CORPS_KICK_MEMBER_CONFIRMED_2018") then
	    if g_MemberList[g_CorpsMemListIndex] then
		    CorpsUI_2018:Corps_KickCorpsMember(g_MemberList[g_CorpsMemListIndex].Guid)
		end
	elseif(event == "CORPS_MEMBER_LEAVE_CONFIRMED_2018") then
		CorpsUI_2018:Corps_LeaveCorps()
	elseif(event == "DISMISS_CORPS_CONFIRMED_2018") then
		CorpsUI_2018:Corps_DismissCorps()
	elseif(event == "CORPS_INFO_LIST_REFRESH_2018")	then
		--À¢–¬≤Ÿ◊˜£ª÷ÿ–¬«Â≥˝+ÃÓ≥‰
		if (this:IsVisible()) then --»Áπ˚µ±«∞¥∞ÃÂ¥Úø™◊≈≤≈À¢–¬£¨∑Ò‘Ú≤ªÀ¢–¬UI£¨∏¸≤ªƒ‹µØ≥ˆ¿¥
			NoDiffMatch_CreateManger_InitUIData()
			NoDiffMatch_CreateManger_InitMemberListData()
		end
	elseif (event == "CORPS_ALL_UI_CLOSED_2018") then
		if( this:IsVisible() ) then
			this:Hide()
		end

	end

end
--================================================
--πÿ±’
--================================================
function NoDiffMatch_CreateManger_CloseClicked()
   this:Hide();
end

--================================================
--—˚«Îº”»Î
--================================================
function NoDiffMatch_CreateManger_Invite_Clicked( type )

	if g_ChangeMenpai_Clicked >= 1 then
		PushDebugMessage("#{WCBZ_180128_364}");
		return
	end

	local iCur = FindFriendDataPool:GetTickCount(  )
	local pass = iCur - g_TimersInviteCorps
	if pass <= 10*1000 then
		PushDebugMessage("#{WCBZ_180128_122}");
		return
	end

	g_TimersInviteCorps = iCur

	local nRet = CorpsUI_2018:CorpsOper_InviteCorps(1)
	if nRet == nil then
		return
	end
	--0°¢√ª∂”ŒÈ
	if nRet == 0 then
		PushDebugMessage("#{WCBZ_180128_115}")
		return
	end
	--1°¢÷ª”–’Ω∂”µƒ∂”≥§ªÚ∏±∂”≥§◊˜Œ™∂”≥§ ±£¨≤≈ø…—˚«Î∂”‘±º”»Î’Ω∂”
	if nRet == 1 then
		PushDebugMessage("#{WCBZ_180128_115}")
		return
	end
	-- ÷ª”–’Ω∂”µƒ∂”≥§ªÚ∏±∂”≥§◊˜Œ™∂”≥§ ±£¨≤≈ø…—˚«Î∂”‘±º”»Î’Ω∂”
	if nRet == 2 then
		PushDebugMessage("#{WCBZ_180128_115}")
		return
	end
	
	if nRet == 3 then
		PushDebugMessage("#{WCBZ_180128_116}")
		return
	end
	
	-- ≤ª◊„2»À
	if nRet == 4 then
		PushDebugMessage("#{WCBZ_180128_118}")
		return
	end
	
	--5°¢—˚«Îµƒ∂”‘±“—æ≠º”»Î∆‰À¸’Ω∂” ∑˛ŒÒ∆˜≈–∂œ
end


--================================================
-- »°œ˚/»Œ√¸∏±∂”≥§
--================================================
function NoDiffMatch_CreateManger_Leader_Clicked()
	if g_ChangeMenpai_Clicked >= 1 then
		PushDebugMessage("#{WCBZ_180128_364}");
		return
	end

	if g_CorpsHaveAssist == 0 then
		NoDiffMatch_CreateManger_Leader_Clicked1()
	else
		NoDiffMatch_CreateManger_Leader_Clicked2()
	end
end
--================================================
--»Œ√¸¬ﬂº≠
--================================================
function NoDiffMatch_CreateManger_Leader_Clicked1()

	-- ≈–∂œ «∑ÒŒ™∞≤»´ ±º‰
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end
	--≈–∂œµÁª∞√‹±£∫Õ∂˛º∂√‹¬Î±£ª§
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end

	if g_CorpsMemListIndex<=0 or g_CorpsMemListIndex>g_MaxCropsMemCount  then
		PushDebugMessage("#{ZBS16_160511_86}")
		return
	end
	if g_MemberList[g_CorpsMemListIndex] == nil then
		PushDebugMessage("#{ZBS16_160511_86}")
		return
	end

	local nTarGuid = g_MemberList[g_CorpsMemListIndex].Guid
	if nTarGuid == "" then
		PushDebugMessage("#{ZBS16_160511_86}")
		return
	end

	if g_MemberList[g_CorpsMemListIndex].pos == 3 then
		PushDebugMessage("#{ZBS16_160511_87}")
		return
	end

	local nRet = CorpsUI_2018:CorpsOper_AssignAssist(nTarGuid)
	if nRet == nil then
		return
	end

	if nRet == 1 then
		PushDebugMessage("#{ZBS16_160511_79}")
		return
	end

	if nRet == 2 then
		PushDebugMessage("#{ZBS16_160511_85}")
		return
	end

end
--================================================
--Ω‚≥˝¬ﬂº≠
--================================================
function NoDiffMatch_CreateManger_Leader_Clicked2()
	-- ≈–∂œ «∑ÒŒ™∞≤»´ ±º‰
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end
	--≈–∂œµÁª∞√‹±£∫Õ∂˛º∂√‹¬Î±£ª§
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end

	if g_CorpsMemListIndex<=0 or g_CorpsMemListIndex>g_MaxCropsMemCount  then
		PushDebugMessage("#{ZBS16_160511_86}")
		return
	end

	if g_MemberList[g_CorpsMemListIndex] == nil then
		PushDebugMessage("#{ZBS16_160511_86}")
		return
	end

	local nTarGuid = g_MemberList[g_CorpsMemListIndex].Guid
	if nTarGuid == "" then
		PushDebugMessage("#{ZBS16_160511_86}")
		return
	end

	local nRet = CorpsUI_2018:CorpsOper_CancelAssist(nTarGuid)
	if nRet == nil then
		return
	end

	if nRet == 1 then
		PushDebugMessage("#{ZBS16_160511_79}")
		return
	end

	if nRet == 2 then
		PushDebugMessage("#{ZBS16_160511_89}")
		return
	end

	if nRet == 3 then
		PushDebugMessage("#{ZBS16_160511_90}")
		return
	end
end


--================================================
--Ãﬂ≥ˆ’Ω∂” ’‚º∏∏ˆclickŒ™…∂≤ª‘⁄¥˙¬Î¿Ô√Ê≈–∂œƒÿ£¨“ÚŒ™“™”–∂˛¥Œ»∑»œøÚ°£
--================================================
function NoDiffMatch_CreateManger_PickOut_Clicked()

	if g_ChangeMenpai_Clicked >= 1 then
		PushDebugMessage("#{WCBZ_180128_364}");
		return
	end

	local IsLeader = CorpsUI_2018:IsCorpsLeader()
	--¬ﬂº≠…œ¡Ω∏ˆ±‰¡øø…ƒ‹Œ™nil£¨”–“ªŒ™niÀµ√˜guid¥ÌŒÛ¡À°£≤ª÷¥––œ¬√Ê¬ﬂº≠
	if IsLeader ==nil then
		return
	end
	--»Áπ˚∂˛’ﬂ∂º≤ªŒ™1
	if IsLeader ~=1 then
		--ƒ˙≤ª «’Ω∂”µƒ∂”≥§ªÚ∏±∂”≥§£¨≤ªø…Ω¯––∏√≤Ÿ◊˜
		PushDebugMessage("#{ZBS16_160511_93}")
		return
	end

	-- ≈–∂œ «∑ÒŒ™∞≤»´ ±º‰
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end
	--≈–∂œµÁª∞√‹±£∫Õ∂˛º∂√‹¬Î±£ª§
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end


	if g_CorpsMemListIndex<=0 or g_CorpsMemListIndex>g_MaxCropsMemCount then
		PushDebugMessage("#{ZBS16_160511_86}")
		return
	end

	local IsLeaderGuid = CorpsUI_2018:IsCorpsLeaderGuid(g_MemberList[g_CorpsMemListIndex].Guid)
	if IsLeaderGuid == nil or IsLeaderGuid == 1 then
	--Œﬁ∑®«Î¿Î’Ω∂”∂”≥§
		PushDebugMessage("#{ZBS16_160511_92}")
		return
	end
	local IsAssistGuid = CorpsUI_2018:IsCorpsAssistGuid(g_MemberList[g_CorpsMemListIndex].Guid)
	if IsAssistGuid ==nil or IsAssistGuid == 1 then
	--«Îœ»Ω‚≥˝∏√∂”‘±µƒ∏±∂”≥§÷∞ŒÒ∫Û£¨‘ŸΩ¯––«Î¿Î’Ω∂”≤Ÿ◊˜
		PushDebugMessage("#{ZBS16_160511_96}")
		return
	end
	local MemCount = CorpsUI_2018:GetCorpsMemberCount()
	--‘ŸÃﬂ»ÀæÕ≤ªµΩ7»À¡À£¨«ø÷∆Ω‚…¢∂”ŒÈ
	if MemCount ~=nil and MemCount <= g_MinCropsMemCount then
		PushEvent("CORPS_KICK_MEMBER_2018",0,g_MemberList[g_CorpsMemListIndex].Name)
	else
		PushEvent("CORPS_KICK_MEMBER_2018",1,g_MemberList[g_CorpsMemListIndex].Name)
	end
end

--================================================
--¿Îø™’Ω∂”
--================================================
function NoDiffMatch_CreateManger_OutTeam_Clicked()

	if g_ChangeMenpai_Clicked >= 1 then
		PushDebugMessage("#{WCBZ_180128_364}");
		return
	end

	local IsLeader = CorpsUI_2018:IsCorpsLeader()
	if IsLeader and IsLeader ==1 then
		--’Ω∂”∂”≥§≤ªø…¿Îø™’Ω∂”
		PushDebugMessage("#{ZBS16_160511_105}")
		return
	end

	-- ≈–∂œ «∑ÒŒ™∞≤»´ ±º‰
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end
	--≈–∂œµÁª∞√‹±£∫Õ∂˛º∂√‹¬Î±£ª§
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end


	local MemCount = CorpsUI_2018:GetCorpsMemberCount()
	--‘ŸÃﬂ»ÀæÕ≤ªµΩ7»À¡À£¨«ø÷∆Ω‚…¢∂”ŒÈ
	if MemCount ~=nil and MemCount <= g_MinCropsMemCount then
		PushEvent("CORPS_MEMBER_LEAVE_2018",0)
	else
		local CorpsName = CorpsUI_2018:GetDetailCorpsInfo("Name")
		PushEvent("CORPS_MEMBER_LEAVE_2018",1, CorpsName)
	end

end

--================================================
--Ω‚…¢’Ω∂”
--================================================
function NoDiffMatch_CreateManger_Dismiss_Clicked()

	if g_ChangeMenpai_Clicked >= 1 then
		PushDebugMessage("#{WCBZ_180128_364}");
		return
	end

	local IsLeader = CorpsUI_2018:IsCorpsLeader()
	if (IsLeader == nil or IsLeader <=0) then
		PushDebugMessage("#{ZBS16_160511_93}")
		return
	end

	-- ≈–∂œ «∑ÒŒ™∞≤»´ ±º‰
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end
	--≈–∂œµÁª∞√‹±£∫Õ∂˛º∂√‹¬Î±£ª§
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end

	PushEvent("DISMISS_CORPS_2018")
end

function NoDiffMatch_CreateManger_MenPaiChange_Clicked()
	local IsLeader = CorpsUI_2018:IsCorpsLeader()
	local IsAssitant = CorpsUI_2018:IsCorpsAssist()
	--¬ﬂº≠…œ¡Ω∏ˆ±‰¡øø…ƒ‹Œ™nil£¨”–“ªŒ™niÀµ√˜guid¥ÌŒÛ¡À°£≤ª÷¥––œ¬√Ê¬ﬂº≠
	if IsLeader ~=1 and IsAssitant ~= 1 then
		--ƒ˙≤ª «’Ω∂”µƒ∂”≥§ªÚ∏±∂”≥§£¨≤ªø…Ω¯––∏√≤Ÿ◊˜
		PushDebugMessage("#{ZBS16_160511_93}")
		return
	end

	if g_ChangeMenpai_Clicked == 0 then
		g_ChangeMenpai_Clicked = 1
		NoDiffMatch_CreateManger_MenPaiChange:SetText("#{WCBZ_180128_98}")
		for i=1, g_AtcalCropsMemCount do
			g_CorpsMem_TarMp[i]:Hide()
		end
		NoDiffMatch_CreateManger_MenPaiChangeClient:Show()
		
		for i=1, g_AtcalCropsMemCount do
			g_CorpsMem_ChooseMp[i]:ResetList();
			
			local tarmenpai = g_MemberList[i].TarMp
			g_CorpsMem_ChooseMp[i]:SetText(g_MenPaiNameList[tarmenpai])
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("Thi™u L‚m", 0 );
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("Minh Gi·o", 1 );
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("C·i Bang", 2 );
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("Vı –ang", 3 );
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("Nga Mi", 4 );
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("Tinh T˙c", 5 );
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("ThiÍn Long", 6 );
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("ThiÍn SΩn", 7 );
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("TiÍu Dao", 8 );
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("Mµ Dung", 10);
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("–ﬂ∂ng MÙn", 11);
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("Qu÷ CØc", 12);
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("–‡o Hoa –‰o", 13);
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("TuyÆt TÏnh", 14);
			g_CorpsMem_ChooseMp[i]:ComboBoxAddItem("¡c Nh‚n CØc", 15);--menpai15 mptodo
			if tarmenpai >= 9 then
				g_CorpsMem_ChooseMp[i]:SetCurrentSelect( tarmenpai - 1 );
			else
				g_CorpsMem_ChooseMp[i]:SetCurrentSelect( tarmenpai );
			end
			g_CorpsMem_ChooseMp[i]:Show()
		end

	else
		g_ChangeMenpai_Clicked = 0
		NoDiffMatch_CreateManger_MenPaiChange:SetText("#{WCBZ_180128_96}")
		for i=1, g_AtcalCropsMemCount do
			g_CorpsMem_TarMp[i]:Show()
		end
		NoDiffMatch_CreateManger_MenPaiChangeClient:Hide()
		local nRet = CorpsUI_2018:Corps_ChangeMenpai()
		if nRet == 0 then --≥…π¶
			return
		end	
		
		--ª÷∏¥µΩ÷Æ«∞µƒ ˝æ›
		for i=1, g_AtcalCropsMemCount do
			local post, name, level, menpai, guid, tarmenpai = CorpsUI_2018:GetCorpsMemberInfoByIdx(i-1)
			if post == nil or post <= 0 then
				break --√ª”– ˝æ›
			end

			CorpsUI_2018:SelectMpInfo(i-1, guid, tarmenpai)
		end
	
		if nRet == nil then --≤ªƒ‹≥ˆœ÷
			return
		end
		
		if nRet == 1 then
			PushDebugMessage("#{WCBZ_180128_139}")
			return
		end

		if nRet == 2 then
			PushDebugMessage("CÛ th‡nh viÍn khÙng cÛ ph·i")
			return
		end
	end

end

function NoDiffMatch_CreateManger_MPCPlay_Choice_Clicked(index)

	if index < 1 or index > g_MaxCropsMemCount then
		return
	end

	local _name,ComIdx = g_CorpsMem_ChooseMp[index]:GetCurrentSelect()

	if ComIdx >= 0 and ComIdx <= 15 and ComIdx ~= 9 then--menpai15 mptodo
		g_CorpsMem_ChooseMp[index]:SetText(g_MenPaiNameList[ComIdx])
		CorpsUI_2018:SelectMpInfo(index-1, g_MemberList[index].Guid, ComIdx)
	end

end

function NoDiffMatch_CreateManger_ToggleMemberMenu(memIdx)
	--memIdx «µ±«∞Œª÷√
	if memIdx==nil or memIdx<1 or memIdx>g_AtcalCropsMemCount then
		return
	end

	NoDiffMatch_CreateManger_Clicked(memIdx)
	--CorpsUI_2018:OpenMenu(tonumber(memIdx))
end

function NoDiffMatch_CreateManger_Clicked(index)
	if index==nil or index<1 or index>g_AtcalCropsMemCount then
		return
	end

	g_CorpsMemListIndex = index

	for i = 1, table.getn(g_CorpsMemDragTargets) do
		g_CorpsMemDragTargets[i]:SetProperty("HoverState", "False")
	end
	g_CorpsMemDragTargets[index]:SetProperty("HoverState", "True")
end



--================================================
-- ª÷∏¥ΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
--================================================
function NoDiffMatch_CreateManger_ResetPos()
	NoDiffMatch_CreateManger_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	NoDiffMatch_CreateManger_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end

function NoDiffMatch_CreateManger_DragStarted()
	--for i = 1, table.getn(g_CorpsMemDragTargets) do
	--	g_CorpsMemDragTargets[i]:SetProperty("HoverState", "False")
	--end
end

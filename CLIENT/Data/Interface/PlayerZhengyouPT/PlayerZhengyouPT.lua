--chinh hæu ngôi cao, chinh hæu ngß¶i ch½i li®t bi¬u  cuiyinjie 2008. 10. 20
-- li®t bi¬u thïnh c¥u quá trình: Luak¸ch bän g¯c gæi ði thïnh c¥u loÕi hình cùng trang, phøc vø khí phän h°i sau hµ khách ðoan pusheventnói cho lua, luasau ðó thü s¯ lßþng Tái mµt cái ði«u thü tín tÑc bi¬u hi®n · li®t bi¬u
-- sØa chæa:	WTT	2009-3-27	Nªu là tu¥n tra nhân khí tin tÑc li®t bi¬u, hµ khách ðoan chï c¥n hß¾ng phøc vø khí gæi ði thïnh c¥u trang, không c¥n gæi ði thïnh c¥u loÕi hình, phøc vø khí phän h°i nhân khí li®t bi¬u tin tÑc.
--											Trß¾c m¡t nhân khí li®t bi¬u tin tÑc nhi«u nh¤t bi¬u hi®n 1 trang (20ði«u )
-- kênh loÕi hình cùng tính ð¸nh nghîa
local g_Genders = { "Næ", "Nam" };
local g_Channels = {"#{ZYPT_081103_008}", "#{ZYPT_081103_009}", "#{ZYPT_081103_010}", "#{ZYPT_081103_011}",}; --{"Trai tài gái s¡c", "Kéo bè kéo cánh", "Bái sß tìm ð°", "Kªt nghîa kim lan"};
local g_TypesDesc = {"Trai tài gái s¡c", "Kéo bè kéo cánh", "Bái sß tìm ð°", "Kªt nghîa kim lan"};   --????????
local g_MenPaiName = {"Thiªu Lâm", "Minh Giáo", "Cái Bang", "Võ Ðang", "Nga Mi", "Tinh Túc", "Thiên Long", "Thiên S½n", "Tiêu Dao", "Tñ do", "Mµ Dung","Ðß¶ng Môn","QuÖ C¯c","Ðào Hoa Ðäo","Tuy®t tình c¯c","Ác nhân c¯c",};
local g_MarryDesc = {"Chßa kªt hôn", "Ðã kªt hôn"};
--local g_ZhengyouMudi = { {"ý", "bang phái thu ngß¶i", "tìm kiªm bang phái", }, {"ý", "bái sß", "thu ð° ð®", }, };

-- thØ ði«u ki®n cùng chinh hæu yêu c¥u lý ð¸nh nghîa nh¤t trí, phäi ð°ng th¶i sØa ð±i, nh¾ rõ hÕ tiêu thêm 1
local g_Conditions = {
	MenPai = {"Không gi¾i hÕn", "Thiªu Lâm", "Minh Giáo", "Cái Bang", "Võ Ðang", "Nga Mi", "Tinh Túc", "Thiên Long", "Thiên S½n", "Tiêu Dao", "Mµ Dung","Ðß¶ng Môn","QuÖ C¯c","Ðào Hoa Ðäo","Tuy®t tình c¯c","Ác nhân c¯c",};
	Level = {"Không gi¾i hÕn", "Dß¾i c¤p 10", "C¤p 10 ðªn 20", "C¤p 20 ðªn 30", "C¤p 30 ðªn 40", "C¤p 40 ðªn 50", "C¤p 50 ðªn 60", "C¤p 60 ðªn 70", "C¤p 70 ðªn 80", "C¤p 80 ðªn 90", "C¤p 90 ðªn 100", "Trên c¤p 100"},
	Sexy = {"Không gi¾i hÕn", "Nam", "Næ"},
	Mudi = { {"Không gi¾i hÕn","Bang phái chiêu mµ","Tìm bang phái",}, {"Không gi¾i hÕn","Bái sß","Thu nh§n ð® tØ",},},
};

-- ch¶ ði¬m ðánh nêu lên
local g_strWaitClickTipText = "#{ZYPT_081127_2}"; --"Không th¬ liên tøc ði¬m ðánh, xin ch¶ mµt lát sau Tái ði¬m ðánh.";

-- trß¾c m£t kênh loÕi ð×ng cùng s¯ trang
local g_totalPlayerCount = 1
local g_curChannel = 6					-- ????“????”??
local g_curPageIndex = 1				-- ?????1?
local g_totalPageCount = 1			-- ????????
local	g_totalVotePageCount = 1	-- ??????????

-- kênh t±ng s¯
local g_totalChannelCount = 7

-- trß¾c m£t ngß¶i ch½i quän lý chinh hæu loÕi hình
local g_curZhengyouType = 1;

-- trß¾c m£t tu¥n tra kªt quä loÕi hình, dùng cho bi¬u hi®n nêu lên tin tÑc
local g_curSearchResultType = -1;

local MAXPAGECOUNT 			= 200;				-- ??????200?
local MAXVOTEPAGECOUNT	= 1;					-- ????????1??20??????????5??100??
local MAXCOUNTPERPAGE 	= 20;					-- ??????20?
local LEVEL_LIMIT 			= 10;					-- 10???????

-- ch¤p hành tu¥n tra cùng cø th¬ thao tác loÕi hình
local OPT_VOTE					= 1;					-- ??
local OPT_VIEWVOTE			= 2;					-- ??
local OPT_CHECK_EDIT		= 3;					-- ????
local OPT_CHECK_FABU    = 4;					-- ??
local OPT_CHECK_CHEXIAO = 5;					-- ??
local OPT_CHECK_GUANLI  = 6;					-- ??

-- m£t biên kh±ng ki®n
local BtnPageUpDown = {};
local g_Ctrls = {};

-- th¶i gian phøc h°i tß½ng quan
local g_iLastTime = 0;

local g_Timers = {0, 0, 0, 0, 0, 0}; -- ??????
local TIMER_TAB = 1;							-- tab?     timer????
local TIMER_SEARCH = 2;						-- ??
local TIMER_UPDATE = 3;						-- ??
local TIMER_COMMONBTN = 4;				-- ????
local TIMER_PLAYERBBS = 5;				-- ????

local MIN_TABTIME = 3; --?tab???
local MIN_SEARCHTIME = 10;
local MIN_BTNTIME = 3; --???????? ???
local MIN_UPDATETIME = 3;
local MIN_BBSTIME = 3;

local g_PlayerZhengyouPT_Frame_UnifiedPosition;

function PlayerZhengyouPT_PreLoad()
	this:RegisterEvent("OPEN_WINDOW");														-- ?????????
	this:RegisterEvent("UPDATE_FINDFRIEND_LIST");									-- ????????? or ????????????
	this:RegisterEvent("ZHENGYOUPT_RESPONSE_PLAYERDETAILINFO");  	-- ??????
	this:RegisterEvent("ZHENGYOUPT_RESPONSE_QUERYRESULT");				-- ?????????
	this:RegisterEvent("ZHENGYOUPT_FOCUSROW");										-- ?????????
	this:RegisterEvent("ZHENGYOUPT_RESPONSE_SEARCHPLAYERLIST");  	-- ????
  this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

-- bi¬u hi®n tin tÑc tuyên b¯ kênh loÕi hình
function PlayerZhengyouPT_GetTypeName(eType)
	if PlayerZhengyouPT_IsRealType(eType) then
		return g_Channels[eType];
	end

	if (eType == 6) then
		return "#{ZYPT_081103_108}"		-- "T¯i vßþng nhân khí"
	else
		return "#{ZYPT_081103_007}"		-- “??”?“????”???“??”
	end
end

function PlayerZhengyouPT_GetGenderDesc(eSex)
	if ( 0 == eSex ) then
		return g_Genders[1];
	else
		return g_Genders[2];
	end
end

function PlayerZhengyouPT_GetMarryDesc(iMarry)
	if ( 0 == iMarry ) then
		return g_MarryDesc[1];
	else
		return g_MarryDesc[2];
	end
end

function PlayerZhengyouPT_GetMenpaiName(iMenpai)
	if ( iMenpai >= 0 and iMenpai < 16 ) then
		return g_MenPaiName[iMenpai + 1];
	end
	return "";
end

-- l¤y ðßþc môn phái nhu c¥u miêu tä
function  PlayerZhengyouPT_GetMenpaiNeedDesc(iRet)
	local sDesc = g_Conditions.MenPai[iRet + 1];
	if ( nil ~= sDesc ) then
	    return sDesc;
	else
	    return "";
	end
end

-- l¤y ðßþc tính nhu c¥u miêu tä
function  PlayerZhengyouPT_GetSexyNeedDesc(iRet)
	local sDesc = g_Conditions.Sexy[iRet + 1];
	if ( nil ~= sDesc ) then
	    return sDesc;
	else
	    return "";
	end
end

-- l¤y ðßþc c¤p b§c nhu c¥u miêu tä
function  PlayerZhengyouPT_GetLevelNeedDesc(iRet)
	local sDesc = g_Conditions.Level[iRet + 1];
	if ( nil ~= sDesc ) then
	    return sDesc;
	else
	    return "";
	end
end

-- chinh hæu møc ðích miêu tä
-- ðßa vào: Chinh hæu loÕi hình, møc ðích
function  PlayerZhengyouPT_GetZhengyouMudiDesc(iAdtype, iMudi)
    local iIdx = 0;
    if ( 2 == tonumber(iAdtype) ) then
       PlayerZhengyouPT_Text4:Show();
       iIdx = 1;
       iMudi = iMudi - 1;
    elseif( 3 == tonumber(iAdtype) ) then
       PlayerZhengyouPT_Text4:Show();
       iIdx = 2;
       iMudi = iMudi - 4;
    else
       PlayerZhengyouPT_Text4:Hide();
       return "Chinh hæu giao tª";
    end
	local sDesc = g_Conditions.Mudi[iIdx][iMudi + 1];
	if ( nil ~= sDesc ) then
	    return sDesc;
	else
	    return "Chinh hæu giao tª";
	end
end


function PlayerZhengyouPT_OnLoad()
	BtnPageUpDown = {PlayerZhengyouPT_PageUp, PlayerZhengyouPT_PageDown};
	g_Ctrls = {
		TxtName 	= PlayerZhengyouPT_Info2,     -- ????
		TxtSexy 	= PlayerZhengyouPT_Info3,
		TxtLevel 	= PlayerZhengyouPT_Info4,
		TxtMenpai 	= PlayerZhengyouPT_Info5,

		TxtBangpai 	= PlayerZhengyouPT_Info6,
		TxtMarry 	= PlayerZhengyouPT_Info7,
		TxtFabuTime	= PlayerZhengyouPT_Info8,   -- ????
		TxtShyuTime = PlayerZhengyouPT_Info9,   -- ????

		TxtSexyNeed   = PlayerZhengyouPT_Text1,   -- ????
		TxtLevelNeed  = PlayerZhengyouPT_Text2,
		TxtMenpaiNeed = PlayerZhengyouPT_Text3,
		TxtZhengyouMudi = PlayerZhengyouPT_Text4,

		TxtRenqi1     = PlayerZhengyouPT_Info_1,  -- ????
		TxtRenqi2     = PlayerZhengyouPT_Info_2,
		TxtRenqi3     = PlayerZhengyouPT_Info_3,
		TxtRenqi4     = PlayerZhengyouPT_Info_4,

		CtrlList	  = PlayerZhengyouPT_List,

		BtnChangeInfo = PlayerZhengyouPT_Change,

		TabSearch	  = PlayerZhengyouPT_Tab6,		-- ????

		TxtVoteFull	  = PlayerZhengyouPT_Info12,

		TxtSearchResultTip = PlayerZhengyouPT_ResultInfo,

		Tabs		  = {
						 PlayerZhengyouPT_Tab1,					-- ??
						 PlayerZhengyouPT_Tab2,					-- ????
						 PlayerZhengyouPT_Tab3,					-- ????
						 PlayerZhengyouPT_Tab4,					-- ????
						 PlayerZhengyouPT_Tab5,					-- ????
						 PlayerZhengyouPT_Tab6,					-- ????
						 PlayerZhengyouPT_Tab7,					-- ????
						 },
	};

	g_Ctrls.TxtVoteFull:Hide(); --?????????
	PlayerZhengyouPT_PageHeader:SetText("#{ZYPT_081103_006}");
	PlayerZhengyouPT_LiuYan :Hide();      --??????????????TT:62487
	
	 g_PlayerZhengyouPT_Frame_UnifiedPosition=PlayerZhengyouPT_Frame:GetProperty("UnifiedPosition");
	 
end

-- thông tri k¸ch bän g¯c ði hµ khách ðoan thü k¬ lÕi tin tÑc
function PlayerZhengyouPT_NotifyPlayerDetailInfo(sResult, sMyInfo, sType)
	if ( "ok" ~= sResult ) then
		-- không có bình thß¶ng phän h°i chi tiªt tin tÑc t¡c nhu thanh Không bi¬u hi®n
		PlayerZhengyouPT_CleanDetailInfo();
		PushDebugMessage("Thñc xin l²i, vô thØ ngß¶i ch½i tin tÑc");    -- ????????????
		return;
	end

	-- nªu là ngß¶i ch½i chính mình tuyên b¯ tin tÑc, t¡c bi¬u hi®n'sØa ð±i'cái nút, nªu không che d¤u.
	if ( "myinfo" == sMyInfo ) then
		g_curZhengyouType = tonumber(sType);
		g_Ctrls.BtnChangeInfo:Show();
	else
		g_Ctrls.BtnChangeInfo:Hide();
	end

	local iSexy = FindFriendDataPool:GetDetailInfo("SEX");
	local iMenpai = FindFriendDataPool:GetDetailInfo("MENPAI");
	local iMarry = FindFriendDataPool:GetDetailInfo("MARRY");
	local sFabuTime, sSpareTime = FindFriendDataPool:GetDetailInfo("SENDTIME");
	local iLevelNeed, iMenpaiNeed, iSexyNeed, iZhengyouMudi = FindFriendDataPool:GetDetailInfo("CONDITION");
	local iRenqi1, iRenqi2, iRenqi3, iRenqi4 = FindFriendDataPool:GetDetailInfo("HOTLEVEL");

	g_Ctrls.TxtName:SetText( "#{ZYPT_081103_024}" .. FindFriendDataPool:GetDetailInfo("NAME") );
	g_Ctrls.TxtSexy:SetText( "#{ZYPT_081103_035}" .. PlayerZhengyouPT_GetGenderDesc(iSexy) );
	g_Ctrls.TxtMarry:SetText( "#{ZYPT_081103_027}" .. PlayerZhengyouPT_GetMarryDesc(iMarry) );
	g_Ctrls.TxtLevel:SetText( "#{ZYPT_081103_025}" .. FindFriendDataPool:GetDetailInfo("LEVEL") );
	g_Ctrls.TxtMenpai:SetText( "#{ZYPT_081103_026}" .. PlayerZhengyouPT_GetMenpaiName(iMenpai) );
	g_Ctrls.TxtBangpai:SetText( "#{ZYPT_081103_028}" .. FindFriendDataPool:GetDetailInfo("GUILD") );
	g_Ctrls.TxtFabuTime:SetText( "#{ZYPT_081103_029}" .. sFabuTime );
	g_Ctrls.TxtShyuTime:SetText( "#{ZYPT_081103_030}" .. sSpareTime .."Ngày");

	g_Ctrls.TxtSexyNeed:SetText( "#{ZYPT_081103_035}" .. PlayerZhengyouPT_GetSexyNeedDesc(iSexyNeed) );
	g_Ctrls.TxtLevelNeed:SetText( "#{ZYPT_081103_036}" .. PlayerZhengyouPT_GetLevelNeedDesc(iLevelNeed) );
	g_Ctrls.TxtMenpaiNeed:SetText( "#{ZYPT_081103_037}" .. PlayerZhengyouPT_GetMenpaiNeedDesc(iMenpaiNeed) );
	g_Ctrls.TxtZhengyouMudi:SetText( "Møc ðích: " .. PlayerZhengyouPT_GetZhengyouMudiDesc(sType, iZhengyouMudi) );

	g_Ctrls.TxtRenqi1:SetText( tostring(iRenqi1) );
	g_Ctrls.TxtRenqi2:SetText( tostring(iRenqi2) );
	g_Ctrls.TxtRenqi3:SetText( tostring(iRenqi3) );
	g_Ctrls.TxtRenqi4:SetText( tostring(iRenqi4) );
end

-- thanh Không chinh hæu cØa s± phía bên phäi kh±ng ki®n bi¬u hi®n nµi dung
function  PlayerZhengyouPT_CleanDetailInfo()
	g_Ctrls.TxtName:SetText( "#{ZYPT_081103_024}" );
	g_Ctrls.TxtSexy:SetText( "#{ZYPT_081103_035}" );
	g_Ctrls.TxtMarry:SetText( "#{ZYPT_081103_027}" );
	g_Ctrls.TxtLevel:SetText( "#{ZYPT_081103_025}" );
	g_Ctrls.TxtMenpai:SetText( "#{ZYPT_081103_026}" );
	g_Ctrls.TxtBangpai:SetText( "#{ZYPT_081103_028}" );
	g_Ctrls.TxtFabuTime:SetText( "#{ZYPT_081103_029}" );
	g_Ctrls.TxtShyuTime:SetText( "#{ZYPT_081103_030}" );

	g_Ctrls.TxtSexyNeed:SetText( "#{ZYPT_081103_035}" );
	g_Ctrls.TxtLevelNeed:SetText( "#{ZYPT_081103_036}"  );
	g_Ctrls.TxtMenpaiNeed:SetText( "#{ZYPT_081103_037}"  );
	g_Ctrls.TxtZhengyouMudi:SetText( "" );

	g_Ctrls.TxtRenqi1:SetText( "" );
	g_Ctrls.TxtRenqi2:SetText( "" );
	g_Ctrls.TxtRenqi3:SetText( "" );
	g_Ctrls.TxtRenqi4:SetText( "" );

	g_Ctrls.BtnChangeInfo:Hide();
end

function PlayerZhengyouPT_OnEvent(event)
	--PushDebugMessage("Event : "..event)

	if(event == "OPEN_WINDOW") then
		if( arg0 == "PlayerZhengyouPTWindow") then
			--nªu ðã bi¬u hi®n nên t¡t ði
			if ( this:IsVisible() ) then
			   this:Hide();
			   return;
			end
			CloseWindow("ZhengyouWindow");
			InitAndShowZhengyouWindow();
		end

	elseif(event == "CLOSE_WINDOW") then
		if( arg0 == "PlayerZhengyouPTWindow") then
			if(IsWindowShow("ZhengyouMessage")) then
			 CloseWindow("ZhengyouMessage");
	    end
	    this:Hide();
		end

	elseif(event == "UPDATE_FINDFRIEND_LIST") then
		--PushDebugMessage ("iTotal = "..arg0..", iTotalOfCurPage = "..arg1)
		PlayerZhengyouPT_UpdateFriendList(arg0, arg1);

	elseif (event == "ZHENGYOUPT_RESPONSE_QUERYRESULT") then
		--PushDebugMessage ("sOptType = "..arg0..", sRet = "..arg1..", eType = "..arg2..", iReserve = "..arg3)
	  PlayerZhengyouPT_OnQueryResponse(arg0, arg1, arg2, arg3);			-- ?????????

	elseif ("ZHENGYOUPT_RESPONSE_PLAYERDETAILINFO" 	== event) then
		--PushDebugMessage ("sResult = "..arg0..", sMyInfo = "..arg1..", sType = "..arg2)
	  PlayerZhengyouPT_NotifyPlayerDetailInfo(arg0, arg1, arg2);

	elseif ("ZHENGYOUPT_FOCUSROW" == event) then
		--PushDebugMessage ("iRowIndex = "..arg0..", iPageNo = "..arg1)
	  PlayerZhengyouPT_SetFocusRowAndPageNo(arg0, arg1);						-- ???????

	elseif ("ZHENGYOUPT_RESPONSE_SEARCHPLAYERLIST" == event ) then
		--PushDebugMessage ("sRet = "..arg0..", eType = "..arg2)
		PlayerZhengyouPT_OnSearchPlayerResponse(arg0, arg2); 					-- ?3?????????int?
		
	elseif (event == "ADJEST_UI_POS" ) then
		PlayerZhengyouPT_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		PlayerZhengyouPT_Frame_On_ResetPos()
		
	end

end

-- m¾i b¡t ð¥u hoá ngß¶i ch½i chinh hæu ngôi cao cØa s±
function InitAndShowZhengyouWindow()
	FindFriendDataPool:CleanSearchRetInfo(); --?????????
	PlayerZhengyouPT_UpdateBtnStatus();
	PlayerZhengyouPT_CleanPlayerList(); --???????????????
	PlayerZhengyouPT_SetCurrentTab(6);	-- ????“????”??
	this:Show();

	-- n½i này thïnh c¥u bi¬u hi®n'T¯i vßþng nhân khí'loÕi hình li®t bi¬u
	RequestFindFriendList(g_curChannel, g_curPageIndex); -- 6????1?
end

--ð±i m¾i ngß¶i ch½i li®t bi¬u
function PlayerZhengyouPT_UpdateFriendList(iTotal, iTotalOfCurPage)
	--PushDebugMessage("UpdateFriendList : CurrentChannel = "..g_curChannel)

	PlayerZhengyouPT_CleanPlayerList();

	--cån cÑ thØ loÕi hình ngß¶i ch½i t±ng s¯ tính toán trang s±
	g_totalPlayerCount = iTotal;

	-- m£t khác kênh trang s±
	if (math.mod(g_totalPlayerCount, MAXCOUNTPERPAGE) ~= 0 ) then
		g_totalPageCount = math.floor(g_totalPlayerCount / MAXCOUNTPERPAGE) + 1;
	else
		g_totalPageCount = math.floor(g_totalPlayerCount / MAXCOUNTPERPAGE);
	end

	-- m£t khác kênh nhi«u nh¤t bi¬u hi®n trang s±
	if(g_totalPageCount > MAXPAGECOUNT) then
		g_totalPageCount = MAXPAGECOUNT;
	end

	-- nhân khí kênh trang s±
	if (math.mod(g_totalPlayerCount, MAXCOUNTPERPAGE) ~= 0 ) then
		g_totalVotePageCount = math.floor(g_totalPlayerCount / MAXCOUNTPERPAGE) + 1;
	else
		g_totalVotePageCount = math.floor(g_totalPlayerCount / MAXCOUNTPERPAGE);
	end

	-- nhân khí kênh nhi«u nh¤t bi¬u hi®n trang s±
	if(g_totalVotePageCount > MAXVOTEPAGECOUNT) then
		g_totalVotePageCount = MAXVOTEPAGECOUNT;
	end

	-- l¤y ðßþc trß¾c m£t trang m£t ngß¶i ch½i s¯ lßþng
	local playercount = iTotalOfCurPage;
	local i = 0;
	for i = 0, playercount -1 do
		local iGuid, strName, iGender, iRenqi, iType, iLevel;
		if (g_curChannel ~= 6) then
			-- nªu không phäi'T¯i vßþng nhân khí'kênh, ¤n tuyên b¯ th¶i gian trß¾c sau ðªn bi¬u hi®n
			iGuid, strName, iGender, iRenqi, iType, iLevel = PlayerZhengyouPT_GetPlayerSimpleInfo(i);
		else
			--'nhân khí T¯i vßþng'kênh, dña theo nhân khí cao th¤p trình tñ ðªn bi¬u hi®n
			iGuid, strName, iGender, iRenqi, iType, iLevel = PlayerZhengyouPT_GetPlayerSimpleVoteInfoByPos(i);
		end

		-- ð® 1 li®t: Tính danh
		PlayerZhengyouPT_List:AddNewItem(strName, 0, i);

		-- ð® 2 li®t: LoÕi hình  or c¤p b§c
		if ( 0 == g_curChannel or 5 == g_curChannel or 6 == g_curChannel) then
			-- toàn bµ, tu¥n tra kªt quä, T¯i vßþng nhân khí kênh lý bi¬u hi®n loÕi hình
		  PlayerZhengyouPT_List:AddNewItem(PlayerZhengyouPT_GetTypeName(iType), 1, i);
		else
			-- cø th¬ loÕi hình lý bi¬u hi®n c¤p b§c
		  PlayerZhengyouPT_List:AddNewItem(iLevel, 1, i);
		end

		-- ð® 3 li®t: Tính
		PlayerZhengyouPT_List:AddNewItem(PlayerZhengyouPT_GetGenderDesc(iGender), 2, i);

		-- ð® 4 li®t: Nhân khí (nhân khí phiªu s± là'thöa mãn yêu c¥u', 'ði«u ki®n không t°i', 'yêu c¥u r¤t cao', 'Ngã không có hÑng thú'này 4hÕng  t±ng phiªu s±)
		-- cån cÑ nhân khí thêm d¤u hi®u
		local strRenqi;
		if (iRenqi >= 80) then
			strRenqi = tostring(iRenqi) .. "" .. "#cff0000(ð¥y)";
		elseif ( iRenqi >= 60 ) then
			strRenqi = tostring(iRenqi) .. "" .. "#cff6633(nhi®t)";
		else
			strRenqi = tostring(iRenqi);
		end
		PlayerZhengyouPT_List:AddNewItem(strRenqi, 3, i);
	end

	-- ð±i m¾i phía dß¾i hàm s¯ ngón giæa ð¸nh m¤y cái nút trÕng thái
	PlayerZhengyouPT_UpdateBtnStatus();
end

-- nh§n ðßþc trß¾c m£t trang thßþng ðÆng iIdxcái ngß¶i ch½i bi¬u hi®n tin tÑc (¤n tuyên b¯ th¶i gian trß¾c sau s¡p hàng)
function PlayerZhengyouPT_GetPlayerSimpleInfo(iIdx)
	return FindFriendDataPool:GetSimpleInfoByPos(iIdx);
end

-- nh§n ðßþc trß¾c m£t trang thßþng ðÆng iIdxcái ngß¶i ch½i bi¬u hi®n tin tÑc (¤n ð¥u phiªu s¯ lßþng nhi«u ít s¡p hàng)
function PlayerZhengyouPT_GetPlayerSimpleVoteInfoByPos(iIdx)
	return FindFriendDataPool:GetSimpleVoteInfoByPos(iIdx);
end

-- tr· mình trang
function OnPlayerZhengyouPT_PageUpClicked()
	if not PlayerZhengyouPT_PassTime(TIMER_COMMONBTN, MIN_BTNTIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	g_curPageIndex = g_curPageIndex - 1;
	PlayerZhengyouPT_UpdateBtnStatus();
	if ( g_curPageIndex < 1 ) then
		g_curPageIndex = 1;
	end

	RequestFindFriendList(g_curChannel, g_curPageIndex);	-- ???????????????
end

function OnPlayerZhengyouPT_PageDownClicked()
	if not PlayerZhengyouPT_PassTime(TIMER_COMMONBTN, MIN_BTNTIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	g_curPageIndex = g_curPageIndex + 1;
	PlayerZhengyouPT_UpdateBtnStatus();

	RequestFindFriendList(g_curChannel, g_curPageIndex);	-- ???????????????
end

-- ð±i m¾i'trang ð¥u', 'mÕt trang', 'ti«n mµt t¶', 'sau mµt t¶'này 4 cái cái nút cùng s¯ trang bi¬u hi®n trÕng thái
function PlayerZhengyouPT_UpdateBtnStatus()
	-- nhân khí kênh
	if (g_curChannel == 6) then
		-- trß¾c m£t ð® 1 trang: C¤m dùng'ti«n mµt t¶', 'trang ð¥u'
		if( g_curPageIndex <= 1 ) then
			BtnPageUpDown[1]:Disable();
			PlayerZhengyouPT_FirstPage:Disable();
		end

		-- trß¾c m£t cu¯i cùng mµt t¶: C¤m dùng'sau mµt t¶', 'mÕt trang'
		if( g_curPageIndex >= g_totalVotePageCount ) then
			BtnPageUpDown[2]:Disable();
			PlayerZhengyouPT_LastPage:Disable();
		end

		-- trß¾c m£t không phäi ð® 1 trang: Kích hoÕt'ti«n mµt t¶', 'trang ð¥u'
		if (g_curPageIndex > 1 ) then
			BtnPageUpDown[1]:Enable();
			PlayerZhengyouPT_FirstPage:Enable();
		end

		-- trß¾c m£t không phäi cu¯i cùng mµt t¶: Kích hoÕt'sau mµt t¶', 'mÕt trang'
		if (g_curPageIndex < g_totalVotePageCount ) then
			BtnPageUpDown[2]:Enable();
			PlayerZhengyouPT_LastPage:Enable();
		end

		local curPage = g_curPageIndex;
		if ( curPage > g_totalVotePageCount ) then
			curPage = g_totalVotePageCount;
		end

		-- ð±i m¾i Amountkh±ng ki®n bi¬u hi®n Ðích'trß¾c m£t trang /t¤t cä trang'
		PlayerZhengyouPT_Amount:SetText(curPage.."/"..g_totalVotePageCount);

		-- ð±i m¾i GotoEditBoxkh±ng ki®n bi¬u hi®n c¥n ði trß¾c s¯ trang
		PlayerZhengyouPT_GotoEditBox:SetText(tostring(g_curPageIndex));

	-- m£t khác kênh
	else
		-- trß¾c m£t ð® 1 trang: C¤m dùng'ti«n mµt t¶', 'trang ð¥u'
		if( g_curPageIndex <= 1 ) then
			BtnPageUpDown[1]:Disable();
			PlayerZhengyouPT_FirstPage:Disable();
		end

		-- trß¾c m£t cu¯i cùng mµt t¶: C¤m dùng'sau mµt t¶', 'mÕt trang'
		if( g_curPageIndex >= g_totalPageCount ) then
			BtnPageUpDown[2]:Disable();
			PlayerZhengyouPT_LastPage:Disable();
		end

		-- trß¾c m£t không phäi ð® 1 trang: Kích hoÕt'ti«n mµt t¶', 'trang ð¥u'
		if (g_curPageIndex > 1 ) then
			BtnPageUpDown[1]:Enable();
			PlayerZhengyouPT_FirstPage:Enable();
		end

		-- trß¾c m£t không phäi cu¯i cùng mµt t¶: Kích hoÕt'sau mµt t¶', 'mÕt trang'
		if (g_curPageIndex < g_totalPageCount ) then
			BtnPageUpDown[2]:Enable();
			PlayerZhengyouPT_LastPage:Enable();
		end

		local curPage = g_curPageIndex;
		if ( curPage > g_totalPageCount ) then
			curPage = g_totalPageCount;
		end

		-- ð±i m¾i Amountkh±ng ki®n bi¬u hi®n Ðích'trß¾c m£t trang /t¤t cä trang'
		PlayerZhengyouPT_Amount:SetText(curPage.."/"..g_totalPageCount);

		-- ð±i m¾i GotoEditBoxkh±ng ki®n bi¬u hi®n c¥n ði trß¾c s¯ trang
		PlayerZhengyouPT_GotoEditBox:SetText(tostring(g_curPageIndex));
	end
end

function PlayerZhengyouPT_PassTime(iIdx, iSeconds)
   local iCur = FindFriendDataPool:GetTickCount();
   if ( iCur - g_Timers[iIdx] < iSeconds * 1000) then
      return false;
   else
      g_Timers[iIdx] = iCur;
   	  return true;
   end
end

-- lña ch÷n khác nhau nhãn bi¬u hi®n ,  n½i này Ñng v¾i diên khi, phòng ng×a liên tøc ði¬m ðánh
function PlayerZhengyouPT_ChannalChange(iChannel)
	-- ði¬m ðánh trß¾c m£t lña ch÷n nhãn hÆn là vô thao tác
	if (g_curChannel == iChannel) then
		return;
	end

	-- không th¬ qua t¥n c¡t nhãn
	if not PlayerZhengyouPT_PassTime(TIMER_TAB, MIN_TABTIME) then
		--PlayerZhengyouPT_SetCurrentTab(g_curChannel);
		-- lña ch÷n trß¾c m£t kênh
		g_Ctrls.Tabs[g_curChannel + 1]:SetCheck(1);
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	PlayerZhengyouPT_CleanPlayerList();

	-- ði¬m ðªn tu¥n tra tabkhi Ñng v¾i rõ ràng li®t bi¬u nhßng không ð« c§p t¾i giao thïnh c¥u
	--if ( 5 == iChannel ) then
	   --return;
	--end

	g_curChannel 			= iChannel;
	g_curPageIndex 		= 1;
	g_totalPageCount 	= 0;
	g_totalVotePageCount = 0;

	PlayerZhengyouPT_UpdateBtnStatus(); --????????????

	PlayerZhengyouPT_SetCurrentTab(iChannel);

	RequestFindFriendList(g_curChannel, g_curPageIndex);	-- ???????????????
end

-- toàn bµ trÕng thái hÕ Tá Khai'tuyên b¯'tin tÑc m£t biên, · cø th¬ loÕi hình nhãn hÕ Tá Khai ði«u ki®n ð£t ra m£t biên
function OnPlayerZhengyouPT_FabuClicked()
	local level = Player:GetData("LEVEL");
	if level < LEVEL_LIMIT then
		PushDebugMessage("R¤t tiªc, c¥n ðÕt ðªn c¤p " .. LEVEL_LIMIT .. " c¤p m¾i ðßþc công b¯ " .. PlayerZhengyouPT_GetTypeName(g_curChannel) .. "Thông tin");
		return;
	end
	-- lña ch÷n cø th¬ loÕi hình t¡c trñc tiªp tu¥n tra hay không thöa mãn tuyên b¯ ði«u ki®n, nªu không Tá Khai loÕi hình lña ch÷n m£t biên
	if ( not PlayerZhengyouPT_SendCheckRequest(g_curChannel, OPT_CHECK_FABU) ) then
		OpenWindow("ZhengyouInfoFabu_fabu"); --?????????
	end
end

-- toàn bµ trÕng thái hÕ Tá Khai'huÖ bö'tin tÑc m£t biên, · cø th¬ loÕi hình nhãn hÕ Tá Khai ði«u ki®n ð£t ra m£t biên
function OnPlayerZhengyouPT_ChexiaoClicked()
	if ( not PlayerZhengyouPT_SendCheckRequest(g_curChannel, OPT_CHECK_CHEXIAO) ) then
		OpenWindow("ZhengyouInfoFabu_chexiao");	--?????????
	end
end

-- toàn bµ trÕng thái hÕ Tá Khai'quän lý'tin tÑc m£t biên, · cø th¬ loÕi hình nhãn hÕ Tá Khai ði«u ki®n ð£t ra m£t biên
function OnPlayerZhengyouPT_GuanliClicked()
	if not PlayerZhengyouPT_PassTime(TIMER_COMMONBTN, MIN_BTNTIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	if ( not PlayerZhengyouPT_SendCheckRequest(g_curChannel, OPT_CHECK_GUANLI) ) then
		OpenWindow("ZhengyouInfoFabu_guanli");	--?????????
	end
end

-- ch¤p hành tuyên b¯, huÖ bö ho£c quän lý thïnh c¥u
-- eType: Chinh hæu loÕi hình
-- opt  : Ch¤p hành thïnh c¥u loÕi hình: Tuyên b¯, huÖ bö , quän lý
function PlayerZhengyouPT_SendCheckRequest(eType, opt)
	if (not PlayerZhengyouPT_IsRealType(eType) ) then
	    return false;
	end

	-- gæi ði cø th¬ tu¥n tra thïnh c¥u
	FindFriendQuery(opt, eType, g_curChannel);
	return true;
end

-- ngß¶i ch½i xác nh§n phäi huÖ bö
function PlayerZhengyouPT_MessageChexiaoOK(eType)
	RequestDeleteFindFriendInfo(tonumber(eType), g_curChannel);
end

function PlayerZhengyouPT_MessageChexiaoCancel()

end

-- ch¤p hành thao tác t£ng lÕi xØ lý
function PlayerZhengyouPT_OnQueryResponse(sOptType, sRet, eType, iReserve)
	local iType = tonumber(eType);
	if ( nil == iType ) then
	    PushDebugMessage("Chinh hæu thao tác quay tr· v« sai l¥m tin tÑc");
	    return;
	end

	-- quän lý
	if ( "check_guanli" == sOptType ) then
	    if ( "ok" == sRet ) then
				-- ð¸nh v¸ ðªn quän lý tß½ng Ñng loÕi hình nhãn
				PlayerZhengyouPT_SetCurrentTab(iType);
	    elseif ( "noinfo" == sRet ) then
	      PushDebugMessage("#{ZYPT_081103_068}" .. PlayerZhengyouPT_GetTypeName(iType) .. "#{ZYPT_081103_073}");
	    end

	-- hay không có th¬ huÖ bö
	elseif ( "check_chexiao" == sOptType ) then
	    if ("sure"  == sRet ) then -- ??????
	      MessageBoxCommon("#{ZYPT_081103_101}", "#{ZYPT_081103_070}" .. PlayerZhengyouPT_GetTypeName(iType) .. "#{ZYPT_081103_071}",
				"PlayerZhengyouPT", "MessageChexiaoOK(" .. iType .. ")", "MessageChexiaoCancel()");
	    elseif ("noinfo" == sRet) then
	      PushDebugMessage("#{ZYPT_081103_068}" .. PlayerZhengyouPT_GetTypeName(iType) .. "#{ZYPT_081103_069}");
	    end

	-- hay không có th¬ tuyên b¯
	elseif ( "check_fabu" == sOptType ) then
	    if ( "ok" == sRet) then
	      --PushDebugMessage("nêu lên tuyên b¯ ði«u ki®n");
	    elseif ( "in24hours" == sRet ) then
	      PushDebugMessage("#{ZYPT_081103_060}" .. PlayerZhengyouPT_GetTypeName(iType) .. "#{ZYPT_081103_061}");
	    elseif ( "exist" == sRet ) then
	      PushDebugMessage("#{ZYPT_081103_058}" .. PlayerZhengyouPT_GetTypeName(iType) .. "#{ZYPT_081103_059}");
	    elseif ( "full" == sRet ) then
	      PushDebugMessage("#{ZYPT_081103_062}" .. PlayerZhengyouPT_GetTypeName(iType) .. "#{ZYPT_081103_063}");
	    end

	-- tuyên b¯
	elseif ( "fabu" == sOptType ) then
		if ( "ok" == sRet ) then
		  PushDebugMessage("#{ZYPT_081103_106}" .. PlayerZhengyouPT_GetTypeName(iType) .. "#{ZYPT_081103_107}");    -- ???????
		  -- tuyên b¯ sau, c¡t ðªn tuyên b¯ loÕi hình ð¯i Ñng kênh
		  PlayerZhengyouPT_SetCurrentTab(iType);
		end

	-- xem xét
	elseif ("view_vote" == sOptType) then
		if ( "noinfo" == sRet ) then
		  PushDebugMessage("Thñc xin l²i, các hÕ phäi ð¥u phiªu tin tÑc không t°n tÕi.");		-- ?????????
		end

	-- ð¥u phiªu
  elseif ("vote" == sOptType) then
    if ("done" == sRet) then
      PushDebugMessage("#{ZYPT_081103_080}"); --("Thñc xin l²i, các hÕ ðã mµt v¯n mµt l¶i ði«u tin tÑc ð¥u qua phiªu, không c¥n lÕi ð¥u phiªu.");
    elseif("full" == sRet) then
      PushDebugMessage("#{ZYPT_081103_079}"); --("Thñc xin l²i, bän ði«u tin tÑc ð¥u phiªu nhân s¯ ðã ð¥y, không th¬ tiªn hành ð¥u phiªu.");
		elseif("ok" == sRet) then
		  -- nªu là · tu¥n tra kªt quä kênh, thiªt tabcùng c¤p nêu lên
		  -- chú ý: T¯i vßþng nhân khí kênh không thiªt Tab, ð¥u phiªu sau vçn bi¬u hi®n T¯i vßþng nhân khí trang m£t! ! !
      if (g_curChannel == 5) then
        PlayerZhengyouPT_SetCurrentTab(iType); 		-- ?????????????????????????????
      end

		  local sVoteOkTip = string.format("Các hÕ ðã bö phiêu cho %s thành công", FindFriendDataPool:GetDetailInfo("NAME") );
		  PushDebugMessage( sVoteOkTip );
    end

  -- huÖ bö
  elseif ("delete" == sOptType) then
	  if( "ok" == sRet ) then
	  	-- huÖ bö sau, c¡t ðªn tuyên b¯ loÕi hình ð¯i Ñng kênh
    	PlayerZhengyouPT_SetCurrentTab(iType);
	    PushDebugMessage("Các hÕ thành công huÖ bö " .. PlayerZhengyouPT_GetTypeName(iType) .. "#{ZYPT_081103_107}");
	  end

	-- sØa ð±i chinh hæu yêu c¥u
	elseif ("editcondition" == sOptType ) then
		if( "ok" == sRet ) then
			-- sØa ð±i chinh hæu yêu c¥u sau, c¡t ðªn tuyên b¯ loÕi hình ð¯i Ñng kênh
    	PlayerZhengyouPT_SetCurrentTab(iType);
	    PushDebugMessage("SØa chæa tin tÑc thành công");
	  end
	end

end


	--*****************************************
	--CEGUIcó mµt ch² viªt không hþp ð¬ ý ð¸a phß½ng (Bug? ). . . . Làm cho nhi«u li®t li®t bi¬u thiªt trí thuµc tính tình hình ð£c bi®t lúc ¤y xu¤t hi®n mµt ít sai l¥m. . . .
	--cø th¬ Vi:
	--· XMLtrung c¤p nhi«u li®t li®t bi¬u ph¯i trí ColumnsSizable=True. . . . S¨ thiªt trí nên kh±ng ki®n ColumnsSizable=True. . . . Còn có th¬ thiªt trí này t¤t cä li®t ColumnsSizable=True. . . .
	--có chút nhi«u li®t li®t bi¬u nhß bän cØa s± c¥n · k¸ch bän g¯c trung ðµng thái sáp nh§p li®t. . . . Lúc này XMLtrung ph¯i trí ColumnsSizable=Truechï biªt thiªt trí nên kh±ng ki®n ColumnsSizable=True. . . . S¨ không thiªt trí li®t ColumnsSizable=True(b·i vì lúc ¤y mµt cái li®t ð«u không có). . . .
	--b·i v§y · k¸ch bän g¯c trung ðµng thái sáp nh§p li®t sau li®t ColumnsSizableb·i vì không b¸ thiªt trí qua s¨ không là True. . . .
	--nªu nghî mu¯n · ðµng thái sáp nh§p li®t sau · k¸ch bän g¯c lý Tái mµt l¥n næa c¤p nhi«u li®t li®t bi¬u thiªt trí ColumnsSizable=Truecûng không ðßþc. . . .
	--b·i vì thiªt trí nên thuµc tính giá tr¸ tình hình ð£c bi®t lúc ¤y phán ðoán hay không cùng trß¾c m£t nên thuµc tính giá tr¸ l¤y mµt. . . . Nªu l¤y mµt li«n trñc tiªp phän h°i. . . . Mà nên kh±ng ki®n ColumnsSizable· m¾i b¡t ð¥u hoá XMLth¶i ði¬m b¸ thiªt thành Truecho nên hµi trñc tiªp phän h°i. . . . Cûng s¨ không s¨ cho nó li®t thiªt trí nên thuµc tính. . . .
	--b·i v§y nªu nghî mu¯n ðµng thái sáp nh§p li®t li«n c¥n · ðµng thái sáp nh§p sau Tái thiªt trí cùng li®t có quan h® thuµc tính. . . . Ð°ng th¶i · XMLtrung không th¬ v¾i cùng li®t có quan h® thuµc tính tiªn hành thiªt trí. . . .
	--*****************************************

	-- chú: Bên trên giäi thích dçn tñ AutoSearch. Lua, n½i này nªm thØ · k¸ch bän g¯c lý trß¾c thiªt trí thành chính mình phäi thiªt trí thành thuµc tính giá tr¸ tß½ng phän giá tr¸, Tái thiªt trí thành møc tiêu giá tr¸, chÑng minh là ðßþc không Ðích. By cuiyinjie 2008 -10-29
  -- chú ý phäi trß¾c thuyên chuy¬n thØ hàm s¯ Tái hß¾ng listctrllý sáp nh§p, nªu không hµi san ðiªu 1 li®t tin tÑc.
-- kích hoÕt chï ð¸nh nhãn
function PlayerZhengyouPT_SetCurrentTab(iTab)
	local sText = "#{ZYPT_081103_014}"; --"LoÕi hình";

	-- kênh loÕi hình Vi 1, 2, 3, 4 khi bi¬u hi®n'c¤p b§c', 0, 5, 6 khi bi¬u hi®n'loÕi hình'.
	if ( iTab > 0 and iTab < 5 ) then
		sText = "C¤p b§c";
	end

	g_Ctrls.CtrlList:SetProperty("ColumnsSizable", "True");
	g_Ctrls.CtrlList:SetProperty("ColumnsMovable", "True");
	g_Ctrls.CtrlList:SetProperty("ColumnsAdjust", "False");

	PlayerZhengyouPT_CleanPlayerList(); --????????????????
	g_Ctrls.CtrlList:RemoveColumnByPos(1);
	g_Ctrls.CtrlList:InsertColumn(sText, 1, 0.23, 1);

	g_Ctrls.CtrlList:SetProperty("ColumnsSizable", "False");
	g_Ctrls.CtrlList:SetProperty("ColumnsMovable", "False");
	g_Ctrls.CtrlList:SetProperty("ColumnsAdjust", "True");

	if ( iTab >= 0 and iTab < g_totalChannelCount ) then
		-- lña ch÷n trß¾c m£t kênh
    g_Ctrls.Tabs[iTab + 1]:SetCheck(1);
    g_curChannel = iTab;
  end

	PlayerZhengyouPT_UpdateSearchTip();
end

-- hay không cø th¬ loÕi hình
function PlayerZhengyouPT_IsRealType(eType)
  local iType = tonumber(eType);
	if ( nil == iType ) then
	  PushDebugMessage("Chinh hæu thao tác quay tr· v« sai l¥m tin tÑc");
	end

	-- kênh loÕi hình Vi 1, 2, 3, 4 Vi hþp pháp, 0——'toàn bµ', 5——'tu¥n tra kªt quä', 6——'T¯i vßþng nhân khí'không thuµc loÕi cø th¬ kênh loÕi hình
  if ( iType > 0 and iType < 5 ) then
    return true;
  end

  return false;
end

-- li®t bi¬u trúng tuy¬n trÕch m² mµt hàng tß½ng Ñng hàm s¯
function PlayerZhengyouPT_List_OnSelectionChanged()
	local nSel = PlayerZhengyouPT_List:GetSelectItem();	-- ???????
	local nSearchTab = g_Ctrls.TabSearch:GetCheck();		-- ???????

	if ( nSel < 0 ) then
		return;
	else
		-- nªu là ngß¶i khí kênh, t¡c theo ¤n nhân khí s¡p hàng nhân khí tin tÑc li®t bi¬u trung thïnh c¥u s¯ li®u.
		-- m£t khác kênh t¡c theo ðúng hÕn gian s¡p hàng nguyên thüy s¯ li®u li®t bi¬u trung thïnh c¥u s¯ li®u.
		RequestFindFriendDetailInfo(nSel, nSearchTab, g_curChannel);	 -- ??c++???,??????????????????????????????
	end
end

-- thiªt trí lña ch÷n ði cùng trß¾c m£t trang hào
function PlayerZhengyouPT_SetFocusRowAndPageNo(iRowIndex, iPageNo)
	local iRow = tonumber(iRowIndex);
	if (PlayerZhengyouPT_List:GetItemCount() > iRow) then
		PlayerZhengyouPT_List:SetSelectItem(iRow);
	end
	g_curPageIndex = tonumber(iPageNo);
	PlayerZhengyouPT_UpdateBtnStatus();
end

function PlayerZhengyouPT_CleanPlayerList()
	PlayerZhengyouPT_List:RemoveAllItem();
	PlayerZhengyouPT_CleanDetailInfo();
end

-- Tá Khai'tra tìm'ði«u ki®n m£t biên
function OnPlayerZhengyouPT_ChazhaoClicked()

	if not PlayerZhengyouPT_PassTime(TIMER_SEARCH, MIN_SEARCHTIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	OpenWindow("ZhengyouSearch" .. g_curChannel);
end

-- Tá Khai ð¥u phiªu xem xét m£t biên
function OnPlayerZhengyouPT_Chakan1Clicked(iVoteViewId)
	if not PlayerZhengyouPT_PassTime(TIMER_TAB, MIN_TABTIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	if( iVoteViewId < 0 or iVoteViewId > 3 ) then
		return;
	end

	PlayerZhengyouPT_CloseOtherWindow();

	local  nRowIndex =  PlayerZhengyouPT_List:GetSelectItem();
	if (nRowIndex < 0 ) then
   		return;
    end
    --local nSearchTab = g_Ctrls.TabSearch:GetCheck();
  local nSearchTab = g_curChannel;
	RequestVoteFindFriendInfo( OPT_VIEWVOTE, nRowIndex, iVoteViewId , nSearchTab);
end

-- ð¥u phiªu
-- iSel : 0 ~ 3
function PlayerZhengyouPT_Toupiao(iSel)

	-- ch¶ ði¬m ðánh nêu lên
	if not PlayerZhengyouPT_PassTime(TIMER_COMMONBTN, MIN_TABTIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	local nSel = PlayerZhengyouPT_List:GetSelectItem();
	if ( nSel < 0 ) then
	PushDebugMessage("Xin trß¾c theo bên trái lña ch÷n mµt cái tin tÑc tuyên b¯ ngß¶i.");
	return;
	end

	local szName = FindFriendDataPool:GetDetailInfo("NAME");
	local player = Player:GetName();
	if(szName == player) then
		PushDebugMessage("Không th¬ c¤p chính mình ð¥u phiªu.");
		return;
	end

	if ( iSel < 0 or iSel > 3 ) then
		return;
	end

	-- gæi ði ð¥u phiªu thïnh c¥u
	local  nRowIndex =  PlayerZhengyouPT_List:GetSelectItem();
	if (nRowIndex < 0 ) then
		return;
	end

	--local nSearchTab = g_Ctrls.TabSearch:GetCheck();
	local nSearchTab = g_curChannel;
	RequestVoteFindFriendInfo( OPT_VOTE, nRowIndex, iSel , nSearchTab);
end

-- sØa ð±i ngß¶i ch½i chinh hæu yêu c¥u
function PlayerZhengyouPT_Change_OnClick()
	if not PlayerZhengyouPT_PassTime(TIMER_COMMONBTN, MIN_TABTIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	FindFriendQuery(OPT_CHECK_EDIT, g_curZhengyouType, g_curChannel);
end

-- tu¥n tra kªt quä xØ lý
function PlayerZhengyouPT_OnSearchPlayerResponse(sRet, eType)
   local iType = tonumber(eType);
   if ( "ok" ==  sRet ) then
      g_Ctrls.TxtSearchResultTip:SetText(PlayerZhengyouPT_GetTypeName(iType) .. "#{ZYPT_081103_012}");   -- ???????ok???????????
      --g_Ctrls. TabSearch: SetCheck(1); -- lña ch÷n tra tìm kªt quä nhãn
   		PlayerZhengyouPT_CleanPlayerList();
   		g_curChannel 		= 5;
   		g_curPageIndex   = 1;
	    g_totalPageCount = 1;												-- ???1?
	    g_totalVotePageCount = 1;
	    PlayerZhengyouPT_SetCurrentTab(5); 					-- ????????
      PlayerZhengyouPT_ShowSearchPlayerResult();
      PlayerZhengyouPT_UpdateBtnStatus();
      PlayerZhengyouPT_UpdateSearchTip();
   elseif( "noinfo" == sRet ) then
      PushDebugMessage("Không có tìm ðßþc phù hþp ði«u ki®n ngß¶i ch½i.");
   end
end

-- bi¬u hi®n tra tìm ngß¶i ch½i kªt quä
function PlayerZhengyouPT_ShowSearchPlayerResult()
  local iCount = FindFriendDataPool:GetSearchRetInfoNum();
  local i = 0;
	for i = 0, iCount -1 do
		local iGuid, strName, iGender, iRenqi, iType, iLevel = FindFriendDataPool:GetSearchRetInfoByPos(i);
		PlayerZhengyouPT_List:AddNewItem(strName, 0, i);
		PlayerZhengyouPT_List:AddNewItem(PlayerZhengyouPT_GetTypeName(iType), 1, i);
		PlayerZhengyouPT_List:AddNewItem(PlayerZhengyouPT_GetGenderDesc(iGender), 2, i);
		PlayerZhengyouPT_List:AddNewItem(iRenqi, 3, i);
	end
end

-- xem xét ngß¶i ch½i tß li®u
function PlayerZhengyouPT_View_OnClick()

  local nSel = PlayerZhengyouPT_List:GetSelectItem();
  if ( nSel < 0 ) then
  	PushDebugMessage("Xin trß¾c theo bên trái lña ch÷n mµt cái tin tÑc tuyên b¯ ngß¶i.");
		return;
  end

  -- ðóng cØa t¤t cä ðã Tá Khai nh¸ c¤p chinh hæu m£t biên
  CloseWindow("VotedPlayer");
  PlayerZhengyouPT_CloseOtherWindow();

	-- cån cÑ ngß¶i ch½i tên t¾i l¤y tß li®u
  local szName = FindFriendDataPool:GetDetailInfo("NAME");
	if(nil ~= szName) then
		if( Friend:IsPlayerIsFriend( szName ) == 1 ) then
			local nGroup,nIndex;
			nGroup,nIndex = DataPool:GetFriendByName( szName );
			DataPool:ShowFriendInfo( szName );
		else
			DataPool:ShowChatInfo( szName );
		end
	end
end

function PlayerZhengyouPT_CloseOtherWindow()
   local OtherWindows = {
   		"ZhengyouInfoFabu",
   		"ZhengyouYaoqiu",
   		"ZhengyouSearch",
   };
   local i = 1;
   for i = 1, table.getn( OtherWindows ) do
      CloseWindow( OtherWindows[i] );
   end
end

-- kªt các hÕ ngß¶i ch½i
function PlayerZhengyouPT_Jieshi_OnClick()
	--thñc xin l²i, các hÕ không th¬ cùng chính mình kªt các hÕ.
	--các hÕ v×a m¾i ðã cùng nên ngß¶i ch½i kªt các hÕ qua, xin · lâm th¶i các hÕ t¯t li®t bi¬u trung tra tìm.
	--nên ngß¶i ch½i ðã · các hÕ c×u nhân li®t bi¬u trung, không th¬ kªt các hÕ.
	--nên ngß¶i ch½i ðã · các hÕ th§t là t¯t hæu li®t bi¬u trung, xin · các hÕ t¯t li®t bi¬u trung tra tìm.
	--nên ngß¶i ch½i ðã · các hÕ lâm th¶i các hÕ t¯t li®t bi¬u trung, xin · lâm th¶i các hÕ t¯t li®t bi¬u trung tra tìm.
	--kªt các hÕ thành công, các hÕ ðã s¨ nên ngß¶i ch½i gia nh§p lâm th¶i các hÕ t¯t li®t bi¬u.
	--ngß¶i ch½i XXXth¤y ðßþc các hÕ tuyên b¯ tìm các hÕ tråm nåm tin tÑc, mu¯n cùng các hÕ kªt các hÕ, ðã · các hÕ lâm th¶i các hÕ t¯t li®t bi¬u trung.

	local nSel = PlayerZhengyouPT_List:GetSelectItem();
	if ( nSel < 0 ) then
	PushDebugMessage("Xin trß¾c theo bên trái lña ch÷n mµt cái tin tÑc tuyên b¯ ngß¶i.");
	return;      --??????????????
	end

  -- ð¥u tiên phán ðoán hay không chính mình
  local owner = FindFriendDataPool:GetDetailInfo("NAME");
	local player = Player:GetName();
	if(owner == player) then
		PushDebugMessage("#{ZYPT_081103_046}"); --("Thñc xin l²i, các hÕ không th¬ cùng chính mình kªt các hÕ.");
		return;
	end

	--  phán ðoán hay không c×u nhân
	local currentList = 6; -- ??
	local friendnumber = DataPool:GetFriendNumber( tonumber( currentList ) );
	local index = 0;
	while index < friendnumber  do
		local name =  DataPool:GetFriend( currentList, tonumber( index ), "NAME" );
		if (name == owner) then
		    PushDebugMessage("#{ZYPT_081103_048}"); --("Nên ngß¶i ch½i ðã · các hÕ c×u nhân li®t bi¬u trung, không th¬ kªt các hÕ.");
			return;
		end
		index = index + 1;
	end

	--  phán ðoán hay không s± ðen
	local currentList = 5; -- ???
	local friendnumber = DataPool:GetFriendNumber( tonumber( currentList ) );
	local index = 0;
	while index < friendnumber  do
		local name =  DataPool:GetFriend( currentList, tonumber( index ), "NAME" );
		if (name == owner) then
		    PushDebugMessage("Nên ngß¶i ch½i ðã · các hÕ s± ðen trung, không th¬ kªt các hÕ.");
			return;
		end
		index = index + 1;
	end

	-- phán ðoán hay không · lâm th¶i các hÕ t¯t li®t bi¬u
	currentList = 8; -- temp friend
	friendnumber = DataPool:GetFriendNumber( tonumber( currentList ) );
	index = 0;
	while index < friendnumber  do
		local name =  DataPool:GetFriend( currentList, tonumber( index ), "NAME" );
		if (name == owner) then
		    PushDebugMessage("#{ZYPT_081103_050}"); --("Nên ngß¶i ch½i ðã · các hÕ lâm th¶i các hÕ t¯t li®t bi¬u trung, xin · lâm th¶i các hÕ t¯t li®t bi¬u trung tra tìm.");
			return;
		end
		index = index + 1;
	end

	-- phán ðoán hay không các hÕ t¯t
	local iTmp = 1;
	for iTmp = 1, 4 do
	  currentList = iTmp; -- friend
	 	friendnumber = DataPool:GetFriendNumber( tonumber( currentList ) );
	 	index = 0;
	 	while index < friendnumber  do
	 		local name =  DataPool:GetFriend( currentList, tonumber( index ), "NAME" );
	 		if (name == owner) then
	 		    PushDebugMessage("#{ZYPT_081103_049}"); --("Nên ngß¶i ch½i ðã · các hÕ th§t là t¯t hæu li®t bi¬u trung, xin · các hÕ t¯t li®t bi¬u trung tra tìm.");
	 			return;
	 		end
	 		index = index + 1;
	  end
	end

	-- ðem ð¯i phß½ng gia nh§p chính mình lâm th¶i các hÕ t¯t li®t bi¬u
	DataPool:AddFriend(8, owner);
	PushDebugMessage("#{ZYPT_081103_051}"); --?????????????????????
	-- gæi ði bßu ki®n
	local iAdType = FindFriendDataPool:GetDetailInfo("ADTYPE");
	local sType = g_TypesDesc[iAdType];
	if ( nil == sType ) then sType = ""; end

	DataPool:ZhengYouOpenMail( owner,"Xin chào, tÕi hÕ th¤y các hÕ tuyên b¯ " .. sType .. "tin kªt bÕn nên mu¯n kªt giao!" );

end

-- · c¡t nhãn khi xØ lý tu¥n tra kªt quä cùng ngß¶i ch½i li®t bi¬u cØa s± l¾n nhö
function  PlayerZhengyouPT_UpdateSearchTip()
	-- vô nêu lên khi ngß¶i ch½i li®t bi¬u top = 23, height = 272
	-- <Property Name="UnifiedPosition" Value="{{0.000000,1.000000},{0.000000,23.000000}" />
	-- <Property Name="AbsoluteSize" Value="w:442 h:272" />
	-- có nêu lên khi
	--<Property Name="UnifiedPosition" Value="{{0.000000,1.000000},{0.000000,47.000000}" />
	--<Property Name="AbsoluteSize" Value="w:442 h:248" />
	if ( 5 == g_curChannel ) then				-- “????”?????????
		--PlayerZhengyouPT_Result:Show();
		g_Ctrls.CtrlList:SetProperty("UnifiedPosition", "{{0.000000,1.000000},{0.000000,47.000000}");
		g_Ctrls.CtrlList:SetProperty("AbsoluteSize", "w:442 h:248");
	else																-- ???????????
		--PlayerZhengyouPT_Result:Hide();
		g_Ctrls.CtrlList:SetProperty("UnifiedPosition", "{{0.000000,1.000000},{0.000000,23.000000}");
		g_Ctrls.CtrlList:SetProperty("AbsoluteSize", "w:442 h:272");
	end
end

-- näy sinh cái m¾i
function OnPlayerZhengyouPT_RefreshClicked()
	if not PlayerZhengyouPT_PassTime(TIMER_UPDATE, MIN_UPDATETIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	if (g_curChannel == 5) then      --?????????
		return;
	end

	PlayerZhengyouPT_UpdateBtnStatus();
	if ( g_curPageIndex < 1 ) then
		g_curPageIndex = 1;
	end

	RequestFindFriendList(g_curChannel, g_curPageIndex);	-- ???????????????
end

-- ði trß¾c
function OnPlayerZhengyouPT_GotoClicked()
	if not PlayerZhengyouPT_PassTime(TIMER_COMMONBTN, MIN_TABTIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	local nPage = PlayerZhengyouPT_GotoEditBox:GetText();
	if(nPage~=nil and tonumber(nPage)~=nil) then
		if (g_curChannel == 6) then															-- ????
			if (tonumber(nPage)>g_totalVotePageCount or tonumber(nPage) < 1) then
				PushDebugMessage("Xin ðßa vào chính xác trang s±.")
			else
				g_curPageIndex = tonumber(nPage);
				PlayerZhengyouPT_UpdateBtnStatus();
				RequestFindFriendList(g_curChannel, g_curPageIndex);	-- ???????????????
			end
		else																										-- ????
			if (tonumber(nPage)>g_totalPageCount or tonumber(nPage) < 1) then
				PushDebugMessage("Xin ðßa vào chính xác trang s±.")
			else
				g_curPageIndex = tonumber(nPage);
				PlayerZhengyouPT_UpdateBtnStatus();
				RequestFindFriendList(g_curChannel, g_curPageIndex);	-- ???????????????
			end
		end
	end
end

-- trang ð¥u
function OnPlayerZhengyouPT_FirstPageClicked()
	if not PlayerZhengyouPT_PassTime(TIMER_UPDATE, MIN_TABTIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	g_curPageIndex = 1;
	PlayerZhengyouPT_UpdateBtnStatus();
	RequestFindFriendList(g_curChannel, g_curPageIndex);	-- ???????????????
end

-- mÕt trang
function OnPlayerZhengyouPT_LastPageClicked()
	if not PlayerZhengyouPT_PassTime(TIMER_UPDATE, MIN_TABTIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	if (g_curChannel == 6) then
		g_curPageIndex = g_totalVotePageCount;							-- ????
	else
		g_curPageIndex = g_totalPageCount;									-- ????
	end

	PlayerZhengyouPT_UpdateBtnStatus();
	RequestFindFriendList(g_curChannel, g_curPageIndex);	-- ???????????????
end

-- ðóng cØa
function OnPlayerZhengyouPT_CloseClicked()

	if(IsWindowShow("ZhengyouMessage")) then
			CloseWindow("ZhengyouMessage");
	end
	this:Hide();

	-- tr¸ li®u cam ch¸u lña ch÷n kênh Vi'T¯i vßþng nhân khí', ð® 1 trang
	g_curChannel = 6;
	g_curPageIndex = 1;
	-- thanh Không chinh hæu li®t bi¬u nµi dung
	PlayerZhengyouPT_CleanPlayerList();
	-- thanh Không chinh hæu ngôi cao cØa s± phía bên phäi kh±ng ki®n bi¬u hi®n nµi dung.
	PlayerZhengyouPT_CleanDetailInfo();
	-- thanh Không ðã tu¥n tra ra nµi dung
	FindFriendDataPool:CleanSearchRetInfo();
end

--ngß¶i ch½i nh¡n lÕi
function PlayerZhengyouPT_LiuYan_OnClick()

	if not PlayerZhengyouPT_PassTime(TIMER_PLAYERBBS, MIN_BBSTIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end
	local nSel = PlayerZhengyouPT_List:GetSelectItem();
	if ( nSel < 0 ) then
	PushDebugMessage("Xin trß¾c theo bên trái lña ch÷n mµt cái tin tÑc tuyên b¯ ngß¶i.");
	return;
	end
	
	if(IsWindowShow("ZhengyouMessage")) then
		CloseWindow("ZhengyouMessage");
	end

  local nSearchTab = g_curChannel;

  RequestOpenZhengyouMessage(nSearchTab,nSel); --??+??
	return;
end

function PlayerZhengyouPT_Frame_On_ResetPos()
  PlayerZhengyouPT_Frame:SetProperty("UnifiedPosition", g_PlayerZhengyouPT_Frame_UnifiedPosition);
end
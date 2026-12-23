--t± ðµi ngôi cao  zhanglei add

g_GrayColor = "FF00B4FF" 	--????????????
local MENPAI_NUM = 11; --?????????
local MENPAI_NAME = {
	"#{ZDPT_XML_31}",
	"#{GMGameInterface_Script_DataPool_Info_ShaoLin}",
	"#{GMGameInterface_Script_DataPool_Info_Mingjiao}",
	"#{GMGameInterface_Script_DataPool_Info_GaiBang}",
	"#{GMGameInterface_Script_DataPool_Info_WuDang}",
	"#{GMGameInterface_Script_DataPool_Info_EMei}",
	"#{GMGameInterface_Script_DataPool_Info_XingXiu}",
	"#{GMGameInterface_Script_DataPool_Info_DaLi}",
	"#{GMGameInterface_Script_DataPool_Info_TianShan}",
	"#{GMGameInterface_Script_DataPool_Info_XiaoYao}",
	"#{GMGameInterface_Script_DataPool_Info_ManTuoShanZhuang}",
}
local g_Menpai = {
	"#{GMGameInterface_Script_DataPool_Info_ShaoLin}",
	"#{GMGameInterface_Script_DataPool_Info_Mingjiao}",
	"#{GMGameInterface_Script_DataPool_Info_GaiBang}",
	"#{GMGameInterface_Script_DataPool_Info_WuDang}",
	"#{GMGameInterface_Script_DataPool_Info_EMei}",
	"#{GMGameInterface_Script_DataPool_Info_XingXiu}",
	"#{GMGameInterface_Script_DataPool_Info_DaLi}",
	"#{GMGameInterface_Script_DataPool_Info_TianShan}",
	"#{GMGameInterface_Script_DataPool_Info_XiaoYao}",
	"#{GMGameInterface_Script_DataPool_Info_ManTuoShanZhuang}",
}
-- ch¶ ði¬m ðánh nêu lên
local g_strWaitClickTipText = "#{ZYPT_081127_2}"; --"Không th¬ liên tøc ði¬m ðánh, xin ch¶ mµt lát sau Tái ði¬m ðánh.";

-- trß¾c m£t kênh loÕi ð×ng cùng s¯ trang
local g_totalInfoCount = 1 			-- ?????
local g_isTeam = 1							-- ????“??”
local g_curPageIndex = 1				-- ?????1?
local g_totalPageCount = 1			-- ????????
local g_ClientPageBegin = 1			-- ????????????
local g_ClientPageEnd = 1				-- ??????????
local g_ClientLocalInfoNum = 0  -- ??????????
local g_isFilter = 0 						-- ?????

local MAXCOUNTPERPAGE 	= 15;					-- ??????15?
local MAXCLIENTPAGE 	= 5;						-- ?????????

-- m£t biên kh±ng ki®n
local BtnPageUpDown = {};

-- th¶i gian phøc h°i tß½ng quan
local g_iLastTime = 0;

local g_Timers = {0, 0, 0, 0, 0}; -- ??????
local TIMER_COMMONBTN = 1;				-- ????
local MIN_COMMON_TIME = 0.5; --???????? ???
local MIN_SHUAXIN_TIME = 1; --???????? ??? -- ????????????????

local g_isSendTeamMsg = -1 --???????????,??????????
local g_isSendUserMsg = -1 --???????????,??????????
local g_PlayerInfoRow = -1;

local g_ColomnIdOfRightClick = 1;	--??????????ID

local g_TeamPT_Frame_UnifiedPosition;

function TeamPT_PreLoad()
	this:RegisterEvent("OPEN_WINDOW");														-- ?????????
	this:RegisterEvent("TEAMBOARD_UPDATE_LIST");									-- ??????
	this:RegisterEvent("TEAMBOARD_SEND_SUCCESS");									-- ????
	this:RegisterEvent("TEAMBOARD_DEL_SUCCESS");									-- ????
	this:RegisterEvent("TEAMBOARD_BUTTON_CLICKED");								-- ????
	this:RegisterEvent("TEAMBOARD_ITEM_RIGHT_CLICKED");						-- ???????????
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("PLAYER_ENTERING_WORLD");
end

function TeamPT_OnLoad()
	BtnPageUpDown = {TeamPT_PageUp, TeamPT_PageDown};
	 g_TeamPT_Frame_UnifiedPosition=TeamPT_Frame:GetProperty("UnifiedPosition");
end


function TeamPT_OnEvent(event)
	if(event == "OPEN_WINDOW") then
		if( arg0 == "TeamPTWindow") then
			--nªu ðã bi¬u hi®n nên t¡t ði
			if ( this:IsVisible() ) then
			   this:Hide();
			   return;
			end
			CloseWindow("ZhengyouWindow");
			InitAndShowTeamPTWindow();
		end

	elseif(event == "TEAMBOARD_UPDATE_LIST") then
		TeamPT_UpdateList(arg0, arg1,arg2,arg3,arg4);
		this:Show();
	elseif(event == "TEAMBOARD_BUTTON_CLICKED") then
		TeamPT_MultiColomn_Clicked(arg0);
	elseif(event == "TEAMBOARD_ITEM_RIGHT_CLICKED") then
		TeamPT_Item_Right_Clicked(arg0,arg1);
	elseif(event == "TEAMBOARD_SEND_SUCCESS") then
		if (tonumber(arg0) == 1 ) then
			g_isSendTeamMsg = 1;
		else
			g_isSendUserMsg = 1;
		end
		g_curPageIndex = 1;
	elseif(event == "TEAMBOARD_DEL_SUCCESS") then
		if (tonumber(arg0) == 1 ) then
			g_isSendTeamMsg = -1;
		else
			g_isSendUserMsg = -1;
		end
		
	elseif (event == "ADJEST_UI_POS" ) then
		TeamPT_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		TeamPT_Frame_On_ResetPos()

	elseif (event == "PLAYER_ENTERING_WORLD") then
		this:Hide();
		return;
	end

end

function TeamPT_SendRequest()
	TeamPT_CleanPlayerList();

	local nClientPage = math.floor( (g_curPageIndex -1) / MAXCLIENTPAGE) * MAXCLIENTPAGE + 1;

	TeamBoardDataPool:RequestTeamBoardList(g_isFilter, g_isTeam , nClientPage);
end

-- m¾i b¡t ð¥u hoá t± ðµi ngôi cao
function InitAndShowTeamPTWindow()
	g_totalPageCount = 0;
	g_PlayerInfoRow = -1;
	g_isSendUserMsg = -1;
	g_isSendTeamMsg = -1;
	TeamPT_Team:SetCheck(1);
	g_curPageIndex = 1;
	TeamPT_User:SetCheck(0);
	g_isTeam = 1;
	g_isFilter = 0;
	TeamPT_List:Show();
	TeamPT_List_Player:Hide();
	this:Show();
	TeamPT_SendRequest();

	TeamPT_Mode:SetCheck(0);
end

--ð±i m¾i ngß¶i ch½i li®t bi¬u
--tham s¯ ý nghîa:
--strIsTeam: Hay không Vi ðµi ngû
--strPageNum: Phän h°i s¯ li®u bao b¡t ð¥u s¯ trang
--strTotal: T±ng cµng tin tÑc s±
--strRetNum: Trß¾c m£t bao trung ðñng tin tÑc s±
--strIsSearch: Hay không Vi sàng ch÷n sau kªt quä
function TeamPT_UpdateList(strIsTeam, strPageNum, strTotal, strRetNum ,strIsFilter)
	g_PlayerInfoRow = -1;
	TeamPT_CleanPlayerList();

	local iIsTeam = tonumber(strIsTeam);
	local iIsFilter = tonumber(strIsFilter);
	local iTotal = tonumber(strTotal);
	local iRetNum = tonumber(strRetNum);
	if iIsTeam ~= g_isTeam then
		TeamPT_ChannelButtonUpdate(iIsTeam);
		g_isTeam = iIsTeam;
	end
	if iIsFilter ~= g_isFilter then
		TeamPT_Mode:SetCheck(iIsFilter)
		g_isFilter = iIsFilter;
	end

	--cån cÑ thØ loÕi hình ngß¶i ch½i t±ng s¯ tính toán trang s±
	g_totalInfoCount = iTotal;
	g_ClientPageBegin = tonumber(strPageNum);

	if (math.mod(g_totalInfoCount, MAXCOUNTPERPAGE) ~= 0 ) then
		g_totalPageCount = math.floor(g_totalInfoCount / MAXCOUNTPERPAGE) + 1;
	else
		g_totalPageCount = math.floor(g_totalInfoCount / MAXCOUNTPERPAGE);
	end

	g_ClientLocalInfoNum = iRetNum;
	if iRetNum > 0 then
		g_ClientPageEnd = g_ClientPageBegin + math.floor((iRetNum - 1)/ MAXCOUNTPERPAGE) ;
	else
		TeamPT_UpdateBtnStatus();
		return
	end

	if g_curPageIndex < g_ClientPageBegin then
		g_curPageIndex = g_ClientPageBegin;
	end

	if g_curPageIndex > g_ClientPageEnd then
		g_curPageIndex = g_ClientPageEnd ;
	end

	TeamPT_GetInfo_Local();
	-- ð±i m¾i phía dß¾i hàm s¯ ngón giæa ð¸nh m¤y cái nút trÕng thái
	TeamPT_UpdateBtnStatus();
end

--phän h°i theo trß¾c m£t ðªn hµ khách ðoan hoãn t°n ðích thñc thñc trang s±, hµ khách ðoan hµi hoãn t°n bµ ph§n trang m£t
function TeamPT_Get_Local_Page()
	local BeginPage = 0;
	BeginPage = math.mod(g_curPageIndex - 1,MAXCLIENTPAGE) ;
	return BeginPage;
end

function TeamPT_GetInfo_Local()
	TeamPT_CleanPlayerList();
	local BeginPage = TeamPT_Get_Local_Page();
	local iBeginIndex = BeginPage * MAXCOUNTPERPAGE ;
	local iEndIndex = g_curPageIndex * MAXCOUNTPERPAGE ;
	local iBeginSeq = math.floor((g_curPageIndex-1)/MAXCLIENTPAGE) * MAXCLIENTPAGE * MAXCOUNTPERPAGE;
	if iEndIndex >= g_ClientLocalInfoNum then
		iEndIndex = g_ClientLocalInfoNum;
	end
	local i = 0;
	local iRow = 0;
	for i = iBeginIndex, iEndIndex - 1 do
		if g_isTeam == 1 then
			--ðµi ngû li®t bi¬u
			local isMyInfo, strName, Topic, iGoal,strMenpaiList , iMinLevel,iMaxLevel,iTeamMember;
			isMyInfo, strName, Topic, iGoal,strMenpaiList , iMinLevel,iMaxLevel,iTeamMember = TeamBoardDataPool:GetInfoByPos(g_isTeam,g_isFilter, i);

			local textColor = nil;
			if i == 0 and isMyInfo == 1 then  --???????????
				--thiªt trí nhan s¡c
				textColor = g_GrayColor;
				g_PlayerInfoRow = iRow;
			else
				textColor = nil;
			end
			TeamPT_List:AddNewItem(iBeginSeq + i + 1, 0, iRow,textColor,2);
			TeamPT_List:AddNewItem(strName, 1, iRow ,textColor);
			TeamPT_List:AddNewItem(Topic, 2, iRow ,textColor);
			TeamPT_List:AddNewItem(TeamPT_GetGoalText(iGoal), 3, iRow, textColor);
			local strMenpai,strMenpaiTips = TeamPT_GetMenPaiDesc(strMenpaiList);
			TeamPT_List:AddNewItem(strMenpai, 4, iRow ,textColor);
			if strMenpaiTips ~= "" then
				--thiªt trí mang TooltipItem
				TeamPT_List:SetItemTooltip(4,iRow,strMenpaiTips);
			end
			local strLevel = iMinLevel.." - "..iMaxLevel;
			TeamPT_List:AddNewItem(strLevel , 5, iRow,textColor);
			TeamPT_List:AddNewItem(iTeamMember.."/6", 6, iRow ,textColor);
			if i == 0 and isMyInfo == 1 then  --???????????
				TeamPT_List:AddNewButtonItem("#{ZDPT_XML_19}",7,iRow);
			else
				TeamPT_List:AddNewButtonItem("#{ZDPT_XML_17}",7,iRow);
			end
			iRow = iRow + 1;
		else
			--ngß¶i ch½i li®t bi¬u
			local isMyInfo, strName, Topic, iGoal,iMenpai, iLevel;
			isMyInfo, strName, Topic, iGoal,iMenpai, iLevel = TeamBoardDataPool:GetInfoByPos(g_isTeam ,g_isFilter , i);

			local textColor = nil;
			if i == 0 and isMyInfo == 1 then  --???????????
				--thiªt trí nhan s¡c
				textColor = g_GrayColor;
				g_PlayerInfoRow = iRow;
			else
				textColor = nil;
			end
			TeamPT_List_Player:AddNewItem(iBeginSeq + i + 1, 0, iRow ,textColor,2);
			TeamPT_List_Player:AddNewItem(strName, 1, iRow ,textColor );
			TeamPT_List_Player:AddNewItem(Topic, 2, iRow ,textColor);
			TeamPT_List_Player:AddNewItem(TeamPT_GetGoalText(iGoal), 3, iRow , textColor);
			if iMenpai >= 0 and iMenpai < MENPAI_NUM then
				TeamPT_List_Player:AddNewItem(g_Menpai[iMenpai+1], 4, iRow ,textColor);
			end
			TeamPT_List_Player:AddNewItem(iLevel , 5, iRow,textColor);
			if i == 0 and isMyInfo == 1 then  --???????????
				TeamPT_List_Player:AddNewButtonItem("#{ZDPT_XML_19}",6,iRow);
			else
				TeamPT_List_Player:AddNewButtonItem("#{ZDPT_XML_18}",6,iRow);
			end
			iRow = iRow + 1;
		end
	end
end

function TeamPT_GetGoalText(iGoal)
	local _id,_name =DataPool : EnumTeamBoardGoal(iGoal);
	return _name;
end

--thu hoÕch môn phái listð¯i Ñng vån tñ
--phän h°i giá tr¸, ngß¶i thÑ nh¤t Vi viªt t¡t, ngß¶i thÑ hai Vi tips
function TeamPT_GetMenPaiDesc(strMenpaiList)
	local Menpai = ""; --???????
	local TipsMenpai =""; --tips
	local Num = 0;
	for i=1, MENPAI_NUM do
		if string.byte(strMenpaiList,i) == 49 then  --?????1
			if Num == 0 then
				Menpai = MENPAI_NAME[i];
				TipsMenpai = MENPAI_NAME[i];
			else
				if Num < 3 then
					Menpai = Menpai..","..MENPAI_NAME[i];
					TipsMenpai = TipsMenpai..","..MENPAI_NAME[i];
				elseif Num == 3 then
					Menpai = Menpai.."...";
					TipsMenpai = TipsMenpai..","..MENPAI_NAME[i];
				elseif Num > 3 then
					TipsMenpai = TipsMenpai..","..MENPAI_NAME[i];
				end
			end
			Num = Num + 1;
		end
	end
	return Menpai,TipsMenpai;
end

-- tr· mình trang
function OnTeamPT_PageUpClicked()
	if not TeamPT_PassTime(TIMER_COMMONBTN, MIN_COMMON_TIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	g_curPageIndex = g_curPageIndex - 1;
	TeamPT_UpdateBtnStatus();
	if ( g_curPageIndex < 1 ) then
		g_curPageIndex = 1;
	end

	if g_curPageIndex >= g_ClientPageBegin and g_curPageIndex < g_ClientPageEnd then
		TeamPT_GetInfo_Local();
	else
		TeamPT_SendRequest();
	end

end

function OnTeamPT_PageDownClicked()
	if not TeamPT_PassTime(TIMER_COMMONBTN, MIN_COMMON_TIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	g_curPageIndex = g_curPageIndex + 1;
	TeamPT_UpdateBtnStatus();

	if g_curPageIndex >= g_ClientPageBegin and g_curPageIndex < g_ClientPageEnd then
		TeamPT_GetInfo_Local();
	else
		TeamPT_SendRequest();
	end
end

-- ð±i m¾i'trang ð¥u', 'mÕt trang', 'ti«n mµt t¶', 'sau mµt t¶'này 4 cái cái nút cùng s¯ trang bi¬u hi®n trÕng thái
function TeamPT_UpdateBtnStatus()
	-- trß¾c m£t ð® 1 trang: C¤m dùng'ti«n mµt t¶', 'trang ð¥u'
	if( g_curPageIndex <= 1 ) then
		BtnPageUpDown[1]:Disable();
		TeamPT_FirstPage:Disable();
	end

	-- trß¾c m£t cu¯i cùng mµt t¶: C¤m dùng'sau mµt t¶', 'mÕt trang'
	if( g_curPageIndex >= g_totalPageCount ) then
		BtnPageUpDown[2]:Disable();
		TeamPT_LastPage:Disable();
	end

	-- trß¾c m£t không phäi ð® 1 trang: Kích hoÕt'ti«n mµt t¶', 'trang ð¥u'
	if (g_curPageIndex > 1 ) then
		BtnPageUpDown[1]:Enable();
		TeamPT_FirstPage:Enable();
	end

	-- trß¾c m£t không phäi cu¯i cùng mµt t¶: Kích hoÕt'sau mµt t¶', 'mÕt trang'
	if (g_curPageIndex < g_totalPageCount ) then
		BtnPageUpDown[2]:Enable();
		TeamPT_LastPage:Enable();
	end

	local curPage = g_curPageIndex;
	if ( curPage > g_totalPageCount ) then
		curPage = g_totalPageCount;
	end

	-- ð±i m¾i Amountkh±ng ki®n bi¬u hi®n Ðích'trß¾c m£t trang /t¤t cä trang'
	TeamPT_Amount:SetText(curPage.."/"..g_totalPageCount);

	-- ð±i m¾i GotoEditBoxkh±ng ki®n bi¬u hi®n c¥n ði trß¾c s¯ trang
	TeamPT_GotoEditBox:SetText(tostring(g_curPageIndex));
end

function TeamPT_PassTime(iIdx, iSeconds)
   local iCur = FindFriendDataPool:GetTickCount();
   if ( iCur - g_Timers[iIdx] < iSeconds * 1000) then
      return false;
   else
      g_Timers[iIdx] = iCur;
   	  return true;
   end
end

--sØa chæa tabtrÕng thái, cûng s¨ ð¯i Ñng listphóng t¾i phía trß¾c
function TeamPT_ChannelButtonUpdate(iChannel)
	-- ði¬m ðánh trß¾c m£t lña ch÷n nhãn hÆn là vô thao tác
	if (g_isTeam == iChannel) then
		return;
	end


	TeamPT_CleanPlayerList();

	g_isTeam = iChannel;
	g_curPageIndex 		= 1;
	g_totalPageCount 	= 0;

	if g_isTeam == 1 then
		TeamPT_Team:SetCheck(1);
		TeamPT_User:SetCheck(0);
		TeamPT_List:Show();
		TeamPT_List_Player:Hide();
	else
		TeamPT_Team:SetCheck(0);
		TeamPT_User:SetCheck(1)
		TeamPT_List:Hide();
		TeamPT_List_Player:Show();
	end

	TeamPT_UpdateBtnStatus(); --????????????
end

-- lña ch÷n khác nhau nhãn bi¬u hi®n ,  n½i này Ñng v¾i diên khi, phòng ng×a liên tøc ði¬m ðánh
function TeamPT_ChannelChange(iChannel)
	-- không th¬ qua t¥n c¡t nhãn
	if not TeamPT_PassTime(TIMER_COMMONBTN, MIN_SHUAXIN_TIME) then
		-- lña ch÷n trß¾c m£t kênh
		PushDebugMessage(g_strWaitClickTipText);

		--tr¸ li®u Vi trÕng thái bình thß¶ng, vì v§y thao tác phía trß¾c ðã sØa chæa trÕng thái 
		if g_isTeam == 1 then
			TeamPT_Team:SetCheck(1);
			TeamPT_User:SetCheck(0);
			TeamPT_List:Show();
			TeamPT_List_Player:Hide();
		else
			TeamPT_Team:SetCheck(0);
			TeamPT_User:SetCheck(1)
			TeamPT_List:Hide();
			TeamPT_List_Player:Show();
		end
		return
	end

	TeamPT_Mode:SetCheck(0);

	TeamPT_ChannelButtonUpdate(iChannel)
	TeamPT_SendRequest();
end

function TeamPT_CleanPlayerList()
	TeamPT_List:RemoveAllItem();
	TeamPT_List_Player:RemoveAllItem();
end

-- näy sinh cái m¾i
function OnTeamPT_ShuaxinClicked()
	if not TeamPT_PassTime(TIMER_COMMONBTN, MIN_SHUAXIN_TIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end
	TeamPT_UpdateBtnStatus();
	if ( g_curPageIndex < 1 ) then
		g_curPageIndex = 1;
	end

	TeamPT_SendRequest();
end

--chiêu mµ ðµi viên
function OnTeamPT_ZhaomuClicked()
	if g_PlayerInfoRow ~= -1 or g_isSendUserMsg == 1 or g_isSendTeamMsg == 1 then
		PushDebugMessage("#{ZDPT_091028_2}")
		return;
	end
	if( tonumber( Player:IsLeader() ) ~= 1 ) then
		--không phäi ðµi trß·ng
		PushDebugMessage("#{ZDPT_091028_3}");
		return;
	end
	OpenWindow("TeamPTZhaomuWindow")
end

--tìm kiªm t± ðµi
function OnTeamPT_XunqiuClicked()
	if g_PlayerInfoRow ~= -1 or g_isSendUserMsg == 1 or g_isSendTeamMsg == 1 then
		PushDebugMessage("#{ZDPT_091028_2}")
		return;
	end
	if( tonumber( Player:IsInTeam() ) == 1 ) then
		PushDebugMessage("#{ZDPT_091028_5}");
		return;
	end
	OpenWindow("TeamPTFindWindow")
end

-- ði trß¾c
function OnTeamPT_GotoClicked()
	if not TeamPT_PassTime(TIMER_COMMONBTN, MIN_COMMON_TIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	local nPage = TeamPT_GotoEditBox:GetText();
	if(nPage~=nil and tonumber(nPage)~=nil) then
		if (tonumber(nPage)>g_totalPageCount or tonumber(nPage) < 1) then
			PushDebugMessage("#{ZDPT_091028_1}")
		else
			g_curPageIndex = tonumber(nPage);
			TeamPT_UpdateBtnStatus();
			if g_curPageIndex >= g_ClientPageBegin and g_curPageIndex < g_ClientPageEnd then
				TeamPT_GetInfo_Local();
			else
				TeamPT_SendRequest();
			end
		end
	end
end

-- trang ð¥u
function OnTeamPT_FirstPageClicked()
	if not TeamPT_PassTime(TIMER_COMMONBTN, MIN_COMMON_TIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	g_curPageIndex = 1;
	if g_curPageIndex >= g_ClientPageBegin and g_curPageIndex < g_ClientPageEnd then
		TeamPT_GetInfo_Local();
	else
		TeamPT_SendRequest();
	end
	TeamPT_UpdateBtnStatus();
end

-- mÕt trang
function OnTeamPT_LastPageClicked()
	if not TeamPT_PassTime(TIMER_COMMONBTN, MIN_COMMON_TIME) then
		PushDebugMessage(g_strWaitClickTipText);
		return
	end

	g_curPageIndex = g_totalPageCount;

	TeamPT_UpdateBtnStatus();
	TeamPT_SendRequest();
end

-- ðóng cØa
function OnTeamPT_CloseClicked()
	this:Hide();
	g_curPageIndex = 1;
end

function TeamPT_Filter_Clicked()

	--hay không có th¬ ði¬m
	if TeamPT_Mode:GetProperty("Selected") == "True" then
		if g_isTeam == 1 then
			if g_isSendTeamMsg == 1 then
				PushDebugMessage("#{ZDPT_091028_22}");
				TeamPT_Mode:SetCheck(0);
				return;
			end
		else
			if g_isSendUserMsg == 1 then
				PushDebugMessage("#{ZDPT_091028_23}");
				TeamPT_Mode:SetCheck(0);
				return;
			end
			if g_isSendUserMsg == -1 and g_isSendTeamMsg == -1 then
				PushDebugMessage("#{ZDPT_091028_21}");
				TeamPT_Mode:SetCheck(0);
				return;
			end
		end
	end
	--CDth¶i gian
	if not TeamPT_PassTime(TIMER_COMMONBTN, MIN_SHUAXIN_TIME) then
		PushDebugMessage(g_strWaitClickTipText);
		if TeamPT_Mode:GetProperty("Selected") == "True" then
			TeamPT_Mode:SetCheck(0);
		else
			TeamPT_Mode:SetCheck(1);
		end
		return
	end
	g_curPageIndex = 1;
	if TeamPT_Mode:GetProperty("Selected") == "True" then
		g_isFilter = 1;
		TeamPT_SendRequest();
	else
		g_isFilter = 0;
		TeamPT_SendRequest();
	end
end

--lña ch÷n m² mµt hàng
function TeamPT_List_OnSelectionChanged()
end

--li®t bi¬u trung cái nút
function TeamPT_MultiColomn_Clicked(rowID)
	local nRowId = tonumber(rowID);
	if  g_isTeam == 1 then
		--ðµi ngû bi¬u
		if g_PlayerInfoRow == nRowId then
			--chính mình tin tÑc, xØ lý sØa chæa
			TeamBoardDataPool:ModifyInfo(g_isTeam);
		else
			--xin tiªn t±
			local BeginPage = TeamPT_Get_Local_Page();
			TeamBoardDataPool:ApplyTeam( BeginPage * MAXCOUNTPERPAGE + nRowId ,g_isFilter);
		end
	else
		--ngß¶i ch½i bi¬u
		if g_PlayerInfoRow == nRowId then
			--chính mình tin tÑc, xØ lý sØa chæa
			TeamBoardDataPool:ModifyInfo(g_isTeam);
		else
			--m¶i tiªn t±
			local BeginPage = TeamPT_Get_Local_Page();
			TeamBoardDataPool:RequestTeam( BeginPage * MAXCOUNTPERPAGE + nRowId ,g_isFilter);
		end
	end
end

function TeamPT_Item_Right_Clicked(rowID,colomnID)
	if tonumber(rowID) == g_PlayerInfoRow then
		--chính mình tin tÑc, không có hæu ki®n thái ð½n
		return
	end
	if tonumber(colomnID) == g_ColomnIdOfRightClick then
		local BeginPage = TeamPT_Get_Local_Page();
		local name,guid = TeamBoardDataPool:GetCharNameByRowID( BeginPage*MAXCOUNTPERPAGE + tonumber(rowID),g_isTeam, g_isFilter);
		if name ~= "" and guid ~= -1 then
			Talk:ShowContexMenuFromTeamBoard(name,guid);
		end
	end
end

function TeamPT_Frame_On_ResetPos()
  TeamPT_Frame:SetProperty("UnifiedPosition", g_TeamPT_Frame_UnifiedPosition);
end
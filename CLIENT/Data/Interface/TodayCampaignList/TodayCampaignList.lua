local	campaign_today = 0	--??????
local	campaign_curDaily = 1	--??????
local	campaign_other	=2	--????????
local	campaign_daily	=3	--????????

local g_TodalCampaignCount = 0;		--???????

-- m£t biên kh±ng ki®n
local g_AllCampaignDetailDescs = {};	-- ?????????????
local g_AllCampaignID = {};          --???????ID

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_TodayCampaignList_Frame_UnifiedXPosition;
local g_TodayCampaignList_Frame_UnifiedYPosition;

function TodayCampaignList_PreLoad()
	this:RegisterEvent("SHOW_TODAY_CAMPAIGN_LIST")
	this:RegisterEvent("SHOW_TODAY_CAMPAIGN_LIST_FROM_TRACK");
	this:RegisterEvent("UPDATE_CAMPAGIN_BY_TRACK");

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function TodayCampaignList_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_TodayCampaignList_Frame_UnifiedXPosition	= TodayCampaignList_Frame : GetProperty("UnifiedXPosition");
	g_TodayCampaignList_Frame_UnifiedYPosition	= TodayCampaignList_Frame : GetProperty("UnifiedYPosition");
end

-- OnEvent
function TodayCampaignList_OnEvent(event)
	if ( event == "SHOW_TODAY_CAMPAIGN_LIST" ) then
		this:TogleShow();
		TodayCampaignList_Init();
	elseif ( event == "SHOW_TODAY_CAMPAIGN_LIST_FROM_TRACK") then
		local nSelectID = tonumber(arg0)
		if not this:IsVisible() then
			this:TogleShow();
			TodayCampaignList_Init(nSelectID);
		else
			--TodayCampaignList_Init(-1);
			TodayCampaignList_OnClosed();
		end
	elseif (event == "UPDATE_CAMPAGIN_BY_TRACK") then
		if not this:IsVisible() then
			return;
		else
			TodayCampaignList_Init(-1);
		end
	elseif (event == "UPDATE_CAMPAGIN_BY_TRACK") then
		if this:IsVisible() then
			TodayCampaignList_Init(-1);
		end
	end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		TodayCampaignList_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí	
		TodayCampaignList_Frame_On_ResetPos()
	end
end

function TodayCampaignList_Init(nSelectID)
	-- rõ ràng v×a r°i Tá Khai khi tin tÑc
	TodayCampaignList_DetailDesc:ClearAllElement();
	TodayCampaignList_ListCtl:RemoveAllItem();
	local g_Current_Select_index = -1;

	local g_TodalCampaignCount = GetCampaignCount(tonumber(campaign_today));

	for i=0 , g_TodalCampaignCount-1 do
		-- hoÕt ðµng th¶i gian
		local strTime = "";
		local strEnd = EnumCampaign(tonumber(campaign_today),i,"endtime");
		if(strEnd ~= -1) then
			strTime = EnumCampaign(tonumber(campaign_today),i,"starttime").."--"..strEnd;
		else
			strTime = EnumCampaign(tonumber(campaign_today),i,"starttime");
		end

		-- hoÕt ðµng danh
		local strHuodong = EnumCampaign(tonumber(campaign_today),i,"name");
		
		-- hoÕt ðµng miêu tä
		local strDesc = EnumCampaign(tonumber(campaign_today),i,"desc");
		local ends = EnumCampaign(tonumber(campaign_today),i,"addtiondesc");
		if(ends and ends~="")then
			strDesc = strDesc..","..ends;
		end
		AxTrace( 5,3, strDesc );

		-- k¬ lÕi hoÕt ðµng miêu tä
		local strDetailDesc = EnumCampaign(tonumber(campaign_today),i,"detailDesc");
		
		-- hoÕt ðµng loÕi hình
		local isCur  =  EnumCampaign(tonumber(campaign_today),i,"iscurcampaign");
		if(tonumber(isCur) == 1)then
			strTime = "#G" .. strTime;
			strHuodong = "#G" .. strHuodong;
			strDesc = "#G" .. strDesc;
		else
			local isDaliy  =  EnumCampaign(tonumber(campaign_today),i,"timetype");
			if(tonumber(isDaliy) == 1)then
				strTime = "#W" .. strTime;
				strHuodong = "#W" .. strHuodong;
				strDesc = "#W" .. strDesc;
			else
				strTime = "#Y" .. strTime;
				strHuodong = "#Y" .. strHuodong;
				strDesc = "#Y" .. strDesc;			
			end			
		end

		TodayCampaignList_ListCtl:AddNewItem(strTime, 0, i);
		
		local nCampaignID = EnumCampaign(tonumber(campaign_today),i,"id");
		local nIsTrack = EnumCampaign(tonumber(campaign_today),i,"TrackIsOrNot");
		if ( nSelectID == nCampaignID) then
			g_Current_Select_index = i;
		end
		if (DataPool:IsCampaignTrackOpen(nCampaignID) >= 1 and nIsTrack == 1) then
			strHuodong = "?" .. strHuodong;
		else
			strHuodong = "  " .. strHuodong;
		end
		TodayCampaignList_ListCtl:AddNewItem(strHuodong, 1, i);
		TodayCampaignList_ListCtl:AddNewItem(strDesc, 2, i);

		g_AllCampaignDetailDescs[i+1] = strDetailDesc;		-- ?????????????
		g_AllCampaignID[i+1] = nCampaignID;
	end
	
	if (g_Current_Select_index == -1) then
		g_Current_Select_index = 0;
	end
	TodayCampaignList_ListCtl:SetSelectItem(g_Current_Select_index);
	TodayCampaignList_ListCtl:SetVertScollPosition(g_Current_Select_index);
	TodayCampaignList_TrackButtonState();
	g_Current_Select_index = -1;
	
	-- Tá Khai cØa s± khi, không có lña ch÷n gì nhi®m vø khi bi¬u hi®n nµi dung
	--TodayCampaignList_DetailDesc:AddTextElement("#{MRHD_090413_1}");
	TodayCampaignList_DetailDesc:Show();

end

-- thØ d¤u ng¡t câu ðánh cø th¬ hoÕt ðµng sau tß½ng Ñng hàm s¯
function TodayCampaignList_List_OnSelectionChanged()

	-- rõ ràng v×a r°i lña ch÷n hoÕt ðµng tin tÑc
	TodayCampaignList_DetailDesc:ClearAllElement();		-- ????????
	
	local nSel = TodayCampaignList_ListCtl:GetSelectItem();	-- ??????? (0 ~ g_TodalCampaignCount-1)
	TodayCampaignList_TrackButtonState();
	-- bi¬u hi®n trß¾c m£t lña ch÷n hoÕt ðµng tin tÑc	
	if (g_AllCampaignDetailDescs[nSel+1] ~= nil) then
		TodayCampaignList_DetailDesc:AddTextElement(tostring(g_AllCampaignDetailDescs[nSel+1]));
	end
	TodayCampaignList_DetailDesc:Show();	
end

-- ðóng cØa
function TodayCampaignList_OnClosed()
	this:Hide();
	
	-- thanh l² h±ng ti«n hoÕt ðµng s¯ li®u
	TodayCampaignList_DetailDesc:ClearAllElement();		-- ????????

	-- thanh Không t¤t cä ðã ð÷c thü hôm nay hoÕt ðµng li®t bi¬u s¯ li®u
	for i=1 , g_TodalCampaignCount do		
		g_AllCampaignDetailDescs[i] = "";
		g_AllCampaignID = 0;
	end	
end

-- hüy bö
function TodayCampaignList_OnCancel()
	--this:Hide();
	-- thanh l² h±ng ti«n hoÕt ðµng s¯ li®u
	--TodayCampaignList_DetailDesc:ClearAllElement();		-- rõ ràng hoÕt ðµng miêu tä tin tÑc
	-- thanh Không t¤t cä ðã ð÷c thü hôm nay hoÕt ðµng li®t bi¬u s¯ li®u
	--for i=1 , g_TodalCampaignCount do		
	--	g_AllCampaignDetailDescs[i] = "";
	--end	
	
	
	local nSel = TodayCampaignList_ListCtl:GetSelectItem();	-- ??????? (0 ~ g_TodalCampaignCount-1)
	local nCampaignID = tonumber(g_AllCampaignID[nSel+1]);
	if (nCampaignID == nil or nCampaignID < 0) then
		return
	end
	if (DataPool:IsCampaignCanTrack(nCampaignID) > 0) then
		if (DataPool:IsCampaignTrackOpen(nCampaignID) > 0) then
			DataPool:SetCampaignTrackOpen(nCampaignID, 0);
		else
			if (DataPool:IsTrackFuncShow(2) == 0) then
				OpenWindow("CampaignTrack");
				DataPool:SetTrackFuncShow(2, 1);
			end
			DataPool:SetCampaignTrackOpen(nCampaignID, 1);
		end
		DataPool:UpdateCampaignTrack();
		TodayCampaignList_TrackButtonState();
		TodayCampaignList_Init(nCampaignID);		
	end
end

function TodayCampaignList_TrackButtonState()
	local nSel = TodayCampaignList_ListCtl:GetSelectItem();	-- ??????? (0 ~ g_TodalCampaignCount-1)
	local nCampaignID = tonumber(g_AllCampaignID[nSel+1]);
	
	if (nCampaignID ~= nil and DataPool:IsCampaignCanTrack(nCampaignID) > 0) then
		if (DataPool:IsCampaignTrackOpen(nCampaignID) > 0) then
			TodayCampaignList_Cancel:SetText("Hüy bö truy tung");
		else
			TodayCampaignList_Cancel:SetText("B¡t ð¥u truy tung");
		end
		TodayCampaignList_Cancel:Enable();
	else
		TodayCampaignList_Cancel:SetText("Không th¬ truy tung");
		TodayCampaignList_Cancel:Disable();
	end
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function TodayCampaignList_Frame_On_ResetPos()

	TodayCampaignList_Frame : SetProperty("UnifiedXPosition", g_TodayCampaignList_Frame_UnifiedXPosition);
	TodayCampaignList_Frame : SetProperty("UnifiedYPosition", g_TodayCampaignList_Frame_UnifiedYPosition);

end
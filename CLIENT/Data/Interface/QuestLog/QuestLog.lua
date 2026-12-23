local bBeingRadio = 0;
local MissionType = {};
local MissionPucker = {};
local Current_Select;
local First_Open = 1;
local MissionParam_Index = 0;
local k
local LEVEL_TO_MY_LEVEL = 10000;

local MissionOutlineDeploy = {}
local CurList      --1 là danh sách nhi®m vø, 2 là chï møc nhi®m vø

local Current_Clicked = -1;
--TT 53675 xØ lý ð£c bi®t t¤t cä các script nhi®m vø không tuân thü quy chu¦n, không ð£t bit thÑ 0 cüa missionparam làm c¶ hoàn thành nhi®m vø. Danh sách s¯ script nhi®m vø c¥n xØ lý ð£c bi®t:
local SpecialMissionList = {200006,200031}

--V¸ trí tß½ng ð¯i m£c ð¸nh cüa giao di®n
local g_QuestLog_Frame_UnifiedXPosition;
local g_QuestLog_Frame_UnifiedYPosition;

function QuestLog_PreLoad()
	this:RegisterEvent("TOGLE_MISSION");
	this:RegisterEvent("UPDATE_MISSION");
	this:RegisterEvent("PACKAGE_ITEM_CHANGED");
	this:RegisterEvent("UPDATE_DOUBLE_EXP");
	this:RegisterEvent("UPDATE_QUESTTIME");
	this:RegisterEvent("NEW_MISSION");
	this:RegisterEvent("DELETE_MISSION");
	this:RegisterEvent("TOGLE_MISSION_OUTLINE");
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OPEN_FROM_MISSIONTRACK");
	this:RegisterEvent("UPDATE_QUESTLOG_BY_TRACK");
	this:RegisterEvent("UPDATE_TRACK_STATE_BUTTON");

	--Kích thß¾c cØa s± game ðã thay ð±i
	this:RegisterEvent("ADJEST_UI_POS")

	--Ðµ phân giäi game ðã thay ð±i
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function QuestLog_OnLoad()

	local i=1;
	for i=1,200 do
		MissionPucker[i] = 1;
	end;

	for i=1,200 do
	    MissionOutlineDeploy[ i ] = 1  --Chï møc nhi®m vø m£c ð¸nh ð«u ðßþc m· rµng
	end

	First_Open = 1;
	CurList = 1

	--Lßu v¸ trí tß½ng ð¯i m£c ð¸nh cüa giao di®n
	g_QuestLog_Frame_UnifiedXPosition	= QuestLog_Frame : GetProperty("UnifiedXPosition");
	g_QuestLog_Frame_UnifiedYPosition	= QuestLog_Frame : GetProperty("UnifiedYPosition");

end

function QuestLog_OnEvent(event)
--	if(this:IsVisible()) then
--		QuestLog_OnShown();
--		return;
--	end

	--PushDebugMessage("event = " .. event)

	if(event == "UI_COMMAND" and tonumber(arg0) == 831020) then
			QuestLog_UpdateListbox();
			QuestLog_UpdateMissionOutline();
			QuestLog_ShowWindow();
  end

	if(event == "TOGLE_MISSION" ) then
			QuestLog_UpdateListbox();
			QuestLog_ShowWindow();
	elseif(event == "TOGLE_MISSION_OUTLINE" ) then
			QuestLog_UpdateMissionOutline();
			QuestLog_ShowWindow();
	elseif(event == "UPDATE_MISSION" ) then
			if not this:IsVisible() then
				return;
			end
			if (CurList == 1) then
				QuestLog_UpdateListbox();
			end
	elseif(event == "PACKAGE_ITEM_CHANGED" ) then
			if not this:IsVisible() then
				return;
			end
			if CurList == 1 then
				QuestLog_UpdateListbox();
			end
	elseif(event == "UPDATE_DOUBLE_EXP" ) then
			local DT = SystemSetup : GetDoubleExp("remaintime");
			QuestLog_Watch:SetProperty("Timer",DT);
	elseif(event == "UPDATE_QUESTTIME") then
			if not this:IsVisible() then
				return;
			end

			if( 2 == CurList ) then
			    return    --Tin nh¡n này dùng ð¬ c§p nh§t th¶i gian ðªm ngßþc cüa nhi®m vø, khi møc ðang ch÷n là chï møc nhi®m vø thì không nên c§p nh§t.
			end

		if arg0 ~= nil and tonumber(arg0) <= 20 and tonumber(arg0) >= 0 then
			if tonumber(arg0) == Current_Select then
				QuestLog_ListBox_SelectChanged()
			end
		end
	elseif(event == "NEW_MISSION" ) then
		Current_Select = tonumber(arg0)
		if not this:IsVisible() then
			return;
		else
			QuestLog_UpdateListbox();
		end
	elseif(event == "DELETE_MISSION") then
		if Current_Select == tonumber(arg0) then
			DataPool:GetPlayerMission_DelActivePos(Current_Select);
			return;
		end
	elseif (event == "OPEN_FROM_MISSIONTRACK") then

		Current_Select = tonumber(arg0)
		if not this:IsVisible() then
			First_Open = 0;

			--M· rµng t¤t cä
			for i=1,200 do
				MissionPucker[i] = 1;
			end;

			QuestLog_UpdateListbox();
			QuestLog_ShowWindow();
		else
			--QuestLog_UpdateListbox();
			this:Hide();
		end
	elseif (event == "UPDATE_QUESTLOG_BY_TRACK") then
		if this:IsVisible() then
			QuestLog_UpdateListbox();
		end
	elseif (event == "UPDATE_TRACK_STATE_BUTTON") then
		local nType = tonumber(arg0);
		if not this:IsVisible() then
			return;
		end

		if (nType == 0) then  -- MissionTrack State Changed
			if (DataPool:IsTrackFuncShow(1) > 0) then
				QuestLog_Mode1:SetCheck(1);
			else
				QuestLog_Mode1:SetCheck(0);
			end
		elseif (nType == 1) then  -- CampaignTrack StateChanged
			if (DataPool:IsTrackFuncShow(2) > 0) then
				QuestLog_Mode2:SetCheck(1);
			else
				QuestLog_Mode2:SetCheck(0);
			end
		end
	end

	--Kích thß¾c cØa s± game ðã thay ð±i
	if (event == "ADJEST_UI_POS" ) then
		--C§p nh§t v¸ trí giao di®n túi ð°
		QuestLog_Frame_On_ResetPos()

	--Ðµ phân giäi game ðã thay ð±i
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		--C§p nh§t v¸ trí giao di®n túi ð°
		QuestLog_Frame_On_ResetPos()
	end
end

function QuestLog_OnShown()
	QuestLog_UpdateListbox();
end


function QuestLog_HitRiCheng()
	OpenTodayCampaignList();
end

function QuestLog_UpdateMissionType( iMissionType )
	local strOutlineName = ""
	if( 1 == MissionOutlineDeploy[ iMissionType ] ) then
	    strOutlineName = "#gFE7E82- " .. DataPool:GetMissionInfo_Kind( iMissionType )
	else
	    strOutlineName = "#gFE7E82+ " .. DataPool:GetMissionInfo_Kind( iMissionType )
	end

	if( strOutlineName ~= "" or strOutlineName ~= 0 ) then
	    local iStart = iMissionType*10000;
	    local DeployNum = GetMissionOutlineNum( iMissionType )

	    if( DeployNum > 0 ) then
	        QuestLog_Listbox:AddItem( strOutlineName, iStart )
	        if( 1 == MissionOutlineDeploy[ iMissionType ] ) then
	            local nMyLevel = Player:GetData( "LEVEL" )
				for i=1, DeployNum do
				    local color= ""
					local MissionLevel, MinLevel, MaxLevel, strNpcName, strNpcPos, strScene, strMissionName = GetMissionOutlineInfo( iMissionType, i )

					if( MissionLevel - nMyLevel < -11 ) then
						color = "FFB9B9B9"; --Màu xám
					elseif( MissionLevel - nMyLevel <=-6 ) then
						color = "FF0A9605";	--Løc s¡c
					elseif( MissionLevel - nMyLevel <= 5 ) then
						color = "FFD9F80A";	--Màu vàng
					elseif( MissionLevel - nMyLevel <= 10 ) then
						color = "FFF8A10A";	--Màu cam
					else
						color = "FFFA0A0A"; --Ðö
					end

					QuestLog_Listbox:AddItem( "    "..MissionLevel.." "..strMissionName, (iStart+i), color )
				end
	        end
	    end

	end
end

function QuestLog_UpdateMissionOutline()

    if( 1 == CurList ) then
        CurList = 2
	QuestLog_AcceptMission:SetCheck(1);
        QuestLog_Stop:Hide()
        QuestLog_AcceptMission_Button:Hide()
        QuestLog_TargetMission : SetText( "" );
    end

    local FirstItem = QuestLog_Listbox : GetCurrentFirstItem();
    --AxTrace( 0, 0, Current_Clicked )

    CollectMissionOutline()
    QuestLog_Listbox:ClearListBox()
    QuestLog_Desc:ClearAllElement();

	for i=1,200 do             --Hi®n tÕi có t±ng cµng 200 loÕi nhi®m vø
	    QuestLog_UpdateMissionType( i )
	end

    --QuestLog_Listbox : EnsureItemIsVisable( Current_Clicked );
    QuestLog_Listbox : SetCurrentFirstItem( FirstItem );
	QuestLog_TrackButtonState();
    --AxTrace( 0, 0, Current_Clicked )

end

function QuestLog_MissionOutlineClicked()
    local nSelIndex = QuestLog_Listbox:GetFirstSelectItem();

    local iMod = math.mod( nSelIndex, 10000 )
    local iFloor = math.floor( nSelIndex / 10000 );
    if( 0 == iMod ) then
        if( 0 == MissionOutlineDeploy[ iFloor ] ) then
            MissionOutlineDeploy[ iFloor ] = 1
        else
            MissionOutlineDeploy[ iFloor ] = 0
        end

        QuestLog_UpdateMissionOutline()
        QuestLog_Desc:ClearAllElement();
        return
        --QuestLog_Listbox:SetItemSelectByItemID( nSelIndex )
    end

    QuestLog_Desc:ClearAllElement();
    local MissionLevel, MinLevel, MaxLevel, strNpcName, strNpcPos, strScene, strMissionName, PosX, PosY, SceneID = GetMissionOutlineInfo( iFloor, iMod )
    QuestLog_Desc:AddTextElement("#Y"..strMissionName.."#W")

    strNpcPos = "#{_INFOAIM"..(PosX)..","..(PosY)..","..(SceneID)..","..(strNpcName).."}"
    --strNpcPos = "[["..(PosX)..","..(PosY)..","..(SceneID)..","..(strNpcName).."]]"
    --strNpcPos = " "..PosX.." "..PosY.." "

    if strScene and strScene ~= "" then
			QuestLog_Desc:AddTextElement("N½i có nhi®m vø: "..strScene.."  "..strNpcPos )
    end
    QuestLog_Desc:AddTextElement("Ngß¶i phát nhi®m vø: "..strNpcName )
    QuestLog_Desc:AddTextElement("C¤p: "..tostring(MissionLevel) )


end

function QuestLog_UpdateListbox()

    if( 2 == CurList ) then
        CurList = 1
	QuestLog_CurrentMission:SetCheck(1);
        QuestLog_Stop:Show()
        QuestLog_AcceptMission_Button:Hide()
    end

    QuestLog_CurrentMission:SetCheck( 1 )
    QuestLog_AcceptMission:SetCheck( 0 )

--	local nMissionNum = DataPool:GetPlayerMission_Num();
	local i;
	local nMyLevel = Player:GetData( "LEVEL" );

	QuestLog_Listbox:ClearListBox();

	local nMissionNum = 20
	k = 0
	local color;

	for i=1,nMissionNum do
		if (DataPool:GetPlayerMission_InUse(i-1) == 1) then
			DataPool:GetPlayerMission_Description(i-1);
		end
	end;

	local Sequence_OnefoldGenre = {}
	local Sequence_Assemble = {}
	local Constitutes = {};

	for j=1, 200 do
		local bHave = 0;
		for i=1, nMissionNum do
			if (DataPool:GetPlayerMission_InUse(i-1) == 1) then
				local MissionKind = DataPool:GetPlayerMission_Kind(i-1);

				if(MissionKind == j) then
					AxTrace(0,0,"j = ".. j .. " i-1 ="..(i-1));

					if ( MissionPucker[j] > 0 ) then
						local strInfo = DataPool:GetPlayerMission_Memo(i-1);
						local nMissionLevel = DataPool:GetPlayerMission_Level(i-1);

						if nMissionLevel == LEVEL_TO_MY_LEVEL then
							nMissionLevel =  Player:GetData( "LEVEL" );
						end

						if(bHave == 0) then
							local str= "#gFE7E82- " .. DataPool:GetMissionInfo_Kind(j);
		--fix					QuestLog_Listbox:AddItem(str,100+j);
							Constitutes = {str,100+j,"",0}
--							Sequence_OnefoldGenre = {}
							table.insert(Sequence_OnefoldGenre,Constitutes)
							local xx;
							for i,xx in ipairs(Constitutes) do
								AxTrace(3,1,"Constitutes["..i.."]="..xx)
							end
							AxTrace(0,0,"100+j = ".. (100+j) .. " name = " ..DataPool:GetMissionInfo_Kind(j));
							bHave = 1;
						end
--------------------------------------------------
						local strOKFail = "";
					--Hi¬n th¸ nhi®m vø ðã hoàn thành hay ðã th¤t bÕi
						local Mission_Variable = DataPool:GetPlayerMission_Variable(i-1,0);
--						local Mission_WhetherComplete = DataPool:GetMission_WhetherComplete(i-1);
--						if( Mission_WhetherComplete > 0 ) then
--str OKFail = "Hoàn thành";
--						end
--TT 53675 ð¯i v¾i t¤t cä các nhi®m vø không dùng bit thÑ 0 cüa missionparam ð¬ bi¬u th¸ nhi®m vø ðã hoàn thành, sØ døng Is Mission Success ð¬ xác ð¸nh nhi®m vø ðã hoàn thành
                      local IsSpecial = 0
	                  local nScriptId = DataPool:GetPlayerMission_Display(i-1,7)
	                  for i, findId in SpecialMissionList do
		                   if nScriptId == findId then
			                     IsSpecial = 1
			                     break
		                    end
	                  end
	                  if nScriptId >= 1020000 and nScriptId <= 1029999 then --T¤t cä các nhi®m vø ph¯i bi¬u khám phá ð«u c¥n xØ lý ð£c bi®t
	   	                  IsSpecial = 1
	                  end
	                   if IsSpecial == 1 then
		                    Mission_Variable = IsMissionSuccess(i-1)
		               end
						if(Mission_Variable >0) then
							if(Mission_Variable == 1) then
								strOKFail = "Hoàn thành";
							elseif(Mission_Variable == 2) then
								strOKFail = "Th¤t bÕi";
							end
						end


----------------------------------------------------
						if(nMissionLevel - nMyLevel < -11) then
							color = "FFB9B9B9"; --Màu xám
						elseif(nMissionLevel - nMyLevel <=-6) then
							color = "FF0A9605";	--Løc s¡c
						elseif(nMissionLevel - nMyLevel <= 5) then
							color = "FFD9F80A";	--Màu vàng
						elseif(nMissionLevel - nMyLevel <= 10) then
							color = "FFF8A10A";	--Màu cam
						else
							color = "FFFA0A0A"; --Ðö
						end

						if(First_Open == 1) then
								First_Open = 0;
								Current_Select = i-1;
								AxTrace(0,0,"First_Open =".. First_Open .." Current_Select =".. Current_Select);
						end
--						AxTrace(0,0,"First Current_Select =".. Current_Select);
		--fix				QuestLog_Listbox:AddItem("    " .. nMissionLevel .." " .. strInfo .. " " .. strOKFail, i-1 , color);

						local nMissionTrackType = DataPool:GetPlayerMissionTrackType(i-1);
						local nIsMissionTrackOpen = DataPool:IsMissionTrackOpen(i-1);
						if (nIsMissionTrackOpen > 0 and nMissionTrackType > 0) then
							Constitutes = {"    " .. nMissionLevel .." " .. strInfo .. " " .. strOKFail,i-1,color,nMissionLevel}
						else
							Constitutes = {"     " .. nMissionLevel .." " .. strInfo .. " " .. strOKFail,i-1,color,nMissionLevel}
						end
						table.insert(Sequence_OnefoldGenre,Constitutes)
--						local xx;
--						for i,xx in ipairs(Constitutes) do
--							AxTrace(3,1,"Constitutes["..i.."]="..xx)
--						end
						if(Current_Select == i-1) then
							QuestLog_Listbox : SetItemSelectByItemID(Current_Select);
						end
--						AxTrace(0,0,"i-1 ="..(i-1).."]  in" );
					else
						if(bHave == 0) then
							local str= "#gFE7E82+ " .. DataPool:GetMissionInfo_Kind(j);
--							QuestLog_Listbox:AddItem(str,100+j);

							Constitutes = {str,100+j,"",0}
							table.insert(Sequence_OnefoldGenre,Constitutes)

--							AxTrace(0,0,"100+j = ".. (100+j) .. " name = " ..DataPool:GetMissionInfo_Kind(j));
							bHave = 1;
						end
--						AxTrace(0,0,"i-1 ="..(i-1).."] = out" );
					end
					k=k+1;
				end
			end
		end
		----
		table.sort(Sequence_OnefoldGenre,CompareTable)

		for i,n in ipairs(Sequence_OnefoldGenre) do
			table.insert(Sequence_Assemble,n)
		end
		Sequence_OnefoldGenre = {};
		----
	end
	local Per_Segment,xxxx,i,j;
	for i,Per_Segment in ipairs(Sequence_Assemble) do
		if Per_Segment[3] ~= "" then
			QuestLog_Listbox:AddItem(Per_Segment[1],Per_Segment[2],Per_Segment[3])
		else
			QuestLog_Listbox:AddItem(Per_Segment[1],Per_Segment[2])
		end

--		for j,xxxx in ipairs(xxx) do
--			AxTrace(3,0,"xxx["..j.."]="..xxxx)
--		end
	end

	if(k<1) then
		QuestLog_Listbox:AddItem("Không có b¤t kÏ nhi®m vø nào.",0);
	end
	QuestLog_Listbox : SetItemSelectByItemID(Current_Select);
	QuestLog_Amount : SetText( k .. "/" .. nMissionNum);
---
	QuestLog_ListBox_SelectChanged();

	if Current_Clicked ~= -1 then
		--QuestLog_Listbox : EnsureItemIsVisable(Current_Clicked);
		QuestLog_Listbox : SetCurrentFirstItem(Current_Clicked);
		Current_Clicked = -1
	end
	QuestLog_TrackButtonState();
--
end

function MissionType_Insert(str)
--Thu§t toán s¡p xªp ðã ðßþc thñc hi®n · trên, v« m£t lý thuyªt cái này s¨ không ðßþc g÷i t¾i. chris
--		for i=1,table.getn(MissionType) do
		for i,Per_Segment in ipairs(MissionType) do
			if(MissionType[i] == str) then
				return;
			elseif( MissionType[i] > str ) then
					table.insert(MissionType,i,str);
--					AxTrace(0,0,"MissionType [" ..i.."] =".. MissionType[i]);
					return;
			end
		end
		table.insert(MissionType,str);
		return;
end

function QuestLog_ListBox_SelectChanged()

if( 2 == CurList ) then
    QuestLog_MissionOutlineClicked()
    return
end

		local MissionParam_Index = 0;
		local nSelIndex = QuestLog_Listbox:GetFirstSelectItem();
		local Mission_Variable;
		if(k<1) then
			QuestLog_Desc:ClearAllElement();
			QuestLog_TargetMission : SetText("");
			return;
		end
		if nSelIndex == -1 then
			if Current_Select == -1 then
				QuestLog_Desc:ClearAllElement();
				QuestLog_TargetMission : SetText("");
				return;
			else
				nSelIndex = Current_Select;
			end
		end
--Ax Trace( 0 , 0 ,"Møc ðã ch÷n =" .. n Sel Index);
		if nSelIndex > 20 then

			if MissionPucker[nSelIndex-100] == 1 then
				MissionPucker[nSelIndex-100] = 0;
--				AxTrace(0,0,"==1");
			else
				MissionPucker[nSelIndex-100] = 1;
--				AxTrace(0,0,"==0");
			end
			Current_Clicked = QuestLog_Listbox : GetCurrentFirstItem();
			QuestLog_UpdateListbox();

			return;
		end;
		if (DataPool:GetPlayerMission_InUse(nSelIndex) ~= 1) then
			QuestLog_Desc:ClearAllElement();
			QuestLog_TargetMission : SetText("");
			return;
		end
		QuestLog_Desc:ClearAllElement();
		QuestLog_TargetMission : SetText("");

		local desc = DataPool:GetPlayerMission_Description(nSelIndex)
		DataPool:GetPlayerMission_DelActivePos(Current_Select)
		Current_Select = nSelIndex;

		local strInfo,strDesc = DataPool:GetPlayerMission_Memo(nSelIndex);
		local i = 0
		local m = 0
		local nBegin = DataPool:GetPlayerMission_ForePart(nSelIndex);
		AxTrace(5,1,"nBegin="..nBegin)
		AxTrace(5,1,"strDesc="..strDesc)
		local strReplace = ""
		local strOriginal = ""
		while 1 do
			i = string.find(strDesc,"%%s")
			if i == nil then break end
			local strIndex =  DataPool:GetPlayerMission_VariableByByte(nSelIndex,nBegin,m)
			local strTemp = DataPool : GetPlayerMission_StrList(strIndex)
			AxTrace(5,1,"strIndex="..strIndex.." strTemp="..strTemp.." strDesc="..strDesc)
--			string.format(strDesc,strTemp)
			AxTrace(5,1,"strIndex="..strIndex.." strTemp="..strTemp.." strDesc="..strDesc)
			strReplace = strReplace .. string.sub(strDesc,1,i-1) .. strTemp
			AxTrace(5,1,"strReplace="..strReplace)
			AxTrace(5,1,"i="..i)
			strDesc = string.sub(strDesc,i+2)
			m = m + 1;
			AxTrace(5,1,"m="..m)
		end
		strReplace = strReplace .. strDesc
		strDesc = strReplace
		QuestLog_TargetMission : SetText("#gFF0FA0" ..strInfo);
		QuestLog_Desc:AddTextElement("#YMøc tiêu nhi®m vø:#W")
		QuestLog_Desc:AddTextElement("" .. strDesc);
		-- PushDebugMessage("strDesc:"..strDesc)
--		QuestLog_Desc:AddTextElement("" .. strReplace);
		DataPool:GetPlayerMission_ActivePos(nSelIndex);

---------------------------- C§n cänh møc tiêu nhi®m vø Begin ----------------------------
	local nScriptId_TeXie = DataPool:GetPlayerMission_Display(nSelIndex, 7)

	--[ 2021 Q 1 ] HoÕt ðµng ði¬m danh tháng 4 - Tuyên truy«n ÐÕi hµi anh hùng
	if nScriptId_TeXie == 250552 then
		QuestLog_Desc:AddTextElement("#{BFHX_210203_06}")
	end
	
	--[ 2022 Q 3 ] Thiªt kª hoÕt ðµng thß¶ng tu¥n kéo xe
	if nScriptId_TeXie == 888160 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_Guard(nSelIndex))
	end
		
	--Nhi®m vø rèn luy®n Võ ÐÕo t¥ng 2 - C§n cänh nhi®m vø 2
	if nScriptId_TeXie == 893187 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_LiLianMission21(nSelIndex))
	end
	if nScriptId_TeXie == 893197 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_LiLianMission22(nSelIndex))
	end
	if nScriptId_TeXie == 893207 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_LiLianMission23(nSelIndex))
	end

	--Nhi®m vø rèn luy®n Võ ÐÕo t¥ng 2 - C§n cänh nhi®m vø 4
	if nScriptId_TeXie == 893189 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_LiLianMission14(nSelIndex))
	end
	if nScriptId_TeXie == 893199 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_LiLianMission24(nSelIndex))
	end
	if nScriptId_TeXie == 893209 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_LiLianMission34(nSelIndex))
	end

	--Thiªt kª nhi®m vø tu luy®n h® th¯ng thiên phú m¾i begin
	if nScriptId_TeXie == 891274 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_XiuLianMission1(nSelIndex))
	end
	if nScriptId_TeXie == 891275 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_XiuLianMission2(nSelIndex))
	end
	if nScriptId_TeXie == 891276 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_XiuLianMission3(nSelIndex))
	end
	if nScriptId_TeXie == 891277 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_XiuLianMission4(nSelIndex))
	end
	if nScriptId_TeXie == 891278 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_XiuLianMission5(nSelIndex))
	end
	if nScriptId_TeXie == 891279 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_XiuLianMission6(nSelIndex))
	end
	if nScriptId_TeXie == 891280 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_XiuLianMission7(nSelIndex))
	end
	if nScriptId_TeXie == 891281 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_XiuLianMission8(nSelIndex))
	end
	--Thiªt kª nhi®m vø tu luy®n h® th¯ng thiên phú m¾i end
	
	--Mùa vui tuyªt bóng - Di chuy¬n
    if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 889265) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetHLXQJTarget(nSelIndex));
	end

	--HoÕt ðµng ði¬m danh Q 4
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 890638) then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetXunBaoLeFanTianTarget(nSelIndex));
	end

	--[HoÕt ðµng ð¯ vui ðèn l°ng Tªt Nguyên Tiêu 2017 ]
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 892384) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2017YXJCDM(nSelIndex));
    end
	
	--Nhi®m vø Sao lØa sinh NhÕn Môn 1
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 791022) then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_XingHuoYanMen01(nSelIndex));
	end	

	--// 2021 Nhi®m vø k¸ch bän-ypl -C¯t truy®n 1
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891083) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2021JuQing1(nSelIndex));
    end	

	--// 2021 Nhi®m vø k¸ch bän-ypl -C¯t truy®n 2
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891095) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2021JuQing2(nSelIndex));
    end	
	
	--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 2
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891219) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2021TianFu2(nSelIndex));
    end	
	
	--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 3
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891220) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2021TianFu3(nSelIndex));
    end	
	
	--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 4
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891221) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2021TianFu4(nSelIndex));
    end		

	--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 5
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891222) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2021TianFu5(nSelIndex));
    end	

	--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 6
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891223) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2021TianFu6(nSelIndex));
    end	

	--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 7
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891224) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2021TianFu7(nSelIndex));
    end	
	--HoÕt ðµng ði¬m danh gà tây l­ TÕ ½n tháng 11 Q 4 2021
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 888767) then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTrack_2021HuoJiDaKa(nSelIndex));
	end
	--Ði¬m danh theo mùa Q 4 2022
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 893090) then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTrack_2022Q1QTESignIn(nSelIndex));
	end
--	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 888779) then
--		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTrack_CleanForNewYear(nSelIndex));
--	end
	--//Kh·i ðµng trß¾c bän Thú h°n 2022 - ypl
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 893108) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2022PetYuRe(nSelIndex));		
	end	

	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 893242) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2022TianFu1(nSelIndex));
    end	

	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 893243) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2022TianFu2(nSelIndex));
    end	
  --Ði¬m danh mùa hè Q 2 2022
	local iMissionScript = DataPool:GetPlayerMission_Display(nSelIndex,7)
	if iMissionScript == 893176 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2022Q2XYPCA(nSelIndex));
	elseif iMissionScript == 893181 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_2022Q2CaiDan5(nSelIndex));
	end

	--if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 890046) then
        --QuestLog_Desc:AddTextElement("" .. QuestLog_GetTarget_GCJW(nSelIndex));
    --end	
---------------------------- C§n cänh møc tiêu nhi®m vø End ----------------------------

--Hi¬n th¸ có phäi th¶i gian g¤p ðôi hay không
		local nDoubleExp = DataPool:GetPlayerMission_Display(nSelIndex,6)

		local DoubleExp_Text = "";
		if nDoubleExp > 0 then
			local IsDouble = DataPool:GetPlayerMission_DataRound(nDoubleExp);

			if IsDouble > 0 then
				DoubleExp_Text = "#B Thß·ng nhi«u l¥n"
				QuestLog_Desc:AddTextElement(DoubleExp_Text);
			end
		end

--		AxTrace(0, 0, "strInfo= " .. strInfo );
	--Phía trß¾c có hi¬n th¸ nhi®m vø ðã hoàn thành chßa, v¸ trí ð¥u tiên là thông tin hoàn thành
		--TT 53675 xØ lý ð£c bi®t t¤t cä các script nhi®m vø không tuân thü quy chu¦n, không ð£t bit thÑ 0 cüa missionparam làm c¶ hoàn thành nhi®m vø
		local IsSpecial = 0
	    local nScriptId1 = DataPool:GetPlayerMission_Display(nSelIndex,7)
	    for i, findId in SpecialMissionList do
		    if nScriptId1 == findId then
			     IsSpecial = 1
			     break
		    end
	   end
	   if nScriptId1>=1020000 and nScriptId1<=1029999 then --T¤t cä các nhi®m vø ph¯i bi¬u khám phá ð«u c¥n xØ lý ð£c bi®t
	   	    IsSpecial = 1
	   end
	   if IsSpecial==0 then
		    MissionParam_Index = MissionParam_Index + 1;
		end

--		for i =0,7 do
--			AxTrace(0,0, "variable [" .. i .."] = " .. DataPool:GetPlayerMission_Variable(nSelIndex,i) );
--		end
--Hi¬n th¸ th¶i gian còn lÕi cüa nhi®m vø
		local nTotalTime = DataPool:GetPlayerMission_Display(nSelIndex,2);
		AxTrace(1,1,"nTotalTime="..nTotalTime)
		if( nTotalTime > 0 ) then
			local nRemainTime = DataPool:GetPlayerMission_RemainTime(nSelIndex);
			AxTrace(1,1,"nRemainTime="..nRemainTime)
			if(nTotalTime >0) then
--				QuestLog_Desc:AddTextElement(" ");
				local strRemainTime,strTotalTime,nSecond,nMinute,nHour; --Dengxx

				if(nTotalTime >= 60000*60) then
					nHour = math.floor(nTotalTime/60000/60)
					nMinute = math.floor((math.mod(nTotalTime,60000*60))/60000)
					nSecond = math.floor((math.mod(nTotalTime,60000))/1000)
					strTotalTime = nHour .. " gi¶ "..nMinute.." Phân "..nSecond.." Giây"
				elseif(nTotalTime >= 60000) then
					nMinute = nTotalTime/60000;
					strTotalTime = nMinute .. " Phân"
					nSecond = (nTotalTime - nMinute * 60000)/1000;
					strTotalTime = strTotalTime .. nSecond .." Giây"
				elseif(nTotalTime >= 1000) then
					strTotalTime = nTotalTime/1000 .." Giây"
				end

        if(nRemainTime >= 60000*60) then
					nHour = math.floor(nRemainTime/60000/60)
					nMinute = math.floor((math.mod(nRemainTime,60000*60))/60000)
					nSecond = math.floor((math.mod(nRemainTime,60000))/1000)
					strRemainTime = nHour .. " gi¶ "..nMinute.." Phân "..nSecond.." Giây"
				elseif(nRemainTime >= 60000) then
					nMinute = math.floor(nRemainTime/60000);
					strRemainTime = nMinute .. " Phân"
					nSecond = math.floor((nRemainTime - nMinute * 60000)/1000);
					strRemainTime = strRemainTime .. nSecond .." Giây"
				elseif(nRemainTime >= 1000) then
					strRemainTime = math.floor(nRemainTime/1000) .." Giây"
				else
					strRemainTime = "0 Giây"
				end

--Quest Log_Desc:Add Text Element("Th¶i gian còn lÕi: : " .. str Remain Time .."/".. str Total Time);
				QuestLog_Desc:AddTextElement("Th¶i gian còn lÕi: " .. strRemainTime );
--Ax Trace( 0 , 0 , "Th¶i gian [" .. n Sel Index .."] = " .. str Remain Time .. " param_index = "..Mission Param_Index);
			end
		end

		--Hi¬n th¸ s¯ vòng hi®n tÕi cüa nhi®m vø, tham s¯ thÑ ba cüa mis Info là s¯ vòng, hi¬n th¸ qua mission data
		--yanghui, ð£t c¶, hi¬n th¸ s¯ vòng qua mission data hay hi¬n th¸ s¯ vòng qua mission param
		local bShowByMD = 0;
		local nRound = DataPool:GetPlayerMission_Display(nSelIndex,3);
		if( nRound >= 0 ) then
			Mission_Variable = DataPool:GetPlayerMission_DataRound(nRound);

			if(Mission_Variable >= 0) then
				QuestLog_Desc:AddTextElement("#r #YS¯ vòng hi®n tÕi cüa nhi®m vø:#W"..Mission_Variable);
				bShowByMD = 1;
			end
		end

		--yanghui, nhi®m vø Thiên T¥m sØ døng mission param ð¬ tång hi¬n th¸ s¯ vòng
		if (bShowByMD == 0) then
			Mission_Variable = DataPool:GetPlayerMission_Variable(nSelIndex, 2);
			if (Mission_Variable == 229024) then
				Mission_Variable = DataPool:GetPlayerMission_Variable(nSelIndex, 5);
				if(Mission_Variable >= 0) then
					QuestLog_Desc:AddTextElement("#r #YS¯ vòng hi®n tÕi cüa nhi®m vø:#W"..Mission_Variable);
				end
			end
		end


--Hi¬n th¸ s¯ lßþng ngân phiªu cüa nhi®m vø
		if( DataPool:GetPlayerMission_Display(nSelIndex,4) > 0 ) then
			Mission_Variable = DataPool:GetPlayerMission_Variable(nSelIndex,MissionParam_Index);
			MissionParam_Index = MissionParam_Index + 1;

			if(Mission_Variable >0) then
--				QuestLog_Desc:AddTextElement(" ");
				silverdesc = DataPool:GetPlayerMission_BillName(nSelIndex);
				QuestLog_Desc:AddTextElement(silverdesc .. ":");
				QuestLog_Desc:AddMoneyElement(Mission_Variable);
				AxTrace(0,0, "Ngân phiªu [" .. nSelIndex .."] =" ..MissionParam_Index );
			end
		end
		QuestLog_Desc:AddTextElement(" ");
		if( DataPool:GetPlayerMission_Display(nSelIndex,5) <= 0 ) then
			QuestLog_Desc:AddTextElement("#YTình hình hoàn thành:#W")
		end

---------------------------- C§n cänh tình hình hoàn thành Begin ----------------------------

    --[ 2021 Q 1 ] HoÕt ðµng ði¬m danh tháng 4 - Tuyên truy«n ÐÕi hµi anh hùng
	if nScriptId_TeXie == 250552 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_XuanChuanYXDH_State(nSelIndex))
	end
	
	--[ 2022 Q 3 ] Thiªt kª hoÕt ðµng thß¶ng tu¥n kéo xe
	if nScriptId_TeXie == 888160 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_Guard(nSelIndex))
	end
	
	--Nhi®m vø rèn luy®n Võ ÐÕo t¥ng 2 - C§n cänh nhi®m vø 2
	if nScriptId_TeXie == 893187 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_LiLianMission21(nSelIndex))
	end
	if nScriptId_TeXie == 893197 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_LiLianMission22(nSelIndex))
	end
	if nScriptId_TeXie == 893207 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_LiLianMission23(nSelIndex))
	end

	--Nhi®m vø rèn luy®n Võ ÐÕo t¥ng 2 - C§n cänh nhi®m vø 4
--	if nScriptId_TeXie == 893189 then
--		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_LiLianMission14(nSelIndex))
--	end
--	if nScriptId_TeXie == 893199 then
--		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_LiLianMission24(nSelIndex))
--	end
--	if nScriptId_TeXie == 893209 then
--		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_LiLianMission34(nSelIndex))
--	end

	--Thiªt kª nhi®m vø tu luy®n h® th¯ng thiên phú m¾i begin
	if nScriptId_TeXie == 891274 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_XiuLianMission1(nSelIndex))
	end
	if nScriptId_TeXie == 891275 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_XiuLianMission2(nSelIndex))
	end
	if nScriptId_TeXie == 891276 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_XiuLianMission3(nSelIndex))
	end
	if nScriptId_TeXie == 891277 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_XiuLianMission4(nSelIndex))
	end
	if nScriptId_TeXie == 891278 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_XiuLianMission5(nSelIndex))
	end
	if nScriptId_TeXie == 891279 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_XiuLianMission6(nSelIndex))
	end
	if nScriptId_TeXie == 891280 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_XiuLianMission7(nSelIndex))
	end
	if nScriptId_TeXie == 891281 then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_XiuLianMission8(nSelIndex))
	end
	--Thiªt kª nhi®m vø tu luy®n h® th¯ng thiên phú m¾i end

	--Mùa vui tuyªt bóng - Di chuy¬n
    if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 889265) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_GetHLXQJComplete(nSelIndex));
    end

	--[HoÕt ðµng ð¯ vui ðèn l°ng Tªt Nguyên Tiêu 2017 ]
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 892384) then
        QuestLog_Desc:AddTextElement("\n" .. QuestLog_Complete_2017YXJCDM(nSelIndex));
	end
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 888779) then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_CleanForNewYear(nSelIndex));
	end
	
	--Nhi®m vø Sao lØa sinh NhÕn Môn 1
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 791022) then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_XingHuoYanMen01(nSelIndex));
	end	

	--// 2021 Nhi®m vø k¸ch bän-ypl -C¯t truy®n 1
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891083) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_2021JuQing1(nSelIndex));
    end	

	--// 2021 Nhi®m vø k¸ch bän-ypl -C¯t truy®n 2
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891095) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_2021JuQing2(nSelIndex));
    end		

	--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 2
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891219) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_2021TianFu2(nSelIndex));
    end	
	
	--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 3
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891220) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_2021TianFu3(nSelIndex));
    end		
	
	--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 4
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891221) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_2021TianFu4(nSelIndex));
    end	
	
	--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 5
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891222) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_2021TianFu5(nSelIndex));
    end	

	--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 6
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891223) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_2021TianFu6(nSelIndex));
    end

	--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 7
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 891224) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_2021TianFu7(nSelIndex));
	end
	
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 893090) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_2022Q1QTESignIn(nSelIndex));
    end
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 503000) then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_petsoul_per1(nSelIndex));
	end
	--Ði¬m danh mùa hè Q 2 2022
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 893176) then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_2022Q2XYPCA(nSelIndex));
	end
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 503001) then
		QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_petsoul_per2(nSelIndex));
	end
	
	--//Kh·i ðµng trß¾c bän Thú h°n 2022 - ypl
	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 893108) then
        QuestLog_Desc:AddTextElement("\n" .. QuestLog_Complete_2022PetYuRe(nSelIndex));
	end	

	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 893242) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_2022TianFu1(nSelIndex));
    end	

	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 893243) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_2022TianFu2(nSelIndex));
    end	

	if(DataPool:GetPlayerMission_Display(nSelIndex,7) == 890046) then
        QuestLog_Desc:AddTextElement("" .. QuestLog_Complete_GCJW(nSelIndex));
    end	
---------------------------- C§n cänh tình hình hoàn thành End ----------------------------
	
--NPC nhi®m vø c¥n giªt
		local nDemandKillNum,Kill_Random_Type = DataPool:GetPlayerMissionDemandKill_Num(nSelIndex);
		if( nDemandKillNum > 0 ) then
--			QuestLog_Desc:AddTextElement(" ");
			QuestLog_Desc:AddTextElement("Ðã giªt chªt:");
		end

		for i=1, nDemandKillNum do
			--NPC c¥n, ID NPC c¥n, c¥n bao nhiêu cái
			local nNPCName, nNum = DataPool:GetPlayerMissionDemand_NPC(i-1,Kill_Random_Type,nSelIndex);
			Mission_Variable = DataPool:GetPlayerMission_Variable(nSelIndex,MissionParam_Index,Kill_Random_Type,i-1);
			MissionParam_Index = MissionParam_Index + 1;
			AxTrace(0, 0, "nNPCName:" .. nNPCName);
			AxTrace(0, 0, "num:" .. nNum);

			QuestLog_Desc:AddTextElement(nNPCName .. "   "..Mission_Variable.. " / " .. nNum);
			AxTrace(0,0, "NPC [" .. nSelIndex .."] =" ..MissionParam_Index );
		end

--V§t ph¦m nhi®m vø c¥n
		local nDemandNum,Item_Random_Type= DataPool:GetPlayerMissionDemand_Num(nSelIndex);
		if( nDemandNum > 0 ) then
--			QuestLog_Desc:AddTextElement(" ");
			if(Item_Random_Type == -100) then
				QuestLog_Desc:AddTextElement("Ðã nµp:");
				Item_Random_Type = 0
			else
				QuestLog_Desc:AddTextElement("Ðã nh§n ðßþc :");
			end
		end

		for i=1, nDemandNum do
			--LoÕi yêu c¥u, ID v§t ph¦m yêu c¥u, s¯ lßþng yêu c¥u
			local szName,nItemID, nNum = DataPool:GetPlayerMissionDemand_Item(i-1,Item_Random_Type,nSelIndex);
--			Mission_Variable = DataPool:GetPlayerMission_Variable(nSelIndex,MissionParam_Index);
--			MissionParam_Index = MissionParam_Index + 1
			Mission_Variable = DataPool : GetPlayerMission_ItemCountNow(nItemID)
			--71435 SØa ð±i logic nhi®m vø "Tìm VÕn Linh ThÕch"
            if nItemID == 20309012 then
				Mission_Variable = Mission_Variable + DataPool : GetPlayerMission_ItemCountNow(20309020)
			end
			AxTrace(0, 0, "itemid:" .. nItemID)
			AxTrace(0, 0, "szName:" .. szName)
			AxTrace(0, 0, "num:" .. nNum)

			if Mission_Variable > nNum then
				Mission_Variable = nNum
			end


--			QuestLog_Desc:AddItemElement(nItemID, nNum, 0);
			local Mission_Variable2 = DataPool:GetPlayerMission_Variable(nSelIndex,0);
			if Mission_Variable2 > 0 then
				Mission_Variable = nNum
			end
			QuestLog_Desc:AddTextElement(szName .. "   " .. Mission_Variable .. " / " .. nNum);
		end

-----------------------------------------------------------------------------------
--V§t ph¦m tùy chïnh cüa nhi®m vø
		local nCustomNum = DataPool:GetPlayerMissionCustom_Num(nSelIndex);
		if( nCustomNum > 0 ) then
			QuestLog_Desc:AddTextElement(" ");
		end

		for i=1, nCustomNum do
			--NPC c¥n, ID NPC c¥n, c¥n bao nhiêu cái
			local strCustom, nNum = DataPool:GetPlayerMissionCustom(i-1);
			Mission_Variable = DataPool:GetPlayerMission_Variable(nSelIndex,MissionParam_Index);
			MissionParam_Index = MissionParam_Index + 1;
			AxTrace(0, 0, "strCustom = " .. strCustom);
			AxTrace(0, 0, "nNum = " .. nNum);

			if nNum == 0 then
				QuestLog_Desc:AddTextElement(strCustom);
			else
				QuestLog_Desc:AddTextElement(strCustom .. "   ".. Mission_Variable .. " / " .. nNum);
			end
		end

-----------------------------------------------------------------------------------

--V§t ph¦m ngçu nhiên tùy chïnh cüa nhi®m vø do zz thêm

	local nRandomCustomNum = DataPool:GetPlayerMissionRandomCustom_Num(nSelIndex);
	if( nRandomCustomNum > 0 ) then
			QuestLog_Desc:AddTextElement(" ");
	end
	for i=1,nRandomCustomNum do
		local strCustom, nNeedNum,nCompleteNum = DataPool:GetPlayerMissionRandomCustom(i-1,nSelIndex);
		if nNeedNum == 0 then
			QuestLog_Desc:AddTextElement(strCustom);
		else
			QuestLog_Desc:AddTextElement(strCustom .. "   ".. nCompleteNum .. " / " .. nNeedNum);
		end
	end
----------------------------------------------------------------------------------

		QuestLog_Desc:AddTextElement(" ");
		local nBonusNum = DataPool:GetPlayerMissionBonus_Num();

		if( nBonusNum > 0 ) then
			QuestLog_Desc:AddTextElement("#YPh¥n thß·ng:#W");
		end
		local nRadio = 1;
		local nRand = 1;

		for i=1, nBonusNum do
			--LoÕi ph¥n thß·ng, ID v§t ph¦m thß·ng, s¯ lßþng thß·ng
			local strType, nItemID, nNum = DataPool:GetPlayerMissionBonus_Item(i-1);
			if(strType == "money" and nNum > 0 )then
--Quest Log_Desc:Add Text Element("Thß·ng bÕc:");
				--— ðây có xØ lý ð£c bi®t cho nhi®m vø tu¥n hoàn c¯t truy®n
				local nScriptId = DataPool:GetPlayerMission_Display(nSelIndex,7)
				if (nScriptId >= 890000 and nScriptId <= 890005) then
					QuestLog_Desc:AddJiaoZiElement(nNum)
				else
					if (nScriptId >= 1010243 and nScriptId <= 1010250) or
					 (nScriptId >= 1010402 and nScriptId <= 1010409) or
					 (nScriptId >= 1018000 and nScriptId <= 1018033) or
					 (nScriptId >= 1018050 and nScriptId <= 1018084) or
					 (nScriptId >= 1018100 and nScriptId <= 1018155) or
					 (nScriptId >= 1018200 and nScriptId <= 1018235) or
					 (nScriptId >= 1018300 and nScriptId <= 1018311) or
					 (nScriptId >= 1018350 and nScriptId <= 1018352) or
					 (nScriptId >= 1018360 and nScriptId <= 1018367) or
					 (nScriptId >= 1018400 and nScriptId <= 1018455) or
					 (nScriptId >= 1018500 and nScriptId <= 1018504) or
					 (nScriptId >= 1018530 and nScriptId <= 1018541) or
					 (nScriptId >= 1018560 and nScriptId <= 1018566) or
					 (nScriptId >= 1038000 and nScriptId <= 1038040) or
					 (nScriptId >= 1038110 and nScriptId <= 1038114) or
					 (nScriptId >= 1039000 and nScriptId <= 1039011) or
					 (nScriptId >= 1039020 and nScriptId <= 1039024) or
					 (nScriptId >= 1039100 and nScriptId <= 1039104) or
					 (nScriptId >= 1038100 and nScriptId <= 1038104) or
					 (nScriptId >= 1039110 and nScriptId <= 1039126) or
					 (nScriptId >= 1039200 and nScriptId <= 1039211) or
					 (nScriptId >= 1039250 and nScriptId <= 1039259) or
					 (nScriptId >= 1039300 and nScriptId <= 1039312) or
					 (nScriptId >= 1039350 and nScriptId <= 1039357) or
					 (nScriptId >= 1039400 and nScriptId <= 1039412) or
					 (nScriptId >= 1039450 and nScriptId <= 1039462) or
					 (nScriptId >= 1039500 and nScriptId <= 1039511) or
					 (nScriptId >= 1039550 and nScriptId <= 1039554) or
					 (nScriptId >= 1039600 and nScriptId <= 1039612) or
					 (nScriptId >= 1009000 and nScriptId <= 1009027) or
					 (nScriptId >= 1009100 and nScriptId <= 1009103) then

						--SØ døng c¤p ðµ cüa ngß¶i ch½i ð¬ tính ph¥n thß·ng nh§n ðßþc
						nNum = tonumber(Player:GetData("LEVEL") * 18 -101)
					end

					QuestLog_Desc:AddMoneyElement(nNum);
				end
			elseif(strType == "moneyjz" and nNum > 0) then
				QuestLog_Desc:AddJiaoZiElement(nNum)
			elseif(strType == "item") then
--Quest Log_Desc:Add Text Element("V§t ph¦m thß·ng c¯ ð¸nh:");
				local ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
				QuestLog_Desc:AddActionElement(ActionID, nNum, 0);
			elseif(strType == "itemrand") then
				if (nRand == 1) then
					nRand = 0;
					QuestLog_Desc:AddTextElement("V§t ph¦m thß·ng ngçu nhiên:");
					local ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
					QuestLog_Desc:AddActionElement(ActionID, nNum, 0);
				end
--				local ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
--				QuestLog_Desc:AddActionElement(ActionID, nNum, 0);
--				QuestLog_Desc:AddItemElement(-1, nNum, 0);
			elseif(strType == "itemradio") then
				bBeingRadio = 1;
				if (nRadio == 1) then
					nRadio = 0;
					QuestLog_Desc:AddTextElement("Ch÷n mµt trong các v§t ph¦m sau làm ph¥n thß·ng");
				end
				AxTrace(0, 0, "nItemID:" .. nItemID);
				local ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
				AxTrace(0, 0, "ActionID:" .. ActionID);
				QuestLog_Desc:AddActionElement(ActionID,nNum, 0 ,0);
--				QuestLog_Desc:AddItemElement(nItemID, nNum, 1 ,1);
			end
		end

		--------------------------------------------------------------------------------
		--XØ lý ð£c bi®t hoÕt ðµng thß¶ng ngày Giáng sinh 2009
		--Add by Jiang Yin
		--------------------------------------------------------------------------------
		local nScriptId = DataPool:GetPlayerMission_Display(nSelIndex, 7)
		if nScriptId == 808200 then
			local strIndex = DataPool:GetPlayerMission_Variable(nSelIndex, 1)
			local strTemp = DataPool:GetPlayerMission_StrList(strIndex)
			local pos = string.find(strTemp, "%%s")
			if pos ~= nil then
				strTemp = string.sub(strTemp, 1, pos - 1) .. DataPool:GetPlayerMission_Variable(nSelIndex, 2) .. string.sub(strTemp,  pos + 2)
			end
			QuestLog_Desc:AddTextElement(strTemp)
		end
		--------------------------------------------------------------------------------
		--XØ lý ð£c bi®t hoÕt ðµng thß¶ng ngày Giáng sinh 2009 hoàn t¤t
		--------------------------------------------------------------------------------

		QuestLog_TrackButtonState();
end

function Abnegate_Quest()
	if(k<1 or QuestLog_Listbox:GetFirstSelectItem() < 0) then
		return;
	end
	if(Current_Select < 100) then
		DataPool : Mission_Abnegate_Popup( Current_Select, DataPool:GetPlayerMission_Memo(Current_Select));
	end
end

function CompareTable(table_a,table_b)
	if table_a[4] < table_b[4] then
		return true
	else
		return false
	end
end

function QuestLog_MissionTrack_Clicked()
	local nCheck = QuestLog_Mode1:GetCheck();  --TrÕng thái sau khi nh¤p
	if (nCheck > 0) then
		OpenWindow("MissionTrack");
		DataPool:SetTrackFuncShow(1, 1);
	else
		CloseWindow("MissionTrack");
		DataPool:SetTrackFuncShow(1, 0);
	end
end

function QuestLog_CampaignTrack_Clicked()
	local nCheck = QuestLog_Mode2:GetCheck();  --TrÕng thái sau khi nh¤p
	if (nCheck > 0) then
		OpenWindow("CampaignTrack");
		DataPool:SetTrackFuncShow(2, 1);
	else
		CloseWindow("CampaignTrack");
		DataPool:SetTrackFuncShow(2, 0);
	end
end

function QuestLog_ShowWindow()
	this:TogleShow();
	local nMissionTrackShow = DataPool:IsTrackFuncShow(1);
	local nCampaignTrackShow = DataPool:IsTrackFuncShow(2);
	if (nMissionTrackShow > 0) then
		QuestLog_Mode1:SetCheck(1);
	else
		QuestLog_Mode1:SetCheck(0);
	end
	if (nCampaignTrackShow > 0) then
		QuestLog_Mode2:SetCheck(1);
	else
		QuestLog_Mode2:SetCheck(0);
	end
end

function QuestLog_TrackButtonState()
	if( 1 ~= CurList ) then
		QuestLog_Refuse:SetText("#{INTERFACE_XML_301}");
		QuestLog_Refuse:Enable();
    	return
	end

	local nSelIndex = QuestLog_Listbox:GetFirstSelectItem();
	local nCanTrack = DataPool:GetPlayerMissionTrackType(nSelIndex);
	local MissionKind = DataPool:GetPlayerMission_Kind(nSelIndex);
	--Nhi®m vø quan h® không th¬ theo dõi
	if (nCanTrack > 0 and MissionKind ~= 10) then
		local nTrackOpen = DataPool:IsMissionTrackOpen(nSelIndex);
		if (nTrackOpen > 0) then
			QuestLog_Refuse:SetText("Hüy theo dõi");
		else
			QuestLog_Refuse:SetText("B¡t ð¥u theo dõi");
		end
		QuestLog_Refuse:Enable();
	else
		QuestLog_Refuse:SetText("Không th¬ theo dõi");
		QuestLog_Refuse:Disable();
	end
end

function QuestLog_TrackCancelOrOpen()
	if( 1 ~= CurList ) then
			--Nhi®m vø có th¬ nh§n ðã ðóng
			this:Hide();
    	return
	end

	local nSelIndex = QuestLog_Listbox:GetFirstSelectItem();
	local nCanTrack = DataPool:GetPlayerMissionTrackType(nSelIndex);
	if (nCanTrack > 0) then
		local nTrackOpen = DataPool:IsMissionTrackOpen(nSelIndex);
		if (nTrackOpen > 0) then
			DataPool:SetMissionTrackOpen(nSelIndex, 0);
		else
			if (DataPool:IsTrackFuncShow(1) == 0) then
				OpenWindow("MissionTrack");
				DataPool:SetTrackFuncShow(1, 1);
			end
			DataPool:SetMissionTrackOpen(nSelIndex, 1);
		end
		QuestLog_UpdateListbox();
		DataPool:UpdateMissionTrack();
	end
end
--TT 53675 xØ lý ð£c bi®t t¤t cä các script nhi®m vø không tuân thü quy chu¦n, không ð£t bit thÑ 0 cüa missionparam làm c¶ hoàn thành nhi®m vø, xác ð¸nh nhi®m vø ðã hoàn thành
function IsMissionSuccess(nSelIndex)
       local MissionParam_Index = 0
       local Mission_Variable = 0
--NPC nhi®m vø c¥n giªt
		local nDemandKillNum,Kill_Random_Type = DataPool:GetPlayerMissionDemandKill_Num(nSelIndex);
		if( nDemandKillNum > 0 ) then
			for i=1, nDemandKillNum do
				--NPC c¥n, ID NPC c¥n, c¥n bao nhiêu cái
				local nNPCName, nNum = DataPool:GetPlayerMissionDemand_NPC(i-1,Kill_Random_Type,nSelIndex);
				Mission_Variable = DataPool:GetPlayerMission_Variable(nSelIndex,MissionParam_Index,Kill_Random_Type,i-1);
				MissionParam_Index = MissionParam_Index + 1;
				if Mission_Variable < nNum then
					return 0
				end
			end
		end

--V§t ph¦m nhi®m vø c¥n
		local nDemandNum,Item_Random_Type= DataPool:GetPlayerMissionDemand_Num(nSelIndex);
		if( nDemandNum > 0 ) then
			for i=1, nDemandNum do
				--LoÕi yêu c¥u, ID v§t ph¦m yêu c¥u, s¯ lßþng yêu c¥u
				local szName,nItemID, nNum = DataPool:GetPlayerMissionDemand_Item(i-1,Item_Random_Type,nSelIndex);
				Mission_Variable = DataPool : GetPlayerMission_ItemCountNow(nItemID)
				 if Mission_Variable < nNum then
					return 0
				 end
			 end
		 end

-----------------------------------------------------------------------------------
--V§t ph¦m tùy chïnh cüa nhi®m vø
		local nCustomNum = DataPool:GetPlayerMissionCustom_Num(nSelIndex);
		if( nCustomNum > 0 ) then
			for i=1, nCustomNum do
				--NPC c¥n, ID NPC c¥n, c¥n bao nhiêu cái
				local strCustom, nNum = DataPool:GetPlayerMissionCustom(i-1);
				Mission_Variable = DataPool:GetPlayerMission_Variable(nSelIndex,MissionParam_Index);
				MissionParam_Index = MissionParam_Index + 1;
				if Mission_Variable < nNum then
				    return 0
				end
			end
		end

-----------------------------------------------------------------------------------

--V§t ph¦m ngçu nhiên tùy chïnh cüa nhi®m vø do zz thêm

	local nRandomCustomNum = DataPool:GetPlayerMissionRandomCustom_Num(nSelIndex);
	if( nRandomCustomNum > 0 ) then
		for i=1,nRandomCustomNum do
			local strCustom, nNeedNum,nCompleteNum = DataPool:GetPlayerMissionRandomCustom(i-1,nSelIndex);
			if nCompleteNum < nNeedNum then
				return 0
			end
		end
	end

	return 1
end


function QuestLog_Complete_petsoul_per1(nMissionIndex)
		local str = "Ðánh bÕi"
		local monstername = 
		{
			[49816] = "Tàn Thú U H°n",
			[49817] = "Tàn Thú Tà Phách",
			[49818] = "Tàn Thú Ác ThÑc",
		}
		
		local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 ) 
		local monsterindex = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 ) 
		local index2 = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 ) 
		str = str..monstername[monsterindex].." "..index.."/"..index2

		
		return str


    
end

function QuestLog_Complete_petsoul_per2(nMissionIndex)
	local str = "Nh§n ðßþc tin tÑc tr÷ng ðÕi:"

	
	local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 ) 
	str = str.." "..index.."/"..1

	
	return str



end



function QuestLog_GetXunBaoLeFanTianTarget( nMissionIndex )

    local pos =
	{
		--Tô Châu	Bªn tàu(238,81),Vån Miªu(90,81),Âu Dã TØ(266,138)
		[1] = {
			[1] = {SceneID = 1, PosX = 238, PosZ = 81,	SceneName = "Tô Châu",	SubName = "Bªn tàu"},
			[2] = {SceneID = 1, PosX = 90,	PosZ = 81,	SceneName = "Tô Châu",	SubName = "Vån Miªu"},
			[3] = {SceneID = 1, PosX = 266, PosZ = 138,	SceneName = "Tô Châu",	SubName = "Âu Dã TØ"},
		},	
		--LÕc Dß½ng	Ti®m vû khí(209,154),Nguy®t Lão(48,62),Tiêu Cøc (84,118)
		[2] = {	
			[1] = {SceneID = 0, PosX = 209, PosZ = 154,	SceneName = "LÕc Dß½ng",	SubName = "Ti®m vû khí"},
			[2] = {SceneID = 0, PosX = 48,	PosZ = 62,	SceneName = "LÕc Dß½ng",	SubName = "Nguy®t Lão"},
			[3] = {SceneID = 0, PosX = 84, 	PosZ = 118,	SceneName = "LÕc Dß½ng",	SubName = "Tiêu Cøc"},
		},	
		--ÐÕi Lý	V÷ng Thß½ng Ðài(240,56),Ngû Hoa Ðàn(160,169),Vân Phiêu Phiêu(264,128)
		[3] = {	
			[1] = {SceneID = 2, PosX = 240, PosZ = 56,	SceneName = "ÐÕi Lý",	SubName = "V÷ng Thß½ng Ðài"},
			[2] = {SceneID = 2, PosX = 160, PosZ = 169,	SceneName = "ÐÕi Lý",	SubName = "Ngû Hoa Ðàn"},
			[3] = {SceneID = 2, PosX = 264, PosZ = 128,	SceneName = "ÐÕi Lý",	SubName = "Vân Phiêu Phiêu"},
		},
	}

    local index_suzhou  = 1
    local index_luoyang = 2
    local index_dali    = 3

    local sub_suzhou = DataPool:GetPlayerMission_Variable( nMissionIndex, 5 )
    local sub_luoyang = DataPool:GetPlayerMission_Variable( nMissionIndex, 6 )
    local sub_dali = DataPool:GetPlayerMission_Variable( nMissionIndex, 7 )

    local city_suzhou = pos[index_suzhou][sub_suzhou].SceneName;
    local posx_suzhou = pos[index_suzhou][sub_suzhou].PosX;
    local posz_suzhou = pos[index_suzhou][sub_suzhou].PosZ;
    local sceneid_suzhou = pos[index_suzhou][sub_suzhou].SceneID;
    local SubName_suzhou = pos[index_suzhou][sub_suzhou].SubName;

    local city_luoyang = pos[index_luoyang][sub_luoyang].SceneName;
    local posx_luoyang = pos[index_luoyang][sub_luoyang].PosX;
    local posz_luoyang = pos[index_luoyang][sub_luoyang].PosZ;
    local sceneid_luoyang = pos[index_luoyang][sub_luoyang].SceneID;
    local SubName_luoyang = pos[index_luoyang][sub_luoyang].SubName;

    local city_dali = pos[index_dali][sub_dali].SceneName;
    local posx_dali = pos[index_dali][sub_dali].PosX;
    local posz_dali = pos[index_dali][sub_dali].PosZ;
    local sceneid_dali = pos[index_dali][sub_dali].SceneID;
    local SubName_dali = pos[index_dali][sub_dali].SubName;

    local strComplete = ScriptGlobal_Format("#{XBLFT_131112_38}",SubName_suzhou, posx_suzhou,posz_suzhou, SubName_luoyang, posx_luoyang,posz_luoyang,SubName_dali,posx_dali,posz_dali)

    return strComplete
end

--[HoÕt ðµng ð¯ vui ðèn l°ng Tªt Nguyên Tiêu 2017 ]
function QuestLog_GetTarget_2017YXJCDM( nSelIndex )
	local Lanterns_Info =
	{
		{LanterID = 1, 	LanternDataID = "L°ng ðèn mçu ð½n LÕc Th¥n", PosX = 175, PosZ = 202, aiType = 3, sceneID = {0}, dir=3.14 },
		{LanterID = 2, 	LanternDataID = "L°ng ðèn phong hoa tuyªt nguy®t", PosX = 171, PosZ = 202, aiType = 3, sceneID = {0}, dir=3.14 },
		{LanterID = 3, 	LanternDataID = "L°ng ðèn gió sen u¯n khúc", PosX = 171, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },
		{LanterID = 4, 	LanternDataID = "Ðèn l°ng Vân Thê Trúc Kính", PosX = 175, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },
		{LanterID = 5, 	LanternDataID = "Ðèn l°ng Mai c Xuân Täo", PosX = 179, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },
		{LanterID = 6, 	LanternDataID = "Ðèn l°ng Ng÷c Vû QuÏnh Lâu", PosX = 183, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },
		{LanterID = 7, LanternDataID = "Ðèn l°ng Lßu Thüy Ðào Hoa", PosX = 187, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },
		{LanterID = 8, LanternDataID = "Ðèn l°ng Tam Ðài Vân Thüy", PosX = 191, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },	
		{LanterID = 9, LanternDataID = "Ðèn l°ng H° Tân Tình Vû", PosX = 195, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },	
		{LanterID = 10, LanternDataID = "Ðèn l°ng Li­u Lãng Vån Oanh", PosX = 195, PosZ = 202, aiType = 3, sceneID = {0}, dir=3.14 },	
		{LanterID = 11, LanternDataID = "Ðèn l°ng Hoa Cäng Quan Ngß", PosX = 191, PosZ = 202, aiType = 3, sceneID = {0}, dir=3.14 },		
	}
	
	local index = DataPool:GetPlayerMission_Variable( nSelIndex, 1 ) + 1
	if index > table.getn(Lanterns_Info) then
		index = table.getn(Lanterns_Info)
	end
	if index >= 1 and index <= table.getn(Lanterns_Info) then
		local str = ScriptGlobal_Format("#{YXCDM_161114_18}", Lanterns_Info[index].PosX, Lanterns_Info[index].PosZ, Lanterns_Info[index].LanternDataID, Lanterns_Info[index].LanternDataID)
		return str	
	else
		return ""
	end
	
end

--[HoÕt ðµng ð¯ vui ðèn l°ng Tªt Nguyên Tiêu 2017 ]
function QuestLog_Complete_2017YXJCDM( nSelIndex)
	local index = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local str = ScriptGlobal_Format("#{YXCDM_161114_19}", index)
	return str	
end

--[HoÕt ðµng ð¯ vui ðèn l°ng Tªt Nguyên Tiêu 2017 ]
function QuestLog_GetTrack_2017YXJCDM( nSelIndex )

	local Lanterns_Info =
	{
		{LanterID = 1, 	LanternDataID = "L°ng ðèn mçu ð½n LÕc Th¥n", PosX = 175, PosZ = 202, aiType = 3, sceneID = {0}, dir=3.14 },
		{LanterID = 2, 	LanternDataID = "L°ng ðèn phong hoa tuyªt nguy®t", PosX = 171, PosZ = 202, aiType = 3, sceneID = {0}, dir=3.14 },
		{LanterID = 3, 	LanternDataID = "L°ng ðèn gió sen u¯n khúc", PosX = 171, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },
		{LanterID = 4, 	LanternDataID = "Ðèn l°ng Vân Thê Trúc Kính", PosX = 175, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },
		{LanterID = 5, 	LanternDataID = "Ðèn l°ng Mai c Xuân Täo", PosX = 179, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },
		{LanterID = 6, 	LanternDataID = "Ðèn l°ng Ng÷c Vû QuÏnh Lâu", PosX = 183, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },
		{LanterID = 7, LanternDataID = "Ðèn l°ng Lßu Thüy Ðào Hoa", PosX = 187, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },
		{LanterID = 8, LanternDataID = "Ðèn l°ng Tam Ðài Vân Thüy", PosX = 191, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },	
		{LanterID = 9, LanternDataID = "Ðèn l°ng H° Tân Tình Vû", PosX = 195, PosZ = 197, aiType = 3, sceneID = {0}, dir=0 },	
		{LanterID = 10, LanternDataID = "Ðèn l°ng Li­u Lãng Vån Oanh", PosX = 195, PosZ = 202, aiType = 3, sceneID = {0}, dir=3.14 },	
		{LanterID = 11, LanternDataID = "Ðèn l°ng Hoa Cäng Quan Ngß", PosX = 191, PosZ = 202, aiType = 3, sceneID = {0}, dir=3.14 },	
	}
	
	local index = DataPool:GetPlayerMission_Variable( nSelIndex, 1 ) + 1
	if index >= 1 and index <= table.getn(Lanterns_Info) then
		local str = ScriptGlobal_Format("#{YXCDM_161114_61}", Lanterns_Info[index].PosX, Lanterns_Info[index].PosZ, Lanterns_Info[index].LanternDataID, Lanterns_Info[index].LanternDataID)
		return str	
	else
		return ""
	end
	
end

-- !!!reloadscript =QuestLog
--Nhi®m vø Sao lØa sinh NhÕn Môn 1 - Møc tiêu nhi®m vø
function QuestLog_GetTarget_XingHuoYanMen01( nSelIndex )
	local bFinish 			= DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local nProcessStepNum 	= DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local nNewProccessDay 	= DataPool:GetPlayerMission_Variable( nSelIndex, 2 )

	local nCurDay 		= tonumber(DataPool:GetServerDayTime())

	-- PushDebugMessage("bFinish:"..bFinish..",nProcessStepNum:"..nProcessStepNum..",nNewProccessDay:"..nNewProccessDay..",nCurDay:"..nCurDay)

	--Chßa hoàn thành
	if nProcessStepNum < 1 then
		if nCurDay < nNewProccessDay then
			--Giai ðoÕn 2
			return "#{XHSYM_20220426_74}"
		else
			--Giai ðoÕn 3
			return "#{XHSYM_20220426_132}"
		end
	else
		--Ðã hoàn thành
		if nCurDay < nNewProccessDay then
			--Giai ðoÕn 2
			return "#{XHSYM_20220426_131}"
		else
			--Giai ðoÕn 3
			return "#{XHSYM_20220426_137}"
		end
	end

	return ""
end

--Nhi®m vø Sao lØa sinh NhÕn Môn 1 - Nh¡c nh· hoàn thành nhi®m vø
function QuestLog_Complete_XingHuoYanMen01( nSelIndex )

	local bFinish 			= DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local nProcessStepNum 	= DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local nNewProccessDay 	= DataPool:GetPlayerMission_Variable( nSelIndex, 2 )

	-- local nCurDay 		= tonumber(DataPool:GetServerDayTime())

	-- PushDebugMessage("bFinish:"..bFinish..",nProcessStepNum:"..nProcessStepNum..",nNewProccessDay:"..nNewProccessDay..",nCurDay:"..nCurDay)

	--Chßa hoàn thành
	if 1 ~= nProcessStepNum then
		return ScriptGlobal_Format("#{XHSYM_20220426_75}",  0)
	end

	return ScriptGlobal_Format("#{XHSYM_20220426_75}", 1)
end

--// 2021 Nhi®m vø k¸ch bän-ypl -C¯t truy®n 1
function QuestLog_GetTarget_2021JuQing1( nSelIndex )

	local Finish = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local index = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	
	local str = ""
	
	if Finish == 1 then
		str = "    ".."#{YXDHYD_20210207_141}"--.."\r".."#{YXDHYD_20210207_142}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 1, 1)
		return str
	end
	
	str = ""
	if index == 0 then
		str = "    ".."#{YXDHYD_20210207_141}"--.."\r".."#{YXDHYD_20210207_141}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 0, 1)
	elseif index == 1 then
		str = "    ".."#{YXDHYD_210224_01}"--.."\r".."#{YXDHYD_210224_02}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 0, 1)
	elseif index == 2 then
		str = "    ".."#{YXDHYD_210224_04}"--.."\r".."#{YXDHYD_210224_05}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 2)
	elseif index == 3 then
		str = "    ".."#{YXDHYD_210224_06}"--.."\r".."#{YXDHYD_210224_07}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 0, 1)
	elseif index == 4 then
		str = "    ".."#{YXDHYD_210224_08}"--.."\r".."#{YXDHYD_210224_09}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 0, 1)
	elseif index == 5 then
		str = "    ".."#{YXDHYD_210224_10}"--.."\r".."#{YXDHYD_20210304_10}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 0, 1)
	elseif index == 6 then
		str = "    ".."#{YXDHYD_210224_11}"--.."\r".."#{YXDHYD_210224_12}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 0, 1)
	elseif index == 7 then
		str = "    ".."#{YXDHYD_210224_13}"--.."\r".."#{YXDHYD_210224_14}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 0, 1)
	end
	
	return str	
	
end

--// 2021 Nhi®m vø k¸ch bän-ypl -C¯t truy®n 1
function QuestLog_Complete_2021JuQing1( nSelIndex)
	local Finish = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local index = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	
	local str = ""
	
	if Finish == 1 then
		str = "\n".."#{YXDHYD_20210207_142}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 1, 1)
		return str
	end
	
	str = ""
	if index == 0 then
		str = "\n".."#{YXDHYD_20210207_142}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 1 then
		str = "\n".."#{YXDHYD_210224_02}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 2 then
		str = "\n".."#{YXDHYD_210224_05}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 2)
	elseif index == 3 then
		str = "\n".."#{YXDHYD_210224_07}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 4 then
		str = "\n".."#{YXDHYD_210224_09}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 5 then
		str = "\n".."#{YXDHYD_20210304_10}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 6 then
		str = "\n".."#{YXDHYD_210224_12}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 7 then
		str = "\n".."#{YXDHYD_210224_14}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	end
	
	return str	
end

--// 2021 Nhi®m vø k¸ch bän-ypl -C¯t truy®n 1
function QuestLog_GetTrack_2021JuQing1( nSelIndex )

	local Finish = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local index = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	
	local str = ""
	
	if Finish == 1 then
		str = "#W".."#{YXDHYD_20210207_141}"--.."\r".."#{YXDHYD_20210207_142}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 1, 1)
		return str
	end
	
	str = ""
	
	if index == 0 then
		str = "#W".."#{YXDHYD_20210207_141}".."\n".."   ".."#{YXDHYD_20210207_142}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 1 then
		str = "#W".."#{YXDHYD_210224_01}".."\n".."   ".."#{YXDHYD_210224_02}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 2 then
		str = "#W".."#{YXDHYD_210224_04}".."\n".."   ".."#{YXDHYD_210224_05}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 2)
	elseif index == 3 then
		str = "#W".."#{YXDHYD_210224_06}".."\n".."   ".."#{YXDHYD_210224_07}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 4 then
		str = "#W".."#{YXDHYD_210224_08}".."\n".."   ".."#{YXDHYD_210224_09}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 5 then
		str = "#W".."#{YXDHYD_210224_10}".."\n".."   ".."#{YXDHYD_20210304_10}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 6 then
		str = "#W".."#{YXDHYD_210224_11}".."\n".."   ".."#{YXDHYD_210224_12}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 7 then
		str = "#W".."#{YXDHYD_210224_13}".."\n".."   ".."#{YXDHYD_210224_14}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	end
	
	return str	
	
end

--// 2021 Nhi®m vø k¸ch bän-ypl -C¯t truy®n 2
function QuestLog_GetTarget_2021JuQing2( nSelIndex )

	local Finish = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local index = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	
	local str = ""
	
	if Finish == 1 then
		str = "    ".."#{YXDHYD_20210207_223}"--.."\r".."#{YXDHYD_20210207_142}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 1, 1)
		return str
	end
	
	str = ""
	if index == 0 then
		str = "    ".."#{YXDHYD_20210207_223}"--.."\r".."#{YXDHYD_20210207_141}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 0, 1)
	elseif index == 1 then
		str = "    ".."#{YXDHYD_210224_15}"--.."\r".."#{YXDHYD_210224_02}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 0, 1)
	elseif index == 2 then
		str = "    ".."#{YXDHYD_210224_17}"--.."\r".."#{YXDHYD_210224_05}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 2)
	elseif index == 3 then
		str = "    ".."#{YXDHYD_210224_19}"--.."\r".."#{YXDHYD_210224_07}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 0, 1)
	elseif index == 4 then
		str = "    ".."#{YXDHYD_210224_21}"--.."\r".."#{YXDHYD_210224_09}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 0, 1)
	end
	
	return str	
	
end

--// 2021 Nhi®m vø k¸ch bän-ypl -C¯t truy®n 2
function QuestLog_Complete_2021JuQing2( nSelIndex)
	local Finish = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local index = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	
	local str = ""
	
	if Finish == 1 then
		str = "\n".."#{YXDHYD_20210207_224}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 1, 1)
		return str
	end
	
	str = ""
	if index == 0 then
		str = "\n".."#{YXDHYD_20210207_224}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 1 then
		str = "\n".."#{YXDHYD_210224_16}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 2 then
		str = "\n".."#{YXDHYD_210224_18}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 3 then
		str = "\n".."#{YXDHYD_210224_20}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 4 then
		str = "\n".."#{YXDHYD_210224_22}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	end
	
	return str	
end

--// 2021 Nhi®m vø k¸ch bän-ypl -C¯t truy®n 2
function QuestLog_GetTrack_2021JuQing2( nSelIndex )

	local Finish = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local index = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	
	local str = ""
	
	if Finish == 1 then
		str = "#W".."#{YXDHYD_20210207_223}"--.."\r".."#{YXDHYD_20210207_142}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", 1, 1)
		return str
	end
	
	str = ""
	
	if index == 0 then
		str = "#W".."#{YXDHYD_20210207_223}".."\n".."   ".."#{YXDHYD_20210207_224}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 1 then
		str = "#W".."#{YXDHYD_210224_15}".."\n".."   ".."#{YXDHYD_210224_16}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 2 then
		str = "#W".."#{YXDHYD_210224_17}".."\n".."   ".."#{YXDHYD_210224_18}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 3 then
		str = "#W".."#{YXDHYD_210224_19}".."\n".."   ".."#{YXDHYD_210224_20}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	elseif index == 4 then
		str = "#W".."#{YXDHYD_210224_21}".."\n".."   ".."#{YXDHYD_210224_22}"..ScriptGlobal_Format("#{YXDHYD_210224_03}", param2, 1)
	end
	
	return str	
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 2
function QuestLog_GetTarget_2021TianFu2(nSelIndex)

	local menpaiID = Player : GetData("MEMPAI")
	local str = ""
	if menpaiID == 0 then
		str = "#{TFYD_210729_47}"
	elseif menpaiID == 1 then 
		str = "#{TFYD_210729_48}"
	elseif menpaiID == 2 then 
		str = "#{TFYD_210729_49}"
	elseif menpaiID == 3 then 
		str = "#{TFYD_210729_50}"
	elseif menpaiID == 4 then 
		str = "#{TFYD_210729_51}"
	elseif menpaiID == 5 then 
		str = "#{TFYD_210729_52}"
	elseif menpaiID == 6 then 
		str = "#{TFYD_210729_53}"
	elseif menpaiID == 7 then 
		str = "#{TFYD_210729_54}"
	elseif menpaiID == 8 then 
		str = "#{TFYD_210729_55}"
	elseif menpaiID == 10 then 
		str = "#{TFYD_220523_4}"			
	end
	
	return ScriptGlobal_Format("#{TFYD_210729_17}", str)
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 2
function QuestLog_Complete_2021TianFu2(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	
	local menpaiID = Player : GetData("MEMPAI")
	local str = ""
	if menpaiID == 0 then
		str = "#{TFYD_210729_73}"
	elseif menpaiID == 1 then 
		str = "#{TFYD_210729_74}"
	elseif menpaiID == 2 then 
		str = "#{TFYD_210729_75}"
	elseif menpaiID == 3 then 
		str = "#{TFYD_210729_76}"
	elseif menpaiID == 4 then 
		str = "#{TFYD_210729_77}"
	elseif menpaiID == 5 then 
		str = "#{TFYD_210729_78}"
	elseif menpaiID == 6 then 
		str = "#{TFYD_210729_79}"
	elseif menpaiID == 7 then 
		str = "#{TFYD_210729_80}"
	elseif menpaiID == 8 then 
		str = "#{TFYD_210729_81}"
	elseif menpaiID == 10 then 
		str = "#{TFYD_220523_5}"		
	end

	return "\n"..ScriptGlobal_Format("#{TFYD_210729_56}", str, param1)
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 2
function QuestLog_GetTrack_2021TianFu2(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	
	local menpaiID = Player : GetData("MEMPAI")
	local str = ""
	local str2 = ""
	local str4 = ""
	if menpaiID == 0 then
		str = "#{TFYD_210729_47}"
		str2 = "#{TFYD_210729_73}"
		str4 = "#{TFYD_210729_237}"
	elseif menpaiID == 1 then 
		str = "#{TFYD_210729_48}"
		str2 = "#{TFYD_210729_74}"
		str4 = "#{TFYD_210729_238}"
	elseif menpaiID == 2 then 
		str = "#{TFYD_210729_49}"
		str2 = "#{TFYD_210729_75}"
		str4 = "#{TFYD_210729_239}"
	elseif menpaiID == 3 then 
		str = "#{TFYD_210729_50}"
		str2 = "#{TFYD_210729_76}"
		str4 = "#{TFYD_210729_240}"
	elseif menpaiID == 4 then 
		str = "#{TFYD_210729_51}"
		str2 = "#{TFYD_210729_77}"
		str4 = "#{TFYD_210729_241}"
	elseif menpaiID == 5 then 
		str = "#{TFYD_210729_52}"
		str2 = "#{TFYD_210729_78}"
		str4 = "#{TFYD_210729_242}"
	elseif menpaiID == 6 then 
		str = "#{TFYD_210729_53}"
		str2 = "#{TFYD_210729_79}"
		str4 = "#{TFYD_210729_243}"
	elseif menpaiID == 7 then 
		str = "#{TFYD_210729_54}"
		str2 = "#{TFYD_210729_80}"
		str4 = "#{TFYD_210729_244}"
	elseif menpaiID == 8 then 
		str = "#{TFYD_210729_55}"
		str2 = "#{TFYD_210729_81}"
		str4 = "#{TFYD_210729_245}"	
	elseif menpaiID == 10 then 
		str = "#{TFYD_220523_4}"
		str2 = "#{TFYD_220523_5}"
		str4 = "#{TFYD_220523_6}"			
	end
	
	local str3 = ScriptGlobal_Format("#{TFYD_210729_56}", str2, param1)
	
	if str4 == "" then
		--Làm c½ chª dung sai, phòng khi nil, trä v« mµt chæ thß¶ng
		str4 = "#W"..ScriptGlobal_Format("#{TFYD_210729_57}", str).."\n".."   "..str3
	end
	
	if param0 == 1 then
		return str4
	else
		return "#W"..ScriptGlobal_Format("#{TFYD_210729_57}", str).."\n".."   "..str3
	end
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 3
function QuestLog_GetTarget_2021TianFu3(nSelIndex)

	local menpaiID = Player : GetData("MEMPAI")
	local str = QuestLog_GetMenPaiWuLunNpcInfo(menpaiID)
	
	return "    "..ScriptGlobal_Format("#{TFYD_210729_58}", str)
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 3
function QuestLog_Complete_2021TianFu3(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )

	return "\n"..ScriptGlobal_Format("#{TFYD_210729_59}", param1)
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 3
function QuestLog_GetTrack_2021TianFu3(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	
	local menpaiID = Player : GetData("MEMPAI")
	local str = QuestLog_GetMenPaiWuLunNpcTrackInfo(menpaiID)
	if str == "" then
		--Làm c½ chª dung sai, phòng khi nil, trä v« mµt chæ thß¶ng
		str = "#W"..ScriptGlobal_Format("#{TFYD_210729_59}", param1)
	end
	
	if param0 == 1 then
		return str
	else
		return "#W"..ScriptGlobal_Format("#{TFYD_210729_60}", param1)
	end
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: L¤y tên cüa các Trß·ng lão Võ lu§n cüa 9 môn phái
--Dùng cho møc tiêu nhi®m vø
function QuestLog_GetMenPaiWuLunNpcInfo(menpaiID)

	local str = ""
	if menpaiID == 0 then
		str = "#{TFYD_210729_120}"
	elseif menpaiID == 1 then 
		str = "#{TFYD_210729_121}"
	elseif menpaiID == 2 then 
		str = "#{TFYD_210729_122}"
	elseif menpaiID == 3 then 
		str = "#{TFYD_210729_123}"
	elseif menpaiID == 4 then 
		str = "#{TFYD_210729_124}"
	elseif menpaiID == 5 then 
		str = "#{TFYD_210729_125}"
	elseif menpaiID == 6 then 
		str = "#{TFYD_210729_126}"
	elseif menpaiID == 7 then 
		str = "#{TFYD_210729_127}"
	elseif menpaiID == 8 then 
		str = "#{TFYD_210729_128}"
	elseif menpaiID == 10 then 
		str = "#{TFYD_220523_10}"		
	end
	
	return str
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: L¤y tên cüa các Trß·ng lão Võ lu§n cüa 9 môn phái
--Dùng cho theo dõi nhi®m vø
function QuestLog_GetMenPaiWuLunNpcTrackInfo(menpaiID)

	local str = ""
	if menpaiID == 0 then
		str = "#{TFYD_210729_227}"
	elseif menpaiID == 1 then 
		str = "#{TFYD_210729_228}"
	elseif menpaiID == 2 then 
		str = "#{TFYD_210729_229}"
	elseif menpaiID == 3 then 
		str = "#{TFYD_210729_230}"
	elseif menpaiID == 4 then 
		str = "#{TFYD_210729_231}"
	elseif menpaiID == 5 then 
		str = "#{TFYD_210729_232}"
	elseif menpaiID == 6 then 
		str = "#{TFYD_210729_233}"
	elseif menpaiID == 7 then 
		str = "#{TFYD_210729_234}"
	elseif menpaiID == 8 then 
		str = "#{TFYD_210729_235}"	
	elseif menpaiID == 10 then 
		str = "#{TFYD_220523_11}"			
	end
	
	return str
	
end
 
--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 4
function QuestLog_GetTarget_2021TianFu4(nSelIndex)

	local menpaiID = Player : GetData("MEMPAI")
	local str1 = ""
	local str2 = QuestLog_GetMenPaiWuLunNpcInfo(menpaiID)
	if menpaiID == 0 then
		str1 = "#{TFYD_210729_218}"
	elseif menpaiID == 1 then 
		str1 = "#{TFYD_210729_219}"
	elseif menpaiID == 2 then 
		str1 = "#{TFYD_210729_220}"
	elseif menpaiID == 3 then 
		str1 = "#{TFYD_210729_221}"
	elseif menpaiID == 4 then 
		str1 = "#{TFYD_210729_222}"
	elseif menpaiID == 5 then 
		str1 = "#{TFYD_210729_223}"
	elseif menpaiID == 6 then 
		str1 = "#{TFYD_210729_224}"
	elseif menpaiID == 7 then 
		str1 = "#{TFYD_210729_225}"
	elseif menpaiID == 8 then 
		str1 = "#{TFYD_210729_226}"	
	elseif menpaiID == 10 then 
		str1 = "#{TFYD_220523_18}"			
	end
	
	return "    "..ScriptGlobal_Format("#{TFYD_210729_61}", str1, str2)
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 4
function QuestLog_Complete_2021TianFu4(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )

	return "\n"..ScriptGlobal_Format("#{TFYD_210729_62}", param1)
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 4
function QuestLog_GetTrack_2021TianFu4(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	
	local menpaiID = Player : GetData("MEMPAI")
	local str1 = ""
	if menpaiID == 0 then
		str1 = "#{TFYD_210729_218}"
	elseif menpaiID == 1 then 
		str1 = "#{TFYD_210729_219}"
	elseif menpaiID == 2 then 
		str1 = "#{TFYD_210729_220}"
	elseif menpaiID == 3 then 
		str1 = "#{TFYD_210729_221}"
	elseif menpaiID == 4 then 
		str1 = "#{TFYD_210729_222}"
	elseif menpaiID == 5 then 
		str1 = "#{TFYD_210729_223}"
	elseif menpaiID == 6 then 
		str1 = "#{TFYD_210729_224}"
	elseif menpaiID == 7 then 
		str1 = "#{TFYD_210729_225}"
	elseif menpaiID == 8 then 
		str1 = "#{TFYD_210729_226}"	
	elseif menpaiID == 10 then 
		str1 = "#{TFYD_220523_18}"			
	end
	
	local str2 = QuestLog_GetMenPaiWuLunNpcTrackInfo(menpaiID)
	if str2 == "" then
		--Làm c½ chª dung sai, phòng khi nil, trä v« mµt chæ thß¶ng
		str2 = "#W"..ScriptGlobal_Format("#{TFYD_210729_63}", str1).."\n".."    "..ScriptGlobal_Format("#{TFYD_210729_62}", param1)
	end
	
	if param0 == 1 then
		return str2
	else
		return "#W"..ScriptGlobal_Format("#{TFYD_210729_63}", str1).."\n".."    "..ScriptGlobal_Format("#{TFYD_210729_62}", param1)
	end
	
end


--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 5
function QuestLog_GetTarget_2021TianFu5(nSelIndex)

	local menpaiID = Player : GetData("MEMPAI")
	local str2 = QuestLog_GetMenPaiWuLunNpcInfo(menpaiID)
	
	return "    "..ScriptGlobal_Format("#{TFYD_210729_65}", str2)
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 5
function QuestLog_Complete_2021TianFu5(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )

	return "\n"..ScriptGlobal_Format("#{TFYD_210729_372}", param1)
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 5
function QuestLog_GetTrack_2021TianFu5(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	
	local menpaiID = Player : GetData("MEMPAI")
	local str1 = QuestLog_GetMenPaiWuLunNpcInfo(menpaiID)
	local str2 = QuestLog_GetMenPaiWuLunNpcTrackInfo(menpaiID)
	if str2 == "" then
		--Làm c½ chª dung sai, phòng khi nil, trä v« mµt chæ thß¶ng
		str2 = "#W"..ScriptGlobal_Format("#{TFYD_210729_66}", str1).."\n".."    "..ScriptGlobal_Format("#{TFYD_210729_372}", param1)
	end
	
	if param0 == 1 then
		return str2
	else
		return "#W"..ScriptGlobal_Format("#{TFYD_210729_66}", str1).."\n".."    "..ScriptGlobal_Format("#{TFYD_210729_372}", param1)
	end
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 6
function QuestLog_GetTarget_2021TianFu6(nSelIndex)

	local menpaiID = Player : GetData("MEMPAI")
	local str2 = QuestLog_GetMenPaiWuLunNpcInfo(menpaiID)
	
	return "    "..ScriptGlobal_Format("#{TFYD_210729_67}", str2)
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 6
function QuestLog_Complete_2021TianFu6(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )

	return "\n"..ScriptGlobal_Format("#{TFYD_210729_440}", param1)
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 6
function QuestLog_GetTrack_2021TianFu6(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	
	local menpaiID = Player : GetData("MEMPAI")	
	local str2 = QuestLog_GetMenPaiWuLunNpcTrackInfo(menpaiID)
	if str2 == "" then
		--Làm c½ chª dung sai, phòng khi nil, trä v« mµt chæ thß¶ng
		str2 = "#W".."#{TFYD_210729_68}".."\n".."    "..ScriptGlobal_Format("#{TFYD_210729_440}", param1)
	end
	
	if param0 == 1 then
		return str2
	else
		return "#W".."#{TFYD_210729_68}".."\n".."    "..ScriptGlobal_Format("#{TFYD_210729_440}", param1)
	end
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 7
function QuestLog_GetTarget_2021TianFu7(nSelIndex)

	local menpaiID = Player : GetData("MEMPAI")
	local str2 = QuestLog_GetMenPaiWuLunNpcInfo(menpaiID)
	
	return "    "..ScriptGlobal_Format("#{TFYD_210729_69}", str2)
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 7
function QuestLog_Complete_2021TianFu7(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )

	return "\n"..ScriptGlobal_Format("#{TFYD_210729_518}", param1)
	
end

--Nhi®m vø dçn d¡t thiên phú - 2021 by yuanpeilong: Nhi®m vø 7
function QuestLog_GetTrack_2021TianFu7(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	
	local menpaiID = Player : GetData("MEMPAI")
	local str1 = QuestLog_GetMenPaiWuLunNpcInfo(menpaiID)
	local str2 = QuestLog_GetMenPaiWuLunNpcTrackInfo(menpaiID)
	if str2 == "" then
		--Làm c½ chª dung sai, phòng khi nil, trä v« mµt chæ thß¶ng
		str2 = "#W"..ScriptGlobal_Format("#{TFYD_210729_70}", str1).."\n".."    "..ScriptGlobal_Format("#{TFYD_210729_518}", param1)
	end
	
	if param0 == 1 then
		return str2
	else
		return "#W"..ScriptGlobal_Format("#{TFYD_210729_70}", str1).."\n".."    "..ScriptGlobal_Format("#{TFYD_210729_518}", param1)
	end
	
end

--//Kh·i ðµng trß¾c bän Thú h°n 2022 - ypl
function QuestLog_GetTarget_2022PetYuRe(nSelIndex)
	local Caiji_Info = {
		[1] = {posx=191, posz=57, str="#{YRJDE_20220309_49}"},
		[2] = {posx=148, posz=132, str="#{YRJDE_20220309_50}"},
		[3] = {posx=49, posz=127, str="#{YRJDE_20220309_51}"},
	}
	
	local index = DataPool:GetPlayerMission_Variable( nSelIndex, 3 )
	if index >= 1 and index <= table.getn(Caiji_Info) then
		local str = ScriptGlobal_Format("#{YRJDE_20220309_20}", Caiji_Info[index].str)
		return str	
	else
		return ""
	end
end

--//Kh·i ðµng trß¾c bän Thú h°n 2022 - ypl
function QuestLog_Complete_2022PetYuRe(nSelIndex)
	local index = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local str = ScriptGlobal_Format("#{YRJDE_20220309_21}", index)
	return str	
end

--//Kh·i ðµng trß¾c bän Thú h°n 2022 - ypl
function QuestLog_GetTrack_2022PetYuRe(nSelIndex)
	local Caiji_Info = {
		[1] = {posx=191, posz=57, str="#{YRJDE_20220309_49}"},
		[2] = {posx=148, posz=132, str="#{YRJDE_20220309_50}"},
		[3] = {posx=49, posz=127, str="#{YRJDE_20220309_51}"},
	}
	
	local done = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	if done == 1 then
		return "#{YRJDE_20220309_53}"
	else
		local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
		local index = DataPool:GetPlayerMission_Variable( nSelIndex, 3 )
		if index >= 1 and index <= table.getn(Caiji_Info) then
			local str = ScriptGlobal_Format("#{YRJDE_20220309_52}", Caiji_Info[index].str, param1) --.."\n".."    "..QuestLog_Complete_2022PetYuRe(nSelIndex)
			return str	
		else
			return ""
		end
	end
end

--HoÕt ðµng ði¬m danh gà tây l­ TÕ ½n tháng 11 Q 4 2021
function QuestLog_GetTrack_2021HuoJiDaKa(nSelIndex)
--	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )

	local msgtip = {"#{GEHJ_211015_74}","#{GEHJ_211015_75}","#{GEHJ_211015_76}"}
	return "\n"..ScriptGlobal_Format("#{GEHJ_211015_17}", msgtip[param2])
	
end

--Ði¬m danh theo mùa Q 1 2022
function QuestLog_GetTrack_2022Q1QTESignIn(nSelIndex)
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	local msgtip = {"#{BBYJ_220104_11}","#{BBYJ_220104_12}","#{BBYJ_220104_13}"}
	if msgtip[param1] ~= nil then
		return "\n"..ScriptGlobal_Format(msgtip[param1], param2)
	else
		return "\n"..ScriptGlobal_Format(msgtip[1], param2)
	end
end

--Ði¬m danh theo mùa Q 1 2022
function QuestLog_Complete_2022Q1QTESignIn(nSelIndex)

	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )

	return "\n"..ScriptGlobal_Format("#{BBYJ_220104_14}", param2)
	
end
function QuestLog_GetTarget_2022Q2CaiDan5(nSelIndex)
	local nCurDay = tonumber(DataPool:GetServerDayTime());
	if nCurDay <= 20220703 then
		return "#{XRDK_220428_332}"
	else
		return "#{XRDK_220428_400}"
	end
end
function QuestLog_GetTarget_2022Q2XYPCA(nSelIndex)
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	local param3 = DataPool:GetPlayerMission_Variable( nSelIndex, 3 )

	local lvyanidx = {math.floor(param1/10),math.floor(param2/10),math.floor(param3/10)}
	local strMissionLvYan = {	"#{XRDK_220428_383}","#{XRDK_220428_384}","#{XRDK_220428_385}","#{XRDK_220428_386}"}
	return ScriptGlobal_Format("#{XRDK_220428_163}",strMissionLvYan[lvyanidx[1]],strMissionLvYan[lvyanidx[2]],strMissionLvYan[lvyanidx[3]])
end
function QuestLog_Complete_2022Q2XYPCA(nSelIndex)
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	local param3 = DataPool:GetPlayerMission_Variable( nSelIndex, 3 )

	local lvyanidx = {math.floor(param1/10),math.floor(param2/10),math.floor(param3/10)}
	local lvyanpro = {math.mod(param1,10),math.mod(param2,10),math.mod(param3,10)}
	local strMissionLvYan = {	"#{XRDK_220428_383}","#{XRDK_220428_384}","#{XRDK_220428_385}","#{XRDK_220428_386}"}
	return "\n"..ScriptGlobal_Format("#{XRDK_220428_164}",strMissionLvYan[lvyanidx[1]],lvyanpro[1],strMissionLvYan[lvyanidx[2]],lvyanpro[2],strMissionLvYan[lvyanidx[3]],lvyanpro[3])
end
function QuestLog_GetTarget_GCJW(nSelIndex)
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	return "\n"..ScriptGlobal_Format("#{GCJW_221017_28}", param1,param2)
end
function QuestLog_Complete_GCJW(nSelIndex)
	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	return "\n"..ScriptGlobal_Format("#{GCJW_221017_28}", param1,param2)
end
--function QuestLog_GetTrack_CleanForNewYear(nSelIndex)
--
--	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
--	local param1 = DataPool:GetPlayerMission_Variable( nSelIndex, 3 )
--	local param2 = DataPool:GetPlayerMission_Variable( nSelIndex, 4 )
--	local p1=math.floor(param0/1000)
--	local p2=math.mod(param0,1000)
--	local p2=math.floor(param1/1000)
--	local p3=math.mod(param1,1000)
--	local p4=math.floor(param2/1000)
--	local p5=math.mod(param2,1000)
--	local PosInfo={"#{CCYXN_20211202_50}","#{CCYXN_20211202_51}","#{CCYXN_20211202_52}","#{CCYXN_20211202_53}",
--								"#{CCYXN_20211202_54}","#{CCYXN_20211202_55}","#{CCYXN_20211202_56}","#{CCYXN_20211202_57}",
--								"#{CCYXN_20211202_58}","#{CCYXN_20211202_59}","#{CCYXN_20211202_60}","#{CCYXN_20211202_61}"}
--	local str=ScriptGlobal_Format("#{CCYXN_20211202_49}", PosInfo[math.mod(p1,100)],PosInfo[math.mod(p2,100)],PosInfo[math.mod(p3,100)],PosInfo[math.mod(p4,100)],PosInfo[math.mod(p5,100)],PosInfo[math.mod(p6,100)])
--	return str
--end
function QuestLog_Complete_CleanForNewYear(nSelIndex)
	local nCanGo = {}
	local nPosIdx = {}
	local bDone = {}
	for i=1,6 do
		nCanGo[i] = DataPool:GetPlayerMission_Variable( nSelIndex, i )
		nPosIdx[i]=math.mod(nCanGo[i],100)
		bDone[i]=math.floor(nCanGo[i]/100)
	end
	local PosInfo={"#{CCYXN_20211202_50}","#{CCYXN_20211202_51}","#{CCYXN_20211202_52}","#{CCYXN_20211202_53}",
								"#{CCYXN_20211202_54}","#{CCYXN_20211202_55}","#{CCYXN_20211202_56}","#{CCYXN_20211202_57}",
								"#{CCYXN_20211202_58}","#{CCYXN_20211202_59}","#{CCYXN_20211202_60}","#{CCYXN_20211202_61}"}
	--Ðã hoàn thành tr× tr¥n:#r #G%s0 #W:#G%s1 #W/ 1 #r #G%s2 #W:#G%s3 #W/ 1 #r #G%s4 #W:#G%s5 #W/ 1 #r #G%s6 #W:#G%s7 #W/ 1 #r #G%s8 #W:#G%s9 #W/ 1 #r #G%s10 #W:#G%s11 #W/ 1
	local str="#r".."#{CCYXN_20211202_13}"
	for i=1,6 do
		str=str.."#r"
		str=str..PosInfo[nPosIdx[i]].." "..bDone[i].." / 1"
	end
--	local str=ScriptGlobal_Format("#{CCYXN_20211202_13}",PosInfo[nPosIdx[1]],bDone[1],PosInfo[nPosIdx[2]],bDone[2],PosInfo[nPosIdx[3]],bDone[3],
--							PosInfo[nPosIdx[4]],bDone[4],PosInfo[nPosIdx[5]],bDone[5],PosInfo[nPosIdx[6]],bDone[6])
	return str
end
--================================================
--Khôi phøc v¸ trí tß½ng ð¯i m£c ð¸nh cüa giao di®n
--================================================
function QuestLog_Frame_On_ResetPos()

	QuestLog_Frame : SetProperty("UnifiedXPosition", g_QuestLog_Frame_UnifiedXPosition);
	QuestLog_Frame : SetProperty("UnifiedYPosition", g_QuestLog_Frame_UnifiedYPosition);

end

--Mùa vui tuyªt bóng - Di chuy¬n
function QuestLog_GetHLXQJComplete( nSelIndex )
	local AlreadyPlay = {}

	AlreadyPlay[1] = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	AlreadyPlay[2] = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	AlreadyPlay[3] = DataPool:GetPlayerMission_Variable( nSelIndex, 3 )
	AlreadyPlay[4] = DataPool:GetPlayerMission_Variable( nSelIndex, 4 )
	AlreadyPlay[5] = DataPool:GetPlayerMission_Variable( nSelIndex, 5 )

	local MenPaiList = {
		[0] = { id = 0, rate = 10, name = "#{XQ_MP_1}" },    --Thiªu Lâm
		[1] = { id = 1, rate = 20, name = "#{XQ_MP_2}" },    --Minh giáo
		[2] = { id = 2, rate = 30, name = "#{XQ_MP_3}" },    --Cái Bang
		[3] = { id = 3, rate = 40, name = "#{XQ_MP_4}" },    --Võ Ðang
		[4] = { id = 4, rate = 50, name = "#{XQ_MP_5}" },    --Nga Mi
		[5] = { id = 5, rate = 60, name = "#{XQ_MP_6}" },    --Tinh Tú
		[6] = { id = 6, rate = 70, name = "#{XQ_MP_7}" },    --Thiên Long
		[7] = { id = 7, rate = 80, name = "#{XQ_MP_8}" },    --Thiên S½n
		[8] = { id = 8, rate = 90, name = "#{XQ_MP_9}" },    --Tiêu Dao
		[9] = { id = 9, rate = 0, name = "" },               --Vô môn phái
		[10] = { id = 10, rate = 100, name = "#{XQ_MP_10}" },--Mµ Dung
		[11] = { id = 10, rate = 110, name = "#{XQ_MP_13}" },--Ðß¶ng Môn
		[12] = { id = 10, rate = 112, name = "#{XQ_MP_14}" },--QuÖ C¯c
		[13] = { id = 10, rate = 113, name = "#{XQ_MP_15}" },--Ðào Hoa Ðäo
		[14] = { id = 10, rate = 114, name = "#{XQ_MP_16}" },--Tuy®t Tình C¯c
		[15] = { id = 10, rate = 115, name = "#{XQ_MP_17}" },--Ác Nhân C¯c
	}

	local strComplete = ""

	for i = 1, 5 do
		local aimMenpai = 0
		local isDone = 1
		if AlreadyPlay[i] >= 115 then
			aimMenpai = 1
			AlreadyPlay[i] = AlreadyPlay[i] - 100
		end
        local temp_str = "#{XQ_MP_11}"..MenPaiList[AlreadyPlay[i]].name.."#{XQ_MP_12}".." "..tostring( aimMenpai ).."/"..tostring( isDone )
        strComplete = strComplete..temp_str.."\n"
	end

	return strComplete
end

--Mùa vui tuyªt bóng - Di chuy¬n
function QuestLog_GetHLXQJTarget( nSelIndex )
	local AlreadyPlay = {}

  AlreadyPlay[1] = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	AlreadyPlay[2] = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	AlreadyPlay[3] = DataPool:GetPlayerMission_Variable( nSelIndex, 3 )
	AlreadyPlay[4] = DataPool:GetPlayerMission_Variable( nSelIndex, 4 )
	AlreadyPlay[5] = DataPool:GetPlayerMission_Variable( nSelIndex, 5 )

    for i = 1, 5 do
        if AlreadyPlay[i] >= 100 then
            AlreadyPlay[i] = AlreadyPlay[i] - 100
        end
    end

	local MenPaiList = {
		[0] = { id = 0, rate = 10, name = "#{XQ_MP_1}" },    --Thiªu Lâm
		[1] = { id = 1, rate = 20, name = "#{XQ_MP_2}" },    --Minh giáo
		[2] = { id = 2, rate = 30, name = "#{XQ_MP_3}" },    --Cái Bang
		[3] = { id = 3, rate = 40, name = "#{XQ_MP_4}" },    --Võ Ðang
		[4] = { id = 4, rate = 50, name = "#{XQ_MP_5}" },    --Nga Mi
		[5] = { id = 5, rate = 60, name = "#{XQ_MP_6}" },    --Tinh Tú
		[6] = { id = 6, rate = 70, name = "#{XQ_MP_7}" },    --Thiên Long
		[7] = { id = 7, rate = 80, name = "#{XQ_MP_8}" },    --Thiên S½n
		[8] = { id = 8, rate = 90, name = "#{XQ_MP_9}" },    --Tiêu Dao
		[9] = { id = 9, rate = 0, name = "" },         			 --Vô môn phái
		[10] = { id = 10, rate = 100, name = "#{XQ_MP_10}" },--MÕn Ðà
	}

	local strComplete = ""

	strComplete = "#{XQHLJ_101108_59}"..MenPaiList[AlreadyPlay[1]].name.."#{XQHLJ_101108_65}"..MenPaiList[AlreadyPlay[2]].name.."#{XQHLJ_101108_65}"..MenPaiList[AlreadyPlay[3]].name.."#{XQHLJ_101108_65}"..MenPaiList[AlreadyPlay[4]].name.."#{XQHLJ_101108_65}"..MenPaiList[AlreadyPlay[5]].name.."#{XQHLJ_101108_60}"

	return strComplete
end

function QuestLog_XuanChuanYXDH_State( nSelIndex )

	local MenPaiList = {
		[0] = "#{BFHX_210203_07}",    --Thiªu Lâm
		[1] = "#{BFHX_210203_13}",    --Minh giáo
		[2] = "#{BFHX_210203_12}",    --Cái Bang
		[3] = "#{BFHX_210203_14}",    --Võ Ðang
		[4] = "#{BFHX_210203_08}",    --Nga Mi
		[5] = "#{BFHX_210203_11}",    --Tinh Tú
		[6] = "#{BFHX_210203_10}",    --Thiên Long
		[7] = "#{BFHX_210203_09}",    --Thiên S½n
		[8] = "#{BFHX_210203_15}",     --Tiêu Dao
		[9] = "",     --Vô môn phái
		[10] = "Mµ Dung",     --MÕn Ðà S½n Trang
	}

	local strComplete = "\n"

	for i = 1, 5 do
		local menpaiId = DataPool:GetPlayerMission_VariableByByte( nSelIndex, i, 0 )
		local isDone = DataPool:GetPlayerMission_VariableByByte( nSelIndex, i, 1 )
        local temp_str = MenPaiList[menpaiId].." : "..tostring(isDone).." / 1"
		strComplete = strComplete..temp_str
		if i ~= 5 then
			strComplete = strComplete.."\n"
		end
	end

	return strComplete
end

--[ 2022 Q 3 ] Thiªt kª hoÕt ðµng thß¶ng tu¥n kéo xe
function QuestLog_GetGuardCarData( cartype )
	local carname = ""
	local destname = ""
	local tCarData = 
	{
		[1] = {dsname="#{LBZC_220810_73}", cname="#{LBZC_220810_78}", },
		[2] = {dsname="#{LBZC_220810_75}", cname="#{LBZC_220810_79}", },
		[3] = {dsname="#{LBZC_220810_74}", cname="#{LBZC_220810_80}", },
	}
	if tCarData[cartype] ~= nil then
		carname = tCarData[cartype].cname
		destname = tCarData[cartype].dsname
	end
	return carname,destname
end
function QuestLog_GetTarget_Guard( nMissionIndex )
	local cartype = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )	
	local carname,destname = QuestLog_GetGuardCarData( cartype )
	if carname ~= "" and destname ~= "" then
		return ScriptGlobal_Format("#{LBZC_220810_31}", carname, destname)
	end
	return ""
end
function QuestLog_Complete_Guard( nMissionIndex )		
	local cartype = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local carname,destname = QuestLog_GetGuardCarData( cartype )
	local isRobed = DataPool:GetPlayerMission_Variable( nMissionIndex, 4 )
	if isRobed <= 0 then
		local bdone = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
		return "\n"..ScriptGlobal_Format("#{LBZC_220810_32}", bdone)
	else
		if carname ~= "" and destname ~= "" then
			return "\n"..ScriptGlobal_Format("#{LBZC_220810_33}", destname)
		end
	end
	return ""
end
function QuestLog_GetTrack_Guard( nMissionIndex )
	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	local cartype = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local carname,destname = QuestLog_GetGuardCarData( cartype )
	if param0 == 0 then
		local isRobed = DataPool:GetPlayerMission_Variable( nMissionIndex, 4 )
		if isRobed <= 0 then
			if carname ~= "" and destname ~= "" then
				return "#W"..ScriptGlobal_Format("#{LBZC_220810_121}", carname, destname)
			end
		else
			if carname ~= "" and destname ~= "" then
				return "#W"..ScriptGlobal_Format("#{LBZC_220810_33}", destname)
			end
		end
	end
	return ""
end

--Nhi®m vø rèn luy®n Võ ÐÕo t¥ng 2 - C§n cänh nhi®m vø 2
function QuestLog_GetItem_LiLianMission2( nIndex )
	local itemnum = 0
	local itemname = ""
	local tList = {{3,30900028,},{3,20310110,},{1,10156001,},{1,10156002,},
		{3,20310113,},{10,20310020,},{10,20310003,},{10,20310004,},}
	if tList[nIndex] ~= nil then
		itemnum = tList[nIndex][1]
		itemname = DataPool:LuaFnGetItemNameByTableIndex(tList[nIndex][2])
	end
	return itemnum,itemname
end

--Nhi®m vø rèn luy®n Võ ÐÕo t¥ng 2 - C§n cänh nhi®m vø 2 - Møc tiêu nhi®m vø
function QuestLog_GetTarget_LiLianMission21( nMissionIndex )
	local nIndex = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )	
	local itemnum,itemname = QuestLog_GetItem_LiLianMission2( nIndex )
	if itemnum > 0 then
		return ScriptGlobal_Format("#{ZQSS_220429_57}", itemnum, itemname)
	end
	return ""
end
function QuestLog_GetTarget_LiLianMission22( nMissionIndex )
	local nIndex = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )	
	local itemnum,itemname = QuestLog_GetItem_LiLianMission2( nIndex )
	if itemnum > 0 then
		return ScriptGlobal_Format("#{XZDZ_220428_57}", itemnum, itemname)
	end
	return ""
end
function QuestLog_GetTarget_LiLianMission23( nMissionIndex )
	local nIndex = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )	
	local itemnum,itemname = QuestLog_GetItem_LiLianMission2( nIndex )
	if itemnum > 0 then
		return ScriptGlobal_Format("#{LNQZ_220429_57}", itemnum, itemname)
	end
	return ""
end
--Nhi®m vø rèn luy®n Võ ÐÕo t¥ng 2 - C§n cänh nhi®m vø 2 - Tình hình hoàn thành
function QuestLog_Complete_LiLianMission21( nMissionIndex )		
	local nIndex = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )	
	local itemnum,itemname = QuestLog_GetItem_LiLianMission2( nIndex )
	local bdone = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	if itemnum > 0 then
		return "\n"..ScriptGlobal_Format("#{ZQSS_220429_58}", itemnum, itemname)..bdone.."/1"
	end
	return ""
end
function QuestLog_Complete_LiLianMission22( nMissionIndex )		
	local nIndex = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )	
	local itemnum,itemname = QuestLog_GetItem_LiLianMission2( nIndex )
	local bdone = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	if itemnum > 0 then
		return "\n"..ScriptGlobal_Format("#{XZDZ_220428_58}", itemnum, itemname)..bdone.."/1"
	end
	return ""
end
function QuestLog_Complete_LiLianMission23( nMissionIndex )		
	local nIndex = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )	
	local itemnum,itemname = QuestLog_GetItem_LiLianMission2( nIndex )
	local bdone = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	if itemnum > 0 then
		return "\n"..ScriptGlobal_Format("#{LNQZ_220429_58}", itemnum, itemname)..bdone.."/1"
	end
	return ""
end


--Nhi®m vø rèn luy®n Võ ÐÕo t¥ng 2 - C§n cänh nhi®m vø 4 - Møc tiêu nhi®m vø
function QuestLog_GetTarget_LiLianMission4( nIndex1,nIndex2 )
	local NPCname = ""
	local LPname = ""
	local MenPaiNpc = {

	[0] ={MenPai="Thiªu Lâm",NPC={[0]="#{XLRW_210725_703}",[1]="#{XLRW_210725_702}"},LP={[0]="#{XLRW_210725_481}",[1]="#{XLRW_210725_480}"},},
	[1] ={MenPai="Minh giáo",NPC={[0]="#{XLRW_210725_707}",[1]="#{XLRW_210725_706}"},LP={[0]="#{XLRW_210725_485}",[1]="#{XLRW_210725_484}"},},
	[2] ={MenPai="Cái Bang",NPC={[0]="#{XLRW_210725_705}",[1]="#{XLRW_210725_704}"},LP={[0]="#{XLRW_210725_483}",[1]="#{XLRW_210725_482}"},},
	[3] ={MenPai="Võ Ðang",NPC={[0]="#{XLRW_210725_708}",[1]="#{XLRW_210725_709}"},LP={[0]="#{XLRW_210725_486}",[1]="#{XLRW_210725_487}"},},
	[4] ={MenPai="Nga Mi",NPC={[0]="#{XLRW_210725_714}",[1]="#{XLRW_210725_715}"},LP={[0]="#{XLRW_210725_492}",[1]="#{XLRW_210725_493}"},},
	[5] ={MenPai="Tinh Tú",NPC={[0]="#{XLRW_210725_716}",[1]="#{XLRW_210725_717}"},LP={[0]="#{XLRW_210725_494}",[1]="#{XLRW_210725_495}"},},
	[6] ={MenPai="Thiên Long",NPC={[0]="#{XLRW_210725_710}",[1]="#{XLRW_210725_711}"},LP={[0]="#{XLRW_210725_488}",[1]="#{XLRW_210725_489}"},},
	[7] ={MenPai="Thiên S½n",NPC={[0]="#{XLRW_210725_718}",[1]="#{XLRW_210725_719}"},LP={[0]="#{XLRW_210725_496}",[1]="#{XLRW_210725_497}"},},
	[8] ={MenPai="Tiêu Dao",NPC={[0]="#{XLRW_210725_712}",[1]="#{XLRW_210725_713}"},LP={[0]="#{XLRW_210725_490}",[1]="#{XLRW_210725_491}"},},
	[10] ={MenPai="#{MTLLRW_220624_05}",NPC={[0]="#{MTLLRW_220624_03}",[1]="#{MTLLRW_220624_08}"},LP={[0]="#{MTLLRW_220624_04}",[1]="#{MTLLRW_220624_09}"},},

	}
	if nIndex1 < 0 or nIndex1 > 10 or nIndex1 == 9 or nIndex2 < 0 or nIndex2 >1 then
		return NPCname,LPname
	end
	NPCname = MenPaiNpc[nIndex1].NPC[nIndex2]
	LPname = MenPaiNpc[nIndex1].LP[nIndex2]
	return NPCname,LPname
end
function QuestLog_GetTarget_LiLianMission14( nMissionIndex )

	local nIndex1 = Player:GetData("MEMPAI")
	local nIndex2 = DataPool:GetSectType()
	local NPCname,LPname = QuestLog_GetTarget_LiLianMission4( nIndex1,nIndex2 )
	if NPCname ~= "" and LPname ~= "" then
		return "#W"..ScriptGlobal_Format("#{ZQSS_220429_171}", LPname, NPCname)
	end
	return ""
end

function QuestLog_GetTarget_LiLianMission24( nMissionIndex )

	local nIndex1 = Player:GetData("MEMPAI")
	local nIndex2 = DataPool:GetSectType()
	local NPCname,LPname = QuestLog_GetTarget_LiLianMission4( nIndex1,nIndex2 )
	if NPCname ~= "" and LPname ~= "" then
		return "#W"..ScriptGlobal_Format("#{XZDZ_220428_172}", LPname, NPCname)
	end

	return ""
end

function QuestLog_GetTarget_LiLianMission34( nMissionIndex )

	local nIndex1 = Player:GetData("MEMPAI")
	local nIndex2 = DataPool:GetSectType()
	local NPCname,LPname = QuestLog_GetTarget_LiLianMission4( nIndex1,nIndex2 )
	if NPCname ~= "" and LPname ~= "" then
		return "#W"..ScriptGlobal_Format("#{LNQZ_220429_172}", LPname, NPCname)
	end

	return ""
end

function QuestLog_Complete_LiLianMission14( nMissionIndex )

	local str = "#{ZQSS_220429_173}"
	return str
end

function QuestLog_Complete_LiLianMission24( nMissionIndex )

	local str = "#{XZDZ_220428_173}"
	return str
end

function QuestLog_Complete_LiLianMission34( nMissionIndex )

	local str = "#{LNQZ_220429_173}"
	return str
end


--Thiªt kª nhi®m vø tu luy®n h® th¯ng thiên phú m¾i begin
function QuestLog_GetXiuLianMissionNumStr()--S¯ vòng hi®n tÕi cüa nhi®m vø
	local nData = DataPool:GetPlayerMission_DataRound(628)
	if nData ~= nil and nData >= 0 then
		local nNum = math.mod(nData,1000) + 1
		local str = ScriptGlobal_Format("#{XLRW_210725_500}", nNum)
		return str
	end
	return ""
end
function QuestLog_GetXiuLianMission_NameStr( menpaiid, liupaiid )--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local g_MenPaiNpcA = {
		[0] = {str = "#{XLRW_210725_246}", strlink = "#{XLRW_210725_523}", liupainame = "#{XLRW_210725_481}", mpname = "#{XLRW_210725_43}"},--Thiªu Lâm
		[1] = {str = "#{XLRW_210725_250}", strlink = "#{XLRW_210725_527}", liupainame = "#{XLRW_210725_485}", mpname = "#{XLRW_210725_38}"},--Minh giáo
		[2] = {str = "#{XLRW_210725_248}", strlink = "#{XLRW_210725_525}", liupainame = "#{XLRW_210725_483}", mpname = "#{XLRW_210725_39}"},--Cái Bang
		[3] = {str = "#{XLRW_210725_251}", strlink = "#{XLRW_210725_528}", liupainame = "#{XLRW_210725_486}", mpname = "#{XLRW_210725_40}"},--Võ Ðang
		[4] = {str = "#{XLRW_210725_257}", strlink = "#{XLRW_210725_534}", liupainame = "#{XLRW_210725_492}", mpname = "#{XLRW_210725_35}"},--Nga Mi
		[5] = {str = "#{XLRW_210725_259}", strlink = "#{XLRW_210725_536}", liupainame = "#{XLRW_210725_494}", mpname = "#{XLRW_210725_41}"},--Tinh Tú
		[6] = {str = "#{XLRW_210725_253}", strlink = "#{XLRW_210725_530}", liupainame = "#{XLRW_210725_488}", mpname = "#{XLRW_210725_42}"},--Thiên Long
		[7] = {str = "#{XLRW_210725_261}", strlink = "#{XLRW_210725_538}", liupainame = "#{XLRW_210725_496}", mpname = "#{XLRW_210725_36}"},--Thiên S½n
		[8] = {str = "#{XLRW_210725_255}", strlink = "#{XLRW_210725_532}", liupainame = "#{XLRW_210725_490}", mpname = "#{XLRW_210725_37}"},--Tiêu Dao
		[10] = {str = "#{XLRW_210725_770}", strlink = "#{XLRW_210725_735}", liupainame = "#{XLRW_210725_737}", mpname = "#{XLRW_210725_741}"},--MÕn Ðà S½n Trang
	}

	local g_MenPaiNpcB = {
		[0] = {str = "#{XLRW_210725_245}", strlink = "#{XLRW_210725_522}", liupainame = "#{XLRW_210725_480}", mpname = "#{XLRW_210725_43}"},--Thiªu Lâm
		[1] = {str = "#{XLRW_210725_249}", strlink = "#{XLRW_210725_526}", liupainame = "#{XLRW_210725_484}", mpname = "#{XLRW_210725_38}"},--Minh giáo
		[2] = {str = "#{XLRW_210725_247}", strlink = "#{XLRW_210725_524}", liupainame = "#{XLRW_210725_482}", mpname = "#{XLRW_210725_39}"},--Cái Bang
		[3] = {str = "#{XLRW_210725_252}", strlink = "#{XLRW_210725_529}", liupainame = "#{XLRW_210725_487}", mpname = "#{XLRW_210725_40}"},--Võ Ðang
		[4] = {str = "#{XLRW_210725_258}", strlink = "#{XLRW_210725_535}", liupainame = "#{XLRW_210725_493}", mpname = "#{XLRW_210725_35}"},--Nga Mi
		[5] = {str = "#{XLRW_210725_260}", strlink = "#{XLRW_210725_537}", liupainame = "#{XLRW_210725_495}", mpname = "#{XLRW_210725_41}"},--Tinh Tú
		[6] = {str = "#{XLRW_210725_254}", strlink = "#{XLRW_210725_531}", liupainame = "#{XLRW_210725_489}", mpname = "#{XLRW_210725_42}"},--Thiên Long
		[7] = {str = "#{XLRW_210725_262}", strlink = "#{XLRW_210725_539}", liupainame = "#{XLRW_210725_497}", mpname = "#{XLRW_210725_36}"},--Thiên S½n
		[8] = {str = "#{XLRW_210725_256}", strlink = "#{XLRW_210725_533}", liupainame = "#{XLRW_210725_491}", mpname = "#{XLRW_210725_37}"},--Tiêu Dao
		[10] = {str = "#{XLRW_210725_771}", strlink = "#{XLRW_210725_736}", liupainame = "#{XLRW_210725_738}", mpname = "#{XLRW_210725_741}"},--MÕn Ðà S½n Trang
	}
	local g_LiuPaiA = 0
	local g_LiuPaiB = 1
	if liupaiid == g_LiuPaiA and g_MenPaiNpcA[menpaiid] ~= nil then
		return g_MenPaiNpcA[menpaiid].liupainame, g_MenPaiNpcA[menpaiid].mpname, g_MenPaiNpcA[menpaiid].str, g_MenPaiNpcA[menpaiid].strlink
	end
	if liupaiid == g_LiuPaiB and g_MenPaiNpcB[menpaiid] ~= nil then
		return g_MenPaiNpcB[menpaiid].liupainame, g_MenPaiNpcB[menpaiid].mpname, g_MenPaiNpcB[menpaiid].str , g_MenPaiNpcB[menpaiid].strlink
	end
	return "","",""
end
function QuestLog_GetXiuLianMission1_NameStr( nIndex )--Nhi®m vø 1 - Tên cänh và tên NPC ðáp l¶i
	local npcList = {	--Liên kªt siêu vån bän tên cänh tên NPC
		{"#{XLRW_210725_263}","#{XLRW_210725_267}",},{"#{XLRW_210725_263}","#{XLRW_210725_268}",},{"#{XLRW_210725_263}","#{XLRW_210725_269}",},{"#{XLRW_210725_263}","#{XLRW_210725_270}",},
		{"#{XLRW_210725_263}","#{XLRW_210725_271}",},{"#{XLRW_210725_263}","#{XLRW_210725_272}",},{"#{XLRW_210725_264}","#{XLRW_210725_273}",},{"#{XLRW_210725_264}","#{XLRW_210725_274}",},
		{"#{XLRW_210725_264}","#{XLRW_210725_275}",},{"#{XLRW_210725_264}","#{XLRW_210725_276}",},{"#{XLRW_210725_264}","#{XLRW_210725_277}",},{"#{XLRW_210725_264}","#{XLRW_210725_278}",},
		{"#{XLRW_210725_265}","#{XLRW_210725_279}",},{"#{XLRW_210725_265}","#{XLRW_210725_280}",},{"#{XLRW_210725_265}","#{XLRW_210725_281}",},{"#{XLRW_210725_265}","#{XLRW_210725_282}",},
		{"#{XLRW_210725_265}","#{XLRW_210725_283}",},{"#{XLRW_210725_265}","#{XLRW_210725_284}",},{"#{XLRW_210725_266}","#{XLRW_210725_285}",},{"#{XLRW_210725_266}","#{XLRW_210725_286}",},
		{"#{XLRW_210725_266}","#{XLRW_210725_287}",},{"#{XLRW_210725_266}","#{XLRW_210725_288}",},{"#{XLRW_210725_266}","#{XLRW_210725_289}",},{"#{XLRW_210725_266}","#{XLRW_210725_290}",},
	}
	local tNpc = npcList[nIndex]
	if tNpc ~= nil then
		return tNpc[1], tNpc[2]
	end
	return "",""
end
function QuestLog_GetTarget_XiuLianMission1( nMissionIndex )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--Tên cänh ðáp l¶i và tên NPC
	local npcindex = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )			
	local sname,npcname = QuestLog_GetXiuLianMission1_NameStr( npcindex )
	--Møc tiêu nhi®m vø
	return ScriptGlobal_Format("#{XLRW_210725_107}", sname, npcname, lpname, mpnpcnamelink)
end
function QuestLog_Complete_XiuLianMission1( nMissionIndex )		
	--Tên cänh ðáp l¶i và tên NPC
	local npcindex = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )			
	local sname,npcname = QuestLog_GetXiuLianMission1_NameStr( npcindex )
	--Giá tr¸ tình hình hoàn thành
	local param1 = DataPool:GetPlayerMission_Variable( nMissionIndex, 5 )
	--S¯ vòng hi®n tÕi cüa nhi®m vø
	local strRound = QuestLog_GetXiuLianMissionNumStr()
	--TrÕng thái hoàn thành nhi®m vø
	return "\n"..ScriptGlobal_Format("#{XLRW_210725_499}", npcname, param1).."\n\n"..strRound
end
function QuestLog_GetTrack_XiuLianMission1( nMissionIndex )
	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--Tên cänh ðáp l¶i và tên NPC
	local npcindex = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )			
	local sname,npcname = QuestLog_GetXiuLianMission1_NameStr( npcindex )
	--Giá tr¸ tình hình hoàn thành
	local param1 = DataPool:GetPlayerMission_Variable( nMissionIndex, 5 )
	--Theo dõi nhi®m vø
	if param0 == 0 then
		return "#W"..ScriptGlobal_Format("#{XLRW_210725_52}", sname, npcname, param1)
	else
		return "#W"..ScriptGlobal_Format("#{XLRW_210725_22}", mpnpcnamelink)
	end
end
function QuestLog_GetXiuLianMission2_NameStr( mp, nIndex )--Nhi®m vø 2 - S¯ lßþng thu th§p, tên thu th§p
	local g_ItemList = {
		[0] = { 	{num=3,name="#{XLRW_210725_291}",posname="#{XLRW_210725_612}",},	{num=3,name="#{XLRW_210725_292}",posname="#{XLRW_210725_613}",},	{num=1,name="#{XLRW_210725_293}",posname="#{XLRW_210725_614}",}, },
		[1] = { 	{num=3,name="#{XLRW_210725_297}",posname="#{XLRW_210725_618}",}, 	{num=3,name="#{XLRW_210725_298}",posname="#{XLRW_210725_619}",},	{num=1,name="#{XLRW_210725_299}",posname="#{XLRW_210725_620}",}, },
		[2] = { 	{num=3,name="#{XLRW_210725_294}",posname="#{XLRW_210725_615}",},	{num=3,name="#{XLRW_210725_295}",posname="#{XLRW_210725_616}",},	{num=1,name="#{XLRW_210725_296}",posname="#{XLRW_210725_617}",}, },
		[3] = { 	{num=3,name="#{XLRW_210725_300}",posname="#{XLRW_210725_621}",},	{num=3,name="#{XLRW_210725_301}",posname="#{XLRW_210725_622}",},	{num=1,name="#{XLRW_210725_302}",posname="#{XLRW_210725_623}",}, },
		[4] = { 	{num=3,name="#{XLRW_210725_309}",posname="#{XLRW_210725_630}",},	{num=3,name="#{XLRW_210725_310}",posname="#{XLRW_210725_631}",},	{num=1,name="#{XLRW_210725_311}",posname="#{XLRW_210725_632}",}, },
		[5] = { 	{num=3,name="#{XLRW_210725_312}",posname="#{XLRW_210725_633}",},	{num=3,name="#{XLRW_210725_313}",posname="#{XLRW_210725_634}",},	{num=1,name="#{XLRW_210725_314}",posname="#{XLRW_210725_635}",}, },
		[6] = { 	{num=3,name="#{XLRW_210725_303}",posname="#{XLRW_210725_624}",},	{num=3,name="#{XLRW_210725_304}",posname="#{XLRW_210725_625}",},	{num=1,name="#{XLRW_210725_305}",posname="#{XLRW_210725_626}",}, },
		[7] = { 	{num=3,name="#{XLRW_210725_315}",posname="#{XLRW_210725_636}",},	{num=3,name="#{XLRW_210725_316}",posname="#{XLRW_210725_637}",},	{num=1,name="#{XLRW_210725_317}",posname="#{XLRW_210725_638}",}, },
		[8] = { 	{num=3,name="#{XLRW_210725_306}",posname="#{XLRW_210725_627}",},	{num=3,name="#{XLRW_210725_307}",posname="#{XLRW_210725_628}",},	{num=1,name="#{XLRW_210725_308}",posname="#{XLRW_210725_629}",}, },
		[10] = { 	{num=3,name="#{XLRW_210725_745}",posname="#{XLRW_210725_742}",},	{num=3,name="#{XLRW_210725_746}",posname="#{XLRW_210725_743}",},	{num=1,name="#{XLRW_210725_747}",posname="#{XLRW_210725_744}",}, },
	}
	local tItem = g_ItemList[mp][nIndex]
	if tItem ~= nil then
		return tItem.num, tItem.name, tItem.posname
	end
	return 0,""
end
function QuestLog_GetTarget_XiuLianMission2( nMissionIndex )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--S¯ lßþng thu th§p, tên thu th§p
	local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local num,name,posname = QuestLog_GetXiuLianMission2_NameStr( mp, index )
	--Møc tiêu nhi®m vø
	return ScriptGlobal_Format("#{XLRW_210725_125}", posname, name, mpnpcnamelink)	
end
function QuestLog_Complete_XiuLianMission2( nMissionIndex )
	--S¯ lßþng thu th§p, tên thu th§p
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local num,name,posname = QuestLog_GetXiuLianMission2_NameStr( mp, index )
	--Giá tr¸ tình hình hoàn thành
	local param1 = DataPool:GetPlayerMission_Variable( nMissionIndex, 4 )
	--S¯ vòng hi®n tÕi cüa nhi®m vø
	local strRound = QuestLog_GetXiuLianMissionNumStr()
	--TrÕng thái hoàn thành nhi®m vø
	return "\n"..ScriptGlobal_Format("#{XLRW_210725_501}", name, param1, num).."\n\n"..strRound
end
function QuestLog_GetTrack_XiuLianMission2( nMissionIndex )
	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--S¯ lßþng thu th§p, tên thu th§p
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local num,name,posname = QuestLog_GetXiuLianMission2_NameStr( mp, index )
	--Giá tr¸ tình hình hoàn thành
	local param1 = DataPool:GetPlayerMission_Variable( nMissionIndex, 4 )
	--Theo dõi nhi®m vø
	if param0 == 0 then
		return "#W"..ScriptGlobal_Format("#{XLRW_210725_53}", posname, name, param1, num)
	else
		return "#W"..ScriptGlobal_Format("#{XLRW_210725_22}", mpnpcnamelink)
	end
end
function QuestLog_GetXiuLianMission3_ScenePosStr( menpaiid, nIndex )--Nhi®m vø 3 - Ð¸a ði¬m t÷a thi«n
	local ScenePosList = { 
		[0] = {menpaiid=0,	sceneid=9,	str = {"#{XLRW_210725_639}","#{XLRW_210725_640}","#{XLRW_210725_641}",} } ,
		[1] = {menpaiid=1,	sceneid=11,	str = {"#{XLRW_210725_645}","#{XLRW_210725_646}","#{XLRW_210725_647}",} },
		[2] = {menpaiid=2,	sceneid=10,	str = {"#{XLRW_210725_642}","#{XLRW_210725_643}","#{XLRW_210725_644}",} },
		[3] = {menpaiid=3,	sceneid=12,	str = {"#{XLRW_210725_648}","#{XLRW_210725_649}","#{XLRW_210725_650}",} },
		[4] = {menpaiid=4,	sceneid=15,	str = {"#{XLRW_210725_657}","#{XLRW_210725_658}","#{XLRW_210725_659}",} },
		[5] = {menpaiid=5,	sceneid=16,	str = {"#{XLRW_210725_660}","#{XLRW_210725_661}","#{XLRW_210725_662}",} },
		[6] = {menpaiid=6,	sceneid=13,	str = {"#{XLRW_210725_651}","#{XLRW_210725_652}","#{XLRW_210725_653}",} },
		[7] = {menpaiid=7,	sceneid=17,	str = {"#{XLRW_210725_663}","#{XLRW_210725_664}","#{XLRW_210725_665}",} },
		[8] = {menpaiid=8,	sceneid=14,	str = {"#{XLRW_210725_654}","#{XLRW_210725_655}","#{XLRW_210725_656}",} },
		[10] = {menpaiid=10,sceneid=1283,str = {"#{XLRW_210725_748}","#{XLRW_210725_749}","#{XLRW_210725_750}",} },
	}
	
	if ScenePosList[menpaiid] ~= nil and ScenePosList[menpaiid].str[nIndex] ~= nil then
		return ScenePosList[menpaiid].str[nIndex]
	end
	
	return ""
end
function QuestLog_GetTarget_XiuLianMission3( nMissionIndex )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname, mpname, mpnpcname, mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--Ð¸a ði¬m t÷a thi«n
	local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 6 )
	local posname = QuestLog_GetXiuLianMission3_ScenePosStr( mp, index )
	--Møc tiêu nhi®m vø
	return ScriptGlobal_Format("#{XLRW_210725_502}", posname, mpnpcnamelink)	
end
function QuestLog_Complete_XiuLianMission3( nMissionIndex )
	--Giá tr¸ tình hình hoàn thành
	local param1 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	--S¯ vòng hi®n tÕi cüa nhi®m vø
	local strRound = QuestLog_GetXiuLianMissionNumStr()
	--TrÕng thái hoàn thành nhi®m vø
	return ScriptGlobal_Format("#{XLRW_210725_143}", param1).."\n\n"..strRound
end
function QuestLog_GetTrack_XiuLianMission3( nMissionIndex )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname, mpname, mpnpcname, mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--Giá tr¸ tình hình hoàn thành
	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	--Ð¸a ði¬m t÷a thi«n
	local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 6 )
	local posname = QuestLog_GetXiuLianMission3_ScenePosStr( mp, index )
	--S¯ vòng hi®n tÕi cüa nhi®m vø
	local strRound = QuestLog_GetXiuLianMissionNumStr()
	local strTrack = ""
	if param0 == 0 then
		strTrack = "#W"..ScriptGlobal_Format("#{XLRW_210725_54}", posname, param0)
	else
		strTrack = "#W"..ScriptGlobal_Format("#{XLRW_210725_22}", mpnpcnamelink)
	end
	--Theo dõi nhi®m vø
	return strTrack
end
function QuestLog_GetXiuLianMission4_FubenNameStr( nIndex )--Nhi®m vø 4 --NPC cØa vào phó bän
	local npcList = {		
	[0] = "#{XLRW_210725_540}",--Thiªu Lâm
	[1] = "#{XLRW_210725_542}",--Minh giáo
	[2] = "#{XLRW_210725_541}",--Cái Bang
	[3] = "#{XLRW_210725_543}",--Võ Ðang
	[4] = "#{XLRW_210725_546}",--Nga Mi
	[5] = "#{XLRW_210725_547}",--Tinh Tú
	[6] = "#{XLRW_210725_544}",--Thiên Long
	[7] = "#{XLRW_210725_548}",--Thiên S½n
	[8] = "#{XLRW_210725_545}",--Tiêu Dao
	[10] = "#{XLRW_210725_753}",--MÕn Ðà
	}
	local tNpc = npcList[nIndex]
	if tNpc ~= nil then
		return tNpc
	end
	return ""
end
function QuestLog_GetXiuLianMission4_NameStr( nIndex )--Nhi®m vø 4 -Tên BOSS Tên quái nhö
	local npcList = {		
		[1] =	{		MonsterName = "Xích Ð°ng Ti¬u T¯t", BossName = "Dã Lñc Hành", 	},
		[2] =	{		MonsterName = "Tß¾c Di®n QuÖ Nhân", BossName = "Thân Ð°",  },	
		[3] =	{		MonsterName = "Tª Yêu Nam Dûng", BossName = "H°ng Th¤t Nß½ng",  },
	}
	local tNpc = npcList[nIndex]
	if tNpc ~= nil then
		return tNpc.BossName, tNpc.MonsterName
	end
	return "",""
end
function QuestLog_GetTarget_XiuLianMission4( nMissionIndex )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--Tên NPC cØa vào phó bän
	local fubennpcname = QuestLog_GetXiuLianMission4_FubenNameStr( mp )
	--Tên BOSS Tên quái nhö
	local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local bossname,monstername = QuestLog_GetXiuLianMission4_NameStr( index )
	--Møc tiêu nhi®m vø
	return ScriptGlobal_Format("#{XLRW_210725_152}", fubennpcname, bossname, monstername, mpnpcnamelink)	
end
function QuestLog_Complete_XiuLianMission4( nMissionIndex )
	--Tên BOSS Tên quái nhö
	local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local bossname,monstername = QuestLog_GetXiuLianMission4_NameStr( index )
	--Giá tr¸ tình hình hoàn thành
	local param1 = DataPool:GetPlayerMission_Variable( nMissionIndex, 4 )
	local param2 = DataPool:GetPlayerMission_Variable( nMissionIndex, 5 )
	--S¯ vòng hi®n tÕi cüa nhi®m vø
	local strRound = QuestLog_GetXiuLianMissionNumStr()
	--TrÕng thái hoàn thành nhi®m vø
	return "\n"..ScriptGlobal_Format("#{XLRW_210725_153}", bossname, param2, monstername, param1).."\n\n"..strRound
end
function QuestLog_GetTrack_XiuLianMission4( nMissionIndex )
	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--Tên NPC cØa vào phó bän
	local fubennpcname = QuestLog_GetXiuLianMission4_FubenNameStr( mp )
	--Tên BOSS Tên quái nhö
	local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local bossname,monstername = QuestLog_GetXiuLianMission4_NameStr( index )
	--Giá tr¸ tình hình hoàn thành
	local param1 = DataPool:GetPlayerMission_Variable( nMissionIndex, 4 )
	local param2 = DataPool:GetPlayerMission_Variable( nMissionIndex, 5 )
	--Theo dõi nhi®m vø
	if param0 == 0 then
		return "#W"..ScriptGlobal_Format("#{XLRW_210725_55}", fubennpcname, bossname, param2, monstername, param1 )
	else
		return "#W"..ScriptGlobal_Format("#{XLRW_210725_22}", mpnpcnamelink)
	end
end
function QuestLog_GetXiuLianMission5_NameStr( nIndex )--Nhi®m vø 5 --Môn phái NPC cØa vào phó bän + tên Tên tàn änh
	local npcList = {		
		[0] = { MonsterName = "Thiªu Lâm tàn änh", NPCName = "#{XLRW_210725_76}", mpname="#{XLRW_210725_43}", },--Thiªu Lâm
		[1] = { MonsterName = "Minh giáo tàn änh", NPCName = "#{XLRW_210725_80}", mpname="#{XLRW_210725_38}", },--Minh giáo
		[2] = { MonsterName = "Cái Bang tàn änh", NPCName = "#{XLRW_210725_78}", mpname="#{XLRW_210725_39}", },--Cái Bang
		[3] = { MonsterName = "Võ Ðang tàn änh", NPCName = "#{XLRW_210725_82}", mpname="#{XLRW_210725_40}", },--Võ Ðang
		[4] = { MonsterName = "Nga Mi Tàn Änh", NPCName = "#{XLRW_210725_88}", mpname="#{XLRW_210725_35}", },--Nga Mi
		[5] = { MonsterName = "Tinh Tú tàn änh", NPCName = "#{XLRW_210725_90}", mpname="#{XLRW_210725_41}", },--Tinh Tú
		[6] = { MonsterName = "Thiên Long Tàn Änh", NPCName = "#{XLRW_210725_84}", mpname="#{XLRW_210725_42}", },--Thiên Long
		[7] = { MonsterName = "Thiên S½n Tàn Änh", NPCName = "#{XLRW_210725_92}", mpname="#{XLRW_210725_36}", },--Thiên S½n
		[8] = { MonsterName = "Tiêu Dao Tàn Änh", NPCName = "#{XLRW_210725_86}", mpname="#{XLRW_210725_37}", },--Tiêu Dao
		[10] = { MonsterName = "MÕn Ðà tàn änh", NPCName = "#{XLRW_210725_755}", mpname="#{XLRW_210725_741}", },--MÕn Ðà
	}
	local tNpc = npcList[nIndex]
	if tNpc ~= nil then
		return tNpc.mpname, tNpc.NPCName, tNpc.MonsterName
	end
	return "","",""
end
function QuestLog_GetTarget_XiuLianMission5( nMissionIndex )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--Tên NPC cØa vào phó bän Tên tàn änh
	local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local fubennpcmp, fubennpcname, monstername = QuestLog_GetXiuLianMission5_NameStr( index )
	--Møc tiêu nhi®m vø
	return ScriptGlobal_Format("#{XLRW_210725_172}", fubennpcmp, fubennpcname, monstername, mpnpcnamelink)	
end
function QuestLog_Complete_XiuLianMission5( nMissionIndex )
	--Tên NPC cØa vào phó bän Tên tàn änh
	local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local fubennpcmp, fubennpcname, monstername = QuestLog_GetXiuLianMission5_NameStr( index )
	--Giá tr¸ tình hình hoàn thành
	local param1 = DataPool:GetPlayerMission_Variable( nMissionIndex, 4 )
	--S¯ vòng hi®n tÕi cüa nhi®m vø
	local strRound = QuestLog_GetXiuLianMissionNumStr()
	--TrÕng thái hoàn thành nhi®m vø
	return "\n"..ScriptGlobal_Format("#{XLRW_210725_173}", param1).."\n\n"..strRound
end
function QuestLog_GetTrack_XiuLianMission5( nMissionIndex )
	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--Tên NPC cØa vào phó bän Tên tàn änh
	local index = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local fubennpcmp, fubennpcname, monstername = QuestLog_GetXiuLianMission5_NameStr( index )
	--Giá tr¸ tình hình hoàn thành
	local param1 = DataPool:GetPlayerMission_Variable( nMissionIndex, 4 )
	--Theo dõi nhi®m vø
	if param0 == 0 then
		return "#W"..ScriptGlobal_Format("#{XLRW_210725_56}", fubennpcmp, fubennpcname, param1)
	else
		return "#W"..ScriptGlobal_Format("#{XLRW_210725_22}", mpnpcnamelink)
	end
end
function QuestLog_GetXiuLianMission6_TargetNpcStr( menpaiid, nIndex )--Nhi®m vø 6 --NPC møc tiêu
	local MenPaiTargetNpc = { 
		[0] = { 
				[1] = { npcname = "Huy«n Ðµ", namestr = "#{XLRW_210725_347}", strlink = "#{XLRW_210725_549}"}, 
				[2] = { npcname = "Huy«n T×", namestr = "#{XLRW_210725_348}", strlink = "#{XLRW_210725_550}"}, 
				[3] = { npcname = "Huy«n T¸ch", namestr = "#{XLRW_210725_349}", strlink = "#{XLRW_210725_551}"}, 
				[4] = { npcname = "Huy«n Nan", namestr = "#{XLRW_210725_350}", strlink = "#{XLRW_210725_552}"}, 
				[5] = { npcname = "Huy«n Di®t", namestr = "#{XLRW_210725_352}", strlink = "#{XLRW_210725_554}"}, 
				[6] = { npcname = "Huy«n Minh", namestr = "#{XLRW_210725_353}", strlink = "#{XLRW_210725_555}"}, 
				},
		[1] = {
				[1] = { npcname = "Lâm Nham", namestr = "#{XLRW_210725_361}", strlink = "#{XLRW_210741_563}"}, 
				[2] = { npcname = "Phß½ng Bách Hoa", namestr = "#{XLRW_210725_362}", strlink = "#{XLRW_210741_564}"}, 
				[3] = { npcname = "Phß½ng LÕp", namestr = "#{XLRW_210725_363}", strlink = "#{XLRW_210741_565}"}, 
				[4] = { npcname = "Mã LÕp", namestr = "#{XLRW_210725_364}", strlink = "#{XLRW_210741_566}"}, 
				[5] = { npcname = "Phß½ng Thiên Ð¸nh", namestr = "#{XLRW_210725_365}", strlink = "#{XLRW_210741_567}"}, 
				[6] = { npcname = "L® Thiên Hñu", namestr = "#{XLRW_210725_366}", strlink = "#{XLRW_210741_568}"}, 
				},
		[2] = {
				[1] = { npcname = "H« Tam KÏ", namestr = "#{XLRW_210725_354}", strlink = "#{XLRW_210733_556}"}, 
				[2] = { npcname = "Ngô Trß¶ng Phong", namestr = "#{XLRW_210725_355}", strlink = "#{XLRW_210733_557}"}, 
				[3] = { npcname = "Thßþng Quan Trß¶ng Vû", namestr = "#{XLRW_210725_356}", strlink = "#{XLRW_210733_558}"}, 
				[4] = { npcname = "Trß½ng Toàn Tß¶ng", namestr = "#{XLRW_210725_358}", strlink = "#{XLRW_210733_560}"}, 
				[5] = { npcname = "T¯ng T×", namestr = "#{XLRW_210725_359}", strlink = "#{XLRW_210733_561}"}, 
				[6] = { npcname = "BÕch Thª Kính", namestr = "#{XLRW_210725_360}", strlink = "#{XLRW_210733_562}"}, 
				},
		[3] = {
				[1] = { npcname = "Trß½ng Huy«n T¯", namestr = "#{XLRW_210725_368}", strlink = "#{XLRW_210749_570}"}, 
				[2] = { npcname = "Du Vi­n S½n", namestr = "#{XLRW_210725_369}", strlink = "#{XLRW_210749_571}"}, 
				[3] = { npcname = "HÕc Vân ÐÕo Nhân", namestr = "#{XLRW_210725_370}", strlink = "#{XLRW_210749_572}"}, 
				[4] = { npcname = "MÕc Thái Xung", namestr = "#{XLRW_210725_372}", strlink = "#{XLRW_210749_574}"}, 
				[5] = { npcname = "Lâm Linh T¯", namestr = "#{XLRW_210725_373}", strlink = "#{XLRW_210749_575}"}, 
				[6] = { npcname = "Trß½ng Trung Hành", namestr = "#{XLRW_210725_374}", strlink = "#{XLRW_210749_576}"}, 
				},
		[4] = {
				[1] = { npcname = "Thôi Løc Hoa", namestr = "#{XLRW_210725_389}", strlink = "#{XLRW_210773_591}"}, 
				[2] = { npcname = "Dß½ng TÑ Nß½ng", namestr = "#{XLRW_210725_390}", strlink = "#{XLRW_210773_592}"}, 
				[3] = { npcname = "MÕnh Thanh Thanh", namestr = "#{XLRW_210725_392}", strlink = "#{XLRW_210773_594}"}, 
				[4] = { npcname = "MÕnh Long", namestr = "#{XLRW_210725_393}", strlink = "#{XLRW_210773_595}"}, 
				[5] = { npcname = "Tôn Nh¸ Nß½ng", namestr = "#{XLRW_210725_394}", strlink = "#{XLRW_210773_596}"}, 
				[6] = { npcname = "Lý Th§p Nh¸ Nß½ng", namestr = "#{XLRW_210725_395}", strlink = "#{XLRW_210773_597}"}, 
				},
		[5] = {
				[1] = { npcname = "Ðinh Xuân Thu",  namestr = "#{XLRW_210725_396}", strlink = "#{XLRW_210781_598}"}, 
				[2] = { npcname = "Hàn Thª Trung", namestr = "#{XLRW_210725_397}", strlink = "#{XLRW_210781_599}"}, 
				[3] = { npcname = "H°ng Ng÷c", namestr = "#{XLRW_210725_398}", strlink = "#{XLRW_210781_600}"}, 
				[4] = { npcname = "Xu¤t Tr¥n TØ", namestr = "#{XLRW_210725_399}", strlink = "#{XLRW_210781_601}"}, 
				[5] = { npcname = "Thi Toàn", namestr = "#{XLRW_210725_400}", strlink = "#{XLRW_210781_602}"}, 
				[6] = { npcname = "Vß½ng NgÕn", namestr = "#{XLRW_210725_402}", strlink = "#{XLRW_210781_604}"}, 
				},
		[6] = {
				[1] = { npcname = "Bän Nhân", namestr = "#{XLRW_210725_375}", strlink = "#{XLRW_210757_577}"}, 
				[2] = { npcname = "Bän Quán", namestr = "#{XLRW_210725_376}", strlink = "#{XLRW_210757_578}"}, 
				[3] = { npcname = "Bän Tß¾ng", namestr = "#{XLRW_210725_377}", strlink = "#{XLRW_210757_579}"}, 
				[4] = { npcname = "Bän Phàm", namestr = "#{XLRW_210725_378}", strlink = "#{XLRW_210757_580}"}, 
				[5] = { npcname = "Phá Sân", namestr = "#{XLRW_210725_380}", strlink = "#{XLRW_210757_582}"}, 
				[6] = { npcname = "Th¸nh Nhß Lan", namestr = "#{XLRW_210725_381}", strlink = "#{XLRW_210757_583}"}, 
				},
		[7] = {
				[1] = { npcname = "Ô Lão ÐÕi", namestr = "#{XLRW_210725_404}", strlink = "#{XLRW_210789_606}"}, 
				[2] = { npcname = "Trúc Kiªm", namestr = "#{XLRW_210725_405}", strlink = "#{XLRW_210789_607}"}, 
				[3] = { npcname = "Lan Kiªm", namestr = "#{XLRW_210725_406}", strlink = "#{XLRW_210789_608}"}, 
				[4] = { npcname = "Mai Kiªm", namestr = "#{XLRW_210725_407}", strlink = "#{XLRW_210789_609}"}, 
				[5] = { npcname = "Phù Mçn Nghi", namestr = "#{XLRW_210725_408}", strlink = "#{XLRW_210789_610}"}, 
				[6] = { npcname = "Cúc Kiªm",  namestr = "#{XLRW_210725_409}", strlink = "#{XLRW_210789_611}"}, 
				},
		[8] = {
				[1] = { npcname = "Tô Tinh Hà", namestr = "#{XLRW_210725_382}", strlink = "#{XLRW_210765_584}"}, 
				[2] = { npcname = "Khang Quäng Lång", namestr = "#{XLRW_210725_383}", strlink = "#{XLRW_210765_585}"}, 
				[3] = { npcname = "Lý Khôi L²i", namestr = "#{XLRW_210725_384}", strlink = "#{XLRW_210765_586}"}, 
				[4] = { npcname = "T¥n Quan", namestr = "#{XLRW_210725_385}", strlink = "#{XLRW_210765_587}"}, 
				[5] = { npcname = "ThÕch Cam Lâm", namestr = "#{XLRW_210725_386}", strlink = "#{XLRW_210765_588}"}, 
				[6] = { npcname = "Phùng A Tam", namestr = "#{XLRW_210725_387}", strlink = "#{XLRW_210765_589}"}, 
				},
		[10] = {
				[1] = { npcname = "Ðào Lînh", namestr = "#{XLRW_210725_768}", strlink = "#{XLRW_210725_769}"},
				[2] = { npcname = "Vß½ng Thüy Phong", namestr = "#{XLRW_210725_758}", strlink = "#{XLRW_210725_759}"},
				[3] = { npcname = "BÕch Tuyªt", namestr = "#{XLRW_210725_760}", strlink = "#{XLRW_210725_761}"},
				[4] = { npcname = "Vß½ng Ngæ Yên", namestr = "#{XLRW_210725_762}", strlink = "#{XLRW_210725_763}"},
				[5] = { npcname = "Vß½ng Tinh Lãng", namestr = "#{XLRW_210725_764}", strlink = "#{XLRW_210725_765}"},
				[6] = { npcname = "Dß½ng Xuân", namestr = "#{XLRW_210725_766}", strlink = "#{XLRW_210725_767}"},
				},
	}
	
	if MenPaiTargetNpc[menpaiid] ~= nil and MenPaiTargetNpc[menpaiid][nIndex] ~= nil then
		return MenPaiTargetNpc[menpaiid][nIndex].namestr, MenPaiTargetNpc[menpaiid][nIndex].strlink
	end
	
	return "",""
end
function QuestLog_GetTarget_XiuLianMission6( nMissionIndex )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname, mpname, mpnpcname, mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--V§t ph¦mid Hòanum
	local itemid = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local itemnum = DataPool:GetPlayerMission_Variable( nMissionIndex, 6 )
	local nret, itemlc = NpcShop:GetQianWuShopItem(itemid)
	local itemname = PlayerPackage:GetItemName( itemid )
	--Møc tiêu NPC
	local npcidx = DataPool:GetPlayerMission_Variable( nMissionIndex, 4 )
	local npcname, npclink = QuestLog_GetXiuLianMission6_TargetNpcStr( mp, npcidx )
	--Møc tiêu nhi®m vø
	return ScriptGlobal_Format("#{XLRW_210725_179}", itemnum, itemlc, itemname, npclink, mpnpcnamelink)	
end
function QuestLog_Complete_XiuLianMission6( nMissionIndex )
	--V§t ph¦mid Hòanum
	local itemid = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local itemnum = DataPool:GetPlayerMission_Variable( nMissionIndex, 6 )
	local nret, itemlc = NpcShop:GetQianWuShopItem(itemid)
	local itemname = PlayerPackage:GetItemName( itemid )
	local getitem = DataPool:GetPlayerMission_Variable( nMissionIndex, 5 )
	--Møc tiêu NPC
	local npcidx = DataPool:GetPlayerMission_Variable( nMissionIndex, 4 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local npcname, npclink = QuestLog_GetXiuLianMission6_TargetNpcStr( mp, npcidx )
	local finish = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	--S¯ vòng hi®n tÕi cüa nhi®m vø
	local strRound = QuestLog_GetXiuLianMissionNumStr()
	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	--TrÕng thái hoàn thành nhi®m vø
	--return ScriptGlobal_Format("#{XLRW_210725_503}", itemname, getitem, itemnum).."\n\n"..strRound
	return ScriptGlobal_Format("#{XLRW_210725_729}", itemname, getitem, npcname, param0).."\n\n"..strRound	
end
function QuestLog_GetTrack_XiuLianMission6( nMissionIndex )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname, mpname, mpnpcname, mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--V§t ph¦mid Hòanum
	local itemid = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local itemnum = DataPool:GetPlayerMission_Variable( nMissionIndex, 6 )
	local nret, itemlc = NpcShop:GetQianWuShopItem(itemid)
	local itemname = PlayerPackage:GetItemName( itemid )
	local getitem = DataPool:GetPlayerMission_Variable( nMissionIndex, 5 )
	--Møc tiêu NPC
	local npcidx = DataPool:GetPlayerMission_Variable( nMissionIndex, 4 )
	local npcname, npclink  = QuestLog_GetXiuLianMission6_TargetNpcStr( mp, npcidx )
	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	local strTrack = ""
	if param0 == 0 then
		--XLRW_ 210725 _ 49	Ðªn #GLÕc Dß½ng #W#{_INFOAIM135,212,0,Ngô Tam}#R Ngô Tam #Wch² mua bí bäo #Y%s0 #WH§u, giao cho #R%s1 #W #rÐã mua%s0:%s2/ 1 #rÐã giao%s1:%s3/ 1
		strTrack = "#W"..ScriptGlobal_Format("#{XLRW_210725_49}", itemname, npclink, getitem, param0, npcname)
	else
		strTrack = "#W"..ScriptGlobal_Format("#{XLRW_210725_22}", mpnpcnamelink)
	end
	--Theo dõi nhi®m vø
	return strTrack
end
function QuestLog_GetTarget_XiuLianMission7( nMissionIndex )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname, mpname, mpnpcname, mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--Môn phái møc tiêu
	local targetmp = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local _, targetmpname = QuestLog_GetXiuLianMission_NameStr( targetmp, 0 )
	--Møc tiêu nhi®m vø
	return ScriptGlobal_Format("#{XLRW_210725_189}", targetmpname, mpnpcnamelink)	
end
function QuestLog_Complete_XiuLianMission7( nMissionIndex )

	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	--S¯ vòng hi®n tÕi cüa nhi®m vø
	local strRound = QuestLog_GetXiuLianMissionNumStr()
	
	--TrÕng thái hoàn thành nhi®m vø
	return ScriptGlobal_Format("#{XLRW_210725_190}", param0).."\n\n"..strRound	
end
function QuestLog_GetTrack_XiuLianMission7( nMissionIndex )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname, mpname, mpnpcname, mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--Môn phái møc tiêu
	local targetmp = DataPool:GetPlayerMission_Variable( nMissionIndex, 3 )
	local _, targetmpname = QuestLog_GetXiuLianMission_NameStr( targetmp, 0 )

	local strTrack = ""
	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	if param0 == 0 then
		strTrack = "#W"..ScriptGlobal_Format("#{XLRW_210725_50}", targetmpname, param0)
	else
		strTrack = "#W"..ScriptGlobal_Format("#{XLRW_210725_22}", mpnpcnamelink)
	end
	--Theo dõi nhi®m vø
	return strTrack
end
function QuestLog_GetTarget_XiuLianMission8( nMissionIndex )

	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	local param1 = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local param2 = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname, mpname, mpnpcname, mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( param2, param1 )
		
	local nTarget = "\n"..ScriptGlobal_Format("#{XLRW_210725_196}", mpnpcnamelink)

	return nTarget
end
function QuestLog_Complete_XiuLianMission8( nMissionIndex )

	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	--S¯ vòng hi®n tÕi cüa nhi®m vø
	local strRound = QuestLog_GetXiuLianMissionNumStr()
	
	local nComplete = "\n"..ScriptGlobal_Format("#{XLRW_210725_197}", param0).."\n\n"..strRound

	return nComplete
	
end
function QuestLog_GetTrack_XiuLianMission8( nMissionIndex )
	local param0 = DataPool:GetPlayerMission_Variable( nMissionIndex, 0 )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nMissionIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nMissionIndex, 2 )
	local lpname, mpname, mpnpcname, mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--Theo dõi nhi®m vø
	return "#W"..ScriptGlobal_Format("#{XLRW_210725_51}", mpnpcnamelink, param0)
end
--Thiªt kª nhi®m vø tu luy®n h® th¯ng thiên phú m¾i end

function QuestLog_GetTarget_2022TianFu1(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	--Tên lßu phái Tên môn phái Tên NPC lßu phái
	local lp = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	--Theo dõi nhi®m vø
	
	return "#W"..ScriptGlobal_Format("#{WDEC_220425_23}", mpnpcnamelink)

	
end

function QuestLog_Complete_2022TianFu1(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local lp = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )

	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )

	return "\n"..ScriptGlobal_Format("#{WDEC_220425_25}", mpnpcname, param0)
	
end

function QuestLog_GetTrack_2022TianFu1(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local lp = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )

	return "#W"..ScriptGlobal_Format("#{WDEC_220425_24}", mpnpcnamelink).."\n".."   "..ScriptGlobal_Format("#{WDEC_220425_25}", mpnpcname, param0)

end

function QuestLog_GetTarget_2022TianFu2(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local lp = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	local str = QuestLog_GetXiuLianMission_Str( mp, lp )
	return ScriptGlobal_Format("#{WDEC_220425_74}", str, mpnpcnamelink)
	
end


function QuestLog_Complete_2022TianFu2(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	return "\n"..ScriptGlobal_Format("#{WDEC_220425_67}", param0)
	
end

function QuestLog_GetTrack_2022TianFu2(nSelIndex)

	local param0 = DataPool:GetPlayerMission_Variable( nSelIndex, 0 )
	local lp = DataPool:GetPlayerMission_Variable( nSelIndex, 1 )
	local mp = DataPool:GetPlayerMission_Variable( nSelIndex, 2 )
	local str = QuestLog_GetXiuLianMission_Str( mp, lp )
	local lpname,mpname,mpnpcname,mpnpcnamelink = QuestLog_GetXiuLianMission_NameStr( mp, lp )
	
	return "#W"..ScriptGlobal_Format("#{WDEC_220425_75}", str, mpnpcnamelink).."\n".."   "..ScriptGlobal_Format("#{WDEC_220425_67}", param0)

end

function QuestLog_GetXiuLianMission_Str( menpaiid, liupaiid )
	
	local str = {
		[0] = {[0] = "#{WDEC_220425_109}", [1] = "#{WDEC_220425_108}",},--Thiªu Lâm
		[1] = {[0] = "#{WDEC_220425_113}", [1] = "#{WDEC_220425_112}",},--Minh giáo
		[2] = {[0] = "#{WDEC_220425_111}", [1] = "#{WDEC_220425_110}",},--Cái Bang
		[3] = {[0] = "#{WDEC_220425_114}", [1] = "#{WDEC_220425_115}",},--Võ Ðang
		[4] = {[0] = "#{WDEC_220425_120}", [1] = "#{WDEC_220425_121}",},--Nga Mi
		[5] = {[0] = "#{WDEC_220425_122}", [1] = "#{WDEC_220425_123}",},--Tinh Tú
		[6] = {[0] = "#{WDEC_220425_116}", [1] = "#{WDEC_220425_117}",},--Thiên Long
		[7] = {[0] = "#{WDEC_220425_124}", [1] = "#{WDEC_220425_125}",},--Thiên S½n
		[8] = {[0] = "#{WDEC_220425_118}", [1] = "#{WDEC_220425_119}",},--Tiêu Dao
		[10] = {[0] = "#{WDEC_220425_133}", [1] = "#{WDEC_220425_134}",},--MÕn Ðà
	}

	return str[menpaiid][liupaiid]
end


--===========================================
--MissionTrack
--Author:逍遥子
--完狖版
--Q 857904341
--[BUG 48] 临时30秒一刷新任务 by 风絮
--===========================================
local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;
local g_strWndName = "MissionTrack";
local g_dlgctrls = {};              --????, noused
local MissionPucker = {};           --????????, 1????, 0???
local g_nNowCheck = 0;              --0:????1:?????2?????
local g_LockState = 0;              --0:????1????
local LEVEL_TO_MY_LEVEL = 10000;    --?????????, ?????????????
local g_Temp_Mylevel = 1;           --???????????, ????????, ?????0???

local g_DiFu_Scene_Id = 77;         --????ID
local g_nMissionNum = 20;           --??????
local SpecialMissionList = {200006,200031}
--特写任务追踪内容，实在没办法了，居然要表格任务批量特写，对不住了
local g_MissionTrack_Display_Special_Process =  --??????
{{missionIndex = 1010220, missionTargetStr = "#{MIS_Track_1}"},
{missionIndex = 1010221, missionTargetStr = "#{MIS_Track_2}"},
{missionIndex = 1010222, missionTargetStr = "#{MIS_Track_3}"},
{missionIndex = 1010223, missionTargetStr = "#{MIS_Track_4}"},
{missionIndex = 1010224, missionTargetStr = "#{MIS_Track_5}"},
{missionIndex = 1010225, missionTargetStr = "#{MIS_Track_6}"},
{missionIndex = 1010226, missionTargetStr = "#{MIS_Track_7}"},
{missionIndex = 1010227, missionTargetStr = "#{MIS_Track_8}"},
{missionIndex = 1010228, missionTargetStr = "#{MIS_Track_9}"},
{missionIndex = 1018880, missionTargetStr = "#{MIS_Track_10}"},
}

--用于保留界面原始尺寸和位置信息
local g_MissionTrack_Frame_UnifiedSize;
local g_MissionTrack_Frame_UnifiedXPosition;
local g_MissionTrack_Frame_UnifiedYPosition;
local g_MissionTrack__Frame_AbsolutePosition;
local g_MissionTrack__Frame_AbsoluteSize;
local g_MissionTrack_Function_Frame_AbsolutePosition;
local g_MissionTrack_DragTitle_AbsolutePosition;
local g_MissionTrack_Close_AbsolutePosition;
local g_MissionTrack__CheckBox_Frame_AbsolutePosition;
local g_MissionTrack_Lock_AbsolutePosition;
local g_MissionTrack_UnLock_AbsolutePosition;


function MissionTrack_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	-- 游戏窗口尺寸发生了变化
	this:RegisterEvent("NEW_MISSION");
	this:RegisterEvent("DELETE_MISSION");
	this:RegisterEvent("FINISH_MISSION")
	--刷新任务
 	this:RegisterEvent("ADJEST_UI_POS")
	-- 游戏分辨率发生了变化
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("SCENE_TRANSED")
	--离开场景，自动关睁
	this:RegisterEvent("PLAYER_LEAVE_WORLD");
	this:RegisterEvent("PLAYER_ENTER_WORLD");
end

function MissionTrack_OnLoad()
	local i=1;
	for i=1,200 do
		MissionPucker[i] = 1;
	end;
	MissionTrack_Lock:Show();
    MissionTrack_UnLock:Hide();
    MissionTrack_ShowORHideFunc(0);

    g_MissionTrack_Frame_UnifiedSize = MissionTrack_Frame:GetProperty("UnifiedSize");
    g_MissionTrack_Frame_UnifiedXPosition = MissionTrack_Frame:GetProperty("UnifiedXPosition");
    g_MissionTrack_Frame_UnifiedYPosition = MissionTrack_Frame:GetProperty("UnifiedYPosition");
    g_MissionTrack__Frame_AbsolutePosition = MissionTrack__Frame:GetProperty("AbsolutePosition");
    g_MissionTrack__Frame_AbsoluteSize = MissionTrack__Frame:GetProperty("AbsoluteSize");
    g_MissionTrack_Function_Frame_AbsolutePosition = MissionTrack_Function_Frame:GetProperty("AbsolutePosition");
    g_MissionTrack_DragTitle_AbsolutePosition = MissionTrack_DragTitle:GetProperty("AbsolutePosition");
    g_MissionTrack_Close_AbsolutePosition = MissionTrack_Close:GetProperty("AbsolutePosition");
    g_MissionTrack__CheckBox_Frame_AbsolutePosition = MissionTrack_CheckBox_Frame:GetProperty("AbsolutePosition");
    g_MissionTrack_Lock_AbsolutePosition = MissionTrack_Lock:GetProperty("AbsolutePosition");
    g_MissionTrack_UnLock_AbsolutePosition = MissionTrack_UnLock:GetProperty("AbsolutePosition");
	if g_MissionTrack_Desc == nil then
		InitMissionTrackTable()
	end
end

function MissionTrack_OnEvent(event)
	-- [S?A L?I]: B?t c? s? ki?n vào game và chuy?n map ?? ??m b?o UI kh?ng b? k?t
	if event == "PLAYER_ENTER_WORLD" or event == "SCENE_TRANSED" then
		MissionTrack_ListBoxTransparent:ClearAllElement();
		this:Show();
		MissionTrack_ListBox:SetProperty("Alpha" , "0.5")
		KillTimer("MissionTrack_TimerProc()") -- Xóa timer c? n?u có ?? tránh trùng l?p
		SetTimer("MissionTrack","MissionTrack_TimerProc()", 30000)--[BUG 48]
		MissionTrackFrame_MouseLeave()
		MissionTrack_UpdateHaveGetMission();
		MissionTrack_ShowORHideFunc(0)
		return;
	end

	if event == "UI_COMMAND"  and tonumber(arg0) == 201805211 then
        MissionTrack_ListBoxTransparent : ClearAllElement();
	    this:Show();
		MissionTrack_ListBox:SetProperty("Alpha" , "0.5")
		KillTimer("MissionTrack_TimerProc()")
		SetTimer("MissionTrack","MissionTrack_TimerProc()", 30000)--?BUG 48?
		MissionTrackFrame_MouseLeave()
        MissionTrack_UpdateHaveGetMission();
        MissionTrack_ShowORHideFunc(0)
	    return;
    end
	if event == "UI_COMMAND"  and tonumber(arg0) == 201805213 then
		this:Hide();
	end

	if( event == "PLAYER_LEAVE_WORLD") then --???????
		this:Hide();
		KillTimer("MissionTrack_TimerProc()")
    end
	
	if( event == "NEW_MISSION") or ( event == "DELETE_MISSION") or ( event == "FINISH_MISSION") then
		MissionTrack_UpdateHaveGetMission()
    end

	if( event == "VIEW_RESOLUTION_CHANGED" ) then
	    MissionTrack_Frame:SetProperty( "UnifiedPosition", "{{1.0,-266},{0,269}}" );
	    return;
    end

	if (event == "ADJEST_UI_POS") then
        local nCurX = MissionTrack_Frame:GetProperty("AbsoluteXPosition")
        local nCurY = MissionTrack_Frame:GetProperty("AbsoluteYPosition")
        local nCurWidht    = MissionTrack_Frame:GetProperty("AbsoluteWidth")
        local nCurHeigh    = MissionTrack_Frame:GetProperty("AbsoluteHeight")
		local xmax, ymax = GetCurClientSize()
        local nScreenMaxWidht = tonumber(xmax)
        local nScreenMaxHeigh = tonumber(ymax)
        if (nCurX+nCurWidht > nScreenMaxWidht or nCurY+nCurHeigh > nScreenMaxHeigh) then
            MissionTrack_On_Reset()
        end
	end
end

function MissionTrack_OnHiden()
	this:Hide();
end

function MissionTrackFrame_MouseEnter()

end

function MissionTrackFrame_MouseLeave()

end

--  重置界面尺寸和位置
function MissionTrack_On_Reset()
    MissionTrack_Frame:SetProperty("UnifiedSize", g_MissionTrack_Frame_UnifiedSize);
    MissionTrack_Frame:SetProperty("UnifiedXPosition", g_MissionTrack_Frame_UnifiedXPosition);
    MissionTrack_Frame:SetProperty("UnifiedYPosition", g_MissionTrack_Frame_UnifiedYPosition);

    MissionTrack__Frame:SetProperty("AbsolutePosition", g_MissionTrack__Frame_AbsolutePosition);
    MissionTrack__Frame:SetProperty("AbsoluteSize", g_MissionTrack__Frame_AbsoluteSize);

    MissionTrack_Function_Frame:SetProperty("AbsolutePosition", g_MissionTrack_Function_Frame_AbsolutePosition);

    MissionTrack_DragTitle:SetProperty("AbsolutePosition", g_MissionTrack_DragTitle_AbsolutePosition);
    MissionTrack_Close:SetProperty("AbsolutePosition", g_MissionTrack_Close_AbsolutePosition);
    MissionTrack_CheckBox_Frame:SetProperty("AbsolutePosition", g_MissionTrack__CheckBox_Frame_AbsolutePosition);
    MissionTrack_Lock:SetProperty("AbsolutePosition", g_MissionTrack_Lock_AbsolutePosition);
    MissionTrack_UnLock:SetProperty("AbsolutePosition", g_MissionTrack_UnLock_AbsolutePosition);
end

--*****************----

function MissionTrack_OnMoved()

end

function MissionTrack_OnHidden()
	this:Hide();
	KillTimer("MissionTrack_TimerProc()")--[BUG 48]
end

--【BUG 48】
function MissionTrack_TimerProc()
    MissionTrack_UpdateHaveGetMission();
end

function MissionTrack_WillGetFunc()
	MissionTrack_HaveGet:SetCheck(0);
	MissionTrack_WillGet:SetCheck(1);
	if(g_nNowCheck ~= 2) then
		MissionTrack_UpdateWillGet();	
	end
end

--  点击任务追踪的已经任务按钮, 更新列表为已接任务
function MissionTrack_HaveGetFunc()
	MissionTrack_HaveGet:SetCheck(1);
	MissionTrack_WillGet:SetCheck(0);
	if(g_nNowCheck ~= 1) then
		MissionTrack_UpdateHaveGetMission();
	end
end


function MissionTrack_UpdateHaveGetMission()
	local i = 1;
	local nMyLevel = Player:GetData( "LEVEL" );
	MissionTrack_HaveGet:SetCheck(1);
	MissionTrack_WillGet:SetCheck(0);
	g_nNowCheck = 1;
	
	MissionTrack_ListBoxTransparent:ClearAllElement();
	local nMissionNum = 20
	local color;
	for i=1,nMissionNum do
		if (DataPool:GetPlayerMission_InUse(i-1) == 1) then
			DataPool:GetPlayerMission_Description(i-1);
		end
	end;
	local k = 0;
	local Sequence_OnefoldGenre = {}
	local Sequence_Assemble = {}
	local Constitutes = {};
	local MissionTitles = {};
	for j=1, 200 do
		local bHave = 0;
		for i=1, nMissionNum do
			if (DataPool:GetPlayerMission_InUse(i-1) == 1) then
				local MissionKind = DataPool:GetPlayerMission_Kind(i-1);
				if(MissionKind == j) then
				local nThisKindHaveMission = 1
					if ( MissionPucker[j] > 0 ) then 
						local strInfo = DataPool:GetPlayerMission_Memo(i-1);
						local nMissionLevel = DataPool:GetPlayerMission_Level(i-1);
						if nMissionLevel == LEVEL_TO_MY_LEVEL then
							nMissionLevel =  Player:GetData( "LEVEL" );
							if (nMissionLevel > 0) then   --????????0??????????????????????????????
								g_Temp_Mylevel = nMissionLevel;
							else
								nMissionLevel = g_Temp_Mylevel;
							end
						end
						if(bHave == 0) then
							local str= "#cff9900" .. DataPool:GetMissionInfo_Kind(j);   --title
							Constitutes = {str,100+j,"",0}
							table.insert(MissionTitles, str);
							table.insert(Sequence_OnefoldGenre,Constitutes)
							bHave = 1;
						end
--------------------------------------------------
						local strOKFail = "";
						local nFinished = 0;
						local Mission_Variable = DataPool:GetPlayerMission_Variable(i-1,0);
						local IsSpecial = 0
						local nScriptId = DataPool:GetPlayerMission_Display(i-1,7)
						
						-- [S?A L?I]: Ph?i dùng pairs() ?? duy?t vòng l?p Table trong Lua
						for _, findId in pairs(SpecialMissionList) do
							if nScriptId == findId then
								IsSpecial = 1
								break
						    end
						end
						
						if nScriptId >= 1020000 and nScriptId <= 1029999 then --????????????????
							IsSpecial = 1
						end
						if IsSpecial == 1 then
							Mission_Variable = IsMissionSuccess(i-1)
						end
						if(Mission_Variable >0) then
							if(Mission_Variable == 1) then
								strOKFail = "Ho鄋 th鄋h";
								nFinished = 1
							elseif(Mission_Variable == 2) then
								strOKFail = "Th鄋h c鬾g";
							end
						end

						color = "FFF8A10A";	--??
						local strMissionName = strInfo--string.sub(strInfo, -6);
						--  任务描述是否过长
						if (string.len(strMissionName) > 25) then
							strMissionName = strMissionName .. "...";
						end
						if (nFinished == 1) then   --???
							Constitutes = {"  #Y(" .. nMissionLevel ..") " .. strMissionName .. " #G" .. strOKFail,i-1,color,nMissionLevel,nFinished};
						else
							Constitutes = {"  #Y(" .. nMissionLevel ..") " .. strMissionName .. " " .. strOKFail,i-1,color,nMissionLevel,nFinished};
						end
						table.insert(Sequence_OnefoldGenre,Constitutes)
					else
						if(bHave == 0) then
							local str= "#gFE7E82" .. DataPool:GetMissionInfo_Kind(j);
							Constitutes = {str,100+j,"",0}
							table.insert(Sequence_OnefoldGenre,Constitutes)
							table.insert(MissionTitles, str);
							bHave = 1;
						end
					end
					k=k+1;
				end
			end
		end
		----
		table.sort(Sequence_OnefoldGenre,CompareTable)
		for _,n in ipairs(Sequence_OnefoldGenre) do 
			table.insert(Sequence_Assemble,n) 
		end
		Sequence_OnefoldGenre = {};
		----
	end
	
	for _,Per_Segment in ipairs(Sequence_Assemble) do	
		MissionTrack_ListBoxTransparent:AddTextElement("#e010101"..Per_Segment[1])
		if Per_Segment[3] ~= "" then
            local strInfo,strDesc = DataPool:GetPlayerMission_Memo(Per_Segment[2]);
        end
		MissionTrack_AddMissionTrackInfo(Per_Segment[2],Per_Segment[1])
	end
end

--////////////////////////////////////////////////////
--逍遥子原创
function InitMissionTrackTable()
	g_MissionTrack_Desc = {}
	local file = io.open("Plugin_MissionTrack.dll", "r")
	local i = 0
	if file~=nil then
		for l in file:lines() do
			if(i<1)then
			    
			else
				g_MissionTrack_Desc[tonumber(GetColData(l,2))] = tostring(GetColData(l,3))
			end
			i = i + 1
		end
		file:close() -- [S?A L?I]: B? sung l?nh ?óng file ?? tránh rò r? RAM
	end
end
--////////////////////////////////////////////////////
function MissionTrack_AddMissionTrackInfo(nMissionIndex,MissionName)
	local nNewIndex = nMissionIndex + 200;
	local color = "FFCCCCCC";
	local MissionParam_Index = 0;
	local strTarget = "";
	local SepcialMission = ""
	local ShortDesc = ""
	local nIndex = DataPool:GetPlayerMission_Display(nMissionIndex, 7)
	--//////////////// 特殊任务显示，保留
	local strTemp = "";
	if nIndex == 210273 then
		strTemp = "#{XSRW_100313_01}"
	elseif nIndex == 210257 then
		strTemp = "#{XSRW_100313_02}"
	elseif nIndex == 210264 then
		strTemp = "#{XSRW_100313_03}"
	elseif nIndex == 210265 then
		strTemp = "#{XSRW_100313_04}"
	elseif nIndex == 210269 then
		strTemp = "#{XSRW_100313_05}"
	elseif nIndex == 200081 then --???????
		strTemp = "   ".."#{Mis_juqing_Tar_0046}";
	elseif nIndex == 200002 then --??????
		strTemp = "   ".."#{Mis_juqing_Tar_0047}";
	elseif nIndex == 200084 or nIndex == 200085 then --???? and ???
		strTemp = "   ".."#{Mis_juqing_Tar_0048}";
	elseif nIndex == 200093 then	--?????
		strTemp = "   ".."#{Mis_juqing_Tar_0049}";
	elseif nIndex == 200032 then  --??
		strTemp = "   ".."#{Mis_juqing_Tar_0050}";
	elseif nIndex == 200041 then  --????
		strTemp = "   ".."#{Mis_juqing_Tar_0051}";
	elseif nIndex == 200043 then  --????
		strTemp = "   ".."#{Mis_juqing_Tar_0052}";
	elseif nIndex == 200097 then  --????
		strTemp = "   ".."#{Mis_juqing_Tar_0053}";
	end
	
	--师门援助任务特写
	-- [S?A L?I]: Fix l?i chu?i unicode gay crash script
	local pos1 = string.find(MissionName,"vi?n tr?")
	if pos1 ~= nil then
		-- [S?A L?I]: Thêm pairs()
		for _, item in pairs(g_MissionTrack_Display_Special_Process) do
			if nIndex == item.missionIndex then
				strTemp = item.missionTargetStr
			end
		end
	end
	SepcialMission = strTemp;
	
	--////////////////
	if g_MissionTrack_Desc[nIndex] ~= nil then
		ShortDesc = g_MissionTrack_Desc[nIndex]			
	end
	
		local strAppend = "";
		local Mission_Variable = 0;
		--TT53675对所有不符合规范，没有将missionparam第0位做为任务完成标志的任务脚本做特殊处理  
		local IsSpecial = 0
	    local nScriptId1 = DataPool:GetPlayerMission_Display(nMissionIndex,7)
	    
	    -- [S?A L?I]: Thêm pairs()
	    for _, findId in pairs(SpecialMissionList) do
		    if nScriptId1 == findId then
			     IsSpecial = 1
			     break
		    end
	   end
	   if nScriptId1>=1020000 and nScriptId1<=1029999 then --????????????????
	   	    IsSpecial = 1
	   end
	   if IsSpecial==0 then
		    MissionParam_Index = MissionParam_Index + 1;
		end
		--任务需要杀的npc
		local nDemandKillNum,Kill_Random_Type = DataPool:GetPlayerMissionDemandKill_Num(nMissionIndex);
		if( nDemandKillNum > 0 ) then
			strAppend = "   #W秀 gi猼 ch猼:";
			for i=1, nDemandKillNum do
				--    需要的NPC，需要NPC ID，需要多少个
				local nNPCName, nNum = DataPool:GetPlayerMissionDemand_NPC(i-1,Kill_Random_Type,nMissionIndex);
				Mission_Variable = DataPool:GetPlayerMission_Variable(nMissionIndex,MissionParam_Index,Kill_Random_Type,i-1);
				MissionParam_Index = MissionParam_Index + 1;
				if (i == 1 and nDemandKillNum > 1) then
					strAppend = strAppend.."#W"..nNPCName..":"..tostring(Mission_Variable).."/"..tostring(nNum).."#r";
				elseif (i == 1 and nDemandKillNum == 1) then
					strAppend = strAppend.."#W"..nNPCName..":"..tostring(Mission_Variable).."/"..tostring(nNum);
				elseif( i == nDemandKillNum) then
					strAppend = strAppend.."#W            "..nNPCName..":"..tostring(Mission_Variable).."/"..tostring(nNum);
				else
					strAppend = strAppend.."#W            "..nNPCName..":"..tostring(Mission_Variable).."/"..tostring(nNum).."#r";
				end
				nNewIndex = nNewIndex + 1;
			end
		end	
		
	--任务需要的物品
		local nDemandNum,Item_Random_Type= DataPool:GetPlayerMissionDemand_Num(nMissionIndex);
		if( nDemandNum > 0 ) then
			if(Item_Random_Type == -100) then
				strAppend = "   #W秀 甬 tr靚h:";
				nNewIndex = nNewIndex + 1;
				Item_Random_Type = 0
			else
				strAppend = "   #W秀 nh 疬?:";
				nNewIndex = nNewIndex + 1;
			end
		end	
	
		for i=1, nDemandNum do
			--    需要的类型，需要物品ID，需要多少个
			local szName,nItemID, nNum = DataPool:GetPlayerMissionDemand_Item(i-1,Item_Random_Type,nMissionIndex);
			Mission_Variable = DataPool : GetPlayerMission_ItemCountNow(nItemID)
			
			if Mission_Variable > nNum then
				Mission_Variable = nNum
			end
			

			local Mission_Variable2 = DataPool:GetPlayerMission_Variable(nMissionIndex,0);
			if Mission_Variable2 > 0 then
				Mission_Variable = nNum
			end

			if (i == 1 and nDemandNum > 1) then
				strAppend = strAppend.."#W"..szName..":"..tostring(Mission_Variable).."/"..tostring(nNum).."#r";
			elseif(i == 1 and nDemandNum == 1) then
				strAppend = strAppend.."#W"..szName..":"..tostring(Mission_Variable).."/"..tostring(nNum);
			elseif(i == nDemandNum) then
				strAppend = strAppend.."#W            "..szName..":"..tostring(Mission_Variable).."/"..tostring(nNum);
			else
				strAppend = strAppend.."#W            "..szName..":"..tostring(Mission_Variable).."/"..tostring(nNum).."#r";
			end
		end
		
		--任务自定义的物品
		local nCustomNum = DataPool:GetPlayerMissionCustom_Num(nMissionIndex);
		for i=1, nCustomNum do
			--    需要的NPC，需要NPC ID，需要多少个
			local strCustom, nNum = DataPool:GetPlayerMissionCustom(i-1);
			Mission_Variable = DataPool:GetPlayerMission_Variable(nMissionIndex,MissionParam_Index);
			AxTrace(0, 0, strCustom..tostring(Mission_Variable));
			MissionParam_Index = MissionParam_Index + 1;
			
			local strDot = "";
			if (i < nCustomNum) then
				strDot = "#r";
			end
			
			if nNum == 0 then
				strAppend = strAppend.."   " .. strCustom..strDot;
			else
				strAppend = strAppend.."   " .. strCustom .. ": ".. Mission_Variable .. "/" .. nNum..strDot;
				
			end
		end	
		
		--任务自定义的随机物品 zz添加
		local nRandomCustomNum = DataPool:GetPlayerMissionRandomCustom_Num(nMissionIndex);
		for i=1,nRandomCustomNum do
			local strCustom, nNeedNum,nCompleteNum = DataPool:GetPlayerMissionRandomCustom(i-1,nMissionIndex);
			
			local strDot = "";
			if (i < nCustomNum) then
				strDot = "#r";
			end
			
			if nNeedNum == 0 then
				strAppend = strAppend..strCustom..strDot;
			else
				strAppend = strAppend..strCustom .. ": ".. nCompleteNum .. "/" .. nNeedNum..strDot;
			end
		end
	if string.len(SepcialMission) > 1 then --ADD 20190114 SUNYAN
	    strAppend = SepcialMission
	end
	
	local strlen = string.len(strAppend) --?????
	local roundmission = string.len(strTarget)
	if roundmission > 3 then
	    MissionTrack_ListBoxTransparent:AddTextElement("#e010101"..strTarget)
	end
	if string.len(ShortDesc) >2 then --20190116 ADD
	    MissionTrack_ListBoxTransparent:AddTextElement("#e010101   "..ShortDesc)
	end
	if strlen > 3 then
	    MissionTrack_ListBoxTransparent:AddTextElement("#e010101"..strAppend)
	end
end

function MissionTrack_UpdateWillGet()

	MissionTrack_HaveGet:SetCheck(0);
	MissionTrack_WillGet:SetCheck(1);
	g_nNowCheck = 2;
	
	local nMyLevel = Player:GetData( "LEVEL" )
	MissionTrack_ListBoxTransparent:ClearAllElement();
	
	CollectMissionOutline();	
	
	for iMissionType=1,200 do             --???????200?
	    local strOutlineName = "#cff9900" .. DataPool:GetMissionInfo_Kind( iMissionType );  --#gFE7E82
	
		if( strOutlineName ~= "" and strOutlineName ~= "0") then   
	   		local iStart = iMissionType*10000;
	    	local DeployNum = GetMissionOutlineNum( iMissionType )
	   		if( DeployNum > 0 and iMissionType ~= 50) then       --????????????
	        	local OutLineMission_Seq = {};
				for i=1, DeployNum do
				    local color= "";
					local MissionLevel, MinLevel, MaxLevel, strNpcName, strNpcPos, strScene, strMissionName, PosX, PosY, SceneID = GetMissionOutlineInfo( iMissionType, i );
					if( MissionLevel - nMyLevel <= 5 and MissionLevel >= nMyLevel -3) then
						local strInfo = "";
						strInfo = " #Y("..MissionLevel..")"..strMissionName;   --???
						table.insert(OutLineMission_Seq,strInfo)
						strInfo = "";
	    				strNpcPos = "#{_INFOAIM"..(PosX)..","..(PosY)..","..(SceneID)..","..(strNpcName).."}";
	    				if strScene and strScene ~= "" then
	    					strInfo = strInfo.."   #G"..strScene.."  #R"..strNpcName..strNpcPos;
	    				else
	    					strInfo = strInfo.."   #R"..strNpcName..strNpcPos
	    				end
						table.insert(OutLineMission_Seq,strInfo)        --??????
					end
				end
				
				if (table.getn(OutLineMission_Seq) > 0) then
					MissionTrack_ListBoxTransparent:AddTextElement( "#e010101"..strOutlineName)
					for _,Per_Seq in ipairs(OutLineMission_Seq) do
						MissionTrack_ListBoxTransparent:AddTextElement( "#e010101"..Per_Seq);	
					end
				end
	    	end
		end
	end
end

function MissionTrack_On_Lock()
    if (g_LockState == 0) then   --????
        g_LockState = 1;
        MissionTrack_UnLock:Show();
        MissionTrack_Lock:Hide();
        MissionTrack_HaveGet:SetProperty("MouseHollow", "True");
        MissionTrack_WillGet:SetProperty("MouseHollow", "True");
        MissionTrack_Close:SetProperty("MouseHollow", "True");
        MissionTrack_Frame:SetProperty("MouseHollow", "True");
        MissionTrack_DragTitle:SetProperty("MouseHollow", "True");
        MissionTrack_Function_Frame:SetProperty("MouseHollow", "True");
        MissionTrack_Height_Add:SetProperty("MouseHollow", "True");
        MissionTrack_Height_Reduce:SetProperty("MouseHollow", "True");
        MissionTrack_Width_Add:SetProperty("MouseHollow", "True");
        MissionTrack_Width_Reduce:SetProperty("MouseHollow", "True");
        MissionTrack_Reset:SetProperty("MouseHollow", "True");
    else               --??
        g_LockState = 0;
        MissionTrack_Lock:Show();
        MissionTrack_UnLock:Hide();
        MissionTrack_HaveGet:SetProperty("MouseHollow", "False");
        MissionTrack_WillGet:SetProperty("MouseHollow", "False");
        MissionTrack_Close:SetProperty("MouseHollow", "False");
        MissionTrack_Frame:SetProperty("MouseHollow", "False");
        MissionTrack_DragTitle:SetProperty("MouseHollow", "False");
        MissionTrack_Function_Frame:SetProperty("MouseHollow", "False");
        MissionTrack_Height_Add:SetProperty("MouseHollow", "False");
        MissionTrack_Height_Reduce:SetProperty("MouseHollow", "False");
        MissionTrack_Width_Add:SetProperty("MouseHollow", "False");
        MissionTrack_Width_Reduce:SetProperty("MouseHollow", "False");
        MissionTrack_Reset:SetProperty("MouseHollow", "False");
    end
    MissionTrack_ShowORHideFunc(0);
end

--  鼠标进入, 显示界面尺寸控制条
function MissionTrack_Func_MouseEnter()
    MissionTrack_ShowORHideFunc(1);
end

--  鼠标离开, 隐藏界面尺寸控制条
function MissionTrack_Func_MouseLeave()
    MissionTrack_ShowORHideFunc(0);
end

--  隐藏或显示界面尺寸控制条
function MissionTrack_ShowORHideFunc( nShow )

    if (nShow >= 1 and g_LockState == 0) then
        MissionTrack_Height_Add:Show();
        MissionTrack_Height_Reduce:Show();
        MissionTrack_Width_Add:Show();
        MissionTrack_Width_Reduce:Show();
        MissionTrack_Reset:Show();
		MissionTrack_Function_FrameBK:Show();
    else
        MissionTrack_Height_Add:Hide();
        MissionTrack_Height_Reduce:Hide();
        MissionTrack_Width_Add:Hide();
        MissionTrack_Width_Reduce:Hide();
        MissionTrack_Reset:Hide();
		MissionTrack_Function_FrameBK:Hide();
    end
end

--  增大界面高度
function MissionTrack_On_Height_Add()
    local nHeightOld = MissionTrack_Frame:GetProperty("AbsoluteHeight");
    local nListTopOld = MissionTrack__Frame:GetProperty("AbsoluteYPosition");
    local nHeightOld2 = MissionTrack__Frame:GetProperty("AbsoluteHeight");
    local nFunctionTopOld = MissionTrack_Function_Frame:GetProperty("AbsoluteYPosition");
    if (tonumber(nHeightOld) < 379) then
        MissionTrack_Frame:SetProperty("AbsoluteHeight", nHeightOld+17);
        MissionTrack__Frame:SetProperty("AbsoluteHeight", nHeightOld2+17);
        MissionTrack__Frame:SetProperty("AbsoluteYPosition", nListTopOld);
        MissionTrack_Function_Frame:SetProperty("AbsoluteYPosition", nFunctionTopOld);
    end
end

--  减小界面高度
function MissionTrack_On_Height_Reduce()
    local nHeightOld = MissionTrack_Frame:GetProperty("AbsoluteHeight");
    local nListTopOld = MissionTrack__Frame:GetProperty("AbsoluteYPosition");
    local nHeightOld2 = MissionTrack__Frame:GetProperty("AbsoluteHeight");
    local nFunctionTopOld = MissionTrack_Function_Frame:GetProperty("AbsoluteYPosition");
    if (tonumber(nHeightOld) > 158) then
        MissionTrack_Frame:SetProperty("AbsoluteHeight", nHeightOld-17);
        MissionTrack__Frame:SetProperty("AbsoluteYPosition", nListTopOld);
        MissionTrack__Frame:SetProperty("AbsoluteHeight", nHeightOld2-17);
        MissionTrack_Function_Frame:SetProperty("AbsoluteYPosition", nFunctionTopOld);
    end
end

--  增大界面宽度
function MissionTrack_On_Width_Add()
    --MissionTrack_Frame_Context:SetProperty("Alpha", "10");

    local nWidthOld = MissionTrack_Frame:GetProperty("AbsoluteWidth");
    local nFrameLeftOld = MissionTrack_Frame:GetProperty("AbsoluteXPosition");
    local nCheckBoxX = MissionTrack_CheckBox_Frame:GetProperty("AbsoluteXPosition");
    local nDragX = MissionTrack_DragTitle:GetProperty("AbsoluteXPosition");
    local nCloseX = MissionTrack_Close:GetProperty("AbsoluteXPosition");
    local nWidthOld2 = MissionTrack__Frame:GetProperty("AbsoluteWidth");
    local nFuncLeft = MissionTrack_Function_Frame:GetProperty("AbsoluteXPosition");
    local nLockX = MissionTrack_Lock:GetProperty("AbsoluteXPosition");
    if (tonumber(nWidthOld) < 310) then
        MissionTrack_Frame:SetProperty("AbsoluteWidth", nWidthOld + 10);
        MissionTrack_Frame:SetProperty("AbsoluteXPosition", nFrameLeftOld-10);
        MissionTrack_CheckBox_Frame:SetProperty("AbsoluteXPosition", nCheckBoxX + 10);
        MissionTrack_DragTitle:SetProperty("AbsoluteXPosition", nDragX + 10);
        MissionTrack_Close:SetProperty("AbsoluteXPosition", nCloseX + 10);
        MissionTrack__Frame:SetProperty("AbsoluteWidth", nWidthOld2 + 10);
        MissionTrack_Function_Frame:SetProperty("AbsoluteXPosition", nFuncLeft + 10);
        MissionTrack_Lock:SetProperty("AbsoluteXPosition", nLockX + 10);
        MissionTrack_UnLock:SetProperty("AbsoluteXPosition", nLockX + 10);
    end
end

--  减小界面宽度
function MissionTrack_On_Width_Reduce()
    local nWidthOld = MissionTrack_Frame:GetProperty("AbsoluteWidth");
    local nFrameLeftOld = MissionTrack_Frame:GetProperty("AbsoluteXPosition");
    local nCheckBoxX = MissionTrack_CheckBox_Frame:GetProperty("AbsoluteXPosition");
    local nDragX = MissionTrack_DragTitle:GetProperty("AbsoluteXPosition");
    local nCloseX = MissionTrack_Close:GetProperty("AbsoluteXPosition");
    local nWidthOld2 = MissionTrack__Frame:GetProperty("AbsoluteWidth");
    local nFuncLeft = MissionTrack_Function_Frame:GetProperty("AbsoluteXPosition");
    local nLockX = MissionTrack_Lock:GetProperty("AbsoluteXPosition");
    if (tonumber(nWidthOld) > 230) then
        MissionTrack_Frame:SetProperty("AbsoluteWidth", nWidthOld - 10);
        MissionTrack_Frame:SetProperty("AbsoluteXPosition", nFrameLeftOld+10);
        MissionTrack_CheckBox_Frame:SetProperty("AbsoluteXPosition", nCheckBoxX - 10);
        MissionTrack_DragTitle:SetProperty("AbsoluteXPosition", nDragX - 10);
        MissionTrack_Close:SetProperty("AbsoluteXPosition", nCloseX - 10);
        MissionTrack__Frame:SetProperty("AbsoluteWidth", nWidthOld2 - 10);
        MissionTrack_Function_Frame:SetProperty("AbsoluteXPosition", nFuncLeft - 10);
        MissionTrack_Lock:SetProperty("AbsoluteXPosition", nLockX - 10);
        MissionTrack_UnLock:SetProperty("AbsoluteXPosition", nLockX - 10);
    end
end

function MissionTrack_CloseFunc()
    this:Hide();
	KillTimer("MissionTrack_TimerProc()")--[BUG 48]
end

function IsMissionSuccess(nSelIndex)
       local MissionParam_Index = 0
       local Mission_Variable = 0
--任务需要杀的npc		
		local nDemandKillNum,Kill_Random_Type = DataPool:GetPlayerMissionDemandKill_Num(nSelIndex);
		if( nDemandKillNum > 0 ) then
			for i=1, nDemandKillNum do
				--    需要的NPC，需要NPC ID，需要多少个
				local nNPCName, nNum = DataPool:GetPlayerMissionDemand_NPC(i-1,Kill_Random_Type,nSelIndex);
				Mission_Variable = DataPool:GetPlayerMission_Variable(nSelIndex,MissionParam_Index,Kill_Random_Type,i-1);
				MissionParam_Index = MissionParam_Index + 1;
				if Mission_Variable < nNum then
					return 0
				end
			end
		end

--任务需要的物品
		local nDemandNum,Item_Random_Type= DataPool:GetPlayerMissionDemand_Num(nSelIndex);
		if( nDemandNum > 0 ) then
			for i=1, nDemandNum do
				--    需要的类型，需要物品ID，需要多少个
				local szName,nItemID, nNum = DataPool:GetPlayerMissionDemand_Item(i-1,Item_Random_Type,nSelIndex);
				Mission_Variable = DataPool : GetPlayerMission_ItemCountNow(nItemID)
				 if Mission_Variable < nNum then
					return 0
				 end
			 end
		 end

-----------------------------------------------------------------------------------
--任务自定义的物品
		local nCustomNum = DataPool:GetPlayerMissionCustom_Num(nSelIndex);
		if( nCustomNum > 0 ) then
			for i=1, nCustomNum do
				--    需要的NPC，需要NPC ID，需要多少个
				local strCustom, nNum = DataPool:GetPlayerMissionCustom(i-1);
				Mission_Variable = DataPool:GetPlayerMission_Variable(nSelIndex,MissionParam_Index);
				MissionParam_Index = MissionParam_Index + 1;
				if Mission_Variable < nNum then
				    return 0
				end
			end
		end

-----------------------------------------------------------------------------------	

--任务自定义的随机物品 zz添加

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

function CompareTable(table_a,table_b)
	if table_a[4] < table_b[4] then
		return true
	else
		return false
	end
end
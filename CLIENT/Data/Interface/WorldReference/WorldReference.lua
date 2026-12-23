
local g_WorldReference_Frame_UnifiedXPosition;
local g_WorldReference_Frame_UnifiedYPosition;

function WorldReference_PreLoad()
    --AxTrace( 0, 0, "WorldReference_PreLoad" )
    this:RegisterEvent("OPEN_WORLDREFERENCE")
    this:RegisterEvent("OPEN_WORLDREFERENCE_TIME")
    this:RegisterEvent("OPEN_PKDESC")
    this:RegisterEvent("WR_SHOWBOSSINFO")
    this:RegisterEvent("OPEN_MONSTER_TABLE")
    
    this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function WorldReference_OnLoad()

g_WorldReference_Frame_UnifiedXPosition	= WorldReference_Frame:GetProperty("UnifiedXPosition");
g_WorldReference_Frame_UnifiedYPosition	= WorldReference_Frame:GetProperty("UnifiedYPosition");

end

function WorldReference_OpenPKDesc()
    WorldReferenceGreeting_Desc:ClearAllElement()
    --WorldReference_PageHeader:SetText("#{INTERFACE_XML_39}")
    WorldReference_PageHeader:SetText("V« PK")
    WorldReferenceGreeting_Desc:AddTextElement( "#{PK_HELP_001}")
    this:Show();
end

--=========================================================
-- sñ ki®n xØ lý
--=========================================================
function WorldReference_OnEvent(event)
    WorldReference_PageHeader:SetText("#{INTERFACE_XML_39}")

	if(event == "OPEN_WORLDREFERENCE") then
      WorldReference_DispatchMainPage()
	end

	if(event == "OPEN_WORLDREFERENCE_TIME") then
	  local Date = tostring( arg0 )
	  AxTrace( 0, 0, Date )
	  WorldReference_DispatchServerTime( Date )
	end

	if(event == "OPEN_PKDESC") then
        WorldReference_OpenPKDesc()
	end

	if(event == "WR_SHOWBOSSINFO") then
        WorldReference_OpenBossInfo( arg0 )
	end

	if(event == "OPEN_MONSTER_TABLE") then
     WorldReferenceGreeting_Desc:ClearAllElement()
     WorldReference_DispatchMonsterTable()
     this:Show();
	end
	
	if( event == "ADJEST_UI_POS" ) then
		WorldReference_ResetPos()
	end

	if( event == "VIEW_RESOLUTION_CHANGED" ) then
		WorldReference_ResetPos()
	end

end

--=========================================================
-- ðóng cØa tß½ng Ñng
--=========================================================
function WorldReference_Close()
end

--=========================================================
-- bi¬u hi®n nhi®m vø li®t bi¬u
--=========================================================
function WorldReference_EventListUpdate()
end

--=========================================================
-- bi¬u hi®n nhi®m vø tin tÑc
--=========================================================
function WorldReference_WorldReferenceInfoUpdate()
end

--=========================================================
--Continuenhi®m vø ð¯i thoÕi khuông
--=========================================================
function WorldReference_MissionContinueUpdate(bDone)
end

--=========================================================
--thu thß·ng cho v§t ph¦m ð¯i thoÕi khuông
--=========================================================
function WorldReference_MissionRewardUpdate()
end

--=========================================================
--bi¬u hi®n trang ð¥u
--=========================================================
function WorldReference_DispatchMainPage()

	WorldReferenceGreeting_Desc:ClearAllElement();
	WRCollectVisiableContex( 0 )

	local NumVisiable = tonumber( WRGetVisiableContexCount() )

	WorldReferenceGreeting_Desc:AddTextElement( "??Nh¾ rõ m²i ðªn mµt cái Tân c¤p b§c li«n Tá Khai Ngã ðªn xem, ta s¨ nói cho các hÕ r¤t nhi«u giang h° giæa chuy®n tình.")

	for i=0, NumVisiable-1 do
	    local VisiableID = WRGetVisiableContexID( i )
	    if( -1 ~= VisiableID ) then
	        --local strContex = WRGetVisiableContex( 0, VisiableID )
	        local strContex = WRGetTitle( 0, VisiableID )
	        local strTemp = strContex.."&0,"..(VisiableID+1).."$0"
	        WorldReferenceGreeting_Desc:AddOptionElement( strTemp );
	    end

	end

--	WorldReference_Frame_Debug: SetText("Giang H° Chï Nam")

	this:Show();
end

function WorldReference_DispatchTable( TableID )
    WorldReferenceGreeting_Desc:ClearAllElement();

	WRCollectVisiableContex( TableID )   --?????
	local NumVisiable = tonumber( WRGetVisiableContexCount() )
	if(NumVisiable>0 and TableID == 1)then
		local strTemp = "Xem nhi®m vø có th¬ làm".."&"..TableID..","..(-1).."$0"
	        WorldReferenceGreeting_Desc:AddOptionElement( strTemp );
	end
	for i=0, NumVisiable-1 do
	    local VisiableID = WRGetVisiableContexID( i )
	    if( -1 ~= VisiableID ) then
	        local strTitle = WRGetTitle( TableID, VisiableID )
	        AxTrace( 0, 0, "strTitle="..strTitle )

	        local strTemp = strTitle.."&"..TableID..","..(VisiableID).."$0"
	        WorldReferenceGreeting_Desc:AddOptionElement( strTemp );
	    end

	end

    local strBack = "Quay ð¥u trang".."&0,0".."$0"
	WorldReferenceGreeting_Desc:AddOptionElement( strBack );
end

--=========================================================
--bi¬u hi®n nhi®m vø trang
--=========================================================
function WorldReference_DispatchMissionTable()
    WorldReference_DispatchTable( 1 )
end

--=========================================================
--bi¬u hi®n quái v§t trang
--=========================================================
function WorldReference_DispatchMonsterTable()
    WorldReference_DispatchTable( 2 )
end

--=========================================================
--bi¬u hi®n"m£t khác"trang
--=========================================================
function WorldReference_DispatchOtherTable()
    WorldReference_DispatchTable( 5 )
end

--=========================================================
--bi¬u hi®n BOSStrang ð¥u
--=========================================================
function WorldReference_DispatchBossTable()

	WorldReferenceGreeting_Desc:ClearAllElement();

	local menuLevel = -1
	local parentId = -1

	WRCollectVisiableContex( 3 )
	local NumVisiable = tonumber( WRGetVisiableContexCount() )

	for i=0, NumVisiable-1 do
		local VisiableID = WRGetVisiableContexID( i )
		if -1 ~= VisiableID then
			menuLevel,parentId = WRBOSSTblGetContexInfo( VisiableID )
			if -1 == parentId then
				local strTitle = WRGetTitle( 3, VisiableID )
				local strTemp = strTitle.."&"..(3)..","..VisiableID.."$0"
				WorldReferenceGreeting_Desc:AddOptionElement( strTemp )
			end
		end
	end

	local strBack = "Quay ð¥u trang".."&0,0".."$0"
	WorldReferenceGreeting_Desc:AddOptionElement( strBack )

end

--phân công trß¾ng hào an toàn  tØ hÕng hàm s¯
function WorldReference_DispatchContexAccount(TableID, ContexID)
  	WorldReferenceGreeting_Desc:ClearAllElement()
  	if( ContexID < 0) then
  		WRCollectVisiableContexEx( TableID, -ContexID, 0 )		--???
  	else
  		WRCollectVisiableContexEx( TableID, ContexID, 1 )   --???????
  	end
		local NumVisiable = tonumber( WRGetVisiableContexCount() )
		local VisiableID =-1;
		for i=0, NumVisiable-1 do
	     VisiableID = WRGetVisiableContexID( i )
	     if( -1 ~= VisiableID ) then
        local strTitle = WRGetVisiableContex( TableID, VisiableID )
        --AxTrace( 0, 0, "strTitle="..strTitle )
        if WRGetContexType( TableID, VisiableID ) == 3 then
        	WorldReferenceGreeting_Desc:AddTextElement( strTitle );
        else
          local strTemp = strTitle.."&"..TableID..","..(VisiableID).."$0"
        	WorldReferenceGreeting_Desc:AddOptionElement( strTemp );
        end
	    end
		end
		local strBack;
		--VisiableID = WRGetVisiableContexID( 0 )
    if VisiableID ~= -1  and WRGetContexType( TableID, VisiableID ) > 1 then
    	strBack = "Trên mµt".."&"..TableID..","..(-VisiableID).."$0"
    else
    	strBack = "Trang ð¥u".."&0,0".."$0"
    end
		WorldReferenceGreeting_Desc:AddOptionElement( strBack );
end

--=========================================================
--xØ lý ði¬m ðánh BOSSbi¬u trung m² hÕng nh¤t chuy®n ki®n. . . .
--=========================================================
function WorldReference_BOSSOptionClicked( Data2 )

	WorldReferenceGreeting_Desc:ClearAllElement()

	local menuLevel = -1
	local parentId = -1

	--nªu ði¬m chính là phän h°i thßþng c¤p thái ð½n ch÷n hÕng. . . . T¡c tß½ng ðß½ng v¾i ði¬m ðánh -Date2 thái ð½n. . . .
	if Data2 < 0 then
		Data2 = -Data2
	end

	--thu hoÕch s· ch÷n ði«u møc tin tÑc. . . .
	menuLevel,parentId = WRBOSSTblGetContexInfo( Data2 )

	--nªu ch÷n không phäi thái ð½n mà là vån tñ miêu tä hÕng t¡c bi¬u hi®n nµi dung. . . .
	if menuLevel == -1 then

		--gia nh§p nµi dung vån tñ. . . .
    local strContex = WRGetVisiableContex( 3, Data2 )
    WorldReferenceGreeting_Desc:AddTextElement( strContex )

	else --??????????????Title....

		--thu th§p phù hÕng IDVi Data2 khä hÕng møc. . . .
		WRBOSSTblCollectVisiableContex( Data2 )

		--gia nh§p hÕng møc ðªn m£t biên trung. . . .
		local NumVisiable = WRGetVisiableContexCount()
		for i=0, NumVisiable-1 do
	    local VisiableID = WRGetVisiableContexID( i )
	    if -1 ~= VisiableID then
				local strTitle = WRGetTitle( 3, VisiableID )
				local strTemp = strTitle.."&"..(3)..","..VisiableID.."$0"
				WorldReferenceGreeting_Desc:AddOptionElement( strTemp )
	    end
		end

	end

	--gia nh§p phän h°i thßþng t¥ng ch÷n hÕng. . . .
	local strBack
	if -1 == parentId then
			strBack = "Trên mµt".."&0,"..(3).."$0"
	else
		strBack = "Trên mµt".."&3,"..-parentId.."$0"
	end
	WorldReferenceGreeting_Desc:AddOptionElement( strBack )

end

--=========================================================
--bi¬u hi®n th¶i gian
--=========================================================
function WorldReference_DispatchServerTime( strDate )
    WorldReferenceGreeting_Desc:ClearAllElement()

    WorldReferenceGreeting_Desc:AddTextElement( strDate )

    local strBack = "Trang ð¥u".."&0,"..(0).."$0"
	WorldReferenceGreeting_Desc:AddOptionElement( strBack );
end

function WorldReference_DispatchContex( TableID, ContexIndex )
    if( TableID == 1 and ContexIndex == -1) then   --????
            	--Tá Khai khä tiªp nh§n chÑc vø vø li®t bi¬u
		ToggleMissionOutLine();
		return
    end
    WorldReferenceGreeting_Desc:ClearAllElement()
    local strContex = WRGetVisiableContex( TableID, ContexIndex )
    WorldReferenceGreeting_Desc:AddTextElement( strContex )

    local strBack = "Trên mµt".."&0,"..TableID.."$0"
	WorldReferenceGreeting_Desc:AddOptionElement( strBack );

end

--=========================================================
-- lña ch÷n mµt cái nhi®m vø
--=========================================================
function WorldReferenceOption_Clicked()

	--vån tñ cách thÑc là
	--QuestGreeting_option_03&211207,0
	pos1,pos2 = string.find(arg0,"#");
	pos3,pos4 = string.find(arg0,",");

	local strOptionID = -1;
	local strOptionExtra1 = string.sub(arg0, pos2+1,pos3-1 );
	local strOptionExtra2 = string.sub(arg0, pos4+1);

    local Data1 = tonumber( strOptionExtra1 )      --Data1?????
    local Data2 = tonumber( strOptionExtra2 )      --Data2??????index


    if( Data1 == 0 ) then       --??
        if( Data2 == 0 ) then   --??
            WorldReference_DispatchMainPage()
        end

        if( Data2 == 1 ) then   --???
            WorldReference_DispatchMissionTable()
        end

        if( Data2 == 2 ) then   --??
            WorldReference_DispatchMonsterTable()
        end
        if( Data2 == 3 ) then   --BOSS
            WorldReference_DispatchBossTable()
        end

        if( Data2 == 4 ) then   --??
            WRAskTime()
        end

        if( Data2 == 5 ) then   --???
            WorldReference_DispatchOtherTable()
        end
        
        if (Data2 == 6) then	--????
   				PushEvent("OPEN_AGREEMENT_SECOND_UI", 0, 0, 0)
   				this:Hide();
   				return;
  	 		end
    		
	   		if (Data2 == 7) then	--????
   				PushEvent("OPEN_AGREEMENT_SECOND_UI", 1, 0, 0)
   				this:Hide();
  	 			return;
	   		end

        if( Data2 > 8 ) then
            WorldReference_DispatchContex( Data1, Data2 - 1 )
        end

    elseif( Data1 == 3 ) then	--BOSS?????????????????....
    	WorldReference_BOSSOptionClicked(Data2);
    elseif( Data1 == 8 ) then	--????????
    	WorldReference_DispatchContexAccount(Data1, Data2);
    else
			WorldReference_DispatchContex( Data1, Data2 )   --????????
    end

end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject_WorldReference(objCaredId)
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_WorldReference(objCaredId)
end

--=========================================================
--bi¬u hi®n m² cái BOSStin tÑc. . . .
--=========================================================
function WorldReference_OpenBossInfo( BossId )

	WorldReference_BOSSOptionClicked( tonumber(BossId) )
	this:Show();

end

function WorldReference_ResetPos()
	WorldReference_Frame:SetProperty("UnifiedXPosition", g_WorldReference_Frame_UnifiedXPosition);
	WorldReference_Frame:SetProperty("UnifiedYPosition", g_WorldReference_Frame_UnifiedYPosition);

end
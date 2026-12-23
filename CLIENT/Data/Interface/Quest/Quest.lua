local QUEST_STATE_EVENTLIST 				= 1;
local QUEST_STATE_MISSON_INFO 			= 2;
local QUEST_STATE_CONTINUE_DONE 		= 3;
local QUEST_STATE_CONTINUE_NOTDONE 	= 4;
local QUEST_STATE_AFTER_CONTINUE		= 5;
local g_nQuestState = 0;
local g_nRewardItemID = 0;

local bBeingRadio = 0;
local bRadioSelect = 0;

local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;

local g_Object = -1;

local Icon_Preference = {}
local g_Quest_Frame_UnifiedXPosition;
local g_Quest_Frame_UnifiedYPosition;
function Quest_PreLoad()
	this:RegisterEvent("QUEST_EVENTLIST");
	this:RegisterEvent("QUEST_INFO");
	this:RegisterEvent("QUEST_CONTINUE_DONE");
	this:RegisterEvent("QUEST_CONTINUE_NOTDONE");
	this:RegisterEvent("QUEST_AFTER_CONTINUE");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("TOGLE_SKILLSTUDY");
	this:RegisterEvent("TOGLE_BANK");
	this:RegisterEvent("TOGLE_BIGBANK");
	this:RegisterEvent("REPLY_MISSION");
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("PLAYER_LEAVE_WORLD");
	this:RegisterEvent("OPEN_ACCOUNT_SAFE");
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("YUEKA_HELP")
	this:RegisterEvent("CCSHOP_HELP") 
	this:RegisterEvent("ZHOUHUIYUE_HELP") 
	this:RegisterEvent("QUEST_HELPINFO")
end

function Quest_OnLoad()

	Icon_Preference[1] = 3
	Icon_Preference[2] = 2
	Icon_Preference[3] = 4
	Icon_Preference[4] = 5
	Icon_Preference[5] = 6
	Icon_Preference[6] = 8
	Icon_Preference[7] = 9
	Icon_Preference[8] = 14
	Icon_Preference[9] = 12
	Icon_Preference[10] = 11
	Icon_Preference[11] = 13
	Icon_Preference[12] = 10
	Icon_Preference[13] = 1
	Icon_Preference[14] = 12
	Icon_Preference[15] = 18 
	Icon_Preference[16] = -1 
	Icon_Preference[17] = -1 
	Icon_Preference[18] = -1 
	Icon_Preference[19] = 7 
	
	g_Quest_Frame_UnifiedXPosition	= Quest_Frame:GetProperty("UnifiedXPosition");
	g_Quest_Frame_UnifiedYPosition	= Quest_Frame:GetProperty("UnifiedYPosition");

end

--=========================================================
--XØ lý sñ ki®n
--=========================================================
function Quest_OnEvent(event)
	local objCared = tonumber(arg0);
	AxTrace(0, 0, "event = ".. event);
	--L¥n ð¥u nói chuy®n v¾i NPC, nh§n ðßþc các thao tác mà NPC có th¬ kích hoÕt
	if(event == "QUEST_EVENTLIST") then
		--Quan tâm NPC
		BeginCareObject_Quest(objCared)
		Quest_Open();
		QuestGreeting_Desc:ClearAllElement();
		Quest_EventListUpdate();


	--Khi nh§n nhi®m vø, thông tin nhi®m vø hi®n ra
	elseif(event == "QUEST_INFO") then
		--Quan tâm NPC
		BeginCareObject_Quest(objCared)
		Quest_Open();
		QuestGreeting_Desc:ClearAllElement();
		Quest_QuestInfoUpdate()


	--Sau khi nh§n nhi®m vø, nói chuy®n lÕi v¾i NPC s¨ nh§n ðßþc thông tin yêu c¥u nhi®m vø, (nhi®m vø hoàn thành)
	elseif(event == "QUEST_CONTINUE_DONE") then
		QuestGreeting_Desc:ClearAllElement();
		Quest_MissionContinueUpdate(1);

	--Sau khi nh§n nhi®m vø, nói chuy®n lÕi v¾i NPC s¨ nh§n ðßþc thông tin yêu c¥u nhi®m vø, (nhi®m vø chßa hoàn thành)
	elseif(event == "QUEST_CONTINUE_NOTDONE") then
		QuestGreeting_Desc:ClearAllElement();
		Quest_MissionContinueUpdate(0);

		--Quan tâm NPC
		BeginCareObject_Quest(objCared)

	--Nh¤n 'Tiªp tøc' ð¬ m· giao di®n ch÷n ph¥n thß·ng
	elseif(event == "QUEST_AFTER_CONTINUE") then
		--Quan tâm NPC
		Quest_Open();
		QuestGreeting_Desc:ClearAllElement();
		Quest_MissionRewardUpdate();

	elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= objCared) then
			return;
		end

		--Nªu khoäng cách v¾i NPC vßþt quá gi¾i hÕn ho£c NPC b¸ xóa, tñ ðµng ðóng
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			Quest_Close();

			--Hüy quan tâm
			StopCareObject_Quest(objCared);
		end

	elseif (event == "TOGLE_SKILLSTUDY") then
		AxTrace(0,0,"M· giao di®n h÷c t§p, ðóng hµp thoÕi NPC");
		Quest_Close();

		--Hüy quan tâm
		StopCareObject_Quest(objCared);

	elseif (event == "TOGLE_BANK") then
		AxTrace(0,0,"M· giao di®n kho, ðóng hµp thoÕi NPC");
		Quest_Close();

		--Hüy quan tâm
		StopCareObject_Quest(objCared);
	elseif (event == "TOGLE_BIGBANK") then
		AxTrace(0,0,"M· giao di®n kho, ðóng hµp thoÕi NPC");
		Quest_Close();

		--Hüy quan tâm
		StopCareObject_Quest(objCared);
	elseif ( event == "REPLY_MISSION" ) then
		Quest_Close();

	--Phát hi®u Ñng âm thanh
	elseif ( event == "UI_COMMAND" ) then
		AxTrace(0,1,"tonumber(arg0)="..tonumber(arg0))
		if tonumber(arg0) == 123 then
			PlaySoundEffect();
		elseif tonumber(arg0) == 124 then
			PlayBackSound()
		elseif tonumber(arg0) == 1000 then
			Quest_Close();
		elseif tonumber(arg0) == 0147005 then
			Quest_Close();
		elseif tonumber(arg0) == 0147006 then
			Quest_Close();
		elseif tonumber(arg0) == 20090715 then
			OpenUrl();
		elseif tonumber(arg0) == 20091019 then
			OpenUrl_BBHJ();
		elseif tonumber(arg0) == 20101121 then--Tiªng chuông du dß½ng m×ng nåm m¾i - di thñc
			--PlayEffectSound();
			PlayUISound();
		elseif tonumber(arg0) == 89335901 then
			OpenUrl_ZhouNianDaKaURL();
		elseif tonumber(arg0) == 88996156 then
			OpenZBSUrl_MatchWeb()
		elseif tonumber(arg0) == 88996157 then
			OpenZBSUrl_GuessWeb()
		end

	--Chuy¬n cänh
	elseif(event == "PLAYER_LEAVE_WORLD" and this:IsVisible()) then
		Quest_Close();
		if objCared then
			StopCareObject_Quest(objCared);
		end
	elseif( event == "OPEN_ACCOUNT_SAFE") then
		Quest_Close();
	elseif (event == "ADJEST_UI_POS" ) then
		Quest_Frame_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Quest_Frame_ResetPos() 
	elseif (event == "YUEKA_HELP") then
		Quest_OpenYueKa_Help() 
	elseif (event == "CCSHOP_HELP") then
		Quest_HaoRen_Help(arg0)	 
	elseif (event == "ZHOUHUIYUE_HELP") then
		Quest_ZhouHuoYue_Help(arg0)	
	elseif (event == "QUEST_HELPINFO") then
		Quest_HelpMsg(arg0)
	end

end

--=========================================================
--Ðóng phän h°i
--=========================================================
function Quest_Close()
	--Hüy quan tâm
	StopCareObject_Quest(objCared);
end

--=========================================================
--Hi¬n th¸ danh sách nhi®m vø
--=========================================================
function Quest_EventListUpdate()
	local nLevel = Player:GetData("LEVEL")
	if nLevel <= 10 then
		Icon_Preference[1] = 3
		Icon_Preference[2] = 2
	else
		Icon_Preference[1] = 2
		Icon_Preference[2] = 3
	end

	local nEventListNum = DataPool:GetNPCEventList_Num();
	local i;
	local j =1;
	local k =1;
	local yy = 1;

	local canacceptArr ={}
	local cansubmitArr = {}
	local Sequence_OnefoldGenre = {}
	local Constitutes = {}
	local nTitleType = 0;
	for i=1, nEventListNum do
		local strType,strState,strScriptId,strExtra,strTemp = DataPool:GetNPCEventList_Item(i-1);
		AxTrace(0,0,"return single " .. strType);
		AxTrace(0,0,"return single " .. strState);
		AxTrace(0,0,"return single " .. strScriptId);
		AxTrace(0,0,"return single " .. strExtra);
		AxTrace(0,0,"return single " .. strTemp);

		AxTrace(0,0,"return ,,," .. strType..strState..strScriptId..strExtra..strTemp);
		if(strType == "text") then
			QuestGreeting_Desc:AddTextElement(strTemp);
		elseif(strType == "id") then
			if strState <= 0 or strState > 19 then
				strState = 8
			end
			if( tonumber( strScriptId ) == 808007 ) then
				if( strTemp == "TÕi hÕ mu¯n m· khóa tÕm th¶i" ) then
					nTitleType = 1
				elseif( strTemp == "TÕi hÕ mu¯n m· khóa ð½n lë" ) then
					nTitleType = 1
				elseif( strTemp == "Khóa t¤t cä" ) then
					nTitleType = 2
				elseif( strTemp == "Khóa ð½n lë" ) then
					nTitleType = 2
				elseif( strTemp == "Xác nh§n" ) then
					nTitleType = 2
				end
			end


			strTemp = strTemp .. "&"
			strTemp = strTemp .. strScriptId
			strTemp = strTemp .. ","
			strTemp = strTemp .. strExtra
			strTemp = strTemp .. "$"
			strTemp = strTemp .. strState
			Constitutes = {strTemp,Icon_Preference[strState]}
			if table.getn(Sequence_OnefoldGenre) > 0 then
				local Inserted = 0
				for yy,eachConstitute in Sequence_OnefoldGenre do
					AxTrace(5,5,"yy="..yy)
					if not CompareTable_Quest(eachConstitute,Constitutes) then
						table.insert(Sequence_OnefoldGenre,yy,Constitutes)
						Inserted = 1
						break
					end
				end
				if Inserted == 0 then
					table.insert(Sequence_OnefoldGenre,Constitutes)
				end
			else
				table.insert(Sequence_OnefoldGenre,Constitutes)
			end

		end
	end


	for i,PerOption in ipairs(Sequence_OnefoldGenre) do
		QuestGreeting_Desc:AddOptionElement(PerOption[1]);
	end
	Sequence_OnefoldGenre = {};


	g_nQuestState = QUEST_STATE_EVENTLIST;
	Quest_Frame_Debug:SetText("#gFF0FA0"..Target:GetDialogNpcName());--L¤y tên cüa NPC
	if( nTitleType == 1 ) then
		Quest_Frame_Debug:SetText("#gFF0FA0 m· khóa" );
	elseif( nTitleType == 2 ) then
		Quest_Frame_Debug:SetText("#gFF0FA0 khóa" );
	end
	AxTrace( 8,0,"title="..Target:GetDialogNpcName() );
	Quest_Button_Continue:SetText("Tiªp tøc");--Tiªp tøc
	Quest_Button_Continue:Disable();
	Quest_Button_Accept:Disable();
	Quest_Button_Accept:SetProperty( "Flash", "0" );
	Quest_Button_Refuse:SetText("TÕm bi®t");--TÕm bi®t
end

--=========================================================
--Hi¬n th¸ thông tin nhi®m vø
--=========================================================
function Quest_QuestInfoUpdate()
	local nTextNum, nBonusNum = DataPool:GetMissionInfo_Num();

	for i=1, nTextNum do
		local strInfo = DataPool:GetMissionInfo_Text(i-1);
		QuestGreeting_Desc:AddTextElement(strInfo);
	end

--Quest Greeting_Desc:Add Text Element("#YPh¥n thß·ng:#W");
	local nRadio = 1;
	local nRadio_Necessary = 1;
	local nItemID;
	local ActionID;

	for i=1, nBonusNum do
		--LoÕi ph¥n thß·ng, ID v§t ph¦m thß·ng, s¯ lßþng thß·ng
		local strType, nItemID, nNum = DataPool:GetMissionInfo_Bonus(i-1);

		if(strType == "money" and nNum > 0) then
			if(nRadio_Necessary == 1) then
				QuestGreeting_Desc:AddTextElement("#GThß·ng: #W")
				nRadio_Necessary = 0;
			end

			QuestGreeting_Desc:AddMoneyElement(nNum);
		elseif(strType == "moneyjz" and nNum > 0) then
			if(nRadio_Necessary == 1) then
				QuestGreeting_Desc:AddTextElement("#GThß·ng: #W")
				nRadio_Necessary = 0;
			end
			QuestGreeting_Desc:AddJiaoZiElement(nNum);
		elseif(strType == "item") then
			if(nRadio_Necessary == 1) then
				QuestGreeting_Desc:AddTextElement("#GThß·ng: #W")
				nRadio_Necessary = 0;
			end
--			QuestGreeting_Desc:AddItemElement(nItemID, nNum, 0);
			nItemID = LifeAbility : GetQuestUI_Reward(i-1);
--			AxTrace(1,1,"nItemID="..nItemID .." i-1=".. i-1);
			if nItemID ~= -1 then
				ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
				QuestGreeting_Desc:AddActionElement(ActionID, nNum, 0);
--				AxTrace(1,1,"ActionID ="..ActionID);
			end
		elseif(strType == "itemrand") then
			if(nRadio_Necessary == 1) then
				QuestGreeting_Desc:AddTextElement("#GThß·ng: #W")
				nRadio_Necessary = 0;
			end
			QuestGreeting_Desc:AddItemElement(-1, nNum, 0);
		elseif(strType == "itemradio") then
			if (nRadio == 1) then
				nRadio = 0;
				QuestGreeting_Desc:AddTextElement("#YHoàn thành nhi®m vø ch÷n thß·ng: #W");
			end
--			QuestGreeting_Desc:AddItemElement(nItemID, nNum, 0);
			nItemID = LifeAbility : GetQuestUI_Reward(i-1);
--			AxTrace(1,1,"nItemID="..nItemID .." i-1=".. i-1);
			if nItemID ~= -1 then
				local ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
				QuestGreeting_Desc:AddActionElement(ActionID, nNum, 0);
--				AxTrace(1,1,"ActionID ="..ActionID);
			end
		end
	end

	g_nQuestState = QUEST_STATE_MISSON_INFO
--Quest_Frame_Debug:Set Text("QUEST_STATE_MISSON_INFO");--l¤y tên NPC
	if( Target:IsPresent()) then
		--Quest_Frame_Debug:Set Text(Target:Get Dialog Npc Name());--l¤y tên NPC
	end

	Quest_Button_Continue:Disable();
	Quest_Button_Accept:SetProperty( "Flash", "1" );
	Quest_Button_Accept:Enable();
	Quest_Button_Continue:SetText("Tiªp tøc");--Tiªp tøc
	Quest_Button_Refuse:SetText("Hüy bö");--Hüy bö
end

--=========================================================
--Hµp thoÕi nhi®m vø Continue
--=========================================================
function Quest_MissionContinueUpdate(bDone)
	local nTextNum, nBonusNum = DataPool:GetMissionDemand_Num();
	local ActionID;
	for i=1, nTextNum do
		local strInfo = DataPool:GetMissionDemand_Text(i-1);
		QuestGreeting_Desc:AddTextElement(strInfo);
	end

	if( nBonusNum>1 ) then
		QuestGreeting_Desc:AddTextElement("#YC¥n: #W");
	end

	for i=1, nBonusNum do
		--LoÕi yêu c¥u, ID v§t ph¦m yêu c¥u, s¯ lßþng yêu c¥u
		local nItemID, nNum = DataPool:GetMissionDemand_Item(i-1);
--		QuestGreeting_Desc:AddItemElement(nItemID, nNum, 0);
			nItemID = LifeAbility : GetQuestUI_Demand(i-1);
--			AxTrace(1,1,"nItemID="..nItemID .." i-1=".. i-1);
			if nItemID ~= -1 then
				ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
				QuestGreeting_Desc:AddActionElement(ActionID, nNum, 0);
--				AxTrace(1,1,"ActionID ="..ActionID);
			end

	end

	if (bDone == 1) then
		g_nQuestState = QUEST_STATE_CONTINUE_DONE;
--		Quest_Frame_Debug:SetText("CONTINUE_DONE");--get npc name
		Quest_Button_Continue:Enable();
	else
		g_nQuestState = QUEST_STATE_CONTINUE_NOTDONE;
--		Quest_Frame_Debug:SetText("CONTINUE_NOTDONE");--get npc name
		Quest_Button_Continue:Disable();
	end

	if( Target:IsPresent()) then
		--Quest_Frame_Debug:Set Text(Target:Get Dialog Npc Name());--l¤y tên NPC
	end

	Quest_Button_Accept:Disable();
	Quest_Button_Accept:SetProperty( "Flash", "0" );
	Quest_Button_Refuse:SetText("Hüy bö");--Hüy bö
	Quest_Button_Continue:SetText("Tiªp tøc");--Tiªp tøc

end

--=========================================================
--Hµp thoÕi nh§n v§t ph¦m thß·ng
--=========================================================
function Quest_MissionRewardUpdate()
	g_nQuestState = QUEST_STATE_AFTER_CONTINUE;
	if( Target:IsPresent()) then
		--Quest_Frame_Debug:Set Text(Target:Get Dialog Npc Name());--l¤y tên NPC
	end
--	Quest_Frame_Debug:SetText("AFTER_CONTINUE");--get npc name

	Quest_Button_Continue:Enable();
	Quest_Button_Accept:Disable();
	Quest_Button_Accept:SetProperty( "Flash", "0" );
	Quest_Button_Refuse:SetText("Hüy");--Hüy bö
	Quest_Button_Continue:SetText("Xong");--Hoàn thành

	local nTextNum, nBonusNum = DataPool:GetMissionContinue_Num();

	for i=1, nTextNum do
		local strInfo = DataPool:GetMissionContinue_Text(i-1);
		QuestGreeting_Desc:AddTextElement(strInfo);
	end

	local nRadio = 1;
	local nRadio_Necessary = 1;
	local nItemID;
	local ActionID;

	bBeingRadio = 0;
	bRadioSelect = 0;
	for i=1, nBonusNum do
		--LoÕi ph¥n thß·ng, ID v§t ph¦m thß·ng, s¯ lßþng thß·ng
		local strType, nItemID, nNum = DataPool:GetMissionInfo_Bonus(i-1);

		if(strType == "money"  and nNum > 0) then
			if(nRadio_Necessary == 1) then
				QuestGreeting_Desc:AddTextElement("#GThß·ng: #W")
				nRadio_Necessary = 0;
			end
			QuestGreeting_Desc:AddMoneyElement(nNum);
		elseif(strType == "moneyjz" and nNum > 0) then
			if(nRadio_Necessary == 1) then
				QuestGreeting_Desc:AddTextElement("#GThß·ng: #W")
				nRadio_Necessary = 0;
			end
			QuestGreeting_Desc:AddJiaoZiElement(nNum);
		elseif(strType == "item") then
			if(nRadio_Necessary == 1) then
				QuestGreeting_Desc:AddTextElement("#GThß·ng: #W")
				nRadio_Necessary = 0;
			end
--			QuestGreeting_Desc:AddItemElement(nItemID, nNum, 0);
			nItemID = LifeAbility : GetQuestUI_Reward(i-1);
--			AxTrace(1,1,"nItemID="..nItemID .." i-1=".. i-1);
			if nItemID ~= -1 then
				ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
				QuestGreeting_Desc:AddActionElement(ActionID, nNum, 0);
--				AxTrace(1,1,"ActionID ="..ActionID);
			end
		elseif(strType == "itemrand") then
			if(nRadio_Necessary == 1) then
				QuestGreeting_Desc:AddTextElement("#GThß·ng: #W")
				nRadio_Necessary = 0;
			end
			QuestGreeting_Desc:AddItemElement(-1, nNum, 0);
		elseif(strType == "itemradio") then
			bBeingRadio = 1;
			if (nRadio == 1) then
				nRadio = 0;
				if nRadio_Necessary == 1 then
					QuestGreeting_Desc:AddTextElement("#Y Các hÕ có th¬ ch÷n mµt trong các ph¥n thß·ng sau: #W");
				else
					QuestGreeting_Desc:AddTextElement("#Y Còn có th¬ ch÷n mµt trong các ph¥n thß·ng sau: #W");
				end

			end
--			QuestGreeting_Desc:AddItemElement(nItemID, nNum, 1);
			nItemID = LifeAbility : GetQuestUI_Reward(i-1);
--			AxTrace(1,1,"nItemID="..nItemID .." i-1=".. i-1);
			if nItemID ~= -1 then
				ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
				QuestGreeting_Desc:AddActionElement(ActionID, nNum, 1);
--				AxTrace(1,1,"ActionID ="..ActionID);
			end
		end
	end

end

--=========================================================
--Ch÷n mµt nhi®m vø
--=========================================================
function QuestOption_Clicked()

--	AxTrace(0,0,"click " .. arg0);
	--Ð¸nh dÕng vån bän là
	--QuestGreeting_option_03#211207,0
	pos1,pos2 = string.find(arg0,"#");
	pos3,pos4 = string.find(arg0,",");

	local strOptionID = -1;
	local strOptionExtra1 = string.sub(arg0, pos2+1,pos3-1 );
	local strOptionExtra2 = string.sub(arg0, pos4+1);

--	AxTrace(0,0,"strOptionExtra1" .. strOptionExtra1);
--	AxTrace(0,0,"strOptionExtra2" .. strOptionExtra2);

--Ax Trace( 0 , 0 ,"ID ðã ch÷n" .. tonumber(str Option ID));
--Ax Trace( 0 , 0 ,"Ch÷n 1 Str" .. tonumber(str Option Extra 1 ));
--Ax Trace( 0 , 0 ,"Ch÷n 2 Str" .. tonumber(str Option Extra 2 ));

	QuestFrameOptionClicked(tonumber(strOptionID),tonumber(strOptionExtra1),tonumber(strOptionExtra2));


end

--=========================================================
--Ch÷n mµt v§t ph¦m ph¥n thß·ng (ch÷n mµt trong nhi«u)
--=========================================================
function RewardItem_Clicked()
	--AxTrace(0, 1, "------------" .. arg0);
	local strRewardItemID = string.sub(arg0, -2, -1);
	g_nRewardItemID = tonumber(strRewardItemID);
	bRadioSelect = 1;
end

--=========================================================
-- Continue & Complete
--=========================================================
function MissionContinue_Clicked()
	if ( g_nQuestState == QUEST_STATE_CONTINUE_DONE ) then
		QuestFrameMissionContinue();
--		Quest_Close();
		--Hüy quan tâm
--		StopCareObject_Quest(objCared);

	elseif( g_nQuestState == QUEST_STATE_AFTER_CONTINUE )then
		--AxTrace(0, 0, "MissionContinue_Clicked(" .. tostring(g_nRewardItemID) .. ")");
		if(bBeingRadio == 1) then
			if(bRadioSelect == 1)then
				QuestFrameMissionComplete(g_nRewardItemID);
				bBeingRadio = 0;
				bRadioSelect = 0;
				Quest_Close();
				--Hüy quan tâm
				StopCareObject_Quest(objCared);
			else
				PushDebugMessage("M¶i ch÷n v§t ph¦m thß·ng!");
			end
		else
				QuestFrameMissionComplete(g_nRewardItemID);
				bBeingRadio = 0;
				bRadioSelect = 0;
				Quest_Close();
				--Hüy quan tâm
				StopCareObject_Quest(objCared);
		end
	end
end

--=========================================================
--Nh§n nhi®m vø
--=========================================================
function QuestAccept_Clicked()
	if(g_nQuestState == QUEST_STATE_MISSON_INFO) then
		QuestFrameAcceptClicked()
	end

	Quest_Close();
	--Hüy quan tâm
	StopCareObject_Quest(objCared);
end

--=========================================================
--T× ch¯i nhi®m vø
--=========================================================
function QuestRefuse_Clicked()
	if(g_nQuestState == QUEST_STATE_MISSON_INFO) then
		QuestFrameRefuseClicked()
	end

	Quest_Close();
	--Hüy quan tâm
	StopCareObject_Quest(objCared);

	NpcShop:Close();

end

--=========================================================
--B¡t ð¥u quan tâm NPC,
--Trß¾c khi b¡t ð¥u quan tâm c¥n xác ð¸nh xem giao di®n này ðã có NPC 'quan tâm' chßa,
--Nªu có, hüy 'quan tâm' hi®n tÕi trß¾c
--=========================================================
function BeginCareObject_Quest(objCaredId)

	g_Object = objCaredId;
	AxTrace(0,0,"LUA___CareObject g_Object =" .. g_Object );
	this:CareObject(g_Object, 1, "Quest");

end

--=========================================================
--Ng×ng quan tâm mµt NPC
--=========================================================
function StopCareObject_Quest(objCaredId)
	this:CareObject(objCaredId, 0, "Quest");
	g_Object = -1;

end

--=========================================================
--Phát hi®u Ñng âm thanh
--=========================================================
function PlaySoundEffect()
	Sound:PlaySound( Get_XParam_INT(0), false );
end

--=========================================================
--Phát nhÕc n«n
--=========================================================
function PlayBackSound()
	Sound:PlaySound( Get_XParam_INT(0),false );
end

--=========================================================
--Phát nhÕc kÛ nång
--=========================================================
function PlayEffectSound()
	Sound:PlaySoundEffect( Get_XParam_INT(0),false );
end

--=========================================================
--Phát nhÕc UI
--=========================================================
function PlayUISound()
	Sound:PlayUISound(Get_XParam_INT(0))
end -- end func PlayUISound()

function CompareTable_Quest(table_a,table_b)
	if table_a[2] <= table_b[2] then
		return true
	else
		return false
	end
end

function Quest_Open()

	if IsWindowShow("Valentine") or IsWindowShow("ValentineConfirm") then
		this:Hide()
		return
	end
	this:Show();
end
function Quest_Close()
	this:Hide();
end

function OpenUrl( )
	GameProduceLogin:OpenURL(GetWeblink("WEB_INVITE"))
end
--Nh¤p vào liên kªt Chß½ng trình Bé V« Nhà
function OpenUrl_BBHJ()
	GameProduceLogin:OpenURL(GetWeblink("WEB_BAOBEIHUIJIA"))
end

function OpenUrl_ZhouNianDaKaURL()
	GameProduceLogin:OpenURL(GetWeblink("WEB_ZHOUNIANDAKA"))
end


function OpenZBSUrl_MatchWeb()
	GameProduceLogin:OpenURL(GetWeblink("WEB_ZBSZT"))
end

function OpenZBSUrl_GuessWeb()
	GameProduceLogin:OpenURL(GetWeblink("WEB_ZBSJC"))
end

function Quest_Frame_ResetPos()
	Quest_Frame:SetProperty("UnifiedXPosition", g_Quest_Frame_UnifiedXPosition);
	Quest_Frame:SetProperty("UnifiedYPosition", g_Quest_Frame_UnifiedYPosition);
end

function Quest_OpenYueKa_Help()
	Quest_Button_Continue:Disable();
	Quest_Button_Accept:Disable();
	Quest_Button_Refuse:Disable();
	QuestGreeting_Desc:ClearAllElement();
	Quest_Frame_Debug:SetText("");
	
	QuestGreeting_Desc:AddTextElement( "#{HJYK_201223_14}" )
	this:Show()
end

--Ðóng gói mµt giao di®n
function Quest_HaoRen_Help(nIndex)
	Quest_Button_Continue:Disable();
	Quest_Button_Accept:Disable();
	Quest_Button_Refuse:Disable();
	QuestGreeting_Desc:ClearAllElement();
	Quest_Frame_Debug:SetText("");
	Quest_Button_Accept:SetProperty( "Flash", "0" );

	if nIndex == "1" then
		QuestGreeting_Desc:AddTextElement( "#{ZHY_210301_07}" )
	elseif nIndex == "2" then
		QuestGreeting_Desc:AddTextElement( "#{XSLDZ_180521_238}" )
	elseif nIndex == "3" then
		QuestGreeting_Desc:AddTextElement( "#{XSLDZ_180521_250}" )
	elseif nIndex == "4" then
		QuestGreeting_Desc:AddTextElement( "#{XSLDZ_180521_172}" )
	elseif nIndex == "5" then
		QuestGreeting_Desc:AddTextElement( "#{SHCX_20211229_39}" )
	elseif nIndex == "6" then
		QuestGreeting_Desc:AddTextElement( "#{JXGZ_220427_45}" )
	elseif nIndex == "8" then
		QuestGreeting_Desc:AddTextElement( "#{QQSD_220801_16}" )
	elseif nIndex == "9" then
		QuestGreeting_Desc:AddTextElement( "#{QQSD_220801_22}" )
	elseif nIndex == "12" then
		QuestGreeting_Desc:AddTextElement( "#{XMPWH_20220906_15}" )
	end

	this:Show()
end
function Quest_ShowFreshManRect(nType)
	if g_ShowRect < 1 then
		return
	end

	if nType > 0 and nType < 3 then
		local nPosX = tonumber(Quest_Frame:GetProperty("AbsoluteXPosition"))
		local nPosY = tonumber(Quest_Frame:GetProperty("AbsoluteYPosition"))

		local fX, fY = this:GetChildOffset("QuestGreeting_Desc")

		fX = tonumber(fX + nPosX)
		fY = tonumber(fY + nPosY) + 150
		PushEvent("OPEN_FRESHMANGUIDE_QUESTPOINT", "Quest", nType, fX, fY)
	end
end
function Quest_OnMoved()
    if "Quest" == GetFreshManGuideOwner() then --Khi giao di®n này hi¬n th¸ và UI hß¾ng dçn chï vào giao di®n này, m¾i c¥n phän h°i
	Quest_FreshManGuide(2, -1, g_CurActFlashType)
	if g_ShowRect > 0 then
		Quest_ShowFreshManRect(2)
	end
        --OpenFreshManGuide(2, -1, -1, -1)
    end
end
function Quest_OnHidden()
    if "Quest" == GetFreshManGuideOwner() then
        CloseFreshManGuide()      --Khi UI hß¾ng dçn chï vào giao di®n này, m¾i c¥n phän h°i
	g_ShowRect = 0
    end
end
function Quest_ZhouHuoYue_Help(nIndex)
	Quest_Button_Continue:Disable();
	Quest_Button_Accept:Disable();
	Quest_Button_Refuse:Disable();
	QuestGreeting_Desc:ClearAllElement();
	Quest_Frame_Debug:SetText("");
	Quest_Button_Accept:SetProperty( "Flash", "0" );

	
	local nMissionHelp = Lua_GetZhouHuoYueMissionHelp(tonumber(nIndex))
	QuestGreeting_Desc:AddTextElement( nMissionHelp )
	

	this:Show()
end

function Quest_HelpMsg(msg)
	Quest_Button_Continue:Disable();
	Quest_Button_Accept:Disable();
	Quest_Button_Refuse:Disable();
	QuestGreeting_Desc:ClearAllElement();
	Quest_Frame_Debug:SetText("");

	QuestGreeting_Desc:AddTextElement( msg )

	this:Show()
end
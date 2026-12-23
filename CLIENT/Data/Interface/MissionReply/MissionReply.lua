local MISSION_BUTTONS_NUM =3;
local Pet_Index = -1;
local objCared = -1;
local MISSION_ITEM_BUTTONS = {};
local MISSION_ITEM_TEXT ={};
local MAX_OBJ_DISTANCE = 3.0;
local	Accept_Clicked_Num = 0;				-- ???????“??”
local	scriptId = -1;								-- “????”????????????ID
local g_MissionReply_Frame_UnifiedPosition;
--nhi®m vø ð® trình m£t biên
local g_MissionReply_Frame_AbsoluteSize
local g_MissionReply_NeedItem1_AbsoluteSize
local g_MissionReply_NeedItem1_Info_AbsoluteSize

--m£t biên ði«u chïnh c§p tr¸ li®u, m² ta nhi®m vø m£t biên c¥n · b¯ cøc thßþng ðµng thái làm mµt ít ði«u chïnh, tÖ nhß'huyªt døc th¥n binh'có này nhu c¥u
local function ChangeUIForScript_500503(bChange)
	if bChange~=nil and bChange == true then
		MISSION_ITEM_BUTTONS[2]:Hide();
		MISSION_ITEM_BUTTONS[3]:Hide();
		MISSION_ITEM_TEXT[2]:Hide();
		MISSION_ITEM_TEXT[3]:Hide();
		MissionReply_NeedPet_Text:Hide();
		MissionReply_NeedPet_Info:Hide();
		MissionReply_PetList:Hide();
		MissionReply_Frame:SetProperty("AbsoluteSize", "w:310 h:320");
		MissionReply_NeedItem1:SetProperty("AbsolutePosition", "x:84.000000 y:188.000000");
		MissionReply_NeedItem1_Info:SetProperty("AbsolutePosition", "x:121.000000 y:188.000000");
	else
		MISSION_ITEM_BUTTONS[2]:Show();
		MISSION_ITEM_BUTTONS[3]:Show();
		MISSION_ITEM_TEXT[2]:Show();
		MISSION_ITEM_TEXT[3]:Show();
		MissionReply_NeedPet_Text:Show();
		MissionReply_NeedPet_Info:Show();
		MissionReply_PetList:Show();
		MissionReply_Frame:SetProperty("AbsoluteSize", g_MissionReply_Frame_AbsoluteSize);
		MissionReply_NeedItem1:SetProperty("AbsolutePosition", g_MissionReply_NeedItem1_AbsolutePosition);
		MissionReply_NeedItem1_Info:SetProperty("AbsolutePosition", g_MissionReply_NeedItem1_Info_AbsolutePosition);
	end
end
--===============================================
-- OnLoad
--===============================================
function MissionReply_PreLoad()

	this:RegisterEvent("REPLY_MISSION",true);						-- ??????
	this:RegisterEvent("QUEST_AFTER_CONTINUE",false);			-- ??“??”?????????
	this:RegisterEvent("REPLY_MISSION_PET",false);				-- ????
	this:RegisterEvent("UPDATE_REPLY_MISSION",false);			-- ????????
	this:RegisterEvent("OBJECT_CARED_EVENT",false);				-- ????????????
	this:RegisterEvent("UPDATE_PET_PAGE",false);					-- ?????????????

		-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	
	
end

function MissionReply_OnLoad()

	MISSION_ITEM_BUTTONS[1] = MissionReply_NeedItem1;
	MISSION_ITEM_BUTTONS[2] = MissionReply_NeedItem2;
	MISSION_ITEM_BUTTONS[3] = MissionReply_NeedItem3;
	
	MISSION_ITEM_TEXT[1] = MissionReply_NeedItem1_Info;
	MISSION_ITEM_TEXT[2] = MissionReply_NeedItem2_Info;
	MISSION_ITEM_TEXT[3] = MissionReply_NeedItem3_Info;
	g_MissionReply_Frame_UnifiedPosition=MissionReply_Frame:GetProperty("UnifiedPosition");

	g_MissionReply_Frame_AbsoluteSize = MissionReply_Frame:GetProperty("AbsoluteSize");
	g_MissionReply_NeedItem1_AbsolutePosition = MissionReply_NeedItem1:GetProperty("AbsolutePosition");
	g_MissionReply_NeedItem1_Info_AbsolutePosition = MissionReply_NeedItem1_Info:GetProperty("AbsolutePosition");
end

--===============================================
-- OnEvent
--===============================================
function MissionReply_OnEvent(event)
	
	--PushDebugMessage("MissionReply : "..event);

	-- ð® trình nhi®m vø m£t biên
	if ( event == "REPLY_MISSION" ) then
		--m£t biên b¯ cøc ði«u chïnh tr¸ li®u, m£t biên có th¬ ðã b¸'huyªt døc th¥n binh'cäi biªn b¯ cøc
		ChangeUIForScript_500503(false);
		if (arg0~=nil) then
			objCared = tonumber(arg0);
			BeginCareObject_MissionReply(tonumber(arg0));
		end
		
		--'huyªt døc th¥n binh'nhi®m vø khi, nh§n ðßþc thuyên chuy¬n nên m£t biên  scriptId
		if (arg1~=nil) then
			scriptId = tonumber(arg1);
			if scriptId == 500503 or scriptId == 500504 then
				--'huyªt døc th¥n binh'c¥n thay ð±i m£t biên b¯ cøc
				ChangeUIForScript_500503(true);
			end
		end
		
		MissionReply_Frame_Update();
		this:Show();
		
	-- näy sinh cái m¾i ð® trình nhi®m vø m£t biên
	elseif( event == "UPDATE_REPLY_MISSION" )  then
		MissionReply_Frame_Update();
	
	-- ði¬m ðánh'tiªp tøc'lúc sau, ph¥n thß·ng lña ch÷n m£t biên
	elseif ( event == "QUEST_AFTER_CONTINUE" and this:IsVisible() ) then
		StopCareObject_MissionReply(objCared)
		this:Hide();
	
	-- trân thú näy sinh cái m¾i
	elseif ( event == "REPLY_MISSION_PET" and this:IsVisible() ) then
		--trân thú ðã b¸ cái khác m£t biên lña ch÷n
		if (Pet:GetPetLocation(tonumber(arg0)) ~= -1) then
			return;
		end

		-- hüy bö trß¾c m£t trân thú b¸ khóa trÕng thái (nªu trß¾c m£t ch÷n cùng thßþng mµt l¥n ch÷n chính là cùng con trân thú, không th¬ giäi tr× b¸ khóa)
		if (Pet_Index >= 0) and (Pet_Index ~= tonumber(arg0)) then			
			Pet : SetPetLocation( Pet_Index, -1 )			
		end		

		Pet_Index = tonumber(arg0)		
		MissionReply_PetInfo_Update();

	-- m² ån kh¾p ð¯i tßþng m² ta phát sinh thay ð±i
	elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			this:Hide();
			
			--hüy bö quan tâm
			StopCareObject_MissionReply(objCared);
		end
	
	-- ngß¶i ch½i trên ngß¶i trân thú s¯ li®u phát sinh biªn hóa, chính là Trân Thú Xu¤t Chiªn, nghï ng½i, gia tång mµt con trân thú
	elseif (event == "UPDATE_PET_PAGE") then
		MissionReply_PetInfo_Update();
	end
		-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		MissionReply_Frame_On_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		MissionReply_Frame_On_ResetPos()
	end
end

--===============================================
-- ð±i m¾i bi¬u hi®n m£t biên s¯ li®u
--===============================================
function MissionReply_Frame_Update()
	
	--nhi®m vø tin tÑc, (nhu c¥u, thß·ng cho, miêu tä ch¶
	--tiªn vào ti«n trß¾c rõ ràng v¯n có tin tÑc
	MissionReply_Desc:ClearAllElement();

	--bi¬u hi®n NPCtên
	if( Target:IsPresent()) then
		MissionReply_PageHeader_Name:SetText("#gFF0FA0"..Target:GetDialogNpcName());
	end
	
	local nTextNum, nBonusNum = DataPool:GetMissionDemand_Num();
	if ( nTextNum>=1 ) then
		for i=1, nTextNum do
			local strInfo = DataPool:GetMissionDemand_Text(i-1);
			MissionReply_Desc:AddTextElement(strInfo);
		end
	end
	
	if ( nBonusNum>=1 ) then
		MissionReply_Desc:AddTextElement("V§t ph¦m c¥n");
		for i=1, nBonusNum do
			-- c¥n loÕi hình, c¥n v§t ph¦m ID, c¥n nhi«u ít cái
			local nItemID, nNum = DataPool:GetMissionDemand_Item(i-1);
			MissionReply_Desc:AddItemElement(nItemID, nNum, 0);
		end
	end	

	-- nhi®m vø c¥n v§t ph¦m lan (ngß¶i ch½i chính mình tha phóng)
	local i=1;
	while i<=MISSION_BUTTONS_NUM do
		local theAction = MissionReply:EnumItem(i-1);

		if theAction:GetID() ~= 0 then
			MISSION_ITEM_BUTTONS[i] : SetActionItem(theAction:GetID());
			MISSION_ITEM_TEXT[i] : SetText(theAction:GetName());
		else
			MISSION_ITEM_BUTTONS[i] : SetActionItem(-1);
			MISSION_ITEM_TEXT[i] : SetText("");
		end
		i = i+1;
	end

	-- ð±i m¾i trân thú m£t biên s¯ li®u
	MissionReply_PetInfo_Update();

end

--===============================================
-- ð±i m¾i trân thú bi¬u hi®n m£t biên s¯ li®u
--===============================================
function MissionReply_PetInfo_Update()
	
	--tiªn vào ti«n trß¾c rõ ràng v¯n có bi¬u hi®n tin tÑc
	MissionReply_NeedPet_Info: SetText("");	
	
	--nhi®m vø c¥n süng v§t lan (ngß¶i ch½i chính mình lña ch÷n)
	if Pet_Index ~= -1 then
		-- phán ðoán trân thú trÕng thái
		local szPetName, szOn = Pet:GetPetList_Appoint(Pet_Index);
		if(szPetName ~= "")   then
			-- trân thú · tay nãi lý
			if ( szOn == "on_packa" ) then
				-- c¤p trân thú khóa lÕi, thiªt trí trân thú ðã ð® trình ðªn 7 hào m£t biên l÷
				Pet : SetPetLocation( Pet_Index, 7 )
				MissionReply_NeedPet_Info : SetText(Pet:GetName(Pet_Index));
			else
				-- c¤p trân thú giäi khóa, thiªt trí trân thú ðã theo trß¾c m£t m£t biên l÷ phóng thích
				Pet : SetPetLocation( Pet_Index, -1 )
				Pet_Index = -1
				MissionReply_NeedPet_Info : SetText("");
			end
		end
	end
	-- ð±i m¾i trân thú li®t bi¬u m£t biên
	Pet:UpdatePetList();

end

--===============================================
-- süng v§t  (tÕm th¶i không th¬ hoàn thành)
--===============================================
function MissionReply_Pet_Clicked()
	MissionReply:OpenPetFrame();
end

--===============================================
-- xác ð¸nh
--===============================================
function MissionReply_Accept_Clicked()
		
	--th¥n khí ðúc lÕi c¥n tiªn hành m§t bäo cùng an toàn th¶i gian nghi®m chÑng
	if scriptId == 500504 then
		--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ 2012. 6. 11-LIUBO
		if CheckPhoneMibaoAndMinorPassword() ~= 1 then			
			return
		end
		-- phán ðoán hay không Vi an toàn th¶i gian 2012. 6. 11-LIUBO
		if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
			PushDebugMessage("#{ZYXT_120528_16}")
			return
		end
	end
	-- nªu là'huyªt døc th¥n binh'trung Ðích'th¥n khí ðúc'ho£c'th¥n khí ðúc lÕi'nhi®m vø thuyên chuy¬n nên m£t biên
	-- Quest 500503 submits the weapon with native OnContinue.
	if ( scriptId == 500504 ) then

		--if (Accept_Clicked_Num == 0) then
			--MissionReply:OpenSecondConfirmFrame(scriptId);		-- cån cÑ thuyên chuy¬n nên m£t biên scriptId, Tá Khai ð¯i Ñng l¥n thÑ hai xác nh§n trang m£t
			--Accept_Clicked_Num = 1;

		--else 	 

			--MissionReply:OnContinue(Pet_Index);
			--StopCareObject_MissionReply(objCared)
			--if Pet_Index >= 0 then
				--Pet : SetPetLocation( Pet_Index, -1 )
			--end
			--Pet_Index = -1;
			--Accept_Clicked_Num = 0; 													-- ð® 2 thÑ ði¬m ðánh'xác ð¸nh'sau, tr¸ li®u  Accept_Clicked_Num Vi chßa ¤n qua'xác ð¸nh'cái nút.
			--this:Hide();
		--end
		
	else
		MissionReply:OnContinue(Pet_Index);
		StopCareObject_MissionReply(objCared)
		if Pet_Index >= 0 then
			Pet : SetPetLocation( Pet_Index, -1 )
		end
		Pet_Index = -1;
		this:Hide();
	end
	
end

--===============================================
-- hüy bö
--===============================================
function MissionReply_Cancel_Clicked()

	-- nªu là'huyªt døc th¥n binh'trung Ðích'th¥n khí ðúc'ho£c'th¥n khí ðúc lÕi'nhi®m vø thuyên chuy¬n nên m£t biên
	if ( scriptId == 500503 ) or ( scriptId == 500504 ) then
		--Accept_Clicked_Num = 0; 														-- ði¬m ðánh'hüy bö'sau, tr¸ li®u  Accept_Clicked_Num Vi chßa ¤n qua'xác ð¸nh'cái nút.
	end
	
	StopCareObject_MissionReply(objCared)
	if Pet_Index >= 0 then
		Pet : SetPetLocation( Pet_Index, -1 )
	end
	Pet_Index = -1;
	this:Hide();

end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject_MissionReply(objCaredId)


	g_Object = objCaredId;
	this:CareObject(g_Object, 1, "MissionReply");

end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_MissionReply(objCaredId)
	this:CareObject(objCaredId, 0, "MissionReply");
	g_Object = -1;
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function MissionReply_OnClose()
	DataPool:CloseMissionFrame();
	Pet : ShowPetList(0);
	MissionReply_Cancel_Clicked();
	if Pet_Index >= 0 then
		Pet : SetPetLocation( Pet_Index, -1 )
	end
	Pet_Index = -1
end

function MissionReply_ToggleShowPetList()
	DataPool : ToggleShowPetList();
end

--=========================================================
-- ði¬m ðánh ð° tiêu
--=========================================================
function MissionReply_NeedItem_Click(nIndex)
	MissionReply:DoAction(nIndex);
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function MissionReply_Frame_On_ResetPos()
  MissionReply_Frame:SetProperty("UnifiedPosition", g_MissionReply_Frame_UnifiedPosition);
end
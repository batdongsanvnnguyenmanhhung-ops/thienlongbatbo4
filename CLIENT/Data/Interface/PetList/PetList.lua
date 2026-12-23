local g_nSelect_Index = -1;
local g_PreSelect = -1;
local g_PetIndex  = {};
local PET_MAX_NUMBER = 10	--???????? --add by xindefeng
local g_PetList_Frame_UnifiedPosition;
--===============================================
-- OnLoad()
--===============================================
function PetList_PreLoad()

	this:RegisterEvent("OPEN_PET_LIST");
	this:RegisterEvent("REPLY_MISSION");
	this:RegisterEvent("REPLY_MISSION_PET");
	this:RegisterEvent("CLOSE_PET_LIST");
	this:RegisterEvent("CLOSE_PET_FRAME");
	this:RegisterEvent("CLOSE_MISSION_REPLY");
	this:RegisterEvent("OPEN_EXCHANGE_FRAME");
	this:RegisterEvent("TOGGLE_PETLIST");
	this:RegisterEvent("UPDATE_PET_LIST");
	this:RegisterEvent("UPDATE_PET_PAGE");
	this : RegisterEvent("DELETE_PET");
			-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")	

end

function PetList_OnLoad()

	for i=1 ,20   do
		g_PetIndex[i] = -1;
	end
	 g_PetList_Frame_UnifiedPosition=PetList_Frame:GetProperty("UnifiedPosition");
end

--===============================================
-- OnEvent()
--===============================================
function PetList_OnEvent(event)
	--PushDebugMessage("PetList : "..event);

	-- Tá Khai trân thú li®t bi¬u m£t biên	
	if(event == "OPEN_PET_LIST") then
		this:Show();
		PetList_UpdateFrame();
		PetList_Frame:SetProperty("UnifiedXPosition","{1.0,-215}");
		PetList_Frame:SetProperty("UnifiedYPosition","{0.0,201}");

	-- Tá Khai nhi®m vø ð® trình m£t biên
	elseif(event == "REPLY_MISSION") then
		--'huyªt døc th¥n binh'nhi®m vø khi, không c¥n Tá Khai trân thú li®t bi¬u m£t biên, modify by chendejia
		if (arg1~=nil and (tonumber(arg1) == 500503 or tonumber(arg1) == 500504 )) then
			return		
		end
		this:Show();
		PetList_Frame:SetProperty("UnifiedXPosition","{0.0,604}");
		PetList_Frame:SetProperty("UnifiedYPosition","{0.0,71}");
		PetList_UpdateFrame();

	-- Tá Khai giao d¸ch m£t biên
	elseif( event == "OPEN_EXCHANGE_FRAME" )  then
		this:Show();
		PetList_UpdateFrame();
		PetList_Frame:SetProperty("UnifiedXPosition","{0.0,510}");
		PetList_Frame:SetProperty("UnifiedYPosition","{0.0,206}");

	-- ð±i m¾i trân thú li®t bi¬u m£t biên
	elseif ( event == "UPDATE_PET_LIST" ) then
		PetList_UpdateFrame();

	-- ngß¶i ch½i trên ngß¶i trân thú s¯ li®u phát sinh biªn hóa, chính là Trân Thú Xu¤t Chiªn, nghï ng½i, gia tång mµt con trân thú
	elseif ( event == "UPDATE_PET_PAGE" ) then
		PetList_UpdateFrame();
	
	-- ngß¶i ch½i theo li®t bi¬u tuy¬n ð¸nh mµt con trân thú
	elseif(event == "REPLY_MISSION_PET") then
		PetList_UpdateFrame();
		
	-- ngß¶i ch½i trên ngß¶i giäm b¾t 1 con trân thú
	elseif (event == "DELETE_PET") then
		PetList_UpdateFrame();
	
	-- ðóng cØa nhi®m vø ð® trình m£t biên
	elseif ( event == "CLOSE_MISSION_REPLY" ) then
		PetList_Refuse_Click();

	-- ðóng cØa trân thú li®t bi¬u m£t biên
	elseif ( event == "CLOSE_PET_LIST" ) then
		PetList_Refuse_Click();
		
	elseif ( event == "CLOSE_PET_FRAME" ) then
		PetList_Refuse_Click();

	elseif ( event == "TOGGLE_PETLIST" ) then
--		this:TogleShow();

	end
			-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		PetList_Frame_On_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		PetList_Frame_On_ResetPos()
	end
end

--===============================================
-- ð±i m¾i m£t biên
--===============================================
function PetList_UpdateFrame()

	-- trß¾c thanh l² h±ng hàng ð¥u bi¬u
	PetList_List:ClearListBox();
	
	local PetInListIndex = 0;
	for	i=0, PET_MAX_NUMBER-1 do	--modify by xindfeng	?????????????????????????
		local szPetName,szOn = Pet:GetPetList_Appoint(i);
		local strToolTips = "";

		if(szPetName ~= "")   then
			-- trân thú không · tay nãi lý
			if ( szOn ~= "on_packa" ) then 
				szPetName = "#c808080" .. szPetName;		-- ????
			end
			
			-- trân thú · tay nãi lý, h½n næa ðã ð® trình ðªn m² m£t biên
			--local nLocation = Pet:GetPetLocation(i)
			--if ( szOn == "on_packa" ) and ( nLocation ~= -1 ) then
			--	szPetName = "#G" .. szPetName;					-- màu xanh biªc bi¬u hi®n
			--end

			if(PlayerPackage:IsPetLock(i) == 1)    then
			  local nUnlockElapsedTime = PlayerPackage:GetPUnlockElapsedTime_Pet(i);
				if( nUnlockElapsedTime == 0 ) then
					szPetName = szPetName.. "  #-05";
					strToolTips =  "Ðã khóa" ;
				else
					szPetName = szPetName.. "  #-10";
					local strLeftTime = g_GetUnlockingStr(nUnlockElapsedTime);			
					strToolTips = strLeftTime ;
				end
			end
			PetList_List:AddItem(szPetName, i);
			PetList_List:SetItemTooltip( PetInListIndex, strToolTips );
			PetInListIndex = PetInListIndex + 1 ;
		end
	end

end

--===============================================
-- lña ch÷n
--===============================================
function PetList_Choose_Click()
	g_nSelect_Index = PetList_List:GetFirstSelectItem();
	if( g_nSelect_Index == -1 )  then
		return;
	end

	local NeedCheckLock = 1
	if 	IsWindowShow("PetLingXingUp")
		or IsWindowShow("PetSkillStudy")
		or IsWindowShow("PetSavvy")
		or IsWindowShow("PetSavvyGGD")
		or IsWindowShow("PetXingGe")
		or IsWindowShow("PetProcreate")
		or IsWindowShow("PetZhengYou")
		or IsWindowShow("PetFriendSearch")
		or IsWindowShow("PetLevelup")
		or IsWindowShow("PetStudyNewSkill")
		or IsWindowShow("PetPropagateCheck")
		or IsWindowShow("Pethuantong") then
		NeedCheckLock = 0
	end

	if IsWindowShow("PetHuanhua")  then
		NeedCheckLock = 0
	end

	if NeedCheckLock == 1 and PlayerPackage:IsPetLock(g_nSelect_Index) == 1 then
		PushDebugMessage("Ðã thêm khóa v¾i Trân Thú")
		return;
	end

	Exchange:AddPet(g_nSelect_Index);
end

--===============================================
-- vÑt bö
--===============================================
function PetList_Refuse_Click()
	--if g_nSelect_Index ~= -1 then
	--	Pet:SetPetLocation(g_nSelect_Index,-1);
	--end
	this:Hide();
end

--===============================================
-- lña ch÷n li®t bi¬u trung trân thú
--===============================================
function PetList_List_Selected()
	g_nSelect_Index = PetList_List:GetFirstSelectItem();
end

--===============================================
--cån cÑ lña ch÷n trân thú, bi¬u hi®n tß½ng Ñng k¬ lÕi tin tÑc
--===============================================
function PetList_ShowTargetPet()
	g_nSelect_Index = PetList_List:GetFirstSelectItem();

	if( -1 == g_nSelect_Index ) then
		return;
	end
	Pet:ShowTargetPet(g_nSelect_Index);

end



--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function PetList_Frame_On_ResetPos()
  PetList_Frame:SetProperty("UnifiedPosition", g_PetList_Frame_UnifiedPosition);
end
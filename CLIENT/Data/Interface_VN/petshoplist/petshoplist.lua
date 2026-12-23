local g_nSelect_Index = -1;
local g_PreSelect = -1;
local g_PetIndex  = {};
local PET_MAX_NUMBER = 10	--◊Ó¥Û’‰ ﬁ–Ø¥¯…œœﬁ --add by xindefeng
local g_PetList_Frame_UnifiedPosition;
--===============================================
-- OnLoad()
--===============================================
function PetShopList_PreLoad()

	this:RegisterEvent("OPEN_PET_SHOP_LIST");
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
			-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

end

function PetShopList_OnLoad()

	for i=1 ,20   do
		g_PetIndex[i] = -1;
	end
	 g_PetList_Frame_UnifiedPosition=PetShopList_Frame:GetProperty("UnifiedPosition");
end

--===============================================
-- OnEvent()
--===============================================
function PetShopList_OnEvent(event)
	--PushDebugMessage("PetList : "..event);

	-- ¥Úø™’‰ ﬁ¡–±ÌΩÁ√Ê
	if(event == "OPEN_PET_SHOP_LIST") then
		local typeStr = agr0
		this:Show();
		PetShopList_UpdateFrame();
		PetShopList_Frame:SetProperty("UnifiedXPosition","{1.0,-215}");
		PetShopList_Frame:SetProperty("UnifiedYPosition","{0.0,201}");

	-- ∏¸–¬’‰ ﬁ¡–±ÌΩÁ√Ê
	elseif ( event == "UPDATE_PET_LIST" ) then
		PetShopList_UpdateFrame();

	-- ÕÊº“…Ì…œµƒ’‰ ﬁ ˝æ›∑¢…˙±‰ªØ£¨∞¸¿®’‰ ﬁ≥ˆ’Ω°¢–›œ¢°¢‘ˆº”“ª÷ª’‰ ﬁ
	elseif ( event == "UPDATE_PET_PAGE" ) then
		PetShopList_UpdateFrame();

	-- ÕÊº“¥”¡–±Ì—°∂®“ª÷ª’‰ ﬁ
	elseif(event == "REPLY_MISSION_PET") then
		PetShopList_UpdateFrame();

	-- ÕÊº“…Ì…œºı…Ÿ1÷ª’‰ ﬁ
	elseif (event == "DELETE_PET") then
		PetShopList_UpdateFrame();

	-- πÿ±’»ŒŒÒÃ·ΩªΩÁ√Ê
	elseif ( event == "CLOSE_MISSION_REPLY" ) then
		PetShopList_Refuse_Click();

	-- πÿ±’’‰ ﬁ¡–±ÌΩÁ√Ê
	elseif ( event == "CLOSE_PET_LIST" ) then
		PetShopList_Refuse_Click();

	elseif ( event == "CLOSE_PET_FRAME" ) then
		PetShopList_Refuse_Click();

	elseif ( event == "TOGGLE_PETLIST" ) then
--		this:TogleShow();

	end
			-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	if (event == "ADJEST_UI_POS" ) then
		PetShopList_Frame_On_ResetPos()
	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		PetShopList_Frame_On_ResetPos()
	end
end

--===============================================
-- ∏¸–¬ΩÁ√Ê
--===============================================
function PetShopList_UpdateFrame()

	-- œ»«Âø’µ±«∞¡–±Ì
	PetShopList_List:ClearListBox();

	local PetInListIndex = 0;
	for	i=0, PET_MAX_NUMBER-1 do	--modify by xindfeng	≤ªƒ‹”√µ±«∞’‰ ﬁµƒ ˝ƒø£¨“ÚŒ™÷–º‰µƒƒ≥–© ﬁ¿∏ø…ƒ‹Œ™ø’°£
		local szPetName,szOn = Pet:GetPetList_Appoint(i);
		local strToolTips = "";

		if(szPetName ~= "")   then
			-- ’‰ ﬁ≤ª‘⁄±≥∞¸¿Ô
			if ( szOn ~= "on_packa" ) then
				szPetName = "#c808080" .. szPetName;		-- ª“…´œ‘ æ
			end

			-- ’‰ ﬁ‘⁄±≥∞¸¿Ô£¨≤¢«““—æ≠Ã·ΩªµΩƒ≥ΩÁ√Ê
			--local nLocation = Pet:GetPetLocation(i)
			--if ( szOn == "on_packa" ) and ( nLocation ~= -1 ) then
			--	szPetName = "#G" .. szPetName;					-- ¬Ã…´œ‘ æ
			--end

			if(PlayerPackage:IsPetLock(i) == 1)    then
			  local nUnlockElapsedTime = PlayerPackage:GetPUnlockElapsedTime_Pet(i);
				if( nUnlockElapsedTime == 0 ) then
					szPetName = szPetName.. "  #-05";
					strToolTips =  "–„ khÛa" ;
				else
					szPetName = szPetName.. "  #-10";
					local strLeftTime = g_GetUnlockingStr(nUnlockElapsedTime);
					strToolTips = strLeftTime ;
				end
			end
			PetShopList_List:AddItem(szPetName, i);
			PetShopList_List:SetItemTooltip( PetInListIndex, strToolTips );
			PetInListIndex = PetInListIndex + 1 ;
		end
	end

end

--===============================================
-- —°‘Ò
--===============================================
function PetShopList_Choose_Click()
	g_nSelect_Index = PetShopList_List:GetFirstSelectItem();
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
		or IsWindowShow("Pethuantong")
		or IsWindowShow("PetRHD")
		then
		NeedCheckLock = 0
	end

	if IsWindowShow("PetHuanhua")
		or IsWindowShow("PetChangeModel") then
		NeedCheckLock = 0
	end

	if NeedCheckLock == 1 and PlayerPackage:IsPetLock(g_nSelect_Index) == 1 then
		PushDebugMessage("–„ thÍm khÛa væi Tr‚n Th˙")
		return;
	end	
	Exchange:AddPet(g_nSelect_Index);
end

--===============================================
-- ∑≈∆˙
--===============================================
function PetShopList_Refuse_Click()
	--if g_nSelect_Index ~= -1 then
	--	Pet:SetPetLocation(g_nSelect_Index,-1);
	--end
	this:Hide();
end

--===============================================
-- —°÷–¡–±Ì÷–µƒ’‰ ﬁ
--===============================================
function PetShopList_List_Selected()
	g_nSelect_Index = PetShopList_List:GetFirstSelectItem();
end

--===============================================
--∏˘æ›—°‘Òµƒ’‰ ﬁ£¨œ‘ æœ‡”¶µƒœÍœ∏–≈œ¢
--===============================================
function PetShopList_ShowTargetPet()
	g_nSelect_Index = PetShopList_List:GetFirstSelectItem();

	if( -1 == g_nSelect_Index ) then
		return;
	end
	Pet:ShowTargetPet(g_nSelect_Index);

end



--================================================
-- ª÷∏¥ΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
--================================================
function PetShopList_Frame_On_ResetPos()
  PetShopList_Frame:SetProperty("UnifiedPosition", g_PetList_Frame_UnifiedPosition);
end

local g_InitiativeClose = 0;

--chü ðµng ðóng cØa cØa s± mµt cái d¤u hi®u
local g_CloseSign;		-- 

--buttoncái s±
local BUTTON_NUMBER = 5;
--chính mình Ðích
local SELF_BUTTON = {};
local SELF_TEXT = {};
--ð¯i phß½ng Ðích
local OTHER_BUTTON = {};
local OTHER_TEXT = {};

local objCared = -1;
local MAX_OBJ_DISTANCE = 6.0;

--giao d¸ch có th¬ ð¬ vào nhi«u nh¤t süng v§t s¯ lßþng
local MAX_PET_NUM  = 5;
local g_nSelfPetID = {};				--??ID?
local g_nOtherPetID = {};				--??ID?

local g_LastLockTime = 0;
local LOCK_TIME_DIFF = 10000           --10?

local g_Exchange_Frame_UnifiedPosition;

--===============================================
-- OnLoad()
--===============================================
function Exchange_PreLoad()

	this:RegisterEvent("OPEN_EXCHANGE_FRAME");
	this:RegisterEvent("UPDATE_EXCHANGE");
	this:RegisterEvent("CANCEL_EXCHANGE");
	this:RegisterEvent("SUCCEED_EXCHANGE_CLOSE");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("RELIVE_SHOW");
	this:RegisterEvent("ACCELERATE_KEYSEND");
	this:RegisterEvent("PLAYER_LEAVE_WORLD");
	this:RegisterEvent("EXCHANGE_ENABLE_ACCBTN");	
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function Exchange_OnLoad()
	
	SELF_BUTTON[1] = Self_Exchange_Item1;
	SELF_BUTTON[2] = Self_Exchange_Item2;
	SELF_BUTTON[3] = Self_Exchange_Item3;
	SELF_BUTTON[4] = Self_Exchange_Item4;
	SELF_BUTTON[5] = Self_Exchange_Item5;
	SELF_BUTTON[6] = Self_Exchange_Item6;
	
	SELF_TEXT[1] = Self_Exchange_Item_Text1;
	SELF_TEXT[2] = Self_Exchange_Item_Text2;
	SELF_TEXT[3] = Self_Exchange_Item_Text3;
	SELF_TEXT[4] = Self_Exchange_Item_Text4;
	SELF_TEXT[5] = Self_Exchange_Item_Text5;
	SELF_TEXT[6] = Self_Exchange_Item_Text6;
	
	OTHER_BUTTON[1] = Other_Exchange_Item1;
	OTHER_BUTTON[2] = Other_Exchange_Item2;
	OTHER_BUTTON[3] = Other_Exchange_Item3;
	OTHER_BUTTON[4] = Other_Exchange_Item4;
	OTHER_BUTTON[5] = Other_Exchange_Item5;
	OTHER_BUTTON[6] = Other_Exchange_Item6;

	OTHER_TEXT[1] = Other_Exchange_Item_Text1;
	OTHER_TEXT[2] = Other_Exchange_Item_Text2;
	OTHER_TEXT[3] = Other_Exchange_Item_Text3;
	OTHER_TEXT[4] = Other_Exchange_Item_Text4;
	OTHER_TEXT[5] = Other_Exchange_Item_Text5;
	OTHER_TEXT[6] = Other_Exchange_Item_Text6;
	
	for i=0, MAX_PET_NUM    do
		g_nSelfPetID[i] = -1;
		g_nOtherPetID[i] = -1
	end
	
	 g_Exchange_Frame_UnifiedPosition=Exchange_Frame:GetProperty("UnifiedPosition");
	 
end

--===============================================
-- OnEvent()
--===============================================
function Exchange_OnEvent(event)

	if(event == "OPEN_EXCHANGE_FRAME") then
		--quan tâm NPC
		objCared = tonumber(arg0);
		this:CareObject(objCared, 1, "Exchange");
		ExchangeValidate_StopWatch1:SetProperty("Timer", "300");
		g_InitiativeClose = 0;
		--Update	
		Exchange_UpdateFrame();
		Exchange_Checkbox_other_Locked:Disable();
		Exchange_Frame:SetProperty("UnifiedXPosition","{0.0,0}");
		Exchange_Frame:SetProperty("UnifiedYPosition","{0.12,0}");
		this:Show();
		
	elseif(event == "UPDATE_EXCHANGE") then
		Exchange_UpdateFrame();
		
	elseif(evnet == "CANCEL_EXCHANGE") then
		g_InitiativeClose = 1;
		this:Hide();
		Exchange:CloseExchangeInfo();
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "Exchange");
		
	elseif(event == "SUCCEED_EXCHANGE_CLOSE") then
		g_InitiativeClose = 1;
		this:Hide();
		Exchange:CloseExchangeInfo();
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "Exchange");
	
	--tØ vong th¶i ði¬m c¥n hüy bö giao d¸ch
	elseif(event == "RELIVE_SHOW" and this:IsVisible()) then
		g_InitiativeClose = 1;
		this:Hide();
		Exchange:CloseExchangeInfo();
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "Exchange");
		
	elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			g_InitiativeClose = 1;
			this:Hide();
			Exchange:CloseExchangeInfo();
			
			--hüy bö quan tâm
			this:CareObject(objCared, 0, "Exchange");
		end
	
	elseif( event == "ACCELERATE_KEYSEND" and this:IsVisible()) then
		this:Hide();
		Exchange:CloseExchangeInfo();
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "Exchange");
	elseif(event == "PLAYER_LEAVE_WORLD" and this:IsVisible()) then
		this:Hide();
		Exchange:CloseExchangeInfo();
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "Exchange");
	end

	if event == "EXCHANGE_ENABLE_ACCBTN" then	--???????????....

		if not this:IsVisible() then
			return;
		end
		Exchange_UpdateFrame();
	end
	
	if (event == "ADJEST_UI_POS" ) then
		Exchange_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Exchange_Frame_On_ResetPos()
	end
		
end

--===============================================
-- ð±i m¾i m£t biên
--===============================================
function Exchange_UpdateFrame()

	--giao d¸ch song phß½ng tên
	--chính mình Ðích
	Exchange_SelfName:SetText(Player:GetName());
	
	--ð¯i phß½ng Ðích
	Exchange_OtherName:SetText("#b#c0000FF#effffff"..Exchange:GetOthersName());

	--ð¯i phß½ng b¸ khóa cái nút, (vçn không th¬ dùng)
	Exchange_Other_Locked_Button:Disable();
	--chính mình giao d¸ch cái nút, (song phß½ng b¸ khóa sau có sÇn)
	Trade_Accept_Button:Disable();
	
	--======================
	--xØ lý ti«n tài
	local nMoney;
	local nGoldCoin;	
	local nSilverCoin;
	local nCopperCoin;

	--ð¯i phß½ng ti«n tài con s¯
	nMoney,nGoldCoin,nSilverCoin,nCopperCoin = Exchange:GetMoney("other");
	Exchange_Other_Money:SetProperty("MoneyNumber", tostring(nMoney));

	--chính mình ti«n tài con s¯
	nMoney,nGoldCoin,nSilverCoin,nCopperCoin = Exchange:GetMoney("self");
	Exchange_Slfe_Money:SetProperty("MoneyNumber", tostring(nMoney));

	--=======================
	--xØ lý v§t ph¦m
	--chính mình Ðích
	local nSelfTotalNum = GetActionNum("ex_self");
	--AxTrace(0, 0, "Exchange:nSelfTotalNum =  " .. nSelfTotalNum);
	
	for i=0, BUTTON_NUMBER-1  do

		local theAction = EnumAction(i, "ex_self");

		--AxTrace(0, 0, "Exchange:nActIndex =  " .. i);

		if theAction:GetID() ~= 0 then
			SELF_BUTTON[i+1]:SetActionItem(theAction:GetID());
			SELF_TEXT[i+1]:SetText(theAction:GetName());
		else
			SELF_BUTTON[i+1]:SetActionItem(-1);
			SELF_TEXT[i+1]:SetText("");
		end
	
	end

	--ð¯i phß½ng Ðích
	local nOtherTotalNum = GetActionNum("ex_other");
	--AxTrace(0, 0, "Exchange:nOtherTotalNum =  " .. nOtherTotalNum);

	for i=0, BUTTON_NUMBER-1  do

		local theAction = EnumAction(i, "ex_other");

		--AxTrace(0, 0, "Bank:nActIndex =  " .. i);

		if theAction:GetID() ~= 0 then
			OTHER_BUTTON[i+1]:SetActionItem(theAction:GetID());
			OTHER_TEXT[i+1]:SetText(theAction:GetName());
		else
			OTHER_BUTTON[i+1]:SetActionItem(-1);
			OTHER_TEXT[i+1]:SetText("");
		end

	end
	
	--=======================
	--xØ lý b¸ khóa trÕng thái, theo s¯ li®u trì nh§n ðßþc s¯ li®u, sau ðó thông tri m£t biên bi¬u hi®n ra ngoài
	local bIsSelfLocked = Exchange:IsLocked("self");
	local bIsOtherLocked = Exchange:IsLocked("other");

	--chính mình giao d¸ch cái nút, (song phß½ng b¸ khóa sau có sÇn)
	if( bIsSelfLocked == true ) then
		if( bIsOtherLocked == true ) then
			Trade_Accept_Button:Enable();
		end
	end
	
	--chính mình Ðích
	local bIsSelfLocked = Exchange:IsLocked("self");
	if( bIsSelfLocked == true ) then
		Exchange_Checkbox_Locked:SetCheck(1);
		Exchange_Locked_Button:SetText("Hüy bö b¸ khóa");
	elseif ( bIsSelfLocked == false) then
		Exchange_Checkbox_Locked:SetCheck(0);
		Exchange_Locked_Button:SetText("Khóa");
	end
	
	--ð¯i phß½ng Ðích
	if( bIsOtherLocked == true ) then
		Exchange_Checkbox_other_Locked:SetCheck(1);
		Exchange_Other_Locked_Button:SetText("Ðã khóa");
	elseif ( bIsOtherLocked == false) then
		Exchange_Checkbox_other_Locked:SetCheck(0);
		Exchange_Other_Locked_Button:SetText("Chßa khóa");
	end
	
	--=======================
	--xØ lý süng v§t
	--chính mình Ðích
	Exchange_Self_PetList:ClearListBox();
	
	--local nNum = Exchange:GetPetNum("self");
	local nIndex = 0;
	for i=1, MAX_PET_NUM     do
		local szPetName = Exchange:EnumPet("self", i-1);
		if( szPetName ~= "" )then
			Exchange_Self_PetList:AddItem(szPetName, nIndex);
			g_nSelfPetID[nIndex] = i-1;
			nIndex = nIndex + 1;
		end
	end
	
	--ð¯i phß½ng Ðích
	Exchange_Other_PetList:ClearListBox();
	nIndex = 0;
	--local nNum = Exchange:GetPetNum("other");
	for i=1, MAX_PET_NUM      do
		local szPetName = Exchange:EnumPet("other", i-1);
		if( szPetName ~= "" )  then
			Exchange_Other_PetList:AddItem(szPetName, nIndex);
			g_nOtherPetID[nIndex] = i-1;
			nIndex = nIndex+1;
		end
	end

end

--===============================================
-- cØa s± ðóng cØa ch¤p hành    Hidden
--===============================================
function Exchange_Cancel()

	Exchange:ExchangeCancel();
	
	Exchange:CloseExchangeInfo()
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "Exchange");

end

--===============================================
-- ði¬m ðánh b¸ khóa
--===============================================
function Exchange_Lock_Button_Clicked()

	local nNowTickCount = Exchange:GetTickCount();
	local bSelfIsLock = Exchange:IsLocked("self");
	
	if (bSelfIsLock == true) then	    --????????????
		g_LastLockTime = nNowTickCount;		
	else                               --??????????
		if(g_LastLockTime >0 and (nNowTickCount - g_LastLockTime) < LOCK_TIME_DIFF) then
			Exchange_Checkbox_Locked:SetCheck(0);
			PushDebugMessage("#{JYTX_090303_1}");
			return;
		end
	end
	
	Exchange:LockExchange();
end


--===============================================
-- ði¬m ðánh giao d¸ch (ð°ng ý giao d¸ch)
--===============================================
function Trade_Accept_Button_Clicked()

	Trade_Accept_Button:Disable();
	Exchange:AcceptExchange();

end


--===============================================
-- Tá Khai ti«n tài ð¯i thoÕi khuông
--===============================================
function Exchange_Open_InputMoney_Clicked()

	Exchange:OpenPetFrame();

end

--===============================================
-- xóa bö lña ch÷n süng v§t
--===============================================
function Trade_DeletePet_Button_Clicked()
	
	local nIndex = Exchange_Self_PetList:GetFirstSelectItem();
	if(nIndex == -1)    then
		return ;
	end
	Exchange:DelSelectPet(g_nSelfPetID[nIndex]);
	
end 

--===============================================
-- hæu ki®n ði¬m ðánh
--===============================================
function Exchange_Other_PetList_RClick()
	local nIndex = Exchange_Other_PetList:GetFirstSelectItem();
	
	if(nIndex == -1) then
		return ;
	end
	
	Exchange:ViewPetDesc("other",g_nOtherPetID[nIndex]);
end

--===============================================
-- hæu ki®n ði¬m ðánh
--===============================================
function Exchange_Self_PetList_RClick()
	local nIndex = Exchange_Self_PetList:GetFirstSelectItem();

	if(nIndex == -1) then
		return ;
	end

	Exchange:ViewPetDesc("self",g_nSelfPetID[nIndex]);	
end

function ExchangeValidate_TimeReach1()
    PushDebugMessage("Giao d¸ch siêu khi, xin mµt l¥n næa giao d¸ch.");
    Exchange_Cancel();
    ExchangeValidate_StopWatch1:SetProperty("Timer", "-1");
end

function Exchange_Frame_On_ResetPos()
  Exchange_Frame:SetProperty("UnifiedPosition", g_Exchange_Frame_UnifiedPosition);
end
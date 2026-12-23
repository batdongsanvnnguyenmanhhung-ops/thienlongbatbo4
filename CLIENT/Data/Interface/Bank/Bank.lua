local g_InitiativeClose = 0;
local g_Bank_Frame_UnifiedPosition;
--tay nãi cñc kÏ ðánh s¯
local PACK_BUTTONS_NUM = 7;
local PACK_BUTTONS = {};

--ô vuông cñc kÏ ðánh s¯
local GRID_BUTTONS_NUM = 20;
local GRID_BUTTONS = {};

--thñc tª t×ng tay nãi có ô vuông s±
local nUsedGrid = {};

--trß¾c m£t Tá Khai thuê tß½ng
local g_CurrentRentBox = 1;

local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;

--===============================================
-- OnLoad()
--===============================================
function Bank_PreLoad()

	this:RegisterEvent("TOGLE_BANK",true);
	this:RegisterEvent("UPDATE_BANK",false);
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false);
		-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

	-- b¡t ð¥u sØa sang lÕi cùng kªt thúc sØa sang lÕi
	this:RegisterEvent("BEGIN_PACKUP_BANK",false)
	this:RegisterEvent("END_PACKUP_BANK",false)

	this:RegisterEvent("UI_COMMAND",true)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--????????

	this:RegisterEvent("BANK_TIMEINHERIT",true)
end

function Bank_OnLoad()

	GRID_BUTTONS[1]  = Bank_Item1;
	GRID_BUTTONS[2]  = Bank_Item2;
	GRID_BUTTONS[3]  = Bank_Item3;
	GRID_BUTTONS[4]  = Bank_Item4;
	GRID_BUTTONS[5]  = Bank_Item5;
	GRID_BUTTONS[6]  = Bank_Item6;
	GRID_BUTTONS[7]  = Bank_Item7;
	GRID_BUTTONS[8]  = Bank_Item8;
	GRID_BUTTONS[9]  = Bank_Item9;
	GRID_BUTTONS[10] = Bank_Item10;
	GRID_BUTTONS[11] = Bank_Item11;
	GRID_BUTTONS[12] = Bank_Item12;
	GRID_BUTTONS[13] = Bank_Item13;
	GRID_BUTTONS[14] = Bank_Item14;
	GRID_BUTTONS[15] = Bank_Item15;
	GRID_BUTTONS[16] = Bank_Item16;
	GRID_BUTTONS[17] = Bank_Item17;
	GRID_BUTTONS[18] = Bank_Item18;
	GRID_BUTTONS[19] = Bank_Item19;
	GRID_BUTTONS[20] = Bank_Item20;

	PACK_BUTTONS[1]  = Bank_patulousBox_1;
	PACK_BUTTONS[2]  = Bank_patulousBox_2;
	PACK_BUTTONS[3]  = Bank_patulousBox_3;
	PACK_BUTTONS[4]  = Bank_patulousBox_4;
	PACK_BUTTONS[5]  = Bank_patulousBox_5;
	PACK_BUTTONS[6]  = Bank_patulousBox_6;
	PACK_BUTTONS[7]  = Bank_patulousBox_7;
  g_Bank_Frame_UnifiedPosition=Bank_Frame:GetProperty("UnifiedPosition");

	Bank_Watch_Text:Hide()
	Bank_Watch:Hide()
end


--===============================================
-- OnEvent
--===============================================
function Bank_OnEvent(event)

	if(event == "TOGLE_BANK") then
		this:Show();
		g_InitiativeClose = 0;

		if(IsWindowShow("YouLongKa2")) then
		  CloseWindow("YouLongKa2", true);
		end

		if(IsWindowShow("Shop")) then
		  CloseWindow("Shop", true);
		end
		
		--quan tâm NPC
		objCared = Bank:GetNpcId();
		this:CareObject(objCared, 1, "Bank");

		for i=1, PACK_BUTTONS_NUM do
			PACK_BUTTONS[i]:Hide();
		end

		--nh§n ðßþc ðã có ðßþc thuê tß½ng cái s±
		local nRentNum = Bank:GetRentBoxNumEx();
		--thiªt trí ðã có ðßþc thuê tß½ng ð° tiêu
		for i=1, nRentNum do
			PACK_BUTTONS[i]:Show();
		end

		g_CurrentRentBox = 1;
		Bank_UpdateFrame(g_CurrentRentBox);

		Bank_DragTitle:SetText("#{INTERFACE_XML_82}");
		if objCared == -1 then
			Bank_DragTitle:SetText("#{VIPTQ_110908_10}");
		end

		if IsWindowShow("VIP_Shop") then
			CloseWindow("VIP_Shop", true)
		end

	elseif(event == "UPDATE_BANK" and this:IsVisible())  then
		Bank_UpdateFrame(g_CurrentRentBox);

	elseif (event == "OBJECT_CARED_EVENT") then

		if(tonumber(arg0) ~= objCared) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			g_InitiativeClose = 1;
			this:Hide();
			Bank:Close();
			--mµt khi ðóng cØa, t¡c thiªt trí Vi 0
			Bank_Watch:SetProperty("Timer", tostring(0))
			Bank_Watch_Text:Hide() --???????????
			Bank_Watch:Hide()

			--hüy bö quan tâm
			this:CareObject(objCared, 0, "Bank");
		end

	elseif ( event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible()) then
		Bank_UpdateFrame(g_CurrentRentBox);

	end
		-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		Bank_Frame_On_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Bank_Frame_On_ResetPos()

	--Disable'sØa sang lÕi'
	elseif ( event == "BEGIN_PACKUP_BANK" )   then
		Bank_Classify:Disable()
	--Enable'sØa sang lÕi'
	elseif ( event == "END_PACKUP_BANK" )	    then
		Bank_Classify:Enable()

	elseif ( event == "UI_COMMAND" ) and (arg0 == "201205152")  then
		if Get_XParam_INT(0) == 1 then  --?????????
			Bank_Watch:SetProperty("Timer", tostring(5*60))
			Bank_Watch:SetProperty("TextColor", "FF00FF00")
			Bank_Watch_Text:Show()
			Bank_Watch:Show()

		else  --???????????
			Bank_Watch_Text:Hide()
			Bank_Watch:Hide()
		end
	elseif (event == "BANK_TIMEINHERIT") and (arg0 == "3") then
		Bank_Watch:SetProperty("Timer", arg1)
		Bank_Watch:SetProperty("TextColor", "FF00FF00")
		Bank_Watch_Text:Show()
		Bank_Watch:Show()

	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		Bank_Close_Clicked()

	end
end

--===============================================
-- Bank_UpdateFrame
--===============================================
function Bank_UpdateFrame(nIndex)

		Bank:SetCurRentIndex(nIndex);
		for i=1, PACK_BUTTONS_NUM do
			if(i==nIndex) then
				PACK_BUTTONS[i]:SetPushed(1);
			else
				PACK_BUTTONS[i]:SetPushed(0);
			end
		end

		for i=1, GRID_BUTTONS_NUM do
			GRID_BUTTONS[i]:SetActionItem(-1);
			GRID_BUTTONS[i]:Enable();
		end


	--xØ lý ti«n tài
	local nMoney;
	local nGoldCoin;
	local nSilverCoin;
	local nCopperCoin;

	nMoney,nGoldCoin,nSilverCoin,nCopperCoin = Bank:GetBankMoney();
	Bank_Money:SetProperty("MoneyNumber", tostring(nMoney));

	--nh§n ðßþc này tay nãi có th¬ sØ døng ô vuông s±
	local nBeginIndex,nGridNum = Bank:GetRentBoxInfoEx(nIndex);

	--th¡p sáng này ðó có th¬ sØ døng ô vuông, trí bøi không th¬ sØ døng ô vuông
	for i=1, nGridNum do
		GRID_BUTTONS[i]:Show();
	end

	for i=nGridNum+1 ,GRID_BUTTONS_NUM do
		GRID_BUTTONS[i]:SetProperty("NormalImage","set:Common2 image:Unopened_Normal");
		GRID_BUTTONS[i]:SetProperty("Empty","False");
		--thiªt trí b¯n s×ng con s¯, toàn bµ thiªt trí Vi Không
		GRID_BUTTONS[i]:SetProperty("CornerChar","TopLeft ");
		GRID_BUTTONS[i]:SetProperty("CornerChar","TopRight ");
		GRID_BUTTONS[i]:SetProperty("CornerChar","BotLeft ");
		GRID_BUTTONS[i]:SetProperty("CornerChar","BotRight ");
		GRID_BUTTONS[i]:Disable();
	end

	--theo s¯ li®u trong ao sØ døng s¯ li®u ði«n nh§p tay nãi nµi v§t ph¦m
	local nTotalNum = GetActionNum("bankitem");

	local nActIndex = nBeginIndex;
	local i=1;
	local Lock_Flag = 0
	for i=1, nGridNum  do
		local theAction, bLocked = Bank:EnumItem(nActIndex);
		nActIndex = nActIndex+1;

		if theAction:GetID() ~= 0 then
			GRID_BUTTONS[i]:SetActionItem(theAction:GetID());
			if(bLocked == true) then
				GRID_BUTTONS[i]:Disable();
				Lock_Flag = 1
			else
				GRID_BUTTONS[i]:Enable();
			end
		else
			GRID_BUTTONS[i]:SetActionItem(-1);
		end
	end

	if Lock_Flag == 0 then
		Bank_Classify:Enable()
	else
		Bank_Classify:Disable()
	end

end

--===============================================
-- Tá Khai t°n ti­n ð¯i thoÕi khuông
--===============================================
function Bank_Save_Clicked()
	Bank:OpenSaveFrame();
end

--===============================================
-- Tá Khai l¤y ti«n ð¯i thoÕi khuông
--===============================================
function Bank_Get_Clicked()
	Bank:OpenGetFrame();
end


--===============================================
-- ði¬m ðánh thuê tß½ng thao tác
--===============================================
function Bank_patulousBox_Clicked(nIndex)

	g_CurrentRentBox = nIndex;

	Bank_UpdateFrame(nIndex);

end

--===============================================
-- ði¬m ðánh ðóng cØa
--===============================================
function Bank_Close_Clicked()
	if(g_InitiativeClose == 1)  then
		return;
	end

	this:CareObject(objCared, 0, "Bank");
	this:Hide();
	Bank:Close();
	--mµt khi ðóng cØa, t¡c thiªt trí Vi 0
	Bank_Watch:SetProperty("Timer", tostring(0))
	Bank_Watch_Text:Hide() --???????????
	Bank_Watch:Hide()
end

--Tá Khai ÐÕi ngân hàng
function Bank_ShowAll_Clicked()
	PushEvent("TOGLE_BIGBANK", Bank:GetNpcId())

	Bank:SetOpenWhichBank(1)

	local timewatch = Bank_Watch:GetProperty("Timer");
	local timecurrent = tonumber(timewatch)
	if(timecurrent == 0 or timecurrent < -1) then
		return
	end

	this:Hide()
	PushEvent("BANK_TIMEINHERIT", "2", timewatch);

end

--========================================================================
--
-- thiªt trí nh¸ c¤p m§t mã.
--
--========================================================================
function Bank_SuperPassword_Clicked()

		Player:SetSupperPassword();
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Bank_Frame_On_ResetPos()
  Bank_Frame:SetProperty("UnifiedPosition", g_Bank_Frame_UnifiedPosition);
end

function Bank_PackUp_Clicked()
	Bank:PackUpBank(g_CurrentRentBox)
end

function Bank_StopWatch_TimeOut()
	this:Hide();
	Bank:Close();
	PushDebugMessage("#{VIPTQ_110908_91}")
end

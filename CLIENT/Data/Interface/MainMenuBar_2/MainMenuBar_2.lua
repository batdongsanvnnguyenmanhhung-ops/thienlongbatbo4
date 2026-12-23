
local MAIN_2_BUTTONS = {};
local MAIN_2_BUTTON_NUM = 10;

local MAIN_2_ANIMATES = {};
local MAIN_2_ANIMATE_NUM = 10;
local MAIN_2_BUTTONS_TIMER = {};

local COMBOSKILL_2_FLASH_JUNIOR = {};
local COMBOSKILL_2_FLASH_SENIOR = {};

local g_IsShowDrawing = 0;
local g_TimerBZ = -1
local nIndexSk = -1
function MainMenuBar_2_PreLoad()
	this:RegisterEvent("OPEN_MENUBAR_2",true);
	this:RegisterEvent("CHANGE_BAR",true);
	this:RegisterEvent("CHAT_ADJUST_MOVE_CTL",false);
	this:RegisterEvent("ACTION_UPDATE",false);
	this:RegisterEvent("UNINSTALL_CHAT_ACTION_BAR2",true);
	this:RegisterEvent("CLEAR_CHAT_ACTION_BAR",true);
	this:RegisterEvent("FLASH_COMBOSKILL",true)
	this:RegisterEvent("UI_COMMAND",false)
	this:RegisterEvent("HIDE_THIS_UI",true)				-- ????
end

function MainMenuBar_2_OnLoad()
	MAIN_2_BUTTONS_TIMER[31] = Button_Action_SkillTime_31
	MAIN_2_BUTTONS_TIMER[32] = Button_Action_SkillTime_32
	MAIN_2_BUTTONS_TIMER[33] = Button_Action_SkillTime_33
	MAIN_2_BUTTONS_TIMER[34] = Button_Action_SkillTime_34
	MAIN_2_BUTTONS_TIMER[35] = Button_Action_SkillTime_35
	MAIN_2_BUTTONS_TIMER[36] = Button_Action_SkillTime_36
	MAIN_2_BUTTONS_TIMER[37] = Button_Action_SkillTime_37
	MAIN_2_BUTTONS_TIMER[38] = Button_Action_SkillTime_38
	MAIN_2_BUTTONS_TIMER[39] = Button_Action_SkillTime_39
	MAIN_2_BUTTONS_TIMER[40] = Button_Action_SkillTime_40

	COMBOSKILL_2_FLASH_JUNIOR[31] = MainMenuBar_2_Button1_junior_Flash
	COMBOSKILL_2_FLASH_JUNIOR[32] = MainMenuBar_2_Button2_junior_Flash
	COMBOSKILL_2_FLASH_JUNIOR[33] = MainMenuBar_2_Button3_junior_Flash
	COMBOSKILL_2_FLASH_JUNIOR[34] = MainMenuBar_2_Button4_junior_Flash
	COMBOSKILL_2_FLASH_JUNIOR[35] = MainMenuBar_2_Button5_junior_Flash
	COMBOSKILL_2_FLASH_JUNIOR[36] = MainMenuBar_2_Button6_junior_Flash
	COMBOSKILL_2_FLASH_JUNIOR[37] = MainMenuBar_2_Button7_junior_Flash
	COMBOSKILL_2_FLASH_JUNIOR[38] = MainMenuBar_2_Button8_junior_Flash
	COMBOSKILL_2_FLASH_JUNIOR[39] = MainMenuBar_2_Button9_junior_Flash
	COMBOSKILL_2_FLASH_JUNIOR[40] = MainMenuBar_2_Button10_junior_Flash
	
	COMBOSKILL_2_FLASH_SENIOR[31] = MainMenuBar_2_Button1_senior_Flash;
	COMBOSKILL_2_FLASH_SENIOR[32] = MainMenuBar_2_Button2_senior_Flash;
	COMBOSKILL_2_FLASH_SENIOR[33] = MainMenuBar_2_Button3_senior_Flash;
	COMBOSKILL_2_FLASH_SENIOR[34] = MainMenuBar_2_Button4_senior_Flash;
	COMBOSKILL_2_FLASH_SENIOR[35] = MainMenuBar_2_Button5_senior_Flash;
	COMBOSKILL_2_FLASH_SENIOR[36] = MainMenuBar_2_Button6_senior_Flash;
	COMBOSKILL_2_FLASH_SENIOR[37] = MainMenuBar_2_Button7_senior_Flash;
	COMBOSKILL_2_FLASH_SENIOR[38] = MainMenuBar_2_Button8_senior_Flash;
	COMBOSKILL_2_FLASH_SENIOR[39] = MainMenuBar_2_Button9_senior_Flash;
	COMBOSKILL_2_FLASH_SENIOR[40] = MainMenuBar_2_Button10_senior_Flash;

	
	MAIN_2_BUTTONS[31] = MainMenuBar_2_Button_Action1
	MAIN_2_BUTTONS[32] = MainMenuBar_2_Button_Action2
	MAIN_2_BUTTONS[33] = MainMenuBar_2_Button_Action3
	MAIN_2_BUTTONS[34] = MainMenuBar_2_Button_Action4
	MAIN_2_BUTTONS[35] = MainMenuBar_2_Button_Action5
	MAIN_2_BUTTONS[36] = MainMenuBar_2_Button_Action6
	MAIN_2_BUTTONS[37] = MainMenuBar_2_Button_Action7
	MAIN_2_BUTTONS[38] = MainMenuBar_2_Button_Action8
	MAIN_2_BUTTONS[39] = MainMenuBar_2_Button_Action9
	MAIN_2_BUTTONS[40] = MainMenuBar_2_Button_Action10

	MAIN_2_ANIMATES[31] = MainMenuBar_2_Button_Action1_Mask
	MAIN_2_ANIMATES[32] = MainMenuBar_2_Button_Action2_Mask
	MAIN_2_ANIMATES[33] = MainMenuBar_2_Button_Action3_Mask
	MAIN_2_ANIMATES[34] = MainMenuBar_2_Button_Action4_Mask
	MAIN_2_ANIMATES[35] = MainMenuBar_2_Button_Action5_Mask
	MAIN_2_ANIMATES[36] = MainMenuBar_2_Button_Action6_Mask
	MAIN_2_ANIMATES[37] = MainMenuBar_2_Button_Action7_Mask
	MAIN_2_ANIMATES[38] = MainMenuBar_2_Button_Action8_Mask
	MAIN_2_ANIMATES[39] = MainMenuBar_2_Button_Action9_Mask
	MAIN_2_ANIMATES[40] = MainMenuBar_2_Button_Action10_Mask
end


-- OnEvent
function MainMenuBar_2_OnEvent(event)
	if ( event == "OPEN_MENUBAR_2" ) then
		if arg0 == "1" then
			this:Show()
			MainMenuBar_2_PlayAnimate()
		else
			this:Hide()
		end
	elseif( event == "CHANGE_BAR" and arg0 == "mainreset") then	
		local count=tonumber(arg1)+2;
		for i=3,count do
			local nIndex=tonumber(eventTable[i]);
			if( nIndex >= 31 and nIndex <41 )  then			
				MAIN_2_BUTTONS[nIndex]:SetActionItem(-1);
				MAIN_2_BUTTONS[nIndex]:Bright();			
			end
			if nIndex > 30 and  nIndex <= 40 and MAIN_2_BUTTONS[nIndex]:IsVisible() then
			if 	COMBOSKILL_2_FLASH_JUNIOR[nIndex]:IsVisible() then
				COMBOSKILL_2_FLASH_JUNIOR[nIndex]:Hide()
			end
			if 	COMBOSKILL_2_FLASH_SENIOR[nIndex]:IsVisible() then
				COMBOSKILL_2_FLASH_SENIOR[nIndex]:Hide()
			end
		end		
		end
	-- bi¬u hi®n kinh nghi®m
	elseif( event == "CHANGE_BAR" and arg0 == "main") then
		if( tonumber(arg1) >= 31 and tonumber(arg1) <41 )  then
			local nIndex = tonumber(arg1) ;

			MAIN_2_BUTTONS[nIndex]:SetActionItem(tonumber(arg2));
			MAIN_2_BUTTONS[nIndex]:Bright();

			if arg3~=nil then

				local pet_num = tonumber(arg3);

				if pet_num >= 0 and pet_num < 6 then
					if Pet : IsPresent(pet_num) and Pet : GetIsFighting(pet_num) then
							MAIN_2_BUTTONS[nIndex]:Bright();
					else
							MAIN_2_BUTTONS[nIndex]:Gloom();
					end
				end
			end
		end
		local nIndex = tonumber(arg1)
		if nIndex > 30 and  nIndex <= 40 and MAIN_2_BUTTONS[nIndex]:IsVisible() then
			if 	COMBOSKILL_2_FLASH_JUNIOR[nIndex]:IsVisible() then
				COMBOSKILL_2_FLASH_JUNIOR[nIndex]:Hide()
			end
			if 	COMBOSKILL_2_FLASH_SENIOR[nIndex]:IsVisible() then
				COMBOSKILL_2_FLASH_SENIOR[nIndex]:Hide()
			end
		end		

	elseif (event == "CHAT_ADJUST_MOVE_CTL") then
		MainMenuBar_2_AdjustMoveCtl(arg0, arg1);

	elseif( event == "ACTION_UPDATE" ) then
		MainMenuBar_2_NewSkillStudy();

	-- tháo dÞ Song ngß¶i hßu nhàn ðµng tác bao khi, ð°ng th¶i xóa bö tha ðµng ðªn MainMenuBar_2 thßþng cái nút tin tÑc
	elseif (event == "UNINSTALL_CHAT_ACTION_BAR2") then
		MainMenuBar_2_UnInstallChatActionButton(tonumber(arg0));

	-- rØa sÕch quá th¶i hÕn Song ngß¶i hßu nhàn ðµng tác bao · chü thái ð½n thßþng cái nút
	elseif (event == "CLEAR_CHAT_ACTION_BAR") and (tostring(arg0)== "MainMenuBar_2") then
		MainMenuBar_2_ClearChatActionButton(tonumber(arg1), tonumber(arg2), tonumber(arg3));
	elseif event == "FLASH_COMBOSKILL" then
		local Index = tonumber(arg0)
		local flash = tonumber(arg1)
		
		if Index > 30 and Index <= 40 then
			MainmenuBar_2_UpdateComboFlash(Index, flash)
		end
	elseif ( event == "UI_COMMAND" ) and (arg0 == "20130527")  then
		local isShow,index = PutItemToMainmenuBar2(Get_XParam_INT(0))
		if isShow == 1 and (index>30 and index<=40) then
			--thêm ðµng bÑc tranh
			local fX = 0
    		local fY = 0
			local PosX = tonumber(MainMenuBar_2_Frame:GetProperty("AbsoluteXPosition"))
			local PosY = tonumber(MainMenuBar_2_Frame:GetProperty("AbsoluteYPosition"))
			fX, fY = this:GetChildOffset("MainMenuBar_2_Button_Action"..(index-30))
			local fH = tonumber(MAIN_2_BUTTONS[index]:GetProperty("AbsoluteHeight"))
			local fW = tonumber(MAIN_2_BUTTONS[index]:GetProperty("AbsoluteWidth"))
			fX = math.floor(tonumber(fX + PosX + (fW* 0.5)))
			fY = math.floor(tonumber(fY + PosY ))
			OpenFreshManGuideNew(1, fX, fY, fW, fH, 21, 0, "MainMenuBar_2")
			g_IsShowDrawing = 1;
		end
	elseif event == "HIDE_THIS_UI" then
		if this:IsVisible() then
			this:Hide()
		else
			this:Show()
		end
	end
end
function LuaGetButton_2nTimer(Index)
	local SkillID = LifeAbility : GetLifeAbility_Number(MAIN_2_BUTTONS[Index]:GetActionItem())
	local nTimer = DataPool:LuaFnGetSkillTime(SkillID)
	return nTimer
end
function Button_2_ActionTimer31()
	local nIndex = 31
	MAIN_2_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_2nTimer(nIndex)))
end
function Button_2_ActionTimer32()
	local nIndex = 32
	MAIN_2_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_2nTimer(nIndex)))
end
function Button_2_ActionTimer33()
	local nIndex = 33
	MAIN_2_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_2nTimer(nIndex)))
end
function Button_2_ActionTimer34()
	local nIndex = 34
	MAIN_2_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_2nTimer(nIndex)))
end
function Button_2_ActionTimer35()
	local nIndex = 35
	MAIN_2_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_2nTimer(nIndex)))
end
function Button_2_ActionTimer36()
	local nIndex = 36
	MAIN_2_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_2nTimer(nIndex)))
end
function Button_2_ActionTimer37()
	local nIndex = 37
	MAIN_2_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_2nTimer(nIndex)))
end
function Button_2_ActionTimer38()
	local nIndex = 38
	MAIN_2_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_2nTimer(nIndex)))
end
function Button_2_ActionTimer39()
	local nIndex = 39
	MAIN_2_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_2nTimer(nIndex)))
end
function Button_2_ActionTimer40()
	local nIndex = 40
	MAIN_2_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_2nTimer(nIndex)))
end	
function MainmenuBar_2_UpdateComboFlash(Index, flash)
	local nIndex = tonumber(Index)
	local nflash = tonumber(flash)
	if(nflash == 1) then
		if not COMBOSKILL_2_FLASH_JUNIOR[Index]:IsVisible() then
			COMBOSKILL_2_FLASH_JUNIOR[Index]:Show()
			COMBOSKILL_2_FLASH_SENIOR[Index]:Hide()
			local nLse = "Button_2_ActionTimer"..Index.."()"
			SetTimer("MainMenuBar_2", nLse, 100)
			MAIN_2_BUTTONS_TIMER[Index]:Show()
		end
		elseif (nflash == 2) then
			if not COMBOSKILL_2_FLASH_SENIOR[Index]:IsVisible() then
				COMBOSKILL_2_FLASH_JUNIOR[Index]:Hide()
				COMBOSKILL_2_FLASH_SENIOR[Index]:Show()
			end
		else
			COMBOSKILL_2_FLASH_JUNIOR[Index]:Hide()
			COMBOSKILL_2_FLASH_SENIOR[Index]:Hide()
			MAIN_2_BUTTONS_TIMER[Index]:Hide()
			local nLse = "Button_2_ActionTimer"..Index.."()"
			KillTimer(nLse)
		end	
end

function MainMenuBar_2_NewSkillStudy()
	for j=1,10 do
		MAIN_2_BUTTONS[j+30]:SetNewFlash();
	end
end

function MainMenuBar_2_Clicked(nIndex)
	if DataPool:IsCanDoAction() then
		MAIN_2_BUTTONS[nIndex]:DoAction();
		if g_IsShowDrawing == 1 then
			g_IsShowDrawing = 0
			if "MainMenuBar_2" == GetFreshManGuideOwner() then
				CloseFreshManGuide() 
			end
		end
	else
		PushDebugMessage("Các hÕ không ðßþc làm nhß v§y.")
		return;
	end
end

function MainMenuBar_2_AdjustMoveCtl( screenWidth, screenHeight )
	--local currWidth = MainMenuBar_2_Frame:GetProperty("AbsoluteWidth");
	--if(tonumber(screenWidth) < 1080) then
		--MainMenuBar_2_Frame:SetProperty("UnifiedXPosition", "{0.5,-" .. tonumber(currWidth)/2 .. "}");
	--else
		--MainMenuBar_2_Frame:SetProperty("UnifiedXPosition", "{0.0,546}"); --297+207
	--end
end

function MainMenuBar_2_PlayAnimate()
	for j=1,10 do
		MAIN_2_ANIMATES[j+30]:Show();
		MAIN_2_ANIMATES[j+30]:Play(true);
	end
end

function MainMenuBar_2_UnInstallChatActionButton(index)

	if (index < 0) or (index > 10) then
		return
	end

	-- nh§n ðßþc phäi tháo dÞ ðµng tác bao tin tÑc
	local actionID, actionValidDate, actionCount, actionMinIndex, actionType = DataPool : Get_RMB_ChatActionInfo(index);
	local realActionID = DataPool : Get_RMB_ChatActionRealID(actionID);
	if realActionID > 0 and actionCount > 0 and actionMinIndex > 0 and actionType > 0 then
		local tmpItem = -1
		-- thanh Không mau l© lan thßþng m²i mµt cái bao hàm ðµng tác bao cái nút tin tÑc
		for i = 1, MAIN_2_BUTTON_NUM do
			-- nh§n ðßþc trß¾c m£t ActionItem· ActionItemt±ng bi¬u trung ðánh s¯
		  tmpItem = MAIN_2_BUTTONS[i+30]:GetActionItem();
		  if (tmpItem ~= -1) then
		  	-- biªn|l¥n l¸ch trß¾c m£t ðµng tác bao trung m²i mµt cái ActionItem, nhìn xem hay không có cùng trß¾c m£t ActionItemIDb¢ng nhau Ðích.
		  	for j = 1, actionCount do
					local theAction = nil
					if actionType == 2 then
						theAction = Talk : EnumDoubleChatMood(actionMinIndex + j - 2);
					else 
						theAction = Talk : EnumChatMood(actionMinIndex + j - 2);
					end
					
					if (theAction:GetID() ~= 0) and (theAction:GetID() == tmpItem) then
						MAIN_2_BUTTONS[i+30] : SetActionItem(-1);								-- ??????ActionItem
						DataPool : UnInstall_RMB_ChatAction_BarItem(i+29);			-- ??MainMenuBar????ActionItem?????????DragName?				
					end
				end
		  end
		end
	end	

	-- tiªp theo xóa bö  FunctionBarRight m£t biên thßþng kh±ng ki®n
	DataPool : UnInstall_RMB_ChatAction(index , 3)

end

function MainMenuBar_2_ClearChatActionButton(index, nID, nData)

	if (index < 0) or (index > 10) then
		return
	end

	-- nh§n ðßþc phäi tháo dÞ ðµng tác bao tin tÑc
	local actionID, actionValidDate, actionCount, actionMinIndex, actionType = DataPool : Get_RMB_ChatActionInfo(index);
	--PushDebugMessage ("MainMenuBar_2 : actionID = "..actionID..", actionCount = "..actionCount..", actionMinIndex = "..actionMinIndex)
	local realActionID = DataPool : Get_RMB_ChatActionRealID(actionID)	
	if realActionID > 0 and actionCount > 0 and actionMinIndex > 0 and actionType > 0 then
		local tmpItem = -1
		-- thanh Không mau l© lan thßþng m²i mµt cái bao hàm ðµng tác bao cái nút tin tÑc
		for i = 1, MAIN_2_BUTTON_NUM do
			-- nh§n ðßþc trß¾c m£t ActionItem· ActionItemt±ng bi¬u trung ðánh s¯
		  tmpItem = MAIN_2_BUTTONS[i+30]:GetActionItem();
		  if (tmpItem ~= -1) then
		  	-- biªn|l¥n l¸ch trß¾c m£t ðµng tác bao trung m²i mµt cái ActionItem, nhìn xem hay không có cùng trß¾c m£t ActionItemIDb¢ng nhau Ðích.
		  	for j = 1, actionCount do
					local theAction = nil
					if actionType == 2 then
						theAction = Talk : EnumDoubleChatMood(actionMinIndex + j - 2);
					else 
						theAction = Talk : EnumChatMood(actionMinIndex + j - 2);
					end
					if (theAction:GetID() ~= 0) and (theAction:GetID() == tmpItem) then
						MAIN_2_BUTTONS[i+30] : SetActionItem(-1);								-- ??????ActionItem
						DataPool : UnInstall_RMB_ChatAction_BarItem(i+29);			-- ??MainMenuBar????ActionItem?????????DragName?				
					end
				end
		  end
		end
	end

	-- tiªp tøc rØa sÕch  FunctionBarRight m£t biên thßþng ðµng tác bao cái nút
	DataPool : Clear_ChatAction_Bar("FunctionBarRight", index, nID, nData);

end

local UPBAR_2_BUTTONS = {};
local COMBOSKILL_4_FLASH_JUNIOR = {};
local COMBOSKILL_4_FLASH_SENIOR = {};
local UPBAR_2_BUTTON_NUM = 10;
local MAIN_4_BUTTONS_TIMER = {}
;local g_TimerBZ = -1
local nIndexSk = -1

function MainMenuBar_4_PreLoad()
	this:RegisterEvent("CHANGE_BAR");
	this:RegisterEvent("ACTION_UPDATE");
	this:RegisterEvent("GE_UNINSTALL_CHAT_ACTION_BAR5");
	this:RegisterEvent("CLEAR_CHAT_ACTION_BAR");
	this:RegisterEvent("OPEN_UP_BAR_2");
	this:RegisterEvent("UI_COMMAND",true)
	this:RegisterEvent("FLASH_COMBOSKILL",true);
	this:RegisterEvent("HIDE_THIS_UI")				-- ????
end

function MainMenuBar_4_OnLoad()

	MAIN_4_BUTTONS_TIMER[71] = Button_Action_SkillTime_71
	MAIN_4_BUTTONS_TIMER[72] = Button_Action_SkillTime_72
	MAIN_4_BUTTONS_TIMER[73] = Button_Action_SkillTime_73
	MAIN_4_BUTTONS_TIMER[74] = Button_Action_SkillTime_74
	MAIN_4_BUTTONS_TIMER[75] = Button_Action_SkillTime_75
	MAIN_4_BUTTONS_TIMER[76] = Button_Action_SkillTime_76
	MAIN_4_BUTTONS_TIMER[77] = Button_Action_SkillTime_77
	MAIN_4_BUTTONS_TIMER[78] = Button_Action_SkillTime_78
	MAIN_4_BUTTONS_TIMER[79] = Button_Action_SkillTime_79
	MAIN_4_BUTTONS_TIMER[80] = Button_Action_SkillTime_80
	
	COMBOSKILL_4_FLASH_JUNIOR[71] = MainMenuBar_4_Button1_junior_Flash;
	COMBOSKILL_4_FLASH_JUNIOR[72] = MainMenuBar_4_Button2_junior_Flash;
	COMBOSKILL_4_FLASH_JUNIOR[73] = MainMenuBar_4_Button3_junior_Flash;
	COMBOSKILL_4_FLASH_JUNIOR[74] = MainMenuBar_4_Button4_junior_Flash;
	COMBOSKILL_4_FLASH_JUNIOR[75] = MainMenuBar_4_Button5_junior_Flash;
	COMBOSKILL_4_FLASH_JUNIOR[76] = MainMenuBar_4_Button6_junior_Flash;
	COMBOSKILL_4_FLASH_JUNIOR[77] = MainMenuBar_4_Button7_junior_Flash;
	COMBOSKILL_4_FLASH_JUNIOR[78] = MainMenuBar_4_Button8_junior_Flash;
	COMBOSKILL_4_FLASH_JUNIOR[79] = MainMenuBar_4_Button9_junior_Flash;
	COMBOSKILL_4_FLASH_JUNIOR[80] = MainMenuBar_4_Button10_junior_Flash;
	
	COMBOSKILL_4_FLASH_SENIOR[71] = MainMenuBar_4_Button1_senior_Flash;
	COMBOSKILL_4_FLASH_SENIOR[72] = MainMenuBar_4_Button2_senior_Flash;
	COMBOSKILL_4_FLASH_SENIOR[73] = MainMenuBar_4_Button3_senior_Flash;
	COMBOSKILL_4_FLASH_SENIOR[74] = MainMenuBar_4_Button4_senior_Flash;
	COMBOSKILL_4_FLASH_SENIOR[75] = MainMenuBar_4_Button5_senior_Flash;
	COMBOSKILL_4_FLASH_SENIOR[76] = MainMenuBar_4_Button6_senior_Flash;
	COMBOSKILL_4_FLASH_SENIOR[77] = MainMenuBar_4_Button7_senior_Flash;
	COMBOSKILL_4_FLASH_SENIOR[78] = MainMenuBar_4_Button8_senior_Flash;
	COMBOSKILL_4_FLASH_SENIOR[79] = MainMenuBar_4_Button9_senior_Flash;
	COMBOSKILL_4_FLASH_SENIOR[80] = MainMenuBar_4_Button10_senior_Flash;
	
	UPBAR_2_BUTTONS[71] = MainMenuBar_4_Button_Action1;
	UPBAR_2_BUTTONS[72] = MainMenuBar_4_Button_Action2;
	UPBAR_2_BUTTONS[73] = MainMenuBar_4_Button_Action3;
	UPBAR_2_BUTTONS[74] = MainMenuBar_4_Button_Action4;
	UPBAR_2_BUTTONS[75] = MainMenuBar_4_Button_Action5;
	UPBAR_2_BUTTONS[76] = MainMenuBar_4_Button_Action6;
	UPBAR_2_BUTTONS[77] = MainMenuBar_4_Button_Action7;
	UPBAR_2_BUTTONS[78] = MainMenuBar_4_Button_Action8;
	UPBAR_2_BUTTONS[79] = MainMenuBar_4_Button_Action9;
	UPBAR_2_BUTTONS[80] = MainMenuBar_4_Button_Action10;
end

function MainMenuBar_4_OnEvent(event)
	if( event == "CHANGE_BAR" and arg0 == "main") then
		if( tonumber(arg1) > 70 and tonumber(arg1) < 81 )  then
			local nIndex = tonumber(arg1) ;

			UPBAR_2_BUTTONS[nIndex] : SetActionItem(tonumber(arg2));
			UPBAR_2_BUTTONS[nIndex] : Bright();
			
			if arg3~=nil then
				
				local pet_num = tonumber(arg3);
				
				if pet_num >= 0 and pet_num < 6 then
					if Pet : IsPresent(pet_num) and Pet : GetIsFighting(pet_num) then
							UPBAR_2_BUTTONS[nIndex] : Bright();
					else
							UPBAR_2_BUTTONS[nIndex] : Gloom();
					end	
				end
			end
		end
		local nIndex = tonumber(arg1)
		if nIndex > 70 and  nIndex <= 80 and UPBAR_2_BUTTONS[nIndex]:IsVisible() then
			if 	COMBOSKILL_4_FLASH_JUNIOR[nIndex]:IsVisible() then
				COMBOSKILL_4_FLASH_JUNIOR[nIndex]:Hide()
			end
			if 	COMBOSKILL_4_FLASH_SENIOR[nIndex]:IsVisible() then
				COMBOSKILL_4_FLASH_SENIOR[nIndex]:Hide()
			end
		end		
	elseif( event == "CHANGE_BAR" and arg0 == "mainreset") then	
		local count=tonumber(arg1)+2;		
		for i=3,count do
			local nIndex=tonumber(eventTable[i]);
			if( nIndex > 70 and nIndex < 81 )  then			
				UPBAR_2_BUTTONS[nIndex] : SetActionItem(-1);
				UPBAR_2_BUTTONS[nIndex] : Bright();						
			end
			if nIndex > 70 and  nIndex <= 80 and UPBAR_2_BUTTONS[nIndex]:IsVisible() then
				if 	COMBOSKILL_4_FLASH_JUNIOR[nIndex]:IsVisible() then
					COMBOSKILL_4_FLASH_JUNIOR[nIndex]:Hide()
				end
				if 	COMBOSKILL_4_FLASH_SENIOR[nIndex]:IsVisible() then
					COMBOSKILL_4_FLASH_SENIOR[nIndex]:Hide()
				end
			end	
		end	
	elseif( event == "ACTION_UPDATE" ) then
		MainMenuBar_4_ActionUpdate()
			
	-- tháo dÞ Song ngß¶i hßu nhàn ðµng tác bao khi, ð°ng th¶i xóa bö tha ðµng ðªn MainMenuBar_4 thßþng cái nút tin tÑc	
	elseif (event == "GE_UNINSTALL_CHAT_ACTION_BAR5") then
		MainMenuBar_4_UnInstallChatActionButton(tonumber(arg0));

	-- rØa sÕch quá th¶i hÕn Song ngß¶i hßu nhàn ðµng tác bao · chü thái ð½n thßþng cái nút
	elseif (event == "CLEAR_CHAT_ACTION_BAR") and (tostring(arg0)== "MainMenuBar_4") then
		MainMenuBar_4_ClearChatActionButton(tonumber(arg1), tonumber(arg2), tonumber(arg3));
		
	elseif (event == "OPEN_UP_BAR_2" ) then
		if arg0 == "1" and arg1 == "UpBar2" then
			PushEvent( "SWITCH_MENU_BUTTON", 1 )
			this:Show()
		else
			PushEvent( "SWITCH_MENU_BUTTON", 0 )
			this:Hide()
		end
	elseif (event == "FLASH_COMBOSKILL") then
		local Index = tonumber(arg0)
		local flash = tonumber(arg1)
		
		if Index > 70 and Index <= 80 then
			MainmenuBar_4_UpdateComboFlash(Index, flash)
		end
		
	elseif event == "HIDE_THIS_UI" then
		if this:IsVisible() then
			this:Hide()
		else
			this:Show()
		end
	end
end
function LuaGetButton_4nTimer(Index)
	local SkillID = LifeAbility : GetLifeAbility_Number(UPBAR_2_BUTTONS[Index]:GetActionItem())
	local nTimer = DataPool:LuaFnGetSkillTime(SkillID)
	return nTimer
end
function Button_4_ActionTimer71()
	local nIndex = 71
	MAIN_4_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_4nTimer(nIndex)))
end
function Button_4_ActionTimer72()
	local nIndex = 72
	MAIN_4_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_4nTimer(nIndex)))
end
function Button_4_ActionTimer73()
	local nIndex = 73
	MAIN_4_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_4nTimer(nIndex)))
end
function Button_4_ActionTimer74()
	local nIndex = 74
	MAIN_4_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_4nTimer(nIndex)))
end
function Button_4_ActionTimer75()
	local nIndex = 75
	MAIN_4_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_4nTimer(nIndex)))
end
function Button_4_ActionTimer76()
	local nIndex = 76
	MAIN_4_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_4nTimer(nIndex)))
end
function Button_4_ActionTimer77()
	local nIndex = 77
	MAIN_4_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_4nTimer(nIndex)))
end
function Button_4_ActionTimer78()
	local nIndex = 78
	MAIN_4_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_4nTimer(nIndex)))
end
function Button_4_ActionTimer79()
	local nIndex = 79
	MAIN_4_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_4nTimer(nIndex)))
end
function Button_4_ActionTimer80()
	local nIndex = 80
	MAIN_4_BUTTONS_TIMER[nIndex]:SetText("#eaf0c14#Y"..tostring(LuaGetButton_4nTimer(nIndex)))
end	
function MainmenuBar_4_UpdateComboFlash(Index, flash)
	local nIndex = tonumber(Index)
	local nflash = tonumber(flash)
	if(nflash == 1) then
		if not COMBOSKILL_4_FLASH_JUNIOR[Index]:IsVisible() then
			COMBOSKILL_4_FLASH_JUNIOR[Index]:Show()
			COMBOSKILL_4_FLASH_SENIOR[Index]:Hide()
			local nLse = "Button_4_ActionTimer"..Index.."()"
			SetTimer("MainMenuBar_4", nLse, 100)
			MAIN_4_BUTTONS_TIMER[Index]:Show()
		end
		elseif (nflash == 2) then
			if not COMBOSKILL_4_FLASH_SENIOR[Index]:IsVisible() then
				COMBOSKILL_4_FLASH_JUNIOR[Index]:Hide()
				COMBOSKILL_4_FLASH_SENIOR[Index]:Show()
			end
		else
			COMBOSKILL_4_FLASH_JUNIOR[Index]:Hide()
			COMBOSKILL_4_FLASH_SENIOR[Index]:Hide()
			MAIN_4_BUTTONS_TIMER[Index]:Hide()
			local nLse = "Button_4_ActionTimer"..Index.."()"
			KillTimer(nLse)
		end	
end

function MainMenuBar_4_ActionUpdate()
	for j=1,UPBAR_2_BUTTON_NUM do
		UPBAR_2_BUTTONS[j+70]:SetNewFlash();
	end
end

function MainMenuBar_4_UnInstallChatActionButton(index)

	if (index < 0) or (index > 10) then
		return
	end

	-- nh§n ðßþc phäi tháo dÞ ðµng tác bao tin tÑc
	local actionID, actionValidDate, actionCount, actionMinIndex, actionType = DataPool : Get_RMB_ChatActionInfo(index);
	local realActionID = DataPool : Get_RMB_ChatActionRealID(actionID);
	if realActionID > 0 and actionCount > 0 and actionMinIndex > 0 and actionType > 0 then
		local tmpItem = -1
		-- thanh Không mau l© lan thßþng m²i mµt cái bao hàm ðµng tác bao cái nút tin tÑc
		for i = 1, UPBAR_2_BUTTON_NUM do
			-- nh§n ðßþc trß¾c m£t ActionItem· ActionItemt±ng bi¬u trung ðánh s¯
		  tmpItem = UPBAR_2_BUTTONS[i+70]:GetActionItem();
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
						UPBAR_2_BUTTONS[i+70] : SetActionItem(-1);				-- ??????ActionItem
						DataPool : UnInstall_RMB_ChatAction_BarItem(i+69);			-- ??MainMenuBar_4????ActionItem?????????DragName?
					end
				end
		  end
		end
	end	

	-- hoàn toàn tháo dÞ nên ðµng tác bao
	DataPool : UnInstall_RMB_ChatAction(index , 6)

end

function MainMenuBar_4_ClearChatActionButton(index, nID, nData)

	if (index < 0) or (index > 10) then
		return
	end

	-- nh§n ðßþc phäi tháo dÞ ðµng tác bao tin tÑc
	local actionID, actionValidDate, actionCount, actionMinIndex, actionType = DataPool : Get_RMB_ChatActionInfo(index);
	local realActionID = DataPool : Get_RMB_ChatActionRealID(actionID);
	if realActionID > 0 and actionCount > 0 and actionMinIndex > 0 and actionType > 0 then
		local tmpItem = -1
		-- thanh Không mau l© lan thßþng m²i mµt cái bao hàm ðµng tác bao cái nút tin tÑc
		for i = 1, UPBAR_2_BUTTON_NUM do
			-- nh§n ðßþc trß¾c m£t ActionItem· ActionItemt±ng bi¬u trung ðánh s¯
		  tmpItem = UPBAR_2_BUTTONS[i+70]:GetActionItem();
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
						UPBAR_2_BUTTONS[i+70] : SetActionItem(-1);							-- ??????ActionItem
						DataPool : UnInstall_RMB_ChatAction_BarItem(i+69);			-- ??MainMenuBar_4????ActionItem?????????DragName?
					end
				end
		  end
		end
	end

	-- thiªt trí hµ khách quä nhiên ðµng tác bao Tân s¯ li®u
	DataPool : Set_RMB_ChatAction(index, nID, nData);

end

function MainMenuBar_4_Clicked(nIndex)
	if DataPool:IsCanDoAction() then
		
		UPBAR_2_BUTTONS[nIndex]:DoAction();
	else
		PushDebugMessage("Các hÕ không ðßþc làm nhß v§y.")
		return;
	end
end
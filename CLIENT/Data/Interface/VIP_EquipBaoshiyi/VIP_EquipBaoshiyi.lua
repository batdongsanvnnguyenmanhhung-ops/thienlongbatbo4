--2015 VIP tùy thân di công nång  By YuanPeiLong
--local g_Object = -1;
--local objCared = -1;
local g_VIP_EquipBaoshiyi_Frame_UnifiedPosition;
local GEMSOURCE_BUTTONS = {}
local GEMDEST_BUTTONS = {}
local EQUIPITEM_SOURCE = -1
local EQUIPITEM_DEST = -1
--local EQUIPITEM_QIANKUNFU = -1
local bConfirm = -1
-- trang b¸ cho phép ðßþc khäm bäo thÕch loÕi hình bi¬u
local g_EquipGemTable = {}
local g_GemLevelTable = {}
local g_bClick = -1;
--local g_needFu = -1;
function VIP_EquipBaoshiyi_PreLoad()

	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("UPDATE_BAOSHIYI")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("MONEY_CHANGE_EX",false)
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false)
	this:RegisterEvent("BAOSHIYI_CLEAR")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)--TT:192064
end

function VIP_EquipBaoshiyi_OnLoad()
	GEMSOURCE_BUTTONS[1] = VIP_EquipBaoshiyi_Special_Button
	GEMSOURCE_BUTTONS[2] = VIP_EquipBaoshiyi_Special_Button1
	GEMSOURCE_BUTTONS[3] = VIP_EquipBaoshiyi_Special_Button2
	GEMSOURCE_BUTTONS[4] = VIP_EquipBaoshiyi_Special_Button3
	GEMSOURCE_BUTTONS[5] = VIP_EquipBaoshiyi_Special_Button4
	EQUIPITEM_SOURCE = -1;
	EQUIPITEM_DEST = -1;


	GEMDEST_BUTTONS[1] = VIP_EquipBaoshiyi_Special_Button5
	GEMDEST_BUTTONS[2] = VIP_EquipBaoshiyi_Special_Button6
	GEMDEST_BUTTONS[3] = VIP_EquipBaoshiyi_Special_Button7
	GEMDEST_BUTTONS[4] = VIP_EquipBaoshiyi_Special_Button8
	GEMDEST_BUTTONS[5] = VIP_EquipBaoshiyi_Special_Button9
	--QIANKUNFU_BUTTON = VIP_EquipBaoshiyi_Special_ButtonM
	g_VIP_EquipBaoshiyi_Frame_UnifiedPosition = VIP_EquipBaoshiyi_Frame:GetProperty("UnifiedPosition");
	--VIP_EquipBaoshiyi_huifu : Disable()
	VIP_EquipBaoshiyi_zhuanyi : Enable()
	VIP_EquipBaoshiyi_zhuanyi : SetText("#{BSQKY_20110506_05}")
	g_EquipGemTable[0] = { 1, 2, 3, 4, 6, 7, 8, 9, 21, 26 }
	g_EquipGemTable[1] = { 11, 12, 13, 14, 16, 17, 18, 19 }
	g_EquipGemTable[2] = { 11, 12, 13, 14, 16, 17, 18, 19 }
	g_EquipGemTable[3] = { 11, 12, 13, 14, 16, 17, 18, 19 }
	g_EquipGemTable[4] = { 11, 12, 13, 14, 16, 17, 18, 19 }
	g_EquipGemTable[5] = { 11, 12, 13, 14, 16, 17, 18, 19 }
	g_EquipGemTable[6] = { 1, 2, 3, 4, 6, 7, 8, 9, 21, 26 }
	g_EquipGemTable[7] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 26 }
	g_EquipGemTable[11] = { 1, 2, 3, 4, 6, 7, 8, 9, 21, 26 }
	g_EquipGemTable[12] = { 1, 2, 3, 4, 6, 7, 8, 9, 21, 26 }
	g_EquipGemTable[13] = { 1, 2, 3, 4, 6, 7, 8, 9, 21, 26 }
	g_EquipGemTable[14] = { 1, 2, 3, 4, 6, 7, 8, 9, 21, 26 }
	g_EquipGemTable[15] = { 11, 12, 13, 14, 16, 17, 18, 19 }
	g_EquipGemTable[17] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 26 }
	g_EquipGemTable[18] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 26 }
	g_EquipGemTable[19] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 26 }
	g_EquipGemTable[20] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21 }
	g_EquipGemTable[21] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 26 }
	g_EquipGemTable[23] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 26 }
	g_GemLevelTable[1] = 2
	g_GemLevelTable[2] = 3
	g_GemLevelTable[3] = 6
	g_GemLevelTable[4] = 8
	g_GemLevelTable[5] = 24
	g_GemLevelTable[6] = 29
	g_GemLevelTable[7] = 34
	g_GemLevelTable[8] = 39
	g_GemLevelTable[9] = 44
	--EQUIPITEM_QIANKUNFU = 30900104
end


function VIP_EquipBaoshiyi_OnEvent(event)
	-- if (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		-- if(tonumber(arg0) ~= objCared) then
			-- return;
		-- end
		
		-- --nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		-- if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			
			-- --hüy bö quan tâm
			-- VIP_EquipBaoshiyi_Cancel_Clicked()
		-- end

	--elseif ( event == "UI_COMMAND" and tonumber(arg0)== 98760001 ) then
	if ( event == "UI_COMMAND" and tonumber(arg0)== 98760001 ) then
		VIP_EquipBaoshiyi_Close();

			local GemUnionPos = Variable:GetVariable("2014SuiShenUnionPos");
			if(GemUnionPos ~= nil) then
				VIP_EquipBaoshiyi_Frame:SetProperty("UnifiedPosition", GemUnionPos);
			end
			VIP_EquipBaoshiyi_FenYe1:SetCheck(1)		
		
		this:Show();
		VIP_EquipBaoshiyi_OnShown();
		--objCared = -1;
		--local xx = Get_XParam_INT(0);
		--objCared = DataPool : GetNPCIDByServerID(xx);
		--if objCared == -1 then
		--		return;
		--end
		--BeginCareObject_EquipBaoshiyi(objCared)
		return
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide()
	elseif ( event == "UI_COMMAND" and arg0 == "201107281" and this:IsVisible() ) then
		VIP_EquipBaoshiyi_Update(0, tonumber(arg1));

--------------------------------------------------
	elseif ( event == "PACKAGE_ITEM_CHANGED_EX" ) then
   return
	elseif (event == "MONEY_CHANGE_EX") then
		VIP_EquipBaoshiyi_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	elseif (event == "MONEYJZ_CHANGE_EX") then
		VIP_EquipBaoshiyi_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ"))); --zchw
		
	elseif (event == "ADJEST_UI_POS" ) then
		VIP_EquipBaoshiyi_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		VIP_EquipBaoshiyi_Frame_On_ResetPos()
	elseif (event == "BAOSHIYI_CLEAR") then
		VIP_EquipBaoshiyi_Clear();
	end

end

function VIP_EquipBaoshiyi_OnShown()
	VIP_EquipBaoshiyi_Clear();
	VIP_EquipBaoshiyi_zhuanyi : Enable()
	VIP_EquipBaoshiyi_zhuanyi : SetText("#{BSQKY_20110506_05}")
	g_bClick = 0
	--VIP_EquipBaoshiyi_huifu : Disable()
	VIP_EquipBaoshiyi_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	VIP_EquipBaoshiyi_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ"))); --zchw
end

function VIP_EquipBaoshiyi_Clear()
	VIP_EquipBaoshiyi_NeedMoney:SetProperty("MoneyNumber", tostring(0));
	--VIP_EquipBaoshiyi_SpecialM_Info : SetText("#{BSQKY_20110506_36}")
	VIP_EquipBaoshiyi_zhuanyi : SetText("#{BSQKY_20110506_05}")
	g_bClick = 0
	--g_needFu = -1
	if (EQUIPITEM_SOURCE ~= -1) then
		GEMSOURCE_BUTTONS[1]:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(EQUIPITEM_SOURCE,0);
		EQUIPITEM_SOURCE = -1
	end
	for i=2,5 do 
		GEMSOURCE_BUTTONS[i]:SetActionItem(-1);
	end
	if (EQUIPITEM_DEST ~= -1) then
		GEMDEST_BUTTONS[1]:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(EQUIPITEM_DEST,0);
		EQUIPITEM_DEST = -1
	end
	for i=2,5 do 
		GEMDEST_BUTTONS[i]:SetActionItem(-1);
	end
	--if (EQUIPITEM_QIANKUNFU ~= -1) then
	--	QIANKUNFU_BUTTON:SetActionItem(-1);
	--	LifeAbility : Lock_Packet_Item(EQUIPITEM_QIANKUNFU,0);
	--	EQUIPITEM_QIANKUNFU = -1
	--end
	bConfirm = -1
end

function VIP_EquipBaoshiyi_Update(UI_index, Item_index)
	local i_index = tonumber(Item_index)
	local ui_index = tonumber(UI_index)
	if ui_index < 0 or ui_index > 2 then
		return
	end
	local theAction = EnumAction(i_index, "packageitem");
	
	VIP_EquipBaoshiyi_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	VIP_EquipBaoshiyi_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	local uiPos = -1;
	local gem_count = 0
	if ui_index ~= 3 then
		gem_count = LifeAbility : GetEquip_GemCount(i_index);
		if gem_count > 4 or gem_count == -1 then
			return
		end
		bConfirm = -1
		g_bClick = 0
		VIP_EquipBaoshiyi_zhuanyi : SetText("#{BSQKY_20110506_05}")
		--trang phøc m¯t không th¬ thao tác
		local equippoint = LifeAbility : Get_Equip_Point(i_index);
		if (not g_EquipGemTable[equippoint]) or (equippoint == 16) then
			PushDebugMessage("#{BSQKY_20110506_30}")
			return
		end
		
		--tôn môn trang b¸ tÕm th¶i ðóng cØa
		if equippoint == 23 then
			PushDebugMessage("#{XWXT_230825_22}")
			return
		end
	end
	if theAction:GetID() ~= 0 then
		--Trùng Lâu không th¬ thao tác
		--liubo2012. 8. 24 TT121918  Trùng Lâu có th¬ thao tác 
		--if PlayerPackage : GetItemTableIndex( i_index ) == 10420088 or
		--	 PlayerPackage : GetItemTableIndex( i_index ) == 10420089 or
		--	 PlayerPackage : GetItemTableIndex( i_index ) == 10420090 or
		--	 PlayerPackage : GetItemTableIndex( i_index ) == 10422016 or
		--	 PlayerPackage : GetItemTableIndex( i_index ) == 10422149 or
		--	 PlayerPackage : GetItemTableIndex( i_index ) == 10422150 or
		--	 PlayerPackage : GetItemTableIndex( i_index ) == 10422155 or
		--	 PlayerPackage : GetItemTableIndex( i_index ) == 10423024 or 
		--	 PlayerPackage : GetItemTableIndex( i_index ) == 10423025 or 
		--	 PlayerPackage : GetItemTableIndex( i_index ) == 10423026 or 
		--	 PlayerPackage : GetItemTableIndex( i_index ) == 10423064 or
		--	 PlayerPackage : GetItemTableIndex( i_index ) == 10420093 or		--Tân tång không buµc ð¸nh ðích thñc Trùng Lâu Li®m, tuy r¢ng b¸ chú thích, cûng viªt thßþng phäi không; LoÕi này chú thích ðiªu s¯ hi®u ån kh¾p, ngàn vÕn l¥n ð×ng buông ra, ðªn tiªp sau lÕi gia tång r°i r¤t nhi«u Trùng Lâu IDÐích
		--	 PlayerPackage : GetItemTableIndex( i_index ) == 10420091 then
		--		PushDebugMessage("#{BSQKY_20110506_29}")
		--		return
		--end
		if ui_index == 0 then
			if EQUIPITEM_SOURCE == -1 then
				if gem_count < 1 then
					PushDebugMessage("#{BSQKY_20110506_13}")
					return
				end
				GEMSOURCE_BUTTONS[1]:SetActionItem(theAction:GetID());
				LifeAbility : Lock_Packet_Item(i_index,1);
				EQUIPITEM_SOURCE = i_index;
				uiPos = 1;
				--return
			--end
			else
				if EQUIPITEM_DEST ~= -1 then
					LifeAbility : Lock_Packet_Item(EQUIPITEM_DEST,0);
				end
				GEMDEST_BUTTONS[1]:SetActionItem(theAction:GetID());
				LifeAbility : Lock_Packet_Item(i_index,1);
				EQUIPITEM_DEST = i_index;
				uiPos = 2;
			end
		elseif ui_index == 1 then
			if gem_count < 1 then
				PushDebugMessage("#{BSQKY_20110506_13}")
				return
			end
			if EQUIPITEM_SOURCE ~= -1 then
				LifeAbility : Lock_Packet_Item(EQUIPITEM_SOURCE,0);
			end
			GEMSOURCE_BUTTONS[1]:SetActionItem(theAction:GetID());
			LifeAbility : Lock_Packet_Item(i_index,1);
			EQUIPITEM_SOURCE = i_index;
			uiPos = 1;
		elseif ui_index == 2 then
			if EQUIPITEM_DEST ~= -1 then
				LifeAbility : Lock_Packet_Item(EQUIPITEM_DEST,0);
			end
			GEMDEST_BUTTONS[1]:SetActionItem(theAction:GetID());
			LifeAbility : Lock_Packet_Item(i_index,1);
			EQUIPITEM_DEST = i_index;
			uiPos = 2;
		--elseif ui_index == 3 then-- bäo thÕch Càn Khôn phù
		--	if PlayerPackage : GetItemTableIndex( i_index ) ~= 30900104 then
		--		PushDebugMessage("#{BSQKY_20110506_26}")
		--		return
		--	end
			
		--	if EQUIPITEM_QIANKUNFU ~= -1 then
		--			LifeAbility : Lock_Packet_Item(EQUIPITEM_QIANKUNFU,0);
		--	end
		--	QIANKUNFU_BUTTON:SetActionItem(theAction:GetID());
		--	LifeAbility : Lock_Packet_Item(i_index,1);
		--	EQUIPITEM_QIANKUNFU = i_index
		end
		VIP_EquipBaoshiyi_NeedMoney:SetProperty("MoneyNumber", tostring(100000));
		if uiPos == 1 then--???????????
			if not LifeAbility:SplitGem_Update(i_index) then
				for i=1,4 do
					GEMSOURCE_BUTTONS[i+1] : SetActionItem(-1)
					GEMSOURCE_BUTTONS[i+1] : Gloom();
				end
			else
				local ActionID,nItemID
				--local needFu = 0;
				for i=1,4 do
					nItemID = LifeAbility : GetSplitGem_Gem (i-1);
					if nItemID ~= -1 then
						ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
						GEMSOURCE_BUTTONS[i+1] : SetActionItem(ActionID);
						--GEMSOURCE_BUTTONS[i+1] : Gloom();
						--local gemLevel = LifeAbility : GetEquip_GemLevel(EQUIPITEM_SOURCE, i -1)
						--if gemLevel > 0 and gemLevel < 10 then
							--needFu = needFu + g_GemLevelTable[gemLevel]
						--end
						--if needFu > 0 then
							--local Msg = string.format( "#{BSQKY_20110506_37}%d#{BSQKY_20110506_38}", tonumber(needFu))
							--VIP_EquipBaoshiyi_SpecialM_Info : SetText(Msg)
							--g_needFu = needFu
						--end
					else
						GEMSOURCE_BUTTONS[i+1] : SetActionItem(-1)
						GEMSOURCE_BUTTONS[i+1] : Gloom();
					end
				end
				--for i=gem_count+1,4 do
				--	GEMSOURCE_BUTTONS[i+1] : SetActionItem(-1)
				--	GEMSOURCE_BUTTONS[i+1] : Gloom();
				--end
			end
			if EQUIPITEM_DEST ~= -1 then
				if not LifeAbility:Baoshiyi_Update(EQUIPITEM_DEST) then
					for i=1,4 do
						GEMDEST_BUTTONS[i+1] : SetActionItem(-1)
						GEMDEST_BUTTONS[i+1] : Gloom();
					end
				else
					local ActionID,nItemID
			
					for i=1,4 do
						nItemID = LifeAbility : Baoshiyi_Gem (i-1);
						if nItemID ~= -1 then
							ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
							GEMDEST_BUTTONS[i+1] : SetActionItem(ActionID);
							GEMDEST_BUTTONS[i+1] : Bright();
						else
							GEMDEST_BUTTONS[i+1] : SetActionItem(-1)
							GEMDEST_BUTTONS[i+1] : Gloom();
						end
					end
					--for i=gem_count+1,4 do
					--	GEMDEST_BUTTONS[i+1] : SetActionItem(-1)
					--	GEMDEST_BUTTONS[i+1] : Gloom();
					--end
				end
			end
		elseif uiPos == 2 then--??????????
			if not LifeAbility:Baoshiyi_Update(i_index) then
				for i=1,4 do
					GEMDEST_BUTTONS[i+1] : SetActionItem(-1)
					GEMDEST_BUTTONS[i+1] : Gloom();
				end
			else
				local ActionID,nItemID
		
				for i=1,4 do
					nItemID = LifeAbility : Baoshiyi_Gem (i-1);
					if nItemID ~= -1 then
						ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
						GEMDEST_BUTTONS[i+1] : SetActionItem(ActionID);
						GEMDEST_BUTTONS[i+1] : Bright();
					else
						GEMDEST_BUTTONS[i+1] : SetActionItem(-1)
						GEMDEST_BUTTONS[i+1] : Gloom();
					end
				end
				--for i=gem_count+1,4 do
				--	GEMDEST_BUTTONS[i+1] : SetActionItem(-1)
				--	GEMDEST_BUTTONS[i+1] : Gloom();
				--end
			end
			if EQUIPITEM_SOURCE ~= -1 then
				if not LifeAbility:SplitGem_Update(EQUIPITEM_SOURCE) then
					for i=1,4 do
						GEMSOURCE_BUTTONS[i+1] : SetActionItem(-1)
						GEMSOURCE_BUTTONS[i+1] : Gloom();
					end
				else
					local ActionID,nItemID
			
					for i=1,4 do
						nItemID = LifeAbility : GetSplitGem_Gem (i-1);
						if nItemID ~= -1 then
							ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
							GEMSOURCE_BUTTONS[i+1] : SetActionItem(ActionID);
							--GEMSOURCE_BUTTONS[i+1] : Gloom();
						else
							GEMSOURCE_BUTTONS[i+1] : SetActionItem(-1)
							GEMSOURCE_BUTTONS[i+1] : Gloom();
						end
					end
					--for i=gem_count+1,4 do
					--	GEMSOURCE_BUTTONS[i+1] : SetActionItem(-1)
					--	GEMSOURCE_BUTTONS[i+1] : Gloom();
					--end
				end
			end
		end
	else
	end

end

function VIP_EquipBaoshiyi_Resume_Equip(nIndex)
	if nIndex < 1 or nIndex > 3 then
		return
	end
	VIP_EquipBaoshiyi_NeedMoney:SetProperty("MoneyNumber", tostring(0));
	--VIP_EquipBaoshiyi_huifu : Disable()
	--VIP_EquipBaoshiyi_zhuanyi : Enable()
	if nIndex == 1 and (EQUIPITEM_SOURCE ~= -1) then
		GEMSOURCE_BUTTONS[1]:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(EQUIPITEM_SOURCE,0);
		EQUIPITEM_SOURCE = -1
		for i=2,5 do 
			GEMSOURCE_BUTTONS[i]:SetActionItem(-1);
		end
		if EQUIPITEM_DEST ~= -1 then
			VIP_EquipBaoshiyi_Update(2, EQUIPITEM_DEST)
		end
		g_bClick = 0
		VIP_EquipBaoshiyi_zhuanyi : SetText("#{BSQKY_20110506_05}")
		--VIP_EquipBaoshiyi_SpecialM_Info : SetText("#{BSQKY_20110506_36}")
	elseif nIndex == 2 and (EQUIPITEM_DEST ~= -1) then
		GEMDEST_BUTTONS[1]:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(EQUIPITEM_DEST,0);
		EQUIPITEM_DEST = -1
		for i=2,5 do 
			GEMDEST_BUTTONS[i]:SetActionItem(-1);
		end
		if EQUIPITEM_SOURCE ~= -1 then
			VIP_EquipBaoshiyi_Update(1, EQUIPITEM_SOURCE)
		end
		g_bClick = 0
		VIP_EquipBaoshiyi_zhuanyi : SetText("#{BSQKY_20110506_05}")
	--elseif nIndex == 3 and (EQUIPITEM_QIANKUNFU ~= -1) then
	--	QIANKUNFU_BUTTON:SetActionItem(-1);
	--	LifeAbility : Lock_Packet_Item(EQUIPITEM_QIANKUNFU,0);
	--	EQUIPITEM_QIANKUNFU = -1
	end
end

function VIP_EquipBaoshiyi_UpdateButton()
	local ActionID,nItemID
	for i=1,4 do
		nItemID = LifeAbility : GetSplitGem_Gem (i-1);
		if nItemID ~= -1 then
			ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
			if ActionID and ActionID ~= -1 then
				GEMSOURCE_BUTTONS[i+1] : SetActionItem(ActionID);
			end
		else
			GEMSOURCE_BUTTONS[i+1] : SetActionItem(-1)
			GEMSOURCE_BUTTONS[i+1] : Gloom();
		end
	end
	for i=1,4 do
		nItemID = LifeAbility : Baoshiyi_Gem(i-1);
		if nItemID ~= -1 then
			ActionID = DataPool:EnumPlayerMission_ItemAction(nItemID);
			if ActionID and ActionID ~= -1 then
				GEMDEST_BUTTONS[i+1] : SetActionItem(ActionID);
				GEMDEST_BUTTONS[i+1] : Bright();
			end
		else
			GEMDEST_BUTTONS[i+1] : SetActionItem(-1)
			GEMDEST_BUTTONS[i+1] : Gloom();
		end
	end
end
function VIP_EquipBaoshiyi_Check()
	if EQUIPITEM_SOURCE == -1 then
		PushDebugMessage("#{BSQKY_20110506_04}")
		return 0
	end
	if EQUIPITEM_DEST == -1 then
		PushDebugMessage("#{BSQKY_20110506_08}")
		return 0
	end
	--if EQUIPITEM_QIANKUNFU == -1 then
	--	PushDebugMessage("#{BSQKY_20110506_26}")
	--	return 0
	--end
	--if PlayerPackage:GetBagItemNum(EQUIPITEM_QIANKUNFU) < g_needFu then
	--if PlayerPackage:CountAvailableItemByIDTable(tonumber(EQUIPITEM_QIANKUNFU)) < g_needFu then
	--	PushDebugMessage("#{BSQKY_20110506_39}")
	--	return 0
	--end
	
	local equippointSrc = LifeAbility : Get_Equip_Point(EQUIPITEM_SOURCE);
	if (not g_EquipGemTable[equippointSrc]) or (equippointSrc == 16) then
		PushDebugMessage("#{BSQKY_20110506_30}")
		return
	end
	local equippointDst = LifeAbility : Get_Equip_Point(EQUIPITEM_DEST);
	if (not g_EquipGemTable[equippointDst]) or (equippointDst == 16) then
		PushDebugMessage("#{BSQKY_20110506_30}")
		return
	end
	
	local gem_count = LifeAbility : GetEquip_GemCount(EQUIPITEM_SOURCE);
	if gem_count > 4 then
		return 0
	end
	local hole_count = LifeAbility : GetEquip_HoleCount(EQUIPITEM_DEST);
	local gemdest_count = LifeAbility : GetEquip_GemCount(EQUIPITEM_DEST);
	
	local nItemIDSrc = -1
	local nItemIDDest = -1
	for i=1,4 do
		nItemIDSrc = LifeAbility : GetSplitGem_Gem (i-1);
		nItemIDDest = LifeAbility : Baoshiyi_Gem (i-1);
		if (nItemIDSrc ~= -1) then
			if (i > hole_count) then
				PushDebugMessage("#{BSQKY_20110506_16}")
				return 0
			end
			if nItemIDDest ~= -1 then
				PushDebugMessage("#{BSQKY_20110506_17}")
				return 0
			end
			-- n½i này c¥n ði«u chïnh mµt chút, chï c¥n phán ðoán EquipSrcti«n ba kh±ng cùng EquipDestti«n ba kh±ng hay không có l£p lÕi
			local gemType = LifeAbility : Baoshiyi_GetGemType(EQUIPITEM_SOURCE, i-1)
			if ( i < 4 ) then
				local cando = LifeAbility : Can_Enchase(EQUIPITEM_DEST, i - 1);--nItemIDSrc
				if cando == false then
					PushDebugMessage("#{BSQKY_20110506_18}")
					return 0
				end
				-- ðßþc lo l¡ng møc tiêu trang b¸ thñc tª khoan s¯ lßþng, có th¬ không có ðánh ðü ti«n 3 cái
				local nMaxSlot = math.min( 3, hole_count );
				for k=1, nMaxSlot do
					local gemTypeDst = LifeAbility : Baoshiyi_GetGemType(EQUIPITEM_DEST, k-1)
					if gemTypeDst ~= -1 and gemTypeDst == gemType then
						PushDebugMessage("#{BSQKY_20110506_19}")
						return 0
					end
				end
				--PushDebugMessage(tostring(gemType)..tostring(equippointDst))
				local passFlag = 0
				for i, gt in g_EquipGemTable[equippointDst] do
					if gt == gemType then
						passFlag = 1
						break
					end
				end
				--PushDebugMessage(tostring(passFlag)..tostring(equippointDst))
				if passFlag == 0 then
					PushDebugMessage("#{BSQKY_20110506_18}")
					return 0
				end
			end
		end
	end
	if hole_count - gemdest_count < gem_count then--??????????????????????
		PushDebugMessage("#{BSQKY_20110506_16}")
		return 0
	end
	return 1
end
function VIP_EquipBaoshiyi_Zhuanyi_Clicked()
	if g_bClick ~= 1 then
		if VIP_EquipBaoshiyi_Check() ~= 1 then
			return
		end
		for i=1,4 do
			LifeAbility : Baoshiyi_SetGemByIndex(i-1, i-1, 0)
		end
		VIP_EquipBaoshiyi_UpdateButton()
		--VIP_EquipBaoshiyi_huifu : Enable()
		--VIP_EquipBaoshiyi_zhuanyi : Disable()
		VIP_EquipBaoshiyi_zhuanyi : SetText("#{BSQKY_20110506_06}")
		g_bClick = 1
	else
		VIP_EquipBaoshiyi_zhuanyi : SetText("#{BSQKY_20110506_05}")
		VIP_EquipBaoshiyi_Update(1, EQUIPITEM_SOURCE)
		VIP_EquipBaoshiyi_Update(2, EQUIPITEM_DEST)
		g_bClick = 0
	end
end

function VIP_EquipBaoshiyi_Huifu_Clicked()
	if EQUIPITEM_SOURCE == -1 then
		VIP_EquipBaoshiyi_huifu : Disable()
		return
	end
	local gem_count = LifeAbility : GetEquip_GemCount(EQUIPITEM_SOURCE);
	if gem_count > 4 then
		VIP_EquipBaoshiyi_huifu : Disable()
		return
	end
	--for i=1,4 do
	--	LifeAbility : Baoshiyi_SetGemByIndex(i-1, i-1, 1)
	--end
	--VIP_EquipBaoshiyi_UpdateButton()
	VIP_EquipBaoshiyi_Update(1, EQUIPITEM_SOURCE)
	VIP_EquipBaoshiyi_Update(2, EQUIPITEM_DEST)
	VIP_EquipBaoshiyi_huifu : Disable()
	VIP_EquipBaoshiyi_zhuanyi : Enable()
end

function VIP_EquipBaoshiyi_Buttons_Clicked()

	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ 2012. 6. 12-LIUBO
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then			
		return
	end
	-- phán ðoán hay không Vi an toàn th¶i gian 2012. 6. 12-LIUBO
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZYXT_120528_16}")
		return
	end
	
	if VIP_EquipBaoshiyi_Check() ~= 1 then
		return
	end
	--if EQUIPITEM_QIANKUNFU == -1 then
	--	PushDebugMessage("#{BSQKY_20110506_26}")
	--	return
	--end
--	if PlayerPackage:CountAvailableItemByIDTable(tonumber(EQUIPITEM_QIANKUNFU)) + PlayerPackage:CountAvailableItemByIDTable(30900114) < g_needFu then
--		local bCheck_Test = VIP_EquipBaoshiyi_Check_Yuanbao:GetCheck()
--		Clear_XSCRIPT()
--					Set_XSCRIPT_Function_Name("Baoshiyi_Yuanbao_Pay")
--					Set_XSCRIPT_ScriptID(311200)
--					Set_XSCRIPT_Parameter(0,EQUIPITEM_QIANKUNFU)
--					Set_XSCRIPT_Parameter(1,bCheck_Test)
--					Set_XSCRIPT_Parameter(2,g_needFu)
--					Set_XSCRIPT_ParamCount(3)
--				Send_XSCRIPT()
--		return 0
--	end
	if bConfirm == -1 then
		local equipTableIndex = PlayerPackage : GetItemTableIndex( EQUIPITEM_DEST )
		if IsUnbindChongLouEquip(equipTableIndex) == 1 then
			PushEvent("DISPLACEGEM_CONFIRM", 26,1)--?????
		else
			PushEvent("DISPLACEGEM_CONFIRM", 26,0)--?????
		end
		bConfirm = 1
	elseif bConfirm == 1 then
		--LifeAbility : Do_Displace(EQUIPITEM_SOURCE,EQUIPITEM_DEST,EQUIPITEM_QIANKUNFU)
		LifeAbility : Do_Displace(EQUIPITEM_SOURCE,EQUIPITEM_DEST, 1) 
		bConfirm = -1
	end
	--LifeAbility : Do_Displace(EQUIPITEM_SOURCE,EQUIPITEM_DEST,EQUIPITEM_QIANKUNFU)
	--VIP_EquipBaoshiyi_Close()
	--VIP_EquipBaoshiyi_Clear()
end

function VIP_EquipBaoshiyi_Close()
	VIP_EquipBaoshiyi_Clear()
	PushEvent("DISPLACE_CLOSE_MSGBOX");
	this:Hide()
end

function VIP_EquipBaoshiyi_Cancel_Clicked()
	VIP_EquipBaoshiyi_Close();
	return;
end

function VIP_EquipBaoshiyi_OnHidden()
	--StopCareObject_EquipBaoshiyi(objCared)
	VIP_EquipBaoshiyi_Close()
	return
end
--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
-- function BeginCareObject_EquipBaoshiyi(objCaredId)

	-- g_Object = objCaredId;
	-- this:CareObject(g_Object, 1, "EquipBaoshiyi");

-- end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
-- function StopCareObject_EquipBaoshiyi(objCaredId)
	-- this:CareObject(objCaredId, 0, "EquipBaoshiyi");
	-- g_Object = -1;

-- end

function VIP_EquipBaoshiyi_IsBind( ItemID )

	if(GetItemBindStatus(ItemID) == 1) then
		return 1;
	else
		return 0;
	end
end

function VIP_EquipBaoshiyi_Frame_On_ResetPos()
  VIP_EquipBaoshiyi_Frame:SetProperty("UnifiedPosition", g_VIP_EquipBaoshiyi_Frame_UnifiedPosition);
end

--2015 VIP tùy thân di công nång  By YuanPeiLong
function VIP_EquipBaoshiyi_FenYe_Clicked( nIndex )
	if not(nIndex==1 or nIndex==2 or nIndex==3 or nIndex==4) then
		return
	end

	local nUI = 0
	if 1 == nIndex then
		return
	elseif 2 == nIndex then
		nUI = 98760002
	elseif 3 == nIndex then
		nUI = 98760003
	elseif 4 == nIndex then
		nUI = 98760004
	else
		return
	end
	if nUI ~= 0 then
		Variable:SetVariable("2014SuiShenUnionPos", VIP_EquipBaoshiyi_Frame:GetProperty("UnifiedPosition"), 1)
		PushEvent("UI_COMMAND", nUI)
		VIP_EquipBaoshiyi_Close()
	end	
end

function VIP_EquipBaoshiyi_OpenVipZZEquipTransfer()

	Variable:SetVariable("2014SuiShenUnionPos", VIP_EquipBaoshiyi_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND", 98760005)
	VIP_EquipBaoshiyi_Close()
	
end
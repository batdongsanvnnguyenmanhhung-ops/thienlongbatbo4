--/* modified by cuiyinjie m· ra C¤p 4 ba tinh hþp thành công nång  */
local STUFF_SLOTS = {}										-- ???
local ITEM_IN_SLOTS = {}									-- ???????????
local Current = 0											-- ??????? 1????? 2????? 3: ????
local Type = -1												-- ?????????
local Grade = -1											-- ?????????
local theNPC = -1											-- ?? NPC
local MATERIAL_COUNT = 5									-- ??????????
local SLOT_COUNT = 6										-- ???????????
local SPECIAL_MATERIAL_SLOT = 6								-- ?????????
local MAX_OBJ_DISTANCE = 3.0

local LaskPack = {}

local curSuccRate = 0;
local RuleTable = {
	{
		msgDiffTypeErr = "Phäi Vi cùng loÕi bäo thÕch lÕi v×a tiªn hành hþp thành.",
		msgDiffGradeErr = "C¥n hþp thành bäo thÕch phäi c¤p b§c gi¯ng nhau lÕi v×a hþp thành.",
		msgLackMoney = "Các hÕ trên ngß¶i ti«n tài không ðü #{_EXCHG%d}.",
		msgLackStuff = "M²i l¥n hþp thành ð¬ ð£t v§t ph¦m phäi l¾n h½n 2 cái.",
		msgSlotEmpty = "Xin ð¬ vào phäi hþp thành bäo thÕch.",         -- add  by zchw
		maxGrade = 9,
		msgGradeLimited = "Hþp thành bäo thÕch cao nh¤t c¤p b§c Vi C¤p 9, các hÕ bäo thÕch không th¬ tiªp tøc hþp thành.",
		[1] = { SpecialStuff = 30900015, MoneyCost = 5000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
		[2] = { SpecialStuff = 30900015, MoneyCost = 6000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
		[3] = { SpecialStuff = 30900015, MoneyCost = 7000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
		[4] = { SpecialStuff = 30900016, MoneyCost = 8000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
		[5] = { SpecialStuff = 30900016, MoneyCost = 9000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
		[6] = { SpecialStuff = 30900016, MoneyCost = 10000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
		[7] = { SpecialStuff = 30900016, MoneyCost = 11000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
		[8] = { SpecialStuff = 30900016, MoneyCost = 12000, CountTable = { [3] = { SuccOdds = 25, SuccOddsWithSpecStuff = 50, }, [4] = { SuccOdds = 50, SuccOddsWithSpecStuff = 75, }, [5] = { SuccOdds = 75, SuccOddsWithSpecStuff = 100, }, }, },
	},
	{
		msgDiffTypeErr = "Phäi sØ døng cùng loÕi tài li®u lÕi v×a hþp thành.",
		msgDiffGradeErr = "Phäi c¤p b§c gi¯ng nhau tài li®u lÕi v×a hþp thành.",
		msgLackMoney = "Các hÕ trên ngß¶i ti«n tài không ðü #{_EXCHG%d}.",
		msgLackStuff = "M²i l¥n hþp thành ð¬ ð£t v§t ph¦m phäi l¾n h½n 2 cái.",
		msgSlotEmpty = "Xin ð¬ vào phäi hþp thành tài li®u.",				-- add by zchw
		maxGrade = 5,	-- ????????3????4???????5? mark by cuiyinjie maxGrade add 1
		msgGradeLimited = "Cao nh¤t khä ð¬ vào C¤p 3 tài li®u, các hÕ tài li®u không th¬ tiªp tøc hþp thành.", --???1?
		[1] = { SpecialStuff = -1, MoneyCost = 500, CountTable = { [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
		[2] = { SpecialStuff = -1, MoneyCost = 1000, CountTable = { [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
		[3] = { SpecialStuff = -1, MoneyCost = 1500, CountTable = { [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
		[4] = { SpecialStuff = -1, MoneyCost = 5000, CountTable = { [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, }, -- modify by cuiyinjie cost 20yin -> cost 50yin
--		[5] = { SpecialStuff = -1, MoneyCost = 2500, CountTable = { [3] = { SuccOdds = 50, SuccOddsWithSpecStuff = 0, }, [4] = { SuccOdds = 75, SuccOddsWithSpecStuff = 0, }, [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
--		[6] = { SpecialStuff = -1, MoneyCost = 3000, CountTable = { [3] = { SuccOdds = 50, SuccOddsWithSpecStuff = 0, }, [4] = { SuccOdds = 75, SuccOddsWithSpecStuff = 0, }, [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
--		[7] = { SpecialStuff = -1, MoneyCost = 3500, CountTable = { [3] = { SuccOdds = 50, SuccOddsWithSpecStuff = 0, }, [4] = { SuccOdds = 75, SuccOddsWithSpecStuff = 0, }, [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
--		[8] = { SpecialStuff = -1, MoneyCost = 4000, CountTable = { [3] = { SuccOdds = 50, SuccOddsWithSpecStuff = 0, }, [4] = { SuccOdds = 75, SuccOddsWithSpecStuff = 0, }, [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
	},
	{
		msgDiffTypeErr = "Phäi sØ døng Huy«n Thiên Hàn Ng÷c lÕi v×a hþp thành.",
		msgDiffGradeErr = "Phäi cùng loÕi Huy«n Thiên Hàn Ng÷c lÕi v×a hþp thành.",
		msgLackMoney = "Các hÕ trên ngß¶i ti«n tài không ðü #{_EXCHG%d}.",
		msgLackStuff = "M²i l¥n hþp thành ð¬ ð£t v§t ph¦m phäi l¾n h½n 2 cái.",
		msgSlotEmpty = "Xin ð¬ vào phäi hþp thành Huy«n Thiên Hàn Ng÷c.",
		maxGrade = 2,
		msgGradeLimited = "Phäi ð¬ vào cùng loÕi Huy«n Thiên Hàn Ng÷c. , các hÕ Huy«n Thiên Hàn Ng÷c không th¬ tiªp tøc hþp thành.",
		[1] = { SpecialStuff = -1, MoneyCost = 10000, CountTable = { [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
--		[2] = { SpecialStuff = -1, MoneyCost = 1000, CountTable = { [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
--		[3] = { SpecialStuff = -1, MoneyCost = 1500, CountTable = { [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
--		[4] = { SpecialStuff = -1, MoneyCost = 2000, CountTable = { [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
--		[5] = { SpecialStuff = -1, MoneyCost = 2500, CountTable = { [3] = { SuccOdds = 50, SuccOddsWithSpecStuff = 0, }, [4] = { SuccOdds = 75, SuccOddsWithSpecStuff = 0, }, [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
--		[6] = { SpecialStuff = -1, MoneyCost = 3000, CountTable = { [3] = { SuccOdds = 50, SuccOddsWithSpecStuff = 0, }, [4] = { SuccOdds = 75, SuccOddsWithSpecStuff = 0, }, [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
--		[7] = { SpecialStuff = -1, MoneyCost = 3500, CountTable = { [3] = { SuccOdds = 50, SuccOddsWithSpecStuff = 0, }, [4] = { SuccOdds = 75, SuccOddsWithSpecStuff = 0, }, [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
--		[8] = { SpecialStuff = -1, MoneyCost = 4000, CountTable = { [3] = { SuccOdds = 50, SuccOddsWithSpecStuff = 0, }, [4] = { SuccOdds = 75, SuccOddsWithSpecStuff = 0, }, [5] = { SuccOdds = 100, SuccOddsWithSpecStuff = 0, }, }, },
	},
}

local g_MaterialCompound_Frame_UnifiedPosition;

-- ðång kí sñ ki®n
function MaterialCompound_PreLoad()
	this:RegisterEvent("UI_COMMAND")						-- ??????

	this:RegisterEvent("UPDATE_COMPOSE_GEM")				-- ????????
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")				-- ???????????……
	this:RegisterEvent("OBJECT_CARED_EVENT")				-- ??????? NPC
	this:RegisterEvent("RESUME_ENCHASE_GEM")				-- ????
	this:RegisterEvent("CLOSE_SYNTHESIZE_ENCHASE")			-- ?????
	-- this:RegisterEvent("TOGLE_SKILL_BOOK")				-- Tá Khai môn phái kÛ nång m£t biên hay không c¥n ðóng cØa thØ m£t biên
	-- this:RegisterEvent("TOGLE_COMMONSKILL_PAGE")			-- Tá Khai bình thß¶ng kÛ nång m£t biên hay không c¥n ðóng cØa?
	-- this:RegisterEvent("CLOSE_SKILL_BOOK")				-- ðóng cØa môn phái kÛ nång m£t biên
	-- this:RegisterEvent("DISABLE_ENCHASE_ALL_GEM")		-- t¤t cä hþp thành tß½ng quan v§t ph¦m c¥n b¸ khóa
	-- this:RegisterEvent("UPDATE_COMPOSE_ITEM")			-- v§t ph¦m hþp thành m£t biên Tá Khai, thØ m£t biên hay không c¥n ðóng cØa?
	-- this:RegisterEvent("OPEN_COMPOSE_ITEM")				-- v§t ph¦m hþp thành m£t biên Tá Khai, thØ m£t biên hay không c¥n ðóng cØa?
	this:RegisterEvent("UNIT_MONEY");
	this:RegisterEvent("MONEYJZ_CHANGE")		--???? Vega
	
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	
end

-- m£t biên täi nh§p
function MaterialCompound_OnLoad()
	STUFF_SLOTS[1] = Materalcompose_Space1
	STUFF_SLOTS[2] = Materalcompose_Space2
	STUFF_SLOTS[3] = Materalcompose_Space3
	STUFF_SLOTS[4] = Materalcompose_Space4
	STUFF_SLOTS[5] = Materalcompose_Space5
	STUFF_SLOTS[6] = Materalcompose_Special_Button

	ITEM_IN_SLOTS[1] = -1
	ITEM_IN_SLOTS[2] = -1
	ITEM_IN_SLOTS[3] = -1
	ITEM_IN_SLOTS[4] = -1
	ITEM_IN_SLOTS[5] = -1
	ITEM_IN_SLOTS[6] = -1

	LaskPack[1] = -1
	LaskPack[2] = -1
	LaskPack[3] = -1
	LaskPack[4] = -1
	LaskPack[5] = -1
	LaskPack[6] = -1
	
	 g_MaterialCompound_Frame_UnifiedPosition=Materalcompose_Frame:GetProperty("UnifiedPosition");
	 
end

-- theo dõi các loÕi sñ ki®n
function MaterialCompound_OnEvent( event )

	if event == "UI_COMMAND" and tonumber( arg0 ) == 19810424 then	-- ????
		MaterialCompound_Clear();			-- add by zchw
		if this : IsVisible() and Current ~= 2 then				-- ??????????
			MaterialCompound_Close()
		end
		Materalcompose_SuccessValue : SetText("#cFF0000xác xu¤t thành công");
		Current = 2
		Materalcompose_DragTitle : SetText("#gFF0FA0hþp thành tài li®u")
		MaterialCompose_Info : SetText("Hþp thành tài li®u có th¬ s¨ Miên B¯, bí ngân, tinh thiªt tiªn hành thång c¤p hþp thành. (#GHþp thành tài li®u c¥n nåm #Y)")
		Materalcompose_Static1 : Hide()
		Materalcompose_Special : Hide()
		this : Show()

		local npcObjId = Get_XParam_INT( 0 )
		MaterialCompound_BeginCareObject( npcObjId )
		Materalcompose_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		Materalcompose_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		return
	end

	if event == "UI_COMMAND" and tonumber( arg0 ) == 86021935 then	-- ????
		MaterialCompound_Clear();			-- add by zchw
		if this : IsVisible() and Current ~= 3 then				-- ??????????
			MaterialCompound_Close()
		end
		Materalcompose_SuccessValue : SetText("#cFF0000xác xu¤t thành công");
		Current = 3
		Materalcompose_DragTitle : SetText("#gFF0FA0hàn ng÷c hþp thành")
		MaterialCompose_Info : SetText("Có th¬ dùng 5 cái Huy«n Thiên Hàn Ng÷c hþp thành 1 cái Hàn Ng÷c Tinh Tuý (#GHþp thành tài li®u Huy«n Thiên Hàn Ng÷c c¥n nåm #Y)")
		Materalcompose_Static1 : Hide()
		Materalcompose_Special : Hide()
		this : Show()

		local npcObjId = Get_XParam_INT( 0 )
		MaterialCompound_BeginCareObject( npcObjId )
		Materalcompose_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		Materalcompose_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		return
	end

	if event == "OBJECT_CARED_EVENT" and this : IsVisible() then
		if tonumber( arg0 ) ~= theNPC then
			return
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if arg1 == "distance" and tonumber( arg2 ) > MAX_OBJ_DISTANCE or arg1 == "destroy" then
			MaterialCompound_Cancel_Clicked()
		end
		Materalcompose_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		Materalcompose_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		return
	end

	if event == "UPDATE_COMPOSE_GEM" and this : IsVisible() then
		MaterialCompound_Update( arg0, arg1 )
		Materalcompose_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		Materalcompose_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		return
	end

	if event == "PACKAGE_ITEM_CHANGED" and this : IsVisible() then
		if not arg0 or tonumber( arg0 ) == -1 then
			return
		end

		for i = 1, SLOT_COUNT do
			if ITEM_IN_SLOTS[i] == tonumber( arg0 ) then
				MaterialCompound_Remove( i )
				break
			end
		end
		Materalcompose_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		Materalcompose_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		return
	end

	if event == "RESUME_ENCHASE_GEM" and this : IsVisible() then
		if arg0 then
			MaterialCompound_Remove( tonumber( arg0 ) - 6 )
		end

		return
		Materalcompose_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	end

	if event == "CLOSE_SYNTHESIZE_ENCHASE" and this : IsVisible() then
		MaterialCompound_Cancel_Clicked()
		Materalcompose_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		return
	end
	if (event == "UNIT_MONEY" and this:IsVisible()) then
		Materalcompose_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	end
	if (event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		Materalcompose_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	end
	
	if (event == "ADJEST_UI_POS" ) then
		MaterialCompound_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		MaterialCompound_Frame_On_ResetPos()
		end
		
end

-- ði¬m ðánh hþp thành cái nút
function MaterialCompound_OK_Clicked()
	-- cån cÑ trß¾c m£t v¸ trí m£t biên tiªn hành ki¬m tra
	local Notify = 0;
	local CurrentRule = RuleTable[Current]
	if not CurrentRule then
		return
	end

	--ki¬m tra buµc ð¸nh trÕng thái
	--phía dß¾i mµt ðoÕn này là tài li®u buµc ð¸nh nêu lên, trß½ng ninh viªt có bug, toàn bµ chú ðiªu, ch÷n dùng Tân ån kh¾p
--		for i = 1, MATERIAL_COUNT do

--			if(LaskPack[i] ~= ITEM_IN_SLOTS[i]) then

--				LaskPack[i] = ITEM_IN_SLOTS[i];
--				Notify = 1;

--			end

--		end

--		if(Notify == 1) then

--			for i = 1, MATERIAL_COUNT do

--				if(ITEM_IN_SLOTS[i] == -1) then

--					continue

--				end

--				if(MaterialCompound_IsBind(ITEM_IN_SLOTS[i]) == 1) then
				--ki¬m tra có hay không buµc ð¸nh v§t ph¦m
--					ShowSystemInfo("BSHE_20070924_001");
--					return;

--				end

--			end

--		end

	local materialCount = 0

	-- add by zchw
	for i = 1, MATERIAL_COUNT do
		if ITEM_IN_SLOTS[i] ~= -1 then
			Grade = MaterialCompound_GetItemGrade( ITEM_IN_SLOTS[i] );
			break;
		end
	end
	if Grade == -1 then
		PushDebugMessage( CurrentRule.msgSlotEmpty )
		return
	end
	-- end of zchw

	for i = 1, MATERIAL_COUNT do
		if ITEM_IN_SLOTS[i] == -1 then
			continue
		end
		materialCount = materialCount + 1

		-- ki¬m tra hay không ð«u là cùng loÕi tài li®u
		if MaterialCompound_ItemInterface( ITEM_IN_SLOTS[i] ) ~= Current then
			PushDebugMessage( CurrentRule.msgDiffTypeErr )
			return
		end

		if Type ~= MaterialCompound_GetItemType( ITEM_IN_SLOTS[i] ) then
			PushDebugMessage( CurrentRule.msgDiffTypeErr )
			return
		end

		-- ki¬m tra tài li®u hay không c¤p b§c gi¯ng nhau
		if not CurrentRule[Grade] or Grade ~= MaterialCompound_GetItemGrade( ITEM_IN_SLOTS[i] ) then
			PushDebugMessage( CurrentRule.msgDiffGradeErr )
			return
		end

		-- ki¬m tra tài li®u hay không là cao nh¤t c¤p b§c
		if MaterialCompound_GetItemGrade( ITEM_IN_SLOTS[i] ) >= RuleTable[Current].maxGrade then
			PushDebugMessage( CurrentRule.msgGradeLimited )
			return
		end
		--hþp thành 8, C¤p 9 bäo thÕch công nång ðóng cØa
		if Current == 1 then
			if MaterialCompound_GetItemGrade( ITEM_IN_SLOTS[i] ) > 6 then
				PushDebugMessage( "#{BSHC_090313_1}" )
				return
			end
		end
	end

	-- ki¬m tra trên ngß¶i ti«n tài hay không cûng ðü
	local selfMoney = Player : GetData( "MONEY" ) + Player : GetData( "MONEY_JZ" )
	if selfMoney < CurrentRule[Grade].MoneyCost then
		PushDebugMessage( string.format( CurrentRule.msgLackMoney, CurrentRule[Grade].MoneyCost ) )
		return
	end

	-- ki¬m tra tài li®u s¯ lßþng hay không cûng ðü
	if not CurrentRule[Grade].CountTable[materialCount] then
		PushDebugMessage( CurrentRule.msgLackStuff )
		return
	end

	-- nªu là bäo thÕch hþp thành m£t biên, t¡c nªu không có ð¬ vào ð£c thù tài li®u s¨ c¤p ra ngoài m£t nêu lên
	if Current == 1 then
		if ITEM_IN_SLOTS[SPECIAL_MATERIAL_SLOT] and ITEM_IN_SLOTS[SPECIAL_MATERIAL_SLOT] == -1 then
--			Local dialogStr ="nªu không ð¬ dùng #{_ITEM". . CurrentRule[Grade]. SpecialStuff. .
--				"}tiªn hành hþp thành trong l¶i nói, hþp thành xác xu¤t thành công cao nh¤t chï có 75%, các hÕ hay không xác ð¸nh tiªp tøc hþp thành? "
--			LifeAbility : Do_Combine( ITEM_IN_SLOTS[1], ITEM_IN_SLOTS[2],
--				ITEM_IN_SLOTS[3], ITEM_IN_SLOTS[4],
--				ITEM_IN_SLOTS[5], ITEM_IN_SLOTS[6], 0, dialogStr )
			PushDebugMessage( "Hþp thành bäo thÕch c¥n ð¬ vào bäo thÕch hþp thành phù." )
			return
		end
	end

	LifeAbility : Do_Combine( ITEM_IN_SLOTS[1], ITEM_IN_SLOTS[2],
		ITEM_IN_SLOTS[3], ITEM_IN_SLOTS[4],
		ITEM_IN_SLOTS[5], ITEM_IN_SLOTS[6],(curSuccRate.."%") )
end

-- ði¬m ðánh hüy bö ho£c là ðóng cØa cái nút
function MaterialCompound_Cancel_Clicked()
	MaterialCompound_Close()
	MaterialCompound_StopCareObject()
end

-- ðóng cØa m£t biên
function MaterialCompound_Close()
	this : Hide()
	MaterialCompound_Clear()
end

-- thanh Không m£t biên nguyên t¯
function MaterialCompound_Clear()
	Current = 0
	Type = -1
	Grade = -1
	Materalcompose_SuccessValue : SetText("#cFF0000xác xu¤t thành công")
	Materalcompose_NeedMoney : SetProperty( "MoneyNumber", tostring( 0 ) )
	Materalcompose_OK : Disable()

	for i = 1, SLOT_COUNT do
		STUFF_SLOTS[i] : SetActionItem(-1)

		if ITEM_IN_SLOTS[i] ~= -1 then
			LifeAbility : Lock_Packet_Item( ITEM_IN_SLOTS[i], 0 )
		end

		STUFF_SLOTS[i] : Enable()
		ITEM_IN_SLOTS[i] = -1
	end
	LifeAbility:ClearComposeItems();
	LaskPack[1] = -1
	LaskPack[2] = -1
	LaskPack[3] = -1
	LaskPack[4] = -1
	LaskPack[5] = -1
	LaskPack[6] = -1
end

-- phán ðoán m² cái tay nãi ô vuông trung v§t ph¦m hay không bäo thÕch
function MaterialCompound_IsGem( bagPos )
	if PlayerPackage : IsGem( bagPos ) == 1 then
		return 1
	else
		return 0
	end
end

-- phán ðoán m² cái tay nãi ô vuông trung v§t ph¦m hay không tài li®u
function MaterialCompound_IsMaterial( bagPos )
	--local MatIdentifier = PlayerPackage : GetItemSubTableIndex( bagPos, 0 ) * 10000000 + PlayerPackage : GetItemSubTableIndex( bagPos, 1 )*100000 + PlayerPackage : GetItemSubTableIndex( bagPos, 2 )*1000 + PlayerPackage : GetItemSubTableIndex( bagPos, 3 )
	local itemId = PlayerPackage:GetItemTableIndex(bagPos)
	if itemId >= 20500000 and itemId <= 20500008 then
		return 1
	end

	if itemId >= 20501000 and itemId <= 20501008 then
		return 1
	end

	if itemId >= 20502000 and itemId <= 20502008 then
		return 1
	end

	return 0

end

-- nh§n ðßþc m² cái tay nãi ô vuông trung v§t ph¦m loÕi hình
function MaterialCompound_GetItemType( bagPos )
	if MaterialCompound_IsGem( bagPos ) == 1 then
		return ( PlayerPackage : GetItemSubTableIndex( bagPos, 2 ) * 1000 + PlayerPackage : GetItemSubTableIndex( bagPos, 3 ) )
	elseif MaterialCompound_IsMaterial( bagPos ) == 1 then
		return PlayerPackage : GetItemSubTableIndex( bagPos, 2 )
	elseif PlayerPackage:GetItemTableIndex(bagPos) == 20310110 then
		return PlayerPackage : GetItemSubTableIndex( bagPos, 2 )
	end

	return -1
end

-- nh§n ðßþc m² cái tay nãi ô vuông trung v§t ph¦m c¤p b§c
function MaterialCompound_GetItemGrade( bagPos )
	if MaterialCompound_IsGem( bagPos ) == 1 then
		return PlayerPackage : GetItemSubTableIndex( bagPos, 1 )
	elseif MaterialCompound_IsMaterial( bagPos ) == 1 then
		return PlayerPackage : GetItemGrade( bagPos )
	elseif PlayerPackage:GetItemTableIndex(bagPos) == 20310110 then
		return PlayerPackage : GetItemGrade( bagPos )
	end

	return PlayerPackage : GetItemGrade( bagPos )
end

-- nh§n ðßþc trß¾c m£t m£t biên hÆn là xÑng ðôi ð£c thù tài li®u hào
-- nªu không phäi bäo thÕch m£t biên t¡c phän h°i  -1
-- nªu là bäo thÕch m£t biên nhßng là còn không có theo ðu±i gì bäo thÕch t¡c phän h°i  -1
function MaterialCompound_GetSpecialMaterial()
	local CurrentRule = RuleTable[Current]
	if CurrentRule then
		if CurrentRule[Grade] then
			return CurrentRule[Grade].SpecialStuff
		end
	end

	return -1
end

-- phán ðoán m² cái tay nãi ô vuông trung v§t ph¦m thuµc loÕi cái kia m£t biên, xÑng ðôi  Current, không có xÑng ðôi dùng  0
-- m£t biên ðích mßu ti«n trÕng thái  1: Bäo thÕch hþp thành  2: Tài li®u hþp thành
function MaterialCompound_ItemInterface( bagPos )
	if Current == 1 then
		if MaterialCompound_IsGem( bagPos ) == 1 then
			return Current
		end

		if PlayerPackage : GetItemTableIndex( bagPos ) == MaterialCompound_GetSpecialMaterial() then
			return Current
		end
	elseif Current == 2 then
		if MaterialCompound_IsMaterial( bagPos ) == 1 then
			return Current
		end
	elseif Current == 3 then
		if(PlayerPackage:GetItemTableIndex(bagPos)==20310110)then
			return Current
		end
	end

	return 0
end

-- näy sinh cái m¾i hþp thành m£t biên thßþng v§t ph¦m
function MaterialCompound_Update( pos0, pos1 )
	local slot = tonumber( pos0 )
	local bagPos = tonumber( pos1 )

	-- AxTrace( 0, 1, "Current=".. Current )
	-- AxTrace( 0, 1, "slot=".. slot )
	-- AxTrace( 0, 1, "bagPos=".. bagPos )
	local CurrentRule = RuleTable[Current]
	if not CurrentRule then
		return
	end

	if not this : IsVisible() then					-- ?????
		return
	end

	-- nghi®m chÑng v§t ph¦m hæu hi®u tính
	local bagItem = EnumAction( bagPos, "packageitem" )
	if bagItem : GetID() == 0 then
		return
	end

	-- AxTrace( 0, 1, "MaterialCompound_ItemInterface( bagPos )=".. MaterialCompound_ItemInterface( bagPos ) )
	-- tìm ðßþc  bagPos v§t ph¦m loÕi hình, ðªn phán ðoán hay không phù hþp trß¾c m£t m£t biên, nªu không không có gì nêu lên
	if MaterialCompound_ItemInterface( bagPos ) ~= Current then
		PushDebugMessage( "Tài li®u loÕi hình không hþp" )
		return
	end

	-- nªu  bagPos là trß¾c m£t m£t biên c¥n v§t ph¦m, tìm ðßþc nên v§t ph¦m hÆn là · vào ô vuông phÕm vi
	-- nªu là bäo thÕch ho£c là tài li®u
	if MaterialCompound_IsGem( bagPos ) == 1 or MaterialCompound_IsMaterial( bagPos ) == 1 or PlayerPackage:GetItemTableIndex(bagPos) == 20310110 then
		-- AxTrace( 0, 1, "it's a main material." )
		-- phán ðoán mµt chút hay không loÕi hình gi¯ng nhau, không gi¯ng nhau c¤p ra nêu lên
		if Type ~= -1 then
			if Type ~= MaterialCompound_GetItemType( bagPos ) then
				PushDebugMessage( CurrentRule.msgDiffTypeErr )
				return
			end
		end

		-- phán ðoán mµt chút hay không c¤p b§c gi¯ng nhau, nªu không gi¯ng nhau c¤p ra nêu lên
		if Grade ~= -1 then
			if Grade ~= MaterialCompound_GetItemGrade( bagPos ) then
				PushDebugMessage( CurrentRule.msgDiffGradeErr )
				return
			end
		elseif MaterialCompound_GetItemGrade( bagPos ) >= RuleTable[Current].maxGrade then
			PushDebugMessage( CurrentRule.msgGradeLimited )
			return
		end

		if slot == 0 then						-- ??????
			-- theo  1 ~ MATERIAL_COUNT  trong lúc ðó tìm mµt không ô vuông, nªu không có Không ô vuông, t¡c phän h°i
			for i = 1, MATERIAL_COUNT do
				if ITEM_IN_SLOTS[i] == -1 then
					slot = i
					break
				end
			end

			-- AxTrace( 0, 1, "slot=".. slot )

			if slot == 0 then
				return
			end
		else
			-- phán ðoán  bagPos hay không hÆn là · vào này ô vuông, ô vuông không ðúng t¡c trñc tiªp phän h°i
			if slot < 1 or slot > MATERIAL_COUNT then
				return
			end
		end
	-- nªu là ð£c thù tài li®u
	elseif PlayerPackage : GetItemTableIndex( bagPos ) == MaterialCompound_GetSpecialMaterial() then
		-- AxTrace( 0, 1, "it's a special material." )
		if slot == 0 then						-- ??????
			-- nhìn xem ð®  SPECIAL_MATERIAL_SLOT cái ô vuông hay không không ô vuông, nªu không phäi, t¡c phän h°i
			if ITEM_IN_SLOTS[SPECIAL_MATERIAL_SLOT] and ITEM_IN_SLOTS[SPECIAL_MATERIAL_SLOT] == -1 then
				slot = SPECIAL_MATERIAL_SLOT
			else
				return
			end
		else
			-- phán ðoán  bagPos hay không hÆn là · vào này ô vuông, ô vuông không ðúng t¡c trñc tiªp phän h°i
			if slot ~= SPECIAL_MATERIAL_SLOT then
				PushDebugMessage( "Xin ð¬ ð£t vu ð£c thù tài li®u lan" )
				return
			end
		end
	end

	-- AxTrace( 0, 1, "ITEM_IN_SLOTS[slot]=".. ITEM_IN_SLOTS[slot] )
	-- ðem v§t ph¦m phóng t¾i ô vuông thßþng
	-- nªu nguyên lai ô vuông có v§t ph¦m, t¡c di tr× nguyên lai v§t ph¦m
	if ITEM_IN_SLOTS[slot] ~= -1 then
		MaterialCompound_Remove( slot )
	end

	-- s¨ bän v§t ph¦m phóng t¾i v§t ph¦m cách, cûng b¸ khóa ch², n½i tay nãi cách
	STUFF_SLOTS[slot] : SetActionItem( bagItem : GetID() )
	ITEM_IN_SLOTS[slot] = bagPos
	LifeAbility : Lock_Packet_Item( bagPos, 1 )

	if Type == -1 then
		Type = MaterialCompound_GetItemType( bagPos )
	end

	if Grade == -1 then
		Grade = MaterialCompound_GetItemGrade( bagPos )
	end

	-- ð±i m¾i m£t biên xác xu¤t thành công bi¬u hi®n
	MaterialCompound_RecalcSuccOdds()

	-- nªu v§t ph¦m không phäi ð£c thù tài li®u, h½n næa trß¾c m£t loÕi hình cùng c¤p b§c ð«u là  -1, t¡c cån cÑ nên v§t ph¦m tiªn hành tß½ng Ñng thiªt trí, cûng dß¾i ðây bi¬u hi®n ti«n tài tiêu hao
	if PlayerPackage : GetItemTableIndex( bagPos ) ~= MaterialCompound_GetSpecialMaterial() then
		MaterialCompound_RecalcCost()
	end
end

-- di tr× mµt cái tài li®u
function MaterialCompound_Remove( slot )
	if not this : IsVisible() then
		return
	end

	if slot < 1 or slot > SLOT_COUNT then
		return
	end

	if ITEM_IN_SLOTS[slot] == -1 then
		return
	end

	STUFF_SLOTS[slot] : SetActionItem( -1 )
	LifeAbility : Lock_Packet_Item( ITEM_IN_SLOTS[slot], 0 )
	ITEM_IN_SLOTS[slot] = -1

	if slot >= 1 and slot <= MATERIAL_COUNT then
		local materialCount = 0

		for i = 1, MATERIAL_COUNT do
			if ITEM_IN_SLOTS[i] ~= -1 then
				materialCount = materialCount + 1
			end
		end

		if materialCount == 0 then					-- ????????????
			Type = -1
			Grade = -1
			MaterialCompound_Remove( SPECIAL_MATERIAL_SLOT )
		end

		MaterialCompound_RecalcSuccOdds()
		MaterialCompound_RecalcCost()
	elseif slot == SPECIAL_MATERIAL_SLOT then
		MaterialCompound_RecalcSuccOdds()
	end
end

-- mµt l¥n næa tính toán xác xu¤t thành công
function MaterialCompound_RecalcSuccOdds()
	if not RuleTable[Current] or not RuleTable[Current][Grade] then
		Materalcompose_SuccessValue : SetText("#cFF0000xác xu¤t thành công")
		Materalcompose_OK : Disable()
		return
	end

	local currentRule = RuleTable[Current][Grade]
	local materialCount = 0

	for i = 1, MATERIAL_COUNT do
		if ITEM_IN_SLOTS[i] ~= -1 then
			materialCount = materialCount + 1
		end
	end

	-- AxTrace( 0, 1, "materialCount=".. materialCount )
	local str = "#cFF0000xác xu¤t thành công:"

	if not currentRule.CountTable[materialCount] then
		curSuccRate = 0;
		str = str .. "Không th¬ hþp thành"
		Materalcompose_OK : Disable()
	elseif ITEM_IN_SLOTS[SPECIAL_MATERIAL_SLOT] ~= -1
	 and currentRule.SpecialStuff == PlayerPackage : GetItemTableIndex( ITEM_IN_SLOTS[SPECIAL_MATERIAL_SLOT] )
	then
		-- AxTrace( 0, 1, "SuccOddsWithSpecStuff=".. currentRule.CountTable[materialCount].SuccOddsWithSpecStuff )
		str = str .. currentRule.CountTable[materialCount].SuccOddsWithSpecStuff .. "%"
		curSuccRate = currentRule.CountTable[materialCount].SuccOddsWithSpecStuff;
		Materalcompose_OK : Enable()
	else
		-- AxTrace( 0, 1, "SuccOdds=".. currentRule.CountTable[materialCount].SuccOdds )
		str = str .. currentRule.CountTable[materialCount].SuccOdds .. "%"
		curSuccRate = currentRule.CountTable[materialCount].SuccOdds;
		Materalcompose_OK : Enable()
	end

	Materalcompose_SuccessValue : SetText( str )
end

-- mµt l¥n næa tính toán ti«n tài tiêu hao
function MaterialCompound_RecalcCost()
	if not RuleTable[Current] or not RuleTable[Current][Grade] then
		Materalcompose_NeedMoney : SetProperty( "MoneyNumber", tostring( 0 ) )
		return
	end

	Materalcompose_NeedMoney : SetProperty( "MoneyNumber", tostring( RuleTable[Current][Grade].MoneyCost ) )
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function MaterialCompound_BeginCareObject( objCaredId )
	theNPC = DataPool : GetNPCIDByServerID( objCaredId )
	-- AxTrace( 0, 1, "theNPC0: " .. theNPC )
	if theNPC == -1 then
		PushDebugMessage("Chßa phát hi®n NPC")
		this : Hide()
		return
	end

	this : CareObject( theNPC, 1, "MaterialCompound" )
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function MaterialCompound_StopCareObject()
	this : CareObject( theNPC, 0, "MaterialCompound" )
	theNPC = -1
end

function MaterialCompound_IsBind( ItemID )

	if(GetItemBindStatus(ItemID, 0) == 1) then

		return 1;

	else

		return 0;

	end

end

function Materalcompose_Help_Clicked()
	Helper:GotoHelper("*MaterialCompound")
end

function MaterialCompound_Frame_On_ResetPos()
  Materalcompose_Frame:SetProperty("UnifiedPosition", g_MaterialCompound_Frame_UnifiedPosition);
end
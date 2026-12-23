--PetPropagateSingle.lua
--ðan ngß¶i trân thú sinh sôi n¦y n· m£t biên (hai cái trân thú)
local firstPet  = { idx = -1, guid = { high = -1, low = -1 } }
local secondPet = { idx = -1, guid = { high = -1, low = -1 } }
local g_currentChoose = -1
local g_wastemoney 	= 20000
--ðan ngß¶i trân thú sinh sôi n¦y n· tài li®u
local g_ItemPos 	= -1
--ðan ngß¶i trân thú sinh sôi n¦y n· tài li®u ID tình yêu ti¬u oa
local g_ItemTblID   = 30309794
--
local g_clientNpcId = -1
local g_serverNpcId = -1

local g_PetPropagateSingle_Frame_UnifiedPosition;

--*************************************************
--
--*************************************************
function PetPropagateSingle_PreLoad()
	this : RegisterEvent( "UNIT_MONEY" )
	this : RegisterEvent( "UI_COMMAND" )
	this : RegisterEvent( "MONEYJZ_CHANGE" )
	this : RegisterEvent( "REPLY_MISSION_PET" )				-- ???????????
	this : RegisterEvent( "UPDATE_PET_PAGE" )				-- ?????????????
	this : RegisterEvent( "DELETE_PET" )					-- ??????????
	this : RegisterEvent( "OBJECT_CARED_EVENT" )			-- ?? NPC ??????
	this : RegisterEvent( "UNIT_MONEY" )
	this : RegisterEvent( "MONEYJZ_CHANGE" )				--??
	this : RegisterEvent( "PACKAGE_ITEM_CHANGED" )
	this : RegisterEvent( "UPDATE_PET_PROPAGASINGLE" )
	this : RegisterEvent( "TEAM_PETCREATE_OPENED" )
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function PetPropagateSingle_OnLoad()
 	g_PetPropagateSingle_Frame_UnifiedPosition=PetPropagateSingle_Frame:GetProperty("UnifiedPosition");
end

--*************************************************
--
--*************************************************
function PetPropagateSingle_OnEvent(event)

	if ( event == "UI_COMMAND" ) then
		PetPropagateSingle_UICommand(arg0)

	elseif ( event == "UNIT_MONEY" )		then
		PetPropagateSingle_ShowMoney()

	elseif ( event == "MONEYJZ_CHANGE")		then
		PetPropagateSingle_ShowJZ()

	elseif ( event == "REPLY_MISSION_PET" ) then
		PetPropagateSingle_SelectPet(arg0)

	elseif ( event == "UPDATE_PET_PAGE" ) 	then
		PetPropagateSingle_UpdatePetSelected()

	elseif ( event == "DELETE_PET" ) 		then
		PetPropagateSingle_UpdatePetSelected()

	elseif ( event == "OBJECT_CARED_EVENT" )		then
		PetPropagateSingle_CareObj(arg0,arg1,arg2)

	elseif ( event == "PACKAGE_ITEM_CHANGED" ) 		then
		if ( arg0 ~= nil and -1 == tonumber(arg0)) 	then
			return
		end

		if tonumber(arg0) == g_ItemPos then
			PetPropagateSingle_Resume_Object()
		end

	elseif ( event == "UPDATE_PET_PROPAGASINGLE" ) 	then
		PetPropagateSingle_Update(arg0)

	elseif ( event == "TEAM_PETCREATE_OPENED" ) then
		if (this : IsVisible() == false) then
			return
		end

		if (g_clientNpcId ~= -1) then
			this : CareObject(g_clientNpcId, 0, "PetPropagateSingle")
		end

		PetPropagateSingle_Clear()
		Pet : ShowPetList( 1 )
		this : Hide()
		
	elseif (event == "ADJEST_UI_POS" ) then
		PetPropagateSingle_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		PetPropagateSingle_Frame_On_ResetPos()
		
	end
end

--*************************************************
--ðan ngß¶i trân thú sinh sôi n¦y n· m£t biên tiªp nh§n m®nh l®nh
--*************************************************
function PetPropagateSingle_UICommand(arg0)
	local nOpt = tonumber(arg0)
	if (nOpt == 20091025) then
		Pet : CloseTeamPetProCreate()
		PetPropagateSingle_Show()
	end
end

--*************************************************
--xØ lý ngß¶i ch½i xác nh§n phäi làm chuy®n tình
--*************************************************
function PetPropagateSingle_OK_Clicked()
	-- gæi ði  UI_Command tiªn hành hþp thành
	local nName1 = PetPropagateSingle_PetName1 : GetText()
	local nName2 = PetPropagateSingle_PetName2 : GetText()
	if (firstPet.guid.high == -1 or firstPet.guid.low == -1	or secondPet.guid.high == -1 or secondPet.guid.low == -1) then
		PushDebugMessage("Xin lña ch÷n trân thú!")
		return
	end

	if (nName1 == nil or nName1 == "" or nName2 == nil or nName2 == "") then
		PushDebugMessage("Xin lña ch÷n trân thú!")
		return
	end

	if (g_ItemPos == -1) then
		PushDebugMessage("#{DRFZZC_091013_17}")
		return
	end

	local nItemID = PlayerPackage : GetItemTableIndex( g_ItemPos )
	if (nItemID ~= g_ItemTblID) then
		PushDebugMessage("#{DRFZZC_091013_17}")
		return
	end

	--ti«n tài hay không cûng ðü
	local nHaveMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	if (nHaveMoney < g_wastemoney) then
		PushDebugMessage("#{no_money}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnSignalPetProcreateRegister" )
		Set_XSCRIPT_ScriptID( 800101 )
		Set_XSCRIPT_Parameter( 0, g_serverNpcId )
		Set_XSCRIPT_Parameter( 1, firstPet.guid.high )
		Set_XSCRIPT_Parameter( 2, firstPet.guid.low )
		Set_XSCRIPT_Parameter( 3, secondPet.guid.high )
		Set_XSCRIPT_Parameter( 4, secondPet.guid.low )
		Set_XSCRIPT_Parameter( 5, g_ItemPos )
		Set_XSCRIPT_ParamCount( 6 )
	Send_XSCRIPT()
end

--*************************************************
--ði¬m ðánh Xcái nút, che d¤u cØa s±.
--*************************************************
function PetPropagateSingle_OnHidden()
	if (this : IsVisible() == false) then
		return
	end

	if (g_clientNpcId ~= -1) then
		this : CareObject(g_clientNpcId, 0, "PetPropagateSingle")
	end

	PetPropagateSingle_Clear()
	Pet : ShowPetList( 0 )
	this : Hide()
end

--*************************************************
--ði¬m ðánh hüy bö cái nút, cØa s± che d¤u hàm s¯
--*************************************************
function PetPropagateSingle_Close_Window()
	if (this : IsVisible() == false) then
		return
	end

	if (g_clientNpcId ~= -1) then
		this : CareObject(g_clientNpcId, 0, "PetPropagateSingle")
	end

	PetPropagateSingle_Clear()
	Pet : ShowPetList( 0 )
	this : Hide()
end

--*************************************************
--quan tâm NPC
--*************************************************
function PetPropagateSingle_CareObj(careId, op, distance)
	if(nil == careId or nil == op or nil == distance) then
		return;
	end

	if(tonumber(careId) ~= g_clientNpcId) then
		return;
	end

	if(op == "distance" and tonumber(distance)>MAX_OBJ_DISTANCE or op=="destroy") then
		PetPropagateSingle_OnHidden()
	end
end

--*************************************************
--Tá Khai ðan ngß¶i trân thú sinh sôi n¦y n· m£t biên
--*************************************************
function PetPropagateSingle_Show()
	if (this : IsVisible()) then									-- ???????????
		return
	end

	--m£t biên chü nhân
	g_serverNpcId = Get_XParam_INT(0)
	g_clientNpcId = Target : GetServerId2ClientId(g_serverNpcId)

	if (g_clientNpcId == -1) then
		return
	end

	this : CareObject(g_clientNpcId, 1, "PetPropagateSingle")

	--trân thú bi¬u hi®n m£t biên
	PetPropagateSingle_Clear()
	Pet : ShowPetList( 0 )
	this : Show()

	local npcObjId = Get_XParam_INT( 0 )
	BeginCareObject( npcObjId )

	PetPropagateSingle_SelfJiaozi : SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
	PetPropagateSingle_SelfMoney  : SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	PetPropagateSingle_PetList_Select1 : Enable()
	PetPropagateSingle_PetList_Select2 : Enable()
end


--*************************************************
--lña ch÷n trân thú
--*************************************************
function PetPropagateSingle_SelectPet_Clicked(type)
	if (type == "first") then
		g_currentChoose = 1
		PetPropagateSingle_PetList_Select1 : Disable()
		PetPropagateSingle_PetList_Select2 : Enable()
	elseif (type == "second") then
		g_currentChoose = 2
		PetPropagateSingle_PetList_Select1 : Enable()
		PetPropagateSingle_PetList_Select2 : Disable()
	else
		return
	end
	-- quan mµt chút m· lÕi, thanh Không s¯ li®u
	Pet : ShowPetList( 0 )
	Pet : ShowPetList( 1 )
end

--***************************************************
--
--***************************************************
function PetPropagateSingle_SelectPet( arg0 )

	--phán ðoán ðan ngß¶i trân thú sinh sôi n¦y n·
	if (not (this : IsVisible())) then
		return
	end

	--trân thú hß¾ng dçn tra cÑu
	local petIdx = tonumber(arg0)
	if (-1 == petIdx) then
		return
	end
	
	--trân thú ðã b¸ cái khác m£t biên lña ch÷n thä bài tr× ðan ngß¶i trân thú sinh sôi n¦y n· m£t biên, t× m£t sau phán ðoán
	if (Pet:GetPetLocation(petIdx) ~= -1 and Pet:GetPetLocation(petIdx) ~= 2) then
		return;
	end

	--phán ðoán hay không trân thú thêm khóa
	if (PlayerPackage:IsPetLock(petIdx) == 1) then
		PushDebugMessage("#{DRFZZC_091013_09}")
		return
	end

	--phán ðoán hay không Trân Thú Xu¤t Chiªn
	if (Pet : GetIsFighting(petIdx) == 1) then
		PushDebugMessage("#{DRFZZC_091013_10}")
		return
	end

	--phán ðoán hay không Vi trân thú cøc cßng
	--if (Pet : GetPetType(petIdx) ~= 0) then
	--	PushDebugMessage("#{DRFZZC_091013_11}")
	--	return
	--end

	--phán ðoán trân thú hay không Vi biªn äo
	if (Pet : GetGeneration(petIdx) >= 100 ) then
		PushDebugMessage("#{DRFZZC_091013_12}")
		return
	end

	--phán ðoán trân thú hay không Khoái LÕc ðµ Vi 100
	if (Pet : GetHappy(petIdx) ~= 100) then
		PushDebugMessage("#{DRFZZC_091013_13}")
		return
	end

	--phán ðoán trân thú hay không m£c trang b¸
	if (Pet : IsPetHaveEquip(petIdx) == 1) then
		PushDebugMessage("#{DRFZZC_091013_14}")
		return
	end

	--phán ðoán trân thú s¯ng lâu hay không Vi 1000
	if (Pet : GetNaturalLife(petIdx) < 1000) then
		PushDebugMessage("#{DRFZZC_091013_15}")
		return
	end

	local petName = Pet : GetPetList_Appoint( petIdx )
	local guidH, guidL = Pet : GetGUID( petIdx )

	if (g_currentChoose == 1) then
		--phán ðoán hay không ngß¶i thÑ nh¤t trân thú cùng ngß¶i thÑ hai trân thú là cùng mµt cái trân thú
		if (secondPet.idx ~= -1 and secondPet.idx == petIdx) then
			ShowSystemTipInfo( "Nh§p 2 Trân thú khác nhau." )
			return
		end

		--nªu trong ðó có trân thú, thanh Không
		PetPropagateSingle_RemoveFirstPet()

		firstPet.idx = petIdx
		firstPet.guid.high = guidH
		firstPet.guid.low  = guidL

		--ði«n ngß¶i thÑ nh¤t trân thú tên
		PetPropagateSingle_PetName1 : SetText( petName )
		Pet : SetPetLocation( petIdx , 2 )
		Pet : UpdatePetList()

	elseif (g_currentChoose == 2) then
		--phán ðoán hay không ngß¶i thÑ nh¤t trân thú cùng ngß¶i thÑ hai trân thú là cùng mµt cái trân thú
		if (firstPet.idx ~= -1 and firstPet.idx == petIdx) then
			ShowSystemTipInfo( "Nh§p 2 Trân thú khác nhau." )
			return
		end

		--nªu trong ðó có trân thú, thanh Không
		PetPropagateSingle_RemoveSecondPet()

		secondPet.idx = petIdx
		secondPet.guid.high = guidH
		secondPet.guid.low  = guidL

		--ði«n ngß¶i thÑ hai trân thú tên
		PetPropagateSingle_PetName2 : SetText( petName )
		Pet : SetPetLocation( petIdx , 2 )
		Pet : UpdatePetList()
	end

	--bi¬u hi®n tiêu hao nhi«u ít ti«n tài
	PetPropagateSingle_CalcCost()
end

--***************************************************
--thanh Không ngß¶i thÑ nh¤t trân thú
--***************************************************
function PetPropagateSingle_RemoveFirstPet()
	if (firstPet.idx ~= -1) then
		Pet : SetPetLocation( firstPet.idx, -1 )
		-- ð±i m¾i trân thú li®t bi¬u m£t biên
		Pet : UpdatePetList()
	end

	firstPet.idx = -1
	firstPet.guid.high = -1
	firstPet.guid.low  = -1
	PetPropagateSingle_PetName1 : SetText( "" )
end


--***************************************************
--thanh Không ngß¶i thÑ hai trân thú
--***************************************************
function PetPropagateSingle_RemoveSecondPet()
	if (secondPet.idx ~= -1) then
		Pet : SetPetLocation( secondPet.idx, -1 )
		-- ð±i m¾i trân thú li®t bi¬u m£t biên
		Pet : UpdatePetList()
	end

	secondPet.idx = -1
	secondPet.guid.high = -1
	secondPet.guid.low  = -1
	PetPropagateSingle_PetName2 : SetText( "" )
end


--****************************************************
--tính toán ti«n tài tiêu hao
--****************************************************
function PetPropagateSingle_CalcCost()
	PetPropagateSingle_Money : SetProperty( "MoneyNumber", tostring( g_wastemoney ) )
end


--****************************************************
--ð±i m¾i m£t biên
--****************************************************
function PetPropagateSingle_Update( pos_packet )
	if (pos_packet == nil) then
		return
	end

	local BagPos = tonumber( pos_packet )

	--hay không thêm khóa. . . .
	if (PlayerPackage:IsLock(BagPos) == 1) then
		PushDebugMessage("#{Item_Locked}")
		return
	end

	--ð±i m¾i ðan ngß¶i trân thú sinh sôi n¦y n· tài li®u m£t biên
	local ItemID = PlayerPackage : GetItemTableIndex( BagPos )
	if ( ItemID <= 0) then
		PushDebugMessage("#{GMActionSystem_Item_CantUseInPetSkillStudy}")
		return
	end

	--xem xét v§t ph¦m hay không là'tình yêu ti¬u oa'
	if ( ItemID ~= g_ItemTblID) then
		PushDebugMessage("#{DRFZZC_091013_17}")
		return
	end

	--trân thú v§t ph¦m v¸ trí hay không hþp pháp
	if (g_ItemPos ~= -1) then
		LifeAbility : Lock_Packet_Item( g_ItemPos, 0 )
	end

	LifeAbility : Lock_Packet_Item( BagPos, 1 )
	g_ItemPos = BagPos

	--ð±i m¾i trân thú còn ð°ng trân thú m£t biên
	local theAction = EnumAction( BagPos, "packageitem" )
	if (theAction : GetID() == 0) then
		return
	end

	PetPropagateSingle_Object : SetActionItem( theAction : GetID() )
	PetPropagateSingle_CalcCost()
end


--*************************************************
--
--*************************************************
function PetPropagateSingle_Resume_Object()
	PetPropagateSingle_ClearActionItem()
end

--*************************************************
--
--*************************************************
function PetPropagateSingle_Clear()
	PetPropagateSingle_ClearPetName()
	PetPropagateSingle_ClearActionItem()
	PetPropagateSingle_ClearMoney()
end

--*************************************************
--thanh Không hai cái trân thú tên
--*************************************************
function PetPropagateSingle_ClearPetName()
	PetPropagateSingle_RemoveFirstPet()
	PetPropagateSingle_RemoveSecondPet()
end

--*************************************************
--thanh Không sinh sôi n¦y n· v§t ph¦m
--*************************************************
function PetPropagateSingle_ClearActionItem()
	if g_ItemPos ~= -1 then
		LifeAbility : Lock_Packet_Item( g_ItemPos, 0 )
		PetPropagateSingle_Object : SetActionItem( -1 )
		g_ItemPos = -1
	end
end

--*************************************************
--thanh Không ti«n tài
--*************************************************
function PetPropagateSingle_ClearMoney()
	PetPropagateSingle_Money : SetProperty( "MoneyNumber", 0 )
	PetPropagateSingle_SelfJiaozi : SetProperty( "MoneyNumber", 0 )
	PetPropagateSingle_SelfMoney  : SetProperty( "MoneyNumber", 0 )
end

--*************************************************
--lña ch÷n trân thú ð±i m¾i
--*************************************************
function PetPropagateSingle_UpdatePetSelected()
	-- phán ðoán b¸ lña ch÷n trân thú hay không còn · tay nãi lý
	if (firstPet.idx ~= -1) then
		local newIdx = Pet : GetPetIndexByGUID( firstPet.guid.high, firstPet.guid.low )
		Pet : SetPetLocation( firstPet.idx, -1 )
		-- nªu không · t¡c san ðiªu
		if (newIdx == -1) then
			firstPet.idx = -1
			firstPet.guid.high = -1
			firstPet.guid.low  = -1
			PetPropagateSingle_PetName1 : SetText( "" )
		-- nªu không phán ðoán trân thú v¸ trí hay không phát sinh biªn hóa
		elseif (newIdx ~= firstPet.idx) then
			-- nªu phát sinh biªn hóa t¡c ð¯i âm trí tiªn hành ð±i m¾i
			firstPet.idx = newIdx
		end
	end

	-- phán ðoán b¸ lña ch÷n trân thú hay không còn · tay nãi lý
	if (secondPet.idx ~= -1) then
		local newIdx = Pet : GetPetIndexByGUID( secondPet.guid.high, secondPet.guid.low )
		Pet : SetPetLocation( secondPet.idx, -1 )
		-- nªu không · t¡c san ðiªu
		if (newIdx == -1) then
			secondPet.idx = -1
			secondPet.guid.high = -1
			secondPet.guid.low  = -1
			PetPropagateSingle_PetName2 : SetText( "" )
		-- nªu không phán ðoán trân thú v¸ trí hay không phát sinh biªn hóa
		elseif (newIdx ~= secondPet.idx) then
			-- nªu phát sinh biªn hóa t¡c ð¯i âm trí tiªn hành ð±i m¾i
			secondPet.idx = newIdx
		end
	end
end

--********************************************
--bi¬u hi®n tñ thân có ðßþc ti«n tài
--********************************************
function PetPropagateSingle_ShowMoney()
	PetPropagateSingle_SelfMoney : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY")) )
end

--********************************************
--bi¬u hi®n tñ thân có ðßþc giao tØ
--********************************************
function PetPropagateSingle_ShowJZ()
	PetPropagateSingle_SelfJiaozi : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )
end

function PetPropagateSingle_Frame_On_ResetPos()
  PetPropagateSingle_Frame:SetProperty("UnifiedPosition", g_PetPropagateSingle_Frame_UnifiedPosition);
end
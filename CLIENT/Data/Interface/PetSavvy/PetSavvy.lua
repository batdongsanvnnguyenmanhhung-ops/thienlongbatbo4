-- PetSavvy.lua
-- trân thú tång lên ngµ tính (dùng trß·ng thành trân thú)

local mainPet = { idx = -1, guid = { high = -1, low = -1 } }
local assisPet = { idx = -1, guid = { high = -1, low =-1 } }

local theNPC = -1													-- ?? NPC
local MAX_OBJ_DISTANCE = 3.0

local currentChoose = -1

local moneyCosts = {													-- ???????????
	[0] = 10000,
	[1] = 11000,
	[2] = 12100,
	[3] = 13310,
	[4] = 14641,
	[5] = 16105,
	[6] = 17716,
	[7] = 19487,
	[8] = 21436,
	[9] = 23579,
}

local g_PetSavvy_Frame_UnifiedPosition;

function PetSavvy_PreLoad()
	this : RegisterEvent( "UI_COMMAND" )
	this : RegisterEvent( "REPLY_MISSION_PET" )				-- ???????????
	this : RegisterEvent( "UPDATE_PET_PAGE" )					-- ?????????????
	this : RegisterEvent( "DELETE_PET" )							-- ??????????
	this : RegisterEvent( "OBJECT_CARED_EVENT" )			-- ?? NPC ??????
	this : RegisterEvent( "UNIT_MONEY" );
	this : RegisterEvent( "MONEYJZ_CHANGE" )					--???? Vega
	this : RegisterEvent( "OPEN_EXCHANGE_FRAME" );		--??????
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function PetSavvy_OnLoad()
	PetSavvy_Clear()
	    g_PetSavvy_Frame_UnifiedPosition=PetSavvy_Frame:GetProperty("UnifiedPosition");
end

function PetSavvy_OnEvent(event)

	--PushDebugMessage("PetSavvy : "..event);

	if event == "UI_COMMAND" and tonumber( arg0 ) == 19820424 then	-- ????
		if this : IsVisible() then									-- ???????????
			return
		end
		Pet : ShowPetList( 0 )
		PetSavvy_Clear()
		this : Show()

		local npcObjId = Get_XParam_INT( 0 )
		BeginCareObject( npcObjId )
		PetSavvy_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		PetSavvy_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		return
	end

	-- ngß¶i ch½i tuy¬n mµt con trân thú
	if event == "REPLY_MISSION_PET" and this : IsVisible() then
		PetSavvy_SelectPet( tonumber( arg0 ) )
		PetSavvy_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		PetSavvy_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		return
	end

	-- ngß¶i ch½i trên ngß¶i trân thú s¯ li®u phát sinh biªn hóa, chính là Trân Thú Xu¤t Chiªn, nghï ng½i, gia tång mµt con trân thú
	if event == "UPDATE_PET_PAGE" and this : IsVisible() then
		PetSavvy_UpdateSelected()
		PetSavvy_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		PetSavvy_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		return
	end

	-- ngß¶i ch½i trên ngß¶i giäm b¾t mµt con trân thú
	if event == "DELETE_PET" and this : IsVisible() then
		PetSavvy_UpdateSelected()
		PetSavvy_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		PetSavvy_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		return
	end

	-- quan tâm  NPC t°n tÕi cùng phÕm vi
	if event == "OBJECT_CARED_EVENT" and this : IsVisible() then
		if tonumber( arg0 ) ~= theNPC then
			return
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if arg1 == "distance" and tonumber( arg2 ) > MAX_OBJ_DISTANCE or arg1 == "destroy" then
			PetSavvy_Cancel_Clicked()
		end
		return
	end

	if (event == "UNIT_MONEY" and this:IsVisible()) then
		PetSavvy_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	end

	if (event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		PetSavvy_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	end

	-- Tá Khai giao d¸ch m£t biên ð°ng th¶i ðóng cØa nên m£t biên, nhßng là c¥n näy sinh cái m¾i mµt chút trân thú li®t bi¬u
	if (event == "OPEN_EXCHANGE_FRAME" and this:IsVisible()) then
		StopCareObject()
		PetSavvy_Clear()
		Pet : ShowPetList( 0 )
		Pet : ShowPetList( 1 )
		this:Hide()
	end
	
	if (event == "ADJEST_UI_POS" ) then
		PetSavvy_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		PetSavvy_Frame_On_ResetPos()
	end	
		

end

function PetSavvy_Choose_Clicked( type )
	if type == "main" then
		currentChoose = 1
		PetSavvy_Other_PetList1_Select : Disable()
		PetSavvy_Other_PetList2_Select : Enable()
	elseif type == "assis" then
		currentChoose = 2
		PetSavvy_Other_PetList1_Select : Enable()
		PetSavvy_Other_PetList2_Select : Disable()
	else
		return
	end

	-- quan mµt chút m· lÕi, thanh Không s¯ li®u
	Pet : ShowPetList( 0 )
	Pet : ShowPetList( 1 )
end

-- xác ð¸nh
function PetSavvy_OK_Clicked()
	-- ð¥u tiên phán ð¸nh ngß¶i ch½i hay không ð¬ vào c¥n tång lên trân thú, nªu không có ð¬ vào NPCs¨ b¡n ra ð¯i thoÕi cûng phän h°i:
	if mainPet.idx == -1 then
	-- xin ð¬ vào các hÕ phäi tång lên ngµ tính c¤p b§c trân thú.
		ShowSystemTipInfo( "Nh§p Trân Thú c¥n tång c¤p ngµ tính." )
		return
	end

	-- phán ð¸nh ngß¶i ch½i hay không ð¬ vào tham dñ hþp thành trân thú, nªu không có ð¬ vào NPCs¨ b¡n ra ð¯i thoÕi cûng phän h°i:
	if assisPet.idx == -1 then
		-- xin ð¬ vào các hÕ phäi tham dñ hþp thành trân thú.
		ShowSystemTipInfo( "Xin ð¬ vào các hÕ phäi tham dñ hþp thành trân thú." )
		return
	end

	-- phán ðoán phø trþ süng hay không phù hþp ði«u ki®n
	if PetSavvy_Check() == 0 then
		-- nªu không phù hþp t¡c phän h°i
		return
	end

	-- phán ð¸nh ngß¶i ch½i ti«n tài hay không cûng ðü, nªu không ðü s¨ b¡n ra ð¯i thoÕi.
	local savvy = Pet : GetSavvy( mainPet.idx )
	local cost = moneyCosts[savvy]
	if not cost then
		cost = 0
	end

	-- các hÕ ti«n tài không ðü, xin xác nh§n
	local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ");	--???? Vega
	if selfMoney < cost then
		ShowSystemTipInfo( "Ngân lßþng không ðü, hãy xác nh§n." )
		return
	end

	-- gæi ði  UI_Command tiªn hành hþp thành
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "PetSavvy" )
		Set_XSCRIPT_ScriptID( 800104 )
		Set_XSCRIPT_Parameter( 0, mainPet.guid.high )
		Set_XSCRIPT_Parameter( 1, mainPet.guid.low )
		Set_XSCRIPT_Parameter( 2, assisPet.guid.high )
		Set_XSCRIPT_Parameter( 3, assisPet.guid.low )
		Set_XSCRIPT_ParamCount( 4 )
	Send_XSCRIPT()
end

-- ðóng cØa, hüy bö
function PetSavvy_Cancel_Clicked()	
	this:Hide()
end

-- che d¤u
function PetSavvy_Close()
	StopCareObject()
	Pet : ShowPetList( 0 )
	PetSavvy_Clear()
end

function PetSavvy_RemoveMainPet()
	if mainPet.idx ~= -1 then
		Pet : SetPetLocation( mainPet.idx, -1 )
		-- ð±i m¾i trân thú li®t bi¬u m£t biên
		Pet:UpdatePetList()
	end

	mainPet.idx = -1
	mainPet.guid.high = -1
	mainPet.guid.low = -1
	PetSavvy_Pet1_Text : SetText( "" )
end

function PetSavvy_RemoveAssisPet()
	if assisPet.idx ~= -1 then
		Pet : SetPetLocation( assisPet.idx, -1 )
		-- ð±i m¾i trân thú li®t bi¬u m£t biên
		Pet:UpdatePetList()
	end

	assisPet.idx = -1
	assisPet.guid.high = -1
	assisPet.guid.low = -1
	PetSavvy_Pet2_Text : SetText( "" )
end

function PetSavvy_Clear()
	PetSavvy_RemoveMainPet()
	PetSavvy_RemoveAssisPet()

	PetSavvy_Text2 : SetText( "#cFF0000xác xu¤t thành công" )
	PetSavvy_NeedMoney : SetProperty( "MoneyNumber", tostring( 0 ) )

	PetSavvy_OK : Disable()

	currentChoose = -1
	PetSavvy_Other_PetList1_Select : Enable()
	PetSavvy_Other_PetList2_Select : Enable()
end

function PetSavvy_Check()
	if mainPet.idx == -1 or assisPet.idx == -1 then
		return 0
	end

	if mainPet.idx == assisPet.idx then
		ShowSystemTipInfo( "Nh§p 2 Trân thú khác nhau." )
		return 0
	end

	-- phán ð¸nh tham dñ trân thú mang theo c¤p b§c hay không l¾n h½n tß½ng ðß½ng c¥n tång lên trân thú mang theo c¤p b§c, nªu không phäi, t¡c b¡n ra ð¯i thoÕi cûng phän h°i:
	local mainCarryLevel = Pet : GetTakeLevel( mainPet.idx )
	local assisCarryLevel = Pet : GetTakeLevel( assisPet.idx )
	if assisCarryLevel < mainCarryLevel then
		-- các hÕ tham dñ hþp thành trân thú mang theo c¤p b§c Vi a, nh¤t ð¸nh phäi tìm mang theo c¤p b§c l¾n h½n tß½ng ðß½ng bm¾i có th¬ tham dñ hþp thành. (aVi tham dñ hþp thành trân thú mang theo c¤p b§c, bVi c¥n tång lên trân thú mang theo c¤p b§c)
		ShowSystemTipInfo( "C¤p trân thú hþp thành mang theo là " .. assisCarryLevel .. ", c¥n tìm c¤p mang theo l¾n h½n ho£c b¢ng " .. mainCarryLevel .. " m¾i có th¬ hþp thành." )
		return 0
	end

	-- phán ð¸nh tham dñ hþp thành trân thú cái c¯t hay không l¾n h½n tß½ng ðß½ng c¥n tång lên trân thú ngµ tính c¤p b§c, nªu phán ð¸nh có th¬ nào l§p t¡c b¡n ra ð¯i thoÕi cûng phän h°i:
	local savvy = Pet : GetSavvy( mainPet.idx )
	local con = Pet : GetBasic( assisPet.idx )
	if con < savvy then
		-- tham dñ hþp thành trân thú cái c¯t phäi l¾n h½n tß½ng ðß½ng a(aVi c¥n tång lên trân thú ngµ tính c¤p b§c)
		ShowSystemTipInfo( "Trân Thú dùng hþp thành phäi có Cån C¯t b¢ng ho£c trên " .. savvy .. "." )
		return 0
	end

	return 1
end

-- tính toán xác xu¤t thành công
function PetSavvy_CalcSuccOdds()
	if mainPet.idx == -1 then
		PetSavvy_Text2 : SetText( "#cFF0000xác xu¤t thành công" )
		PetSavvy_OK : Disable()
		return
	end

	succOdds = {													-- ???????????
		[0] = 1000,
		[1] = 850,
		[2] = 750,
		[3] = 600,
		[4] = 200,
		[5] = 310,
		[6] = 310,
		[7] = 30,
		[8] = 70,
		[9] = 60,
	}

	local savvy = Pet : GetSavvy( mainPet.idx )
	local str = "#cFF0000Tï l® thành công: "
	local odds = succOdds[savvy]
	if not odds then
		str = "Không th¬ tång"
		PetSavvy_OK : Disable()
	else
		str = str .. math.floor( odds / 10 ) .. "%"
		PetSavvy_OK : Enable()
	end

	PetSavvy_Text2 : SetText( str )
end

-- tính toán ti«n tài tiêu hao
function PetSavvy_CalcCost()
	if mainPet.idx == -1 then
		PetSavvy_NeedMoney : SetProperty( "MoneyNumber", tostring( 0 ) )
		return
	end

	local savvy = Pet : GetSavvy( mainPet.idx )
	local cost = moneyCosts[savvy]
	if not cost then
		cost = 0
	end

	PetSavvy_NeedMoney : SetProperty( "MoneyNumber", tostring( cost ) )
end

function PetSavvy_SelectPet( petIdx )
	if -1 == petIdx then
		return
	end
	
	--trân thú ðã b¸ cái khác m£t biên lña ch÷n thä bài tr× trân thú hþp thành ð« cao ngµ tính m£t biên, t× m£t sau phán ðoán
	if (Pet:GetPetLocation(petIdx) ~= -1 and Pet:GetPetLocation(petIdx) ~= 12) then
		return;
	end

	local petName = Pet : GetPetList_Appoint( petIdx )
	local guidH, guidL = Pet : GetGUID( petIdx )

	-- phán ðoán  petIdex ðÕi bi¬u chính là b¸ tång lên süng vçn là phø trþ süng
	-- nªu là b¸ tång lên süng
	if currentChoose == 1 then

		--phán ðoán hay không b¸ tång lên cùng phø trþ chính là phü là cùng mµt cái
		if assisPet.idx ~= -1 and assisPet.idx == petIdx then
			ShowSystemTipInfo( "Nh§p 2 Trân thú khác nhau." )
			return
		end

		-- nªu nguyên lai ðã lña ch÷n mµt cái b¸ tång lên süng
		-- t¡c thanh Không nguyên lai s¯ li®u
		PetSavvy_RemoveMainPet()

		-- XX nªu nguyên lai còn có phø trþ süng h½n næa phø trþ süng không phù hþp Tân ði«u ki®n
		-- XX t¡c thanh Không phø trþ süng s¯ li®u
		-- bän ghi chép nên süng v¸ trí hào, GUID
		mainPet.idx = petIdx
		mainPet.guid.high = guidH
		mainPet.guid.low = guidL

		-- s¨ trân thú tên ði«n ðªn vån bän khuông trung
		PetSavvy_Pet1_Text : SetText( petName )

		-- c¤p trân thú khóa lÕi, thiªt trí trân thú ðã ð® trình ðªn 2 hào m£t biên l÷
		Pet : SetPetLocation( petIdx, 12 )
		-- ð±i m¾i trân thú li®t bi¬u m£t biên
		Pet:UpdatePetList()

	-- nªu là phø trþ süng
	elseif currentChoose == 2 then
		if PlayerPackage:IsPetLock(petIdx) == 1 then
			PushDebugMessage("Ðã thêm khóa v¾i Trân Thú")
			return
		end

		--phán ðoán hay không b¸ tång lên cùng phø trþ chính là phü là cùng mµt cái
		if mainPet.idx ~= -1 and mainPet.idx == petIdx then
			ShowSystemTipInfo( "Nh§p 2 Trân thú khác nhau." )
			return
		end

		-- phø trþ süng không th¬ m£c trang b¸  zchw
		if Pet:IsPetHaveEquip(petIdx) == 1 then
			PushDebugMessage("#{ZSZB_090211_18}")
			return
		end
		-- XX nªu không có b¸ tång lên süng t°n tÕi
		-- XX t¡c nêu lên c¥n trß¾c ð¬ vào b¸ tång lên süng cûng phän h°i
		-- XX phán ðoán phø trþ süng hay không phù hþp ði«u ki®n
		-- XX nªu không phù hþp t¡c phän h°i
		-- nªu nguyên lai còn có phø trþ süng
		-- t¡c thanh Không nguyên lai s¯ li®u
		PetSavvy_RemoveAssisPet()

		-- bän ghi chép nên süng v¸ trí hào, GUID
		assisPet.idx = petIdx
		assisPet.guid.high = guidH
		assisPet.guid.low = guidL

		-- s¨ trân thú tên ði«n ðªn vån bän khuông trung
		PetSavvy_Pet2_Text : SetText( petName )

		-- c¤p trân thú khóa lÕi, thiªt trí trân thú ðã ð® trình ðªn 2 hào m£t biên l÷
		Pet : SetPetLocation( petIdx, 12 )
		-- ð±i m¾i trân thú li®t bi¬u m£t biên
		Pet:UpdatePetList()
	end

	-- ð±i m¾i ti«n tài cùng tÖ l® bi¬u hi®n
	PetSavvy_CalcSuccOdds()
	PetSavvy_CalcCost()

end

function PetSavvy_UpdateSelected()
	
	-- phán ðoán b¸ lña ch÷n trân thú hay không còn · tay nãi lý
	if mainPet.idx ~= -1 then
		local newIdx = Pet : GetPetIndexByGUID( mainPet.guid.high, mainPet.guid.low )
		Pet : SetPetLocation( mainPet.idx, -1 )
		-- nªu không · t¡c san ðiªu
		if newIdx == -1 then
			mainPet.idx = -1
			mainPet.guid.high = -1
			mainPet.guid.low = -1
			PetSavvy_Pet1_Text : SetText( "" )
			PetSavvy_Text2 : SetText( "#cFF0000xác xu¤t thành công" )
			PetSavvy_OK : Disable()
		-- nªu không phán ðoán trân thú v¸ trí hay không phát sinh biªn hóa
		elseif newIdx ~= mainPet.idx then
			-- nªu phát sinh biªn hóa t¡c ð¯i âm trí tiªn hành ð±i m¾i
			mainPet.idx = newIdx
		end
	end

	-- phán ðoán b¸ lña ch÷n trân thú hay không còn · tay nãi lý
	if assisPet.idx ~= -1 then
		local newIdx = Pet : GetPetIndexByGUID( assisPet.guid.high, assisPet.guid.low )
		Pet : SetPetLocation( assisPet.idx, -1 )
		-- nªu không · t¡c san ðiªu
		if newIdx == -1 then
			assisPet.idx = -1
			assisPet.guid.high = -1
			assisPet.guid.low = -1
			PetSavvy_Pet2_Text : SetText( "" )
		-- nªu không phán ðoán trân thú v¸ trí hay không phát sinh biªn hóa
		elseif newIdx ~= assisPet.idx then
			-- nªu phát sinh biªn hóa t¡c ð¯i âm trí tiªn hành ð±i m¾i
			assisPet.idx = newIdx
		end
	end

end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject( objCaredId )
	theNPC = DataPool : GetNPCIDByServerID( objCaredId )
	if theNPC == -1 then
		PushDebugMessage("Chßa phát hi®n NPC")
		this : Hide()
		return
	end

	this : CareObject( theNPC, 1, "PetSavvy" )
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject()
	this : CareObject( theNPC, 0, "PetSavvy" )
	theNPC = -1
end


function PetSavvy_Frame_On_ResetPos()
  PetSavvy_Frame:SetProperty("UnifiedPosition", g_PetSavvy_Frame_UnifiedPosition);
end
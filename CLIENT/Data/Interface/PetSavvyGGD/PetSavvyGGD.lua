-- PetSavvyGGD.lua
-- trân thú tång lên ngµ tính (dùng cái c¯t ðan)

local mainPet = { idx = -1, guid = { high = -1, low = -1 } }
local assisPet = { idx = -1, guid = { high = -1, low =-1 } }

local theNPC = -1													-- ?? NPC
local MAX_OBJ_DISTANCE = 3.0
local g_PetSavvyGGD_YuanbaoPay=1

local currentChoose = -1

local moneyCosts = {													-- ???????????
	[0] = 100,
	[1] = 110,
	[2] = 121,
	[3] = 133,
	[4] = 146,
	[5] = 161,
	[6] = 177,
	[7] = 194,
	[8] = 214,
	[9] = 235,
	[10] = 25937,
	[11] = 28531,
	[12] = 31384,
	[13] = 34523,
	[14] = 37975,
}

-- ngµ tính c¤p b§c ð¯i Ñng nguyên bäo
local YuanBaoCosts = {
	[0] = 86666,
	[1] = 86666,
	[2] = 86666,
	[3] = 86666,
	[4] = 86666,
	[5] = 86666,
	[6] = 86666,
	[7] = 86666,
	[8] = 86666,
	[9] = 86666,
}


local WX_10 = 0
local WX_15 = 1
local UI_TYPE = 0

local g_PetSavvyGGD_Frame_UnifiedPosition;

function PetSavvyGGD_PreLoad()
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
	this : RegisterEvent("QUICKUP_PET_SENDMSG",true)				--????
end

function PetSavvyGGD_OnLoad()
	PetSavvyGGD_Clear()
	 g_PetSavvyGGD_Frame_UnifiedPosition=PetSavvyGGD_Frame:GetProperty("UnifiedPosition");
end


function PetSavvyGGD_OK_Clicked()
	-- ð¥u tiên phán ð¸nh ngß¶i ch½i hay không ð¬ vào c¥n tång lên trân thú, nªu không có ð¬ vào NPCs¨ b¡n ra ð¯i thoÕi cûng phän h°i:
	if mainPet.idx == -1 then
	-- xin ð¬ vào các hÕ phäi tång lên ngµ tính c¤p b§c trân thú.
		ShowSystemTipInfo( "Nh§p Trân Thú c¥n tång c¤p ngµ tính." )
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
	
	--ki¬m tra cái c¯t ðan
	local nSavvyNeed = savvy+1;	
	local nItemIdGenGuDan = 0;
	local nItemIdGenGuDanBind = 0; --??????
	local msgTemp;
	
	if nSavvyNeed >= 1 and nSavvyNeed <= 3 then
		msgTemp = "Th¤p";
		nItemIdGenGuDan = 30502000;
		nItemIdGenGuDanBind = 30504038;
	elseif nSavvyNeed >= 4 and nSavvyNeed <= 6 then
		msgTemp = "Trung"
		nItemIdGenGuDan = 30502001;
	elseif nSavvyNeed >= 7 and nSavvyNeed <= 10 then
		msgTemp = "Cao"
		nItemIdGenGuDan = 30502002;
	elseif nSavvyNeed >= 11 and nSavvyNeed <= 15 then
		msgTemp = "Siêu"
		nItemIdGenGuDan = 30502004;
	end
	
	local bExist = IsItemExist( nItemIdGenGuDan );
	if(bExist <= 0 and nItemIdGenGuDanBind ~= 0) then
		bExist = IsItemExist( nItemIdGenGuDanBind );
	end
	
	if bExist <= 0 then
		local msg = "Nâng ngµ tính ðªn "..nSavvyNeed.." C¥n "..msgTemp.."c¤p cån c¯t ðan.";
		PetSavvyGGD_GGD : SetText( msg );
		-- SetNotifyTip( msg );
		-- return;
	end
	
	-- gæi ði  UI_Command tiªn hành hþp thành
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "PetSavvy" )
		Set_XSCRIPT_ScriptID( 800106 )
		Set_XSCRIPT_Parameter( 0, mainPet.guid.high )
		Set_XSCRIPT_Parameter( 1, mainPet.guid.low )	
		Set_XSCRIPT_Parameter( 2, g_PetSavvyGGD_YuanbaoPay )	
		Set_XSCRIPT_ParamCount( 3 )
	Send_XSCRIPT()
	
end

-- ðóng cØa, hüy bö
function PetSavvyGGD_Cancel_Clicked()
	this : Hide()
end

-- lña ch÷n trân thú
function PetSavvyGGD_SelectPet( petIdx )
	if -1 == petIdx then
		return
	end
	
	--trân thú ðã b¸ cái khác m£t biên lña ch÷n
	if (Pet:GetPetLocation(petIdx) ~= -1) then
		return;
	end
	
	local petName = Pet : GetPetList_Appoint( petIdx )
	local guidH, guidL = Pet : GetGUID( petIdx )


	-- nªu nguyên lai ðã lña ch÷n mµt cái b¸ tång lên süng
	-- t¡c thanh Không nguyên lai s¯ li®u
	PetSavvyGGD_RemoveMainPet()
	
	local savvy = Pet : GetSavvy( petIdx )
	local nGen = Pet:GetType(petIdx) ;
	
	if UI_TYPE == WX_10 then
		if savvy <=9 then
			-- s¨ trân thú tên ði«n ðªn vån bän khuông trung
			PetSavvyGGD_Pet : SetText( petName )
			-- c¤p trân thú khóa lÕi, thiªt trí trân thú ðã ð® trình ðªn 3 hào m£t biên l÷
			Pet : SetPetLocation( petIdx, 3 )
			-- ð±i m¾i trân thú li®t bi¬u m£t biên
			Pet:UpdatePetList()	
		else
			PetSavvyGGD_Pet : SetText( "" )
			PetSavvyGGD_GGD : SetText( "" )
			PetSavvyGGD_NeedMoney : SetProperty( "MoneyNumber", 0 )
			PetSavvyGGD_Text2 : SetText( "Không th¬ tång" )
			PetSavvyGGD_OK:Disable();
			PetSavvyGGD_Quick:Disable()
			PetSavvyGGD_Quick:SetText( "#{ZSKJT_130507_1}" )
			PetSavvyGGD_Quick_Up_Animate:Play(false)
			return
		end
	end

	if UI_TYPE == WX_15 then
		
		PetSavvyGGD_Pet : SetText( "" )
		PetSavvyGGD_GGD : SetText( "" )	
		PetSavvyGGD_NeedMoney : SetProperty( "MoneyNumber", 0 )
		PetSavvyGGD_Text2 : SetText( "" )
		PetSavvyGGD_OK:Disable();
		PetSavvyGGD_Quick:Disable()
		PetSavvyGGD_Quick:SetText( "#{ZSKJT_130507_1}" )
		PetSavvyGGD_Quick_Up_Animate:Play(false)
		
		--biªn äo trân thú
		if nGen >= 100 then
			if savvy < 15 then
				if savvy >= 10 then
					-- s¨ trân thú tên ði«n ðªn vån bän khuông trung
					PetSavvyGGD_Pet : SetText( petName )
					-- c¤p trân thú khóa lÕi, thiªt trí trân thú ðã ð® trình ðªn 3 hào m£t biên l÷
					Pet : SetPetLocation( petIdx, 3 )
					-- ð±i m¾i trân thú li®t bi¬u m£t biên
					Pet:UpdatePetList()
				else
					SetNotifyTip("#{RXZS_090804_26}")	--???10?????????????????
					return
				end
			else
				--biªn äo trân thú ngµ tính l¾n h½n 14 s¨ không có th¬ nh¡c lÕi thång. . . .
				SetNotifyTip("#{RXZS_090804_27}")	--??????????15??????????
				return
			end
		else
			--phi biªn äo trân thú
			SetNotifyTip("#{RXZS_090804_25}")	--??????????10?????????????????
			return
		end
	end

	-- bän ghi chép nên süng v¸ trí hào, GUID
	mainPet.idx = petIdx
	mainPet.guid.high = guidH
	mainPet.guid.low = guidL
	
	--ð±i m¾i ti«n tài cùng tÖ l® bi¬u hi®n
	PetSavvyGGD_CalcSuccOdds()
	PetSavvyGGD_CalcCost()
	--ki¬m tra  cùng c¯t  ðan
	local nSavvyNeed = savvy+1;	
	local nItemIdGenGuDan = 0;
	local msgTemp;
	
	if nSavvyNeed >= 1 and nSavvyNeed <= 3 then
		msgTemp = "Th¤p";		
	elseif nSavvyNeed >= 4 and nSavvyNeed <= 6 then
		msgTemp = "Trung"		
	elseif nSavvyNeed >= 7 and nSavvyNeed <= 10 then
		msgTemp = "Cao"		
	elseif nSavvyNeed >= 11 and nSavvyNeed <= 15 then
		msgTemp = "Siêu"		
	end
	
	local bExist = IsItemExist( nItemIdGenGuDan );
	
	if bExist <= 0 then
		local msg = "Nâng ngµ tính ðªn "..nSavvyNeed.." C¥n "..msgTemp.."c¤p cån c¯t ðan.";
		PetSavvyGGD_GGD : SetText( msg );		
		return;
	end

end

function PetSavvyGGD_OnEvent(event)

	--PushDebugMessage("PetSavvyGGD : "..event);

	if event == "UI_COMMAND" and tonumber( arg0 ) == 19820425 then	-- ????
		if this : IsVisible() then									-- ???????????
			return
		end
		UI_TYPE = WX_10
		PetSavvyGGD_Text:SetText("#{INTERFACE_XML_1030}")

		this : Show()
		PetSavvyGGD_Pet : SetText( "" )
		PetSavvyGGD_Text2 : SetText( "" )
		PetSavvyGGD_NeedMoney:SetProperty("MoneyNumber", tostring(0));
		local npcObjId = Get_XParam_INT( 0 )
		BeginCareObject( npcObjId )
		PetSavvyGGD_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		PetSavvyGGD_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		PetSavvyGGD_OK:Disable();
		PetSavvyGGD_Quick:Disable()
		PetSavvyGGD_Quick:SetText( "#{ZSKJT_130507_1}" )
		PetSavvyGGD_Quick_Up_Animate:Play(false)
		if g_PetSavvyGGD_YuanbaoPay == 1 or g_PetSavvyGGD_YuanbaoPay == 0 then
			PetSavvyGGD_Blank_Queren:SetCheck(g_PetSavvyGGD_YuanbaoPay)
		end
		return
	end

	if event == "UI_COMMAND" and tonumber(arg0) == 20090812 then
		if this : IsVisible() then									-- ???????????
			return
		end
		UI_TYPE = WX_15
		PetSavvyGGD_Text:SetText("#{RXZS_XML_32}")

		this : Show()
		PetSavvyGGD_Pet : SetText( "" )
		PetSavvyGGD_Text2 : SetText( "" )
		PetSavvyGGD_NeedMoney:SetProperty("MoneyNumber", tostring(0));
		local npcObjId = Get_XParam_INT( 0 )
		BeginCareObject( npcObjId )
		PetSavvyGGD_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		PetSavvyGGD_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		PetSavvyGGD_OK:Disable();
		PetSavvyGGD_Quick:Disable()
		PetSavvyGGD_Quick:SetText( "#{ZSKJT_130507_1}" )
		PetSavvyGGD_Quick_Up_Animate:Play(false)
		if g_PetSavvyGGD_YuanbaoPay == 1 or g_PetSavvyGGD_YuanbaoPay == 0 then
			PetSavvyGGD_Blank_Queren:SetCheck(g_PetSavvyGGD_YuanbaoPay)
		end
		return

	end

	-- ngß¶i ch½i tuy¬n mµt con trân thú
	if ( event == "REPLY_MISSION_PET" and this:IsVisible() )then
		--PetSavvyGGD_GGD : SetText( "" );
		PetSavvyGGD_SelectPet( tonumber( arg0 ) )
	
		PetSavvyGGD_SelfMoney_Text:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		PetSavvyGGD_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		return
	end

	-- ngß¶i ch½i trên ngß¶i trân thú s¯ li®u phát sinh biªn hóa, chính là Trân Thú Xu¤t Chiªn, nghï ng½i, gia tång mµt con trân thú
	if event == "UPDATE_PET_PAGE" and this : IsVisible() then
		PetSavvyGGD_UpdateSelected()
		PetSavvyGGD_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		PetSavvyGGD_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		return
	end

	-- ngß¶i ch½i trên ngß¶i giäm b¾t mµt con trân thú
	if event == "DELETE_PET" and this : IsVisible() then
		PetSavvyGGD_UpdateSelected()
		PetSavvyGGD_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		PetSavvyGGD_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		return
	end

	-- quan tâm  NPC t°n tÕi cùng phÕm vi
	if event == "OBJECT_CARED_EVENT" and this : IsVisible() then
		Pet : ShowPetList( 0 )
		if tonumber( arg0 ) ~= theNPC then
			return
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if arg1 == "distance" and tonumber( arg2 ) > MAX_OBJ_DISTANCE or arg1 == "destroy" then			
			PetSavvyGGD_Cancel_Clicked()
		end
		return
	end

	if (event == "UNIT_MONEY" and this:IsVisible()) then
		PetSavvyGGD_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	end

	if (event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		PetSavvyGGD_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	end
	
	-- Tá Khai giao d¸ch m£t biên ð°ng th¶i ðóng cØa nên m£t biên, nhßng là c¥n näy sinh cái m¾i mµt chút trân thú li®t bi¬u
	if (event == "OPEN_EXCHANGE_FRAME" and this:IsVisible()) then
		StopCareObject()
		PetSavvyGGD_Clear()
		Pet : ShowPetList( 0 )
		Pet : ShowPetList( 1 )
		this:Hide()
	end
	
	 if (event == "ADJEST_UI_POS" ) then
		PetSavvyGGD_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		PetSavvyGGD_Frame_On_ResetPos()
	end
		
	if (event == "QUICKUP_PET_SENDMSG") and (tonumber(arg0) == 1) then
		PetSavvyGGD_ExeScript()
	end
end

function PetSavvyGGD_Choose_Clicked( type )

	-- quan mµt chút m· lÕi, thanh Không s¯ li®u
	Pet : ShowPetList( 0 )
	Pet : ShowPetList( 1 )
end


function PetSavvyGGD_Close()
	Pet : ShowPetList( 0 )
	StopCareObject()
	PetSavvyGGD_Clear()
end

function PetSavvyGGD_RemoveMainPet()
	if mainPet.idx ~= -1 then
		Pet : SetPetLocation( mainPet.idx, -1 )
		-- ð±i m¾i trân thú li®t bi¬u m£t biên
		Pet:UpdatePetList()
	end

	mainPet.idx = -1
	mainPet.guid.high = -1
	mainPet.guid.low = -1
end

function PetSavvyGGD_Clear()
	PetSavvyGGD_RemoveMainPet()
	PetSavvyGGD_GGD : SetText( "" );
	PetSavvyGGD_Pet : SetText( "" );
	PetSavvyGGD_Text2 : SetText( "#cFF0000xác xu¤t thành công" )
	PetSavvyGGD_NeedMoney : SetProperty( "MoneyNumber", tostring( 0 ) )

	PetSavvyGGD_OK : Disable()
	PetSavvyGGD_Quick:Disable()
	PetSavvyGGD_Quick:SetText( "#{ZSKJT_130507_1}" )
	PetSavvyGGD_Quick_Up_Animate:Play(false)
	currentChoose = -1
end

-- tính toán xác xu¤t thành công
function PetSavvyGGD_CalcSuccOdds()
	if mainPet.idx == -1 then
		PetSavvyGGD_Text2 : SetText( "#cFF0000xác xu¤t thành công" )
		PetSavvyGGD_OK : Disable()
		PetSavvyGGD_Quick:Disable()
		PetSavvyGGD_Quick:SetText( "#{ZSKJT_130507_1}" )
		PetSavvyGGD_Quick_Up_Animate:Play(false)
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
		[9] = 100,
		[10] = 30,
		[11] = 30,
		[12] = 30,
		[13] = 30,
		[14] = 30,

	}

	local savvy = Pet : GetSavvy( mainPet.idx )
	local str = "#cFF0000"
	local odds = succOdds[savvy]
	if not odds then
		str = "Không th¬ tång"
		PetSavvyGGD_OK : Disable()
		PetSavvyGGD_Quick:Disable()
		PetSavvyGGD_Quick:SetText( "#{ZSKJT_130507_1}" )
		PetSavvyGGD_Quick_Up_Animate:Play(false)
	else
		str = str .. math.floor( odds / 10 ) .. "%"
		PetSavvyGGD_OK : Enable()
		PetSavvyGGD_Quick:Enable()
		PetSavvyGGD_Quick : SetText( "#{ZSKJT_130428_1}" )
		PetSavvyGGD_Quick_Up_Animate:Play(true)
	end

	PetSavvyGGD_Text2 : SetText( str )
end

-- tính toán ti«n tài tiêu hao
function PetSavvyGGD_CalcCost()
	if mainPet.idx == -1 then
		PetSavvyGGD_NeedMoney : SetProperty( "MoneyNumber", tostring( 0 ) )
		return
	end

	local savvy = Pet : GetSavvy( mainPet.idx )
	local cost = moneyCosts[savvy]
	if not cost then
		cost = 0
	end

	PetSavvyGGD_NeedMoney : SetProperty( "MoneyNumber", tostring( cost ) )
end


function PetSavvyGGD_UpdateSelected()
	
	-- phán ðoán b¸ lña ch÷n trân thú hay không còn · tay nãi lý
	if mainPet.idx ~= -1 then
		local newIdx = Pet : GetPetIndexByGUID( mainPet.guid.high, mainPet.guid.low )
		Pet : SetPetLocation( mainPet.idx, -1 )
		-- nªu không · t¡c san ðiªu
		if newIdx == -1 then
			mainPet.idx = -1
			mainPet.guid.high = -1
			mainPet.guid.low = -1
			PetSavvyGGD_Pet : SetText( "" )
			PetSavvyGGD_Text2 : SetText( "#cFF0000xác xu¤t thành công" )
			PetSavvyGGD_OK : Disable()
			PetSavvyGGD_Quick:Disable()
			PetSavvyGGD_Quick:SetText( "#{ZSKJT_130507_1}" )
			PetSavvyGGD_Quick_Up_Animate:Play(false)
		-- nªu không phán ðoán trân thú v¸ trí hay không phát sinh biªn hóa
		elseif newIdx ~= mainPet.idx then
			-- nªu phát sinh biªn hóa t¡c ð¯i âm trí tiªn hành ð±i m¾i
			mainPet.idx = newIdx
		end
	end

	PetSavvyGGD_SelectPet( mainPet.idx );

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

	this : CareObject( theNPC, 1, "PetSavvyGGD" )
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject()
	this : CareObject( theNPC, 0, "PetSavvyGGD" )
	Pet : ShowPetList( 0 )
	theNPC = -1
end


function PetSavvyGGD_Frame_On_ResetPos()
  PetSavvyGGD_Frame:SetProperty("UnifiedPosition", g_PetSavvyGGD_Frame_UnifiedPosition);
end



--mau l© tång lên cái nút ¤n hÕ ---
function PetSavvyGGD_Quick_Up_Clicked()
	if PetSavvyGGD_check() == 0 then 
	
		local savvy = Pet : GetSavvy( mainPet.idx )	
		local petName = Pet : GetPetList_Appoint( mainPet.idx )
		local cost = YuanBaoCosts[savvy]
		--b¡n ra xác nh§n khuông
		PushEvent("QUICKUP_PET_CONFIRM", 1, tonumber(savvy), tonumber(cost),0, tostring(petName))

	end
end

-- mau l© tång lên ði«u ki®n phán ðoán
function PetSavvyGGD_check()
	--C¤p 15 phán ðoán
	local mylevel = Player:GetData("LEVEL");
	if mylevel < 15 then
		PushDebugMessage("#{ZSKJT_130717_01}")
		return 1
	end
	--tÕm th¶i không có an toàn sñ ki®n cùng m§t bäo api

	--ngß¶i ch½i trß¾c m£t hay không ðã lña ch÷n mµt con trân thú
	if mainPet.idx == -1 then
		PushDebugMessage("#{ZSKJT_130428_3}")
		return 1
	end

	--trß¾c m£t s· lña ch÷n trân thú hay không b¸ vây b¸ khóa trÕng thái
	if (Pet:IsProtect(mainPet.idx) == 1) then
		PushDebugMessage("#{ZSKSSJ_081113_06}")
		return 1
	end

	--trß¾c m£t s· lña ch÷n trân thú hay không b¸ vây xu¤t chiªn trÕng thái
	local petname,status = Pet:GetPetList_Appoint(mainPet.idx)
	if (status == "on_fight") then
		PushDebugMessage("#{ZSKJT_130428_23}")
		return 1
	end
	--trß¾c m£t s· lña ch÷n trân thú ngµ tính hay không nhö 10
	local savvy = Pet : GetSavvy( mainPet.idx )
	if savvy >= 10 then 
		PushDebugMessage("#{ZSKJT_130428_4}")
		return 1
	end

	return 0
end

function PetSavvyGGD_ExeScript()	
	if PetSavvyGGD_check() == 0 then 
		-- PushDebugMessage("text xtcc")
		-- -- gæi ði  UI_Command tiªn hành hþp thành
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "QuickPetSavvy" )
			Set_XSCRIPT_ScriptID( 800106 )
			Set_XSCRIPT_Parameter( 0, mainPet.guid.high )
			Set_XSCRIPT_Parameter( 1, mainPet.guid.low )	
			Set_XSCRIPT_ParamCount( 2 )
		Send_XSCRIPT()
	end
	
end

function PetSavvyGGD_Blank_Queren_Clicked() 
	g_PetSavvyGGD_YuanbaoPay = PetSavvyGGD_Blank_Queren:GetCheck();
end
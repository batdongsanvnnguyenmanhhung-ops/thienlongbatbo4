--UI COMMAND ID 19824 by hukai 39440~39446

local g_clientNpcId = -1;

local g_ConsumeMoney = -1;	--?????
local g_NotifyBind = 1;
local PetMedicineHC_BTN = {};

function PetMedicineHC_PreLoad()

	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("UNIT_MONEY");
	this:RegisterEvent("MONEYJZ_CHANGE");
	this:RegisterEvent("PETMEDICINEHC");
	this:RegisterEvent("RESUME_ENCHASE_GEM") --????????????????????????????????ClientLib?Game???Gxx?????????
	
end

function PetMedicineHC_OnLoad()
	PetMedicineHC_BTN[1] = {PetMedicineHC_Space1, -1}; --{???,?????}
	PetMedicineHC_BTN[2] = {PetMedicineHC_Space2, -1};
	PetMedicineHC_BTN[3] = {PetMedicineHC_Space3, -1};
	PetMedicineHC_BTN[4] = {PetMedicineHC_Space4, -1};
	PetMedicineHC_BTN[5] = {PetMedicineHC_Space5, -1};
end

function PetMedicineHC_OnEvent(event)

	if(event == "UI_COMMAND" and tonumber(arg0) == 19824) then
		if this : IsVisible() then									-- ???????????
			return
		end
		PetMedicineHC_Clear()
		PetMedicineHC_OnShow()

		local npcObjId = Get_XParam_INT(0)
		g_clientNpcId = DataPool : GetNPCIDByServerID(npcObjId)
		if g_clientNpcId == -1 then
			PushDebugMessage("Chßa phát hi®n NPC")
			PetMedicineHC_Close()
			return
		end
		
		this : CareObject( g_clientNpcId, 1, "PetMedicineHC" )
	elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= g_clientNpcId) then
			return;
		end
		
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE or arg1=="destroy" then
			PetMedicineHC_Close()
		end
	
	elseif (event == "PETMEDICINEHC" and this:IsVisible()) then
		if( arg0 == nil or arg1 == nil ) then
			return;
		end
		
		PetMedicineHC_UpdateGoods(tonumber(arg0),tonumber(arg1))
	elseif (event == "UNIT_MONEY" and this:IsVisible()) then
		PetMedicineHC_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	elseif (event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		PetMedicineHC_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
	elseif event == "RESUME_ENCHASE_GEM" and this:IsVisible() then
		--67~71 trong lúc ðó
		PetMedicineHC_CancelGoods(tonumber(arg0)-66)
	end

end

function PetMedicineHC_OnShow()
	PetMedicineHC_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	PetMedicineHC_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
	this : Show()
end

function PetMedicineHC_UpdateGoods(nUIPos, nGoodsIndex)
	
	--hay không thêm khóa. . . .
	if PlayerPackage:IsLock(nGoodsIndex) == 1 then
		PushDebugMessage("#{Item_Locked}")
		return
	end
	
	local goodsID = PlayerPackage : GetItemTableIndex( nGoodsIndex )
	
	--t×ng v¸ trí ð«u phán ðoán mµt l¥n, bäo hi¬m
	for i = 1, 5 do
		if PetMedicineHC_BTN[i][2] ~= -1 then
			local PosGoodsID = PlayerPackage : GetItemTableIndex( PetMedicineHC_BTN[i][2] )
			if PosGoodsID ~= -1 and goodsID ~= PosGoodsID then
				PushDebugMessage("#{JNHC_81015_15}")
				return
			end
		end
	end
	
	if nUIPos == 0 then --??????????
		for i = 1, 5 do
			if PetMedicineHC_BTN[i][2] == -1 then
				nUIPos = i
				break
			end
		end
		
		if nUIPos == 0 then--????????
			return
		end
	end
	
	if nUIPos < 0 or nUIPos > 5 then
		return
	end
	
	local AfterMedicineHC,Money = Pet:GetPetPetMedicineHC(goodsID)
	--trong ngoài m£t không có s¨ không linh mçn Thú Ðan
	if not AfterMedicineHC or not Money or AfterMedicineHC == -100 or Money == -100 then --100???????????????????-1
		PushDebugMessage("#{JNHC_81015_13}")
		return
	end
	
	--trong ngoài m£t có nhßng là hþp thành sau IDlà -1 tö vë tÕm không ra phóng Ðích, trß¾c m¡t hþp thành cao nh¤t m· ra ðªn C¤p 2 hþp C¤p 3
	if AfterMedicineHC == -1 or Money == -1 then
		PushDebugMessage("#{JNHC_81015_14}")
		return
	end
	
	--trß¾c hüy bö phía trß¾c ð¬ vào v§t ph¦m hi®u quä
	PetMedicineHC_CancelGoods(nUIPos)
	g_ConsumeMoney = Money
	
	--PushDebugMessage("g_ConsumeMoney "..g_ConsumeMoney)
	
	local theAction = EnumAction(nGoodsIndex, "packageitem");
	if theAction:GetID() ~= 0 then
		PetMedicineHC_BTN[nUIPos][1]:SetActionItem(theAction:GetID());
	end
	PetMedicineHC_BTN[nUIPos][2] = nGoodsIndex;
	LifeAbility : Lock_Packet_Item(nGoodsIndex,1);
	
	--PushDebugMessage("btn "..PetMedicineHC_BTN[nUIPos][2])
	
	--hay không phóng cu¯i cùng mµt cái
	for i = 1, 5 do
		if PetMedicineHC_BTN[i][2] == -1 then
			return
		end
	end
	
	PetMedicineHC_NeedMoney:SetProperty("MoneyNumber", tostring(g_ConsumeMoney))--?????????
	PetMedicineHC_OK:Enable()
	PetMedicineHC_SuccessValue:SetText("#cFF0000xác xu¤t thành công  100%")
	g_NotifyBind = 1
end

function PetMedicineHC_Cancel_Clicked()
	PetMedicineHC_Close()
end

function PetMedicineHC_CancelGoods(nGoodsIndex)
	if nGoodsIndex >=1 and nGoodsIndex <= 5 then
		PetMedicineHC_BTN[nGoodsIndex][1]:SetActionItem(-1) --????
		if PetMedicineHC_BTN[nGoodsIndex][2] ~= -1 then
			LifeAbility : Lock_Packet_Item(PetMedicineHC_BTN[nGoodsIndex][2],0);
		end
		PetMedicineHC_BTN[nGoodsIndex][2] = -1							--????????
		
		--t¤t cä m£t biên ð«u rõ ràng, t¡c thiªt trí cái nút không th¬ dùng
		local isfindempty = 0
		for i = 1, 5 do
			if PetMedicineHC_BTN[i][2] == -1 then
				isfindempty = 1
				break
			end
		end
		
		if isfindempty == 1 then
			g_ConsumeMoney = -1
			PetMedicineHC_OK:Disable()
			PetMedicineHC_SuccessValue:SetText("Không th¬ hþp thành")
		end
		
	end
end

function PetMedicineHC_Clear()
	g_ConsumeMoney = -1;
	g_NotifyBind = 1;
	
	for i = 1, 5 do
		PetMedicineHC_CancelGoods(i)
	end

	--PetMedicineHC_OK:Disable()
	PetMedicineHC_SelfMoney:SetProperty("MoneyNumber", "")
	PetMedicineHC_SelfJiaozi:SetProperty("MoneyNumber", "")
	PetMedicineHC_NeedMoney:SetProperty("MoneyNumber", "")
	--PetMedicineHC_SuccessValue: SetText("không th¬ hþp thành")
end

function PetMedicineHC_Close()
	this:Hide()
	this:CareObject(g_clientNpcId, 0, "PetMedicineHC")
	g_clientNpcId = -1
	PetMedicineHC_Clear()
end

function PetMedicineHC_Frame_OnHiden()
	PetMedicineHC_Close()
end

function PetMedicineHC_OK_Clicked()
	
	if g_ConsumeMoney < 0 then
		return
	end
	
	--ki¬m tra ðo lß¶ng v§t ph¦m hß¾ng dçn tra cÑu, ki¬m tra ðo lß¶ng buµc ð¸nh trÕng thái
	local bHaveBind = 0
	for i = 1, 5 do
		if PetMedicineHC_BTN[i][2] == -1 then
			return
		end
		if GetItemBindStatus( PetMedicineHC_BTN[i][2] ) == 1 then
			bHaveBind = 1
		end
	end
	
	--hay không ti«n tài cûng ðü
	if Player:GetData("MONEY")+Player:GetData("MONEY_JZ") < g_ConsumeMoney then
		PushDebugMessage("#{JNHC_81015_18}#{_EXCHG"..g_ConsumeMoney.."}.")
		return
	end
	
	--nªu có buµc ð¸nh t¡c c¥n nêu lên
	if bHaveBind == 1 and g_NotifyBind == 1 then
		GameProduceLogin:ShowMessageBox("#{JNHC_81015_19}","OK", "-1")
		g_NotifyBind = 0
		return
	end
	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("PetMedicineHC");
		Set_XSCRIPT_ScriptID(311112);
		for i = 1, 5 do
			Set_XSCRIPT_Parameter(i-1,PetMedicineHC_BTN[i][2]);
		end
		Set_XSCRIPT_ParamCount(5);
	Send_XSCRIPT();
	
	--hþp thành m£t biên không liên quan bª
	PetMedicineHC_Clear()
	PetMedicineHC_OnShow()
	
end
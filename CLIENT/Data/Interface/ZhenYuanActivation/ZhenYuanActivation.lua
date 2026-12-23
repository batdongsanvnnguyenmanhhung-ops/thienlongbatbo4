--chân nguyên kích hoÕt m£t biên

local ZhenYuanActivation_EquipArray
local ZhenYuanActivation_PneumaArray
local ZhenYuanActivation_Feng={}
--local --ZhenYuanActivation_PneumaArray_BKG = {}
local ZhenYuanActivation_EquipArray_BKG = {}
--local ZhenYuanActivation_InfoText={}
local ZhenYuanActivation_Animate={}
local ZhenYuanActivation_EquipImage={}
local ZhenYuanActivation_PageNum = 6
local ZhenYuanActivation_TabIndex = 0
local ZhenYuanActivation_SelectIndex = 0
local ZhenYuanActivation_ObjCared
local ZhenYuanActivation_MF={589, 590, 591, 592, 593, 594, 595, 596, 597, 598, 599, 600}
local ZhenYuanActivation_Mid = 1602

local g_TipsNum_MiZhenZhi = 0 --??????tips?
local g_bShowTips=0
local g_MissionID_MiZhenZhi = 1602
--s¯ li®u bi¬u hi®n
local ZhenYuanActivation_JiaoZi={
10,
15,
20,
25,
30,
35,
40,
45,
50,
56,
61,
66,
0,
}

function ZhenYuanActivation_PreLoad()
	this:RegisterEvent("PNEUMAITEM_CHANGED")
	this:RegisterEvent("REFRESH_EQUIP")
	this:RegisterEvent("UPDATE_ACTION")
	this:RegisterEvent("PNEUMA_EXPCHIP_CHANGED")
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("MONEYJZ_CHANGE");
	this:RegisterEvent("UNIT_MONEY");
end


function ZhenYuanActivation_OnLoad()
	ZhenYuanActivation_EquipArray_BKG={
	ZhenYuanActivation_EquipBKG1,ZhenYuanActivation_EquipBKG2,ZhenYuanActivation_EquipBKG3,ZhenYuanActivation_EquipBKG4,ZhenYuanActivation_EquipBKG5,ZhenYuanActivation_EquipBKG6,
	}
	ZhenYuanActivation_EquipArray={
	ZhenYuanActivation_Equip1, ZhenYuanActivation_Equip2, ZhenYuanActivation_Equip3, ZhenYuanActivation_Equip4, ZhenYuanActivation_Equip5, ZhenYuanActivation_Equip6,
	}
	ZhenYuanActivation_PneumaArray={
	ZhenYuanActivation_Slots1, ZhenYuanActivation_Slots2, ZhenYuanActivation_Slots3, ZhenYuanActivation_Slots4, ZhenYuanActivation_Slots5, ZhenYuanActivation_Slots6,
	}
	--ZhenYuanActivation_PneumaArray_BKG = {
	--ZhenYuanActivation_SlotsBKG1,ZhenYuanActivation_SlotsBKG2,ZhenYuanActivation_SlotsBKG3,ZhenYuanActivation_SlotsBKG4,ZhenYuanActivation_SlotsBKG5,ZhenYuanActivation_SlotsBKG6,
	--}
	ZhenYuanActivation_Feng={
	ZhenYuanActivation_Feng1,ZhenYuanActivation_Feng2,ZhenYuanActivation_Feng3,ZhenYuanActivation_Feng4,ZhenYuanActivation_Feng5,ZhenYuanActivation_Feng6,
	}
	--ZhenYuanActivation_InfoText={
	--ZhenYuanActivation_Info1,ZhenYuanActivation_Info2,ZhenYuanActivation_Info3,ZhenYuanActivation_Info4,ZhenYuanActivation_Info5,ZhenYuanActivation_Info6,
	--}
	ZhenYuanActivation_Animate={
	ZhenYuanActivation_Animate1,ZhenYuanActivation_Animate2,ZhenYuanActivation_Animate3,ZhenYuanActivation_Animate4,ZhenYuanActivation_Animate5,ZhenYuanActivation_Animate6,
	}

	--thiªt trí hµ khách ðoan m£t biên sØ døng hình änh tài nguyên, cån cÑ hay không Vi duy mî hãy lña ch÷n khác nhau hình änh tài nguyên t§p
	--"Y Phøc", "ðai lßng", "ph¥n che tay", "hài", "mû", "Hµ Kiên", "vòng c±", "nhçn", "nhçn", "Hµ Uy­n", "Hµ Phù", "Hµ Phù"

	ZhenYuanActivation_EquipImage={
		"set:WM_Button2 image:Equip_Necklace",
		"set:WM_Button2 image:Equip_Ring",
		"set:WM_Button2 image:Equip_Ring",
		"set:WM_Button2 image:Equip_Wrist",
		"set:WM_Button2 image:Equip_Cloak",
		"set:WM_Button2 image:Equip_Cloak",
		"set:WM_Button2 image:Equip_Cloth",
		"set:WM_Button2 image:Equip_Sash",
		"set:WM_Button2 image:Equip_Hand",
		"set:WM_Button2 image:Equip_Shoe",
		"set:WM_Button2 image:Equip_Cap",
		"set:WM_Button2 image:Equip_Shoulder",
	}
end


function ZhenYuanActivation_Close()
	this:Hide()
end


function ZhenYuanActivation_OnEvent( event )
	--this:Show()
	--PushDebugMessage(event)
	if event=="UI_COMMAND" and tonumber(arg0) == 88990099 then--88990099?889903???
		objCared = 0--DataPool : GetNPCIDByServerID(xx);
		if objCared == -1 then
			return;
		end
		ZhenYuanActivation_ObjCared = objCared;
		this:CareObject(objCared, 1, "ZhenYuanActivation")
		this:Show()
		ZhenYuanActivation_OnUpdate()
	elseif event=="REFRESH_EQUIP" or event=="PNEUMAITEM_CHANGED" or event=="PNEUMA_EXPCHIP_CHANGED" or event== "MONEYJZ_CHANGE"
	or event=="UNIT_MONEY" or event == "UPDATE_ACTION" or (event=="UI_COMMAND" and tonumber(arg0) == 88990098) then
		if this:IsVisible() then
			ZhenYuanActivation_OnUpdate()
		end
	end

end


function ZhenYuanActivation_OnUpdate()
	local AE={}
	local startIndex = 0
	if(ZhenYuanActivation_TabIndex == 0) then
		ZhenYuanActivation_FenYe1:SetText("#{ZYXT_120528_166}")--#G??
		ZhenYuanActivation_FenYe2:SetText("#{ZYXT_120528_21}")
		startIndex = 0
		AE[1]=EnumAction(7, "equip")
		AE[2]=EnumAction(6, "equip")
		AE[3]=EnumAction(11, "equip")
		AE[4]=EnumAction(14, "equip")
		AE[5]=EnumAction(12, "equip")
		AE[6]=EnumAction(13, "equip")
	elseif (ZhenYuanActivation_TabIndex == 1) then
		ZhenYuanActivation_FenYe1:SetText("#{ZYXT_120528_22}")--??
		ZhenYuanActivation_FenYe2:SetText("#{ZYXT_120528_165}")
		startIndex = ZhenYuanActivation_PageNum
		AE[1]=EnumAction(2, "equip")
		AE[2]=EnumAction(5, "equip")
		AE[3]=EnumAction(3, "equip")
		AE[4]=EnumAction(4, "equip")
		AE[5]=EnumAction(1, "equip")
		AE[6]=EnumAction(15, "equip")
	end
	for i = 1, ZhenYuanActivation_PageNum do
		ZhenYuanActivation_Animate[i]:Hide()
	end
	ZhenYuanActivation_Miaoshu:SetText("#{ZYXT_120528_98}")

	ZhenYuanActivation_SelectIndex = 0
	local startIdx = 0
	if( ZhenYuanActivation_TabIndex == 1) then
		startIdx = 6
	end
	for i=1, ZhenYuanActivation_PageNum do
		if DataPool:GetMissionFlag(i+startIdx) == 0 then
			ZhenYuanActivation_Feng[i]:SetProperty("Image", "set:ZhenYuanUI1 image:ZhenYuanActivation_Feng")
			ZhenYuanActivation_Feng[i]:SetProperty("Visible","True")
			ZhenYuanActivation_PneumaArray[i]:SetProperty("Visible","False")
			--ZhenYuanActivation_PneumaArray_BKG[i]:SetProperty("Visible","False")
		else
			ZhenYuanActivation_Feng[i]:SetProperty("Visible","False")
			ZhenYuanActivation_PneumaArray[i]:SetProperty("Visible","True")
			--ZhenYuanActivation_PneumaArray_BKG[i]:SetProperty("Visible","True")
			local TempPneumaData = DataPool:GetZhenYuanID(DataPool:GetZhenYuanEquipData(i+startIdx))
			if TempPneumaData ~= -1 then
				local theAction = DataPool:CreateActionItemForShow(TempPneumaData,1)
				ZhenYuanActivation_PneumaArray[i]:SetActionItem(theAction:GetID());
			else
				ZhenYuanActivation_PneumaArray[i]:SetActionItem(-1);
			end
		end
	end


	for j=1, ZhenYuanActivation_PageNum do
		ZhenYuanActivation_EquipArray[j]:SetActionItem(AE[j]:GetID())
		if AE[j]:GetID()==0 then
			 ZhenYuanActivation_EquipArray[j]:SetProperty("Image", ZhenYuanActivation_EquipImage[j+startIdx])
		end
	end

	local nActive = ZhenYuanActivation_GetActiveCount()
	--0-11 is valid
	local needjiaozi = ZhenYuanActivation_JiaoZi[nActive+1]*10000
	local needChip = nActive*30
	if nActive==12 then
		needChip=0
	end

	ZhenYuanActivation_Yuanjing:SetProperty("Text", needChip)
	ZhenYuanActivation_DemandMoney:SetProperty("MoneyNumber", needjiaozi)

	ZhenYuanActivation_SelfYuanjing:SetProperty("Text", tostring(DataPool:GetPneumaChip()))
	ZhenYuanActivation_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
	ZhenYuanActivation_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	--tính bi¬u hi®n
	--næ ornam
	local iSexy = SystemSetup:GetPrivateInfo("self","sex");
	if iSexy==1 then
		ZhenYuanActivation_NV:Hide()
		ZhenYuanActivation_NAN:Show()
	else
		ZhenYuanActivation_NV:Show()
		ZhenYuanActivation_NAN:Hide()
	end
end


function ZhenYuanActivation_ChangeTabIndex(nTabIndex)
	ZhenYuanActivation_TabIndex = nTabIndex
	ZhenYuanActivation_OnUpdate()
end

function ZhenYuanActivation_SlotClicked(idx)
--PushDebugMessage("idx="..idx)
	if idx < 1 or idx > ZhenYuanActivation_PageNum then
		return;
	end

	for i = 1, ZhenYuanActivation_PageNum do
		ZhenYuanActivation_PneumaArray[i]:SetPushed(0)
		ZhenYuanActivation_Animate[i]:Hide()
	end
	ZhenYuanActivation_PneumaArray[idx]:SetPushed(1)
	--bi¬u hi®n chính là phong vçn là actionbutton
	local startIdx = 0
	if (ZhenYuanActivation_TabIndex == 1) then
		startIdx = 6
	end
	ZhenYuanActivation_SelectIndex = idx
	if ZhenYuanActivation_SelectIndex>=1 and ZhenYuanActivation_SelectIndex<=ZhenYuanActivation_PageNum then
		if DataPool:GetMissionFlag(ZhenYuanActivation_SelectIndex+startIdx) == 0 then
			ZhenYuanActivation_Animate[ZhenYuanActivation_SelectIndex]:Show()
		end
	end
end

function ZhenYuanActivation_Quit()
	ZhenYuanActivation_SelectIndex = 0
	ZhenYuanActivation_TabIndex = 0

	this:Hide()
end

function ZhenYuanActivation_Refuse_Click()
	ZhenYuanActivation_Quit()
end

function ZhenYuanActivation_GetActiveCount()
	local ac = 0
	for i = 1,table.getn(ZhenYuanActivation_MF) do
		if DataPool:GetMissionFlag(i) == 1 then
			ac = ac + 1
		end
	end
	return ac
end

function ZhenYuanActivation_ActiveClicked()
--PushDebugMessage("click activation")
	if	ZhenYuanActivation_SelectIndex <= 0 or ZhenYuanActivation_SelectIndex > 6 or ZhenYuanActivation_TabIndex<0 or ZhenYuanActivation_TabIndex>1 then
		PushDebugMessage("#{ZYXT_120528_106}")--?????????????????????
		return
	end

	local nActive = ZhenYuanActivation_GetActiveCount()
	--0-11 is valid
	local needjiaozi = ZhenYuanActivation_JiaoZi[nActive+1]*10000
	local needChip = nActive*30
	if nActive==12 then
		needChip=0
	end
	if (DataPool:GetMissionFlag(ZhenYuanActivation_SelectIndex + ZhenYuanActivation_TabIndex*6) == 1) then
		PushDebugMessage("#{ZYXT_120528_107}")--current slot is already actived H???????????????????????
		return
	end

	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{ZYXT_120528_16}")
		return
	end

	if DataPool:GetPneumaChip() < needChip then
		PushDebugMessage("#{ZYXT_120528_108}")--??????
		return
	end
	local playerMoneyPlusJZ = Player:GetData("MONEY_JZ") + Player:GetData("MONEY")
	if playerMoneyPlusJZ < needjiaozi then
		PushDebugMessage("#{ZYXT_120528_109}")
		return
	end

	--ði®n thoÕi m§t bäo, nh¸ c¤p m§t mã · phøc vø khí phán ðoán

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("ActivePneuma");
		Set_XSCRIPT_ScriptID(990020);
		Set_XSCRIPT_Parameter(0,ZhenYuanActivation_SelectIndex + ZhenYuanActivation_TabIndex*6);
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
	
end
function ZhenYuanActivation_OnMoved()

end
function ZhenYuanActivation_OnHidden()

end
function ZhenYuanActivation_OpenZhenYuanPanLater()
	--hay không hoàn thành kích hoÕt bß¾c(ði)
	PushEvent( "TOGGLE_PNEUMA_UI", g_bShowTips)
	KillTimer("ZhenYuanActivation_OpenZhenYuanPanLater()")
end
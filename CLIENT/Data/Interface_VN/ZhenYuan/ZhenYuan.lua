--*********************
--ÕæÔªÖ÷½çÃæ
--*********************
local ZhenYuan_GFPage=0--0ÊÇ¹¥»÷£¬1ÊÇ·ÀÓù

local ZhenYuan_EquipActionBtn={}
local ZhenYuan_EquipPneumaActionBtn={}
local ZhenYuan_EquipPneumaActionBtn_Name={}
local ZhenYuan_BagPneumaActionBtn={}
local ZhenYuan_InfoText = {}
local ZhenYuan_UpgradeButton={}
local ZhenYuan_UpgradeButton_Name={}

local ZhenYuan_UpgradeTipsBtn={}
local ZhenYuan_EquipImage={}
local ZhenYuan_FengBtn={}

local ZhenYuan_EquipPos=0
local ZhenYuan_Bag=36
local ZhenYuan_SmeltBag=72
local ZhenYuan_Size=24

local ZhenYuanPageSize = 6
local ZhenYuan_TabIndex=0

local ZhenYuan_UXP;
local ZhenYuan_UYP;
local ZhenYuan_MF={589, 590, 591, 592, 593, 594, 595, 596, 597, 598, 599, 600, 601, 602}
local ZhenYuan_LevelUp_ActMission_JieZhenYuan = 1604
local ZhenYuan_LevelUp_ActMission_HanRuHai = 1603
local ZhenYuan_LevelUp_ActMission_MiZhenZhi = 1602
local ZhenYuan_SelectItem=0

function ZhenYuan_PreLoad()
	this:RegisterEvent("PNEUMAITEM_CHANGED");
	this:RegisterEvent("PNEUMALIST_CHANGED");
	this:RegisterEvent("TOGGLE_PNEUMA_UI");
	this:RegisterEvent("REFRESH_EQUIP");
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("PNEUMA_EXPCHIP_CHANGED")

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("PNEUMA_MISSIONFLAG");
	this:RegisterEvent("OPEN_WINDOW")
	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK");		--Éý¼¶
	this:RegisterEvent("TOGGLE_UPDATE_INFANT"); --×ÓÅ®ÓÐ±ä»¯ Ë¢ÐÂ°´Å¥×´Ì¬
	this:RegisterEvent("FINISH_MISSION");
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)
	this:RegisterEvent("UPDATE_TOY_TIP", false)
end


function ZhenYuan_OnLoad()
	--ºÍ²ÛÎ»¶ÔÓ¦
	ZhenYuan_EquipActionBtn={
	ZhenYuan_Equip1, ZhenYuan_Equip2, ZhenYuan_Equip3,
	ZhenYuan_Equip4, ZhenYuan_Equip5, ZhenYuan_Equip6,
	}
	ZhenYuan_EquipPneumaActionBtn={
	ZhenYuan_Slots1, ZhenYuan_Slots2, ZhenYuan_Slots3,
	ZhenYuan_Slots4, ZhenYuan_Slots5, ZhenYuan_Slots6
	}
	ZhenYuan_EquipPneumaActionBtn_Name={
	"ZhenYuan_Slots1", "ZhenYuan_Slots2", "ZhenYuan_Slots3",
	"ZhenYuan_Slots4", "ZhenYuan_Slots5", "ZhenYuan_Slots6"
	}
	ZhenYuan_BagPneumaActionBtn={
	ZhenYuan_Item1,ZhenYuan_Item2,ZhenYuan_Item3,ZhenYuan_Item4,ZhenYuan_Item5,ZhenYuan_Item6,ZhenYuan_Item7,ZhenYuan_Item8,
	ZhenYuan_Item9,ZhenYuan_Item10,ZhenYuan_Item11,ZhenYuan_Item12,ZhenYuan_Item13,ZhenYuan_Item14,ZhenYuan_Item15,ZhenYuan_Item16,
	ZhenYuan_Item17,ZhenYuan_Item18,ZhenYuan_Item19,ZhenYuan_Item20,ZhenYuan_Item21,ZhenYuan_Item22,ZhenYuan_Item23,ZhenYuan_Item24,
	}
	ZhenYuan_InfoText={
	ZhenYuan_Info1,ZhenYuan_Info2,ZhenYuan_Info3,ZhenYuan_Info4,ZhenYuan_Info5,ZhenYuan_Info6,
	}
	ZhenYuan_UpgradeButton = {
	ZhenYuan_Button1,ZhenYuan_Button2,ZhenYuan_Button3,ZhenYuan_Button4,ZhenYuan_Button5,ZhenYuan_Button6,}
	ZhenYuan_UpgradeButton_Name = {
	"ZhenYuan_Button1", "ZhenYuan_Button2", "ZhenYuan_Button3", "ZhenYuan_Button4", "ZhenYuan_Button5", "ZhenYuan_Button6",}

	ZhenYuan_UpgradeTipsBtn = {
	ZhenYuan_Tips1,ZhenYuan_Tips2,ZhenYuan_Tips3,ZhenYuan_Tips4,ZhenYuan_Tips5,ZhenYuan_Tips6,}

	ZhenYuan_UXP	= ZhenYuan_Frame : GetProperty("UnifiedXPosition");
	ZhenYuan_UYP	= ZhenYuan_Frame : GetProperty("UnifiedYPosition");
	ZhenYuan_FengBtn={
	ZhenYuan_Feng1,ZhenYuan_Feng2,ZhenYuan_Feng3,ZhenYuan_Feng4,ZhenYuan_Feng5,ZhenYuan_Feng6,
	}
	--ÉèÖÃ¿Í»§¶Ë½çÃæÊ¹ÓÃµÄÍ¼Æ¬×ÊÔ´£¬¸ù¾ÝÊÇ·ñÎªÎ¨ÃÀ°æÑ¡Ôñ²»Í¬µÄÍ¼Æ¬×ÊÔ´¼¯
	--"ÒÂ·þ","Ñü´ø","»¤ÊÖ","Ð¬","Ã±×Ó","»¤¼ç","ÏîÁ´","½äÖ¸","½äÖ¸","»¤Íó","»¤·û","»¤·û"
	if SystemSetup:IsClassic() == 0 then	--Èô¿Í»§¶ËÊÇÎ¨ÃÀ°æ£¬ÔòÖØÐÂÉèÖÃÍ¼±ê×ÊÔ´ÎªÎ¨ÃÀ°æ¶ÔÓ¦µÄ×ÊÔ´
		ZhenYuan_EquipImage={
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
	else
		ZhenYuan_EquipImage={
		"set:UIIcons image:Equip_Nacket",
		"set:UIIcons image:Equip_Ring",
		"set:UIIcons image:Equip_Ring",
		"set:UIIcons image:Equip_Wrist",
		"set:UIIcons image:Equip_Pifeng",
		"set:UIIcons image:Equip_Pifeng",
		"set:UIIcons image:Equip_Armo",
		"set:UIIcons image:Equip_Sash",
		"set:UIIcons image:Equip_Hand",
		"set:UIIcons image:Equip_Shot",
		"set:UIIcons image:Equip_Cap",
		"set:UIIcons image:Equip_Shoulder",
		}
	end
end


function ZhenYuan_Close()
	this:Hide()
	ZhenYuan_TabIndex = 0
	ZhenYuan_SelectItem=0
	--if "ZhenYuan" == GetFreshManGuideOwner() then
      --  CloseFreshManGuide()
   -- end
end


function ZhenYuan_OnEvent( event )

	if ( event == "UPDATE_WILLGET_MISSION_TRACK" )  or (event=="TOGGLE_UPDATE_INFANT") or (event == "FINISH_MISSION")  then
		local nLevel =Player:GetLevel()
		ZhenYuan_Refresh_Page_Button(nLevel)
	end
	if ( event == "PNEUMAITEM_CHANGED" or event=="PNEUMALIST_CHANGED" or event=="REFRESH_EQUIP" or event=="PNEUMA_EXPCHIP_CHANGED") then
		if(this:IsVisible()) then
			ZhenYuan_OnUpdate()
		end
		if event == "PNEUMAITEM_CHANGED" and arg0~=nil then
			if(arg1~=nil )then
--				PushDebugMessage(arg1)
				return
			end
			--ZhenYuan_BagPneumaActionBtn[tonumber(arg0)]:Disable();
		end
	elseif (event=="TOGGLE_PNEUMA_UI") or (event=="UI_COMMAND" and tonumber(arg0) == 80800799) then
		local selfUnionPos = Variable:GetVariable("SelfUnionPos");
		if(selfUnionPos ~= nil) then
		  ZhenYuan_Frame:SetProperty("UnifiedPosition", selfUnionPos);
		end
		local mizhenyuanTips = tonumber(arg0)
		ZhenYuan_OnShow()
		ZhenYuan_OnUpdate()
		--Òýµ¼tips ÃÙÕæÖª
		--local missionIndex = DataPool:GetPlayerMissionIndexByID(ZhenYuan_LevelUp_ActMission_MiZhenZhi)
		--local paramIfCompelete = 0
		--local haveActive = 0
	--	if missionIndex >= 0 and missionIndex < 20 then
		--	paramIfCompelete = DataPool:GetPlayerMission_Variable(missionIndex, 0)
		--	haveActive = DataPool:GetPlayerMission_Variable(missionIndex, 2)
	--	end
	--	if haveActive ==1 and paramIfCompelete ~= 1 and ( (event == "TOGGLE_PNEUMA_UI" and mizhenyuanTips == 1 ) or (Pneuma:IsMissionAcc(ZhenYuan_LevelUp_ActMission_MiZhenZhi) > 0) ) then
		--	local startIndex = 0
		--	local ActionEquip={}
		--	local firstActSlot = 0
		--	for i = 1, table.getn(ZhenYuan_MF) do
		--		if Pneuma:GetMF(ZhenYuan_MF[i]) ~= 0 then
		--			firstActSlot = i
		--			break;
		--		end
		--	end
		--	if firstActSlot <= ZhenYuanPageSize then
		--		ZhenYuan_ChangeTabIndex(0)
		--	else
		--		ZhenYuan_ChangeTabIndex(1)
		--	end

		--	if(ZhenYuan_TabIndex == 0) then
		--		startIndex = 0
		--	elseif (ZhenYuan_TabIndex == 1) then
		--		startIndex = ZhenYuanPageSize
		--	end
		--	for i=1, ZhenYuanPageSize do
			--	if Pneuma:GetMF(ZhenYuan_MF[i+startIndex]) ~= 0 then
			--		local fX, fY = this:GetChildOffset(ZhenYuan_EquipPneumaActionBtn_Name[i])
			--		fX = fX + ZhenYuan_EquipPneumaActionBtn[i]:GetProperty("AbsoluteWidth") / 2
			--		OpenFreshManGuide(1, 27, fX, fY, "ZhenYuan", "northwest")
			--		break
			--	end
			--end
		--end
		--½âÕæÔª
		local paramIfCompelete_jiezhenyuan = 0
		local missionIndex_jiezhenyuan = DataPool:GetPlayerMissionIndexByID(ZhenYuan_LevelUp_ActMission_JieZhenYuan)
		if missionIndex_jiezhenyuan >= 0 and missionIndex_jiezhenyuan < 20 then
			paramIfCompelete_jiezhenyuan = DataPool:GetPlayerMission_Variable(missionIndex_jiezhenyuan, 0)
		end
		if Pneuma:IsMissionAcc(ZhenYuan_LevelUp_ActMission_JieZhenYuan) > 0 and paramIfCompelete_jiezhenyuan == 0 then
			local startIndex = 0
			local ActionEquip={}
			local firstActSlot = 0
			for i = 1, table.getn(ZhenYuan_MF) do
				if Pneuma:GetMF(ZhenYuan_MF[i]) ~= 0 then
					firstActSlot = i
					break;
				end
			end
			if firstActSlot <= ZhenYuanPageSize then
				ZhenYuan_ChangeTabIndex(0)
			else
				ZhenYuan_ChangeTabIndex(1)
			end
			if(ZhenYuan_TabIndex == 0) then
				startIndex = 0
			elseif (ZhenYuan_TabIndex == 1) then
				startIndex = ZhenYuanPageSize
			end

			--for i=1, ZhenYuanPageSize do
			--	local theAction,bLocked = Pneuma:EnumPneumaItem("pneuma", i+startIndex-1);--36´òÍ·
			--	if theAction:GetID() ~= 0 then
			--		local fX, fY = this:GetChildOffset(ZhenYuan_UpgradeButton_Name[i])
			--		fX = fX + ZhenYuan_UpgradeButton[i]:GetProperty("AbsoluteWidth") / 2
			--		OpenFreshManGuide(1, 33, fX, fY, "ZhenYuan", "northwest")
			--		break
			--	end
			--end
		end
		--Òýµ¼tips º²Èçº£ÈÎÎñ
		--local missionIndex = DataPool:GetPlayerMissionIndexByID(ZhenYuan_LevelUp_ActMission_HanRuHai)
		--local paramIfCompelete = 0
		--if missionIndex >= 0 and missionIndex < 20 then
			--paramIfCompelete = DataPool:GetPlayerMission_Variable(missionIndex, 0)
		--end
	--	if Pneuma:IsMissionAcc(ZhenYuan_LevelUp_ActMission_HanRuHai) > 0 and paramIfCompelete ~= 1 then
		--	local fX, fY = this:GetChildOffset("ZhenYuan_LianHua")
		--	fX = fX + ZhenYuan_LianHua:GetProperty("AbsoluteWidth") / 2
		--	fY = fY + 6
		--	OpenFreshManGuide(1, 32, fX, fY, "ZhenYuan", "northwest")
		---end
		local nLevel =Player:GetLevel()
		ZhenYuan_Refresh_Page_Button(nLevel)
	elseif (event == "ADJEST_UI_POS" or "VIEW_RESOLUTION_CHANGED" == event) then
		-- ¸üÐÂ±³°ü½çÃæÎ»ÖÃ
		ZhenYuan_Frame_On_ResetPos()
	elseif (event=="PNEUMA_MISSIONFLAG" and this:IsVisible()) then
		ZhenYuan_OnUpdate()
	elseif ( event == "OPEN_WINDOW" ) then
		if (arg0 == "ZhenYuan") then
			this:Hide()
			local selfUnionPos = Variable:GetVariable("SelfUnionPos");
			if(selfUnionPos ~= nil) then
			  ZhenYuan_Frame:SetProperty("UnifiedPosition", selfUnionPos);
			end
			ZhenYuan_OnUpdate()
			ZhenYuan_OnShow()
		end
	elseif(event == "MARTIAL_UPDATE" or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		ZhenYuan_RefreshWuYiTip()
	end

	if event == "UPDATE_TOY_TIP" then
		ZhenYuan_RefreshOtherInfoTip()
	end
end

function ZhenYuan_OnUpdate()
	ZhenYuan_OnUpdateBag()
	ZhenYuan_OnUpdateEquip()
end

function ZhenYuan_OnShow()
	ZhenYuan_ZhenYuan:SetCheck(1)
	this:Show()
end

function ZhenYuan_OnUpdateBag()

	--ÕæÔª±³°üÏÔÊ¾
	local Lock_Flag=0
	for i=1, ZhenYuan_Size do
		local theAction,bLocked = Pneuma:EnumPneumaItem("pneuma", i+ZhenYuan_Bag-1);--36´òÍ·
		if theAction:GetID() ~= 0 then
			ZhenYuan_BagPneumaActionBtn[i]:SetActionItem(theAction:GetID());
		else
			ZhenYuan_BagPneumaActionBtn[i]:SetActionItem(-1);
		end
		--ÊÇ·ñ»Ò»¯ Ö»ÓÐÕæÔª±³°üÖÐµÄÎïÆ·
		if bLocked == 1 then
			ZhenYuan_BagPneumaActionBtn[i]:Disable();
			Lock_Flag = 1
		else
			ZhenYuan_BagPneumaActionBtn[i]:Enable();
		end
	end
	if Lock_Flag == 0 then
		ZhenYuan_Arrange_Button : Enable();
	else
		ZhenYuan_Arrange_Button : Disable();
	end
	ZhenYuan_LianHua:SetProperty("DragAcceptName", "s")
	ZhenYuan_UpdateDragAcceptName()
	ZhenYuan_ZhenYuanSuiPian_Amount:SetText(Pneuma:GetPneumaChip())
	ZhenYuan_YuanJing_Amount:SetText(Pneuma:GetPneumaExp())
	ZhenYuan_SelectItem=0
end

function ZhenYuan_Refuse_Click()
	ZhenYuan_Close()
end

function ZhenYuan_ChangeTabIndex(nTabIndex)
	ZhenYuan_TabIndex = nTabIndex
	ZhenYuan_OnUpdateEquip()
	ZhenYuan_UpdateDragAcceptName()
	--Á¶»¯°´Å¥
	ZhenYuan_LianHua:SetProperty("DragAcceptName", "s")
end

function ZhenYuan_OnUpdateEquip()
	local startIndex = 0
	local ActionEquip={}
	if(ZhenYuan_TabIndex == 0) then
		ZhenYuan_FenYe1:SetText("#{ZYXT_120528_166}")--#GÇ¬Ìì
		ZhenYuan_FenYe2:SetText("#{ZYXT_120528_21}")
		startIndex = 0
		--ActionEquip[1]=EnumAction(2, "equip")
		--ActionEquip[2]=EnumAction(5, "equip")
		--ActionEquip[3]=EnumAction(3, "equip")
		--ActionEquip[4]=EnumAction(4, "equip")
		--ActionEquip[5]=EnumAction(1, "equip")
		--ActionEquip[6]=EnumAction(15, "equip")
		ActionEquip[1]=EnumAction(7, "equip")	--ÏîÁ´
		ActionEquip[2]=EnumAction(6, "equip")	--½äÖ¸
		ActionEquip[3]=EnumAction(11, "equip")	--µÚ¶þ¸ö½äÖ¸
		ActionEquip[4]=EnumAction(14, "equip")	--»¤Íó
		ActionEquip[5]=EnumAction(12, "equip")	--»¤·û
		ActionEquip[6]=EnumAction(13, "equip")	--µÚ¶þ¸ö»¤·û
	elseif (ZhenYuan_TabIndex == 1) then
		ZhenYuan_FenYe1:SetText("#{ZYXT_120528_22}")--Ç¬Ìì
		ZhenYuan_FenYe2:SetText("#{ZYXT_120528_165}")
		startIndex = ZhenYuanPageSize
		--ActionEquip[1]=EnumAction(7, "equip")
		--ActionEquip[2]=EnumAction(6, "equip")
		--ActionEquip[3]=EnumAction(11, "equip")
		--ActionEquip[4]=EnumAction(14, "equip")
		--ActionEquip[5]=EnumAction(12, "equip")
		--ActionEquip[6]=EnumAction(13, "equip")
		ActionEquip[1]=EnumAction(2, "equip")	--ÒÂ·þ
		ActionEquip[2]=EnumAction(5, "equip")	--Ñü´ø
		ActionEquip[3]=EnumAction(3, "equip")	--ÊÖÌ×
		ActionEquip[4]=EnumAction(4, "equip")	--Ð¬
		ActionEquip[5]=EnumAction(1, "equip")	--Ã±×Ó
		ActionEquip[6]=EnumAction(15, "equip")	--»¤¼ç
	end

	for i=1, ZhenYuanPageSize do
		local theAction,bLocked = Pneuma:EnumPneumaItem("pneuma", i+startIndex-1);--36´òÍ·
		local MF= Pneuma:GetMF(ZhenYuan_MF[i+startIndex])
		if MF==1 then
			ZhenYuan_FengBtn[i]:SetProperty("Visible","False")
			ZhenYuan_EquipPneumaActionBtn[i]:SetProperty("Visible","True")
			if theAction:GetID() ~= 0 then
				ZhenYuan_EquipPneumaActionBtn[i]:SetActionItem(theAction:GetID());
			else
				ZhenYuan_EquipPneumaActionBtn[i]:SetActionItem(-1);
			end
		else
			ZhenYuan_FengBtn[i]:SetProperty("Visible","True")
			ZhenYuan_EquipPneumaActionBtn[i]:SetProperty("Visible","False")
		end
	end


	for j=1, ZhenYuanPageSize do
		ZhenYuan_EquipActionBtn[j]:SetActionItem(ActionEquip[j]:GetID())
		if ActionEquip[j]:GetID()==0 then
			ZhenYuan_EquipActionBtn[j]:SetProperty("BackImage", ZhenYuan_EquipImage[j+startIndex])
		end
	end

	ZhenYuan_SetInfoText()
	ZhenYuan_SetUpgradeButton()
	--Å®orÄÐ
	local iSexy = Player:GetMySex()
	if iSexy==1 then
		ZhenYuan_NV:Hide()
		ZhenYuan_NAN:Show()
	else
		ZhenYuan_NV:Show()
		ZhenYuan_NAN:Hide()
	end

	ZhenYuan_UpdatePneumaSet()
end

function ZhenYuan_UpdateDragAcceptName()
	local startIndex = 0
	if(ZhenYuan_TabIndex == 0) then
		startIndex = 0
	elseif (ZhenYuan_TabIndex == 1) then
		startIndex = ZhenYuanPageSize
	end

	--´Ó36¿ªÊ¼£¬36-71±íÊ¾±³°üÀïµÄÕæÔª
	for i = 1, ZhenYuan_Size do
		ZhenYuan_BagPneumaActionBtn[i]:SetProperty("DragAcceptName", "B"..tostring(ZhenYuan_Bag+i-1))
	end

	for j = 1, ZhenYuanPageSize do
		ZhenYuan_EquipPneumaActionBtn[j]:SetProperty("DragAcceptName", "E"..tostring(j+startIndex-1))
	end
end




function ZhenYuan_Pet_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);

	TogglePetPage();
	ZhenYuan_Close()
end

function ZhenYuan_SelfEquip_Page_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);

	OpenEquip(1);
	ZhenYuan_Close()
end

function ZhenYuan_SelfData_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("self");
	ZhenYuan_Close()
end

function ZhenYuan_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
	ZhenYuan_Close()
end


function ZhenYuan_Xiulian_Switch()
	nLevel = Player:GetData("LEVEL")
	if(nLevel >= 70) then
		Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
		XiuLianPage();
		ZhenYuan_Close()
	else
	    ZhenYuan_Xiulian : SetCheck(0)
	    PushDebugMessage("#{XL_090707_62}")
	end
end

--ÉñÄ¾Íõ¶¦
function ZhenYuan_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	local nRet = OpenShenDingPage();
	if nRet == 1 then
		ZhenYuan_ZhenYuan:SetCheck(0)
		ZhenYuan_Close()
	else
		ZhenYuan_ShenDing:SetCheck(0)
	end
end

function ZhenYuan_Ride_Page_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	OpenRidePage();
	ZhenYuan_Close()
end



function ZhenYuan_OtherInfo_Page_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);

	OtherInfoPage();
	ZhenYuan_Close()
end

function ZhenYuan_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	local nRet = OpenJingMaiPage();
	if nRet == 1 then
		ZhenYuan_ZhenYuan:SetCheck(0)
		ZhenYuan_Close()
	else
		ZhenYuan_JingMai:SetCheck(0)
	end

end

function ZhenYuan_Frame_On_ResetPos()
	ZhenYuan_Frame : SetProperty("UnifiedXPosition", ZhenYuan_UXP);
	ZhenYuan_Frame : SetProperty("UnifiedYPosition", ZhenYuan_UYP);
end

function ZhenYuan_ShowPneumaToolTips(idx)
	local startIdx = 0
	if( ZhenYuan_TabIndex == 1) then
			startIdx = 6
	end

	local theAction,bLocked = Pneuma:EnumPneumaItem("pneuma", idx+startIdx-1)

	if Pneuma:GetMF(ZhenYuan_MF[idx+startIdx])==0 then --Î´¼¤»î
		--µ±Ç°²å²ÛËù¶ÔÓ¦µÄÅÌÑÛÎ´¼¤»î£¬Äã¿ÉÒÔµ½NPC´¦¼¤»îÅÌÑÛºó£¬¼´¿É½«ÕæÔª×°ÔØµ½±¾²å²ÛÉÏ¡£
		ZhenYuan_EquipPneumaActionBtn[idx]:SetToolTip("#{ZYXT_120528_27}")--Î´¼¤»î--ÐèÒª×Öµä..idx
	else
		if theAction:GetID() == 0 then --ÊÇ·ñ×°±¸ÁËÕæÔª
			--µ±Ç°²å²ÛÎ´×°ÔØÈÎºÎÕæÔª£¬Äã¿ÉÒÔ½«ÕæÔª±³°üÖÐµÄÕæÔª×°ÔØµ½±¾²å²Û¡£
			ZhenYuan_EquipPneumaActionBtn[idx]:SetToolTip("#{ZYXT_120528_28}")
		end
	end
end

--function ZhenYuan_ShowEquipToolTips(idx)
--
--	local startIdx = 0
--	local ActionEquip={}
--	if(ZhenYuan_TabIndex == 0) then
--		startIdx = 0
--		ActionEquip[1]=EnumAction(2, "equip")
--		ActionEquip[2]=EnumAction(5, "equip")
--		ActionEquip[3]=EnumAction(3, "equip")
--		ActionEquip[4]=EnumAction(4, "equip")
--		ActionEquip[5]=EnumAction(1, "equip")
--		ActionEquip[6]=EnumAction(15, "equip")
--	elseif (ZhenYuan_TabIndex == 1) then
--		startIdx = ZhenYuanPageSize
--		ActionEquip[1]=EnumAction(7, "equip")
--		ActionEquip[2]=EnumAction(6, "equip")
--		ActionEquip[3]=EnumAction(11, "equip")
--		ActionEquip[4]=EnumAction(14, "equip")
--		ActionEquip[5]=EnumAction(12, "equip")
--		ActionEquip[6]=EnumAction(13, "equip")
--	end
--
--
--
--	if Pneuma:GetMF(ZhenYuan_MF[idx+startIdx]) == 0 then --Î´¼¤»î
--		ZhenYuan_EquipActionBtn[idx]:SetToolTip("#{ZYXT_120528_26}")--"Î´¼¤»î--ÐèÒª×Öµä"..idx
--	else
--		if ActionEquip[idx]:GetID()==0 then --ÊÇ·ñ×°±¸ÁËequip
--			ZhenYuan_EquipActionBtn[idx]:SetToolTip("")--"Î´×°±¸equip--ÐèÒª×Öµä"..idx----¿Õ×Å
--		end
--	end
--end

--ÉèÖÃZhenYuan_InfoÏµÁÐ¿Ø¼þµÄÏÔÊ¾ÎÄ×Ö
function ZhenYuan_SetInfoText()
	for i = 1,ZhenYuanPageSize do
		ZhenYuan_SetSubInfoText(i)
	end
end

function ZhenYuan_SetSubInfoText(idx)
local startIdx = 0
	local ActionEquip={}
	if(ZhenYuan_TabIndex == 0) then
		startIdx = 0
		ActionEquip[1]=EnumAction(7, "equip")
		ActionEquip[2]=EnumAction(6, "equip")
		ActionEquip[3]=EnumAction(11, "equip")
		ActionEquip[4]=EnumAction(14, "equip")
		ActionEquip[5]=EnumAction(12, "equip")
		ActionEquip[6]=EnumAction(13, "equip")
	elseif (ZhenYuan_TabIndex == 1) then
		startIdx = ZhenYuanPageSize
		ActionEquip[1]=EnumAction(2, "equip")
		ActionEquip[2]=EnumAction(5, "equip")
		ActionEquip[3]=EnumAction(3, "equip")
		ActionEquip[4]=EnumAction(4, "equip")
		ActionEquip[5]=EnumAction(1, "equip")
		ActionEquip[6]=EnumAction(15, "equip")
	end

	local theAction,bLocked = Pneuma:EnumPneumaItem("pneuma", idx+startIdx-1)

	if Pneuma:GetMF(ZhenYuan_MF[idx+startIdx]) == 0 then --µ±Ç°idxÎ´¼¤»î
		ZhenYuan_InfoText[idx]:SetText( "#{ZYXT_120528_159}" )
	elseif theAction:GetID() == 0 then --Î´×°±¸ÕæÔª
		ZhenYuan_InfoText[idx]:SetText( "#{ZYXT_120528_29}" )--ÕæÔªÎ´×°ÔØµ½²å²ÛÉÏ
	elseif ActionEquip[idx]:GetID()==0 then --Î´×°±¸equip
		--local szEquip={"ÒÂ·þ","Ñü´ø","»¤ÊÖ","Ð¬","Ã±×Ó","»¤¼ç","ÏîÁ´","½äÖ¸","½äÖ¸","»¤Íó","»¤·û","»¤·û",}
		--local szEquip={"#{ZYXT_120528_192}","#{ZYXT_120528_193}","#{ZYXT_120528_194}","#{ZYXT_120528_195}","#{ZYXT_120528_196}","#{ZYXT_120528_197}",
			--"#{ZYXT_120528_198}","#{ZYXT_120528_199}","#{ZYXT_120528_199}","#{ZYXT_120528_201}","#{ZYXT_120528_202}","#{ZYXT_120528_202}",}
			local szEquip={"#{ZYXT_120528_198}","#{ZYXT_120528_199}","#{ZYXT_120528_199}","#{ZYXT_120528_201}","#{ZYXT_120528_202}","#{ZYXT_120528_202}",
			"#{ZYXT_120528_192}","#{ZYXT_120528_193}","#{ZYXT_120528_194}","#{ZYXT_120528_195}","#{ZYXT_120528_196}","#{ZYXT_120528_197}",}
		local szShow=ScriptGlobal_Format( "#{ZYXT_120528_30}", szEquip[idx+startIdx])
		ZhenYuan_InfoText[idx]:SetText( szShow )--½ÇÉ«×°±¸Î»Ã»ÓÐ´©ÉÏ×°±¸
	elseif ActionEquip[idx]:GetRemainRepairCount()<=0 then
		ZhenYuan_InfoText[idx]:SetText( "#{ZYXT_120528_173}" )--×°±¸¿ÉÐÞÀí´ÎÊýÎª0
	elseif ActionEquip[idx]:GetEquipDur() <= 0 then --×°±¸ÄÍ¾ÃÎª0
		ZhenYuan_InfoText[idx]:SetText( "#{ZYXT_120528_32}" )--×°±¸ÄÍ¾ÃÎª0£¬ÔöÇ¿ÎÞÐ§
	elseif ActionEquip[idx]:IsLevelEnoughEquip() <= 0 then
		ZhenYuan_InfoText[idx]:SetText( "#{ZYXT_120528_229}" )--×Ê¸ñ²»¹»
	else --ÏÔÊ¾tips
		local szName, nLevel, szAdd, nAdd, nNextAdd=Pneuma:GetPneumaAddingInfo(idx+startIdx-1)
--		PushDebugMessage("szAdd="..szAdd.." nAdd="..nAdd)
		local szShowText=szName.."#r#WC¤p: "..nLevel.."#r"
		if szAdd~="" and nAdd>0 then
			szShowText=szShowText..szAdd.." +"..nAdd
		elseif szAdd~="" then
			szShowText=szShowText..ScriptGlobal_Format( "#{ZYXT_120528_33}", szAdd)
			--szShowText=szShowText.."×°±¸ÎÞ"..szAdd
		end
		ZhenYuan_InfoText[idx]:SetText(szShowText)--ÕæÔªÊôÐÔÃèÊö:´ý²ß»®×Öµä¡¢ÊýÖµ²¹³äÖ®ºó²¹Æë
	end
end

function ZhenYuan_UpgradeToolTips(idx)
--PushDebugMessage("idx="..idx)
	local theAction,bLocked = Pneuma:EnumPneumaItem("pneuma", idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1)
	local needExp = Pneuma:GetPneumaProperty(idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1,6)--ÐèÒªÔª¾§
	local curLevel = Pneuma:GetPneumaItemProperty(idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1,6)
	if Pneuma:GetMF(ZhenYuan_MF[idx+ZhenYuanPageSize*ZhenYuan_TabIndex]) == 0 then
		ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip("#{ZYXT_120528_34}")
	elseif theAction:GetID() == 0 then
		ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip("#{ZYXT_120528_37}")
	elseif Pneuma:GetPneumaExp() <  needExp and curLevel<9 then
		--°´Å¥ÖÃ»Ò×´Ì¬ÏÂµÄÅÐ¶Ï
		--ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip(ScriptGlobal_Format( "#{ZYXT_120528_40}", tostring(needExp)))
		local indexequip={7,6,11,14,12,13}
		local indexequip2={2,5,3,4,1,15}
		local curActionEquip=nil
		local startIdx = 0
		if(ZhenYuan_TabIndex == 0) then
			startIdx = 0
			curActionEquip=EnumAction(indexequip[idx], "equip")
		elseif (ZhenYuan_TabIndex == 1) then
			startIdx = ZhenYuanPageSize
			curActionEquip=EnumAction(indexequip2[idx], "equip")
		end
		local szName, nLevel, szAdd, nAdd, nNextAdd=Pneuma:GetPneumaAddingInfo(idx+startIdx-1)
		local szDes,_=Pneuma:GetNextLevelAddingInfo(idx+startIdx-1)
		if curActionEquip:GetID()==0 then --Î´×°±¸equip
			local levelBtnTip=ScriptGlobal_Format( "#{ZYSJAN_150416_06}",needExp,szDes)
			ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip(levelBtnTip)
		else--ÓÐ×°±¸
			if nAdd>0 and nNextAdd>0 then
				--local levelBtnTip=ScriptGlobal_Format( "#{ZYSJAN_150416_04}",needExp,szDes)
				local diffAdd = nNextAdd - nAdd
				if diffAdd > 0 then
					local levelBtnTip=ScriptGlobal_Format( "#{ZYSJAN_150416_04}",needExp,szDes,diffAdd,szAdd,szAdd,nNextAdd)
					ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip(levelBtnTip)
				else
					local levelBtnTip=ScriptGlobal_Format( "#{ZYSJAN_150416_08}",needExp,szDes,szAdd,nNextAdd)
					ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip(levelBtnTip)
				end
			else
				local levelBtnTip=ScriptGlobal_Format( "#{ZYSJAN_150416_05}",needExp,szDes,szAdd)
				ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip(levelBtnTip)
			end
		end
	elseif tonumber(curLevel)>=9 then
		ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip(ScriptGlobal_Format( "#{ZYXT_120528_38}", tostring(9)))
	else
		ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip("")
	end

end

function ZhenYuan_UpgradeBtnToolTips(idx)
	local theAction,bLocked = Pneuma:EnumPneumaItem("pneuma", idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1)
	local needExp = Pneuma:GetPneumaProperty(idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1,6)
	local curLevel = Pneuma:GetPneumaItemProperty(idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1,6)
	if Pneuma:GetPneumaExp() >= needExp and curLevel<9 then
		--°´Å¥µãÁÁ×´Ì¬ÏÂµÄÅÐ¶Ï
		--ZhenYuan_UpgradeButton[idx]:SetToolTip(ScriptGlobal_Format( "#{ZYXT_120528_39}", tostring(needExp)))
		local indexequip={7,6,11,14,12,13}
		local indexequip2={2,5,3,4,1,15}
		local curActionEquip=nil
		local startIdx = 0
		if(ZhenYuan_TabIndex == 0) then
			startIdx = 0
			curActionEquip=EnumAction(indexequip[idx], "equip")
		elseif (ZhenYuan_TabIndex == 1) then
			startIdx = ZhenYuanPageSize
			curActionEquip=EnumAction(indexequip2[idx], "equip")
		end
		local szName, nLevel, szAdd, nAdd, nNextAdd=Pneuma:GetPneumaAddingInfo(idx+startIdx-1)
		local szDes,_=Pneuma:GetNextLevelAddingInfo(idx+startIdx-1)
		if curActionEquip:GetID()==0 then --Î´×°±¸equip
			local levelBtnTip=ScriptGlobal_Format( "#{ZYSJAN_150416_03}",needExp,szDes)
			ZhenYuan_UpgradeButton[idx]:SetToolTip(levelBtnTip)
		else--ÓÐ×°±¸
			if nAdd>0 and nNextAdd>0 then
				--local levelBtnTip=ScriptGlobal_Format( "#{ZYSJAN_150416_01}",needExp,szDes)
				local diffAdd = nNextAdd - nAdd
				if diffAdd > 0 then
					local levelBtnTip=ScriptGlobal_Format( "#{ZYSJAN_150416_01}",needExp,szDes,diffAdd,szAdd,szAdd,nNextAdd)
					ZhenYuan_UpgradeButton[idx]:SetToolTip(levelBtnTip)
				else
					local levelBtnTip=ScriptGlobal_Format( "#{ZYSJAN_150416_07}",needExp,szDes,szAdd,nNextAdd)
					ZhenYuan_UpgradeButton[idx]:SetToolTip(levelBtnTip)
				end
			else
				local levelBtnTip=ScriptGlobal_Format( "#{ZYSJAN_150416_02}",needExp,szDes,szAdd)
				ZhenYuan_UpgradeButton[idx]:SetToolTip(levelBtnTip)
			end
		end

	end
end

function ZhenYuan_Quit()
	ZhenYuan_Close()
end

function ZhenYuan_Tidy()
	Pneuma:TidyBagPneuma()

end
function ZhenYuan_SlotClicked(idx)
	if idx<1 or idx>6 then
		return
	end
	ZhenYuan_EquipPneumaActionBtn[idx]:DoAction()
end

function ZhenYuan_ItemClicked(idx)
	if(idx < 1 or idx > ZhenYuan_Size) then
		return
	end
	ZhenYuan_SelectItem = idx
	for i = 1, ZhenYuan_Size do
		ZhenYuan_BagPneumaActionBtn[i]:SetPushed(0)
	end
	ZhenYuan_BagPneumaActionBtn[idx]:SetPushed(1)
	ZhenYuan_BagPneumaActionBtn[idx]:DoAction()
end

function ZhenYuan_UpgradeClicked(idx)
--	PushDebugMessage("ZhenYuan_UpgradeClicked"..idx + ZhenYuan_TabIndex*6-1)
	Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("OnUpgradeClicked");
			Set_XSCRIPT_ScriptID(889900);
			Set_XSCRIPT_Parameter(0,idx + ZhenYuan_TabIndex*6-1);
			Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
	--Í£Ö¹ÉÁË¸
	--if "ZhenYuan" == GetFreshManGuideOwner() then
    --    CloseFreshManGuide()
   -- end
end


--ÉèÖÃÉý¼¶°´Å¥ÊÇ·ñ»Ò»¯
function ZhenYuan_SetUpgradeButton()
	for idx=1, ZhenYuanPageSize do
		local theAction,bLocked = Pneuma:EnumPneumaItem("pneuma", idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1)
		local needExp = Pneuma:GetPneumaProperty(idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1,6)
		if Pneuma:GetMF(ZhenYuan_MF[idx+ZhenYuanPageSize*ZhenYuan_TabIndex]) == 0  or theAction:GetID() == 0 or
		Pneuma:GetPneumaProperty(idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1,4) == 9 or Pneuma:GetPneumaExp() <  needExp then
			ZhenYuan_UpgradeButton[idx]:Disable()
		else
			ZhenYuan_UpgradeButton[idx]:Enable()
		end
	end
end

function ZhenYuan_LockClicked()
	if(ZhenYuan_SelectItem < 1 or ZhenYuan_SelectItem > ZhenYuan_Size) then
		PushDebugMessage("#{ZYXT_120528_115}")
		return
	end
	local theAction,bLocked = Pneuma:EnumPneumaItem("pneuma", ZhenYuan_SelectItem-1+ZhenYuan_Bag)
	if(theAction:GetID() == 0 ) then
		PushDebugMessage("#{ZYXT_120528_115}")
		return
	end

	--PushDebugMessage(ZhenYuan_SelectItem)
	--Pneuma:PnuemaLock(ZhenYuan_SelectItem-1+ZhenYuan_Bag, "lock")
	--Ö»¼ì²é¶þ¼¶ÃÜÂë
	if CheckMinorPassword() ~= 1 then
		return
	end
	PushEvent( "PNEUMA_LOCK_CONFIRM", ZhenYuan_SelectItem-1+ZhenYuan_Bag)

end


function ZhenYuan_UnLockClicked()
	if(ZhenYuan_SelectItem < 1 or ZhenYuan_SelectItem > ZhenYuan_Size) then
		PushDebugMessage("#{ZYXT_120528_118}")
		return
	end
	-- ¶þ¼¶ÃÜÂë µç»°ÃÜ±£¼ì²é
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end

	local theAction,bLocked,_,nElapsedTime  = Pneuma:EnumPneumaItem("pneuma", ZhenYuan_SelectItem-1+ZhenYuan_Bag)
--	PushDebugMessage("nElapsedTime="..nElapsedTime)
	if(theAction:GetID() == 0 ) then
		PushDebugMessage("#{ZYXT_120528_118}")
		return
	end

	local unlocktime = Pneuma:GetPneumaItemProperty(ZhenYuan_SelectItem-1+ZhenYuan_Bag,8)
	if unlocktime==nil then
		return
	end

	if unlocktime <= 0 then
		PushDebugMessage("#{ZYXT_120528_119}")
		return
	elseif unlocktime > 1 and 259200>nElapsedTime then--ÕýÔÚ½âËøÖÐ
		PushDebugMessage("#{ZYXT_120528_120}")
		return
	elseif unlocktime >1 and 259200<=nElapsedTime then--½âËøÍê³É£¬¼´Î´¼ÓËø
		PushDebugMessage("#{ZYXT_120528_119}")
		return
	end
	Pneuma:PnuemaLock(ZhenYuan_SelectItem-1+ZhenYuan_Bag, "unlock")
end
function ZhenYuan_OnMoved()
    --if "ZhenYuan" == GetFreshManGuideOwner() then --µ±±¾½çÃæshow²¢ÇÒÒýµ¼uiÖ¸Ïò±¾½çÃæ,²ÅÐèÒªÏìÓ¦
    --    OpenFreshManGuide(2, -1, -1, -1)
    --end
end
function ZhenYuan_OnHidden()
	--if "ZhenYuan" == GetFreshManGuideOwner() then
    --    CloseFreshManGuide()
   -- end
end
function ZhenYuan_PickUpToBag(idx)
	local startIdx = 0
	if( ZhenYuan_TabIndex == 1) then
		startIdx = 6
	end

	local theAction,bLocked = Pneuma:EnumPneumaItem("pneuma", idx+startIdx-1)
	if Pneuma:GetMF(ZhenYuan_MF[idx+startIdx])==0 then --Î´¼¤»î
		return
	else
		if theAction:GetID() == 0 then --ÊÇ·ñ×°±¸ÁËÕæÔª
			return
		end
		--¿ªÊ¼ÒÆ¶¯
		Pneuma:UnWearPneumaToBag(idx+startIdx-1)
	end
end


function ZhenYuan_UpdatePneumaSet()
	local minlvl, minqua = ZhenYuan_GetMinLvlQualityInLabel()

	ZhenYuan_Blue:Hide()
	ZhenYuan_Purple:Hide()
	ZhenYuan_Orange:Hide()
	ZhenYuan_Lock:Hide()
	if(minqua == 3) then
		ZhenYuan_Blue:Show()
	elseif (minqua== 4) then
		ZhenYuan_Purple:Show()
	elseif(minqua == 5) then
		ZhenYuan_Orange:Show()
	else
		ZhenYuan_Lock:Show()
	end

end

function ZhenYuan_GetMinLvlQualityInLabel()
	local minlvl = 9
	local minqua = 5
	--ÅÐ¶ÏÊÇ·ñÒÑ¼¤»î²å²Û¡¢ÊÇ·ñ×°±¸ÕæÔª
	for idx=1, ZhenYuanPageSize do
		local theAction,bLocked = Pneuma:EnumPneumaItem("pneuma", idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1)
		if(Pneuma:GetMF(ZhenYuan_MF[idx+ZhenYuanPageSize*ZhenYuan_TabIndex]) == 0 or theAction:GetID()==0) then
			minlvl=0
			minqua=0
			break
		end

		local curLevel = Pneuma:GetPneumaItemProperty(idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1,6)
		local curQua = Pneuma:GetPneumaItemProperty(idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1,4)
		if( curLevel < minlvl) then
			minlvl = curLevel
		end
		if(curQua < minqua) then
			minqua = curQua
		end
	end
	return minlvl, minqua
end

function ZhenYuan_Set_MouseEnter(idx)
	local minlvl, minqua = ZhenYuan_GetMinLvlQualityInLabel()
	--ÕæÔ²ÅÌ×ø±êºÍ´óÐ¡
	local SetX= ZhenYuan_Orange:GetProperty("AbsoluteXPosition") + ZhenYuan_Frame:GetProperty("AbsoluteXPosition")+ZhenYuan_List:GetProperty("AbsoluteXPosition")+ZhenYuan_Frame_Client:GetProperty("AbsoluteXPosition")+ZhenYuan_Main_Frame:GetProperty("AbsoluteXPosition")
	local SetY = ZhenYuan_Orange:GetProperty("AbsoluteYPosition")  + ZhenYuan_Frame:GetProperty("AbsoluteYPosition")+ZhenYuan_List:GetProperty("AbsoluteYPosition")+ZhenYuan_Frame_Client:GetProperty("AbsoluteYPosition")+ZhenYuan_Main_Frame:GetProperty("AbsoluteYPosition")
	local SetWidth = ZhenYuan_Orange:GetProperty("AbsoluteWidth")
	local SetHeight = ZhenYuan_Orange:GetProperty("AbsoluteHeight")
	PushEvent("ZHENYUAN_SET_MOUSEENTER", minlvl, idx, ZhenYuan_TabIndex,SetX,SetY,SetWidth,SetHeight)
end

function ZhenYuan_Set_MouseLeave(idx)
	PushEvent("ZHENYUAN_SET_MOUSELEAVE")
end

function ZhenYuan_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = OpenMijiPage();
	if bRet == 1 then
		this:Hide()
	end
end

function ZhenYuan_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = Infant:ToggleInfantPage();
	if bRet == 1 then
		this:Hide()
	end
end

function ZhenYuan_JueWei_Page_Switch()
	-- µÈ¼¶ÏÞÖÆ
	if ( Player:GetLevel() < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = OpenJunXianPage();
	if ( bRet == 1 ) then
		this:Hide();
	end
end

function ZhenYuan_OpenBaoJian()

	local nLevel =Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1)
	Lua_OpenFiveElementsPage()

end

function ZhenYuan_Refresh_Page_Button( nLevel)

	--Éñ¶¦
	if ( nLevel < 15 ) then
		ZhenYuan_ShenDing:Disable()
		ZhenYuan_ShenDing_tips:Show()
	--	ZhenYuan_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		ZhenYuan_ShenDing:Enable()
		ZhenYuan_ShenDing_tips:Hide()
	end
	--×ÓÅ®
	local InfantCount = Infant:GetInfantCount();
	if ( nLevel < 50 ) or InfantCount<=0 then
		ZhenYuan_Infant:Disable()
		ZhenYuan_Infant_tips:Show()
	--	ZhenYuan_Infant:SetToolTip("#{RWYQ_150707_01}")
	else
		ZhenYuan_Infant:Enable()
		ZhenYuan_Infant_tips:Hide()
	end
	--Îä»ê
--	if ( nLevel < 65 ) then
--		ZhenYuan_Wuhun:Disable()
--		ZhenYuan_Wuhun_tips:Show()
	--	ZhenYuan_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		ZhenYuan_Wuhun:Enable()
		ZhenYuan_Wuhun_tips:Hide()
--	end
	--ÐÞÁ¶
	if ( nLevel < 70 ) then
		ZhenYuan_Xiulian:Disable()
		ZhenYuan_Xiulian_tips:Show()
	--	ZhenYuan_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		ZhenYuan_Xiulian:Enable()
		ZhenYuan_Xiulian_tips:Hide()
	end
	--ÃØ¼®
	local ret=DataPool:Lua_IsMissionHaveDone(1651)
	if ( nLevel < 75 ) or ret==0 then
		ZhenYuan_Miji:Disable()
		ZhenYuan_Miji_tips:Show()
	--	ZhenYuan_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		ZhenYuan_Miji:Enable()
		ZhenYuan_Miji_tips:Hide()
	end
	--ÕæÔª
	local ret=DataPool:Lua_IsMissionHaveDone(1600)
	if ( nLevel < 40 ) or ret==0 then
		ZhenYuan_ZhenYuan:Disable()
		ZhenYuan_ZhenYuan_tips:Show()
--		ZhenYuan_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		ZhenYuan_ZhenYuan:Enable()
		ZhenYuan_ZhenYuan_tips:Hide()
	end
	--ÏÀÓ¡
	if ( nLevel < 85 ) then
		ZhenYuan_JueWei:Disable()
		ZhenYuan_JueWei_tips:Show()
	--	ZhenYuan_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		ZhenYuan_JueWei:Enable()
		ZhenYuan_JueWei_tips:Hide()
	end
	--¾­Âö
	local ret=DataPool:Lua_IsMissionHaveDone(1554)
	if ( nLevel < 90 ) or ret==0  then
		ZhenYuan_JingMai:Disable()
		ZhenYuan_JingMai_tips:Show()
	--	ZhenYuan_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		ZhenYuan_JingMai:Enable()
		ZhenYuan_JingMai_tips:Hide()
	end

	if ( nLevel < 85 ) then
		ZhenYuan_BaoJian:Disable()
		ZhenYuan_BaoJian_tips:Show()
	else
		ZhenYuan_BaoJian:Enable()
		ZhenYuan_BaoJian_tips:Hide()
	end
	--ÎäÒâ
	if(MaritialSys:HasFinishWuYiMisson() == 1 and nLevel >= 85) then
		ZhenYuan_WuYi:Enable()
		ZhenYuan_WuYi_tips:Hide()
	else
		ZhenYuan_WuYi:Disable()
		ZhenYuan_WuYi_tips:Show()
	end
	ZhenYuan_RefreshWuYiTip()
	--¾ÅÐÇÉñÆ÷DIY¼¼ÄÜ
	if(DataPool:Lua_IsMissionHaveDone(1950) == 1) then
		ZhenYuan_ShenQi:Enable()
		ZhenYuan_ShenQi_tips:Hide()
	else
		ZhenYuan_ShenQi:Disable()
		ZhenYuan_ShenQi_tips:Show()
	end
	ZhenYuan_RefreshOtherInfoTip()
	
	if nLevel >= 85 and DataPool:Lua_IsMissionHaveDone(1564) == 1 then
		ZhenYuan_Armor:Enable()
		ZhenYuan_Armor_tips:Hide()
	else
		ZhenYuan_Armor:Disable()
		ZhenYuan_Armor_tips:Show()
	end
end

function ZhenYuan_OpenWuYi()
	local nLevel =Player:GetLevel()
	if(MaritialSys:HasFinishWuYiMisson() ~= 1 or nLevel < 85) then
		PushDebugMessage("Chßa m· H® Th¯ng Võ Ý")
		return
	end
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("MARTIAL_SHOWWUYI")
end

-- ¾ÅÐÇÉñÆ÷DIY¼¼ÄÜ
function ZhenYuan_OpenShenQi()
	local nLevel =Player:GetLevel()
	if(DataPool:Lua_IsMissionHaveDone(1950) ~= 1) then
		PushDebugMessage("#{JXSQ_170804_85}")
		return
	end
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	--PushEvent("SUPERWEAPONDIYSKILL_OPENUI")	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function ZhenYuan_RefreshWuYiTip()
	local nMonsterNum,nReward = MaritialSys:GetLastDayMonster()
	local nLastTip = MaritialSys:GetLastDayMonsterTip()
	if(MaritialSys:HasFinishWuYiMisson() == 1 and nMonsterNum > 0 and nLastTip == 1) then
		ZhenYuan_WuYi_Buttontips:Show()
	else
		ZhenYuan_WuYi_Buttontips:Hide()
	end
end

function ZhenYuan_RefreshOtherInfoTip()
	local flag = 0
	if Exterior:LuaFnIsHaveToyShowTip() == 1 then
		flag = 1
	end
	
	if flag == 1 then
		ZhenYuan_OtherInfo_ButtonTips:Show()
	else
		ZhenYuan_OtherInfo_ButtonTips:Hide()
	end
end

--ÄÚ¼×
function ZhenYuan_Armor_Page_Switch()
	local nLevel = Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{NJBZ_220816_13}")
		return
	end
	
	if DataPool:Lua_IsMissionHaveDone(1564) ~= 1 then
		PushDebugMessage("#{NJBZ_220816_14}")
		return
	end

	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1)
	LuaFnOpenUnderArmour("self")
end

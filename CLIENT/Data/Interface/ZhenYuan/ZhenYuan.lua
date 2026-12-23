--*********************
--chân nguyên chü m£t biên
--AUTHOR: Tiêu Dao TØ
--QQ 857904341
--DESIGNED FOR XYJ
--*********************
local ZhenYuan_GFPage=0--0????1???

local ZhenYuan_EquipActionBtn={}
local ZhenYuan_EquipPneumaActionBtn={}
local ZhenYuan_EquipPneumaActionBtn_BKG = {}
local ZhenYuan_EquipPneumaActionBtn_Name={}
local ZhenYuan_EquipActionBtn_BKG = {}
local ZhenYuan_EquipPneumaActionBtn_Animate = {}
local ZhenYuan_BagPneumaActionBtn={}
local ZhenYuan_InfoText = {}
local ZhenYuan_UpgradeButton={}
local ZhenYuan_UpgradeButton_Name={}
local ZhenYuan_SelectSloct = 0

local ZhenYuan_UpgradeTipsBtn={}
local ZhenYuan_EquipImage={}
local ZhenYuan_FengBtn={}
local ZhenYuan_Level = 0
local ZhenYuan_EquipPos=0
local ZhenYuan_Bag=36
local ZhenYuan_SmeltBag=72
local ZhenYuan_Size=24

local ZhenYuanPageSize = 6
local ZhenYuan_TabIndex=0
local ZhenYuan_CharacterSex = 0

local ZhenYuan_UXP;
local ZhenYuan_UYP;
local ZhenYuan_LevelUp_ActMission_JieZhenYuan = 1604
local ZhenYuan_LevelUp_ActMission_HanRuHai = 1603
local ZhenYuan_LevelUp_ActMission_MiZhenZhi = 1602
local ZhenYuan_SelectItem=0

-- The engine returns the attribute name of a pneuma slot in Chinese (GBK); show it in Vietnamese.
local ZhenYuan_AttrVN = {
	{ "»áÐÄ·ÀÓù", "Kháng chí mÕng" },
	{ "ÄÚ¹¦¹¥»÷", "Nµi công" },
	{ "Íâ¹¦¹¥»÷", "NgoÕi công" },
	{ "ÄÚ¹¦·ÀÓù", "Nµi thü" },
	{ "Íâ¹¦·ÀÓù", "NgoÕi thü" },
	{ "ËùÓÐ¿¹ÐÔ", "Kháng t¤t cä" },
	{ "ËùÓÐÊôÐÔ", "T¤t cä thuµc tính" },
	{ "Ñª»Ø¸´ËÙ¶È", "T¯c ðµ h°i sinh lñc" },
	{ "Æø»Ø¸´ËÙ¶È", "T¯c ðµ h°i khí" },
	{ "±ù¹¥»÷", "Bång công" },
	{ "»ð¹¥»÷", "Höa công" },
	{ "Ðþ¹¥»÷", "Huy«n công" },
	{ "¶¾¹¥»÷", "Ðµc công" },
	{ "±ù¿¹ÐÔ", "Kháng Bång" },
	{ "»ð¿¹ÐÔ", "Kháng Höa" },
	{ "Ðþ¿¹ÐÔ", "Kháng Huy«n" },
	{ "¶¾¿¹ÐÔ", "Kháng Ðµc" },
	{ "ÑªÉÏÏÞ", "Gi¾i hÕn sinh lñc" },
	{ "ÆøÉÏÏÞ", "Gi¾i hÕn khí" },
	{ "±ù¹¥", "Bång công" },
	{ "»ð¹¥", "Höa công" },
	{ "Ðþ¹¥", "Huy«n công" },
	{ "¶¾¹¥", "Ðµc công" },
	{ "±ù¿¹", "Kháng Bång" },
	{ "»ð¿¹", "Kháng Höa" },
	{ "Ðþ¿¹", "Kháng Huy«n" },
	{ "¶¾¿¹", "Kháng Ðµc" },
	{ "Á¦Á¿", "Cß¶ng lñc" },
	{ "ÁéÆø", "Nµi lñc" },
	{ "ÌåÁ¦", "Th¬ lñc" },
	{ "¶¨Á¦", "Trí lñc" },
	{ "Éí·¨", "Thân pháp" },
	{ "ÃüÖÐ", "Chính xác" },
	{ "ÉÁ±Ü", "Né tránh" },
	{ "»áÐÄ", "Chí mÕng" },
}
function ZhenYuan_AttrName(sz)
	if sz == nil or sz == "" then
		return sz
	end
	local n = table.getn(ZhenYuan_AttrVN)
	for i = 1, n do
		if sz == ZhenYuan_AttrVN[i][1] then
			return ZhenYuan_AttrVN[i][2]
		end
	end
	for i = 1, n do
		local s, e = string.find(sz, ZhenYuan_AttrVN[i][1], 1, true)
		while s do
			sz = string.sub(sz, 1, s - 1)..ZhenYuan_AttrVN[i][2]..string.sub(sz, e + 1)
			s, e = string.find(sz, ZhenYuan_AttrVN[i][1], s + string.len(ZhenYuan_AttrVN[i][2]), true)
		end
	end
	return sz
end

function ZhenYuan_PreLoad()
	this:RegisterEvent("PNEUMAITEM_CHANGED");
	this:RegisterEvent("PNEUMALIST_CHANGED");
	this:RegisterEvent("TOGGLE_PNEUMA_UI");
	this:RegisterEvent("REFRESH_EQUIP");
	
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("PNEUMA_EXPCHIP_CHANGED")

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("PNEUMA_MISSIONFLAG");
	this:RegisterEvent("OPEN_WINDOW")
	this:RegisterEvent("UPDATE_ACTION");
	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK");		--??
	this:RegisterEvent("TOGGLE_UPDATE_INFANT"); --????? ??????
	this:RegisterEvent("FINISH_MISSION");
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)
end


function ZhenYuan_OnLoad()
	--cùng tào v¸ ð¯i Ñng
	-- ZhenYuan_EquipActionBtn_BKG={
	-- ZhenYuan_EquipBKG1,ZhenYuan_EquipBKG2,ZhenYuan_EquipBKG3,ZhenYuan_EquipBKG4,ZhenYuan_EquipBKG5,ZhenYuan_EquipBKG6
	-- }
	ZhenYuan_EquipActionBtn={
	ZhenYuan_Equip1, ZhenYuan_Equip2, ZhenYuan_Equip3,
	ZhenYuan_Equip4, ZhenYuan_Equip5, ZhenYuan_Equip6,
	}
	ZhenYuan_EquipPneumaActionBtn={
	ZhenYuan_Slots1, ZhenYuan_Slots2, ZhenYuan_Slots3,
	ZhenYuan_Slots4, ZhenYuan_Slots5, ZhenYuan_Slots6
	}
	--ZhenYuan_EquipPneumaActionBtn_BKG={
	--ZhenYuan_Slots1BKG, ZhenYuan_Slots2BKG, ZhenYuan_Slots3BKG,
	---ZhenYuan_Slots4BKG, ZhenYuan_Slots5BKG, ZhenYuan_Slots6BKG
	--}
	ZhenYuan_EquipPneumaActionBtn_Animate={
	ZhenYuan_Slots_Animate_1,ZhenYuan_Slots_Animate_2,ZhenYuan_Slots_Animate_3,
	ZhenYuan_Slots_Animate_4,ZhenYuan_Slots_Animate_5,ZhenYuan_Slots_Animate_6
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
	--"Y Phøc", "ðai lßng", "ph¥n che tay", "hài", "mû", "Hµ Kiên", "vòng c±", "nhçn", "nhçn", "Hµ Uy­n", "Hµ Phù", "Hµ Phù"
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
	

end


function ZhenYuan_Close()
	this:Hide()
	ZhenYuan_TabIndex = 0
	ZhenYuan_SelectItem = 0
	ZhenYuan_SelectSloct = 0
end


function ZhenYuan_OnEvent( event )

	if ( event == "UPDATE_WILLGET_MISSION_TRACK" )  or (event=="TOGGLE_UPDATE_INFANT") or (event == "FINISH_MISSION")  then
		local nLevel =Player:GetData("LEVEL")
		ZhenYuan_Refresh_Page_Button(nLevel)
	end
	if ( event == "PNEUMAITEM_CHANGED" or event=="PNEUMALIST_CHANGED" or event=="REFRESH_EQUIP" or event=="PNEUMA_EXPCHIP_CHANGED" or event == "UPDATE_ACTION") then
		if(this:IsVisible()) then
			ZhenYuan_OnUpdate()
		end
		if event == "PNEUMAITEM_CHANGED" and arg0~=nil then
			if(arg1~=nil )then
				return
			end
		end
	elseif (event=="TOGGLE_PNEUMA_UI") or (event=="UI_COMMAND" and tonumber(arg0) == 80800799) then

	elseif (event == "ADJEST_UI_POS" or "VIEW_RESOLUTION_CHANGED" == event) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		ZhenYuan_Frame_On_ResetPos()
	elseif (event=="PNEUMA_MISSIONFLAG" and this:IsVisible()) then
		ZhenYuan_OnUpdate()
	elseif (event=="UI_COMMAND" and tonumber(arg0) == 2019032801 ) then
		this:Hide()
		local selfUnionPos = Variable:GetVariable("SelfUnionPos");
		if(selfUnionPos ~= nil) then
		  ZhenYuan_Frame:SetProperty("UnifiedPosition", selfUnionPos);
		end
		ZhenYuan_OnUpdate()
		ZhenYuan_OnShow()
	elseif (event=="UI_COMMAND" and tonumber(arg0) == 2019040107 ) and this:IsVisible() then
			ZhenYuan_OnUpdate()
	elseif(event == "MARTIAL_UPDATE" or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		ZhenYuan_RefreshWuYiTip()
	end

end

function ZhenYuan_OnUpdate()
	ZhenYuan_OnUpdateBag()
	ZhenYuan_OnUpdateEquip()
end

function ZhenYuan_OnShow()
	for i = 1,6 do
		ZhenYuan_EquipPneumaActionBtn_Animate[i]:Hide()
	end
	local nLevel =Player:GetData("LEVEL")
	ZhenYuan_Refresh_Page_Button(nLevel)
	ZhenYuan_ZhenYuan:SetCheck(1)
	this:Show()
end

function ZhenYuan_OnUpdateBag()

	--chân nguyên tay nãi bi¬u hi®n
	local Lock_Flag=0
	for i=1, ZhenYuan_Size do
		local TempPneumaData = DataPool:GetZhenYuanID(DataPool:GetZhenYuanPacket(i))
		if TempPneumaData ~= -1 then
			local theAction = DataPool:CreateActionItemForShow(TempPneumaData,1)
			if theAction:GetID() ~= 0 then
				ZhenYuan_BagPneumaActionBtn[i]:SetActionItem(theAction:GetID());
			else
				ZhenYuan_BagPneumaActionBtn[i]:SetActionItem(-1);
			end
		else
			ZhenYuan_BagPneumaActionBtn[i]:SetActionItem(-1);
		end
		local bLocked = 0
		--hay không bøi hoá  chï có chân nguyên tay nãi trung v§t ph¦m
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
	ZhenYuan_ZhenYuanSuiPian_Amount:SetText(DataPool:GetPneumaChip())
	ZhenYuan_YuanJing_Amount:SetText(DataPool:GetPneumaExp())
	ZhenYuan_SelectItem=0
end

function ZhenYuan_Refuse_Click()
	ZhenYuan_Close()
end

function ZhenYuan_ChangeTabIndex(nTabIndex)
	ZhenYuan_TabIndex = nTabIndex
	ZhenYuan_OnUpdateEquip()
end

function ZhenYuan_OnUpdateEquip()
	local startIndex = 0
	local ActionEquip={}
	if(ZhenYuan_TabIndex == 0) then
		ZhenYuan_FenYe1:SetText("#{ZYXT_120528_166}")--#G??
		ZhenYuan_FenYe2:SetText("#{ZYXT_120528_21}")
		startIndex = 0
		ActionEquip[1]=EnumAction(7, "equip")	--??
		ActionEquip[2]=EnumAction(6, "equip")	--??
		ActionEquip[3]=EnumAction(11, "equip")	--?????
		ActionEquip[4]=EnumAction(14, "equip")	--??
		ActionEquip[5]=EnumAction(12, "equip")	--??
		ActionEquip[6]=EnumAction(13, "equip")	--?????
		for i = 1,6 do
			ZhenYuan_EquipPneumaActionBtn[i]:SetProperty("DragAcceptName", "ID"..tostring(i))
		end
	elseif (ZhenYuan_TabIndex == 1) then
		ZhenYuan_FenYe1:SetText("#{ZYXT_120528_22}")--??
		ZhenYuan_FenYe2:SetText("#{ZYXT_120528_165}")
		startIndex = ZhenYuanPageSize
		ActionEquip[1]=EnumAction(2, "equip")	--??
		ActionEquip[2]=EnumAction(5, "equip")	--??
		ActionEquip[3]=EnumAction(3, "equip")	--??
		ActionEquip[4]=EnumAction(4, "equip")	--?
		ActionEquip[5]=EnumAction(1, "equip")	--??
		ActionEquip[6]=EnumAction(15, "equip")	--??
		for i = 1,6 do
			ZhenYuan_EquipPneumaActionBtn[i]:SetProperty("DragAcceptName", "ID"..tostring(i+6))
		end
	end
	
	for i=1, ZhenYuanPageSize do
		local MF = DataPool:GetMissionFlag(i+startIndex)
		if MF == 1 then
			ZhenYuan_FengBtn[i]:SetProperty("Visible","False")
			ZhenYuan_EquipPneumaActionBtn[i]:SetProperty("Visible","True")
			local TempPneumaData = DataPool:GetZhenYuanID(DataPool:GetZhenYuanEquipData(i+startIndex))
			if TempPneumaData ~= -1 then
				local theAction = DataPool:CreateActionItemForShow(TempPneumaData,1)
				if theAction:GetID() ~= 0 then
					ZhenYuan_EquipPneumaActionBtn[i]:SetActionItem(theAction:GetID());
				else
					ZhenYuan_EquipPneumaActionBtn[i]:SetActionItem(-1);
				end
			else
				ZhenYuan_EquipPneumaActionBtn[i]:SetActionItem(-1);
			end
		else
			ZhenYuan_FengBtn[i]:SetProperty("Visible","True")
			ZhenYuan_EquipPneumaActionBtn[i]:SetProperty("Visible","False")
			--ZhenYuan_EquipPneumaActionBtn_BKG[i]:SetProperty("Visible","False")
		end
	end



	for j=1, ZhenYuanPageSize do
		ZhenYuan_EquipActionBtn[j]:SetActionItem(ActionEquip[j]:GetID())
		if ActionEquip[j]:GetID()==0 then
			-- ZhenYuan_EquipActionBtn_BKG[j]:SetProperty("Image", ZhenYuan_EquipImage[j+startIndex])
		end
	end

	ZhenYuan_SetInfoText()
	ZhenYuan_SetUpgradeButton()
	--næ ornam
	local iSexy = SystemSetup:GetPrivateInfo("self","sex");
	if iSexy==1 then
		ZhenYuan_NV:Hide()
		ZhenYuan_NAN:Show()
	else
		ZhenYuan_NV:Show()
		ZhenYuan_NAN:Hide()
	end

	ZhenYuan_UpdatePneumaSet()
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
	this:Hide()
end


function ZhenYuan_Xiulian_Switch()
	nLevel = Player:GetData("LEVEL")
	if(nLevel >= 70) then
		Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
		XiuLianPage()
		ZhenYuan_Close()
	else
	    ZhenYuan_Xiulian : SetCheck(0)
	    PushDebugMessage("#{XL_090707_62}")
	end
end

--Th¥n Mµc Vß½ng Ðïnh
function ZhenYuan_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

function ZhenYuan_Armor_Page_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end

function ZhenYuan_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

function ZhenYuan_OtherInfo_Page_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);

	OtherInfoPage();
	ZhenYuan_Close()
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

	local theZhenYuanMF = DataPool:GetMissionFlag(idx+startIdx)
	if theZhenYuanMF ==0 then --???
		--trß¾c m£t sáp tào s· ð¯i Ñng bàn m¡t chßa kích hoÕt, các hÕ có th¬ ðªn NPCch² kích hoÕt bàn m¡t sau, có th¬ s¨ chân nguyên chuyên ch· ðªn bän sáp tào thßþng.
		ZhenYuan_EquipPneumaActionBtn[idx]:SetToolTip("#{ZYXT_120528_27}")--???--????..?????????????????????????#G???350?229????#cffff00????????????
	else
		if DataPool:GetZhenYuanEquipData(idx+startIdx) == 0 then --???????
			--trß¾c m£t sáp tào chßa chuyên ch· gì chân nguyên, các hÕ có th¬ s¨ chân nguyên tay nãi trung ðích thñc nguyên chuyên ch· ðªn bän sáp tào.
			ZhenYuan_EquipPneumaActionBtn[idx]:SetToolTip("#{ZYXT_120528_28}")--???????????????
		end
	end
end

--thiªt trí ZhenYuan_Infodçy kh±ng ki®n bi¬u hi®n vån tñ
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
		for i = 1,6 do
			ZhenYuan_EquipPneumaActionBtn[i]:SetProperty("DragAcceptName", "ID"..tostring(i))
		end
	elseif (ZhenYuan_TabIndex == 1) then
		startIdx = ZhenYuanPageSize
		ActionEquip[1]=EnumAction(2, "equip")
		ActionEquip[2]=EnumAction(5, "equip")
		ActionEquip[3]=EnumAction(3, "equip")
		ActionEquip[4]=EnumAction(4, "equip")
		ActionEquip[5]=EnumAction(1, "equip")
		ActionEquip[6]=EnumAction(15, "equip")
		for i = 1,6 do
			ZhenYuan_EquipPneumaActionBtn[i]:SetProperty("DragAcceptName", "ID"..tostring(i+6))
		end
	end
	local theZhenYuanMF = DataPool:GetMissionFlag(idx+startIdx)
	if theZhenYuanMF == 0 then --??idx???
		ZhenYuan_InfoText[idx]:SetText( "#{ZYXT_120528_159}" )
	elseif DataPool:GetZhenYuanEquipData(idx+startIdx) == 0 then --?????
		ZhenYuan_InfoText[idx]:SetText( "#{ZYXT_120528_29}" )--?????????
	elseif ActionEquip[idx]:GetID()==0 then --???equip
		--local szEquip={"Y Phøc", "ðai lßng", "ph¥n che tay", "hài", "mû", "Hµ Kiên", "vòng c±", "nhçn", "nhçn", "Hµ Uy­n", "Hµ Phù", "Hµ Phù", }
		local szEquip={"#{ZYXT_120528_198}","#{ZYXT_120528_199}","#{ZYXT_120528_199}","#{ZYXT_120528_201}","#{ZYXT_120528_202}","#{ZYXT_120528_202}",
			"#{ZYXT_120528_192}","#{ZYXT_120528_193}","#{ZYXT_120528_194}","#{ZYXT_120528_195}","#{ZYXT_120528_196}","#{ZYXT_120528_197}",}
		local szShow = string.format( "#cfff263%s#cfff263v¸ không có trang b¸", szEquip[idx+startIdx])
		ZhenYuan_InfoText[idx]:SetText( szShow )--???????????
	elseif ActionEquip[idx]:GetEquipDur() <= 0 then --?????0
		ZhenYuan_InfoText[idx]:SetText( "#{ZYXT_120528_32}" )--?????0?????
	else --??tips
		local szName, nLevel, szAdd, nAdd, nNextAdd = DataPool:GetPneumaAddingInfo(idx+startIdx-1)
		szAdd = ZhenYuan_AttrName(szAdd)
		local szShowText=szName.."#r#WC¤p: "..nLevel.."#r"
		if szAdd~="" and nAdd > 0 then
			szShowText=szShowText..szAdd.." +"..nAdd
		elseif szAdd ~= "" then
			szShowText=szShowText..string.format( "#cfff263Không có trang b¸ %s", szAdd)
		end
		ZhenYuan_InfoText[idx]:SetText(szShowText)--??????:??????????????
	end
end


function GetPneumaItemProperty(nIndex,type_ZY)
	nIndex = nIndex + 1
	local TempPneumaData = DataPool:GetZhenYuanID(DataPool:GetZhenYuanEquipData(nIndex))
	if type_ZY == 6 then
		local nLevel_ZhenYuan = math.mod(TempPneumaData,10)
		return nLevel_ZhenYuan
	end
	if type_ZY == 4 then
		local curQua = DataPool:GetPneumaProperty(DataPool:GetZhenYuanEquipData(nIndex),2)
		return curQua
	end
	return 0
end
function GetNextLevelAddingInfo(nIndex)
	nIndex = nIndex + 1
	--nIndex 1 - 12
	local sZhenYuanProectory = DataPool:GetPneumaProperty(DataPool:GetZhenYuanEquipData(nIndex),6)

	return sZhenYuanProectory,0
end

function ZhenYuan_UpgradeToolTips(idx)
	
	local needExp = DataPool:GetPneumaProperty(DataPool:GetZhenYuanEquipData(idx+ZhenYuanPageSize*ZhenYuan_TabIndex),6)--????
	local curLevel = GetPneumaItemProperty(idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1,6)
	local theZhenYuanMF = DataPool:GetMissionFlag(idx+ZhenYuanPageSize*ZhenYuan_TabIndex)
	if theZhenYuanMF == 0 then
		ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip("#{ZYXT_120528_34}")
	elseif DataPool:GetZhenYuanEquipData(idx+ZhenYuanPageSize*ZhenYuan_TabIndex) == 0 then
		ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip("#{ZYXT_120528_37}")
	elseif DataPool:GetPneumaExp() <  needExp and curLevel<9 then
		--cái nút trí bøi trÕng thái hÕ phán ðoán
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
		local szName, nLevel, szAdd, nAdd, nNextAdd = DataPool:GetPneumaAddingInfo(idx+startIdx-1)
		szAdd = ZhenYuan_AttrName(szAdd)
		local szDes,_ = GetNextLevelAddingInfo(idx+startIdx-1)
		if curActionEquip:GetID() == 0 then --???equip
			local levelBtnTip = string.format( "#WLên c¤p tiªp theo c¥n #G%s#W Nguyên Tinh, %s. #cff0000(Không ðü Nguyên Tinh; ô này chßa ð£t trang b¸ nên chßa nh§n ðßþc hi®u quä)",needExp,szDes)
			ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip(levelBtnTip)
		else--???
			if nAdd>0 and nNextAdd>0 then
				--local levelBtnTip=ScriptGlobal_Format( "#{ZYSJAN_150416_04}",needExp,szDes)
				local diffAdd = nNextAdd - nAdd
				if diffAdd > 0 then
					local levelBtnTip=string.format( "#WLên c¤p tiªp theo c¥n #G%s#W Nguyên Tinh, %s (thêm #G%s#W ði¬m #G[%s]#W), #G[%s]#W cüa trang b¸ tång t±ng cµng #G%s#W ði¬m. #cff0000(Không ðü Nguyên Tinh)",needExp,szDes,diffAdd,szAdd,szAdd,nNextAdd)
					ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip(levelBtnTip)
				else
					local levelBtnTip=string.format( "#WLên c¤p tiªp theo c¥n #G%s#W Nguyên Tinh. %s, #G[%s]#W cüa trang b¸ tång t±ng cµng #G%s#W ði¬m. #cff0000(Không ðü Nguyên Tinh)",needExp,szDes,szAdd,nNextAdd)
					ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip(levelBtnTip)
				end
			else
				local levelBtnTip=string.format( "#WLên c¤p tiªp theo c¥n #G%s#W Nguyên Tinh, %s. #cff0000(Không ðü Nguyên Tinh; trang b¸ hi®n tÕi không có thuµc tính [%s] nên chßa nh§n ðßþc hi®u quä)",needExp,szDes,szAdd)
				ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip(levelBtnTip)
			end
		end
	elseif tonumber(curLevel)>=9 then
		ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip("Chân Nguyên · ô này ðã ðÕt c¤p t¯i ða (c¤p 9).")
	else
		ZhenYuan_UpgradeTipsBtn[idx]:SetToolTip("")
	end

end

function ZhenYuan_UpgradeBtnToolTips(idx)
	local needExp = DataPool:GetPneumaProperty(DataPool:GetZhenYuanEquipData(idx+ZhenYuanPageSize*ZhenYuan_TabIndex),6)
	local curLevel = GetPneumaItemProperty(idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1,6)
	if DataPool:GetPneumaExp() >= needExp and curLevel<9 then
		--cái nút th¡p sáng trÕng thái hÕ phán ðoán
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
		local szName, nLevel, szAdd, nAdd, nNextAdd=DataPool:GetPneumaAddingInfo(idx+startIdx-1)
		szAdd = ZhenYuan_AttrName(szAdd)
		local szDes,_=GetNextLevelAddingInfo(idx+startIdx-1)
		if curActionEquip:GetID()==0 then --???equip
			local levelBtnTip=string.format( "#WTång c¤p kª c¥n t¯n #G%s#W Nguyên Tinh, %s. #cff0000(Chßa ð£t trang b¸ vào, không th¬ tång)",needExp,szDes)
			ZhenYuan_UpgradeButton[idx]:SetToolTip(levelBtnTip)
		else--???
			if nAdd>0 and nNextAdd>0 then
				--local levelBtnTip=ScriptGlobal_Format( "#{ZYSJAN_150416_01}",needExp,szDes)
				local diffAdd = nNextAdd - nAdd
				if diffAdd > 0 then
					local levelBtnTip=string.format( "#WTång c¤p kª c¥n t¯n #G%s#W Nguyên Tinh. %s (tång thêm #G%s#W ði¬m #G[%s]#W), hi®u quä #G[%s]#W tång #G%s#W ði¬m.",needExp,szDes,diffAdd,szAdd,szAdd,nNextAdd)
					ZhenYuan_UpgradeButton[idx]:SetToolTip(levelBtnTip)
				else
					local levelBtnTip=string.format( "#WTång c¤p kª c¥n t¯n #G%s#W Nguyên Tinh. %s, hi®u quä #G[%s]#W tång #G%s#W ði¬m.",needExp,szDes,szAdd,nNextAdd)
					ZhenYuan_UpgradeButton[idx]:SetToolTip(levelBtnTip)
				end
			else
				local levelBtnTip=string.format( "#WTång c¤p kª c¥n t¯n #G%s#W Nguyên Tinh, %s. #cff0000(Trang b¸ không có thuµc tính [%s], không th¬ tång)",needExp,szDes,szAdd)
				ZhenYuan_UpgradeButton[idx]:SetToolTip(levelBtnTip)
			end
		end

	end
end

function ZhenYuan_Quit()
	ZhenYuan_Close()
end

function ZhenYuan_Tidy()
	--Pneuma:TidyBagPneuma()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("ZhenYuan");
		Set_XSCRIPT_ScriptID(990020);
		Set_XSCRIPT_Parameter(0,13);
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
end
function ZhenYuan_SlotClicked(idx)
	if idx < 1 or idx > 6 then
		return
	end
	ZhenYuan_SelectSloct = idx + ZhenYuan_TabIndex*6 --????????
	for i = 1, 6 do
		ZhenYuan_EquipPneumaActionBtn[i]:SetPushed(0)
		ZhenYuan_EquipPneumaActionBtn_Animate[i]:Hide()
	end
	ZhenYuan_EquipPneumaActionBtn[idx]:SetPushed(1)
	ZhenYuan_EquipPneumaActionBtn_Animate[idx]:Show() --????
	--Debug
	--PushDebugMessage("ZhenYuan_SelectSloct "..ZhenYuan_SelectSloct)
end
function ZhenYuan_ItemLianHua()
	if(ZhenYuan_SelectItem < 1 or ZhenYuan_SelectItem > ZhenYuan_Size) then
		PushDebugMessage("Xin lña ch÷n mµt cái chân nguyên Tái tiªn hành tôi giäi.")
		return
	end
	if(DataPool:GetZhenYuanPacket(ZhenYuan_SelectItem) == 0 ) then
		PushDebugMessage("Xin lña ch÷n mµt cái chân nguyên Tái tiªn hành tôi giäi.")
		return
	end
	PushEvent( "UI_COMMAND",2019040601,DataPool:GetZhenYuanPacket(ZhenYuan_SelectItem),ZhenYuan_SelectItem)
--	Clear_XSCRIPT();
--		Set_XSCRIPT_Function_Name("ZhenYuan");
--		Set_XSCRIPT_ScriptID(990020);
--		Set_XSCRIPT_Parameter(0,11);
--		Set_XSCRIPT_Parameter(1,ZhenYuan_SelectItem);
--		Set_XSCRIPT_ParamCount(2);
--	Send_XSCRIPT();
	return
end
--//////////////////////////////
--trang b¸ chân nguyên
function ZhenYuan_ItemClicked_R(idx)
	if ZhenYuan_SelectSloct < 1 or ZhenYuan_SelectSloct > 12 then
		PushDebugMessage("Xin lña ch÷n các hÕ mu¯n ð¦y nh§p chân nguyên kh±ng v¸!")
		return
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("ZhenYuan");
		Set_XSCRIPT_ScriptID(990020);
		Set_XSCRIPT_Parameter(0,10);
		Set_XSCRIPT_Parameter(1,idx);
		Set_XSCRIPT_Parameter(2,ZhenYuan_SelectSloct);
		Set_XSCRIPT_ParamCount(3);
	Send_XSCRIPT();	
end
--//////////////////////////////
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
	ZhenYuan_Level = idx
end

function ZhenYuan_UpgradeClicked(idx)
--	PushDebugMessage("ZhenYuan_UpgradeClicked"..idx + ZhenYuan_TabIndex*6-1)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("ZhenYuan");
		Set_XSCRIPT_ScriptID(990020);
		Set_XSCRIPT_Parameter(0,7);
		Set_XSCRIPT_Parameter(1,idx + ZhenYuan_TabIndex*6-1);
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();
end


--thiªt trí thång c¤p cái nút hay không bøi hoá
function ZhenYuan_SetUpgradeButton()
	for idx=1, ZhenYuanPageSize do
		local needExp = DataPool:GetPneumaProperty(DataPool:GetZhenYuanEquipData(idx+ZhenYuanPageSize*ZhenYuan_TabIndex),6)
		local theZhenYuanMF = DataPool:GetMissionFlag(idx+ZhenYuanPageSize*ZhenYuan_TabIndex)
		if theZhenYuanMF == 0  or DataPool:GetZhenYuanEquipData(idx+ZhenYuanPageSize*ZhenYuan_TabIndex) == 0 or
		DataPool:GetPneumaProperty(DataPool:GetZhenYuanEquipData(idx+ZhenYuanPageSize*ZhenYuan_TabIndex),4) == 9 or DataPool:GetPneumaExp() <  needExp then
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
	if(DataPool:GetZhenYuanPacket(ZhenYuan_SelectItem) == 0 ) then
		PushDebugMessage("#{ZYXT_120528_115}")
		return
	end

	--PushDebugMessage(ZhenYuan_SelectItem)
	--Pneuma:PnuemaLock(ZhenYuan_SelectItem-1+ZhenYuan_Bag, "lock")
	PushEvent( "PNEUMA_LOCK_CONFIRM", ZhenYuan_SelectItem-1+ZhenYuan_Bag)

end


function ZhenYuan_UnLockClicked()
	if(ZhenYuan_SelectItem < 1 or ZhenYuan_SelectItem > ZhenYuan_Size) then
		PushDebugMessage("#{ZYXT_120528_118}")
		return
	end
--	local theAction,bLocked,_,nElapsedTime  = Pneuma:EnumPneumaItem("pneuma", ZhenYuan_SelectItem-1+ZhenYuan_Bag)
--	if(theAction:GetID() == 0 ) then
--		PushDebugMessage("#{ZYXT_120528_118}")
--		return
--	end
--
--	local unlocktime = Pneuma:GetPneumaItemProperty(ZhenYuan_SelectItem-1+ZhenYuan_Bag,8)
--	if unlocktime==nil then
--		return
--	end
--
--	if unlocktime <= 0 then
--		PushDebugMessage("#{ZYXT_120528_119}")
--		return
--	Elseif unlocktime> 1 and 259200>nElapsedTime then-- ðang · giäi khóa trung
--		PushDebugMessage("#{ZYXT_120528_120}")
--		return
--	Elseif unlocktime>1 and 259200<=nElapsedTime then--giäi  khóa hoàn thành, tÑc chßa thêm khóa
--		PushDebugMessage("#{ZYXT_120528_119}")
--		return
--	end
--	Pneuma:PnuemaLock(ZhenYuan_SelectItem-1+ZhenYuan_Bag, "unlock")
end
function ZhenYuan_OnMoved()
end
function ZhenYuan_OnHidden()
end
function ZhenYuan_PickUpToBag(idx)
	local startIdx = 0
	if( ZhenYuan_TabIndex == 1) then
		startIdx = 6
	end
	--
	ZhenYuan_SelectSloct = 0
	ZhenYuan_EquipPneumaActionBtn_Animate[idx]:Hide()
	--
	local theZhenYuanMF = DataPool:GetMissionFlag(idx+startIdx)
	if theZhenYuanMF == 0 then --???
		return
	else
		if DataPool:GetZhenYuanEquipData(idx+startIdx) == 0 then --???????
			return
		end
		--b¡t ð¥u di ðµng
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("ZhenYuan");
			Set_XSCRIPT_ScriptID(990020);
			Set_XSCRIPT_Parameter(0,12);
			Set_XSCRIPT_Parameter(1,idx+startIdx-1);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
--		PushDebugMessage("UnWearPneumaToBag "..tostring(idx+startIdx-1))
		--Pneuma:UnWearPneumaToBag(idx+startIdx-1)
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
	--phán ðoán hay không ðã kích hoÕt sáp tào, hay không trang b¸ chân nguyên
	for idx=1, ZhenYuanPageSize do
		local theZhenYuanMF = DataPool:GetMissionFlag(idx+ZhenYuanPageSize*ZhenYuan_TabIndex)
		if(theZhenYuanMF == 0 or DataPool:GetZhenYuanEquipData(idx+ZhenYuanPageSize*ZhenYuan_TabIndex)==0) then
			minlvl=0
			minqua=0
			break
		end

		local curLevel = GetPneumaItemProperty(idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1,6)
		local curQua = GetPneumaItemProperty(idx+ZhenYuanPageSize*ZhenYuan_TabIndex-1,4)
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
	--th§t tròn ng°i xªp b¢ng tiêu cùng l¾n nhö
	local SetX= ZhenYuan_Orange:GetProperty("AbsoluteXPosition") + ZhenYuan_Frame:GetProperty("AbsoluteXPosition")+ZhenYuan_List:GetProperty("AbsoluteXPosition")+ZhenYuan_Frame_Client:GetProperty("AbsoluteXPosition")+ZhenYuan_Main_Frame:GetProperty("AbsoluteXPosition")
	local SetY = ZhenYuan_Orange:GetProperty("AbsoluteYPosition")  + ZhenYuan_Frame:GetProperty("AbsoluteYPosition")+ZhenYuan_List:GetProperty("AbsoluteYPosition")+ZhenYuan_Frame_Client:GetProperty("AbsoluteYPosition")+ZhenYuan_Main_Frame:GetProperty("AbsoluteYPosition")
	local SetWidth = ZhenYuan_Orange:GetProperty("AbsoluteWidth")
	local SetHeight = ZhenYuan_Orange:GetProperty("AbsoluteHeight")
	PushEvent("UI_COMMAND",2019040401, minlvl, idx, ZhenYuan_TabIndex,SetX,SetY,SetWidth,SetHeight)
end

function ZhenYuan_Set_MouseLeave(idx)
	PushEvent("UI_COMMAND",2019040402)
end

function ZhenYuan_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

function ZhenYuan_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		this:Hide()
	else
		PushDebugMessage("Chßa kích hoÕt ðÑa con")
	end
end

function ZhenYuan_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetData("LEVEL") < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();
end

function ZhenYuan_OpenBaoJian()

	local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();
end
function ZhenYuan_Set_Switch()--?? Q546528533??
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("ZhenYuan");
			Set_XSCRIPT_ScriptID(990020);
			Set_XSCRIPT_Parameter(0,11);
			Set_XSCRIPT_Parameter(1,ZhenYuan_Level);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
end
function ZhenYuan_Refresh_Page_Button( nLevel)

	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		ZhenYuan_ShenDing:Disable()
		ZhenYuan_ShenDing_tips:Show()
	--	ZhenYuan_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		ZhenYuan_ShenDing:Enable()
		ZhenYuan_ShenDing_tips:Hide()
	end
	--ðÑa con
--	local InfantCount = Infant:GetInfantCount();
--	if ( nLevel < 50 ) or InfantCount<=0 then
--		ZhenYuan_Infant:Disable()
--		ZhenYuan_Infant_tips:Show()
--	--	ZhenYuan_Infant:SetToolTip("#{RWYQ_150707_01}")
--	else
--		ZhenYuan_Infant:Enable()
--		ZhenYuan_Infant_tips:Hide()
--	end
	--võ h°n
--	if ( nLevel < 65 ) then
--		ZhenYuan_Wuhun:Disable()
--		ZhenYuan_Wuhun_tips:Show()
	--	ZhenYuan_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		ZhenYuan_Wuhun:Enable()
		ZhenYuan_Wuhun_tips:Hide()
--	end
	--tu luy®n
	if ( nLevel < 70 ) then
		ZhenYuan_Xiulian:Disable()
		ZhenYuan_Xiulian_tips:Show()
	--	ZhenYuan_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		ZhenYuan_Xiulian:Enable()
		ZhenYuan_Xiulian_tips:Hide()
	end
	--bí t¸ch
	if ( nLevel < 75 ) then
		ZhenYuan_Miji:Disable()
		ZhenYuan_Miji_tips:Show()
	--	ZhenYuan_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		ZhenYuan_Miji:Enable()
		ZhenYuan_Miji_tips:Hide()
	end
	--chân nguyên
	if ( nLevel < 80 ) then
		ZhenYuan_ZhenYuan:Disable()
		ZhenYuan_ZhenYuan_tips:Show()
--		ZhenYuan_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		ZhenYuan_ZhenYuan:Enable()
		ZhenYuan_ZhenYuan_tips:Hide()
	end
	--hi®p ¤n
	if ( nLevel < 85 ) then
		ZhenYuan_JueWei:Disable()
		ZhenYuan_JueWei_tips:Show()
	else
		ZhenYuan_JueWei:Enable()
		ZhenYuan_JueWei_tips:Hide()
	end
	--kinh mÕch
	if ( nLevel < 90 ) then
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
	--võ ý
	if( nLevel >= 85) then
		ZhenYuan_WuYi:Enable()
		ZhenYuan_WuYi_tips:Hide()
	else
		ZhenYuan_WuYi:Disable()
		ZhenYuan_WuYi_tips:Show()
	end
	ZhenYuan_RefreshWuYiTip()
	--chín tinh th¥n khí DIYkÛ nång
	if(nLevel >= 85) then
		ZhenYuan_ShenQi:Enable()
		ZhenYuan_ShenQi_tips:Hide()
	else
		ZhenYuan_ShenQi:Disable()
		ZhenYuan_ShenQi_tips:Show()
	end

end

function ZhenYuan_OpenWuYi()
	local nLevel =Player:GetData("LEVEL")
	if( nLevel < 85) then
		PushDebugMessage("Chßa m· ra võ ý h® th¯ng")
		return
	end
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();	
end

-- chín tinh th¥n khí DIYkÛ nång
function ZhenYuan_OpenShenQi()
	local nLevel =Player:GetData("LEVEL")
	if(nLevel < 85) then
		PushDebugMessage("#{JXSQ_170804_85}")
		return
	end
	Variable:SetVariable("SelfUnionPos", ZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

function ZhenYuan_RefreshWuYiTip()
--	local nMonsterNum,nReward = MaritialSys:GetLastDayMonster()
--	local nLastTip = MaritialSys:GetLastDayMonsterTip()
--	if(MaritialSys:HasFinishWuYiMisson() == 1 and nMonsterNum > 0 and nLastTip == 1) then
--		ZhenYuan_WuYi_Buttontips:Show()
--	else
--		ZhenYuan_WuYi_Buttontips:Hide()
--	end
end
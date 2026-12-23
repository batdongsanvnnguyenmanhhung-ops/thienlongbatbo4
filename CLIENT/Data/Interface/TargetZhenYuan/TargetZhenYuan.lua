--xem xét møc tiêu chân nguyên m£t biên
--build 2019-8-15 09: 49: 18  Tiêu Dao TØ
--*********************
local EquipActionBtn={}
local SlotsActionBtn={}
local TargetZhenYuan_TextInfo={}
local TargetZhenYuan_Feng={}
local TargetZhenYuan_EquipImage={}
local TargetZhenYuan_Size=24
local ZhenYuan_SelfItem = {}

local ZhenYuanTarget_TabIndex=0 --0,1
local ZhenYuanTargetPageSize = 6
local g_TargetZhenYuan_Frame_UnifiedPosition;
local ZhenYuan_CharacterSex = 0
local ZhenYuan_MF={589, 590, 591, 592, 593, 594, 595, 596, 597, 598, 599, 600, 601, 602}
local ZhenYuan_g_MissionFlag = {0,0,0,0,0,0,0,0,0,0,0,0,0,0}
local ZhenYuan_EquipPneumaActionBtn_BKG = {}
-- The engine returns the attribute name of a pneuma slot in Chinese (GBK); show it in Vietnamese.
local TargetZhenYuan_AttrVN = {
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
function TargetZhenYuan_AttrName(sz)
	if sz == nil or sz == "" then
		return sz
	end
	local n = table.getn(TargetZhenYuan_AttrVN)
	for i = 1, n do
		if sz == TargetZhenYuan_AttrVN[i][1] then
			return TargetZhenYuan_AttrVN[i][2]
		end
	end
	for i = 1, n do
		local s, e = string.find(sz, TargetZhenYuan_AttrVN[i][1], 1, true)
		while s do
			sz = string.sub(sz, 1, s - 1)..TargetZhenYuan_AttrVN[i][2]..string.sub(sz, e + 1)
			s, e = string.find(sz, TargetZhenYuan_AttrVN[i][1], s + string.len(TargetZhenYuan_AttrVN[i][2]), true)
		end
	end
	return sz
end

function TargetZhenYuan_PreLoad()

	--open or close this window
	this:RegisterEvent("UI_COMMAND");
	--player quit game
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	--update equip
	this:RegisterEvent("OTHERPLAYER_UPDATE_EQUIP");

	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end


function TargetZhenYuan_OnLoad()
	EquipActionBtn={
	TargetZhenYuan_Equip1,TargetZhenYuan_Equip2,TargetZhenYuan_Equip3,TargetZhenYuan_Equip4,TargetZhenYuan_Equip5,TargetZhenYuan_Equip6,
	}
	SlotsActionBtn={
	TargetZhenYuan_Slots1,TargetZhenYuan_Slots2,TargetZhenYuan_Slots3,TargetZhenYuan_Slots4,TargetZhenYuan_Slots5,TargetZhenYuan_Slots6,
	}
--	ZhenYuan_EquipPneumaActionBtn_BKG={
--	ZhenYuan_Slots1BKG, ZhenYuan_Slots2BKG, ZhenYuan_Slots3BKG,
--	ZhenYuan_Slots4BKG, ZhenYuan_Slots5BKG, ZhenYuan_Slots6BKG
--	}
	TargetZhenYuan_TextInfo={
	TargetZhenYuan_Info1,TargetZhenYuan_Info2,TargetZhenYuan_Info3,TargetZhenYuan_Info4,TargetZhenYuan_Info5,TargetZhenYuan_Info6,
	}
	g_TargetZhenYuan_Frame_UnifiedPosition=TargetZhenYuan_Frame:GetProperty("UnifiedPosition");
	TargetZhenYuan_Feng={
	TargetZhenYuan_Feng1,TargetZhenYuan_Feng2,TargetZhenYuan_Feng3,TargetZhenYuan_Feng4,TargetZhenYuan_Feng5,TargetZhenYuan_Feng6,
	}
	--"vòng c±", "nhçn", "nhçn", "Hµ Uy­n", "Hµ Phù", "Hµ Phù"; "Y Phøc", "ðai lßng", "ph¥n che tay", "hài", "mû", "Hµ Kiên"
	TargetZhenYuan_EquipImage={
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


function TargetZhenYuan_OnEvent( event )
	if (event=="UI_COMMAND" and arg0 == "1000000092") then
		if(this:IsVisible()) then
			this:Hide();
			return;
		end
	    local OtherUnionPos = Variable:GetVariable("OtherUnionPos");
	    if (OtherUnionPos ~= nil) then
		    TargetZhenYuan_Frame:SetProperty("UnifiedPosition", OtherUnionPos);
		end


		--////////////////////////
		ZhenYuanTarget_TabIndex=0
		TargetZhenYuan_Update()
		TargetZhenYuan_ZhenYuan:SetCheck(1)
		this:Show()
	elseif (event=="HIDE_ON_SCENE_TRANSED") then
		this:Hide();
		return
	elseif( event == "OTHERPLAYER_UPDATE_EQUIP" and this:IsVisible() ) then
		Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
		TargetZhenYuan_Update()
	elseif (event=="ADJEST_UI_POS") then
		TargetZhenYuan_Frame_On_ResetPos()
	elseif (event=="VIEW_RESOLUTION_CHANGED") then
		TargetZhenYuan_Frame_On_ResetPos()
	end

end
--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function TargetZhenYuan_Frame_On_ResetPos()
  TargetZhenYuan_Frame:SetProperty("UnifiedPosition", g_TargetZhenYuan_Frame_UnifiedPosition);
end

function TargetZhenYuan_Update()
	local startIndex = 0
	local ActionEquip={}
	if(ZhenYuanTarget_TabIndex == 0) then
		TargetZhenYuan_FenYe1:SetText("#{ZYXT_120528_166}")--#G??
		TargetZhenYuan_FenYe2:SetText("#{ZYXT_120528_21}")
		startIndex = 0
		ActionEquip[1]=EnumAction(7, "targetequip")
		ActionEquip[2]=EnumAction(6, "targetequip")
		ActionEquip[3]=EnumAction(11, "targetequip")
		ActionEquip[4]=EnumAction(14, "targetequip")
		ActionEquip[5]=EnumAction(12, "targetequip")
		ActionEquip[6]=EnumAction(13, "targetequip")
	elseif (ZhenYuanTarget_TabIndex == 1) then
		TargetZhenYuan_FenYe1:SetText("#{ZYXT_120528_22}")--??
		TargetZhenYuan_FenYe2:SetText("#{ZYXT_120528_165}")
		startIndex = ZhenYuanTargetPageSize
		ActionEquip[1]=EnumAction(2, "targetequip")
		ActionEquip[2]=EnumAction(5, "targetequip")
		ActionEquip[3]=EnumAction(3, "targetequip")
		ActionEquip[4]=EnumAction(4, "targetequip")
		ActionEquip[5]=EnumAction(1, "targetequip")
		ActionEquip[6]=EnumAction(15, "targetequip")
	end
	for j=1, ZhenYuanTargetPageSize do
		EquipActionBtn[j]:SetActionItem(ActionEquip[j]:GetID())
		if ActionEquip[j]:GetID()==0 then
			EquipActionBtn[j]:SetProperty("BackImage", TargetZhenYuan_EquipImage[j+startIndex])
		end
	end
	
	for i=1, ZhenYuanTargetPageSize do
		local MF = DataPool:GetTgrMissionFlag(i+startIndex)
		if MF == 1 then
			TargetZhenYuan_Feng[i]:SetProperty("Visible","False")
			SlotsActionBtn[i]:SetProperty("Visible","True")
--			ZhenYuan_EquipPneumaActionBtn_BKG[i]:SetProperty("Visible","True")
			local TempPneumaData = DataPool:GetZhenYuanID(DataPool:GetTgrZhenYuanEquipData(i+startIndex))
			if TempPneumaData ~= -1 then
				local theAction = DataPool:CreateActionItemForShow(TempPneumaData,1)
				if theAction:GetID() ~= 0 then
					SlotsActionBtn[i]:SetActionItem(theAction:GetID());
				else
					SlotsActionBtn[i]:SetActionItem(-1);
				end
			else
				SlotsActionBtn[i]:SetActionItem(-1);
			end
		else
			TargetZhenYuan_Feng[i]:SetProperty("Visible","True")
			SlotsActionBtn[i]:SetProperty("Visible","False")
--			ZhenYuan_EquipPneumaActionBtn_BKG[i]:SetProperty("Visible","False")
		end
	end

	local iSexy = SystemSetup:GetPrivateInfo("other","sex");
	if iSexy == 1 then
		TargetZhenYuan_NV:Hide();
		TargetZhenYuan_NAN:Show();
	else
		TargetZhenYuan_NV:Show();
		TargetZhenYuan_NAN:Hide();
	end
	--bi¬u hi®n vån bän
	for i = 1,ZhenYuanTargetPageSize do
		local theZhenYuanMF = DataPool:GetTgrMissionFlag(i+startIndex)
		if theZhenYuanMF ==0 then
			TargetZhenYuan_TextInfo[i]:SetText( "#{ZYXT_120528_159}" )
		elseif DataPool:GetTgrZhenYuanEquipData(i+startIndex) == 0 then --?????
			TargetZhenYuan_TextInfo[i]:SetText( "#{ZYXT_120528_29}" )--?????????
		elseif ActionEquip[i]:GetID()==0 then --???equip
			local szEquip={"#{ZYXT_120528_198}","#{ZYXT_120528_199}","#{ZYXT_120528_199}","#{ZYXT_120528_201}","#{ZYXT_120528_202}","#{ZYXT_120528_202}",
			"#{ZYXT_120528_192}","#{ZYXT_120528_193}","#{ZYXT_120528_194}","#{ZYXT_120528_195}","#{ZYXT_120528_196}","#{ZYXT_120528_197}",}
			local szShow = string.format( "#cfff263%s#cfff263v¸ không có trang b¸", szEquip[i+startIndex])
			TargetZhenYuan_TextInfo[i]:SetText( szShow )--???????????
--		elseif ActionEquip[i]:GetRemainRepairCount()<=0 then
--			TargetZhenYuan_TextInfo[i]: SetText("#{ZYXT_120528_173}")--#cff0000trang b¸ sØa chæa s¯ l¥n Vi 0
		elseif ActionEquip[i]:GetEquipDur() <= 0 then --?????0
			TargetZhenYuan_TextInfo[i]:SetText( "#{ZYXT_120528_32}" )--?????0?????
--		elseif ActionEquip[i]:IsLevelEnoughEquip_Target() <= 0 then
--			TargetZhenYuan_TextInfo[i]: SetText("#{ZYXT_120528_229}")--tß cách không ðü
		else --??tips
			local szName, nLevel, szAdd, nAdd = DataPool:GetTargetPneumaAddingInfo(i+startIndex-1)
			szAdd = TargetZhenYuan_AttrName(szAdd)
			local szShowText=szName.."#r#WC¤p: "..nLevel.."#r"
			if szAdd~="" and nAdd > 0 then
				szShowText=szShowText..szAdd.." +"..nAdd
			elseif szAdd ~= "" then
				szShowText=szShowText..string.format( "#cfff263Không có trang b¸ %s", szAdd)
			end
			TargetZhenYuan_TextInfo[i]:SetText(szShowText)--??????:??????????????
		end
	end
	
	--ð±i m¾i chân nguyên bàn
	TargetZhenYuan_UpdatePneumaSet()
end


function TargetZhenYuan_UpdatePneumaSet()
	local minlvl, minqua = TargetZhenYuan_GetMinLvlQualityInLabel()
	TargetZhenYuan_Blue:Hide()
	TargetZhenYuan_Purple:Hide()
	TargetZhenYuan_Orange:Hide()
	TargetZhenYuan_Lock:Hide()
	if(minqua == 3) then
		TargetZhenYuan_Blue:Show()
	elseif (minqua== 4) then
		TargetZhenYuan_Purple:Show()
	elseif(minqua == 5) then
		TargetZhenYuan_Orange:Show()
	else
		TargetZhenYuan_Lock:Show()
	end
end

function TargetZhenYuan_GetMinLvlQualityInLabel()
	local minlvl = 9
	local minqua = 5
	--phán ðoán hay không ðã kích hoÕt sáp tào, hay không trang b¸ chân nguyên
	for idx=1, ZhenYuanTargetPageSize do
		local theZhenYuanMF = DataPool:GetTgrMissionFlag(idx+ZhenYuanTargetPageSize*ZhenYuanTarget_TabIndex)
		if(theZhenYuanMF == 0 or DataPool:GetTgrZhenYuanEquipData(idx+ZhenYuanTargetPageSize*ZhenYuanTarget_TabIndex)==0) then
			minlvl=0
			minqua=0
			break
		end

		local curLevel = GetTargetPneumaItemProperty(idx+ZhenYuanTargetPageSize*ZhenYuanTarget_TabIndex-1,6)
		local curQua = GetTargetPneumaItemProperty(idx+ZhenYuanTargetPageSize*ZhenYuanTarget_TabIndex-1,4)
		if( curLevel < minlvl) then
			minlvl = curLevel
		end
		if(curQua < minqua) then
			minqua = curQua
		end
	end
	return minlvl, minqua
end

function GetTargetPneumaItemProperty(nIndex,type_ZY)
	nIndex = nIndex + 1
	local TempPneumaData = DataPool:GetZhenYuanID(DataPool:GetTgrZhenYuanEquipData(nIndex))
	if type_ZY == 6 then
		local nLevel_ZhenYuan = math.mod(TempPneumaData,10)
		return nLevel_ZhenYuan
	end
	if type_ZY == 4 then
		local curQua = DataPool:GetPneumaProperty(DataPool:GetTgrZhenYuanEquipData(nIndex),2)
		return curQua
	end
	return 0
end

function TargetZhenYuan_Set_MouseEnter(idx)
	local minlvl, minqua = TargetZhenYuan_GetMinLvlQualityInLabel()
	--th§t tròn ng°i xªp b¢ng tiêu cùng l¾n nhö
	local SetX= TargetZhenYuan_Orange:GetProperty("AbsoluteXPosition") + TargetZhenYuan_Frame:GetProperty("AbsoluteXPosition")+TargetZhenYuan_List:GetProperty("AbsoluteXPosition")+TargetZhenYuan_MainFrame:GetProperty("AbsoluteXPosition")
	local SetY = TargetZhenYuan_Orange:GetProperty("AbsoluteYPosition")  + TargetZhenYuan_Frame:GetProperty("AbsoluteYPosition")+TargetZhenYuan_List:GetProperty("AbsoluteYPosition")+TargetZhenYuan_MainFrame:GetProperty("AbsoluteYPosition")
	local SetWidth = TargetZhenYuan_Orange:GetProperty("AbsoluteWidth")
	local SetHeight = TargetZhenYuan_Orange:GetProperty("AbsoluteHeight")
	PushEvent("UI_COMMAND",2019040401, minlvl, idx, ZhenYuanTarget_TabIndex,SetX,SetY,SetWidth,SetHeight)
end

function TargetZhenYuan_Set_MouseLeave(idx)
	PushEvent("UI_COMMAND",2019040402)
end


--hüy bö ho£c là ðóng cØa m£t biên
function TargetZhenYuan_Exit()
	this:Hide()
end

--0,1
function TargetZhenYuan_ChangeTabIndex(nPageClk)
	ZhenYuanTarget_TabIndex = nPageClk
	TargetZhenYuan_Update()
end
--***************************************************************
--trang b¸
function TargetZhenYuan_OtherEquip_Down()
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201810071)
	this:Hide()
end

--tß li®u
function TargetZhenYuan_TargetData_Down()
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("other")
	TargetZhenYuan_Exit()
end

--trân thú
function TargetZhenYuan_Pet_Down()
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPetFrame("other");
	TargetZhenYuan_Exit()
end
--ðÑa con
function TargetZhenYuan_TargetInfant_Down() 
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",89014543)
	this:Hide()
end 
--võ h°n
function TargetZhenYuan_TargetWuhun_Down()
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenOtherWuhun();
	this:Hide()
end

--kinh mÕch
function TargetZhenYuan_JingMai_Down()
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019012102)
	this:Hide()
end

--Th¥n Mµc Vß½ng Ðïnh
function TargetZhenYuan_TargetShenDing_Down()
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	local nLevel = CachedTarget:GetData("LEVEL",1);
	if nLevel == nil or nLevel < 15 then
		PushDebugMessage( "#{XLDL_140606_63}" );
	else
		PushEvent("UI_COMMAND",1000000086)
		this:Hide()
	end	
	
end

--kÜ th×a
function TargetZhenYuan_OtherArmor_Down()
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110901)
	this:Hide()
end

function TargetZhenYuan_TargetMiji_Down()
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201304023)
	this:Hide()
end

function TargetZhenYuan_OpenBaoJian()
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",1000000083)
	this:Hide()
end

function TargetZhenYuan_OpenWuYi()
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019012005)
	this:Hide()
end

function TargetZhenYuan_OpenShenQi()
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI_Target")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_Parameter(0,GetTargetMenuGUID())
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
	this:Hide()
end
function TargetZhenYuan_JueWei_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetZhenYuan_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022031381);
	this:Hide()
end
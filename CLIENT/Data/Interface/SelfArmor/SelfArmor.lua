--SelfArmor
--!!!reloadscript =SelfArmor

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_SelfArmor_Frame_UnifiedPosition

local g_UA_Image = {}
local g_UA_Level_Text = {}
local g_UA_Star_Text = {}
local g_Jewel_Button = {}
local g_Jewel_Lock_Image = {}

local g_UA_StarBK1 = {}
local g_UA_StarBK2 = {}

local g_UA_Star = {}

local g_UA_Lock_Icon_Tip = {"#{NJBZ_220816_16}", "#{NJBZ_220816_202}", "#{NJBZ_220816_208}"}
local g_UA_Lock_Level_TXT = {"#{NJBZ_220816_198}", "#{NJBZ_220816_204}", "#{NJBZ_220816_210}"}
local g_UA_Lock_Level_Tip = {"#{NJBZ_220816_199}", "#{NJBZ_220816_205}", "#{NJBZ_220816_211}"}
local g_Jewel_Button_Lock_Tip = {"#{NJBZ_220816_215}", "#{NJBZ_220816_216}", "#{NJBZ_220816_217}"}

local g_UA_Rank_Name = {
	"#{NJBZ_220816_333}",
	"#{NJBZ_220816_334}",
	"#{NJBZ_220816_335}",
	"#{NJBZ_220816_336}",
	"#{NJBZ_220816_337}",
	"#{NJBZ_220816_338}",
}

function SelfArmor_PreLoad()

	--Tá Khai m£t biên
	this:RegisterEvent("UI_COMMAND", true)	
	this:RegisterEvent("UA_DATA_UPDATE", false)
	this:RegisterEvent("UPDATE_UA_EXP", false)
	--r¶i ði trß¶ng cänh, tñ ðµng ðóng cØa
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", false)
	--nhi®m vø s¯ li®u phát sinh biªn hóa
	this:RegisterEvent("UPDATE_MISSION_DATA", false)
	--ngß¶i ch½i sØ døng Thú Lan --add by xindefeng
	this:RegisterEvent("UPDATE_PET_EXTRANUM", false)

	--trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS", false)
	--trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED", false)
	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK", false)		--??
	this:RegisterEvent("TOGGLE_UPDATE_INFANT", false) 				--???????????
	this:RegisterEvent("FINISH_MISSION", false)	
	this:RegisterEvent("MARTIAL_UPDATE", false)	
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP", false)
	this:RegisterEvent("UPDATE_TOY_TIP", false)
end

--OnLoad
function SelfArmor_OnLoad()
	g_SelfArmor_Frame_UnifiedPosition = SelfArmor_Frame:GetProperty("UnifiedPosition")
	
	g_UA_Image[1] = SelfArmor_Armor1
	g_UA_Image[2] = SelfArmor_Armor2
	g_UA_Image[3] = SelfArmor_Armor3
	
	g_UA_Level_Text[1] = SelfArmor_Armor1_Text2
	g_UA_Level_Text[2] = SelfArmor_Armor2_Text2
	g_UA_Level_Text[3] = SelfArmor_Armor3_Text2
	
	g_UA_Star_Text[1] = SelfArmor_Armor1_Text3
	g_UA_Star_Text[2] = SelfArmor_Armor2_Text3
	g_UA_Star_Text[3] = SelfArmor_Armor3_Text3
	
	g_Jewel_Button[1] = SelfArmor_ArmorGem1
	g_Jewel_Button[2] = SelfArmor_ArmorGem2
	g_Jewel_Button[3] = SelfArmor_ArmorGem3
	
	g_Jewel_Lock_Image[1] = SelfArmor_ArmorGem1_Mask
	g_Jewel_Lock_Image[2] = SelfArmor_ArmorGem2_Mask
	g_Jewel_Lock_Image[3] = SelfArmor_ArmorGem3_Mask
	
	g_UA_StarBK1[1] = SelfArmor_Armor1_Text2BK
	g_UA_StarBK1[2] = SelfArmor_Armor2_Text2BK
	g_UA_StarBK1[3] = SelfArmor_Armor3_Text2BK
	
	g_UA_StarBK2[1] = SelfArmor_Armor1_Text3BK
	g_UA_StarBK2[2] = SelfArmor_Armor2_Text3BK
	g_UA_StarBK2[3] = SelfArmor_Armor3_Text3BK
	
	g_UA_Star[1] = {}
	g_UA_Star[1][1] = SelfArmor_Armor1_Star1
	g_UA_Star[1][2] = SelfArmor_Armor1_Star2
	g_UA_Star[1][3] = SelfArmor_Armor1_Star3
	g_UA_Star[1][4] = SelfArmor_Armor1_Star4
	
	g_UA_Star[2] = {}
	g_UA_Star[2][1] = SelfArmor_Armor2_Star1
	g_UA_Star[2][2] = SelfArmor_Armor2_Star2
	g_UA_Star[2][3] = SelfArmor_Armor2_Star3
	g_UA_Star[2][4] = SelfArmor_Armor2_Star4
	
	g_UA_Star[3] = {}
	g_UA_Star[3][1] = SelfArmor_Armor3_Star1
	g_UA_Star[3][2] = SelfArmor_Armor3_Star2
	g_UA_Star[3][3] = SelfArmor_Armor3_Star3
	g_UA_Star[3][4] = SelfArmor_Armor3_Star4
end

--OnEvent
function SelfArmor_OnEvent(event)

	if event == "UPDATE_WILLGET_MISSION_TRACK" or event == "TOGGLE_UPDATE_INFANT" or event == "FINISH_MISSION" then
		local iLevel = Player:GetData("LEVEL")
		SelfArmor_Refresh_Page_Button(iLevel)
		return
	end

	if event == "UI_COMMAND" and tonumber(arg0) == 2022110701 then
		if this:IsVisible() then
			this:Hide()
			return
		end
		
		SelfArmor_CleanUp()
		SelfArmor_OnShow()		
		this:Show()
		SelfArmor_Update()
		local iLevel = Player:GetData("LEVEL")
		SelfArmor_Refresh_Page_Button(iLevel)
		return
	end
	
	if event == "HIDE_ON_SCENE_TRANSED" then
		this:Hide()
		return
	end

	if event == "UPDATE_MISSION_DATA" then
		local iLevel = Player:GetData("LEVEL")
		SelfArmor_Refresh_Page_Button(iLevel)
	end

	--xØ lý Thú Lan sñ ki®n --add by xindefeng
	if event == "UPDATE_PET_EXTRANUM" then
		if this:IsVisible() then
			SelfArmor_OnShow()
		end
	end

	--trò ch½i cØa s± nhö ðã xäy ra biªn hóa  or trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	if event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		SelfArmor_Frame_On_ResetPos()
		return
	end
	
	if event == "MARTIAL_UPDATE"  or event == "MARTIAL_HIDE_ZHAOHUI_TIP" then
		SelfArmor_RefreshWuYiTip()
		return
	end
	
	if event == "UPDATE_TOY_TIP" then
		SelfArmor_RefreshOtherInfoTip()
	end
	
	if event == "UI_COMMAND" and tonumber(arg0) == 2022110702 then
		local ua_exp = DataPool:GetXinPan("UAEXP");
		local strTemp = string.format("#cfff263thiên tinh ði¬m: #G%s", tostring(ua_exp))
		SelfArmor_EXP:SetText(strTemp)
	end
	
	if event == "UA_DATA_UPDATE" then
		SelfArmor_Update()
	end
	
end

function SelfArmor_OnShow()
	SelfArmor_Armor:SetCheck(1)
	local selfUnionPos = Variable:GetVariable("SelfUnionPos")
	if selfUnionPos ~= nil then
		SelfArmor_Frame:SetProperty("UnifiedPosition", selfUnionPos)
	end
end

function SelfArmor_Update()
	local strTemp = ""
	for i = 1, 3 do
		local bActived = DataPool:LuaFnGetUnderArmourData(i - 1, "ACTIVED")		
		if bActived == 0 then
			local strBKImage = DataPool:LuaFnGetUnderArmourInfo(i - 1, "LOCKBK")
			g_UA_Image[i]:SetProperty("Image", strBKImage)
			g_UA_Image[i]:SetToolTip(g_UA_Lock_Icon_Tip[i])

			g_UA_Level_Text[i]:SetText(g_UA_Lock_Level_TXT[i])
			g_UA_Level_Text[i]:SetToolTip(g_UA_Lock_Level_Tip[i])
			g_UA_Star_Text[i]:SetText("")
			
			g_UA_Star_Text[i]:SetText("")
			
			g_Jewel_Button[i]:SetToolTip(g_Jewel_Button_Lock_Tip[i])
			g_Jewel_Lock_Image[i]:Show()
			
			g_UA_StarBK1[i]:Hide()
			g_UA_StarBK2[i]:Hide()
			
			g_UA_Star[i][1]:Hide()
			g_UA_Star[i][2]:Hide()
			g_UA_Star[i][3]:Hide()
			g_UA_Star[i][4]:Hide()
		else
			local iLevel = DataPool:LuaFnGetUnderArmourData(i - 1, "LEVEL")
			local iRank = DataPool:LuaFnGetUnderArmourData(i - 1, "RANK")
			local iStar = DataPool:LuaFnGetUnderArmourData(i - 1, "STAR")
			local iJewel = DataPool:LuaFnGetUnderArmourData(i - 1, "JEWEL")
			
			local strBKImage = DataPool:LuaFnGetUnderArmourInfo(i - 1, "BKIMAGE", iRank)
			g_UA_Image[i]:SetProperty("Image", strBKImage)
			g_UA_Image[i]:SetToolTip("")

			if iRank == 5 then
				g_UA_Level_Text[i]:SetText("#{NJBZ_220816_395}")
			else
				strTemp = string.format("#cfff263%s ph¦m %s c¤p", tostring(g_UA_Rank_Name[iRank + 1]), tostring(iLevel))
				g_UA_Level_Text[i]:SetText(strTemp)
			end			
			g_UA_Level_Text[i]:SetToolTip("")

			strTemp = string.format("#cfff263%stinh", tostring(iStar))
			g_UA_Star_Text[i]:SetText(strTemp)

			if tonumber(iJewel) ~= nil and tonumber(iJewel) > 0 then
				local itemAction = DataPool:LuaFnGetUnderArmourJewel(i - 1)
				g_Jewel_Button[i]:SetActionItem(itemAction:GetID())
				g_Jewel_Button[i]:SetToolTip("")
			else
				g_Jewel_Button[i]:SetToolTip("#{NJBZ_220816_218}")
				g_Jewel_Button[i]:SetActionItem(-1)
			end
			g_Jewel_Lock_Image[i]:Hide()
			
			g_UA_StarBK1[i]:Show()
			g_UA_StarBK2[i]:Show()
			
			if iStar >= 0 and iStar <= 2 then
				g_UA_StarBK2[i]:SetProperty("Image", "set:SelfArmor1 image:SelfArmor_StarBK1")
			elseif iStar >= 3 and iStar <= 5 then
				g_UA_StarBK2[i]:SetProperty("Image", "set:SelfArmor1 image:SelfArmor_StarBK2")
			elseif iStar >= 6 and iStar <= 8 then
				g_UA_StarBK2[i]:SetProperty("Image", "set:SelfArmor1 image:SelfArmor_StarBK3")
			elseif iStar == 9 then
				g_UA_StarBK2[i]:SetProperty("Image", "set:SelfArmor1 image:SelfArmor_StarBK4")
			end
			
			g_UA_Star[i][1]:Hide()
			g_UA_Star[i][2]:Hide()
			g_UA_Star[i][3]:Hide()
			g_UA_Star[i][4]:Hide()
			if iStar >= 0 then
				g_UA_Star[i][1]:Show()
			end
			if iStar >= 3 then
				g_UA_Star[i][2]:Show()
			end
			if iStar >= 6 then
				g_UA_Star[i][3]:Show()
			end
			if iStar >= 9 then
				g_UA_Star[i][4]:Show()
			end
		end	
	end
	
	local ua_exp = DataPool:GetXinPan("UAEXP");
	strTemp = string.format("#cfff263thiên tinh ði¬m: #G%s", tostring(ua_exp))
	SelfArmor_EXP:SetText(strTemp)
end

function SelfArmor_CleanUp()

end

--trang b¸
function SelfArmor_SelfEquip_Page_Switch()	
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	OpenEquip(1)
	this:Hide()
end

--tß li®u
function SelfArmor_SelfData_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	SystemSetup:OpenPrivatePage("self")
	this:Hide()
end

--trân thú
function SelfArmor_Pet_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	TogglePetPage()
	this:Hide()
end

--ðÑa con
function SelfArmor_Infant_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		this:Hide()
	else
		PushDebugMessage("Chßa kích hoÕt ðÑa con")
	end
end

--võ h°n
function SelfArmor_Wuhun_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	ToggleWuhunPage();
	this:Hide()
end

--tu luy®n
function SelfArmor_Xiulian_Page_Switch()
    local iLevel = Player:GetData("LEVEL")
	if iLevel >= 70 then
		Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
		XiuLianPage();
		this:Hide()
	else
		SelfArmor_Xiulian:SetCheck(0)
		PushDebugMessage("#{XL_090707_62}")
	end
end

--bí t¸ch
function SelfArmor_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

--chân nguyên
function SelfArmor_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

--kinh mÕch
function SelfArmor_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

--Th¥n Mµc Vß½ng Ðïnh
function SelfArmor_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

--hi®p ¤n
function SelfArmor_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetData( "LEVEL" ) < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();
end

--ngû hành trong bäo kh¯ giám
function SelfArmor_OpenBaoJian()
	local nLevel =Player:GetData( "LEVEL" )
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();

end

--võ ý
function SelfArmor_OpenWuYi()
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();	
end

--th¥n khí
function SelfArmor_OpenShenQi()
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

--nµi giáp
function SelfArmor_Armor_Page_Switch()

end

--m£t khác
function SelfArmor_OtherInfo_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	OtherInfoPage()
end

--kÜ th×a
function SelfArmor_Ride_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfArmor_Frame:GetProperty("UnifiedPosition"), 1)
	OpenRidePage()
end

--tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
function SelfArmor_Frame_On_ResetPos()
	SelfArmor_Frame:SetProperty("UnifiedPosition", g_SelfArmor_Frame_UnifiedPosition)
end

function SelfArmor_Refresh_Page_Button(nLevel)

	--Th¥n Ðïnh
	if nLevel < 15 then
		SelfArmor_ShenDing:Disable()
		SelfArmor_ShenDing_tips:Show()
	else
		SelfArmor_ShenDing:Enable()
		SelfArmor_ShenDing_tips:Hide()
	end

	--ðÑa con
	if nLevel < 50 then
		SelfArmor_Infant:Disable()
		SelfArmor_Infant_tips:Show()
	else
		SelfArmor_Infant:Enable()
		SelfArmor_Infant_tips:Hide()
	end

	SelfArmor_Wuhun:Enable()
	SelfArmor_Wuhun_tips:Hide()

	--tu luy®n
	if nLevel < 70 then
		SelfArmor_Xiulian:Disable()
		SelfArmor_Xiulian_tips:Show()
	else
		SelfArmor_Xiulian:Enable()
		SelfArmor_Xiulian_tips:Hide()
	end

	--bí t¸ch
	if nLevel < 75 then
		SelfArmor_Miji:Disable()
		SelfArmor_Miji_tips:Show()
	else
		SelfArmor_Miji:Enable()
		SelfArmor_Miji_tips:Hide()
	end

	--chân nguyên
	if nLevel < 80 then
		SelfArmor_ZhenYuan:Disable()
		SelfArmor_ZhenYuan_tips:Show()
	else
		SelfArmor_ZhenYuan:Enable()
		SelfArmor_ZhenYuan_tips:Hide()
	end

	--hi®p ¤n
	if nLevel < 85 then
		SelfArmor_JueWei:Disable()
		SelfArmor_JueWei_tips:Show()
	else
		SelfArmor_JueWei:Enable()
		SelfArmor_JueWei_tips:Hide()
	end

	--kinh mÕch
	if nLevel < 90 then
		SelfArmor_JingMai:Disable()
		SelfArmor_JingMai_tips:Show()
	else
		SelfArmor_JingMai:Enable()
		SelfArmor_JingMai_tips:Hide()
	end

	if nLevel < 85 then
		SelfArmor_BaoJian:Disable()
		SelfArmor_BaoJian_tips:Show()
	else
		SelfArmor_BaoJian:Enable()
		SelfArmor_BaoJian_tips:Hide()
	end

	--võ ý
	if nLevel >= 85 then
		SelfArmor_WuYi:Enable()
		SelfArmor_WuYi_tips:Hide()
	else
		SelfArmor_WuYi:Disable()
		SelfArmor_WuYi_tips:Show()
	end

	SelfArmor_RefreshWuYiTip()

	--chín tinh th¥n khí DIYkÛ nång
	if (nLevel >= 85) then
		SelfArmor_ShenQi:Enable()
		SelfArmor_ShenQi_tips:Hide()
	else
		SelfArmor_ShenQi:Disable()
		SelfArmor_ShenQi_tips:Show()
	end

	SelfArmor_RefreshOtherInfoTip()
end

--näy sinh cái m¾i võ ý thßþng ði¬m ðö
function SelfArmor_RefreshWuYiTip()
--	local nMonsterNum, nReward = MaritialSys:GetLastDayMonster()
--	local nLastTip = MaritialSys:GetLastDayMonsterTip()
--	if MaritialSys:HasFinishWuYiMisson() == 1 and nMonsterNum > 0 and nLastTip == 1 then
--		SelfArmor_WuYi_Buttontips:Show()
--	else
--		SelfArmor_WuYi_Buttontips:Hide()
--	end
end

--näy sinh cái m¾i m£t khác thßþng ði¬m ðö
function SelfArmor_RefreshOtherInfoTip()
	local flag = 0
--	if Exterior:LuaFnIsHaveToyShowTip() == 1 then
--		flag = 1
--	end
	
	if flag == 1 then		
		SelfArmor_OtherInfo_ButtonTips:Show()
	else
		SelfArmor_OtherInfo_ButtonTips:Hide()
	end
end

function SelfArmor_GetPercentageString(num)	
	if tonumber(num) == nil then
		return ""
	end
	
	local intPart = math.floor(num / 100)
	local floatPart = math.floor(math.mod(num, 100) / 10)
			
	if floatPart == 0 then
		return tostring(intPart)
	else
		return tostring(intPart).."."..tostring(floatPart)
	end
end

function SelfArmor_Armor_MouseLeave(index)
	PushEvent("UI_COMMAND",2022110704, index)
end

function SelfArmor_Armor_MouseEnter(index)
	
	if g_UA_Image[index] == nil then
		return
	end
	
	local bActived = DataPool:LuaFnGetUnderArmourData(index - 1, "ACTIVED")
	if bActived == 0 then
		return
	end
	
	local fX, fY = g_UA_Image[index]:GetProperty("AbsoluteXPosition"),g_UA_Image[index]:GetProperty("AbsoluteYPosition")
	local SetWidth = g_UA_Image[index]:GetProperty("AbsoluteWidth")
	local SetHeight = g_UA_Image[index]:GetProperty("AbsoluteHeight")
	PushEvent("UI_COMMAND",2022110706, index, tonumber(fX), tonumber(fY), tonumber(SetWidth), tonumber(SetHeight))
end

function SelfArmor_Help2Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID(555005)
		Set_XSCRIPT_Function_Name("ShowUnderArmourIntro")
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
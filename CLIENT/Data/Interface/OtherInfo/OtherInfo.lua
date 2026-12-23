
--sß ðÑc tß½ng quan ToolTipnµi dung	--add by xindefeng
local g_ShiDeTbl = {
											[0] = {"Vô #r", "0#r", 0},
											[1] = {"Sß Phø S½ C¤p#r", "2#r", 30},
											[2] = {"Sß Phø Trung C¤p#r", "3#r", 35},
											[3] = {"Sß Phø Cao C¤p#r", "5#r", 50},
											[4] = {"Nh¤t ÐÕi Danh Sß#r", "8#r", 70}
										}

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_OtherInfo_Frame_UnifiedXPosition;
local g_OtherInfo_Frame_UnifiedYPosition;

function OtherInfo_PreLoad()

	-- Tá Khai m£t biên
	this:RegisterEvent("OPEN_OTHER_INFO",true);

	--r¶i ði trß¶ng cänh, tñ ðµng ðóng cØa
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("UPDATE_DOUBLE_EXP",true);

	-- nhi®m vø s¯ li®u phát sinh biªn hóa
	this:RegisterEvent("UPDATE_MISSION_DATA",false);

	--ngß¶i ch½i sØ døng Thú Lan --add by xindefeng
	this:RegisterEvent("UPDATE_PET_EXTRANUM",false);

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK",false);		--??

	this:RegisterEvent("TOGGLE_UPDATE_INFANT",false); --????? ??????

	this:RegisterEvent("FINISH_MISSION",false);
	
	this:RegisterEvent("MARTIAL_UPDATE",false)
	
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)

	this:RegisterEvent("UPDATE_TOY_TIP", false)

	this:RegisterEvent("ZONGMEN_DIZILEVEL_UPDATE", false)
end

function OtherInfo_OnLoad()

	-- OTHERINFO_TAB_TEXT = {
		-- [0] =" trang b¸",
		--"tß li®u",
		--"trân thú",
		--"kÜ th×a",
		--"m£t khác",
		--"kinh mÕch",
	-- };

	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_OtherInfo_Frame_UnifiedXPosition	= OtherInfo_Frame : GetProperty("UnifiedXPosition");
	g_OtherInfo_Frame_UnifiedYPosition	= OtherInfo_Frame : GetProperty("UnifiedYPosition");

end

-- OnEvent
function OtherInfo_OnEvent(event)
OtherInfo_SetTabColor(4);
	if ( event == "UPDATE_WILLGET_MISSION_TRACK" )  or (event=="TOGGLE_UPDATE_INFANT")  or (event == "FINISH_MISSION") then
		local nLevel =Player:GetLevel()
		 OtherInfo_Refresh_Page_Button(nLevel)
	end
	if ( event == "OPEN_OTHER_INFO" ) then

		if(this:IsVisible()) then

			this:Hide();
			return;
		end

		-- ch¤p hành phøc vø khí k¸ch bän g¯c, thïnh c¥u ð±i m¾i ðä kiªp s¯ li®u
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("UpdataDacoityData");
			Set_XSCRIPT_ScriptID(311012);
			Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();

		OtherInfo_OnShow();
		this:Show();
		local nLevel =Player:GetLevel()
		 OtherInfo_Refresh_Page_Button(nLevel)
	end

	if ( event == "ZONGMEN_DIZILEVEL_UPDATE" ) then
		if arg0 == "con" then
			if (this:IsVisible()) then
				local zmcon = Player : GetData( "ZONGMENCON" )
				if tonumber(zmcon) <= 0 then
					zmcon = 0
				end
				--OtherInfo_19:SetText(tostring(zmcon))
			end
		end
	end

	if( event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide();
		return;
	end

	if( event == "UPDATE_DOUBLE_EXP") then
		local str = SystemSetup:GetDoubleExp( "count" )
		OtherInfo_6 : SetText(str.."gi¶")
		local str1 = SystemSetup:GetDoubleExp( "juqing" )
		OtherInfo_7 : SetText(str1 .. "")
		return;
	end

	if(event == "UPDATE_MISSION_DATA")  then
		OtherInfo_OnShow();
	end

	--xØ lý Thú Lan sñ ki®n --add by xindefeng
	if(event == "UPDATE_PET_EXTRANUM") then
		if(this:IsVisible()) then
			OtherInfo_OnShow()
		end
	end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		OtherInfo_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		OtherInfo_Frame_On_ResetPos()
	end
	
	if(event == "MARTIAL_UPDATE"  or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		OtherInfo_RefreshWuYiTip()
	end
	
	if event == "UPDATE_TOY_TIP" then
		OtherInfo_UpdateWanjuTip()
		OtherInfo_RefreshOtherInfoTip()
	end
	
end

function OtherInfo_OnShow()
	OtherInfo_OtherInfo : SetCheck(1);
	local str;
	local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	if(selfUnionPos ~= nil) then
		OtherInfo_Frame:SetProperty("UnifiedPosition", selfUnionPos);
	end

	str = Player : GetData("GOODBADVALUE");
	OtherInfo_1 : SetText(str)
	SetOtherInfo_1_Tooltip()	--???ToolTips	-- add by xindefeng

	str = Player : GetData("PKVALUE");
	OtherInfo_2 : SetText(str)

	local prenticeNum = Player : GetData("PRENTICCOUNT");
	local masterLvl = Player : GetData("MASTERLEVEL");
	local availRecruitNum = 0;
	if masterLvl == 1 then
		availRecruitNum = 2;
	elseif masterLvl == 2 then
		availRecruitNum = 3;
	elseif masterLvl == 3 then
		availRecruitNum = 5;
	elseif masterLvl == 4 then
		availRecruitNum = 8;
	end
	OtherInfo_9_Text:SetText("Ð° ð®: ");
	OtherInfo_9:SetText(prenticeNum.."/".."5");
--	str = Player : GetData("MORALPOINT");
--	OtherInfo_3 : SetText(str)

	str = Player : GetData("MENPAIPOINT");
	OtherInfo_4 : SetText(str)

	str = SystemSetup:GetDoubleExp( "count" )
	OtherInfo_6 : SetText(str.."gi¶")
	str = DataPool:GetPlayerMission_DataRound(247)
	OtherInfo_5 : SetText(str);

	local nCount = DataPool:GetPlayerMission_DataRound(150)
	OtherInfo_3:SetText(tostring(nCount))

	OtherInfo_8:SetText(tonumber(Player:GetData("PET_EXTRANUM")))	--??????--add by xindefeng

	OtherInfo_10 : SetText(Player : GetData("HONOR"));

	OtherInfo_11 : SetText(Player : GetData("RECOMMENDER"));
	--bi¬u hi®n ðã ðánh bÕi quái v§t s±
	local nKillMonsterCount = Player : GetData("KILLMONSTERCOUNT");
	local nNilIncomeMonsterCount = Player : GetData("NILINCOMEMONSTERCOUNT");
	if nKillMonsterCount > nNilIncomeMonsterCount then
		nKillMonsterCount = nNilIncomeMonsterCount;
	end
	OtherInfo_12 : SetText(nKillMonsterCount.."/"..nNilIncomeMonsterCount);
	-- ð±i thành luy kª sinh ðµng giá tr¸
	--bi¬u hi®n sinh ðµng giá tr¸
	local nActivePoint = Player : GetData("ACCACTIVEPOINT") 
	OtherInfo_13 : SetText(nActivePoint);

	--bi¬u hi®n hôn nhân s¯ li®u
	-- nh§n ðßþc ph¯i ngçu tin tÑc
	str = SystemSetup:GetPrivateInfo("self","Consort");
	OtherInfo_14:SetText(str);

	--nh§n ðßþc kªt hôn th¶i gian
	str = SystemSetup:GetPrivateInfo("self","Weddingtime");
	OtherInfo_15:SetText(str)

	--bi¬u hi®n Li tuyªn kinh nghi®m giá tr¸
	local LixianExp = Player : GetData("LIXIANEXP");
	OtherInfo_16:SetText( tostring(LixianExp) )
	OtherInfo_Wujing_16:SetText( tostring(LixianExp) )

	-- bi¬u hi®n chäy tr· v« chuyên thuµc kinh nghi®m
	local HuiLiuExp = Player : GetData( "HUILIUEXP" );
	OtherInfo_17:SetText( tostring( HuiLiuExp ) );
	OtherInfo_Wujing_17:SetText( tostring( HuiLiuExp ) );

	-- bi¬u hi®n b°i thß¶ng công lñc giá tr¸
	local HuiLiuGongLi = Player : GetData( "HUILIUGONGLI" );
	OtherInfo_18:SetText( tostring( HuiLiuGongLi ) );
	OtherInfo_Wujing_18:SetText( tostring( HuiLiuGongLi ) );

	local zmcon = Player : GetData( "ZONGMENCON" )
	if tonumber(zmcon) <= 0 then
		zmcon = 0
	end
	local nPlayerLevel = Player:GetData("LEVEL");
	if nPlayerLevel >= 120 then
		OtherInfo_16:Hide()
		OtherInfo_17:Hide()
		OtherInfo_18:Hide()
		OtherInfo_Wujing_16:Show()
		OtherInfo_Wujing_17:Show()
		OtherInfo_Wujing_18:Show()
		OtherInfo_Wujing_19:Show()
		local nExpCount = DataPool:GetPlayerMission_DataRound(362)
		if nExpCount >= 100000000 then
			OtherInfo_Wujing_19_Image:SetProperty("Image", "set:WuJingJYQ image:WuJingJYQ_Max");
		else
			OtherInfo_Wujing_19_Image:SetProperty("Image", "set:WuJingJYQ image:WuJingJYQ_Doing");
		end
		OtherInfo_Wujing_19_Image:SetToolTip("#{JYQQ_250801_74}")			
		OtherInfo_Wujing_19_info:SetText(tostring(DataPool:GetPlayerMission_DataRound(362)) );
		OtherInfo_Wujing_19_text:Show();
		OtherInfo_Wujing_19_info:Show();
	else
		OtherInfo_16:Show()
		OtherInfo_17:Show()
		OtherInfo_18:Show()
		OtherInfo_Wujing_16:Hide()
		OtherInfo_Wujing_17:Hide()
		OtherInfo_Wujing_18:Hide()
		OtherInfo_Wujing_19:Hide()

	end
	--OtherInfo_19:SetText(tostring(zmcon))
	
	--OtherInfo_UpdateWanjuTip()
end


function OtherInfo_SetTabColor(idx)
	-- if(idx == nil or idx < 0 or idx > 5) then
		-- return;
	-- end


	-- local i = 0;
	-- local selColor = "#Y";
	-- local noselColor = "";
	-- local tab = {
								-- [0] = OtherInfo_SelfEquip,
								-- OtherInfo_SelfData,
								-- OtherInfo_Pet,
								-- OtherInfo_Ride,
								-- OtherInfo_OtherInfo,
								-- OtherInfo_JingMai,
							-- };

	-- while i < 6 do
		-- if(i == idx) then
			-- tab[i]:SetText(selColor..OTHERINFO_TAB_TEXT[i]);
		-- else
			-- tab[i]:SetText(noselColor..OTHERINFO_TAB_TEXT[i]);
		-- end
		-- i = i + 1;
	-- end
end

function OtherInfo_SelfEquip_Page_Switch()
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);

	OpenEquip(1);
	this:Hide();
	OtherInfo_SelfEquip : SetCheck(0);
	OtherInfo_SelfData : SetCheck(0);
	OtherInfo_Pet : SetCheck(0)
	OtherInfo_Ride : SetCheck(0);
	OtherInfo_OtherInfo : SetCheck(1);
	OtherInfo_SetTabColor(4);
end

--Tá Khai chính mình tß li®u trang m£t
function OtherInfo_SelfData_Switch()
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("self");
	this:Hide();
end

function OtherInfo_Pet_Switch()
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);

	TogglePetPage();
	this:Hide();
	OtherInfo_SelfEquip : SetCheck(0);
	OtherInfo_SelfData : SetCheck(0);
	OtherInfo_Pet : SetCheck(0);
	OtherInfo_Ride : SetCheck(0);
	OtherInfo_OtherInfo : SetCheck(1);
	OtherInfo_SetTabColor(4);
end

--Th¥n Mµc Vß½ng Ðïnh
function OtherInfo_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

function OtherInfo_Ride_Page_Switch()
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);

	OpenRidePage();
	this:Hide();
	OtherInfo_SelfEquip : SetCheck(0);
	OtherInfo_SelfData : SetCheck(0);
	OtherInfo_Pet : SetCheck(0);
	OtherInfo_Ride : SetCheck(0);
	OtherInfo_OtherInfo : SetCheck(1);
	OtherInfo_SetTabColor(4);
end

function OtherInfo_Xiulian_Switch()
	local nLevel = Player:GetData("LEVEL")
	if(nLevel >= 70) then
		Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);
		XiuLianPage();
	else
	    OtherInfo_Xiulian : SetCheck(0)
	    PushDebugMessage("#{XL_090707_62}")
	end
end

function OtherInfo_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

function OnOtherInfo_OpenReputationClick()

	OpenWindow( "Reputation" );

end

-- lihe add phøc vø khí Biên Niên SØ
-- function OnOtherInfo_OpenServerChronicleClick()

-- 	OpenWindow( "ServerChronicle" );

-- end

-- Tá Khai quan h® m£t biên
function OtherInfo_OpenGuanXi_Click()
	OpenWindow( "Relation" );

end

--thiªt trí otherinfo_1 tooltip	--add by xindefeng
function SetOtherInfo_1_Tooltip()
	local MasterLevel = Player:GetData("MASTERLEVEL")	--??????
	if(MasterLevel < 0)then
		return
	end

	local ShanEValue = Player:GetData("GOODBADVALUE")						--?????
	local TuDiCount = Player:GetData("PRENTICCOUNT")						--??????
	local TuDiSupplyExp = Player:GetData("PRENTICSUPPLYEXP")		--????????????
	local ShanEExp = ShanEValue * (g_ShiDeTbl[MasterLevel][3])	--????????????????
	local TrueExp = ((TuDiSupplyExp < ShanEExp) and TuDiSupplyExp) or ShanEExp	--???????

	local str = "#{STGZ_150514_409}"

	OtherInfo_1:SetToolTip(str)
end

--bi¬u hi®n võ h°n UI
function OtherInfo_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function OtherInfo_Frame_On_ResetPos()

	OtherInfo_Frame : SetProperty("UnifiedXPosition", g_OtherInfo_Frame_UnifiedXPosition);
	OtherInfo_Frame : SetProperty("UnifiedYPosition", g_OtherInfo_Frame_UnifiedYPosition);

end

function OtherInfo_AchievementClick()
	Achievement:OpenAchvWindow("PlayerFrame", -1)
end

function OtherInfo_TujianClick()
	PushEvent("OPEN_TJHANDBOOK", 0, 0, 0)
end

function OtherInfo_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end


function OtherInfo_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

function OtherInfo_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);
	if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		this:Hide()
	else
		PushDebugMessage("Chßa kích hoÕt ðÑa con")
	end
end

function OtherInfo_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetLevel() < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();
end

function OtherInfo_OpenBaoJian()

	local nLevel =Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();

end

function OtherInfo_Refresh_Page_Button( nLevel)

	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		OtherInfo_ShenDing:Disable()
		OtherInfo_ShenDing_tips:Show()
	--	OtherInfo_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		OtherInfo_ShenDing:Enable()
		OtherInfo_ShenDing_tips:Hide()
	end
	--ðÑa con
	if ( nLevel < 50 ) then
		OtherInfo_Infant:Disable()
		OtherInfo_Infant_tips:Show()
	--	OtherInfo_Infant:SetToolTip("#{RWYQ_150707_01}")
	else
		OtherInfo_Infant:Enable()
		OtherInfo_Infant_tips:Hide()
	end
	--võ h°n
--	if ( nLevel < 65 ) then
--		OtherInfo_Wuhun:Disable()
--		OtherInfo_Wuhun_tips:Show()
	--	OtherInfo_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		OtherInfo_Wuhun:Enable()
		OtherInfo_Wuhun_tips:Hide()
--	end
	--tu luy®n
	if ( nLevel < 70 ) then
		OtherInfo_Xiulian:Disable()
		OtherInfo_Xiulian_tips:Show()
	--	OtherInfo_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		OtherInfo_Xiulian:Enable()
		OtherInfo_Xiulian_tips:Hide()
	end
	--bí t¸ch
	if ( nLevel < 75 ) then
		OtherInfo_Miji:Disable()
		OtherInfo_Miji_tips:Show()
	--	OtherInfo_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		OtherInfo_Miji:Enable()
		OtherInfo_Miji_tips:Hide()
	end
	--chân nguyên
	if ( nLevel < 80 ) then
		OtherInfo_ZhenYuan:Disable()
		OtherInfo_ZhenYuan_tips:Show()
	--	OtherInfo_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		OtherInfo_ZhenYuan:Enable()
		OtherInfo_ZhenYuan_tips:Hide()
	end
	--hi®p ¤n
	if ( nLevel < 85 ) then
		OtherInfo_JueWei:Disable()
		OtherInfo_JueWei_tips:Show()
	--	OtherInfo_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		OtherInfo_JueWei:Enable()
		OtherInfo_JueWei_tips:Hide()
	end
	--kinh mÕch
	if ( nLevel < 90 ) then
		OtherInfo_JingMai:Disable()
		OtherInfo_JingMai_tips:Show()
	--	OtherInfo_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		OtherInfo_JingMai:Enable()
		OtherInfo_JingMai_tips:Hide()
	end

	if ( nLevel < 85 ) then
		OtherInfo_BaoJian:Disable()
		OtherInfo_BaoJian_tips:Show()
	else
		OtherInfo_BaoJian:Enable()
		OtherInfo_BaoJian_tips:Hide()
	end
	
	--võ ý
	if ( nLevel > 85 ) then
		OtherInfo_WuYi:Enable()
		OtherInfo_WuYi_tips:Hide()
	else
		OtherInfo_WuYi:Disable()
		OtherInfo_WuYi_tips:Show()
	end
	OtherInfo_RefreshWuYiTip()
	--chín tinh th¥n khí DIYkÛ nång
	if ( nLevel > 85 ) then
		OtherInfo_ShenQi:Enable()
		OtherInfo_ShenQi_tips:Hide()
	else
		OtherInfo_ShenQi:Disable()
		OtherInfo_ShenQi_tips:Show()
	end
	OtherInfo_RefreshOtherInfoTip()
	
	if ( nLevel > 85 ) then
		OtherInfo_Armor:Enable()
		OtherInfo_Armor_tips:Hide()
	else
		OtherInfo_Armor:Disable()
		OtherInfo_Armor_tips:Show()
	end
end

function OtherInfo_OpenWuYi()
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();	
end

-- chín tinh th¥n khí DIYkÛ nång
function OtherInfo_OpenShenQi()
	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

function OtherInfo_RefreshWuYiTip()
	OtherInfo_WuYi_Buttontips:Hide()
end
function OtherInfo_OnOpenGruidClick()
	Guild:ToggleGuildDetailInfo();
end
function OtherInfo_WanjuClick()
	Exterior:LuaFnOpenToyCollection()
end

function OtherInfo_UpdateWanjuTip()
	OtherInfo_Wanju_Tips:Hide()	
	if Exterior:LuaFnIsHaveToyShowTip() == 1 then
		OtherInfo_Wanju_Tips:Show()
	end
end

function OtherInfo_RefreshOtherInfoTip()
	OtherInfo_OtherInfo_ButtonTips:Hide()
end

--nµi giáp
function OtherInfo_Armor_Page_Switch()

	Variable:SetVariable("SelfUnionPos", OtherInfo_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end
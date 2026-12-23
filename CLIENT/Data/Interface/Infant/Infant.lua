--Infant.lua
---cñc hÕn Q546528533
---không chú ý xem phía chính phü ð¸nh nghîa k¸ch bän g¯c nµi dung, tu chïnh r¤t nhi«u ð° v§t này n÷. . Ngäi
--*********************
--búp bê chü m£t biên
--*********************
local g_CameraHeight = 1;     --?????
local g_CameraDistance = 2;   --?????
local g_CameraPitch = 3;      --?????

local g_CurSelInfantIndex = 0;
local g_MaxInfantCount = 0;
local g_ButtonCDTime = 5; --??????
local g_ButtonLastTime = 0;
local InfantCount = 0
local InfantMod = 0
local g_CurCheckBox = 0   --???? 0????????? 1?????
--các thuµc tính hß¾ng dçn tra cÑu
local 	HeroPoisonAttack = 0
local	HeroXuanAttack = 1
local	HeroFireAttack = 2
local	HeroIceAttack = 3
local	HeroCon = 4
local	HeroDex = 5
local	HeroMiss = 6
local	HeroCritical = 7
local	HeroHit = 8
local InfantGetInfantSex = 1
local GetIsFighting = 0
-- tlbb_src child-summon: GetIsFighting = 1 while the child is out (the server says so, UI_COMMAND 890197 with ints 20261027, out or 20261028, out, look, heroChosen), else 0
-- tlbb_src child-look v2: g_InfantHeroModel = the hero model (3800..3803) the server says the child shows, 0 = the stage model of GetInfantID; g_InfantHeroChosen = 1 the hero costume radio is pressed
local g_InfantHeroModel = 0
local g_InfantHeroChosen = 0
-- 05/12/2026 thoi trang con: g_InfantDressItem = the outfit item the child wears (5th int of the server push 890197 v2, 0 none);
-- outfit looks (CharModelEx 10147..10192, Data/InfantDressP372.axp) arrive as the look like the hero models
local g_InfantDressItem = 0
local g_DressModelMin = 10147
local g_DressModelMax = 10578
local g_ui_open_flag = 0
local InfantGetStage = 0
local g_default_bk_image = ""
local g_Infant_modelID = -1
						  
local g_SexName = {"#{XY_0110_62}", "#{XY_0110_63}"}; --? ?
local g_StageName = {
	"#{ZNJCS_130825_112}",
	"#{ZNJCS_130825_113}",
	"#{ZNJCS_130825_114}",
	"#{ZNJCS_130825_115}"
};

local g_LevelToolTip = {
	"#{ZNJCS_130825_121}",
	"#{ZNJCS_130825_122}",
	"#{ZNJCS_130825_123}",
	"#{ZNJCS_130825_124}"
};

local g_TreatBadStatusAction_btn = {
	"#{ZNJCS_130825_36}",
	"#{ZNJCS_130825_38}",
	"#{ZNJCS_130825_40}",
	"#{ZNJCS_130825_42}"
}
local g_TreatBadStatusAction_tips = {
	"#{ZNJCS_130825_37}",
	"#{ZNJCS_130825_39}",
	"#{ZNJCS_130825_41}",
	"#{ZNJCS_130825_43}"
}
local g_TreatBadStatusAction_playtext = {
	"#{ZNJCS_130825_45}",
	"#{ZNJCS_130825_46}",
	"#{ZNJCS_130825_47}",
	"#{ZNJCS_130825_48}"
}

local g_HealthTypeToolTip = {
	"#{ZNJCS_130825_32}",
	"#{ZNJCS_130825_33}",
	"#{ZNJCS_130825_34}",
	"#{ZNJCS_130825_35}",
}


local g_HealthTypeImage = {
	"set:UIIcons image:UI_InfantSP_Ill",
	"set:UIIcons image:UI_InfantSP_Dirty",
	"set:UIIcons image:UI_InfantSP_Hungry",
	"set:UIIcons image:UI_InfantSP_Thirsty",
}
local Infant_Skill_Icon = {};
local Infant_Skill_Name_Text = {};
local Infant_Skill_Value_Text = {};


-----------------------------
--ca bài trang b¸ cái nút
local g_Card_ShenBing ;
local g_Card_JinZhuang;
local g_Card_LiangJu;
local g_Card_MingShi;
local g_Card_WuJue;
local g_Card_QingGong;
local g_Card_Dress;
-----------------------------

local g_Infant_HeroName =
{
	[1] = "Ki«u Phong",
	[2] = "Ðoàn Dñ",
	[3] = "Hß Trúc",
	[4] = "Vß½ng Ngæ Yên",
}

local g_Infant_HeroImage = {}
local g_Infant_HeroFlash = {}
function Infant_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("TOGGLE_OPENT_INFANT");
	this:RegisterEvent("TOGGLE_UPDATE_INFANT");
	this:RegisterEvent("INFANT_BANTERED");
	this:RegisterEvent("INFANT_CURE_BADSTATURS");
	this:RegisterEvent("UPDATE_INFANT_CARD")
	this:RegisterEvent("UPDATE_FAKE_OBJECT")
	--r¶i ði trß¶ng cänh, tñ ðµng ðóng cØa
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK");		--??
	this:RegisterEvent("FINISH_MISSION");
	this:RegisterEvent("SHOW_INFANTSKILL_INFO");	--??????????
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)

end

function Infant_OnLoad()		
	Infant_Skill_Icon[1] = Infant_SkillImage1
	Infant_Skill_Icon[2] = Infant_SkillImage2
	Infant_Skill_Icon[3] = Infant_SkillImage3
	Infant_Skill_Icon[4] = Infant_SkillImage4

	g_default_bk_image = Infant_SkillImage1:GetProperty("Image")

	Infant_Skill_Name_Text[1] = Infant_SkillNum1_text1
	Infant_Skill_Name_Text[2] = Infant_SkillNum2_text1
	Infant_Skill_Name_Text[3] = Infant_SkillNum3_text1
	Infant_Skill_Name_Text[4] = Infant_SkillNum4_text1

	Infant_Skill_Value_Text[1] = Infant_SkillNum1_text2
	Infant_Skill_Value_Text[2] = Infant_SkillNum2_text2
	Infant_Skill_Value_Text[3] = Infant_SkillNum3_text2
	Infant_Skill_Value_Text[4] = Infant_SkillNum4_text2

	g_Infant_HeroImage[1] = Infant_Hero_QiaofengImage
	g_Infant_HeroImage[2] = Infant_Hero_DuanyuImage
	g_Infant_HeroImage[3] = Infant_Hero_XuzhuImage
	g_Infant_HeroImage[4] = Infant_Hero_WangyuyanImage

	g_Infant_HeroFlash[1] = Infant_Hero_QiaofengFlash
	g_Infant_HeroFlash[2] = Infant_Hero_DuanyuFlash
	g_Infant_HeroFlash[3] = Infant_Hero_XuzhuFlash
	g_Infant_HeroFlash[4] = Infant_Hero_WangyuyanFlash

	g_Card_ShenBing = Infant_HeroInfo_Equip1
	g_Card_JinZhuang = Infant_HeroInfo_Equip2
	g_Card_LiangJu = Infant_HeroInfo_Equip3
	g_Card_WuJue = Infant_HeroInfo_Equip4
	g_Card_QingGong = Infant_HeroInfo_Equip5
	g_Card_MingShi = Infant_HeroInfo_Equip6
	g_Card_Dress = Infant_DressItem
end

function Infant_Close()
	this:Hide()
end

function Infant_OnShow()
	Infant_infant:SetCheck(1)
	g_CurCheckBox = 0;
	this:Show()
	Infant_AskSummonState()
end

function Infant_OnEvent( event )
	if (event == "UI_COMMAND") and (tonumber(arg0) == 890197) and (Get_XParam_INT(0) == 20261205) then
		-- 05/12/2026: server gØi tên con (MissionDataEx 1012-1015)
		g_InfantName = Get_XParam_STR(0)
		if g_InfantName == nil then g_InfantName = "" end
		if DataPool:GetInfantSex() > 0 then
			Infant_NameEditBox:SetText(Infant_DisplayName())
		end
		return
	end
	if (event == "UI_COMMAND") and (tonumber(arg0) == 890197) and ((Get_XParam_INT(0) == 20261027) or (Get_XParam_INT(0) == 20261028)) then
		-- tlbb_src child-summon: the server says whether the child is out (Get_XParam_INT(1): 1 out, 0 not); tlbb_src child-look v2: and which model it shows
		Infant_OnChildState(Get_XParam_INT(0))
		return
	end
	if ( event == "UPDATE_WILLGET_MISSION_TRACK" ) or (event == "FINISH_MISSION") then
		local nLevel =Player:GetData( "LEVEL" )
		Infant_Refresh_Page_Button(nLevel)
	end
	if (event == "TOGGLE_LINGYU")  then
	
		if (this:IsVisible()) then
			this:Hide()
			return
		end
	end
	if (event=="UI_COMMAND") and (tonumber(arg0) == 890196) then
		if this:IsVisible() then
			return
		end
		local selfUnionPos = Variable:GetVariable("SelfUnionPos");
		if selfUnionPos ~= nil and selfUnionPos ~= "" then
			Infant_Frame:SetProperty("UnifiedPosition", selfUnionPos);
		end
		Infant_OnShow();
		Infant_OnUpdate(0);
		Infant_AskName()
		local nLevel =Player:GetData( "LEVEL" )
		Infant_Refresh_Page_Button(nLevel)
	 elseif (event=="UI_COMMAND") and (tonumber(arg0) == 890197) then--??????
		local selfUnionPos = Variable:GetVariable("SelfUnionPos");
		g_ui_open_flag = 0
		Infant_OnUpdate(Get_XParam_INT(0));
		-- tlbb_src child-look v2: the pack sends this ONE-int refresh (x229027_RestInfantOpenUI) after a card is put on or taken off and after a dress change: whether the hero model is shown may have changed, so the server is asked. The answer is the marker push handled at the top of this function, never this refresh again (no loop). (The base registers UPDATE_INFANT_CARD, but the 15p exe has no such event: it never fires.)
		Infant_AskSummonState()
		if(selfUnionPos ~= nil) then
			Infant_Frame:SetProperty("UnifiedPosition", selfUnionPos);
		end
		local nLevel =Player:GetData( "LEVEL" )
		Infant_Refresh_Page_Button(nLevel)		
	elseif event == "UPDATE_FAKE_OBJECT" and tostring(arg0) == "My_Infant" then
		if this:IsVisible() then
			Infant_OnUpdate(1)
		end
	elseif (event=="TOGGLE_UPDATE_INFANT") then
		Infant_OnUpdate(1);
		local nLevel =Player:GetData( "LEVEL" )
		Infant_Refresh_Page_Button(nLevel)
	elseif (event=="UPDATE_INFANT_CARD") then
		Infant_OnUpdate(0);
	elseif (event=="INFANT_BANTERED") then
		Infant_Bantered(tonumber(arg0), tonumber(arg1))
	elseif (event=="INFANT_CURE_BADSTATURS") then
		Infant_HealthyButton_Clicked(tonumber(arg1))
--~ 		Infant_Cure_BadStatus(tonumber(arg0), tonumber(arg1))
	elseif( event == "HIDE_ON_SCENE_TRANSED") then
		Infant_Close()
	elseif (event == "UI_COMMAND") and (tonumber(arg0) == 890878) then --	?????????
		Infant_UpdateHeroInfo()
		Infant_OnShow()
		Infant_SetCheckBox(1)
	elseif (event == "SHOW_INFANTSKILL_INFO") then
		Infant_OnShow()
		Infant_SetCheckBox(2)
	elseif(event == "MARTIAL_UPDATE" or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		Infant_RefreshWuYiTip()
	end
end
--indexVi 0, ðÕi bi¬u tä hæu hai sß¶n m£t biên ð«u tiªn hành näy sinh cái m¾i
--indexVi 1, ðÕi bi¬u ðß½ng phía bên phäi Vi anh hùng tin tÑc m£t biên khi, chï có bên trái m£t biên ð«u tiªn hành näy sinh cái m¾i
function Infant_OnUpdate(index)
	--hai ki khai phá trung có th¬ · ch² này bö thêm vào búp bê li®t bi¬u, sau ðó cam ch¸u lña ch÷n mµt cái
	Infant_UpdateCallUpButtion()
	Infant_UpdateDressInfo()
	--näy sinh cái m¾i lña ch÷n cái kia tin tÑc
	if g_CurCheckBox == 0 then
		Infant_DefaultWindow_FenYe1:SetCheck(1)
		Infant_DefaultWindow_FenYe2:SetCheck(0)
		Infant_UpdateSelInfantInfo()
	elseif g_CurCheckBox == 1 then
		Infant_DefaultWindow_FenYe1:SetCheck(0)
		Infant_DefaultWindow_FenYe2:SetCheck(1)
		if index ~= 1 then
			Infant_UpdateHeroInfo()
		end
	end

end
function Infant_UpdateCallUpButtion()
		if GetIsFighting == 1 then--/////??????
		--ðÑa nhö b¸ vây thú nh§n trÕng thái
			Infant_MainAttributeButton:SetText("#{ZNJCS_130825_146}");
			Infant_MainAttributeButton:SetToolTip("#{ZNJCS_130825_25}");
		else
		--ðÑa nhö b¸ vây thu h°i trÕng thái
			Infant_MainAttributeButton:SetText("#{ZNJCS_130825_145}");
			Infant_MainAttributeButton:SetToolTip("#{ZNJCS_130825_24}");
		end
end
--näy sinh cái m¾i trø cµt tin tÑc trang m£t
function Infant_UpdateSelInfantInfo()
	--che d¤u anh hùng tin tÑc trang m£t
	Infant_DefaultWindow1:Show()
	Infant_DefaultWindow2:Hide()
	InfantCount = DataPool:GetInfantSex()
	if InfantCount == 0 then
		return
	end
	if InfantCount > 0 then
		local szName = Infant_DisplayName()
		Infant_NameEditBox:SetText(szName.."")
		Infant_NameEditBox:Enable();
		Infant_ChangeNameButton:Enable();
		--tính
		local nSex = DataPool:GetInfantSex()
		if g_SexName[nSex] ~= nil then
			Infant_SexLace_Text:SetText(g_SexName[nSex]);
		end
		---h¡n cha
		Infant_FatherLace_Text:SetText(Player:GetName());
		---m© nó
		Infant_MotherLace_Text:SetText(SystemSetup:GetPrivateInfo("self","Consort"));
		---c¤p b§c
		Infant_LevelLace_Text:SetText(tostring( DataPool:GetInfantLevel()));
		---kinh nghi®m
		---ð¥y c¤p dß¾i tình hu¯ng bi¬u hi®n"ðã ð¥y c¤p"
		if DataPool:GetInfantLevel() >=119 then
			Infant_ExLace_Text:SetText("#{ZNJCS_130825_120}")
		else
			Infant_ExLace_Text:SetText(tostring(DataPool:GetInfantExp()).."/"..tostring( DataPool:GetInfantCurMaxExp()));
		end
		---thi
		Infant_SHILace_Text:SetText(tostring( DataPool:GetInfantAttr(0)).."/"..tostring( DataPool:GetInfantMaxAttr()));
		---thß
		Infant_SHULace_Text:SetText(tostring( DataPool:GetInfantAttr(1) ).."/"..tostring( DataPool:GetInfantMaxAttr() ));
		---l­
		Infant_LILace_Text:SetText(tostring(  DataPool:GetInfantAttr(2) ).."/"..tostring( DataPool:GetInfantMaxAttr() ));
		---LÕc
		Infant_YUELace_Text:SetText(tostring( DataPool:GetInfantAttr(3) ).."/"..tostring( DataPool:GetInfantMaxAttr() ));
		---b¡n
		Infant_SHELace_Text:SetText(tostring( DataPool:GetInfantAttr(4) ).."/"..tostring( DataPool:GetInfantMaxAttr() ));

		--giai ðoÕn
		local nStage = DataPool:GetStage()
		if nStage > 1 then
			Infant_SkillNum1_text:Hide();
		end
		--c¤p b§c tooltip
		Infant_LevelLace_Text:SetToolTip(g_LevelToolTip[nStage+1])
		Infant_LevelText:SetToolTip(g_LevelToolTip[nStage+1])
		
		
		--kÛ nång
		local nSkillCount = 4
		for i = 1, nSkillCount do
		    local nSkillID, nSkillLevel, nSkillEffect, nSkillUpRate, szSkillName, szIcon, szTipsInfo = DataPool:GetInfantSkillInfo(i)
			if nSkillID == -1 then
				Infant_Skill_Icon[i]:SetToolTip("#{ZNJCS_130825_61}");
				Infant_Skill_Icon[i]:SetProperty("Image", g_default_bk_image)
				Infant_Skill_Name_Text[i]:SetText("")
				Infant_Skill_Value_Text[i]:SetText("")
				Infant_Skill_Name_Text[i]:SetToolTip("")
				Infant_Skill_Value_Text[i]:SetToolTip("")
			else
				if szIcon ~= nil then
					Infant_Skill_Icon[i]:SetToolTip("");
					Infant_Skill_Icon[i]:SetProperty("Image", szIcon)
					Infant_Skill_Name_Text[i]:SetText(szSkillName.."("..nSkillLevel.."#{WH_090729_12}"..")")
					Infant_Skill_Value_Text[i]:SetText("+"..nSkillEffect)
					Infant_Skill_Name_Text[i]:SetToolTip("#{ZNJCS_130825_127}")
					Infant_Skill_Value_Text[i]:SetToolTip("#{ZNJCS_130825_128}")
				end
			end
		end		
		
		--t±ng hþp lÕi rèn luy®n hàng ngày
		local mainAttribute = DataPool:GetMainAttribute()
		Infant_MainAttributetext1_Text2:SetText(""..mainAttribute)
		--kÛ nång thêm thành
		local maxMainAttribute = 89*5
		local skillValue;
		if maxMainAttribute == 0 then
			skillValue = 0
		else
			skillValue = 100 + math.floor(mainAttribute/maxMainAttribute*100)
		end
		if skillValue > 200 then
			skillValue = 200
		end
		
		Infant_MainAttributeText2_Text2:SetText(""..skillValue.."%")
		Infant_UpdateModelInfo()
		--local ActionDress = DataPool:CreateActionItemForShow(DataPool:EnumActionEx(6),1)
		--g_Card_Dress:SetActionItem(ActionDress:GetID())
    else--??????????
		Infant_NameEditBox:SetText("")
		Infant_NameEditBox:Disable();
		Infant_ChangeNameButton:Disable();
		--tính
		Infant_SexLace_Text:SetText("");
		---h¡n cha
		Infant_FatherLace_Text:SetText("");
		---m© nó
		Infant_MotherLace_Text:SetText("");
		--c¤p b§c
		Infant_LevelLace_Text:SetText("");
		--kinh nghi®m
		Infant_ExLace_Text:SetText("0/0");
		-- ---h¡n cha  làm
		-- Infant_SecondFatherLace_Text:SetText("");
		-- ---m© nó  làm
		-- Infant_SencondMotherLace_Text:SetText("");
		--thi
		Infant_SHILace_Text:SetText("");
		--thß
		Infant_SHULace_Text:SetText("");
		--l­
		Infant_LILace_Text:SetText("");
		--LÕc
		Infant_YUELace_Text:SetText("");
		--b¡n
		Infant_SHELace_Text:SetText("");

		-- Infant_HealthyType: SetProperty("Image", "set: UIIcons image: PetFood_Type")

		--kÛ nång
		local nSkillCount = 4
		for i = 1, nSkillCount do
			Infant_Skill_Icon[i]:SetToolTip("#{ZNJCS_130825_61}");
			Infant_Skill_Icon[i]:SetProperty("Image", g_default_bk_image)
			Infant_Skill_Name_Text[i]:SetText("")
			Infant_Skill_Value_Text[i]:SetText("")
		end
		--t±ng hþp lÕi rèn luy®n hàng ngày
		Infant_MainAttributetext1_Text2:SetText("")
		Infant_MainAttributeText2_Text2:SetText("")
      end		
end
function Infant_UpdateModelInfo()----///????????
		--giai ðoÕn
		local nStage = DataPool:GetStage()
		if g_StageName[nStage + 1] ~= nil then
			Infant_Proficient_Text:SetText(g_StageName[nStage + 1]);
		end
		--khöe mÕnh giá tr¸
--~ 		local health = Infant:GetHealthValue(g_CurSelInfantIndex)
--~ 		Infant_HealthyNum:SetText(Infant:GetHealthValue(g_CurSelInfantIndex));
		--ð£c thù lçn nhau
		local badStatus = 0--Infant:GetStatus(g_CurSelInfantIndex)
		if badStatus == 0 then
--~ 			Infant_HealthyButton:Hide();
--~ 			Infant_HealthyType:Hide();
		else
			Infant_HealthyButton:Show();
			if g_TreatBadStatusAction_btn[badStatus] ~= nil then
--~ 				Infant_HealthyButton:SetText(g_TreatBadStatusAction_btn[badStatus]);
			end
			if g_TreatBadStatusAction_tips[badStatus] ~= nil then
--~ 				Infant_HealthyButton:SetToolTip(g_TreatBadStatusAction_tips[badStatus]);
			end
--~ 			Infant_HealthyType:Show();
			if g_HealthTypeToolTip[badStatus] ~= nil then
--~ 				Infant_HealthyType:SetToolTip(g_HealthTypeToolTip[badStatus]);
			end
			if g_HealthTypeImage[badStatus] ~= nil then
--~ 				Infant_HealthyType:SetProperty("Image", g_HealthTypeImage[badStatus]);
			end
		end
        --tính
		local nSex = DataPool:GetInfantSex()
		-- 12/12/2026: cua so Con cai dang an (vd. dang mo tu do con) thi KHONG dung mo hinh WH_WG: hai cua so cung gan WH_WG
		-- lam Game.exe vang (0xc0000409) khi Luu thoi trang con (server gui 890197 RestInfantOpenUI). Lan mo sau ve lai.
		if not Infant_Frame:IsVisible() then
			g_Infant_modelID = -1
			return
		end
		g_Infant_modelID = GetInfantID()
		HH_FreeWHWG()
		DataPool:LuaFnUpdateWHWGModel(g_Infant_modelID)
		Infant_FakeObject:SetFakeObject("WH_WG")
		
		

		FakeObj_SetCamera( "WH_WG", g_CameraHeight,0.5);
		FakeObj_SetCamera( "WH_WG", g_CameraDistance,3);
		if nStage == 3 then
			FakeObj_SetCamera( "WH_WG", g_CameraHeight,0.7);
			FakeObj_SetCamera( "WH_WG", g_CameraDistance,4);
		end
		-- tlbb_src child-look v2: a hero model (3800..3803) is an adult mesh: the camera of the 15p full-body player (NewExterior_PlayerFrame: height 0.91, distance 7.1)
		if g_InfantHeroModel >= 3800 and g_InfantHeroModel <= 3803 then
			FakeObj_SetCamera( "WH_WG", g_CameraHeight,0.9);
			FakeObj_SetCamera( "WH_WG", g_CameraDistance,7);
		elseif g_InfantHeroModel >= g_DressModelMin and g_InfantHeroModel <= g_DressModelMax then
			-- 05/12/2026: child-stage outfit model: the camera of NewExterior_InfantDressBox (height 0.6, distance 4)
			FakeObj_SetCamera( "WH_WG", g_CameraHeight,0.6);
			FakeObj_SetCamera( "WH_WG", g_CameraDistance,4);
		end
		-- FakeObj_RestoreCamera( "WH_WG" )

		-- if nStage == 3 and g_ui_open_flag == 1 then
			-- Infant_RelaxAction()
		-- end
end
function GetInfantID(agawgh)
	-- tlbb_src child-look v2: the hero model the server says the child shows (chosen hero costume + six perfect cards), else the stage rule below (unchanged)
	if g_InfantHeroModel > 0 then
		return g_InfantHeroModel
	end
	local infantsex = DataPool:GetInfantSex()
	local Infant_lev = DataPool:GetInfantLevel()
	local infanmodelid = -1
	if infantsex == 1 then
		if Infant_lev < 31 then
			infanmodelid = 3713
		elseif Infant_lev >= 31 and Infant_lev < 61 then
			infanmodelid = 3715
		elseif Infant_lev >= 61 and Infant_lev < 91 then
			infanmodelid = 3717
		elseif Infant_lev >= 91 then
			infanmodelid = 3717
		end
	else
		if Infant_lev < 31 then
			infanmodelid = 3714
		elseif Infant_lev >= 31 and Infant_lev < 61 then
			infanmodelid = 3716
		elseif Infant_lev >= 61 and Infant_lev < 91 then
			infanmodelid = 3718
		elseif Infant_lev >= 91 then
			infanmodelid = 3718
		end
	end


	return infanmodelid
end
function Infant_UpdateDressInfo()--//////?????????

	--local IsDisplay = Infant:GetShowHeroCheck()
	--Infant_Hero_Facade_Clicked(IsDisplay)

	--local InfantCount = Infant:GetInfantCount();
	--local heroType = Infant:GetHeroType(g_CurSelInfantIndex)
	--if InfantCount <= 0 or g_CurSelInfantIndex < 0 or g_CurSelInfantIndex >= g_MaxInfantCount then
	--	return
	--else
	--	g_Card_Dress:SetActionItem(-1)
	--	local ActionDress = EnumAction(6, "infantcard" )
	--	g_Card_Dress:SetActionItem(ActionDress:GetID())
	--	--Infant:SetInfantNewModel(0)
	--	PushEvent("UI_COMMAND", 201411211)
	--end
end

--näy sinh cái m¾i anh hùng tin tÑc trang m£t
function Infant_UpdateHeroInfo()
	--che d¤u trø cµt tin tÑc trang m£t
	Infant_DefaultWindow1:Hide()
	Infant_DefaultWindow2:Show()
	-- tlbb_src child-look v2: the label text YXPY_20131118_51 ("Chi huong anh hung:%s0") has a %s0 slot nobody filled (it showed raw). The hero name is in its own window next to it (Infant_Hero_Name_Text), so the slot gets a blank: an empty argument would put a 0 length byte into the Format token
	Infant_Hero_Name:SetText(ScriptGlobal_Format("#{YXPY_20131118_51}", " "))

	InfantCount = DataPool:GetInfantSex()
	local heroType = DataPool:GetHeroType()
	if InfantCount == nil or heroType == nil then
		return
	end
	if InfantCount <= 0 or heroType <= 0  then
		Infant_Hero_Name_Text:SetText("")
		-- Infant_Hero_Level_Text:SetText("")
		-- Infant_Hero_Score_Text:SetText("")
		--ca bài trang b¸ v¸
		g_Card_ShenBing:SetActionItem(-1)
		g_Card_JinZhuang:SetActionItem(-1)
		g_Card_LiangJu:SetActionItem(-1)
		g_Card_MingShi:SetActionItem(-1)
		g_Card_WuJue:SetActionItem(-1)
		g_Card_QingGong:SetActionItem(-1)
		Infant_ShowDressItem()
		--trø cµt thuµc tính thêm thành
		Infant_HeroInfo_Tili_Vigor1:SetText("+0")
		Infant_HeroInfo_Tili_Vigor2:SetText("+0")

		Infant_HeroInfo_Mingzhong_Vigor1:SetText("+0")
		Infant_HeroInfo_Mingzhong_Vigor2:SetText("+0")

		Infant_HeroInfo_Shenfa_Vigor1:SetText("+0")
		Infant_HeroInfo_Shenfa_Vigor2:SetText("+0")

		Infant_HeroInfo_Shanbi_Vigor1:SetText("+0")
		Infant_HeroInfo_Shanbi_Vigor2:SetText("+0")

		Infant_HeroInfo_Huixin_Vigor1:SetText("+0")
		Infant_HeroInfo_Huixin_Vigor2:SetText("+0")

		--thuµc tính công kích thêm thành
		Infant_HeroInfo_Bing_Vigor1:SetText("+0")
		Infant_HeroInfo_Bing_Vigor2:SetText("+0")

		Infant_HeroInfo_Huo_Vigor1:SetText("+0")
		Infant_HeroInfo_Huo_Vigor2:SetText("+0")

		Infant_HeroInfo_Xuan_Vigor1:SetText("+0")
		Infant_HeroInfo_Xuan_Vigor2:SetText("+0")

		Infant_HeroInfo_Du_Vigor1:SetText("+0")
		Infant_HeroInfo_Du_Vigor2:SetText("+0")
	else
		if heroType	> 0 and heroType < 5 then
			Infant_Hero_Name_Text:SetText(g_Infant_HeroName[heroType])
		end
		--ca bài trang b¸ v¸
		g_Card_ShenBing:SetActionItem(-1)
		g_Card_JinZhuang:SetActionItem(-1)
		g_Card_LiangJu:SetActionItem(-1)
		g_Card_MingShi:SetActionItem(-1)
		g_Card_WuJue:SetActionItem(-1)
		g_Card_QingGong:SetActionItem(-1)
		Infant_ShowDressItem()

		

		-- 05/12/2026: outfit slot -> Infant_ShowDressItem (was EnumAction(6, "infantcard"))
		
		
		local ActionShenBing = DataPool:EnumActionEx(0,"infantcard")
		
		local ActionJinZhuang = DataPool:EnumActionEx(1,"infantcard")
		
		local ActionQingGong = DataPool:EnumActionEx(2,"infantcard")
		
		local ActionMingShi = DataPool:EnumActionEx(3,"infantcard")
		
		local ActionWuJue = DataPool:EnumActionEx(4,"infantcard")
		
		local ActionLiangJu = DataPool:EnumActionEx(5,"infantcard")
		
		
		-- local ZB7 = DataPool:EnumActionEx(6)
		-- if  ZB7 ~= 0 then
		   -- ActionDress= GemMelting:UpdateProductAction(tonumber(ZB7))
		-- end

		g_Card_ShenBing:SetActionItem(ActionShenBing:GetID())
		g_Card_JinZhuang:SetActionItem(ActionJinZhuang:GetID())
		g_Card_LiangJu:SetActionItem(ActionLiangJu:GetID())
		g_Card_MingShi:SetActionItem(ActionMingShi:GetID())
		g_Card_WuJue:SetActionItem(ActionWuJue:GetID())
		g_Card_QingGong:SetActionItem(ActionQingGong:GetID())
		Infant_ShowDressItem()
		
		--th¬ lñc
		local nCon_1 = DataPool:GetHeroValueFix(HeroPoisonAttack,HeroXuanAttack)
		local nCon_2 = DataPool:GetInfantCardValueFix(HeroPoisonAttack)
		if nCon_1 ~= nil and nCon_2 ~= nil then
			Infant_HeroInfo_Tili_Vigor1:SetText("Th¬ lñc: +"..(nCon_1+nCon_2))
			Infant_HeroInfo_Tili_Vigor2:SetText("#H(+"..nCon_2..")")
		end
		--M®nh Trung
		local nHit_1 = DataPool:GetHeroValueFix(HeroXuanAttack,HeroFireAttack)
		local nHit_2 = DataPool:GetInfantCardValueFix(HeroXuanAttack)
		if nHit_1 ~= nil and nHit_2 ~= nil then
			Infant_HeroInfo_Mingzhong_Vigor1:SetText("Chính xác: +"..(nHit_1+nHit_2))
			Infant_HeroInfo_Mingzhong_Vigor2:SetText("#H(+".. nHit_2 ..")")
		end
		--hi¬u ý
		local nCritical_1 = DataPool:GetHeroValueFix(HeroFireAttack,HeroIceAttack)
		local nCritical_2 = DataPool:GetInfantCardValueFix(HeroFireAttack)
		if nCritical_1 ~= nil and nCritical_2 ~= nil then
			Infant_HeroInfo_Huixin_Vigor1:SetText("Chí mÕng: +"..(nCritical_1+nCritical_2))
			Infant_HeroInfo_Huixin_Vigor2:SetText("#H(+"..nCritical_2..")")
		end
		--Thi¬m T¸
		local nMiss_1 = DataPool:GetHeroValueFix(HeroIceAttack,HeroDex)
		local nMiss_2 = DataPool:GetInfantCardValueFix(HeroIceAttack)
		if nMiss_1 ~= nil and nMiss_2 ~= nil then
			Infant_HeroInfo_Shenfa_Vigor1:SetText("Thân pháp: +"..(nMiss_1+nMiss_2))
			Infant_HeroInfo_Shenfa_Vigor2:SetText("#H(+"..nMiss_2..")")
		end
		
		--thân pháp
		local nDex_1 = DataPool:GetHeroValueFix(HeroCon,HeroCon)
		local nDex_2 = DataPool:GetInfantCardValueFix(HeroCon)
		if nHit_1 ~= nil and nHit_2 ~= nil then
			Infant_HeroInfo_Shanbi_Vigor1:SetText("Né tránh: +"..(nDex_1+nDex_2))
			Infant_HeroInfo_Shanbi_Vigor2:SetText("#H(+"..nDex_2..")")
		end
		--Bång Công
		local nIceAttack_1 = DataPool:GetHeroValueFix(HeroDex,HeroPoisonAttack)
		local nIceAttack_2 = DataPool:GetInfantCardValueFix(HeroDex)
		if nIceAttack_1 ~= nil and nIceAttack_2 ~= nil then
			Infant_HeroInfo_Bing_Vigor1:SetText("Bång công: +"..(nIceAttack_1+nIceAttack_2))
			Infant_HeroInfo_Bing_Vigor2:SetText("#H(+"..nIceAttack_2..")")
		end
		--Hoä Công
		local nFireAttack_1 = DataPool:GetHeroValueFix(HeroMiss,HeroPoisonAttack)
		local nFireAttack_2 = DataPool:GetInfantCardValueFix(HeroMiss)
		if nFireAttack_1 ~= nil and nFireAttack_2 ~= nil then
			Infant_HeroInfo_Huo_Vigor1:SetText("Höa công: +"..(nFireAttack_1+nFireAttack_2))
			Infant_HeroInfo_Huo_Vigor2:SetText("#H(+"..nFireAttack_2..")")
		end
		--Huy«n Công
		local nXuanAttack_1 = DataPool:GetHeroValueFix(HeroCritical,HeroPoisonAttack)
		local nXuanAttack_2 = DataPool:GetInfantCardValueFix(HeroCritical)
		if nXuanAttack_1 ~= nil and nXuanAttack_2 ~= nil then
			Infant_HeroInfo_Xuan_Vigor1:SetText("Huy«n công: +"..(nXuanAttack_1+nXuanAttack_2))
			Infant_HeroInfo_Xuan_Vigor2:SetText("#H(+"..nXuanAttack_2..")")
		end
		--Ðµc Công
		local nPoisonAttack_1 = DataPool:GetHeroValueFix(HeroHit,HeroPoisonAttack)
		local nPoisonAttack_2 = DataPool:GetInfantCardValueFix(HeroHit)
		if nPoisonAttack_1 ~= nil and nPoisonAttack_2 ~= nil then
			Infant_HeroInfo_Du_Vigor1:SetText("Ðµc công: +"..(nPoisonAttack_1+nPoisonAttack_2))
			Infant_HeroInfo_Du_Vigor2:SetText("#H(+"..nPoisonAttack_2..")")
		end
        
		--anh hùng c¡t hình
		for i=1,4 do
			g_Infant_HeroImage[i]:Hide()
			g_Infant_HeroFlash[i]:Hide()
		end
        ---///n½i này ðãi chæa tr¸, thông qua phán ðoán trang b¸ sþi t±ng hþp phiªn tiªn hành hình änh bøi lßþng xØ lý
		if heroType	> 0 and heroType < 5 then
		    --36-41
			if DataPool:GetIsPerfectHero() == 6 then
				g_Infant_HeroFlash[heroType]:Show()--?
			else
				g_Infant_HeroImage[heroType]:Show()--?
			end
		end

	end
end

function Infant_SetCheckBox( index )
	if index == 1 then
		local zhix = DataPool:GetHeroType()
		local heroType = zhix
		local level = DataPool:GetInfantLevel()
		--chßa lña ch÷n anh hùng loÕi hình ho£c chßa t¾i C¤p 91 không th¬ Tá Khai anh hùng tin tÑc trang m£t
		if heroType == nil then
			return
		end
		if heroType <= 0 or level < 91 then
			PushDebugMessage("#{YXPY_20131118_48}")
			PushDebugMessage("#{YXPY_20131118_49}")
			return
		end
	end

	g_CurCheckBox = index
	Infant_OnUpdate(0)
end
--ði¬m ðánh ca bài sñ ki®n
--indexVi trang b¸ v¸ trí 0-5
--clicktypeVi ði¬m ðánh loÕi hình 0 Vi hæu ki®n, 1 Vi tä ki®n
function Infant_Card_Clicked( index, clicktype )
		-- 05/12/2026: o thoi trang (7) = mo tu thoi trang con (script 229035, cua so InfantCloset)
		if index == 7 then
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name( "IC_Open" );
				Set_XSCRIPT_ScriptID( 229035 );
				Set_XSCRIPT_ParamCount( 0 );
			Send_XSCRIPT()
			return
		end
		-- if g_ui_open_flag == 1 then
		
		   -- return
		-- end
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "InfantEuqipOut" ); 	-- ??????
			Set_XSCRIPT_ScriptID( 229027 );				-- ????
			Set_XSCRIPT_Parameter( 0, index );		-- ???
			Set_XSCRIPT_ParamCount( 1 );		-- ????
		Send_XSCRIPT()
        g_ui_open_flag = 1		
end
----------------------------------------------------------------------------------
--
-- xoay tròn trân thú mô hình (hß¾ng tä)
--
function Infant_Modle_TurnLeft(start)
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n b¡t ð¥u
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Infant_FakeObject:RotateBegin(-0.3);
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n kªt thúc
	else
		Infant_FakeObject:RotateEnd();
	end
end

----------------------------------------------------------------------------------
--
--xoay tròn trân thú mô hình (hß¾ng hæu)
--
function Infant_Modle_TurnRight(start)
	--hß¾ng hæu xoay tròn b¡t ð¥u
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Infant_FakeObject:RotateBegin(0.3);
	--hß¾ng hæu xoay tròn kªt thúc
	else
		Infant_FakeObject:RotateEnd();
	end
end

function Infant_Change_Name_Clicked_HJ(index)   -- ban HJ cu (chi kiem o trong), khong dung nua
	local newName = Infant_NameEditBox:GetText();
	if newName == "" then
		PushDebugMessage("#{GMT_20100811_5}")
		return;
	end	
end

-- 05/12/2026: ð±i tên con. Tên chßa ð£t = tên nhân v§t (nhß trß¾c).
g_InfantName = ""
function Infant_DisplayName()
	if g_InfantName ~= nil and g_InfantName ~= "" then
		return g_InfantName
	end
	return Player:GetName()
end

function Infant_AskName()
	if DataPool:GetInfantSex() <= 0 then
		return
	end
	Clear_XSCRIPT();
	Set_XSCRIPT_Function_Name("InfantSystem");
	Set_XSCRIPT_ScriptID(229027);
	Set_XSCRIPT_Parameter( 0, 16 );
	Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
end

function Infant_Change_Name_Clicked(index)
	local newName = Infant_NameEditBox:GetText();
	if newName == "" then
		PushDebugMessage("#{GMT_20100811_5}")
		return;
	end
	local n = string.len(newName)
	if n > 12 then
		PushDebugMessage("Tên con t¯i ða 12 ký tñ")
		return
	end
	if newName == Infant_DisplayName() then
		PushDebugMessage("Tên con không thay ð±i")
		return
	end
	local v = {0, 0, 0, 0}
	for i = 1, n do
		local k = math.floor((i - 1) / 3) + 1
		local p = (i - 1) - (k - 1) * 3
		local mul = 65536
		if p == 1 then mul = 256 elseif p == 2 then mul = 1 end
		v[k] = v[k] + string.byte(newName, i) * mul
	end
	Clear_XSCRIPT();
	Set_XSCRIPT_Function_Name("InfantSystem");
	Set_XSCRIPT_ScriptID(229027);
	Set_XSCRIPT_Parameter( 0, 15 );
	Set_XSCRIPT_Parameter( 1, v[1] );
	Set_XSCRIPT_Parameter( 2, v[2] );
	Set_XSCRIPT_Parameter( 3, v[3] );
	Set_XSCRIPT_Parameter( 4, v[4] );
	Set_XSCRIPT_ParamCount(5);
	Send_XSCRIPT();
end

function Infant_Action_Bantered_Clicked(index)
	Infant_Bantered(g_CurSelInfantIndex, index)
end

function Infant_Bantered(infantIdx, actIndex)

end

function Infant_HealthyButton_Clicked(index)

end

function Infant_Cure_BadStatus(infantIdx,index)

end
function Infant_Set_MouseLeave()
	PushEvent("INFANT_SKILL_MOUSE_LEAVE")
end

function Infant_Set_MouseEnter( index )
	if nSkillID == -1 then
		return;
	end
	local SetX = Infant_Skill_Icon[index+1]:GetProperty("AbsoluteXPosition") + Infant_Skill_Window:GetProperty("AbsoluteXPosition") + Infant_DefaultWindow1:GetProperty("AbsoluteXPosition") + Infant_Frame_Client:GetProperty("AbsoluteXPosition") + Infant_Client:GetProperty("AbsoluteXPosition") + Infant_Frame:GetProperty("AbsoluteXPosition");
	local SetY = Infant_Skill_Icon[index+1]:GetProperty("AbsoluteYPosition") + Infant_Skill_Window:GetProperty("AbsoluteYPosition") + Infant_DefaultWindow1:GetProperty("AbsoluteYPosition") + Infant_Frame_Client:GetProperty("AbsoluteYPosition") + Infant_Client:GetProperty("AbsoluteYPosition") + Infant_Frame:GetProperty("AbsoluteYPosition");
	local SetWidth = Infant_Skill_Icon[index+1]:GetProperty("AbsoluteWidth")
	local SetHeight = Infant_Skill_Icon[index+1]:GetProperty("AbsoluteHeight")
	PushEvent("INFANT_SKILL_MOUSE_ENTER",SetX,SetY,SetWidth,SetHeight,g_CurSelInfantIndex,index)
end

function Infant_SelfEquip_Switch()
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
	OpenEquip(1);
	this:Hide()
end

function Infant_SelfData_Switch()
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("self");
	this:Hide()
end

function Infant_Pet_Switch()
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
    TogglePetPage();
	this:Hide()
end

function Infant_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
	this:Hide()
end

function Infant_Xiulian_Switch()
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
	XiuLianPage();
		this:Hide()
end

function Infant_Miji_Switch()
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

function Infant_ZhenYuan_Switch()
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

function Infant_JingMai_Switch()
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

--Th¥n Mµc Vß½ng Ðïnh
function Infant_ShenDing_Switch()
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

function Infant_Armor_Switch()
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end

function Infant_OtherInfo_Switch()
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
	OtherInfoPage();
    UpdateDoubleExpData();
	this:Hide()
end

function Infant_Mood_OnHiden( )
	KillTimer("Infant_Mood_OnHiden()")
	Infant_Mood:Hide()
end

function Infant_RelaxAction()
	KillTimer("Infant_RelaxAction()")

	--local badStatus = 0--Infant:GetStatus(g_CurSelInfantIndex)
	--if badStatus == 0 then
	--	local rand = math.mod(math.random(1,100), 2)
	--	Infant:ChangeAction_Relax(g_CurSelInfantIndex, rand)
	--end
	--SetTimer("Infant", "Infant_RelaxAction()", 10000)
end
--thú nh§n ðÑa nhö
function Infant_CallUp_Clicked()
	local XiaoXiang_LskiXik = DataPool:GetInfantLevel()
	if XiaoXiang_LskiXik<91 then
		PushDebugMessage("#{ZNJCS_130825_24}")
		return
	end
	Clear_XSCRIPT();
	Set_XSCRIPT_Function_Name("InfantSystem");
	Set_XSCRIPT_ScriptID(229027);
	Set_XSCRIPT_Parameter( 0, 13 );	
	Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
end

-- tlbb_src child-summon: ask the server whether the child is out; it answers with UI_COMMAND 890197, ints (20261027, out) or (20261028, out, look, heroChosen): see Infant_OnEvent.
-- tlbb_src child-look v2: asked for any child (level >= 1), the answer also says which model the window shows (the server decides); with no child nothing is sent.
function Infant_AskSummonState()
	local nLevel = DataPool:GetInfantLevel()
	if nLevel == nil or nLevel < 1 then
		GetIsFighting = 0
		g_InfantHeroModel = 0
		g_InfantHeroChosen = 0
		g_InfantDressItem = 0
		Infant_UpdateCallUpButtion()
		return
	end
	Clear_XSCRIPT();
	Set_XSCRIPT_Function_Name("InfantSystem");
	Set_XSCRIPT_ScriptID(229027);
	Set_XSCRIPT_Parameter( 0, 14 );
	Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
end

-- tlbb_src child-look v2: the two radios of the window show what the server last said: "Trang bi anh hung" (left) when the hero costume is chosen, else "Thoi Trang Ca Tinh".
function Infant_ShowHeroRadios()
	Infant_ChoiseHero_Button:SetCheck(g_InfantHeroChosen)
	Infant_ChoiseDress_Button:SetCheck(1 - g_InfantHeroChosen)
end

-- tlbb_src child-look v2: the server's state push (UI_COMMAND 890197, Get_XParam_INT(0) = nMark). v1 (20261027): ints (mark, out). v2 (20261028): ints (mark, out, look, heroChosen):
-- out = 1 the child is out; look = the model the child shows (3800..3803 only for the chosen hero costume with six perfect cards, else the stage model, -1 no child);
-- heroChosen = 1 the left radio is pressed. The window shows the look, so the window and the summoned child are the same.
-- 05/12/2026: the outfit slot (Infant_DressItem) shows the outfit the server says the child wears; click = take it off (InfantEuqipOut 7)
function Infant_ShowDressItem()
	if g_InfantDressItem ~= nil and g_InfantDressItem > 0 then
		local theAction = DataPool:CreateActionItemForShow(g_InfantDressItem, 1)
		if theAction ~= nil then
			g_Card_Dress:SetActionItem(theAction:GetID())
			return
		end
	end
	g_Card_Dress:SetActionItem(-1)
end

function Infant_OnChildState(nMark)
	GetIsFighting = Get_XParam_INT(1)
	if nMark == 20261028 then
		local nLook = Get_XParam_INT(2)
		if nLook ~= nil and ((nLook >= 3800 and nLook <= 3803) or (nLook >= g_DressModelMin and nLook <= g_DressModelMax)) then
			g_InfantHeroModel = nLook
		else
			g_InfantHeroModel = 0
		end
		if Get_XParam_INT(3) == 1 then
			g_InfantHeroChosen = 1
		else
			g_InfantHeroChosen = 0
		end
		Infant_ShowHeroRadios()
		local nDress = Get_XParam_INT(4)
		if nDress == nil or nDress < 0 then
			nDress = 0
		end
		g_InfantDressItem = nDress
		Infant_ShowDressItem()
	end
	Infant_UpdateCallUpButtion()
	-- the model is redrawn only when the window is open on the child page, there is a child, and the look CHANGED (a summon / recall / ask that says the same must not reload it)
	if nMark == 20261028 and this:IsVisible() and g_CurCheckBox == 0 then
		local nSex = DataPool:GetInfantSex()
		if nSex ~= nil and nSex > 0 and GetInfantID() ~= g_Infant_modelID then
			Infant_UpdateModelInfo()
		end
	end
end

function Infant_Hero_Facade_Clicked(mode)--????
    local Hero_Mod = {3801,3800,3802,3803}
	if mode == 1 then
		local zhix = DataPool:GetHeroType()
	    if zhix == 0 then
		   -- tlbb_src child-look v2: nothing can be chosen yet, and the engine may have toggled the clicked radio already, so both go back to what the server said (the tip below is the base's)
		   Infant_ShowHeroRadios()
		   PushDebugMessage("Còn chßa lña ch÷n chí hß¾ng, không th¬ c¡t anh hùng giä dÕng")
		   return
		end
		-- tlbb_src child-look v2: the hero costume needs the six perfect cards (the exe's own rule, tip YXPY_20131118_52); otherwise the tip, the radios go back to what the server said, nothing is sent
		if DataPool:GetIsPerfectHero() ~= 6 then
			PushDebugMessage("#{YXPY_20131118_52}")
			Infant_ShowHeroRadios()
			return
		end
		Infant_ChoiseHero_Button:SetCheck(1)
		Infant_ChoiseDress_Button:SetCheck(0)
		-- tlbb_src child-look v2: the preview (CachedTarget:SetHorseModel / "Other_Horse") looked the model up in the CharMount table, which has no 3800..3803: it showed nothing. The window shows the model the server answers with.
		Infant_CallSeverSetMod(Hero_Mod[zhix])
		Infant_AskSummonState()
	elseif mode == 0 then
		Infant_ChoiseHero_Button:SetCheck(0)
		Infant_ChoiseDress_Button:SetCheck(1)
		-- tlbb_src child-look v2: 0 = no hero costume (the base sent player mission data 950, a slot nothing fills); there are no child outfits in the 15p data
		Infant_CallSeverSetMod(0)
		Infant_AskSummonState()
	end	
end

function Infant_CallSeverSetMod(nModID)
 		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "Infant_CallSeverSetMod" ); 	-- ??????
			Set_XSCRIPT_ScriptID( 229027 );				-- ????
			Set_XSCRIPT_Parameter( 0, nModID );		-- ???
			Set_XSCRIPT_ParamCount( 1 );		-- ????
		Send_XSCRIPT()     
end
function Infant_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetData( "LEVEL" ) < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();
end

function Infant_OpenBaoJian()

	local nLevel =Player:GetData( "LEVEL" )
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();

end
function LuaGetInFanSkill(Index)
	local nData = {0,0,0,0,0,0,0,0}
	for i = 1,4 do
		local nSkillID, nSkillLevel, nSkillEffect, nSkillUpRate, szSkillName, szIcon, szTipsInfo = DataPool:GetInfantSkillInfo(i)
		if nSkillID > 0 then
			nData[nSkillID] = nData[nSkillID]+nSkillEffect
		end
	end
	local nDate = ""
	if nData[Index] > 0 then
		nDate = " (ðÑa con: "..nData[Index]..")"
	end
	return nDate
end
function Infant_Refresh_Page_Button( nLevel)

	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		Infant_ShenDing:Disable()
		Infant_ShenDing_tips:Show()
		Infant_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		Infant_ShenDing:Enable()
		Infant_ShenDing_tips:Hide()
	end
	--ðÑa con 2
	if ( nLevel < 50 ) then--or InfantCount <= 0 then
		Infant_infant:Disable()
		Infant_infant_tips:Show()
		Infant_infant:SetToolTip("#{RWYQ_150707_01}")
	else
		Infant_infant:Enable()
		Infant_infant_tips:Hide()
	end
	--võ h°n
	if ( nLevel < 65 ) then
		Infant_Wuhun:Disable()
		Infant_Wuhun_tips:Show()
		Infant_Wuhun:SetToolTip("#{RWYQ_150707_02}")
	else
		Infant_Wuhun:Enable()
		Infant_Wuhun_tips:Hide()
	end
	--tu luy®n
	if ( nLevel < 70 ) then
		Infant_Xiulian:Disable()
		Infant_Xiulian_tips:Show()
		Infant_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		Infant_Xiulian:Enable()
		Infant_Xiulian_tips:Hide()
	end
	--bí t¸ch
	if  nLevel < 75 then
		Infant_Miji:Disable()
		Infant_Miji_tips:Show()
		Infant_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		Infant_Miji:Enable()
		Infant_Miji_tips:Hide()
	end
	--chân nguyên
	if  nLevel < 40   then
		Infant_ZhenYuan:Disable()
		Infant_ZhenYuan_tips:Show()
		Infant_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		Infant_ZhenYuan:Enable()
		Infant_ZhenYuan_tips:Hide()
	end
	--hi®p ¤n
	if ( nLevel < 85 ) then
		Infant_JueWei:Disable()
		Infant_JueWei_tips:Show()
		Infant_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		Infant_JueWei:Enable()
		Infant_JueWei_tips:Hide()
	end
	--kinh mÕch
	if  nLevel < 90  then
		Infant_JingMai:Disable()
		Infant_JingMai_tips:Show()
		Infant_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		Infant_JingMai:Enable()
		Infant_JingMai_tips:Hide()
	end

	if ( nLevel < 85 ) then
		Infant_BaoJian:Disable()
		Infant_BaoJian_tips:Show()
	else
		Infant_BaoJian:Enable()
		Infant_BaoJian_tips:Hide()
	end
	--võ ý
	if nLevel >= 85 then
		Infant_WuYi:Enable()
		Infant_WuYi_tips:Hide()
	else
		Infant_WuYi:Disable()
		Infant_WuYi_tips:Show()
	end
	--chín tinh th¥n khí DIYkÛ nång
	if nLevel >= 85 then
		Infant_ShenQi:Enable()
		Infant_ShenQi_tips:Hide()
	else
		Infant_ShenQi:Disable()
		Infant_ShenQi_tips:Show()
	end
	
end

function Infant_OpenWuYi()
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
    Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();	
end
function Infant_HeroInfoSet_MouseEnter(idx)
	local Qune = DataPool:GetInFanEquipQual(idx)
	local zhix = DataPool:GetHeroType()
   PushEvent("UI_COMMAND",2020032121,Qune,zhix)
end
-- chín tinh th¥n khí DIYkÛ nång
function Infant_OpenShenQi()
    local nLevel =Player:GetData("LEVEL")
	if(nLevel < 85) then
		PushDebugMessage("#{JXSQ_170804_85}")
		return
	end
	Variable:SetVariable("SelfUnionPos", Infant_Frame:GetProperty("UnifiedPosition"), 1);
    Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

--DataPool:GetInfantLevel()

-- 03/12/2026: "WH_WG" chi gan duoc vao 1 cua so; go khoi moi cua so truoc khi gan (tranh assert GMFakeObjSystem).
function HH_FreeWHWG()
	local names = {"WuhunWg", "WuhunJian", "Infant", "TargetInfant"}
	for i = 1, 4 do
		local n = names[i]
		local e = _G[n .. "_Env"]
		local w = nil
		if type(e) == "table" then w = e[n .. "_FakeObject"] end
		if n == "Infant" then w = Infant_FakeObject end
		if w ~= nil and type(w) ~= "function" and type(w) ~= "number" and type(w) ~= "string" and type(w) ~= "boolean" then
			pcall(function() w:SetFakeObject("") end)
		end
	end
end

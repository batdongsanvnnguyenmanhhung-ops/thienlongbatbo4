--TargetInfant.lua
--*********************
--búp bê chü m£t biên
--*********************
local g_CameraHeight = 1;     --?????
local g_CameraDistance = 2;   --?????
local g_CameraPitch = 3;      --?????

local g_CurSelInfantIndex = 0;
local g_MaxInfantCount = 0;

local g_default_bk_image = ""
local g_objCared = -1

local g_CurCheckBox = 0; --0??????1?????

local g_SexName = {"#{XY_0110_63}", "#{XY_0110_62}"}; --? ?
local g_StageName = {
	"#{ZNJCS_130825_112}",
	"#{ZNJCS_130825_113}",
	"#{ZNJCS_130825_114}",
	"#{ZNJCS_130825_115}"
};
local TargetInfant_Skill_Icon = {};
local TargetInfant_Skill_Name_Text = {};
local TargetInfant_Skill_Value_Text = {};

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

function TargetInfant_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("TOGGLE_OPENT_INFANT_OTHER");
	this:RegisterEvent("TOGGLE_UPDATE_INFANT_OTHER");

	this:RegisterEvent("OBJECT_CARED_EVENT",false);
end

function TargetInfant_OnLoad()

	TargetInfant_Skill_Icon[1] = TargetInfant_SkillImage1
	TargetInfant_Skill_Icon[2] = TargetInfant_SkillImage2
	TargetInfant_Skill_Icon[3] = TargetInfant_SkillImage3
	TargetInfant_Skill_Icon[4] = TargetInfant_SkillImage4

	g_default_bk_image = TargetInfant_SkillImage1:GetProperty("Image")

	TargetInfant_Skill_Name_Text[1] = TargetInfant_SkillNum1_text1
	TargetInfant_Skill_Name_Text[2] = TargetInfant_SkillNum2_text1
	TargetInfant_Skill_Name_Text[3] = TargetInfant_SkillNum3_text1
	TargetInfant_Skill_Name_Text[4] = TargetInfant_SkillNum4_text1

	TargetInfant_Skill_Value_Text[1] = TargetInfant_SkillNum1_text2
	TargetInfant_Skill_Value_Text[2] = TargetInfant_SkillNum2_text2
	TargetInfant_Skill_Value_Text[3] = TargetInfant_SkillNum3_text2
	TargetInfant_Skill_Value_Text[4] = TargetInfant_SkillNum4_text2

	g_Infant_HeroImage[1] = TargetInfant_Hero_QiaofengImage
	g_Infant_HeroImage[2] = TargetInfant_Hero_DuanyuImage
	g_Infant_HeroImage[3] = TargetInfant_Hero_XuzhuImage
	g_Infant_HeroImage[4] = TargetInfant_Hero_WangyuyanImage

	g_Infant_HeroFlash[1] = TargetInfant_Hero_QiaofengFlash
	g_Infant_HeroFlash[2] = TargetInfant_Hero_DuanyuFlash
	g_Infant_HeroFlash[3] = TargetInfant_Hero_XuzhuFlash
	g_Infant_HeroFlash[4] = TargetInfant_Hero_WangyuyanFlash

	g_Card_ShenBing = TargetInfant_HeroInfo_Equip1
	g_Card_JinZhuang = TargetInfant_HeroInfo_Equip2
	g_Card_LiangJu = TargetInfant_HeroInfo_Equip3
	g_Card_WuJue = TargetInfant_HeroInfo_Equip4
	g_Card_QingGong = TargetInfant_HeroInfo_Equip5
	g_Card_MingShi = TargetInfant_HeroInfo_Equip6
	g_Card_Dress = TargetInfant_DressItem
end

function TargetInfant_Close()
	-- hüy bö quan tâm OBJ
	TargetInfant_StopCareObject(g_objCared);
	this:Hide()
end

function TargetInfant_OnShow()
	TargetInfant_infant:SetCheck(1)
	this:Show()
end

function TargetInfant_OnEvent( event )
	if (event=="UI_COMMAND") and (tonumber(arg0) == 89014543) then
		g_CurCheckBox = 0  --???????
		TargetInfant_Frame:SetProperty("UnifiedPosition", selfUnionPos);
		TargetInfant_OnShow();
		TargetInfant_OnUpdate();
	elseif (event=="TOGGLE_UPDATE_INFANT_OTHER") then

		g_objCared = CachedTarget:GetData("NPCID", 1)
		if (type(g_objCared) ~="number") then
			return
		end
		--b¡t ð¥u quan tâm OBJ
		TargetInfant_BeginCareObject(g_objCared);
		TargetInfant_OnUpdate();
	elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= g_objCared ) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" or arg1=="destroy") then
			--hüy bö quan tâm
			TargetInfant_Close()
		end
	end
end

function TargetInfant_OnUpdate()
	--hai ki khai phá trung có th¬ · ch² này bö thêm vào búp bê li®t bi¬u, sau ðó cam ch¸u lña ch÷n mµt cái
	--TargetInfant_UpdateModelInfo() --mô hình bi¬u hi®n tÕm th¶i ðóng cØa
	Infant2_UpdateModelInfo()
	--näy sinh cái m¾i lña ch÷n cái kia tin tÑc
	if g_CurCheckBox == 0 then
		TargetInfant_DefaultWindow_FenYe1:SetCheck(1)
		TargetInfant_DefaultWindow_FenYe2:SetCheck(0)
		TargetInfant_UpdateSelInfantInfo()
	elseif g_CurCheckBox == 1 then
		TargetInfant_DefaultWindow_FenYe1:SetCheck(0)
		TargetInfant_DefaultWindow_FenYe2:SetCheck(1)
		TargetInfant_UpdateHeroInfo()
	end

end
function Infant2_UpdateModelInfo()
	local modelID = Other_GetInfantID()
	HH_FreeWHWG()
	DataPool:LuaFnUpdateWHWGModel(modelID)
	TargetInfant_FakeObject:SetFakeObject("WH_WG")
	
	FakeObj_SetCamera( "WH_WG", g_CameraHeight,0.5);
	FakeObj_SetCamera( "WH_WG", g_CameraDistance,3);
	if nStage == 3 then
		FakeObj_SetCamera( "WH_WG", g_CameraHeight,0.7);
		FakeObj_SetCamera( "WH_WG", g_CameraDistance,4);
	end
end


function TargetInfant_UpdateModelInfo()

	local modelID = Other_GetInfantID()
	
	--giai ðoÕn
	local nStage = Infant:Other_GetStage(g_CurSelInfantIndex)
	if g_StageName[nStage + 1] ~= nil then
		TargetInfant_Proficient_Text:SetText(g_StageName[nStage + 1]);
	end
	TargetInfant_Proficient_Text:SetText("");
	--mô hình
	TargetInfant_FakeObject : SetFakeObject( "" );
	Infant:Other_SetInfantModel(g_CurSelInfantIndex)
	TargetInfant_FakeObject : SetFakeObject( "Other_Infant" );


end

function Other_GetInfantID(agawgh)
	local infantsex = DataPool:Other_GetInfantSex()
	local Infant_lev = DataPool:Other_GetInfantLevel()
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
function TargetInfant_UpdateSelInfantInfo()
	TargetInfant_DefaultWindow1:Show()
	TargetInfant_DefaultWindow2:Hide()
	g_Card_Dress:SetActionItem(-1)
	local InfantCount = DataPool:Other_GetInfantSex();
	if InfantCount == 0  then
		TargetInfant_NameLace_Text:SetText("")
		--tính
		TargetInfant_SexLace_Text:SetText("");
		---h¡n cha
		TargetInfant_FatherLace_Text:SetText("");
		---m© nó
		TargetInfant_MotherLace_Text:SetText("");
		--c¤p b§c
		TargetInfant_LevelLace_Text:SetText("");
		--kinh nghi®m
		TargetInfant_ExLace_Text:SetText("0/0");
		-- ---h¡n cha  làm
		-- TargetInfant_SecondFatherLace_Text:SetText("");
		-- ---m© nó  làm
		-- TargetInfant_SencondMotherLace_Text:SetText("");
		--thi
		TargetInfant_SHILace_Text:SetText("");
		--thß
		TargetInfant_SHULace_Text:SetText("");
		--l­
		TargetInfant_LILace_Text:SetText("");
		--LÕc
		TargetInfant_YUELace_Text:SetText("");
		--b¡n
		TargetInfant_SHELace_Text:SetText("");


		--kÛ nång
		local nSkillCount = 4
		for i = 1, nSkillCount do
			TargetInfant_Skill_Icon[i]:SetToolTip("#{ZNJCS_130825_61}");
			TargetInfant_Skill_Icon[i]:SetProperty("Image", g_default_bk_image)
			TargetInfant_Skill_Name_Text[i]:SetText("")
			TargetInfant_Skill_Value_Text[i]:SetText("")
		end
		--t±ng hþp lÕi rèn luy®n hàng ngày
		TargetInfant_MainAttributetext1_Text2:SetText("");
		TargetInfant_MainAttributeText2_Text2:SetText("");
		

	elseif InfantCount > 0 then
		local szName = CachedTarget:GetData("NAME", 1);
		TargetInfant_NameLace_Text:SetText(szName)
		--tính
		local nSex = DataPool:Other_GetInfantSex();
		if g_SexName[nSex] ~= nil then
			TargetInfant_SexLace_Text:SetText(g_SexName[nSex]);
		end
		local nTgrSex = SystemSetup:GetPrivateInfo("other","sex");
		local szConsort = SystemSetup:GetPrivateInfo("other","Consort");
		local strName = CachedTarget:GetData("NAME", 1); 
		if nTgrSex == 0 then
			---h¡n cha
			TargetInfant_FatherLace_Text:SetText(strName);
			---m© nó
			TargetInfant_MotherLace_Text:SetText(szConsort);
		elseif nTgrSex == 1 then
			---h¡n cha
			TargetInfant_FatherLace_Text:SetText(szConsort);
			---m© nó
			TargetInfant_MotherLace_Text:SetText(strName);
		end
		
		---c¤p b§c
		TargetInfant_LevelLace_Text:SetText(tostring( DataPool:Other_GetInfantLevel() ));
		---kinh nghi®m
		if DataPool:Other_GetInfantLevel() >= 119 then
			TargetInfant_ExLace_Text:SetText("#{ZNJCS_130825_120}");
		else
			TargetInfant_ExLace_Text:SetText(tostring( DataPool:Other_GetInfantExp() ).."/"..tostring( DataPool:Other_GetInfantCurMaxExp() ));
		end
		-- ---h¡n cha  làm
		-- TargetInfant_SecondFatherLace_Text:SetText(Infant:Other_GetInfantFFatherName(g_CurSelInfantIndex));
		-- ---m© nó  làm
		-- TargetInfant_SencondMotherLace_Text:SetText(Infant:Other_GetInfantFMotherName(g_CurSelInfantIndex));

		---thi
		TargetInfant_SHILace_Text:SetText(tostring( DataPool:Other_GetInfantAttr(g_CurSelInfantIndex, 0) ).."/"..tostring( DataPool:Other_GetInfantMaxAttr(g_CurSelInfantIndex) ));
		---thß
		TargetInfant_SHULace_Text:SetText(tostring( DataPool:Other_GetInfantAttr(g_CurSelInfantIndex, 1) ).."/"..tostring( DataPool:Other_GetInfantMaxAttr(g_CurSelInfantIndex) ));
		---l­
		TargetInfant_LILace_Text:SetText(tostring( DataPool:Other_GetInfantAttr(g_CurSelInfantIndex, 2) ).."/"..tostring( DataPool:Other_GetInfantMaxAttr(g_CurSelInfantIndex) ));
		---LÕc
		TargetInfant_YUELace_Text:SetText(tostring( DataPool:Other_GetInfantAttr(g_CurSelInfantIndex, 3) ).."/"..tostring( DataPool:Other_GetInfantMaxAttr(g_CurSelInfantIndex) ));
		---b¡n
		TargetInfant_SHELace_Text:SetText(tostring( DataPool:Other_GetInfantAttr(g_CurSelInfantIndex, 4) ).."/"..tostring( DataPool:Other_GetInfantMaxAttr(g_CurSelInfantIndex) ));

		


		--kÛ nång
		local nSkillCount = 4
		for i = 1, nSkillCount do
			local nSkillID, nSkillLevel, nSkillEffect, nSkillUpRate, szSkillName, szIcon, szTipsInfo = DataPool:Other_GetSkillInfo(g_CurSelInfantIndex,i)
			if nSkillID == -1 then
				TargetInfant_Skill_Icon[i]:SetToolTip("#{ZNJCS_130825_61}");
				TargetInfant_Skill_Icon[i]:SetProperty("Image", g_default_bk_image)
				TargetInfant_Skill_Name_Text[i]:SetText("")
				TargetInfant_Skill_Value_Text[i]:SetText("")
			else
				if szIcon ~= nil then
					TargetInfant_Skill_Icon[i]:SetToolTip("");
					TargetInfant_Skill_Icon[i]:SetProperty("Image", szIcon)
					TargetInfant_Skill_Name_Text[i]:SetText(szSkillName.."("..nSkillLevel.."#{WH_090729_12}"..")")
					TargetInfant_Skill_Value_Text[i]:SetText("+"..nSkillEffect)
				end
			end
		end
		if 1 == 1 then
			return
		end	
		--t±ng hþp lÕi rèn luy®n hàng ngày
		local mainAttribute = DataPool:Other_GetMainAttribute(g_CurSelInfantIndex)
		TargetInfant_MainAttributetext1_Text2:SetText(""..mainAttribute)
		--kÛ nång thêm thành
		local maxMainAttribute =  89*5
		local skillValue;
		if maxMainAttribute == 0 then
			skillValue = 0
		else
			skillValue = 100 + math.floor(mainAttribute/maxMainAttribute*100)
		end
		if skillValue > 200 then
			skillValue = 200
		end
		TargetInfant_MainAttributeText2_Text2:SetText(""..skillValue.."%")
		
		-- local ActionDress = DataPool:EnumActionEx(6, "otherinfantcard")
		-- g_Card_Dress:SetActionItem(ActionDress:GetID())
		
	end
end

function TargetInfant_UpdateHeroInfo()
	TargetInfant_DefaultWindow1:Hide()
	TargetInfant_DefaultWindow2:Show()
	local InfantCount = DataPool:Other_GetInfantSex();
	if InfantCount <= 0  then
		TargetInfant_Hero_Name_Text:SetText("")
		--anh hùng c¤p b§c cùng kinh nghi®m trß¾c Không ði ra
		--ca bài trang b¸ v¸
		g_Card_ShenBing:SetActionItem(-1)
		g_Card_JinZhuang:SetActionItem(-1)
		g_Card_LiangJu:SetActionItem(-1)
		g_Card_MingShi:SetActionItem(-1)
		g_Card_WuJue:SetActionItem(-1)
		g_Card_QingGong:SetActionItem(-1)
		g_Card_Dress:SetActionItem(-1)
		
		--trø cµt thuµc tính thêm thành
		TargetInfant_HeroInfo_Tili_Vigor1:SetText("+0")
		TargetInfant_HeroInfo_Tili_Vigor2:SetText("+0")

		TargetInfant_HeroInfo_Mingzhong_Vigor1:SetText("+0")
		TargetInfant_HeroInfo_Mingzhong_Vigor2:SetText("+0")

		TargetInfant_HeroInfo_Shenfa_Vigor1:SetText("+0")
		TargetInfant_HeroInfo_Shenfa_Vigor2:SetText("+0")

		TargetInfant_HeroInfo_Shanbi_Vigor1:SetText("+0")
		TargetInfant_HeroInfo_Shanbi_Vigor2:SetText("+0")

		TargetInfant_HeroInfo_Huixin_Vigor1:SetText("+0")
		TargetInfant_HeroInfo_Huixin_Vigor2:SetText("+0+0")
		--trø cµt công kích thêm thành
		TargetInfant_HeroInfo_Bing_Vigor1:SetText("+0")
		TargetInfant_HeroInfo_Bing_Vigor2:SetText("+0")

		TargetInfant_HeroInfo_Huo_Vigor1:SetText("+0")
		TargetInfant_HeroInfo_Huo_Vigor2:SetText("+0")

		TargetInfant_HeroInfo_Xuan_Vigor1:SetText("+0")
		TargetInfant_HeroInfo_Xuan_Vigor2:SetText("+0")

		TargetInfant_HeroInfo_Du_Vigor1:SetText("+0")
		TargetInfant_HeroInfo_Du_Vigor2:SetText("+0")
	elseif InfantCount > 0  then

		local heroType = DataPool:Other_GetHeroType(g_CurSelInfantIndex)
		if heroType <= 0 then
			 return;
		end
		TargetInfant_Hero_Name_Text:SetText(g_Infant_HeroName[heroType])

		--ca bài trang b¸ v¸
		g_Card_ShenBing:SetActionItem(-1)
		g_Card_JinZhuang:SetActionItem(-1)
		g_Card_LiangJu:SetActionItem(-1)
		g_Card_MingShi:SetActionItem(-1)
		g_Card_WuJue:SetActionItem(-1)
		g_Card_QingGong:SetActionItem(-1)
		g_Card_Dress:SetActionItem(-1)
		
		local ActionShenBing = DataPool:EnumActionEx(0, "otherinfantcard")
		local ActionJinZhuang = DataPool:EnumActionEx(1, "otherinfantcard")
		local ActionQingGong = DataPool:EnumActionEx(2, "otherinfantcard")
		local ActionMingShi = DataPool:EnumActionEx(3, "otherinfantcard")
		local ActionWuJue = DataPool:EnumActionEx(4, "otherinfantcard")
		local ActionLiangJu = DataPool:EnumActionEx(5, "otherinfantcard")
		local ActionDress = EnumAction(6, "otherinfantcard")
		
		g_Card_ShenBing:SetActionItem(ActionShenBing:GetID())
		g_Card_JinZhuang:SetActionItem(ActionJinZhuang:GetID())
		g_Card_LiangJu:SetActionItem(ActionLiangJu:GetID())
		g_Card_MingShi:SetActionItem(ActionMingShi:GetID())
		g_Card_WuJue:SetActionItem(ActionWuJue:GetID())
		g_Card_QingGong:SetActionItem(ActionQingGong:GetID())
		g_Card_Dress:SetActionItem(ActionDress:GetID())
		
		-- local ZB7 = DataPool:EnumActionEx(6)
		-- if  ZB7 ~= 0 then
		   -- ActionDress= GemMelting:UpdateProductAction(tonumber(ZB7))
		-- end
		--th¬ lñc
		local nCon_1 = DataPool:Other_GetHeroValueFix(HeroPoisonAttack,HeroXuanAttack)
		local nCon_2 = DataPool:Other_GetInfantCardValueFix(HeroPoisonAttack)

		TargetInfant_HeroInfo_Tili_Vigor1:SetText("Th¬ lñc: +"..(nCon_1+nCon_2))
		TargetInfant_HeroInfo_Tili_Vigor2:SetText("#H(+"..nCon_2..")")
		--M®nh Trung
		local nHit_1 = DataPool:Other_GetHeroValueFix(HeroXuanAttack,HeroFireAttack)
		local nHit_2 = DataPool:Other_GetInfantCardValueFix(HeroXuanAttack)
		TargetInfant_HeroInfo_Mingzhong_Vigor1:SetText("Chính xác: +"..(nHit_1+nHit_2))
		TargetInfant_HeroInfo_Mingzhong_Vigor2:SetText("#H(+".. nHit_2 ..")")
		--thân pháp
		local nDex_1 = DataPool:Other_GetHeroValueFix(HeroIceAttack,HeroDex)
		local nDex_2 = DataPool:Other_GetInfantCardValueFix(HeroIceAttack)
		TargetInfant_HeroInfo_Shenfa_Vigor1:SetText("Thân pháp: +"..(nDex_1+nDex_2))
		TargetInfant_HeroInfo_Shenfa_Vigor2:SetText("#H(+"..nDex_2..")")
		--Thi¬m T¸
		local nMiss_1 = DataPool:Other_GetHeroValueFix(HeroCon,HeroCon)
		local nMiss_2 = DataPool:Other_GetInfantCardValueFix(HeroCon)
		TargetInfant_HeroInfo_Shanbi_Vigor1:SetText("Né tránh: +"..(nMiss_1+nMiss_2))
		TargetInfant_HeroInfo_Shanbi_Vigor2:SetText("#H(+"..nMiss_2..")")
		--hi¬u ý
		local nCritical_1 = DataPool:Other_GetHeroValueFix(HeroFireAttack,HeroIceAttack)
		local nCritical_2 = DataPool:Other_GetInfantCardValueFix(HeroFireAttack)
		TargetInfant_HeroInfo_Huixin_Vigor1:SetText("Chí mÕng: +"..(nCritical_1+nCritical_2))
		TargetInfant_HeroInfo_Huixin_Vigor2:SetText("#H(+"..nCritical_2..")")
		--Bång Công
		local nIceAttack_1 = DataPool:Other_GetHeroValueFix(HeroDex,HeroPoisonAttack)
		local nIceAttack_2 = DataPool:Other_GetInfantCardValueFix(HeroDex)
		TargetInfant_HeroInfo_Bing_Vigor1:SetText("Bång công: +"..(nIceAttack_1+nIceAttack_2))
		TargetInfant_HeroInfo_Bing_Vigor2:SetText("#H(+"..nIceAttack_2..")")
		--Hoä Công
		local nFireAttack_1 = DataPool:Other_GetHeroValueFix(HeroMiss,HeroPoisonAttack)
		local nFireAttack_2 = DataPool:Other_GetInfantCardValueFix(HeroMiss)
		TargetInfant_HeroInfo_Huo_Vigor1:SetText("Höa công: +"..(nFireAttack_1+nFireAttack_2))
		TargetInfant_HeroInfo_Huo_Vigor2:SetText("#H(+"..nFireAttack_2..")")
		--Huy«n Công
		local nXuanAttack_1 = DataPool:Other_GetHeroValueFix(HeroCritical,HeroPoisonAttack)
		local nXuanAttack_2 = DataPool:Other_GetInfantCardValueFix(HeroCritical)
		TargetInfant_HeroInfo_Xuan_Vigor1:SetText("Huy«n công: +"..(nXuanAttack_1+nXuanAttack_2))
		TargetInfant_HeroInfo_Xuan_Vigor2:SetText("#H(+"..nXuanAttack_2..")")
		--Ðµc Công
		local nPoisonAttack_1 = DataPool:Other_GetHeroValueFix(HeroHit,HeroPoisonAttack)
		local nPoisonAttack_2 = DataPool:Other_GetInfantCardValueFix(HeroHit)
		TargetInfant_HeroInfo_Du_Vigor1:SetText("Ðµc công: +"..(nPoisonAttack_1+nPoisonAttack_2))
		TargetInfant_HeroInfo_Du_Vigor2:SetText("#H(+"..nPoisonAttack_2..")")

		--anh hùng c¡t hình
		for i=1,4 do
			g_Infant_HeroImage[i]:Hide()
			g_Infant_HeroFlash[i]:Hide()
		end

		if DataPool:Other_GetIsPerfectHero(g_CurSelInfantIndex) == true then
			g_Infant_HeroFlash[heroType]:Show()
		else
			g_Infant_HeroImage[heroType]:Show()
		end
	end
end
--
function TargetInfant_SetCheckBox(index)
	if index == 1 then
		local count = DataPool:Other_GetInfantSex();
		--xem xét ngß¶i ch½i cûng không có ðÑa nhö khi, c¤p ra nêu lên
		if count <=0 then
			PushDebugMessage("#{ZNJCS_130825_148}")
			TargetInfant_DefaultWindow_FenYe1:SetCheck(1)
			TargetInfant_DefaultWindow_FenYe2:SetCheck(0)
			return
		end

		local heroType = DataPool:Other_GetHeroType(g_CurSelInfantIndex)
		local level = DataPool:Other_GetInfantLevel(g_CurSelInfantIndex)
		--chßa lña ch÷n anh hùng loÕi hình ho£c chßa t¾i C¤p 91 không th¬ Tá Khai anh hùng tin tÑc trang m£t
		if heroType <= 0 or level < 91 then
			PushDebugMessage("#{ETQWF_131106_34}")
			TargetInfant_DefaultWindow_FenYe1:SetCheck(1)
			TargetInfant_DefaultWindow_FenYe2:SetCheck(0)
			return
		end
	end

	g_CurCheckBox = index
	TargetInfant_OnUpdate()

end
----------------------------------------------------------------------------------
--
-- xoay tròn trân thú mô hình (hß¾ng tä)
--
function TargetInfant_Modle_TurnLeft(start)
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n b¡t ð¥u
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		TargetInfant_FakeObject:RotateBegin(-0.3);
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n kªt thúc
	else
		TargetInfant_FakeObject:RotateEnd();
	end
end

----------------------------------------------------------------------------------
--
--xoay tròn trân thú mô hình (hß¾ng hæu)
--
function TargetInfant_Modle_TurnRight(start)
	--hß¾ng hæu xoay tròn b¡t ð¥u
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		TargetInfant_FakeObject:RotateBegin(0.3);
	--hß¾ng hæu xoay tròn kªt thúc
	else
		TargetInfant_FakeObject:RotateEnd();
	end
end

function TargetInfant_Set_MouseLeave()
	PushEvent("INFANT_SKILL_MOUSE_LEAVE_OTHER")
end

function TargetInfant_Set_MouseEnter( index )
	local nSkillID, nSkillLevel, nSkillEffect, nSkillUpRate, szSkillName, szIcon, szTipsInfo =  DataPool:Other_GetSkillInfo(g_CurSelInfantIndex,i)
	if nSkillID == -1 then
		return;
	end
	local SetX = TargetInfant_Skill_Icon[index+1]:GetProperty("AbsoluteXPosition") + TargetInfant_DefaultWindow1:GetProperty("AbsoluteXPosition") + TargetInfant_Skill_Window:GetProperty("AbsoluteXPosition") + TargetInfant_Frame_Client:GetProperty("AbsoluteXPosition") + TargetInfant_Client:GetProperty("AbsoluteXPosition") + TargetInfant_Frame:GetProperty("AbsoluteXPosition");
	local SetY = TargetInfant_Skill_Icon[index+1]:GetProperty("AbsoluteYPosition") + TargetInfant_DefaultWindow1:GetProperty("AbsoluteYPosition") + TargetInfant_Skill_Window:GetProperty("AbsoluteYPosition") + TargetInfant_Frame_Client:GetProperty("AbsoluteYPosition") + TargetInfant_Client:GetProperty("AbsoluteYPosition") + TargetInfant_Frame:GetProperty("AbsoluteYPosition");
	local SetWidth = TargetInfant_Skill_Icon[index+1]:GetProperty("AbsoluteWidth")
	local SetHeight = TargetInfant_Skill_Icon[index+1]:GetProperty("AbsoluteHeight")
	PushEvent("INFANT_SKILL_MOUSE_ENTER_OTHER",SetX,SetY,SetWidth,SetHeight,g_CurSelInfantIndex,index)
end


--***************************************************************
--trang b¸
function TargetInfant_SelfEquip_Switch()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201810071)
	TargetInfant_Close()
end

-- tß li®u
--
function TargetInfant_SelfData_Switch()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("other")
	TargetInfant_Close()
end

--
-- trân thú
--
function TargetInfant_Pet_Switch()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPetFrame("other");
	TargetInfant_Close()
end

--võ h°n

function TargetInfant_Wuhun_Switch()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenOtherWuhun();
	this:Hide()
end

--bí t¸ch
function TargetInfant_Miji_Switch()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201304023)
	this:Hide()
end

function TargetInfant_ZhenYuan_Switch()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",1000000092)
	this:Hide()
end

--kinh mÕch
function TargetInfant_JingMai_Switch()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019012102)
	this:Hide()
end

--Th¥n Mµc Vß½ng Ðïnh
function TargetInfant_TargetShenDing_Switch()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1);
	local nLevel = CachedTarget:GetData("LEVEL",1);
	if nLevel == nil or nLevel < 15 then
		PushDebugMessage( "#{XLDL_140606_63}" );
	else
		PushEvent("UI_COMMAND",1000000086)
		this:Hide()
	end	
	
end

--
-- kÜ th×a
--
function TargetInfant_Ride_Switch()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenRidePage("other");
	TargetInfant_Close()
end
--=========================================================
--b¡t ð¥u quan tâm OBJ
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'OBJ,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function TargetInfant_BeginCareObject(objCaredId)

	if (type(objCaredId) == "number") then
		g_objCared = objCaredId;
		this:CareObject(g_objCared, 1, "TargetInfant");
	else
		return;
	end

end

--=========================================================
--ðình chï v¾i m² OBJquan tâm
--=========================================================
function TargetInfant_StopCareObject(objCaredId)

	if (type(objCaredId) == "number") then
		this:CareObject(objCaredId, 0, "TargetInfant");
		g_objCared = -1;
	else
		return;
	end

end

function TargetInfant_JueWei_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022031381);
	this:Hide()
end

function TargetInfant_OpenBaoJian()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",1000000083)
	this:Hide()
end

function TargetInfant_OpenWuYi()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019012005)
	this:Hide()
end

function TargetInfant_OpenShenQi()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI_Target")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_Parameter(0,GetTargetMenuGUID())
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
	this:Hide()
end

function TargetInfant_Armor_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetInfant_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022110901)
	this:Hide()
end

-- 03/12/2026: "WH_WG" chi gan duoc vao 1 cua so; go khoi moi cua so truoc khi gan (tranh assert GMFakeObjSystem).
function HH_FreeWHWG()
	local names = {"WuhunWg", "WuhunJian", "Infant", "TargetInfant"}
	for i = 1, 4 do
		local n = names[i]
		local e = _G[n .. "_Env"]
		local w = nil
		if type(e) == "table" then w = e[n .. "_FakeObject"] end
		if n == "TargetInfant" then w = TargetInfant_FakeObject end
		if w ~= nil and type(w) ~= "function" and type(w) ~= "number" and type(w) ~= "string" and type(w) ~= "boolean" then
			pcall(function() w:SetFakeObject("") end)
		end
	end
end

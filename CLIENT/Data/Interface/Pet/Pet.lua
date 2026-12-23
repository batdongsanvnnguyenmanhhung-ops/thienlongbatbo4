local WuXingTbl = {
			{level =1,	per = "1.0%" ,	maxlevel=1,	color = "#c00D000"},
			{level =2,	per = "1.5%" ,	maxlevel=1,	color = "#c00D000"},
			{level =3,	per = "2.1%" ,	maxlevel=2,	color = "#c00D000"},
			{level =4,	per = "3.0%" ,	maxlevel=2,	color = "#c00D000"},
			{level =5,	per = "8.0%" ,	maxlevel=3,	color = "#c43DBFF"},
			{level =6,	per = "11.0%" ,	maxlevel=3,	color = "#c43DBFF"},
			{level =7,	per = "14.5%" ,	maxlevel=4,	color = "#c43DBFF"},
			{level =8,	per = "23.5%" ,	maxlevel=4,	color = "#cFF8001"},
			{level =9,	per = "30.0%" ,	maxlevel=5,	color = "#cFF8001"},
			{level =10,	per = "39.3%" ,	maxlevel=5,	color = "#cFF8001"},
			{level =11,	per = "42.3%" ,	maxlevel=5,	color = "#cFF8001"},
			{level =12,	per = "46.0%" ,	maxlevel=5,	color = "#cFF8001"},
			{level =13,	per = "50.2%" ,	maxlevel=5,	color = "#cFF8001"},
			{level =14,	per = "54.7%" ,	maxlevel=5,	color = "#cFF8001"},
			{level =15,	per = "59.5%", maxlevel=5,	color = "#cFF8001"},
}

local PET_TYPE = {
[1] = {image = "set:CommonFrame2 image:ZhenShouHeart_Hui", tooltip1 = "#{FZDJ_120717_1}", tooltip2 = "#{FZDJ_120717_2}", tooltip3 = "#{FZDJ_120717_3}", tooltip4 = "#{FZDJ_120717_4}", tooltip5 = "#{FZDJ_120717_5}" },
[2] = {image = "set:CommonFrame2 image:ZhenShouHeart_Hong", tooltip1 = "#{FZDJ_120717_6}", tooltip2 = "#{FZDJ_120717_7}", tooltip3 = "#{FZDJ_120717_8}" } };

local ShowColor = "#H";
local PETSKILL_BUTTONS_NUM = 12;
local PETSKILL_BUTTONS = {};
local PETATTR = {};
local PET_POTREMAIN = 0;
local PET_ATTR_COUNT = 5;
local PET_MAX_NUMBER = 6+4;
local PETNUM = 0;
local PET_REST = 1;
local PET_FIGHT= 0;
local PET_CURRENT_SELECT = 0;
local PET_AITYPE = {};
local Changed_Name_Flag = 0;
local g_PetEquipPointNum = 6
--			// sáng tÕo trân thú (tÑc thä ra) 0
--			// thu h°i trân thú					1
--			// tiêu hüy trân thú (tÑc phóng sinh)	2
--			// b¡t giæ trân thú					3
--			Có th¬ · b¸ thä ra sau, thông qua tin tÑc, thay ð±i nên trân thú · listboxtrung tên nhan s¡c.
local PET_TAB_TEXT = {};
local PET_ORIGINAL_NAME = "";
--trân thú tiªn giai  hÕn chª khä mang theo c¤p b§c C¤p 55 ðã ngoài trân thú m¾i có th¬ tiªn giai
local PET_JINJIE_LIMIT_BYTLVL = 55
local PET_JINJIELVL_PERGRADE	= 10
local PET_JINJIELVL_MAXGRADE	= 10
------------------------------------------------------
--trân thú trang b¸ cái nút s¯ li®u ð¸nh nghîa  zchw
local g_Pet_Head; 		--?
local g_Pet_Claw;			--?
local g_Pet_Body; 		--??
local g_Pet_Neck;			--??
local g_Pet_Charm;		--??

------------------------------------------------------

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_Pet_Frame_UnifiedXPosition;
local g_Pet_Frame_UnifiedYPosition;

--------------------------------------------
-- cung c¤p dài ¤n tä ki®n tiªn hành ngay cä thêm công nång	-- HenryFour@2010-04-16
local g_AutoClick_BtnFlag = -1			-- ????????????????
local g_AutoClickTimer_Step = 144		-- ????(??)???? Click ??
local g_AutoClick_FunList = {}			-- ????? Timer ?????????????
local g_AutoClick_Going = -1			-- ????????????(???LButton???X?Timer????, ????? g_AutoClickTimer_Step * X ??????????, ?????????????????????)

local g_NeedTipID = -1
local g_NeedTipText = -1
local g_CurActFlash = 0
local g_CurProce = 0
local g_IsRecmmend = 0			--???????????
local g_NumToStrTable =
{
	"0",		--?
	"1",		--?
	"2",		--?
	"3",
	"4",		--?
	"5",
	"6",
	"7",
	"8",
	"9",
	"10",
}

local g_PetFoodType1 =
{
	"Ån th¸t",
	"Ån cö",
	"Ån côn trùng",
	"Ån ngû c¯c"
}
local g_PetFoodType2 =
{
	"Th¸t",
	"Cö",
	"Trùng",
	"Ngû c¯c"
}

local g_CloseButton
local g_nShouLan_ItemInfo={
{item=30509500, YB=400},
{item=30509501, YB=1200},
{item=30509502, YB=1400},
{item=30509503, YB=1600}
}
local tabNeiDanLianHuaNeedGrowLevel =  --??????????
{
	{tl = 65,gl=1325},
	{tl = 75,gl=1443},
	{tl = 85,gl=1560},
	{tl = 95,gl=1677},
}

--ph¦m ch¤t
local g_Quality_Str = {
	"#{ZSHP_180814_156}", 
	"#{ZSHP_180814_155}",
	"#{ZSHP_180814_154}",
	"#{ZSHP_180814_153}",
	"#{ZSHP_180814_152}",
	"#{ZSHP_180814_151}",
	"#{ZSHP_180814_150}",
}
function Pet_PreLoad()
	this:RegisterEvent("TOGLE_PET_PAGE",true);
	this:RegisterEvent("UPDATE_PET_PAGE",false);
	this:RegisterEvent("DELETE_PET",false);
	this:RegisterEvent("ACCELERATE_KEYSEND",true);
	this:RegisterEvent("RESET_ALLUI",false);
	this:RegisterEvent("UPDATE_PET_EXTRANUM",false);
	this:RegisterEvent("UNIT_LEVEL",false);
	this:RegisterEvent("PET_EQUIP_ATTR_CHANGE",false)

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("NOTIFY_POP_UITIP",false)
	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK",false);		--??
	this:RegisterEvent("TOGGLE_UPDATE_INFANT",false); --????? ??????

	this:RegisterEvent("FINISH_MISSION",false);
	--m£t biên bài xích nhau
	this:RegisterEvent("ONOPENBIEYEFURCREATE",false)
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)
	this:RegisterEvent("UPDATE_TOY_TIP", false)

	this:RegisterEvent("PLAYER_ENTERING_WORLD", false)
	this:RegisterEvent("NEIDAN_CHIP_UPDATE", false)
	
	this:RegisterEvent("PET_NEIDAN_LIANHUA_UPDATE")
	this:RegisterEvent("UI_COMMAND")
end

function Pet_OnLoad()

	PETSKILL_BUTTONS[1] = Pet_Skill1;
	PETSKILL_BUTTONS[2] = Pet_Skill2;
	PETSKILL_BUTTONS[3] = Pet_Skill3;
	PETSKILL_BUTTONS[4] = Pet_Skill4;
	PETSKILL_BUTTONS[5] = Pet_Skill5;
	PETSKILL_BUTTONS[6] = Pet_Skill6;
	PETSKILL_BUTTONS[7] = Pet_Skill7;
	PETSKILL_BUTTONS[8] = Pet_Skill8;
	PETSKILL_BUTTONS[9] = Pet_Skill9;
	PETSKILL_BUTTONS[10] = Pet_Skill10;
	PETSKILL_BUTTONS[11] = Pet_Skill11;
	PETSKILL_BUTTONS[12] = Pet_Skill12;
	PET_AITYPE[0] = "Nhát Gan";
	PET_AITYPE[1] = "C¦n Th§n";
	PET_AITYPE[2] = "Trung thñc";
	PET_AITYPE[3] = "Nhanh Nh©n";
	PET_AITYPE[4] = "Dûng Mãnh";

	PET_TAB_TEXT = {
		[0] = "Tr.b¸",
		"T.Tin",
		"Thú",
		"KÜ",
		"Khác",
		"MÕch"
	};
	--------------------------
	--zchw
	g_Pet_Head = PetEquip_1;
	g_Pet_Claw = PetEquip_2;
	g_Pet_Body = PetEquip_3;
	g_Pet_Neck = PetEquip_4;
	g_Pet_Charm = PetEquip_5;
	--------------------------

	Pet_chenghao:SetText("Hi®u");

	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_Pet_Frame_UnifiedXPosition	= Pet_Frame : GetProperty("UnifiedXPosition");
	g_Pet_Frame_UnifiedYPosition	= Pet_Frame : GetProperty("UnifiedYPosition");

	-- m¾i b¡t ð¥u hoá tñ ðµng thêm gi¶ công nång tß½ng quan lßþng biªn ð±i
	g_AutoClick_FunList[1] = Pet_Str_Add_Clicked
	g_AutoClick_FunList[2] = Pet_Int_Add_Clicked
	g_AutoClick_FunList[3] = Pet_PF_Add_Clicked
	g_AutoClick_FunList[4] = Pet_Sta_Add_Clicked
	g_AutoClick_FunList[5] = Pet_Dex_Add_Clicked
	g_AutoClick_FunList[6] = Pet_Str_Sub_Clicked
	g_AutoClick_FunList[7] = Pet_Int_Sub_Clicked
	g_AutoClick_FunList[8] = Pet_PF_Sub_Clicked
	g_AutoClick_FunList[9] = Pet_Sta_Sub_Clicked
	g_AutoClick_FunList[10] = Pet_Dex_Sub_Clicked

	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = -1
	g_CloseButton = Pet_Close

end

function Pet_OnEvent(event)
	-- bi¬u hi®n tooltips zchw
	Pet_SetStateTooltip();
	

	if ( event == "TOGLE_PET_PAGE" ) then
		local arg0_cache = nil
		if arg0 ~= nil and tonumber(arg0)~=nil and tonumber(arg0) < PET_MAX_NUMBER and tonumber(arg0) >= 0 then			
			arg0_cache = tonumber(arg0)
		end

		if( this:IsVisible() ) then
			Pet_CloseFunction();
			return
		else
			Pet_Open();
		end
		for i=1,PET_ATTR_COUNT do
			PETATTR[i] = 0;
		end

		if arg0_cache ~= nil then
			PET_CURRENT_SELECT = arg0_cache
		end
		
		Pet_OnShown();
		local nLevel =Player:GetLevel()
		 Pet_Refresh_Page_Button(nLevel)
		return;
	elseif ( event == "UPDATE_PET_PAGE") then
		if(this:IsVisible())then
			Pet_Update();
			if g_NeedTipID == 2 and Player:IsHaveCurrentPet() then
				Pet_CloseFunction()
			    --Pet_FreshManGuide(1, g_NeedTipText, 2)
			    g_NeedTipID = -1
			end
		else
			Pet_Update_NotVisible();
		end

		return;
	elseif( event == "ACCELERATE_KEYSEND" ) then
		Pet_HandleAccKey(arg0);
	elseif ( event == "DELETE_PET" ) then
		if(this:IsVisible())then
			for i=1,PET_ATTR_COUNT do
				PETATTR[i] = 0;
			end
			Pet_Update();
		else
			Pet_Update_NotVisible();
		end
	elseif(event == "RESET_ALLUI")then
		PET_CURRENT_SELECT = 0;
		Pet:SetSelectPetIdx(0);
	elseif(event == "UPDATE_PET_EXTRANUM" or event == "UNIT_LEVEL")then
		local nPetCount = Pet:GetPet_Count()
		local nMaxPetCount = GetMyCurMaxPetCount()
		Pet_List_Text:SetText("Trân Thú"..nPetCount.."/"..nMaxPetCount)--????

		local nShouLanCnt = tonumber(Player:GetData("PET_EXTRANUM"))--????
		if nShouLanCnt>=4 then
			Pet_List_Text_Addition:Disable()
		else
			Pet_List_Text_Addition:Enable()
		end
	-- Tooltips ð±i m¾i  zchw
	elseif(event == "PET_EQUIP_ATTR_CHANGE") then
		Pet_SetStateTooltip();

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		Pet_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		Pet_Frame_On_ResetPos()
    elseif "NOTIFY_POP_UITIP" == event and arg0 == "Pet" then
        g_NeedTipText = tonumber(arg1)
        g_NeedTipID = tonumber(arg2)
        if not this:IsVisible() then
            return
        end
        if g_NeedTipID == 1 and Player:IsHaveCurrentPet() then
            g_NeedTipID = -1
            return
        end
        Pet_FreshManGuide(1, g_NeedTipText, g_NeedTipID)
	elseif (event == "ONOPENBIEYEFURCREATE" and this:IsVisible()) then
		Pet_CloseFunction()
	elseif (event == "MARTIAL_UPDATE" or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		Pet_RefreshWuYiTip()
	end
	
	if event == "UPDATE_TOY_TIP" then
		Pet_RefreshOtherInfoTip()
	end
	
	if event == "PLAYER_ENTERING_WORLD" then
		if this:IsVisible() then
			this:Hide()
		end
		return
	end
	
	if event == "NEIDAN_CHIP_UPDATE" then
		Pet_Refresh_PetTip()
	end
	if  event == "PET_NEIDAN_LIANHUA_UPDATE"  then
		Pet_RefreshNeidanLianhuaTip()
	end
	if event == "UI_COMMAND" and tonumber(arg0) == 201810283 and this:IsVisible() then
		local nIndex = Get_XParam_INT(0)
		local nMainLWdata = Get_XParam_STR(0)
		local nTakeLevel = Pet:GetTakeLevel(nIndex);
		local pos1,pos2,nPetTradeTime,nJinJie,nJinJieLev,nCurNeedExp,nStr,nSpr,nCon,nInt,nDex = string.find(nMainLWdata,"(%w)(%w%w)(%w)(%w%w%w%w%w)(%w%w%w)(%w%w%w)(%w%w%w)(%w%w%w)(%w%w%w)")
		local nJinJieGrade = tonumber(nJinJie);
		local nJinJieLevel = tonumber(nJinJieLev);
		if nTakeLevel < PET_JINJIE_LIMIT_BYTLVL then
			Pet_jieduan:SetText("#{JJKHD_120808_21}");
			Pet_jieduan:SetToolTip("#{JJKHD_120808_35}");
		elseif nJinJieGrade == PET_JINJIELVL_MAXGRADE then
			Pet_jieduan:SetText("#{JJKHD_120808_24}");
			Pet_jieduan:SetToolTip("#{JJKHD_120808_37}");
		elseif nJinJieGrade < PET_JINJIELVL_MAXGRADE then
			if g_NumToStrTable[nJinJieGrade + 1] ~= nil and g_NumToStrTable[nJinJieLevel + 1] ~= nil then
				local szCurJinJieInfo = ScriptGlobal_Format("#{JJKHD_120808_22}", g_NumToStrTable[nJinJieGrade + 1], g_NumToStrTable[nJinJieLevel + 1])
				Pet_jieduan:SetText(szCurJinJieInfo);
			end
			Pet_jieduan:SetToolTip("#{JJKHD_120808_36}");
		end
		local strJinJie = tonumber(nStr);
		local SprJinJie = tonumber(nSpr);
		local DexJinJie = tonumber(nCon);
		local ConJinJie = tonumber(nInt);
		local IntJinJie = tonumber(nDex);
		if(nJinJieGrade > 0 or nJinJieLevel > 0) then
			Pet_Str_jieduan:Show()
			Pet_Nimbus_jieduan:Show()
			Pet_Pet_Dexterity_jieduan:Show()
			Pet_PhysicalStrength_jieduan:Show()
			Pet_Stability_jieduan:Show()

			Pet_Str_jieduan : SetText("+"..tonumber(strJinJie))
			Pet_Nimbus_jieduan : SetText("+"..tonumber(SprJinJie))
			Pet_Pet_Dexterity_jieduan : SetText("+"..tonumber(DexJinJie))
			Pet_PhysicalStrength_jieduan : SetText("+"..tonumber(ConJinJie))
			Pet_Stability_jieduan : SetText("+"..tonumber(IntJinJie))
		else
			Pet_Str_jieduan:Hide()
			Pet_Nimbus_jieduan:Hide()
			Pet_Pet_Dexterity_jieduan:Hide()
			Pet_PhysicalStrength_jieduan:Hide()
			Pet_Stability_jieduan:Hide()
		end
	end
end

function Pet_HandleAccKey(op)
	if(op == "acc_pet") then
		if(this:IsVisible()) then
			Pet_CloseFunction();
			return;
		end

		--b¡t chß¾c thu ðßþc mµt cái Tá Khai trân thú m£t biên chuy®n ki®n.
		arg0 = "-1";
		Pet_OnEvent("TOGLE_PET_PAGE");
	end
end

function Pet_OnShown()
	
	local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	if(selfUnionPos ~= nil) then
		Pet_Frame:SetProperty("UnifiedPosition", selfUnionPos);
	end


	Pet_SelfEquip : SetCheck(0);
	Pet_SelfData : SetCheck(0);
	Pet_Pet : SetCheck(1);
	Pet_Ride : SetCheck(0);
	Pet_Xiulian : SetCheck(0);
	Pet_OtherInfo : SetCheck(0);
	Pet_JingMai : SetCheck(0);
	
	Pet_Client_Button01:SetCheck(1)
	Pet_Client_Button02:SetCheck(0)
	Pet_Client_Button03:SetCheck(0)

	Pet_Accept:Disable();
	Pet_Cancel:Disable();
	Pet_Amend:Disable();
	Pet_Free:Disable();
	Pet_LockPet:Disable();
	Pet_Domesticate:Disable();
	Pet_Feed:Disable();
	Pet_YanShou_Button:Disable();
	Pet_Heti:Disable();
	Pet_Fenli:Disable();
	Pet_Rest:Disable();
	Pet_Campaign:Disable();
	Pet_Str_Addition:Disable();
	Pet_Int_Addition:Disable();
	Pet_Dex_Addition:Disable();
	Pet_PF_Addition:Disable();
	Pet_Sta_Addition:Disable();
	Pet_Str_Subtraction:Disable();
	Pet_Int_Subtraction:Disable();
	Pet_Dex_Subtraction:Disable();
	Pet_PF_Subtraction:Disable();
	Pet_Sta_Subtraction:Disable();
	Pet_Recommend:Disable();
	Pet_Page_Clear();

    g_Pet_Head : SetActionItem(-1);
	g_Pet_Claw : SetActionItem(-1);
	g_Pet_Body : SetActionItem(-1);
	g_Pet_Neck : SetActionItem(-1);
	g_Pet_Charm : SetActionItem(-1);
	
	Pet_Update();


end

function Pet_Page_Clear()
	Pet_Accept:Disable();
	Pet_Cancel:Disable();
	Pet_Amend:Disable();
	Pet_Rest:Disable();
	Pet_Free:Disable();
	Pet_LockPet:Disable();
	Pet_Domesticate:Disable();
	Pet_Feed:Disable();
	Pet_YanShou_Button:Disable();
	Pet_Heti:Disable();
	Pet_Fenli:Disable();
	Pet_Campaign:Disable();
	Pet_Str_Addition:Disable();
	Pet_Int_Addition:Disable();
	Pet_Dex_Addition:Disable();
	Pet_PF_Addition:Disable();
	Pet_Sta_Addition:Disable();
	Pet_Str_Subtraction:Disable();
	Pet_Int_Subtraction:Disable();
	Pet_Dex_Subtraction:Disable();
	Pet_PF_Subtraction:Disable();
	Pet_Sta_Subtraction:Disable();
	Pet_Recommend:Disable();

	Pet_PetName : SetText( "" );
	Pet_PetName : Disable();
	Pet_Type : SetText("");

	Pet_PageHeader : SetText( "#gFF0FA0Trân Thú" );
	Pet_ConsortID : SetText( "" );
	Pet_PetID : SetText( "" );
	Pet_Sex : SetText("");
	Pet_HuanLing : Hide();
	Pet_Life : SetText( "" );
	Pet_Quick_Up_Animate:Hide();
	Pet_Happy : SetText("");
--	Pet_LoyalgGade : SetText( "" );
	Pet_Level : SetText( "" );
	--Pet_Type : SetText( "" );

	-- thanh Không dung hþp ðµ m£t biên, không hi®n th¸ tooltips
	Pet_Ronghedu : SetText("")
	Pet_Ronghedu : Disable()

	Pet_StrAptitude : SetText( "" );
	Pet_PhysicalStrengthAptitude : SetText( "" );
	Pet_DexterityAptitude : SetText( "" );
	Pet_NimbusAptitude : SetText( "" );
	Pet_StabilityAptitude : SetText( "" );
	Pet_Exp : SetText( "" );
	Pet_Blood : SetText( "" );
--	Pet_MP : SetText( "" .. " / " .. "" );
	Pet_Str : SetText( "" );
	--trân thú tiªn giai
	Pet_Str_jieduan : SetText("")
	Pet_Nimbus_jieduan : SetText( "" );
	Pet_Pet_Dexterity_jieduan : SetText( "" );
	Pet_PhysicalStrength_jieduan : SetText( "" );
	Pet_Stability_jieduan : SetText( "" );
	Pet_jieduan : SetText("");
--	Pet_Str : SetProperty("TextColours","tl:FFEFEFEF tr:FFEFEFEF bl:FFEFEFEF br:FFEFEFEF");
	Pet_Nimbus : SetText( "" );
--	Pet_Nimbus : SetProperty("TextColours","tl:FFEFEFEF tr:FFEFEFEF bl:FFEFEFEF br:FFEFEFEF");
	Pet_Dexterity : SetText( "" );
--	Pet_Dexterity : SetProperty("TextColours","tl:FFEFEFEF tr:FFEFEFEF bl:FFEFEFEF br:FFEFEFEF");
	Pet_PhysicalStrength : SetText( "" );
--	Pet_PhysicalStrength : SetProperty("TextColours","tl:FFEFEFEF tr:FFEFEFEF bl:FFEFEFEF br:FFEFEFEF");
	Pet_Stability : SetText( "" );
--	Pet_Stability : SetProperty("TextColours","tl:FFEFEFEF tr:FFEFEFEF bl:FFEFEFEF br:FFEFEFEF");
	Pet_GenGu : SetText( "" );
	Pet_Potential : SetText( "" );
--	Pet_Potential : SetProperty("TextColours","tl:FFEFEFEF tr:FFEFEFEF bl:FFEFEFEF br:FFEFEFEF");
	Pet_PhysicsAttack : SetText( "" );
	Pet_MagicAttack : SetText( "" );
	Pet_PhysicsRecovery : SetText( "" );
	Pet_MagicRecovery : SetText( "" );
	Pet_Miss : SetText( "" );
	Pet_WuXing : SetText( "" );
	Pet_ShootProbability : SetText( "" );
	Pet_CriticalAttack:SetText("");
	Pet_CriticalDefence:SetText("")
	Pet_Growth : SetText("")
	Pet_Lingxing : SetText("")
	Pet_Lingxing_Info:SetText("")
	-------------------------------
	--zchw 44493
	Pet_Growth1 : SetText("")
	Pet_GenGu	: SetToolTip("")
	Pet_WuXing : SetToolTip("")
	Pet_Growth : SetToolTip("")
	Pet_Type : SetToolTip("")
	-------------------------------
	PetAttack_Type : Hide();
	for i=1, PETSKILL_BUTTONS_NUM do
		PETSKILL_BUTTONS[i]:SetActionItem(-1);
	end
	PetFood_Type : Hide();
	Pet_lock : Hide();
	Pet_Model_Protect_Text:SetText( "" );
	PET_POTREMAIN = 0
	Pet_Refresh_ADDSUB_Button();
	Pet_NeedLevel:SetText( "" );
	Pet_Jian : Hide();
	Pet_Peach : Hide();
	Pet_Quality_Text : SetText("")
	--thiªt trí trân thú s¯ lßþng tin tÑc --add by xindefeng
	local nPetCount = Pet:GetPet_Count()
	local nMaxPetCount = GetMyCurMaxPetCount()
	Pet_List_Text:SetText("Trân Thú"..nPetCount.."/"..nMaxPetCount)--????
end

function Pet_ListBox_Selected()

	PETNUM = Pet_List : GetFirstSelectItem();
	local nPetCount = Pet : GetPet_Count();

	if(PETNUM == PET_CURRENT_SELECT) then
		return;
	end

	if(PETNUM < 0 and nPetCount > 0) then
		PETNUM = PET_CURRENT_SELECT;
		return;
	end

	for i=1,PET_ATTR_COUNT do
		PETATTR[i] = 0;
	end

	Pet_Page_Clear();
	Changed_Name_Flag = 0;
	PET_CURRENT_SELECT = PETNUM;
	--PushDebugMessage("PETNUM2="..PETNUM)

	Pet_FakeObject:SetFakeObject("")
	Pet : SetModel(PETNUM);
	Pet_FakeObject:SetFakeObject("My_Pet")
	P372_FitPetCamera(PETNUM)

	Pet_Show_Appoint(PETNUM);

	Pet:NotifySelChange(PETNUM);

	local	tcount = Pet:GetTitleNum(PET_CURRENT_SELECT);
	if(tcount>0)then
		Pet_chenghao:Enable()
	else
		Pet_chenghao:Disable()
	end

	Pet_SetStateTooltip();
	Pet_Refresh_Equip()
end

function Pet_ListBox_RClicked()
	local clkNum = Pet_List : GetClickItem();

	if(clkNum >= 0) then
		Pet:CheckRClick(clkNum);
	end
end

function Pet_Update_NotVisible()
	local nPetCount = Pet : GetPet_Count();
	if nPetCount < 1 then
		PET_CURRENT_SELECT = -1;
		Pet:SetSelectPetIdx(-1);
		return;
	end
	local bSelect = 0;
	local firSel = -1;
	for	i=1, PET_MAX_NUMBER do
		if Pet:IsPresent(i-1) then
			if(firSel == -1)then
				firSel = i-1;
			end
			if( i-1 == PET_CURRENT_SELECT) then
				bSelect = 1;
			end
		end
	end
	--có lña ch÷n ð¯i tßþng Ðích, m¾i tiªn hành lña ch÷n thao tác.
	if bSelect == 1 then
		--do nothing
		
	else
		PET_CURRENT_SELECT = firSel;
		Pet:SetSelectPetIdx(firSel);
	end
end

function Pet_Update()
	Pet_chenghao:Disable()
	Pet_SelfEquip : SetCheck(0);
	Pet_SelfData : SetCheck(0);
	Pet_Pet : SetCheck(1);
	Pet_Ride : SetCheck(0);
	Pet_OtherInfo : SetCheck(0);
	Pet_JingMai : SetCheck(0);
	Pet_FakeObject : Hide()
	local nPetCount = Pet : GetPet_Count();

	local szPetName;

	-- local nIsBaiShou = Pet:GetIsBaiShou()
	-- if(nIsBaiShou == 1) and (nPetCount > 0)then
		-- Pet_Proficient_Text:Show()
		--Pet_Proficient_Text:SetToolTip("1111111")
	-- else
		Pet_Proficient_Text:Hide()
	-- end
	local nShouLanCnt = tonumber(Player:GetData("PET_EXTRANUM"))--????
	if nShouLanCnt>=4 then
		Pet_List_Text_Addition:Disable()
	else
		Pet_List_Text_Addition:Enable()
	end
	Pet_Page_Clear();
	Pet_List : ClearListBox();
	if nPetCount < 1 then
		PET_CURRENT_SELECT = -1;
		Pet:SetSelectPetIdx(-1);
		--zchw
		OneKeyUnEquip:Disable();
		Pet_Neidan_Lianhua_Mask:Hide() --?????
		Pet_Neidan_Lianhua:Hide()
		return;
	end

	local bSelect = 0;
	local firSel = -1;
	for	i=1, PET_MAX_NUMBER do
		if Pet:IsPresent(i-1) then
			if(firSel == -1)then
				firSel = i-1;
			end
			szPetName = Pet : GetPetList_Appoint(i-1);


			if(Pet : GetIsFighting(i-1)) then
				Pet_List : AddItem(szPetName, i-1,"FF0A9605");
			--	PushDebugMessage("i1="..PETNUM)
			elseif (Pet:GetIsPossession(i-1)) then
				Pet_List : AddItem(szPetName, i-1,"FF996699");
			else
				Pet_List : AddItem(szPetName, i-1);
			end
			if( i-1 == PET_CURRENT_SELECT) then
				bSelect = 1;
			end
			--n½i này phäi có nhß v§y 2 câu, nªu không xäy ra sai.
			Pet_DisableAddButton();
			Pet_DisableSubButton();
		end
	end
	local tcount = 0;
	--có lña ch÷n ð¯i tßþng Ðích, m¾i tiªn hành lña ch÷n thao tác.
	
	if bSelect == 1 then
		Pet_List : SetItemSelectByItemID(PET_CURRENT_SELECT);
		Pet_FakeObject : Show()
		Pet_FakeObject:SetFakeObject("")
		Pet:SetModel(PET_CURRENT_SELECT)
		Pet_FakeObject:SetFakeObject("My_Pet")
		P372_FitPetCamera(PET_CURRENT_SELECT)
		Pet_Show_Appoint(PET_CURRENT_SELECT);
		tcount = Pet:GetTitleNum(PET_CURRENT_SELECT);
		if(tcount>0)then
			Pet_chenghao:Enable()
		end
	else
		PET_CURRENT_SELECT = firSel;
		if(firSel == -1)then
			Pet:SetSelectPetIdx(-1);
			--zchw
			OneKeyUnEquip:Disable();
			return;
		end
		Pet_List : SetItemSelectByItemID(PET_CURRENT_SELECT);
		Pet_FakeObject : Show()
		Pet_FakeObject:SetFakeObject("")
		Pet:SetModel(PET_CURRENT_SELECT)
		Pet_FakeObject:SetFakeObject("My_Pet")
		P372_FitPetCamera(PET_CURRENT_SELECT)
		Pet_Show_Appoint(PET_CURRENT_SELECT);
		tcount = Pet:GetTitleNum(PET_CURRENT_SELECT);
		if(tcount>0)then
			Pet_chenghao:Enable()
		end
	end

	if PET_CURRENT_SELECT > PET_MAX_NUMBER then
		PET_CURRENT_SELECT = PET_MAX_NUMBER;
	end

	Pet_PetName:SetProperty("DefaultEditBox", "False");
	local strNeedLevel;
	local strNeedLevelColor;
	local nTakeLevel = Pet:GetTakeLevel(PET_CURRENT_SELECT );
	local nTakeLevel_BaiShou = nTakeLevel
	if nTakeLevel > Player:GetData("LEVEL") then
		strNeedLevelColor="#cFF0000"
	else
		strNeedLevelColor="#c00FF00"
	end
	strNeedLevel = strNeedLevelColor..tostring(nTakeLevel).." c¤p#W mang theo"
	Pet_NeedLevel:SetText( strNeedLevel );
end

--zchw
function PetEquip_Equip_Click(num, type)
	if num == 1 then
		if type == 1 then
			g_Pet_Head : DoAction();
		elseif type == 0 then
			g_Pet_Head : DoSubAction();
		end
	elseif num == 2 then
		if type == 1 then
			g_Pet_Claw : DoAction();
		elseif type == 0 then
			g_Pet_Claw : DoSubAction();
		end
	elseif num == 3 then
		if type == 1 then
			g_Pet_Body : DoAction();
		elseif type == 0 then
			g_Pet_Body : DoSubAction();
		end
	elseif num == 4 then
		if type == 1 then
			g_Pet_Neck : DoAction();
		elseif type == 0 then
			g_Pet_Neck : DoSubAction();
		end
	elseif num == 5 then
		if type == 1 then
			g_Pet_Charm : DoAction();
		elseif type == 0 then
			g_Pet_Charm : DoSubAction();
		end
	end
end

--zchw
function Pet_Refresh_Equip()
	--  thanh Không cái nút bi¬u hi®n ð° tiêu
	g_Pet_Head : SetActionItem(-1);
	g_Pet_Claw : SetActionItem(-1);
	g_Pet_Body : SetActionItem(-1);
	g_Pet_Neck : SetActionItem(-1);
	g_Pet_Charm : SetActionItem(-1);

	local ActionClaw = EnumAction(g_PetEquipPointNum*PET_CURRENT_SELECT, "my_pet_equip")
	local ActionHead = EnumAction(g_PetEquipPointNum*PET_CURRENT_SELECT + 1, "my_pet_equip")
	local ActionBody = EnumAction(g_PetEquipPointNum*PET_CURRENT_SELECT + 2, "my_pet_equip")
	local ActionNeck = EnumAction(g_PetEquipPointNum*PET_CURRENT_SELECT + 3, "my_pet_equip")
	local ActionCharm = EnumAction(g_PetEquipPointNum*PET_CURRENT_SELECT + 4, "my_pet_equip")
--	PushDebugMessage("PET_CURRENT_SELECT="..PET_CURRENT_SELECT)
--    PushDebugMessage("1="..ActionHead : GetID().." 2="..ActionClaw : GetID().." 3="..ActionBody : GetID().." 4="..ActionNeck : GetID().." 5="..ActionCharm : GetID())
	g_Pet_Head : SetActionItem(ActionHead : GetID());
	g_Pet_Claw : SetActionItem(ActionClaw : GetID());
	g_Pet_Body : SetActionItem(ActionBody : GetID());
	g_Pet_Neck : SetActionItem(ActionNeck : GetID());
	g_Pet_Charm : SetActionItem(ActionCharm : GetID());

end

--zchw
function Pet_SetStateTooltip()

	-- nh§n ðßþc trÕng thái thuµc tính
	local iIceAttack  		= Pet:GetData( "ATTACKCOLD" );
	local iFireAttack 		= Pet:GetData( "ATTACKFIRE" );
	local iThunderAttack	= Pet:GetData( "ATTACKLIGHT" );
	local iPoisonAttack		= Pet:GetData( "ATTACKPOISON" );

	local iIceDefine  		= Pet:GetData( "DEFENCECOLD" );
	local iFireDefine 		= Pet:GetData( "DEFENCEFIRE" );
	local iThunderDefine	= Pet:GetData( "DEFENCELIGHT" );
	local iPoisonDefine		= Pet:GetData( "DEFENCEPOISON" );

	local iIceResistOther	= Pet:GetData( "RESISTOTHERCOLD" );
	local iFireResistOther= Pet:GetData( "RESISTOTHERFIRE" );
	local iThunderResistOther	= Pet:GetData( "RESISTOTHERLIGHT" );
	local iPoisonResistOther= Pet:GetData( "RESISTOTHERPOISON" );

	Pet_IceFastness:SetToolTip("Bång công:"..tostring(iIceAttack).."#rKháng Bång: "..tostring(iIceDefine).."#rGiäm kháng Bång: "..tostring(iIceResistOther) );
	Pet_FireFastness:SetToolTip("Höa công:"..tostring(iFireAttack).."#rKháng Höa: "..tostring(iFireDefine).."#rGiäm kháng Höa: "..tostring(iFireResistOther) );
	Pet_ThunderFastness:SetToolTip("Huy«n công:"..tostring(iThunderAttack).."#rKháng Huy«n: "..tostring(iThunderDefine).."#rGiäm kháng Huy«n: "..tostring(iThunderResistOther) );
	Pet_PoisonFastness:SetToolTip("Ðµc công:"..tostring(iPoisonAttack).."#rKháng Ðµc: "..tostring(iPoisonDefine).."#rGiäm kháng Ðµc: "..tostring(iPoisonResistOther) );

end

function PetArrTabe(nIndex)
	local petGUID_H,petGUID_L = DataPool:PetGetID(nIndex)
	if petGUID_H <= 0  or petGUID_L <= 0 then
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "AskExtraPetData" )
		Set_XSCRIPT_ScriptID(900009)
		Set_XSCRIPT_Parameter(0, petGUID_H);	
		Set_XSCRIPT_Parameter(1, petGUID_L);	
		Set_XSCRIPT_Parameter(2, nIndex);	
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()		
	
	
	
end


function Pet_Show_Appoint(nIndex)

	local i;

	if(not (Pet:IsPresent(nIndex)) ) then
		return;
	end
	
	
	Pet:SetSelectPetIdx(nIndex);
	PetArrTabe(nIndex)
	Pet_Accept:Disable();
	Pet_Cancel:Disable();
	Pet_Amend:Enable();
	Pet_Rest:Enable();
	Pet_Free:Enable();
	Pet_LockPet:Enable();
	Pet_Domesticate:Enable();
	Pet_Feed:Enable();
	Pet_YanShou_Button:Enable();
	Pet_Heti:Enable();
	Pet_Fenli:Enable();
	Pet_Campaign:Enable();

	Pet_Str_Addition:Disable();
	Pet_Int_Addition:Disable();
	Pet_Dex_Addition:Disable();
	Pet_PF_Addition:Disable();
	Pet_Sta_Addition:Disable();
	Pet_Str_Subtraction:Disable();
	Pet_Int_Subtraction:Disable();
	Pet_Dex_Subtraction:Disable();
	Pet_PF_Subtraction:Disable();
	Pet_Sta_Subtraction:Disable();
	Pet_Peach:Show();

	local effectStr = ""

	for i=1, PETSKILL_BUTTONS_NUM do
		PETSKILL_BUTTONS[i]:SetActionItem(-1);
	end

 	local strName = Pet:GetAIType(nIndex);

	local strAI;
	if(strName>4 or strName <0) then
		strAI = "Sai l¥m";
	else
		strAI =	PET_AITYPE[strName];
	end

	local strName2 = ""
 	strName,strName2 = Pet:GetName(nIndex);

	local nEra, strTypeName = Pet:GetPetTypeName(nIndex);
 	if( 1 == nEra ) then
 	    strName2 = "Ð¶i thÑ 2"..strTypeName
 	end


 	Pet_PageHeader : SetText("#gFF0FA0"..strName2);
 	Pet_Type :SetText("#gFF8E92"..strAI);
 	Changed_Name = Pet_PetName : GetText();

 	if(PlayerPackage:IsPetLock(nIndex) == 1) then
	 	Pet_lock : Show();

	 	local nUnlockElapsedTime = PlayerPackage:GetPUnlockElapsedTime_Pet(nIndex);
	 	if( nUnlockElapsedTime ==0) then
	 		Pet_lock : SetProperty("Image","set:UIIcons image:Icon_Lock");
	 		Pet_lock : SetToolTip ("Ðã khóa");
	 	else
	 		local strLeftTime = g_GetUnlockingStr(nUnlockElapsedTime);
	 		Pet_lock : SetProperty("Image","set:CommonFrame6 image:NewLock");
	 		Pet_lock : SetToolTip (strLeftTime);
	 	end

	else
	 	Pet_lock : Hide();
 end

  if(PlayerPackage:IsGoodsProtect_Pet(nIndex) == 1) then
	 	Pet_Model_Protect_Text : Show();
	 	Pet_Model_Protect_Text : SetText( "#{GDWPBH_090507_4}" );
	else
	 	Pet_Model_Protect_Text : Hide();
  end


--	if Changed_Name_Flag == 1 then
--		Pet_PetName : SetText( strName );
	if Changed_Name ~= strName and Changed_Name ~= "" then
		Pet_PetName : Enable();
--		PET_ORIGINAL_NAME = strName;
	else
		Pet_PetName : Enable();
		Pet_PetName : SetText( strName );
		Pet_PetName : SetProperty("ClearOffset" ,"True" )
	end

--	Pet_PageHeader : SetText( strAI .. strName2 );

	strName,strName2,sex = Pet : GetID(nIndex);
	Pet_PetID : SetText( "ID: "..strName2 );


	strName = Pet : GetConsort(nIndex);
	if(strName == "00000000") then
		strName = "";
	end;
	Pet_ConsortID : SetText( "ID bÕn ð¶i: "..strName );

	if(sex == 1) then
		Pet_Sex:SetText("Ðñc")
	else
		Pet_Sex:SetText("Cái")
	end
	local nGeneration  = Pet : GetGeneration(nIndex)
	if nGeneration ~= nil and nGeneration >= 100 then
		Pet_Sex:SetText("#{RXZS_XML_35}")
	end

	--hoan linh
	-- local nHuanlingId = Pet:GetHuanlingIdByIndex(nIndex)
	-- if nHuanlingId >= 0 then
		-- local strName = Pet:Lua_GetPetHuanLingInfo(nHuanlingId, "Name")
		-- local strStyle = Pet:Lua_GetPetHuanLingInfo(nHuanlingId, "ExText")
		-- Pet_HuanLing : SetText("#{ZSHP_180814_05}")
		-- Pet_HuanLing : SetToolTip(ScriptGlobal_Format("#{ZSHP_180814_06}", strName, strStyle))
		-- Pet_HuanLing : Show()
	-- end
	
	local strNeedLevelColor = ""
	local nTakeLevel = Pet:GetTakeLevel(nIndex)	
	if nTakeLevel > Player:GetData("LEVEL") then
		strNeedLevelColor = "#cFF0000"
	else
		strNeedLevelColor = "#c00FF00"
	end
	local strNeedLevel = strNeedLevelColor..tostring( nTakeLevel ).." c¤p#W mang theo";
	Pet_NeedLevel:SetText( strNeedLevel );
	
	-- local nQuality = Pet:GetPetQuality(nIndex );
	-- if nQuality > 0 and nQuality <= 7 then
		-- Pet_Quality_Text:SetText( g_Quality_Str[nQuality]  )
	-- end

	local iLife = Pet:GetNaturalLife(nIndex)
	Pet_Life:SetText("Th÷ m®nh: "..tostring(iLife))
	
	local iLevel = Pet:GetLevel(nIndex)
	Pet_Level:SetText("  C¤p: "..tostring(iLevel))

	local iHappy = Pet:GetHappy(nIndex)
	Pet_Happy:SetText("Hoan hÖ: "..tostring(iHappy))

	local iLingXing = Pet:GetLixing(nIndex)
	Pet_Lingxing:SetText("#{RXZS_XML_28}"..tostring(iLingXing))

	
	local iLingXing_Percent = Pet:GetPercent_Lx(nIndex)
	if tonumber(iLingXing_Percent) ~= nil and tonumber(iLingXing_Percent) > 0 then
		local strRate = string.format("%0.1f" , iLingXing_Percent / 10.0)
		Pet_Lingxing_Info:SetText("#cFF00FF(+"..strRate.."%)")
	end
	-- strName = Pet : GetFitValue(nIndex);
	Pet_Ronghedu : SetText( "#{ZSHT_XML_04}:".."10" );
	Pet_Ronghedu : Enable()
	-- chú ý, phäi ðem ngµ tính ð£t · cu¯i cùng, b·i vì m£t sau tính toán trân thú mµt b§c thuµc tính thêm thành th¶i ði¬m mu¯n dùng ðªn, h½n næa trñc tiªp dùng  strName

	local iSavvy = Pet:GetSavvy(nIndex)
	Pet_WuXing:SetText("Ngµ tính: "..tostring(iSavvy))
	Pet_WuXing:SetToolTip("#{INTERFACE_XML_733}")

	strName = Pet : GetStrAptitude(nIndex);
	if(WuXingTbl[iSavvy])then
		strName = (WuXingTbl[iSavvy].color)..strName..ShowColor.."(+"..(WuXingTbl[iSavvy].per)..")";
	end
	if (Pet:GetIsPossession(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(9)
		Pet_StrAptitude:SetText( strName.."#G(+"..tostring(effectStr)..")" )
		if(WuXingTbl[iSavvy])then
			Pet_StrAptitude:SetToolTip("#{YSSJ_140818_59}")
			Pet_StrAptitude_Text:SetToolTip("#{YSSJ_140818_59}")
		else
			Pet_StrAptitude:SetToolTip("#{YSSJ_140818_103}")
			Pet_StrAptitude_Text:SetToolTip("#{YSSJ_140818_103}")
		end
	else
		Pet_StrAptitude:SetText( strName )
		Pet_StrAptitude:SetToolTip("")
		Pet_StrAptitude_Text:SetToolTip("")
	end
	
	strName = Pet : GetIntAptitude(nIndex);
	if(WuXingTbl[iSavvy])then
		strName = (WuXingTbl[iSavvy].color)..strName..ShowColor.."(+"..(WuXingTbl[iSavvy].per)..")";
	end

	if (Pet:GetIsPossession(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(10)
		Pet_NimbusAptitude:SetText( strName.."#G(+"..tostring(effectStr)..")"  )
		if(WuXingTbl[iSavvy])then
			Pet_NimbusAptitude:SetToolTip("#{YSSJ_140818_60}")
			Pet_NimbusAptitude_Text:SetToolTip("#{YSSJ_140818_60}")
		else
			Pet_NimbusAptitude:SetToolTip("#{YSSJ_140818_104}")
			Pet_NimbusAptitude_Text:SetToolTip("#{YSSJ_140818_104}")
		end
	else
		Pet_NimbusAptitude:SetText( strName )
		Pet_NimbusAptitude:SetToolTip("")
		Pet_NimbusAptitude_Text:SetToolTip("")
	end
	
	strName = Pet : GetPFAptitude(nIndex);
	if(WuXingTbl[iSavvy])then
		strName = (WuXingTbl[iSavvy].color)..strName..ShowColor.."(+"..(WuXingTbl[iSavvy].per)..")";
	end

	if (Pet:GetIsPossession(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(11)
		Pet_PhysicalStrengthAptitude:SetText( strName.."#G(+"..tostring(effectStr)..")" )
		if(WuXingTbl[iSavvy])then
			Pet_PhysicalStrengthAptitude:SetToolTip("#{YSSJ_140818_61}")
			Pet_PhysicalStrengthAptitude_Text:SetToolTip("#{YSSJ_140818_61}")
		else
			Pet_PhysicalStrengthAptitude:SetToolTip("#{YSSJ_140818_105}")
			Pet_PhysicalStrengthAptitude_Text:SetToolTip("#{YSSJ_140818_105}")
		end
	else
		Pet_PhysicalStrengthAptitude:SetText( strName )
		Pet_PhysicalStrengthAptitude:SetToolTip("")
		Pet_PhysicalStrengthAptitude_Text:SetToolTip("")
	end

	strName = Pet : GetStaAptitude(nIndex);
	if(WuXingTbl[iSavvy])then
		strName = (WuXingTbl[iSavvy].color)..strName..ShowColor.."(+"..(WuXingTbl[iSavvy].per)..")";
	end

	if (Pet:GetIsPossession(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(12)
		Pet_StabilityAptitude:SetText( strName.."#G(+"..tostring(effectStr)..")" )
		if(WuXingTbl[iSavvy])then
			Pet_StabilityAptitude:SetToolTip("#{YSSJ_140818_62}")
			Pet_StabilityAptitude_Text:SetToolTip("#{YSSJ_140818_62}")
		else
			Pet_StabilityAptitude:SetToolTip("#{YSSJ_140818_106}")
			Pet_StabilityAptitude_Text:SetToolTip("#{YSSJ_140818_106}")
		end
	else
		Pet_StabilityAptitude:SetText( strName )
		Pet_StabilityAptitude:SetToolTip("")
		Pet_StabilityAptitude_Text:SetToolTip("")
	end

	strName = Pet : GetDexAptitude(nIndex);
	if(WuXingTbl[iSavvy])then
		strName = (WuXingTbl[iSavvy].color)..strName..ShowColor.."(+"..(WuXingTbl[iSavvy].per)..")";
	end

	if (Pet:GetIsPossession(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(13)
		Pet_DexterityAptitude:SetText( strName.."#G(+"..tostring(effectStr)..")" )
		if(WuXingTbl[iSavvy])then
			Pet_DexterityAptitude:SetToolTip("#{YSSJ_140818_63}")
			Pet_FootworkAptitude_Text:SetToolTip("#{YSSJ_140818_63}")
		else
			Pet_DexterityAptitude:SetToolTip("#{YSSJ_140818_107}")
			Pet_FootworkAptitude_Text:SetToolTip("#{YSSJ_140818_107}")
		end
	else
		Pet_DexterityAptitude:SetText( strName )
		Pet_DexterityAptitude:SetToolTip("")
		Pet_FootworkAptitude_Text:SetToolTip("")
	end
	
	
	-- end
	
	local iExp, iLevelUpExp = Pet:GetExp(nIndex)
	Pet_Exp:SetText("EXP: "..tostring(iExp) .."/"..tostring(iLevelUpExp))
	
	local iHP = Pet:GetHP(nIndex)
	local iMaxHP = Pet:	GetMaxHP(nIndex);
	if (Pet:GetIsFighting(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(0)
		Pet_Blood:SetText( "Huyªt: "..tostring(iHP) .."/".. tostring(iMaxHP).."#G(+"..tostring(effectStr)..")" )
		Pet_Blood:SetToolTip("#{YSSJ_140818_64}")
	else
		Pet_Blood:SetText("Huyªt: "..tostring(iHP) .."/".. tostring(iMaxHP))
		Pet_Blood:SetToolTip("")
	end
	
	
	

	local iStr = Pet:GetStr(nIndex)
	Pet_Str:SetText(tostring(iStr) + PETATTR[1])
	
	local iSpr = Pet:GetInt(nIndex)
	Pet_Nimbus:SetText(tostring(iSpr) + PETATTR[2])
	
	local iCon = Pet:GetPF(nIndex)
	Pet_PhysicalStrength:SetText(tostring(iCon) + PETATTR[4])
	
	local iInt = Pet:GetSta(nIndex)
	Pet_Stability:SetText(tostring(iInt) + PETATTR[5])
	
	local iDex = Pet:GetDex(nIndex)
	Pet_Dexterity:SetText(tostring(iDex) + PETATTR[3])
	
	local iGenGu = Pet:GetBasic(nIndex)
	Pet_GenGu:SetText("Cån c¯t: "..tostring(iGenGu))
	Pet_GenGu:SetToolTip("#{INTERFACE_XML_287}")
	
	if(Pet : GetIsFighting(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(7)
		Pet_CriticalAttack : SetText( tostring(Pet:GetCriticalAttack(nIndex)).."#G(+"..tostring(effectStr)..")"   )
		Pet_CriticalAttack:SetToolTip("#{YSSJ_140818_71}")
		Pet_CriticalAttack_Text:SetToolTip("#{YSSJ_140818_71}")
	else
		Pet_CriticalAttack:SetText( Pet:GetCriticalAttack(nIndex)  )
		Pet_CriticalAttack:SetToolTip("")
		Pet_CriticalAttack_Text:SetToolTip("")
	end
	if(Pet : GetIsFighting(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(8)
		Pet_CriticalDefence : SetText(tostring(Pet:GetCriticalDefence(nIndex)).."#G(+"..tostring(effectStr)..")" )
		Pet_CriticalDefence:SetToolTip("#{YSSJ_140818_72}")
		Pet_CriticalDefence_Text:SetToolTip("#{YSSJ_140818_72}")
	else
		Pet_CriticalDefence : SetText(Pet:GetCriticalDefence(nIndex) )
		Pet_CriticalDefence:SetToolTip("")
		Pet_CriticalDefence_Text:SetToolTip("")
	end
	
	
	
	
	local iPotential = Pet:GetPotential(nIndex)
	local Sum_Attr = 0
	for i=1,PET_ATTR_COUNT do
		Sum_Attr = Sum_Attr + PETATTR[i]
	end
	
	--xu¤t hi®n loÕi tình hu¯ng này là
	if iPotential - Sum_Attr < 0 then
		PET_POTREMAIN = 0 
	 for i=1,PET_ATTR_COUNT do
			PETATTR[i] = 0
	 end
	else
		PET_POTREMAIN = iPotential - Sum_Attr
	end

	Pet_Potential:SetText(PET_POTREMAIN)
	Pet_Refresh_ADDSUB_Button()
	
	local iPhysicsAttack = Pet:GetPhysicsAttack(nIndex)
	if (Pet:GetIsFighting(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(1)
		Pet_PhysicsAttack : SetText( tostring(iPhysicsAttack).."#G(+"..tostring(effectStr)..")" )
		Pet_PhysicsAttack:SetToolTip("#{YSSJ_140818_65}")
		Pet_PhysicsAttack_Text:SetToolTip("#{YSSJ_140818_65}")
	else
		Pet_PhysicsAttack:SetText(tostring(iPhysicsAttack))
		Pet_PhysicsAttack:SetToolTip("")
		Pet_PhysicsAttack_Text:SetToolTip("")
	end
	
	
	local iMagicAttack = Pet:GetMagicAttack(nIndex)
	if (Pet:GetIsFighting(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(2)
		Pet_MagicAttack : SetText( iMagicAttack.."#G(+"..tostring(effectStr)..")" )
		Pet_MagicAttack:SetToolTip("#{YSSJ_140818_66}")
		Pet_MagicAttack_Text:SetToolTip("#{YSSJ_140818_66}")
	else
		Pet_MagicAttack:SetText(tostring(iMagicAttack))
	end
	
	
	
	local iPhysicsDefence = Pet:GetPhysicsRecovery(nIndex)
	if (Pet:GetIsFighting(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(3)
		Pet_PhysicsRecovery:SetText( iPhysicsDefence.."#G(+"..tostring(effectStr)..")" )
		Pet_PhysicsRecovery:SetToolTip("#{YSSJ_140818_67}")
		Pet_PhysicsRecovery_Text:SetToolTip("#{YSSJ_140818_67}")
	else
		Pet_PhysicsRecovery:SetText(tostring(iPhysicsDefence))
		Pet_PhysicsRecovery:SetToolTip("")
		Pet_PhysicsRecovery_Text:SetToolTip("")
	end
	
	
	local iMagicDefence = Pet:GetMagicRecovery(nIndex)
	if(Pet : GetIsFighting(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(4)
		Pet_MagicRecovery:SetText( tostring(iMagicDefence).."#G(+"..tostring(effectStr)..")" )
		Pet_MagicRecovery:SetToolTip("#{YSSJ_140818_68}")
		Pet_MagicRecovery_Text:SetToolTip("#{YSSJ_140818_68}")
	else
		Pet_MagicRecovery:SetText( tostring(iMagicDefence) )
		Pet_MagicRecovery:SetToolTip("")
		Pet_MagicRecovery_Text:SetToolTip("")
	end



	local iGrowRate = Pet:GetGrowRate(nIndex);

	Pet_Growth1:SetText("#{ZS_CZL}")	
	Pet_Growth:SetToolTip("#{INTERFACE_XML_986}")
	Pet_Growth:SetText("#GChßa rõ")
	local nGrowLevel = Pet:GetPetGrowLevel(nIndex, tonumber(iGrowRate))
	local strTbl = {"S½ C¤p", "Xu¤t S¡c", "Ki®t Xu¤t", "Trác Vi®t", "Toàn MÛ"}
	
	if nGrowLevel >= 0 then
		nGrowLevel = nGrowLevel + 1
		local nGrowRate = Pet:GetGrowRate(nIndex)
		if strTbl[nGrowLevel] ~= nil then
			Pet_Growth : SetText("#G"..strTbl[nGrowLevel]..nGrowRate)
		end
	end

	--Thi¬m T¸ dçn
	local iMiss = Pet:GetMiss(nIndex)
	if(Pet : GetIsFighting(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(5)
		Pet_Miss : SetText( tostring(iMiss).."#G(+"..tostring(effectStr)..")" )
		Pet_Miss:SetToolTip("#{YSSJ_140818_69}")
		Pet_Miss_Text:SetToolTip("#{YSSJ_140818_69}")
	else
		Pet_Miss : SetText( tostring(iMiss) )
		Pet_Miss:SetToolTip("")
		Pet_Miss_Text:SetToolTip("")
	end

	--M®nh Trung dçn
	local iHit = Pet:GetShootProbability(nIndex)
	if(Pet : GetIsFighting(nIndex)) and DataPool:GetPlayerMission_DataRound(315) > 0 then
		effectStr = DataPool:GetPetMasterTotalEffectValue(6)
		Pet_ShootProbability : SetText( iHit.."#G(+"..tostring(effectStr)..")"  )
		Pet_ShootProbability:SetToolTip("#{YSSJ_140818_70}")
		Pet_ShootProbability_Text:SetToolTip("#{YSSJ_140818_70}")
	else
		Pet_ShootProbability : SetText( iHit)
		Pet_ShootProbability:SetToolTip("")
		Pet_ShootProbability_Text:SetToolTip("")
	end
	local strTip, strIcon = Pet:GetAttackTrait(nIndex)
	if strIcon ~= "" then
		PetAttack_Type : SetProperty( "Image", "set:Button6 image:"..strIcon )
		PetAttack_Type:SetToolTip(strTip)
		PetAttack_Type:Show()
	end
	
	local SumPetSkill = GetActionNum("petskill");
	local k=1;
	local i=1;


	while i <= PETSKILL_BUTTONS_NUM do
		local theSkillAction = Pet:EnumPetSkill( nIndex, i-1, "petskill");
		i = i + 1;
		if theSkillAction:GetID() ~= 0 then

			PETSKILL_BUTTONS[k]:SetActionItem(theSkillAction:GetID());
			k = k+1;

--		if( (theSkillAction : GetPetSkillOwner() == nIndex) and (k <= PETSKILL_BUTTONS_NUM ) ) then
--			PETSKILL_BUTTONS[k]:SetActionItem(theSkillAction:GetID());

--			k = k + 1;
--		else
--			PETSKILL_BUTTONS[i]:SetActionItem(-1);
		end

--	PETSKILL_DESC[i]:SetText(theSkillAction:GetName());
	end

	-- trân thú trang b¸  zchw
	----------------------------------------
	Pet_Refresh_Equip();
	if Pet:IsPetHaveEquip(nIndex) == 1 then
		OneKeyUnEquip:Enable();
	else
		OneKeyUnEquip:Disable();
	end
	---------------------------------------

	if (Pet:GetIsPossession(nIndex)) then
		Pet_Heti:Hide()
		Pet_Fenli:Show()
	else
		Pet_Fenli:Hide()
		Pet_Heti:Show()
	end

	if(Pet : GetIsFighting(nIndex)) then
		Pet_Campaign : Hide();
		Pet_Rest : Show();

	else
		Pet_Rest : Hide();
		Pet_Campaign : Show();

	end

	local food = Pet : GetFoodType(nIndex);
	local strFoodName = ""
	local strFoodType = ""

	if(food >= 1000) then
		strFoodName = strFoodName .. g_PetFoodType1[1];
		strFoodType = strFoodType .. g_PetFoodType2[1];
		food = food - 1000;
		if food > 0 then
			strFoodName = strFoodName .. ",";
			strFoodType = strFoodType .. ",";
		end
	end
	if(food >= 100) then
		strFoodName = strFoodName .. g_PetFoodType1[2];
		strFoodType = strFoodType .. g_PetFoodType2[2];
		food = food - 100;
		if food > 0 then
			strFoodName = strFoodName .. ",";
			strFoodType = strFoodType .. ",";
		end
	end
	if(food >= 10) then
		strFoodName = strFoodName .. g_PetFoodType1[3];
		strFoodType = strFoodType .. g_PetFoodType2[3];
		food = food - 10;
		if food > 0 then
			strFoodName = strFoodName .. ",";
			strFoodType = strFoodType .. ",";
		end
	end

	if(food >= 1) then
		strFoodName = strFoodName .. g_PetFoodType1[4];
		strFoodType = strFoodType .. g_PetFoodType2[4];
	end
	local strToShow = "";
	strToShow = ScriptGlobal_Format("#{XSLC_121220_10}", strFoodName, strFoodType)
	PetFood_Type : Show();
	PetFood_Type : SetToolTip( strToShow );

	Pet_Jian : Show();

	if( PET_POTREMAIN + PETATTR[1] + PETATTR[2] + PETATTR[3] + PETATTR[4] + PETATTR[5]  >0 ) then
		Pet_Recommend:Enable();
	else
		Pet_Recommend:Disable();
	end

	-- local isLock = Pet : GetExpLock(nIndex);
	-- if isLock == 1 then
		-- Pet_Exp_LevelUpLock_Opening:Hide()
		-- Pet_Exp_LevelUpLock_Locked:SetToolTip("#{ZSSJ_20240918_9}")
		-- Pet_Exp_LevelUpLock_Locked:Show()
	-- else
		-- Pet_Exp_LevelUpLock_Opening:Show()
		-- Pet_Exp_LevelUpLock_Opening:SetToolTip("#{ZSSJ_20240918_1}")
		-- Pet_Exp_LevelUpLock_Locked:Hide()
	-- end
end

function Pet_Str_Add_Clicked()
	if( PET_POTREMAIN >0 ) then
		g_IsRecmmend = 0
		PETATTR[1] = PETATTR[1] +1;
		PET_POTREMAIN = PET_POTREMAIN - 1;
		Pet_Potential : SetText( PET_POTREMAIN );
--		Pet_Potential : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_Str : SetText( Pet_Str : GetText() + 1 );
--		Pet_Str : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
	Pet_Str_Subtraction:Enable()
	end
	if( PET_POTREMAIN <=0 ) then
--		Pet_Str_Addition:Disable();
		Pet_DisableAddButton();
	end
end

function Pet_Int_Add_Clicked()
	if( PET_POTREMAIN >0 ) then
		g_IsRecmmend = 0
		PETATTR[2] = PETATTR[2] +1;
		PET_POTREMAIN = PET_POTREMAIN - 1;
		Pet_Potential : SetText( PET_POTREMAIN );
--		Pet_Potential : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_Nimbus : SetText( Pet_Nimbus : GetText() + 1 );
--		Pet_Nimbus : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_Int_Subtraction:Enable();
	end
	if( PET_POTREMAIN <=0 ) then
--		Pet_Int_Addition:Disable();
		Pet_DisableAddButton();
	end
end

function Pet_Dex_Add_Clicked()
	if( PET_POTREMAIN >0 ) then
		g_IsRecmmend = 0
		PETATTR[3] = PETATTR[3] +1;
		PET_POTREMAIN = PET_POTREMAIN - 1;
		Pet_Potential : SetText( PET_POTREMAIN );
--		Pet_Potential : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_Dexterity : SetText( Pet_Dexterity : GetText() + 1 );
--		Pet_Dexterity : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_Dex_Subtraction:Enable();
	end
	if( PET_POTREMAIN <=0 ) then
--		Pet_Dex_Addition:Disable();
		Pet_DisableAddButton();
	end
end

function Pet_PF_Add_Clicked()
	if( PET_POTREMAIN >0 ) then
		g_IsRecmmend = 0
		PETATTR[4] = PETATTR[4] +1;
		PET_POTREMAIN = PET_POTREMAIN - 1;
		Pet_Potential : SetText( PET_POTREMAIN );
--		Pet_Potential : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_PhysicalStrength : SetText( Pet_PhysicalStrength : GetText() + 1 );
--		Pet_PhysicalStrength : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_PF_Subtraction:Enable();
	end
	if( PET_POTREMAIN <=0 ) then
--		Pet_PF_Addition:Disable();
		Pet_DisableAddButton();
	end
end

function Pet_Sta_Add_Clicked()
	if( PET_POTREMAIN >0 ) then
		g_IsRecmmend = 0
		PETATTR[5] = PETATTR[5] +1;
		PET_POTREMAIN = PET_POTREMAIN - 1;
		Pet_Potential : SetText( PET_POTREMAIN );
--		Pet_Potential : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_Stability : SetText( Pet_Stability : GetText() + 1 );
--		Pet_Stability : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_Sta_Subtraction:Enable();
	end
	if( PET_POTREMAIN <=0 ) then
--		Pet_Sta_Addition:Disable();
		Pet_DisableAddButton();
	end
end

function Pet_Str_Sub_Clicked()
	if( PETATTR[1] >0 ) then
		g_IsRecmmend = 0
		PETATTR[1] = PETATTR[1] -1;
		PET_POTREMAIN = PET_POTREMAIN + 1;
		Pet_Potential : SetText( PET_POTREMAIN );
--		Pet_Potential : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_Str : SetText( Pet_Str : GetText() - 1 );
--		Pet_Str : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
--		Pet_Str_Addition:Enable();
		Pet_EnableAddButton();
	end
	if( PETATTR[1] <= 0 ) then
		Pet_Str_Subtraction:Disable();
	end
end

function Pet_Int_Sub_Clicked()
	if( PETATTR[2] >0 ) then
		g_IsRecmmend = 0
		PETATTR[2] = PETATTR[2] -1;
		PET_POTREMAIN = PET_POTREMAIN + 1;
		Pet_Potential : SetText( PET_POTREMAIN );
--		Pet_Potential : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_Nimbus : SetText( Pet_Nimbus : GetText() - 1 );
--		Pet_Nimbus : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
--		Pet_Int_Addition:Enable();
		Pet_EnableAddButton();
	end
	if( PETATTR[2] <= 0 ) then
		Pet_Int_Subtraction:Disable();
	end
end

function Pet_Dex_Sub_Clicked()
	if( PETATTR[3] >0 ) then
		g_IsRecmmend = 0
		PETATTR[3] = PETATTR[3] -1;
		PET_POTREMAIN = PET_POTREMAIN + 1;
		Pet_Potential : SetText( PET_POTREMAIN );
--		Pet_Potential : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_Dexterity : SetText( Pet_Dexterity : GetText() - 1 );
--		Pet_Dexterity : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
--		Pet_Dex_Addition:Enable();
		Pet_EnableAddButton();
	end
	if( PETATTR[3] <= 0 ) then
		Pet_Dex_Subtraction:Disable();
	end
end

function Pet_PF_Sub_Clicked()
	if( PETATTR[4] >0 ) then
		g_IsRecmmend = 0
		PETATTR[4] = PETATTR[4] -1;
		PET_POTREMAIN = PET_POTREMAIN + 1;
		Pet_Potential : SetText( PET_POTREMAIN );
--		Pet_Potential : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_PhysicalStrength : SetText( Pet_PhysicalStrength : GetText() - 1 );
--		Pet_PhysicalStrength : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
--		Pet_PF_Addition:Enable();
		Pet_EnableAddButton();
	end
	if( PETATTR[4] <= 0 ) then
		Pet_PF_Subtraction:Disable();
	end
end

function Pet_Sta_Sub_Clicked()
	if( PETATTR[5] >0 ) then
		g_IsRecmmend = 0
		PETATTR[5] = PETATTR[5] -1;
		PET_POTREMAIN = PET_POTREMAIN + 1;
		Pet_Potential : SetText( PET_POTREMAIN );
--		Pet_Potential : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
		Pet_Stability : SetText( Pet_Stability : GetText() - 1 );
--		Pet_Stability : SetProperty("TextColours","tl:FFFEE601 tr:FFFEE601 bl:FFFEE601 br:FFFEE601");
--		Pet_Sta_Addition:Enable();
		Pet_EnableAddButton();
	end
	if( PETATTR[5] <= 0 ) then
		Pet_Sta_Subtraction:Disable();
	end
end

function Pet_Accept_Clicked()
	if(not (Pet:IsPresent(PETNUM)) ) then
		return;
	end
	--if(PlayerPackage:IsPetLock(PETNUM) == 1)    then
	--	PushDebugMessage("trân thú ðã thêm khóa")
	--	for i=1,PET_ATTR_COUNT do
	--		PETATTR[i] = 0;
	--	end
	--	Pet_Show_Appoint(PETNUM);
	--	return;
	--end
	if(tonumber(DataPool:GetLeftProtectTime()) >0)    then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		for i=1,PET_ATTR_COUNT do
			PETATTR[i] = 0;
		end
		Pet_Show_Appoint(PETNUM);
		return;
	end
 	Pet : Add_Attribute(PETNUM ,PETATTR[1] ,PETATTR[2], PETATTR[3], PETATTR[4], PETATTR[5]);
	for i=1,PET_ATTR_COUNT do
		PETATTR[i] = 0;
	end

	-- if( g_IsRecmmend == 1 ) then
		-- --nh§t ký
		-- local hid,lid = Pet:GetGUID(PET_CURRENT_SELECT)
		-- local AttackTraitID = Pet : GetAttackTraitID(PET_CURRENT_SELECT)
		-- Clear_XSCRIPT();
		-- Set_XSCRIPT_Function_Name("PetRecommendAuditLog")
		-- Set_XSCRIPT_ScriptID(800105)
		-- Set_XSCRIPT_Parameter(0,hid)
		-- Set_XSCRIPT_Parameter(1,lid)
		-- Set_XSCRIPT_Parameter(2,AttackTraitID)
		-- Set_XSCRIPT_ParamCount(3)
		-- Send_XSCRIPT();
	-- end

	g_IsRecmmend = 0

end

function Pet_Cancel_Clicked()
	if(not (Pet:IsPresent(PETNUM)) ) then
		return;
	end

	for i=1,PET_ATTR_COUNT do
		PETATTR[i] = 0;
	end

	Pet_Show_Appoint(PETNUM);
end

--ð« cØ thêm gi¶
function Pet_Recommend_Clicked()
	if( PET_POTREMAIN + PETATTR[1] + PETATTR[2] + PETATTR[3] + PETATTR[4] + PETATTR[5]  >0 ) then
		local AttackTraitName = Pet : GetAttackTrait(PET_CURRENT_SELECT);
		local AttackTraitID = 0
		if AttackTraitName ~= nil and string.find(AttackTraitName,"NgoÕi Công") ~= nil then
			AttackTraitID = 11
		elseif AttackTraitName ~= nil and string.find(AttackTraitName,"Nµi Công") ~= nil then
			AttackTraitID = 12
		else
			AttackTraitID = 13
		end
		if( AttackTraitID == 11 ) then		--???????
			Pet_Recommend_Distribute(1)

		elseif( AttackTraitID == 12 ) then	--???????
			Pet_Recommend_Distribute(2)

		elseif( AttackTraitID == 13 or  AttackTraitID == 10 ) then	--??????? or ?????
			local Aptitude = {
				{ index = 1,value = tonumber(Pet : GetStrAptitude(PET_CURRENT_SELECT)) },		--??
				{ index = 2,value = tonumber(Pet : GetIntAptitude(PET_CURRENT_SELECT)) },		--??
				{ index = 3,value = tonumber(Pet : GetDexAptitude(PET_CURRENT_SELECT)) },		--??
				{ index = 4,value = tonumber(Pet : GetPFAptitude(PET_CURRENT_SELECT)) },		--??
			}
			--s¡p xªp tñ
			local IsHigher = function( a, b )
								return (a.value > b.value)
							  end

			table.sort(Aptitude, IsHigher)
			--tính toán ð£t song song thÑ nh¤t s¯ lßþng
			local maxnum = 1
			for i=2,4 do
				if( Aptitude[i].value == Aptitude[1].value ) then
					maxnum = maxnum + 1
				end
			end

			if( maxnum == 1 ) then
				Pet_Recommend_Distribute(Aptitude[1].index)
			else
				--ð£t song song thÑ nh¤t trung hay không t°n tÕi Linh Khí, lñc lßþng, thân pháp
				local targetindex = 0
				for i=1,maxnum do
					if( Aptitude[i].index == 2 ) then
						targetindex = 2
					end
				end

				if( targetindex == 0 ) then
					for i=1,maxnum do
						if( Aptitude[i].index == 1 ) then
							targetindex = 1
						end
					end
				end

				if( targetindex == 0 ) then
					targetindex = 4
				end

				Pet_Recommend_Distribute(targetindex)
			end
		end

	else																				--???????
		PushDebugMessage("#{ZSZDJD_130812_03}")		--?????????????
		Pet_CloseFunction()
	end
end

function Pet_Recommend_Distribute(nindex)
	local Str = tonumber(Pet : GetStr(PET_CURRENT_SELECT))						--??
	local Nimbus = tonumber(Pet : GetInt(PET_CURRENT_SELECT)) 						--??
	local Dexterity = tonumber(Pet : GetDex(PET_CURRENT_SELECT)) 				--??
	local PhysicalStrength = tonumber(Pet : GetPF(PET_CURRENT_SELECT)) 		--??
	local Stability = tonumber(Pet : GetSta(PET_CURRENT_SELECT))				--??

	PETATTR[nindex] = PET_POTREMAIN + PETATTR[1] + PETATTR[2] + PETATTR[3] + PETATTR[4] + PETATTR[5]
	for i = 1,5 do
		if(i ~= nindex) then
			PETATTR[i] = 0
		end
	end
	PET_POTREMAIN = 0
	Pet_Potential : SetText( PET_POTREMAIN )
	Pet_Str : SetText( Str + PETATTR[1] )
	Pet_Nimbus : SetText( Nimbus + PETATTR[2] )
	Pet_Dexterity : SetText( Dexterity + PETATTR[3] )
	Pet_PhysicalStrength : SetText( PhysicalStrength + PETATTR[4] )
	Pet_Stability : SetText( Stability + PETATTR[5] )

	Pet_Refresh_ADDSUB_Button()

	g_IsRecmmend = 1

end

-- trân thú chiªm ðßþc
function Pet_Possession_Clicked()
	-- ðã ð® trình ðªn chï ð¸nh m£t biên l÷ trân thú không th¬ ra Chiªn
	if (IsWindowShow("PetSavvy") and Pet:GetPetLocation(PETNUM) == 12)			-- ???????????
		or (IsWindowShow("PetSavvyGGD")	and Pet:GetPetLocation(PETNUM) == 3)	-- ??????????
		or (IsWindowShow("MissionReply") and Pet:GetPetLocation(PETNUM) == 7)	-- ?????????
		or (IsWindowShow("PetHuanhua") and Pet:GetPetLocation(PETNUM) == 5)		-- ?????????5
		or (IsWindowShow("PetRHD") and Pet:GetPetLocation(PETNUM) == 17)		-- ???????
		then
		-- trân thú b¸ vây ð® trình trÕng thái, không th¬ chiªm ðßþc.
		PushDebugMessage("#{ZSHT_BC_1008_05}")
		return
	end
	local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("Nhân v§t chßa ðÕt C¤p 85, chßa th¬ tiªn hành Huy­n Linh")
		return
	end
	
	Pet:PossessionPet(PETNUM)
end

-- trân thú chia lìa
function Pet_Restore_Clicked()
	Pet:RestorePet(PETNUM)
end

function Pet_Relax_Clicked()
	Pet:Go_Relax(PETNUM);

	if g_NeedTipText == 13 then
        if "Pet" == GetFreshManGuideOwner() then
            CloseFreshManGuide() --????,????
        end
        g_NeedTipText = -1
    end
end

function Pet_Fight_Clicked()
	-- ðã ð® trình ðªn chï ð¸nh m£t biên l÷ trân thú không th¬ ra Chiªn
	if (IsWindowShow("PetSavvy") and Pet:GetPetLocation(PETNUM) == 12)			-- ???????????
		or (IsWindowShow("PetSavvyGGD")	and Pet:GetPetLocation(PETNUM) == 3)	-- ??????????
		or (IsWindowShow("MissionReply") and Pet:GetPetLocation(PETNUM) == 7)	-- ?????????
		or (IsWindowShow("PetHuanhua") and Pet:GetPetLocation(PETNUM) == 5)		-- ?????????5
		or (IsWindowShow("PetRHD") and Pet:GetPetLocation(PETNUM) == 17)		-- ???????
		then
		--"trân thú b¸ vây ð® trình trÕng thái, không th¬ xu¤t chiªn. "
		PushDebugMessage("#{ZSTJZT_090904}")
		return
	end
	if (Pet:GetIsPossession(PETNUM)) then
		PushDebugMessage("Trân thú ðã b¸ Phø Thân, không th¬ xu¤t chiªn")
		return
	end
	Pet	:	Go_Fight(PETNUM);

    if g_NeedTipID == 1 then
        if "Pet" == GetFreshManGuideOwner() then
            CloseFreshManGuide() --????,????
        end
        g_NeedTipID = 2
        g_NeedTipText = 13
    end
end

function Pet_Free_Clicked()

    -- nªu còn tÕi an toàn th¶i gian nµi, t¡c không th¬ phóng thích trân thú
    if(tonumber(DataPool:GetLeftProtectTime()) >0)    then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return;
	end

	if(Pet : GetIsFighting(PETNUM)) then
		--ðây là BUG 3921 trung dß½ng ðình nguyên nói, · bày ra án trung cûng không có nên nhu c¥u.
		--nhßng hÕng møc kh¦n c¤p, không th¶i gian xác nh§n, cho nên li«n l¤y BUGh® th¯ng Vi chu¦n.
		PushDebugMessage("Trân thú ðang · xu¤t chiªn, không th¬ b¸ phóng sinh")
		return;
	end

	if (Pet:GetIsPossession(PETNUM)) then
		PushDebugMessage("Trân thú ðã b¸ Phø Thân, không th¬ phóng sinh")
		return
	end

	if(PlayerPackage:IsPetLock(PETNUM) == 1)    then
		PushDebugMessage("Ðã thêm khóa v¾i Trân Thú")
		return;
	end

	if Pet:GetPetLocation(PETNUM) ~= -1 then
		PushDebugMessage("Trân thú ðang tiªn hành thao tác khác, không th¬ phóng sinh")
		return;
	end

    -- nªu lúc này nên trân thú ðang · b¸ phóng sinh: Ðã gæi ði'xác nh§n phóng sinh'phong bao tin tÑc c¤p phøc vø khí ðoan
    -- phøc vø khí ðoan còn không có phän h°i tß½ng Ñng phong bao, n½i này vì ð°ng bµ,
    if Pet:IsFreeing(PETNUM) == 1 then
        --- #HNên trân thú ðang · tiªn hành m£t khác thao tác, không th¬ phóng sinh.
		PushDebugMessage("#{RXZSBC_101028_06}")
        return;
    end

	Pet	:	Free_Confirm(PETNUM);

	if g_NeedTipID == 3 then
    	if "Pet" == GetFreshManGuideOwner() then
            CloseFreshManGuide()   --????,????
        end
        g_NeedTipID = -1
    end
end

function Pet_LockPet_Clicked()
	PlayerPackage:OpenLockFrame(2);
end

function Pet_Feed_Clicked()
	Pet:Feed(PETNUM);
end

function Pet_YanShou_Clicked()

	if( tonumber( IsInStall() ) == 1 ) then
		PushDebugMessage("#{ResultText_119}")			--?????????????
		return
	end

	if( PET_CURRENT_SELECT < 0 ) then
		PushDebugMessage("#{ZSYSYH_130812_02}")			--??????????????
		return
	end

	if( Pet: GetNaturalLife( PET_CURRENT_SELECT ) >= Pet: GetMaxLife( PET_CURRENT_SELECT ) ) then
		PushDebugMessage("#{ZSYSYH_130812_03}")			--??????????
		return
	end

	--ßu tiên kh¤u tr× buµc ð¸nh Ðích, tiªp theo ßu tiên kh¤u tr× gia tång s¯ng lâu ít Ðích, lÕi ßu tiên kh¤u tr× xÑng bi¬u buµc ð¸nh Trân Thú Diên Niên Ðan
	local bagIndex, bindstate = PlayerPackage:FindFirstBindedItemIdxByIDTable( 30606023 )
	if bagIndex == nil or bagIndex < 0 or bindstate == 0 then
		bagIndex, bindstate = PlayerPackage:FindFirstBindedItemIdxByIDTable( 30606001 )
		if bagIndex == nil or bagIndex < 0 or bindstate == 0 then
			bagIndex, bindstate = PlayerPackage:FindFirstBindedItemIdxByIDTable( 30606024 )
			if bagIndex == nil or bagIndex < 0 or bindstate == 0 then
				bagIndex, bindstate = PlayerPackage:FindFirstBindedItemIdxByIDTable( 30606002 )
				if bagIndex == nil or bagIndex < 0 or bindstate == 0 then
					bagIndex = PlayerPackage:GetBagPosByItemIndex( 30606023 )
					if bagIndex == nil or bagIndex < 0 then
						bagIndex = PlayerPackage:GetBagPosByItemIndex( 30606001 )
						if bagIndex == nil or bagIndex < 0 then
							bagIndex = PlayerPackage:GetBagPosByItemIndex( 30606024 )
							if bagIndex == nil or bagIndex < 0 then
								bagIndex = PlayerPackage:GetBagPosByItemIndex( 30606002 )
								if bagIndex == nil or bagIndex < 0 then
									local hid,lid = Pet:GetGUID(PET_CURRENT_SELECT);
									Clear_XSCRIPT();
									Set_XSCRIPT_Function_Name("PetSkillStudy_YanShou");
									Set_XSCRIPT_ScriptID(311111);
									Set_XSCRIPT_Parameter(0,1);
									Set_XSCRIPT_Parameter(1,hid);
									Set_XSCRIPT_Parameter(2,lid);
									Set_XSCRIPT_ParamCount(3);
									Send_XSCRIPT(); 
									return; 
								end
							end
						end
					end
				end
			end
		end
	end

	Pet:SkillStudy_Do(3, PET_CURRENT_SELECT, bagIndex);

end

function Pet_Dome_Clicked()
	Pet:Dome(PETNUM);
end

function Pet_AmendName_Clicked()
	if(not (Pet:IsPresent(PETNUM)) ) then
		return;
	end
	local strName = Pet_PetName : GetText()
	Changed_Name_Flag = 0;

	if(string.len(strName) < 2  or string.len(strName) > 12 ) then
		Pet_Update();
		return;
	end
	Pet : Change_Name(PETNUM,Pet_PetName : GetText());
end

function Pet_Skill_Button_Clicked(nIndex)
--tß½ng lai chü ðµng kÛ nång cùng kÛ nång b¸ ðµng, có th¬ · trong ngoài tra ðßþc.
	if(nIndex < 3) then

	end

	PETSKILL_BUTTONS[nIndex] : DoAction();

	local SumPetSkill = GetActionNum("petskill");
	local k=1;
	for i=1, SumPetSkill do
		local theSkillAction = EnumAction( i-1, "petskill");
		if( (theSkillAction : GetPetSkillOwner() == nIndex) and (k <= PETSKILL_BUTTONS_NUM ) ) then
			PETSKILL_BUTTONS[k]:SetActionItem(theSkillAction:GetID());
			k = k + 1;
		end
	end
end

----------------------------------------------------------------------------------
--
-- xoay tròn trân thú mô hình (hß¾ng tä)
--
function Pet_Modle_TurnLeft(start)
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n b¡t ð¥u
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Pet_FakeObject:RotateBegin(-0.3)
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n kªt thúc
	else
		Pet_FakeObject:RotateEnd();
	end
end

----------------------------------------------------------------------------------
--
--xoay tròn trân thú mô hình (hß¾ng hæu)
--
function Pet_Modle_TurnRight(start)
	--hß¾ng hæu xoay tròn b¡t ð¥u
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Pet_FakeObject:RotateBegin(0.3)
	--hß¾ng hæu xoay tròn kªt thúc
	else
		Pet_FakeObject:RotateEnd();
	end
end

function SelfEquip_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);

	OpenEquip(1);
	Pet_CloseFunction();
	Pet_SelfEquip : SetCheck(0);
	Pet_SelfData : SetCheck(0);
	Pet_Pet : SetCheck(1);

end

function Pet_Skill_Clicked(nSkillIndex)



	if(PETNUM < 0 or PETNUM > PET_MAX_NUMBER) then
		return;
	end

	if(not (Pet:IsPresent(PETNUM)) ) then
		return;
	end

	if Pet : GetSkillPassive(PETNUM,nSkillIndex-1) == 0 then

		PushDebugMessage("Kéo kÛ nång này vào ô phím t¡t kÛ nång.");

	end

end

function Pet_OnHiden()
	Pet:NotifyPetDlgClosed()
	Pet_PetName:SetProperty("DefaultEditBox", "False");
end

function Pet_EnableAddButton()
		Pet_Str_Addition:Enable();
		Pet_Int_Addition:Enable();
		Pet_Dex_Addition:Enable();
		Pet_PF_Addition:Enable();
		Pet_Sta_Addition:Enable();
end

function Pet_EnableSubButton()
		Pet_Str_Subtraction:Enable();
		Pet_Int_Subtraction:Enable();
		Pet_Dex_Subtraction:Enable();
		Pet_PF_Subtraction:Enable();
		Pet_Sta_Subtraction:Enable();
end

function Pet_DisableAddButton()
		Pet_Str_Addition:Disable();
		Pet_Int_Addition:Disable();
		Pet_Dex_Addition:Disable();
		Pet_PF_Addition:Disable();
		Pet_Sta_Addition:Disable();
end

function Pet_DisableSubButton()
		Pet_Str_Subtraction:Disable();
		Pet_Int_Subtraction:Disable();
		Pet_Dex_Subtraction:Disable();
		Pet_PF_Subtraction:Disable();
		Pet_Sta_Subtraction:Disable();
end

function Pet_Refresh_ADDSUB_Button()

	Pet_DisableSubButton()

	if PETATTR[1] > 0 then
		Pet_Str_Subtraction:Enable();
		Pet_Accept:Enable();
		Pet_Cancel:Enable();
	end
	if PETATTR[2] > 0 then
		Pet_Int_Subtraction:Enable();
		Pet_Accept:Enable();
		Pet_Cancel:Enable();
	end
	if PETATTR[3] > 0 then
		Pet_Dex_Subtraction:Enable();
		Pet_Accept:Enable();
		Pet_Cancel:Enable();
	end
	if PETATTR[4] > 0 then
		Pet_PF_Subtraction:Enable();
		Pet_Accept:Enable();
		Pet_Cancel:Enable();
	end
	if PETATTR[5] > 0 then
		Pet_Sta_Subtraction:Enable();
		Pet_Accept:Enable();
		Pet_Cancel:Enable();
	end

	if PET_POTREMAIN > 0 then

		Pet_EnableAddButton();
		Pet_Accept:Enable();
		Pet_Cancel:Enable();
	else
		Pet_DisableAddButton();
	end

	local Sum_Attr = 0;
	for i=1,PET_ATTR_COUNT do
		Sum_Attr = Sum_Attr + PETATTR[i];
	end

	if PET_POTREMAIN <=0 and Sum_Attr <= 0 then
		Pet_Accept:Disable();
		Pet_Cancel:Disable();
	end

end

function PetName_Change()
	if Pet_PetName:GetText() ~= "" then
		Changed_Name_Flag = 0;

	end
end

--Th¥n Mµc Vß½ng Ðïnh
function Pet_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

function Pet_Ride_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);

	OpenRidePage();
	Pet_CloseFunction();
	Pet_SelfEquip : SetCheck(0);
	Pet_SelfData : SetCheck(0);
	Pet_Pet : SetCheck(1);
	Pet_Ride : SetCheck(0);
	Pet_OtherInfo : SetCheck(0);
	Pet_JingMai : SetCheck(0);
end

function Pet_Other_Info_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);

	OtherInfoPage();
	Pet_CloseFunction();
	Pet_SelfEquip : SetCheck(0);
	Pet_SelfData : SetCheck(0);
	Pet_Pet : SetCheck(1);
	Pet_Ride : SetCheck(0);
	Pet_OtherInfo : SetCheck(0);
	Pet_JingMai : SetCheck(0);
end

function Pet_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);

	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

function Pet_Xiulian_Switch()
    nLevel = Player:GetData("LEVEL")
	if(nLevel >= 70) then
		Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);
		XiuLianPage();
	else
	    Pet_Xiulian : SetCheck(0);
	    PushDebugMessage("#{XL_090707_62}")
	end
end

--Tá Khai chính mình tß li®u trang m£t
function Pet_SelfData_Switch()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);

	SystemSetup:OpenPrivatePage("self");
	Pet_CloseFunction();
end


function Pet_Open()
	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = -1
	SetTimer("Pet", "Pet_AutoClick_Timer()", g_AutoClickTimer_Step)
	
	-- gia tång m£t biên bài xích nhau ðóng cØa ån kh¾p
	if(IsWindowShow("TargetPet")) then
		CloseWindow("TargetPet", true)
	end
	
	if(IsWindowShow("TargetPet2")) then
		CloseWindow("TargetPet2", true)
	end
	
	if(IsWindowShow("BieYePetBar_Awake")) then
		CloseWindow("BieYePetBar_Awake", true)
	end
	
	if(IsWindowShow("PetBankMain")) then
		CloseWindow("PetBankMain", true)
	end
	
	if(IsWindowShow("BieYePetBar")) then
		CloseWindow("BieYePetBar", true)
	end
	
	this:Show();
end

function Pet_CloseFunction()
	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = -1
	KillTimer("Pet_AutoClick_Timer()")
	if g_CurActFlash > 0 then
		CloseFreshManGuide()
		--NotifyPopUITip("MissionTrack", 1, 8)
		g_CurActFlash = 0
	end
	
	this:Hide();
end

function Pet_chenghao_Clicked()
	if(not (Pet:IsPresent(PETNUM)) ) then
		return;
	end
	Pet:PetOpenTitleList(PETNUM);
end

function Pet_Jian_Clicked()
	if(not (Pet:IsPresent(PETNUM)) ) then
		return;
	end
	local p372a, p372b = Pet:GetPetTypeName(PETNUM); P372_JianType = p372b
	Pet:PetOpenPetJian(PETNUM,"self");
end


--thu hoÕch ngß¶i ch½i trß¾c m£t c¤p b§c l¾n nh¤t mang theo s¯ lßþng (v« sau gia tång Thú Lan sau mu¯n phª tr×, mà ch÷n dùng Tân phß½ng pháp)-add by xindefeng
function GetMyCurMaxPetCount()
	local mylevel = Player:GetData("LEVEL") --??????
	if mylevel == nil or type(mylevel) ~= "number" then
		return 2;
	end
	local MaxCount = 0	--????

	if mylevel < 21 then
		MaxCount = 2	--??????????2
	elseif mylevel < 41 then
		MaxCount = 3
	elseif mylevel < 61 then
		MaxCount = 4
	elseif mylevel < 81 then
		MaxCount = 5
	else
		MaxCount = 6
	end
	MaxCount = MaxCount + Player:GetData("PET_EXTRANUM")

	if MaxCount > PET_MAX_NUMBER then
		MaxCount = PET_MAX_NUMBER
	end

	return MaxCount
end

--zchw mµt ki®n trút bö l¾p hoá trang
function OneKeyUnEquip_Clicked()
	Pet:Lua_OneKeyUnEquip();
end

--bi¬u hi®n võ h°n UI
function Pet_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Pet_Frame_On_ResetPos()

	Pet_Frame : SetProperty("UnifiedXPosition", g_Pet_Frame_UnifiedXPosition);
	Pet_Frame : SetProperty("UnifiedYPosition", g_Pet_Frame_UnifiedYPosition);

end

--***************************************************
-- thanh Không thØ tiêu dài ¤n d¤u hi®u
--***************************************************
function Pet_AutoClick_Clear(id)
	id = tonumber(id)
	if (id == g_AutoClick_BtnFlag) then
		g_AutoClick_BtnFlag = -1
	end
end

--***************************************************
-- ðúng gi¶ khí H°i công hàm thuyên chuy¬n công tác s±
--    thñc hi®n ch§m kh·i ðµng, v« sau có th¬ lo l¡ng gia t¯c (sñ t¤t yªu không l¾n)
--***************************************************
function Pet_AutoClick_Timer()
	if (g_AutoClick_BtnFlag ~= -1) then
		-- l¥n ð¥u tiên LButtonsau träi qua Xcái Timerm¾i tính b¡t ð¥u, nói cách khác là  g_AutoClickTimer_Step * X th¶i ði¬m b¡t ð¥u tiªn hành tñ ðµng thêm, nhß v§y vì phòng ng×a v¯n yªu ði¬m ðánh mµt chút kªt quä ði¬m thi®t nhi«u hÕ
		if (g_AutoClick_Going < 4) then
			g_AutoClick_Going = g_AutoClick_Going + 1
		else
			--trß¾c m¡t trß¾c thiªt trí  6 Step  ch¶ ðþi th¶i gian, phía dß¾i chú thích s¯ hi®u có th¬ sau lÕi dùng cho thñc hi®n ch§m kh·i ðµng, ðu±i d¥n gia t¯c hi®u quä.
			--if (g_AutoClick_Going == 2 or g_AutoClick_Going == 5) then
				--g_AutoClick_FunList[g_AutoClick_BtnFlag]()
			--end
			g_AutoClick_FunList[g_AutoClick_BtnFlag]()
		end
	end
end

--***************************************************
-- thØ tiêu tä ki®n buông ra thao tác
--    chú ý n½i này kÏ th§t là thay thª  Click, cho nên c¥n ch¤p hành mµt l¥n  Click thao tác
--***************************************************
function Pet_AutoClick_LButtonUp(id)
	id = tonumber(id)
	Pet_AutoClick_Clear(id)
	g_AutoClick_FunList[id]()
end

--***************************************************
-- thiªt trí ðúng gi¶ khí
--    thiªt trí d¤u hi®u thuyªt minh thØ tiêu ðã ¤n hÕ
--***************************************************
function Pet_AutoClick_SetTimer(id)
	id = tonumber(id)
	g_AutoClick_Going = -1
	g_AutoClick_BtnFlag = id
end

--!!!reloadscript =Pet
function Pet_FreshManGuide(nType, nTextID, nPosID)
    if nType ~= 1 and      --1 is reset and open
        nType ~= 2 then    --2 is modify
        return
    end
    if g_NeedTipID < 1 then
        return
    end
    if Player:GetData("LEVEL") > 15 then
        return
    end

    local fX = 0
    local fY = 0
    local nPosX = tonumber(Pet_Frame:GetProperty("AbsoluteXPosition"))
    local nPosY = tonumber(Pet_Frame:GetProperty("AbsoluteYPosition"))

    if 1 == nPosID then --or 2 == nPosID then  --Pet_Rest or Pet_Campaign
        fX, fY = this:GetChildOffset("Pet_Rest")
--        fX = fX + Pet_Rest:GetProperty("AbsoluteWidth") / 2
--        fY = fY + Pet_Rest:GetProperty("AbsoluteHeight") - 10

	local fH = tonumber(Pet_Campaign:GetProperty("AbsoluteHeight"))
	local fW = tonumber(Pet_Campaign:GetProperty("AbsoluteWidth"))
	fX = math.floor(tonumber(fX + nPosX + fW))
	fY = math.floor(tonumber(fY + nPosY + (fH * 0.5)))
	OpenFreshManGuideNew(nType, fX, fY, fW, fH, 13, 3, "Pet")
	g_CurActFlash = nPosID
	return
    elseif 2 == nPosID then
	fX = tonumber(g_CloseButton:GetProperty("AbsoluteXPosition"))
	fY = tonumber(g_CloseButton:GetProperty("AbsoluteYPosition"))
	local fH = tonumber(g_CloseButton:GetProperty("AbsoluteHeight"))
	local fW = tonumber(g_CloseButton:GetProperty("AbsoluteWidth"))
	fX = math.floor(tonumber(fX + nPosX + fW))
	fY = math.floor(tonumber(fY + nPosY + (fH)))
	OpenFreshManGuideNew(nType, fX, fY, fW, fH, 14, 3, "Pet")
	g_CurActFlash = nPosID
    	return
    elseif 3 == nPosID then             --Pet_Free
        fX, fY = this:GetChildOffset("Pet_Free")
        fX = fX + Pet_Free:GetProperty("AbsoluteWidth") / 2
        fY = fY + Pet_Free:GetProperty("AbsoluteHeight") - 10
--	local fH = tonumber(Pet_Free:GetProperty("AbsoluteHeight"))
--	local fW = tonumber(Pet_Free:GetProperty("AbsoluteWidth"))
--	fX = math.floor(tonumber(fX + nPosX + fW))
--	fY = math.floor(tonumber(fY + nPosY + (fH * 0.5)))
--	OpenFreshManGuideNew(nType, fX, fY, fW, fH, 4, 4, "Pet")
	return
    else
        return                          --unkown position
    end
    OpenFreshManGuide(nType, nTextID, fX, fY, "Pet", "southeast")
end

--2011Q3 tân thü nhi®m vø uichï dçn
function Pet_OnShow()
    if g_NeedTipID < 1 then
        return
    end
    if g_NeedTipID == 1 then
        if not Player:IsHaveCurrentPet() then
            Pet_FreshManGuide(1, g_NeedTipText, 1)
        end
    elseif g_NeedTipID == 2 then
        if Player:IsHaveCurrentPet() then
            Pet_FreshManGuide(1, g_NeedTipText, 2)
        end
    else
        Pet_FreshManGuide(1, g_NeedTipText, g_NeedTipID)
    end
end
function Pet_OnMoved()
    if "Pet" == GetFreshManGuideOwner() then
	    Pet_FreshManGuide(2, -1, g_CurActFlash)
--        OpenFreshManGuide(2, -1, -1, -1)
    end
end
function Pet_OnHidden()
    if "Pet" == GetFreshManGuideOwner() then
        CloseFreshManGuide()      --???ui?????,?????
    end
    g_NeedTipID = -1
    
end

function Pet_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end


function Pet_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

function Pet_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);
	if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		this:Hide();
	else
		PushDebugMessage("Chßa kích hoÕt Con Cái")
	end
end

function Pet_YuShou_Page_Switch()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);
	Pet_Client_Button02:SetCheck(0)
	PushEvent("UI_COMMAND",201803041)

end

function Pet_HuanLing_Page_Switch()
	
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1)
	
	Lua_OpenPetHuanLingUI()

end
function Lua_OpenPetHuanLingUI()
	-- Huyen Linh (setup/huyenlinh_install.py): cua so VH_HuyenLinh (port CY), server script 892940
	PushEvent("UI_COMMAND", 201811181, -9)
	Pet_Client_Button03:SetCheck(0)
end
function Pet_NeiDan_Page_Switch()
	-- Nguyen Dan (setup/nguyendan_install.py): cua so VH_NguyenDan (port CY), server script 892950
	local i = -1
	if PET_CURRENT_SELECT ~= nil then i = PET_CURRENT_SELECT end
	PushEvent("UI_COMMAND", 201811192, i)
	Pet_Client_Button04:SetCheck(0)
end

function Pet_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetLevel() < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();

end

function Pet_OpenBaoJian()

	local nLevel =Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();
end

function Pet_Refresh_Page_Button( nLevel)
	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		Pet_ShenDing:Disable()
		Pet_ShenDing_tips:Show()
	--	Pet_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		Pet_ShenDing:Enable()
		Pet_ShenDing_tips:Hide()
	end
	--ðÑa con
	if ( nLevel < 50 ) then
		Pet_Infant:Disable()
		Pet_Infant_tips:Show()
	--	Pet_Infant:SetToolTip("#{RWYQ_150707_01}")
	else
		Pet_Infant:Enable()
		Pet_Infant_tips:Hide()
	end
	--võ h°n
--	if ( nLevel < 65 ) then
--		Pet_Wuhun:Disable()
--		Pet_Wuhun_tips:Show()
	--	Pet_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		Pet_Wuhun:Enable()
		Pet_Wuhun_tips:Hide()
--	end
	--tu luy®n
	if ( nLevel < 70 ) then
		Pet_Xiulian:Disable()
		Pet_Xiulian_tips:Show()
	--	Pet_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		Pet_Xiulian:Enable()
		Pet_Xiulian_tips:Hide()
	end
	--bí t¸ch
	if ( nLevel < 75 ) then
		Pet_Miji:Disable()
		Pet_Miji_tips:Show()
	--	Pet_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		Pet_Miji:Enable()
		Pet_Miji_tips:Hide()
	end
	--chân nguyên
	if ( nLevel < 80 ) then
		Pet_ZhenYuan:Disable()
		Pet_ZhenYuan_tips:Show()
	--	Pet_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		Pet_ZhenYuan:Enable()
		Pet_ZhenYuan_tips:Hide()
	end
	--hi®p ¤n
	if ( nLevel < 85 ) then
		Pet_JueWei:Disable()
		Pet_JueWei_tips:Show()
	--	Pet_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		Pet_JueWei:Enable()
		Pet_JueWei_tips:Hide()
	end
	--kinh mÕch
	if ( nLevel < 90 ) then
		Pet_JingMai:Disable()
		Pet_JingMai_tips:Show()
	--	Pet_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		Pet_JingMai:Enable()
		Pet_JingMai_tips:Hide()
	end

	if ( nLevel < 85 ) then
		Pet_BaoJian:Disable()
		Pet_BaoJian_tips:Show()
	else
		Pet_BaoJian:Enable()
		Pet_BaoJian_tips:Hide()
	end

	--võ ý
	if ( nLevel >= 85 ) then
		Pet_WuYi:Enable()
		Pet_WuYi_tips:Hide()
	else
		Pet_WuYi:Disable()
		Pet_WuYi_tips:Show()
	end
	Pet_RefreshWuYiTip()
	
	Pet_RefreshNeidanLianhuaTip()
	--chín tinh th¥n khí DIYkÛ nång
	if ( nLevel > 85 ) then
		Pet_ShenQi:Enable()
		Pet_ShenQi_tips:Hide()
	else
		Pet_ShenQi:Disable()
		Pet_ShenQi_tips:Show()
	end
	
	Pet_RefreshOtherInfoTip()
	
	if ( nLevel >= 85 ) then
		Pet_Armor:Enable()
		Pet_Armor_tips:Hide()
	else
		Pet_Armor:Disable()
		Pet_Armor_tips:Show()
	end
	
	Pet_Refresh_PetTip()
end

function Pet_OpenWuYi()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();	
end

function Pet_ListBox_UnlockClicked()
	--khai khóa?
	-- phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{JJTZ_090826_26}")
		return
	end
	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then	
		return
	end
	local nShouLanCnt = tonumber(Player:GetData("PET_EXTRANUM"))--????
	if nShouLanCnt>=4 then
		PushDebugMessage("#{ZSYH_170111_96}")
		return
	end
	if g_nShouLan_ItemInfo[nShouLanCnt+1]==nil then return end;
	local packetpos = PlayerPackage:GetBagPosByItemIndex(tonumber(g_nShouLan_ItemInfo[nShouLanCnt+1].item))
	if packetpos == -1 then
		--vô ðÕo cø
		PushEvent("PET_SHOULAN_AUTOUP",nShouLanCnt,g_nShouLan_ItemInfo[nShouLanCnt+1].item,g_nShouLan_ItemInfo[nShouLanCnt+1].YB)
		return
	else
		PushEvent("PET_SHOULAN_AUTOUSE",nShouLanCnt,g_nShouLan_ItemInfo[nShouLanCnt+1].item)--,packetpos)
		return
	end

end

-- chín tinh th¥n khí DIYkÛ nång
function Pet_OpenShenQi()
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

function Pet_RefreshWuYiTip()
	-- local nMonsterNum,nReward = MaritialSys:GetLastDayMonster()
	-- local nLastTip = MaritialSys:GetLastDayMonsterTip()
	-- if(MaritialSys:HasFinishWuYiMisson() == 1 and nMonsterNum > 0 and nLastTip == 1) then
		-- Pet_WuYi_Buttontips:Show()
	-- else
		Pet_WuYi_Buttontips:Show()
	-- end
end

function Pet_RefreshNeidanLianhuaTip()

	Pet_Neidan_Lianhua_Mask:Hide() --?????
	Pet_Neidan_Lianhua:Hide()
	local g_LianhuaType = Pet_GetLianhuaType(PET_CURRENT_SELECT)
	if g_LianhuaType < 0 then

		--sai l¥m orkhông có trân thú
		Pet_Neidan_Lianhua:Hide()
	elseif g_LianhuaType == 0   then
		--không th¬ luy®n hóa
		--mông h°ng
		Pet_Neidan_Lianhua_Mask:Show()
		Pet_Neidan_Lianhua:Show()

	elseif g_LianhuaType == 1 then
		--bình thß¶ng luy®n hóa
		Pet_Neidan_Lianhua:SetToolTip("#{ZSLH_230426_01}")
		Pet_Neidan_Lianhua:Show()
	elseif  g_LianhuaType == 2  then
		--quý tr÷ng luy®n hóa
		local nNeidanLianhuaState = Pet_GetNeidanLianhuaState()  --??md??
		Pet_Neidan_Lianhua:Show()
		if nNeidanLianhuaState == 2 then	
			--khä luy®n hóa trong lúc  1 Thiên	
			Pet_Neidan_Lianhua:SetToolTip(ScriptGlobal_Format("#{ZSLH_230426_03}", tostring(1) ))
		else
			--không th¬ luy®n hóa trong lúc
			Pet_Neidan_Lianhua:SetToolTip(ScriptGlobal_Format("#{ZSLH_230426_03}", tostring(0) ))
			--mông h°ng
			Pet_Neidan_Lianhua_Mask:Show()
		end
	end
end
--nh§n ðßþc luy®n hóa loÕi hình  0 =  không th¬ luy®n hóa, 1= con bình thß¶ng luy®n hóa, 2= con quý tr÷ng luy®n hóa
--con cùng trân thú thân mình tß½ng quan 4ði«u , 1, PetTypeAttrtrong ngoài, 2, cøc cßng cùng trß·ng thành không th¬ luy®n hóa, 3, khä mang theo c¤p b§c, 4, l¾n d¥n dçn có ðü hay không
function Pet_GetLianhuaType(petIdx)
	
	if petIdx == nil or petIdx < 0 then
		return -1 
	end
	--PetTypeAttrtrong ngoài cån cÑ loÕi hình hay không có th¬ luy®n hóa
	-- local nflag = Pet : GetPetLianHuaFlag(petIdx) 	
	-- if (nflag ~= 1) then
		-- Pet_Neidan_Lianhua:SetToolTip("#{ZSLH_230426_02}")
		-- return 0 
	-- end

	--phán ðoán trân thú có phäi hay không trân thú cøc cßng  ortrß·ng thành
	local nType = Pet:GetPetType(petIdx)	
	if (nType ~= 1 ) then
		Pet_Neidan_Lianhua:SetToolTip("#{ZSLH_230426_89}")
		return 0
	end	
			

	--mang theo c¤p b§c C¤p 65
	local nTakeLevel = Pet:GetTakeLevel(petIdx)
	local nLimitLvl = 65
	if nTakeLevel < nLimitLvl then
		Pet_Neidan_Lianhua:SetToolTip("#{ZSLH_230426_88}")
		return 0
	end
	
	--có hay không xem xét qua l¾n d¥n dçn
	local PetRate = Pet:GetGrowRate(petIdx)
	local PetCZL_Real = Pet:GetPetGrowLevel(petIdx,PetRate)
	if PetCZL_Real< 0 then	
		Pet_Neidan_Lianhua:SetToolTip("#{ZSLH_230426_90}")
		return 0
	end
	--l¾n d¥n dçn có ðü hay không
	local	nNeedGrowLevel	= NeidanLianhuaGetNeedGrowLvl(nTakeLevel)
	if nNeedGrowLevel >= PetRate then
		Pet_Neidan_Lianhua:SetToolTip("#{ZSLH_230426_87}")
		return  0
	end
	--hay không quý tr÷ng
	local nSavvy =  Pet:GetSavvy(petIdx)
	if nSavvy == nil then
		return 0
	end
	if nSavvy >= 7 then
		return 2
	end
	return 1 	
end
--**********************************
--nh§n ðßþc c¥n l¾n d¥n dçn
--**********************************
function NeidanLianhuaGetNeedGrowLvl(petTakeLevel)
	local nNeedGrowLevel = -1
	for i=1, table.getn(tabNeiDanLianHuaNeedGrowLevel) do
		if tabNeiDanLianHuaNeedGrowLevel[i].tl <= petTakeLevel then
			nNeedGrowLevel =  tabNeiDanLianHuaNeedGrowLevel[i].gl
		end	
	end
	return nNeedGrowLevel 
end

--nh§n ðßþc trân thú nµi ðan luy®n hóa th¶i gian giai ðoÕn
function Pet_GetNeidanLianhuaState()
	
end
function Pet_RefreshOtherInfoTip()
	Pet_OtherInfo_ButtonTips:Hide()
end

--nµi giáp
function Pet_Armor_Page_Switch()
	local nLevel = Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{NJBZ_220816_13}")
		return
	end
	Variable:SetVariable("SelfUnionPos", Pet_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end

function Pet_Refresh_PetTip()
	Pet_Client_Button04tips:Hide()
	Pet_Pet_Buttontips:Hide()
end

function Pet_Exp_LevelUpLock_Clicked()
	-- Clear_XSCRIPT()
		-- Set_XSCRIPT_Function_Name( "OnPetSetExpLock" )
		-- Set_XSCRIPT_ScriptID(800105)
		-- Set_XSCRIPT_Parameter(0, PETNUM);	
		-- Set_XSCRIPT_ParamCount(1)
	-- Send_XSCRIPT()	
end

function Pet_Type_UpLock_Clicked()
	
end

--port372_pets_uicam: camera khung xem cho pet 3.72 (theo loai), khong doi ti le ngoai the gioi
P372_PetCam = {
	{"Oánh Sß½ng Ng÷c Th¯", 0.55, 2.9},
	{"Tân Ngû S¡c Th¥n Ngßu", 1.31, 6.9},
	{"Ti¬u Hoa Yêu", 0.67, 3.5},
	{"Hi®p Lµ Phùng", 0.55, 2.9},
	{"An KÏ Nhi", 1.08, 6.2},
	{"Xäo Xäo", 0.55, 11.5},
	{"Tù Ngßu", 0.92, 13.1},
	{"Li®t Th¯ Ði«m Tâm", 1.03, 9.4},
	{"Tr¤n Ðäo Th¥n Thú", 1.10, 10.4},
	{"Ti¬u Lµc U U", 0.94, 4.9},
	{"Thøc S½n Hùng Sß", 1.88, 12.1},
	{"Chiêu Thøy KÏ Lân", 1.29, 7.0},
	{"T¥n Ti¬u Ngçu", 0.52, 2.7},
	{"VÕn Thª H°n", 1.16, 6.3},
	{"Höa Di­m Yêu Ma", 1.26, 7.7},
	{"TÑ Th¶i S½n Quân", 0.84, 8.1},
	{"Nghê Hoàng", 1.39, 7.3},
	{"Nam Minh Long Quy", 1.25, 10.8},
	{"Luyªn Ái Thiên SÑ", 1.01, 11.5},
	{"Hµ Tinh Thiên SÑ", 1.77, 14.3},
	{"Løc Nhî Mi H¥u", 1.58, 8.1},
	{"Linh Tiêu BÕch TrÕch", 1.51, 22.2},
	{"Nghê Thäi Ti¬u CØu", 1.78, 10.0},
	{"S· Ti¬u CØu", 1.40, 10.0},
	{"Hao Thiên Khuy¬n", 0.78, 4.1},
}
function P372_FitCamera(obj, s)
	if s == nil or FakeObj_SetCamera == nil then return end
	for i = 1, table.getn(P372_PetCam) do
		local c = P372_PetCam[i]
		if string.find(s, c[1], 1, 1) then
			FakeObj_SetCamera(obj, 1, c[2])
			FakeObj_SetCamera(obj, 2, c[3])
			return
		end
	end
end
function P372_FitPetCamera(idx)
	local nEra, strTypeName = Pet:GetPetTypeName(idx)
	P372_FitCamera("My_Pet", strTypeName)
end

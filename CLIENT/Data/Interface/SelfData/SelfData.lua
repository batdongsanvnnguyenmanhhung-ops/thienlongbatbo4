
local CTRL_NUM = 11
local CTRL = {};

local SELF_PAGE  = 0;
local OTHER_PAGE = 1;
local g_Current_Page;
local SELFDATA_TAB_TEXT = {};

local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_SelfData_Frame_UnifiedXPosition;
local g_SelfData_Frame_UnifiedYPosition;

--===============================================
-- OnLoad()
--===============================================
function SelfData_PreLoad()
	this:RegisterEvent("OPEN_PRIVATE_INFO",true);
	this:RegisterEvent("UPDATE_PRIVATE_INFO",false);
	this:RegisterEvent("OBJECT_CARED_EVENT",false);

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
end

function SelfData_OnLoad()
	--c¥m tinh
	SelfData_YearAnimal:ComboBoxAddItem("-",0);
	SelfData_YearAnimal:ComboBoxAddItem("ThØ",1);
	SelfData_YearAnimal:ComboBoxAddItem("Ngßu",2);
	SelfData_YearAnimal:ComboBoxAddItem("H±",3);
	SelfData_YearAnimal:ComboBoxAddItem("Th¯",4);
	SelfData_YearAnimal:ComboBoxAddItem("Thìn",5);
	SelfData_YearAnimal:ComboBoxAddItem("Xà",6);
	SelfData_YearAnimal:ComboBoxAddItem("Mã",7);
	SelfData_YearAnimal:ComboBoxAddItem("Dß½ng",8);
	SelfData_YearAnimal:ComboBoxAddItem("H¥u",9);
	SelfData_YearAnimal:ComboBoxAddItem("Kê",10);
	SelfData_YearAnimal:ComboBoxAddItem("C¦u",11);
	SelfData_YearAnimal:ComboBoxAddItem("Trß",12);

	--tïnh
	SelfData_Province:ComboBoxAddItem("-",		 0);
	SelfData_Province:ComboBoxAddItem("B¡c Kinh",  1);
	SelfData_Province:ComboBoxAddItem("Thiên tân",  2);
	SelfData_Province:ComboBoxAddItem("Thßþng Häi",  3);
	SelfData_Province:ComboBoxAddItem("Trùng Khánh",  4);
	SelfData_Province:ComboBoxAddItem("Hà B¡c",  5);
	SelfData_Province:ComboBoxAddItem("Liêu ninh",  6);
	SelfData_Province:ComboBoxAddItem("S½n Ðông",  7);
	SelfData_Province:ComboBoxAddItem("H¡c Long Giang",8);
	SelfData_Province:ComboBoxAddItem("S½n Tây",  9);
	SelfData_Province:ComboBoxAddItem("Cát Lâm",  10);
	SelfData_Province:ComboBoxAddItem("Thi¬m Tây",  11);
	SelfData_Province:ComboBoxAddItem("Hà Nam",  12);
	SelfData_Province:ComboBoxAddItem("An Huy",  13);
	SelfData_Province:ComboBoxAddItem("Giang Tô",  14);
	SelfData_Province:ComboBoxAddItem("H° B¡c",  15);
	SelfData_Province:ComboBoxAddItem("Chiªt Giang",  16);
	SelfData_Province:ComboBoxAddItem("H° Nam",  17);
	SelfData_Province:ComboBoxAddItem("Giang Tây",  18);
	SelfData_Province:ComboBoxAddItem("Phúc Kiªn",  19);
	SelfData_Province:ComboBoxAddItem("Ðài Loan",  20);
	SelfData_Province:ComboBoxAddItem("Nµi Mông C±",21);
	SelfData_Province:ComboBoxAddItem("Cam Túc",  22);
	SelfData_Province:ComboBoxAddItem("Ninh hÕ",  23);
	SelfData_Province:ComboBoxAddItem("TÑ Xuyên",  24);
	SelfData_Province:ComboBoxAddItem("Quý Châu",  25);
	SelfData_Province:ComboBoxAddItem("Vân Nam",  26);
	SelfData_Province:ComboBoxAddItem("Quäng Tây",  27);
	SelfData_Province:ComboBoxAddItem("Quäng Ðông",  28);
	SelfData_Province:ComboBoxAddItem("Häi Nam",  29);
	SelfData_Province:ComboBoxAddItem("Tân cß½ng",  30);
	SelfData_Province:ComboBoxAddItem("Thanh häi",  31);
	SelfData_Province:ComboBoxAddItem("Tây TÕng",  32);
	SelfData_Province:ComboBoxAddItem("Ma Cao",  33);
	SelfData_Province:ComboBoxAddItem("Hß½ng cäng",  34);
	SelfData_Province:ComboBoxAddItem("M£t khác",  35);

	 --Ma Cao   hß½ng cäng  cùng m£t khác

	--tính
	SelfData_Sex:ComboBoxAddItem("-",0);
	SelfData_Sex:ComboBoxAddItem("Nam",1);
	SelfData_Sex:ComboBoxAddItem("Næ",2);

	--nhóm máu
	SelfData_BloodType:ComboBoxAddItem("-",0);
	SelfData_BloodType:ComboBoxAddItem("A",1);
	SelfData_BloodType:ComboBoxAddItem("B",2);
	SelfData_BloodType:ComboBoxAddItem("AB",3);
	SelfData_BloodType:ComboBoxAddItem("O",4);


	--chòm sao
	SelfData_Constellation:ComboBoxAddItem("-",0);
	SelfData_Constellation:ComboBoxAddItem("Ma Kªt",1);
	SelfData_Constellation:ComboBoxAddItem("Bäo Bình",2);
	SelfData_Constellation:ComboBoxAddItem("Chòm song ngß",3);
	SelfData_Constellation:ComboBoxAddItem("Chòm bÕch dß½ng",4);
	SelfData_Constellation:ComboBoxAddItem("Chòm kim ngßu",5);
	SelfData_Constellation:ComboBoxAddItem("Song TØ",6);
	SelfData_Constellation:ComboBoxAddItem("Chòm cñ giäi",7);
	SelfData_Constellation:ComboBoxAddItem("Chòm sß tØ",8);
	SelfData_Constellation:ComboBoxAddItem("XØ næ tòa",9);
	SelfData_Constellation:ComboBoxAddItem("Thiên Bình",10);
	SelfData_Constellation:ComboBoxAddItem("B÷ CÕp",11);
	SelfData_Constellation:ComboBoxAddItem("XÕ thü tòa",12);

	CTRL[1] = SelfData_Age;
	CTRL[2] = SelfData_Sex;
	CTRL[3] = SelfData_Job;
	CTRL[4] = SelfData_School;
	CTRL[5] = SelfData_BloodType;
	CTRL[6] = SelfData_YearAnimal;
	CTRL[7] = SelfData_Constellation;
	CTRL[8] = SelfData_Province;
	CTRL[9] = SelfData_City;
	CTRL[10] = SelfData_EMail;
	CTRL[11] = SelfData_MessageBoard;

	SELFDATA_TAB_TEXT = {
		[0] = "Tr.b¸",
		"T.tin",
		"Thú",
		"KÜ th×a",
		"Khác",
		"MÕch",
	};

	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_SelfData_Frame_UnifiedXPosition	= SelfData_Frame : GetProperty("UnifiedXPosition");
	g_SelfData_Frame_UnifiedYPosition	= SelfData_Frame : GetProperty("UnifiedYPosition");

	--che ch¡n ngß¶i ch½i tß li®u trang ký trung'ði®n tØ bßu ki®n tß½ng quan nµi dung', TT62640
	SelfData_EMail_Text:Hide();
	SelfData_EMail:Hide();
end


--===============================================
-- OnEvent()
--===============================================
function SelfData_OnEvent(event)

	if event == "UPDATE_TOY_TIP" then
		SelfData_RefreshOtherInfoTip()
	end
	
	if ( event == "UPDATE_WILLGET_MISSION_TRACK" ) or (event=="TOGGLE_UPDATE_INFANT") or (event == "FINISH_MISSION")  then
		local nLevel =Player:GetLevel()
		 SelfData_Refresh_Page_Button(nLevel)
	end
	if ( event == "OPEN_PRIVATE_INFO" ) then
		local LocArg = arg0;
		SelfData_SetTabColor(1);

		if(LocArg ~= "self")     then
			return;
		end

		this:Show();
		objCared = SystemSetup:GetCaredObjId();
		this:CareObject(objCared, 1, "SelfData");

		SelfData_SelfEquip:SetCheck(0);
		SelfData_SelfData:SetCheck(1);
		SelfData_Pet:SetCheck(0);

		if(LocArg == "self")     then
			local selfUnionPos = Variable:GetVariable("SelfUnionPos");
			if(selfUnionPos ~= nil) then
				SelfData_Frame:SetProperty("UnifiedPosition", selfUnionPos);
			end

			g_Current_Page = SELF_PAGE;
			SelfData_UpdateFrame("self");
			for i=1 ,CTRL_NUM  do
				CTRL[i]:Enable();
			end
			SelfData_DataShareMode:Show();
			SelfData_Accept:Show();
			SelfData_DataShareMode_Text:Show()
			SelfData_Pet:Show();
		else
			local otherUnionPos = Variable:GetVariable("OtherUnionPos");
			if(otherUnionPos ~= nil) then
				SelfData_Frame:SetProperty("UnifiedPosition", otherUnionPos);
			end

			g_Current_Page = OTHER_PAGE;
			SelfData_UpdateFrame("other");
			for i=1 ,CTRL_NUM  do
				CTRL[i]:Disable();
			end
			SelfData_DataShareMode:Hide();
			SelfData_Accept:Hide();
			SelfData_DataShareMode_Text:Hide();
			SelfData_Pet:Hide();
			SelfData_Ride: Hide();
			SelfData_OtherInfo:Hide();
			SelfData_JingMai:Hide()
		end
		local nLevel =Player:GetLevel()
		 SelfData_Refresh_Page_Button(nLevel)

	elseif (event == "OBJECT_CARED_EVENT") then

		if(tonumber(arg0) ~= objCared) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1=="destroy") then
			g_InitiativeClose = 1;
			this:Hide();

			--hüy bö quan tâm
			this:CareObject(objCared, 0, "SelfData");
		end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		SelfData_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		SelfData_Frame_On_ResetPos()
	elseif(event == "MARTIAL_UPDATE"  or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		SelfData_RefreshWuYiTip()
	end
end

--===============================================
-- UpdateFrame()
--===============================================
function SelfData_UpdateFrame(whose)

	--tiêu ð« bi¬u hi®n ngß¶i ch½i tên
	local szName = SystemSetup:GetPrivateInfo(whose,"name");
 	SelfData_PageHeader:SetText("#gFF0FA0"..szName);

	local nType = SystemSetup:GetPrivateInfo(whose,"type");
	if nType == 0      then
		SelfData_Mode1:SetCheck(1);
		SelfData_Mode2:SetCheck(0);
		SelfData_Mode3:SetCheck(0);

	elseif nType == 1  then
		SelfData_Mode1:SetCheck(0);
		SelfData_Mode2:SetCheck(1);
		SelfData_Mode3:SetCheck(0);

	elseif nType == 2  then
		SelfData_Mode1:SetCheck(0);
		SelfData_Mode2:SetCheck(0);
		SelfData_Mode3:SetCheck(1);

	end

	local szGuid = SystemSetup:GetPrivateInfo(whose,"guid");


	local nAge = SystemSetup:GetPrivateInfo(whose,"age");
	SelfData_Age:SetText(tostring(nAge));


	local nSex = SystemSetup:GetPrivateInfo(whose,"sex");

	SelfData_Sex:SetCurrentSelect(nSex);

	local szJob = SystemSetup:GetPrivateInfo(whose,"job");
	SelfData_Job:SetText(szJob);


	local szSchool = SystemSetup:GetPrivateInfo(whose,"school");
	SelfData_School:SetText(szSchool);

	local nBlood = SystemSetup:GetPrivateInfo(whose,"blood");

	SelfData_BloodType:SetCurrentSelect(nBlood);

	local nAnimal = SystemSetup:GetPrivateInfo(whose,"animal");

	SelfData_YearAnimal:SetCurrentSelect(nAnimal);

	local nConsella = SystemSetup:GetPrivateInfo(whose,"Consella");

	SelfData_Constellation:SetCurrentSelect(nConsella);

	local nProvince = SystemSetup:GetPrivateInfo(whose,"Province");

	SelfData_Province:SetCurrentSelect(nProvince);

	local szCity = SystemSetup:GetPrivateInfo(whose,"city");
	SelfData_City:SetText(szCity);


	local szEmail = SystemSetup:GetPrivateInfo(whose,"email");
	SelfData_EMail:SetText(szEmail);


	local szLuck = SystemSetup:GetPrivateInfo(whose,"luck");
	SelfData_MessageBoard:SetText("");


end

--===============================================
-- Accept()
--===============================================
function SelfData_Accept_Clicked()

	local nType;
	if SelfData_Mode1:GetCheck() == 1     	then
		nType = 0;
	elseif SelfData_Mode2:GetCheck() == 1   then
		nType = 1;
	elseif SelfData_Mode3:GetCheck() == 1   then
		nType = 2;
	end

	local bCanUse=1;

	bCanUse = SystemSetup:SetPrivateInfo("self", "type", 		nType);
	--SystemSetup:SetPrivateInfo("self", "guid", 		2);

	if(bCanUse == 0)  then
		return;
	end

	local nAge = SelfData_Age:GetText();
	bCanUse = SystemSetup:SetPrivateInfo("self", "age", 		nAge);
	if(bCanUse == 0)  then
		return;
	end

	local szSex,nSex = SelfData_Sex:GetCurrentSelect();
	bCanUse = SystemSetup:SetPrivateInfo("self", "sex", 		nSex);
	if(bCanUse == 0)  then
		return;
	end

	local szJob = SelfData_Job:GetText();
	bCanUse = SystemSetup:SetPrivateInfo("self", "job", 		szJob);
	if(bCanUse == 0)  then
		return;
	end

	local szSchool = SelfData_School:GetText();
	bCanUse = SystemSetup:SetPrivateInfo("self", "school",	szSchool);
	if(bCanUse == 0)  then
		return;
	end

	local szBlood,nBlood = SelfData_BloodType:GetCurrentSelect();
	bCanUse = SystemSetup:SetPrivateInfo("self", "blood", 	nBlood);
	if(bCanUse == 0)  then
		return;
	end

	local szAnimal,nAnimal = SelfData_YearAnimal:GetCurrentSelect();
	bCanUse = SystemSetup:SetPrivateInfo("self", "animal",	nAnimal);
	if(bCanUse == 0)  then
		return;
	end

	local szConsella,nConsella = SelfData_Constellation:GetCurrentSelect();
	bCanUse = SystemSetup:SetPrivateInfo("self", "Consella",nConsella);
	if(bCanUse == 0)  then
		return;
	end

	local szProvince,nProvince = SelfData_Province:GetCurrentSelect();
	bCanUse = SystemSetup:SetPrivateInfo("self", "Province",nProvince);
	if(bCanUse == 0)  then
		return;
	end

	local szCity = SelfData_City:GetText();
	bCanUse = SystemSetup:SetPrivateInfo("self", "city", 		szCity);
	if(bCanUse == 0)  then
		return;
	end

	local szEmail = SelfData_EMail:GetText();
	bCanUse = SystemSetup:SetPrivateInfo("self", "email", 	szEmail);
	if(bCanUse == 0)  then
		return;
	end

	local szLuck = SelfData_MessageBoard:GetText();
	bCanUse = SystemSetup:SetPrivateInfo("self", "luck", 		szLuck);
	if(bCanUse == 0)  then
		return;
	end

	--ð® trình
	SystemSetup:ApplyPrivateInfo();

	this:Hide();
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "SelfData");

end

--===============================================
-- Tá Khai
--===============================================
function SelfData_SelfEquip_Down()
	if( g_Current_Page == SELF_PAGE )     then
		Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
		SystemSetup:OpenEquipFrame("self");
	else
		Variable:SetVariable("OtherUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
		SystemSetup:OpenEquipFrame("other");
	end

	--hüy bö quan tâm
	this:CareObject(objCared, 0, "SelfData");
end

--===============================================
-- Tá Khai
--===============================================
function SelfData_Pet_Down()

	if( g_Current_Page == SELF_PAGE )     then
		Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
		SystemSetup:OpenPetFrame("self");
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "SelfData");

	else
		Variable:SetVariable("OtherUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
		SystemSetup:OpenPetFrame("other");
	end


end

--===============================================
-- OnHiden
--===============================================
function SelfData_Frame_OnHiden()
	SelfData_Job:SetProperty("DefaultEditBox", "False");
	SelfData_School:SetProperty("DefaultEditBox", "False");
	SelfData_City:SetProperty("DefaultEditBox", "False");
	SelfData_EMail:SetProperty("DefaultEditBox", "False");

	SelfData_Age:SetProperty("DefaultEditBox", "False");
	SelfData_MessageBoard:SetProperty("DefaultEditBox", "False");
end

--===============================================
-- SetTabColor
--===============================================
function SelfData_SetTabColor(idx)
	if(idx == nil or idx < 0 or idx > 5) then
		return;
	end


	local i = 0;
	local selColor = "#Y";
	local noselColor = "";
	local tab = {
								[0] = SelfData_SelfEquip,
								SelfData_SelfData,
								SelfData_Pet,
								SelfData_Ride,
								SelfData_OtherInfo,
								SelfData_JingMai,
							};

	while i < 6 do
		if(i == idx) then
			tab[i]:SetText(selColor..SELFDATA_TAB_TEXT[i]);
		else
			tab[i]:SetText(noselColor..SELFDATA_TAB_TEXT[i]);
		end
		i = i + 1;
	end
end

--Th¥n Mµc Vß½ng Ðïnh
function SelfData_ShenDing_Switch()
	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

function SelfData_Ride_Switch()
	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
	OpenRidePage();
	SelfData_SelfEquip : SetCheck(0);
	SelfData_SelfData : SetCheck(1);
	SelfData_Pet : SetCheck(0);
	SelfData_Ride : SetCheck(0);
	SelfData_OtherInfo : SetCheck(0);
	SelfData_JingMai : SetCheck(0);
	SelfData_SetTabColor(1);
end

function SelfData_Other_Info_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
	OtherInfoPage();
	SelfData_SelfEquip : SetCheck(0);
	SelfData_SelfData : SetCheck(1);
	SelfData_Pet : SetCheck(0);
	SelfData_Ride : SetCheck(0);
	SelfData_OtherInfo : SetCheck(0);
	SelfData_JingMai : SetCheck(0);
	SelfData_SetTabColor(1);
end

function SelfData_Xiulian_Switch()
    nLevel = Player:GetData("LEVEL")
	if(nLevel >= 70) then
		Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
		XiuLianPage();
	else
	    SelfData_Xiulian : SetCheck(0)
	    PushDebugMessage("#{XL_090707_62}")
	end
end

function SelfData_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

--bi¬u hi®n võ h°n UI
function SelfData_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function SelfData_Frame_On_ResetPos()

	SelfData_Frame : SetProperty("UnifiedXPosition", g_SelfData_Frame_UnifiedXPosition);
	SelfData_Frame : SetProperty("UnifiedYPosition", g_SelfData_Frame_UnifiedYPosition);

end

function SelfData_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

function SelfData_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

function SelfData_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
	if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		SelfEquip_SetTabColor(0);
	else
		PushDebugMessage("Chßa kích hoÕt ðÑa con")
	end
end


function SelfData_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetLevel() < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();

end

function SelfData_OpenBaoJian()

	local nLevel =Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();
end


function SelfData_Refresh_Page_Button( nLevel)

	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		SelfData_ShenDing:Disable()
		SelfData_ShenDing_tips:Show()
	--	SelfData_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		SelfData_ShenDing:Enable()
		SelfData_ShenDing_tips:Hide()
	end
	--ðÑa con
	if ( nLevel < 50  and DataPool:GetInfantLevel() > 0) then
		SelfData_Infant:Disable()
		SelfData_Infant_tips:Show()
	--	SelfData_Infant:SetToolTip("#{RWYQ_150707_01}")
	else
		SelfData_Infant:Enable()
		SelfData_Infant_tips:Hide()
	end
	--võ h°n
--	if ( nLevel < 65 ) then
--		SelfData_Wuhun:Disable()
--		SelfData_Wuhun_tips:Show()
	--	SelfData_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		SelfData_Wuhun:Enable()
		SelfData_Wuhun_tips:Hide()
--	end
	--tu luy®n
	if ( nLevel < 70 ) then
		SelfData_Xiulian:Disable()
		SelfData_Xiulian_tips:Show()
	--	SelfData_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		SelfData_Xiulian:Enable()
		SelfData_Xiulian_tips:Hide()
	end
	--bí t¸ch
	if nLevel < 75 then
		SelfData_Miji:Disable()
		SelfData_Miji_tips:Show()
	--	SelfData_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		SelfData_Miji:Enable()
		SelfData_Miji_tips:Hide()
	end
	--chân nguyên
	if nLevel < 80 then
		SelfData_ZhenYuan:Disable()
		SelfData_ZhenYuan_tips:Show()
	--	SelfData_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		SelfData_ZhenYuan:Enable()
		SelfData_ZhenYuan_tips:Hide()
	end
	--hi®p ¤n
	if ( nLevel < 85 ) then
		SelfData_JueWei:Disable()
		SelfData_JueWei_tips:Show()
	--	SelfData_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		SelfData_JueWei:Enable()
		SelfData_JueWei_tips:Hide()
	end
	--kinh mÕch
	if nLevel < 90  then
		SelfData_JingMai:Disable()
		SelfData_JingMai_tips:Show()
	--	SelfData_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		SelfData_JingMai:Enable()
		SelfData_JingMai_tips:Hide()
	end

	if ( nLevel < 85 ) then
		SelfData_BaoJian:Disable()
		SelfData_BaoJian_tips:Show()
	else
		SelfData_BaoJian:Enable()
		SelfData_BaoJian_tips:Hide()
	end
	
	--võ ý
	if nLevel > 85 then
		SelfData_WuYi:Enable()
		SelfData_WuYi_tips:Hide()
	else
		SelfData_WuYi:Disable()
		SelfData_WuYi_tips:Show()
	end
	SelfData_RefreshWuYiTip()
	--chín tinh th¥n khí DIYkÛ nång
	if nLevel > 85 then
		SelfData_ShenQi:Enable()
		SelfData_ShenQi_tips:Hide()
	else
		SelfData_ShenQi:Disable()
		SelfData_ShenQi_tips:Show()
	end

	SelfData_RefreshOtherInfoTip()

	if nLevel > 85 then
		SelfData_Armor:Enable()
		SelfData_Armor_tips:Hide()
	else
		SelfData_Armor:Disable()
		SelfData_Armor_tips:Show()
	end

end

function SelfData_OpenWuYi()
	local nLevel =Player:GetLevel()
	if( nLevel < 85) then
		PushDebugMessage("Chßa m· ra võ ý h® th¯ng")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()	
end

-- chín tinh th¥n khí DIYkÛ nång
function SelfData_OpenShenQi()
	local nLevel =Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{JXSQ_170804_85}")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1);
	--PushEvent("SUPERWEAPONDIYSKILL_OPENUI")	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
end

function SelfData_RefreshWuYiTip()

	SelfData_WuYi_Buttontips:Hide()

end

function SelfData_RefreshOtherInfoTip()
	SelfData_OtherInfo_ButtonTips:Hide()
end

--nµi giáp
function SelfData_Armor_Page_Switch()
	local nLevel = Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{NJBZ_220816_13}")
		return
	end
	

	Variable:SetVariable("SelfUnionPos", SelfData_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022110701)
end

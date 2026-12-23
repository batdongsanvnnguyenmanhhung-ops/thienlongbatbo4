
local CTRL_NUM = 11
local CTRL = {};

local SELFDATA_TAB_TEXT = {};

local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;

local g_TargetData_Frame_UnifiedPosition;

--===============================================
-- OnLoad()
--===============================================
function TargetData_PreLoad()
	this:RegisterEvent("OPEN_PRIVATE_INFO",true);
	this:RegisterEvent("UPDATE_PRIVATE_INFO",false);
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

end

function TargetData_OnLoad()
	--c¥m tinh
	TargetData_YearAnimal:ComboBoxAddItem("-",0);
	TargetData_YearAnimal:ComboBoxAddItem("ThØ",1);
	TargetData_YearAnimal:ComboBoxAddItem("Ngßu",2);
	TargetData_YearAnimal:ComboBoxAddItem("H±",3);
	TargetData_YearAnimal:ComboBoxAddItem("Th¯",4);
	TargetData_YearAnimal:ComboBoxAddItem("Thìn",5);
	TargetData_YearAnimal:ComboBoxAddItem("Xà",6);
	TargetData_YearAnimal:ComboBoxAddItem("Mã",7);
	TargetData_YearAnimal:ComboBoxAddItem("Dß½ng",8);
	TargetData_YearAnimal:ComboBoxAddItem("H¥u",9);
	TargetData_YearAnimal:ComboBoxAddItem("Kê",10);
	TargetData_YearAnimal:ComboBoxAddItem("C¦u",11);
	TargetData_YearAnimal:ComboBoxAddItem("Trß",12);

	--tïnh
	TargetData_Province:ComboBoxAddItem("-",		 0);
	TargetData_Province:ComboBoxAddItem("B¡c Kinh",  1);
	TargetData_Province:ComboBoxAddItem("Thiên tân",  2);
	TargetData_Province:ComboBoxAddItem("Thßþng Häi",  3);
	TargetData_Province:ComboBoxAddItem("Trùng Khánh",  4);
	TargetData_Province:ComboBoxAddItem("Hà B¡c",  5);
	TargetData_Province:ComboBoxAddItem("Liêu ninh",  6);
	TargetData_Province:ComboBoxAddItem("S½n Ðông",  7);
	TargetData_Province:ComboBoxAddItem("H¡c Long Giang",8);
	TargetData_Province:ComboBoxAddItem("S½n Tây",  9);
	TargetData_Province:ComboBoxAddItem("Cát Lâm",  10);
	TargetData_Province:ComboBoxAddItem("Thi¬m Tây",  11);
	TargetData_Province:ComboBoxAddItem("Hà Nam",  12);
	TargetData_Province:ComboBoxAddItem("An Huy",  13);
	TargetData_Province:ComboBoxAddItem("Giang Tô",  14);
	TargetData_Province:ComboBoxAddItem("H° B¡c",  15);
	TargetData_Province:ComboBoxAddItem("Chiªt Giang",  16);
	TargetData_Province:ComboBoxAddItem("H° Nam",  17);
	TargetData_Province:ComboBoxAddItem("Giang Tây",  18);
	TargetData_Province:ComboBoxAddItem("Phúc Kiªn",  19);
	TargetData_Province:ComboBoxAddItem("Ðài Loan",  20);
	TargetData_Province:ComboBoxAddItem("Nµi Mông C±",21);
	TargetData_Province:ComboBoxAddItem("Cam Túc",  22);
	TargetData_Province:ComboBoxAddItem("Ninh hÕ",  23);
	TargetData_Province:ComboBoxAddItem("TÑ Xuyên",  24);
	TargetData_Province:ComboBoxAddItem("Quý Châu",  25);
	TargetData_Province:ComboBoxAddItem("Vân Nam",  26);
	TargetData_Province:ComboBoxAddItem("Quäng Tây",  27);
	TargetData_Province:ComboBoxAddItem("Quäng Ðông",  28);
	TargetData_Province:ComboBoxAddItem("Häi Nam",  29);
	TargetData_Province:ComboBoxAddItem("Tân cß½ng",  30);
	TargetData_Province:ComboBoxAddItem("Thanh häi",  31);
	TargetData_Province:ComboBoxAddItem("Tây TÕng",  32);
	TargetData_Province:ComboBoxAddItem("Ma Cao",  33);
	TargetData_Province:ComboBoxAddItem("Hß½ng cäng",  34);
	TargetData_Province:ComboBoxAddItem("M£t khác",  35);

	 --Ma Cao   hß½ng cäng  cùng m£t khác

	--tính
	TargetData_Sex:ComboBoxAddItem("-",0);
	TargetData_Sex:ComboBoxAddItem("Nam",1);
	TargetData_Sex:ComboBoxAddItem("Næ",2);

	--nhóm máu
	TargetData_BloodType:ComboBoxAddItem("-",0);
	TargetData_BloodType:ComboBoxAddItem("A",1);
	TargetData_BloodType:ComboBoxAddItem("B",2);
	TargetData_BloodType:ComboBoxAddItem("AB",3);
	TargetData_BloodType:ComboBoxAddItem("O",4);


	--chòm sao
	TargetData_Constellation:ComboBoxAddItem("-",0);
	TargetData_Constellation:ComboBoxAddItem("Ma Kªt",1);
	TargetData_Constellation:ComboBoxAddItem("Bäo Bình",2);
	TargetData_Constellation:ComboBoxAddItem("Chòm song ngß",3);
	TargetData_Constellation:ComboBoxAddItem("Chòm bÕch dß½ng",4);
	TargetData_Constellation:ComboBoxAddItem("Chòm kim ngßu",5);
	TargetData_Constellation:ComboBoxAddItem("Song TØ",6);
	TargetData_Constellation:ComboBoxAddItem("Chòm cñ giäi",7);
	TargetData_Constellation:ComboBoxAddItem("Chòm sß tØ",8);
	TargetData_Constellation:ComboBoxAddItem("XØ næ tòa",9);
	TargetData_Constellation:ComboBoxAddItem("Thiên Bình",10);
	TargetData_Constellation:ComboBoxAddItem("B÷ CÕp",11);
	TargetData_Constellation:ComboBoxAddItem("XÕ thü tòa",12);

	CTRL[1] = TargetData_Age;
	CTRL[2] = TargetData_Sex;
	CTRL[3] = TargetData_Job;
	CTRL[4] = TargetData_School;
	CTRL[5] = TargetData_BloodType;
	CTRL[6] = TargetData_YearAnimal;
	CTRL[7] = TargetData_Constellation;
	CTRL[8] = TargetData_Province;
	CTRL[9] = TargetData_City;
	CTRL[10] = TargetData_EMail;
	CTRL[11] = TargetData_MessageBoard;

	SELFDATA_TAB_TEXT = {
		[0] = "Tr.b¸",
		"Tß li®u",
		"Bí t¸ch",
		"Trân thú",
		"KÜ th×a",
		"Kinh mÕch",
	};

	--che ch¡n ngß¶i ch½i tß li®u trang ký trung'ði®n tØ bßu ki®n tß½ng quan nµi dung', TT62640
	TargetData_EMail_Text:Hide();
	TargetData_EMail:Hide();

	 g_TargetData_Frame_UnifiedPosition=TargetData_Frame:GetProperty("UnifiedPosition");
end

function TargetData_SetTabColor(idx)

	local i = 0;
	local selColor = "#e010101#Y";
	local noselColor = "#e010101";
	local tab = {
								[0] = TargetData_SelfEquip,
								TargetData_TargetData,
								TargetData_Miji,
								TargetData_Pet,
								TargetData_Ride,
								TargetData_JingMai,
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
--===============================================
-- OnEvent()
--===============================================
function TargetData_OnEvent(event)
	if ( event == "OPEN_PRIVATE_INFO" ) then
		if(arg0 ~= "other")     then
			return;
		end
		local obj_id = CachedTarget:GetData("NPCID", 1)
		if (type(obj_id) ~="number") then
			PushDebugMessage ("#{JSCK_90507_1}")				-- ???????????????
			return
		end
		this:CareObject(obj_id , 1)

		this:Show();
--		TargetData_SetTabColor(1);
		TargetData_SelfEquip:SetCheck(0);
		TargetData_TargetData:SetCheck(1);

		local otherUnionPos = Variable:GetVariable("OtherUnionPos");
		if(otherUnionPos ~= nil) then
			TargetData_Frame:SetProperty("UnifiedPosition", otherUnionPos);
		end

		TargetData_UpdateFrame("other");
		for i=1 ,CTRL_NUM -1   do
			CTRL[i]:Disable();
		end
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

	elseif (event == "ADJEST_UI_POS" ) then
		TargetData_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		TargetData_Frame_On_ResetPos()

	end
end

--===============================================
-- UpdateFrame()
--===============================================
function TargetData_UpdateFrame(whose)

	--tiêu ð« bi¬u hi®n ngß¶i ch½i tên
	local szName = SystemSetup:GetPrivateInfo(whose,"name");
 	TargetData_PageHeader:SetText("#gFF0FA0"..szName);

	local szGuid = SystemSetup:GetPrivateInfo(whose,"guid");
	TargetData_ID:SetText("ID:".. szGuid);

	local nAge = SystemSetup:GetPrivateInfo(whose,"age");
	TargetData_Age:SetText(tostring(nAge));

	local nSex = SystemSetup:GetPrivateInfo(whose,"sex");
	TargetData_Sex:SetCurrentSelect(nSex);

	local szJob = SystemSetup:GetPrivateInfo(whose,"job");
	TargetData_Job:SetText(szJob);

	local szSchool = SystemSetup:GetPrivateInfo(whose,"school");
	TargetData_School:SetText(szSchool);

	local nBlood = SystemSetup:GetPrivateInfo(whose,"blood");
	TargetData_BloodType:SetCurrentSelect(nBlood);

	local nAnimal = SystemSetup:GetPrivateInfo(whose,"animal");
	TargetData_YearAnimal:SetCurrentSelect(nAnimal);

	local nConsella = SystemSetup:GetPrivateInfo(whose,"Consella");
	TargetData_Constellation:SetCurrentSelect(nConsella);

	local nProvince = SystemSetup:GetPrivateInfo(whose,"Province");
	TargetData_Province:SetCurrentSelect(nProvince);

	local szCity = SystemSetup:GetPrivateInfo(whose,"city");
	TargetData_City:SetText(szCity);

	local szEmail = SystemSetup:GetPrivateInfo(whose,"email");
	TargetData_EMail:SetText(szEmail);

	local szLuck = SystemSetup:GetPrivateInfo(whose,"luck");
	TargetData_MessageBoard:SetText("");
end

--===============================================
-- Tá Khai
--===============================================
function TargetData_TargetEquip_Down()
	Variable:SetVariable("OtherUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201810071)
	this:CareObject(objCared, 0, "SelfData");
end

--===============================================
-- Tá Khai
--===============================================
function TargetData_OtherPet_Down()

	Variable:SetVariable("OtherUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPetFrame("other");

end

--===============================================
-- OnHiden
--===============================================
function TargetData_Frame_OnHiden()
	TargetData_Job:SetProperty("DefaultEditBox", "False");
	TargetData_School:SetProperty("DefaultEditBox", "False");
	TargetData_City:SetProperty("DefaultEditBox", "False");
	TargetData_EMail:SetProperty("DefaultEditBox", "False");
	TargetData_Age:SetProperty("DefaultEditBox", "False");
	TargetData_MessageBoard:SetProperty("DefaultEditBox", "False");
end


function TargetData_Ride_Switch()
	Variable:SetVariable("SelfUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1);
	OpenRidePage();
end

function TargetData_Other_Info_Page_Switch()
	Variable:SetVariable("SelfUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1);
	OtherInfoPage();
end

--Th¥n Mµc Vß½ng Ðïnh
function TargetData_TargetShenDing_Down()
	Variable:SetVariable("OtherUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1);
	local nLevel = CachedTarget:GetData("LEVEL",1);
	if nLevel == nil or nLevel < 15 then
		PushDebugMessage( "#{XLDL_140606_63}" );
	else
		PushEvent("UI_COMMAND",1000000086)
		this:Hide()
	end	
end

function TargetData_OtherArmor_Down()
	Variable:SetVariable("OtherUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110901)
	this:Hide()
end

--võ h°n

function TargetData_TargetWuhun_Switch()
	Variable:SetVariable("OtherUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenOtherWuhun();
	this:Hide()
end

--kinh mÕch
function TargetData_OtherJingMai_Down()
	Variable:SetVariable("OtherUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019012102)
	this:Hide()
end

function TargetData_Frame_On_ResetPos()
	TargetData_Frame:SetProperty("UnifiedPosition", g_TargetData_Frame_UnifiedPosition);
end

function TargetData_ZhenYuan_Down()
	Variable:SetVariable("OtherUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",1000000092)
	this:Hide()
end

function TargetData_TargetMiji_Down()
	Variable:SetVariable("OtherUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201304023)
	this:Hide()
end

function TargetData_OpenBaoJian()
	Variable:SetVariable("OtherUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",1000000083)
	this:Hide()
end

function TargetData_OpenWuYi()
	Variable:SetVariable("OtherUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019012005)
	this:Hide()
end

function TargetData_OpenShenQi()
	Variable:SetVariable("OtherUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI_Target")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_Parameter(0,GetTargetMenuGUID())
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
	this:Hide()
end

function TargetData_TargetInfant_Switch()
	PushEvent("UI_COMMAND",89014543)
	this:Hide()
end 
function Lua_ToggleTargetZhenYuanPage(PlayerID)
	PushEvent("UI_COMMAND",1000000092)
end
function TargetData_JueWei_Page_Switch() 
	Variable:SetVariable("OtherUnionPos", TargetData_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022031381);
	this:Hide()
end 
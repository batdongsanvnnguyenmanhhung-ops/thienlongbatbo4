
HHChoice_Catalog = {
    {id=25001, level=85, index=0, name="Äo Hóa Bång Yêu"},
    {id=25002, level=85, index=1, name="Huy­n Hoá Công Tôn Thánh"},
    {id=25011, level=85, index=0, name="Äo Hóa Tôn MÛ MÛ"},
    {id=25012, level=85, index=1, name="Huy­n Hoá Lâm Sung"},
    {id=25021, level=85, index=0, name="Äo Hóa Thüy Phï Ð¥u Lînh"},
    {id=25022, level=85, index=1, name="Huy­n Hoá Lô Quân D§t"},
    {id=25351, level=95, index=0, name="Äo Hóa T¥n Vß½ng"},
    {id=25352, level=95, index=1, name="Huy­n Hoá Quan Th¸nh"},
    {id=25361, level=95, index=0, name="Äo Hóa Vi­n C± KÏ H°n"},
    {id=25362, level=95, index=1, name="Huy­n Hoá T¯ng Khß½ng"},
    {id=25411, level=95, index=0, name="Äo Hóa Cáp ÐÕi Bá"},
    {id=25412, level=95, index=1, name="Huy­n Hoá L² Chí Sanh"},
    {id=59001, level=85, index=0, name="Ma Hát LÕc HÕng Vû Ngu C½", height=0.66, distance=3.90},
    {id=59011, level=85, index=0, name="HÕ Nh§t BÕch TrÕch Bäo Bäo", height=2.07, distance=21.80},
    {id=59021, level=85, index=0, name="Höa KÏ Lân M¾i Bäo Bäo", height=1.83, distance=9.90},
    {id=59031, level=85, index=0, name="Ma Hát LÕc Ninh Thái Th¥n", height=0.61, distance=3.20},
    {id=59041, level=85, index=0, name="Th¥n Long Thü Hµ DÕ Trú", height=1.16, distance=6.90},
    {id=59051, level=95, index=0, name="Ma Hát LÕc HÕng Vû Ngu C½", height=0.66, distance=3.90},
    {id=59061, level=95, index=0, name="HÕ Nh§t BÕch TrÕch Bäo Bäo", height=2.07, distance=21.80},
    {id=59071, level=95, index=0, name="Höa KÏ Lân M¾i Bäo Bäo", height=1.83, distance=9.90},
    {id=59081, level=95, index=0, name="Ma Hát LÕc Ninh Thái Th¥n", height=0.61, distance=3.20},
    {id=59091, level=95, index=0, name="Th¥n Long Thü Hµ DÕ Trú", height=1.16, distance=6.90},
}
local HHChoice_Items = {}
local HHChoice_Selected = 0
local g_petNum = 0;
local g_CurSel = -1;
local g_Icon = "";

local Max_BtnNum = 10;
local PetNames = {
	"Trân Thú trß·ng thành",
	"Trân Thú Bäo Bäo",
	"Biªn d¸ c¤p 1",
	"Biªn d¸ c¤p 2",
	"Biªn d¸ c¤p 3",
	"Biªn d¸ c¤p 4",
	"Biªn d¸ c¤p 5",
	"Biªn d¸ c¤p 6",
	"Biªn d¸ c¤p 7",
	"Biªn d¸ c¤p 8",
};
local PetNames_HH = {
	"Biªn äo trân thú 1",
	"Biªn äo trân thú 2",
	"Biªn äo trân thú 3",
	"Biªn äo trân thú 4",
	"Biªn äo trân thú 5",
	"Biªn äo trân thú 6",
	"Biªn äo trân thú 7",
	"Biªn äo trân thú 8",
	"Biªn äo trân thú 9",
	"Biªn äo trân thú 10",
};

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_PetJian_Frame_UnifiedXPosition;
local g_PetJian_Frame_UnifiedYPosition;

function PetJian_PreLoad()
	this:RegisterEvent("OPEN_PETJIAN_DLG");
	this:RegisterEvent("PLAYER_LEAVE_WORLD");

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function PetJian_OnLoad()

	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_PetJian_Frame_UnifiedXPosition	= PetJian_Frame : GetProperty("UnifiedXPosition");
	g_PetJian_Frame_UnifiedYPosition	= PetJian_Frame : GetProperty("UnifiedYPosition");

end

function PetJian_OnEvent(event)
	if ( event == "OPEN_PETJIAN_DLG" ) then
		PetJian_Init()
		this:Show();
	end
	if ( event == "PLAYER_LEAVE_WORLD" ) then
		this:Hide();
		g_petNum = 0;
		g_CurSel = -1;
		g_Icon = "";
	end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		PetJian_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí	
		PetJian_Frame_On_ResetPos()
	end

end

function PetJian_Init()
    HHChoice_Selected = 0
    PetJian_ChooseAppearance:Hide()
    if HHChoice_Mode == 1 then
        HHChoice_Items = {}
        PetJian_List:ClearListBox()
        PetJian_PageHeader:SetText("Ch÷n ngoÕi hình sau äo hóa")
        PetJian_List_Text:SetText("Ch÷n hình ð¬ xem thØ")
        PetJian_ChooseAppearance:Show()
        PetJian_ChooseAppearance:Disable()
        for i = 1, table.getn(HHChoice_Catalog) do
            local t = HHChoice_Catalog[i]
            if t.level == HHChoice_Level then
                table.insert(HHChoice_Items,t)
                PetJian_List:AddItem(t.name,table.getn(HHChoice_Items)-1)
            end
        end
        PetJian_FakeObject:SetFakeObject("")
        PetJian_List:SetItemSelectByItemID(0)
        HHChoice_Preview(1)
        return
    end
    PetJian_PageHeader:SetText("#{Pet_Jian_Title_Name}")
    PetJian_List_Text:SetText("#{INTERFACE_XML_1048}")
	PetJian_List : ClearListBox();
	g_petNum = DataPool:GetPetsOneTypeNum();
	g_CurSel = -1;
	if(Max_BtnNum <  g_petNum) then
		g_petNum = Max_BtnNum;
	end
	--------------------------------------------------
	--Buttons
	local isHH = DataPool:IsPetsOneType_HH()
	
	for i = 1 , g_petNum do
		if isHH == 1 then 
			PetJian_List : AddItem(PetNames_HH[i], i-1);
		else
			PetJian_List : AddItem(PetNames[i], i-1);
		end
	end
	--cam ch¸u lña ch÷n cu¯i cùng mµt cái
	PetJian_List : SetItemSelectByItemID(g_petNum - 1);
	PetJian_SelectOneType(g_petNum);
end

function PetJian_Onshow()
	---------------------------------------------------------
	--DisableSomeThing
	PetJian_FakeObject : SetFakeObject( "" );
	PetJianFood_Type   : Hide();
	PetJianAttack_Type : Hide();
	PetJian_NeedLevel  : Hide();
	PetJian_Model_TurnLeft : Disable();
	PetJian_Model_TurnRight: Disable();

	if(g_CurSel < 0 or g_petNum <= 0)then
		return;
	end
	PetJian_FakeObject : SetFakeObject( "" );
	DataPool : PetsOneType_SetModel(g_CurSel);
	---------------------------------------------------------------------
	-- fake obj
	PetJian_FakeObject : SetFakeObject("PetOneType_Pet");
	P372_FitCamera("PetOneType_Pet", P372_JianType)
	PetJian_Model_TurnLeft : Enable();
	PetJian_Model_TurnRight: Enable();
	PetJian_NeedLevel      : Show();
	---------------------------------------------------
	--get TakeLevel
	local nTakeLevel = DataPool : PetsOneType_GetAttr(g_CurSel,"takelevel");
	local strNeedLevelColor = "";
	if( nTakeLevel > Player:GetData( "LEVEL" ) )then
		strNeedLevelColor ="#cFF0000";
	else
		strNeedLevelColor ="#c00FF00";
	end
	local strNeedLevel = strNeedLevelColor..tostring( nTakeLevel ).." c¤p#W mang theo";
	PetJian_NeedLevel:SetText( strNeedLevel );
	-----------------------------------------------------
	--get AttackTrait (tÕm thiªu)
	strName,strIcon = DataPool : PetsOneType_GetAttr(g_CurSel,"attacktype");
	if strIcon ~= "" then
		PetJianAttack_Type : SetProperty( "Image", "set:Button6 image:"..strIcon )
		PetJianAttack_Type : SetToolTip(strName)
		PetJianAttack_Type : Show();
	end
	-----------------------------------------------------
	--get FoodType 
	local food = DataPool : PetsOneType_GetAttr(g_CurSel,"food");
	strName = "";
	if(food >= 1000) then
		strName = strName .. "Th¸t";
		food = food - 1000;
		if food > 0 then
			strName = strName .. ", ";
		end
	end
	if(food >= 100) then
		strName = strName .. "Cây cö";
		food = food - 100;
		if food > 0 then
			strName = strName .. ", ";
		end
	end
	if(food >= 10) then
		strName = strName .. "Sâu";
		food = food - 10;
		if food > 0 then
			strName = strName .. ", ";
		end
	end
	
	if(food >= 1) then
		strName = strName .. "Ngû c¯c";
	end
	PetJianFood_Type : Show();
	PetJianFood_Type : SetToolTip( strName );
end

function PetJian_SelectOneType(typeIdx)
	if(g_CurSel + 1 == typeIdx or typeIdx < 1 or typeIdx > g_petNum) then
		return;
	end
	g_CurSel = typeIdx - 1;
	PetJian_Onshow();
end

function PetJian_List_Click()
    if HHChoice_Mode == 1 then
        HHChoice_Preview(PetJian_List:GetFirstSelectItem()+1)
        return
    end
	local typeIdx =  PetJian_List : GetFirstSelectItem();
	PetJian_SelectOneType(typeIdx + 1);
end

----------------------------------------------------------------------------------
--
-- xoay tròn trân thú mô hình (hß¾ng tä)
--
function PetJian_Modle_TurnLeft(start)
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n b¡t ð¥u
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		PetJian_FakeObject:RotateBegin(-0.3);
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n kªt thúc
	else
		PetJian_FakeObject:RotateEnd();
	end
end

----------------------------------------------------------------------------------
--
--xoay tròn trân thú mô hình (hß¾ng hæu)
--
function PetJian_Modle_TurnRight(start)
	--hß¾ng hæu xoay tròn b¡t ð¥u
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		PetJian_FakeObject:RotateBegin(0.3);
	--hß¾ng hæu xoay tròn kªt thúc
	else
		PetJian_FakeObject:RotateEnd();
	end
end

function PetJian_OnHiden()
    HHChoice_Mode = nil
    PetJian_FakeObject:SetFakeObject("")
	-- do nothing
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function PetJian_Frame_On_ResetPos()

	PetJian_Frame : SetProperty("UnifiedXPosition", g_PetJian_Frame_UnifiedXPosition);
	PetJian_Frame : SetProperty("UnifiedYPosition", g_PetJian_Frame_UnifiedYPosition);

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

function HHChoice_Preview(index)
    local t = HHChoice_Items[index]
    if t == nil or HHChoice_Mode ~= 1 then return end
    PetJian_FakeObject:SetFakeObject("")
    DataPool:StorPetsOneType(t.id)
    if DataPool:GetPetsOneTypeNum() <= t.index then
        HHChoice_Selected = 0
        PetJian_ChooseAppearance:Disable()
        return
    end
    DataPool:PetsOneType_SetModel(t.index)
    PetJian_FakeObject:SetFakeObject("PetOneType_Pet")
    if FakeObj_SetCamera then
        FakeObj_SetCamera("PetOneType_Pet",1,t.height or 1.0)
        FakeObj_SetCamera("PetOneType_Pet",2,t.distance or 5.0)
    end
    PetJianFood_Type:Hide()
    PetJianAttack_Type:Hide()
    PetJian_NeedLevel:Show()
    PetJian_NeedLevel:SetText(t.name)
    PetJian_Model_TurnLeft:Enable()
    PetJian_Model_TurnRight:Enable()
    HHChoice_Selected = index
    PetJian_ChooseAppearance:Enable()
end

function HHChoice_Confirm()
    local t = HHChoice_Items[HHChoice_Selected]
    if t == nil or HHChoice_Mode ~= 1 or not IsWindowShow("PetHuanhua") then return end
    PetHuanhua_AcceptAppearance(t.id,t.level,t.name)
    HHChoice_Mode = nil
    CloseWindow("PetJian",true)
end

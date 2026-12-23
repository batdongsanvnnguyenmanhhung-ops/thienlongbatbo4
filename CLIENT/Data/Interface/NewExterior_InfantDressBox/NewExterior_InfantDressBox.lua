--NewExterior_InfantDressBox.lua
-- Tu thoi trang con giong tu thoi trang nhan vat (10/12/2026, setup/infant-wardrobe-20261210/build.py).
-- Ban goc 2020Q4 goi Exterior:*ChildExterior* (Game.exe HJ khong co) -> viet lai theo du lieu server 229035 InfantCloset.lua:
-- UI_COMMAND 2026120511 (mo) / 2026120512 (cap nhat) -> cua so 988; int: 0 kho do (bit i = vat pham 38008100+i), 1 bo dang mac
-- (vat pham, 0 = than mac dinh), 2 kieu toc (0..8), 3 gioi (1 trai, 2 gai), 4 cap con, 5 toc da mo khoa (bit h-1, v223).
-- Trang Kieu toc = NewExterior_InfantHairStyle: 12/12 chuyen trang qua server IC_Open(2, o, h) -> UI_COMMAND 2026120513 (setup/infant-hair-tab-20261212).
local g_Frame_UnifiedPosition
local g_InitList = 0
local g_BarList = {}
local g_List = {}
local ITEM0 = 38008100
local COUNT = 23
local g_Bits = 0
local g_Worn = 0
local g_Hair = 0
local g_HairBits = 0
local g_Sex = 1
local g_Level = 0
local g_SelO = 0
local g_SelH = 0
local g_CameraLevel = 0
local g_CamDist = { [0] = 4, [1] = 5, [2] = 6 }
local g_HairIcon = { 2, 3, 4, 5, 6, 7, 11, 8, 9 }
local g_HairName = { "Ð°ng Thú (tóc g¯c)", "Hoa Quý", "Lam Vân", "Tiên Læ", "Duy Ngã", "D§t Khinh", "Linh Lþi", "Vån Nhã", "Mû G¤u Con" }

function NewExterior_InfantDressBox_HH_FreeWHWG()
	local names = { "WuhunWg", "WuhunJian", "Infant", "TargetInfant", "NewExterior_InfantDressBox", "NewExterior_InfantHairStyle" }
	for i = 1, 6 do
		local n = names[i]
		local e = _G[n .. "_Env"]
		local w = nil
		if type(e) == "table" then w = e[n .. "_FakeObject"] end
		if n == "NewExterior_InfantDressBox" then w = NewExterior_InfantDressBox_FakeObject end
		if w ~= nil and type(w) ~= "function" and type(w) ~= "number" and type(w) ~= "string" and type(w) ~= "boolean" then
			w:SetFakeObject("")
		end
	end
end

function NewExterior_InfantDressBox_Has(o)
	if o <= 0 then
		return 1
	end
	local p = 1
	for k = 1, o - 1 do
		p = p * 2
	end
	return math.mod(math.floor(g_Bits / p), 2)
end

-- kieu toc h (1..8) da mo khoa: bit h-1 cua g_HairBits (MDEX 1011 = toc + 16 * bit); toc goc 0 luon co
function NewExterior_InfantDressBox_HairHas(h)
	if h <= 0 then
		return 1
	end
	local p = 1
	for k = 1, h - 1 do
		p = p * 2
	end
	return math.mod(math.floor(g_HairBits / p), 2)
end

function NewExterior_InfantDressBox_ActId(o)
	if o <= 0 then
		return -1
	end
	local act = DataPool:CreateActionItemForShow(ITEM0 + o - 1, 1)
	if act ~= nil and act:GetID() ~= 0 then
		return act:GetID()
	end
	return -1
end

function NewExterior_InfantDressBox_HairImage(h)
	local s = "Boy_hair1"
	if g_Sex == 2 then s = "Girl_hair1" end
	return "set:" .. s .. " image:" .. s .. "_" .. g_HairIcon[h + 1]
end

-- nhan trang thai tu trang kia (hoac tu UI_COMMAND): kho, do dang mac, toc dang dung, gioi, cap, dang thu do/toc
function NewExterior_InfantDressBox_SetState(bits, worn, hair, hairBits, sex, level, selO, selH, show)
	g_Bits = bits
	g_Worn = worn
	g_Hair = hair
	g_HairBits = hairBits
	g_Sex = sex
	g_Level = level
	g_SelO = selO
	g_SelH = selH
	if show == 1 then
		NewExterior_InfantDressBox_Open()
	elseif NewExterior_InfantDressBox_Frame:IsVisible() then
		NewExterior_InfantDressBox_Refresh(1)
	end
end

function NewExterior_InfantDressBox_Parse()
	local v = tonumber(Get_XParam_INT(0))
	if v ~= nil and v >= 0 then g_Bits = v end
	v = tonumber(Get_XParam_INT(1))
	if v ~= nil and v >= ITEM0 and v < ITEM0 + COUNT then g_Worn = v - ITEM0 + 1 else g_Worn = 0 end
	v = tonumber(Get_XParam_INT(2))
	if v ~= nil and v >= 0 and v <= 8 then g_Hair = v else g_Hair = 0 end
	v = tonumber(Get_XParam_INT(3))
	if v == 1 or v == 2 then g_Sex = v end
	v = tonumber(Get_XParam_INT(4))
	if v ~= nil then g_Level = v end
	v = tonumber(Get_XParam_INT(5))
	if v ~= nil and v >= 0 then g_HairBits = v else g_HairBits = 0 end
	-- INT 6 / 7 (12/12): bo / toc dang thu o trang kia, -1 = khong co
	g_SelO = g_Worn
	g_SelH = g_Hair
	v = tonumber(Get_XParam_INT(6))
	if v ~= nil and v >= 0 and v <= COUNT then g_SelO = v end
	v = tonumber(Get_XParam_INT(7))
	if v ~= nil and v >= 0 and v <= 8 then g_SelH = v end
end

function NewExterior_InfantDressBox_OnLoad()
	g_Frame_UnifiedPosition = NewExterior_InfantDressBox_Frame:GetProperty("UnifiedPosition")
	NewExterior_InfantDressBox_HairStyle_LeftBtn:SetProperty("Empty", "FALSE")
	NewExterior_InfantDressBox_HairStyle_LeftBtn:SetProperty("UseDefaultTooltip", "True")
	NewExterior_InfantDressBox_Dress_Tip:Hide()
	NewExterior_InfantDressBox_Dress_LockImg:Hide()
	NewExterior_InfantDressBox_HairStyle_Tip:Hide()
	NewExterior_InfantDressBox_HairStyle_LockImg:Hide()
	NewExterior_InfantDressBox_HideExtra()
end

function NewExterior_InfantDressBox_OnShowFrame()
	NewExterior_InfantDressBox_SetPosition()
	g_CameraLevel = 0
	NewExterior_InfantDressBox_Frame:Show()
	NewExterior_InfantDressBox_Refresh(1)
end

function NewExterior_InfantDressBox_HideFrame()
	if NewExterior_InfantDressBox_Frame:IsVisible() then
		NewExterior_InfantDressBox_Frame:Hide()
	end
end

function NewExterior_InfantDressBox_OnHide()
	NewExterior_InfantDressBox_SavePosition()
	NewExterior_InfantDressBox_FakeObject:SetFakeObject("")
end

function NewExterior_InfantDressBox_CloseClick()
	NewExterior_InfantDressBox_Frame:Hide()
end

function NewExterior_InfantDressBox_SetPosition()
	local pos = Variable:GetVariable("ExteriorUnionPos")
	if pos ~= nil then
		NewExterior_InfantDressBox_Frame:SetProperty("UnifiedPosition", pos)
	end
end

function NewExterior_InfantDressBox_SavePosition()
	Variable:SetVariable("ExteriorUnionPos", NewExterior_InfantDressBox_Frame:GetProperty("UnifiedPosition"), 1)
end

-- cot trai: o thoi trang + o kieu toc (dau "dang thu" khi khac do dang mac)
function NewExterior_InfantDressBox_UpdateLeftAction()
	if g_SelO > 0 then
		NewExterior_InfantDressBox_Dress_LeftBtn:SetActionItem(NewExterior_InfantDressBox_ActId(g_SelO))
	else
		NewExterior_InfantDressBox_Dress_LeftBtn:SetActionItem(-1)
	end
	if g_SelO ~= g_Worn then NewExterior_InfantDressBox_Dress_ActionImg:Show() else NewExterior_InfantDressBox_Dress_ActionImg:Hide() end
	local img = NewExterior_InfantDressBox_HairImage(g_SelH)
	NewExterior_InfantDressBox_HairStyle_LeftBtn:SetProperty("NormalImage", img)
	NewExterior_InfantDressBox_HairStyle_LeftBtn:SetProperty("HoverImage", img)
	NewExterior_InfantDressBox_HairStyle_LeftBtn:SetToolTip(g_HairName[g_SelH + 1])
	if g_SelH ~= g_Hair then NewExterior_InfantDressBox_HairStyle_ActionImg:Show() else NewExterior_InfantDressBox_HairStyle_ActionImg:Hide() end
	if NewExterior_InfantDressBox_HairHas(g_SelH) == 1 then NewExterior_InfantDressBox_HairStyle_LockImg:Hide() else NewExterior_InfantDressBox_HairStyle_LockImg:Show() end
end

-- nhap chuot phai o thoi trang ben trai: thu than mac dinh (coi do)
function NewExterior_InfantDressBox_LeftDressClick()
	if g_SelO == 0 then
		return
	end
	g_SelO = 0
	NewExterior_InfantDressBox_Refresh(0)
	NewExterior_InfantDressBox_UpdateModel()
end

function NewExterior_InfantDressBox_Model()
	local o = g_SelO - 1
	if g_SelO <= 0 then o = 23 end
	if g_SelH >= 1 then
		return 10195 + ((g_SelH - 1) * 24 + o) * 2 + g_Sex - 1
	end
	if o == 23 then
		return 10193 + g_Sex - 1
	end
	return 10147 + o * 2 + g_Sex - 1
end

function NewExterior_InfantDressBox_SetCameraPosition()
	FakeObj_SetCamera("WH_WG", 1, 0.6)
	FakeObj_SetCamera("WH_WG", 2, g_CamDist[g_CameraLevel])
end

function NewExterior_InfantDressBox_UpdateModel()
	NewExterior_InfantDressBox_HH_FreeWHWG()
	DataPool:LuaFnUpdateWHWGModel(NewExterior_InfantDressBox_Model())
	NewExterior_InfantDressBox_FakeObject:SetFakeObject("WH_WG")
	NewExterior_InfantDressBox_SetCameraPosition()
end

function NewExterior_InfantDressBox_ZoomIn()
	if g_CameraLevel < 1 then
		return
	end
	g_CameraLevel = g_CameraLevel - 1
	NewExterior_InfantDressBox_SetCameraPosition()
end

function NewExterior_InfantDressBox_ZoomOut()
	if g_CameraLevel > 1 then
		return
	end
	g_CameraLevel = g_CameraLevel + 1
	NewExterior_InfantDressBox_SetCameraPosition()
end

function NewExterior_InfantDressBox_TurnRight(start)
	if start == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		NewExterior_InfantDressBox_FakeObject:RotateBegin(0.3)
	else
		NewExterior_InfantDressBox_FakeObject:RotateEnd()
	end
end

function NewExterior_InfantDressBox_TurnLeft(start)
	if start == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		NewExterior_InfantDressBox_FakeObject:RotateBegin(-0.3)
	else
		NewExterior_InfantDressBox_FakeObject:RotateEnd()
	end
end

-- Khoi phuc: bo moi thu dang thu, ve do + toc dang dung
function NewExterior_InfantDressBox_Undo()
	if g_SelO == g_Worn and g_SelH == g_Hair then
		PushDebugMessage("Chßa thØ gì, không c¥n khôi phøc.")
		return
	end
	g_SelO = g_Worn
	g_SelH = g_Hair
	NewExterior_InfantDressBox_Refresh(1)
	PushDebugMessage("Ðã trä v« th¶i trang và ki¬u tóc con ðang dùng.")
end

-- Luu: mac bo + toc dang thu cho con (server 229035 IC_Apply)
function NewExterior_InfantDressBox_DressUp()
	if g_SelO == g_Worn and g_SelH == g_Hair then
		PushDebugMessage("Chßa thay ð±i gì, không c¥n lßu.")
		return
	end
	if NewExterior_InfantDressBox_Has(g_SelO) ~= 1 then
		PushDebugMessage("Chßa có bµ th¶i trang này: mua · CØa hàng Nguyên Bäo, nh¤p chuµt phäi v§t ph¦m ð¬ c¤t vào tü.")
		return
	end
	if g_Level < 91 then
		PushDebugMessage("Con c¥n ðÕt c¤p 91 m¾i thay ðßþc th¶i trang.")
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("IC_Apply")
		Set_XSCRIPT_ScriptID(229035)
		Set_XSCRIPT_Parameter(0, g_SelO)
		Set_XSCRIPT_Parameter(1, g_SelH)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

-- ve tu ngoai hinh nhan vat
function NewExterior_InfantDressBox_GoBack()
	NewExterior_InfantDressBox_Frame:Hide()
	PushEvent("OPEN_EXTERIOR_FASHION", 1, 0)
end

function NewExterior_InfantDressBox_OtherPage()
	-- 12/12/2026: chuyen trang qua server 229035 IC_Open (UICommandIndex: 2026120511 -> 988, 2026120513 -> 990);
	-- goi cheo _G["..._Env"] khong chay trong Game.exe
	NewExterior_InfantDressBox_Frame:Hide()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("IC_Open")
		Set_XSCRIPT_ScriptID(229035)
		Set_XSCRIPT_Parameter(0, 2)
		Set_XSCRIPT_Parameter(1, g_SelO)
		Set_XSCRIPT_Parameter(2, g_SelH)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

function NewExterior_InfantDressBox_PreLoad()
	this:RegisterEvent("UI_COMMAND", true)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", false)
	this:RegisterEvent("ADJEST_UI_POS", false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED", false)
	this:RegisterEvent("OPEN_EXTERIOR_FASHION")
end

function NewExterior_InfantDressBox_HideExtra()
	NewExterior_InfantDressBox_SuperListArrangeBtn:Hide()
end

function NewExterior_InfantDressBox_Open()
	NewExterior_InfantDressBox_OnShowFrame()
end

function NewExterior_InfantDressBox_OnEvent(event)
	if event == "UI_COMMAND" then
		local cmd = tonumber(arg0)
		if cmd == 2026120511 or cmd == 2026120512 then
			NewExterior_InfantDressBox_Parse()
			if cmd == 2026120511 then
				NewExterior_InfantDressBox_Open()
				return
			end
			if NewExterior_InfantDressBox_Frame:IsVisible() then
				NewExterior_InfantDressBox_Refresh(1)
			end
		end
	elseif event == "OPEN_EXTERIOR_FASHION" then
		-- mo trang ngoai hinh nhan vat -> dong trang con
		if NewExterior_InfantDressBox_Frame:IsVisible() and tonumber(arg0) ~= 2 then
			NewExterior_InfantDressBox_Frame:Hide()
		end
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		NewExterior_InfantDressBox_HideFrame()
	elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		NewExterior_InfantDressBox_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
	end
end

function NewExterior_InfantDressBox_InitList()
	if g_InitList == 1 then
		return
	end
	NewExterior_InfantDressBox_SuperList:Clear()
	for i = 1, COUNT do
		local bar = NewExterior_InfantDressBox_SuperList:AddChild("NewExterior_InfantDressBox_SuperListItem")
		bar:SetProperty("SuperBarButtonHover", "SuperBarHoverSection")
		local act = bar:GetSubItem("NewExterior_InfantDressBox_SuperListItemAction")
		act:SetEvent("Clicked", string.format("NewExterior_InfantDressBox_OnFashionClick(%d)", i))
		act:SetEvent("RBClicked", string.format("NewExterior_InfantDressBox_OnFashionClick(%d)", i))
		act:SetProperty("DraggingEnabled", "False")
		local t = {}
		t.uiAction = act
		t.uiTime = bar:GetSubItem("NewExterior_InfantDressBox_SuperListItemActionImgTime")
		t.uiTip = bar:GetSubItem("NewExterior_InfantDressBox_SuperListItemActionTip")
		t.uiView = bar:GetSubItem("NewExterior_InfantDressBox_SuperListItemActionImgView")
		t.uiDef = bar:GetSubItem("NewExterior_InfantDressBox_SuperListItemActionImgDef")
		t.uiLock = bar:GetSubItem("NewExterior_InfantDressBox_SuperListItemActionLock")
		g_BarList[i] = t
	end
	g_InitList = 1
end

-- full = 1: dung lai danh sach (bo da co truoc, bo chua co sau) + mo hinh; 0: chi doi dau chon
function NewExterior_InfantDressBox_Refresh(full)
	NewExterior_InfantDressBox_InitList()
	if full == 1 then
		g_List = {}
		local n = 0
		for pass = 1, 2 do
			for o = 1, COUNT do
				local h = NewExterior_InfantDressBox_Has(o)
				if (pass == 1 and h == 1) or (pass == 2 and h ~= 1) then
					n = n + 1
					g_List[n] = o
				end
			end
		end
	end
	for i = 1, COUNT do
		local t = g_BarList[i]
		local o = g_List[i]
		if full == 1 then
			t.uiAction:SetActionItem(NewExterior_InfantDressBox_ActId(o))
		end
		t.uiTime:Hide()
		t.uiTip:Hide()
		t.uiView:Hide()
		t.uiDef:Hide()
		if NewExterior_InfantDressBox_Has(o) == 1 then t.uiLock:Hide() else t.uiLock:Show() end
		if o == g_Worn then t.uiDef:Show() end
		if o == g_SelO then
			t.uiAction:SetPushed(1)
			if o ~= g_Worn then t.uiView:Show() end
		else
			t.uiAction:SetPushed(0)
		end
	end
	NewExterior_InfantDressBox_UpdateLeftAction()
	if full == 1 then
		NewExterior_InfantDressBox_UpdateModel()
	end
end

function NewExterior_InfantDressBox_OnFashionClick(i)
	local o = g_List[i]
	if o == nil then
		return
	end
	if g_SelO == o then
		return
	end
	g_SelO = o
	NewExterior_InfantDressBox_Refresh(0)
	NewExterior_InfantDressBox_UpdateModel()
	if NewExterior_InfantDressBox_Has(o) ~= 1 then
		PushDebugMessage("Ðang m£c thØ bµ chßa có (chï xem, không lßu ðßþc).")
	end
end

-- o thoi trang ben trai: dang o trang nay
function NewExterior_InfantDressBox_OpenFashion()
end

function NewExterior_InfantDressBox_OpenHair()
	NewExterior_InfantDressBox_OtherPage()
end

-- nut Sap xep (an)
function NewExterior_InfantDressBox_ClickClearUpBtn()
end

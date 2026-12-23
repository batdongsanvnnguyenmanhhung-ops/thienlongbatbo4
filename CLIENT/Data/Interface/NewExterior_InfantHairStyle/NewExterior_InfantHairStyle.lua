--NewExterior_InfantHairStyle.lua
-- Tu kieu toc con giong tu kieu toc nhan vat (10/12/2026, setup/infant-wardrobe-20261210/build.py).
-- Ban goc 2020Q4 goi Exterior:*ChildExterior* (Game.exe HJ khong co) -> viet lai: 9 kieu (MDEX 1011: 0 toc goc, 1..8 toc 3.72),
-- mo khoa bang Tranh Kieu Toc Con 38008123 (server tru khi Luu, v223); mo tu trang Thoi trang con (NewExterior_InfantDressBox goi NewExterior_InfantDressBox_SetState). Luu = server 229035 IC_Apply.
-- Mau toc: mo hinh CharModelEx khong doi mau duoc -> an khung mau.
local g_Frame_UnifiedPosition
local g_InitList = 0
local g_ModelShown = -1
local g_BarList = {}
local HAIRS = 9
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

function NewExterior_InfantHairStyle_HH_FreeWHWG()
	local names = { "WuhunWg", "WuhunJian", "Infant", "TargetInfant", "NewExterior_InfantDressBox", "NewExterior_InfantHairStyle" }
	for i = 1, 6 do
		local n = names[i]
		local e = _G[n .. "_Env"]
		local w = nil
		if type(e) == "table" then w = e[n .. "_FakeObject"] end
		if n == "NewExterior_InfantHairStyle" then w = NewExterior_InfantHairStyle_FakeObject end
		if w ~= nil and type(w) ~= "function" and type(w) ~= "number" and type(w) ~= "string" and type(w) ~= "boolean" then
			w:SetFakeObject("")
		end
	end
end

function NewExterior_InfantHairStyle_Has(o)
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
function NewExterior_InfantHairStyle_HairHas(h)
	if h <= 0 then
		return 1
	end
	local p = 1
	for k = 1, h - 1 do
		p = p * 2
	end
	return math.mod(math.floor(g_HairBits / p), 2)
end

function NewExterior_InfantHairStyle_ActId(o)
	if o <= 0 then
		return -1
	end
	local act = DataPool:CreateActionItemForShow(ITEM0 + o - 1, 1)
	if act ~= nil and act:GetID() ~= 0 then
		return act:GetID()
	end
	return -1
end

function NewExterior_InfantHairStyle_HairImage(h)
	local s = "Boy_hair1"
	if g_Sex == 2 then s = "Girl_hair1" end
	return "set:" .. s .. " image:" .. s .. "_" .. g_HairIcon[h + 1]
end

-- nhan trang thai tu trang kia (hoac tu UI_COMMAND): kho, do dang mac, toc dang dung, gioi, cap, dang thu do/toc
function NewExterior_InfantHairStyle_SetState(bits, worn, hair, hairBits, sex, level, selO, selH, show)
	g_Bits = bits
	g_Worn = worn
	g_Hair = hair
	g_HairBits = hairBits
	g_Sex = sex
	g_Level = level
	g_SelO = selO
	g_SelH = selH
	if show == 1 then
		NewExterior_InfantHairStyle_Open()
	elseif NewExterior_InfantHairStyle_Frame:IsVisible() then
		NewExterior_InfantHairStyle_Refresh(1)
	end
end

function NewExterior_InfantHairStyle_Parse()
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

function NewExterior_InfantHairStyle_OnLoad()
	g_Frame_UnifiedPosition = NewExterior_InfantHairStyle_Frame:GetProperty("UnifiedPosition")
	NewExterior_InfantHairStyle_HairStyle_LeftBtn:SetProperty("Empty", "FALSE")
	NewExterior_InfantHairStyle_HairStyle_LeftBtn:SetProperty("UseDefaultTooltip", "True")
	NewExterior_InfantHairStyle_Dress_Tip:Hide()
	NewExterior_InfantHairStyle_Dress_LockImg:Hide()
	NewExterior_InfantHairStyle_HairStyle_Tip:Hide()
	NewExterior_InfantHairStyle_HairStyle_LockImg:Hide()
	NewExterior_InfantHairStyle_HideExtra()
end

function NewExterior_InfantHairStyle_OnShowFrame()
	NewExterior_InfantHairStyle_SetPosition()
	g_CameraLevel = 0
	NewExterior_InfantHairStyle_Frame:Show()
	NewExterior_InfantHairStyle_Refresh(1)
end

function NewExterior_InfantHairStyle_HideFrame()
	if NewExterior_InfantHairStyle_Frame:IsVisible() then
		NewExterior_InfantHairStyle_Frame:Hide()
	end
end

function NewExterior_InfantHairStyle_OnHide()
	g_ModelShown = -1
	NewExterior_InfantHairStyle_SavePosition()
	NewExterior_InfantHairStyle_FakeObject:SetFakeObject("")
end

function NewExterior_InfantHairStyle_CloseClick()
	NewExterior_InfantHairStyle_Frame:Hide()
end

function NewExterior_InfantHairStyle_SetPosition()
	local pos = Variable:GetVariable("ExteriorUnionPos")
	if pos ~= nil then
		NewExterior_InfantHairStyle_Frame:SetProperty("UnifiedPosition", pos)
	end
end

function NewExterior_InfantHairStyle_SavePosition()
	Variable:SetVariable("ExteriorUnionPos", NewExterior_InfantHairStyle_Frame:GetProperty("UnifiedPosition"), 1)
end

-- cot trai: o thoi trang + o kieu toc (dau "dang thu" khi khac do dang mac)
function NewExterior_InfantHairStyle_UpdateLeftAction()
	if g_SelO > 0 then
		NewExterior_InfantHairStyle_Dress_LeftBtn:SetActionItem(NewExterior_InfantHairStyle_ActId(g_SelO))
	else
		NewExterior_InfantHairStyle_Dress_LeftBtn:SetActionItem(-1)
	end
	if g_SelO ~= g_Worn then NewExterior_InfantHairStyle_Dress_ActionImg:Show() else NewExterior_InfantHairStyle_Dress_ActionImg:Hide() end
	local img = NewExterior_InfantHairStyle_HairImage(g_SelH)
	NewExterior_InfantHairStyle_HairStyle_LeftBtn:SetProperty("NormalImage", img)
	NewExterior_InfantHairStyle_HairStyle_LeftBtn:SetProperty("HoverImage", img)
	NewExterior_InfantHairStyle_HairStyle_LeftBtn:SetToolTip(g_HairName[g_SelH + 1])
	if g_SelH ~= g_Hair then NewExterior_InfantHairStyle_HairStyle_ActionImg:Show() else NewExterior_InfantHairStyle_HairStyle_ActionImg:Hide() end
	if NewExterior_InfantHairStyle_HairHas(g_SelH) == 1 then NewExterior_InfantHairStyle_HairStyle_LockImg:Hide() else NewExterior_InfantHairStyle_HairStyle_LockImg:Show() end
end

-- nhap chuot phai o thoi trang ben trai: thu than mac dinh (coi do)
function NewExterior_InfantHairStyle_LeftDressClick()
	if g_SelO == 0 then
		return
	end
	g_SelO = 0
	NewExterior_InfantHairStyle_Refresh(0)
	NewExterior_InfantHairStyle_UpdateModel()
end

function NewExterior_InfantHairStyle_Model()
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

function NewExterior_InfantHairStyle_SetCameraPosition()
	FakeObj_SetCamera("WH_WG", 1, 0.6)
	FakeObj_SetCamera("WH_WG", 2, g_CamDist[g_CameraLevel])
end

function NewExterior_InfantHairStyle_UpdateModel()
	local model = NewExterior_InfantHairStyle_Model()
	if g_ModelShown == model then return end
	NewExterior_InfantHairStyle_HH_FreeWHWG()
	DataPool:LuaFnUpdateWHWGModel(model)
	g_ModelShown = model
	NewExterior_InfantHairStyle_FakeObject:SetFakeObject("WH_WG")
	NewExterior_InfantHairStyle_SetCameraPosition()
end

function NewExterior_InfantHairStyle_ZoomIn()
	if g_CameraLevel < 1 then
		return
	end
	g_CameraLevel = g_CameraLevel - 1
	NewExterior_InfantHairStyle_SetCameraPosition()
end

function NewExterior_InfantHairStyle_ZoomOut()
	if g_CameraLevel > 1 then
		return
	end
	g_CameraLevel = g_CameraLevel + 1
	NewExterior_InfantHairStyle_SetCameraPosition()
end

function NewExterior_InfantHairStyle_TurnRight(start)
	if start == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		NewExterior_InfantHairStyle_FakeObject:RotateBegin(0.3)
	else
		NewExterior_InfantHairStyle_FakeObject:RotateEnd()
	end
end

function NewExterior_InfantHairStyle_TurnLeft(start)
	if start == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		NewExterior_InfantHairStyle_FakeObject:RotateBegin(-0.3)
	else
		NewExterior_InfantHairStyle_FakeObject:RotateEnd()
	end
end

-- Khoi phuc: bo moi thu dang thu, ve do + toc dang dung
function NewExterior_InfantHairStyle_Undo()
	if g_SelO == g_Worn and g_SelH == g_Hair then
		PushDebugMessage("Chßa thØ gì, không c¥n khôi phøc.")
		return
	end
	g_SelO = g_Worn
	g_SelH = g_Hair
	NewExterior_InfantHairStyle_Refresh(1)
	PushDebugMessage("Ðã trä v« th¶i trang và ki¬u tóc con ðang dùng.")
end

-- Luu: mac bo + toc dang thu cho con (server 229035 IC_Apply)
function NewExterior_InfantHairStyle_DressUp()
	if g_SelO == g_Worn and g_SelH == g_Hair then
		PushDebugMessage("Chßa thay ð±i gì, không c¥n lßu.")
		return
	end
	if NewExterior_InfantHairStyle_Has(g_SelO) ~= 1 then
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
		Set_XSCRIPT_Parameter(2, 2)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

-- ve tu ngoai hinh nhan vat
function NewExterior_InfantHairStyle_GoBack()
	NewExterior_InfantHairStyle_Frame:Hide()
	PushEvent("OPEN_EXTERIOR_FASHION", 1, 0)
end

function NewExterior_InfantHairStyle_OtherPage()
	-- 12/12/2026: chuyen trang qua server 229035 IC_Open (UICommandIndex: 2026120511 -> 988, 2026120513 -> 990);
	-- goi cheo _G["..._Env"] khong chay trong Game.exe
	NewExterior_InfantHairStyle_Frame:Hide()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("IC_Open")
		Set_XSCRIPT_ScriptID(229035)
		Set_XSCRIPT_Parameter(0, 1)
		Set_XSCRIPT_Parameter(1, g_SelO)
		Set_XSCRIPT_Parameter(2, g_SelH)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

function NewExterior_InfantHairStyle_PreLoad()
	this:RegisterEvent("UI_COMMAND", true)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", false)
	this:RegisterEvent("ADJEST_UI_POS", false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED", false)
	this:RegisterEvent("OPEN_EXTERIOR_FASHION")
end

function NewExterior_InfantHairStyle_HideExtra()
	NewExterior_InfantHairStyle_GotoBtn:Hide()
end

function NewExterior_InfantHairStyle_Open()
	NewExterior_InfantHairStyle_OnShowFrame()
end

function NewExterior_InfantHairStyle_OnEvent(event)
	if event == "UI_COMMAND" then
		-- 2026120513 mo trang toc (tu trang Thoi trang), 2026120514 cap nhat sau khi Luu o trang nay (server 229035)
		local cmd = tonumber(arg0)
		if cmd == 2026120513 then
			NewExterior_InfantHairStyle_Parse()
			NewExterior_InfantHairStyle_Open()
		elseif cmd == 2026120514 then
			NewExterior_InfantHairStyle_Parse()
			if NewExterior_InfantHairStyle_Frame:IsVisible() then
				NewExterior_InfantHairStyle_Refresh(1)
			end
		end
	elseif event == "OPEN_EXTERIOR_FASHION" then
		if NewExterior_InfantHairStyle_Frame:IsVisible() and tonumber(arg0) ~= 2 then
			NewExterior_InfantHairStyle_Frame:Hide()
		end
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		NewExterior_InfantHairStyle_HideFrame()
	elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		NewExterior_InfantHairStyle_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
	end
end

function NewExterior_InfantHairStyle_InitList()
	if g_InitList == 1 then
		return
	end
    g_BarList[1] = {uiAction=NewExterior_InfantHairStyle_Choice1, uiTip=NewExterior_InfantHairStyle_Choice1Tip, uiView=NewExterior_InfantHairStyle_Choice1View, uiDef=NewExterior_InfantHairStyle_Choice1Def, uiLock=NewExterior_InfantHairStyle_Choice1Lock}
    g_BarList[2] = {uiAction=NewExterior_InfantHairStyle_Choice2, uiTip=NewExterior_InfantHairStyle_Choice2Tip, uiView=NewExterior_InfantHairStyle_Choice2View, uiDef=NewExterior_InfantHairStyle_Choice2Def, uiLock=NewExterior_InfantHairStyle_Choice2Lock}
    g_BarList[3] = {uiAction=NewExterior_InfantHairStyle_Choice3, uiTip=NewExterior_InfantHairStyle_Choice3Tip, uiView=NewExterior_InfantHairStyle_Choice3View, uiDef=NewExterior_InfantHairStyle_Choice3Def, uiLock=NewExterior_InfantHairStyle_Choice3Lock}
    g_BarList[4] = {uiAction=NewExterior_InfantHairStyle_Choice4, uiTip=NewExterior_InfantHairStyle_Choice4Tip, uiView=NewExterior_InfantHairStyle_Choice4View, uiDef=NewExterior_InfantHairStyle_Choice4Def, uiLock=NewExterior_InfantHairStyle_Choice4Lock}
    g_BarList[5] = {uiAction=NewExterior_InfantHairStyle_Choice5, uiTip=NewExterior_InfantHairStyle_Choice5Tip, uiView=NewExterior_InfantHairStyle_Choice5View, uiDef=NewExterior_InfantHairStyle_Choice5Def, uiLock=NewExterior_InfantHairStyle_Choice5Lock}
    g_BarList[6] = {uiAction=NewExterior_InfantHairStyle_Choice6, uiTip=NewExterior_InfantHairStyle_Choice6Tip, uiView=NewExterior_InfantHairStyle_Choice6View, uiDef=NewExterior_InfantHairStyle_Choice6Def, uiLock=NewExterior_InfantHairStyle_Choice6Lock}
    g_BarList[7] = {uiAction=NewExterior_InfantHairStyle_Choice7, uiTip=NewExterior_InfantHairStyle_Choice7Tip, uiView=NewExterior_InfantHairStyle_Choice7View, uiDef=NewExterior_InfantHairStyle_Choice7Def, uiLock=NewExterior_InfantHairStyle_Choice7Lock}
    g_BarList[8] = {uiAction=NewExterior_InfantHairStyle_Choice8, uiTip=NewExterior_InfantHairStyle_Choice8Tip, uiView=NewExterior_InfantHairStyle_Choice8View, uiDef=NewExterior_InfantHairStyle_Choice8Def, uiLock=NewExterior_InfantHairStyle_Choice8Lock}
    g_BarList[9] = {uiAction=NewExterior_InfantHairStyle_Choice9, uiTip=NewExterior_InfantHairStyle_Choice9Tip, uiView=NewExterior_InfantHairStyle_Choice9View, uiDef=NewExterior_InfantHairStyle_Choice9Def, uiLock=NewExterior_InfantHairStyle_Choice9Lock}
    for i = 1, HAIRS do
        local act = g_BarList[i].uiAction
        act:SetProperty("Empty","FALSE")
        act:SetProperty("UseDefaultTooltip","True")
    end
	g_InitList = 1
end

-- o i = kieu toc i-1
function NewExterior_InfantHairStyle_Refresh(full)
	NewExterior_InfantHairStyle_InitList()
	for i = 1, HAIRS do
		local t = g_BarList[i]
		local h = i - 1
		if full == 1 then
			local img = NewExterior_InfantHairStyle_HairImage(h)
			t.uiAction:SetProperty("NormalImage", img)
			t.uiAction:SetProperty("HoverImage", img)
			t.uiAction:SetToolTip(g_HairName[i])
		end
		t.uiTip:Hide()
		t.uiView:Hide()
		t.uiDef:Hide()
		if NewExterior_InfantHairStyle_HairHas(h) == 1 then t.uiLock:Hide() else t.uiLock:Show() end
		if h == g_Hair then t.uiDef:Show() end
		if h == g_SelH then
			t.uiAction:SetPushed(1)
			if h ~= g_Hair then t.uiView:Show() end
		else
			t.uiAction:SetPushed(0)
		end
	end
	NewExterior_InfantHairStyle_UpdateLeftAction()
	if full == 1 then
		NewExterior_InfantHairStyle_UpdateModel()
	end
end

function NewExterior_InfantHairStyle_OnHairStyleClick(i)
	local h = i - 1
	if h < 0 or h >= HAIRS or g_SelH == h then
		return
	end
	g_SelH = h
	NewExterior_InfantHairStyle_Refresh(0)
	NewExterior_InfantHairStyle_UpdateModel()
	if NewExterior_InfantHairStyle_HairHas(h) ~= 1 then
		PushDebugMessage("Ki¬u tóc chßa m· khóa: b¤m Lßu s¨ dùng 1 Tranh Ki¬u Tóc Con (CØa hàng Nguyên Bäo) ð¬ m· khóa vînh vi­n.")
	end
end

-- o thoi trang ben trai: sang trang Thoi trang
function NewExterior_InfantHairStyle_OpenFashion()
	NewExterior_InfantHairStyle_OtherPage()
end

-- o kieu toc ben trai: dang o trang nay
function NewExterior_InfantHairStyle_OpenHair()
end

function NewExterior_InfantHairStyle_Goto()
end

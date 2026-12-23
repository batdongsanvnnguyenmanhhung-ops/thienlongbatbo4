--=====================================================================
-- Tu thoi trang con kieu HJ (05/12/2026, setup/infant-dress-20261205/build_closet.py)
-- Server: script 229035 InfantCloset.lua. UI_COMMAND 2026120511 (mo) / 2026120512 (cap nhat),
-- int: 0 kho do (bit i = vat pham 38008100+i), 1 bo dang mac (0 = than mac dinh), 2 kieu toc (0..8), 3 gioi (1 trai, 2 gai), 4 cap con.
-- Mo hinh xem truoc (giong InfantFollow.lua): toc 0 -> 10147+2o / than 10193; toc h -> 10195 + ((h-1)*24 + o)*2 + gioi-1.
--=====================================================================
local g_Bits = 0
local g_Worn = 0
local g_Hair = 0
local g_Sex = 1
local g_Level = 0
local g_SelO = 0      -- 0 = than mac dinh, 1..23 = vat pham 38008100+o-1
local g_SelH = 0
local g_Slots = {}
local g_Masks = {}
local g_CameraHeight = 1
local g_CameraDistance = 2
local g_Names = { "Ng÷c Vû Thanh Trù", "Ng÷c C¦m Kim Sa", "Thanh Phong Di Giang", "Tiên Læ Tình Duyên", "VÕn TØ Thiên H°ng", "U¤t Hß½ng Hinh Phß½ng", "M£c Vû Ti«m U", "DÕ C¦m Thiên Lan", "Tß¶ng Vi Chi Mµng", "Vân Noãn Phß½ng Hoa", "Phi Long Th×a Vân", "Phi H°ng C¦m Trang", "Vân Mµng Tinh Thß¶ng", "Bích Mµng Liên Hoa", "Ði®p Vû Lßu Phß½ng", "Linh Ô Lµng Vû", "Vân Tô Mµng Thß¶ng", "Ðan Hà C¦m Tú", "C¦m Tú Du Tiên", "Tuyªt Chiªu Kim Thành", "Du Lam Nguy®t S¡c", "Bích Cänh Lßu Ly", "Ng÷c Miên Hàn Xuyên" }

function InfantCloset_PreLoad()
	this:RegisterEvent("UI_COMMAND", true)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", false)
end

function InfantCloset_OnLoad()
	g_Slots = { InfantCloset_Item1, InfantCloset_Item2, InfantCloset_Item3, InfantCloset_Item4, InfantCloset_Item5, InfantCloset_Item6, InfantCloset_Item7, InfantCloset_Item8, InfantCloset_Item9, InfantCloset_Item10, InfantCloset_Item11, InfantCloset_Item12, InfantCloset_Item13, InfantCloset_Item14, InfantCloset_Item15, InfantCloset_Item16, InfantCloset_Item17, InfantCloset_Item18, InfantCloset_Item19, InfantCloset_Item20, InfantCloset_Item21, InfantCloset_Item22, InfantCloset_Item23 }
	g_Masks = { InfantCloset_Item1_Mask, InfantCloset_Item2_Mask, InfantCloset_Item3_Mask, InfantCloset_Item4_Mask, InfantCloset_Item5_Mask, InfantCloset_Item6_Mask, InfantCloset_Item7_Mask, InfantCloset_Item8_Mask, InfantCloset_Item9_Mask, InfantCloset_Item10_Mask, InfantCloset_Item11_Mask, InfantCloset_Item12_Mask, InfantCloset_Item13_Mask, InfantCloset_Item14_Mask, InfantCloset_Item15_Mask, InfantCloset_Item16_Mask, InfantCloset_Item17_Mask, InfantCloset_Item18_Mask, InfantCloset_Item19_Mask, InfantCloset_Item20_Mask, InfantCloset_Item21_Mask, InfantCloset_Item22_Mask, InfantCloset_Item23_Mask }
end

function InfantCloset_OnEvent(event)
	if event == "UI_COMMAND" then
		local cmd = tonumber(arg0)
		if cmd == 2026120511 or cmd == 2026120512 then
			local v = tonumber(Get_XParam_INT(0))
			if v ~= nil and v >= 0 then g_Bits = v end
			v = tonumber(Get_XParam_INT(1))
			if v ~= nil and v >= 38008100 and v <= 38008122 then g_Worn = v - 38008100 + 1 else g_Worn = 0 end
			v = tonumber(Get_XParam_INT(2))
			if v ~= nil and v >= 0 and v <= 8 then g_Hair = v else g_Hair = 0 end
			v = tonumber(Get_XParam_INT(3))
			if v == 1 or v == 2 then g_Sex = v end
			v = tonumber(Get_XParam_INT(4))
			if v ~= nil then g_Level = v end
			if cmd == 2026120511 then
				g_SelO = g_Worn
				g_SelH = g_Hair
				InfantCloset_Frame:Show()
				InfantCloset_Refresh(1)
			elseif InfantCloset_Frame:IsVisible() then
				InfantCloset_Refresh(1)
			end
		end
		return
	end
	if event == "HIDE_ON_SCENE_TRANSED" then
		this:Hide()
		return
	end
end

function InfantCloset_OnHidden()
	InfantCloset_FakeObject:SetFakeObject("")
	for i = 1, 23 do
		if g_Slots[i] ~= nil then
			g_Slots[i]:SetActionItem(-1)
		end
	end
end

function InfantCloset_Has(o)
	if o == 0 then
		return 1
	end
	local p = 1
	for k = 1, o - 1 do
		p = p * 2
	end
	return math.mod(math.floor(g_Bits / p), 2)
end

function InfantCloset_Refresh(model)
	local n = 0
	for i = 1, 23 do
		local btn = g_Slots[i]
		btn:SetActionItem(-1)
		local act = DataPool:CreateActionItemForShow(38008100 + i - 1, 1)
		if act ~= nil and act:GetID() ~= 0 then
			btn:SetActionItem(act:GetID())
		end
		btn:SetProperty("DraggingEnabled", "False")
		if i == g_SelO then btn:SetPushed(1) else btn:SetPushed(0) end
		if InfantCloset_Has(i) == 1 then
			g_Masks[i]:Hide()
			n = n + 1
		else
			g_Masks[i]:Show()
		end
	end
	InfantCloset_Count:SetText("Ðã có: " .. n .. "/23")
	local name = "Thân m£c ð¸nh"
	if g_SelO > 0 then name = g_Names[g_SelO] end
	local state
	if InfantCloset_Has(g_SelO) ~= 1 then
		state = "#c808080(Chßa có)"
	elseif g_SelO == g_Worn and g_SelH == g_Hair then
		state = "#c00ffff(Ðang m£c)"
	else
		state = "#c60ff60(Ðã có)"
	end
	InfantCloset_SelName:SetText("#cFFF263" .. name .. "  " .. state)
	local hairName = "Tóc g¯c"
	if g_SelH > 0 then hairName = "Ki¬u " .. g_SelH end
	InfantCloset_SelHair:SetText("#cFFF263Ki¬u tóc: #cFFFFFF" .. hairName)
	if g_Level < 91 then
		InfantCloset_Note:SetText("#cff6060Con c¥n ðÕt c¤p 91 m¾i thay ðßþc th¶i trang.")
	else
		InfantCloset_Note:SetText("#c808080Mua · CØa hàng Nguyên Bäo, chuµt phäi ð¬ c¤t vào tü (vînh vi­n).")
	end
	if InfantCloset_Has(g_SelO) == 1 and g_Level >= 91 and (g_SelO ~= g_Worn or g_SelH ~= g_Hair) then
		InfantCloset_BtnUse:Enable()
	else
		InfantCloset_BtnUse:Disable()
	end
	if model == 1 then
		InfantCloset_UpdateModel()
	end
end

function InfantCloset_Model()
	local o = g_SelO - 1
	if g_SelO == 0 then o = 23 end
	if g_SelH >= 1 then
		return 10195 + ((g_SelH - 1) * 24 + o) * 2 + g_Sex - 1
	end
	if o == 23 then
		return 10193 + g_Sex - 1
	end
	return 10147 + o * 2 + g_Sex - 1
end

function InfantCloset_UpdateModel()
	HH_FreeWHWG()
	DataPool:LuaFnUpdateWHWGModel(InfantCloset_Model())
	InfantCloset_FakeObject:SetFakeObject("WH_WG")
	FakeObj_SetCamera("WH_WG", g_CameraHeight, 0.6)
	FakeObj_SetCamera("WH_WG", g_CameraDistance, 4)
end

function InfantCloset_ItemClicked(i)
	g_SelO = i
	InfantCloset_Refresh(1)
end

function InfantCloset_HairClicked(h)
	g_SelH = h
	InfantCloset_Refresh(1)
end

function InfantCloset_Turn(start, speed)
	if start == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		InfantCloset_FakeObject:RotateBegin(speed)
	else
		InfantCloset_FakeObject:RotateEnd()
	end
end

function InfantCloset_Use()
	if InfantCloset_Has(g_SelO) ~= 1 then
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

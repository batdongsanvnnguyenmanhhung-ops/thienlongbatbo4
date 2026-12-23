--=====================================================================
-- Ngoai trang Vo Hon (05/12/2026): Loi Phong Thap / Thuong Minh Dan / Tieu Thanh Linh.
-- Chuc nang RIENG, tach khoi Huyen Hon (Huyen Hon = 6 loai, trang "Huyen Hon" trong cua so Vo Hon).
-- Du lieu o server (script 888803, MissionDataEx 1001): bit 0..2 = da mo khoa 7/8/9, 256 * dang dung.
-- Server gui UI_COMMAND 2026120501 (mo) / 2026120502 (cap nhat), tham so 0 = gia tri do.
--=====================================================================
local g_NtWord = 0
local g_NtSel = 7
local g_NtIds = {7, 8, 9}
local g_NtName = {[7] = "Lôi Phong Tháp", [8] = "Thß½ng Minh Dçn", [9] = "Ti¬u Thanh Linh"}
local g_NtItem = {[7] = 30503221, [8] = 30503222, [9] = 30503223}
local g_NtModel = {[7] = 10102, [8] = 10103, [9] = 10104}
local g_NtBit = {[7] = 1, [8] = 2, [9] = 4}
local g_NtBuff = {[7] = "Sinh lñc t¯i ða +10%", [8] = "Giäm 5% sát thß½ng phäi nh§n", [9] = "Mi­n d¸ch kh¯ng chª +5%"}
local g_NtBtn = {}
local g_NtMask = {}
local g_NtNameCtl = {}
local g_NtStateCtl = {}

function WuhunWg_PreLoad()
	this:RegisterEvent("UI_COMMAND", true)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", false)
end

function WuhunWg_OnLoad()
	g_NtBtn = {WuhunWg_Item1, WuhunWg_Item2, WuhunWg_Item3}
	g_NtMask = {WuhunWg_Item1_Mask, WuhunWg_Item2_Mask, WuhunWg_Item3_Mask}
	g_NtNameCtl = {WuhunWg_Item1_Name, WuhunWg_Item2_Name, WuhunWg_Item3_Name}
	g_NtStateCtl = {WuhunWg_Item1_State, WuhunWg_Item2_State, WuhunWg_Item3_State}
end

function WuhunWg_OnEvent(event)
	if event == "UI_COMMAND" then
		local cmd = tonumber(arg0)
		if cmd == 2026120501 or cmd == 2026120502 then
			local v = tonumber(Get_XParam_INT(0))
			if v ~= nil and v >= 0 then
				g_NtWord = v
			end
			if cmd == 2026120501 then
				local cur = WuhunWg_Cur()
				if cur ~= 0 then
					g_NtSel = cur
				end
				WuhunWg_Frame:Show()
				WuhunWg_Refresh(1)
			elseif WuhunWg_Frame:IsVisible() then
				WuhunWg_Refresh(0)
			end
		end
		return
	end
	if event == "HIDE_ON_SCENE_TRANSED" then
		this:Hide()
		return
	end
end

function WuhunWg_OnHidden()
	WuhunWg_FakeObject:SetFakeObject("")
	for i = 1, 3 do
		if g_NtBtn[i] ~= nil then
			g_NtBtn[i]:SetActionItem(-1)
		end
	end
end

function WuhunWg_Unlocked(id)
	local b = g_NtBit[id]
	if b == nil then
		return 0
	end
	return math.mod(math.floor(math.mod(g_NtWord, 256) / b), 2)
end

function WuhunWg_Cur()
	local s = math.mod(math.floor(g_NtWord / 256), 256)
	if g_NtName[s] == nil then
		return 0
	end
	return s
end

function WuhunWg_Refresh(model)
	local cur = WuhunWg_Cur()
	for i = 1, 3 do
		local id = g_NtIds[i]
		local btn = g_NtBtn[i]
		btn:SetActionItem(-1)
		local act = DataPool:CreateActionItemForShow(g_NtItem[id], 1)
		if act ~= nil and act:GetID() ~= 0 then
			btn:SetActionItem(act:GetID())
		end
		btn:SetProperty("DraggingEnabled", "False")
		if id == g_NtSel then
			btn:SetPushed(1)
		else
			btn:SetPushed(0)
		end
		if WuhunWg_Unlocked(id) == 1 then
			g_NtMask[i]:Hide()
			g_NtNameCtl[i]:SetText("#cFFF263" .. g_NtName[id])
			if id == cur then
				g_NtStateCtl[i]:SetText("#c00ffffÐang dùng")
			else
				g_NtStateCtl[i]:SetText("#c60ff60Ðã m· khóa")
			end
		else
			g_NtMask[i]:Show()
			g_NtNameCtl[i]:SetText("#c808080" .. g_NtName[id])
			g_NtStateCtl[i]:SetText("#c808080Chßa m· khóa")
		end
	end
	local id = g_NtSel
	if WuhunWg_Unlocked(id) == 1 then
		WuhunWg_SelName:SetText("#cFFF263" .. g_NtName[id])
		WuhunWg_SelBuff:SetText("#cFFF263Vînh vi­n: #c00ff00" .. g_NtBuff[id])
	else
		WuhunWg_SelName:SetText("#cFFF263" .. g_NtName[id] .. " #c808080(Chßa m· khóa)")
		WuhunWg_SelBuff:SetText("#c808080M· khóa nh§n vînh vi­n: " .. g_NtBuff[id])
	end
	if cur == 0 then
		WuhunWg_SelState:SetText("#c808080Hi®n không dùng ngoÕi trang (hi®n hình Huy­n H°n)")
	else
		WuhunWg_SelState:SetText("#cFFF263Ðang dùng: #c00ffff" .. g_NtName[cur])
	end
	if WuhunWg_Unlocked(id) == 1 and id ~= cur then
		WuhunWg_BtnUse:Enable()
	else
		WuhunWg_BtnUse:Disable()
	end
	if cur ~= 0 then
		WuhunWg_BtnOff:Enable()
	else
		WuhunWg_BtnOff:Disable()
	end
	if model == 1 then
		WuhunWg_UpdateModel()
	end
end

function WuhunWg_ItemClicked(i)
	local id = g_NtIds[i]
	if id == nil then
		return
	end
	g_NtSel = id
	WuhunWg_Refresh(1)
end

function WuhunWg_Turn(start, speed)
	if start == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		WuhunWg_FakeObject:RotateBegin(speed)
	else
		WuhunWg_FakeObject:RotateEnd()
	end
end

function WuhunWg_UpdateModel()
	HH_FreeWHWG()
	local nModel = g_NtModel[g_NtSel]
	if nModel ~= nil then
		DataPool:LuaFnUpdateWHWGModel(nModel)
		WuhunWg_FakeObject:SetFakeObject("WH_WG")
	end
end

function WuhunWg_Send(id)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("NT_Use")
		Set_XSCRIPT_ScriptID(888803)
		Set_XSCRIPT_Parameter(0, id)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

function WuhunWg_Use()
	if WuhunWg_Unlocked(g_NtSel) ~= 1 then
		PushDebugMessage("Chßa m· khóa ngoÕi trang " .. g_NtName[g_NtSel] .. ".")
		return
	end
	WuhunWg_Send(g_NtSel)
end

function WuhunWg_Off()
	if WuhunWg_Cur() == 0 then
		return
	end
	WuhunWg_Send(0)
end

-- 03/12/2026: "WH_WG" chi gan duoc vao 1 cua so; go khoi moi cua so truoc khi gan (tranh assert GMFakeObjSystem).
-- (ham chung: WuhunJian / Infant cung goi; Wuhun/TargetWuhun dung "My_Wuhun"/"Other_Wuhun", khong dung)
function HH_FreeWHWG()
	local names = {"WuhunWg", "WuhunJian", "Infant", "TargetInfant", "InfantCloset"}
	for i = 1, 5 do
		local n = names[i]
		local e = _G[n .. "_Env"]
		local w = nil
		if type(e) == "table" then w = e[n .. "_FakeObject"] end
		if n == "WuhunWg" then w = WuhunWg_FakeObject end
		if w ~= nil and type(w) ~= "function" and type(w) ~= "number" and type(w) ~= "string" and type(w) ~= "boolean" then
			pcall(function() w:SetFakeObject("") end)
		end
	end
end

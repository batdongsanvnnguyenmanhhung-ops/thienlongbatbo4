--trang phøc m¯t xÑng sÑc d¶i ði thí y gian

local g_Dress_Transfer_Fitting_Frame_UnifiedPosition

function Dress_Transfer_Fitting_PreLoad()
	
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OPEN_DRESS_TRANSFER_FITTING")
	this:RegisterEvent("CLOSE_DRESS_TRANSFER_FITTING")
	this:RegisterEvent("DRESS_TRANSFER_DONE")

	this:RegisterEvent("OPEN_STALL_SALE")
	this:RegisterEvent("PROGRESSBAR_SHOW")
	this:RegisterEvent("OPEN_EQUIP")
	this:RegisterEvent("SEX_CHANGED")
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("YIGUI_OPEN")
end

function Dress_Transfer_Fitting_OnLoad()
	g_Dress_Transfer_Fitting_Frame_UnifiedPosition = Dress_Transfer_Fitting_Frame:GetProperty("UnifiedPosition")
end

function Dress_Transfer_Fitting_OnEvent(event)

	--Tá Khai thí y gian
	if event == "OPEN_DRESS_TRANSFER_FITTING" then
		--thí y
		local nDressBagPos	= tonumber(arg0)
		local nGem_1	= tonumber(arg1)
		local nGem_2	= tonumber(arg2)
		local nGem_3	= tonumber(arg3)
		if DressEnchasing:Lua_FittingOnDressTransfer(nDressBagPos, nGem_1, nGem_2, nGem_3) ~= 1 then
			DressEnchasing:Lua_FittingOnDressTransferOver()	
			return
		end
		
		this:Show()

		--thiªt trí sØ døng ngß¶i nào mô hình
		Dress_Transfer_Fitting_FakeObject:SetFakeObject("")
		Dress_Transfer_Fitting_FakeObject:SetFakeObject("DressEnchase_Player")
		return
	end
	
	--ðóng cØa thí y gian
	if event == "CLOSE_DRESS_TRANSFER_FITTING" and this:IsVisible() then
		Dress_Transfer_Fitting_OnClosed()
		return
	end
	
	--b¡t ð¥u bãi quán
	if event == "OPEN_STALL_SALE" and this:IsVisible() then
		Dress_Transfer_Fitting_OnClosed()
		return
	end
	
	--ð÷c tiªn ðµ ði«u trung
	if event == "PROGRESSBAR_SHOW" and this:IsVisible() then
		Dress_Transfer_Fitting_OnClosed()
		return
	end
	
	--thí y th¶i ði¬m không th¬ ðánh khai vai di­n tß li®u cØa s±
	if event == "OPEN_EQUIP" and this:IsVisible() then
		Dress_Transfer_Fitting_OnClosed()
		return
	end
	
	--thí y th¶i ði¬m không th¬ ðánh khai tü qu¥n áo cØa s±
	if event == "YIGUI_OPEN" and this:IsVisible() then
		Dress_Transfer_Fitting_OnClosed()
		return
	end	
	
	--biªn tính
	if event == "SEX_CHANGED" and this:IsVisible() then
		Dress_Transfer_Fitting_FakeObject:Hide()
		Dress_Transfer_Fitting_FakeObject:Show()
		Dress_Transfer_Fitting_FakeObject:SetFakeObject("DressEnchase_Player")
		return
	end
	
	if event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		Dress_Transfer_Fitting_Frame_On_ResetPos()
		return
	end
	
	if event == "HIDE_ON_SCENE_TRANSED" and this:IsVisible() then
		Dress_Transfer_Fitting_OnClosed()
		return
	end

end

function Dress_Transfer_Fitting_OnHiden()
	
	Dress_Transfer_Fitting_FakeObject:SetFakeObject("")
	--tr¸ li®u thí y ti«n trang b¸ tham s¯
	DressEnchasing:RestoreDressEnchaseFitting()
	DressEnchasing:Lua_FittingOnDressTransferOver()	
	
end

--ðóng cØa
function Dress_Transfer_Fitting_OnClosed()
	this:Hide()
end

-- xoay tròn nhân v§t hình cái ð¥u mô hình (hß¾ng tä)
function Dress_Transfer_Fitting_TurnLeft(start)
	local mouse_button = CEArg:GetValue("MouseButton")
	if mouse_button == "LeftButton" then
		--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n b¡t ð¥u
		if start == 1 then
			Dress_Transfer_Fitting_FakeObject:RotateBegin(-0.3)
		--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n kªt thúc
		else
			Dress_Transfer_Fitting_FakeObject:RotateEnd()
		end
	end
end

--xoay tròn nhân v§t hình cái ð¥u mô hình (hß¾ng hæu)
function Dress_Transfer_Fitting_TurnRight(start)
	local mouse_button = CEArg:GetValue("MouseButton")
	if mouse_button == "LeftButton" then
		--hß¾ng hæu xoay tròn b¡t ð¥u
		if start == 1 then
			Dress_Transfer_Fitting_FakeObject:RotateBegin(0.3)
		--hß¾ng hæu xoay tròn kªt thúc
		else
			Dress_Transfer_Fitting_FakeObject:RotateEnd()
		end
	end
end

function Dress_Transfer_Fitting_Frame_On_ResetPos()
  Dress_Transfer_Fitting_Frame:SetProperty("UnifiedPosition", g_Dress_Transfer_Fitting_Frame_UnifiedPosition)
end
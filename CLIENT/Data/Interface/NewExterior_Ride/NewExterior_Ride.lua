--!!!reloadscript =NewExterior_Ride
local g_NewExterior_Ride_UnifiedPosition = ""

local EXTERIORFILTTING_TOTALKIND = 0;
local g_TargetExteriorIndex = 0		--?????????1??
local g_TargetExteriorID = 0			--?????ID

local g_CurSelExteriorID = 0			--???????ID??1??

local g_NeedChangeScrollSize = 1

local g_Distance = 1
local g_Distance_Ori = 1
local g_Distance_Max = 3
local g_InitList = 0
local g_ExteriorType = 3 --??
local g_MaxBarNum = 0
local g_BarList = {}
local g_ViewMode = 0 --0?????1????

local g_CameraHeight = 1     --?????
local g_CameraDistance = 2   --?????
local g_CameraPitch = 3      --?????
local g_CameraPosition =
{
	--næ tính tß½ng quan v¸ trí
	[0] = {fHeight = 0.82, fDistance = 6.5, fPitch=0.2},
	--nam tính tß½ng quan v¸ trí
	[1] = {fHeight = 0.82, fDistance = 6.5, fPitch=0.2},
}

local g_PetSoulLevelLimit = 85

--=========
--PreLoad==
--=========
function NewExterior_Ride_PreLoad()
	this:RegisterEvent("OPEN_EXTERIOR")
	this:RegisterEvent("ADD_EXTERIOR", false)
	this:RegisterEvent("UPDATE_EXTERIOR", false)
	this:RegisterEvent("EXTERIOR_OUTTIME", false)	
	this:RegisterEvent("EXTERIOR_ID_CHANGED", false)
	this:RegisterEvent("EXTERIOR_POSS_VISUAL_INDEX", false)
	this:RegisterEvent("EXTERIOR_HAIR_COLOR_INDEX", false)
	this:RegisterEvent("STOP_FITTING_EXTERIOR_RIDE", false)
	
	this:RegisterEvent("ADD_EXTERIOR_WEAPON", false)
	this:RegisterEvent("UPDATE_EXTERIOR_WEAPON", false)
	this:RegisterEvent("EXTERIOR_OUTTIME_WEAPON", false)
	this:RegisterEvent("DEF_EXTERIOR_WEAPON_CHANGED", false)	
	this:RegisterEvent("DEF_EXTERIOR_WEAPON_LEVEL_CHANGED", false)
	
	this:RegisterEvent("UPDATE_EXTERIOR_RIDE", false)
	
	this:RegisterEvent("ON_SCENE_TRANS",false)
	this:RegisterEvent("ON_SERVER_TRANS",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)

	this:RegisterEvent("ADJEST_UI_POS",false)	
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	
	this:RegisterEvent("UPDATE_EXTERIOR_FASHION", false)
	this:RegisterEvent("REMOVE_EXTERIOR", false)
	
	this:RegisterEvent("EXERIOR_SAVEALL_RET", false)
	
	this:RegisterEvent("OPEN_STALL_SALE",false)
	this:RegisterEvent("PROGRESSBAR_SHOW",false)
	this:RegisterEvent("MODELID_CHANGE",false)
	
	this:RegisterEvent("UNIT_LEVEL", false)
end

--=========
--OnLoad
--=========
function NewExterior_Ride_OnLoad()
	g_NewExterior_Ride_UnifiedPosition = NewExterior_Ride_Frame:GetProperty("UnifiedPosition")
end
--=========
--OnEvent
--=========
function NewExterior_Ride_OnEvent(event)

	if event == "OPEN_EXTERIOR" then
		if tonumber(arg0) == g_ExteriorType then
			if this:IsVisible() then
				if tonumber(arg1) == 0 then
					NewExterior_Ride_SavePosition()
					this:Hide()
				end
			else
				NewExterior_Ride_SetPosition()
				NewExterior_Ride_CloseSameGroupWindow()
				this:Show()
				NewExterior_Ride_Show()
			end	
		end		
		return
	end
	
	if event == "OPEN_STALL_SALE"			-- ?????????
		or event == "PROGRESSBAR_SHOW"		-- ??????????
		or event == "MODELID_CHANGE" 		-- ?? ????
		then
		NewExterior_Ride_CloseClick()
		return
	end
	
	if event == "EXERIOR_SAVEALL_RET" then
		if not this:IsVisible() then
			return
		end
		Exterior:LuaFnRestoreExteriorPlayerFittingData(EXTERIORFILTTING_TOTALKIND)
		Exterior:LuaFnSetCurrentExteriorSetInfo("RESET")
		Exterior:LuaFnInitCurrentExteriorSet(0)
		NewExterior_Ride_Show()	
	end
	
	if event == "UPDATE_EXTERIOR_RIDE" or event == "STOP_FITTING_EXTERIOR_RIDE" then
		if not this:IsVisible() then
			return
		end
		local defExteriorID = Exterior:LuaFnGetExteriorInUse(g_ExteriorType)
		Exterior:LuaFnSetCurrentExteriorSetInfo("RIDE", defExteriorID)
		NewExterior_Ride_Show()
	end
	
	if event == "ADD_EXTERIOR" or event == "UPDATE_EXTERIOR" or event == "REMOVE_EXTERIOR"  or event == "EXTERIOR_OUTTIME" or event == "EXTERIOR_ID_CHANGED" then
		if not this:IsVisible() then
			return
		end
		if tonumber(arg0) == g_ExteriorType then
			NewExterior_Ride_Show()
		else
			--bên trái
			NewExterior_Ride_UpdateLeftBtn()
			NewExterior_Ride_UpdateRedPoint()
			--ð±i m¾i mµt chút mô hình
			Exterior:LuaFnUpdateExteriorPlayerData()
			Exterior:LuaFnUpdateExteriorPlayerData()
		end
		return
	end
	
	if event == "EXTERIOR_POSS_VISUAL_INDEX" or event == "EXTERIOR_HAIR_COLOR_INDEX" or event == "DEF_EXTERIOR_WEAPON_LEVEL_CHANGED" then
		if not this:IsVisible() then
			return
		end
		--bên trái
		NewExterior_Ride_UpdateLeftBtn()
		NewExterior_Ride_UpdateRedPoint()
		--ð±i m¾i mµt chút mô hình
		Exterior:LuaFnUpdateExteriorPlayerData()
		return
	end
	
	if event == "ADD_EXTERIOR_WEAPON" or event == "UPDATE_EXTERIOR_WEAPON" or event == "EXTERIOR_OUTTIME_WEAPON" or event == "DEF_EXTERIOR_WEAPON_CHANGED" then
		if not this:IsVisible() then
			return
		end
		--bên trái
		NewExterior_Ride_UpdateLeftBtn()
		NewExterior_Ride_UpdateRedPoint()
		--ð±i m¾i mµt chút mô hình
		Exterior:LuaFnUpdateExteriorPlayerData()
		return
	end
	
	if event == "UPDATE_EXTERIOR_FASHION" then
		if not this:IsVisible() then
			return
		end

		if tonumber(arg0) == 1 then
			--bên trái
			NewExterior_Ride_UpdateLeftBtn()
			--ð±i m¾i mµt chút mô hình
			Exterior:LuaFnUpdateExteriorPlayerData()
		end
		return
	end	
	
	if event == "ON_SCENE_TRANS" or event == "ON_SERVER_TRANS" or event == "HIDE_ON_SCENE_TRANSED" then
		if this:IsVisible() then
			this:Hide()
		end
	end
	
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa  or trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	if event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		NewExterior_Ride_Frame:SetProperty("UnifiedPosition", g_NewExterior_Ride_UnifiedPosition)
	end
	
	if event == "UNIT_LEVEL" and arg0 == "player" then
		if this:IsVisible() then
			NewExterior_Ride_UpdateLeftBtn()
		end
	end
end

function NewExterior_Ride_InitList()
	
	if g_InitList == 0 then		
		g_MaxBarNum = Exterior:LuaFnGetExteriorMaxCount(g_ExteriorType)
		
		for i = 1, g_MaxBarNum do
			local bar = NewExterior_Ride_SuperList:AddChild("NewExterior_Ride_SuperListItem")
			bar:SetProperty("SuperBarButtonHover","SuperBarHoverSection")
			g_BarList[i] = bar	
			bar:GetSubItem("NewExterior_Ride_SuperListItemAction"):SetEvent("MouseLButtonDown", string.format("NewExterior_Ride_ItemClicked(%d)", i))
			bar:GetSubItem("NewExterior_Ride_SuperListItemAction"):SetEvent("MouseMove", string.format("NewExterior_Ride_ItemMouseMove(%d)", i))
			bar:GetSubItem("NewExterior_Ride_SuperListItemAction"):SetProperty("Empty", "False")
			bar:GetSubItem("NewExterior_Ride_SuperListItemAction"):SetProperty("UseDefaultTooltip", "True")
			bar:GetSubItem("NewExterior_Ride_SuperListItemAction"):SetEvent("MouseRClick", string.format("NewExterior_Ride_ItemRClicked(%d)", i))
		end
		g_InitList = 1
	end
end

function NewExterior_Ride_Show()
	
	g_NeedChangeScrollSize = 1
				
	EXTERIORFILTTING_TOTALKIND = Exterior:LuaFnGetExteriorPlayerFittingCount()
	
	NewExterior_Ride_InitList()
	
	NewExterior_Ride_CleanUp()
	
	Exterior:LuaFnShowExteriorPlayerPetSoulEffect(1)
	Exterior:LuaFnUpdateExteriorPlayerData()
	
	g_CurSelExteriorID = 0
	
	--t÷a kÜ
	g_ViewMode = 0
	local cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("RIDE")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		g_ViewMode = 1
		g_TargetExteriorID = cacheExteriorID
		g_CurSelExteriorID = cacheExteriorID
	end
	
	--li®t bi¬u
	NewExterior_Ride_UpdateList()
	--bên trái
	NewExterior_Ride_UpdateLeftBtn()
	--mô hình
	NewExterior_Ride_UpdateObj()
	
	NewExterior_Ride_RemoveTip(g_CurSelExteriorID)
	NewExterior_Ride_UpdateRedPoint()
	
	NewExterior_Ride_Model_Plus:Hide()
	NewExterior_Ride_Model_Subtract:Hide()
	
	local max_speed = Exterior:LuaFnGetExteriorRideMaxSpeed()
	local strTemp = ScriptGlobal_Format("#{WGTJ_201222_111}", tostring(max_speed))
	NewExterior_Ride_Text1:SetText(strTemp)
	
	NewExterior_Ride_ShowFashionWeaponCheckButton()
end
--bên trái
function NewExterior_Ride_UpdateLeftBtn()
	
	NewExterior_Ride_CleanUp_LeftButton()
	
	local sex = Player:GetMySex()
	
	--trang phøc m¯t
	NewExterior_Ride_Dress_LeftBtn:SetActionItem(-1)
	local cacheExteriorID, cacheExteriorIdx = Exterior:LuaFnGetCurrentExteriorSetInfo("FASHION")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local theAction, bLocked = FashionDepot:LuaFnGetFashionDepotItem(1, cacheExteriorIdx)
		--local theAction = Exterior:LuaFnEnumExteriorFashionAction(1, cacheExteriorID, 0)
		if theAction:GetID() ~= 0 then
			NewExterior_Ride_Dress_LeftBtn:SetActionItem(theAction:GetID())
			NewExterior_Ride_Dress_ActionImg:Show()
			
			local nCurFashionId, nCurFashionIdx = Exterior:LuaFnGetExteriorFashionInUse()
			if nCurFashionId ~= nil and nCurFashionId > 0 then
				if nCurFashionIdx == cacheExteriorIdx then
					NewExterior_Ride_Dress_ActionImg:Hide()
				end
			end
		end
	else
		local nCurFashionId, nCurFashionIdx = Exterior:LuaFnGetExteriorFashionInUse()
		if nCurFashionId ~= nil and nCurFashionId > 0 then
			local theAction, bLocked = FashionDepot:LuaFnGetFashionDepotItem(1, nCurFashionIdx)
			--local theAction = Exterior:LuaFnEnumExteriorFashionAction(1, nCurFashionId, 0)
			if theAction:GetID() ~= 0 then
				NewExterior_Ride_Dress_LeftBtn:SetActionItem(theAction:GetID())
			end
		end			
	end
	
	--t÷a kÜ
	local edType = 3
	local cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("RIDE")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName = Exterior:LuaFnGetExteriorRideInfo(cacheExteriorID, "Name")
		local strIcon = Exterior:LuaFnGetExteriorRideInfo(cacheExteriorID, "Icon")
		local strImage = GetIconFullName(strIcon)
		
		NewExterior_Ride_Ride_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_Ride_Ride_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_83}", strName)
		NewExterior_Ride_Ride_LeftBtn:SetToolTip(strTemp)
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID then
			NewExterior_Ride_Ride_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_Ride_Ride_LockImg:Show()
		end
	end

	--m£t hình
	edType = 0
	cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("FACE")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName 	= Exterior:LuaFnGetExteriorFaceInfo(cacheExteriorID, "Name", sex)
		local strIcon 	= Exterior:LuaFnGetExteriorFaceInfo(cacheExteriorID, "Icon", sex)
		local strImage = GetIconFullName(strIcon)		
		NewExterior_Ride_FaceStyle_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_Ride_FaceStyle_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_82}", strName)
		NewExterior_Ride_FaceStyle_LeftBtn:SetToolTip(strTemp)
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID then
			NewExterior_Ride_FaceStyle_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_Ride_FaceStyle_LockImg:Show()
		end
	end
	
	--ki¬u tóc
	edType = 1
	cacheExteriorID, cacheColorIndex = Exterior:LuaFnGetCurrentExteriorSetInfo("HAIR")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName 	= Exterior:LuaFnGetExteriorHairInfo(cacheExteriorID, "Name", sex)
		local strIcon 	= Exterior:LuaFnGetExteriorHairInfo(cacheExteriorID, "Icon", sex)
		local strImage = GetIconFullName(strIcon)		
		NewExterior_Ride_HairStyle_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_Ride_HairStyle_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_81}", strName)
		NewExterior_Ride_HairStyle_LeftBtn:SetToolTip(strTemp)
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID then
			NewExterior_Ride_HairStyle_ActionImg:Show()
		else
			if Exterior:LuaFnGetExteriorHairColorIndex() ~= cacheColorIndex then
				NewExterior_Ride_HairStyle_ActionImg:Show()
			end
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_Ride_HairStyle_LockImg:Show()
		end
	end
	
	--hình cái ð¥u
	edType = 2
	local strHeadTip = ""
	cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("PORTRAIT")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName 	= Exterior:LuaFnGetExteriorPortraitInfo(cacheExteriorID, "Name", sex)
		local strIcon 	= Exterior:LuaFnGetExteriorPortraitInfo(cacheExteriorID, "Icon", sex)
		local strImage = GetIconFullName(strIcon)		
		NewExterior_Ride_PlayerFrame_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_Ride_PlayerFrame_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_79}", strName)
		NewExterior_Ride_PlayerFrame_LeftBtn:SetToolTip(strTemp)
		strHeadTip = strTemp
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID then
			NewExterior_Ride_PlayerFrame_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_Ride_PlayerFrame_LockImg:Show()
		end		
	end
	
	--hoan võ
	local cacheWeaponLevel = 0
	cacheExteriorID, cacheWeaponLevel = Exterior:LuaFnGetCurrentExteriorSetInfo("WEAPON")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName = Exterior:LuaFnGetExteriorWeaponInfo(cacheExteriorID, "Name")
		local strIcon = Exterior:LuaFnGetExteriorWeaponInfo(cacheExteriorID, "Icon")
		local strImage = GetIconFullName(strIcon)		
		NewExterior_Ride_Weapon_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_Ride_Weapon_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{HSWQ_20220607_02}", strName, tostring(cacheWeaponLevel + 1))
		NewExterior_Ride_Weapon_LeftBtn:SetToolTip(strTemp)
	
		--thí m£c
		if Exterior:LuaFnGetExteriorWeaponInUse() ~= cacheExteriorID or cacheWeaponLevel ~= Exterior:LuaFnGetExteriorWeaponLevel() then
			NewExterior_Ride_Weapon_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExteriorWeapon(cacheExteriorID) ~= 1 then
			NewExterior_Ride_Weapon_LockImg:Show()
		end
	end
	


	edType = 4
	local strPossTip = ""
	local cachePossVisualIndex = 0
	cacheExteriorID, cachePossVisualIndex = Exterior:LuaFnGetCurrentExteriorSetInfo("POSS")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName = Exterior:LuaFnGetExteriorPossInfo(cacheExteriorID, "Name")
		local strImage 	= Exterior:LuaFnGetExteriorPossInfo(cacheExteriorID, "Icon")		
		NewExterior_Ride_PetSoul_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_Ride_PetSoul_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{SHRH_20220427_64}", strName)
		NewExterior_Ride_PetSoul_LeftBtn:SetToolTip(strTemp)
		
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID or cachePossVisualIndex ~= Exterior:LuaFnGetExteriorPossVisualIndex() then
			NewExterior_Ride_PetSoul_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_Ride_PetSoul_LockImg:Show()
		end
	end
	
	-- FIX5 ornament slots: equipped back / head ornament icon (same code as the 64b-type windows)
	if OrnamentsScript ~= nil then
		local f5st = { TIME = 2, FOREVER = 4 }
		local f5id, f5x, f5y, f5z = Exterior:LuaFnGetCurrentExteriorSetInfo("OrnamentsBack")
		if f5id ~= nil and f5id > 0 then
			local f5name = OrnamentsScript:GetOrnamentsInfo(0, f5id, "Name")
			local f5icon = OrnamentsScript:GetOrnamentsInfo(0, f5id, "Icon")
			local f5img = GetIconFullName(f5icon)
			NewExterior_Ride_Widget_LeftBtn:SetProperty("NormalImage", f5img)
			NewExterior_Ride_Widget_LeftBtn:SetProperty("HoverImage", f5img)
			NewExterior_Ride_Widget_LeftBtn:SetToolTip(ScriptGlobal_Format("#{BGTS_220125_49}", f5name))
			if OrnamentsScript:GetOrnamentsUseID(0) ~= f5id then
				NewExterior_Ride_Widget_ActionImg:Show()
			end
			local f5i, f5a, f5b, f5c, f5s = OrnamentsScript:GetPlayerOrnamentsInfo(0, f5id, 0)
			if f5i < 0 or (f5s ~= f5st.TIME and f5s ~= f5st.FOREVER) then
				NewExterior_Ride_Widget_LockImg:Show()
			end
		end
		f5id, f5x, f5y, f5z = Exterior:LuaFnGetCurrentExteriorSetInfo("OrnamentsHead")
		if f5id ~= nil and f5id > 0 then
			local f5name = OrnamentsScript:GetOrnamentsInfo(1, f5id, "Name")
			local f5icon = OrnamentsScript:GetOrnamentsInfo(1, f5id, "Icon")
			local f5img = GetIconFullName(f5icon)
			NewExterior_Ride_Headdress_LeftBtn:SetProperty("NormalImage", f5img)
			NewExterior_Ride_Headdress_LeftBtn:SetProperty("HoverImage", f5img)
			NewExterior_Ride_Headdress_LeftBtn:SetToolTip(ScriptGlobal_Format("#{BGTS_220125_49}", f5name))
			if OrnamentsScript:GetOrnamentsUseID(1) ~= f5id then
				NewExterior_Ride_Headdress_ActionImg:Show()
			end
			local f5i, f5a, f5b, f5c, f5s = OrnamentsScript:GetPlayerOrnamentsInfo(1, f5id, 0)
			if f5i < 0 or (f5s ~= f5st.TIME and f5s ~= f5st.FOREVER) then
				NewExterior_Ride_Headdress_LockImg:Show()
			end
		end
	end
end
--li®t bi¬u
function NewExterior_Ride_UpdateList()
	
	NewExterior_Ride_UpdateCheckButton()
	NewExterior_Ride_UpdateRedPoint()
	
	Exterior:LuaFnInitExteriorList(g_ExteriorType)
	local count = Exterior:LuaFnGetExteriorListCount(g_ExteriorType, 0)
	
	for i = 1, g_MaxBarNum do	
		NewExterior_Ride_SetItem(i, count)
	end
	
	if g_NeedChangeScrollSize == 1 then
		NewExterior_Ride_SuperList:RefreshLayout()
		g_NeedChangeScrollSize = 0
	end
	
	if g_TargetExteriorIndex ~= 0 then
		NewExterior_Ride_SuperList:SetScrollPosition4Index(g_TargetExteriorIndex - 1)
		g_TargetExteriorID = 0
		g_TargetExteriorIndex = 0
	else
		NewExterior_Ride_SuperList:SetScrollPosition4Index(0)
	end

end

function NewExterior_Ride_SetItem(index, max_count)
	
	if g_BarList[index] == nil then
		return
	end
	
	if index > max_count then
		g_BarList[index]:Hide()
		return
	end
	
	local bar = g_BarList[index]
	bar:Show()
	
	local nMyMenpai = Player:GetData("MEMPAI")
	local nExteriorID 	= Exterior:LuaFnGetExteriorIDFromList(g_ExteriorType, index - 1)
	local strIcon 	= Exterior:LuaFnGetExteriorRideInfo(nExteriorID,"Icon")
	local strName 	= Exterior:LuaFnGetExteriorRideInfo(nExteriorID,"Name")
	local nQuality 	= Exterior:LuaFnGetExteriorRideInfo(nExteriorID,"Quality")
	local strImage = GetIconFullName(strIcon)
	local nLuxury 	= Exterior:LuaFnGetExteriorRideInfo(nExteriorID,"Luxury")
	local nMenpai 	= Exterior:LuaFnGetExteriorRideInfo(nExteriorID,"Menpai")
	
	local ctrlAction = bar:GetSubItem("NewExterior_Ride_SuperListItemAction")
	if ctrlAction ~= nil then
	
		ctrlAction:SetProperty("NormalImage", strImage)
		ctrlAction:SetProperty("HoverImage", strImage)
		
		local strTemp = NewExterior_Ride_BuildToolTip(nExteriorID)
		ctrlAction:SetToolTip(strTemp)
		
		if g_CurSelExteriorID == nExteriorID then
			ctrlAction:SetPushed(1)
			bar:GetSubItem("NewExterior_Ride_SuperListItemActionTry"):Show()
			if Exterior:LuaFnGetExteriorInUse(g_ExteriorType) == nExteriorID then
				bar:GetSubItem("NewExterior_Ride_SuperListItemActionTry"):Hide()
			end
		else
			ctrlAction:SetPushed(0)
			bar:GetSubItem("NewExterior_Ride_SuperListItemActionTry"):Hide()
		end			

		if g_TargetExteriorID == nExteriorID then
			g_TargetExteriorIndex = index
		end

	end
	bar:GetSubItem("NewExterior_Ride_SuperListItemActionTime"):Hide()
	bar:GetSubItem("NewExterior_Ride_SuperListItemActionMark"):Hide()
	--phi b±n môn phái mông h°ng  
	if nMyMenpai == nMenpai or nMenpai == -1 then			
		bar:GetSubItem("NewExterior_Ride_SuperListItemActionMark"):Hide()
	else
		bar:GetSubItem("NewExterior_Ride_SuperListItemActionMark"):Show()
	end	
	
	
	--giäi khóa &hÕn khi d¤u hi®u
	if Exterior:LuaFnIsHaveExterior(g_ExteriorType, nExteriorID) == 1 then
		bar:GetSubItem("NewExterior_Ride_SuperListItemActionLock"):Hide()
		local nLeftTime = Exterior:LuaFnGetExteriorLeftTime(g_ExteriorType, nExteriorID)
		if nLeftTime and nLeftTime < 0 then
			bar:GetSubItem("NewExterior_Ride_SuperListItemActionTime"):Hide()
		elseif nLeftTime and nLeftTime == 0 then
			bar:GetSubItem("NewExterior_Ride_SuperListItemActionTime"):Show()
		elseif nLeftTime and nLeftTime > 0 then
			bar:GetSubItem("NewExterior_Ride_SuperListItemActionTime"):Show()
		end
	else
		bar:GetSubItem("NewExterior_Ride_SuperListItemActionTime"):Hide()
		bar:GetSubItem("NewExterior_Ride_SuperListItemActionLock"):Show()
	end	
	--SÑ Døng Trung
	if Exterior:LuaFnGetExteriorInUse(g_ExteriorType) == nExteriorID then
		bar:GetSubItem("NewExterior_Ride_SuperListItemActionDef"):Show()
	else
		bar:GetSubItem("NewExterior_Ride_SuperListItemActionDef"):Hide()
	end
	
	--ði¬m ðö
	local nTip = Exterior:LuaFnGetExteriorTip(g_ExteriorType, nExteriorID)
	if nTip == 1 then
		bar:GetSubItem("NewExterior_Ride_SuperListItemActionTip"):Show()
	else
		bar:GetSubItem("NewExterior_Ride_SuperListItemActionTip"):Hide()
	end
	
	--xa xï ph¦m
	if nLuxury == 1 then
		bar:GetSubItem("NewExterior_Ride_SuperListItemActionLuxury"):Show()
	else
		bar:GetSubItem("NewExterior_Ride_SuperListItemActionLuxury"):Hide()
	end

end
--mô hình
function NewExterior_Ride_UpdateObj()
	
	NewExterior_Ride_FakeObject:SetFakeObject("")
	local cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("RIDE")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then				
		
		local nMountId = Exterior:LuaFnGetExteriorRideInfo(cacheExteriorID, "MountId")		
		Exterior:LuaFnUpdateExteriorRideAvatarMount(nMountId)
		
		if g_ViewMode == 0 then
			NewExterior_Ride_FakeObject:SetFakeObject("Exterior_Player")
			Exterior:LuaFnUpdateExteriorPlayerData()
			local fHeight, fDistance = Exterior:LuaFnGetExteriorRideCameraParam(nMountId,0)	
			FakeObj_SetCamera("Exterior_Player", g_CameraHeight, fHeight)
			FakeObj_SetCamera("Exterior_Player", g_CameraDistance, fDistance)	
		else
			NewExterior_Ride_FakeObject:SetFakeObject("My_Horse")
			Exterior:LuaFnUpdateExteriorPlayerData()
			local fHeight, fDistance = Exterior:LuaFnGetExteriorRideCameraParam(nMountId,1)
			FakeObj_SetCamera("My_Horse", g_CameraHeight, fHeight)
			FakeObj_SetCamera("My_Horse", g_CameraDistance, fDistance)
		end		
	else	
		g_ViewMode = 0
		Exterior:LuaFnUpdateExteriorRideAvatarMount(-1)
		NewExterior_Ride_FakeObject:SetFakeObject("Exterior_Player")
		Exterior:LuaFnUpdateExteriorPlayerData()
	
		local sex = Player:GetMySex()
		if sex == 0 or sex == 1 then 
			local fHeight = g_CameraPosition[sex].fHeight
			local fDistance = g_CameraPosition[sex].fDistance
			local fPitch = g_CameraPosition[sex].fPitch
			FakeObj_SetCamera("Exterior_Player", g_CameraHeight, fHeight)
			FakeObj_SetCamera("Exterior_Player", g_CameraDistance, fDistance)
			FakeObj_SetCamera("Exterior_Player", g_CameraPitch, fPitch)
		end			
	end
	
end

function NewExterior_Ride_UpdateOpBtn()
	
end

function NewExterior_Ride_MountHorse()
--	Player:UseSkillInLua_Const()
end

function NewExterior_Ride_MakeHyperlink(nExteriorID)
	local ret = Exterior:LuaFnExteriorRideItemClick(nExteriorID)
	if ret == 2 then
		PushDebugMessage("#{WGTJ_201222_132}")
	end
	return ret
end

function NewExterior_Ride_ItemClicked(nIndex)
	local nExteriorID 	= Exterior:LuaFnGetExteriorIDFromList(g_ExteriorType, nIndex - 1)	
	local ret = NewExterior_Ride_MakeHyperlink(nExteriorID)
	if ret == 1 or ret == 2 then
		return
	end
	if g_CurSelExteriorID ~= nExteriorID then
		g_CurSelExteriorID = nExteriorID		
		Exterior:LuaFnSetCurrentExteriorSetInfo("RIDE", g_CurSelExteriorID)
		
		NewExterior_Ride_SetItemSelected(nIndex)
		
		NewExterior_Ride_UpdateObj()
	
		NewExterior_Ride_UpdateLeftBtn()
	
		NewExterior_Ride_RemoveTip(g_CurSelExteriorID)
		NewExterior_Ride_UpdateRedPoint()
	else
		local defExteriorID = Exterior:LuaFnGetExteriorInUse(g_ExteriorType)
		Exterior:LuaFnSetCurrentExteriorSetInfo("RIDE", defExteriorID)
		NewExterior_Ride_Show()
	end	
end

function NewExterior_Ride_ItemRClicked(nIndex)
	local nExteriorID 	= Exterior:LuaFnGetExteriorIDFromList(g_ExteriorType, nIndex - 1)	

	local iReverseItem = Exterior:LuaFnGetExteriorRideInfo(nExteriorID, "ReverseItem")
	
	if iReverseItem == nil or iReverseItem == 0 then
		return
	end
	
	if Exterior:LuaFnIsHaveExterior(g_ExteriorType, nExteriorID) ~= 1 then
		PushDebugMessage("#{ZJGN_211105_64}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ReverseExteriorRideToItem")
		Set_XSCRIPT_ScriptID(999900)
		Set_XSCRIPT_Parameter(0, nExteriorID)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

function NewExterior_Ride_ItemMouseMove(nIndex)

end

function NewExterior_Ride_SetItemSelected(nIndex)
	for i = 1, g_MaxBarNum do		
		if g_BarList[i] ~= nil then	
			local ctrlAction = g_BarList[i]:GetSubItem("NewExterior_Ride_SuperListItemAction")
			if ctrlAction ~= nil then
				if i == nIndex then
					ctrlAction:SetPushed(1)
					g_BarList[i]:GetSubItem("NewExterior_Ride_SuperListItemActionTry"):Show()
					if Exterior:LuaFnGetExteriorInUse(g_ExteriorType) == g_CurSelExteriorID then
						g_BarList[i]:GetSubItem("NewExterior_Ride_SuperListItemActionTry"):Hide()
					end
				else
					ctrlAction:SetPushed(0)	
					g_BarList[i]:GetSubItem("NewExterior_Ride_SuperListItemActionTry"):Hide()
				end
			end
		end
	end
end

function NewExterior_Ride_TryExterior()
	if Exterior:LuaFnIsHaveExteriorChange() ~= 1 then
		PushDebugMessage("#{WGTJ_201222_72}")
		return
	end
	
	Exterior:LuaFnSaveExteriorAllChange(1)
end

function NewExterior_Ride_TakeOffRide()
	local cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("RIDE")
	if cacheExteriorID == 0 then
		return
	end
	local defExteriorID = Exterior:LuaFnGetExteriorInUse(3)
	if defExteriorID == 0 then
		g_CurSelExteriorID = 0
		Exterior:LuaFnSetCurrentExteriorSetInfo("RIDE", 0)
		--li®t bi¬u
		NewExterior_Ride_UpdateList()
		--bên trái
		NewExterior_Ride_UpdateLeftBtn()
		--mô hình
		NewExterior_Ride_UpdateObj()
	else
		Exterior:LuaFnSetExteriorInUse(3, 0, 0)
	end
end

function NewExterior_Ride_TakeOffPoss()
	local cacheExteriorID, _ = Exterior:LuaFnGetCurrentExteriorSetInfo("POSS")
	if cacheExteriorID == 0 then
		return
	end
	local defExteriorID = Exterior:LuaFnGetExteriorInUse(4)
	if defExteriorID == 0 then
		Exterior:LuaFnSetCurrentExteriorSetInfo("POSS", 0, 0)
		Exterior:LuaFnRestoreExteriorPlayerFittingData(4)
		Exterior:LuaFnUpdateExteriorPlayerData()
		NewExterior_Ride_UpdateLeftBtn()
		NewExterior_Ride_UpdateObj()
	else
		Exterior:LuaFnSetExteriorInUse(4, 0, 0)
	end
end

function NewExterior_Ride_TakeOffWeapon()
	local cacheExteriorID, _ = Exterior:LuaFnGetCurrentExteriorSetInfo("WEAPON")
	if cacheExteriorID == 0 then
		return
	end
	local defExteriorID = Exterior:LuaFnGetExteriorWeaponInUse()
	if defExteriorID == 0 then
		Exterior:LuaFnSetCurrentExteriorSetInfo("WEAPON", 0, 0)
		Exterior:LuaFnRestoreExteriorPlayerFittingData(5)
		Exterior:LuaFnUpdateExteriorPlayerData()
		NewExterior_Ride_UpdateLeftBtn()
		NewExterior_Ride_UpdateObj()
	else
		Exterior:LuaFnSetExteriorWeaponInUse(0, 0)
	end
end

function NewExterior_Ride_ReviewClick()

	if Lua_IsInBianShen() == 1 then
		PushDebugMessage("#{ZJGN_211105_06}")
		return
	end

	if IsInStall() == 1 then
		PushDebugMessage("#{ZJGN_211105_07}")
		return
	end	

	if IsIdleLogic() ~= 1 and IsMoveLogic() ~= 1 then
		SetNotifyTip("#{ZJGN_211105_08}")
		return
	end

	MouseCmd_ShopFittingSet()
	PushDebugMessage("#{ZJGN_211105_09}")
	
end

function NewExterior_Ride_RemovePreview()
	if Exterior:LuaFnIsHaveExteriorChange() == 1 then
		Exterior:LuaFnSetCurrentExteriorSetInfo("RESET")
		Exterior:LuaFnInitCurrentExteriorSet(0)
		NewExterior_Ride_Show()
		PushDebugMessage("#{WGTJ_201222_98}")
	else
		PushDebugMessage("#{WGTJ_201222_76}")
	end
end

function NewExterior_Ride_CloseClick()
	Exterior:LuaFnRestoreExteriorPlayerFittingData(EXTERIORFILTTING_TOTALKIND)
	
	NewExterior_Ride_SavePosition()
	this:Hide()
end

function NewExterior_Ride_OnHidden()
	
	if IsWindowShow("NewExterior_DressBox") 
		or IsWindowShow("NewExterior_Facestyle") 
		or IsWindowShow("NewExterior_HairStyle") 
		or IsWindowShow("NewExterior_PlayerFrame")
		or IsWindowShow("NewExterior_PetSoul") 
		or IsWindowShow("NewExterior_Weapon") then
	else	
		Exterior:LuaFnRestoreExteriorPlayerFittingData(EXTERIORFILTTING_TOTALKIND)
	end	
	Exterior:LuaFnUpdateExteriorRideAvatarMount(-1)
	NewExterior_Ride_CleanUp()
end

function NewExterior_Ride_CleanUp()
	for i = 1, g_MaxBarNum do
		if g_BarList[i] then
			local ctrlAction = g_BarList[i]:GetSubItem("NewExterior_Ride_SuperListItemAction")			
			if ctrlAction then
				ctrlAction:SetProperty("NormalImage", "")
				ctrlAction:SetProperty("HoverImage", "")
				ctrlAction:SetToolTip("")
			end
		end
	end
	NewExterior_Ride_FakeObject:SetFakeObject("")
	
	NewExterior_Ride_CleanUp_LeftButton()
	
	SetDefaultMouse();
end

function NewExterior_Ride_CleanUp_LeftButton()

	NewExterior_Ride_Dress_LeftBtn:SetActionItem(-1)
	
	local ctrl_list = {
		NewExterior_Ride_FaceStyle_LeftBtn,
		NewExterior_Ride_HairStyle_LeftBtn,
		NewExterior_Ride_PlayerFrame_LeftBtn,
		NewExterior_Ride_Ride_LeftBtn,	
		NewExterior_Ride_PetSoul_LeftBtn,
		NewExterior_Ride_Weapon_LeftBtn,
		NewExterior_Ride_Widget_LeftBtn,
		NewExterior_Ride_Headdress_LeftBtn,
	}
	
	for i in pairs(ctrl_list) do
		ctrl_list[i]:SetProperty("Empty", "False")
		ctrl_list[i]:SetProperty("UseDefaultTooltip", "True")
		ctrl_list[i]:SetProperty("NormalImage", "")
		ctrl_list[i]:SetProperty("HoverImage", "")
		ctrl_list[i]:SetToolTip("")
	end
	
	NewExterior_Ride_Dress_ActionImg:Hide()
	NewExterior_Ride_FaceStyle_ActionImg:Hide()
	NewExterior_Ride_HairStyle_ActionImg:Hide()
	NewExterior_Ride_PlayerFrame_ActionImg:Hide()
	NewExterior_Ride_Ride_ActionImg:Hide()
	NewExterior_Ride_PetSoul_ActionImg:Hide()
	NewExterior_Ride_Weapon_ActionImg:Hide()
	
	NewExterior_Ride_Dress_LockImg:Hide()
	NewExterior_Ride_FaceStyle_LockImg:Hide()
	NewExterior_Ride_HairStyle_LockImg:Hide()
	NewExterior_Ride_PlayerFrame_LockImg:Hide()
	NewExterior_Ride_Ride_LockImg:Hide()
	NewExterior_Ride_PetSoul_LockImg:Hide()
	NewExterior_Ride_Weapon_LockImg:Hide()
	-- FIX5 ornament slots ornament slots
	NewExterior_Ride_Widget_ActionImg:Hide()
	NewExterior_Ride_Widget_LockImg:Hide()
	NewExterior_Ride_Headdress_ActionImg:Hide()
	NewExterior_Ride_Headdress_LockImg:Hide()

end

function NewExterior_Ride_FakeObject_TurnLeft(idx)
	
	if idx == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		if g_ViewMode == 0 then
			NewExterior_Ride_FakeObject:RotateBegin(-0.3)
		else
			NewExterior_Ride_FakeObject:RotateBegin(-0.3)
		end
	else
		NewExterior_Ride_FakeObject:RotateEnd()
	end
end

function NewExterior_Ride_FakeObject_TurnRight(idx)
	
	if idx == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		if g_ViewMode == 0 then
			NewExterior_Ride_FakeObject:RotateBegin(0.3)
		else
			NewExterior_Ride_FakeObject:RotateBegin(0.3)
		end		
	else
		NewExterior_Ride_FakeObject:RotateEnd()
	end
end
--thu nhö lÕi
function NewExterior_Ride_ZoomOut()
--	if g_Distance == 1 then
--		return
--	end
	
--	g_Distance = g_Distance - 1	

end
--phóng ðÕi
function NewExterior_Ride_ZoomIn()
--	if g_Distance == g_Distance_Max then
--		return
--	end
	
--	g_Distance = g_Distance + 1	
end

function NewExterior_Ride_SwithViewMode()
	local cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("RIDE")
	if cacheExteriorID > 0 then
		if g_ViewMode == 0 then
			g_ViewMode = 1
		else
			g_ViewMode = 0
		end	
		NewExterior_Ride_UpdateObj()
	end	
end

function NewExterior_Ride_UpdateCheckButton()
--	NewExterior_Ride_ButtonHuanwu:SetCheck(0)
--	NewExterior_Ride_ButtonZhuangrong:SetCheck(0)
--	NewExterior_Ride_ButtonFuti:SetCheck(0)
--	NewExterior_Ride_ButtonZuoqi:SetCheck(1)
end

--hæu ki®n g· xu¯ng trang phøc m¯t
function NewExterior_Ride_ActionToDressBox()
	local cacheExteriorID, cacheExteriorIdx = Exterior:LuaFnGetCurrentExteriorSetInfo("FASHION")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		cacheExteriorID = 0
		cacheExteriorIdx = -1
		Exterior:LuaFnSetCurrentExteriorSetInfo("FASHION", cacheExteriorID, cacheExteriorIdx)			
		NewExterior_Ride_Show()
		--return
	end
	Exterior:LuaFnUnUseExteriorFashion(1)
end

--trang phøc m¯t
function NewExterior_Ride_OpenFashion()
	NewExterior_Ride_SavePosition()
	PushEvent("OPEN_EXTERIOR_FASHION", 1, 0)
end

--t÷a kÜ
function NewExterior_Ride_OpenRide()
	--NewExterior_Ride_SavePosition()
	--Exterior:LuaFnAskOpenExterior(0)
	local cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("RIDE")
	Exterior:LuaFnExteriorRideItemClick(cacheExteriorID)
end

--ki¬u tóc
function NewExterior_Ride_OpenHair()
	NewExterior_Ride_SavePosition()	
	Exterior:LuaFnAskOpenExterior(1)
end

--m£t hình
function NewExterior_Ride_OpenFace()
	NewExterior_Ride_SavePosition()	
	Exterior:LuaFnAskOpenExterior(0)
end

--hình cái ð¥u
function NewExterior_Ride_OpenPortrait()
	NewExterior_Ride_SavePosition()	
	Exterior:LuaFnAskOpenExterior(2)
end

--hoan võ
function NewExterior_Ride_OpenWeapon()
	NewExterior_Ride_SavePosition()
	Exterior:LuaFnAskOpenExteriorWeapon()
end

--dung h°n vë ngoài
function NewExterior_Ride_OpenPoss()
	NewExterior_Ride_SavePosition()	
	Exterior:LuaFnAskOpenExterior(4)
end


function NewExterior_Ride_CloseSameGroupWindow()
	CloseWindow("SelfEquip", true)
	--CloseWindow("NewExterior_Ride", true)
	CloseWindow("NewExterior_Facestyle", true)
	CloseWindow("NewExterior_HairStyle", true)
	CloseWindow("NewExterior_PlayerFrame", true)
	CloseWindow("NewExterior_DressBox", true)
	CloseWindow("NewExterior_PetSoul", true)
	CloseWindow("NewExterior_Weapon", true)
	CloseWindow("NewExterior_Widget", true)
	CloseWindow("NewExterior_Headdress", true)
	CloseWindow("NewExterior_DressStyle", true)
end

function NewExterior_Ride_SavePosition()
	Variable:SetVariable("ExteriorUnionPosVNG", NewExterior_Ride_Frame:GetProperty("UnifiedPosition"), 1)
end

function NewExterior_Ride_SetPosition()
	
	local nExteriorUnionPos = Variable:GetVariable("ExteriorUnionPosVNG")
	if nExteriorUnionPos ~= nil then
		NewExterior_Ride_Frame:SetProperty("UnifiedPosition", nExteriorUnionPos)
	end

end

function NewExterior_Ride_RemoveTip(nExteriorID)
	local nTip = Exterior:LuaFnGetExteriorTip(g_ExteriorType, nExteriorID)
	if nTip == 1 then
		Exterior:LuaFnRemoveExteriorTip(g_ExteriorType, nExteriorID)
		for i = 1, g_MaxBarNum do
			if g_BarList[i] then
				local nID = Exterior:LuaFnGetExteriorIDFromList(g_ExteriorType, i - 1)
				if Exterior:LuaFnGetExteriorTip(g_ExteriorType, nID) == 1 then
					g_BarList[i]:GetSubItem("NewExterior_Ride_SuperListItemActionTip"):Show()
				else
					g_BarList[i]:GetSubItem("NewExterior_Ride_SuperListItemActionTip"):Hide()
				end
			end
		end
	--	NewExterior_Ride_UpdateCheckButton()		
	end
end

function NewExterior_Ride_UpdateRedPoint()

	NewExterior_Ride_Dress_Tip:Hide()
	
	if Exterior:LuaFnIsHaveExteriorShowTip(3) == 1 then
		NewExterior_Ride_Ride_Tip:Show()
	else
		NewExterior_Ride_Ride_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorShowTip(0) == 1 then
		NewExterior_Ride_FaceStyle_Tip:Show()
	else
		NewExterior_Ride_FaceStyle_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorShowTip(1) == 1 or Exterior:LuaFnIsHaveHairColorShowTip() == 1 then
		NewExterior_Ride_HairStyle_Tip:Show()
	else
		NewExterior_Ride_HairStyle_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorShowTip(2) == 1 then
		NewExterior_Ride_PlayerFrame_Tip:Show()
	else
		NewExterior_Ride_PlayerFrame_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorShowTip(4) == 1 then
		NewExterior_Ride_PetSoul_Tip:Show()
	else
		NewExterior_Ride_PetSoul_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorWeaponShowTip() == 1 then
		NewExterior_Ride_Weapon_Tip:Show()
	else
		NewExterior_Ride_Weapon_Tip:Hide()
	end
	-- FIX5 ornament slots: red point
	if OrnamentsScript ~= nil then
		if OrnamentsScript:IsHaveOrnamentsShowTip(0) == 1 then
			NewExterior_Ride_Widget_Tip:Show()
		else
			NewExterior_Ride_Widget_Tip:Hide()
		end
		if OrnamentsScript:IsHaveOrnamentsShowTip(1) == 1 then
			NewExterior_Ride_Headdress_Tip:Show()
		else
			NewExterior_Ride_Headdress_Tip:Hide()
		end
	end
end

function NewExterior_Ride_ShowFashionWeaponCheckButton()
	local IsDisplay = SystemSetup:Get_Display_Dress()
	-- NewExterior_Ride_Dress_Type:SetCheck(IsDisplay)
end

function NewExterior_Ride_FashionDisplay()
	local IsDisplay = SystemSetup:Get_Display_Dress()
	if IsDisplay == 1 then
		-- NewExterior_Ride_Dress_Type:SetCheck(0)
		SystemSetup:Set_Display_Dress(0)
	else
		-- NewExterior_Ride_Dress_Type:SetCheck(1)
		SystemSetup:Set_Display_Dress(1)
	end	
end

--ornaments (HJ64b windows NewExterior_Headdress / NewExterior_Widget, shown by the ORNAMENTS_OPEN_* events)
function NewExterior_Ride_OpenOrnamentsBack()
	if OrnamentsScript == nil then
		return
	end
	NewExterior_Ride_SavePosition()
	OrnamentsScript:AskOrnamentsInfo(0)
end

function NewExterior_Ride_OpenOrnamentsHead()
	if OrnamentsScript == nil then
		return
	end
	NewExterior_Ride_SavePosition()
	OrnamentsScript:AskOrnamentsInfo(1)
end

--!!!reloadscript =NewExterior_Ride


-- FIX5 ornament slots: right click on the slot = take the ornament off in the preview (same as the 64b-type windows)
function NewExterior_Ride_ActionToOrnamentsBack()
	if OrnamentsScript == nil then
		return
	end
	local useID = OrnamentsScript:GetOrnamentsUseID(0)
	if useID > 0 then
		OrnamentsScript:TakeOffOrnaments(0)
	end
	Exterior:LuaFnSetCurrentExteriorSetInfo("ORNAMENTSBACK", 0, 0, 0, 0)
	NewExterior_Ride_UpdateLeftBtn()
	NewExterior_Ride_UpdateObj()
end

function NewExterior_Ride_ActionToOrnamentsHead()
	if OrnamentsScript == nil then
		return
	end
	local useID = OrnamentsScript:GetOrnamentsUseID(1)
	if useID > 0 then
		OrnamentsScript:TakeOffOrnaments(1)
	end
	Exterior:LuaFnSetCurrentExteriorSetInfo("ORNAMENTSHEAD", 0, 0, 0, 0)
	NewExterior_Ride_UpdateLeftBtn()
	NewExterior_Ride_UpdateObj()
end

-- ui-fixes-20261121: Exterior:LuaFnGetRideToolTip nested "#{ZJGN_211105_5x}" keys (absent from the dictionary; the client text renderer
-- cannot nest #{..}): the tooltip showed "*{ ... }". Built here from the same data, one #{KEY} per line, as ExteriorRideToolTip does.
function NewExterior_Ride_BuildToolTip(nExteriorID)
	local strName = Exterior:LuaFnGetExteriorRideInfo(nExteriorID, "Name")
	local strSpeed = Exterior:LuaFnGetExteriorRideInfo(nExteriorID, "Speed")
	local strContext = Exterior:LuaFnGetExteriorRideInfo(nExteriorID, "strContext")
	local nLuxury = Exterior:LuaFnGetExteriorRideInfo(nExteriorID, "Luxury")
	local strTip = ScriptGlobal_Format("#{WGTJ_201222_133}", tostring(strName or ""))
	if strSpeed ~= nil and tostring(strSpeed) ~= "" and tostring(strSpeed) ~= "0" then
		strTip = strTip.."#r"..ScriptGlobal_Format("#{WGTJ_201222_135}", tostring(strSpeed))
	end
	if strContext ~= nil and strContext ~= "" then
		strTip = strTip.."#r#W"..strContext
	end
	if nLuxury == 1 then
		strTip = strTip.."#r#{WGTJ_201222_131}"
	end
	if Exterior:LuaFnIsHaveExterior(g_ExteriorType, nExteriorID) == 1 then
		local nLeft = Exterior:LuaFnGetExteriorLeftTime(g_ExteriorType, nExteriorID)
		if nLeft == nil or nLeft < 0 then
			strTip = strTip.."#r#{WGTJ_201222_140}"
		elseif nLeft >= 86400 then
			strTip = strTip.."#r"..ScriptGlobal_Format("#{WGTJ_201222_141}", tostring(math.floor(nLeft / 86400)))
		elseif nLeft < 3600 then
			strTip = strTip.."#r#{WGTJ_201222_143}"
		else
			strTip = strTip.."#r"..ScriptGlobal_Format("#{WGTJ_201222_142}", tostring(math.floor(nLeft / 3600)))
		end
	end
	return strTip
end

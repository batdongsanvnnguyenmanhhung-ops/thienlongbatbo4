--!!!reloadscript =NewExterior_PetSoul
local g_NewExterior_PetSoul_UnifiedPosition = ""

local EXTERIORFILTTING_TOTALKIND = 0
local g_TargetExteriorIndex = 0			--?????????1??
local g_TargetExteriorID = 0			--?????ID

local g_CurSelExteriorID = 0			--???????ID??1??

local g_CurSelorID = 0			--???????ID??1??
local g_CurPossVisualIndex = 0
local g_CurRHDIndex = 0
local g_CurVisualIndex = 0
local g_CurVisualAX = 0
local g_Distance = 1
local g_Distance_Ori = 2
local g_Distance_Max = 4
local g_InitList = 0
local g_ExteriorType = 4 --????
local g_MaxBarNum = 0
local g_BarList = {}
local g_FutiVisualBtn = {}
local g_FutiVisualLock = {}
local g_FutiVisualTip = {}
local g_FutiVisualDef = {}
local g_FutiRHDBtn = {}


local g_NeedChangeScrollSize = 1
local g_NeedChangeFrameScrollSize = 1

local g_RHD_Value = {
	[1] = 0, 	--????0-2
	[2] = 3, 	--????3-5
	[3] = 6, 	--????6-7
	[4] = 8, 	--????8-9
	[5] = 10,	--????10
}

local g_CameraHeight = 1     --?????
local g_CameraDistance = 2   --?????
local g_CameraPitch = 3      --?????
local g_CameraPosition =
{
	--næ tính tß½ng quan v¸ trí
	[0] = {{fHeight = 0.82, fDistance = 8, fPitch=0.2}, {fHeight = 0.82, fDistance = 6.5, fPitch=0.2}, {fHeight = 1.55, fDistance = 2.5, fPitch=0.20}, {fHeight = 1.55, fDistance = 1.7, fPitch=0.20}},
	--nam tính tß½ng quan v¸ trí
	[1] = {{fHeight = 0.82, fDistance = 8, fPitch=0.2}, {fHeight = 0.82, fDistance = 6.5, fPitch=0.2}, {fHeight = 1.65, fDistance = 2.7, fPitch=0.28}, {fHeight = 1.70, fDistance = 1.9, fPitch=0.28}},
}

local g_RankButtons = {}
local g_QualStr = {"#{SHRH_20220427_06}", "#{SHRH_20220427_05}", "#{SHRH_20220427_04}", "#{SHRH_20220427_71}"}

local g_strRank = {
	"#{SHRH_20220427_15}",
	"#{SHRH_20220427_16}",
	"#{SHRH_20220427_17}",
}

local m_PetSoulQual = -1
--=========
--PreLoad==
--=========
function NewExterior_PetSoul_PreLoad()
	this:RegisterEvent("OPEN_EXTERIOR")
	this:RegisterEvent("ADD_EXTERIOR", false)
	this:RegisterEvent("UPDATE_EXTERIOR", false)
	this:RegisterEvent("EXTERIOR_OUTTIME", false)
	this:RegisterEvent("EXTERIOR_ID_CHANGED", false)
	this:RegisterEvent("EXTERIOR_POSS_VISUAL_INDEX", false)
	this:RegisterEvent("EXTERIOR_HAIR_COLOR_INDEX", false)
	
	this:RegisterEvent("ADD_EXTERIOR_WEAPON", false)
	this:RegisterEvent("UPDATE_EXTERIOR_WEAPON", false)
	this:RegisterEvent("EXTERIOR_OUTTIME_WEAPON", false)
	this:RegisterEvent("DEF_EXTERIOR_WEAPON_CHANGED", false)
	this:RegisterEvent("DEF_EXTERIOR_WEAPON_LEVEL_CHANGED", false)
	this:RegisterEvent("POSSESSION_PET_GUID_UPDATE", false)

	this:RegisterEvent("UNIT_LEVEL", false)
	
	this:RegisterEvent("ON_SCENE_TRANS", false)
	this:RegisterEvent("ON_SERVER_TRANS", false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)

	this:RegisterEvent("ADJEST_UI_POS", false)	
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED", false)
	
	this:RegisterEvent("UPDATE_EXTERIOR_FASHION", false)
	
	this:RegisterEvent("EXERIOR_SAVEALL_RET", false)
	
	this:RegisterEvent("OPEN_STALL_SALE", false)
	this:RegisterEvent("PROGRESSBAR_SHOW", false)
	this:RegisterEvent("MODELID_CHANGE", false)
end

--=========
--OnLoad
--=========
function NewExterior_PetSoul_OnLoad()
	g_NewExterior_PetSoul_UnifiedPosition = NewExterior_PetSoul_Frame:GetProperty("UnifiedPosition")
	
	g_FutiVisualBtn[1] = NewExterior_PetSoul_Style1_RightBtn
	g_FutiVisualBtn[2] = NewExterior_PetSoul_Style2_RightBtn
	g_FutiVisualBtn[3] = NewExterior_PetSoul_Style3_RightBtn
	g_FutiVisualBtn[4] = NewExterior_PetSoul_Style4_RightBtn
	g_FutiVisualBtn[5] = NewExterior_PetSoul_Style5_RightBtn
	g_FutiVisualBtn[6] = NewExterior_PetSoul_Style6_RightBtn
	g_FutiVisualBtn[7] = NewExterior_PetSoul_Style7_RightBtn
	g_FutiVisualBtn[8] = NewExterior_PetSoul_Style8_RightBtn
	g_FutiVisualBtn[9] = NewExterior_PetSoul_Style9_RightBtn
	
	g_FutiVisualLock[1] = NewExterior_PetSoul_Level1_ActionImg
	g_FutiVisualLock[2] = NewExterior_PetSoul_Level2_ActionImg
	g_FutiVisualLock[3] = NewExterior_PetSoul_Level3_ActionImg
	g_FutiVisualLock[4] = NewExterior_PetSoul_Level4_ActionImg
	g_FutiVisualLock[5] = NewExterior_PetSoul_Level5_ActionImg
	g_FutiVisualLock[6] = NewExterior_PetSoul_Level6_ActionImg
	g_FutiVisualLock[7] = NewExterior_PetSoul_Level7_ActionImg
	g_FutiVisualLock[8] = NewExterior_PetSoul_Level8_ActionImg
	g_FutiVisualLock[9] = NewExterior_PetSoul_Level9_ActionImg

	g_FutiVisualTip[1] = NewExterior_PetSoul_Level1_Tip
	g_FutiVisualTip[2] = NewExterior_PetSoul_Level2_Tip
	g_FutiVisualTip[3] = NewExterior_PetSoul_Level3_Tip
	g_FutiVisualTip[4] = NewExterior_PetSoul_Level4_Tip
	g_FutiVisualTip[5] = NewExterior_PetSoul_Level5_Tip
	g_FutiVisualTip[6] = NewExterior_PetSoul_Level6_Tip
	g_FutiVisualTip[7] = NewExterior_PetSoul_Level7_Tip
	g_FutiVisualTip[8] = NewExterior_PetSoul_Level8_Tip
	g_FutiVisualTip[9] = NewExterior_PetSoul_Level9_Tip
	
	g_FutiVisualDef[1] = NewExterior_PetSoul_Level1_Def
	g_FutiVisualDef[2] = NewExterior_PetSoul_Level2_Def
	g_FutiVisualDef[3] = NewExterior_PetSoul_Level3_Def
	g_FutiVisualDef[4] = NewExterior_PetSoul_Level4_Def
	g_FutiVisualDef[5] = NewExterior_PetSoul_Level5_Def
	g_FutiVisualDef[6] = NewExterior_PetSoul_Level6_Def
	g_FutiVisualDef[7] = NewExterior_PetSoul_Level7_Def
	g_FutiVisualDef[8] = NewExterior_PetSoul_Level8_Def
	g_FutiVisualDef[9] = NewExterior_PetSoul_Level9_Def
	
	g_FutiRHDBtn[1] = NewExterior_PetSoul_SkillBind_01
	g_FutiRHDBtn[2] = NewExterior_PetSoul_SkillBind_02
	g_FutiRHDBtn[3] = NewExterior_PetSoul_SkillBind_03
	g_FutiRHDBtn[4] = NewExterior_PetSoul_SkillBind_04
	g_FutiRHDBtn[5] = NewExterior_PetSoul_SkillBind_05
	
end
--=========
--OnEvent
--=========
function NewExterior_PetSoul_OnEvent(event)

	if event == "OPEN_EXTERIOR" then
		if tonumber(arg0) == g_ExteriorType then
			if this:IsVisible() then
				if tonumber(arg1) == 0 then
					NewExterior_PetSoul_SavePosition()
					this:Hide()
				end
			else
				NewExterior_PetSoul_SetPosition()
				NewExterior_PetSoul_CloseSameGroupWindow()
				this:Show()
				NewExterior_PetSoul_Show()
			end
		end
		return
	end
		
	if event == "OPEN_STALL_SALE" -- ?????????
		or event == "PROGRESSBAR_SHOW"	-- ??????????
		or event == "MODELID_CHANGE" -- ?? ????
		then
		NewExterior_PetSoul_CloseClick()
		return
	end
	
	if event == "EXERIOR_SAVEALL_RET" then
		if not this:IsVisible() then
			return
		end

		Exterior:LuaFnSetCurrentExteriorSetInfo("RESET")
		Exterior:LuaFnInitCurrentExteriorSet(0)
		NewExterior_PetSoul_Show()
	end
	
	if event == "ADD_EXTERIOR" or event == "UPDATE_EXTERIOR" or event == "EXTERIOR_OUTTIME" or event == "EXTERIOR_ID_CHANGED" then
		if not this:IsVisible() then
			return
		end

		if tonumber(arg0) == g_ExteriorType then			
			NewExterior_PetSoul_Show()
		else
			--bên trái
			NewExterior_PetSoul_UpdateLeftBtn()
			NewExterior_PetSoul_UpdateRedPoint()
			--ð±i m¾i mµt chút mô hình
			Exterior:LuaFnUpdateExteriorPlayerData()
		end
		return
	end
	
	if event == "ADD_EXTERIOR_WEAPON" or event == "UPDATE_EXTERIOR_WEAPON" or event == "EXTERIOR_OUTTIME_WEAPON" or event == "DEF_EXTERIOR_WEAPON_CHANGED" then
		if not this:IsVisible() then
			return
		end

		if tonumber(arg0) == g_ExteriorType then			
			NewExterior_PetSoul_Show()
		else
			--bên trái
			NewExterior_PetSoul_UpdateLeftBtn()
			NewExterior_PetSoul_UpdateRedPoint()
			--ð±i m¾i mµt chút mô hình
			Exterior:LuaFnUpdateExteriorPlayerData()
		end
		return
	end
	
	if event == "EXTERIOR_POSS_VISUAL_INDEX" or event == "EXTERIOR_HAIR_COLOR_INDEX" or event == "DEF_EXTERIOR_WEAPON_LEVEL_CHANGED" then
		if not this:IsVisible() then
			return
		end

		--bên trái
		NewExterior_PetSoul_UpdateLeftBtn()
		NewExterior_PetSoul_UpdateRedPoint()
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
			NewExterior_PetSoul_UpdateLeftBtn()
			--ð±i m¾i mµt chút mô hình
			Exterior:LuaFnUpdateExteriorPlayerData()
		end
		return
	end
	
	if event == "POSSESSION_PET_GUID_UPDATE" then
		if not this:IsVisible() then
			return
		end

		NewExterior_PetSoul_Show()
		return
	end

	if event == "ON_SCENE_TRANS" or event == "ON_SERVER_TRANS" or event == "HIDE_ON_SCENE_TRANSED" then
		if this:IsVisible() then
			this:Hide()
		end
	end
	
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa  or trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	if event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		NewExterior_PetSoul_Frame:SetProperty("UnifiedPosition", g_NewExterior_PetSoul_UnifiedPosition)
	end

end

function NewExterior_PetSoul_InitList()
	if g_InitList == 0 then		
		g_MaxBarNum = Exterior:LuaFnGetExteriorListCountEx(g_ExteriorType)
		
		for i = 1, g_MaxBarNum do
			local bar = NewExterior_PetSoul_SuperList:AddChild("NewExterior_PetSoul_SuperListItem")
			bar:SetProperty("SuperBarButtonHover","SuperBarHoverSection")
			g_BarList[i] = bar	
			bar:GetSubItem("NewExterior_PetSoul_SuperListItemAction"):SetEvent("MouseLButtonDown", string.format("NewExterior_PetSoul_ItemClicked(%d)", i))
			bar:GetSubItem("NewExterior_PetSoul_SuperListItemAction"):SetEvent("MouseMove", string.format("NewExterior_PetSoul_ItemMouseMove(%d)", i))
			bar:GetSubItem("NewExterior_PetSoul_SuperListItemAction"):SetProperty("Empty", "False")
			bar:GetSubItem("NewExterior_PetSoul_SuperListItemAction"):SetProperty("UseDefaultTooltip", "True")
			bar:GetSubItem("NewExterior_PetSoul_SuperListItemAction"):SetEvent("MouseRClick", string.format("NewExterior_PetSoul_ItemRClicked(%d)", i))
		end
		g_InitList = 1
	end
end

function NewExterior_PetSoul_GetRHDListIndex(rhd)

	if rhd >=0 and rhd <=2 then
		return 0
	elseif rhd >= 3 and rhd <= 5 then
		return 1
	elseif rhd >= 5 and rhd <= 7 then
		return 2
	elseif rhd >= 8 and rhd <= 9 then
		return 3
	end
	return 4
end

function NewExterior_PetSoul_Show()
	
	g_Distance = g_Distance_Ori	
	g_NeedChangeScrollSize = 1
	g_NeedChangeFrameScrollSize = 1
	g_CurRHDIndex = 1
				

	
	EXTERIORFILTTING_TOTALKIND = Exterior:LuaFnGetExteriorPlayerFittingCount()
	
	NewExterior_PetSoul_InitList()
	
	NewExterior_PetSoul_CleanUp()
	
	NewExterior_PetSoul_FakeObject:SetFakeObject("Exterior_Player")
	Exterior:LuaFnShowExteriorPlayerPetSoulEffect(1)
	Exterior:LuaFnUpdateExteriorPlayerData()
	for i = 1, 5 do
		g_FutiRHDBtn[i]:SetCheck(0)
	end
	
	
	g_CurSelExteriorID = 0
	g_CurPossVisualIndex = 0
	g_CurVisualIndex = 0
	
	local cacheExteriorID, cachePossVisualIndex = Exterior:LuaFnGetCurrentExteriorSetInfo("POSS")
	if cacheExteriorID > 0 then
		g_TargetExteriorID = cacheExteriorID
		g_CurSelExteriorID = cacheExteriorID
		
		g_CurPossVisualIndex = cachePossVisualIndex + 1
		g_CurRHDIndex = NewExterior_PetSoul_GetRHDListIndex(9) + 1
		if g_FutiRHDBtn[g_CurRHDIndex] ~= nil then
			g_FutiRHDBtn[g_CurRHDIndex]:SetCheck(1)
		end
	end
	
	NewExterior_PetSoul_UpdateList()
	
	NewExterior_PetSoul_UpdateLeftBtn()
	
	NewExterior_PetSoul_UpdateObj()
	
	NewExterior_PetSoul_RemoveTip(g_CurSelExteriorID)

	NewExterior_PetSoul_UpdateRedPoint()

	NewExterior_PetSoul_ShowFashionWeaponCheckButton()
	
	NewExterior_PetSoul_UpdateRankButton()

	NewExterior_PetSoul_ShowHuanSeBtn()	



		




end


function NewExterior_PetSoul_ShowHuanSeBtn()
	
	for i = 1, 9 do			
		g_FutiVisualBtn[i]:Hide()
		g_FutiVisualBtn[i]:SetProperty("NormalImage", "")
		g_FutiVisualBtn[i]:SetProperty("HoverImage", "")
		g_FutiVisualBtn[i]:SetToolTip("")
		g_FutiVisualBtn[i]:SetPushed(0)
	end
	
	if g_CurSelExteriorID > 0 then
	
		local iBasePoss = Exterior:LuaFnGetExteriorFutiInfo(g_CurSelExteriorID, "BasePetPossID")		
			
			for i = 1, 9 do
		
			if i ~= 1 and iBasePoss == 1 then
				break
			end
			
			if i ~= 1 and iBasePoss == 12 then
				break
			end		
			g_FutiVisualBtn[i]:Show()
			local strName 	= Exterior:LuaFnGetExteriorFutiInfo(g_CurSelExteriorID, "VisualName", i - 1)
			local strImage 	= Exterior:LuaFnGetExteriorFutiInfo(g_CurSelExteriorID, "VisualIcon", i - 1)			
			g_FutiVisualBtn[i]:SetProperty("NormalImage", strImage)
			g_FutiVisualBtn[i]:SetProperty("HoverImage", strImage)
			
			local strTemp = ScriptGlobal_Format("#{WGTJ_201222_83}", strName)
			g_FutiVisualBtn[i]:SetToolTip(strTemp)

			if i == g_CurVisualIndex + 1 then
				g_FutiVisualBtn[i]:SetPushed(1)
			else
				g_FutiVisualBtn[i]:SetPushed(0)
			end
			
			--khóa
			g_FutiVisualLock[i]:Hide()
			if i == 1 then
				if	Exterior:LuaFnIsHaveExterior(g_ExteriorType, i) ~= 1 then
					g_FutiVisualLock[i]:Show()	
				end
			else
				g_CurVisualAX =  Exterior:LuaFnSetCurExteriorShareInfo("POSS", g_CurSelExteriorID, i,1)
				if Exterior:LuaFnIsHaveExterior(g_ExteriorType, g_CurVisualAX) ~= 1 then
					g_FutiVisualLock[i]:Show()			
				end
			end
			
			
			g_FutiVisualDef[i]:Hide()
			--SÑ Døng Trung
			if Exterior:LuaFnGetExteriorInUse(g_ExteriorType) == g_CurSelExteriorID  and DataPool:GetPlayerMission_DataRound(347) == i then
				g_FutiVisualDef[i]:Show()
			end
		
			--ði¬m ðö
			g_FutiVisualTip[i]:Hide()
			-- if Exterior:LuaFnGetFutiHSTip(g_CurSelExteriorID, i - 1) == 1 then
				-- g_FutiVisualTip[i]:Show()
			-- end
		end
	end
end

function NewExterior_PetSoul_UpdateLeftBtn()
	
	NewExterior_PetSoul_CleanUp_LeftButton()
	
	local sex = Player:GetMySex()
	
	--trang phøc m¯t
	NewExterior_PetSoul_Dress_LeftBtn:SetActionItem(-1)
	local cacheExteriorID, cacheExteriorIdx = Exterior:LuaFnGetCurrentExteriorSetInfo("FASHION")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local theAction, bLocked = FashionDepot:LuaFnGetFashionDepotItem(1, cacheExteriorIdx)
		--local theAction = Exterior:LuaFnEnumExteriorFashionAction(1, cacheExteriorID, 0)
		if theAction:GetID() ~= 0 then
			NewExterior_PetSoul_Dress_LeftBtn:SetActionItem(theAction:GetID())
			NewExterior_PetSoul_Dress_ActionImg:Show()
			
			local nCurFashionId, nCurFashionIdx = Exterior:LuaFnGetExteriorFashionInUse()
			if nCurFashionId ~= nil and nCurFashionId > 0 then
				if nCurFashionIdx == cacheExteriorIdx then
					NewExterior_PetSoul_Dress_ActionImg:Hide()
				end
			end
		end
	else
		local nCurFashionId, nCurFashionIdx = Exterior:LuaFnGetExteriorFashionInUse()
		if nCurFashionId ~= nil and nCurFashionId > 0 then
			local theAction, bLocked = FashionDepot:LuaFnGetFashionDepotItem(1, nCurFashionIdx)
			--local theAction = Exterior:LuaFnEnumExteriorFashionAction(1, nCurFashionId, 0)
			if theAction:GetID() ~= 0 then
				NewExterior_PetSoul_Dress_LeftBtn:SetActionItem(theAction:GetID())
			end
		end			
	end
	
	--t÷a kÜ
	local edType = 3
	cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("RIDE")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName = Exterior:LuaFnGetExteriorRideInfo(cacheExteriorID, "Name")
		local strIcon = Exterior:LuaFnGetExteriorRideInfo(cacheExteriorID, "Icon")
		local strImage = GetIconFullName(strIcon)
		
		NewExterior_PetSoul_Ride_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_PetSoul_Ride_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_83}", strName)
		NewExterior_PetSoul_Ride_LeftBtn:SetToolTip(strTemp)
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID then
			NewExterior_PetSoul_Ride_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_PetSoul_Ride_LockImg:Show()
		end
	end
	
	--m£t hình
	edType = 0
	cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("FACE")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName 	= Exterior:LuaFnGetExteriorFaceInfo(cacheExteriorID, "Name", sex)
		local strIcon 	= Exterior:LuaFnGetExteriorFaceInfo(cacheExteriorID, "Icon", sex)
		local strImage = GetIconFullName(strIcon)		
		NewExterior_PetSoul_FaceStyle_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_PetSoul_FaceStyle_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_82}", strName)
		NewExterior_PetSoul_FaceStyle_LeftBtn:SetToolTip(strTemp)	
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID then
			NewExterior_PetSoul_FaceStyle_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_PetSoul_FaceStyle_LockImg:Show()
		end
	end
	
	--ki¬u tóc
	edType = 1
	cacheExteriorID, cacheColorIndex = Exterior:LuaFnGetCurrentExteriorSetInfo("HAIR")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName 	= Exterior:LuaFnGetExteriorHairInfo(cacheExteriorID, "Name", sex)
		local strIcon 	= Exterior:LuaFnGetExteriorHairInfo(cacheExteriorID, "Icon", sex)
		local strImage = GetIconFullName(strIcon)		
		NewExterior_PetSoul_HairStyle_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_PetSoul_HairStyle_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_81}", strName)
		NewExterior_PetSoul_HairStyle_LeftBtn:SetToolTip(strTemp)
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID then
			NewExterior_PetSoul_HairStyle_ActionImg:Show()
		else
			if Exterior:LuaFnGetExteriorHairColorIndex() ~= cacheColorIndex then
			NewExterior_PetSoul_HairStyle_ActionImg:Show()
		end
	end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_PetSoul_HairStyle_LockImg:Show()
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
		NewExterior_PetSoul_PlayerFrame_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_PetSoul_PlayerFrame_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_79}", strName)
		NewExterior_PetSoul_PlayerFrame_LeftBtn:SetToolTip(strTemp)
		strHeadTip = strTemp
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID then
			NewExterior_PetSoul_PlayerFrame_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_PetSoul_PlayerFrame_LockImg:Show()
		end
	end
	
	--hoan võ
	local cacheWeaponLevel = 0
	cacheExteriorID, cacheWeaponLevel = Exterior:LuaFnGetCurrentExteriorSetInfo("WEAPON")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName = Exterior:LuaFnGetExteriorWeaponInfo(cacheExteriorID, "Name")
		local strIcon = Exterior:LuaFnGetExteriorWeaponInfo(cacheExteriorID, "Icon")
		local strImage = GetIconFullName(strIcon)
		NewExterior_PetSoul_Weapon_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_PetSoul_Weapon_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{HSWQ_20220607_02}", strName, tostring(cacheWeaponLevel + 1))
		NewExterior_PetSoul_Weapon_LeftBtn:SetToolTip(strTemp)
	
		--thí m£c
		if Exterior:LuaFnGetExteriorWeaponInUse() ~= cacheExteriorID or cacheWeaponLevel ~= Exterior:LuaFnGetExteriorWeaponLevel() then
			NewExterior_PetSoul_Weapon_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExteriorWeapon(cacheExteriorID) ~= 1 then
			NewExterior_PetSoul_Weapon_LockImg:Show()
		end
	end
	
	--dung h°n vë ngoài
	edType = 4
	local strPossTip = ""
	local cachePossVisualIndex = 0
	cacheExteriorID, cachePossVisualIndex = Exterior:LuaFnGetCurrentExteriorSetInfo("POSS")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName = Exterior:LuaFnGetExteriorPossInfo(cacheExteriorID, "Name")
		local strImage 	= Exterior:LuaFnGetExteriorPossInfo(cacheExteriorID, "Icon")
			
		NewExterior_PetSoul_PetSoul_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_PetSoul_PetSoul_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{SHRH_20220427_64}", strName)
		NewExterior_PetSoul_PetSoul_LeftBtn:SetToolTip(strTemp)
		
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID or cachePossVisualIndex ~= Exterior:LuaFnGetExteriorPossVisualIndex() then
			NewExterior_PetSoul_PetSoul_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_PetSoul_PetSoul_LockImg:Show()
		end
	end

end

function NewExterior_PetSoul_UpdateList()
	
	NewExterior_PetSoul_UpdateCheckButton()
	NewExterior_PetSoul_UpdateRedPoint()
	
	Exterior:LuaFnInitExteriorList(g_ExteriorType, m_PetSoulQual)
	
	local count = Exterior:LuaFnGetExteriorListCountEx(g_ExteriorType, 0)
	for i = 1, g_MaxBarNum do	
		NewExterior_PetSoul_SetItem(i, count)
	end
	if g_NeedChangeScrollSize == 1 then
		NewExterior_PetSoul_SuperList:RefreshLayout()
		g_NeedChangeScrollSize = 0
	end
	
	if g_TargetExteriorIndex ~= 0 then
		NewExterior_PetSoul_SuperList:SetScrollPosition4Index(g_TargetExteriorIndex - 1)
		g_TargetExteriorID = 0
		g_TargetExteriorIndex = 0
	else
		NewExterior_PetSoul_SuperList:SetScrollPosition4Index(0)
	end
end

function NewExterior_PetSoul_SetItem(index, max_count)
	
	if g_BarList[index] == nil then
		return
	end
	
	if index > max_count then
		g_BarList[index]:Hide()
		return
	end
	
	local bar = g_BarList[index]
	bar:Show()
	
	local nExteriorID 	= index
	local strName 	= Exterior:LuaFnGetExteriorFutiInfo(nExteriorID, "Name")
	local strImage 	= Exterior:LuaFnGetExteriorFutiInfo(nExteriorID, "Icon")
	local strDesc 	= Exterior:LuaFnGetExteriorFutiInfo(nExteriorID, "Desc")
	local nLuxury 	= Exterior:LuaFnGetExteriorFutiInfo(nExteriorID, "Luxury")
	
	
	local ctrlAction = bar:GetSubItem("NewExterior_PetSoul_SuperListItemAction")
	if ctrlAction ~= nil then

		ctrlAction:SetProperty("NormalImage", strImage)
		ctrlAction:SetProperty("HoverImage", strImage)
		ctrlAction:SetToolTip(strName..tostring(strDesc))

		if g_CurSelExteriorID == nExteriorID then
			ctrlAction:SetPushed(1)
			bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionTry"):Show()
			if Exterior:LuaFnGetExteriorInUse(g_ExteriorType) == nExteriorID then

					bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionTry"):Hide()

			end
		else
			ctrlAction:SetPushed(0)
			bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionTry"):Hide()
		end
			
		if g_TargetExteriorID == nExteriorID then
			g_TargetExteriorIndex = index
		end
	end

	bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionTime"):Hide()
	--khóa

	if Exterior:LuaFnIsHaveExterior(g_ExteriorType, nExteriorID) == 1 then			
		bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionLock"):Hide()
	else
		bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionLock"):Show()
	end	

	--SÑ Døng Trung
	if Exterior:LuaFnGetExteriorInUse(g_ExteriorType) == nExteriorID then
		bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionDef"):Show()
	else
		bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionDef"):Hide()
	end
	
	--ði¬m ðö
	local nTip = Exterior:LuaFnGetExteriorTip(g_ExteriorType, nExteriorID)
	if nTip == 1 then
		bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionTip"):Show()
	else
		bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionTip"):Hide()
	end
	
	--xa xï ph¦m
	if nLuxury == 1 then
		bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionLuxury"):Show()
	else
		bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionLuxury"):Hide()
	end
	
	local iReverseItem, iExpendItem, iExpendNum = Exterior:LuaFnGetExteriorFutiInfo(nExteriorID, "ReverseItem")	
	if tonumber(iReverseItem) ~= nil and tonumber(iReverseItem) > 0 then
		bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionTakeout"):Show()
	else
		bar:GetSubItem("NewExterior_PetSoul_SuperListItemActionTakeout"):Hide()
	end

end

function NewExterior_PetSoul_UpdateObj()
	local cacheExteriorID, cacheColorIndex = Exterior:LuaFnGetCurrentExteriorSetInfo("POSS")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		Exterior:LuaFnUpdateExteriorPlayerData()		
	end	
	NewExterior_PetSoul_UpdateCamera()
end

function NewExterior_PetSoul_ItemClicked(nIndex)

	
	local nExteriorID = nIndex
	if g_CurSelExteriorID ~= nExteriorID then
		g_CurSelExteriorID = nExteriorID
		if g_CurPossVisualIndex == 0 then
			g_CurPossVisualIndex = 1
		end
		g_CurVisualIndex = 0
		g_CurVisualAX = Exterior:LuaFnSetCurExteriorShareInfo("POSS", g_CurSelExteriorID, 0, 1)
	
		Exterior:LuaFnSetCurrentExteriorSetInfo("POSS", g_CurSelExteriorID, 1)
		NewExterior_PetSoul_ShowHuanSeBtn()
		--
		NewExterior_PetSoul_UpdateRankButton()
		NewExterior_PetSoul_SetItemSelected(nIndex)
		NewExterior_PetSoul_UpdateObj()
		NewExterior_PetSoul_UpdateLeftBtn()
		NewExterior_PetSoul_RemoveTip(g_CurSelExteriorID)
		NewExterior_PetSoul_UpdateRedPoint()
	else
		local defExteriorID = Exterior:LuaFnGetExteriorInUse(g_ExteriorType)
		local defPossVisualIndex = Exterior:LuaFnGetExteriorPossVisualIndex()
		Exterior:LuaFnSetCurrentExteriorSetInfo("POSS", defExteriorID, defPossVisualIndex)
		NewExterior_PetSoul_Show()
	end
end

function NewExterior_PetSoul_ItemMouseMove(nIndex)

end

function NewExterior_PetSoul_ItemRClicked(nIndex)

end

function NewExterior_PetSoul_SetItemSelected(nIndex)
	for i = 1, g_MaxBarNum do		
		if g_BarList[i] ~= nil then	
			local ctrlAction = g_BarList[i]:GetSubItem("NewExterior_PetSoul_SuperListItemAction")
			if ctrlAction ~= nil then
				if i == nIndex then
					ctrlAction:SetPushed(1)
					g_BarList[i]:GetSubItem("NewExterior_PetSoul_SuperListItemActionTry"):Show()
					if Exterior:LuaFnGetExteriorInUse(g_ExteriorType) == g_CurSelExteriorID then
						g_BarList[i]:GetSubItem("NewExterior_PetSoul_SuperListItemActionTry"):Hide()
					end
				else
					ctrlAction:SetPushed(0)	
					g_BarList[i]:GetSubItem("NewExterior_PetSoul_SuperListItemActionTry"):Hide()
				end
			end
		end
	end
end

function NewExterior_PetSoul_RankClicked(index)
	if g_CurSelExteriorID == 0 then
		NewExterior_PetSoul_UpdateRankButton()
		return
	end
	if g_CurPossVisualIndex ~= index then
		g_CurPossVisualIndex = index
		Exterior:LuaFnSetCurrentExteriorSetInfo("POSS", g_CurSelExteriorID, g_CurPossVisualIndex - 1)
		NewExterior_PetSoul_UpdateRankButton()
		
		NewExterior_PetSoul_UpdateObj()
		NewExterior_PetSoul_UpdateLeftBtn()
	end
end

function NewExterior_PetSoul_UpdateRankButton()
	for i = 1, 3 do
		
		
	end
end

function NewExterior_PetSoul_TryExterior()
	if Exterior:LuaFnIsHaveExteriorChange() ~= 1 then
		PushDebugMessage("#{WGTJ_201222_72}")
		return
	end
	Exterior:LuaFnRestoreExteriorPlayerFittingData(EXTERIORFILTTING_TOTALKIND)
	Exterior:LuaFnSaveExteriorAllChange(1)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnChangeHuanse")
		Set_XSCRIPT_ScriptID(889383)
		Set_XSCRIPT_Parameter(0, g_CurSelExteriorID)
		Set_XSCRIPT_Parameter(1, g_CurSelorID)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
	
	
end
	
function NewExterior_PetSoul_TakeOffRide()
	local cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("RIDE")
	if cacheExteriorID == 0 then
		return
	end
	local defExteriorID = Exterior:LuaFnGetExteriorInUse(3)
	if defExteriorID == 0 then
		Exterior:LuaFnSetCurrentExteriorSetInfo("RIDE", 0)
		NewExterior_PetSoul_UpdateLeftBtn()
	else
		Exterior:LuaFnSetExteriorInUse(3, 0, 0)
	end
end

function NewExterior_PetSoul_TakeOffPoss()
	local cacheExteriorID, _ = Exterior:LuaFnGetCurrentExteriorSetInfo("POSS")
	if cacheExteriorID == 0 then
		return
	end
	
	local defExteriorID = Exterior:LuaFnGetExteriorInUse(4)
	if defExteriorID == 0 then
		g_CurSelExteriorID = 0
		g_CurPossVisualIndex = 0
		Exterior:LuaFnSetCurrentExteriorSetInfo("POSS", 0, 0)
		Exterior:LuaFnRestoreExteriorPlayerFittingData(4)
		Exterior:LuaFnUpdateExteriorPlayerData()
		
		NewExterior_PetSoul_UpdateRankButton()
		--li®t bi¬u
		NewExterior_PetSoul_UpdateList()
		--bên trái
		NewExterior_PetSoul_UpdateLeftBtn()
		--mô hình
		NewExterior_PetSoul_UpdateObj()
	else
		Exterior:LuaFnSetExteriorInUse(4, 0, 0)
	end
end

function NewExterior_PetSoul_TakeOffWeapon()
	local cacheExteriorID, _ = Exterior:LuaFnGetCurrentExteriorSetInfo("WEAPON")
	if cacheExteriorID == 0 then
		return
	end
	local defExteriorID = Exterior:LuaFnGetExteriorWeaponInUse()
	if defExteriorID == 0 then
		Exterior:LuaFnSetCurrentExteriorSetInfo("WEAPON", 0, 0)
		Exterior:LuaFnRestoreExteriorPlayerFittingData(5)
		Exterior:LuaFnUpdateExteriorPlayerData()
		NewExterior_PetSoul_UpdateLeftBtn()
		NewExterior_PetSoul_UpdateObj()
	else
		Exterior:LuaFnSetExteriorWeaponInUse(0, 0)
	end
end

function NewExterior_PetSoul_RemovePreview()
	if Exterior:LuaFnIsHaveExteriorChange() == 1 then
		Exterior:LuaFnSetCurrentExteriorSetInfo("RESET")
		Exterior:LuaFnInitCurrentExteriorSet(0)
		NewExterior_PetSoul_Show()
		PushDebugMessage("#{WGTJ_201222_98}")
	else
		PushDebugMessage("#{WGTJ_201222_76}")
	end
end

function NewExterior_PetSoul_Goto()
	AutoRuntoTargetExWithName(92, 134, 1, "Vân th¥n th¥n")
end

function NewExterior_PetSoul_CloseClick()
	Exterior:LuaFnRestoreExteriorPlayerFittingData(EXTERIORFILTTING_TOTALKIND)	
	NewExterior_PetSoul_SetPosition()
	this:Hide()
end

function NewExterior_PetSoul_OnHidden()
	
	if IsWindowShow("NewExterior_DressBox") 
		or IsWindowShow("NewExterior_Ride") 
		or IsWindowShow("NewExterior_Facestyle") 
		or IsWindowShow("NewExterior_HairStyle")
		or IsWindowShow("NewExterior_PlayerFrame") 
		or IsWindowShow("NewExterior_Weapon") then
	else	
		Exterior:LuaFnRestoreExteriorPlayerFittingData(EXTERIORFILTTING_TOTALKIND)
	end	
	
	NewExterior_PetSoul_CleanUp()
end

function NewExterior_PetSoul_CleanUp()
	for i = 1, g_MaxBarNum do
		if g_BarList[i] then
			local ctrlAction = g_BarList[i]:GetSubItem("NewExterior_PetSoul_SuperListItemAction")			
			if ctrlAction then
				ctrlAction:SetProperty("NormalImage", "")
				ctrlAction:SetProperty("HoverImage", "")
				ctrlAction:SetToolTip("")
			end
		end
	end
	
	NewExterior_PetSoul_FakeObject:SetFakeObject("")
	
	NewExterior_PetSoul_CleanUp_LeftButton()
	for i = 1, 9 do
		g_FutiVisualLock[i]:Hide()
		g_FutiVisualBtn[i]:SetProperty("NormalImage", "")
		g_FutiVisualBtn[i]:SetProperty("HoverImage", "")
		g_FutiVisualBtn[i]:SetToolTip("")
		g_FutiVisualBtn[i]:SetProperty("Empty", "False")
		g_FutiVisualBtn[i]:SetProperty("UseDefaultTooltip", "True")
		g_FutiVisualBtn[i]:SetPushed(0)
	end

end

function NewExterior_PetSoul_CleanUp_LeftButton()
	
	NewExterior_PetSoul_Dress_LeftBtn:SetActionItem(-1)
	
	local ctrl_list = {
		NewExterior_PetSoul_FaceStyle_LeftBtn,
		NewExterior_PetSoul_HairStyle_LeftBtn,
		NewExterior_PetSoul_PlayerFrame_LeftBtn,
		NewExterior_PetSoul_Ride_LeftBtn,
		NewExterior_PetSoul_PetSoul_LeftBtn,
		NewExterior_PetSoul_Weapon_LeftBtn,
	}
	
	for i in pairs(ctrl_list) do
		ctrl_list[i]:SetProperty("Empty", "False")
		ctrl_list[i]:SetProperty("UseDefaultTooltip", "True")
		ctrl_list[i]:SetProperty("NormalImage", "")
		ctrl_list[i]:SetProperty("HoverImage", "")
		ctrl_list[i]:SetToolTip("")
	end
	
	NewExterior_PetSoul_Dress_ActionImg:Hide()
	NewExterior_PetSoul_FaceStyle_ActionImg:Hide()
	NewExterior_PetSoul_HairStyle_ActionImg:Hide()
	NewExterior_PetSoul_PlayerFrame_ActionImg:Hide()
	NewExterior_PetSoul_Ride_ActionImg:Hide()
	NewExterior_PetSoul_PetSoul_ActionImg:Hide()
	NewExterior_PetSoul_Weapon_ActionImg:Hide()
	
	NewExterior_PetSoul_Dress_LockImg:Hide()
	NewExterior_PetSoul_FaceStyle_LockImg:Hide()
	NewExterior_PetSoul_HairStyle_LockImg:Hide()
	NewExterior_PetSoul_PlayerFrame_LockImg:Hide()
	NewExterior_PetSoul_Ride_LockImg:Hide()
	NewExterior_PetSoul_PetSoul_LockImg:Hide()
	NewExterior_PetSoul_Weapon_LockImg:Hide()
end

function NewExterior_PetSoul_FakeObject_TurnLeft(idx)
	if idx == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		NewExterior_PetSoul_FakeObject:RotateBegin(-0.3)
	else
		NewExterior_PetSoul_FakeObject:RotateEnd()
	end
end

function NewExterior_PetSoul_FakeObject_TurnRight(idx)
	if idx == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
			NewExterior_PetSoul_FakeObject:RotateBegin(0.3)
		else
		NewExterior_PetSoul_FakeObject:RotateEnd()
	end
end
--thu nhö lÕi
function NewExterior_PetSoul_ZoomOut()
	if g_Distance == 1 then
		return
	end
	g_Distance = g_Distance - 1		
	NewExterior_PetSoul_UpdateCamera()
end
--phóng ðÕi
function NewExterior_PetSoul_ZoomIn()
	if g_Distance == g_Distance_Max then
		return
	end	
	g_Distance = g_Distance + 1	
	NewExterior_PetSoul_UpdateCamera()
end

function NewExterior_PetSoul_UpdateCamera()
	local sex = Player:GetMySex()
	if sex ~= 0 and sex ~= 1 then 
		return
		end	
		
	if g_Distance < 1 or g_Distance > g_Distance_Max then
		return
	end	
	
	local fHeight = g_CameraPosition[sex][g_Distance].fHeight
	local fDistance = g_CameraPosition[sex][g_Distance].fDistance
	local fPitch = g_CameraPosition[sex][g_Distance].fPitch
	FakeObj_SetCamera("Exterior_Player", g_CameraHeight, fHeight)
	FakeObj_SetCamera("Exterior_Player", g_CameraDistance, fDistance)
	FakeObj_SetCamera("Exterior_Player", g_CameraPitch, fPitch)
end

function NewExterior_PetSoul_SetHuanSeSelected(nIndex)
	for i = 1, 9 do		
		if i == nIndex then
			g_FutiVisualBtn[i]:SetPushed(1)
		else
			g_FutiVisualBtn[i]:SetPushed(0)	
		end
	end
end

function NewExterior_PetSoul_HusanSeClicked(nIndex)
	
	if g_CurSelExteriorID == 0 then
		return
	end
	g_CurRHDIndex = 1
	NewExterior_PetSoul_SetHuanSeSelected(nIndex)
	g_CurSelorID = nIndex
	local ExteriorIDnPant = g_CurSelExteriorID
	if g_CurSelExteriorID >= 9 then
		ExteriorIDnPant = g_CurSelExteriorID +1
	end
	if g_CurRHDIndex >= 1 and g_CurRHDIndex <= 5 then			
		g_CurVisualAX =  Exterior:LuaFnSetCurExteriorShareInfo("POSS", ExteriorIDnPant, nIndex, 1)
		
		
		Exterior:LuaFnSetCurrentExteriorSetInfo("POSS", g_CurVisualAX, 1)
		NewExterior_PetSoul_UpdateObj()
		NewExterior_PetSoul_UpdateLeftBtn()
		NewExterior_PetSoul_RemoveTip(g_CurSelExteriorID, g_CurVisualIndex)
		NewExterior_PetSoul_UpdateRedPoint()
		NewExterior_PetSoul_UpdateGroupTry()
	end
	
	
end

--ð±i m¾i chiªm ðßþc thí m£c kia d¤u hi®u
function NewExterior_PetSoul_UpdateGroupTry()
	for i = 1, g_MaxBarNum do
		if g_BarList[i] then
			local nExteriorID = Exterior:LuaFnGetExteriorIDFromList(g_ExteriorType, i - 1)
			if nExteriorID == g_CurSelExteriorID then				
				if Exterior:LuaFnGetExteriorInUse(g_ExteriorType) == g_CurSelExteriorID then
					g_BarList[i]:GetSubItem("NewExterior_PetSoul_SuperListItemActionTry"):Hide()
				end
			end
		end
	end
end


function NewExterior_PetSoul_UpdateCheckButton()
--	NewExterior_PetSoul_ButtonHuanwu:SetCheck(0)
--	NewExterior_PetSoul_ButtonZhuangrong:SetCheck(0)
--	NewExterior_PetSoul_ButtonFuti:SetCheck(0)
--	NewExterior_PetSoul_ButtonZuoqi:SetCheck(1)
end

--hæu ki®n g· xu¯ng trang phøc m¯t
function NewExterior_PetSoul_ActionToDressBox()
	local cacheExteriorID, cacheExteriorIdx = Exterior:LuaFnGetCurrentExteriorSetInfo("FASHION")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		cacheExteriorID = 0
		cacheExteriorIdx = -1
		Exterior:LuaFnSetCurrentExteriorSetInfo("FASHION", cacheExteriorID, cacheExteriorIdx)
		Exterior:LuaFnRestoreExteriorPlayerFittingData(0)			
		NewExterior_PetSoul_Show()
		--return
	end
	Exterior:LuaFnUnUseExteriorFashion(1)
end

--trang phøc m¯t
function NewExterior_PetSoul_OpenFashion()
	NewExterior_PetSoul_SavePosition()
	PushEvent("OPEN_EXTERIOR_FASHION", 1, 0)
end

--t÷a kÜ
function NewExterior_PetSoul_OpenRide()
	NewExterior_PetSoul_SavePosition()
	Exterior:LuaFnAskOpenExterior(3)
end

--ki¬u tóc
function NewExterior_PetSoul_OpenHair()
	NewExterior_PetSoul_SavePosition()	
	Exterior:LuaFnAskOpenExterior(1)
end

--m£t hình
function NewExterior_PetSoul_OpenFace()
	NewExterior_PetSoul_SavePosition()	
	Exterior:LuaFnAskOpenExterior(0)
end

--hình cái ð¥u
function NewExterior_PetSoul_OpenPortrait()
	NewExterior_PetSoul_SavePosition()	
	Exterior:LuaFnAskOpenExterior(2)
end

--hoan võ
function NewExterior_PetSoul_OpenWeapon()
	NewExterior_PetSoul_SavePosition()
	Exterior:LuaFnAskOpenExteriorWeapon()
end

--dung h°n vë ngoài
function NewExterior_PetSoul_OpenPoss()
	--NewExterior_PetSoul_SavePosition()	
	--Exterior:LuaFnAskOpenExterior(4)
end

function NewExterior_PetSoul_CloseSameGroupWindow()
	CloseWindow("SelfEquip", true)
	CloseWindow("NewExterior_Ride", true)
	CloseWindow("NewExterior_Facestyle", true)
	CloseWindow("NewExterior_HairStyle", true)
	CloseWindow("NewExterior_PlayerFrame", true)
	CloseWindow("NewExterior_DressBox", true)
	--CloseWindow("NewExterior_PetSoul", true)
	CloseWindow("NewExterior_Weapon", true)
end

function NewExterior_PetSoul_SavePosition()
	Variable:SetVariable("ExteriorUnionPos", NewExterior_PetSoul_Frame:GetProperty("UnifiedPosition"), 1)
end

function NewExterior_PetSoul_SetPosition()
	local nExteriorUnionPos = Variable:GetVariable("ExteriorUnionPos")
	if nExteriorUnionPos ~= nil then
		NewExterior_PetSoul_Frame:SetProperty("UnifiedPosition", nExteriorUnionPos)
	end
end

function NewExterior_PetSoul_RemoveTip(nExteriorID)
	local nTip = Exterior:LuaFnGetExteriorTip(g_ExteriorType, nExteriorID)
	if nTip == 1 then
		Exterior:LuaFnRemoveExteriorTip(g_ExteriorType, nExteriorID)
		
		for i = 1, g_MaxBarNum do
			if g_BarList[i] then
				local nID = Exterior:LuaFnGetExteriorIDFromList(g_ExteriorType, i - 1)
				if Exterior:LuaFnGetExteriorTip(g_ExteriorType, nID) == 1 then
					g_BarList[i]:GetSubItem("NewExterior_PetSoul_SuperListItemActionTip"):Show()
				else
					g_BarList[i]:GetSubItem("NewExterior_PetSoul_SuperListItemActionTip"):Hide()
				end
			end
		end
	--	NewExterior_Ride_UpdateCheckButton()
	end	
end



function NewExterior_PetSoul_UpdateRedPoint()

	NewExterior_PetSoul_Dress_Tip:Hide()
	
	if Exterior:LuaFnIsHaveExteriorShowTip(3) == 1 then
		NewExterior_PetSoul_Ride_Tip:Show()
	else
		NewExterior_PetSoul_Ride_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorShowTip(0) == 1 then
		NewExterior_PetSoul_FaceStyle_Tip:Show()
	else
		NewExterior_PetSoul_FaceStyle_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorShowTip(1) == 1 or Exterior:LuaFnIsHaveHairColorShowTip() == 1 then
		NewExterior_PetSoul_HairStyle_Tip:Show()
	else
		NewExterior_PetSoul_HairStyle_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorShowTip(2) == 1 then
		NewExterior_PetSoul_PlayerFrame_Tip:Show()
	else
		NewExterior_PetSoul_PlayerFrame_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorShowTip(4) == 1 then
		NewExterior_PetSoul_PetSoul_Tip:Show()
	else
		NewExterior_PetSoul_PetSoul_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorWeaponShowTip() == 1 then
		NewExterior_PetSoul_Weapon_Tip:Show()
	else
		NewExterior_PetSoul_Weapon_Tip:Hide()
	end

end

function NewExterior_PetSoul_ShowFashionWeaponCheckButton()
	local IsDisplay = SystemSetup:Get_Display_Dress()
	--NewExterior_PetSoul_Dress_Type:SetCheck(IsDisplay)
end

function NewExterior_PetSoul_FashionDisplay()
	local IsDisplay = SystemSetup:Get_Display_Dress()
	if IsDisplay == 1 then
		SystemSetup:Set_Display_Dress(0)
	else
		SystemSetup:Set_Display_Dress(1)
	end	
end

--!!!reloadscript =NewExterior_PetSoul
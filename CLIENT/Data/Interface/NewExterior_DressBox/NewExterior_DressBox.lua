--!!!reloadscript =NewExterior_DressBox

local EXTERIORFILTTING_TOTALKIND = 0;
local g_NewExterior_DressBox_UnifiedPosition = ""

local g_TargetExteriorIndex = 0		--?????????1??
local g_TargetExteriorID = 0		--?????ID

local g_NeedChangeScrollSize = 1

local g_CurSelExteriorIndex = 0		--???????????1??
local g_CurSelExteriorID = 0		--???????ID??1??

local g_Distance = 1
local g_Distance_Ori = 2
local g_Distance_Max = 4
local g_InitList = 0
local m_PlayerfashionDepotType = 1 	--???? 1 ?????? 2 ??????
local g_MaxBarNum = 100
local g_BarList = {}
local g_PlayerFashionInfoList = {}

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

local g_PetSoulLevelLimit = 85

--=========
--PreLoad==
--=========
function NewExterior_DressBox_PreLoad()

	this:RegisterEvent("OPEN_EXTERIOR_FASHION")
	this:RegisterEvent("UPDATE_EXTERIOR_FASHION",false)
	this:RegisterEvent("EXTERIOR_FASHION_OP", false)
	
	this:RegisterEvent("ADD_EXTERIOR",false)
	this:RegisterEvent("UPDATE_EXTERIOR",false)
	this:RegisterEvent("EXTERIOR_OUTTIME",false)
	this:RegisterEvent("EXTERIOR_ID_CHANGED",false)
	this:RegisterEvent("EXERIOR_SAVEALL_RET", false)
	
	this:RegisterEvent("ADD_EXTERIOR_WEAPON", false)
	this:RegisterEvent("UPDATE_EXTERIOR_WEAPON", false)
	this:RegisterEvent("EXTERIOR_OUTTIME_WEAPON", false)
	this:RegisterEvent("DEF_EXTERIOR_WEAPON_CHANGED", false)	
	this:RegisterEvent("DEF_EXTERIOR_WEAPON_LEVEL_CHANGED", false)
	
	this:RegisterEvent("ON_SCENE_TRANS",false)
	this:RegisterEvent("ON_SERVER_TRANS",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)

	this:RegisterEvent("ADJEST_UI_POS",false)	
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	
	this:RegisterEvent("OPEN_STALL_SALE",false)
	this:RegisterEvent("PROGRESSBAR_SHOW",false)
	-- this:RegisterEvent("MODELID_CHANGE",false)
	
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UNIT_LEVEL", false)
end

--=========
--OnLoad
--=========
function NewExterior_DressBox_OnLoad()
	g_NewExterior_DressBox_UnifiedPosition = NewExterior_DressBox_Frame:GetProperty("UnifiedPosition")
end

--=========
--OnEvent
--=========
function NewExterior_DressBox_OnEvent(event)
	
	if event == "OPEN_EXTERIOR_FASHION" then
		if this:IsVisible() then
			if tonumber(arg0) == 0 then
				NewExterior_DressBox_SavePosition()
				this:Hide()
			end
		else
			if tonumber(arg0) == m_PlayerfashionDepotType then			
				--ðóng cØa nguyên bäo cØa hàng tß½ng quan m£t biên
				if(IsWindowShow("YuanbaoShop")) then
					CloseWindow("YuanbaoShop", true)
				end
				
				-- PushEvent( "CLOSE_DRESSPREVIEW") 
				
				EXTERIORFILTTING_TOTALKIND = Exterior:LuaFnGetExteriorPlayerFittingCount()
				
				if tonumber(arg1) == 1 then	
					Exterior:LuaFnSetCurrentExteriorSetInfo("RESET")					
					Exterior:LuaFnRestoreExteriorPlayerFittingData(EXTERIORFILTTING_TOTALKIND)
				end
			
				NewExterior_DressBox_SetPosition()
				NewExterior_DressBox_CloseSameGroupWindow()
				this:Show()
				NewExterior_DressBox_Show()
				NewExterior_DressBox_FakeObject:SetFakeObject("Exterior_Player")
				NewExterior_DressBox_UpdateCamera()
				NewExterior_DressBox_PageButtonUpdate()
			end
		end	
		return
	end
	
	if event == "EXERIOR_SAVEALL_RET" then
		if not this:IsVisible() then
			return
		end
		Exterior:LuaFnRestoreExteriorPlayerFittingData(EXTERIORFILTTING_TOTALKIND)
		Exterior:LuaFnSetCurrentExteriorSetInfo("RESET")
		Exterior:LuaFnInitCurrentExteriorSet(0)
		NewExterior_DressBox_Show()
	end
	
	if event == "OPEN_STALL_SALE"			-- ?????????
		or event == "PROGRESSBAR_SHOW"		-- ??????????
		--or event == "MODELID_CHANGE" 		-- biªn thân  ðóng cØa m£t biên
		then
		NewExterior_DressBox_CloseClick()	
		return
	end
	
	if event == "ADD_EXTERIOR" or event == "UPDATE_EXTERIOR" or event == "EXTERIOR_OUTTIME" or event == "EXTERIOR_ID_CHANGED" then
		if not this:IsVisible() then
			return
		end
		--bên trái
		NewExterior_DressBox_UpdateLeftBtn()
		NewExterior_DressBox_UpdateRedPoint()
		--mô hình
		Exterior:LuaFnUpdateExteriorPlayerData()
	end
	
	if event == "ADD_EXTERIOR_WEAPON" or event == "UPDATE_EXTERIOR_WEAPON" or event == "EXTERIOR_OUTTIME_WEAPON" or event == "DEF_EXTERIOR_WEAPON_CHANGED" then
		if not this:IsVisible() then
			return
		end
		--bên trái
		NewExterior_DressBox_UpdateLeftBtn()
		NewExterior_DressBox_UpdateRedPoint()
		--mô hình
		Exterior:LuaFnUpdateExteriorPlayerData()
	end
	
	if event == "DEF_EXTERIOR_WEAPON_LEVEL_CHANGED" then
		if not this:IsVisible() then
			return
		end
		--bên trái
		NewExterior_DressBox_UpdateLeftBtn()
		NewExterior_DressBox_UpdateRedPoint()
		--mô hình
		Exterior:LuaFnUpdateExteriorPlayerData()
	end
	
	
	
	if event == "EXTERIOR_FASHION_OP" then
		if tonumber(arg0) == 1 then
			if tonumber(arg1) == 1 and (this:IsVisible()) then
				-- enFashionDepotOPType_DepositOnly tay nãi hæu ki®n t°n nh§p tü qu¥n áo  
				local nSourcePos = tonumber(arg2)
				local targetPos = -1
				--Optype enCGFashionDepotOperationType_Deposit = 1
				NewExterior_DressBox_BagToFashionDepot(1, nSourcePos, targetPos)
				return
			end
			if tonumber(arg1) == 2 and (this:IsVisible()) then
				-- enFashionDepotOPType_BagMoveToDressBox tay nãi tha túm t°n nh§p tü qu¥n áo
				local nSourcePos = tonumber(arg2)
				local targetPos = tonumber(arg3)
				--Optype enCGFashionDepotOperationType_Deposit = 1
				NewExterior_DressBox_BagToFashionDepot(1, nSourcePos, targetPos)
				return
			end
			if tonumber(arg1) == 3 and (this:IsVisible()) then
				-- enFashionDepotOPType_Move tü qu¥n áo nµi tha túm
				local nSourcePos = tonumber(arg2)
				local targetPos = tonumber(arg3)
				if nSourcePos == targetPos then --??????????
					return
				end
				Exterior:LuaFnExteriorFashionOperation(m_PlayerfashionDepotType, 3, nSourcePos, targetPos)
			end
			if tonumber(arg1) == 4 and (this:IsVisible()) then
				-- enFashionDepotOPType_TakeOut hæu ki®n tü qu¥n áo trang phøc m¯t l¤y ra ðªn tay nãi
				local nSourcePos = tonumber(arg2)
				local targetPos = tonumber(arg3)
				NewExterior_DressBox_FashionDepotToBag(nSourcePos, targetPos)
			end
			
			if tonumber(arg1) == 6 and (this:IsVisible()) then
				NewExterior_DressBox_SuperListArrangeBtn:Disable()
			end
			if tonumber(arg1) == 7 and (this:IsVisible()) then
				NewExterior_DressBox_SuperListArrangeBtn:Enable()
				NewExterior_DressBox_Show()
			end
		end
		return
	end
	
	if event == "UPDATE_EXTERIOR_FASHION" then
		if tonumber(arg0) == 1 then
			--init
			NewExterior_DressBox_InitList()	
			--li®t bi¬u
			NewExterior_DressBox_UpdateList()
			--bên trái
			NewExterior_DressBox_UpdateLeftBtn()
			--mô hình
			NewExterior_DressBox_UpdateObj()
		end
		return
	end
	
	-- FakeObjectmô hình m£t biên bài xích nhau
	if event == "UI_COMMAND" and tonumber(arg0) == 120203161 then   --????
		if this:IsVisible() then
			NewExterior_DressBox_CloseClick()
			return
		end
	end
	
	if event == "ON_SCENE_TRANS" or event == "ON_SERVER_TRANS" or event == "HIDE_ON_SCENE_TRANSED" then
		if this:IsVisible() then
			this:Hide()
		end
	end
	
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa  or trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	if event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		NewExterior_DressBox_Frame:SetProperty("UnifiedPosition", g_NewExterior_DressBox_UnifiedPosition)
	end

	if event == "UNIT_LEVEL" and arg0 == "player" then
		if this:IsVisible() then
			NewExterior_DressBox_UpdateLeftBtn()
		end
	end
end

function NewExterior_DressBox_InitList()
	
	if g_InitList == 0 then				
		for i = 1, g_MaxBarNum do
			local bar = NewExterior_DressBox_SuperList:AddChild("NewExterior_DressBox_SuperListItem")
			bar:SetProperty("SuperBarButtonHover","SuperBarHoverSection")
		
			bar:GetSubItem("NewExterior_DressBox_SuperListItemAction"):SetEvent("Clicked", string.format("NewExterior_DressBox_ItemClicked(%d)", i))
			bar:GetSubItem("NewExterior_DressBox_SuperListItemAction"):SetEvent("RBClicked", string.format("NewExterior_DressBox_ItemBtnClicked(%d)", i))
			--bar:GetSubItem("NewExterior_DressBox_SuperListItemAction"):SetEvent("MouseMove", string.format("NewExterior_DressBox_ItemMouseMove(%d)", i))
			bar:GetSubItem("NewExterior_DressBox_SuperListItemAction"):SetProperty("DraggingEnabled", "True")
			local kidx = i-1
			bar:GetSubItem("NewExterior_DressBox_SuperListItemAction"):SetProperty("DragAcceptName", "K"..tostring(kidx))
			--ti¬u ði¬m ðö  không c¥n
			bar:GetSubItem("NewExterior_DressBox_SuperListItemActionTip"):Hide()
			--ti¬u khóa  không c¥n
			--bar:GetSubItem("NewExterior_DressBox_SuperListItemActionLock"):Hide()
			--hÕn khi  không c¥n
			bar:GetSubItem("NewExterior_DressBox_SuperListItemActionTime"):Hide()
			--thí m£c ðánh d¤u
			bar:GetSubItem("NewExterior_DressBox_SuperListItemActionTry"):Hide()
			--trß¾c m£t trang b¸ trung
			bar:GetSubItem("NewExterior_DressBox_SuperListItemActionEqu"):Hide()
			
			table.insert(g_BarList, bar)
			table.insert(g_PlayerFashionInfoList, {})
		end
		g_InitList = 1
	end
		
	-- bö thêm vào trang phøc m¯t s¯ li®u
	local nCurFashionId, nCurFashionIdx = Exterior:LuaFnGetExteriorFashionInUse()
	for i=1, g_MaxBarNum do 
		local nVecIndex = i-1
		local nExteriorID = FashionDepot:LuaFnGetFashionId(m_PlayerfashionDepotType, nVecIndex)

		g_PlayerFashionInfoList[i].nVecIndex = nVecIndex
		
		if nCurFashionId ~= nil and nCurFashionId > 0 and nCurFashionId == nExteriorID and nCurFashionIdx == nVecIndex then
			g_PlayerFashionInfoList[i].bDressUp = 1
		else
			g_PlayerFashionInfoList[i].bDressUp = 0
		end
		
		if nExteriorID and nExteriorID > 0 then
			g_PlayerFashionInfoList[i].nExteriorID = nExteriorID
		else
			g_PlayerFashionInfoList[i].nExteriorID = -1
		end
	end
	
end

function NewExterior_DressBox_Show()
	
	g_Distance = g_Distance_Ori
	g_NeedChangeScrollSize = 1
	
	NewExterior_DressBox_InitList()	
	
	NewExterior_DressBox_CleanUp()
	
	Exterior:LuaFnInitCurrentExteriorSet(1)
	
	g_CurSelExteriorID = 0
	g_CurSelExteriorIndex = -1
	g_TargetExteriorID = 0
	g_TargetExteriorIndex = -1
			
	--li®t bi¬u  s¡p xªp tñ
	NewExterior_DressBox_UpdateList()
	--bên trái
	NewExterior_DressBox_UpdateLeftBtn()
	--mô hình
	NewExterior_DressBox_UpdateObj()
	
	NewExterior_DressBox_UpdateRedPoint()
	
	NewExterior_DressBox_ShowFashionWeaponCheckButton()
end
--bên trái
function NewExterior_DressBox_UpdateLeftBtn()
	
	NewExterior_DressBox_CleanUp_LeftButton()
	
	local sex = Player:GetMySex()
	
	--trang phøc m¯t
	local cacheExteriorID, cacheExteriorIdx = Exterior:LuaFnGetCurrentExteriorSetInfo("FASHION")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local theAction, bLocked = FashionDepot:LuaFnGetFashionDepotItem(m_PlayerfashionDepotType, cacheExteriorIdx)
		--local theAction = Exterior:LuaFnEnumExteriorFashionAction(1, cacheExteriorID, 0)
		if theAction:GetID() ~= 0 then
			NewExterior_DressBox_Dress_LeftBtn:SetActionItem(theAction:GetID())
			NewExterior_DressBox_Dress_ActionImg:Show()
			
			local nCurFashionId, nCurFashionIdx = Exterior:LuaFnGetExteriorFashionInUse()
			if nCurFashionId ~= nil and nCurFashionId > 0 then
				if nCurFashionIdx == cacheExteriorIdx then
					NewExterior_DressBox_Dress_ActionImg:Hide()
				end
			end
		end
	else
		local nCurFashionId, nCurFashionIdx = Exterior:LuaFnGetExteriorFashionInUse()
		if nCurFashionId ~= nil and nCurFashionId > 0 then
			local theAction, bLocked = FashionDepot:LuaFnGetFashionDepotItem(m_PlayerfashionDepotType, nCurFashionIdx)
			--local theAction = Exterior:LuaFnEnumExteriorFashionAction(1, nCurFashionId, 0)
			if theAction:GetID() ~= 0 then
				NewExterior_DressBox_Dress_LeftBtn:SetActionItem(theAction:GetID())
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
		
		NewExterior_DressBox_Ride_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_DressBox_Ride_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_83}", strName)
		NewExterior_DressBox_Ride_LeftBtn:SetToolTip(strTemp)
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID then
			NewExterior_DressBox_Ride_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_DressBox_Ride_LockImg:Show()
		end
	end
	
	--m£t hình
	edType = 0
	cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("FACE")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName 	= Exterior:LuaFnGetExteriorFaceInfo(cacheExteriorID, "Name", sex)
		local strIcon 	= Exterior:LuaFnGetExteriorFaceInfo(cacheExteriorID, "Icon", sex)
		local strImage = GetIconFullName(strIcon)		
		NewExterior_DressBox_FaceStyle_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_DressBox_FaceStyle_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_82}", strName)
		NewExterior_DressBox_FaceStyle_LeftBtn:SetToolTip(strTemp)
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID then
			NewExterior_DressBox_FaceStyle_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_DressBox_FaceStyle_LockImg:Show()
		end
	end
	
	--ki¬u tóc
	edType = 1
	cacheExteriorID, cacheColorIndex = Exterior:LuaFnGetCurrentExteriorSetInfo("HAIR")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName 	= Exterior:LuaFnGetExteriorHairInfo(cacheExteriorID, "Name", sex)
		local strIcon 	= Exterior:LuaFnGetExteriorHairInfo(cacheExteriorID, "Icon", sex)
		local strImage = GetIconFullName(strIcon)		
		NewExterior_DressBox_HairStyle_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_DressBox_HairStyle_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_81}", strName)
		NewExterior_DressBox_HairStyle_LeftBtn:SetToolTip(strTemp)
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID then
			NewExterior_DressBox_HairStyle_ActionImg:Show()
		else
			if Exterior:LuaFnGetExteriorHairColorIndex() ~= cacheColorIndex then
				NewExterior_DressBox_HairStyle_ActionImg:Show()
			end
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_DressBox_HairStyle_LockImg:Show()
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
		NewExterior_DressBox_PlayerFrame_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_DressBox_PlayerFrame_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_79}", strName)
		NewExterior_DressBox_PlayerFrame_LeftBtn:SetToolTip(strTemp)
		strHeadTip = strTemp
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID then
			NewExterior_DressBox_PlayerFrame_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_DressBox_PlayerFrame_LockImg:Show()
		end		
	end
	
	--hoan võ
	local cacheWeaponLevel = 0
	cacheExteriorID, cacheWeaponLevel = Exterior:LuaFnGetCurrentExteriorSetInfo("WEAPON")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName = Exterior:LuaFnGetExteriorWeaponInfo(cacheExteriorID, "Name")
		local strIcon = Exterior:LuaFnGetExteriorWeaponInfo(cacheExteriorID, "Icon")
		local strImage = GetIconFullName(strIcon)		
		NewExterior_DressBox_Weapon_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_DressBox_Weapon_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{HSWQ_20220607_02}", strName, tostring(cacheWeaponLevel + 1))
		NewExterior_DressBox_Weapon_LeftBtn:SetToolTip(strTemp)
	
		--thí m£c
		if Exterior:LuaFnGetExteriorWeaponInUse() ~= cacheExteriorID or cacheWeaponLevel ~= Exterior:LuaFnGetExteriorWeaponLevel() then
			NewExterior_DressBox_Weapon_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExteriorWeapon(cacheExteriorID) ~= 1 then
			NewExterior_DressBox_Weapon_LockImg:Show()
		end
	end
	

	edType = 4
	local strPossTip = ""
	local cachePossVisualIndex = 0
	cacheExteriorID, cachePossVisualIndex = Exterior:LuaFnGetCurrentExteriorSetInfo("POSS")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		local strName = Exterior:LuaFnGetExteriorPossInfo(cacheExteriorID, "Name")
		local strImage 	= Exterior:LuaFnGetExteriorPossInfo(cacheExteriorID, "Icon")
		NewExterior_DressBox_PetSoul_LeftBtn:SetProperty("NormalImage", strImage)
		NewExterior_DressBox_PetSoul_LeftBtn:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{SHRH_20220427_64}", strName)
		NewExterior_DressBox_PetSoul_LeftBtn:SetToolTip(strTemp)
		
		--thí m£c
		if Exterior:LuaFnGetExteriorInUse(edType) ~= cacheExteriorID or cachePossVisualIndex ~= Exterior:LuaFnGetExteriorPossVisualIndex() then
			NewExterior_DressBox_PetSoul_ActionImg:Show()
		end
		--chßa kích hoÕt
		if Exterior:LuaFnIsHaveExterior(edType, cacheExteriorID) ~= 1 then
			NewExterior_DressBox_PetSoul_LockImg:Show()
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
			NewExterior_DressBox_Widget_LeftBtn:SetProperty("NormalImage", f5img)
			NewExterior_DressBox_Widget_LeftBtn:SetProperty("HoverImage", f5img)
			NewExterior_DressBox_Widget_LeftBtn:SetToolTip(ScriptGlobal_Format("#{BGTS_220125_49}", f5name))
			if OrnamentsScript:GetOrnamentsUseID(0) ~= f5id then
				NewExterior_DressBox_Widget_ActionImg:Show()
			end
			local f5i, f5a, f5b, f5c, f5s = OrnamentsScript:GetPlayerOrnamentsInfo(0, f5id, 0)
			if f5i < 0 or (f5s ~= f5st.TIME and f5s ~= f5st.FOREVER) then
				NewExterior_DressBox_Widget_LockImg:Show()
			end
		end
		f5id, f5x, f5y, f5z = Exterior:LuaFnGetCurrentExteriorSetInfo("OrnamentsHead")
		if f5id ~= nil and f5id > 0 then
			local f5name = OrnamentsScript:GetOrnamentsInfo(1, f5id, "Name")
			local f5icon = OrnamentsScript:GetOrnamentsInfo(1, f5id, "Icon")
			local f5img = GetIconFullName(f5icon)
			NewExterior_DressBox_Headdress_LeftBtn:SetProperty("NormalImage", f5img)
			NewExterior_DressBox_Headdress_LeftBtn:SetProperty("HoverImage", f5img)
			NewExterior_DressBox_Headdress_LeftBtn:SetToolTip(ScriptGlobal_Format("#{BGTS_220125_49}", f5name))
			if OrnamentsScript:GetOrnamentsUseID(1) ~= f5id then
				NewExterior_DressBox_Headdress_ActionImg:Show()
			end
			local f5i, f5a, f5b, f5c, f5s = OrnamentsScript:GetPlayerOrnamentsInfo(1, f5id, 0)
			if f5i < 0 or (f5s ~= f5st.TIME and f5s ~= f5st.FOREVER) then
				NewExterior_DressBox_Headdress_LockImg:Show()
			end
		end
	end
end

--mô hình
function NewExterior_DressBox_UpdateObj()
	
	NewExterior_DressBox_FakeObject:SetFakeObject("")
	local cacheExteriorID, cacheExteriorIdx = Exterior:LuaFnGetCurrentExteriorSetInfo("FASHION")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		NewExterior_DressBox_FakeObject:SetFakeObject("Exterior_Player")
		Exterior:LuaFnShowExteriorPlayerPetSoulEffect(1)
		Exterior:LuaFnUpdateExteriorPlayerData()
		Exterior:LuaFnUpdateExteriorAvatarFashion(cacheExteriorID, cacheExteriorIdx)	
	else
		NewExterior_DressBox_FakeObject:SetFakeObject("Exterior_Player")
		Exterior:LuaFnShowExteriorPlayerPetSoulEffect(1)
		Exterior:LuaFnUpdateExteriorPlayerData()
	end
	
	NewExterior_DressBox_UpdateCamera()
	
end

--li®t bi¬u
function NewExterior_DressBox_UpdateList()
			
	-- bi¬u hi®n
	for i, v in pairs(g_PlayerFashionInfoList) do 
	
		local bar = g_BarList[i]
		bar:Show()
	
		local ctrlAction = bar:GetSubItem("NewExterior_DressBox_SuperListItemAction")
		local nVecIndex = v.nVecIndex
		local nExteriorID = FashionDepot:LuaFnGetFashionId(m_PlayerfashionDepotType, nVecIndex)
		-- ActionButton
		local theAction, bLocked = FashionDepot:LuaFnGetFashionDepotItem(m_PlayerfashionDepotType, nVecIndex)
		if theAction:GetID() ~= 0 then
			ctrlAction:SetActionItem(theAction:GetID())
		else
			ctrlAction:SetActionItem(-1)
		end
		
		bar:GetSubItem("NewExterior_DressBox_SuperListItemActionEqu"):Hide()
		local nCurFashionId, nCurFashionIdx = Exterior:LuaFnGetExteriorFashionInUse()
		if nCurFashionId ~= nil and nCurFashionId > 0 then
			if nCurFashionId == nExteriorID and v.bDressUp == 1 then
				bar:GetSubItem("NewExterior_DressBox_SuperListItemActionEqu"):Show()
			end
		end
		
		bar:GetSubItem("NewExterior_DressBox_SuperListItemActionTry"):Hide()
		local cacheExteriorID, cacheExteriorIdx = Exterior:LuaFnGetCurrentExteriorSetInfo("FASHION")
		if cacheExteriorID ~= nil and cacheExteriorID > 0 then
			if cacheExteriorID == nExteriorID and cacheExteriorIdx == nVecIndex and v.bDressUp == 0 then
				bar:GetSubItem("NewExterior_DressBox_SuperListItemActionTry"):Show()
			end

			if cacheExteriorID == nExteriorID and cacheExteriorIdx == nVecIndex and v.bDressUp == 1 then
				g_TargetExteriorID = nCurFashionId
				g_TargetExteriorIndex = i
				g_CurSelExteriorID = nCurFashionId
				g_CurSelExteriorIndex = nVecIndex + 1
			end
		end
		
		if g_TargetExteriorID == 0 then			
			if g_CurSelExteriorID == nExteriorID and g_CurSelExteriorIndex == (nVecIndex+1) then
				ctrlAction:SetPushed(1)
			else
				ctrlAction:SetPushed(0)
			end
		else
			if g_TargetExteriorID == nExteriorID and g_TargetExteriorIndex == i then
				ctrlAction:SetPushed(1)				
				g_CurSelExteriorID = g_TargetExteriorID	
				g_CurSelExteriorIndex = nVecIndex + 1
			else
				ctrlAction:SetPushed(0)
			end
		end
	end
	
	if g_NeedChangeScrollSize == 1 then
		NewExterior_DressBox_SuperList:RefreshLayout()
		g_NeedChangeScrollSize = 0
	end

end

function NewExterior_DressBox_ItemBtnClicked(nIndex)
	
	local tabInfo = g_PlayerFashionInfoList[nIndex]
	if not tabInfo or tabInfo.nExteriorID < 0 then 
		return
	end
	
	Exterior:LuaFnRestoreExteriorPlayerFittingData(EXTERIORFILTTING_TOTALKIND)
	-- hæu ki®n t× tü qu¥n áo ðªn tay nãi
	Exterior:LuaFnExteriorFashionTakeOut(tabInfo.nVecIndex, -1)

end

function NewExterior_DressBox_MakeHyperlink(nVecIndex)
	local ret = Exterior:LuaFnExteriorFashionDepotItemClick(m_PlayerfashionDepotType, nVecIndex)
	return ret
end

function NewExterior_DressBox_ItemClicked(nIndex)

	local tabInfo = g_PlayerFashionInfoList[nIndex]
	if not tabInfo or tabInfo.nExteriorID < 0 then 
		return
	end
	
	if NewExterior_DressBox_MakeHyperlink(tabInfo.nVecIndex) == 1 then
		return
	end
	
	local nVecIndex = tabInfo.nVecIndex+1
	--local nExteriorID = FashionDepot:LuaFnGetFashionId(m_PlayerfashionDepotType, nIndex-1)
	if g_CurSelExteriorID ~= tabInfo.nExteriorID or g_CurSelExteriorIndex ~= nVecIndex then	
		g_CurSelExteriorID = tabInfo.nExteriorID
		g_CurSelExteriorIndex = nVecIndex
		
		Exterior:LuaFnSetCurrentExteriorSetInfo("FASHION", g_CurSelExteriorID, nVecIndex-1)		
		NewExterior_DressBox_SetItemSelected(nIndex)
			
		NewExterior_DressBox_UpdateObj()	
		NewExterior_DressBox_UpdateLeftBtn()
	else
		g_CurSelExteriorID = 0
		g_CurSelExteriorIndex = -1
		local nCurFashionId, nCurFashionIdx = Exterior:LuaFnGetExteriorFashionInUse()
		if nCurFashionId ~= nil and nCurFashionId > 0 then
			g_CurSelExteriorID = nCurFashionId
			g_CurSelExteriorIndex = nCurFashionIdx			
		end
		Exterior:LuaFnSetCurrentExteriorSetInfo("FASHION", g_CurSelExteriorID, g_CurSelExteriorIndex)			
		NewExterior_DressBox_Show()
	end	
end

function NewExterior_DressBox_SetItemSelected(nIndex)

	local tabInfo = g_PlayerFashionInfoList[nIndex]
	if not tabInfo or tabInfo.nExteriorID < 0 then 
		return
	end
	
	for i = 1, g_MaxBarNum do		
		if g_BarList[i] ~= nil then	
			g_BarList[i]:GetSubItem("NewExterior_DressBox_SuperListItemActionTry"):Hide()
			
			local ctrlAction = g_BarList[i]:GetSubItem("NewExterior_DressBox_SuperListItemAction")
			if ctrlAction ~= nil then
				if i == nIndex then
					ctrlAction:SetPushed(1)
					if tabInfo.bDressUp == 0 then
						g_BarList[i]:GetSubItem("NewExterior_DressBox_SuperListItemActionTry"):Show()
					end
	
					local nCurFashionId, nCurFashionIdx = Exterior:LuaFnGetExteriorFashionInUse()
					if nCurFashionId ~= nil and nCurFashionId > 0 then
						if nCurFashionIdx == tabInfo.nVecIndex then
						g_BarList[i]:GetSubItem("NewExterior_DressBox_SuperListItemActionTry"):Hide()
						end
					end
					
				else
					ctrlAction:SetPushed(0)	
				end
			end
		end
	end
end

function NewExterior_DressBox_CloseClick()	
	Exterior:LuaFnRestoreExteriorPlayerFittingData(EXTERIORFILTTING_TOTALKIND)
		
	NewExterior_DressBox_SavePosition()
	this:Hide()
end

function NewExterior_DressBox_OnHidden()
	
	if IsWindowShow("NewExterior_Ride") 
		or IsWindowShow("NewExterior_Facestyle") 
		or IsWindowShow("NewExterior_HairStyle") 
		or IsWindowShow("NewExterior_PlayerFrame")
		or IsWindowShow("NewExterior_PetSoul") 
		or IsWindowShow("NewExterior_Weapon") then
	else	
		Exterior:LuaFnRestoreExteriorPlayerFittingData(EXTERIORFILTTING_TOTALKIND)
	end	
	
	NewExterior_DressBox_CleanUp()
end
	
function NewExterior_DressBox_CleanUp_LeftButton()

	NewExterior_DressBox_Dress_LeftBtn:SetActionItem(-1)
	
	local ctrl_list = {
		NewExterior_DressBox_Ride_LeftBtn,
		NewExterior_DressBox_FaceStyle_LeftBtn,
		NewExterior_DressBox_HairStyle_LeftBtn,
		NewExterior_DressBox_PlayerFrame_LeftBtn,
		NewExterior_DressBox_PetSoul_LeftBtn,
		NewExterior_DressBox_Weapon_LeftBtn,
		NewExterior_DressBox_Widget_LeftBtn,
		NewExterior_DressBox_Headdress_LeftBtn,
	}
	
	for i in pairs(ctrl_list) do
		ctrl_list[i]:SetProperty("Empty", "False")
		ctrl_list[i]:SetProperty("UseDefaultTooltip", "True")
		ctrl_list[i]:SetProperty("NormalImage", "")
		ctrl_list[i]:SetProperty("HoverImage", "")
		ctrl_list[i]:SetToolTip("")
	end
	
	NewExterior_DressBox_Dress_ActionImg:Hide()
	NewExterior_DressBox_Ride_ActionImg:Hide()
	NewExterior_DressBox_FaceStyle_ActionImg:Hide()
	NewExterior_DressBox_HairStyle_ActionImg:Hide()
	NewExterior_DressBox_PlayerFrame_ActionImg:Hide()
	NewExterior_DressBox_PetSoul_ActionImg:Hide()
	NewExterior_DressBox_Weapon_ActionImg:Hide()

	NewExterior_DressBox_Dress_LockImg:Hide()
	NewExterior_DressBox_Ride_LockImg:Hide()
	NewExterior_DressBox_FaceStyle_LockImg:Hide()
	NewExterior_DressBox_HairStyle_LockImg:Hide()
	NewExterior_DressBox_PlayerFrame_LockImg:Hide()
	NewExterior_DressBox_PetSoul_LockImg:Hide()
	NewExterior_DressBox_Weapon_LockImg:Hide()
	-- FIX5 ornament slots ornament slots
	NewExterior_DressBox_Widget_ActionImg:Hide()
	NewExterior_DressBox_Widget_LockImg:Hide()
	NewExterior_DressBox_Headdress_ActionImg:Hide()
	NewExterior_DressBox_Headdress_LockImg:Hide()

end

function NewExterior_DressBox_CleanUp()
	for i = 1, g_MaxBarNum do
		if g_BarList[i] then
			local ctrlAction = g_BarList[i]:GetSubItem("NewExterior_DressBox_SuperListItemAction")			
			if ctrlAction then
				ctrlAction:SetActionItem(-1)
			end
		end
	end
	NewExterior_DressBox_FakeObject:SetFakeObject("")
	
	NewExterior_DressBox_CleanUp_LeftButton()
end

--qu©o trái
function NewExterior_DressBox_FakeObject_TurnLeft(idx)
	
	if idx == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		NewExterior_DressBox_FakeObject:RotateBegin(-0.3)
	else
		NewExterior_DressBox_FakeObject:RotateEnd()
	end
	
end

--qu©o phäi
function NewExterior_DressBox_FakeObject_TurnRight(idx)
	
	if idx == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		NewExterior_DressBox_FakeObject:RotateBegin(0.3)
	else
		NewExterior_DressBox_FakeObject:RotateEnd()
	end
	
end

--thu nhö lÕi
function NewExterior_DressBox_ZoomOut()

	if g_Distance == 1 then
		return
	end
	
	g_Distance = g_Distance - 1	

	NewExterior_DressBox_UpdateCamera()
	
end

--phóng ðÕi
function NewExterior_DressBox_ZoomIn()

	if g_Distance == g_Distance_Max then
		return
	end
	
	g_Distance = g_Distance + 1	
	
	NewExterior_DressBox_UpdateCamera()

end

function NewExterior_DressBox_UpdateCamera()

	local sex = Player:GetMySex()
	if sex ~= 0 and sex ~= 1 then 
		return
	end
		
	if g_Distance < 1 or g_Distance > g_Distance_Max then
		return
	end

	fHeight = g_CameraPosition[sex][g_Distance].fHeight
	fDistance = g_CameraPosition[sex][g_Distance].fDistance
	fPitch = g_CameraPosition[sex][g_Distance].fPitch

	FakeObj_SetCamera("Exterior_Player", g_CameraHeight, fHeight)
	FakeObj_SetCamera("Exterior_Player", g_CameraDistance, fDistance)
	FakeObj_SetCamera("Exterior_Player", g_CameraPitch, fPitch)

end

--trang phøc m¯t kho hàng ðªn tay nãi
function NewExterior_DressBox_FashionDepotToBag(nSourcePos, targetPos)
	if targetPos ~= -1 then
		local theAction, bLocked, bProtect, nElapsedTime = PlayerPackage:EnumItem("base", targetPos);
		if theAction:GetID() ~= 0  then 
			local opResult = FashionDepot:LuaFnJudgeBagItem(m_PlayerfashionDepotType, targetPos)
			if opResult == 2 then --????
				PushDebugMessage("#{HCG_190117_18}")
				return
			end
			
			if opResult == 5 then --???????? -???????????? ?????? enCGFashionDepotOperationType_TakeOut=2
				PushEvent("EXTERIOR_FASHION_CONFIRM", 1000, m_PlayerfashionDepotType, 2, nSourcePos, targetPos) --????
				return
			end
			
			--ðßþc khäm có  m§t ngæ t½ vàng  --th¶i trß¾c trang phøc m¯t  
			if opResult == 3 or opResult == 4 or opResult == 1 then 
				Exterior:LuaFnExteriorFashionTakeOut(nSourcePos, targetPos)
				return
			end
		end
	end	
	Exterior:LuaFnExteriorFashionTakeOut(nSourcePos, targetPos)
end

--tay nãi ðªn lúc ðó trang kho hàng
function NewExterior_DressBox_BagToFashionDepot(opType, nSourcePos, targetPos)

	local theAction, bLocked, bProtect, nElapsedTime = PlayerPackage:EnumItem("base", nSourcePos);
	if theAction:GetID() ~= 0  then 
		local opResult = FashionDepot:LuaFnJudgeBagItem(m_PlayerfashionDepotType, nSourcePos)
		if opResult == 2 then --????
			PushDebugMessage("#{HCG_190117_18}")
			return
		end
		
		if opResult == 5 then --???????? -???????????? ??????
			PushEvent("EXTERIOR_FASHION_CONFIRM", 1000, m_PlayerfashionDepotType, opType, nSourcePos, targetPos) --????
			return
		end
		
		--ðßþc khäm có  m§t ngæ t½ vàng  --th¶i trß¾c trang phøc m¯t  
		if opResult == 3 or opResult == 4 or opResult == 1 then 
			Exterior:LuaFnExteriorFashionOperation(m_PlayerfashionDepotType, opType, nSourcePos, targetPos)
		end
	end
	
end

--dÞ xu¯ng trang phøc m¯t  
function NewExterior_DressBox_ActionToDressBox()
	local cacheExteriorID, cacheExteriorIdx = Exterior:LuaFnGetCurrentExteriorSetInfo("FASHION")
	if cacheExteriorID ~= nil and cacheExteriorID > 0 then
		cacheExteriorID = 0
		cacheExteriorIdx = -1
		Exterior:LuaFnSetCurrentExteriorSetInfo("FASHION", cacheExteriorID, cacheExteriorIdx)			
		NewExterior_DressBox_Show()
		--return
	end
	Exterior:LuaFnUnUseExteriorFashion(m_PlayerfashionDepotType)
end

--bäo t°n
function NewExterior_DressBox_DressChange_Save()

	if Exterior:LuaFnIsHaveExteriorChange() == 0 then
		PushDebugMessage("#{WGJM_210104_02}")
		return
	end
	
	Exterior:LuaFnSaveExteriorAllChange(1)
end

--hoàn nguyên
function NewExterior_DressBox_Undo()

	if Exterior:LuaFnIsHaveExteriorChange() == 0 then
		PushDebugMessage("#{WGJM_210104_01}")
		return
	end	
	
	Exterior:LuaFnSetCurrentExteriorSetInfo("RESET")
	Exterior:LuaFnInitCurrentExteriorSet(0)
	NewExterior_DressBox_Show()
end

--sØa sang lÕi
function NewExterior_DressBox_ClickClearUpBtn()

	g_CurSelExteriorID = 0
	g_CurSelExteriorIndex = -1
	
	local nCurFashionId, nCurFashionIdx = Exterior:LuaFnGetExteriorFashionInUse()
	if nCurFashionId ~= nil and nCurFashionId > 0 then
		Exterior:LuaFnSetCurrentExteriorSetInfo("FASHION", nCurFashionId, nCurFashionIdx)
	else
		Exterior:LuaFnSetCurrentExteriorSetInfo("FASHION", g_CurSelExteriorID, g_CurSelExteriorIndex)
	end
	
	Exterior:LuaFnInitCurrentExteriorSet(0)		
		
	FashionDepot:LuaFnRefreshFashionDepot(1)
end


--trang phøc m¯t
function NewExterior_DressBox_OpenFashion()
	local cacheExteriorID, cacheExteriorIdx = Exterior:LuaFnGetCurrentExteriorSetInfo("FASHION")
	Exterior:LuaFnExteriorFashionDepotItemClick(m_PlayerfashionDepotType, cacheExteriorIdx)
	--NewExterior_DressBox_SavePosition()
	--PushEvent("OPEN_EXTERIOR_FASHION", 1, 0)
end

--t÷a kÜ
function NewExterior_DressBox_OpenRide()
	NewExterior_DressBox_SavePosition()
	Exterior:LuaFnAskOpenExterior(3)
end

--ki¬u tóc
function NewExterior_DressBox_OpenHair()
	NewExterior_DressBox_SavePosition()	
	Exterior:LuaFnAskOpenExterior(1)
end

--m£t hình
function NewExterior_DressBox_OpenFace()
	NewExterior_DressBox_SavePosition()	
	Exterior:LuaFnAskOpenExterior(0)
end

--hình cái ð¥u
function NewExterior_DressBox_OpenPortrait()
	NewExterior_DressBox_SavePosition()	
	Exterior:LuaFnAskOpenExterior(2)
end

--hoan võ
function NewExterior_DressBox_OpenWeapon()
	NewExterior_DressBox_SavePosition()
	Exterior:LuaFnAskOpenExteriorWeapon()
end

--dung h°n vë ngoài
function NewExterior_DressBox_OpenPoss()
	NewExterior_DressBox_SavePosition()
	Exterior:LuaFnAskOpenExterior(4)
end

function NewExterior_DressBox_TakeOffRide()
	local cacheExteriorID = Exterior:LuaFnGetCurrentExteriorSetInfo("RIDE")
	if cacheExteriorID == 0 then
		return
	end
	local defExteriorID = Exterior:LuaFnGetExteriorInUse(3)
	if defExteriorID == 0 then
		Exterior:LuaFnSetCurrentExteriorSetInfo("RIDE", 0)
		NewExterior_DressBox_UpdateLeftBtn()
	else
		Exterior:LuaFnSetExteriorInUse(3, 0, 0)
	end
end

function NewExterior_DressBox_TakeOffPoss()
	local cacheExteriorID, _ = Exterior:LuaFnGetCurrentExteriorSetInfo("POSS")
	if cacheExteriorID == 0 then
		return
	end
	local defExteriorID = Exterior:LuaFnGetExteriorInUse(4)
	if defExteriorID == 0 then
		Exterior:LuaFnSetCurrentExteriorSetInfo("POSS", 0, 0)
		Exterior:LuaFnRestoreExteriorPlayerFittingData(4)
		Exterior:LuaFnUpdateExteriorPlayerData()
		NewExterior_DressBox_UpdateLeftBtn()
		NewExterior_DressBox_UpdateObj()
	else
		Exterior:LuaFnSetExteriorInUse(4, 0, 0)
	end
end

function NewExterior_DressBox_TakeOffWeapon()
	local cacheExteriorID, _ = Exterior:LuaFnGetCurrentExteriorSetInfo("WEAPON")
	if cacheExteriorID == 0 then
		return
	end
	local defExteriorID = Exterior:LuaFnGetExteriorWeaponInUse()
	if defExteriorID == 0 then
		Exterior:LuaFnSetCurrentExteriorSetInfo("WEAPON", 0, 0)
		Exterior:LuaFnRestoreExteriorPlayerFittingData(5)
		Exterior:LuaFnUpdateExteriorPlayerData()
		NewExterior_DressBox_UpdateLeftBtn()
		NewExterior_DressBox_UpdateObj()
	else
		Exterior:LuaFnSetExteriorWeaponInUse(0, 0)
	end
end

function NewExterior_DressBox_UpdateRedPoint()

	NewExterior_DressBox_Dress_Tip:Hide()
	
	if Exterior:LuaFnIsHaveExteriorShowTip(3) == 1 then
		NewExterior_DressBox_Ride_Tip:Show()
	else
		NewExterior_DressBox_Ride_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorShowTip(0) == 1 then
		NewExterior_DressBox_FaceStyle_Tip:Show()
	else
		NewExterior_DressBox_FaceStyle_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorShowTip(1) == 1 or Exterior:LuaFnIsHaveHairColorShowTip() == 1 then
		NewExterior_DressBox_HairStyle_Tip:Show()
	else
		NewExterior_DressBox_HairStyle_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorShowTip(2) == 1 then
		NewExterior_DressBox_PlayerFrame_Tip:Show()
	else
		NewExterior_DressBox_PlayerFrame_Tip:Hide()
	end

	if Exterior:LuaFnIsHaveExteriorShowTip(4) == 1 then
		NewExterior_DressBox_PetSoul_Tip:Show()
	else
		NewExterior_DressBox_PetSoul_Tip:Hide()
	end
	
	if Exterior:LuaFnIsHaveExteriorWeaponShowTip() == 1 then
		NewExterior_DressBox_Weapon_Tip:Show()
	else
		NewExterior_DressBox_Weapon_Tip:Hide()
	end

	-- FIX5 ornament slots: red point
	if OrnamentsScript ~= nil then
		if OrnamentsScript:IsHaveOrnamentsShowTip(0) == 1 then
			NewExterior_DressBox_Widget_Tip:Show()
		else
			NewExterior_DressBox_Widget_Tip:Hide()
		end
		if OrnamentsScript:IsHaveOrnamentsShowTip(1) == 1 then
			NewExterior_DressBox_Headdress_Tip:Show()
		else
			NewExterior_DressBox_Headdress_Tip:Hide()
		end
	end
end

function NewExterior_DressBox_CloseSameGroupWindow()
	CloseWindow("SelfEquip", true)
	--CloseWindow("NewExterior_DressBox", true)
	CloseWindow("NewExterior_Ride", true)
	CloseWindow("NewExterior_Facestyle", true)
	CloseWindow("NewExterior_HairStyle", true)
	CloseWindow("NewExterior_PlayerFrame", true)
	CloseWindow("NewExterior_PetSoul", true)
	CloseWindow("NewExterior_Weapon", true)
	CloseWindow("NewExterior_Widget", true)
	CloseWindow("NewExterior_Headdress", true)
	CloseWindow("NewExterior_DressStyle", true)
end

function NewExterior_DressBox_SavePosition()
	Variable:SetVariable("ExteriorUnionPosVNG", NewExterior_DressBox_Frame:GetProperty("UnifiedPosition"), 1)
end

function NewExterior_DressBox_SetPosition()
	
	local nExteriorUnionPos = Variable:GetVariable("ExteriorUnionPosVNG")
	if nExteriorUnionPos ~= nil then
		NewExterior_DressBox_Frame:SetProperty("UnifiedPosition", nExteriorUnionPos)
	end

end

function NewExterior_DressBox_ShowFashionWeaponCheckButton()
	local IsDisplay = SystemSetup:Get_Display_Dress()
	NewExterior_DressBox_Dress_Type:SetCheck(IsDisplay)
end

function NewExterior_DressBox_FashionDisplay()
	local IsDisplay = SystemSetup:Get_Display_Dress()
	if IsDisplay == 1 then
		NewExterior_DressBox_Dress_Type:SetCheck(0)
		SystemSetup:Set_Display_Dress(0)
	else
		NewExterior_DressBox_Dress_Type:SetCheck(1)
		SystemSetup:Set_Display_Dress(1)
	end	
end

--!!!reloadscript =NewExterior_DressBox

--ornaments (64b windows NewExterior_Headdress / NewExterior_Widget, shown by the ORNAMENTS_OPEN_* events)
function NewExterior_DressBox_OpenOrnamentsBack()
	if OrnamentsScript == nil then
		return
	end
	NewExterior_DressBox_SavePosition()
	OrnamentsScript:AskOrnamentsInfo(0)
end

function NewExterior_DressBox_OpenOrnamentsHead()
	if OrnamentsScript == nil then
		return
	end
	NewExterior_DressBox_SavePosition()
	OrnamentsScript:AskOrnamentsInfo(1)
end


-- FIX5 ornament slots: right click on the slot = take the ornament off in the preview (same as the 64b-type windows)
function NewExterior_DressBox_ActionToOrnamentsBack()
	if OrnamentsScript == nil then
		return
	end
	local useID = OrnamentsScript:GetOrnamentsUseID(0)
	if useID > 0 then
		OrnamentsScript:TakeOffOrnaments(0)
	end
	Exterior:LuaFnSetCurrentExteriorSetInfo("ORNAMENTSBACK", 0, 0, 0, 0)
	NewExterior_DressBox_UpdateLeftBtn()
	NewExterior_DressBox_UpdateObj()
end

function NewExterior_DressBox_ActionToOrnamentsHead()
	if OrnamentsScript == nil then
		return
	end
	local useID = OrnamentsScript:GetOrnamentsUseID(1)
	if useID > 0 then
		OrnamentsScript:TakeOffOrnaments(1)
	end
	Exterior:LuaFnSetCurrentExteriorSetInfo("ORNAMENTSHEAD", 0, 0, 0, 0)
	NewExterior_DressBox_UpdateLeftBtn()
	NewExterior_DressBox_UpdateObj()
end

-- (VN, 27/10/2026) fashion catalogue: the two page tabs under the list ([Hoa Thuong Cac] = this window, [Do Giam Thoi Trang] = NewExterior_DressStyle)
function NewExterior_DressBox_OpenDressStyle()
	NewExterior_DressBox_SavePosition()
	-- without the 2.2.0 DLL or its Data\Wardrobe tables the tab says "being adjusted" instead of opening an empty window
	if DressStyleScript == nil or NewExterior_DressStyle_OpenWindow == nil or DressStyleScript:GetDressStyleMax() <= 0 then
		PushDebugMessage("#{SZTJ_230505_42}")
		NewExterior_DressBox_PageButtonUpdate()
		return
	end
	-- the catalogue's layout is loaded only when an event it registered reaches it (UI_CEGUI OnEvent -> LoadWindow): a direct call indexed a nil
	-- NewExterior_DressStyle_Frame and silently aborted (owner 27/10 "khong bam duoc"). UICommandIndex row 1028 routes UI_COMMAND 202610271 to window 516.
	PushEvent("UI_COMMAND", 202610271)
end

function NewExterior_DressBox_PageButtonUpdate()
	NewExterior_DressBox_GoTo_DressBox:SetCheck(1)
	NewExterior_DressBox_GoTo_DressStyle:SetCheck(0)
end

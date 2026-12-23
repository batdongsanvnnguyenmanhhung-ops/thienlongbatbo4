--!!!reloadscript =TargetShop_Dresser
local g_TargetShop_Dresser_Frame_UnifiedPosition
local g_clientNpcId = -1

--cameras m¾i b¡t ð¥u giá tr¸
local g_Camera_MaxHeight = 1.6
local g_Camera_MinHeight = 1.1
local g_Camera_StepHeight = 0.25
local g_Camera_MaxDist = 7
local g_Camera_MinDist = 2
local g_Camera_StepDist = 2.5
local g_Camera_CurHeight = 1.1
local g_Camera_CurDist = 7
local g_Camera_CurPitch = 0.1

local g_Distance = 1
local g_Distance_Max = 3

local g_CameraHeight = 1     --?????
local g_CameraDistance = 2   --?????
local g_CameraPitch = 3      --?????
local g_CameraPosition =
{
	--næ tính tß½ng quan v¸ trí
	[0] = {{fHeight = 1, fDistance = 5.6}, {fHeight = 1.35, fDistance = 4.5}, {fHeight = 1.6, fDistance = 2}},
	--nam tính tß½ng quan v¸ trí
	[1] = {{fHeight = 1, fDistance = 5.6}, {fHeight = 1.65, fDistance = 2.2}, {fHeight = 1.82, fDistance = 1.2}},
}


function TargetShop_Dresser_PreLoad()
	this:RegisterEvent("TARGET_DRESS")
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--????????
	this:RegisterEvent("CLOSE_TARGET_EQUIP");
end


function TargetShop_Dresser_OnLoad() 
	g_TargetShop_Dresser_Frame_UnifiedPosition = TargetShop_Dresser_Frame:GetProperty("UnifiedPosition")
end

function TargetShop_Dresser_OnEvent(event)
	if event == "TARGET_DRESS" then
		
		TargetShop_Dresser_FakeObject:SetFakeObject("")
		TargetShop_Dresser_CleanUp()		
		g_clientNpcId = tonumber(arg0)
		this:CareObject( g_clientNpcId, 1, "TargetShop_Dresser" )
		TargetShop_Dresser_Update()
		this:Show()
		TargetShop_Dresser_FakeObject:SetFakeObject("Exterior_Target")
	elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		TargetShop_Dresser_Frame_On_ResetPos()
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		this:Hide()		
	elseif "CLOSE_TARGET_EQUIP" == event then
		this:Hide()
end
end

function TargetShop_Dresser_Frame_On_ResetPos()
  TargetShop_Dresser_Frame:SetProperty("UnifiedPosition", g_TargetShop_Dresser_Frame_UnifiedPosition)
end

function TargetShop_Dresser_OnClose()
	this:Hide()
end

function TargetShop_Dresser_OnHiden()
	this:CareObject( g_clientNpcId, 0, "TargetShop_Dresser" )
	g_clientNpcId = -1
	
	TargetShop_Dresser_CleanUp()	
end

function TargetShop_Dresser_CleanUp()
	TargetShop_Dresser_FakeObject:SetFakeObject("")
end

function TargetShop_Dresser_Update()
	
	local strName = CachedTarget:GetData("NAME", 1)
	local Title = ScriptGlobal_Format( "#{DECOW_160126_123}", strName )
	TargetShop_Dresser_DragTitle:SetText(Title)

	Exterior:LuaFnUpdateOtherExteriorAvatar()
	
	g_Distance = 1
	TargetShop_Dresser_UpdateCamera()
	 
	local sex = CachedTarget:GetData("RACE")
	
	--trang phøc m¯t
	TargetShop_Dresser_DecorateCloth_Item:SetActionItem(-1)
	local ActionDress = EnumAction(16, "targetequip")
	if ActionDress:GetID() == 0 then
		TargetShop_Dresser_DecorateCloth_Item:Hide()
		TargetShop_Dresser_DecorateCloth_Null:Show()
	else
		TargetShop_Dresser_DecorateCloth_Item:Show()
		TargetShop_Dresser_DecorateCloth_Null:Hide()	
		TargetShop_Dresser_DecorateCloth_Item:SetActionItem(ActionDress:GetID())
	end	
	
	--t÷a kÜ
	local edType = 3	
	local nExteriorID = Exterior:LuaFnGetOtherExteriorInUse(edType)
	if nExteriorID ~= nil and nExteriorID > 0 then
		local strName = Exterior:LuaFnGetExteriorRideInfo(nExteriorID, "Name")
		local strIcon = Exterior:LuaFnGetExteriorRideInfo(nExteriorID, "Icon")
		local strImage = GetIconFullName(strIcon)
		
		TargetShop_Dresser_Ride_Item:SetProperty("Image", strImage)
		local strTemp = ScriptGlobal_Format("#{WGTJ_201222_83}", strName)
		TargetShop_Dresser_Ride_Item:SetToolTip(strTemp)
	else
		TargetShop_Dresser_Ride_Item:SetProperty("Image", "")
		TargetShop_Dresser_Ride_Item:SetToolTip("#{WGTJ_201222_52}")
	end
	
	--m£t hình
	edType = 0
	nExteriorID = Exterior:LuaFnGetOtherExteriorInUse(edType)
	if nExteriorID ~= nil and nExteriorID > 0 then
		local strName 	= Exterior:LuaFnGetExteriorFaceInfo(nExteriorID, "Name", sex)
		local strIcon 	= Exterior:LuaFnGetExteriorFaceInfo(nExteriorID, "Icon", sex)
		local strImage = GetIconFullName(strIcon)		
		
		TargetShop_Dresser_Face_Name:SetText(strName)
	end
	
	--ki¬u tóc
	edType = 1
	nExteriorID = Exterior:LuaFnGetOtherExteriorInUse(edType)
	if nExteriorID ~= nil and nExteriorID > 0 then
		local strName 	= Exterior:LuaFnGetExteriorHairInfo(nExteriorID, "Name", sex)
		local strIcon 	= Exterior:LuaFnGetExteriorHairInfo(nExteriorID, "Icon", sex)
		local strImage = GetIconFullName(strIcon)		
	
		TargetShop_Dresser_Hair_Name:SetText(strName)
	end
	
	--hình cái ð¥u
	edType = 2
	local strHeadTip = ""
	nExteriorID = Exterior:LuaFnGetOtherExteriorInUse(edType)
	if nExteriorID ~= nil and nExteriorID > 0 then
		local strName 	= Exterior:LuaFnGetExteriorPortraitInfo(nExteriorID, "Name", sex)
		local strIcon 	= Exterior:LuaFnGetExteriorPortraitInfo(nExteriorID, "Icon", sex)
		local strImage = GetIconFullName(strIcon)		
		
		TargetShop_Dresser_Head_Item:SetProperty("Image", strImage)		
	end
	
	--phát m¥u
	local _, uRed, uGreee, uBlue, _ = CachedTarget:GetData("HairInfo")
	local imgColor = string.format("%02X%02X%02X%02X", 255, uRed, uGreee, uBlue)
	TargetShop_Dresser_ColorHair_ItemMask:SetImageColor(imgColor)	

end

function TargetShop_Dresser_UpdateCamera()
	local sex = 0
	if sex ~= 0 and sex ~= 1 then 
		return
	end
	
	if g_Distance < 1 or g_Distance > 3 then
		return
	end
	
	local fHeight = g_CameraPosition[sex][g_Distance].fHeight
	local fDistance = g_CameraPosition[sex][g_Distance].fDistance
	FakeObj_SetCamera("Exterior_Target", g_CameraHeight, fHeight)
	FakeObj_SetCamera("Exterior_Target", g_CameraDistance, fDistance)
	FakeObj_SetCamera("Exterior_Target", g_CameraPitch, 0.2)
end

--ngß¶i ch½i ngßþc chi«u kim ð°ng h° chuy¬n
function TargetShop_Dresser_TurnLeft(Index)
	if Index == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		TargetShop_Dresser_FakeObject:RotateBegin(-0.3)
	else
		TargetShop_Dresser_FakeObject:RotateEnd()
	end
end

--ngß¶i ch½i hæu xoay tròn
function TargetShop_Dresser_TurnRight(Index)
	if Index == 1 and CEArg:GetValue("MouseButton") == "LeftButton" then
		TargetShop_Dresser_FakeObject:RotateBegin(0.3)
	else
		TargetShop_Dresser_FakeObject:RotateEnd()
	end
end

--ngß¶i ch½i phóng ðÕi
function TargetShop_Dresser_ZoomIn()
	if g_Distance == g_Distance_Max then
		return
	end	
	g_Distance = g_Distance + 1
	TargetShop_Dresser_UpdateCamera()	
end

--ngß¶i ch½i thu nhö lÕi
function TargetShop_Dresser_ZoomOut()
	if g_Distance == 1 then
		return
	end	
	g_Distance = g_Distance - 1
	TargetShop_Dresser_UpdateCamera()
end

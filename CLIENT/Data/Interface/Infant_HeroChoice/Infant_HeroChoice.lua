--Infant_HeroChoice.lua

local g_CameraHeight = 1;     --?????
local g_CameraDistance = 2;   --?????
local g_CameraPitch = 3;      --?????

local g_CurSelInfantIndex= 0
local g_MaxInfantCount = 1
local g_targetId = -1

local g_HeroTypeMin = 1
local g_HeroTypeMax = 4

local g_HeroChoice_Frame_UnifiedXPosition;
local g_HeroChoice_Frame_UnifiedYPosition;

local  g_HeroChoice_Table = {}
local g_Hero_Model_DataID = {
	[1] = 16544,
	[2] = 16545,
	[3] = 16546,
	[4] = 16547,
}

local g_HeroName = {
	[1] = "Ki«u Phong",
	[2] = "Ðoàn Dñ",
	[3] = "Hß Trúc",
	[4] = "Vß½ng Ngæ Yên",
}

function Infant_HeroChoice_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	this:RegisterEvent("TOGGLE_UPDATE_INFANT");
	this:RegisterEvent("INFANT_HERO_CHOICE_CONFIRM")

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
end

function Infant_HeroChoice_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_HeroChoice_Frame_UnifiedXPosition	= Infat_HeroChoice_Frame:GetProperty("UnifiedXPosition");
	g_HeroChoice_Frame_UnifiedYPosition	= Infat_HeroChoice_Frame:GetProperty("UnifiedYPosition");
end

function Infant_HeroChoice_OnEvent(event)
	
	if event == "UI_COMMAND" and tonumber(arg0) == 20131111 then
		local xx = Get_XParam_INT(0);
		g_targetId = DataPool : GetNPCIDByServerID(xx);
		if g_targetId == -1 then
			return
		end
		for i = 1, 3 do
		    g_HeroChoice_Table[i] = Get_XParam_INT(i)
		end
		Infant_HeroChoice_BeginCareObject()
		Infant_HeroChoice_UpdateInfo()
		this:Show()

	elseif event == "UI_COMMAND" and tonumber(arg0) == 20131205 then
		Infant_HeroChoice_OnHiden()
	-- elseif (event=="TOGGLE_UPDATE_INFANT") then
	-- 	Infant_HeroChoice_UpdateInfo();
	elseif( event == "ADJEST_UI_POS" ) then
		Infant_HeroChoice_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		Infant_HeroChoice_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		Infant_HeroChoice_OnHiden()
	end
end

function Infant_HeroChoice_UpdateInfo()
end

function Infant_HeroChoice_ChooseHero(index)
	--if index < g_HeroTypeMin and index > g_HeroTypeMax then
	--	return
	--end
	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
	--if CheckPhoneMibaoAndMinorPassword() ~= 1 then		
	--	return
	--end
	-- phán ðoán hay không Vi an toàn th¶i gian
	--if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
	--	PushDebugMessage("#{YXPY_20131118_30}")
	--	return
	--end
	--phán ðoán hay không có ðÑa con
	local InfantCount = g_HeroChoice_Table[1]
	if InfantCount <= 0 then
		PushDebugMessage("#{YXPY_20131118_34}")
		PushDebugMessage("#{YXPY_20131118_35}")
		return
	end
	--hay không ðÕt t¾i C¤p 91
	local level = g_HeroChoice_Table[2]
	if level < 91 then
		PushDebugMessage("#{YXPY_20131118_36}")
		return
	end
	--hay không ðã có anh hùng loÕi hình
	local heroType = g_HeroChoice_Table[3]
	if heroType == index then
		local str = string.format("#HCác hÕ ðÑa con trß¾c m£t ðã l¤y %s làm l¾n d¥n chí hß¾ng, không c¥n lÕi lña ch÷n.", g_HeroName[heroType])
		PushDebugMessage(str)
		return
	end
	if heroType ~= 0 then
		PushEvent( "UI_COMMAND",1000000335, index, 1 , heroType)	--???????
		return
	elseif heroType == 0 then
		PushEvent( "UI_COMMAND",1000000335, index, 0 , 0)	--??????
		return
	end
end
--=============================================
--mô hình xoay tròn
--=============================================
function Infant_HeroChoice_Hero1_TurnLeft(start)

end
function Infant_HeroChoice_Hero1_TurnRight(start)

end
function Infant_HeroChoice_Hero2_TurnLeft(start)

end
function Infant_HeroChoice_Hero2_TurnRight(start)

end
function Infant_HeroChoice_Hero3_TurnLeft(start)

end
function Infant_HeroChoice_Hero3_TurnRight(start)

end
function Infant_HeroChoice_Hero4_TurnLeft(start)

end
function Infant_HeroChoice_Hero4_TurnRight(start)

end
--================================================
-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Infant_HeroChoice_ResetPos()
	Infat_HeroChoice_Frame:SetProperty("UnifiedXPosition", g_HeroChoice_Frame_UnifiedXPosition);
	Infat_HeroChoice_Frame:SetProperty("UnifiedYPosition", g_HeroChoice_Frame_UnifiedYPosition);
end

function Infant_HeroChoice_OnHiden()
	Infant_HeroChoice_StopCareObject()
	this:Hide();
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function Infant_HeroChoice_BeginCareObject()
	this:CareObject(g_targetId, 1, "Infant_HeroChoice")
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function Infant_HeroChoice_StopCareObject()
	this:CareObject(g_targetId, 0, "Infant_HeroChoice")
end

--Infant_HeroChoice.lua

local g_CameraHeight = 1;     --ÉãÓ°»ú¸ß¶È
local g_CameraDistance = 2;   --ÉãÓ°»ú¾àÀë
local g_CameraPitch = 3;      --ÉãÓ°»ú½Ç¶È

local g_CurSelInfantIndex= 0
local g_MaxInfantCount = 1
local g_targetId = -1

local g_HeroTypeMin = 1
local g_HeroTypeMax = 4

local g_HeroChoice_Frame_UnifiedXPosition;
local g_HeroChoice_Frame_UnifiedYPosition;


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
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)

	this:RegisterEvent("TOGGLE_UPDATE_INFANT");
	this:RegisterEvent("INFANT_HERO_CHOICE_CONFIRM")

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
end

function Infant_HeroChoice_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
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
	-- ³õÊ¼»¯ËÄ¸öÓ¢ÐÛµÄÄ£ÐÍ
	Infant:InitHeroObj()
	
	Infat_HeroChoiceFrame_FakeObject1 : SetFakeObject( "" );
	Infant:SetHeroModel(1, g_Hero_Model_DataID[1])
	Infat_HeroChoiceFrame_FakeObject1 : SetFakeObject( "Hero_QiaoFeng" );
	FakeObj_SetCamera( "Hero_QiaoFeng", g_CameraHeight,0.6)
	FakeObj_SetCamera( "Hero_QiaoFeng", g_CameraDistance,4)
	FakeObj_RestoreCamera( "Hero_QiaoFeng" )
	
	Infat_HeroChoiceFrame_FakeObject2 : SetFakeObject( "" );
	Infant:SetHeroModel(2, g_Hero_Model_DataID[2])
	Infat_HeroChoiceFrame_FakeObject2 : SetFakeObject( "Hero_DuanYu" );
	FakeObj_SetCamera( "Hero_DuanYu", g_CameraHeight,0.6)
	FakeObj_SetCamera( "Hero_DuanYu", g_CameraDistance,4)
	FakeObj_RestoreCamera( "Hero_DuanYu" )

	Infat_HeroChoiceFrame_FakeObject3 : SetFakeObject( "" );
	Infant:SetHeroModel(3, g_Hero_Model_DataID[3])
	Infat_HeroChoiceFrame_FakeObject3 : SetFakeObject( "Hero_XuZhu" );
	FakeObj_SetCamera( "Hero_XuZhu", g_CameraHeight,0.6)
	FakeObj_SetCamera( "Hero_XuZhu", g_CameraDistance,4)
	FakeObj_RestoreCamera( "Hero_XuZhu" )

	Infat_HeroChoiceFrame_FakeObject4 : SetFakeObject( "" );
	Infant:SetHeroModel(4, g_Hero_Model_DataID[4])
	Infat_HeroChoiceFrame_FakeObject4 : SetFakeObject( "Hero_WangYuYan" );
	FakeObj_SetCamera( "Hero_WangYuYan", g_CameraHeight,0.6)
	FakeObj_SetCamera( "Hero_WangYuYan", g_CameraDistance,4)
	FakeObj_RestoreCamera( "Hero_WangYuYan" )
end

function Infant_HeroChoice_ChooseHero(index)
	if index < g_HeroTypeMin and index > g_HeroTypeMax then
		return
	end
	--ÅÐ¶Ïµç»°ÃÜ±£ºÍ¶þ¼¶ÃÜÂë±£»¤
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then		
		return
	end
	-- ÅÐ¶ÏÊÇ·ñÎª°²È«Ê±¼ä
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{YXPY_20131118_30}")
		return
	end
	--ÅÐ¶ÏÊÇ·ñÓÐ×ÓÅ®
	local InfantCount = Infant:GetInfantCount();
	if InfantCount <= 0 then
		PushDebugMessage("#{YXPY_20131118_34}")
		PushDebugMessage("#{YXPY_20131118_35}")
		return
	end
	--ÊÇ·ñ´ïµ½91¼¶
	local level = Infant:GetInfantLevel(g_CurSelInfantIndex)
	if level < 91 then
		PushDebugMessage("#{YXPY_20131118_36}")
		return
	end
	--ÊÇ·ñÒÑÓÐÓ¢ÐÛÀàÐÍ
	local heroType = Infant:GetHeroType(g_CurSelInfantIndex)
	if heroType == index then
		local str = ScriptGlobal_Format("#{YXPY_20131118_41}", g_HeroName[heroType])
		PushDebugMessage(str)
		return
	end
	if heroType ~= 0 then
		PushEvent( "INFANT_HERO_CHOICE_CONFIRM", index, 1 , g_targetId)	--ÒÑ¾­Ñ¡Ôñ¹ýµÈ¼¶
		return
	elseif heroType == 0 then
		PushEvent( "INFANT_HERO_CHOICE_CONFIRM", index, 0 , g_targetId)	--Î´Ñ¡Ôñ¹ýµÈ¼¶
		return
	end
	-- Clear_XSCRIPT();
	-- 	Set_XSCRIPT_Function_Name("ChoseInfantHeroType");
	-- 	Set_XSCRIPT_ScriptID(890630);
	-- 	Set_XSCRIPT_Parameter(0,index);
	-- 	Set_XSCRIPT_ParamCount(1);
	-- Send_XSCRIPT();

end
--=============================================
--Ä£ÐÍÐý×ª
--=============================================
function Infant_HeroChoice_Hero1_TurnLeft(start)
	--Ïò×óÐý×ª¿ªÊ¼
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Infat_HeroChoiceFrame_FakeObject1:RotateBegin(-0.3);
	--Ïò×óÐý×ª½áÊø
	else
		Infat_HeroChoiceFrame_FakeObject1:RotateEnd();
	end
end
function Infant_HeroChoice_Hero1_TurnRight(start)
	--ÏòÓÒÐý×ª¿ªÊ¼
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Infat_HeroChoiceFrame_FakeObject1:RotateBegin(0.3);
	--ÏòÓÒÐý×ª½áÊø
	else
		Infat_HeroChoiceFrame_FakeObject1:RotateEnd();
	end
end
function Infant_HeroChoice_Hero2_TurnLeft(start)
	--Ïò×óÐý×ª¿ªÊ¼
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Infat_HeroChoiceFrame_FakeObject2:RotateBegin(-0.3);
	--Ïò×óÐý×ª½áÊø
	else
		Infat_HeroChoiceFrame_FakeObject2:RotateEnd();
	end
end
function Infant_HeroChoice_Hero2_TurnRight(start)
	--ÏòÓÒÐý×ª¿ªÊ¼
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Infat_HeroChoiceFrame_FakeObject2:RotateBegin(0.3);
	--ÏòÓÒÐý×ª½áÊø
	else
		Infat_HeroChoiceFrame_FakeObject2:RotateEnd();
	end
end
function Infant_HeroChoice_Hero3_TurnLeft(start)
	--Ïò×óÐý×ª¿ªÊ¼
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Infat_HeroChoiceFrame_FakeObject3:RotateBegin(-0.3);
	--Ïò×óÐý×ª½áÊø
	else
		Infat_HeroChoiceFrame_FakeObject3:RotateEnd();
	end
end
function Infant_HeroChoice_Hero3_TurnRight(start)
	--ÏòÓÒÐý×ª¿ªÊ¼
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Infat_HeroChoiceFrame_FakeObject3:RotateBegin(0.3);
	--ÏòÓÒÐý×ª½áÊø
	else
		Infat_HeroChoiceFrame_FakeObject3:RotateEnd();
	end
end
function Infant_HeroChoice_Hero4_TurnLeft(start)
	--Ïò×óÐý×ª¿ªÊ¼
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Infat_HeroChoiceFrame_FakeObject4:RotateBegin(-0.3);
	--Ïò×óÐý×ª½áÊø
	else
		Infat_HeroChoiceFrame_FakeObject4:RotateEnd();
	end
end
function Infant_HeroChoice_Hero4_TurnRight(start)
	--ÏòÓÒÐý×ª¿ªÊ¼
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Infat_HeroChoiceFrame_FakeObject4:RotateBegin(0.3);
	--ÏòÓÒÐý×ª½áÊø
	else
		Infat_HeroChoiceFrame_FakeObject4:RotateEnd();
	end
end
--================================================
-- ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function Infant_HeroChoice_ResetPos()
	Infat_HeroChoice_Frame:SetProperty("UnifiedXPosition", g_HeroChoice_Frame_UnifiedXPosition);
	Infat_HeroChoice_Frame:SetProperty("UnifiedYPosition", g_HeroChoice_Frame_UnifiedYPosition);
end

function Infant_HeroChoice_OnHiden()
	Infant_HeroChoice_StopCareObject()
	Infant:ClearHeroObj()
	this:Hide();
end

--=========================================================
--¿ªÊ¼¹ØÐÄNPC£¬
--ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨Õâ¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
--Èç¹ûÓÐµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓÐµÄ¡°¹ØÐÄ¡±
--=========================================================
function Infant_HeroChoice_BeginCareObject()
	this:CareObject(g_targetId, 1, "Infant_HeroChoice")
end

--=========================================================
--Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function Infant_HeroChoice_StopCareObject()
	this:CareObject(g_targetId, 0, "Infant_HeroChoice")
end


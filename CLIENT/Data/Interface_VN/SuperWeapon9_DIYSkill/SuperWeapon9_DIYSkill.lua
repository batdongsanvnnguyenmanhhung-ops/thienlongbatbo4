----------------------------------------------
-- ¡¾2017Q3¡¿¾ÅÐÇÉñÆ÷ÉýÐÇÉè¼Æ
-- ÉñÆ÷DIY¼¼ÄÜÐ§¹ûÍæ·¨¹æÔò
-- ÐÂÉñÆ÷¼¼ÄÜÐ§¹ûÅäÖÃ½çÃæ
-- ****ËÑË÷¹Ø¼ü×Ö£º ÉñÆ÷DIY¼¼ÄÜ DIYSkill
-- !!!reloadscript =SuperWeapon9_DIYSkill
----------------------------------------------

-- ´°¿ÚÎ»ÖÃ
local g_SuperWeapon9_DIYSkill_UnifiedPosition

-- ÉñÆ÷
local g_SuperWeapon9_DIYSkill_WeaponText
local g_SuperWeapon9_DIYSkill_WeaponSlot
local g_SuperWeapon9_DIYSkill_WeaponIndex = -1
local g_SuperWeapon9_DIYSkill_WeaponMask

-- ¼¼ÄÜ
local g_SuperWeapon9_DIYSkill_SkillSlot
local g_SuperWeapon9_DIYSkill_SkillMask
local g_SuperWeapon9_DIYSkill_SkillText

-- ²å²Û
local g_SuperWeapon9_DIYSkill_SlotNum = 3
local g_SuperWeapon9_DIYSkill_SlotLevelLimit = 10
local g_SuperWeapon9_DIYSkill_SlotButton = {}
local g_SuperWeapon9_DIYSkill_SlotImage = {}
local g_SuperWeapon9_DIYSkill_SlotLevel = {}
--local g_SuperWeapon9_DIYSkill_SlotSkill = {}
local g_SuperWeapon9_DIYSkill_SlotLock = {}
local g_SuperWeapon9_DIYSkill_SlotLevelup = {}
local g_SuperWeapon9_DIYSkill_SlotSelect = {}
local g_SuperWeapon9_DIYSkill_ImpactItem = {}

-- Ð§¹ûÒ³Ãæ
local g_SuperWeapon9_DIYSkill_ImpactTitle
local g_SuperWeapon9_DIYSkill_ImpactButton
local g_SuperWeapon9_DIYSkill_ImpactName
local g_SuperWeapon9_DIYSkill_ImpactIntro
--local g_SuperWeapon9_DIYSkill_ImpactCost
local g_SuperWeapon9_DIYSkill_ImpactBK = {}

-- ¾ßÌåÐ§¹û
local g_SuperWeapon9_DIYSkill_ImpactNum = 4
local g_SuperWeapon9_DIYSkill_ImpactIcon = {}
local g_SuperWeapon9_DIYSkill_ImpactAnimate = {}
local g_SuperWeapon9_DIYSkill_ImpactMask={}
-- µ±Ç°Ð§¹ûÁÐ±íµÄ¾ßÌåÊýÖµ
local g_SuperWeapon9_DIYSkill_ImpactId = {0,0,0,0}

-- Ä¿Ç°Ö»¿ª·Å12¸ö
--local g_SuperWeapon9_DIYSkill_ImpactMF = {1835,1836,1837,1838,1839,1840,1841,1842,1843,1844,1845,1846,1847,1848,1849}
local g_SuperWeapon9_DIYSkill_ImpactMFBegin = 1835

-- Ð§¹ûÒ³ÃæÓÃ
local g_SuperWeapon9_DIYSkill_SlotIndex = 0 
local g_SuperWeapon9_DIYSkill_ImpactIndex = 0
local g_SuperWeapon9_DIYSkill_EmbedImpactId = 0

-- Ô¶Àënpc¹Ø±Õ
local MAX_OBJ_DISTANCE = 3.0
local g_ObjCared = -1
local g_TargetServerID = -1

-- ÏÔÊ¾Êý¾Ý
local g_SuperWeapon9_DIYSkill_Data = 
{
	[1] = { itemId = 38002040, bindId = 38002041, nameText = "#{JXSQ_170804_67}", lockText = "#{JXSQ_170804_70}", title = "#{JXSQ_170804_92}", costText = "#{JXSQ_170804_98}", itemText = "#{JXSQ_170804_102}", itemTextRed = "#{JXSQ_170829_265}", itemTip = "#{JXSQ_170829_219}", levelTip = "#{JXSQ_170829_207}", },
	[2] = { itemId = 38002042, bindId = 38002043, nameText = "#{JXSQ_170804_68}", lockText = "#{JXSQ_170804_71}", title = "#{JXSQ_170804_93}", costText = "#{JXSQ_170804_99}", itemText = "#{JXSQ_170804_103}", itemTextRed = "#{JXSQ_170829_266}", itemTip = "#{JXSQ_170829_220}", levelTip = "#{JXSQ_170829_247}", },
	[3] = { itemId = 38002044, bindId = 38002045, nameText = "#{JXSQ_170804_69}", lockText = "#{JXSQ_170804_72}", title = "#{JXSQ_170804_94}", costText = "#{JXSQ_170804_100}", itemText = "#{JXSQ_170804_104}", itemTextRed = "#{JXSQ_170829_267}", itemTip = "#{JXSQ_170829_221}", levelTip = "#{JXSQ_170829_248}", },
}

-- ÏâÇ¶°´Å¥cd
local g_SuperWeapon9_DIYSkill_Cooldown = 3*1000		--3s°´Å¥ÀäÈ´
local g_SuperWeapon9_DIYSkill_InCooldown = 0			--ÊÇ·ñÔÚÀäÈ´

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--PreLoad
--**********************************
function SuperWeapon9_DIYSkill_PreLoad()

	this:RegisterEvent("UI_COMMAND");
	--this:RegisterEvent("SUPERWEAPONDIYSKILL_OPENUI");--´ò¿ª½çÃæ
	--this:RegisterEvent("SUPERWEAPONDIYSKILL_PUTWEAPON");--·ÅÈë
	--this:RegisterEvent("SUPERWEAPON9_DRAGEND");--Å²³ö
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)--µÀ¾ß¸üÐÂ
  this:RegisterEvent("REFRESH_EQUIP");--×°±¸¸üÐÂ
	--this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("ADJEST_UI_POS",false);
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);	--	´°¿Ú´óÐ¡±ä»»
	this:RegisterEvent("9START_TUO_SKILL")     --¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ5
	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK");		--Éý¼¶
	this:RegisterEvent("TOGGLE_UPDATE_INFANT"); --×ÓÅ®ÓÐ±ä»¯ Ë¢ÐÂ°´Å¥×´Ì¬
	this:RegisterEvent("FINISH_MISSION");
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)
	this:RegisterEvent("UPDATE_TOY_TIP", false)
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--OnLoad
--**********************************
function SuperWeapon9_DIYSkill_OnLoad()

	-- Ö÷Ò³Ãæ
	-- [ÎïÆ·ÃèÊö]
	g_SuperWeapon9_DIYSkill_WeaponText = SuperWeapon9_DIYSkill_MainFrame_Text1
	-- [±³°üÎïÆ·]
	g_SuperWeapon9_DIYSkill_WeaponSlot = SuperWeapon9_DIYSkill_MainFrame_Item
	-- [ÎïÆ·À¸]
	g_SuperWeapon9_DIYSkill_WeaponMask = SuperWeapon9_DIYSkill_MainFrame_Item_Mask
	-- [¼¼ÄÜÀ¸]
	g_SuperWeapon9_DIYSkill_SkillSlot = SuperWeapon9_DIYSkill_MainFrame_Skill
	-- [¼¼ÄÜÀ¸ÃÉºì]
	g_SuperWeapon9_DIYSkill_SkillMask = SuperWeapon9_DIYSkill_MainFrame_Skill_Feng
	-- [¼¼ÄÜÃèÊö]
	g_SuperWeapon9_DIYSkill_SkillText = SuperWeapon9_DIYSkill_MainFrame_Skill_text
	-- [²å²ÛÍ¼±ê]
	g_SuperWeapon9_DIYSkill_SlotButton[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_Skill
	g_SuperWeapon9_DIYSkill_SlotButton[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_Skill
	g_SuperWeapon9_DIYSkill_SlotButton[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_Skill	
	-- [²å²ÛÎ´½âËøÍ¼Æ¬]
	g_SuperWeapon9_DIYSkill_SlotImage[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_SkillLocked
	g_SuperWeapon9_DIYSkill_SlotImage[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_SkillLocked
	g_SuperWeapon9_DIYSkill_SlotImage[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_SkillLocked	
	-- [²å²ÛµÈ¼¶]
	g_SuperWeapon9_DIYSkill_SlotLevel[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_Level
	g_SuperWeapon9_DIYSkill_SlotLevel[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_Level
	g_SuperWeapon9_DIYSkill_SlotLevel[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_Level	
	-- [²å²ÛÏâÇ¶¼¼ÄÜÃû³Æ]
	--g_SuperWeapon9_DIYSkill_SlotSkill[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_SkillName
	--g_SuperWeapon9_DIYSkill_SlotSkill[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_SkillName
	--g_SuperWeapon9_DIYSkill_SlotSkill[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_SkillName	
	-- [²å²ÛÎ´½âËøÎÄ×Ö]
	g_SuperWeapon9_DIYSkill_SlotLock[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_Locked
	g_SuperWeapon9_DIYSkill_SlotLock[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_Locked
	g_SuperWeapon9_DIYSkill_SlotLock[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_Locked
	-- [²å²ÛÉý¼¶°´Å¥]
	g_SuperWeapon9_DIYSkill_SlotLevelup[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_LevelUp
	g_SuperWeapon9_DIYSkill_SlotLevelup[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_LevelUp
	g_SuperWeapon9_DIYSkill_SlotLevelup[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_LevelUp
	-- [²å²ÛÑ¡ÖÐ¿ò]
	g_SuperWeapon9_DIYSkill_SlotSelect[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_Selected
	g_SuperWeapon9_DIYSkill_SlotSelect[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_Selected
	g_SuperWeapon9_DIYSkill_SlotSelect[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_Selected
	-- [µÀ¾ßÊýÁ¿]
	g_SuperWeapon9_DIYSkill_ImpactItem[1] = SuperWeapon9_DIYSkill_SkillFrame_HaveItem1
	g_SuperWeapon9_DIYSkill_ImpactItem[2] = SuperWeapon9_DIYSkill_SkillFrame_HaveItem2
	g_SuperWeapon9_DIYSkill_ImpactItem[3] = SuperWeapon9_DIYSkill_SkillFrame_HaveItem3
	
	-- Ð§¹ûÒ³Ãæ
	-- [±êÌâ]
	g_SuperWeapon9_DIYSkill_ImpactTitle = SuperWeapon9_DIYSkill_SkillFrame_title
	-- [È·ÈÏ°´Å¥]
	g_SuperWeapon9_DIYSkill_ImpactButton = SuperWeapon9_DIYSkill_SkillFrame_buy	
	-- [Ð§¹ûÃû³Æ]
	g_SuperWeapon9_DIYSkill_ImpactName = SuperWeapon9_DIYSkill_SkillFrame_Name
	-- [Ð§¹ûÃèÊö]
	g_SuperWeapon9_DIYSkill_ImpactIntro = SuperWeapon9_DIYSkill_SkillFrame_Intro
	-- [Ð§¹ûÏûºÄ]
	--g_SuperWeapon9_DIYSkill_ImpactCost = SuperWeapon9_DIYSkill_SkillFrame_Text
	
	-- [Ð§¹û±³¾°Í¼]
	g_SuperWeapon9_DIYSkill_ImpactBK = 
	{
		SuperWeapon9_DIYSkill_SkillFrame1_BK, SuperWeapon9_DIYSkill_SkillFrame2_BK, SuperWeapon9_DIYSkill_SkillFrame3_BK,
	}
	-- [Ð§¹ûÍ¼±ê]
	g_SuperWeapon9_DIYSkill_ImpactIcon =
	{
		{SuperWeapon9_DIYSkill_SkillFrame1_Skill1_icon,SuperWeapon9_DIYSkill_SkillFrame1_Skill2_icon,SuperWeapon9_DIYSkill_SkillFrame1_Skill3_icon,SuperWeapon9_DIYSkill_SkillFrame1_Skill4_icon},
		{SuperWeapon9_DIYSkill_SkillFrame2_Skill1_icon,SuperWeapon9_DIYSkill_SkillFrame2_Skill2_icon,SuperWeapon9_DIYSkill_SkillFrame2_Skill3_icon,SuperWeapon9_DIYSkill_SkillFrame2_Skill4_icon},
		{SuperWeapon9_DIYSkill_SkillFrame3_Skill1_icon,SuperWeapon9_DIYSkill_SkillFrame3_Skill2_icon,SuperWeapon9_DIYSkill_SkillFrame3_Skill3_icon,SuperWeapon9_DIYSkill_SkillFrame3_Skill4_icon},
	}	
	-- [Ð§¹ûÑ¡ÖÐ¿ò]
	g_SuperWeapon9_DIYSkill_ImpactAnimate =
	{
		{SuperWeapon9_DIYSkill_SkillFrame1_Skill1_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame1_Skill2_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame1_Skill3_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame1_Skill4_iconAnimate},
		{SuperWeapon9_DIYSkill_SkillFrame2_Skill1_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame2_Skill2_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame2_Skill3_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame2_Skill4_iconAnimate},
		{SuperWeapon9_DIYSkill_SkillFrame3_Skill1_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame3_Skill2_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame3_Skill3_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame3_Skill4_iconAnimate},
	}
	-- [Ð§¹ûÃÉºì]
	g_SuperWeapon9_DIYSkill_ImpactMask =
	{
		{SuperWeapon9_DIYSkill_SkillFrame1_Skill1_iconMask,SuperWeapon9_DIYSkill_SkillFrame1_Skill2_iconMask,SuperWeapon9_DIYSkill_SkillFrame1_Skill3_iconMask,SuperWeapon9_DIYSkill_SkillFrame1_Skill4_iconMask},
		{SuperWeapon9_DIYSkill_SkillFrame2_Skill1_iconMask,SuperWeapon9_DIYSkill_SkillFrame2_Skill2_iconMask,SuperWeapon9_DIYSkill_SkillFrame2_Skill3_iconMask,SuperWeapon9_DIYSkill_SkillFrame2_Skill4_iconMask},
		{SuperWeapon9_DIYSkill_SkillFrame3_Skill1_iconMask,SuperWeapon9_DIYSkill_SkillFrame3_Skill2_iconMask,SuperWeapon9_DIYSkill_SkillFrame3_Skill3_iconMask,SuperWeapon9_DIYSkill_SkillFrame3_Skill4_iconMask},
	}
	
	g_SuperWeapon9_DIYSkill_UnifiedPosition = SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition");
	
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--OnEvent
--**********************************
function SuperWeapon9_DIYSkill_OnEvent(event)

	local objCared = DataPool:GetCurDialogNpcId();
	
	if event == "UI_COMMAND" then

		-- ´ò¿ª½çÃæ
		if tonumber(arg0) == 89247101 then

			-- ¹Ø×¢npc
			--g_TargetServerID = Get_XParam_INT(0);
			--g_ObjCared = objCared
			--this:CareObject(objCared, 1, "SuperWeapon9_DIYSkill");
			
			SuperWeapon9_DIYSkill_OpenUI()
				
		-- ¸üÐÂ½çÃæ
		elseif tonumber(arg0) == 89247103 and this:IsVisible() then
		
			-- ¸üÐÂÀàÐÍ
			if Get_XParam_INT(0) == 1 or  Get_XParam_INT(0) == 2 then							
				-- ¸üÐÂ¼¼ÄÜÐ§¹ûÒ³Ãæ
				if g_SuperWeapon9_DIYSkill_SlotIndex > 0 then				
					SuperWeapon9_DIYSkill_SkillUpdate()					
				end
			end	
			if DataPool:IsSuperWeapon9() == 1 or DataPool:IsSuperWeaponTopo() == 1 then
				--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ5 µÚ3¡¢4¡¢5¸ötipsÏÔÊ¾
				if DataPool:Lua_IsHaveMission(1953) > 0 then
					local misIndex = DataPool:GetPlayerMissionIndexByID(1953)
					local Have_XiangQian = 0
					if DataPool:GetPlayerMission_Variable(misIndex, 1) == 1 then
						Have_XiangQian = 1
					end	
					local Have_TuoZhuai = 0
					if DataPool:GetPlayerMission_Variable(misIndex, 2) == 1 then
						Have_TuoZhuai = 1
					end			
					CloseFreshManGuide()
					--ÒÑ¼¤»î£¬Î´ÏâÇ¶				
					if Have_XiangQian == 0 then
						local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_SkillFrame_buy")			
						OpenFreshManGuide(1, 177, fX+60, fY+60, "SuperWeapon9_DIYSkill", "southeast")
						SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(false)
						SuperWeapon9_DIYSkill_MainFrame_Slot1_Animate:Play(false)
						SuperWeapon9_DIYSkill_SkillFrame_buy_Animate:Play(true)				
					--ÒÑ¼¤»î£¬ÒÑÏâÇ¶
					elseif Have_TuoZhuai == 0 then
						local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_MainFrame_Skill")			
						OpenFreshManGuide(1, 178, fX+48, fY, "SuperWeapon9_DIYSkill", "northeast")
						SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(false)
						SuperWeapon9_DIYSkill_MainFrame_Slot1_Animate:Play(false)
						SuperWeapon9_DIYSkill_SkillFrame_buy_Animate:Play(false)
						SuperWeapon9_DIYSkill_MainFrame_Skill_Animate:Play(true)
					end
					
				end
			end
		end
		
	-- ´ò¿ª½çÃæ
	--elseif event == "SUPERWEAPONDIYSKILL_OPENUI" then
	
		--SuperWeapon9_DIYSkill_OpenUI()
	
	-- ·ÅÈëÉñÆ÷£ºÓÒ¼ü»òÍÏ×§
	elseif event == "SUPERWEAPONDIYSKILL_PUTWEAPON" then
	
		if arg0 ~= nil then
			-- ¸üÐÂÉñÆ÷	
			SuperWeapon9_DIYSkill_MainUpdataWeapon(tonumber(arg0))
			
			-- Ä¬ÈÏÏÔÊ¾¼¼ÄÜÐ§¹ûA
			SuperWeapon9_DIYSkill_MainButtonSkill(1)
		end

	-- ÉñÆ÷ÍÏ³ö½çÃæ
	elseif event=="SUPERWEAPON9_DRAGEND" and this:IsVisible() then
	
		if arg0 ~= nil and tonumber(arg0)==21 then
			-- ½çÃæÖØÖÃ
			SuperWeapon9_DIYSkill_MouseRClick()
		end
		
	-- Ë¢ÐÂ×°±¸µÄÉñÆ÷
	elseif event == "REFRESH_EQUIP" then
	
		if this:IsVisible() then
		
			-- ·ÅÈë×°±¸¸üÐÂ
			SuperWeapon9_DIYSkill_MainUpdataWeapon()
			
			-- ¸üÐÂ¼¼ÄÜÐ§¹ûÒ³Ãæ
			if g_SuperWeapon9_DIYSkill_SlotIndex > 0 then
				SuperWeapon9_DIYSkill_SkillUpdate()
			else
				-- Ä¬ÈÏÏÔÊ¾¼¼ÄÜÐ§¹ûA
				SuperWeapon9_DIYSkill_MainButtonSkill(1)				
			end
			
		end
	
	-- µÀ¾ß¸üÐÂ
	elseif event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible() then
	
		-- ¸üÐÂÉñÆ÷
		--if arg0 ~= nil and tonumber(arg0) == g_SuperWeapon9_DIYSkill_WeaponIndex then
		--	if g_SuperWeapon9_DIYSkill_SlotIndex > 0 then
		--		-- ¸üÐÂÉñÆ÷²å²Û
		--		SuperWeapon9_DIYSkill_MainUpdateSlot(g_SuperWeapon9_DIYSkill_SlotIndex)
		--		-- ¸üÐÂ¼¼ÄÜÐ§¹ûÒ³Ãæ
		--		SuperWeapon9_DIYSkill_SkillUpdate()
		--	end
		--else	
			-- ¸üÐÂµÀ¾ßÊýÁ¿
			--if g_SuperWeapon9_DIYSkill_SlotIndex > 0 then			
				SuperWeapon9_DIYSkill_MainUpdateItem()
			--end
		--end
		
	--elseif event == "OBJECT_CARED_EVENT" then

		--if(g_ObjCared ~= objCared) then
		--	return
		--end

		--Èç¹ûºÍNPCµÄ¾àÀë´óÓÚÒ»¶¨¾àÀë»òÕß±»É¾³ý£¬×Ô¶¯¹Ø±Õ
		--if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
		--	this:Hide()
		--end

	elseif event == "ADJEST_UI_POS" then

		SuperWeapon9_DIYSkill_ResetWindowPos();
	
	elseif event == "VIEW_RESOLUTION_CHANGED" then
	
		SuperWeapon9_DIYSkill_ResetWindowPos()
	
	-- ¸üÐÂÒ³Ç©tips
	elseif ( event == "UPDATE_WILLGET_MISSION_TRACK" ) or (event=="TOGGLE_UPDATE_INFANT")  or (event == "FINISH_MISSION") then

		local nLevel =Player:GetLevel()
		SuperWeapon9_DIYSkill_Refresh_Page_Button(nLevel)
		
	--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ5 µÚ5¸öTips¹Ø±Õ
	elseif event == "9START_TUO_SKILL" then 
		if DataPool:Lua_IsHaveMission(1953) > 0 then
			local misIndex = DataPool:GetPlayerMissionIndexByID(1953)
			if DataPool:GetPlayerMission_Variable(misIndex, 3) == 0 then
				CloseFreshManGuide()
				PushDebugMessage("#{JXYD_200916_106}")
				Clear_XSCRIPT()
					Set_XSCRIPT_Function_Name( "SetMissionParam" )
					Set_XSCRIPT_ScriptID(888240) --±ðÍüÁË£ºAllowableScriptFunc.txtÖÐ¼ÓÉÏÕâ¸ö½Ó¿ÚºÍ½Å±¾ºÅ
					Set_XSCRIPT_ParamCount(0)
				Send_XSCRIPT()					
			end
		end
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "SetMF" )
			Set_XSCRIPT_ScriptID(888240) --±ðÍüÁË£ºAllowableScriptFunc.txtÖÐ¼ÓÉÏÕâ¸ö½Ó¿ÚºÍ½Å±¾ºÅ
			Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()		
	elseif(event == "MARTIAL_UPDATE" or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		SuperWeapon9_DIYSkill_RefreshWuYiTip()
	end

	if event == "UPDATE_TOY_TIP" then
		SuperWeapon9_DIYSkill_RefreshOtherInfoTip()
	end

end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--´ò¿ª½çÃæ
--**********************************
function SuperWeapon9_DIYSkill_OpenUI()

 	-- ÏÔÊ¾½çÃæ
	this:Show()
	
	-- ½çÃæÖØÖÃ
	SuperWeapon9_DIYSkill_MainReset()
	
	-- ¸üÐÂÉñÆ÷	
	SuperWeapon9_DIYSkill_MainUpdataWeapon()
	
	-- ÏÔÊ¾µÀ¾ßÊýÁ¿
	SuperWeapon9_DIYSkill_MainUpdateItem()
	
	-- Ä¬ÈÏÏÔÊ¾¼¼ÄÜÐ§¹ûA
	SuperWeapon9_DIYSkill_MainButtonSkill(1)
	
	-- Ò³Ç©Ñ¡ÖÐÉñÆ÷
	local nUIPos = Variable:GetVariable( "SelfUnionPos" );
	SuperWeapon9_DIYSkill_Frame:SetProperty( "UnifiedPosition", nUIPos );
	g_SuperWeapon9_DIYSkill_UnifiedPosition = SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition");
	SuperWeapon9_DIYSkill_ShenQi:SetCheck(1)

	-- ¸üÐÂÒ³Ç©tips	
	local nLevel =Player:GetLevel()
	SuperWeapon9_DIYSkill_Refresh_Page_Button(nLevel)
	 
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--ÖØÖÃÎ»ÖÃ
--**********************************
function SuperWeapon9_DIYSkill_ResetWindowPos()

	 SuperWeapon9_DIYSkill_Frame:SetProperty("UnifiedPosition", g_SuperWeapon9_DIYSkill_UnifiedPosition);
	 
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--Ö÷½çÃæÇå¿Õ
--**********************************
function SuperWeapon9_DIYSkill_MainReset()

	-- ÉñÆ÷Çå¿Õ
	SuperWeapon9_DIYSkill_MainResumeWeapon()
	
	-- ¼¼ÄÜÇå¿Õ
	SuperWeapon9_DIYSkill_MainResumeSkill()
	
	-- ²å²ÛÇå¿Õ
	g_SuperWeapon9_DIYSkill_SlotIndex = 0
	for nIndex=1, g_SuperWeapon9_DIYSkill_SlotNum do
		SuperWeapon9_DIYSkill_MainResumeSlot(nIndex)
		-- Ñ¡ÖÐÇå¿Õ
		g_SuperWeapon9_DIYSkill_SlotSelect[nIndex]:Hide()
	end
	
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--ÎäÆ÷Çå¿Õ
--**********************************
function SuperWeapon9_DIYSkill_MainResumeWeapon()

	--if g_SuperWeapon9_DIYSkill_WeaponIndex >= 0 then
	
		--LifeAbility : Lock_Packet_Item(g_SuperWeapon9_DIYSkill_WeaponIndex, 0)
		-- ÎïÆ·ÃèÊö
		g_SuperWeapon9_DIYSkill_WeaponText:SetText("#{JXSQ_170829_234}")
		-- µÀ¾ßÀ¸
		g_SuperWeapon9_DIYSkill_WeaponSlot:SetActionItem(-1)
		--g_SuperWeapon9_DIYSkill_WeaponSlot:SetProperty("NormalImage", "")
		--g_SuperWeapon9_DIYSkill_WeaponSlot:SetToolTip("#JXSQ_170829_222}")
		g_SuperWeapon9_DIYSkill_WeaponIndex = -1;
		-- ÃÉºì
		g_SuperWeapon9_DIYSkill_WeaponMask:Show()
		
	--end
	
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¼¼ÄÜÇå¿Õ
--**********************************
function SuperWeapon9_DIYSkill_MainResumeSkill()

	g_SuperWeapon9_DIYSkill_SkillSlot:SetActionItem(-1)
	g_SuperWeapon9_DIYSkill_SkillMask:Show()
	g_SuperWeapon9_DIYSkill_SkillText:SetText("#{JXSQ_170829_241}")
	
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--²å²ÛÇå¿Õ
--**********************************
function SuperWeapon9_DIYSkill_MainResumeSlot(nIndex)

	if nIndex == nil or nIndex <= 0 or nIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- µÈ¼¶ÐÅÏ¢Òþ²Ø
	g_SuperWeapon9_DIYSkill_SlotLevel[nIndex]:Hide()
	-- Ãû³ÆÐÅÏ¢Òþ²Ø
	--g_SuperWeapon9_DIYSkill_SlotSkill[nIndex]:Hide()
	-- ¼¼ÄÜÐ§¹û¿ò
	g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetProperty("NormalImage", "")
	g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetToolTip("")
	
	-- ²å²ÛÎ´½âËø
	g_SuperWeapon9_DIYSkill_SlotImage[nIndex]:Show()
	-- ÏÔÊ¾½âËøÐÅÏ¢
	g_SuperWeapon9_DIYSkill_SlotLock[nIndex]:Show()
	if g_SuperWeapon9_DIYSkill_WeaponIndex < 0 then
		g_SuperWeapon9_DIYSkill_SlotLock[nIndex]:SetText("#{JXSQ_170829_241}")
	elseif DataPool:IsSuperWeapon9() ~= 1 and DataPool:IsSuperWeaponTopo() ~= 1 then
		g_SuperWeapon9_DIYSkill_SlotLock[nIndex]:SetText("#{JXSQ_170829_240}")
	else
		g_SuperWeapon9_DIYSkill_SlotLock[nIndex]:SetText(g_SuperWeapon9_DIYSkill_Data[nIndex].lockText)
	end
	-- Éý¼¶°´Å¥½ûÓÃ
	g_SuperWeapon9_DIYSkill_SlotLevelup[nIndex]:Disable()
	
end
	
--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¹Ø±Õ
--**********************************
function SuperWeapon9_DIYSkill_MainButtonClose()

	-- Ö÷Ò³ÃæÇå¿Õ
	SuperWeapon9_DIYSkill_MainReset()
	-- Ð§¹ûÒ³ÃæÇå¿Õ
	SuperWeapon9_DIYSkill_SkillReset()
	
	-- È¡Ïû¹Ø×¢
	--this:CareObject(g_ObjCared, 0, "SuperWeapon9_DIYSkill");
	--g_ObjCared = -1;
	--g_TargetServerID = -1;
	
	CloseFreshManGuide() --¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ5
	
	-- Òþ²Ø½çÃæ
	--this:Hide()
	
end
	
--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--Î´·ÅÈëÉñÆ÷Ä¬ÈÏ×´Ì¬
--**********************************
function SuperWeapon9_DIYSkill_MouseRClick()

	-- Ö÷Ò³ÃæÇå¿Õ
	SuperWeapon9_DIYSkill_MainReset()

	-- Ä¬ÈÏÏÔÊ¾¼¼ÄÜÐ§¹ûA
	SuperWeapon9_DIYSkill_MainButtonSkill(1)
	
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¸üÐÂÉñÆ÷²å²Û
--**********************************
function SuperWeapon9_DIYSkill_MainUpdataWeapon(itemIdx)
	
	--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ5 ÏÈ°Ñ¸ßÁÁ¶¼¹Øµô
	SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(false)
	SuperWeapon9_DIYSkill_MainFrame_Slot1_Animate:Play(false)
	SuperWeapon9_DIYSkill_SkillFrame_Skill1_Animate:Play(false)
	SuperWeapon9_DIYSkill_SkillFrame_buy_Animate:Play(false)
	SuperWeapon9_DIYSkill_MainFrame_Skill_Animate:Play(false)
	
	--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ7
	SuperWeapon9_DIYSkill_MainFrame_Slot1_LevelUp_Animate:Play(false) --test
	
	--local theAction = EnumAction(itemIdx, "packageitem");
	local theAction	= EnumAction(0, "equip");
	if theAction:GetID() ~= 0 then
	
		-- µ±Ç°×°±¸ÊÇ·ñ102¼¶°ËÐÇÍ»ÆÆÉñÆ÷»òÕß¾ÅÐÇÉñÆ÷
		if DataPool:IsSuperWeapon9() ~= 1 and DataPool:IsSuperWeaponTopo() ~= 1 then
			-- ½çÃæÖØÖÃ
			--SuperWeapon9_DIYSkill_MouseRClick()
			-- ÐÑÄ¿ÌáÊ¾
			--PushDebugMessage("#{JXSQ_170804_83}")	--102¼¶°ËÐÇÉñÆ÷ºÍ¾ÅÐÇÉñÆ÷¿É½øÐÐ¼¼ÄÜÅäÖÃ
			--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ5 µÚ1¸ötipsÏÔÊ¾£ºÃ»ÓÐ×°±¸£¬¾Íµ¯Õâ¸ö
			if DataPool:Lua_IsHaveMission(1953) > 0 then	
				CloseFreshManGuide()
				local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_MainFrame_Item")			
				OpenFreshManGuide(1, 174, fX+48, fY, "SuperWeapon9_DIYSkill", "northeast")
				SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(true)
			end
			
			--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ7 µÚ1¸ötipsÏÔÊ¾£ºÃ»ÓÐ×°±¸£¬¾Íµ¯Õâ¸ö
			if DataPool:Lua_IsHaveMission(1954) > 0 then
				local misIndex = DataPool:GetPlayerMissionIndexByID(1954)
				local Finish = DataPool:GetPlayerMission_Variable(misIndex, 0)
				if Finish ~= 1 then
					CloseFreshManGuide()
					local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_MainFrame_Item")			
					OpenFreshManGuide(1, 174, fX+48, fY, "SuperWeapon9_DIYSkill", "northeast")
					SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(true)
				end
			end			
			
			--return
		end
		
		if g_SuperWeapon9_DIYSkill_WeaponIndex >= 0 then
			--LifeAbility : Lock_Packet_Item(g_SuperWeapon9_DIYSkill_WeaponIndex,0);
		end

		--local nEquipIndex = theAction:GetDefineID()
		--local icon =  tostring(LifeAbility : Get_Item_Icon_NameByDataIndex(nEquipIndex))
		--g_SuperWeapon9_DIYSkill_WeaponSlot:SetProperty("NormalImage", icon)
		--g_SuperWeapon9_DIYSkill_WeaponSlot:SetToolTip("#{JXSQ_170829_218}")
		g_SuperWeapon9_DIYSkill_WeaponSlot:SetActionItem(theAction:GetID());
		--LifeAbility : Lock_Packet_Item(itemIdx,1);
		--g_SuperWeapon9_DIYSkill_WeaponIndex = itemIdx
		g_SuperWeapon9_DIYSkill_WeaponIndex = 0
		-- ¾ÅÐÇ
		if DataPool:IsSuperWeapon9() == 1 then
			-- ÎïÆ·ÃèÊö
			local EquipName = PlayerPackage:GetEquipBagItemName(0)
			g_SuperWeapon9_DIYSkill_WeaponText:SetText(ScriptGlobal_Format("#{JXSQ_170829_237}", EquipName))
			-- ÃÉºì
			g_SuperWeapon9_DIYSkill_WeaponMask:Hide()
		-- °ËÐÇÍ»ÆÆ
		elseif DataPool:IsSuperWeaponTopo() == 1 then
			-- ÎïÆ·ÃèÊö
			local EquipName = PlayerPackage:GetEquipBagItemName(0)
			local nByQual = tonumber(PlayerPackage:GetEquipSuperWeaponQual(0))
			if nByQual>100 then
				local nFit = math.mod(nByQual,100)
				if nFit>=1 and nFit<=20 then
					g_SuperWeapon9_DIYSkill_WeaponText:SetText(ScriptGlobal_Format("#{JXSQ_170829_236}", EquipName, nFit))
				end
			end
			-- ÃÉºì
			g_SuperWeapon9_DIYSkill_WeaponMask:Hide()
		-- ·ÇÉñÆ÷
		else
			-- ÎïÆ·ÃèÊö
			g_SuperWeapon9_DIYSkill_WeaponText:SetText("#{JXSQ_170829_235}")
			-- ÃÉºì
			g_SuperWeapon9_DIYSkill_WeaponMask:Show()
		end
		
		-- ¸üÐÂ¼¼ÄÜ
		SuperWeapon9_DIYSkill_MainUpdateSkill()
		--SuperWeapon9_DIYSkill_MainUpdateSkill(theAction:GetItemID())
		
		-- ¸üÐÂ²å²Û
		SuperWeapon9_DIYSkill_MainUpdateSlots()
		
		if DataPool:IsSuperWeapon9() == 1 or DataPool:IsSuperWeaponTopo() == 1 then
			--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ5 µÚ3¡¢4¡¢5¸ötipsÏÔÊ¾
			if DataPool:Lua_IsHaveMission(1953) > 0 then
				local misIndex = DataPool:GetPlayerMissionIndexByID(1953)
				local Have_XiangQian = 0
				if DataPool:GetPlayerMission_Variable(misIndex, 1) == 1 then
					Have_XiangQian = 1
				end	
				local Have_TuoZhuai = 0
				if DataPool:GetPlayerMission_Variable(misIndex, 2) == 1 then
					Have_TuoZhuai = 1
				end			
				CloseFreshManGuide()
				--ÒÑ¼¤»î£¬Î´ÏâÇ¶				
				if Have_XiangQian == 0 then
					local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_SkillFrame_buy")			
					OpenFreshManGuide(1, 177, fX+60, fY+60, "SuperWeapon9_DIYSkill", "southeast")
					SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(false)
					SuperWeapon9_DIYSkill_MainFrame_Slot1_Animate:Play(false)
					SuperWeapon9_DIYSkill_SkillFrame_buy_Animate:Play(true)				
				--ÒÑ¼¤»î£¬ÒÑÏâÇ¶
				elseif Have_TuoZhuai == 0 then
					local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_MainFrame_Skill")			
					OpenFreshManGuide(1, 178, fX+48, fY, "SuperWeapon9_DIYSkill", "northeast")
					SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(false)
					SuperWeapon9_DIYSkill_MainFrame_Slot1_Animate:Play(false)
					SuperWeapon9_DIYSkill_SkillFrame_buy_Animate:Play(false)
					SuperWeapon9_DIYSkill_MainFrame_Skill_Animate:Play(true)
				end
			end
			

			--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ7 Tips2ÏÔÊ¾
			if DataPool:Lua_IsHaveMission(1954) > 0 then
				local misIndex = DataPool:GetPlayerMissionIndexByID(1954)
				local Finish = DataPool:GetPlayerMission_Variable(misIndex, 0)
				if Finish ~= 1 then
					CloseFreshManGuide()
					local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_MainFrame_Slot1_LevelUp")			
					OpenFreshManGuide(1, 179, fX+20, fY, "SuperWeapon9_DIYSkill", "northeast")
					SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(false)
					SuperWeapon9_DIYSkill_MainFrame_Slot1_LevelUp_Animate:Play(true) --test
				end
			end		
		end
	else
		
		-- ½çÃæÖØÖÃ
		SuperWeapon9_DIYSkill_MouseRClick()
		-- ÐÑÄ¿ÌáÊ¾
		--PushDebugMessage("#{JXSQ_170804_83}")	--102¼¶°ËÐÇÉñÆ÷ºÍ¾ÅÐÇÉñÆ÷¿É½øÐÐ¼¼ÄÜÅäÖÃ

		--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ5 µÚ1¸ötipsÏÔÊ¾£ºÃ»ÓÐ×°±¸£¬¾Íµ¯Õâ¸ö
		if DataPool:Lua_IsHaveMission(1953) > 0 then
			local misIndex = DataPool:GetPlayerMissionIndexByID(1953)
			local Finish = DataPool:GetPlayerMission_Variable(misIndex, 0)
			if Finish ~= 1 then
				CloseFreshManGuide()
				local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_MainFrame_Item")			
				OpenFreshManGuide(1, 174, fX+48, fY, "SuperWeapon9_DIYSkill", "northeast")
				SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(true)
			end
		end	
		--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ7 µÚ1¸ötipsÏÔÊ¾£ºÃ»ÓÐ×°±¸£¬¾Íµ¯Õâ¸ö
		if DataPool:Lua_IsHaveMission(1954) > 0 then	
			local misIndex = DataPool:GetPlayerMissionIndexByID(1954)
			local Finish = DataPool:GetPlayerMission_Variable(misIndex, 0)
			if Finish ~= 1 then
				CloseFreshManGuide()
				local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_MainFrame_Item")			
				OpenFreshManGuide(1, 174, fX+48, fY, "SuperWeapon9_DIYSkill", "northeast")
				SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(true)
			end
		end			
	end	
	
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¸üÐÂÖ÷¶¯¼¼ÄÜ²å²Û
--**********************************
function SuperWeapon9_DIYSkill_MainUpdateSkill(itemID)

	-- ¼¼ÄÜÇå¿Õ
	SuperWeapon9_DIYSkill_MainResumeSkill()
	
	-- Î´×°ÈëÉñÆ÷
	if g_SuperWeapon9_DIYSkill_WeaponIndex < 0 then
		return
	end	
	--if itemID == nil or itemID < 0 then
	--	return
	--end

	-- Èç¹ûÓÐÎäÆ÷ÔòÏÔÊ¾Ä¬ÈÏ¼¼ÄÜËµÃ÷
	g_SuperWeapon9_DIYSkill_SkillText:SetText("#{JXSQ_170829_240}")
	
	--Î´¼¤»îÖ÷¶¯¼¼ÄÜ
	local nSkillId = DataPool:GetSuperWeaponDIYSkillId()
	if nSkillId == nil or nSkillId <= 0 then
		return
	end
	
	-- ÉèÖÃÖ÷¶¯¼¼ÄÜ¿ò
	local nSumSkill = GetActionNum("skill");
	for i=1, nSumSkill do
		theAction = EnumAction(i-1, "skill");
		if theAction:GetDefineID() == nSkillId then
			g_SuperWeapon9_DIYSkill_SkillSlot:SetActionItem(theAction:GetID());
			g_SuperWeapon9_DIYSkill_SkillMask:Hide()
			-- ¼¼ÄÜËµÃ÷
			g_SuperWeapon9_DIYSkill_SkillText:SetText("#{JXSQ_170829_239}")

--			-- ¸ù¾Ý²å²Û1ÊÇ·ñ½âËø¾ö¶¨¿Í»§¶ËÊÇ·ñ¿ÉÒÔÍÏ×§¼¼ÄÜ--ÌØÐ´
--			local slotLevel = DataPool:GetSuperWeaponDIYSkillSlotLevel(1)
--			if slotLevel ~= nil and slotLevel > 0 then
--				-- ¼¤»î¿ÉÒÔÍÏ×§
--				g_SuperWeapon9_DIYSkill_SkillSlot:SetProperty("DraggingEnabled","True")
--				g_SuperWeapon9_DIYSkill_SkillMask:Hide()
--			else
--				-- Ä¬ÈÏÃÉºì ²»ÔÊÐíÍÏ×§
--				g_SuperWeapon9_DIYSkill_SkillSlot:SetProperty("DraggingEnabled","False")
--				g_SuperWeapon9_DIYSkill_SkillMask:Show()
--			end
		end
	end
	
	-- »ñµÃÉñÆ÷¼¼ÄÜ
	--local theActionSkill = EnumAction(itemID , "superweapondiyskill");
	--if theActionSkill:GetID() ~= 0 and nSkillId == theActionSkill:GetDefineID() then
	--	g_SuperWeapon9_DIYSkill_SkillSlot:SetActionItem(theActionSkill:GetID());
	--	-- ¸ù¾Ý²å²Û1ÊÇ·ñ½âËø¾ö¶¨¿Í»§¶ËÊÇ·ñ¿ÉÒÔÊ¹ÓÃ¼¼ÄÜ--ÌØÐ´
	--	local slotLevel = DataPool:GetSuperWeaponDIYSkillSlotLevel(1)
	--	if slotLevel ~= nil and slotLevel > 0 then
	--		-- ¼¼ÄÜ¿ÉÓÃ
	--		g_SuperWeapon9_DIYSkill_SkillMask:Hide()
	--	else
	--		-- ¼¼ÄÜ²»¿ÉÓÃ
	--		g_SuperWeapon9_DIYSkill_SkillMask:Show()
	--	end
	--end

end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¸üÐÂÖ÷¶¯¼¼ÄÜ²å²Û
--**********************************
function SuperWeapon9_DIYSkill_MainUpdateSlots()
	-- ²å²ÛÇå¿Õ
	--g_SuperWeapon9_DIYSkill_SlotIndex = 0
	for nIndex=1, g_SuperWeapon9_DIYSkill_SlotNum do		
		SuperWeapon9_DIYSkill_MainResumeSlot(nIndex)
	end
		
	-- Î´×°ÈëÉñÆ÷
	if g_SuperWeapon9_DIYSkill_WeaponIndex < 0 then
		return
	end
	
	-- ¸üÐÂ²å²Û
	for nIndex=1, g_SuperWeapon9_DIYSkill_SlotNum do			
		SuperWeapon9_DIYSkill_MainUpdateSlot(nIndex)
	end
	
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¸üÐÂÖ÷¶¯¼¼ÄÜ²å²Û
--**********************************
function SuperWeapon9_DIYSkill_MainUpdateSlot(nIndex)

	-- Î´·ÅÈëÉñÆ÷
	if g_SuperWeapon9_DIYSkill_WeaponIndex < 0 then
		return
	end
	
	-- ²ÎÊý²»¶Ô
	if nIndex == nil or nIndex <= 0 or nIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- »ñµÃµ±Ç°²å²ÛµÄµÈ¼¶
	local slotLevel = DataPool:GetSuperWeaponDIYSkillSlotLevel(nIndex)
	if slotLevel == nil or slotLevel < 0 then
		return
	end
	
	-- Î´½âËø
	if slotLevel == 0 then
		return
	end
	
	-- ÏÂÃæÊÇÒÑ½âËøµÄÏÔÊ¾~~~
	
	-- Éý¼¶°´Å¥ÆôÓÃ
	g_SuperWeapon9_DIYSkill_SlotLevelup[nIndex]:Enable()
	if slotLevel >= g_SuperWeapon9_DIYSkill_SlotLevelLimit then--ÒÑÂú¼¶
		g_SuperWeapon9_DIYSkill_SlotLevelup[nIndex]:SetToolTip("#{JXSQ_170829_208}")
	else
		local nCostNum, nCostMoney = DataPool:GetSuperWeaponDIYSkillLevelupData(slotLevel, nIndex)
		if nCostNum ~= nil and nCostNum > 0 then
			local nItemId = g_SuperWeapon9_DIYSkill_Data[nIndex].itemId
			local itemName = PlayerPackage:GetItemName(nItemId)
			g_SuperWeapon9_DIYSkill_SlotLevelup[nIndex]:SetToolTip(ScriptGlobal_Format(g_SuperWeapon9_DIYSkill_Data[nIndex].levelTip, nCostNum))
		else
			g_SuperWeapon9_DIYSkill_SlotLevelup[nIndex]:SetToolTip("")
		end
	end

	-- ²å²Û½âËø
	g_SuperWeapon9_DIYSkill_SlotImage[nIndex]:Hide()
	
	-- Òþ²Ø½âËøÐÅÏ¢
	g_SuperWeapon9_DIYSkill_SlotLock[nIndex]:Hide()	
	
	-- µÈ¼¶ÐÅÏ¢ÏÔÊ¾
	g_SuperWeapon9_DIYSkill_SlotLevel[nIndex]:Show()
	g_SuperWeapon9_DIYSkill_SlotLevel[nIndex]:SetText(ScriptGlobal_Format("#{JXSQ_170804_73}", slotLevel))
	
	-- Ãû³ÆÐÅÏ¢ÏÔÊ¾
	--g_SuperWeapon9_DIYSkill_SlotSkill[nIndex]:SetText("")
	
	-- ¼¼ÄÜÐ§¹ûÏÔÊ¾
	g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetProperty("NormalImage", "")
	local tip = ScriptGlobal_Format("#{JXSQ_170804_74}", g_SuperWeapon9_DIYSkill_Data[nIndex].nameText)
	g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetToolTip(tip)
	
	-- »ñµÃµ±Ç°²å²Û¼¼ÄÜ
	local impactIndex = DataPool:GetSuperWeaponDIYSkillImpactIndex(nIndex)
	if impactIndex == nil or impactIndex <= 0 then
		return
	end	
	local slotType, nCostNum, nSkillId = DataPool:GetSuperWeaponDIYSkillActiveData(impactIndex)
	if nCostNum == nil or nCostNum < 0 or nSkillId == nil or nSkillId <= 0 then
		return
	end	
	
	-- Ãû³ÆÐÅÏ¢ÏÔÊ¾
	--g_SuperWeapon9_DIYSkill_SlotSkill[nIndex]:Show()
	--local bRet,skillName = DataPool:GetSkillName(nSkillId)
	--if bRet == 1 then
		-- ÅÐ¶Ï¼¼ÄÜÐ§¹û¼¤»î×´Ì¬
		--local bActive = 1--Pneuma:GetMF(g_SuperWeapon9_DIYSkill_ImpactMFBegin+impactIndex-1)
		--if bActive == nil or bActive ~= 1 then
		--	g_SuperWeapon9_DIYSkill_SlotSkill[nIndex]:SetText(""..skillName.."#{JXSQ_170828_199}")
		--else
			--g_SuperWeapon9_DIYSkill_SlotSkill[nIndex]:SetText(skillName)
		--end
	--end
	
	-- ¼¼ÄÜÐ§¹û¿ò
	local bRet1,skillName = DataPool:GetSkillName(nSkillId)
	local bRet,iconName = DataPool:GetSkillIconName(nSkillId)
	if bRet == 1 and bRet1 == 1 then
		local curIcon = GetIconFullName(iconName)
		g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetProperty("NormalImage", curIcon)
		local bRetDesc,strDesc = DataPool:GetSuperWeaponDIYSkillDesc(nSkillId, slotLevel)
		if bRetDesc == 1 then		
			g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetToolTip(skillName.."#r"..strDesc)
		end
	end
	
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¸üÐÂµÀ¾ßÊýÁ¿
--**********************************
function SuperWeapon9_DIYSkill_MainUpdateItem()
		
	for nIndex=1,g_SuperWeapon9_DIYSkill_SlotNum do
		
		-- ÓµÓÐµÀ¾ß
		local itemId = g_SuperWeapon9_DIYSkill_Data[nIndex].itemId
		local bindId = g_SuperWeapon9_DIYSkill_Data[nIndex].bindId
		local itemNum = PlayerPackage:CountAvailableItemByIDTable(itemId)
		local bindNum = PlayerPackage:CountAvailableItemByIDTable(bindId)
		local strNum = ScriptGlobal_Format(g_SuperWeapon9_DIYSkill_Data[nIndex].itemText, itemNum+bindNum)
		g_SuperWeapon9_DIYSkill_ImpactItem[nIndex]:SetText(strNum)
		g_SuperWeapon9_DIYSkill_ImpactItem[nIndex]:SetToolTip(g_SuperWeapon9_DIYSkill_Data[nIndex].itemTip)
		
		-- µÀ¾ßÊýÁ¿²»×ãÊ±ÏÔÊ¾ºìÉ«
		local slotLevel = DataPool:GetSuperWeaponDIYSkillSlotLevel(nIndex)
		if slotLevel == nil or slotLevel <= 0 then
			local strNumRed = ScriptGlobal_Format(g_SuperWeapon9_DIYSkill_Data[nIndex].itemTextRed, itemNum+bindNum)
			g_SuperWeapon9_DIYSkill_ImpactItem[nIndex]:SetText(strNumRed)
		elseif slotLevel > 0 and slotLevel < g_SuperWeapon9_DIYSkill_SlotLevelLimit then
			local nCostNum, nCostMoney = DataPool:GetSuperWeaponDIYSkillLevelupData(slotLevel, nIndex)
			if nCostNum ~= nil and nCostNum > 0 and nCostNum > itemNum+bindNum then
				local strNumRed = ScriptGlobal_Format(g_SuperWeapon9_DIYSkill_Data[nIndex].itemTextRed, itemNum+bindNum)
				g_SuperWeapon9_DIYSkill_ImpactItem[nIndex]:SetText(strNumRed)
			end
		end		

	end
	
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--²å²ÛÉý¼¶
--**********************************
function SuperWeapon9_DIYSkill_MainButtonLevelUp(nIndex)

	if nIndex == nil or nIndex <= 0 or nIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- Î´·ÅÈëÉñÆ÷
	if g_SuperWeapon9_DIYSkill_WeaponIndex < 0 then
		PushDebugMessage("#{JXSQ_170804_86}")
		return
	end	
	
	-- ´ò¿ªÉý¼¶½çÃæÍ¬Ê±Ë¢ÐÂÓÒ²à¼¼ÄÜÐ§¹ûÁÐ±í
	if g_SuperWeapon9_DIYSkill_SlotIndex ~= nIndex then
		SuperWeapon9_DIYSkill_MainButtonSkill( nIndex )
	end
	
	-- ²å²ÛÉý¼¶
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_LevelupSlot")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_Parameter(0, g_TargetServerID)
		Set_XSCRIPT_Parameter(1, g_SuperWeapon9_DIYSkill_WeaponIndex)
		Set_XSCRIPT_Parameter(2, nIndex)
		Set_XSCRIPT_Parameter(3, 0)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
	
	--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ7 Tips2ÏÔÊ¾
	if DataPool:Lua_IsHaveMission(1954) > 0 then
		CloseFreshManGuide()		
	end		
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--²å²ÛÑ¡ÖÐ
--**********************************
function SuperWeapon9_DIYSkill_MainButtonSkill(nIndex)

	--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ5 ÏÈ°Ñ¸ßÁÁ¶¼¹Øµô
	-- SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(false)
	-- SuperWeapon9_DIYSkill_MainFrame_Slot1_Animate:Play(false)
	-- SuperWeapon9_DIYSkill_SkillFrame_Skill1_Animate:Play(false)
	-- SuperWeapon9_DIYSkill_SkillFrame_buy_Animate:Play(false)
	-- SuperWeapon9_DIYSkill_MainFrame_Skill_Animate:Play(false)
	
	if nIndex == nil or nIndex <= 0 or nIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- ÖØ¸´µã»÷Í¬Ò»¸ö²å²ÛÔò²»ÔÙË¢ÐÂ£¬Èç¹ûÏëÖØË¢¿ÉÒÔ°Ñg_SuperWeapon9_DIYSkill_SlotIndexÖØÖÃ
	if g_SuperWeapon9_DIYSkill_SlotIndex == nIndex then
		return			 
	end
	
	-- É¾³ýÉÏ´ÎÑ¡ÖÐ×´Ì¬
	if g_SuperWeapon9_DIYSkill_SlotIndex > 0 and g_SuperWeapon9_DIYSkill_SlotIndex <= g_SuperWeapon9_DIYSkill_SlotNum then
		g_SuperWeapon9_DIYSkill_SlotSelect[g_SuperWeapon9_DIYSkill_SlotIndex]:Hide()
	end
	
	-- ¼ÇÂ¼µ±Ç°Ñ¡ÖÐµÄ²å²Û
	g_SuperWeapon9_DIYSkill_SlotIndex = nIndex
	g_SuperWeapon9_DIYSkill_SlotSelect[g_SuperWeapon9_DIYSkill_SlotIndex]:Show()
	
	-- Ë¢ÐÂ½çÃæÄÚÈÝ
	g_SuperWeapon9_DIYSkill_ImpactIndex = 0--ÇÐ»»¼¼ÄÜÐ§¹ûÒ³Ê±ÒªÇå³ýÑ¡ÖÐÏî
	SuperWeapon9_DIYSkill_SkillUpdate()
	
	--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ5 µÚ1¡¢2¡¢3¡¢4¡¢5¸ötipsÏÔÊ¾
	if DataPool:Lua_IsHaveMission(1953) > 0 then
		local misIndex = DataPool:GetPlayerMissionIndexByID(1953)
		local Finish = DataPool:GetPlayerMission_Variable(misIndex, 0)
		if Finish ~= 1 then
		
			if DataPool:IsSuperWeapon9() ~= 1 and DataPool:IsSuperWeaponTopo() ~= 1 then
				if DataPool:Lua_IsHaveMission(1953) > 0 then	
					CloseFreshManGuide()
					local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_MainFrame_Item")			
					OpenFreshManGuide(1, 174, fX+48, fY, "SuperWeapon9_DIYSkill", "northeast")
					SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(true)
				end	
			else
				if nIndex ~= 1 then
					CloseFreshManGuide()
					local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_MainFrame_Slot1_Skill")			
					OpenFreshManGuide(1, 175, fX+24, fY, "SuperWeapon9_DIYSkill", "northeast")
					SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(false)
					SuperWeapon9_DIYSkill_MainFrame_Slot1_Animate:Play(true)
					SuperWeapon9_DIYSkill_SkillFrame_buy_Animate:Play(false)
					PushDebugMessage("#{JXYD_200916_102}")
				else
					if DataPool:Lua_IsHaveMission(1953) > 0 then	
						local misIndex = DataPool:GetPlayerMissionIndexByID(1953)
						local Have_XiangQian = 0
						if DataPool:GetPlayerMission_Variable(misIndex, 1) == 1 then
							Have_XiangQian = 1
						end	
						local Have_TuoZhuai = 0
						if DataPool:GetPlayerMission_Variable(misIndex, 2) == 1 then
							Have_TuoZhuai = 1
						end			
						CloseFreshManGuide()
						--ÒÑ¼¤»î£¬Î´ÏâÇ¶				
						if Have_XiangQian == 0 then
							local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_SkillFrame_buy")			
							OpenFreshManGuide(1, 177, fX+60, fY+60, "SuperWeapon9_DIYSkill", "southeast")
							SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(false)
							SuperWeapon9_DIYSkill_MainFrame_Slot1_Animate:Play(false)
							SuperWeapon9_DIYSkill_SkillFrame_buy_Animate:Play(true)				
						--ÒÑ¼¤»î£¬ÒÑÏâÇ¶
						elseif Have_TuoZhuai == 0 then
							local fX, fY = this:GetChildOffset("SuperWeapon9_DIYSkill_MainFrame_Skill")			
							OpenFreshManGuide(1, 178, fX+48, fY, "SuperWeapon9_DIYSkill", "northeast")
							SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(false)
							SuperWeapon9_DIYSkill_MainFrame_Slot1_Animate:Play(false)
							SuperWeapon9_DIYSkill_SkillFrame_buy_Animate:Play(false)
							SuperWeapon9_DIYSkill_MainFrame_Skill_Animate:Play(true)
						end
					end
				end				
			end
		end			
	end			

end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¾ßÌåÐ§¹ûÒ³Ãæ--Çå¿Õ
--**********************************
function SuperWeapon9_DIYSkill_SkillReset()

	-- ±êÌâ
	g_SuperWeapon9_DIYSkill_ImpactTitle:SetText("")	

	-- È·ÈÏ°´Å¥
	--g_SuperWeapon9_DIYSkill_ImpactButton:SetText("")
	--g_SuperWeapon9_DIYSkill_ImpactButton:SetToolTip("")
	
	-- Ð§¹ûÃû³Æ
	g_SuperWeapon9_DIYSkill_ImpactName:SetText("")
	-- Ð§¹ûÃèÊö
	g_SuperWeapon9_DIYSkill_ImpactIntro:SetText("")
	-- Ð§¹ûÏûºÄ
	--g_SuperWeapon9_DIYSkill_ImpactCost:SetText("")
	
	-- Ð§¹ûÍ¼±ê±³¾°
	for nSlotIndex=1, g_SuperWeapon9_DIYSkill_SlotNum do
		g_SuperWeapon9_DIYSkill_ImpactBK[nSlotIndex]:Hide()
	end
	
	-- Ð§¹ûÁÐ±íÊýÖµ
	for nIndex=1, g_SuperWeapon9_DIYSkill_ImpactNum do	
		g_SuperWeapon9_DIYSkill_ImpactId[nIndex] = 0		
	end
	
	-- ±äÁ¿
	g_SuperWeapon9_DIYSkill_SlotIndex = 0 
	g_SuperWeapon9_DIYSkill_ImpactIndex = 0
	g_SuperWeapon9_DIYSkill_EmbedImpactId = 0
	
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¾ßÌåÐ§¹ûÒ³Ãæ--Ð§¹ûÇå¿Õ
--**********************************
function SuperWeapon9_DIYSkill_SkillResumeImpact(nIndex)

	if g_SuperWeapon9_DIYSkill_SlotIndex <= 0 or g_SuperWeapon9_DIYSkill_SlotIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
		
	if nIndex == nil or nIndex <= 0 or nIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
		return 
	end
	
	-- Ð§¹û
	g_SuperWeapon9_DIYSkill_ImpactIcon[g_SuperWeapon9_DIYSkill_SlotIndex][nIndex]:SetProperty("NormalImage", "")
	g_SuperWeapon9_DIYSkill_ImpactIcon[g_SuperWeapon9_DIYSkill_SlotIndex][nIndex]:SetToolTip("")
	g_SuperWeapon9_DIYSkill_ImpactAnimate[g_SuperWeapon9_DIYSkill_SlotIndex][nIndex]:Hide()
	g_SuperWeapon9_DIYSkill_ImpactMask[g_SuperWeapon9_DIYSkill_SlotIndex][nIndex]:Hide()

end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¾ßÌåÐ§¹ûÒ³Ãæ--¸üÐÂ
--**********************************
function SuperWeapon9_DIYSkill_SkillUpdate()

	if g_SuperWeapon9_DIYSkill_SlotIndex <= 0 or g_SuperWeapon9_DIYSkill_SlotIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- ±êÌâ
	g_SuperWeapon9_DIYSkill_ImpactTitle:SetText(g_SuperWeapon9_DIYSkill_Data[g_SuperWeapon9_DIYSkill_SlotIndex].title)

	-- Òþ²Ø±³¾°Í¼
	for nSlotIndex=1, g_SuperWeapon9_DIYSkill_SlotNum do	
		g_SuperWeapon9_DIYSkill_ImpactBK[nSlotIndex]:Hide()
	end	
	 
	-- Ð§¹û¿òÇå¿Õ
	g_SuperWeapon9_DIYSkill_ImpactBK[g_SuperWeapon9_DIYSkill_SlotIndex]:Show()
	for nIndex=1, g_SuperWeapon9_DIYSkill_ImpactNum do
		SuperWeapon9_DIYSkill_SkillResumeImpact(nIndex)		
		g_SuperWeapon9_DIYSkill_ImpactId[nIndex] = 0
	end
	
	-- »ñµÃ²å²ÛµÈ¼¶£¬¿ØÖÆ¾ßÌåÐ§¹ûÊýÖµÏÔÊ¾
	local slotLevel = 0
	if g_SuperWeapon9_DIYSkill_WeaponIndex >= 0 then
		slotLevel = DataPool:GetSuperWeaponDIYSkillSlotLevel(g_SuperWeapon9_DIYSkill_SlotIndex)
	end
	if slotLevel == nil or slotLevel <= 0 then
		slotLevel = 1
	end
	
	-- ÏÔÊ¾ËùÓÐµÄÐ§¹û
	local curIndex = 1
	for nId = 1, g_SuperWeapon9_DIYSkill_ImpactNum * g_SuperWeapon9_DIYSkill_SlotNum do	
		-- »ñµÃ¼¤»îÊý¾Ý
		local slotType, nCostNum, nSkillId = DataPool:GetSuperWeaponDIYSkillActiveData(nId)
		--Í¬Ò»ÀàÐÍµÄÔòÏÔÊ¾
		if slotType ~= nil and slotType > 0 and slotType == g_SuperWeapon9_DIYSkill_SlotIndex then
		
			-- Ð§¹ûÍ¼±ê
			local bRet,iconName = DataPool:GetSkillIconName(nSkillId)
			if bRet == 1 then
				local curIcon = GetIconFullName(iconName)
				g_SuperWeapon9_DIYSkill_ImpactIcon[g_SuperWeapon9_DIYSkill_SlotIndex][curIndex]:SetProperty("NormalImage",curIcon)
			else
				g_SuperWeapon9_DIYSkill_ImpactIcon[g_SuperWeapon9_DIYSkill_SlotIndex][curIndex]:SetProperty("NormalImage", "")
			end		
			-- Ð§¹ûÍ¼±êtips
			local bRet,skillName = DataPool:GetSkillName(nSkillId)
			--local bRet,skillDesc = DataPool:GetSuperWeaponDIYSkillDesc(nSkillId, slotLevel)
			if bRet == 1 then
				g_SuperWeapon9_DIYSkill_ImpactIcon[g_SuperWeapon9_DIYSkill_SlotIndex][curIndex]:SetToolTip(skillName)
			else
				g_SuperWeapon9_DIYSkill_ImpactIcon[g_SuperWeapon9_DIYSkill_SlotIndex][curIndex]:SetToolTip("")
			end			
			-- Ð§¹ûÃÉºì
			--local bActive = 1--Pneuma:GetMF(g_SuperWeapon9_DIYSkill_ImpactMFBegin+nId-1)
			--if bActive == 1 then--ÒÑ¼¤»îÊ²Ã´¶¼²»ÏÔÊ¾
			--	g_SuperWeapon9_DIYSkill_ImpactMask[g_SuperWeapon9_DIYSkill_SlotIndex][curIndex]:Hide()
			--else--Î´¼¤»îÔòÐèÒªÏÔÊ¾
			--	g_SuperWeapon9_DIYSkill_ImpactMask[g_SuperWeapon9_DIYSkill_SlotIndex][curIndex]:Show()
			--end	
							
			-- ¼ÇÂ¼Ð§¹ûid
			g_SuperWeapon9_DIYSkill_ImpactId[curIndex] = nId
			curIndex = curIndex + 1

		end
	end
	
	-- ÉèÖÃÄ¬ÈÏÑ¡ÖÐ
	g_SuperWeapon9_DIYSkill_EmbedImpactId = 0
	local nImpactId = DataPool:GetSuperWeaponDIYSkillImpactIndex(g_SuperWeapon9_DIYSkill_SlotIndex)
	if nImpactId ~= nil and nImpactId > 0 then
		-- Ñ¡ÖÐÏâÇ¶µÄÄÚÈÝ
		for i=1, g_SuperWeapon9_DIYSkill_ImpactNum do
			if g_SuperWeapon9_DIYSkill_ImpactId[i] == nImpactId then
				-- ¼ÇÂ¼ÏâÇ¶Êý¾Ý
				g_SuperWeapon9_DIYSkill_EmbedImpactId = nImpactId
				-- ÏÔÊ¾Ê¹ÓÃÖÐÍ¼±ê
				g_SuperWeapon9_DIYSkill_ImpactMask[g_SuperWeapon9_DIYSkill_SlotIndex][i]:Show()
				-- ÉèÖÃµ±Ç°Ñ¡ÖÐÏî
				if g_SuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_SuperWeapon9_DIYSkill_ImpactIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
					g_SuperWeapon9_DIYSkill_ImpactIndex = i
				end
				break
			end
		end
	end
	
	-- ²»´æÔÚÊ¹ÓÃÖÐ£¬ÔòÄ¬ÈÏÑ¡ÖÐµÚÒ»¸ö
	if g_SuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_SuperWeapon9_DIYSkill_ImpactIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
		g_SuperWeapon9_DIYSkill_ImpactIndex = 1
	end
	if g_SuperWeapon9_DIYSkill_ImpactId[g_SuperWeapon9_DIYSkill_ImpactIndex] > 0 then
		g_SuperWeapon9_DIYSkill_ImpactAnimate[g_SuperWeapon9_DIYSkill_SlotIndex][g_SuperWeapon9_DIYSkill_ImpactIndex]:Show()
	end
	
	-- ¸üÐÂµ±Ç°Ñ¡ÖÐÐ§¹û¾ßÌåÐÅÏ¢
	SuperWeapon9_DIYSkill_SkillUpdateInfo()
	
	-- ¸üÐÂÈ·ÈÏ°´Å¥×´Ì¬
	--SuperWeapon9_DIYSkill_SkillUpdateButton()
	
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¾ßÌåÐ§¹ûÒ³Ãæ--¸üÐÂµ±Ç°Ñ¡ÖÐÐ§¹û¾ßÌåÐÅÏ¢
--**********************************
function SuperWeapon9_DIYSkill_SkillUpdateInfo()

	-- Ð§¹ûÃû³Æ
	g_SuperWeapon9_DIYSkill_ImpactName:SetText("")
	-- Ð§¹ûÃèÊö
	g_SuperWeapon9_DIYSkill_ImpactIntro:SetText("")
	-- Ð§¹ûÏûºÄ
	--g_SuperWeapon9_DIYSkill_ImpactCost:SetText("")

	-- µ±Ç°Ñ¡Ïî
	if g_SuperWeapon9_DIYSkill_SlotIndex <= 0 or g_SuperWeapon9_DIYSkill_SlotIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	if g_SuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_SuperWeapon9_DIYSkill_ImpactIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
		return
	end
	
	-- Ñ¡ÖÐÐ§¹ûid
	local nImpactId = g_SuperWeapon9_DIYSkill_ImpactId[g_SuperWeapon9_DIYSkill_ImpactIndex]
	if nImpactId == nil or nImpactId <= 0 then
		return
	end
	
	-- »ñµÃ¼¤»îÊý¾Ý
	local slotType, nCostNum, nSkillId = DataPool:GetSuperWeaponDIYSkillActiveData(nImpactId)
	if slotType == nil or slotType <= 0 or slotType ~= g_SuperWeapon9_DIYSkill_SlotIndex then
		return
	end	
	
	-- »ñµÃ²å²ÛµÈ¼¶£¬¿ØÖÆ¾ßÌåÐ§¹ûÊýÖµÏÔÊ¾
	local slotLevel = 0
	if g_SuperWeapon9_DIYSkill_WeaponIndex >= 0 then
		slotLevel = DataPool:GetSuperWeaponDIYSkillSlotLevel(g_SuperWeapon9_DIYSkill_SlotIndex)
	end
	if slotLevel == nil or slotLevel <= 0 then
		slotLevel = 1
	end
	
	-- Ãû³Æ
	local bRet,skillName = DataPool:GetSkillName(nSkillId)
	if bRet == 1 then
		g_SuperWeapon9_DIYSkill_ImpactName:SetText(ScriptGlobal_Format("#{JXSQ_170829_210}", skillName))
	else
		g_SuperWeapon9_DIYSkill_ImpactName:SetText("")
	end

	-- ÃèÊö
	local bRet,skillDesc = DataPool:GetSuperWeaponDIYSkillDesc(nSkillId, slotLevel)
	if bRet == 1 then
		g_SuperWeapon9_DIYSkill_ImpactIntro:SetText(ScriptGlobal_Format("#{JXSQ_170829_211}", skillDesc))
	else
		g_SuperWeapon9_DIYSkill_ImpactIntro:SetText("")
	end
	
	-- ËùÐèµÀ¾ß
	--local bActive = 1--Pneuma:GetMF(g_SuperWeapon9_DIYSkill_ImpactMFBegin+nImpactId-1)
	--if bActive == 1 then--ÒÑ¼¤»îÊ²Ã´¶¼²»ÏÔÊ¾
	--	g_SuperWeapon9_DIYSkill_ImpactCost:SetText("")
	--else--Î´¼¤»îÔòÐèÒªÏÔÊ¾¼¤»îÏûºÄ
	--	local costNum = ScriptGlobal_Format(g_SuperWeapon9_DIYSkill_Data[g_SuperWeapon9_DIYSkill_SlotIndex].costText, nCostNum)
	--	g_SuperWeapon9_DIYSkill_ImpactCost:SetText(costNum)
	--end	
	
	-- ÏâÇ¶µÄÐ§¹ûÏÔÊ¾Ê¹ÓÃÖÐ
	--if nImpactId == g_SuperWeapon9_DIYSkill_EmbedImpactId then
	--	g_SuperWeapon9_DIYSkill_ImpactCost:SetText("#{JXSQ_170804_101}")
	--end

end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¾ßÌåÐ§¹ûÒ³Ãæ--°´Å¥Ãû×ÖºÍtips¸üÐÂ
--**********************************
function SuperWeapon9_DIYSkill_SkillUpdateButton()

	-- Ä¬ÈÏÏÔÊ¾Îª¼¤»î
	g_SuperWeapon9_DIYSkill_ImpactButton:SetText("#{JXSQ_170804_107}")
	g_SuperWeapon9_DIYSkill_ImpactButton:SetToolTip("")
	
	-- µ±Ç°Ñ¡Ïî
	if g_SuperWeapon9_DIYSkill_SlotIndex <= 0 or g_SuperWeapon9_DIYSkill_SlotIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	if g_SuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_SuperWeapon9_DIYSkill_ImpactIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
		return 
	end
	
	-- Ñ¡ÖÐÐ§¹ûid
	local nImpactId = g_SuperWeapon9_DIYSkill_ImpactId[g_SuperWeapon9_DIYSkill_ImpactIndex]
	if nImpactId == nil or nImpactId <= 0 then
		return
	end
	
	-- ÅÐ¶Ï¼¤»î×´Ì¬
	local bActive = 1--Pneuma:GetMF(g_SuperWeapon9_DIYSkill_ImpactMFBegin+nImpactId-1)
	if bActive == nil or bActive ~= 1 then
		return
	end
	
	-- ÒÑ¼¤»îÎ´ÏâÇ¶
	if g_SuperWeapon9_DIYSkill_WeaponIndex < 0 or g_SuperWeapon9_DIYSkill_EmbedImpactId <= 0 or g_SuperWeapon9_DIYSkill_EmbedImpactId ~= nImpactId then
		-- ÏÔÊ¾ÏâÇ¶
		g_SuperWeapon9_DIYSkill_ImpactButton:SetText("#{JXSQ_170804_108}")
		g_SuperWeapon9_DIYSkill_ImpactButton:SetToolTip("#{JXSQ_170804_109}")
	-- ÒÑ¾­ÏâÇ¶
	else
		-- ÏÔÊ¾Ð¶ÏÂ
		g_SuperWeapon9_DIYSkill_ImpactButton:SetText("#{JXSQ_170804_118}")
		g_SuperWeapon9_DIYSkill_ImpactButton:SetToolTip("#{JXSQ_170804_119}")
	end		

end
			
--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¾ßÌåÐ§¹ûÒ³Ãæ--Ñ¡ÖÐÒ»Ïî
--**********************************
function SuperWeapon9_DIYSkill_SkillButtonSelect(nIndex)

	if g_SuperWeapon9_DIYSkill_SlotIndex <= 0 or g_SuperWeapon9_DIYSkill_SlotIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	if nIndex == nil or nIndex <= 0 or nIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
		return 
	end
	
	-- ÓëÉÏ´ÎÑ¡ÔñÏàÍ¬
	--if g_SuperWeapon9_DIYSkill_ImpactIndex == nIndex then
	--	return
	--end
	
	-- É¾³ýÉÏ´Î×´Ì¬
	if g_SuperWeapon9_DIYSkill_ImpactIndex > 0 and g_SuperWeapon9_DIYSkill_ImpactIndex <= g_SuperWeapon9_DIYSkill_ImpactNum then
		g_SuperWeapon9_DIYSkill_ImpactAnimate[g_SuperWeapon9_DIYSkill_SlotIndex][g_SuperWeapon9_DIYSkill_ImpactIndex]:Hide()
	end

	-- ¼ÇÂ¼Ñ¡Ïî
	g_SuperWeapon9_DIYSkill_ImpactIndex = nIndex
	
	-- ÉèÖÃ±¾´Î×´Ì¬
	if g_SuperWeapon9_DIYSkill_ImpactId[g_SuperWeapon9_DIYSkill_ImpactIndex] > 0 then
		g_SuperWeapon9_DIYSkill_ImpactAnimate[g_SuperWeapon9_DIYSkill_SlotIndex][g_SuperWeapon9_DIYSkill_ImpactIndex]:Show()
	end
	
	-- ¸üÐÂµ±Ç°Ñ¡ÖÐÐ§¹û¾ßÌåÐÅÏ¢
	SuperWeapon9_DIYSkill_SkillUpdateInfo()

	-- ¸üÐÂ°´Å¥×´Ì¬
	--SuperWeapon9_DIYSkill_SkillUpdateButton()
	
end

--**********************************
-- ÉñÆ÷DIY¼¼ÄÜ--¾ßÌåÐ§¹ûÒ³Ãæ--¼¤»î/ÏâÇ¶/Ð¶ÏÂ
--**********************************
function SuperWeapon9_DIYSkill_SkillButtonEmbed()
	
	--	Î´Ñ¡ÖÐ
	if g_SuperWeapon9_DIYSkill_SlotIndex <= 0 or g_SuperWeapon9_DIYSkill_SlotIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	if g_SuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_SuperWeapon9_DIYSkill_ImpactIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
		return 
	end
	
	-- Ñ¡ÖÐÎÞÐ§
	local nImpactId = g_SuperWeapon9_DIYSkill_ImpactId[g_SuperWeapon9_DIYSkill_ImpactIndex]
	if nImpactId == nil or nImpactId <= 0 then
		return
	end
	
	-- ÊÇ·ñ¼¤»î
	--local bActive = 1--Pneuma:GetMF(g_SuperWeapon9_DIYSkill_ImpactMFBegin+nImpactId-1)
	--if bActive == nil or bActive ~= 1 then
	--	-- Î´¼¤»î
	--	Clear_XSCRIPT()
	--		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_AddImpact" )
	--		Set_XSCRIPT_ScriptID(892471)
	--		Set_XSCRIPT_Parameter(0,g_TargetServerID)
	--		Set_XSCRIPT_Parameter(1,g_SuperWeapon9_DIYSkill_WeaponIndex)
	--		Set_XSCRIPT_Parameter(2,g_SuperWeapon9_DIYSkill_SlotIndex)
	--		Set_XSCRIPT_Parameter(3,nImpactId)
	--		Set_XSCRIPT_Parameter(4,0)
	--		Set_XSCRIPT_ParamCount(5)
	--	Send_XSCRIPT()			
	--else
		-- ÊÇ·ñÏâÇ¶
		--if g_SuperWeapon9_DIYSkill_EmbedImpactId == nImpactId then
		--	-- Ð¶ÏÂ
		--	Clear_XSCRIPT()
		--		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_ResolveSlot" )
		--		Set_XSCRIPT_ScriptID(892471)
		--		Set_XSCRIPT_Parameter(0,g_TargetServerID)
		--		Set_XSCRIPT_Parameter(1,g_SuperWeapon9_DIYSkill_WeaponIndex)
		--		Set_XSCRIPT_Parameter(2,g_SuperWeapon9_DIYSkill_SlotIndex)
		--		Set_XSCRIPT_Parameter(3,nImpactId)
		--		Set_XSCRIPT_ParamCount(4)
		--	Send_XSCRIPT()				
		--else
			--ÅÐ¶ÏÀäÈ´Ê±¼ä
			if g_SuperWeapon9_DIYSkill_InCooldown == 0 then--ÀäÈ´Ê±¼äÒÑµ½
				-- ÏâÇ¶
				Clear_XSCRIPT()
					Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_EmbedSlot" )
					Set_XSCRIPT_ScriptID(892471)
					Set_XSCRIPT_Parameter(0,g_TargetServerID)
					Set_XSCRIPT_Parameter(1,g_SuperWeapon9_DIYSkill_WeaponIndex)
					Set_XSCRIPT_Parameter(2,g_SuperWeapon9_DIYSkill_SlotIndex)
					Set_XSCRIPT_Parameter(3,nImpactId)
					Set_XSCRIPT_Parameter(4,0)
					Set_XSCRIPT_ParamCount(5)
				Send_XSCRIPT()
				--ÉèÖÃÀäÈ´Ê±¼ä
				g_SuperWeapon9_DIYSkill_InCooldown = 1
				SetTimer("SuperWeapon9_DIYSkill", "SuperWeapon9_DIYSkill_g_Cooldown()",g_SuperWeapon9_DIYSkill_Cooldown)
			else--ÀäÈ´Ê±¼äÎ´µ½
				PushDebugMessage("#{XLDL_140606_99}")
			end
			
		--end
		
	--end
	
end

--===============================================
-- ÀäÈ´¼ÆÊ±½áÊø()
--===============================================
function SuperWeapon9_DIYSkill_g_Cooldown()
	g_SuperWeapon9_DIYSkill_InCooldown = 0
	KillTimer("SuperWeapon9_DIYSkill_g_Cooldown()")
end

--¡¾¾ÅÐÇÉñÆ÷Òýµ¼ÈÎÎñ¡¿ÈÎÎñ5:tipsËæ½çÃæÒÆ¶¯¶øÒÆ¶¯
function SuperWeapon9_DIYSkill_OnMoved()
   if "SuperWeapon9_DIYSkill" == GetFreshManGuideOwner() then --µ±±¾½çÃæshow²¢ÇÒÒýµ¼uiÖ¸Ïò±¾½çÃæ,²ÅÐèÒªÏìÓ¦
        OpenFreshManGuide(2, -1, -1, -1)
   end
end

function SuperWeapon9_DIYSkill_Refresh_Page_Button( nLevel )

	--Éñ¶¦
	if ( nLevel < 15 ) then
		SuperWeapon9_DIYSkill_ShenDing:Disable()
		SuperWeapon9_DIYSkill_ShenDing_tips:Show()
	--	SuperWeapon9_DIYSkill_ShenDing_tips:SetToolTip("#{RWYQ_150707_07}")
	else
		SuperWeapon9_DIYSkill_ShenDing:Enable()
		SuperWeapon9_DIYSkill_ShenDing_tips:Hide()
	end
	--×ÓÅ®
	local InfantCount = Infant:GetInfantCount();
	if ( nLevel < 50 ) or InfantCount<=0 then
		SuperWeapon9_DIYSkill_Infant:Disable()
		SuperWeapon9_DIYSkill_Infant_tips:Show()
	--	SuperWeapon9_DIYSkill_Infant_tips:SetToolTip("#{RWYQ_150707_01}")
	else
		SuperWeapon9_DIYSkill_Infant:Enable()
		SuperWeapon9_DIYSkill_Infant_tips:Hide()
	end
	--Îä»ê
--	if ( nLevel < 65 ) then
--		SuperWeapon9_DIYSkill_Wuhun:Disable()
--		SuperWeapon9_DIYSkill_Wuhun_tips:Show()
	--	SuperWeapon9_DIYSkill_Wuhun_tips:SetToolTip("#{RWYQ_150707_02}")
--	else
		SuperWeapon9_DIYSkill_Wuhun:Enable()
		SuperWeapon9_DIYSkill_Wuhun_tips:Hide()
--	end
	--ÐÞÁ¶
	if ( nLevel < 70 ) then
		SuperWeapon9_DIYSkill_Xiulian:Disable()
		SuperWeapon9_DIYSkill_Xiulian_tips:Show()
	--	SuperWeapon9_DIYSkill_Xiulian_tips:SetToolTip("#{RWYQ_150707_03}")
	else
		SuperWeapon9_DIYSkill_Xiulian:Enable()
		SuperWeapon9_DIYSkill_Xiulian_tips:Hide()
	end
	--ÃØ¼®
	local ret=DataPool:Lua_IsMissionHaveDone(1651)
	if ( nLevel < 75 ) or ret==0 then
		SuperWeapon9_DIYSkill_Miji:Disable()
		SuperWeapon9_DIYSkill_Miji_tips:Show()
	--	SuperWeapon9_DIYSkill_Miji_tips:SetToolTip("#{RWYQ_150707_04}")
	else
		SuperWeapon9_DIYSkill_Miji:Enable()
		SuperWeapon9_DIYSkill_Miji_tips:Hide()
	end
	--ÕæÔª
	local ret=DataPool:Lua_IsMissionHaveDone(1600)
	if ( nLevel < 80 ) or ret==0 then
		SuperWeapon9_DIYSkill_ZhenYuan:Disable()
		SuperWeapon9_DIYSkill_ZhenYuan_tips:Show()
	--	SuperWeapon9_DIYSkill_ZhenYuan_tips:SetToolTip("#{RWYQ_150707_05}")
	else
		SuperWeapon9_DIYSkill_ZhenYuan:Enable()
		SuperWeapon9_DIYSkill_ZhenYuan_tips:Hide()
	end
	--ÏÀÓ¡
	if ( nLevel < 85 ) then
		SuperWeapon9_DIYSkill_JueWei:Disable()
		SuperWeapon9_DIYSkill_JueWei_tips:Show()
	--	SuperWeapon9_DIYSkill_JueWei_tips:SetToolTip("#{RWYQ_150707_08}")
	else
		SuperWeapon9_DIYSkill_JueWei:Enable()
		SuperWeapon9_DIYSkill_JueWei_tips:Hide()
	end
	--¾­Âö
	local ret=DataPool:Lua_IsMissionHaveDone(1554)
	if ( nLevel < 90 ) or ret==0  then
		SuperWeapon9_DIYSkill_JingMai:Disable()
		SuperWeapon9_DIYSkill_JingMai_tips:Show()
	--	SuperWeapon9_DIYSkill_JingMai_tips:SetToolTip("#{RWYQ_150707_06}")
	else
		SuperWeapon9_DIYSkill_JingMai:Enable()
		SuperWeapon9_DIYSkill_JingMai_tips:Hide()
	end

	if ( nLevel < 85 ) then
		SuperWeapon9_DIYSkill_BaoJian:Disable()
		SuperWeapon9_DIYSkill_BaoJian_tips:Show()
	else
		SuperWeapon9_DIYSkill_BaoJian:Enable()
		SuperWeapon9_DIYSkill_BaoJian_tips:Hide()
	end
	--ÎäÒâ
	if(MaritialSys:HasFinishWuYiMisson() == 1 and nLevel >= 85) then
		SuperWeapon9_DIYSkill_WuYi:Enable()
		SuperWeapon9_DIYSkill_WuYi_tips:Hide()
	else
		SuperWeapon9_DIYSkill_WuYi:Disable()
		SuperWeapon9_DIYSkill_WuYi_tips:Show()
	end
	SuperWeapon9_DIYSkill_RefreshWuYiTip()
	--¾ÅÐÇÉñÆ÷DIY¼¼ÄÜ
	if(DataPool:Lua_IsMissionHaveDone(1950) == 1) then
		SuperWeapon9_DIYSkill_ShenQi:Enable()
		SuperWeapon9_DIYSkill_ShenQi_tips:Hide()
	else
		SuperWeapon9_DIYSkill_ShenQi:Disable()
		SuperWeapon9_DIYSkill_ShenQi_tips:Show()
	end
	SuperWeapon9_DIYSkill_RefreshOtherInfoTip()
	
	if nLevel >= 85 and DataPool:Lua_IsMissionHaveDone(1564) == 1 then
		SuperWeapon9_DIYSkill_Armor:Enable()
		SuperWeapon9_DIYSkill_Armor_tips:Hide()
	else
		SuperWeapon9_DIYSkill_Armor:Disable()
		SuperWeapon9_DIYSkill_Armor_tips:Show()
	end
end

-- ¹Ø±Õ
function SuperWeapon9_DIYSkill_CloseFunction()
	this:Hide()
end

--×°±¸
function SuperWeapon9_DIYSkill_SelfEquip_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);

	OpenEquip(1);
	SuperWeapon9_DIYSkill_CloseFunction();
end

--×ÊÁÏ
function SuperWeapon9_DIYSkill_SelfData_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("self");
	SuperWeapon9_DIYSkill_CloseFunction();
end

--ÕäÊÞ
function SuperWeapon9_DIYSkill_Pet_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	TogglePetPage();
	SuperWeapon9_DIYSkill_CloseFunction();
end

--×ÓÅ®
function SuperWeapon9_DIYSkill_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = Infant:ToggleInfantPage();
	if bRet == 1 then
		SuperWeapon9_DIYSkill_CloseFunction();
	end
end

--Îä»ê
function SuperWeapon9_DIYSkill_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
	SuperWeapon9_DIYSkill_CloseFunction();
end

--ÐÞÁ¶
function SuperWeapon9_DIYSkill_Xiulian_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = XiuLianPage();
	if bRet == 1 then
		SuperWeapon9_DIYSkill_CloseFunction();
	end
end

--ÃØ¼®
function SuperWeapon9_DIYSkill_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = OpenMijiPage();
	if bRet == 1 then
		SuperWeapon9_DIYSkill_CloseFunction();
	end
end

--ÕæÔª
function SuperWeapon9_DIYSkill_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = Pneuma:ToggleZhenYuanPage();
	if bRet == 1 then
		SuperWeapon9_DIYSkill_CloseFunction();
	end
end

--¾­Âö
function SuperWeapon9_DIYSkill_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	local nRet = OpenJingMaiPage();
	if nRet == 1 then
		SuperWeapon9_DIYSkill_CloseFunction();
	end
end

--Éñ¶¦
function SuperWeapon9_DIYSkill_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	local nRet = OpenShenDingPage();
	if bRet == 1 then
		SuperWeapon9_DIYSkill_CloseFunction();
	end
end

function SuperWeapon9_DIYSkill_JueWei_Page_Switch()
	-- µÈ¼¶ÏÞÖÆ
	if ( Player:GetLevel() < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = OpenJunXianPage();
	if ( bRet == 1 ) then
		SuperWeapon9_DIYSkill_CloseFunction()
	end
end

function SuperWeapon9_DIYSkill_OpenBaoJian()

	local nLevel =Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1)
	Lua_OpenFiveElementsPage()
	SuperWeapon9_DIYSkill_CloseFunction();
end

function SuperWeapon9_DIYSkill_OpenWuYi()
	local nLevel =Player:GetLevel()
	if(MaritialSys:HasFinishWuYiMisson() ~= 1 or nLevel < 85) then
		PushDebugMessage("Chßa m· H® Th¯ng Võ Ý")
		return
	end
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("MARTIAL_SHOWWUYI")
	SuperWeapon9_DIYSkill_CloseFunction();
end

function SuperWeapon9_DIYSkill_OpenShenQi()
end

--Æï³Ë
function SuperWeapon9_DIYSkill_Ride_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);

	OpenRidePage();
	SuperWeapon9_DIYSkill_CloseFunction();
end

--ÆäËû
function SuperWeapon9_DIYSkill_Other_Info_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);

	OtherInfoPage();
	SuperWeapon9_DIYSkill_CloseFunction();
end

function SuperWeapon9_DIYSkill_RefreshWuYiTip()
	local nMonsterNum,nReward = MaritialSys:GetLastDayMonster()
	local nLastTip = MaritialSys:GetLastDayMonsterTip()
	if(MaritialSys:HasFinishWuYiMisson() == 1 and nMonsterNum > 0 and nLastTip == 1) then
		SuperWeapon9_DIYSkill_Buttontips:Show()
	else
		SuperWeapon9_DIYSkill_Buttontips:Hide()
	end
end

function SuperWeapon9_DIYSkill_RefreshOtherInfoTip()
	local flag = 0
	if Exterior:LuaFnIsHaveToyShowTip() == 1 then
		flag = 1
	end
	
	if flag == 1 then
		SuperWeapon9_DIYSkill_OtherInfo_ButtonTips:Show()
	else
		SuperWeapon9_DIYSkill_OtherInfo_ButtonTips:Hide()
	end
end

--ÄÚ¼×
function SuperWeapon9_DIYSkill_Armor_Page_Switch()
	local nLevel = Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{NJBZ_220816_13}")
		return
	end
	
	if DataPool:Lua_IsMissionHaveDone(1564) ~= 1 then
		PushDebugMessage("#{NJBZ_220816_14}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1)
	LuaFnOpenUnderArmour("self")
end
-- chín tinh th¥n khí thång tinh thiªt kª
-- th¥n khí DIYkÛ nång hi®u quä NgoÕn pháp quy t¡c
-- Tân th¥n khí kÛ nång hi®u quä ph¯i trí m£t biên
-- ****tìm tòi m¤u ch¯t tñ: Th¥n khí DIYkÛ nång  DIYSkill
-- !!!reloadscript =OtherSuperWeapon9_DIYSkill
----------------------------------------------
--build 2019-8-12 17: 10: 33  Tiêu Dao TØ
-- cØa s± v¸ trí
local g_OtherSuperWeapon9_DIYSkill_UnifiedPosition

-- th¥n khí
local g_OtherSuperWeapon9_DIYSkill_WeaponText
local g_OtherSuperWeapon9_DIYSkill_WeaponSlot
local g_OtherSuperWeapon9_DIYSkill_WeaponIndex = -1
local g_OtherSuperWeapon9_DIYSkill_WeaponMask

-- kÛ nång
local g_OtherSuperWeapon9_DIYSkill_SkillSlot
local g_OtherSuperWeapon9_DIYSkill_SkillMask
local g_OtherSuperWeapon9_DIYSkill_SkillText

-- sáp tào
local g_OtherSuperWeapon9_DIYSkill_SlotNum = 3
local g_OtherSuperWeapon9_DIYSkill_SlotLevelLimit = 10
local g_OtherSuperWeapon9_DIYSkill_SlotButton = {}
local g_OtherSuperWeapon9_DIYSkill_SlotImage = {}
local g_OtherSuperWeapon9_DIYSkill_SlotLevel = {}
--local g_OtherSuperWeapon9_DIYSkill_SlotSkill = {}
local g_OtherSuperWeapon9_DIYSkill_SlotLock = {}
local g_OtherSuperWeapon9_DIYSkill_SlotSelect = {}

-- hi®u quä trang m£t
local g_OtherSuperWeapon9_DIYSkill_ImpactTitle
local g_OtherSuperWeapon9_DIYSkill_ImpactName
local g_OtherSuperWeapon9_DIYSkill_ImpactIntro
--local g_OtherSuperWeapon9_DIYSkill_ImpactCost
local g_OtherSuperWeapon9_DIYSkill_ImpactBK = {}

-- cø th¬ hi®u quä
local g_OtherSuperWeapon9_DIYSkill_ImpactNum = 4
local g_OtherSuperWeapon9_DIYSkill_ImpactIcon = {}
local g_OtherSuperWeapon9_DIYSkill_ImpactAnimate = {}
local g_OtherSuperWeapon9_DIYSkill_ImpactMask={}
-- trß¾c m£t hi®u quä li®t bi¬u cø th¬ tr¸ s¯
local g_OtherSuperWeapon9_DIYSkill_ImpactId = {0,0,0,0}

-- trß¾c m¡t con m· ra 12 cái
--local g_OtherSuperWeapon9_DIYSkill_ImpactMF = {1835,1836,1837,1838,1839,1840,1841,1842,1843,1844,1845,1846,1847,1848,1849}
local g_OtherSuperWeapon9_DIYSkill_ImpactMFBegin = 1835

-- hi®u quä trang m£t dùng
local g_OtherSuperWeapon9_DIYSkill_SlotIndex = 0 
local g_OtherSuperWeapon9_DIYSkill_ImpactIndex = 0
local g_OtherSuperWeapon9_DIYSkill_EmbedImpactId = 0

-- r¶i xa npcðóng cØa
local MAX_OBJ_DISTANCE = 3.0
local g_ObjCared = -1
local g_TargetServerID = -1

-- bi¬u hi®n s¯ li®u
local g_OtherSuperWeapon9_DIYSkill_Data = 
{
	[1] = { itemId = 38002040, bindId = 38002041, nameText = "#{JXSQ_170804_67}", lockText = "#{JXSQ_170804_70}", title = "#{JXSQ_170804_92}", costText = "#{JXSQ_170804_98}", itemText = "#{JXSQ_170804_102}", itemTip = "#{JXSQ_170829_219}", },
	[2] = { itemId = 38002042, bindId = 38002043, nameText = "#{JXSQ_170804_68}", lockText = "#{JXSQ_170804_71}", title = "#{JXSQ_170804_93}", costText = "#{JXSQ_170804_99}", itemText = "#{JXSQ_170804_103}", itemTip = "#{JXSQ_170829_220}", },
	[3] = { itemId = 38002044, bindId = 38002045, nameText = "#{JXSQ_170804_69}", lockText = "#{JXSQ_170804_72}", title = "#{JXSQ_170804_94}", costText = "#{JXSQ_170804_100}", itemText = "#{JXSQ_170804_104}", itemTip = "#{JXSQ_170829_221}", },
}
-- vû khí tß½ng quan tin tÑc
local g_nIsSuperWeapon9 = 0
local g_nIsSuperWeaponTopo = 0
local g_nQual = 0
local g_SuperWeaponDIYSkillId = 0
local g_SuperWeaponDIYSkillSlotLevel = {0,0,0}
--kÛ nång s¯ li®u
local g_nSkill ={
	{0,0},
	{0,0},
	{0,0},
}

--**********************************
-- th¥n khí DIYkÛ nång --PreLoad
--**********************************
function OtherSuperWeapon9_DIYSkill_PreLoad()

	this:RegisterEvent("UI_COMMAND");--????
	this:RegisterEvent("OTHERPLAYER_UPDATE_EQUIP");
	this:RegisterEvent("ADJEST_UI_POS",false);
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);	--	??????
	
end

--**********************************
-- th¥n khí DIYkÛ nång --OnLoad
--**********************************
function OtherSuperWeapon9_DIYSkill_OnLoad()

	-- chü trang m£t
	-- [v§t ph¦m miêu tä]
	g_OtherSuperWeapon9_DIYSkill_WeaponText = OtherSuperWeapon9_DIYSkill_MainFrame_Text1
	-- [tay nãi v§t ph¦m]
	g_OtherSuperWeapon9_DIYSkill_WeaponSlot = OtherSuperWeapon9_DIYSkill_MainFrame_Item
	-- [v§t ph¦m lan]
	g_OtherSuperWeapon9_DIYSkill_WeaponMask = OtherSuperWeapon9_DIYSkill_MainFrame_Item_Mask
	-- [kÛ nång lan]
	g_OtherSuperWeapon9_DIYSkill_SkillSlot = OtherSuperWeapon9_DIYSkill_MainFrame_Skill
	-- [kÛ nång lan mông h°ng]
	g_OtherSuperWeapon9_DIYSkill_SkillMask = OtherSuperWeapon9_DIYSkill_MainFrame_Skill_Feng
	-- [kÛ nång miêu tä]
	g_OtherSuperWeapon9_DIYSkill_SkillText = OtherSuperWeapon9_DIYSkill_MainFrame_Skill_text
	-- [sáp tào ð° tiêu]
	g_OtherSuperWeapon9_DIYSkill_SlotButton[1] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot1_Skill
	g_OtherSuperWeapon9_DIYSkill_SlotButton[2] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot2_Skill
	g_OtherSuperWeapon9_DIYSkill_SlotButton[3] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot3_Skill	
	-- [sáp tào chßa giäi khóa hình änh]
	g_OtherSuperWeapon9_DIYSkill_SlotImage[1] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot1_SkillLocked
	g_OtherSuperWeapon9_DIYSkill_SlotImage[2] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot2_SkillLocked
	g_OtherSuperWeapon9_DIYSkill_SlotImage[3] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot3_SkillLocked	
	-- [sáp tào c¤p b§c]
	g_OtherSuperWeapon9_DIYSkill_SlotLevel[1] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot1_Level
	g_OtherSuperWeapon9_DIYSkill_SlotLevel[2] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot2_Level
	g_OtherSuperWeapon9_DIYSkill_SlotLevel[3] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot3_Level	
	-- [sáp tào ðßþc khäm kÛ nång tên]
	--g_OtherSuperWeapon9_DIYSkill_SlotSkill[1] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot1_SkillName
	--g_OtherSuperWeapon9_DIYSkill_SlotSkill[2] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot2_SkillName
	--g_OtherSuperWeapon9_DIYSkill_SlotSkill[3] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot3_SkillName	
	-- [sáp tào chßa giäi khóa vån tñ]
	g_OtherSuperWeapon9_DIYSkill_SlotLock[1] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot1_Locked
	g_OtherSuperWeapon9_DIYSkill_SlotLock[2] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot2_Locked
	g_OtherSuperWeapon9_DIYSkill_SlotLock[3] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot3_Locked
	-- [sáp tào lña ch÷n khuông]
	g_OtherSuperWeapon9_DIYSkill_SlotSelect[1] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot1_Selected
	g_OtherSuperWeapon9_DIYSkill_SlotSelect[2] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot2_Selected
	g_OtherSuperWeapon9_DIYSkill_SlotSelect[3] = OtherSuperWeapon9_DIYSkill_MainFrame_Slot3_Selected
	
	-- hi®u quä trang m£t
	-- [tiêu ð«]
	g_OtherSuperWeapon9_DIYSkill_ImpactTitle = OtherSuperWeapon9_DIYSkill_SkillFrame_title
	-- [hi®u quä tên]
	g_OtherSuperWeapon9_DIYSkill_ImpactName = OtherSuperWeapon9_DIYSkill_SkillFrame_Name
	-- [hi®u quä miêu tä]
	g_OtherSuperWeapon9_DIYSkill_ImpactIntro = OtherSuperWeapon9_DIYSkill_SkillFrame_Intro
	-- [hi®u quä tiêu hao]
	--g_OtherSuperWeapon9_DIYSkill_ImpactCost = OtherSuperWeapon9_DIYSkill_SkillFrame_Text
	
	-- [hi®u quä b¯i cänh ð°]
	g_OtherSuperWeapon9_DIYSkill_ImpactBK = 
	{
		OtherSuperWeapon9_DIYSkill_SkillFrame1_BK, OtherSuperWeapon9_DIYSkill_SkillFrame2_BK, OtherSuperWeapon9_DIYSkill_SkillFrame3_BK,
	}
	-- [hi®u quä ð° tiêu]
	g_OtherSuperWeapon9_DIYSkill_ImpactIcon =
	{
		{OtherSuperWeapon9_DIYSkill_SkillFrame1_Skill1_icon,OtherSuperWeapon9_DIYSkill_SkillFrame1_Skill2_icon,OtherSuperWeapon9_DIYSkill_SkillFrame1_Skill3_icon,OtherSuperWeapon9_DIYSkill_SkillFrame1_Skill4_icon},
		{OtherSuperWeapon9_DIYSkill_SkillFrame2_Skill1_icon,OtherSuperWeapon9_DIYSkill_SkillFrame2_Skill2_icon,OtherSuperWeapon9_DIYSkill_SkillFrame2_Skill3_icon,OtherSuperWeapon9_DIYSkill_SkillFrame2_Skill4_icon},
		{OtherSuperWeapon9_DIYSkill_SkillFrame3_Skill1_icon,OtherSuperWeapon9_DIYSkill_SkillFrame3_Skill2_icon,OtherSuperWeapon9_DIYSkill_SkillFrame3_Skill3_icon,OtherSuperWeapon9_DIYSkill_SkillFrame3_Skill4_icon},
	}	
	-- [hi®u quä lña ch÷n khuông]
	g_OtherSuperWeapon9_DIYSkill_ImpactAnimate =
	{
		{OtherSuperWeapon9_DIYSkill_SkillFrame1_Skill1_iconAnimate,OtherSuperWeapon9_DIYSkill_SkillFrame1_Skill2_iconAnimate,OtherSuperWeapon9_DIYSkill_SkillFrame1_Skill3_iconAnimate,OtherSuperWeapon9_DIYSkill_SkillFrame1_Skill4_iconAnimate},
		{OtherSuperWeapon9_DIYSkill_SkillFrame2_Skill1_iconAnimate,OtherSuperWeapon9_DIYSkill_SkillFrame2_Skill2_iconAnimate,OtherSuperWeapon9_DIYSkill_SkillFrame2_Skill3_iconAnimate,OtherSuperWeapon9_DIYSkill_SkillFrame2_Skill4_iconAnimate},
		{OtherSuperWeapon9_DIYSkill_SkillFrame3_Skill1_iconAnimate,OtherSuperWeapon9_DIYSkill_SkillFrame3_Skill2_iconAnimate,OtherSuperWeapon9_DIYSkill_SkillFrame3_Skill3_iconAnimate,OtherSuperWeapon9_DIYSkill_SkillFrame3_Skill4_iconAnimate},
	}
	-- [hi®u quä mông h°ng]
	g_OtherSuperWeapon9_DIYSkill_ImpactMask =
	{
		{OtherSuperWeapon9_DIYSkill_SkillFrame1_Skill1_iconMask,OtherSuperWeapon9_DIYSkill_SkillFrame1_Skill2_iconMask,OtherSuperWeapon9_DIYSkill_SkillFrame1_Skill3_iconMask,OtherSuperWeapon9_DIYSkill_SkillFrame1_Skill4_iconMask},
		{OtherSuperWeapon9_DIYSkill_SkillFrame2_Skill1_iconMask,OtherSuperWeapon9_DIYSkill_SkillFrame2_Skill2_iconMask,OtherSuperWeapon9_DIYSkill_SkillFrame2_Skill3_iconMask,OtherSuperWeapon9_DIYSkill_SkillFrame2_Skill4_iconMask},
		{OtherSuperWeapon9_DIYSkill_SkillFrame3_Skill1_iconMask,OtherSuperWeapon9_DIYSkill_SkillFrame3_Skill2_iconMask,OtherSuperWeapon9_DIYSkill_SkillFrame3_Skill3_iconMask,OtherSuperWeapon9_DIYSkill_SkillFrame3_Skill4_iconMask},
	}
	
	g_OtherSuperWeapon9_DIYSkill_UnifiedPosition = OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition");
	
end

--**********************************
-- th¥n khí DIYkÛ nång --OnEvent
--**********************************
function OtherSuperWeapon9_DIYSkill_OnEvent(event)
	
	-- Tá Khai m£t biên
	if event == "UI_COMMAND" and arg0 == "1000000087" then
		g_nIsSuperWeapon9 = Get_XParam_INT(0);
		g_nIsSuperWeaponTopo = Get_XParam_INT(1);
		g_nQual = Get_XParam_INT(2);
		g_SuperWeaponDIYSkillId = Get_XParam_INT(3);
		local nCreater = Get_XParam_STR(0);
		if nCreater ~= nil then
			local Pos1,Pos2,nType_1,nLevel_1,nType_2,nLevel_2,nType_3,nLevel_3 = string.find(nCreater,"&ZX(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)")
			if Pos1 ~= nil and Pos2 ~= nil then
				g_nSkill[1][1] = tonumber(nType_1)
				g_nSkill[1][2] = tonumber(nLevel_1)
				g_nSkill[2][1] = tonumber(nType_2)
				g_nSkill[2][2] = tonumber(nLevel_2)
				g_nSkill[3][1] = tonumber(nType_3)
				g_nSkill[3][2] = tonumber(nLevel_3)
				g_SuperWeaponDIYSkillSlotLevel[1] = tonumber(nLevel_1);
				g_SuperWeaponDIYSkillSlotLevel[2] = tonumber(nLevel_2);
				g_SuperWeaponDIYSkillSlotLevel[3] = tonumber(nLevel_3);
			end
		end
		OtherSuperWeapon9_DIYSkill_OpenUI()
	-- näy sinh cái m¾i trang b¸ th¥n khí
	elseif event == "OTHERPLAYER_UPDATE_EQUIP" then
	
		if this:IsVisible() then
		
			-- ð¬ vào trang b¸ ð±i m¾i
			OtherSuperWeapon9_DIYSkill_MainUpdataWeapon()
			
			-- ð±i m¾i kÛ nång hi®u quä trang m£t
			if g_OtherSuperWeapon9_DIYSkill_SlotIndex > 0 then
				OtherSuperWeapon9_DIYSkill_SkillUpdate()
			else
				-- cam ch¸u bi¬u hi®n kÛ nång hi®u quä A
				OtherSuperWeapon9_DIYSkill_MainButtonSkill(1)				
			end
			
		end
	elseif event == "ADJEST_UI_POS" then

		OtherSuperWeapon9_DIYSkill_ResetWindowPos();
	
	elseif event == "VIEW_RESOLUTION_CHANGED" then
	
		OtherSuperWeapon9_DIYSkill_ResetWindowPos()
	
	end

end

--**********************************
-- th¥n khí DIYkÛ nång --Tá Khai m£t biên
--**********************************
function OtherSuperWeapon9_DIYSkill_OpenUI()

--	local obj_id = CachedTarget:GetData("NPCID", 1)
--	if (type(obj_id) ~="number") then
--		PushDebugMessage ("#{JSCK_90507_1}")				-- khoäng cách nên ngß¶i ch½i quá xa, không th¬ xem xét tß li®u.
--		return
--	end
--	this:CareObject(obj_id , 1)

 	-- bi¬u hi®n m£t biên
	this:Show()
	
	-- m£t biên trùng trí
	OtherSuperWeapon9_DIYSkill_MainReset()
	
	-- ð±i m¾i th¥n khí	
	OtherSuperWeapon9_DIYSkill_MainUpdataWeapon()
	
	-- cam ch¸u bi¬u hi®n kÛ nång hi®u quä A
	OtherSuperWeapon9_DIYSkill_MainButtonSkill(1)
	
	-- trang ký lña ch÷n th¥n khí
	local OtherUnionPos = Variable:GetVariable( "OtherUnionPos" );
	OtherSuperWeapon9_DIYSkill_Frame:SetProperty( "UnifiedPosition", OtherUnionPos );
	g_OtherSuperWeapon9_DIYSkill_UnifiedPosition = OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition");
	OtherSuperWeapon9_DIYSkill_ShenQi:SetCheck(1)
	 
end

--**********************************
-- th¥n khí DIYkÛ nång --trùng trí v¸ trí
--**********************************
function OtherSuperWeapon9_DIYSkill_ResetWindowPos()

	 OtherSuperWeapon9_DIYSkill_Frame:SetProperty("UnifiedPosition", g_OtherSuperWeapon9_DIYSkill_UnifiedPosition);
	 
end

--**********************************
-- th¥n khí DIYkÛ nång --chü m£t biên thanh Không
--**********************************
function OtherSuperWeapon9_DIYSkill_MainReset()

	-- th¥n khí thanh Không
	OtherSuperWeapon9_DIYSkill_MainResumeWeapon()
	
	-- kÛ nång thanh Không
	OtherSuperWeapon9_DIYSkill_MainResumeSkill()
	
	-- sáp tào thanh Không
	g_OtherSuperWeapon9_DIYSkill_SlotIndex = 0
	for nIndex=1, g_OtherSuperWeapon9_DIYSkill_SlotNum do
		OtherSuperWeapon9_DIYSkill_MainResumeSlot(nIndex)
		-- lña ch÷n thanh Không
		g_OtherSuperWeapon9_DIYSkill_SlotSelect[nIndex]:Hide()
	end
	
end

--**********************************
-- th¥n khí DIYkÛ nång --vû khí thanh Không
--**********************************
function OtherSuperWeapon9_DIYSkill_MainResumeWeapon()
	if g_OtherSuperWeapon9_DIYSkill_WeaponIndex >= 0 then
		-- v§t ph¦m miêu tä
		g_OtherSuperWeapon9_DIYSkill_WeaponText:SetText("#{JXSQ_170829_234}")
		-- ðÕo cø lan
		g_OtherSuperWeapon9_DIYSkill_WeaponSlot:SetActionItem(-1)
		g_OtherSuperWeapon9_DIYSkill_WeaponIndex = -1;
		-- mông h°ng
		g_OtherSuperWeapon9_DIYSkill_WeaponMask:Show()
	end
end

--**********************************
-- th¥n khí DIYkÛ nång --kÛ nång thanh Không
--**********************************
function OtherSuperWeapon9_DIYSkill_MainResumeSkill()

	g_OtherSuperWeapon9_DIYSkill_SkillSlot:SetActionItem(-1)
	g_OtherSuperWeapon9_DIYSkill_SkillMask:Show()
	g_OtherSuperWeapon9_DIYSkill_SkillText:SetText("#{JXSQ_170829_241}")
	
end

--**********************************
-- th¥n khí DIYkÛ nång --sáp tào thanh Không
--**********************************
function OtherSuperWeapon9_DIYSkill_MainResumeSlot(nIndex)

	if nIndex == nil or nIndex <= 0 or nIndex > g_OtherSuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- c¤p b§c tin tÑc che d¤u
	g_OtherSuperWeapon9_DIYSkill_SlotLevel[nIndex]:Hide()
	-- kÛ nång hi®u quä khuông
	g_OtherSuperWeapon9_DIYSkill_SlotButton[nIndex]:SetProperty("NormalImage", "")
	g_OtherSuperWeapon9_DIYSkill_SlotButton[nIndex]:SetToolTip("")
	
	-- sáp tào chßa giäi khóa
	g_OtherSuperWeapon9_DIYSkill_SlotImage[nIndex]:Show()
	-- bi¬u hi®n giäi khóa tin tÑc
	g_OtherSuperWeapon9_DIYSkill_SlotLock[nIndex]:Show()
	if g_OtherSuperWeapon9_DIYSkill_WeaponIndex < 0 then
		g_OtherSuperWeapon9_DIYSkill_SlotLock[nIndex]:SetText("#{JXSQ_170829_241}")
	elseif g_nIsSuperWeapon9 ~= 1 and g_nIsSuperWeaponTopo ~= 1 then
		g_OtherSuperWeapon9_DIYSkill_SlotLock[nIndex]:SetText("#{JXSQ_170829_240}")
	else
		g_OtherSuperWeapon9_DIYSkill_SlotLock[nIndex]:SetText(g_OtherSuperWeapon9_DIYSkill_Data[nIndex].lockText)
	end
		
end
	
--**********************************
-- th¥n khí DIYkÛ nång --ðóng cØa
--**********************************
function OtherSuperWeapon9_DIYSkill_MainButtonClose()
	-- chü trang m£t thanh Không
	OtherSuperWeapon9_DIYSkill_MainReset()
	-- hi®u quä trang m£t thanh Không
	OtherSuperWeapon9_DIYSkill_SkillReset()
end
	
--**********************************
-- th¥n khí DIYkÛ nång --chßa ð¬ vào th¥n khí cam ch¸u trÕng thái
--**********************************
function OtherSuperWeapon9_DIYSkill_MouseRClick()

	-- chü trang m£t thanh Không
	OtherSuperWeapon9_DIYSkill_MainReset()

	-- cam ch¸u bi¬u hi®n kÛ nång hi®u quä A
	OtherSuperWeapon9_DIYSkill_MainButtonSkill(1)
	
end

--**********************************
-- th¥n khí DIYkÛ nång --ð±i m¾i th¥n khí sáp tào
--**********************************
function OtherSuperWeapon9_DIYSkill_MainUpdataWeapon(itemIdx)
	
	local theAction	= EnumAction(0, "targetequip");
	if theAction:GetID() ~= 0 then
		g_OtherSuperWeapon9_DIYSkill_WeaponSlot:SetActionItem(theAction:GetID());
		g_OtherSuperWeapon9_DIYSkill_WeaponIndex = 0
		-- chín tinh
		if g_nIsSuperWeapon9 == 1 then
			-- v§t ph¦m miêu tä
			local EquipName = theAction:GetName()
			if EquipName ~= nil then
				g_OtherSuperWeapon9_DIYSkill_WeaponText:SetText(string.format("#cfff263%s", EquipName))
			end
			-- mông h°ng
			g_OtherSuperWeapon9_DIYSkill_WeaponMask:Hide()
		-- Bát tinh ðµt phá
		elseif g_nIsSuperWeaponTopo == 1 then
			-- v§t ph¦m miêu tä
			local EquipName = theAction:GetName()
			if g_nQual>=1 and g_nQual<=20 then
				g_OtherSuperWeapon9_DIYSkill_WeaponText:SetText(string.format("#cfff263%s (Khí Linh: #G%s #cfff263giai)", EquipName, g_nQual))
			end
			-- mông h°ng
			g_OtherSuperWeapon9_DIYSkill_WeaponMask:Hide()
		-- phi th¥n khí
		else
			-- v§t ph¦m miêu tä
			g_OtherSuperWeapon9_DIYSkill_WeaponText:SetText("#{JXSQ_170829_235}")
			-- mông h°ng
			g_OtherSuperWeapon9_DIYSkill_WeaponMask:Show()
		end
		
		-- ð±i m¾i kÛ nång
		OtherSuperWeapon9_DIYSkill_MainUpdateSkill(theAction:GetDefineID())
		-- ð±i m¾i sáp tào
		OtherSuperWeapon9_DIYSkill_MainUpdateSlots()
	else
		-- m£t biên trùng trí
		OtherSuperWeapon9_DIYSkill_MouseRClick()
	end	
end

--**********************************
-- th¥n khí DIYkÛ nång --ð±i m¾i chü ðµng kÛ nång sáp tào
--**********************************
function OtherSuperWeapon9_DIYSkill_MainUpdateSkill(itemID)

	-- kÛ nång thanh Không
	OtherSuperWeapon9_DIYSkill_MainResumeSkill()
	
	-- chßa trang nh§p th¥n khí
	if g_OtherSuperWeapon9_DIYSkill_WeaponIndex < 0 then
		return
	end
	
	-- nªu có vû khí t¡c bi¬u hi®n cam ch¸u kÛ nång thuyªt minh
	g_OtherSuperWeapon9_DIYSkill_SkillText:SetText("#{JXSQ_170829_240}")

	--chßa kích hoÕt chü ðµng kÛ nång
	local nSkillId = g_SuperWeaponDIYSkillId
	if nSkillId == nil or nSkillId <= 0 then
		return
	end
	
	-- nh§n ðßþc th¥n khí kÛ nång
--	local theActionSkill = EnumAction(itemID , "superweapondiyskill");
--	if theActionSkill:GetID() ~= 0 and nSkillId == theActionSkill:GetDefineID() then
--		g_OtherSuperWeapon9_DIYSkill_SkillSlot:SetActionItem(theActionSkill:GetID());
--		g_OtherSuperWeapon9_DIYSkill_SkillMask:Hide()
--		-- kÛ nång thuyªt minh
--		g_OtherSuperWeapon9_DIYSkill_SkillText:SetText("#{JXSQ_170829_239}")
--	end
end

--**********************************
-- th¥n khí DIYkÛ nång --ð±i m¾i chü ðµng kÛ nång sáp tào
--**********************************
function OtherSuperWeapon9_DIYSkill_MainUpdateSlots()
	-- sáp tào thanh Không
	--g_OtherSuperWeapon9_DIYSkill_SlotIndex = 0
	for nIndex=1, g_OtherSuperWeapon9_DIYSkill_SlotNum do		
		OtherSuperWeapon9_DIYSkill_MainResumeSlot(nIndex)
	end
		
	-- chßa trang nh§p th¥n khí
	if g_OtherSuperWeapon9_DIYSkill_WeaponIndex < 0 then
		return
	end
	
	-- ð±i m¾i sáp tào
	for nIndex=1, g_OtherSuperWeapon9_DIYSkill_SlotNum do			
		OtherSuperWeapon9_DIYSkill_MainUpdateSlot(nIndex)
	end
	
end

--**********************************
-- th¥n khí DIYkÛ nång --ð±i m¾i chü ðµng kÛ nång sáp tào
--**********************************
function OtherSuperWeapon9_DIYSkill_MainUpdateSlot(nIndex)

	-- chßa ð¬ vào th¥n khí
	if g_OtherSuperWeapon9_DIYSkill_WeaponIndex < 0 then
		return
	end
	
	-- tham s¯ không ðúng
	if nIndex == nil or nIndex <= 0 or nIndex > g_OtherSuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- nh§n ðßþc trß¾c m£t sáp tào c¤p b§c
	local slotLevel = g_SuperWeaponDIYSkillSlotLevel[nIndex]
	if slotLevel == nil or slotLevel < 0 then
		return
	end
	
	-- chßa giäi khóa
	if slotLevel == 0 then
		return
	end
	
	-- phía dß¾i là ðã giäi khóa bi¬u hi®n ~~~

	-- sáp tào giäi khóa
	g_OtherSuperWeapon9_DIYSkill_SlotImage[nIndex]:Hide()
	
	-- che d¤u giäi khóa tin tÑc
	g_OtherSuperWeapon9_DIYSkill_SlotLock[nIndex]:Hide()	
	
	-- c¤p b§c tin tÑc bi¬u hi®n
	g_OtherSuperWeapon9_DIYSkill_SlotLevel[nIndex]:Show()
	g_OtherSuperWeapon9_DIYSkill_SlotLevel[nIndex]:SetText(string.format("#cfff263C¤p: %s/10", slotLevel))
	
	-- tên tin tÑc bi¬u hi®n
	--g_OtherSuperWeapon9_DIYSkill_SlotSkill[nIndex]:SetText("")
	
	-- kÛ nång hi®u quä bi¬u hi®n
	g_OtherSuperWeapon9_DIYSkill_SlotButton[nIndex]:SetProperty("NormalImage", "")
	local tip = string.format("#GNh¤p#Y ð¬ xem hi®u quä Khí H°n #G%s#Y · bên phäi, có th¬ ch÷n #GKhí H°n#Y nÕp vào #GH°n V¸#Y tß½ng Ñng.", g_OtherSuperWeapon9_DIYSkill_Data[nIndex].nameText)
	g_OtherSuperWeapon9_DIYSkill_SlotButton[nIndex]:SetToolTip("")
			
	-- kÛ nång hi®u quä khuông	
	local slotType = g_nSkill[nIndex][1]
	local skillName = g_nSlotsIcons[nIndex][slotType][1]
	local iconName = g_nSlotsIcons[nIndex][slotType][2]
	if skillName ~= nil and iconName ~= nil and slotType ~= nil then
	   g_OtherSuperWeapon9_DIYSkill_SlotButton[nIndex]:SetProperty("NormalImage",iconName)
    else
	   g_OtherSuperWeapon9_DIYSkill_SlotButton[nIndex]:SetProperty("NormalImage","")
    end
end

--**********************************
-- th¥n khí DIYkÛ nång --sáp tào lña ch÷n
--**********************************
function OtherSuperWeapon9_DIYSkill_MainButtonSkill(nIndex)

	if nIndex == nil or nIndex <= 0 or nIndex > g_OtherSuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- l£p lÕi ði¬m ðánh cùng cái sáp tào t¡c không h« näy sinh cái m¾i, nªu nghî mu¯n trùng loát có th¬ ðem g_OtherSuperWeapon9_DIYSkill_SlotIndextrùng trí
	if g_OtherSuperWeapon9_DIYSkill_SlotIndex == nIndex then
		return			 
	end
	
	-- xóa bö l¥n trß¾c lña ch÷n trÕng thái
	if g_OtherSuperWeapon9_DIYSkill_SlotIndex > 0 and g_OtherSuperWeapon9_DIYSkill_SlotIndex <= g_OtherSuperWeapon9_DIYSkill_SlotNum then
		g_OtherSuperWeapon9_DIYSkill_SlotSelect[g_OtherSuperWeapon9_DIYSkill_SlotIndex]:Hide()
	end
	
	-- bän ghi chép trß¾c m£t lña ch÷n sáp tào
	g_OtherSuperWeapon9_DIYSkill_SlotIndex = nIndex
	g_OtherSuperWeapon9_DIYSkill_SlotSelect[g_OtherSuperWeapon9_DIYSkill_SlotIndex]:Show()
	
	-- näy sinh cái m¾i m£t biên nµi dung
	g_OtherSuperWeapon9_DIYSkill_ImpactIndex = 0--??????????????
	OtherSuperWeapon9_DIYSkill_SkillUpdate()

end

--**********************************
-- th¥n khí DIYkÛ nång --cø th¬ hi®u quä trang m£t --thanh Không
--**********************************
function OtherSuperWeapon9_DIYSkill_SkillReset()

	-- tiêu ð«
	g_OtherSuperWeapon9_DIYSkill_ImpactTitle:SetText("")	
	-- hi®u quä tên
	g_OtherSuperWeapon9_DIYSkill_ImpactName:SetText("")
	-- hi®u quä miêu tä
	g_OtherSuperWeapon9_DIYSkill_ImpactIntro:SetText("")
	-- hi®u quä tiêu hao
	--g_OtherSuperWeapon9_DIYSkill_ImpactCost:SetText("")
	
	-- hi®u quä ð° tiêu b¯i cänh
	for nSlotIndex=1, g_OtherSuperWeapon9_DIYSkill_SlotNum do
		g_OtherSuperWeapon9_DIYSkill_ImpactBK[nSlotIndex]:Hide()
	end
	
	-- hi®u quä li®t bi¬u tr¸ s¯
	for nIndex=1, g_OtherSuperWeapon9_DIYSkill_ImpactNum do	
		g_OtherSuperWeapon9_DIYSkill_ImpactId[nIndex] = 0		
	end
	
	-- lßþng biªn ð±i
	g_OtherSuperWeapon9_DIYSkill_SlotIndex = 0 
	g_OtherSuperWeapon9_DIYSkill_ImpactIndex = 0
	g_OtherSuperWeapon9_DIYSkill_EmbedImpactId = 0
	
end

--**********************************
-- th¥n khí DIYkÛ nång --cø th¬ hi®u quä trang m£t --hi®u quä thanh Không
--**********************************
function OtherSuperWeapon9_DIYSkill_SkillResumeImpact(nIndex)

	if g_OtherSuperWeapon9_DIYSkill_SlotIndex <= 0 or g_OtherSuperWeapon9_DIYSkill_SlotIndex > g_OtherSuperWeapon9_DIYSkill_SlotNum then
		return
	end
		
	if nIndex == nil or nIndex <= 0 or nIndex > g_OtherSuperWeapon9_DIYSkill_ImpactNum then
		return 
	end
	
	-- hi®u quä
	g_OtherSuperWeapon9_DIYSkill_ImpactIcon[g_OtherSuperWeapon9_DIYSkill_SlotIndex][nIndex]:SetProperty("NormalImage", "")
	g_OtherSuperWeapon9_DIYSkill_ImpactIcon[g_OtherSuperWeapon9_DIYSkill_SlotIndex][nIndex]:SetToolTip("")
	g_OtherSuperWeapon9_DIYSkill_ImpactAnimate[g_OtherSuperWeapon9_DIYSkill_SlotIndex][nIndex]:Hide()
	g_OtherSuperWeapon9_DIYSkill_ImpactMask[g_OtherSuperWeapon9_DIYSkill_SlotIndex][nIndex]:Hide()

end

--**********************************
-- th¥n khí DIYkÛ nång --cø th¬ hi®u quä trang m£t --ð±i m¾i
--**********************************
function OtherSuperWeapon9_DIYSkill_SkillUpdate()

	if g_OtherSuperWeapon9_DIYSkill_SlotIndex <= 0 or g_OtherSuperWeapon9_DIYSkill_SlotIndex > g_OtherSuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- tiêu ð«
	g_OtherSuperWeapon9_DIYSkill_ImpactTitle:SetText(g_OtherSuperWeapon9_DIYSkill_Data[g_OtherSuperWeapon9_DIYSkill_SlotIndex].title)
	
	-- che d¤u b¯i cänh ð°
	for nSlotIndex=1, g_OtherSuperWeapon9_DIYSkill_SlotNum do	
		g_OtherSuperWeapon9_DIYSkill_ImpactBK[nSlotIndex]:Hide()
	end	
	 
	-- hi®u quä khuông thanh Không
	g_OtherSuperWeapon9_DIYSkill_ImpactBK[g_OtherSuperWeapon9_DIYSkill_SlotIndex]:Show()
	for nIndex=1, g_OtherSuperWeapon9_DIYSkill_ImpactNum do
		OtherSuperWeapon9_DIYSkill_SkillResumeImpact(nIndex)		
		g_OtherSuperWeapon9_DIYSkill_ImpactId[nIndex] = 0
	end
	
	-- nh§n ðßþc sáp tào c¤p b§c, kh¯ng chª cø th¬ hi®u quä tr¸ s¯ bi¬u hi®n
	local slotLevel = 0
	if g_OtherSuperWeapon9_DIYSkill_WeaponIndex >= 0 then
		slotLevel = g_SuperWeaponDIYSkillSlotLevel[g_OtherSuperWeapon9_DIYSkill_SlotIndex]
		
	end
	if slotLevel == nil or slotLevel <= 0 then
		slotLevel = 1
	end
	
	-- bi¬u hi®n t¤t cä hi®u quä
	local curIndex = 1
	for nId = 1, g_OtherSuperWeapon9_DIYSkill_ImpactNum * g_OtherSuperWeapon9_DIYSkill_SlotNum do	
		local Data1 = math.floor((nId+3)/4)
        local Data2 = nId - (Data1-1) * 4
        if Data1 == g_OtherSuperWeapon9_DIYSkill_SlotIndex then
			local curIcon = g_nSlotsIcons[Data1][Data2][2]
			g_OtherSuperWeapon9_DIYSkill_ImpactIcon[g_OtherSuperWeapon9_DIYSkill_SlotIndex][Data2]:SetProperty("NormalImage",curIcon)
			local skillName = g_nSlotsIcons[Data1][Data2][1]
			g_OtherSuperWeapon9_DIYSkill_ImpactIcon[g_OtherSuperWeapon9_DIYSkill_SlotIndex][Data2]:SetToolTip(skillName)
            if g_nSkill[g_OtherSuperWeapon9_DIYSkill_SlotIndex][1] == Data2 then 
--                g_SuperWeapon9_DIYSkill_ImpactMask[g_OtherSuperWeapon9_DIYSkill_SlotIndex][Data2]:Show()
            end
			g_OtherSuperWeapon9_DIYSkill_ImpactId[curIndex] = nId
			curIndex = curIndex + 1
        end
	end	
	-- thiªt trí cam ch¸u lña ch÷n
	g_OtherSuperWeapon9_DIYSkill_EmbedImpactId = 0
	local nImpactId = g_nSkill[g_OtherSuperWeapon9_DIYSkill_SlotIndex][1]
	if nImpactId ~= nil and nImpactId > 0 then
		-- lña ch÷n ðßþc khäm nµi dung
		for i=1, g_OtherSuperWeapon9_DIYSkill_ImpactNum do
			if g_OtherSuperWeapon9_DIYSkill_ImpactId[i] == nImpactId then
				-- bän ghi chép ðßþc khäm s¯ li®u
				g_OtherSuperWeapon9_DIYSkill_EmbedImpactId = nImpactId
				-- bi¬u hi®n SÑ Døng Trung ð° tiêu
				g_OtherSuperWeapon9_DIYSkill_ImpactMask[g_OtherSuperWeapon9_DIYSkill_SlotIndex][i]:Show()
				-- thiªt trí trß¾c m£t lña ch÷n hÕng
				if g_OtherSuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_OtherSuperWeapon9_DIYSkill_ImpactIndex > g_OtherSuperWeapon9_DIYSkill_ImpactNum then
					g_OtherSuperWeapon9_DIYSkill_ImpactIndex = i
				end
				break
			end
		end
	end
		
	-- không t°n tÕi SÑ Døng Trung, t¡c cam ch¸u lña ch÷n ngß¶i thÑ nh¤t
	if g_OtherSuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_OtherSuperWeapon9_DIYSkill_ImpactIndex > g_OtherSuperWeapon9_DIYSkill_ImpactNum then
		g_OtherSuperWeapon9_DIYSkill_ImpactIndex = 1
	end
	if g_OtherSuperWeapon9_DIYSkill_ImpactId[g_OtherSuperWeapon9_DIYSkill_ImpactIndex] > 0 then
		g_OtherSuperWeapon9_DIYSkill_ImpactAnimate[g_OtherSuperWeapon9_DIYSkill_SlotIndex][g_OtherSuperWeapon9_DIYSkill_ImpactIndex]:Show()
	end
	
	-- ð±i m¾i trß¾c m£t lña ch÷n hi®u quä cø th¬ tin tÑc
	OtherSuperWeapon9_DIYSkill_SkillUpdateInfo()
		
end

--**********************************
-- th¥n khí DIYkÛ nång --cø th¬ hi®u quä trang m£t --ð±i m¾i trß¾c m£t lña ch÷n hi®u quä cø th¬ tin tÑc
--**********************************
function OtherSuperWeapon9_DIYSkill_SkillUpdateInfo()

	-- hi®u quä tên
	g_OtherSuperWeapon9_DIYSkill_ImpactName:SetText("")
	-- hi®u quä miêu tä
	g_OtherSuperWeapon9_DIYSkill_ImpactIntro:SetText("")

	-- trß¾c m£t ch÷n hÕng
	if g_OtherSuperWeapon9_DIYSkill_SlotIndex <= 0 or g_OtherSuperWeapon9_DIYSkill_SlotIndex > g_OtherSuperWeapon9_DIYSkill_SlotNum then
		return
	end
	if g_OtherSuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_OtherSuperWeapon9_DIYSkill_ImpactIndex > g_OtherSuperWeapon9_DIYSkill_ImpactNum then
		return
	end
	
	-- lña ch÷n hi®u quä id
	local nImpactId = g_OtherSuperWeapon9_DIYSkill_ImpactId[g_OtherSuperWeapon9_DIYSkill_ImpactIndex]
	if nImpactId == nil or nImpactId <= 0 then
		return
	end
		
	-- nh§n ðßþc sáp tào c¤p b§c, kh¯ng chª cø th¬ hi®u quä tr¸ s¯ bi¬u hi®n
	local slotLevel = 0
	if g_OtherSuperWeapon9_DIYSkill_WeaponIndex > 0 then
        if g_OtherSuperWeapon9_DIYSkill_ImpactIndex == g_nSkill[g_OtherSuperWeapon9_DIYSkill_SlotIndex][1] then
            slotLevel = g_nSkill[g_OtherSuperWeapon9_DIYSkill_SlotIndex][2]
        else
	        slotLevel = 1
        end
    else
	    slotLevel = 1
    end
	
	-- tên
	local skillName = g_nSlotsIcons[g_OtherSuperWeapon9_DIYSkill_SlotIndex][g_OtherSuperWeapon9_DIYSkill_ImpactIndex][1]
	if skillName ~= nil then
		g_OtherSuperWeapon9_DIYSkill_ImpactName:SetText(string.format("#cfff263LoÕi Khí H°n: #W%s", skillName))
	else
		g_OtherSuperWeapon9_DIYSkill_ImpactName:SetText("")
	end

	-- miêu tä
	local skillDesc = ZXWX_Skill[g_OtherSuperWeapon9_DIYSkill_SlotIndex][g_OtherSuperWeapon9_DIYSkill_ImpactIndex][slotLevel]
	if skillDesc ~= nil then
		g_OtherSuperWeapon9_DIYSkill_ImpactIntro:SetText(string.format("#cfff263Hi®u quä Khí H°n: #W%s", skillDesc))
	else
		g_OtherSuperWeapon9_DIYSkill_ImpactIntro:SetText("")
	end
end

--**********************************
-- th¥n khí DIYkÛ nång --cø th¬ hi®u quä trang m£t --lña ch÷n hÕng nh¤t
--**********************************
function OtherSuperWeapon9_DIYSkill_SkillButtonSelect(nIndex)

	if g_OtherSuperWeapon9_DIYSkill_SlotIndex <= 0 or g_OtherSuperWeapon9_DIYSkill_SlotIndex > g_OtherSuperWeapon9_DIYSkill_SlotNum then
		return
	end
	if nIndex == nil or nIndex <= 0 or nIndex > g_OtherSuperWeapon9_DIYSkill_ImpactNum then
		return 
	end

	-- xóa bö l¥n trß¾c trÕng thái
	if g_OtherSuperWeapon9_DIYSkill_ImpactIndex > 0 and g_OtherSuperWeapon9_DIYSkill_ImpactIndex <= g_OtherSuperWeapon9_DIYSkill_ImpactNum then
		g_OtherSuperWeapon9_DIYSkill_ImpactAnimate[g_OtherSuperWeapon9_DIYSkill_SlotIndex][g_OtherSuperWeapon9_DIYSkill_ImpactIndex]:Hide()
	end

	-- bän ghi chép ch÷n hÕng
	g_OtherSuperWeapon9_DIYSkill_ImpactIndex = nIndex
	
	-- thiªt trí bän thÑ trÕng thái
	if g_OtherSuperWeapon9_DIYSkill_ImpactId[g_OtherSuperWeapon9_DIYSkill_ImpactIndex] > 0 then
		g_OtherSuperWeapon9_DIYSkill_ImpactAnimate[g_OtherSuperWeapon9_DIYSkill_SlotIndex][g_OtherSuperWeapon9_DIYSkill_ImpactIndex]:Show()
	end
	
	-- ð±i m¾i trß¾c m£t lña ch÷n hi®u quä cø th¬ tin tÑc
	OtherSuperWeapon9_DIYSkill_SkillUpdateInfo()
	
end

-- ðóng cØa
function OtherSuperWeapon9_DIYSkill_CloseFunction()
	this:Hide()
end

--trang b¸
function OtherSuperWeapon9_DIYSkill_SelfEquip_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201810071)
   this:Hide()
end

--tß li®u
function OtherSuperWeapon9_DIYSkill_SelfData_Switch()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("other")
	OtherSuperWeapon9_DIYSkill_CloseFunction();
end

--trân thú
function OtherSuperWeapon9_DIYSkill_Pet_Switch()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPetFrame("other");
	OtherSuperWeapon9_DIYSkill_CloseFunction();
end
--ðÑa con
function OtherSuperWeapon9_DIYSkill_Infant_Switch()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",89014543)
	this:Hide()
end
--võ h°n
function OtherSuperWeapon9_DIYSkill_Wuhun_Switch()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenOtherWuhun();
	this:Hide()
end

--bí t¸ch
function OtherSuperWeapon9_DIYSkill_Miji_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201304023)
	this:Hide()
end

--chân nguyên
function OtherSuperWeapon9_DIYSkill_ZhenYuan_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",1000000092)
	this:Hide()
end

--kinh mÕch
function OtherSuperWeapon9_DIYSkill_JingMai_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019012102)
	this:Hide()
end

--Th¥n Ðïnh
function OtherSuperWeapon9_DIYSkill_ShenDing_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	local nLevel = CachedTarget:GetData("LEVEL",1);
	if nLevel == nil or nLevel < 15 then
		PushDebugMessage( "#{XLDL_140606_63}" );
	else
		PushEvent("UI_COMMAND",1000000086)
		this:Hide()
	end	
end

function OtherSuperWeapon9_DIYSkill_OpenBaoJian()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",1000000083)
	this:Hide()
end
function OtherSuperWeapon9_DIYSkill_JueWei_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022031381);
	this:Hide()
end
function OtherSuperWeapon9_DIYSkill_OpenWuYi()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019012005)
	this:Hide()
end

function OtherSuperWeapon9_DIYSkill_OpenShenQi()
end

--kÜ th×a
function OtherSuperWeapon9_DIYSkill_OtherArmor_Page_Switch()
	Variable:SetVariable("OtherUnionPos", OtherSuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110901)
	this:Hide()
end
----------------------------------------------
-- [2017Q3] chín tinh th¥n khí thång tinh thiªt kª
-- th¥n khí DIYkÛ nång hi®u quä NgoÕn pháp quy t¡c
-- Tân th¥n khí kÛ nång hi®u quä ph¯i trí m£t biên
-- ****tìm tòi m¤u ch¯t tñ: Th¥n khí DIYkÛ nång  DIYSkill
-- !!!reloadscript =SuperWeapon9_DIYSkill
----------------------------------------------

-- cØa s± v¸ trí
local g_SuperWeapon9_DIYSkill_UnifiedPosition

-- th¥n khí
local g_SuperWeapon9_DIYSkill_WeaponText
local g_SuperWeapon9_DIYSkill_WeaponSlot
local g_SuperWeapon9_DIYSkill_WeaponIndex = -1
local g_SuperWeapon9_DIYSkill_WeaponMask

-- kÛ nång
local g_SuperWeapon9_DIYSkill_SkillSlot
local g_SuperWeapon9_DIYSkill_SkillMask
local g_SuperWeapon9_DIYSkill_SkillText

-- sáp tào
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

-- hi®u quä trang m£t
local g_SuperWeapon9_DIYSkill_ImpactTitle
local g_SuperWeapon9_DIYSkill_ImpactButton
local g_SuperWeapon9_DIYSkill_ImpactName
local g_SuperWeapon9_DIYSkill_ImpactIntro
--local g_SuperWeapon9_DIYSkill_ImpactCost
local g_SuperWeapon9_DIYSkill_ImpactBK = {}

-- cø th¬ hi®u quä
local g_SuperWeapon9_DIYSkill_ImpactNum = 4
local g_SuperWeapon9_DIYSkill_ImpactIcon = {}
local g_SuperWeapon9_DIYSkill_ImpactAnimate = {}
local g_SuperWeapon9_DIYSkill_ImpactMask={}
-- trß¾c m£t hi®u quä li®t bi¬u cø th¬ tr¸ s¯
local g_SuperWeapon9_DIYSkill_ImpactId = {0,0,0,0}

-- trß¾c m¡t con m· ra 12 cái
--local g_SuperWeapon9_DIYSkill_ImpactMF = {1835,1836,1837,1838,1839,1840,1841,1842,1843,1844,1845,1846,1847,1848,1849}
local g_SuperWeapon9_DIYSkill_ImpactMFBegin = 1835

-- hi®u quä trang m£t dùng
local g_SuperWeapon9_DIYSkill_SlotIndex = 0 
local g_SuperWeapon9_DIYSkill_ImpactIndex = 0
local g_SuperWeapon9_DIYSkill_EmbedImpactId = 0

-- vû khí tß½ng quan tin tÑc
local g_nIsSuperWeapon9 = 0
local g_nIsSuperWeaponTopo = 0
local g_nQual = 0
local g_SuperWeaponDIYSkillId = 0
local g_SuperWeaponDIYSkillSlotLevel = {0,0,0}

--chuyên døng v§t ph¦m
local MHYNum = 0
local DHYNum = 0
local THYNum = 0

-- r¶i xa npcðóng cØa
local MAX_OBJ_DISTANCE = 3.0
local g_ObjCared = -1
local g_TargetServerID = -1
local g_check = 0

-- bi¬u hi®n s¯ li®u
local g_SuperWeapon9_DIYSkill_Data = 
{
	[1] = { itemId = 38002040, bindId = 38002041, nameText = "#{JXSQ_170804_67}", lockText = "#{JXSQ_170804_70}", title = "#{JXSQ_170804_92}", costText = "#cfff263M®nh H°n Ng÷c c¥n ð¬ kích hoÕt: %s", itemText = "#cfff263M®nh H°n Ng÷c ðang có: #G%s", itemTextRed = "#cfff263M®nh H°n Ng÷c ðang có: #cff0000%s", itemTip = "#{JXSQ_170829_219}", levelTip = "#YNâng lên c¤p tiªp theo c¥n #G%s#Y #GM®nh H°n Ng÷c", },
	[2] = { itemId = 38002042, bindId = 38002043, nameText = "#{JXSQ_170804_68}", lockText = "#{JXSQ_170804_71}", title = "#{JXSQ_170804_93}", costText = "#cfff263Ð¸a H°n Ng÷c c¥n ð¬ kích hoÕt: %s", itemText = "#cfff263Ð¸a H°n Ng÷c ðang có: #G%s", itemTextRed = "#cfff263Ð¸a H°n Ng÷c ðang có: #cff0000%s", itemTip = "#{JXSQ_170829_220}", levelTip = "#YNâng lên c¤p tiªp theo c¥n #G%s#Y #GÐ¸a H°n Ng÷c#Y, và c¤p không ðßþc cao h½n c¤p M®nh H°n V¸.", },
	[3] = { itemId = 38002044, bindId = 38002045, nameText = "#{JXSQ_170804_69}", lockText = "#{JXSQ_170804_72}", title = "#{JXSQ_170804_94}", costText = "#cfff263Thiên H°n Ng÷c c¥n ð¬ kích hoÕt: %s", itemText = "#cfff263Thiên H°n Ng÷c ðang có: #G%s", itemTextRed = "#cfff263Thiên H°n Ng÷c ðang có: #cff0000%s", itemTip = "#{JXSQ_170829_221}", levelTip = "#YNâng lên c¤p tiªp theo c¥n #G%s#Y #GThiên H°n Ng÷c#Y, và c¤p không ðßþc cao h½n c¤p Ð¸a H°n V¸.", },
}

--kÛ nång s¯ li®u
local g_nSkill ={
	{0,0},
	{0,0},
	{0,0},
}

--kh±ng v¸ kÛ nång
g_nSlotsIcons = {
{{"M®nh H°n - Bång","set:FightSkillSuperWeapon1 image:FightSkillSuperWeapon1_4"},
{"M®nh H°n - Höa","set:FightSkillSuperWeapon1 image:FightSkillSuperWeapon1_3"},
{"M®nh H°n - Huy«n","set:FightSkillSuperWeapon1 image:FightSkillSuperWeapon1_2"},
{"M®nh H°n - Ðµc","set:FightSkillSuperWeapon1 image:FightSkillSuperWeapon1_1"}},
{{"Ð¸a H°n - Bång","set:FightSkillSuperWeapon1 image:FightSkillSuperWeapon1_8"},
{"Ð¸a H°n - Höa","set:FightSkillSuperWeapon1 image:FightSkillSuperWeapon1_6"},
{"Ð¸a H°n - Huy«n","set:FightSkillSuperWeapon1 image:FightSkillSuperWeapon1_5"},
{"Ð¸a H°n - Ðµc","set:FightSkillSuperWeapon1 image:FightSkillSuperWeapon1_7"}},
{{"Thiên H°n - Bång","set:FightSkillSuperWeapon1 image:FightSkillSuperWeapon1_12"},
{"Thiên H°n - Höa","set:FightSkillSuperWeapon1 image:FightSkillSuperWeapon1_11"},
{"Thiên H°n - Huy«n","set:FightSkillSuperWeapon1 image:FightSkillSuperWeapon1_10"},
{"Thiên H°n - Ðµc","set:FightSkillSuperWeapon1 image:FightSkillSuperWeapon1_9"}},}

-- ðßþc khäm cái nút cd
local g_SuperWeapon9_DIYSkill_Cooldown = 3*1000		--3s????
local g_SuperWeapon9_DIYSkill_InCooldown = 0			--?????

-- kÛ nång thuyªt minh
ZXWX_Skill={}
ZXWX_Skill[1]={{"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF00500#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF00600#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF00600#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF00740#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF00740#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF00920#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF00920#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF001140#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF001140#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF001410#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF001410#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF001730#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF001730#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF002100#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF002100#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF002520#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF002520#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF003000#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Bång công#cFFFFFF tång #c54FF003000#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF ðã #c54FF00ðÕt c¤p t¯i ða#cFFFFFF)"},

{"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF00500#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF00600#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF00600#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF00740#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF00740#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF00920#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF00920#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF001140#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF001140#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF001410#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF001410#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF001730#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF001730#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF002100#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF002100#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF002520#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF002520#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF003000#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Höa công#cFFFFFF tång #c54FF003000#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF ðã #c54FF00ðÕt c¤p t¯i ða#cFFFFFF)"},

{"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF00500#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF00600#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF00600#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF00740#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF00740#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF00920#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF00920#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF001140#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF001140#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF001410#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF001410#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF001730#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF001730#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF002100#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF002100#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF002520#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF002520#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF003000#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Huy«n công#cFFFFFF tång #c54FF003000#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF ðã #c54FF00ðÕt c¤p t¯i ða#cFFFFFF)"},

{"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF00500#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF00600#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF00600#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF00740#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF00740#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF00920#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF00920#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF001140#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF001140#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF001410#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF001410#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF001730#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF001730#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF002100#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF002100#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF002520#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF002520#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF003000#cFFFFFF ði¬m)",
"#cFFFFFFSau khi nÕp vào #cFFF263M®nh H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263sát thß½ng Ðµc công#cFFFFFF tång #c54FF003000#cFFFFFF ði¬m (#cFFF263M®nh H°n V¸#cFFFFFF ðã #c54FF00ðÕt c¤p t¯i ða#cFFFFFF)"}}
		
ZXWX_Skill[2]={{"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF008#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0012#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0012#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0016#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0016#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0021#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0021#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0026#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0026#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0032#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0032#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0038#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0038#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0045#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0045#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0052#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0052#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0060#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Bång#cFFFFFF tång #c54FF0060#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF ðã #c54FF00ðÕt c¤p t¯i ða#cFFFFFF)"},

{"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF008#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0012#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0012#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0016#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0016#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0021#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0021#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0026#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0026#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0032#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0032#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0038#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0038#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0045#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0045#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0039#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0052#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0052#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Höa#cFFFFFF tång #c54FF0060#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF ðã #c54FF00ðÕt c¤p t¯i ða#cFFFFFF)"},

{"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF008#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0012#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0012#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0016#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0016#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0021#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0021#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0026#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0026#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0032#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0032#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0038#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0038#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0045#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0045#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0052#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0052#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0060#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Huy«n#cFFFFFF tång #c54FF0060#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF ðã #c54FF00ðÕt c¤p t¯i ða#cFFFFFF)"},

{"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF008#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0012#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0012#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0016#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0016#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0021#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0021#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0026#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0026#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0032#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0032#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0038#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0038#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0045#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0045#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0052#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0052#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0060#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Ð¸a H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm kháng Ðµc#cFFFFFF tång #c54FF0060#cFFFFFF ði¬m, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Ð¸a H°n V¸#cFFFFFF ðã #c54FF00ðÕt c¤p t¯i ða#cFFFFFF)"}}
		
ZXWX_Skill[3]={{"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF001%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF002%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF002%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF003%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF003%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF004%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF004%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF005%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF005%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF006%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF006%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF007%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF007%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF008%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF008%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF009%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF009%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF0010%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Bång#cFFFFFF tång #c54FF0010%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF ðã #c54FF00ðÕt c¤p t¯i ða#cFFFFFF)"},

{"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF001%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF002%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF002%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF003%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF003%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF004%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF004%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF005%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF005%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF006%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF006%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF007%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF007%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF008%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF008%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF009%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF009%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF0010%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Höa#cFFFFFF tång #c54FF0010%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF ðã #c54FF00ðÕt c¤p t¯i ða#cFFFFFF)"},

{"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF001%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF002%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF002%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF003%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF003%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF004%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF004%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF005%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF005%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF006%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF006%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF007%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF007%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF008%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF008%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF009%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF009%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF0010%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Huy«n#cFFFFFF tång #c54FF0010%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF ðã #c54FF00ðÕt c¤p t¯i ða#cFFFFFF)"},

{"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF001%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF002%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF002%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF003%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF003%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF004%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF004%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF005%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF005%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF006%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF006%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF007%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF007%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF008%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF008%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF009%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF009%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF lên c¤p tiªp theo, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF0010%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây)",
"#cFFFFFFSau khi nÕp vào #cFFF263Thiên H°n V¸#cFFFFFF, khi dùng kÛ nång Tru Tiên VÕn Tßþng, #cFFF263giäm gi¾i hÕn kháng Ðµc#cFFFFFF tång #c54FF0010%#cFFFFFF, kéo dài #c54FF005#cFFFFFF giây (#cFFF263Thiên H°n V¸#cFFFFFF ðã #c54FF00ðÕt c¤p t¯i ða#cFFFFFF)"}}


--**********************************
-- th¥n khí DIYkÛ nång --PreLoad
--**********************************
function SuperWeapon9_DIYSkill_PreLoad()

	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("PACKAGE_ITEM_CHANGED",false)--????
	this:RegisterEvent("REFRESH_EQUIP");--????
	this:RegisterEvent("ADJEST_UI_POS",false);
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);	--	??????
	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK");		--??
	this:RegisterEvent("TOGGLE_UPDATE_INFANT"); --????? ??????
	this:RegisterEvent("FINISH_MISSION");
	this:RegisterEvent("UPDATE_ACTION");
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)
end

--**********************************
-- th¥n khí DIYkÛ nång --OnLoad
--**********************************
function SuperWeapon9_DIYSkill_OnLoad()

	-- chü trang m£t
	-- [v§t ph¦m miêu tä]
	g_SuperWeapon9_DIYSkill_WeaponText = SuperWeapon9_DIYSkill_MainFrame_Text1
	-- [tay nãi v§t ph¦m]
	g_SuperWeapon9_DIYSkill_WeaponSlot = SuperWeapon9_DIYSkill_MainFrame_Item
	-- [v§t ph¦m lan]
	g_SuperWeapon9_DIYSkill_WeaponMask = SuperWeapon9_DIYSkill_MainFrame_Item_Mask
	-- [kÛ nång lan]
	g_SuperWeapon9_DIYSkill_SkillSlot = SuperWeapon9_DIYSkill_MainFrame_Skill
	-- [kÛ nång lan mông h°ng]
	g_SuperWeapon9_DIYSkill_SkillMask = SuperWeapon9_DIYSkill_MainFrame_Skill_Feng
	-- [kÛ nång miêu tä]
	g_SuperWeapon9_DIYSkill_SkillText = SuperWeapon9_DIYSkill_MainFrame_Skill_text
	-- [sáp tào ð° tiêu]
	g_SuperWeapon9_DIYSkill_SlotButton[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_Skill
	g_SuperWeapon9_DIYSkill_SlotButton[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_Skill
	g_SuperWeapon9_DIYSkill_SlotButton[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_Skill	
	-- [sáp tào chßa giäi khóa hình änh]
	g_SuperWeapon9_DIYSkill_SlotImage[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_SkillLocked
	g_SuperWeapon9_DIYSkill_SlotImage[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_SkillLocked
	g_SuperWeapon9_DIYSkill_SlotImage[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_SkillLocked	
	-- [sáp tào c¤p b§c]
	g_SuperWeapon9_DIYSkill_SlotLevel[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_Level
	g_SuperWeapon9_DIYSkill_SlotLevel[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_Level
	g_SuperWeapon9_DIYSkill_SlotLevel[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_Level	
	-- [sáp tào ðßþc khäm kÛ nång tên]
	--g_SuperWeapon9_DIYSkill_SlotSkill[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_SkillName
	--g_SuperWeapon9_DIYSkill_SlotSkill[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_SkillName
	--g_SuperWeapon9_DIYSkill_SlotSkill[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_SkillName	
	-- [sáp tào chßa giäi khóa vån tñ]
	g_SuperWeapon9_DIYSkill_SlotLock[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_Locked
	g_SuperWeapon9_DIYSkill_SlotLock[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_Locked
	g_SuperWeapon9_DIYSkill_SlotLock[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_Locked
	-- [sáp tào thång c¤p cái nút]
	g_SuperWeapon9_DIYSkill_SlotLevelup[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_LevelUp
	g_SuperWeapon9_DIYSkill_SlotLevelup[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_LevelUp
	g_SuperWeapon9_DIYSkill_SlotLevelup[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_LevelUp
	-- [sáp tào lña ch÷n khuông]
	g_SuperWeapon9_DIYSkill_SlotSelect[1] = SuperWeapon9_DIYSkill_MainFrame_Slot1_Selected
	g_SuperWeapon9_DIYSkill_SlotSelect[2] = SuperWeapon9_DIYSkill_MainFrame_Slot2_Selected
	g_SuperWeapon9_DIYSkill_SlotSelect[3] = SuperWeapon9_DIYSkill_MainFrame_Slot3_Selected
	-- [ðÕo cø s¯ lßþng]
	g_SuperWeapon9_DIYSkill_ImpactItem[1] = SuperWeapon9_DIYSkill_SkillFrame_HaveItem1
	g_SuperWeapon9_DIYSkill_ImpactItem[2] = SuperWeapon9_DIYSkill_SkillFrame_HaveItem2
	g_SuperWeapon9_DIYSkill_ImpactItem[3] = SuperWeapon9_DIYSkill_SkillFrame_HaveItem3
	
	-- hi®u quä trang m£t
	-- [tiêu ð«]
	g_SuperWeapon9_DIYSkill_ImpactTitle = SuperWeapon9_DIYSkill_SkillFrame_title
	-- [xác nh§n cái nút]
	g_SuperWeapon9_DIYSkill_ImpactButton = SuperWeapon9_DIYSkill_SkillFrame_buy	
	-- [hi®u quä tên]
	g_SuperWeapon9_DIYSkill_ImpactName = SuperWeapon9_DIYSkill_SkillFrame_Name
	-- [hi®u quä miêu tä]
	g_SuperWeapon9_DIYSkill_ImpactIntro = SuperWeapon9_DIYSkill_SkillFrame_Intro
	-- [hi®u quä tiêu hao]
	--g_SuperWeapon9_DIYSkill_ImpactCost = SuperWeapon9_DIYSkill_SkillFrame_Text
	
	-- [hi®u quä b¯i cänh ð°]
	g_SuperWeapon9_DIYSkill_ImpactBK = 
	{
		SuperWeapon9_DIYSkill_SkillFrame1_BK, SuperWeapon9_DIYSkill_SkillFrame2_BK, SuperWeapon9_DIYSkill_SkillFrame3_BK,
	}
	-- [hi®u quä ð° tiêu]
	g_SuperWeapon9_DIYSkill_ImpactIcon =
	{
		{SuperWeapon9_DIYSkill_SkillFrame1_Skill1_icon,SuperWeapon9_DIYSkill_SkillFrame1_Skill2_icon,SuperWeapon9_DIYSkill_SkillFrame1_Skill3_icon,SuperWeapon9_DIYSkill_SkillFrame1_Skill4_icon},
		{SuperWeapon9_DIYSkill_SkillFrame2_Skill1_icon,SuperWeapon9_DIYSkill_SkillFrame2_Skill2_icon,SuperWeapon9_DIYSkill_SkillFrame2_Skill3_icon,SuperWeapon9_DIYSkill_SkillFrame2_Skill4_icon},
		{SuperWeapon9_DIYSkill_SkillFrame3_Skill1_icon,SuperWeapon9_DIYSkill_SkillFrame3_Skill2_icon,SuperWeapon9_DIYSkill_SkillFrame3_Skill3_icon,SuperWeapon9_DIYSkill_SkillFrame3_Skill4_icon},
	}	
	-- [hi®u quä lña ch÷n khuông]
	g_SuperWeapon9_DIYSkill_ImpactAnimate =
	{
		{SuperWeapon9_DIYSkill_SkillFrame1_Skill1_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame1_Skill2_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame1_Skill3_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame1_Skill4_iconAnimate},
		{SuperWeapon9_DIYSkill_SkillFrame2_Skill1_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame2_Skill2_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame2_Skill3_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame2_Skill4_iconAnimate},
		{SuperWeapon9_DIYSkill_SkillFrame3_Skill1_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame3_Skill2_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame3_Skill3_iconAnimate,SuperWeapon9_DIYSkill_SkillFrame3_Skill4_iconAnimate},
	}
	-- [hi®u quä mông h°ng]
	g_SuperWeapon9_DIYSkill_ImpactMask =
	{
		{SuperWeapon9_DIYSkill_SkillFrame1_Skill1_iconMask,SuperWeapon9_DIYSkill_SkillFrame1_Skill2_iconMask,SuperWeapon9_DIYSkill_SkillFrame1_Skill3_iconMask,SuperWeapon9_DIYSkill_SkillFrame1_Skill4_iconMask},
		{SuperWeapon9_DIYSkill_SkillFrame2_Skill1_iconMask,SuperWeapon9_DIYSkill_SkillFrame2_Skill2_iconMask,SuperWeapon9_DIYSkill_SkillFrame2_Skill3_iconMask,SuperWeapon9_DIYSkill_SkillFrame2_Skill4_iconMask},
		{SuperWeapon9_DIYSkill_SkillFrame3_Skill1_iconMask,SuperWeapon9_DIYSkill_SkillFrame3_Skill2_iconMask,SuperWeapon9_DIYSkill_SkillFrame3_Skill3_iconMask,SuperWeapon9_DIYSkill_SkillFrame3_Skill4_iconMask},
	}
	
	g_SuperWeapon9_DIYSkill_UnifiedPosition = SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition");
	
end

--**********************************
-- th¥n khí DIYkÛ nång --OnEvent
--**********************************
function SuperWeapon9_DIYSkill_OnEvent(event)	
	if event == "UI_COMMAND" then
		-- Tá Khai m£t biên
		if tonumber(arg0) == 89247101 then
			g_nIsSuperWeapon9 = Get_XParam_INT(0);
			g_nIsSuperWeaponTopo = Get_XParam_INT(1);
			g_nQual = Get_XParam_INT(2);
			g_SuperWeaponDIYSkillId = Get_XParam_INT(3);
			MHYNum = Get_XParam_INT(4);
			DHYNum = Get_XParam_INT(5);
			THYNum = Get_XParam_INT(6);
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
			SuperWeapon9_DIYSkill_OpenUI()
		-- ð±i m¾i m£t biên
		elseif tonumber(arg0) == 89247103 and this:IsVisible() then
			-- ð±i m¾i loÕi hình
			if Get_XParam_INT(0) == 1 or  Get_XParam_INT(0) == 2 then							
				-- ð±i m¾i kÛ nång hi®u quä trang m£t
				if g_SuperWeapon9_DIYSkill_SlotIndex > 0 then				
					SuperWeapon9_DIYSkill_SkillUpdate()					
				end
			end	
		end
	-- näy sinh cái m¾i trang b¸ th¥n khí
	elseif event == "REFRESH_EQUIP" or event == "UPDATE_ACTION" then
		if this:IsVisible() then
			OpenShengQiLayout()
		end
	-- ðÕo cø ð±i m¾i
	elseif event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() then
		SuperWeapon9_DIYSkill_MainUpdateItem()
	elseif event == "ADJEST_UI_POS" then
		SuperWeapon9_DIYSkill_ResetWindowPos();
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		SuperWeapon9_DIYSkill_ResetWindowPos()
	-- ð±i m¾i trang ký tips
	elseif ( event == "UPDATE_WILLGET_MISSION_TRACK" ) or (event=="TOGGLE_UPDATE_INFANT")  or (event == "FINISH_MISSION") then
		local nLevel =Player:GetData("LEVEL")
		SuperWeapon9_DIYSkill_Refresh_Page_Button(nLevel)
	end

end

--**********************************
-- th¥n khí DIYkÛ nång --Tá Khai m£t biên
--**********************************
function SuperWeapon9_DIYSkill_OpenUI()

 	-- bi¬u hi®n m£t biên
	this:Show()
	
	-- m£t biên trùng trí
	SuperWeapon9_DIYSkill_MainReset()
	
	-- ð±i m¾i th¥n khí	
	SuperWeapon9_DIYSkill_MainUpdataWeapon()
	
	-- bi¬u hi®n ðÕo cø s¯ lßþng
	SuperWeapon9_DIYSkill_MainUpdateItem()
	
	-- cam ch¸u bi¬u hi®n kÛ nång hi®u quä A
	SuperWeapon9_DIYSkill_MainButtonSkill(1)
	
	-- trang ký lña ch÷n th¥n khí
	local nUIPos = Variable:GetVariable( "SelfUnionPos" );
	SuperWeapon9_DIYSkill_Frame:SetProperty( "UnifiedPosition", nUIPos );
	g_SuperWeapon9_DIYSkill_UnifiedPosition = SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition");
	SuperWeapon9_DIYSkill_ShenQi:SetCheck(1)

	-- ð±i m¾i trang ký tips	
	local nLevel =Player:GetData("LEVEL")
	SuperWeapon9_DIYSkill_Refresh_Page_Button(nLevel)
	 
end

--**********************************
-- th¥n khí DIYkÛ nång --trùng trí v¸ trí
--**********************************
function SuperWeapon9_DIYSkill_ResetWindowPos()

	 SuperWeapon9_DIYSkill_Frame:SetProperty("UnifiedPosition", g_SuperWeapon9_DIYSkill_UnifiedPosition);
	 
end

--**********************************
-- th¥n khí DIYkÛ nång --chü m£t biên thanh Không
--**********************************
function SuperWeapon9_DIYSkill_MainReset()

	-- th¥n khí thanh Không
	SuperWeapon9_DIYSkill_MainResumeWeapon()
	
	-- kÛ nång thanh Không
	SuperWeapon9_DIYSkill_MainResumeSkill()
	
	-- sáp tào thanh Không
	g_SuperWeapon9_DIYSkill_SlotIndex = 0
	for nIndex=1, g_SuperWeapon9_DIYSkill_SlotNum do
		SuperWeapon9_DIYSkill_MainResumeSlot(nIndex)
		-- lña ch÷n thanh Không
		g_SuperWeapon9_DIYSkill_SlotSelect[nIndex]:Hide()
	end
	
end

--**********************************
-- th¥n khí DIYkÛ nång --vû khí thanh Không
--**********************************
function SuperWeapon9_DIYSkill_MainResumeWeapon()

	-- v§t ph¦m miêu tä
	g_SuperWeapon9_DIYSkill_WeaponText:SetText("#{JXSQ_170829_234}")
	-- ðÕo cø lan
	g_SuperWeapon9_DIYSkill_WeaponSlot:SetActionItem(-1)
	g_SuperWeapon9_DIYSkill_WeaponIndex = -1;
	-- mông h°ng
	g_SuperWeapon9_DIYSkill_WeaponMask:Show()
		
	
end

--**********************************
-- th¥n khí DIYkÛ nång --kÛ nång thanh Không
--**********************************
function SuperWeapon9_DIYSkill_MainResumeSkill()

	g_SuperWeapon9_DIYSkill_SkillSlot:SetActionItem(-1)
	g_SuperWeapon9_DIYSkill_SkillMask:Show()
	g_SuperWeapon9_DIYSkill_SkillText:SetText("#{JXSQ_170829_241}")
	
end

--**********************************
-- th¥n khí DIYkÛ nång --sáp tào thanh Không
--**********************************
function SuperWeapon9_DIYSkill_MainResumeSlot(nIndex)

	if nIndex == nil or nIndex <= 0 or nIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- c¤p b§c tin tÑc che d¤u
	g_SuperWeapon9_DIYSkill_SlotLevel[nIndex]:Hide()
	-- kÛ nång hi®u quä khuông
	g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetProperty("NormalImage", "")
	g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetToolTip("")
	-- sáp tào chßa giäi khóa
	g_SuperWeapon9_DIYSkill_SlotImage[nIndex]:Show()
	-- bi¬u hi®n giäi khóa tin tÑc
	g_SuperWeapon9_DIYSkill_SlotLock[nIndex]:Show()
	if g_SuperWeapon9_DIYSkill_WeaponIndex < 0 then
		g_SuperWeapon9_DIYSkill_SlotLock[nIndex]:SetText("#{JXSQ_170829_241}")
	elseif g_nIsSuperWeapon9 ~= 1 and g_nIsSuperWeaponTopo ~= 1 then
		g_SuperWeapon9_DIYSkill_SlotLock[nIndex]:SetText("#{JXSQ_170829_240}")
	else
		g_SuperWeapon9_DIYSkill_SlotLock[nIndex]:SetText(g_SuperWeapon9_DIYSkill_Data[nIndex].lockText)
	end
	-- thång c¤p cái nút c¤m dùng
	g_SuperWeapon9_DIYSkill_SlotLevelup[nIndex]:Disable()
	
end
	
--**********************************
-- th¥n khí DIYkÛ nång --ðóng cØa
--**********************************
function SuperWeapon9_DIYSkill_MainButtonClose()
	-- chü trang m£t thanh Không
	SuperWeapon9_DIYSkill_MainReset()
	-- hi®u quä trang m£t thanh Không
	SuperWeapon9_DIYSkill_SkillReset()		
end
	
--**********************************
-- th¥n khí DIYkÛ nång --chßa ð¬ vào th¥n khí cam ch¸u trÕng thái
--**********************************
function SuperWeapon9_DIYSkill_MouseRClick()

	-- chü trang m£t thanh Không
	SuperWeapon9_DIYSkill_MainReset()

	-- cam ch¸u bi¬u hi®n kÛ nång hi®u quä A
	SuperWeapon9_DIYSkill_MainButtonSkill(1)
	
end

--**********************************
-- th¥n khí DIYkÛ nång --ð±i m¾i th¥n khí sáp tào
--**********************************
function SuperWeapon9_DIYSkill_MainUpdataWeapon(itemIdx)
	
	--[chín tinh th¥n khí dçn ðß¶ng nhi®m vø] nhi®m vø 5  trß¾c ðem cao lßþng ð«u t¡t ði
	SuperWeapon9_DIYSkill_MainFrame_Item_Animate:Play(false)
	SuperWeapon9_DIYSkill_MainFrame_Slot1_Animate:Play(false)
	SuperWeapon9_DIYSkill_SkillFrame_Skill1_Animate:Play(false)
	SuperWeapon9_DIYSkill_SkillFrame_buy_Animate:Play(false)
	SuperWeapon9_DIYSkill_MainFrame_Skill_Animate:Play(false)
	
	--[chín tinh th¥n khí dçn ðß¶ng nhi®m vø] nhi®m vø 7
	SuperWeapon9_DIYSkill_MainFrame_Slot1_LevelUp_Animate:Play(false) --test
	local theAction	= EnumAction(0, "equip");
	if theAction:GetID() ~= 0 then
		g_SuperWeapon9_DIYSkill_WeaponSlot:SetActionItem(theAction:GetID());
		g_SuperWeapon9_DIYSkill_WeaponIndex = 0
		-- chín tinh
		if g_nIsSuperWeapon9 == 1 then
			-- v§t ph¦m miêu tä
			local EquipName = theAction:GetName()
			
			g_SuperWeapon9_DIYSkill_WeaponText:SetText(string.format("#cfff263%s", EquipName))
			-- mông h°ng
			g_SuperWeapon9_DIYSkill_WeaponMask:Hide()
		-- Bát tinh ðµt phá
		elseif g_nIsSuperWeaponTopo == 1 then
			-- v§t ph¦m miêu tä
			local EquipName = theAction:GetName()
			if g_nQual>=1 and g_nQual<=20 then
				g_SuperWeapon9_DIYSkill_WeaponText:SetText(string.format("#cfff263%s (Khí Linh: #G%s #cfff263giai)", EquipName, g_nQual))
			end
			-- mông h°ng
			g_SuperWeapon9_DIYSkill_WeaponMask:Hide()
		-- phi th¥n khí
		else
			-- v§t ph¦m miêu tä
			g_SuperWeapon9_DIYSkill_WeaponText:SetText("#{JXSQ_170829_235}")
			-- mông h°ng
			g_SuperWeapon9_DIYSkill_WeaponMask:Show()
		end
		
		-- ð±i m¾i kÛ nång
		SuperWeapon9_DIYSkill_MainUpdateSkill()
		
		-- ð±i m¾i sáp tào
		SuperWeapon9_DIYSkill_MainUpdateSlots()

	else

		-- m£t biên trùng trí
		SuperWeapon9_DIYSkill_MouseRClick()
	end	
	
end

--**********************************
-- th¥n khí DIYkÛ nång --ð±i m¾i chü ðµng kÛ nång sáp tào
--**********************************
function SuperWeapon9_DIYSkill_MainUpdateSkill(itemID)

	-- kÛ nång thanh Không
	SuperWeapon9_DIYSkill_MainResumeSkill()
	
	-- chßa trang nh§p th¥n khí
	if g_SuperWeapon9_DIYSkill_WeaponIndex < 0 then
		return
	end	

	-- nªu có vû khí t¡c bi¬u hi®n cam ch¸u kÛ nång thuyªt minh
	g_SuperWeapon9_DIYSkill_SkillText:SetText("#{JXSQ_170829_240}")
	
	--chßa kích hoÕt chü ðµng kÛ nång
	local nSkillId = g_SuperWeaponDIYSkillId
	if nSkillId == nil or nSkillId <= 0 then
		return
	end
	
	-- thiªt trí chü ðµng kÛ nång khuông
	local nSumSkill = GetActionNum("skill");
	for i=1, nSumSkill do
		theAction = EnumAction(i-1, "skill");
		if theAction:GetDefineID() == nSkillId then
			g_SuperWeapon9_DIYSkill_SkillSlot:SetActionItem(theAction:GetID());
			g_SuperWeapon9_DIYSkill_SkillMask:Hide()
			-- kÛ nång thuyªt minh
			g_SuperWeapon9_DIYSkill_SkillText:SetText("#{JXSQ_170829_239}")
		end
	end
end

--**********************************
-- th¥n khí DIYkÛ nång --ð±i m¾i chü ðµng kÛ nång sáp tào
--**********************************
function SuperWeapon9_DIYSkill_MainUpdateSlots()
	-- sáp tào thanh Không
	--g_SuperWeapon9_DIYSkill_SlotIndex = 0
	for nIndex=1, g_SuperWeapon9_DIYSkill_SlotNum do		
		SuperWeapon9_DIYSkill_MainResumeSlot(nIndex)
	end
		
	-- chßa trang nh§p th¥n khí
	if g_SuperWeapon9_DIYSkill_WeaponIndex < 0 then
		return
	end
	
	-- ð±i m¾i sáp tào
	for nIndex=1, g_SuperWeapon9_DIYSkill_SlotNum do			
		SuperWeapon9_DIYSkill_MainUpdateSlot(nIndex)
	end
	
end

--**********************************
-- th¥n khí DIYkÛ nång --ð±i m¾i chü ðµng kÛ nång sáp tào
--**********************************
function SuperWeapon9_DIYSkill_MainUpdateSlot(nIndex)

	-- chßa ð¬ vào th¥n khí
	if g_SuperWeapon9_DIYSkill_WeaponIndex < 0 then
		return
	end
	
	-- tham s¯ không ðúng
	if nIndex == nil or nIndex <= 0 or nIndex > g_SuperWeapon9_DIYSkill_SlotNum then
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
	
	-- thång c¤p cái nút b¡t ð¥u dùng
	g_SuperWeapon9_DIYSkill_SlotLevelup[nIndex]:Enable()
	if slotLevel >= g_SuperWeapon9_DIYSkill_SlotLevelLimit then--???
		g_SuperWeapon9_DIYSkill_SlotLevelup[nIndex]:SetToolTip("#{JXSQ_170829_208}")
	else
		local nCostNum, nCostMoney = Lua_GetSuperWeaponDIYSkillLevelupData(slotLevel, nIndex)
		if nCostNum ~= nil and nCostNum > 0 then
			local nItemId = g_SuperWeapon9_DIYSkill_Data[nIndex].itemId
			local itemName = PlayerPackage:GetItemName(nItemId)
			g_SuperWeapon9_DIYSkill_SlotLevelup[nIndex]:SetToolTip(string.format(g_SuperWeapon9_DIYSkill_Data[nIndex].levelTip, nCostNum))
		else
			g_SuperWeapon9_DIYSkill_SlotLevelup[nIndex]:SetToolTip("")
		end
	end

	-- sáp tào giäi khóa
	g_SuperWeapon9_DIYSkill_SlotImage[nIndex]:Hide()
	
	-- che d¤u giäi khóa tin tÑc
	g_SuperWeapon9_DIYSkill_SlotLock[nIndex]:Hide()	
	
	-- c¤p b§c tin tÑc bi¬u hi®n
	g_SuperWeapon9_DIYSkill_SlotLevel[nIndex]:Show()
	g_SuperWeapon9_DIYSkill_SlotLevel[nIndex]:SetText(string.format("#cfff263C¤p: %s/10", slotLevel))
		
	-- kÛ nång hi®u quä bi¬u hi®n
	g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetProperty("NormalImage", "")
	local tip = string.format("#GNh¤p#Y ð¬ xem hi®u quä Khí H°n #G%s#Y · bên phäi, có th¬ ch÷n #GKhí H°n#Y nÕp vào #GH°n V¸#Y tß½ng Ñng.", g_SuperWeapon9_DIYSkill_Data[nIndex].nameText)
	g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetToolTip(tip)
	
	-- kÛ nång hi®u quä khuông
	local slotType = g_nSkill[nIndex][1]
	local skillName = g_nSlotsIcons[nIndex][slotType][1]
	local iconName = g_nSlotsIcons[nIndex][slotType][2]
	if skillName ~= nil and iconName ~= nil and slotType ~= nil then
	   g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetProperty("NormalImage",iconName)
        else
	   g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetProperty("NormalImage","")
        end
	local tip = string.format("#GNh¤p#Y ð¬ xem hi®u quä Khí H°n #G%s#Y · bên phäi, có th¬ ch÷n #GKhí H°n#Y nÕp vào #GH°n V¸#Y tß½ng Ñng.", g_SuperWeapon9_DIYSkill_Data[nIndex].nameText)
	g_SuperWeapon9_DIYSkill_SlotButton[nIndex]:SetToolTip(tip)
	
end

function Lua_GetSuperWeaponDIYSkillLevelupData(slotLevel, nIndex)
	local nLevelUpCostData = {
		{5,4,3},
		{10,8,6},
		{16,13,10},
		{23,19,15},
		{32,27,22},
		{43,37,31},
		{57,50,43},
		{74,67,59},
		{95,88,79},
	}
	local nCostNum, nCostMoney = 0,0
	if nLevelUpCostData[slotLevel][nIndex] ~= nil then
		nCostNum = nLevelUpCostData[slotLevel][nIndex];
		nCostMoney = -1
	end
	return nCostNum, nCostMoney
end

--**********************************
-- th¥n khí DIYkÛ nång --ð±i m¾i ðÕo cø s¯ lßþng
--**********************************
function SuperWeapon9_DIYSkill_MainUpdateItem()
		
	for nIndex = 1,g_SuperWeapon9_DIYSkill_SlotNum do
		
		-- có ðßþc ðÕo cø
		local itemId = g_SuperWeapon9_DIYSkill_Data[nIndex].itemId
		local bindId = g_SuperWeapon9_DIYSkill_Data[nIndex].bindId
		local AllNum = 0
		--[modify by sunyan 20190211]
		if itemId == 38002040 or bindId == 38002041 then
		    AllNum = MHYNum
		end
		if itemId == 38002042 or bindId == 38002043 then
		    AllNum = DHYNum
		end
		if itemId == 38002044 or bindId == 38002045 then
		    AllNum = THYNum
		end
		--[modify by sunyan 20190211]
		local strNum = string.format(g_SuperWeapon9_DIYSkill_Data[nIndex].itemText, AllNum)
		g_SuperWeapon9_DIYSkill_ImpactItem[nIndex]:SetText(strNum)
		g_SuperWeapon9_DIYSkill_ImpactItem[nIndex]:SetToolTip(g_SuperWeapon9_DIYSkill_Data[nIndex].itemTip)
		
		-- ðÕo cø s¯ lßþng không ðü khi bi¬u hi®n màu ðö
		local slotLevel = g_SuperWeaponDIYSkillSlotLevel[nIndex]
		if slotLevel == nil or slotLevel <= 0 then
			local strNumRed = string.format(g_SuperWeapon9_DIYSkill_Data[nIndex].itemTextRed, AllNum)
			g_SuperWeapon9_DIYSkill_ImpactItem[nIndex]:SetText(strNumRed)
		elseif slotLevel > 0 and slotLevel < g_SuperWeapon9_DIYSkill_SlotLevelLimit then
			local nCostNum, nCostMoney = Lua_GetSuperWeaponDIYSkillLevelupData(slotLevel, nIndex)
			if nCostNum ~= nil and nCostNum > 0 and nCostNum > AllNum then
				local strNumRed = string.format(g_SuperWeapon9_DIYSkill_Data[nIndex].itemTextRed, AllNum)
				g_SuperWeapon9_DIYSkill_ImpactItem[nIndex]:SetText(strNumRed)
			end
		end
	end
	
end

--**********************************
-- th¥n khí DIYkÛ nång --sáp tào thång c¤p
--**********************************
function SuperWeapon9_DIYSkill_MainButtonLevelUp(nIndex)

	if nIndex == nil or nIndex <= 0 or nIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- chßa ð¬ vào th¥n khí
	if g_SuperWeapon9_DIYSkill_WeaponIndex < 0 then
		PushDebugMessage("#{JXSQ_170804_86}")
		return
	end	
	
	-- Tá Khai thång c¤p m£t biên ð°ng th¶i näy sinh cái m¾i phía bên phäi kÛ nång hi®u quä li®t bi¬u
	if g_SuperWeapon9_DIYSkill_SlotIndex ~= nIndex then
		SuperWeapon9_DIYSkill_MainButtonSkill( nIndex )
	end
	
	-- sáp tào thång c¤p
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_LevelupSlot")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_Parameter(0, g_SuperWeapon9_DIYSkill_WeaponIndex)
		Set_XSCRIPT_Parameter(1, nIndex)
		Set_XSCRIPT_Parameter(2, 0)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

--**********************************
-- th¥n khí DIYkÛ nång --sáp tào lña ch÷n
--**********************************
function SuperWeapon9_DIYSkill_MainButtonSkill(nIndex)

	if nIndex == nil or nIndex <= 0 or nIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- l£p lÕi ði¬m ðánh cùng cái sáp tào t¡c không h« näy sinh cái m¾i, nªu nghî mu¯n trùng loát có th¬ ðem g_SuperWeapon9_DIYSkill_SlotIndextrùng trí
	if g_SuperWeapon9_DIYSkill_SlotIndex == nIndex then
		return			 
	end
	
	-- xóa bö l¥n trß¾c lña ch÷n trÕng thái
	if g_SuperWeapon9_DIYSkill_SlotIndex > 0 and g_SuperWeapon9_DIYSkill_SlotIndex <= g_SuperWeapon9_DIYSkill_SlotNum then
		g_SuperWeapon9_DIYSkill_SlotSelect[g_SuperWeapon9_DIYSkill_SlotIndex]:Hide()
	end
	
	-- bän ghi chép trß¾c m£t lña ch÷n sáp tào
	g_SuperWeapon9_DIYSkill_SlotIndex = nIndex
	g_SuperWeapon9_DIYSkill_SlotSelect[g_SuperWeapon9_DIYSkill_SlotIndex]:Show()
	
	-- näy sinh cái m¾i m£t biên nµi dung
	g_SuperWeapon9_DIYSkill_ImpactIndex = 0--??????????????
	SuperWeapon9_DIYSkill_SkillUpdate()
	
end

--**********************************
-- th¥n khí DIYkÛ nång --cø th¬ hi®u quä trang m£t --thanh Không
--**********************************
function SuperWeapon9_DIYSkill_SkillReset()

	-- tiêu ð«
	g_SuperWeapon9_DIYSkill_ImpactTitle:SetText("")	
	
	-- hi®u quä tên
	g_SuperWeapon9_DIYSkill_ImpactName:SetText("")
	-- hi®u quä miêu tä
	g_SuperWeapon9_DIYSkill_ImpactIntro:SetText("")
	-- hi®u quä tiêu hao
	--g_SuperWeapon9_DIYSkill_ImpactCost:SetText("")
	
	-- hi®u quä ð° tiêu b¯i cänh
	for nSlotIndex=1, g_SuperWeapon9_DIYSkill_SlotNum do
		g_SuperWeapon9_DIYSkill_ImpactBK[nSlotIndex]:Hide()
	end
	
	-- hi®u quä li®t bi¬u tr¸ s¯
	for nIndex=1, g_SuperWeapon9_DIYSkill_ImpactNum do	
		g_SuperWeapon9_DIYSkill_ImpactId[nIndex] = 0		
	end
	
	-- lßþng biªn ð±i
	g_SuperWeapon9_DIYSkill_SlotIndex = 0 
	g_SuperWeapon9_DIYSkill_ImpactIndex = 0
	g_SuperWeapon9_DIYSkill_EmbedImpactId = 0
	
end

--**********************************
-- th¥n khí DIYkÛ nång --cø th¬ hi®u quä trang m£t --hi®u quä thanh Không
--**********************************
function SuperWeapon9_DIYSkill_SkillResumeImpact(nIndex)

	if g_SuperWeapon9_DIYSkill_SlotIndex <= 0 or g_SuperWeapon9_DIYSkill_SlotIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
		
	if nIndex == nil or nIndex <= 0 or nIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
		return 
	end
	
	-- hi®u quä
	g_SuperWeapon9_DIYSkill_ImpactIcon[g_SuperWeapon9_DIYSkill_SlotIndex][nIndex]:SetProperty("NormalImage", "")
	g_SuperWeapon9_DIYSkill_ImpactIcon[g_SuperWeapon9_DIYSkill_SlotIndex][nIndex]:SetToolTip("")
	g_SuperWeapon9_DIYSkill_ImpactAnimate[g_SuperWeapon9_DIYSkill_SlotIndex][nIndex]:Hide()
	g_SuperWeapon9_DIYSkill_ImpactMask[g_SuperWeapon9_DIYSkill_SlotIndex][nIndex]:Hide()

end

--**********************************
-- th¥n khí DIYkÛ nång --cø th¬ hi®u quä trang m£t --ð±i m¾i
--**********************************
function SuperWeapon9_DIYSkill_SkillUpdate()

	if g_SuperWeapon9_DIYSkill_SlotIndex <= 0 or g_SuperWeapon9_DIYSkill_SlotIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	
	-- tiêu ð«
	g_SuperWeapon9_DIYSkill_ImpactTitle:SetText(g_SuperWeapon9_DIYSkill_Data[g_SuperWeapon9_DIYSkill_SlotIndex].title)

	-- che d¤u b¯i cänh ð°
	for nSlotIndex=1, g_SuperWeapon9_DIYSkill_SlotNum do	
		g_SuperWeapon9_DIYSkill_ImpactBK[nSlotIndex]:Hide()
	end	
	 
	-- hi®u quä khuông thanh Không
	g_SuperWeapon9_DIYSkill_ImpactBK[g_SuperWeapon9_DIYSkill_SlotIndex]:Show()
	for nIndex=1, g_SuperWeapon9_DIYSkill_ImpactNum do
		SuperWeapon9_DIYSkill_SkillResumeImpact(nIndex)		
		g_SuperWeapon9_DIYSkill_ImpactId[nIndex] = 0
	end
	
	-- nh§n ðßþc sáp tào c¤p b§c, kh¯ng chª cø th¬ hi®u quä tr¸ s¯ bi¬u hi®n
	local slotLevel = 0
	if g_SuperWeapon9_DIYSkill_WeaponIndex >= 0 then
		slotLevel = g_SuperWeaponDIYSkillSlotLevel[g_SuperWeapon9_DIYSkill_SlotIndex]
	end
	if slotLevel == nil or slotLevel <= 0 then
		slotLevel = 1
	end
	
	-- bi¬u hi®n t¤t cä hi®u quä
	local curIndex = 1
	for nId = 1, g_SuperWeapon9_DIYSkill_ImpactNum * g_SuperWeapon9_DIYSkill_SlotNum do	
		local Data1 = math.floor((nId+3)/4)
        local Data2 = nId - (Data1-1) * 4
        if Data1 == g_SuperWeapon9_DIYSkill_SlotIndex then
			local curIcon = g_nSlotsIcons[Data1][Data2][2]
			g_SuperWeapon9_DIYSkill_ImpactIcon[g_SuperWeapon9_DIYSkill_SlotIndex][Data2]:SetProperty("NormalImage",curIcon)
			local skillName = g_nSlotsIcons[Data1][Data2][1]
			g_SuperWeapon9_DIYSkill_ImpactIcon[g_SuperWeapon9_DIYSkill_SlotIndex][Data2]:SetToolTip(skillName)
            if g_nSkill[g_SuperWeapon9_DIYSkill_SlotIndex][1] == Data2 then 
                g_SuperWeapon9_DIYSkill_ImpactMask[g_SuperWeapon9_DIYSkill_SlotIndex][Data2]:Show()
            end
			g_SuperWeapon9_DIYSkill_ImpactId[curIndex] = nId
			curIndex = curIndex + 1
        end
	end
	
	-- thiªt trí cam ch¸u lña ch÷n
	g_SuperWeapon9_DIYSkill_EmbedImpactId = 0
	local nImpactId = g_nSkill[g_SuperWeapon9_DIYSkill_SlotIndex][1]
	if nImpactId ~= nil and nImpactId > 0 then
		-- lña ch÷n ðßþc khäm nµi dung
		for i=1, g_SuperWeapon9_DIYSkill_ImpactNum do
			if g_SuperWeapon9_DIYSkill_ImpactId[i] == nImpactId then
				-- bän ghi chép ðßþc khäm s¯ li®u
				g_SuperWeapon9_DIYSkill_EmbedImpactId = nImpactId
				-- bi¬u hi®n SÑ Døng Trung ð° tiêu
				g_SuperWeapon9_DIYSkill_ImpactMask[g_SuperWeapon9_DIYSkill_SlotIndex][i]:Show()
				-- thiªt trí trß¾c m£t lña ch÷n hÕng
				if g_SuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_SuperWeapon9_DIYSkill_ImpactIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
					g_SuperWeapon9_DIYSkill_ImpactIndex = i
				end
				break
			end
		end
	end
	
	-- không t°n tÕi SÑ Døng Trung, t¡c cam ch¸u lña ch÷n ngß¶i thÑ nh¤t
	if g_SuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_SuperWeapon9_DIYSkill_ImpactIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
		g_SuperWeapon9_DIYSkill_ImpactIndex = 1
	end
	if g_SuperWeapon9_DIYSkill_ImpactId[g_SuperWeapon9_DIYSkill_ImpactIndex] > 0 then
		g_SuperWeapon9_DIYSkill_ImpactAnimate[g_SuperWeapon9_DIYSkill_SlotIndex][g_SuperWeapon9_DIYSkill_ImpactIndex]:Show()
	end
	
	-- ð±i m¾i trß¾c m£t lña ch÷n hi®u quä cø th¬ tin tÑc
	SuperWeapon9_DIYSkill_SkillUpdateInfo()	
end

--**********************************
-- th¥n khí DIYkÛ nång --cø th¬ hi®u quä trang m£t --ð±i m¾i trß¾c m£t lña ch÷n hi®u quä cø th¬ tin tÑc
--**********************************
function SuperWeapon9_DIYSkill_SkillUpdateInfo()

	-- hi®u quä tên
	g_SuperWeapon9_DIYSkill_ImpactName:SetText("")
	-- hi®u quä miêu tä
	g_SuperWeapon9_DIYSkill_ImpactIntro:SetText("")
	-- trß¾c m£t ch÷n hÕng
	if g_SuperWeapon9_DIYSkill_SlotIndex <= 0 or g_SuperWeapon9_DIYSkill_SlotIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	if g_SuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_SuperWeapon9_DIYSkill_ImpactIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
		return
	end
	
	-- lña ch÷n hi®u quä id
	local nImpactId = g_SuperWeapon9_DIYSkill_ImpactId[g_SuperWeapon9_DIYSkill_ImpactIndex]
	if nImpactId == nil or nImpactId <= 0 then
		return
	end
	
	-- nh§n ðßþc sáp tào c¤p b§c, kh¯ng chª cø th¬ hi®u quä tr¸ s¯ bi¬u hi®n
	local slotLevel = 0
	if g_SuperWeapon9_DIYSkill_WeaponIndex > 0 then
        if g_SuperWeapon9_DIYSkill_ImpactIndex == g_nSkill[g_SuperWeapon9_DIYSkill_SlotIndex][1] then
            slotLevel = g_nSkill[g_SuperWeapon9_DIYSkill_SlotIndex][2]
        else
	        slotLevel = 1
        end
    else
	    slotLevel = 1
    end
	
	-- tên
	local skillName = g_nSlotsIcons[g_SuperWeapon9_DIYSkill_SlotIndex][g_SuperWeapon9_DIYSkill_ImpactIndex][1]
	if skillName ~= nil then
		g_SuperWeapon9_DIYSkill_ImpactName:SetText(string.format("#cfff263LoÕi Khí H°n: #W%s", skillName))
	else
		g_SuperWeapon9_DIYSkill_ImpactName:SetText("")
	end

	-- miêu tä
	local skillDesc = ZXWX_Skill[g_SuperWeapon9_DIYSkill_SlotIndex][g_SuperWeapon9_DIYSkill_ImpactIndex][slotLevel]
	if skillDesc ~= nil then
		g_SuperWeapon9_DIYSkill_ImpactIntro:SetText(string.format("#cfff263Hi®u quä Khí H°n: #W%s", skillDesc))
	else
		g_SuperWeapon9_DIYSkill_ImpactIntro:SetText("")
	end
	
end

--**********************************
-- th¥n khí DIYkÛ nång --cø th¬ hi®u quä trang m£t --cái nút tên cùng tipsð±i m¾i
--**********************************
function SuperWeapon9_DIYSkill_SkillUpdateButton()

	-- cam ch¸u bi¬u hi®n Vi kích hoÕt
	g_SuperWeapon9_DIYSkill_ImpactButton:SetText("#{JXSQ_170804_107}")
	g_SuperWeapon9_DIYSkill_ImpactButton:SetToolTip("")
	
	-- trß¾c m£t ch÷n hÕng
	if g_SuperWeapon9_DIYSkill_SlotIndex <= 0 or g_SuperWeapon9_DIYSkill_SlotIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	if g_SuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_SuperWeapon9_DIYSkill_ImpactIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
		return 
	end
	
	-- lña ch÷n hi®u quä id
	local nImpactId = g_SuperWeapon9_DIYSkill_ImpactId[g_SuperWeapon9_DIYSkill_ImpactIndex]
	if nImpactId == nil or nImpactId <= 0 then
		return
	end
	
	-- ðã kích hoÕt chßa ðßþc khäm
	if g_SuperWeapon9_DIYSkill_WeaponIndex < 0 or g_SuperWeapon9_DIYSkill_EmbedImpactId <= 0 or g_SuperWeapon9_DIYSkill_EmbedImpactId ~= nImpactId then
		-- bi¬u hi®n ðßþc khäm
		g_SuperWeapon9_DIYSkill_ImpactButton:SetText("#{JXSQ_170804_108}")
		g_SuperWeapon9_DIYSkill_ImpactButton:SetToolTip("#{JXSQ_170804_109}")
	-- ðã ðßþc khäm
	else
		-- bi¬u hi®n dÞ xu¯ng
		g_SuperWeapon9_DIYSkill_ImpactButton:SetText("#{JXSQ_170804_118}")
		g_SuperWeapon9_DIYSkill_ImpactButton:SetToolTip("#{JXSQ_170804_119}")
	end		

end
			
--**********************************
-- th¥n khí DIYkÛ nång --cø th¬ hi®u quä trang m£t --lña ch÷n hÕng nh¤t
--**********************************
function SuperWeapon9_DIYSkill_SkillButtonSelect(nIndex)

	if g_SuperWeapon9_DIYSkill_SlotIndex <= 0 or g_SuperWeapon9_DIYSkill_SlotIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	if nIndex == nil or nIndex <= 0 or nIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
		return 
	end
	
	-- xóa bö l¥n trß¾c trÕng thái
	if g_SuperWeapon9_DIYSkill_ImpactIndex > 0 and g_SuperWeapon9_DIYSkill_ImpactIndex <= g_SuperWeapon9_DIYSkill_ImpactNum then
		g_SuperWeapon9_DIYSkill_ImpactAnimate[g_SuperWeapon9_DIYSkill_SlotIndex][g_SuperWeapon9_DIYSkill_ImpactIndex]:Hide()
	end

	-- bän ghi chép ch÷n hÕng
	g_SuperWeapon9_DIYSkill_ImpactIndex = nIndex
	
	-- thiªt trí bän thÑ trÕng thái
	if g_SuperWeapon9_DIYSkill_ImpactId[g_SuperWeapon9_DIYSkill_ImpactIndex] > 0 then
		g_SuperWeapon9_DIYSkill_ImpactAnimate[g_SuperWeapon9_DIYSkill_SlotIndex][g_SuperWeapon9_DIYSkill_ImpactIndex]:Show()
	end
	
	-- ð±i m¾i trß¾c m£t lña ch÷n hi®u quä cø th¬ tin tÑc
	SuperWeapon9_DIYSkill_SkillUpdateInfo()
	
end

--**********************************
-- th¥n khí DIYkÛ nång --cø th¬ hi®u quä trang m£t --kích hoÕt /ðßþc khäm /dÞ xu¯ng
--**********************************
function SuperWeapon9_DIYSkill_SkillButtonEmbed()
	
	--	Chßa lña ch÷n
	if g_SuperWeapon9_DIYSkill_SlotIndex <= 0 or g_SuperWeapon9_DIYSkill_SlotIndex > g_SuperWeapon9_DIYSkill_SlotNum then
		return
	end
	if g_SuperWeapon9_DIYSkill_ImpactIndex <= 0 or g_SuperWeapon9_DIYSkill_ImpactIndex > g_SuperWeapon9_DIYSkill_ImpactNum then
		return 
	end
	
	-- lña ch÷n không có hi®u quä
	local nImpactId = g_SuperWeapon9_DIYSkill_ImpactId[g_SuperWeapon9_DIYSkill_ImpactIndex]
	if nImpactId == nil or nImpactId <= 0 then
		return
	end
		
	--phán ðoán th¶i gian phøc h°i
	if g_SuperWeapon9_DIYSkill_InCooldown == 0 then--??????
		-- ðßþc khäm
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_EmbedSlot" )
			Set_XSCRIPT_ScriptID(892471)
			Set_XSCRIPT_Parameter(0,g_SuperWeapon9_DIYSkill_WeaponIndex)
			Set_XSCRIPT_Parameter(1,g_SuperWeapon9_DIYSkill_SlotIndex)
			Set_XSCRIPT_Parameter(2,nImpactId)
			Set_XSCRIPT_Parameter(3,0)
			Set_XSCRIPT_ParamCount(4)
		Send_XSCRIPT()
		--thiªt trí th¶i gian phøc h°i
		g_SuperWeapon9_DIYSkill_InCooldown = 1
		SetTimer("SuperWeapon9_DIYSkill", "SuperWeapon9_DIYSkill_g_Cooldown()",g_SuperWeapon9_DIYSkill_Cooldown)
	else--??????
		PushDebugMessage("#{XLDL_140606_99}")
	end

end

--===============================================
-- làm lÕnh th¶i trß¾c kªt thúc ()
--===============================================
function SuperWeapon9_DIYSkill_g_Cooldown()
	g_SuperWeapon9_DIYSkill_InCooldown = 0
	KillTimer("SuperWeapon9_DIYSkill_g_Cooldown()")
end

--[chín tinh th¥n khí dçn ðß¶ng nhi®m vø] nhi®m vø 5: Tips tùy m£t biên di ðµng mà di ðµng
function SuperWeapon9_DIYSkill_OnMoved()
	
end

function SuperWeapon9_DIYSkill_Refresh_Page_Button( nLevel )

	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		SuperWeapon9_DIYSkill_ShenDing:Disable()
		SuperWeapon9_DIYSkill_ShenDing_tips:Show()
	--	SuperWeapon9_DIYSkill_ShenDing_tips:SetToolTip("#{RWYQ_150707_07}")
	else
		SuperWeapon9_DIYSkill_ShenDing:Enable()
		SuperWeapon9_DIYSkill_ShenDing_tips:Hide()
	end
	--võ h°n
--	if ( nLevel < 65 ) then
--		SuperWeapon9_DIYSkill_Wuhun:Disable()
--		SuperWeapon9_DIYSkill_Wuhun_tips:Show()
	--	SuperWeapon9_DIYSkill_Wuhun_tips:SetToolTip("#{RWYQ_150707_02}")
--	else
		SuperWeapon9_DIYSkill_Wuhun:Enable()
		SuperWeapon9_DIYSkill_Wuhun_tips:Hide()
--	end
	--bí t¸ch
	if ( nLevel < 75 ) then
		SuperWeapon9_DIYSkill_Miji:Disable()
		SuperWeapon9_DIYSkill_Miji_tips:Show()
	--	SuperWeapon9_DIYSkill_Miji_tips:SetToolTip("#{RWYQ_150707_04}")
	else
		SuperWeapon9_DIYSkill_Miji:Enable()
		SuperWeapon9_DIYSkill_Miji_tips:Hide()
	end
	--chân nguyên
	if ( nLevel < 80 ) then
		SuperWeapon9_DIYSkill_ZhenYuan:Disable()
		SuperWeapon9_DIYSkill_ZhenYuan_tips:Show()
	--	SuperWeapon9_DIYSkill_ZhenYuan_tips:SetToolTip("#{RWYQ_150707_05}")
	else
		SuperWeapon9_DIYSkill_ZhenYuan:Enable()
		SuperWeapon9_DIYSkill_ZhenYuan_tips:Hide()
	end
	if ( nLevel < 85 ) then
		SuperWeapon9_DIYSkill_BaoJian:Disable()
		SuperWeapon9_DIYSkill_BaoJian_tips:Show()
	else
		SuperWeapon9_DIYSkill_BaoJian:Enable()
		SuperWeapon9_DIYSkill_BaoJian_tips:Hide()
	end
	--tu luy®n
	if ( nLevel < 70 ) then
		SuperWeapon9_DIYSkill_Xiulian:Disable()
		SuperWeapon9_DIYSkill_Xiulian_tips:Show()
	--	SuperWeapon9_DIYSkill_Xiulian_tips:SetToolTip("#{RWYQ_150707_03}")
	else
		SuperWeapon9_DIYSkill_Xiulian:Enable()
		SuperWeapon9_DIYSkill_Xiulian_tips:Hide()
	end
	--hi®p ¤n
	if ( nLevel < 85 ) then
		SuperWeapon9_DIYSkill_JueWei:Disable()
		SuperWeapon9_DIYSkill_JueWei_tips:Show()
	--	SuperWeapon9_DIYSkill_JueWei_tips:SetToolTip("#{RWYQ_150707_08}")
	else
		SuperWeapon9_DIYSkill_JueWei:Enable()
		SuperWeapon9_DIYSkill_JueWei_tips:Hide()
	end
	--kinh mÕch
	if ( nLevel < 90 )   then
		SuperWeapon9_DIYSkill_JingMai:Disable()
		SuperWeapon9_DIYSkill_JingMai_tips:Show()
	--	SuperWeapon9_DIYSkill_JingMai_tips:SetToolTip("#{RWYQ_150707_06}")
	else
		SuperWeapon9_DIYSkill_JingMai:Enable()
		SuperWeapon9_DIYSkill_JingMai_tips:Hide()
	end

	--võ ý
	if nLevel >= 85 then
		SuperWeapon9_DIYSkill_WuYi:Enable()
		SuperWeapon9_DIYSkill_WuYi_tips:Hide()
	else
		SuperWeapon9_DIYSkill_WuYi:Disable()
		SuperWeapon9_DIYSkill_WuYi_tips:Show()
	end
	--chín tinh th¥n khí DIYkÛ nång
	if nLevel >= 85 then
		SuperWeapon9_DIYSkill_ShenQi:Enable()
		SuperWeapon9_DIYSkill_ShenQi_tips:Hide()
	else
		SuperWeapon9_DIYSkill_ShenQi:Disable()
		SuperWeapon9_DIYSkill_ShenQi_tips:Show()
	end

end

-- ðóng cØa
function SuperWeapon9_DIYSkill_CloseFunction()
	this:Hide()
end

--trang b¸
function SuperWeapon9_DIYSkill_SelfEquip_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);

	OpenEquip(1);
	SuperWeapon9_DIYSkill_CloseFunction();
end

--tß li®u
function SuperWeapon9_DIYSkill_SelfData_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("self");
	SuperWeapon9_DIYSkill_CloseFunction();
end

--trân thú
function SuperWeapon9_DIYSkill_Pet_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	TogglePetPage();
	SuperWeapon9_DIYSkill_CloseFunction();
end

--ðÑa con
function SuperWeapon9_DIYSkill_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
--	local bRet = Infant:ToggleInfantPage();
--	if bRet == 1 then
    OpenInfantLayout()
		SuperWeapon9_DIYSkill_CloseFunction();
--	end
end

--võ h°n
function SuperWeapon9_DIYSkill_Wuhun_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
	this:Hide()
end

--tu luy®n
function SuperWeapon9_DIYSkill_Xiulian_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	XiuLianPage();
		this:Hide()
end

--bí t¸ch
function SuperWeapon9_DIYSkill_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

--chân nguyên
function SuperWeapon9_DIYSkill_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

--kinh mÕch
function SuperWeapon9_DIYSkill_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

--Th¥n Ðïnh
function SuperWeapon9_DIYSkill_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

function SuperWeapon9_DIYSkill_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetData("LEVEL") < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();
end

function SuperWeapon9_DIYSkill_OpenBaoJian()

	local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();
end

function SuperWeapon9_DIYSkill_OpenWuYi()
	local nLevel =Player:GetData("LEVEL")
	if(nLevel < 85) then
		PushDebugMessage("Chßa m· h® th¯ng Võ Ý")
		return
	end
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();	
end

function SuperWeapon9_DIYSkill_OpenShenQi()
end

--kÜ th×a
function SuperWeapon9_DIYSkill_Armor_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end

--m£t khác
function SuperWeapon9_DIYSkill_Other_Info_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SuperWeapon9_DIYSkill_Frame:GetProperty("UnifiedPosition"), 1);

	OtherInfoPage();
	SuperWeapon9_DIYSkill_CloseFunction();
end
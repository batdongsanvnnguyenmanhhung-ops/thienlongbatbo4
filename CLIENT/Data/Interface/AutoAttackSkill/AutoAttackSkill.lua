local g_unifiedposistion = nil

local g_configdata = {
	useskill = { 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, },
	usepotiont = { 0, 0, 0, },
	usepotion =  { 1,  1,  1,},
	usepotionc = { 50, 50, 50, },

	useRecoverSkill = { 50, 50, 50, },
	usePetSkill = { 1, 1 },
	usePetSkillc = { 50, 50 },
	usePetSkillt = { 0, 0 },

	useSwitch = {1,1},

	valid = 0,
	ticktime = 1,
}

local g_data = {
	xfselect = 1,	-- ??????
	curxfid = 1,	-- ???
	option = 1,		-- ?????
}
-- tâm pháp
local g_uixfskillactions = {}
-- tØ kÛ nång t± hþp
local g_uiskillactions = {}
-- ch÷n hÕng t± hþp
local g_uiskilloptions = {}
-- h°i phøc tiªt ki®m nång lßþng ð£c thù trang ký t± hþp
local g_uirrskilloptions = {}
-- c¡t trang ký cái nút
local g_uipageactions = {}
-- tØ ch÷n hÕng t± hþp
local g_uioptionsactions = {}
-- m£t khác ui
local g_uicommoninfo = {}

-- H°i ði®u nµi dung t§p hþp
local g_recoverInfo = {}
local g_recoverSkills = {}
local g_petSkills = {}

--==================================phía dß¾i Vi c¯ ð¸nh ðÕi lßþng không ð±i ===============================================
-- trß¾c m£t trang ký hào
local g_curpage = 4
-- không cØa phái
local g_invalidmenpai = 9
-- nga mi ID
local g_menpai_emei = 4

local g_menpaiattr = {
	[0] = {image = "set:Menpaishuxing image:Shuxing_Dark", Tooltip = "#{MPZSX_20071221_13}", },			--??
	[1] = {image = "set:Menpaishuxing image:Shuxing_Fire", Tooltip = "#{MPZSX_20071221_12}",},				--??
	[2] = {image = "set:Menpaishuxing image:Shuxing_PoisonFire", Tooltip = "#{MPZSX_20071221_15}",},		--??
	[3] = {image = "set:Menpaishuxing image:Shuxing_DarkIce", Tooltip = "#{MPZSX_20071221_16}",},			--??
	[4] = {image = "set:Menpaishuxing image:Shuxing_IceDark", Tooltip = "#{MPZSX_20071221_17}",},			--??
	[5] = {image = "set:Menpaishuxing image:Shuxing_Poison", Tooltip = "#{MPZSX_20071221_14}",},			--??
	[6] = {image = "set:Menpaishuxing image:Shuxing_FIPD", Tooltip = "#{MPZSX_20071221_18}",},				--??
	[7] = {image = "set:Menpaishuxing image:Shuxing_Ice", Tooltip = "#{MPZSX_20071221_11}",},				--??
	[8] = {image = "set:Menpaishuxing image:Shuxing_FirePoison", Tooltip = "#{MPZSX_20071221_19}",},		--??
	[9] = {image = "", Tooltip = "#{ZDZD_200724_46}",},															--???
	[10]= {image = "set:Menpaishuxing image:Shuxing_Dark", Tooltip = "#{MPZSX_20071221_13}", },			--??
	[11]= {image = "set:Menpaishuxing image:Shuxing_DarkPoison", Tooltip = "#{XMPTM_130123_36}",},			--??
	[12]= {image = "set:Menpaishuxing image:Shuxing_DarkFire", Tooltip = "#{XMPGG_160524_01}",},			--??
	[13]= {image = "set:Menpaishuxing image:Shuxing_KunLun", Tooltip = "#{THDXG_190705_02}",},				--???
	[14]= {image = "set:Menpaishuxing image:Shuxing_CongRen", Tooltip = "#{XMPHM_210604_25}",},			--??
	[15]= {image = "set:Menpaishuxing image:Shuxing_PoisonIce", Tooltip = "#{XMPHM_210604_38}",},			--menpai15
	[16]= {image = "set:Menpaishuxing image:Shuxing_KunLun", Tooltip = "#cfff263Côn Lôn",},			--menpai16 Con Lon
}
-- b¸ c¤m chï hüy bö Ph± Thông Công Kích kÛ nång, t×ng môn phái mµt cái, ð£c tä phäi không, trong ngoài tuy r¢ng ¤n trình tñ viªt Ðích, nhßng là mµt khi thay ð±i trình tñ li«n GG.
local g_nobanskill = {--menpai15 mptodo
	281,311,341,371,401,431,461,491,521,760,2900,3430,3800,3828,3935,3000
}
local g_optionbtnattr = {
	special = { num=5, text={"#{ZDZD_200724_10}","#{ZDZD_200724_11}","#{ZDZD_200724_12}","#{ZDZD_20220815_08}","Chiêu ðánh"} },	-- [skillpage]
	normal = { num=4, text={"#{ZDZD_200724_10}","#{ZDZD_200724_12}","#{ZDZD_20220815_08}","Chiêu ðánh"} },
}

local g_configdef = {
	useskill = 17,
	usepotion = 3,
	userecover = 4,
	usepet = 2,
	useswitch = 2,
}

local g_optionpagedef = {
	recoverinfo = 1,	-- ??
	recoverskill = 2,	-- ????
	petskill = 3,		-- ????
}

local g_rateautoselect = 2
local g_ratevalue = {
	30,50,70,
}

-- süng v§t kÛ nång ph¯i trí. Màu xanh biªc na t¾i ðßþc ra vë không th¬ thông døng, viªt chªt ði
local g_recoverpetskill = {
	{ 686, 687, },	-- ??? ????
	{ 696, 697, },	-- ??? ????
}

local g_specialrecoverskill = 3 -- ???????

-- c§n chiªn môn phái  Thiªu Lâm  Minh Giáo  Cái Bang  Thiên S½n
local g_autoattackskill_melee_mp = {
	0,1,2,7,10,16,
}

-- cái nút v¸ trí ði«u chïnh  
local g_autoattackskill_nofightpos = {
	new = "{{0.000000,40.000000},{0.000000,365.000000}}",
	old = "{{0.000000,8.000000},{0.000000,365.000000}}",
	btnnew = "{{1.000000,-150.000000},{1.000000,-40.000000}}",
	btnold = "{{1.000000,-105.000000},{1.000000,-40.000000}}",
}
--===================================c¯ ð¸nh ðÕi lßþng không ð±i END==========================================================

function AutoAttackSkill_PreLoad()
	this:RegisterEvent("TRIGGER_ZIDONGZHANDOU")
	this:RegisterEvent("BATTLE_ASSIST_EVENT")
	this:RegisterEvent("TOGLE_LIFE_PAGE")
	this:RegisterEvent("TOGLE_SKILL_BOOK")
	this:RegisterEvent("TOGLE_COMMONSKILL_PAGE")
	this:RegisterEvent("SKILL_UPDATE")
	this:RegisterEvent("CHANGE_PETSKILL_BAR")
	this:RegisterEvent("UNIT_EXP")		-- [autolevel] 13/12/2026
	this:RegisterEvent("UNIT_LEVEL")	-- [autolevel]
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")

	this:RegisterEvent("PLAYER_LEAVE_WORLD")
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function AutoAttackSkill_OnLoad()
	-- tiªn hành UInµi dung t± hþp
	local _prefix = "AutoAttackSkill_"
	local makeGroup = function(action)
		return _G[_prefix..action]
	end
	local makeSkillGroup = function(check,lockp,lock,ban,unlock,action)
		return {
			["check"] = _G[_prefix..check],
			["lockp"] = _G[_prefix..lockp],
			["lock"] = _G[_prefix..lock],
			["ban"] = _G[_prefix..ban],
			["unlock"] = _G[_prefix..unlock],
			["action"] = _G[_prefix..action],
		}
	end
	local makeXinfaGroup = function(check, action)
		return {
			["check"] = _G[_prefix..check],
			["action"] = _G[_prefix..action],
		}
	end
	local makeoptionsGroup = function(_prefix2,name,combo,btn,btntext,btn1,btntext1,btn2,btntext2)
		return {
			["parent"] = _G[_prefix.._prefix2],
			["name"] = _G[_prefix.._prefix2..name],
			["combo"] = _G[_prefix.._prefix2..combo],
			["btnlist"] = {
				_G[_prefix.._prefix2..btn],
				_G[_prefix.._prefix2..btntext],
				_G[_prefix.._prefix2..btn1],
				_G[_prefix.._prefix2..btntext1],
				_G[_prefix.._prefix2..btn2],
				_G[_prefix.._prefix2..btntext2],
			}
		}
	end
	g_uiskillactions = {
		makeSkillGroup("Zhaoshi1", "Background1", "lock1", "Jin1", "OK1", "Zhaoshi1"),
		makeSkillGroup("Zhaoshi2", "Background2", "lock2", "Jin2", "OK2", "Zhaoshi2"),
		makeSkillGroup("Zhaoshi3", "Background3", "lock3", "Jin3", "OK3", "Zhaoshi3"),
		makeSkillGroup("Zhaoshi4", "Background4", "lock4", "Jin4", "OK4", "Zhaoshi4"),
		makeSkillGroup("Zhaoshi5", "Background5", "lock5", "Jin5", "OK5", "Zhaoshi5"),
	}
	g_uixfskillactions = {
		makeXinfaGroup("Xinfa1", "Xinfa1"),
		makeXinfaGroup("Xinfa2", "Xinfa2"),
		makeXinfaGroup("Xinfa3", "Xinfa3"),
		makeXinfaGroup("Xinfa4", "Xinfa4"),
		makeXinfaGroup("Xinfa5", "Xinfa5"),
		makeXinfaGroup("Xinfa6", "Xinfa6"),
		makeXinfaGroup("Xinfa7", "Xinfa7"),
	}
	g_uiskilloptions = {
		makeoptionsGroup("Explain1","_Blood","_BloodHuiFu",
		"_Blood30","_Blood30Text","_Blood50","_Blood50Text","_Blood70","_Blood70Text") ,
		makeoptionsGroup("Explain2","_Blood","_BloodHuiFu",
		"_Blood30","_Blood30Text","_Blood50","_Blood50Text","_Blood70","_Blood70Text") ,
		makeoptionsGroup("Explain3","_Blood","_BloodHuiFu",
		"_Blood30","_Blood30Text","_Blood50","_Blood50Text","_Blood70","_Blood70Text") ,
	}
	g_uirrskilloptions = {
		makeoptionsGroup("Skill1","_Blood","_Blood",
		"_Blood30","_Blood30Text","_Blood50","_Blood50Text","_Blood70","_Blood70Text") ,
		makeoptionsGroup("Skill2","_Blood","_Blood",
		"_Blood30","_Blood30Text","_Blood50","_Blood50Text","_Blood70","_Blood70Text") ,
		makeoptionsGroup("Skill3","_Blood","_Blood",
		"_Blood30","_Blood30Text","_Blood50","_Blood50Text","_Blood70","_Blood70Text") ,
	}
	g_uipageactions = {
		makeGroup("CommonlySkill"),
		makeGroup("AutoAttackSkill"),
		makeGroup("LifeSkill"),
		makeGroup("AutoAttack"),
	}
	g_uioptionsactions = {
		makeGroup("Setting1"),
		makeGroup("Setting2"),
		makeGroup("Setting3"),
		makeGroup("Setting4"),	-- [autobuff] Nga Mi
		makeGroup("Setting5"),	-- [skillpage]
	}
	g_uicommoninfo = {
		mpicon = makeGroup("MenPai_ICON"),
		atbdesc = makeGroup("MenPai_Attr_Intro"),
		fight = makeGroup("Fight"),
		title = makeGroup("Frame_Title"),
		skill = makeGroup("Skill_Bk"),
		explain = makeGroup("Explain_Bk"),
		noattackhm = makeGroup("NoFightBtn"),
		longfight = makeGroup("LongFightBtn"),
		fightbg = makeGroup("LongFight_Button"),
		nofightbg = makeGroup("NoFight_Button"),
	}
	g_unifiedposistion = AutoAttackSkill_Frame:GetProperty("UnifiedPosition")
end

function AutoAttackSkill_OnEvent(event)
	if event == "UNIT_EXP" or event == "UNIT_LEVEL" then	-- [autolevel]
		AutoAttackSkill_AutoLevel_OnExp(event)
		return
	end
	if event == "TRIGGER_ZIDONGZHANDOU" then
		AutoAttackSkill_AttackEvent(arg0)
	elseif event == "BATTLE_ASSIST_EVENT"  then
		AutoAttackSkill_UpdateBaseUI()
	elseif event == "SKILL_UPDATE" and this:IsVisible() then
		AutoAttackSkill_UpdateSkillUI()
	elseif event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() then
		if g_data.option == g_optionpagedef.recoverinfo then
			AutoAttackSkill_UpdateOptionUI()
		end
	elseif event == "ADJEST_UI_POS"  then
		AutoAttackSkill_OnResetPos()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		AutoAttackSkill_OnResetPos()
	elseif  event == "TOGLE_SKILL_BOOK" or
		event == "TOGLE_LIFE_PAGE" or
		event == "TOGLE_COMMONSKILL_PAGE" or 
		event == "PLAYER_LEAVE_WORLD" then
		AutoAttackSkill_OnClose()
	end
end

--================= localhàm s¯  =====================
----------------------------------------------------------------------------------------------------

local function datareset()
	g_data.xfselect = 1
	g_data.curxfid = 1
	g_data.option = 1
end

local function getpetskill()
	return g_recoverpetskill
end

local function getlongrangeskillvalue()
	-- 13/12/2026: tat "danh quai tu xa": phai ngoai cong chi co chieu can chien -> dung yen bao "Vuot qua pham vi"
	do return 0 end
	if g_configdata.useSwitch[2] > 0 then
		return 0
	else
		return 1
	end
end

-- 09/12/2026 auto chi danh chieu mac dinh F1 + Tieu Dao Khe Son Hanh Lu (535), hoi chieu xong la danh
local g_autoextraskill = { 535 }
local function isautoskill(skillid)
	for i, v in ipairs(g_nobanskill) do if v == skillid then return 1 end end
	for i, v in ipairs(g_autoextraskill) do if v == skillid then return 1 end end
	return 0
end

-- [skillpick] 13/12/2026: nguoi choi tu chon chieu auto danh (F1 luon bat, chieu khac mac dinh tat).
-- Luu Variable AutoSkillPick = "<phai>:<17 so 0/1>" theo thu tu Farm_GetSkillIds; doi phai thi bo.
local g_autopick = { mp = -1, bits = {} }
local function autoskill_pick_load()
	local mp = Player:GetData("MEMPAI")
	if g_autopick.mp == mp then return end
	g_autopick.mp = mp
	g_autopick.bits = {}
	local str = Variable:GetVariable("AutoSkillPick") or ""
	local head = tostring(mp)..":"
	if string.sub(str, 1, string.len(head)) == head then
		local b = string.sub(str, string.len(head) + 1)
		for i = 1, 17 do
			if string.sub(b, i, i) == "1" then g_autopick.bits[i] = 1 end
		end
	end
end
local function autoskill_pick_get(n)
	autoskill_pick_load()
	return g_autopick.bits[n] or 0
end
local function autoskill_pick_toggle(n)
	autoskill_pick_load()
	if (g_autopick.bits[n] or 0) == 1 then g_autopick.bits[n] = nil else g_autopick.bits[n] = 1 end
	local b = ""
	for i = 1, 17 do b = b..(g_autopick.bits[i] or 0) end
	Variable:SetVariable("AutoSkillPick", tostring(g_autopick.mp)..":"..b, 1)
end

local function makecfgstr()
	local skillbuffer = ""
	local skilldata = BattleAssist:Farm_GetSkillIds() or {}
	for i=1,17 do
		local v = g_configdata.useskill[i]
		if skilldata[i] ~= nil and skilldata[i][2] ~= 5 then
			if isautoskill(skilldata[i][1]) > 0 then v = 1 else v = autoskill_pick_get(i) end
		end
		skillbuffer = skillbuffer..v
	end
	local ret = ""
	ret = ret..string.format("useskill=%s;", skillbuffer )
	ret = ret..string.format("usepotiont=%d,%d,%d;", g_configdata.usepotiont[1], g_configdata.usepotiont[2], g_configdata.usepotiont[3] )
	ret = ret..string.format("usepotion=%d%d%d;", g_configdata.usepotion[1], g_configdata.usepotion[2], g_configdata.usepotion[3] )
	ret = ret..string.format("usepotionc=%.3f,%.3f,%.3f;",g_configdata.usepotionc[1]/100.0,g_configdata.usepotionc[2]/100.0,g_configdata.usepotionc[3]/100.0)
	ret = ret..string.format("users=%.3f,%.3f,%.3f;",g_configdata.useRecoverSkill[1]/100.0,g_configdata.useRecoverSkill[2]/100.0,g_configdata.useRecoverSkill[3]/100.0)
	ret = ret..string.format("useps=%d,%d;",g_configdata.usePetSkill[1],g_configdata.usePetSkill[2])
	ret = ret..string.format("usepsc=%.3f,%.3f;",g_configdata.usePetSkillc[1],g_configdata.usePetSkillc[2])
	ret = ret..string.format("usepst=%d,%d;",g_configdata.usePetSkillt[1],g_configdata.usePetSkillt[2])
	ret = ret..string.format("EnableAttachHuman=%d;",g_configdata.useSwitch[1])
	ret = ret..string.format("EnableLongRangeSkill=%d;",getlongrangeskillvalue())
	ret = ret..string.format("TickTime=%d;",g_configdata.ticktime)
	ret = ret..string.format("SearchRange=%d;SelfRange=%d;",30,35)
	return ret
end

local function initconfigdata()
	local us, upt, up, upc, urs, ps, ush = BattleAssist:Farm_GetConfigData()
	if not us then
		g_configdata.valid = 0
		return
	end

	for i=1, g_configdef.useskill do
		g_configdata.useskill[i] = tonumber(us[i])
	end
	for i=1, g_configdef.usepotion do
		g_configdata.usepotiont[i] = tonumber(upt[i])
		g_configdata.usepotion[i] = tonumber(up[i])
		g_configdata.usepotionc[i] = tonumber(upc[i])
	end
	for i=1, g_configdef.userecover do
		g_configdata.useRecoverSkill[i] = tonumber(urs[i])
	end
	for i=1,g_configdef.usepet do
		g_configdata.usePetSkill[i] = tonumber( ps[i] )
		g_configdata.usePetSkillc[i] = tonumber( ps[2+i] )
		g_configdata.usePetSkillt[i] = tonumber( ps[4+i] )
	end
	for i=1,g_configdef.useswitch do
		g_configdata.useSwitch[i] = tonumber( ush[i] )
	end

	g_configdata.valid = 1
end

--================= ð¯i s¯ giá tr¸ tiªn hành tu chïnh  =====================
local function getmodifyvalue(data)
	if data >= 0 then
		local cnt = table.getn(g_ratevalue)
		for i=1, cnt do
			if g_ratevalue[i] >= data then
				return i, g_ratevalue[i]
			end
		end
	end

	return g_rateautoselect, g_ratevalue[g_rateautoselect]
end

local function getoptionbasevalue()
	local ret = g_ratevalue[g_rateautoselect]
	return ret, g_rateautoselect
end

local function getoptiondatabyid(id)
	if g_ratevalue[id] ~= nil then
		return g_ratevalue[id]
	else
		return getoptionbasevalue()
	end
end
--================= v¾i ti¬u btntiªn hành xØ lý  =====================
-- h: Ngang id  l: D÷c id
local function uibtnoptionupdate(l,h)
	local uill = g_uiskilloptions[h]
	if uill ~= nil then
		local cnt = table.getn(uill.btnlist or {})
		for i=1, cnt do
			-- tiên tiªn ði uinµi dung bi¬u hi®n
			if math.mod(i,2) == 0 then
				local id = math.floor( i/2 )
				uill.btnlist[i]:SetText(getoptiondatabyid(id))
			else
				uill.btnlist[i]:SetCheck(0)
			end
		end
		if l > 0 and l <= cnt then
			uill.btnlist[l*2 - 1]:SetCheck(1)
		end
	end
end

-- h: Ngang id  l: D÷c id h°i phøc trang ký dùng
local function uibtnrroptionupdate(l,h)
	local uill = g_uirrskilloptions[h]
	if uill ~= nil then
		local cnt = table.getn(uill.btnlist or {})
		for i=1, cnt do
			-- tiên tiªn ði uinµi dung bi¬u hi®n
			if math.mod(i,2) == 0 then
				local id = math.floor( i/2 )
				uill.btnlist[i]:SetText(getoptiondatabyid(id))
			else
				uill.btnlist[i]:SetCheck(0)
			end
		end
		if l > 0 and l <= cnt then
			uill.btnlist[l*2 - 1]:SetCheck(1)
		end
	end
end


-- cån cÑ hß¾ng dçn tra cÑu, tìm ðßþc ð¯i Ñng tâm pháp kÛ nång v¾i dùng skillph¯i trí v¸ trí
local function getskillbyxf(xfid,idx)
	local skillaction = g_uiskillactions[idx]
	if skillaction ~= nil then
		local sumskill,index,skillid = GetActionNum("skill"), 1, -1
		for i=1, sumskill do
			local skillaction = EnumAction(i-1, "skill")
			if skillaction:GetID() ~= -1 and skillaction:GetOwnerXinfa() == xfid then
				if idx == index then
					skillid = LifeAbility : GetLifeAbility_Number(skillaction:GetID())
					-- có th¬ làm cho dùng kÛ nång IDl¤y ra ði ra
					local skilldata,unlocklist = BattleAssist:Farm_GetSkillIds(),{}
					for i, v in ipairs(skilldata) do
						local id = v[1]
						if skillid == id then
							return i, skillid
						end
					end
				end
				index = index+1
			end
		end
	end
	return -1,-1
end

--================= hay không có th¬ sØ døng kÛ nång  =====================
local function isusefulskill(skillid)
	local islearn,isrequire = Player:GetSkillInfo(skillid,"learn"),Player:GetSkillInfo(skillid,"isequirement")
	if islearn and isrequire then
		return 1
	end

	return 0
end


--================ hay không ðÕt t¾i ðÕo cø sØ døng hÕn chª  =====================
local function iscanuseitem(itemid)
	local cnt = PlayerPackage:CountAvailableItemByIDTable( itemid )
	if cnt > 0 then
		-- hay không có th¬ sØ døng
		local needlv = PlayerPackage : GetItemNeedLvByIndex(itemid)
		local myLevel = Player:GetData("LEVEL")
		if needlv ~= nil and needlv <= myLevel then
			return 1
		else
			PushDebugMessage("#{ZDZD_200724_16}")
			return 0
		end
	else
		PushDebugMessage("#{ZDZD_200724_15}")
		return 0
	end
end

--================= hay không là phäi sØ døng kÛ nång  =====================
local function isnobanskill(skillid)
	for i, v in ipairs(g_nobanskill) do
		if v == skillid then
			return 1
		end
	end
	return 0
end

--================= hay không có th¬ công kích ngß¶i ch½i  =====================
local function isbanattackplayer()
	if g_configdata.useSwitch[1] > 0 then
		return 0
	end

	return 1
end

--================= hay không có th¬ công kích ngß¶i ch½i  =====================
local function autoattackskill_ismeleemp()
	local mpid = Player : GetData("MEMPAI")
	for i, v in ipairs(g_autoattackskill_melee_mp) do
		if v == mpid then
			return 1
		end
	end

	return 0
end

--================= localhàm s¯  End=====================
--------------------------------------------------------------------------------------

--================= m¾i b¡t ð¥u hoá trang m£t s¯ li®u  =====================
function AutoAttackSkill_InitData()
	datareset()
	initconfigdata()

end
--================= bi¬u hi®n UInµi dung  =====================
function AutoAttackSkill__OnShowUI()
	AutoAttackSkill_UpdateBaseUI()
	AutoAttackSkill_UpdateSkillUI()
	AutoAttackSkill_UpdateOptionUI()
	
	-- cam ch¸u lña ch÷n ngß¶i thÑ nh¤t tâm pháp
	AutoAttackSkill_XinFa_Clicked(1)
	this:Show()
end

--================= bi¬u hi®n mµt ít trø cµt nµi dung  =====================
function AutoAttackSkill_UpdateBaseUI()
	-- xØ lý tñ ðµng chiªn ð¤u cái nút
	local isworking = BattleAssist:IsWorking()
	if isworking then
		g_uicommoninfo.fight:SetText("#{ZDZD_200724_28}")
	else
		g_uicommoninfo.fight:SetText("#{ZDZD_200724_27}")
	end
	-- thiªt trí trang ký cái nút lña ch÷n trÕng thái
	local pagecnt = table.getn(g_uipageactions)
	for i=1, pagecnt do
		g_uipageactions[i]:SetCheck(0)
	end
	if g_curpage <= pagecnt then
		g_uipageactions[g_curpage]:SetCheck(1)
	end

	-- thiªt trí trang kí tên tñ
	g_uicommoninfo.title:SetText("#{ZDZD_200724_09}")

	-- thiªt trí hay không công kích ngß¶i ch½i
	-- local isbanattack = isbanattackplayer()
	-- g_uicommoninfo.noattackhm:SetCheck(isbanattack)

	-- thiªt trí hay không sØ døng vi­n trình công kích
	local check = 1
	if g_configdata.useSwitch[2] > 0 then
		check = 0
	end
	g_uicommoninfo.longfight:SetCheck(check)
	
	local meleeshow = autoattackskill_ismeleemp()
	if meleeshow > 0 then
		g_uicommoninfo.fightbg:Hide()
		-- g_uicommoninfo.nofightbg:SetProperty("UnifiedPosition", g_autoattackskill_nofightpos.old)
		g_uicommoninfo.fight:SetProperty("UnifiedPosition", g_autoattackskill_nofightpos.btnold)
	else
		g_uicommoninfo.fightbg:Hide()
		-- g_uicommoninfo.nofightbg:SetProperty("UnifiedPosition", g_autoattackskill_nofightpos.new)
		g_uicommoninfo.fight:SetProperty("UnifiedPosition", g_autoattackskill_nofightpos.btnnew)
	end

	-- thiªt trí v¸ trí
	if not this:IsVisible() then
		local pos = Variable:GetVariable("SkillUnionPos")
		if pos ~= nil then
			AutoAttackSkill_Frame:SetProperty("UnifiedPosition", pos)
		end
	end
end

--================= v¾i kÛ nång UItiªn hành nµi dung ð±i m¾i  =====================
function AutoAttackSkill_UpdateSkillUI()
	local mpid = Player:GetData("MEMPAI")

	local xfcnt,skillcnt = table.getn(g_uixfskillactions), table.getn(g_uiskillactions)
	-- không cØa phái
	if mpid == g_invalidmenpai then
		for i=1, xfcnt do
			g_uixfskillactions[i].action:SetActionItem(-1)
		end
		for i=1, skillcnt do
			g_uiskillactions[i].action:SetActionItem(-1)
			g_uiskillactions[i].lockp:Hide()
		end

		g_uicommoninfo.atbdesc:Hide()
		g_uicommoninfo.mpicon:Hide()
	else
		-- xØ lý thuµc tính nêu lên
		g_uicommoninfo.mpicon:SetToolTip(g_menpaiattr[mpid].tooltip)
		g_uicommoninfo.mpicon:SetProperty("Image",g_menpaiattr[mpid].image)
		-- 09/12/2026 sua: truoc day "local str" trong if che bien ngoai -> phai nao cung hien Con Lon
		local str = GetDictionaryString( "MPZSX_20071221_0" .. (mpid +1) )
		if mpid == 10 then
			str = "Mµ Dung"
		elseif mpid == 11 then
			str = "Ðß¶ng Môn"
		elseif mpid == 12 then
			str = "QuÖ C¯c"
		elseif mpid == 13 then
			str = "Ðào Hoa Ðäo"
		elseif mpid == 14 then
			str = "Tuy®t Tình C¯c"
		elseif mpid == 15 then
			str = "Ác Nhân C¯c"
		elseif mpid == 16 then
			str = "Côn Lôn"
		end
		g_uicommoninfo.atbdesc:SetText("#Y" .. str)
		g_uicommoninfo.atbdesc:Show()
		g_uicommoninfo.mpicon:Show()
		for i=1, xfcnt do
			local action = EnumAction(i-1, "xinfa")
			if action:GetID() ~= 0 then
				g_uixfskillactions[i].action:SetActionItem(action:GetID())
			end
		end
		
		AutoAttackSkill_UpdateSkillUIByXF()
	end

end
--================= cån cÑ tâm pháp ð¯i Ñng ðßþc cø th¬ kÛ nång UItiªn hành nµi dung ð±i m¾i  =====================
-- notice: G_data. Curxfid c¥n tiªn hành trß¾c tiên tiªn hành tính toán phú giá tr¸
function AutoAttackSkill_UpdateSkillUIByXF()

	-- có th¬ làm cho dùng kÛ nång IDl¤y ra ði ra
	local skilldata,unlocklist = BattleAssist:Farm_GetSkillIds(),{}
	for i, v in ipairs(skilldata) do
		local id = v[1]
		unlocklist[id] = i
	end

	-- xØ lý trß¾c m£t kÛ nång action
	local skillcnt = table.getn(g_uiskillactions)
	for i=1, skillcnt do
		g_uiskillactions[i].action:SetActionItem(-1)
		g_uiskillactions[i].lockp:Hide()
	end

	-- 10TL ån kh¾p, r§p khuôn
	local sumskill,idx,ownlist = GetActionNum("skill"), 1, {}
	for i=1, sumskill do
		local skillaction = EnumAction(i-1, "skill")
		local defid = skillaction:GetDefineID()	-- 06/12/2026 the kiem Con Lon + chan tran
		if not (defid == 3004 or defid == 3005 or defid == 3007 or defid == 3011 or defid == 3013 or defid == 3014 or defid == 3016 or defid == 3017 or defid == 3167 or defid == 3168 or defid == 3172 or defid == 3173 or defid == 3174 or defid == 3175) and g_uiskillactions[idx] ~= nil and skillaction:GetOwnerXinfa() == g_data.curxfid and skillaction:GetDefineID() ~= 3294  and skillaction:GetDefineID() ~= 3295 and skillaction:GetDefineID() ~= 787 then
			local actionid = skillaction:GetID()
			g_uiskillactions[idx].action:SetActionItem(actionid)
			ownlist[idx] = LifeAbility : GetLifeAbility_Number(actionid)
			idx = idx+1
		end
	end

	-- xØ lý ð° tiêu trÕng thái
	for i=1, skillcnt do
		-- nên kÛ nång là t°n tÕi Ðích
		local id = ownlist[i]
		if id ~= nil then
			-- phán ðoán kÛ nång hay không c¤m dùng nên kÛ nång, ph± công kÛ nång cûng s¨ b¸ c¤m dùng
			if unlocklist[id] == nil then	-- [skillpick] chieu nao trong bang auto cung chon duoc
				g_uiskillactions[i].lock:Hide()
				g_uiskillactions[i].ban:Show()
				g_uiskillactions[i].unlock:Hide()
			else
				-- b¡t ð¥u ð÷c thü ph¯i trí
				local isuseful = isusefulskill(id)
				if isuseful > 0 then
					g_uiskillactions[i].lock:Hide()
					g_uiskillactions[i].ban:Hide()
					g_uiskillactions[i].unlock:Show()
					local isusing = g_configdata.useskill[unlocklist[id]]
					if isautoskill(id) > 0 then isusing = 1
					elseif skilldata[unlocklist[id]][2] ~= 5 then isusing = autoskill_pick_get(unlocklist[id]) end
					g_uiskillactions[i].unlock:SetCheck(isusing)
				else
					g_uiskillactions[i].lock:Show()
					g_uiskillactions[i].ban:Hide()
					g_uiskillactions[i].unlock:Hide()
				end
			end
			-- bi¬u hi®n trÕng thái
			g_uiskillactions[i].lockp:Show()
		else
			-- che d¤u t¤t cä trÕng thái UI
			g_uiskillactions[i].lockp:Hide()
		end
	end

end

--================= näy sinh cái m¾i ch÷n hÕng UInµi dung  =====================
function AutoAttackSkill_UpdateOptionBaseUI()
	-- tiên tiªn ði ch÷n hÕng cái nút ð±i m¾i
	local mpid,cnt,btnnum,list = Player:GetData("MEMPAI"),table.getn(g_uioptionsactions),2,{}
	if mpid == g_menpai_emei then
		btnnum = g_optionbtnattr.special.num
		list = g_optionbtnattr.special.text
	else
		btnnum = g_optionbtnattr.normal.num
		list = g_optionbtnattr.normal.text
	end

	for i=1, cnt do
		if i <= btnnum then
			g_uioptionsactions[i]:SetText(list[i])
			g_uioptionsactions[i]:Show()
		else
			g_uioptionsactions[i]:Hide()
		end
	end
	-- [autobuff] Nga Mi 4 nut (84px), phai khac 3 nut nhu goc
	local tabw = { {116, 0}, {116, 118}, {106, 236} }
	if btnnum >= 5 then	-- [skillpage] Nga Mi 5 nut
		tabw = { {66, 0}, {66, 68}, {66, 136}, {66, 204}, {66, 272} }
	elseif btnnum >= 4 then
		tabw = { {84, 0}, {84, 86}, {84, 172}, {84, 258} }
	end
	for i, v in ipairs(tabw) do
		g_uioptionsactions[i]:SetProperty("UnifiedSize", "{{0.000000,"..v[1]..".000000},{0.000000,24.000000}}")
		g_uioptionsactions[i]:SetProperty("UnifiedPosition", "{{0.000000,"..v[2]..".000000},{0.000000,0.000000}}")
	end

	if g_data.option == g_optionpagedef.recoverskill then
		g_uicommoninfo.skill:Show()
		g_uicommoninfo.explain:Hide()
	else
		g_uicommoninfo.skill:Hide()
		g_uicommoninfo.explain:Show()

		local optionscnt = table.getn(g_uiskilloptions or {})
		for i=1, optionscnt do
			g_uiskilloptions[i].parent:Hide()
		end
	end
	-- [autolevel] trang 4 = Thiet lap khac
	if g_data.option == 4 then
		AutoAttackSkill_AutoLevel_Show()
		AutoAttackSkill_Buff_Show()	-- [autobuff]
	else
		AutoAttackSkill_AutoLevel:Hide()
		AutoAttackSkill_Buff:Hide()
	end
	if g_data.option == 5 then	-- [skillpage] trang Chieu danh
		AutoAttackSkill_Atk_Show()
	else
		AutoAttackSkill_Atk:Hide()
	end
end

function AutoAttackSkill_UpdateOptionUI()

	AutoAttackSkill_UpdateOptionBaseUI()
	-- xØ lý thu¯c m£t biên tin tÑc
	if g_data.option == g_optionpagedef.recoverinfo then
		local cnt = table.getn(g_recoverInfo)
		if cnt > 0 then
			for i=1,cnt do
				g_recoverInfo[i]:update()
			end
		else
			g_recoverInfo = {}
			for i=1,3 do
				AutoAttackSkill_MakeRecoverInfo(i)
			end
		end
	elseif g_data.option == g_optionpagedef.recoverskill then
		local cnt = table.getn(g_recoverSkills)
		if cnt > 0 then
			for i=1,cnt do
				g_recoverSkills[i]:update()
			end
		else
			local recoverSkills = {}
			for i, v in ipairs(BattleAssist:Farm_GetSkillIds()) do
				if v[2] == 5 then
					table.insert( recoverSkills, { v, i } )
				end
			end
			g_recoverSkills = {}
			-- n½i này nhi«u nh¤t li«n 3 cái, vßþt qua ðªn s¨ có bi¬u hi®n v¤n ð«
			for i,v in ipairs(recoverSkills) do
				AutoAttackSkill_MakeRecoverSkillInfo( i, v[1], v[2] )
			end
		end
	elseif g_data.option == g_optionpagedef.petskill then
		local cnt,petskills = table.getn(g_petSkills),getpetskill()
		if cnt > 0 then
			for i=1,cnt do
				g_petSkills[i]:update(petskills[i])
			end
		else
			g_petSkills = {}
			for i,v in ipairs(petskills) do
				AutoAttackSkill_MakePetSkill(i,v)
			end
		end
	end

end

function AutoAttackSkill_DispatchCall( fn, ... )
	if not fn then
		return
	end
	fn( unpack(arg) )
end

function AutoAttackSkill_CallCb( i, key, ... )
	local inst = g_recoverInfo[i]
	if inst then
		AutoAttackSkill_DispatchCall( inst[key], inst, unpack(arg) )
	end
end

function AutoAttackSkill_CallCb2( i, key, ... )
	local inst = g_recoverSkills[i]
	if inst then
		AutoAttackSkill_DispatchCall( inst[key], inst, unpack(arg) )
	end
end

function AutoAttackSkill_CallCb3( i, key, ... )
	local inst = g_petSkills[i]
	if inst then
		AutoAttackSkill_DispatchCall( inst[key], inst, unpack(arg) )
	end
end

--================= xØ lý tñ ðµng chiªn ð¤u các th¶i gian  =====================
function AutoAttackSkill_AttackEvent(event)
	--PushDebugMessage("AutoAttackSkill_AttackEvent Ngã mu¯n ðánh m·". . Event)
	if event == "config_update" then
		--AutoAttackSkill_InitData()
		initconfigdata()
		BattleAssist:Farm_UpdateConfig(makecfgstr())
	elseif event == "config" then
		AutoAttackSkill_InitData()
		BattleAssist:Farm_UpdateConfig(makecfgstr())
		if g_configdata.valid == 0 then
			return
		end
		AutoAttackSkill__OnShowUI()
	elseif event == "start" then
		--AutoAttackSkill_InitData()
		-- bäo trì v¯n có trÕng thái
		initconfigdata()
		if g_configdata.valid == 0 then
			return
		else
			BattleAssist:Start("Farm",makecfgstr())
			AutoAttackSkill_Buff_OnFarm(1)	-- [autobuff]
		end
	elseif event == "stop" then
		BattleAssist:Stop()
		AutoAttackSkill_Buff_OnFarm(0)	-- [autobuff]
	end
end

--================= thu¯c thiªt trí  =====================
function AutoAttackSkill_MakeRecoverInfo( i )
	local texts = { "#{ZDZD_200724_13}", "#{ZDZD_200724_21}", "#{ZDZD_200724_22}" }
	local potions = BattleAssist:Farm_GetPotionIds(i)
	local delegate = {
		["updatecombo"] = function( self, select )
			g_uiskilloptions[i].combo:ResetList()
			-- hµi cam ch¸u tång thêm mµt cái không ð¬ dùng ch÷n hÕng
			g_uiskilloptions[i].combo:AddTextItem("#{ZDZD_200724_52}",0)
			
			local potionscnt = table.getn(potions or {})
			for j=1, potionscnt do
				local data = potions[j]
				local desc,cnt = PlayerPackage:GetItemName(data[1]),PlayerPackage:CountAvailableItemByIDTable( data[1] )
				if cnt > 0 then
					-- có ðßþc s¯ lßþng l¾n h½n 0, c¥n biªn hóa vån tñ bi¬u hi®n
					desc = ScriptGlobal_Format("#{ZDZD_200724_14}",desc,tostring(cnt))
				end
				g_uiskilloptions[i].combo:AddTextItem(desc,j)
			end
			-- trß¾c m£t có cam ch¸u lña ch÷n

			g_uiskilloptions[i].combo:SetCurrentSelect(select)
			g_uiskilloptions[i].parent:Show()
		end,
		["updatetext"] = function( self )
			local btnidx,rate = getmodifyvalue(g_configdata.usepotionc[i])
			g_uiskilloptions[i].name:SetText(ScriptGlobal_Format(texts[i], rate))
		end,
		["update"] = function( self )
			-- thu hoÕch trß¾c m£t Ngã sØ døng ðÕo cø
			local cur,potionscnt = 0, table.getn(potions or {})
			-- xØ lý UI
			g_uiskilloptions[i].combo:ResetList()
			if g_configdata.usepotion[i] == 0 then
				cur = 0 
			else
				--if p ~= nil then
					cur = g_configdata.usepotiont[i]
				--end
			end
			self:updatecombo(cur)
			-- b¡t ð¥u xØ lý cái nút lña ch÷n
			local btnidx,rate = getmodifyvalue(g_configdata.usepotionc[i])
			g_uiskilloptions[i].name:SetText(ScriptGlobal_Format(texts[i], rate))
			-- tiªn hành cái nút nµi dung lña ch÷n
			uibtnoptionupdate(btnidx,i)
		end,
		["onPosChange"] = function( self, select )
			-- nh§n ðßþc trß¾c m£t lña ch÷n l¾n nhö
			g_configdata.usepotionc[i] = getoptiondatabyid(select)
			-- näy sinh cái m¾i lña ch÷n cái nút
			uibtnoptionupdate(select,i)
			-- t°n træ ph¯i trí
			BattleAssist:Farm_UpdateConfig(makecfgstr())
			BattleAssist:Farm_SetConfigData( g_configdata )
			AutoAttackSkill_CallCb( i, "updatetext" )
		end,
		["onSetPotionOk"] = function( self, typei )
			if g_configdata.usepotion[i] == 0 then
				if typei == 0 then
					return
				end
			elseif g_configdata.usepotiont[i] == typei then
				return
			end

			if typei == 0 then
				g_configdata.usepotion[i] = 0 
			else
				local data,select = potions[typei],0
				if iscanuseitem(data[1]) <= 0 then
					if g_configdata.usepotion[i] ~= 0 then
						select = g_configdata.usepotiont[i]
					end
					g_uiskilloptions[i].combo:SetCurrentSelect(select)
					return
				end
				g_configdata.usepotion[i] = 1
				g_configdata.usepotiont[i] = typei
			end
			--g_configdata.usepotionc[i] = getoptionbasevalue()

			BattleAssist:Farm_UpdateConfig(makecfgstr())
			BattleAssist:Farm_SetConfigData( g_configdata )
			-- näy sinh cái m¾i lña ch÷n cái nút
			--uibtnoptionupdate(g_rateautoselect,i)
			AutoAttackSkill_CallCb( i, "updatetext" )
		end,
	}
	g_recoverInfo[i] = delegate
	delegate:update()
end


function AutoAttackSkill_MakeRecoverSkillInfo( i, skillinfo, skillIdx )
	local texts = { "#{ZDZD_200724_47}","#{ZDZD_200724_48}","#{ZDZD_200724_50}",  }
	local delegate = {
		["update"] = function( self )
			-- xØ lý UI
			local max = table.getn(g_uiskilloptions)
			if i > max then
				PushDebugMessage("g_uiskilloptions: Table is error")
				return
			end

			-- nh§n ðßþc Ngã trß¾c m£t kÛ nång ID
			local id = skillinfo[1]
			-- [skillpick] ti le tu nhap: hien dung so da chon, nut 30/50/70 chi sang khi trung
			local rate = tonumber(g_configdata.useRecoverSkill[i]) or 50
			local btnidx = 0
			for k, rv in ipairs(g_ratevalue) do if rv == rate then btnidx = k end end
			AutoAttackSkill_RecoverPct_Set(i, rate)
			local text = ScriptGlobal_Format(texts[i], rate)
			if i == g_specialrecoverskill then
				local islearn = Player:GetSkillInfo(id,"learn")
				if not islearn then
					text = ScriptGlobal_Format("#{ZDZD_200724_49}", rate)
				end
			end
			g_uirrskilloptions[i].name:SetText(text)
			-- tiªn hành cái nút nµi dung lña ch÷n
			uibtnrroptionupdate(btnidx,i)

			--local isusing = g_configdata.useskill[skillIdx]
		end,
		["onPosChange"] = function( self, select )
			-- cam ch¸u lña ch÷n 50
			g_configdata.useRecoverSkill[i] = getoptiondatabyid(select)
			-- näy sinh cái m¾i lña ch÷n cái nút
			--uibtnoptionupdate(g_rateautoselect,i)
			AutoAttackSkill_CallCb2( i, "update" )
			BattleAssist:Farm_UpdateConfig(makecfgstr())
			BattleAssist:Farm_SetConfigData( g_configdata )
		end,
	}	
	g_recoverSkills[i] = delegate
	delegate:update()
end

-- [skillpick] 13/12/2026 Nga Mi: o "Nhap: [__] %" cho tung chieu hoi mau (1-99)
local g_rpct_setting = 0
function AutoAttackSkill_RecoverPct_Set(i, rate)
	local lb = _G["AutoAttackSkill_Skill"..i.."_PctLabel"]
	local e = _G["AutoAttackSkill_Skill"..i.."_Pct"]
	if lb ~= nil then lb:SetText("Nh§p:") end
	if e == nil then return end
	g_rpct_setting = 1
	e:SetText(tostring(rate))
	g_rpct_setting = 0
end

function AutoAttackSkill_RecoverPct_Changed(i)
	if g_rpct_setting == 1 or g_data.option ~= g_optionpagedef.recoverskill or g_recoverSkills[i] == nil then
		return
	end
	local e = _G["AutoAttackSkill_Skill"..i.."_Pct"]
	local n = tonumber(e:GetText() or "")
	if n == nil or n < 1 then
		return
	end
	if n > 99 then n = 99 end
	g_configdata.useRecoverSkill[i] = n
	AutoAttackSkill_CallCb2( i, "update" )
	BattleAssist:Farm_UpdateConfig(makecfgstr())
	BattleAssist:Farm_SetConfigData( g_configdata )
end

-- [autobuff] 13/12/2026: tu buff chieu phu tro khi dang auto Farm. Game.exe khong co loai buff va dung chieu tay
-- se dung auto, nen: Stop -> DoAction chieu buff (o an BuffCaster) -> doi 0.8s + van khi -> Start("Farm") nhu nut Chien.
-- Du lieu setup/autobuff-20261213/buffdata.py: {skill, hoi chieu ms, van khi ms, nhom loai tru, {ma ImpactSEData}}
local g_autobuff_data = {
-- [skillpage] 13/12/2026: chi chieu buff ban than (bo chieu can chon muc tieu va chieu tran/doi)
	[0] = { {289,120000,0,103,{103}}, {292,30000,5000,105,{105}}, {293,120000,0,106,{106}}, {296,30000,5000,105,{108}}, {297,90000,0,109,{109}}, {301,300000,0,59,{292}} },
	[1] = { {317,1200,0,115,{115}}, {322,30000,5000,117,{117}}, {326,30000,5000,117,{118}}, {331,300000,0,293,{293}}, {335,120000,0,581,{581}}, {3296,1200,0,3865,{3865}} },
	[2] = { {349,1200,0,129,{129}}, {352,30000,5000,126,{126}}, {356,30000,5000,126,{127}}, {357,65000,0,128,{128}} },
	[3] = { {376,1200,0,134,{134}}, {382,30000,5000,137,{137}}, {383,1200,10000,138,{138}}, {386,30000,5000,137,{140}}, {387,300000,0,141,{141}} },
	[4] = { {412,30000,5000,147,{147}}, {413,120000,0,246,{246}}, {416,30000,5000,147,{148}} },
	[5] = { {438,1200,0,158,{158}}, {439,600000,1500,116,{156}}, {442,30000,5000,159,{159}}, {446,30000,5000,161,{161}} },
	[6] = { {468,1200,0,168,{168}}, {472,30000,5000,171,{171}}, {476,30000,5000,172,{172}}, {477,120000,0,173,{173}} },
	[7] = { {498,103000,0,178,{178}}, {502,30000,3000,185,{185}}, {506,30000,3000,183,{183}} },
	[8] = { {522,30000,0,13184,{579}}, {528,60000,500,190,{190,474}}, {532,30000,5000,192,{196}}, {536,30000,5000,192,{192}}, {537,30000,0,193,{193}} },
	[10] = { {772,30000,5000,105,{1326}} },
	[11] = { {2907,1200,0,1308,{2611}}, {2912,30000,5000,105,{2614}}, {2913,120000,0,2615,{2615}}, {2916,30000,5000,105,{2617}}, {2917,60000,0,2618,{2618}} },
	[12] = { {3442,30000,5000,150,{3651}}, {3446,30000,5000,150,{3653}} },
	[13] = { {3812,30000,5000,150,{4406}}, {3813,120000,0,4341,{4341,4342,4343,4344,4345,4346,4347,4348,4349,4350,4351,4352}}, {3816,30000,5000,150,{4159}}, {3821,300000,0,4424,{4424}}, {3823,90000,0,4131,{4131}} },
	[15] = { {3947,30000,5000,9103,{9103}}, {3951,30000,5000,9106,{9106}} },
}
local g_ab = { mp = -1, pick = {}, farm = 0, resumeAt = 0, nexttry = {}, timer = 0 }

local function ab_now()
	local t = OSAPI:GetTickCount()
	if t < 0 then t = t + 4294967296 end
	return t
end

local function ab_load()
	local mp = Player:GetData("MEMPAI")
	if g_ab.mp == mp then return end
	g_ab.mp = mp
	g_ab.pick = {}
	g_ab.nexttry = {}
	local str = Variable:GetVariable("AutoBuffPick") or ""
	local head = tostring(mp)..":"
	if string.sub(str, 1, string.len(head)) == head then
		for v in string.gfind(string.sub(str, string.len(head) + 1), "%d+") do
			g_ab.pick[tonumber(v)] = 1
		end
	end
end

local function ab_save()
	local str = tostring(g_ab.mp)..":"
	local sep = ""
	for k, v in pairs(g_ab.pick) do
		str = str..sep..k
		sep = ","
	end
	Variable:SetVariable("AutoBuffPick", str, 1)
end

local function ab_list()
	ab_load()
	return g_autobuff_data[g_ab.mp] or {}
end

local function ab_hasbuff(b)
	for i, se in ipairs(b[5]) do
		if DataPool:IfHaveBuffByID(se) == 1 then return 1 end	-- [autobuff] CheckBuffImpactExist khong co trong Game.exe
	end
	return 0
end

local function ab_actionid(sid)
	local n = GetActionNum("skill")
	for i = 1, n do
		local a = EnumAction(i - 1, "skill")
		if a:GetID() ~= -1 and a:GetDefineID() == sid then
			return a:GetID()
		end
	end
	return nil
end

function AutoAttackSkill_Buff_OnFarm(on)
	g_ab.farm = on
	g_ab.resumeAt = 0
	if on == 1 and g_ab.timer == 0 then
		SetTimer("AutoAttackSkill", "AutoAttackSkill_Buff_Tick()", 500)
		g_ab.timer = 1
	elseif on == 0 and g_ab.timer == 1 then
		KillTimer("AutoAttackSkill_Buff_Tick()")
		g_ab.timer = 0
	end
end

function AutoAttackSkill_Buff_Tick()
	local now = ab_now()
	if g_ab.resumeAt > 0 then
		if now < g_ab.resumeAt then
			return
		end
		g_ab.resumeAt = 0
		if g_ab.farm == 1 and not BattleAssist:IsWorking() then
			BattleAssist:Start("Farm", makecfgstr())
		end
		return
	end
	if g_ab.farm ~= 1 or not BattleAssist:IsWorking() then
		return
	end
	if (tonumber(Player:GetData("HP")) or 0) <= 0 then
		return
	end
	for i, b in ipairs(ab_list()) do
		local sid = b[1]
		if g_ab.pick[sid] == 1 and now >= (g_ab.nexttry[sid] or 0) and Player:GetSkillInfo(sid, "learn") and ab_hasbuff(b) == 0 then
			local aid = ab_actionid(sid)
			if aid ~= nil then
				local wait = b[2]
				if wait < 8000 then wait = 8000 end
				g_ab.nexttry[sid] = now + wait
				BattleAssist:Stop()
				PushDebugMessage("Tñ buff: "..(Player:GetSkillInfo(sid, "name") or tostring(sid)))	-- [skillpage]
				AutoAttackSkill_BuffCaster:SetActionItem(aid)
				AutoAttackSkill_BuffCaster:DoAction()
				g_ab.resumeAt = now + 800 + b[3]
				return
			end
		end
	end
end

function AutoAttackSkill_Buff_Show()
	local lst = ab_list()
	if table.getn(lst) > 0 then
		AutoAttackSkill_Buff_Title:SetText("Tñ buff khi ðang auto (tích chiêu mu¯n dùng):")
	else
		AutoAttackSkill_Buff_Title:SetText("Phái này chßa có chiêu buff phø trþ.")
	end
	for i = 1, 12 do
		local c = _G["AutoAttackSkill_Buff_C"..i]
		local t = _G["AutoAttackSkill_Buff_T"..i]
		local b = lst[i]
		if b ~= nil then
			local name = Player:GetSkillInfo(b[1], "name") or tostring(b[1])
			if not Player:GetSkillInfo(b[1], "learn") then
				name = "#cA0A0A0"..name
			end
			t:SetText(name)
			c:SetCheck(g_ab.pick[b[1]] or 0)
			c:Show()
			t:Show()
		else
			c:Hide()
			t:Hide()
		end
	end
	AutoAttackSkill_Buff:Show()
end

function AutoAttackSkill_Buff_Click(i)
	local lst = ab_list()
	local b = lst[i]
	if b == nil then
		return
	end
	if (g_ab.pick[b[1]] or 0) == 1 then
		g_ab.pick[b[1]] = nil
	else
		g_ab.pick[b[1]] = 1
		if b[4] > 0 then
			for k, o in ipairs(lst) do
				if o[1] ~= b[1] and o[4] == b[4] then
					g_ab.pick[o[1]] = nil
				end
			end
		end
	end
	g_ab.nexttry[b[1]] = 0
	ab_save()
	AutoAttackSkill_Buff_Show()
end

-- [skillpage] 13/12/2026: trang "Chieu danh": ten chieu danh cua phai + o tich (cung AutoSkillPick voi luoi icon).
-- Chieu thuong (F1 / isautoskill) luon bat; chieu hoi mau (loai 5) nam o trang khac nen khong hien.
local g_atkmap = {}
function AutoAttackSkill_Atk_Show()
	local sd = BattleAssist:Farm_GetSkillIds() or {}
	local k = 0
	g_atkmap = {}
	for n = 1, 17 do
		local v = sd[n]
		if v ~= nil and v[2] ~= 5 and k < 18 then
			k = k + 1
			g_atkmap[k] = n
			local id = v[1]
			local name = Player:GetSkillInfo(id, "name") or tostring(id)
			if not Player:GetSkillInfo(id, "learn") then
				name = "#cA0A0A0"..name
			end
			local on = autoskill_pick_get(n)
			if isautoskill(id) > 0 then on = 1 end
			_G["AutoAttackSkill_Atk_T"..k]:SetText(name)
			_G["AutoAttackSkill_Atk_C"..k]:SetCheck(on)
			_G["AutoAttackSkill_Atk_C"..k]:Show()
			_G["AutoAttackSkill_Atk_T"..k]:Show()
		end
	end
	for i = k + 1, 18 do
		_G["AutoAttackSkill_Atk_C"..i]:Hide()
		_G["AutoAttackSkill_Atk_T"..i]:Hide()
	end
	if k > 0 then
		AutoAttackSkill_Atk_Title:SetText("Chiêu dùng khi auto ðánh (tích = dùng):")
	else
		AutoAttackSkill_Atk_Title:SetText("Chßa có chiêu ðánh nào cho phái này.")
	end
	AutoAttackSkill_Atk:Show()
end

function AutoAttackSkill_Atk_Click(i)
	local n = g_atkmap[i]
	if n == nil then
		return
	end
	local v = (BattleAssist:Farm_GetSkillIds() or {})[n]
	if v == nil or v[2] == 5 then
		return
	end
	if isautoskill(v[1]) > 0 then
		PushDebugMessage("#{ZDZD_200724_53}")
		AutoAttackSkill_Atk_Show()
		return
	end
	autoskill_pick_toggle(n)
	BattleAssist:Farm_UpdateConfig(makecfgstr())
	AutoAttackSkill_UpdateSkillUIByXF()
	AutoAttackSkill_Atk_Show()
end

function AutoAttackSkill_MakePetSkill( i, info )
	local delegate = {
		["info"] = { -1, -1, -1, -1 },
		["updateText"] = function(self)
			local text = ""
			if i == 1 then
				text = ScriptGlobal_Format( "#{ZDZD_200724_13}", ""..g_configdata.usePetSkillc[i]  )
			elseif i == 2 then
				text = ScriptGlobal_Format( "#{ZDZD_200724_21}", ""..g_configdata.usePetSkillc[i]  )
			end
			g_uiskilloptions[i].name:SetText(text)

			local btnidx,rate = getmodifyvalue(g_configdata.usePetSkillc[i])
			uibtnoptionupdate(btnidx,i)
		end,
		["update"] = function( self, newinfo )
			self.info = newinfo
			
			g_uiskilloptions[i].combo:ResetList()
			-- hµi cam ch¸u tång thêm mµt cái không ð¬ dùng ch÷n hÕng
			g_uiskilloptions[i].combo:AddTextItem("#{ZDZD_200724_52}",0)
			local cnt,cur = table.getn(self.info),0
			for j=1, cnt do
				local name = Player:GetSkillInfo(self.info[j],"name")
				g_uiskilloptions[i].combo:AddTextItem(name,j)
				--if g_configdata.usePetSkillt[i] == self.info[j] then
				--end
			end
			cur = g_configdata.usePetSkillt[i] + 1
			if g_configdata.usePetSkill[i] == 0 then
				cur = 0 
			end

			g_uiskilloptions[i].combo:SetCurrentSelect(cur)
			g_uiskilloptions[i].parent:Show()
			self:updateText()
		end,
		["onPosChange"] = function( self ,select )
			--uibtnoptionupdate(select,i)
			g_configdata.usePetSkillc[i] = getoptiondatabyid(select)
			BattleAssist:Farm_UpdateConfig(makecfgstr())
			BattleAssist:Farm_SetConfigData( g_configdata )
			self:updateText()
		end,
		["onSetPotionOk"] = function( self, typei )
			if g_configdata.usePetSkill[i] == 0 then
				if typei == 0 then
					return
				end
			elseif g_configdata.usePetSkillt[i] + 1 == typei then
				return
			end

			local realtypei = typei - 1
			if typei == 0 then
				g_configdata.usePetSkill[i] = 0
			else
				g_configdata.usePetSkill[i] = 1
				g_configdata.usePetSkillt[i] = realtypei
			end
			--g_configdata.usePetSkillc[i] = getoptionbasevalue()
			BattleAssist:Farm_UpdateConfig(makecfgstr())
			BattleAssist:Farm_SetConfigData( g_configdata )

			-- näy sinh cái m¾i lña ch÷n cái nút
			--uibtnoptionupdate(g_rateautoselect,i)
			AutoAttackSkill_CallCb3( i, "updateText" )
		end,
	}
	g_petSkills[i] = delegate
	delegate:update(info)
end

---------------------------------------ði¬m ðánh sñ ki®n -----------------------------------------------------
function AutoAttackSkill_XinFa_Clicked(idx)
	local mpid = Player:GetData("MEMPAI")
	local xfcnt = table.getn(g_uixfskillactions)
	-- ði¬m không ði¬m ðô hµi tiªn hành trÕng thái hoàn nguyên
	for i=1, xfcnt do
		g_uixfskillactions[i].check:SetPushed(0)
	end

	-- không cØa phái
	if mpid == g_invalidmenpai then
		return
	else
		if idx > 0 and idx <= xfcnt then
			local action = EnumAction(idx-1, "xinfa")
			g_data.curxfid = action:GetID()
			AutoAttackSkill_UpdateSkillUIByXF()
			
			g_uixfskillactions[idx].check:SetPushed(1)
			
			-- tß½ng ðß½ng cam ch¸u ði¬m ðánh ngß¶i thÑ nh¤t kÛ nång lan, nhìn hÕ, nguyên bän môn phái kÛ nång lan không có tiªn hành cam ch¸u lña ch÷n
			--AutoAttackSkill_Skill_Clicked(1)
		end
	end
end

function AutoAttackSkill_Skill_Clicked(idx)
	local xfcnt = table.getn(g_uiskillactions)
	-- ði¬m không ði¬m ðô hµi tiªn hành trÕng thái hoàn nguyên
	for i=1, xfcnt do
		g_uiskillactions[i].action:SetPushed(0)
	end
	if idx > 0 and idx <= xfcnt then
		g_uiskillactions[idx].action:SetPushed(1)
	end
end

function AutoAttackSkill_SkillLock_Clicked(idx)
	local mpid = Player:GetData("MEMPAI")
	-- không cØa phái
	if mpid == g_invalidmenpai then
		return
	else
		local n,skillid = getskillbyxf(g_data.curxfid,idx)
		if n < 0 then
			return
		end
		-- ph± công kÛ nång, c¤m ði¬m ðánh hüy bö
		if isautoskill(skillid) > 0 then
			PushDebugMessage("#{ZDZD_200724_53}")
			g_uiskillactions[idx].unlock:SetCheck(1)
			return
		end
		-- phán ðoán kÛ nång hay không h÷c ðßþc , hi®n giai ðoÕn cam ch¸u sØ døng kÛ nång cûng có th¬ thiªt trí, chÆng qua bi¬u hi®n giäi khóa mà thôi
		-- c¡t trÕng thái
		local sd = BattleAssist:Farm_GetSkillIds()[n]
		if sd ~= nil and sd[2] ~= 5 then	-- [skillpick]
			autoskill_pick_toggle(n)
			BattleAssist:Farm_UpdateConfig(makecfgstr())
			AutoAttackSkill_UpdateSkillUIByXF()
			if g_data.option == 5 then AutoAttackSkill_Atk_Show() end	-- [skillpage]
			return
		end
		if g_configdata.useskill[n] == 1 then
			g_configdata.useskill[n] = 0
		else
			g_configdata.useskill[n] = 1
		end

		BattleAssist:Farm_UpdateConfig(makecfgstr())
		BattleAssist:Farm_SetConfigData( g_configdata )

		AutoAttackSkill_UpdateSkillUIByXF()
	end
end

function AutoAttackSkill_Option_Click(idx)

	-- c¥n cån cÑ môn phái tiªn hành nµi dung ð£c thù xØ lý, nga mi không có ð® nh¸ ch÷n hÕng
	local mpid = Player:GetData("MEMPAI")
	if mpid == g_menpai_emei then
		-- nga mi có ði«u, so sánh ð£c thù có ba ch÷n hÕng, không làm xØ lý
	else
		-- bình thß¶ng tình hu¯ng, chï có hai cái ch÷n hÕng, 2 cái ch÷n hÕng hµi cam ch¸u tiªn hành tång lên lña ch÷n
		-- [autolevel] 13/12/2026: nut 2 = Ky nang tran thu (trang 3), nut 3 = Thiet lap khac (trang 4);
		-- truoc chi doi nut 3 nen nut 2 mo nham trang Hoi ky nang cua Nga Mi (hien chu %s0%)
		if idx >= 2 then
			idx = idx + 1
		end
	end

	g_data.option = idx

	AutoAttackSkill_UpdateOptionUI()
end

--================= tï l® ph¥n tråm tình hu¯ng  =====================
-- i: D÷c hß¾ng dçn tra cÑu  idx: Ngang hß¾ng dçn tra cÑu
function AutoAttackSkill_OptionPercent_Click(i, idx)
	if g_data.option == g_optionpagedef.recoverinfo then
		AutoAttackSkill_CallCb( i, "onPosChange", idx )
	elseif g_data.option == g_optionpagedef.petskill then
		AutoAttackSkill_CallCb3( i, "onPosChange", idx  )
	end
end

--================= h°i phøc kÛ nång ði¬m ðánh tình hu¯ng  =====================
function AutoAttackSkill_RecoverOptionPercent_Click(i, idx)
	if g_data.option == g_optionpagedef.recoverskill then
		AutoAttackSkill_CallCb2( i, "onPosChange", idx  )
	end
end

--================= hÕ lÕp ði«u biªn hóa  =====================
function AutoAttackSkill_ComboListSelectChanged(i)
	-- tiªn hành m¾i b¡t ð¥u ði«u ki®n phán ðoán
	if g_uiskilloptions[i] == nil then
		return
	end
	local szname, idx = g_uiskilloptions[i].combo:GetCurrentSelect()
	if idx == nil or idx == -1  then
		return
	end

	if g_data.option == g_optionpagedef.recoverinfo then
		AutoAttackSkill_CallCb( i, "onSetPotionOk", idx )
	elseif g_data.option == g_optionpagedef.petskill then
		AutoAttackSkill_CallCb3( i, "onSetPotionOk", idx  )
	end
end
--================= b¡t ð¥u công tác  =====================
function AutoAttackSkill_OnStartClick()
	local isworking = BattleAssist:IsWorking()
	if isworking then
		PushEvent("TRIGGER_ZIDONGZHANDOU","stop")
	else
		PushEvent("TRIGGER_ZIDONGZHANDOU","start")
	end	

	-- thüy chung mµt cái trÕng thái
	g_uicommoninfo.fight:SetCheck(0)
end

--================= hay không có th¬ công kích ngß¶i ch½i  =====================
function AutoAttackSkill_OnAttackHumanClick()
	-- thiªt trí hay không công kích ngß¶i ch½i
	if g_configdata.useSwitch[1] > 0 then
		g_configdata.useSwitch[1] = 0
	else
		g_configdata.useSwitch[1] = 0
	end
	-- ph¯i trí t°n træ
	BattleAssist:Farm_UpdateConfig(makecfgstr())
	BattleAssist:Farm_SetConfigData( g_configdata )

	local isattackplayer = isbanattackplayer()
	g_uicommoninfo.noattackhm:SetCheck(isattackplayer)
end

--================= hay không có th¬ công kích ngß¶i ch½i  =====================
function AutoAttackSkill_OnUseLongRangeSkillClick()
	-- thiªt trí hay không công kích ngß¶i ch½i
	if g_configdata.useSwitch[2] > 0 then
		g_configdata.useSwitch[2] = 0
	else
		g_configdata.useSwitch[2] = 1
	end
	
	-- ph¯i trí t°n træ
	BattleAssist:Farm_UpdateConfig(makecfgstr())
	BattleAssist:Farm_SetConfigData( g_configdata )

	local check = 1 
	if g_configdata.useSwitch[2] > 0 then
		check = 0
	end

	g_uicommoninfo.longfight:SetCheck(check)
end

--================= c¡t trang ký  =====================
function AutoAttackSkill_Page_Switch(page)
	
	if page > g_curpage or page < 0 then
		return
	end

	-- höi hay không bäo t°n s¯ li®u
	if g_StopCondition_AskSave_Flag == 0 then
		g_StopCondition_CallBack_Type = 100 + page
		if AutoAttackSkill_AskSave() == 1 then
			return
		end
	end

	if page == 5 then
		if DataPool:Lua_CheckOpenTalent() == 1 then
			ToggleTalentPage()
		else
			return
		end
	end
	-- ðóng cØa
	AutoAttackSkill_OnClose()
	-- Tá Khai các m£t biên
	if page == 1 then
		OpenCommonSkillPage()
	elseif page == 2 then
		local menpai = Player:GetData("MEMPAI")
		if menpai == g_invalidmenpai then 
			PushDebugMessage("#{ZDZD_200724_45}")
			return
		end
		OpenSkillBook()
	elseif page == 3 then
		OpenZhenfaFream()
	elseif page == 4 then
		OpenLifePage()
	end
end

function AutoAttackSkill_OnClose()
	-- ðóng cØa m£t biên th¶i ði¬m c¥n bäo t°n tß½ng ð¯i v¸ trí
	local unifiedpos = AutoAttackSkill_Frame:GetProperty("UnifiedPosition")
	Variable:SetVariable("SkillUnionPos", unifiedpos, 1)

	this:Hide()
end

--====================tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí =========================
function AutoAttackSkill_OnResetPos()
	AutoAttackSkill_Frame:SetProperty("UnifiedPosition",g_unifiedposistion)
end

--================= [autolevel] 13/12/2026: Thiet lap khac -> tu dong thang cap =====================
local g_autolevel = { loaded = 0, on = 0, to = 0, req = -1, max = 129, setting = 0 }

function AutoAttackSkill_AutoLevel_Load()
	if g_autolevel.loaded == 1 then
		return
	end
	g_autolevel.loaded = 1
	g_autolevel.on = tonumber(Variable:GetVariable("AutoLevelOn") or "0") or 0
	g_autolevel.to = tonumber(Variable:GetVariable("AutoLevelTo") or "0") or 0
end

function AutoAttackSkill_AutoLevel_Save()
	Variable:SetVariable("AutoLevelOn", tostring(g_autolevel.on), 1)
	Variable:SetVariable("AutoLevelTo", tostring(g_autolevel.to), 1)
end

function AutoAttackSkill_AutoLevel_Show()
	AutoAttackSkill_AutoLevel_Load()
	AutoAttackSkill_AutoLevel_Title:SetText("Tñ ðµng thång c¤p ðªn c¤p")
	AutoAttackSkill_AutoLevel_Tip1:SetText("Ðü kinh nghi®m s¨ tñ thång c¤p.")
	AutoAttackSkill_AutoLevel_Tip2:SetText("Ðánh d¤u ô bên trái ð¬ b§t, t¯i ða c¤p 129.")
	AutoAttackSkill_AutoLevel_Check:SetCheck(g_autolevel.on)
	local t = ""
	if g_autolevel.to > 0 then
		t = tostring(g_autolevel.to)
	end
	g_autolevel.setting = 1
	AutoAttackSkill_AutoLevel_Edit:SetText(t)
	g_autolevel.setting = 0
	AutoAttackSkill_AutoLevel:Show()
end

function AutoAttackSkill_AutoLevel_Read()
	local n = tonumber(AutoAttackSkill_AutoLevel_Edit:GetText() or "") or 0
	if n > g_autolevel.max then
		n = g_autolevel.max
	end
	g_autolevel.to = n
end

function AutoAttackSkill_AutoLevel_Check_Click()
	AutoAttackSkill_AutoLevel_Load()
	AutoAttackSkill_AutoLevel_Read()
	if g_autolevel.on == 1 then
		g_autolevel.on = 0
		PushDebugMessage("Ðã t¡t tñ ðµng thång c¤p.")
	else
		local lv = tonumber(Player:GetData("LEVEL")) or 0
		if g_autolevel.to <= lv then
			PushDebugMessage("Hãy nh§p c¤p mu¯n ðÕt (l¾n h½n c¤p hi®n tÕi, t¯i ða 129).")
		else
			g_autolevel.on = 1
			PushDebugMessage("Ðã b§t tñ ðµng thång c¤p ðªn c¤p "..tostring(g_autolevel.to))
		end
	end
	AutoAttackSkill_AutoLevel_Check:SetCheck(g_autolevel.on)
	AutoAttackSkill_AutoLevel_Save()
	g_autolevel.req = -1
	AutoAttackSkill_AutoLevel_Try()
end

function AutoAttackSkill_AutoLevel_Edit_Changed()
	if g_autolevel.setting == 1 then
		return
	end
	AutoAttackSkill_AutoLevel_Load()
	AutoAttackSkill_AutoLevel_Read()
	AutoAttackSkill_AutoLevel_Save()
	g_autolevel.req = -1
end

function AutoAttackSkill_AutoLevel_Try()
	if g_autolevel.on ~= 1 then
		return
	end
	local lv = tonumber(Player:GetData("LEVEL")) or 0
	if lv <= 0 then
		return
	end
	if lv >= g_autolevel.to or lv >= g_autolevel.max then
		g_autolevel.on = 0
		AutoAttackSkill_AutoLevel_Save()
		PushDebugMessage("Ðã ðÕt c¤p møc tiêu, t¡t tñ ðµng thång c¤p.")
		if AutoAttackSkill_Frame:IsVisible() and g_data.option == 4 then
			AutoAttackSkill_AutoLevel_Check:SetCheck(0)
		end
		return
	end
	local exp = tonumber(Player:GetData("EXP")) or 0
	local need = tonumber(Player:GetData("NEEDEXP")) or 0
	if need <= 0 or exp < need then
		return
	end
	if g_autolevel.req == lv then
		return
	end
	g_autolevel.req = lv
	-- nhu SelfEquip_AskLevelup: co su phu thi cap 30/45 qua buoc danh gia
	local strMasterName = GetMasterName()
	if "" ~= strMasterName and lv < 45 and (lv + 1 == 30 or lv + 1 == 45) then
		AskEvaluateAndLevelup()
		return
	end
	AskLevelUp(0)
end

function AutoAttackSkill_AutoLevel_OnExp(event)
	AutoAttackSkill_AutoLevel_Load()
	if event == "UNIT_LEVEL" then
		g_autolevel.req = -1
	end
	AutoAttackSkill_AutoLevel_Try()
end

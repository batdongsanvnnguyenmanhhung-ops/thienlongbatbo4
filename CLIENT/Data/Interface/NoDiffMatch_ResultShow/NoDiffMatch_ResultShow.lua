-- ngß¶i ch½i huyªt ði«u vi tích phân UI
--
local g_unifiedposistion
local g_istimerset			= 0
local g_ui_list				= {}		-- ui??
local g_data_list			= {}		-- ?????????
local g_memcount_max		= 12		-- ????
local g_teammem_max			= 6			-- ???????
local g_othercolor			= {			-- ??????
	lose = "#ccccccc",					-- ??
	die = "#cff0000",					-- ??
}

local g_menpaiinfo			= {
	[0]  ={name="#{WCBZ_180128_59}",color="#cff6600"},	--??
	[1]  ={name="#{WCBZ_180128_65}",color="#cffcc00"},	--??
	[2]  ={name="#{WCBZ_180128_67}",color="#c00ff00"},	--??
	[3]  ={name="#{WCBZ_180128_61}",color="#c0000ff"},	--??
	[4]  ={name="#{WCBZ_180128_68}",color="#cff99cc"},	--??
	[5]  ={name="#{WCBZ_180128_66}",color="#c007700"},	--??
	[6]  ={name="#{WCBZ_180128_60}",color="#cffff00"},	--??
	[7]  ={name="#{WCBZ_180128_63}",color="#cffffff"},	--??
	[8]  ={name="#{WCBZ_180128_64}",color="#c7700ff"},	--??
	[9]  ={name="#{WCBZ_180128_57}",color="#c999999"},	--???
	[10] ={name="#{WCBZ_180128_62}",color="#ffffb3"},	--??
}
local g_battle_type			= {
	fstblood_A = 1,						-- ??A??
	fstblood_B = 2,						-- ??B??
	teamwin_A = 1,						-- ??A?
	teamwin_B = 2,						-- ??B?
}

local g_image				= {
	win = "set:Wangzhe1 image:Wangzhe_sheng",
	lose = "set:Wangzhe2 image:Wangzhe_fu",
}

local g_teampost = {
	[0] = {show = 0, icon = "",},									-- ??
	[1] = {show = 1, icon = "set:Union1 image:Union_MemberIcon_L",},-- ???
	[2] = {show = 1, icon = "set:Union1 image:Union_LeaderIcon_L",},-- ???
}

function NoDiffMatch_ResultShow_PreLoad()
	this:RegisterEvent("ZBS_BATTLE_RESULT",true)
	this:RegisterEvent("ZBS_BATTLE_SHOW",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function NoDiffMatch_ResultShow_OnLoad()

	local _prefix_l = "NoDiffMatch_ResultShow_Left_"
	local _prefix_r = "NoDiffMatch_ResultShow_Right_"
	local makeGroup = function(prefix,name,mp,leader,kill)
		return {
			["name"] = _G[prefix..name],
			["mp"] = _G[prefix..mp],
			["leader"] = _G[prefix..leader],
			["kill"] = _G[prefix..kill],
		}
	end
	-- ðµi ngû tin tÑc kh±ng ki®n li®t bi¬u m¾i b¡t ð¥u hoá
	g_ui_list = {
		makeGroup(_prefix_l, "1_name","1_Career","1_Icon","1_Level"),
		makeGroup(_prefix_l, "2_name","2_Career","2_Icon","2_Level"),
		makeGroup(_prefix_l, "3_name","3_Career","3_Icon","3_Level"),
		makeGroup(_prefix_l, "4_name","4_Career","4_Icon","4_Level"),
		makeGroup(_prefix_l, "5_name","5_Career","5_Icon","5_Level"),
		makeGroup(_prefix_l, "6_name","6_Career","6_Icon","6_Level"),

		makeGroup(_prefix_r, "1_name","1_Career","1_Icon","1_Level"),
		makeGroup(_prefix_r, "2_name","2_Career","2_Icon","2_Level"),
		makeGroup(_prefix_r, "3_name","3_Career","3_Icon","3_Level"),
		makeGroup(_prefix_r, "4_name","4_Career","4_Icon","4_Level"),
		makeGroup(_prefix_r, "5_name","5_Career","5_Icon","5_Level"),
		makeGroup(_prefix_r, "6_name","6_Career","6_Icon","6_Level"),
	}

	g_unifiedposistion	= NoDiffMatch_ResultShow_Frame:GetProperty("UnifiedPosition")
end

function NoDiffMatch_ResultShow_OnEvent(event)
	if event == "ZBS_BATTLE_RESULT" then
		NoDiffMatch_ResultShow_OnShow()
	elseif event == "ADJEST_UI_POS" then
		NoDiffMatch_ResultShow_ResetPos()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		NoDiffMatch_ResultShow_ResetPos()
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		NoDiffMatch_ResultShow_Close_Clicked()
	elseif event == "ZBS_BATTLE_SHOW" then
		NoDiffMatch_ResultShow_Close_Clicked()
	end
end

--================================================
-- bi¬u hi®n tin tÑc
--================================================
function NoDiffMatch_ResultShow_OnShow()
	NoDiffMatch_ResultShow_InitData()
	NoDiffMatch_ResultShow_InitOtherUI()
	NoDiffMatch_ResultShow_RefreshUI()
	this:Show()
end

function NoDiffMatch_ResultShow_InitOtherUI()
	NoDiffMatch_ResultShow_Team_Left:SetText("")
	NoDiffMatch_ResultShow_Team_Right:SetText("")
	NoDiffMatch_ResultShow_Team1FirstKill:Hide()
	NoDiffMatch_ResultShow_Team2FirstKill:Hide()
	NoDiffMatch_ResultShow_LiftPic:Hide()
	NoDiffMatch_ResultShow_RightPic:Hide()
end

function NoDiffMatch_ResultShow_InitData()
	g_data_list = {}
	for i=1, g_memcount_max do
		g_data_list[i] = {}
		g_data_list[i].name = ""
		g_data_list[i].mp = 9
		g_data_list[i].lv = -1
		g_data_list[i].hp = 1
		g_data_list[i].guid = -1
	end
end

--================================================
-- loát mµt l¥n tin tÑc
--================================================
function NoDiffMatch_ResultShow_RefreshUI()
	NoDiffMatch_ResultShow_RefreshTeamUI()
	NoDiffMatch_ResultShow_RefreshMemberUI()
end

--================================================
-- loát mµt l¥n ðµi ngû tin tÑc
--================================================
function NoDiffMatch_ResultShow_RefreshTeamUI()
	local fstblood,lefttime,result,teamname_a,teamname_b = ZBS:GetBattleTeamInfo()
	if fstblood < 0 then
		NoDiffMatch_ResultShow_InitOtherUI()
	else
		-- tên
		NoDiffMatch_ResultShow_Team_Left:SetText(teamname_a)
		NoDiffMatch_ResultShow_Team_Right:SetText(teamname_b)
		-- mµt huyªt
		NoDiffMatch_ResultShow_Team1FirstKill:Hide()
		NoDiffMatch_ResultShow_Team2FirstKill:Hide()
		if fstblood == g_battle_type.fstblood_A then
			NoDiffMatch_ResultShow_Team1FirstKill:Show()
		elseif fstblood == g_battle_type.fstblood_B then
			NoDiffMatch_ResultShow_Team2FirstKill:Show()
		end
		if result == g_battle_type.teamwin_A then
			NoDiffMatch_ResultShow_LiftPic:SetProperty("Image" , g_image.win)
			NoDiffMatch_ResultShow_RightPic:SetProperty("Image" , g_image.lose)
		elseif result == g_battle_type.teamwin_B then
			NoDiffMatch_ResultShow_LiftPic:SetProperty("Image" , g_image.lose)
			NoDiffMatch_ResultShow_RightPic:SetProperty("Image" , g_image.win)
		end
		NoDiffMatch_ResultShow_LiftPic:Show()
		NoDiffMatch_ResultShow_RightPic:Show()
	end
end

--================================================
-- loát mµt l¥n thành viên tin tÑc
--================================================
function NoDiffMatch_ResultShow_RefreshMemberUI()
	for i=1, g_memcount_max do
		if g_ui_list[i] ~= nil then
			local lv,hp,mp,killnum,post,name = ZBS:GetBattleMemberInfo(i-1)
			-- thuyªt minh trß¾c m£t hß¾ng dçn tra cÑu ngß¶i ch½i không t°n tÕi
			if lv <= 0 then
				g_ui_list[i].name:SetText("")
				g_ui_list[i].mp:SetText("")
				g_ui_list[i].kill:SetText("")
				g_ui_list[i].leader:Hide()
			else
				-- tên
				local szname = NoDiffMatch_ResultShow_TransformName(name, i-1)
				g_ui_list[i].name:SetText(szname)
				-- ðánh chªt s±
				g_ui_list[i].kill:SetText(tostring(killnum))
				-- môn phái
				local mpinfo = g_menpaiinfo[mp]
				if mpinfo ~= nil then
					g_ui_list[i].mp:SetText(mpinfo.name)
				else
					g_ui_list[i].mp:SetText("")
				end
				-- hay không là ðµi trß·ng
				local postdata = g_teampost[post]
				if postdata == nil then
					g_ui_list[i].leader:Hide()
				else
					if postdata.show > 0 then
						g_ui_list[i].leader:SetProperty("Image", postdata.icon)
						g_ui_list[i].leader:Show()
					else
						g_ui_list[i].leader:Hide()
					end
				end
			end
		end
	end
end

--================================================
-- chuy¬n hoán tên
--================================================
function NoDiffMatch_ResultShow_TransformName(name, idx)
	local zoneid = ZBS:GetBattleMemberZoneID(idx)
	if zoneid < 0 then
		return name
	end

	local retname = name
	local battletype = ZBS:GetBattleType()
	if battletype > 1 then
		local selfzoneid = DataPool:GetSelfZoneWorldID()
		if selfzoneid ~= zoneid then
			local serverName = DataPool:GetServerName( zoneid )
			retname = name.."@"..tostring(serverName)
		end
	end

	return retname
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function NoDiffMatch_ResultShow_ResetPos()
	NoDiffMatch_ResultShow_Frame:SetProperty("UnifiedPosition", g_unifiedposistion)
end

--================================================
-- ðóng cØa m£t biên
--================================================
function NoDiffMatch_ResultShow_Close_Clicked()
	this:Hide()
end
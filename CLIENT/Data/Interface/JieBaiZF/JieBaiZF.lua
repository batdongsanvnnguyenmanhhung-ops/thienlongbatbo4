--giang h° quan h® —tr§n pháp m£t biên
--Tiêu Dao TØ  2019-8-28 10: 55: 00
local g_JieBaiZF_Skill = {}
local g_JieBaiZF_SkillAction = {}
local g_JieBaiZF_Property = {}
local g_JieBaiZF_LevelupButton = {}
local g_JieBaiZF_Levelstr = {}
local g_JieBaiZF_AttrStr = {}
local g_JieBaiZF_DisTips = {}
local g_JieBaiZF_ForgetButton = {}
local g_JieBaiZF_UnifiedPosition = nil

local g_JieBaiZF_SkillName = {"#{JBGXW_150526_138}","#{JBGXW_150526_139}","#{JBGXW_150526_140}","#{JBGXW_150526_141}"}
function JieBaiZF_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("SKILL_UPDATE");
	this:RegisterEvent("UPDATA_ZHENFAINFO")
	this:RegisterEvent("ADJEST_UI_POS",false);
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("UPDATE_BROTHERSHIP");
	
end

function JieBaiZF_OnLoad()

	g_JieBaiZF_UnifiedPosition = JieBaiZF_Frame:GetProperty("UnifiedPosition")
	g_JieBaiZF_Skill[1] = 3229
	g_JieBaiZF_Skill[2] = 3250
	g_JieBaiZF_Skill[3] = 3251
	g_JieBaiZF_Skill[4] = 3252
	
	g_JieBaiZF_SkillAction[1] = JieBaiZF_BK1_Zhen01_Skill1
	g_JieBaiZF_SkillAction[2] = JieBaiZF_BK1_Zhen02_Skill1
	g_JieBaiZF_SkillAction[3] = JieBaiZF_BK1_Zhen03_Skill1
	g_JieBaiZF_SkillAction[4] = JieBaiZF_BK1_Zhen04_Skill1
	
	-- g_JieBaiZF_Property[1] = JieBaiZF_Perporty1;
	-- g_JieBaiZF_Property[2] = JieBaiZF_Perporty2;
	-- g_JieBaiZF_Property[3] = JieBaiZF_Perporty3;
	-- g_JieBaiZF_Property[4] = JieBaiZF_Perporty4;
	-- g_JieBaiZF_Property[5] = JieBaiZF_Perporty5;
	
	g_JieBaiZF_LevelupButton[1] = JieBaiZF_BK1_Zhen01_Button1
	g_JieBaiZF_LevelupButton[2] = JieBaiZF_BK1_Zhen02_Button1
	g_JieBaiZF_LevelupButton[3] = JieBaiZF_BK1_Zhen03_Button1
	g_JieBaiZF_LevelupButton[4] = JieBaiZF_BK1_Zhen04_Button1
	g_JieBaiZF_DisTips[1] = JieBaiZF_BK1_Zhen01_Tips1
	g_JieBaiZF_DisTips[2] = JieBaiZF_BK1_Zhen02_Tips1
	g_JieBaiZF_DisTips[3] = JieBaiZF_BK1_Zhen03_Tips1
	g_JieBaiZF_DisTips[4] = JieBaiZF_BK1_Zhen04_Tips1
	
	g_JieBaiZF_ForgetButton[1] =JieBaiZF_BK1_Zhen01_Button2
	g_JieBaiZF_ForgetButton[2] =JieBaiZF_BK1_Zhen02_Button2
	g_JieBaiZF_ForgetButton[3] =JieBaiZF_BK1_Zhen03_Button2
	g_JieBaiZF_ForgetButton[4] =JieBaiZF_BK1_Zhen04_Button2
	g_JieBaiZF_Levelstr[0] = "#{JBGXW_150526_98}"
	g_JieBaiZF_Levelstr[18] = "#{JBGXW_150526_99}"
	g_JieBaiZF_Levelstr[26] = "#{JBGXW_150526_100}"
	g_JieBaiZF_Levelstr[36] = "#{JBGXW_150526_101}"
	g_JieBaiZF_Levelstr[48] = "#{JBGXW_150526_102}"
	g_JieBaiZF_Levelstr[62] = "#{JBGXW_150526_103}"
	g_JieBaiZF_Levelstr[78] = "#{JBGXW_150526_104}"
	g_JieBaiZF_Levelstr[96] = "#{JBGXW_150526_105}"
	g_JieBaiZF_Levelstr[116] = "#{JBGXW_150526_106}"
	g_JieBaiZF_Levelstr[138] = "#{JBGXW_150526_107}"
	g_JieBaiZF_Levelstr[162] = "#{JBGXW_150526_108}"
	
	g_JieBaiZF_AttrStr[1] = {jifen=1500,str="#{JBGXW_150526_172}"}
	g_JieBaiZF_AttrStr[2] = {jifen=3000,str="#{JBGXW_150526_173}"}
	g_JieBaiZF_AttrStr[3] = {jifen=4500,str="#{JBGXW_150526_174}"}
	g_JieBaiZF_AttrStr[4] = {jifen=6000,str="#{JBGXW_150526_175}"}
	g_JieBaiZF_AttrStr[5] = {jifen=9000,str="#{JBGXW_150526_176}"}
	g_JieBaiZF_AttrStr[6] = {jifen=13500,str="#{JBGXW_150526_177}" }
	g_JieBaiZF_AttrStr[7] = {jifen=18000,str="#{JBGXW_150526_178}"}
	g_JieBaiZF_AttrStr[8] = {jifen=24000,str="#{JBGXW_150526_179}"}
	g_JieBaiZF_AttrStr[9] = {jifen=30000,str="#{JBGXW_150526_180}"}
	g_JieBaiZF_AttrStr[10] = {jifen=37500,str="#{JBGXW_150526_181}"}
	g_JieBaiZF_AttrStr[11] = {jifen=45000,str="#{JBGXW_150526_182}"}
	g_JieBaiZF_AttrStr[12] = {jifen=54000,str="#{JBGXW_150526_183}"}
	g_JieBaiZF_AttrStr[13] = {jifen=63000,str="#{JBGXW_150526_184}"}
	g_JieBaiZF_AttrStr[14] = {jifen=73500,str="#{JBGXW_150526_185}"}
	g_JieBaiZF_AttrStr[15] = {jifen=84000,str="#{JBGXW_150526_186}"}
	g_JieBaiZF_AttrStr[16] = {jifen=96000,str="#{JBGXW_150526_187}"}
	g_JieBaiZF_AttrStr[17] = {jifen=108000,str="#{JBGXW_150526_188}"}
	g_JieBaiZF_AttrStr[18] = {jifen=121500,str="#{JBGXW_150526_189}"}
	g_JieBaiZF_AttrStr[19] = {jifen=135000,str="#{JBGXW_150526_190}"}
	g_JieBaiZF_AttrStr[20] = {jifen=150000,str="#{JBGXW_150526_191}"}
	
end

function JieBaiZF_OnEvent(event)

	if (event == "UI_COMMAND" and tonumber(arg0) == 20150608) then
		JieBaiZF_UpdataSkill()
		JieBaiZF_SetFreamInfo()
		this:Show()
	elseif (event == "SKILL_UPDATE") then
		JieBaiZF_UpdataSkill()
	elseif (event == "UI_COMMAND" and arg0 == "1000000101") then
		if this:IsVisible() then
			JieBaiZF_SetFreamInfo()
		end
	elseif (event == "ADJEST_UI_POS") or (event == "VIEW_RESOLUTION_CHANGED") then
		JieBaiZF_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide()
	elseif (event == "UPDATE_BROTHERSHIP" and this:IsVisible() ) then
		JieBaiZF_Updataqingyi()
	end
end

function JieBaiZF_Updataqingyi()
	local bsNum = DataPool:GetPlayerMission_DataRound(326)
	JieBaiZF_BK_QingYi_Num:SetText("#G"..bsNum)
	JieBaiZF_BK_ZhouQingYi_Num:SetText("#G0/1500")
end

function JieBaiZF_ResetPos()
	JieBaiZF_Frame:SetProperty("UnifiedPosition",g_JieBaiZF_UnifiedPosition)
end

function JieBaiZF_QueryLevelup(index)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("QueryLevel");
		Set_XSCRIPT_ScriptID(900025);
		Set_XSCRIPT_Parameter(0,index);
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();	
end


function JieBaiZF_Forget(index)

	-- phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end		
	
	--tình nghîa giá tr¸ hay không ðã ðÕt t¾i cñc ðÕi
	local bsNum = DataPool:GetPlayerMission_DataRound(326)
	local maxnum = 150000
	if bsNum >= maxnum then
		PushDebugMessage("#{JLZFYW_151123_15}")
		return
	end		
	
	local zhenfainfo = {0,0,0,0}
	local zhenfainfo_index = {321,322,323,324}
	for i = 1,4 do
		zhenfainfo[i] = DataPool:GetPlayerMission_DataRound(zhenfainfo_index[i])
	end
	local level = JieBaiZF_DecoZhenFaInfo(zhenfainfo[index+1])
	
	if level <= 0 then
		local errorstr = string.format("#HCác hÕ chßa H÷c %s#H, Không c¥n tiªn hành quên ði.",g_JieBaiZF_SkillName[index+1])
		PushDebugMessage( errorstr )		
	end
	
	--l¥n thÑ hai xác nh§n
	PushEvent("UI_COMMAND",1000000098,index)
end

function JieBaiZF_UpdataSkill()

	local zhenfainfo = {0,0,0,0}
	local zhenfainfo_index = {321,322,323,324}
	for i = 1,4 do
		zhenfainfo[i] = DataPool:GetPlayerMission_DataRound(zhenfainfo_index[i])
	end
	local nZhenFaShowData = {}
	nZhenFaShowData[1] = 49000019
	nZhenFaShowData[2] = 49000020
	nZhenFaShowData[3] = 49000021
	nZhenFaShowData[4] = 49000022
	for i = 1, 4 do
		local thetempAction = DataPool:CreateActionItemForShow(nZhenFaShowData[i],1)
		if thetempAction ~= nil then
			g_JieBaiZF_SkillAction[i]:SetActionItem(thetempAction : GetID())
			g_JieBaiZF_SkillAction[i]:SetProperty("Disabled", "True");
		end		
	end
	local nSumSkill = GetActionNum("skill");
	for i = 1, nSumSkill do
		local thetempAction = EnumAction(i, "skill");
		local temp = thetempAction:GetID();
		local nCommonId = LifeAbility : GetLifeAbility_Number(temp);
		if nCommonId ~=nil and nCommonId > 0 then
			for i = 1, 4 do
				if g_JieBaiZF_Skill[i] == nCommonId then
					g_JieBaiZF_SkillAction[i] : SetActionItem(thetempAction : GetID())
					g_JieBaiZF_SkillAction[i]:SetProperty("Disabled", "False");
				end
			end			
		end
	end
	

end


function JieBaiZF_SetFreamInfo()
	local bsNum = DataPool:GetPlayerMission_DataRound(326)
	JieBaiZF_BK_QingYi_Num:SetText("#G"..bsNum)
	JieBaiZF_BK_ZhouQingYi_Num:SetText("#G0/150000")
	local totaljifen = DataPool:GetPlayerMission_DataRound(325)
	
	
	local zhenfainfo = {0,0,0,0}
	local zhenfainfo_index = {321,322,323,324}
	for i = 1,4 do
		zhenfainfo[i] = DataPool:GetPlayerMission_DataRound(zhenfainfo_index[i])
	end
	JieBaiZF_BK1_Zhen01_Text2:SetText(JieBaiZF_DecoZhenFaDesc(zhenfainfo[1]))
	JieBaiZF_BK1_Zhen02_Text2:SetText(JieBaiZF_DecoZhenFaDesc(zhenfainfo[2]))
	JieBaiZF_BK1_Zhen03_Text2:SetText(JieBaiZF_DecoZhenFaDesc(zhenfainfo[3]))
	JieBaiZF_BK1_Zhen04_Text2:SetText(JieBaiZF_DecoZhenFaDesc(zhenfainfo[4]))
	
	local attrnum,nextjifen = JieBaiZF_GetZhenFaAttr(totaljifen);
	JieBaiZF_BK_JiFen_Num:SetText("#G"..totaljifen)
	if attrnum == 162 then
		JieBaiZF_BK_JiFen:SetToolTip("#{JBGXW_150526_114}")
		JieBaiZF_BK_JiFen_Num:SetToolTip("#{JBGXW_150526_114}")
	else			
		local str = "#{JBGXW_150526_15}"
		JieBaiZF_BK_JiFen:SetToolTip(str)
		JieBaiZF_BK_JiFen_Num:SetToolTip(str)
	end
	JieBaiZF_BK3:RemoveAllItem()
	for i = 1,20 do
		if totaljifen >= g_JieBaiZF_AttrStr[i].jifen then
			JieBaiZF_BK3:AddNewItem(" #cfff263"..g_JieBaiZF_AttrStr[i].jifen,0,i-1)
			JieBaiZF_BK3:AddNewItem("#cfff263"..g_JieBaiZF_AttrStr[i].str,1,i-1)
		else
			JieBaiZF_BK3:AddNewItem(" #c808080"..g_JieBaiZF_AttrStr[i].jifen,0,i-1)
			JieBaiZF_BK3:AddNewItem("#c808080"..g_JieBaiZF_AttrStr[i].str,1,i-1)			
		end
	end
	--tipsthiªt trí
	JieBaiZF_BK1_Zhen01_Button1:SetToolTip(JieBaiZF_DecoZhenFaTips(zhenfainfo[1]))
	JieBaiZF_BK1_Zhen02_Button1:SetToolTip(JieBaiZF_DecoZhenFaTips(zhenfainfo[2]))
	JieBaiZF_BK1_Zhen03_Button1:SetToolTip(JieBaiZF_DecoZhenFaTips(zhenfainfo[3]))
	JieBaiZF_BK1_Zhen04_Button1:SetToolTip(JieBaiZF_DecoZhenFaTips(zhenfainfo[4]))
	
	for i = 1, 4 do
		JieBaiZF_SetButtonState(i, zhenfainfo[i],bsNum);		
		g_JieBaiZF_DisTips[i]:SetToolTip(JieBaiZF_DecoZhenFaTips(zhenfainfo[i]))
	end
end

function JieBaiZF_SetButtonState(index, nData, bsNum)
	local level = JieBaiZF_DecoZhenFaInfo(nData)
	if level == 100 then
		g_JieBaiZF_LevelupButton[index]:Disable()
		return
	end
	
		g_JieBaiZF_ForgetButton[index]:Enable()
		g_JieBaiZF_ForgetButton[index]:SetToolTip("#{JLZFYW_151123_1}")
	if level == 0 then
		g_JieBaiZF_ForgetButton[index]:Disable()
	end
		
	local nExp, nMoney, nqingyi = Lua_GetZhenFaDemand(level)
	if nqingyi > bsNum then
		g_JieBaiZF_LevelupButton[index]:Disable()
		return
	end
	
	g_JieBaiZF_LevelupButton[index]:Enable()
end

function JieBaiZF_GetZhenFaAttr(totaljifen)
	if(totaljifen < 0) then
		return 0,1500;
	elseif totaljifen>=0 and totaljifen < 150000 then
		return 0,1500;
	else
		return 162,0;
	end
end


function JieBaiZF_DecoZhenFaInfo(info)
	advance = math.floor(info/1000)
	level = math.mod(info,1000)
	return level, advance
end

function JieBaiZF_DecoZhenFaDesc(info)
	advance  = math.floor(tonumber(info)/1000)
	level	 = math.mod(tonumber(info),1000)
	if level == 100 then
		return "#{JBGXW_150526_145}"
	else
		return advance.."Giai"..(level-advance*10).." c¤p"
	end
end

function JieBaiZF_DecoZhenFaTips(info)
	advance  = math.floor(tonumber(info)/1000)
	level	 = math.mod(tonumber(info),1000)
	if level == 100 then
		return "#{JBGXW_150526_8}"
	end
	local nExp, nMoney, nqingyi = Lua_GetZhenFaDemand(level)
	local badvance = math.mod(tonumber(level),10)
	if badvance == 9 then		
		return string.format("#YTr§n pháp thång giai c¥n tiêu hao #G#{_EXCHG%s}#Y.",math.floor(tonumber(nMoney)),nExp )
	else
		return string.format("#YLên t¾i tiªp theo c¤p c¥n tiêu hao #G%s#Ytình nghîa giá tr¸ cùng #G#{_EXCHG%s}#Y.",nqingyi,math.floor(tonumber(nMoney)),nExp )
	end

end
function JieBaiZF_Close()
	this:Hide()
end

function JieBaiZF_Jieshao()
	PushEvent("UI_COMMAND",1000000099)
end

function Lua_GetZhenFaImpact(nLevel)
	local nZhenFaImpactTab = {
	{348,522,8,12,12,18,125,188,3},
	{358,536,8,13,13,19,130,196,3},
	{368,550,9,14,14,21,135,204,3},
	{378,564,10,15,15,22,141,212,3},
	{388,578,10,16,16,24,146,220,3},
	{398,592,11,17,17,25,151,228,3},
	{408,606,12,18,18,27,157,236,3},
	{418,620,12,19,19,28,162,244,3},
	{428,634,13,20,20,30,167,252,3},
	{697,1037,20,30,30,45,209,314,4},
	{714,1062,20,31,31,46,215,323,4},
	{731,1087,21,32,32,48,221,332,4},
	{748,1112,22,33,33,49,227,341,4},
	{765,1137,22,34,34,51,233,350,4},
	{782,1162,23,35,35,52,239,359,4},
	{799,1187,24,36,36,54,245,368,4},
	{816,1212,24,37,37,55,251,377,4},
	{833,1237,25,38,38,57,257,386,4},
	{850,1262,26,39,39,58,263,395,4},
	{1259,1876,32,49,49,73,310,465,5},
	{1283,1912,32,50,50,75,316,475,5},
	{1307,1948,33,51,51,76,323,485,5},
	{1331,1984,34,52,52,78,330,495,5},
	{1355,2020,34,53,53,79,336,505,5},
	{1379,2056,35,54,54,81,343,515,5},
	{1403,2092,36,55,55,82,350,525,5},
	{1427,2128,36,56,56,84,356,535,5},
	{1451,2164,37,57,57,85,363,545,5},
	{1475,2200,38,58,58,87,370,555,5},
	{2034,3039,45,68,68,102,422,633,6},
	{2067,3088,45,69,69,103,429,644,6},
	{2100,3137,46,70,70,105,436,655,6},
	{2133,3186,47,71,71,106,444,666,6},
	{2166,3235,47,72,72,108,451,677,6},
	{2199,3284,48,73,73,109,458,688,6},
	{2232,3333,49,74,74,111,466,699,6},
	{2265,3382,49,75,75,112,473,710,6},
	{2298,3431,50,76,76,114,480,721,6},
	{2331,3480,51,77,77,115,488,732,6},
	{2997,4478,58,87,87,130,545,818,7},
	{3038,4540,58,88,88,132,553,830,7},
	{3079,4602,59,89,89,133,561,842,7},
	{3120,4664,60,90,90,135,569,854,7},
	{3161,4726,60,91,91,136,577,866,7},
	{3202,4788,61,92,92,138,585,878,7},
	{3243,4850,62,93,93,139,593,890,7},
	{3284,4912,62,94,94,141,601,902,7},
	{3325,4974,63,95,95,142,609,914,7},
	{3366,5036,64,96,96,144,617,926,7},
	{4166,6237,70,106,106,159,680,1020,8},
	{4218,6314,70,107,107,160,688,1033,8},
	{4270,6391,71,108,108,162,697,1046,8},
	{4322,6468,72,109,109,163,706,1059,8},
	{4374,6545,72,110,110,165,714,1072,8},
	{4426,6622,73,111,111,166,723,1085,8},
	{4478,6699,74,112,112,168,732,1098,8},
	{4530,6776,74,113,113,169,740,1111,8},
	{4582,6853,75,114,114,171,749,1124,8},
	{4634,6930,76,115,115,172,758,1137,8},
	{5566,8328,83,125,125,187,826,1239,9},
	{5628,8420,83,126,126,189,835,1253,9},
	{5690,8512,84,127,127,190,844,1267,9},
	{5752,8604,85,128,128,192,854,1281,9},
	{5814,8696,85,129,129,193,863,1295,9},
	{5876,8788,86,130,130,195,872,1309,9},
	{5938,8880,87,131,131,196,882,1323,9},
	{6000,8972,87,132,132,198,891,1337,9},
	{6062,9064,88,133,133,199,900,1351,9},
	{6124,9156,89,134,134,201,910,1365,9},
	{7166,10718,96,144,144,216,983,1475,10},
	{7238,10827,96,145,145,217,993,1490,10},
	{7310,10936,97,146,146,219,1003,1505,10},
	{7382,11045,98,147,147,220,1013,1520,10},
	{7454,11154,98,148,148,222,1023,1535,10},
	{7526,11263,99,149,149,223,1033,1550,10},
	{7598,11372,100,150,150,225,1043,1565,10},
	{7670,11481,100,151,151,226,1053,1580,10},
	{7742,11590,101,152,152,228,1063,1595,10},
	{7814,11699,102,153,153,229,1073,1610,10},
	{8984,13454,108,163,163,244,1152,1728,11},
	{9068,13580,108,164,164,246,1162,1744,11},
	{9152,13706,109,165,165,247,1173,1760,11},
	{9236,13832,110,166,166,249,1184,1776,11},
	{9320,13958,110,167,167,250,1194,1792,11},
	{9404,14084,111,168,168,252,1205,1808,11},
	{9488,14210,112,169,169,253,1216,1824,11},
	{9572,14336,112,170,170,255,1226,1840,11},
	{9656,14462,113,171,171,256,1237,1856,11},
	{9740,14588,114,172,172,258,1248,1872,11},
	{11029,16522,121,182,182,273,1332,1998,12},
	{11126,16667,121,183,183,274,1343,2015,12},
	{11223,16812,122,184,184,276,1354,2032,12},
	{11320,16957,123,185,185,277,1366,2049,12},
	{11417,17102,123,186,186,279,1377,2066,12},
	{11514,17247,124,187,187,280,1388,2083,12},
	{11611,17392,125,188,188,282,1400,2100,12},
	{11708,17537,125,189,189,283,1411,2117,12},
	{11805,17682,126,190,190,285,1422,2134,12},
	{11902,17827,127,191,191,286,1434,2151,12},
	{13359,20013,134,201,201,301,1523,2285,13},
	}
	local nBlood,nBloodMax,nChuanCiAttr,nChuanCiAttrMax,nChuanCiDef,nChuanCiDefMax,nHit,nHitMax,nCurrentAttr = 0,0,0,0,0,0,0,0,0
	if nZhenFaImpactTab[nLevel] ~= nil then
		nBlood = nZhenFaImpactTab[nLevel][1]
		nBloodMax = nZhenFaImpactTab[nLevel][2]
		nChuanCiAttr = nZhenFaImpactTab[nLevel][3]	
		nChuanCiAttrMax = nZhenFaImpactTab[nLevel][4] 
		nChuanCiDef = nZhenFaImpactTab[nLevel][5]	
		nChuanCiDefMax = nZhenFaImpactTab[nLevel][6] 
		nHit = nZhenFaImpactTab[nLevel][7] 
		nHitMax = nZhenFaImpactTab[nLevel][8] 
		nCurrentAttr = nZhenFaImpactTab[nLevel][9]
	end
	return nBlood,nBloodMax,nChuanCiAttr,nChuanCiAttrMax,nChuanCiDef,nChuanCiDefMax,nHit,nHitMax,nCurrentAttr
end

function Lua_GetZhenFaDecStr(nIndex)
	local zhenfainfo = {0,0,0,0}
	local zhenfainfo_index = {321,322,323,324}
	for i = 1,4 do
		zhenfainfo[i] = DataPool:GetPlayerMission_DataRound(zhenfainfo_index[i])
	end
	local level	= math.mod(tonumber(zhenfainfo[nIndex]),1000)
	local nBlood,nBloodMax,nChuanCiAttr,nChuanCiAttrMax,nChuanCiDef,nChuanCiDefMax,nHit,nHitMax,nCurrentAttr = Lua_GetZhenFaImpact(level)
	if nIndex == 1 then
		return string.format("#c54FF00(kéo vào thanh phím t¡t sØ døng) #r#cFFFFFFkhäi tr§n tiêu hao khí: 300 ði¬m #r#cFFFFFFv§n khí th¶i gian: 5 giây #rkªt bái tr§n pháp   khäi tr§n thành công sau, cån cÑ kªt bái các hÕ t¯t · tuyªn s¯ lßþng, gia tång tñ thân #G%s-%sði¬m Huyªt Thßþng HÕn #cFFFFFF. (kªt bái các hÕ t¯t · tuyªn s¯ lßþng càng nhi«u, tr§n pháp thuµc tính thêm thành càng cao, #Ghai v¸ kªt bái các hÕ t¯t · tuyªn #cFFFFFFcó th¬ làm cho tr§n pháp hi®u quä l¾n nh¤t hoá. Khä · #Gcác hÕ t¯t li®t bi¬u #cFFFFFF—#Ggiang h° quan h® #cFFFFFF—#Gkªt bái #cFFFFFF—#Gkim lan tr§n pháp thång c¤p #cFFFFFFm£t biên tiªn hành #Gthång c¤p #cFFFFFFcùng #Gquên ði #cFFFFFFthao tác)",nBlood,nBloodMax)
	elseif nIndex == 2 then
		return string.format("#c54FF00(kéo vào thanh phím t¡t sØ døng) #r#cFFFFFFkhäi tr§n tiêu hao khí: 300 ði¬m #r#cFFFFFFv§n khí th¶i gian: 5 giây #rkªt bái tr§n pháp   khäi tr§n thành công sau, cån cÑ kªt bái các hÕ t¯t · tuyªn s¯ lßþng, gia tång tñ thân #G%s-%svÕch tr¥n ðâm b¸ thß½ng hÕi #cFFFFFF. (kªt bái các hÕ t¯t · tuyªn s¯ lßþng càng nhi«u, tr§n pháp thuµc tính thêm thành càng cao, #Ghai v¸ kªt bái các hÕ t¯t · tuyªn #cFFFFFFcó th¬ làm cho tr§n pháp hi®u quä l¾n nh¤t hoá. Khä · #Gcác hÕ t¯t li®t bi¬u #cFFFFFF—#Ggiang h° quan h® #cFFFFFF—#Gkªt bái #cFFFFFF—#Gkim lan tr§n pháp thång c¤p #cFFFFFFm£t biên tiªn hành #Gthång c¤p #cFFFFFFcùng #Gquên ði #cFFFFFFthao tác)",nChuanCiAttr,nChuanCiAttrMax)
	elseif nIndex == 3 then
		return string.format("#c54FF00(kéo vào thanh phím t¡t sØ døng) #r#cFFFFFFkhäi tr§n tiêu hao khí: 300 ði¬m #r#cFFFFFFv§n khí th¶i gian: 5 giây #rkªt bái tr§n pháp   khäi tr§n thành công sau, cån cÑ kªt bái các hÕ t¯t · tuyªn s¯ lßþng, gia tång tñ thân #G%s-%svÕch tr¥n thÑ phòng ngñ #cFFFFFF. (kªt bái các hÕ t¯t · tuyªn s¯ lßþng càng nhi«u, tr§n pháp thuµc tính thêm thành càng cao, #Ghai v¸ kªt bái các hÕ t¯t · tuyªn #cFFFFFFcó th¬ làm cho tr§n pháp hi®u quä l¾n nh¤t hoá. Khä · #Gcác hÕ t¯t li®t bi¬u #cFFFFFF—#Ggiang h° quan h® #cFFFFFF—#Gkªt bái #cFFFFFF—#Gkim lan tr§n pháp thång c¤p #cFFFFFFm£t biên tiªn hành #Gthång c¤p #cFFFFFFcùng #Gquên ði #cFFFFFFthao tác)",nChuanCiDef,nChuanCiDefMax)
	elseif nIndex == 4 then
		return string.format("#c54FF00(kéo vào thanh phím t¡t sØ døng) #r#cFFFFFFkhäi tr§n tiêu hao khí: 300 ði¬m #r#cFFFFFFv§n khí th¶i gian: 5 giây #rkªt bái tr§n pháp   khäi tr§n thành công sau, cån cÑ kªt bái các hÕ t¯t · tuyªn s¯ lßþng, gia tång tñ thân #G%s-%sði¬m M®nh Trung #cFFFFFFcùng #G%sði¬m hi¬u ý công kích #cFFFFFF. (kªt bái các hÕ t¯t · tuyªn s¯ lßþng càng nhi«u, tr§n pháp thuµc tính thêm thành càng cao, #Ghai v¸ kªt bái các hÕ t¯t · tuyªn #cFFFFFFcó th¬ làm cho tr§n pháp hi®u quä l¾n nh¤t hoá. Khä · #Gcác hÕ t¯t li®t bi¬u #cFFFFFF—#Ggiang h° quan h® #cFFFFFF—#Gkªt bái #cFFFFFF—#Gkim lan tr§n pháp thång c¤p #cFFFFFFm£t biên tiªn hành #Gthång c¤p #cFFFFFFcùng #Gquên ði #cFFFFFFthao tác)",nHit,nHitMax,nCurrentAttr)
	end
end

function Lua_SuperDecoZhenFaDesc(nIndex)
	local zhenfainfo = {0,0,0,0}
	local zhenfainfo_index = {321,322,323,324}
	for i = 1,4 do
		zhenfainfo[i] = DataPool:GetPlayerMission_DataRound(zhenfainfo_index[i])
	end
	local advance  = math.floor(tonumber(zhenfainfo[nIndex])/1000)
	local level	 = math.mod(tonumber(zhenfainfo[nIndex]),1000)
	if level == 100 then
		return "C¤p b§c: #{JBGXW_150526_145}"
	else
		return "C¤p b§c: "..advance.."Giai"..(level-advance*10).." c¤p"
	end
end

function Lua_GetZhenfareturnback(nIndex)
	local zhenfainfo = {0,0,0,0}
	local zhenfainfo_index = {321,322,323,324}
	for i = 1,4 do
		zhenfainfo[i] = DataPool:GetPlayerMission_DataRound(zhenfainfo_index[i])
	end
	local advance  = math.floor(tonumber(zhenfainfo[nIndex])/1000)
	local level	 = math.mod(tonumber(zhenfainfo[nIndex]),1000)
	local nTurnBackQingyi = 0
	for i = 0,level - 1 do
		local _,_,nqingyi = Lua_GetZhenFaDemand(i)
		nTurnBackQingyi = nTurnBackQingyi + nqingyi
	end
	return nTurnBackQingyi
end

function Lua_GetZhenFaDemand(nLevel)
	local nZhenFaDemand = {
	[0] = {40000,150},
	[1] = {40000,150},
	[2] = {40000,150},
	[3] = {40000,150},
	[4] = {40000,150},
	[5] = {40000,150},
	[6] = {40000,150},
	[7] = {40000,150},
	[8] = {40000,150},
	[9] = {100000,0},
	[10] = {60000,200},
	[11] = {60000,200},
	[12] = {60000,200},
	[13] = {60000,200},
	[14] = {60000,200},
	[15] = {60000,200},
	[16] = {60000,200},
	[17] = {60000,200},
	[18] = {60000,200},
	[19] = {200000,0},
	[20] = {80000,250},
	[21] = {80000,250},
	[22] = {80000,250},
	[23] = {80000,250},
	[24] = {80000,250},
	[25] = {80000,250},
	[26] = {80000,250},
	[27] = {80000,250},
	[28] = {80000,250},
	[29] = {300000,0},
	[30] = {100000,300},
	[31] = {100000,300},
	[32] = {100000,300},
	[33] = {100000,300},
	[34] = {100000,300},
	[35] = {100000,300},
	[36] = {100000,300},
	[37] = {100000,300},
	[38] = {100000,300},
	[39] = {400000,0},
	[40] = {120000,350},
	[41] = {120000,350},
	[42] = {120000,350},
	[43] = {120000,350},
	[44] = {120000,350},
	[45] = {120000,350},
	[46] = {120000,350},
	[47] = {120000,350},
	[48] = {120000,350},
	[49] = {500000,0},
	[50] = {140000,400},
	[51] = {140000,400},
	[52] = {140000,400},
	[53] = {140000,400},
	[54] = {140000,400},
	[55] = {140000,400},
	[56] = {140000,400},
	[57] = {140000,400},
	[58] = {140000,400},
	[59] = {600000,0},
	[60] = {180000,500},
	[61] = {180000,500},
	[62] = {180000,500},
	[63] = {180000,500},
	[64] = {180000,500},
	[65] = {180000,500},
	[66] = {180000,500},
	[67] = {180000,500},
	[68] = {180000,500},
	[69] = {700000,0},
	[70] = {220000,600},
	[71] = {220000,600},
	[72] = {220000,600},
	[73] = {220000,600},
	[74] = {220000,600},
	[75] = {220000,600},
	[76] = {220000,600},
	[77] = {220000,600},
	[78] = {220000,600},
	[79] = {800000,0},
	[80] = {260000,700},
	[81] = {260000,700},
	[82] = {260000,700},
	[83] = {260000,700},
	[84] = {260000,700},
	[85] = {260000,700},
	[86] = {260000,700},
	[87] = {260000,700},
	[88] = {260000,700},
	[89] = {900000,0},
	[90] = {300000,800},
	[91] = {300000,800},
	[92] = {300000,800},
	[93] = {300000,800},
	[94] = {300000,800},
	[95] = {300000,800},
	[96] = {300000,800},
	[97] = {300000,800},
	[98] = {300000,800},
	[99] = {1000000,0},
	}
	local nExp, nMoney, nqingyi = 0,0,0
	if nZhenFaDemand[nLevel] ~= nil then
		nMoney = nZhenFaDemand[nLevel][1]
		nqingyi = nZhenFaDemand[nLevel][2]
	end
	return nExp, nMoney, nqingyi
end
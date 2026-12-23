
local  g_TeamOutLineStr = {}
local  g_BGTeamOutLineStr = {}

local  g_Name = ""
local  g_Friend_IMGrouping_ZoneWorldId = -1
local  g_strFellowTitle = ""
function Friend_IMGrouping_PreLoad()
	this:RegisterEvent("OPEN_ADDFRIEND_GROUPING");

end

function Friend_IMGrouping_OnLoad()
	g_TeamOutLineStr = {
							{str = "#{LTQH_XML_79}"	, nIndex = 1},
							{str = "#{LTQH_XML_80}"	, nIndex = 2},
							{str = "#{LTQH_XML_81}" , nIndex = 3},
							{str = "#{LTQH_XML_82}"	, nIndex = 4},
							{str = "H‰o hÊu t’m th∂i"		, nIndex = 13},
						}
	g_BGTeamOutLineStr = {
							{str = "#{KVKGZ_110620_122}"	, nIndex = 8},
							{str = "#{KVKGZ_110620_123}"	, nIndex = 9},
							{str = "#{KVKGZ_110620_124}"		, nIndex = 14},
						}

end

function Friend_IMGrouping_OnEvent(event)
	if event == "OPEN_ADDFRIEND_GROUPING" then
		g_Name = tostring(arg0)
		
		-- ∑œ∆˙£¨∏ƒŒ™À˘”–º”∫√”—∂º≈–∂œ «∑ÒŒ™Õ¨√≈£¨≤ª‘Ÿ÷ª’Î∂‘Õ¨√≈ΩÁ√Ê
		--if arg1 and (0 ~= tonumber(arg1)) and (1 ~= tonumber(arg1)) then
		--	g_strFellowTitle = tostring(arg1)
		--else
		--	g_strFellowTitle = ""
		--end
		
		if arg1 and (1 == tonumber(arg1)) then
			if arg2 then
				g_Friend_IMGrouping_ZoneWorldId = tonumber(arg2)
			end
			Friend_IMGrouping_Show(1)
		else
			g_Friend_IMGrouping_ZoneWorldId = -1
			Friend_IMGrouping_Show(0)
		end
	end
end



function Friend_IMGrouping_Show(bBigWorld)

	-- ªÒµ√ ¶√≈ ˝æ›£¨≈–∂œ±ªº”ÕÊº“ «∑Ò «◊‘º∫µƒÕ¨√≈£¨≤¢ªÒµ√∏√Õ¨√≈∂‘°∞Œ“°±µƒ≥∆∫Ù
	local bIsFellow = 0
	local tabTitles = {"–’i","2","3","4","5","6","B‰y","B·t"}
	local strSelfFellowTitlePrefix = ""		-- Õ¨√≈∂‘◊‘º∫µƒ≥∆∫Ù«∞◊∫
	local strSelfFellowTitleSuffix = ""		-- Õ¨√≈∂‘◊‘º∫µƒ≥∆∫Ù∫Û◊∫
	local strFellowTitle = ""				-- ◊‘º∫∂‘Õ¨√≈µƒ≥∆∫Ù
	local strFellowTitlePrefix = ""			-- ◊‘º∫∂‘Õ¨√≈µƒ≥∆∫Ù«∞◊∫
	local strFellowTitleSuffix = ""			-- ◊‘º∫∂‘Õ¨√≈µƒ≥∆∫Ù∫Û◊∫
	local nMyrank = 8						-- ◊‘º∫‘⁄ ¶√≈µƒ≈≈–Ú
	
	PushEvent("ASK_SHIMENINFO")
	PushEvent("UPDATE_FRIEND")
	
	-- ±È¿˙ ¶√≈ªÒµ√–≈œ¢
	for i=0,8 do
		local nGUID,
		szCharName,
		nType,
		nSex,
		nLevel,
		szGuildName,
		nQinmi,
		nGongfeng,
		nStartDay,
		nIsOnline	= WenDingUI:GetShiMenInfoByIdx(i, 1)
		
		if nil ~= szCharName and nil ~= g_Name and nil ~= nType then
			if 2 == nType and "" ~= szCharName then
				if szCharName == Player:GetName() then
					-- ªÒµ√◊‘º∫µƒ ¶√≈≈≈–Ú
					nMyrank = i
					-- ªÒµ√Õ¨√≈∂‘◊‘º∫≥∆∫Ù«∞◊∫
					strSelfFellowTitlePrefix = tabTitles[i]
				end
				if szCharName == g_Name then
					local BigstrSuffixes = "Sﬂ T÷"
					local SmallstrSuffixes = "Sﬂ muµi"
					if 1 == Player:GetMySex() then
						BigstrSuffixes = "Sﬂ Huynh"
						SmallstrSuffixes = "Sﬂ Æ"
					end 
					if nSex == 1 then
						if i > nMyrank then
							strSelfFellowTitleSuffix = BigstrSuffixes
							strFellowTitleSuffix = "Sﬂ Æ"
						else
							strSelfFellowTitleSuffix = SmallstrSuffixes
							strFellowTitleSuffix = "Sﬂ Huynh"
						end
					else
						if i > nMyrank then
							strSelfFellowTitleSuffix = BigstrSuffixes
							strFellowTitleSuffix = "Sﬂ muµi"
						else
							strSelfFellowTitleSuffix = SmallstrSuffixes
							strFellowTitleSuffix = "Sﬂ T÷"
						end
					end
					-- ªÒµ√◊‘º∫∂‘Õ¨√≈≥∆∫≈«∞◊∫
					strFellowTitlePrefix = tabTitles[i]
					bIsFellow = 1
				end
			end
		end
	end
	
	if 1 == bIsFellow then
		-- ±ªº”ÕÊº“ «Õ¨√≈
		g_strFellowTitle = strSelfFellowTitlePrefix..strSelfFellowTitleSuffix
		strFellowTitle = strFellowTitlePrefix..strFellowTitleSuffix
	else
		g_strFellowTitle = ""
		strFellowTitle = ""
	end
	
	-- Õ¨ ¿ΩÁÕÊº“
	if bBigWorld == 0 then
		--»Áπ˚≤ª¬˙◊„Ãıº˛‘Ú≤ªœ‘ æ
		local iTmp = 1;
		local currentList = 0
		local friendnumber = 0
		for iTmp = 1, 4 do
		  currentList = iTmp; -- friend
		 	local number = DataPool:GetFriendNumber( tonumber( currentList ) );
		 	local index = 0;
		 	while index < number  do
		 		local name =  DataPool:GetFriend( currentList, tonumber( index ), "NAME" );
		 		if (name == g_Name) then
		 		    PushDebugMessage("#{GCRelationHandler_Info_Is_Firend}"); --("∏√ÕÊº““—æ≠ «ƒ˙µƒ∫√”—°£");
		 			return;
		 		end
		 		index = index + 1;
		  end
		  friendnumber = friendnumber + number
		end
		if friendnumber >= 80 then--∫√”—“—¥Ô…œœﬁ
			PushDebugMessage("#{LTQH_XML_105}"); --("ƒ˙ƒø«∞µƒ∫√”—“—¥Ô…œœﬁ£¨«Î’˚¿Ì∫√”—¡–±Ì∫Û‘Ÿ—°‘ÒÃÌº”∫√”—");
			return
		end
		Friend_IMGrouping_Select:ResetList()
		local strGroupName = ""
		for i = 0 , 3 do
			strGroupName = DataPool:GetGroupingName(i)
			if strGroupName ~= "" then
				Friend_IMGrouping_Select:AddTextItem(strGroupName  , i + 1);
			else
				Friend_IMGrouping_Select:AddTextItem(g_TeamOutLineStr[i+1].str  , g_TeamOutLineStr[i+1].nIndex);
			end
		end
		
		Friend_IMGrouping_Select:AddTextItem(g_TeamOutLineStr[5].str  , g_TeamOutLineStr[5].nIndex);
		
		Friend_IMGrouping_Select:SetCurrentSelect(0)
		--Friend_IMGrouping_Text:SetText("  #cFFF263ƒ„“—æ≠»∑∂®Ω´#G"..tostring(g_Name).."#cFFF263º”Œ™∫√”—£¨«Î—°‘Ò∆‰∑÷◊È")
		
		-- œ‘ æÕ¨√≈Ã· æ by lishilong 2016-10-9
		local strMsg =  ""
		if 1 == bIsFellow then
			Friend_IMGrouping_Tips:SetText("#{STYH_161009_14}")
			strMsg = ScriptGlobal_Format("#{STYH_161009_16}", strFellowTitle, g_Name)
		else
			Friend_IMGrouping_Tips:SetText("")
			strMsg = ScriptGlobal_Format("#{STYH_161009_15}", g_Name)
		end
		
		Friend_IMGrouping_Text:SetText(strMsg)
		
		this:Show();
	-- ≤ªÕ¨ ¿ΩÁÕÊº“
	elseif bBigWorld == 1 then
		local iTmp = 1;
		local currentList = 0
		local friendnumber = 0
		for iTmp = 8, 9 do
		  currentList = iTmp; -- friend
		 	local number = DataPool:GetFriendNumber( tonumber( currentList ) );
		 	local index = 0;
		 	while index < number  do
		 		local name =  DataPool:GetFriend( currentList, tonumber( index ), "NAME" );
		 		local zoneworldID =  DataPool:GetFriend( currentList, tonumber( index ), "ZONEWORLDID" );
		 		if (name == g_Name) and (tonumber(zoneworldID) == g_Friend_IMGrouping_ZoneWorldId) then
		 		    PushDebugMessage("#{GCRelationHandler_Info_Is_Firend}"); --("∏√ÕÊº““—æ≠ «ƒ˙µƒ∫√”—°£");
		 			return;
		 		end
		 		index = index + 1;
		  end
		  friendnumber = friendnumber + number
		end
		if friendnumber >= 40 then--∫√”—“—¥Ô…œœﬁ
			PushDebugMessage("#{LTQH_XML_105}"); --("ƒ˙ƒø«∞µƒ∫√”—“—¥Ô…œœﬁ£¨«Î’˚¿Ì∫√”—¡–±Ì∫Û‘Ÿ—°‘ÒÃÌº”∫√”—");
			return
		end
		Friend_IMGrouping_Select:ResetList()
		local strGroupName = ""
		for i = 0 , 2 do
			Friend_IMGrouping_Select:AddTextItem(g_BGTeamOutLineStr[i+1].str  , g_BGTeamOutLineStr[i+1].nIndex);
		end
		
		Friend_IMGrouping_Select:SetCurrentSelect(0)
		local name = tostring(g_Name)
		if g_Friend_IMGrouping_ZoneWorldId ~= -1 and g_Friend_IMGrouping_ZoneWorldId ~= DataPool:GetSelfZoneWorldID() then
			name = name.."@"..DataPool:GetServerName(g_Friend_IMGrouping_ZoneWorldId)
		end
		
		-- Friend_IMGrouping_Text:SetText("  #cFFF263ƒ„“—æ≠»∑∂®Ω´#G"..name.."#cFFF263º”Œ™∫√”—£¨«Î—°‘Ò∆‰∑÷◊È")	
		local strMsg = ScriptGlobal_Format("#{STYH_161009_15}", name)
		Friend_IMGrouping_Text:SetText(strMsg)
		
		this:Show();
	end
end


function Friend_IMGrouping_Hide()
	g_Name = ""
	g_Friend_IMGrouping_ZoneWorldId = -1
	this:Hide()
end

function Friend_IMGrouping_OK_Clicked()
	local str , nIndex = Friend_IMGrouping_Select:GetCurrentSelect()
	if g_Name ~= "" then
		if "" ~= g_strFellowTitle then
			-- Õ¨√≈º”∫√”—£¨arg2Œ™Õ¨√≈∂‘°∞Œ“°±µƒ≥∆∫Ù by lishilong 2016-8-1
			DataPool:AddFriend(tonumber(nIndex) , g_Name, -1, g_strFellowTitle)
		else
			DataPool:AddFriend(tonumber(nIndex) , g_Name, g_Friend_IMGrouping_ZoneWorldId)
		end
	end
	Friend_IMGrouping_Hide();	
end
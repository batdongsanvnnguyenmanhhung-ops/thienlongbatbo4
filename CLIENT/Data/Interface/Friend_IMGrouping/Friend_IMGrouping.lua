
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
							{str = "Häo hæu tÕm th¶i"		, nIndex = 13},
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
		
		-- Phª Khí, sØa Vi t¤t cä thêm các hÕ t¯t ð«u phán ðoán hay không Vi ð°ng môn, không h« con nh¢m vào ð°ng môn m£t biên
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

	-- nh§n ðßþc sß môn s¯ li®u, phán ðoán b¸ thêm ngß¶i ch½i hay không là chính mình ð°ng môn, cûng nh§n ðßþc nên ð°ng môn v¾i'Ngã'xßng hô
	local bIsFellow = 0
	local tabTitles = {"ÐÕi","Hai","Ba","B¯n","Nåm","Sáu","Bäy","Bát"}
	local strSelfFellowTitlePrefix = ""		-- ??????????
	local strSelfFellowTitleSuffix = ""		-- ??????????
	local strFellowTitle = ""				-- ????????
	local strFellowTitlePrefix = ""			-- ??????????
	local strFellowTitleSuffix = ""			-- ??????????
	local nMyrank = 8						-- ????????
	
	PushEvent("ASK_SHIMENINFO")
	PushEvent("UPDATE_FRIEND")
	
	-- biªn|l¥n l¸ch sß môn nh§n ðßþc tin tÑc
	
	

		--nªu chßa ðü ði«u ki®n t¡c không hi®n th¸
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
		 		    PushDebugMessage("#{GCRelationHandler_Info_Is_Firend}"); --("Nên ngß¶i ch½i ðã là các hÕ th§t là t¯t hæu.");
		 			return;
		 		end
		 		index = index + 1;
		  end
		  friendnumber = friendnumber + number
		end
		if friendnumber >= 80 then--??????
			PushDebugMessage("#{LTQH_XML_105}"); --("Các hÕ trß¾c m¡t th§t là t¯t hæu ðã ðÕt hÕn mÑc cao nh¤t, xin sØa sang lÕi các hÕ t¯t li®t bi¬u sau Tái lña ch÷n tång thêm các hÕ t¯t");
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
		--Friend_IMGrouping_Text: SetText("  #cFFF263các hÕ ðã xác ð¸nh s¨ #G". . Tostring(g_Name). . "#cFFF263thêm cho thöa ðáng hæu, xin lña ch÷n này phân t±")
		
		-- bi¬u hi®n ð°ng môn nêu lên  by lishilong 2016-10-9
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
	-- khác nhau thª gi¾i ngß¶i ch½i
	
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
			-- ð°ng môn thêm các hÕ t¯t, arg2 Vi ð°ng môn v¾i'Ngã'xßng hô  by lishilong 2016-8-1
			DataPool:AddFriend(tonumber(nIndex) , g_Name, -1, g_strFellowTitle)
		else
			DataPool:AddFriend(tonumber(nIndex) , g_Name, g_Friend_IMGrouping_ZoneWorldId)
		end
	end
	Friend_IMGrouping_Hide();	
end
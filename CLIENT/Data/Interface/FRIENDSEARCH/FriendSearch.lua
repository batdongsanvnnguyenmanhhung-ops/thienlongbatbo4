--[BUG 139-2]  b± sung môn phái bi¬u hi®n tin tÑc  BY vß½ng mi®n  2021-2-4 22: 23: 28< QQ 3123002130>
local currentSearchMode = 0;
local currentPosition;

local temp_id;
local temp_bOnline;
local temp_name;
local temp_bPrecise;
local temp_str,temp_index;
local temp_bBigWorld;

local temp_nMenpai;
local temp_nSex;
local temp_LevelDown;
local temp_LevelUp;
local temp_banghui;
local temp_shizu;
local currentFilter = 0
local g_FriendSearch_Frame_UnifiedPosition;
local temp_allliance;
--===============================================
-- OnLoad()
--===============================================
function FriendSearch_PreLoad()

	this:RegisterEvent("OPEN_FRIEND_SEARCH");
	this:RegisterEvent("SEARCH_FRIEND_OK");
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("SEARCH_FRIEND_CLOSE")
end
function FriendSearch_OnLoad()


	FriendSearch_SearchMode:ComboBoxAddItem("Tên",0);
	FriendSearch_SearchMode:ComboBoxAddItem("ID",1);
	FriendSearch_SearchMode:SetCurrentSelect( 0 );
	local str,index = FriendSearch_SearchMode:GetCurrentSelect();

	FriendSearch_Module2_CheckBox1:SetCheck( 0 );
	FriendSearch_Module2_CheckBox2:SetCheck( 0 );
	--FriendSearch_Module2_CheckBox3:SetCheck( 0 );
	--FriendSearch_Module1_CheckBox33:SetCheck( 0 );

	FriendSearch_MenPai:ComboBoxAddItem("Không gi¾i hÕn",-3 );
	FriendSearch_MenPai:ComboBoxAddItem("Không gi¾i hÕn",-2 );
	FriendSearch_MenPai:ComboBoxAddItem("Tñ do", -1 );
	FriendSearch_MenPai:ComboBoxAddItem("Thiªu Lâm", 0 );
	FriendSearch_MenPai:ComboBoxAddItem("Minh Giáo", 1 );
	FriendSearch_MenPai:ComboBoxAddItem("Cái Bang", 2 );
	FriendSearch_MenPai:ComboBoxAddItem("Võ Ðang", 3 );
	FriendSearch_MenPai:ComboBoxAddItem("Nga Mi", 4 );
	FriendSearch_MenPai:ComboBoxAddItem("Tinh Túc", 5 );
	FriendSearch_MenPai:ComboBoxAddItem("Thiên Long", 6 );
	FriendSearch_MenPai:ComboBoxAddItem("Thiên S½n", 7 );
	FriendSearch_MenPai:ComboBoxAddItem("Tiêu Dao", 8 );
	FriendSearch_MenPai:ComboBoxAddItem("Tñ do", 9);
	FriendSearch_MenPai:ComboBoxAddItem("Mµ Dung", 10);
	FriendSearch_MenPai:ComboBoxAddItem("Ðß¶ng Môn", 11);
	FriendSearch_MenPai:ComboBoxAddItem("QuÖ C¯c", 12);
	FriendSearch_MenPai:ComboBoxAddItem("Ðào Hoa Ðäo", 13); --[BUG 139-2 ????]
    FriendSearch_MenPai:ComboBoxAddItem("Tuy®t tình c¯c", 14);
    FriendSearch_MenPai:ComboBoxAddItem("Ác nhân c¯c", 15);
	
	FriendSearch_MenPai:SetCurrentSelect( 0 );


	FriendSearch_Confraternity:ComboBoxAddItem("Không gi¾i hÕn",-3 );
	FriendSearch_Confraternity:ComboBoxAddItem("Không gi¾i hÕn",-2 );
	FriendSearch_Confraternity:ComboBoxAddItem("Không có bang",-1 );
	FriendSearch_Confraternity:SetCurrentSelect( 0 );
	
	FriendSearch_ConfraternityKVK:ComboBoxAddItem("Không gi¾i hÕn",-3 );
	FriendSearch_ConfraternityKVK:ComboBoxAddItem("Không gi¾i hÕn",-2 );
	FriendSearch_ConfraternityKVK:ComboBoxAddItem("Không có bang",-1 );
	FriendSearch_ConfraternityKVK:SetCurrentSelect( 0 );

	FriendSearch_Sexy:ComboBoxAddItem("Không gi¾i hÕn",-1 );
	FriendSearch_Sexy:ComboBoxAddItem( "Næ", 0 );
	FriendSearch_Sexy:ComboBoxAddItem( "Nam", 1 );
	FriendSearch_Sexy:SetCurrentSelect( 0 );
	
	FriendSearch_KVKLeague:ComboBoxAddItem("Không gi¾i hÕn",-1);
	FriendSearch_KVKLeague:ComboBoxAddItem("Thiên Thu Ði®n",0);
	FriendSearch_KVKLeague:ComboBoxAddItem("B¤t Quy Lâm",1);
	FriendSearch_KVKLeague:ComboBoxAddItem("Vô Nhai Häi",2);
	FriendSearch_KVKLeague:ComboBoxAddItem("Viêm La Thiên",3);
	FriendSearch_KVKLeague:ComboBoxAddItem("Ng÷c Hoàng S½n",4);
	FriendSearch_KVKLeague:SetCurrentSelect( 0 );

	FriendSearch_Level:ComboBoxAddItem("Không gi¾i hÕn",-1 );
	FriendSearch_Level:ComboBoxAddItem( "1 - 10", 0 );
	FriendSearch_Level:ComboBoxAddItem( "11 - 20", 1 );
	FriendSearch_Level:ComboBoxAddItem( "21 - 30", 2 );
	FriendSearch_Level:ComboBoxAddItem( "31 - 40", 3 );
	FriendSearch_Level:ComboBoxAddItem( "41 - 50", 4 );
	FriendSearch_Level:ComboBoxAddItem( "51 - 60", 5 );
	FriendSearch_Level:ComboBoxAddItem( "61 - 70", 6 );
	FriendSearch_Level:ComboBoxAddItem( "71 - 80", 7 );
	FriendSearch_Level:ComboBoxAddItem( "81 - 90", 8 );
	FriendSearch_Level:ComboBoxAddItem( "91 - 100", 9 );
	FriendSearch_Level:ComboBoxAddItem( "101 - 110", 10 );
	FriendSearch_Level:ComboBoxAddItem( "111 - 120", 11 );

	FriendSearch_Level:SetCurrentSelect( 0 );
	currentFilter = 1
	 g_FriendSearch_Frame_UnifiedPosition=FriendSearch_Frame:GetProperty("UnifiedPosition");

end

--===============================================
-- OnEvent()
--===============================================
function FriendSearch_OnEvent( event )

	if ( event == "OPEN_FRIEND_SEARCH" ) then
		FriendSearch_Info:RemoveAllItem();
		this:Show();
		FrinedSearch_UpdataFilter();
		FriendSearch_DiableButton();
	elseif( event =="SEARCH_FRIEND_OK" ) then
		FriendSearch_UpdateCurrentPage();
		
	elseif (event == "ADJEST_UI_POS" ) then
		FriendSearch_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		FriendSearch_Frame_On_ResetPos()
	elseif (event == "SEARCH_FRIEND_CLOSE") then
		FriendSearch_Close()
	end

end
-- update current page info
function FriendSearch_UpdateCurrentPage()


	FriendSearch_Info:RemoveAllItem();
	FriendSearch_KVK_Info:RemoveAllItem();
	FriendSearch_UpdateButton();
	local nNumber = FriendSearcher:GetFriendNumberInPage( currentPosition );

	local i = 0;
	while( i < nNumber ) do
		local name = FriendSearcher:GetFriendFromPage( currentPosition, i, "NAME" );
		local id = FriendSearcher:GetFriendFromPage( currentPosition, i, "ID_TEXT" );
		local bOnline = FriendSearcher:GetFriendFromPage( currentPosition, i, "ONLINE" );
		local nLevel = FriendSearcher:GetFriendFromPage( currentPosition, i, "LEVEL" );
		local nSex = FriendSearcher:GetFriendFromPage( currentPosition, i, "SEX" );
		local strMenpai= FriendSearcher:GetFriendFromPage( currentPosition, i, "MENPAI_TEXT" );
		local strBangpai = FriendSearcher:GetFriendFromPage( currentPosition, i, "GUID_NAME" );

		local strMenpai_Type= FriendSearcher:GetFriendFromPage( currentPosition, i, "MENPAI_TYPE" ) --[BUG 139-2 ????]
		local namecolor = "#cC4B299";
		if( bOnline ) then
			namecolor = "#cFFFFFF";
		end

		FriendSearch_Info:AddNewItem( namecolor..name, 0, i );
		FriendSearch_Info:AddNewItem( namecolor..id, 1, i );
		if( bOnline ) then
			FriendSearch_Info:AddNewItem( namecolor.."— tuyªn", 2, i );
		else
			FriendSearch_Info:AddNewItem( namecolor.."Li tuyªn", 2, i );
			if strMenpai_Type==10 then
				strMenpai="Mµ Dung"
			elseif strMenpai_Type==11 then
				strMenpai="Ðß¶ng Môn"
			elseif strMenpai_Type==12 then
				strMenpai="QuÖ C¯c"
			elseif strMenpai_Type==13 then --[BUG 139-2 ????]
				strMenpai="Ðào Hoa Ðäo"
			elseif strMenpai_Type==14 then
				strMenpai="Tuy®t tình c¯c"		
			elseif strMenpai_Type==15 then
				strMenpai="Ác nhân c¯c"		
		    end
		end
		FriendSearch_Info:AddNewItem( namecolor..tostring( nLevel ), 3, i );

		if( tonumber( nSex ) == 0 ) then
			FriendSearch_Info:AddNewItem( namecolor.."Næ", 4, i );
		else
			FriendSearch_Info:AddNewItem( namecolor.."Nam", 4, i );
		end
			if strMenpai_Type==10 then
				strMenpai="Mµ Dung"
			elseif strMenpai_Type==11 then
				strMenpai="Ðß¶ng Môn"
			elseif strMenpai_Type==12 then
				strMenpai="QuÖ C¯c"
			elseif strMenpai_Type==13 then	--[BUG 139-2 ????]
				strMenpai="Ðào Hoa Ðäo"
			elseif strMenpai_Type==14 then
				strMenpai="Tuy®t tình c¯c"		
			elseif strMenpai_Type==15 then
				strMenpai="Ác nhân c¯c"		
			end
		FriendSearch_Info:AddNewItem( namecolor..strMenpai, 5, i );
		FriendSearch_Info:AddNewItem( namecolor..strBangpai, 6, i );

		i = i + 1;
	end
end

function FriendSearch_GetAllianceName(ID)
	if ID == 0 then
		return "#{SLJC_150811_576}"
	elseif ID == 1 then
		return "#{SLJC_150811_577}"
	elseif ID == 2 then
		return "#{SLJC_150811_578}"
	elseif ID == 3 then
		return "#{SLJC_150811_579}"
	elseif ID == 4 then
		return "#{SLJC_150811_580}"
	else
		return " "
	end
end
function FriendSearch_Close()
	this:Hide();
end
function FriendSearch_BeginSearch()
	FriendSearch_DiableButton();
	temp_id = FriendSearch_Condition_Name:GetText();
	temp_bOnline = FriendSearch_Module2_CheckBox2:GetCheck();
	if currentFilter == 1 then
		temp_bBigWorld = 0--FriendSearch_Module2_CheckBox3:GetCheck();
	elseif currentFilter == 2 then
		temp_bBigWorld = 1--FriendSearch_Module1_CheckBox33:GetCheck();
	end
	temp_name = FriendSearch_Condition_Name:GetText();
	temp_bPrecise = FriendSearch_Module2_CheckBox1:GetCheck();
	temp_str,temp_index = FriendSearch_SearchMode:GetCurrentSelect();

	temp_str,temp_nMenpai = FriendSearch_MenPai:GetCurrentSelect();
	temp_str,temp_banghui = FriendSearch_Confraternity:GetCurrentSelect();
	temp_str,temp_nSex = FriendSearch_Sexy:GetCurrentSelect();
	
	local str,nLevelDown = FriendSearch_Level:GetCurrentSelect();

	if( nLevelDown == -1 ) then
		temp_LevelDown = -1;
		temp_LevelUp = -1;
	else
		temp_LevelDown = nLevelDown * 10 + 1;
		temp_LevelUp = temp_LevelDown + 9;
	end

	temp_str,temp_searchtype = FriendSearch_SearchMode:GetCurrentSelect();

	currentPosition = 0;
	FriendSearch_Info:RemoveAllItem();
	FriendSearch_KVK_Info:RemoveAllItem();
	FriendSearcher:ClearFingerList();
	FriendSearch_Search( currentPosition );
end
function FriendSearch_Search( nPosition )


	if( currentSearchMode == 0 ) then
		if( temp_searchtype == 1 ) then
				if( temp_id == "" ) then
					return;
				end
				FriendSearcher:FriendSearchByID( tostring( temp_id ), tonumber( temp_bOnline ), tonumber( temp_bBigWorld ) );
		elseif( temp_searchtype == 0 ) then
				FriendSearcher:FriendSearchByName( temp_name, temp_bPrecise, temp_bOnline, nPosition, temp_bBigWorld );
		end
	else
		FriendSearcher:FriendSearchAdvance( nPosition, tonumber( temp_nMenpai ), temp_banghui, tonumber( temp_nSex ), tonumber(temp_LevelDown), tonumber(temp_LevelUp) );
	end


end
function FriendSearch_NextPage()
	currentPosition = currentPosition + 1;
	FriendSearch_DiableButton();
	FriendSearch_Search( currentPosition );
end
function FriendSearch_ChangeTabIndex(index)
	
	if tonumber(index) == 1 then
		currentFilter = 1
		FriendSearch_FenYeBenfu:SetProperty("Selected", "True" );
		FriendSearch_FenYeyuanfu:SetProperty("Selected", "False" );
		FrinedSearch_UpdataFilter()
	elseif index == 2 then
		currentFilter = 2
		FriendSearch_FenYeBenfu:SetProperty("Selected", "False" );
		FriendSearch_FenYeyuanfu:SetProperty("Selected", "True" );
		FrinedSearch_UpdataFilter()
	end
end
function FriendSearch_LastPage()
	currentPosition = currentPosition - 1;
	FriendSearch_DiableButton();
	FriendSearch_Search( currentPosition );
end

function FriendSearch_ViewInfo()
		local nCurrentSelect = FriendSearch_Info:GetSelectItem();
		local name = FriendSearcher:GetFriendFromPage( currentPosition, nCurrentSelect, "NAME" );
		if( Friend:IsPlayerIsFriend( name ) == 1 ) then	
			local nGroup,nIndex;
			nGroup,nIndex = DataPool:GetFriendByName( name );
			--Friend:SetCurrentSelect( nIndex );
			DataPool:ShowFriendInfo( name );
		else
			
			DataPool:ShowChatInfo( name );
		end
end

function FriendSearch_HighSearch()
	currentSearchMode = 1;
	FrinedSearch_UpdataFilter();
end

function FriendSearch_BaseSearch()
	currentSearchMode = 0;
	FrinedSearch_UpdataFilter();
end

function FrinedSearch_UpdataFilter()
	
  	currentFilter = 1
		FriendSearch_DiableButton();
		FriendSearch_FenYeBenfu:Hide()
		FriendSearch_FenYeyuanfu:Hide()
		FriendSearch_Text3KVK:Hide()
		FriendSearch_Text3:Show()
		FriendSearch_Info:Show()
		FriendSearch_KVK_Info:Hide()
		FriendSearch_Confraternity:Show()
		FriendSearch_ConfraternityKVK:Hide()
	if( currentSearchMode == 0 ) then
		FriendSearch_Module2:Show();
		FriendSearch_Module1:Hide();
	else
		FriendSearch_Module1:Show();
		FriendSearch_Module2:Hide();
	end
	FriendSearch_Info:RemoveAllItem();
	FriendSearch_KVK_Info:RemoveAllItem()
	FriendSearcher:ClearFingerList();
	FriendSearch_examine:Disable()
end


function FriendSearch_UpdateButton()

	if( currentPosition >= FriendSearcher:GetFriendPageNumber() - 1 ) then
		FriendSearch_DownPage:Disable();
	else
		FriendSearch_DownPage:Enable();

	end

	if( currentPosition == 0 )then
		FriendSearch_UpPage:Disable();
	else
		FriendSearch_UpPage:Enable();
	end

	if( FriendSearch_Info:GetSelectItem() == -1 ) then
		FriendSearch_examine:Disable();
	else
		FriendSearch_examine:Enable();
	end
	if currentFilter == 1 and FriendSearch_Info:GetSelectItem() == -1 then
		FriendSearch_examine:Disable();
	else
		FriendSearch_examine:Enable();
	end
end

function FriendSearch_DiableButton()

	FriendSearch_DownPage:Disable();
	FriendSearch_UpPage:Disable();
	FriendSearch_examine:Disable();
	--FriendSearch_ForbiditButton:Show();

end

function FriendSearch_Frame_On_ResetPos()
  FriendSearch_Frame:SetProperty("UnifiedPosition", g_FriendSearch_Frame_UnifiedPosition);
end

function FriendSearch_Forbidit_Clicked()

end
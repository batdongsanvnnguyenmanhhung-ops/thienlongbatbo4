--   PlayerList
--   PlayerList_List
local pl = {}
local MAX_PLAYER_IDX = 16


local g_PlayerList_Frame_UnifiedXPosition;
local g_PlayerList_Frame_UnifiedYPosition;
local g_flag = false
local g_PLAYERLIST_SELECT = {}
local g_PLAYERLIST_SELECT_ENEMY = {}
local g_PLAYERLIST_HP = {}
local g_check2_data = {
}
g_check2_data.scenes = {
	671, 672, 673, 674, 675, 676
}
g_check2_data.buffids = {
	3307, 3311, 3315, 3319, 3323, 3308, 3312, 3316, 3320, 3324,
}

function PlayerList_PreLoad()
	this:RegisterEvent("PLAYERLIST_SHOW");
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end


function PlayerList_OnLoad()

	pl = {
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
		{id=-1,name="",level=0,guild="",menpai="",isFriend=false,iconstr="ENEMY",enemyFlag = 0,teamPower = 0, alliance="",perhp=0,buffid={0,0,0,0,0},havemskbuff=0},
	   }

	g_PlayerList_Frame_UnifiedXPosition	= PlayerList_Frame:GetProperty("UnifiedXPosition");
	g_PlayerList_Frame_UnifiedYPosition	= PlayerList_Frame:GetProperty("UnifiedYPosition");
	
	--này checkbtnhi®n tÕi b¸ checkth¶i ði¬m là bi¬u hi®n, cam ch¸u là che d¤u
	PlayerList_HideCheck:SetCheck(0)
	
	g_PLAYERLIST_SELECT[1] = "Designatedguild"
	g_PLAYERLIST_SELECT[2] = "DiffAlliance"
	g_PLAYERLIST_SELECT[3] = "CheckShaolin"
	g_PLAYERLIST_SELECT[4] = "CheckMingjiao"
	g_PLAYERLIST_SELECT[5] = "CheckGaibang"
	g_PLAYERLIST_SELECT[6] = "CheckWudang"
	g_PLAYERLIST_SELECT[7] = "CheckEmei"
	g_PLAYERLIST_SELECT[8] = "CheckXingxiu"
	g_PLAYERLIST_SELECT[9] = "CheckTianlong"
	g_PLAYERLIST_SELECT[10] = "CheckTianshan"
	g_PLAYERLIST_SELECT[11] = "CheckXiaoyao"
	g_PLAYERLIST_SELECT[12] = "CheckMurong"
	g_PLAYERLIST_SELECT[13] = "CheckTangmen"
	g_PLAYERLIST_SELECT[14] = "DiffGuildLeague"
	g_PLAYERLIST_SELECT[15] = "CheckGuigu"
	g_PLAYERLIST_SELECT[16] = "CheckTaohuadao" --???
	g_PLAYERLIST_SELECT[17] = "CheckMenpai14"
	g_PLAYERLIST_SELECT[18] = "CheckUnBreakable"
	g_PLAYERLIST_SELECT[19] = "CheckMenpai15"--menpai15 mptodo ??g_PLAYERLIST_SELECT?????18??19

	g_PLAYERLIST_SELECT_ENEMY[1] = "DesignatedguildEnemy"
	g_PLAYERLIST_SELECT_ENEMY[2] = "PersonalEnemy"
	g_PLAYERLIST_SELECT_ENEMY[3] = "CheckShaolinEnemy"
	g_PLAYERLIST_SELECT_ENEMY[4] = "CheckMingjiaoEnemy"
	g_PLAYERLIST_SELECT_ENEMY[5] = "CheckGaibangEnemy"
	g_PLAYERLIST_SELECT_ENEMY[6] = "CheckWudangEnemy"
	g_PLAYERLIST_SELECT_ENEMY[7] = "CheckEmeiEnemy"
	g_PLAYERLIST_SELECT_ENEMY[8] = "CheckXingxiuEnemy"
	g_PLAYERLIST_SELECT_ENEMY[9] = "CheckTianlongEnemy"
	g_PLAYERLIST_SELECT_ENEMY[10] = "CheckTianshanEnemy"
	g_PLAYERLIST_SELECT_ENEMY[11] = "CheckXiaoyaoEnemy"
	g_PLAYERLIST_SELECT_ENEMY[12] = "CheckMurongEnemy"
	g_PLAYERLIST_SELECT_ENEMY[13] = "CheckTangmenEnemy"
	g_PLAYERLIST_SELECT_ENEMY[14] = "DiffGuildLeagueEnemy"
	g_PLAYERLIST_SELECT_ENEMY[15] = "CheckGuiguEnemy"
	g_PLAYERLIST_SELECT_ENEMY[16] = "CheckTaohuadaoEnemy" --???
	g_PLAYERLIST_SELECT_ENEMY[17] = "CheckMenpai14Enemy"
	g_PLAYERLIST_SELECT_ENEMY[18] = "CheckUnBreakableEnemy"
	g_PLAYERLIST_SELECT_ENEMY[19] = "CheckMenpai15Enemy"--menpai15 mptodo ??g_PLAYERLIST_SELECT_ENEMY?????18??19
	


end

function PlayerList_IsSelectAnyCustom()
	if g_flag == true then
		for i = 1, 19 do
			local temp = SystemSetup:GetCustomPlayerList(g_PLAYERLIST_SELECT[i]);
			if temp == 1 then
				return 1;
			end
		end
	end
	if g_flag == false then
		for i = 1, 19 do
			local temp = SystemSetup:GetCustomPlayerList(g_PLAYERLIST_SELECT_ENEMY[i]);
			if temp == 1 then
				return 1;
			end
		end
	end
	
	return 0;
end
function PlayerList_OnEvent( event )
	if ( event == "PLAYERLIST_SHOW" ) then
		if( this:IsVisible() ) then
			PlayerList_Hide();
		else
			PlayerList_Show();
		end
	elseif( event == "ADJEST_UI_POS" ) then
		PlayerList_ResetPos()

	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		PlayerList_ResetPos()


	end
end

function PlayerList_Update(flag)

	PlayerList_List:ClearListBoxEx();

	local color = ""
	local color_real = ""
	local icostr = ""
	local icoewq = "";
	if flag == false then
		color = "#cFF0000"
	elseif flag == true then
		color = "#c00FF00"
	end

	for i = 1 ,MAX_PLAYER_IDX do
		if (pl[i].id ~= -1) then
			local na = pl[i].name

			if na == "" then na = "N/A" end

			local lv = pl[i].level

			local bp = pl[i].guild
			if bp == "" then bp = "N/A" end
			

			local mp = pl[i].menpai
			if mp == "" then mp= "Vô" end

			if pl[i].iconstr == "ENEMY" then
				icostr="#-18"
				color_real = color
			elseif pl[i].iconstr == "FLAG" then
				icostr="#-22"
				color_real = color.."#b"
			else
				icostr="#-17"
				color_real = color
			end
			local unm=tonumber(pl[i].perhp);
			if unm ~= nil then
				unm=math.floor(unm/10)
				if unm>=0 and unm <=10 then
				if unm==10 then 
					icoewq="#-8".."9";
					else
					icoewq="#-8"..unm;
				end

				end
			end
			local choudi = ""
			local str = string.format("%s%s%-20s#c00B0F0%-20s#cFF0000%6s#r%s#cFFFFFF%4dc¤p",icostr, color_real ,na ,mp, bp,icoewq,lv)
			if flag == false then
				PlayerList_List:AddItemExWithoutLayout(str , i ,12, "FFFFFFFF", 4,0,0,0);
			elseif flag == true then
				PlayerList_List:AddItemExWithoutLayout(str , i ,9, "FFFFFFFF", 4,0,0,0);
			end
		end
	end

end

--lña ch÷n møc tiêu
function PlayerList_PlayerSelect(isAttack )
	local idx = PlayerList_List:GetFirstSelectItem()

	if idx < 1 or idx > MAX_PLAYER_IDX then
		return
	end

	local iii = PlayerList_Item_Check4:GetCheck()

	if isAttack == 1 and pl[idx].isFriend == false and iii == 1 then
		SetMainTargetFromList(pl[idx].id , pl[idx].isFriend ,true)
	else
		SetMainTargetFromList(pl[idx].id , pl[idx].isFriend ,false)
	end
end

--ðóng cØa
function PlayerList_Hide()
	this:Hide();
end

--b¡n ra
function PlayerList_Show()

	PlayerList_ChannalChange(false);
	PlayerList_EnmeyList:SetCheck(1);
	PlayerList_PlayerList1:SetCheck(0);


	if tonumber(Variable:GetVariable("DBAttack")) == 1 then
		PlayerList_Item_Check4:SetCheck( 1 )
	else
		PlayerList_Item_Check4:SetCheck( 0 )
	end
	PlayerList_UpdateScene()
	this:Show();
end

--hæu häo ð¯i ð¸ch c¡t
function PlayerList_ChannalChange( flag )

	g_flag = flag
	UpdatePlayerList(flag);
	for i = 1 ,MAX_PLAYER_IDX do
		pl[i].id = -1;
	end
	local player_index = 1
	for i=1, 512 do
		pl[player_index].id ,
		pl[player_index].menpai,
		pl[player_index].perhp, 
		pl[player_index].name , 
		pl[player_index].level , 
		pl[player_index].guild , 
		pl[player_index].menpai2 ,
		pl[player_index].iconstr, 
		pl[player_index].clanid
		= DataPool:GetPlayerFromList(i - 1)
		pl[player_index].isFriend = flag;
		if pl[player_index].id == -1 then
			break
		end
		player_index = player_index + 1
		if player_index > 10 then
			break
		end
	end
	PlayerList_Update(flag);
	
end

--trþ giúp
function PlayerList_OnHelp()
	Helper:GotoHelper("*PlayerList");
end

--hæu ki®n thái ð½n
function PlayerList_OpenMenu()

end


function PlayerList_DBAttack_Clicked()

	local temp = PlayerList_Item_Check4:GetCheck();

	Variable:SetVariable("DBAttack",tostring(temp), 0);

end

function PlayerList_ResetPos()
	PlayerList_Frame:SetProperty("UnifiedXPosition", g_PlayerList_Frame_UnifiedXPosition);
	PlayerList_Frame:SetProperty("UnifiedYPosition", g_PlayerList_Frame_UnifiedYPosition);

end

--này hàm s¯ dùng ð¬ näy sinh cái m¾i hµ khách quä nhiên"g¥n ðây ngß¶i ch½i li®t bi¬u"trung ngß¶i ch½i thª tµc tin tÑc, 2014Q1 ÐÕi thª gi¾i bang hµi công nång cäi tÕo, Phª Khí chi
function PlayerList_UpdateClanName(clanid, clanname)
	if this:IsVisible() then
		PlayerList_Update(g_flag)

		for i=1, MAX_PLAYER_IDX   do

			if pl[i].clanid == clanid then
				local color = ""
				local color_real = ""
				local icostr = ""
				if g_flag == false then
					color = "#cFF0000"
				elseif g_flag == true then
					color = "#c00FF00"
				end
				pl[i].guild = clanname

				if (pl[i].id ~= -1) then
					local na = pl[i].name
					if na == "" then na = "N/A" end
					local lv = pl[i].level

					local bp = pl[i].guild
					if bp == "" then bp = "N/A" end

					local mp = pl[i].menpai
					if mp == "" then mp= "Vô" end

					if pl[i].iconstr == "ENEMY" then
						icostr="#-18"
						color_real = color
					elseif pl[i].iconstr == "FLAG" then
						icostr="#-22"
						color_real = color.."#b"
					elseif pl[i].teamPower == 1 or pl[i].teamPower == 3 then
						icostr="#-17"
						color_real = color
					elseif pl[i].teamPower == 2 or pl[i].teamPower == 4 then
						icostr="#-49"
						color_real = color
					else
						icostr="  "
						color_real = color
					end

			local havemaskbuff = false
			local ef = pl[i].enemyFlag
			if pl[i].havemskbuff == 1 then
				lv = "?"
				mp = "?"
				bp = "?"
			end
		
			local str = string.format("%s%s%-22s #cFFFFFF%4dc¤p #r  #c00B0F0%-20s#cFFFF00%6s",icostr, color_real ,na ,lv, bp, mp)


					PlayerList_List:SetListItemText( i-1, str )
				end
			end
		end
	end
end

-- näy sinh cái m¾i g¥n ðây ngß¶i ch½i li®t bi¬u
function PlayerList_Refresh( )
	PlayerList_ChannalChange( g_flag )
	PlayerList_UpdateScene()
end

function PlayerList_UpdateScene()
	local sceneid = GetSceneID()
	PlayerList_HideCheck:Hide()
	PlayerList_HideCheck_Text:Hide()
	if not sceneid then
		return
	end
	for i,v in g_check2_data.scenes do
		if v == sceneid then
			PlayerList_HideCheck:Show()
			PlayerList_HideCheck_Text:Show()
			return
		end
	end
end

function PlayerList_HideSpecificBuffer()
	local ischeck = PlayerList_HideCheck:GetCheck()
	if ischeck ~= 1 then
		return 0
	end
	local sceneid = GetSceneID()
	for i,v in g_check2_data.scenes do
		if v == sceneid then
			return 1
		end
	end
	return 0
end

function PlayerList_OtherHaveBuffer( tarid )
	for i,v in g_check2_data.buffids do
		if OtherPlayerHaveImpact( tonumber(tarid), tonumber(v) ) then
			return 1
		end
	end
	return 0
end

function PlayerList_OnCheck2()
	PlayerList_Refresh( )
end

-- ði¬m ðánh tuyên chiªn cái nút
function PlayerList_ButtonClickForXuanZhan()

	local index = PlayerList_List:GetClickedButtonItem();
	if index < 1 or index > MAX_PLAYER_IDX then
		return
	end

--	local iii = PlayerList_Item_CheckXuanZhan:GetCheck()
--	if pl[index].isFriend == true and iii == 1 then
	local ret =SetMainTargetFromList(pl[index].id , pl[index].isFriend ,false)
	if ret == 1 then
		Player:PVP_Challenge( 1 );     --1??????????
	end
--	else
--		SetMainTargetFromList(pl[index].id , pl[index].isFriend ,false)
--		Player: PVP_Challenge(2);     --2 Vi trñc tiªp tuyên chiªn
--		end
end

function PlayerList_PriorityF5_Click()

	for i = 1 ,MAX_PLAYER_IDX do
		pl[i].id = -1;
	end
	
	local player_index = 1
	for i=1, 512 do
		pl[player_index].id ,
		pl[player_index].menpai,
		pl[player_index].perhp, 
		pl[player_index].name , 
		pl[player_index].level , 
		pl[player_index].guild , 
		pl[player_index].menpai2 ,
		pl[player_index].iconstr, 
		pl[player_index].clanid
		= DataPool:GetPlayerFromList(i - 1)
		pl[player_index].isFriend = g_flag;
		if pl[player_index].id == -1 then
			break
		end
		player_index = player_index + 1
		if player_index > 10 then
			break
		end
	end
	PlayerList_Update(g_flag);
	
	PlayerList_UpdateScene()
end

function PlayerList_Setup()
	PushEvent("SET_PLAYERLIST_CUSTOM")
end
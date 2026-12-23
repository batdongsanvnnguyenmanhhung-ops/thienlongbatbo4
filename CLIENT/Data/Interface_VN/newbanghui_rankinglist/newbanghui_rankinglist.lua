local g_NewBangHui_RankingList_Frame_UnifiedPosition;
local g_positionInfo = {
	"#GÐþi phê duy®t ",
	"Bang Chúng ",
	"Tinh Anh ",
	"Thß½ng Nhân ",
	"Ho¢ng Hóa SÑ ",
	"Công Vø SÑ ",
	"Nµi Vø SÑ ",
	"Phó Bang Chü ",
	"Bang Chü ",
};

local g_xzTypeInfo = {
	"(Tuyên chiªn)",
	"(ºng chiªn)", 
};

local g_GuildIndex = -1 --µ±Ç°Ñ¡ÖÐµÄ°ï»á 

local g_NewBangHui_RankingList_Button = {
}

local g_NewBangHui_RankingList_ServerButton = {
}

local g_CtrlNewBanHui_RL ={
}

local g_NewBangHui_RankingList_LaceButton = {
}
local g_CurSearchType = -1 --µ±Ç°Ñ¡ÖÐµÄÄÄÒ»·½ µÐ·½ ¼º·½
local g_CurServerTYpe = -1 --µ±Ç°²é¿´µÄÊÇÄÄ¸ö·þ  k·þ »¹ÊÇ Ô­·þ
local g_ButtonLastTime= 0;
local g_ButtonCDTime 	= 2; --°´Å¥ÀäÈ´Ê±¼ä
local g_ButtonNum 		= 6; --°´Å¥×î´óÊýÁ¿
local g_ButtonNum_K 	= 2; --°´Å¥ÀäÈ´Ê±¼ä
local g_NormalServer 	= 0; --±¾·þ
local g_KServer 			= 1; --K·þ
local g_CurSearchSelf	= 1; --¼º·½
local g_CurSearchRival= 2; --µÐ·½

--===============================================
-- PreLoad()
--===============================================
function NewBangHui_RankingList_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)											-- Àë¿ª³¡¾°
	this:RegisterEvent("ADJEST_UI_POS",false)														-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	        				-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯    
	--this:RegisterEvent("HIDE_ON_SCENE_TRANSED" )									-- ½øÈëÓÎÏ·ÊÀ½ç
	this:RegisterEvent("NEW_BANGHUI_XZRL_OPEN" )									--                 
	this:RegisterEvent("GUILD_SHOW_GUILDBATTLERANKLIST" )					--                 
	this:RegisterEvent("GUILD_SHOW_GUILDBATTLERANKLIST_RIVAL" )		--                 
	this:RegisterEvent("GUILD_UPDATE_GUILDBATTLERANKLIST" )				--                 
	this:RegisterEvent("GUILD_SHOW_GUILDBATTLERANKLIST_K" )				--                 
	this:RegisterEvent("GUILD_UPDATE_GUILDBATTLERANKLIST_K" )				--                 
	
end

--===============================================
-- OnEvent()
--===============================================
function NewBangHui_RankingList_OnEvent(event)
	-- ´ò¿ªÕâ¸ö½çÃæ×îÏÈÏÔÊ¾µÄÊÇ±¾·þµÄÊý¾Ý  ËùÒÔÕâÀï»áÏÈÇëÇó
	if event == "NEW_BANGHUI_XZRL_OPEN" then
		g_GuildIndex = 0;
		g_NewBangHui_RankingList_Button[g_GuildIndex+1]:SetCheck(1)
		g_NewBangHui_RankingList_ServerButton[g_KServer+1]:Disable();  
		NewBangHui_RankingList_Top_KVKLeague_tips:Show();
		--g_NewBangHui_RankingList_ServerButton[g_KServer+1]:SetToolTip("#{BHXZ_150831_46}");  
		
		--Èç¹ûÍæ¼ÒÔÚK·þ,»¹ÐèÒªÇëÇó¿ç·þÐûÕ½ºÍ¿ç·þ°ï»áµÄÐÅÏ¢
		if KVKInterface:IsInKVKServer() == 1 or IsInTServer() == 1 then
			--ÏòK·þ»ñÈ¡Õû¸ö´óÊÀ½çËùÓÐ·þÎñÆ÷×éµÄ°ï»áÐÅÏ¢ÁÐ±í
			City:AskKServerGuildList();
			--ÖØÐÂ»ñÈ¡¿ç·þÐûÕ½ºÍÓ¦Õ½µÄ°ï»áÐÅÏ¢
			City:AskKServerGuildEnemyList();
			g_NewBangHui_RankingList_ServerButton[g_KServer+1]:Enable();
			NewBangHui_RankingList_Top_KVKLeague_tips:Hide();
		end		 
		City:GetGuildListWithCity(); 
		City:AskBattleRankListGeneral( g_GuildIndex , g_NormalServer );
		NewBangHui_RankingList_InitDlg_Normal(); 	 
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		NewBangHui_RankingList_Close()
	elseif (event == "ADJEST_UI_POS") then
		NewBangHui_RankingList_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		NewBangHui_RankingList_On_ResetPos()   
	--  ×Ü¸ÅÊý¾Ý¼°user
	elseif event == "GUILD_SHOW_GUILDBATTLERANKLIST" then
		NewBangHui_RankingList_InitDlg_Normal(); 
		local retIndex = tonumber(arg0) 
		g_GuildIndex = retIndex
		-- µ±Ç°Index Óë Ó¦¸ÃÏÔÊ¾µÄIndex ÊÇ·ñÒ»ÖÂ
		--if g_GuildIndex ~= retIndex then
		--	PushDebugMessage("GUILD_SHOW_GUILDBATTLERANKLIST g_GuildIndex:"..g_GuildIndex); 
		--	PushDebugMessage("GUILD_SHOW_GUILDBATTLERANKLIST retIndex:"..retIndex); 
		--	PushDebugMessage("GUILD_SHOW_GUILDBATTLERANKLIST Current Index Not UserSelect Index "); 
		--	return;
		--end
		-- µ±Ç°²é¿´µÄ·þ ÊÇK·þ»¹ÊÇÔ­·þ
		if g_CurServerTYpe ~= g_NormalServer then
--			PushDebugMessage("GUILD_SHOW_GUILDBATTLERANKLIST Current Tab Not KSERVER  "); 
			return;
		end
		-- µ±Ç°²é¿´ÊÇÄÄÒ»·½µÄuserÁÐ±í
		if g_CurSearchType ~= g_CurSearchSelf then
--			PushDebugMessage("GUILD_SHOW_GUILDBATTLERANKLIST Current User Not MySelf  "); 
			return;
		end 
		NewBangHui_RankingList_UpdateData( );  
	elseif event == "GUILD_SHOW_GUILDBATTLERANKLIST_K" then
		NewBangHui_RankingList_InitDlg_KServer(); 
		local retIndex = tonumber(arg0) 
--		PushDebugMessage("tonumber(arg0) "..tonumber(arg0) ); 
--		PushDebugMessage("g_GuildIndex"..tonumber(g_GuildIndex) ); 
		-- µ±Ç°Index Óë Ó¦¸ÃÏÔÊ¾µÄIndex ÊÇ·ñÒ»ÖÂ
		if g_GuildIndex ~= retIndex then
--			PushDebugMessage("GUILD_SHOW_GUILDBATTLERANKLIST_K Current Index Not UserSelect Index "); 
			return;
		end
		-- µ±Ç°²é¿´µÄ·þ ÊÇK·þ»¹ÊÇÔ­·þ
		if g_CurServerTYpe ~= g_KServer then
--			PushDebugMessage("GUILD_SHOW_GUILDBATTLERANKLIST_K Current Tab Not KSERVER  "); 
			return;
		end
		-- µ±Ç°²é¿´ÊÇÄÄÒ»·½µÄuserÁÐ±í
		if g_CurSearchType ~= g_CurSearchSelf then
--			PushDebugMessage("GUILD_SHOW_GUILDBATTLERANKLIST_K Current User Not MySelf  "); 
			return;
		end
		NewBangHui_RankingList_UpdateData_K( ); 
	--  ÏÔÊ¾µÐ·½Êý¾Ý
	elseif event == "GUILD_SHOW_GUILDBATTLERANKLIST_RIVAL" then 
		if g_CurSearchType ~= g_CurSearchRival then
--			PushDebugMessage("GUILD_SHOW_GUILDBATTLERANKLIST_RIVAL Current User Not RivalSelf  "); 
			return;
		end 
		NewBangHui_RankingList_UpdateData_Rival( );
	--  tickÏà¹Ø ÎªÁË¸üÐÂµ¹¼ÆÊ±ÓÃµ½µÄEvent
	elseif event == "GUILD_UPDATE_GUILDBATTLERANKLIST" then      
		if( this:IsVisible() and g_CurServerTYpe == g_NormalServer )  then
			NewBangHui_RankingList_UpdateData_ButtonList(); 
		end
	elseif event == "GUILD_UPDATE_GUILDBATTLERANKLIST_K" then      
		if( this:IsVisible() and g_CurServerTYpe == g_KServer ) then
			NewBangHui_RankingList_UpdateData_ButtonList_K(); 
		end
	end	 
end

--===============================================
-- OnLoad()
--===============================================
function NewBangHui_RankingList_OnLoad()
	g_NewBangHui_RankingList_Button[1] = NewBangHui_RankingList_Button
	g_NewBangHui_RankingList_Button[2] = NewBangHui_RankingList_Button1
	g_NewBangHui_RankingList_Button[3] = NewBangHui_RankingList_Button2
	g_NewBangHui_RankingList_Button[4] = NewBangHui_RankingList_Button3
	g_NewBangHui_RankingList_Button[5] = NewBangHui_RankingList_Button4
	g_NewBangHui_RankingList_Button[6] = NewBangHui_RankingList_Button5
	g_NewBangHui_RankingList_Button[7] = NewBangHui_RankingList_Button6
	g_NewBangHui_RankingList_Button[8] = NewBangHui_RankingList_Button7  
	
	g_NewBangHui_RankingList_LaceButton[1] = NewBangHui_RankingList_Frame1_Lace2_Button
	g_NewBangHui_RankingList_LaceButton[2] = NewBangHui_RankingList_Frame1_Lace2_Button2
	
	g_NewBangHui_RankingList_ServerButton[1] = NewBangHui_RankingList_Top_Banghui
	g_NewBangHui_RankingList_ServerButton[2] = NewBangHui_RankingList_Top_KVKLeague
	
	g_CtrlNewBanHui_RL = {	
									XuanZhanRank_Time						= NewBangHui_RankingList_Frame1_Lace1_Time_Text,
									XuanZhanRank_SelfGuildName	= NewBangHui_RankingList_Frame1_Lace1_BB_Text,
									XuanZhanRank_SelfKillNum 		= NewBangHui_RankingList_Frame1_Lace1_BB_Text1_1,
									XuanZhanRank_RivalGuildName = NewBangHui_RankingList_Frame1_Lace1_DD_Text,
									XuanZhanRank_RivalKillNum 	= NewBangHui_RankingList_Frame1_Lace1_DD_Text1_1,
									XuanZhanRank_List 					= NewBangHui_RankingList_Frame1_Lace2_List,
									XuanZhanRank_SelfResultctl 	= NewBangHui_RankingList_Frame1_Lace1_BB_Left,
									XuanZhanRank_RivalResultctl = NewBangHui_RankingList_Frame1_Lace1_BB_Right,
									
	};
	
	g_NewBangHui_RankingList_Frame_UnifiedPosition = NewBangHui_RankingList_Frame:GetProperty("UnifiedPosition")
	 
 
	
end

------Íâ¿ò
--===============================================
-- Close()
--===============================================
function NewBangHui_RankingList_Close()
	g_EventIndex = -1
	this:Hide()
end

function NewBangHui_RankingList_Close_Clicked()
	NewBangHui_RankingList_Close()
end

function NewBangHui_RankingList_On_ResetPos()
	NewBangHui_RankingList_Frame:SetProperty("UnifiedPosition", g_NewBangHui_RankingList_Frame_UnifiedPosition)
end
 
-- ³õÊ¼»¯¿Ø¼þ×´Ì¬ Ô­·þ
function NewBangHui_RankingList_InitDlg_Normal() 
	NewBangHui_RankingList_Initbutton()
	--¼º·½µÐ·½³õÊ¼»¯
	g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(1);   
	g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(0);
	g_CurSearchType = g_CurSearchSelf;  -- Ä¬ÈÏ¼º·½
	--±¾·þk·þ³õÊ¼»¯
	g_NewBangHui_RankingList_ServerButton[g_NormalServer+1]:SetCheck(1);
	g_NewBangHui_RankingList_ServerButton[g_KServer+1]:SetCheck(0); 
	g_CurServerTYpe = g_NormalServer;  -- Ä¬ÈÏÔ­·þ	
	
	g_CtrlNewBanHui_RL.XuanZhanRank_Time:SetText( "" );  
	g_CtrlNewBanHui_RL.XuanZhanRank_SelfGuildName:SetText( "" ); 
	g_CtrlNewBanHui_RL.XuanZhanRank_SelfKillNum:SetText( "" );  
	g_CtrlNewBanHui_RL.XuanZhanRank_RivalGuildName:SetText( "" ); 
	g_CtrlNewBanHui_RL.XuanZhanRank_RivalKillNum:SetText( "" );
end 
-- ³õÊ¼»¯¿Ø¼þ×´Ì¬ Ô­·þ
function NewBangHui_RankingList_InitDlg_KServer() 
	NewBangHui_RankingList_Initbutton()
	--¼º·½µÐ·½³õÊ¼»¯
	g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(1);   
	g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(0);
	g_CurSearchType = g_CurSearchSelf;  -- Ä¬ÈÏ¼º·½
	--±¾·þk·þ³õÊ¼»¯
	g_NewBangHui_RankingList_ServerButton[g_KServer+1]:SetCheck(1);
	g_NewBangHui_RankingList_ServerButton[g_NormalServer+1]:SetCheck(0); 
	g_CurServerTYpe = g_KServer;  -- K·þ	
	
	g_CtrlNewBanHui_RL.XuanZhanRank_Time:SetText( "" );  
	g_CtrlNewBanHui_RL.XuanZhanRank_SelfGuildName:SetText( "" ); 
	g_CtrlNewBanHui_RL.XuanZhanRank_SelfKillNum:SetText( "" );  
	g_CtrlNewBanHui_RL.XuanZhanRank_RivalGuildName:SetText( "" ); 
	g_CtrlNewBanHui_RL.XuanZhanRank_RivalKillNum:SetText( "" );
end

--Òþ²Ø×ó²àButton Í¨¹ýÊýÁ¿À´ÏÔÊ¾³öÀ´
function NewBangHui_RankingList_Initbutton() 
	g_NewBangHui_RankingList_Button[1] :Hide();
	g_NewBangHui_RankingList_Button[2] :Hide();
	g_NewBangHui_RankingList_Button[3] :Hide();
	g_NewBangHui_RankingList_Button[4] :Hide();
	g_NewBangHui_RankingList_Button[5] :Hide();
	g_NewBangHui_RankingList_Button[6] :Hide();
	g_NewBangHui_RankingList_Button[7] :Hide();
	g_NewBangHui_RankingList_Button[8] :Hide();  
	g_CtrlNewBanHui_RL.XuanZhanRank_SelfResultctl : Hide()
	g_CtrlNewBanHui_RL.XuanZhanRank_RivalResultctl : Hide()	
end   

--È«²¿Òþ²Ø
function NewBangHui_RankingList_HideAll() 
end

--²é¿´¼º·½Õ½¼¨°ñ
function NewBangHui_RankingList_Self() 
	local curTime = OSAPI:GetTickCount(); 
	if ( curTime - g_ButtonLastTime < g_ButtonCDTime * 1000) then 
  	PushDebugMessage("#{ZYPT_081127_2}"); --²»¿ÉÁ¬Ðøµã»÷£¬ÇëÉÔµÈÆ¬¿ÌºóÔÙµã»÷ 
  	g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(0);
  	g_NewBangHui_RankingList_LaceButton[g_CurSearchType]:SetCheck(1); 
		return
	end
		
	g_CurSearchType = g_CurSearchSelf;  
  g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(1); 
  g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(0);
  
 	-- Èç¹ûÊÇµ±Ç°ÔÚÔ­·þÒ³Ç© ÇëÇóÔ­·þ×Ô¼º°ï»áµÄÊý¾Ý
 	if g_CurServerTYpe == g_NormalServer then
 		 City:AskBattleRankListByIndex( g_GuildIndex ); 
 	end
	
	if g_CurServerTYpe == g_KServer then
 		 City:AskBattleRankListByIndex_K( g_GuildIndex ); 
 	end
 	
	g_ButtonLastTime = curTime;
end
--²é¿´µÐ·½¸öÈËÕ½¼¨°ñ
function NewBangHui_RankingList_Rival()  
	local curTime = OSAPI:GetTickCount();  
	if ( curTime - g_ButtonLastTime < g_ButtonCDTime * 1000) then 
  	PushDebugMessage("#{ZYPT_081127_2}"); --²»¿ÉÁ¬Ðøµã»÷£¬ÇëÉÔµÈÆ¬¿ÌºóÔÙµã»÷
  	g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(0);
  	g_NewBangHui_RankingList_LaceButton[g_CurSearchType]:SetCheck(1); 
		return
	end
	g_CurSearchType = g_CurSearchRival; 
	g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(0);  
	g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(1); 
	
	 	-- Èç¹ûÊÇµ±Ç°ÔÚÔ­·þÒ³Ç© ÇëÇóÔ­·þ×Ô¼º°ï»áµÄÊý¾Ý
 	if g_CurServerTYpe == g_NormalServer then
 		 City:AskBattleRankListRival( g_GuildIndex ); 
 	end
	
	if g_CurServerTYpe == g_KServer then
 		 City:AskBattleRankListRival_K( g_GuildIndex ); 
 	end
 	
	g_ButtonLastTime = curTime; 
end
 
--×ó²àButton Click
function NewBangHui_RankingList_Show( ClickId ) 
  local curTime = OSAPI:GetTickCount(); 
  if ( curTime - g_ButtonLastTime < g_ButtonCDTime * 1000) then 
  	PushDebugMessage("#{ZYPT_081127_2}"); --²»¿ÉÁ¬Ðøµã»÷£¬ÇëÉÔµÈÆ¬¿ÌºóÔÙµã»÷
  	g_NewBangHui_RankingList_Button[ClickId+1]:SetCheck(0);
  	g_NewBangHui_RankingList_Button[g_GuildIndex+1]:SetCheck(1);  
  	
  	if g_CurSearchType == g_CurSearchSelf then
  		g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(1);
  		g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(0);
  	elseif g_CurSearchType == g_CurSearchRival then
  		g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(1);
  		g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(0);
  	end
  	return;
  end		 
	
	--µ±Ç°Ñ¡ÖÐ×ó²à°ïÕ½ÁÐ±íButton
	g_GuildIndex 		= ClickId;
	--µ±Ç°Ñ¡ÖÐµÄ²é¿´ÄÄ·½userÁÐ±í 
	g_CurSearchType	= g_CurSearchSelf;
	
	-- Èç¹ûÊÇµ±Ç°ÔÚÔ­·þÒ³Ç© ÇëÇóÔ­·þ×Ô¼º°ï»áµÄÊý¾Ý
 	if g_CurServerTYpe == g_NormalServer then
 		 City:AskBattleRankListByIndex( g_GuildIndex ); 
 	end
	
	if g_CurServerTYpe == g_KServer then
 		 City:AskBattleRankListByIndex_K( g_GuildIndex ); 
 	end
 	
	g_NewBangHui_RankingList_Button[g_GuildIndex+1]:SetCheck(1) 
	g_ButtonLastTime = curTime;
end
 
--²é¿´Ô­·þÊý¾Ý
function NewBangHui_RankingList_Top_Banghui_Click() 
	local curTime = OSAPI:GetTickCount(); 
	if ( curTime - g_ButtonLastTime < g_ButtonCDTime * 1000) then 
  	PushDebugMessage("#{ZYPT_081127_2}"); --²»¿ÉÁ¬Ðøµã»÷£¬ÇëÉÔµÈÆ¬¿ÌºóÔÙµã»÷ 
  	-- ÏÈ»Ö¸´×ó²àButton
  	g_NewBangHui_RankingList_Button[1]:SetCheck(0); 
  	g_NewBangHui_RankingList_Button[g_GuildIndex+1]:SetCheck(1); 
  	-- ÔÚ»Ö¸´²é¿´·þÎñÆ÷Àà±ðButton
  	g_NewBangHui_RankingList_ServerButton[g_NormalServer+1]:SetCheck(0); 
  	g_NewBangHui_RankingList_ServerButton[g_CurServerTYpe+1]:SetCheck(1); 
  	-- ×îºó»Ø¸´²é¿´UserÀà±ð
  	if g_CurSearchType == g_CurSearchSelf then
  		g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(1);
  		g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(0);
  	elseif g_CurSearchType == g_CurSearchRival then
  		g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(1);
  		g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(0);
  	end
		return;
	end
	--³õÊ¼»¯Ô­·þ¿Ø¼þ
	NewBangHui_RankingList_InitDlg_Normal();	
	--²é¿´UserÀàÐÍ
	g_CurSearchType = g_CurSearchSelf;  
	--²é¿´·þÎñÆ÷ÀàÐÍ
	g_CurServerTYpe = g_NormalServer;  
	--³õÊ¼»¯Ë÷Òý Ä¬ÈÏÏÔÊ¾µÚÒ»¸ö
	g_GuildIndex 		= 0;
  g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(1); 
  g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(0);
  
 	-- Èç¹ûÊÇµ±Ç°ÔÚÔ­·þÒ³Ç© ÇëÇóÔ­·þ×Ô¼º°ï»áµÄÊý¾Ý
  City:AskBattleRankListGeneral( g_GuildIndex , g_NormalServer );
  
	g_ButtonLastTime = curTime;
end 
 
--²é¿´KÊý¾Ý
function NewBangHui_RankingList_Top_KVKLeague_Click() 
	local curTime = OSAPI:GetTickCount(); 
	if ( curTime - g_ButtonLastTime < g_ButtonCDTime * 1000) then 
  	PushDebugMessage("#{ZYPT_081127_2}"); --²»¿ÉÁ¬Ðøµã»÷£¬ÇëÉÔµÈÆ¬¿ÌºóÔÙµã»÷ 
  	-- ÏÈ»Ö¸´×ó²àButton
  	g_NewBangHui_RankingList_Button[1]:SetCheck(0); 
  	g_NewBangHui_RankingList_Button[g_GuildIndex+1]:SetCheck(1); 
  	-- ÔÚ»Ö¸´²é¿´·þÎñÆ÷Àà±ðButton
  	g_NewBangHui_RankingList_ServerButton[g_KServer+1]:SetCheck(0); 
  	g_NewBangHui_RankingList_ServerButton[g_CurServerTYpe+1]:SetCheck(1); 
  	-- ×îºó»Ø¸´²é¿´UserÀà±ð
  	if g_CurSearchType == g_CurSearchSelf then
  		g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(1);
  		g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(0);
  	elseif g_CurSearchType == g_CurSearchRival then
  		g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(1);
  		g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(0);
  	end
		return;
	end
	--³õÊ¼»¯Ô­·þ¿Ø¼þ
	NewBangHui_RankingList_InitDlg_KServer();	
	--²é¿´UserÀàÐÍ
	g_CurSearchType = g_CurSearchSelf;  
	--²é¿´·þÎñÆ÷ÀàÐÍ
	g_CurServerTYpe = g_KServer;  
	--³õÊ¼»¯Ë÷Òý Ä¬ÈÏÏÔÊ¾µÚÒ»¸ö
	g_GuildIndex 		= 0;
  g_NewBangHui_RankingList_LaceButton[g_CurSearchSelf]:SetCheck(1); 
  g_NewBangHui_RankingList_LaceButton[g_CurSearchRival]:SetCheck(0);
  
 	-- Èç¹ûÊÇµ±Ç°ÔÚÔ­·þÒ³Ç© ÇëÇóÔ­·þ×Ô¼º°ï»áµÄÊý¾Ý
  City:AskBattleRankListGeneral( g_GuildIndex , g_KServer );
  
	g_ButtonLastTime = curTime;
end 
--Ìî³äUserÊý¾Ý Ô­·þÊý¾Ý
function NewBangHui_RankingList_UpdateData()  
	
	--ÏÈ°ÑButton Òþ²Ø
	NewBangHui_RankingList_Initbutton();
	--Çå¿ÕUserÁÐ±í
	g_CtrlNewBanHui_RL.XuanZhanRank_List:RemoveAllItem(); 
	--ÖÁ¿Õ¸÷¸ö¿Ø¼þÊýÖµ
	NewBangHui_RankingList_InitDlg_Normal();
	--ÍùÀïÃæÈûÊýÖµ
	NewBangHui_RankingList_UpdateData_ButtonList(); 
	local nRankListNum = City:GetBattleRankListNum(); 
	if nRankListNum == 0 then 
		this:Show();
		return;
	end  
	 
	if g_GuildIndex > nRankListNum then
--		PushDebugMessage("newBangHui_RankingList_UpdateData g_GuildIndex Error"); 
		return;
	end 
	 
	local nSelfKillNum 			= City:EnumBattleRankList(g_GuildIndex,"SelfKillNum");
	local nSelfGuildName		= City:EnumBattleRankList(g_GuildIndex,"SelfGuildName");
	local nRivalGuildName		= City:EnumBattleRankList(g_GuildIndex,"RivalGuildName");
	local nIsKserver 				= City:EnumBattleRankList(g_GuildIndex,"IsKserver");
	local nRivalKillNum 		= City:EnumBattleRankList(g_GuildIndex,"RivalKillNum");
	local nRemianTime 			= City:EnumBattleRankList(g_GuildIndex,"RemianTime");
	local nUserListNum 			= City:EnumBattleRankList(g_GuildIndex,"UserListNum");
   
 	for i = 0, nUserListNum-1 do 
		local szUserName 	= City:EnumBattleRankUserList(g_GuildIndex,i,"UserName");
		local szKillNum 	= City:EnumBattleRankUserList(g_GuildIndex,i,"KillNum"); 
		local szDeadNum 	= City:EnumBattleRankUserList(g_GuildIndex,i,"DeadNum");
		local szEquipPoint= City:EnumBattleRankUserList(g_GuildIndex,i,"EquipPoint");
		local szPostion 	= City:EnumBattleRankUserList(g_GuildIndex,i,"Postion");
		if szPostion < 1 and szPostion > table.getn(g_positionInfo) then
			return
		end 
		--ÔÚ°ï»áIDÖ®Ç°ÐèÒª¼ÓÁ½¸ö¿Õ¸ñ,ÕâÑù×Ó½çÃæ»áºÃ¿´Ò»Ð©
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem("  "..i+1, 0, i);
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(szUserName, 1, i);
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(szKillNum,  2, i); 
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(szDeadNum,  3, i);
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(szEquipPoint, 4, i);
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(g_positionInfo[szPostion],5, i); 
	end 
	this:Show();
end 

--Ìî³äUserÊý¾Ý k·þÊý¾Ý
function NewBangHui_RankingList_UpdateData_K()  
	
	--ÏÈ°ÑButton Òþ²Ø
	NewBangHui_RankingList_Initbutton();
	--Çå¿ÕUserÁÐ±í
	g_CtrlNewBanHui_RL.XuanZhanRank_List:RemoveAllItem();
	--³õÊ¼»¯¸÷¸ö¿Ø¼þÊýÖµ
	NewBangHui_RankingList_InitDlg_KServer();
	--ÍùÀïÃæÈûÊýÖµ
	NewBangHui_RankingList_UpdateData_ButtonList_K(); 
	local nRankListNum = City:GetBattleRankListNum_K(); 
	if nRankListNum == 0 then 
		this:Show();
		return;
	end  
	 
	if g_GuildIndex > nRankListNum then
--		PushDebugMessage("NewBangHui_RankingList_UpdateData_K g_GuildIndex Error"); 
		return;
	end 
	 
	local nSelfKillNum 			= City:EnumBattleRankList_K(g_GuildIndex,"SelfKillNum");
	local nSelfGuildName		= City:EnumBattleRankList_K(g_GuildIndex,"SelfGuildName");
	local nRivalGuildName		= City:EnumBattleRankList_K(g_GuildIndex,"RivalGuildName");
	local nIsKserver 				= City:EnumBattleRankList_K(g_GuildIndex,"IsKserver");
	local nRivalKillNum 		= City:EnumBattleRankList_K(g_GuildIndex,"RivalKillNum");
	local nRemianTime 			= City:EnumBattleRankList_K(g_GuildIndex,"RemianTime");
	local nUserListNum 			= City:EnumBattleRankList_K(g_GuildIndex,"UserListNum");
   
 	for i = 0, nUserListNum-1 do 
		local szUserName 	= City:EnumBattleRankUserList_K(g_GuildIndex,i,"UserName");
		local szKillNum 	= City:EnumBattleRankUserList_K(g_GuildIndex,i,"KillNum"); 
		local szDeadNum 	= City:EnumBattleRankUserList_K(g_GuildIndex,i,"DeadNum");
		local szEquipPoint= City:EnumBattleRankUserList_K(g_GuildIndex,i,"EquipPoint");
		local szPostion 	= City:EnumBattleRankUserList_K(g_GuildIndex,i,"Postion");
		if szPostion < 1 and szPostion > table.getn(g_positionInfo) then
			return
		end 
		--ÔÚ°ï»áIDÖ®Ç°ÐèÒª¼ÓÁ½¸ö¿Õ¸ñ,ÕâÑù×Ó½çÃæ»áºÃ¿´Ò»Ð©
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem("  "..i+1, 0, i);
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(szUserName, 1, i);
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(szKillNum,  2, i); 
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(szDeadNum,  3, i);
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(szEquipPoint, 4, i);
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(g_positionInfo[szPostion],5, i); 
	end 
	this:Show();
end

--Ìî³äµÐ·½Êý¾Ý
function NewBangHui_RankingList_UpdateData_Rival() 
	g_CtrlNewBanHui_RL.XuanZhanRank_List:RemoveAllItem();   
	
	local nRankListNum = City:GetBattleRankRivalListNum();  
	if nRankListNum <= 0 then
		return;
	end		 
 	for i = 0, nRankListNum-1 do 
		local szUserName 	= City:EnumBattleRankRivalUserList(i,"UserName");
		local szKillNum 	= City:EnumBattleRankRivalUserList(i,"KillNum"); 
		local szDeadNum 	= City:EnumBattleRankRivalUserList(i,"DeadNum");
		local szEquipPoint= City:EnumBattleRankRivalUserList(i,"EquipPoint");
		local szPostion 	= City:EnumBattleRankRivalUserList(i,"Postion"); 
		--ÔÚ°ï»áIDÖ®Ç°ÐèÒª¼ÓÁ½¸ö¿Õ¸ñ,ÕâÑù×Ó½çÃæ»áºÃ¿´Ò»Ð© 
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem("  "..i+1, 0, i);
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(szUserName, 1, i);
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(szKillNum,  2, i); 
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(szDeadNum,  3, i);
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(szEquipPoint, 4, i);
		g_CtrlNewBanHui_RL.XuanZhanRank_List:AddNewItem(g_positionInfo[szPostion],5, i); 
	end 
	this:Show();
end

--Ìî³äÅÅÐÐ°ñ×Ü¸ÅÊý¾Ý
function NewBangHui_RankingList_UpdateData_ButtonList() 
	 
	local nRankListNum = City:GetBattleRankListNum();
	
	-- ÁÐ±íÒÑ¾­Ã»ÓÐÊý¾ÝÁË
	if nRankListNum == 0 then
		return;
	end
	-- ÕâÀïÐèÒªÏëÒ»Ïë
	if g_GuildIndex > nRankListNum then
		g_GuildIndex = 0;
		City:AskBattleRankListGeneral( g_GuildIndex ,g_NormalServer );
		return;
	end 
	
	if nRankListNum > g_ButtonNum then 
		return;
	end 
	
	local	nSelfKillNum 			= City:EnumBattleRankList(g_GuildIndex,"SelfKillNum");
	local	nSelfGuildName		= City:EnumBattleRankList(g_GuildIndex,"SelfGuildName");
	local	nRivalGuildName		= City:EnumBattleRankList(g_GuildIndex,"RivalGuildName");
	local	nIsKserver 				= City:EnumBattleRankList(g_GuildIndex,"IsKserver");
	local	nRivalKillNum 		= City:EnumBattleRankList(g_GuildIndex,"RivalKillNum");
	local	nRemianTime 			= City:EnumBattleRankList(g_GuildIndex,"RemianTime");
	local	nUserListNum 			= City:EnumBattleRankList(g_GuildIndex,"UserListNum");	 
	local nIsInKserver 			= KVKInterface:IsInKVKServer();          
	if nSelfKillNum < 0 then
		nSelfKillNum = 0;
	end      
	if nRivalKillNum < 0 then
		nRivalKillNum = 0;
	end   
	if City:IsBattleOver(g_GuildIndex) == 1 then
		g_CtrlNewBanHui_RL.XuanZhanRank_SelfResultctl : Show()
		g_CtrlNewBanHui_RL.XuanZhanRank_RivalResultctl : Show()
		--g_CtrlNewBanHui_RL.XuanZhanRank_Time:Hide()
		--g_CtrlNewBanHui_RL.XuanZhanRank_Time:SetText("#cfff263°ïÕ½ÒÑ½áÊø");   
		g_CtrlNewBanHui_RL.XuanZhanRank_Time:SetText("#cfff263Chiªn bang ðã kªt thúc");   
		
		-- ÉèÖÃÊ¤¸ºÍ¼±ê
		if  nSelfKillNum > nRivalKillNum then 
				g_CtrlNewBanHui_RL.XuanZhanRank_SelfResultctl : SetProperty("Image","set:CommonFrame18 image:EightKing_Sheng")
				g_CtrlNewBanHui_RL.XuanZhanRank_RivalResultctl : SetProperty("Image","set:CommonFrame18 image:EightKing_Fu") 
		end  
		if  nSelfKillNum == nRivalKillNum then 
				g_CtrlNewBanHui_RL.XuanZhanRank_RivalResultctl : SetProperty("Image","set:KVKLeague_UI19 image:KVKLeague_UI14_Ping")
				g_CtrlNewBanHui_RL.XuanZhanRank_SelfResultctl : SetProperty("Image","set:KVKLeague_UI19 image:KVKLeague_UI14_Ping") 
		end   
		if  nSelfKillNum < nRivalKillNum then 
				g_CtrlNewBanHui_RL.XuanZhanRank_RivalResultctl : SetProperty("Image","set:CommonFrame18 image:EightKing_Sheng")
				g_CtrlNewBanHui_RL.XuanZhanRank_SelfResultctl : SetProperty("Image","set:CommonFrame18 image:EightKing_Fu")  
		end  
	else
		g_CtrlNewBanHui_RL.XuanZhanRank_SelfResultctl : Hide()
		g_CtrlNewBanHui_RL.XuanZhanRank_RivalResultctl : Hide()	
		g_CtrlNewBanHui_RL.XuanZhanRank_Time:Show()	
		g_CtrlNewBanHui_RL.XuanZhanRank_Time:SetText( ScriptGlobal_Format("#{BHXZ_150831_07}", tostring(nRemianTime)) );
	end 
 
	                                             
	for i = 0, nRankListNum-1 do    
		local RivalGuildNameOnly = City:EnumBattleRankList(i,"RivalGuildNameOnly")
		local xzType             = City:EnumBattleRankList(i,"XuanZhanType")
		nIsKserver 							  = City:EnumBattleRankList(i,"IsKserver");
		g_NewBangHui_RankingList_Button[i+1]:SetText( "  "..RivalGuildNameOnly..g_xzTypeInfo[xzType] );
		g_NewBangHui_RankingList_Button[i+1]:Show();
		if i == g_GuildIndex then
			g_NewBangHui_RankingList_Button[i+1]:SetCheck(1);
		else
			g_NewBangHui_RankingList_Button[i+1]:SetCheck(0);
		end
		if nIsKserver == 1 and (nIsInKserver == 0 and IsInTServer() ~= 1) then
			g_NewBangHui_RankingList_Button[i+1]:Disable();
		else
			g_NewBangHui_RankingList_Button[i+1]:Enable();
		end 
	end  
	 
	  
	g_CtrlNewBanHui_RL.XuanZhanRank_SelfGuildName:SetText( nSelfGuildName ); 
	g_CtrlNewBanHui_RL.XuanZhanRank_SelfKillNum:SetText( nSelfKillNum );  
	g_CtrlNewBanHui_RL.XuanZhanRank_RivalGuildName:SetText( nRivalGuildName ); 
	g_CtrlNewBanHui_RL.XuanZhanRank_RivalKillNum:SetText( nRivalKillNum );  
	 
end

--Ìî³äÅÅÐÐ°ñ×Ü¸ÅÊý¾Ý
function NewBangHui_RankingList_UpdateData_ButtonList_K() 
	 
	local nRankListNum = City:GetBattleRankListNum_K();
	
	-- ÁÐ±íÒÑ¾­Ã»ÓÐÊý¾ÝÁË  Ö±½Ó¹Ø±Õ´°¿Ú
	if nRankListNum == 0 then
		return;
	end
	-- ÕâÀïÐèÒªÏëÒ»Ïë
	if g_GuildIndex > nRankListNum then
		g_GuildIndex = 0;
		City:AskBattleRankListGeneral( g_GuildIndex ,g_KServer );
		return;
	end 
	
	if nRankListNum > g_ButtonNum then 
		return;
	end 
	
	local	nSelfKillNum 			= City:EnumBattleRankList_K(g_GuildIndex,"SelfKillNum");
	local	nSelfGuildName		= City:EnumBattleRankList_K(g_GuildIndex,"SelfGuildName");
	local	nRivalGuildName		= City:EnumBattleRankList_K(g_GuildIndex,"RivalGuildName");
	local	nIsKserver 				= City:EnumBattleRankList_K(g_GuildIndex,"IsKserver");
	local	nRivalKillNum 		= City:EnumBattleRankList_K(g_GuildIndex,"RivalKillNum");
	local	nRemianTime 			= City:EnumBattleRankList_K(g_GuildIndex,"RemianTime");
	local	nUserListNum 			= City:EnumBattleRankList_K(g_GuildIndex,"UserListNum");	 
	local nIsInKserver 			= KVKInterface:IsInKVKServer();          
	if nSelfKillNum < 0 then
		nSelfKillNum = 0;
	end      
	if nRivalKillNum < 0 then
		nRivalKillNum = 0;
	end   
	
	if City:IsBattleOver_K(g_GuildIndex) == 1 then
		g_CtrlNewBanHui_RL.XuanZhanRank_SelfResultctl : Show()
		g_CtrlNewBanHui_RL.XuanZhanRank_RivalResultctl : Show()
		--PushDebugMessage( "g_CtrlNewBanHui_RL.XuanZhanRank_Time:Hide() " )
	  --g_CtrlNewBanHui_RL.XuanZhanRank_Time:SetText("#cfff263°ïÕ½ÒÑ½áÊø");   
	  --g_CtrlNewBanHui_RL.XuanZhanRank_Time:Hide()  
	  g_CtrlNewBanHui_RL.XuanZhanRank_Time:SetText(  "#{BHXZ_150831_08}" );  

		-- ÉèÖÃÊ¤¸ºÍ¼±ê
		if  nSelfKillNum > nRivalKillNum then 
				g_CtrlNewBanHui_RL.XuanZhanRank_SelfResultctl : SetProperty("Image","set:CommonFrame18 image:EightKing_Sheng")
				g_CtrlNewBanHui_RL.XuanZhanRank_RivalResultctl : SetProperty("Image","set:CommonFrame18 image:EightKing_Fu") 
		end  
		if  nSelfKillNum == nRivalKillNum then 
				g_CtrlNewBanHui_RL.XuanZhanRank_RivalResultctl : SetProperty("Image","set:KVKLeague_UI19 image:KVKLeague_UI14_Ping")
				g_CtrlNewBanHui_RL.XuanZhanRank_SelfResultctl : SetProperty("Image","set:KVKLeague_UI19 image:KVKLeague_UI14_Ping") 
		end   
		if  nSelfKillNum < nRivalKillNum then 
				g_CtrlNewBanHui_RL.XuanZhanRank_RivalResultctl : SetProperty("Image","set:CommonFrame18 image:EightKing_Sheng")
				g_CtrlNewBanHui_RL.XuanZhanRank_SelfResultctl : SetProperty("Image","set:CommonFrame18 image:EightKing_Fu")  
		end  
	else
		g_CtrlNewBanHui_RL.XuanZhanRank_SelfResultctl : Hide()
		g_CtrlNewBanHui_RL.XuanZhanRank_RivalResultctl : Hide()
		g_CtrlNewBanHui_RL.XuanZhanRank_Time:Show()
		g_CtrlNewBanHui_RL.XuanZhanRank_Time:SetText( ScriptGlobal_Format("#{BHXZ_150831_07}", tostring(nRemianTime)) );  
	end   
	                                             
	for i = 0, nRankListNum-1 do    
		local RivalGuildNameOnly = City:EnumBattleRankList_K(i,"RivalGuildNameOnly")
		local xzType             = City:EnumBattleRankList_K(i,"XuanZhanType")
		nIsKserver 							  = City:EnumBattleRankList_K(i,"IsKserver");
		g_NewBangHui_RankingList_Button[i+1]:SetText( "  "..RivalGuildNameOnly..g_xzTypeInfo[xzType] );
		g_NewBangHui_RankingList_Button[i+1]:Show();
		if i == g_GuildIndex then
			g_NewBangHui_RankingList_Button[i+1]:SetCheck(1);
		else
			g_NewBangHui_RankingList_Button[i+1]:SetCheck(0);
		end
		if nIsKserver == 1 and (nIsInKserver == 0 and IsInTServer() ~= 1)then
			g_NewBangHui_RankingList_Button[i+1]:Disable();
		else
			g_NewBangHui_RankingList_Button[i+1]:Enable();
		end 
	end  
	
	

	
	g_CtrlNewBanHui_RL.XuanZhanRank_SelfGuildName:SetText( nSelfGuildName ); 
	g_CtrlNewBanHui_RL.XuanZhanRank_SelfKillNum:SetText( nSelfKillNum );  
	g_CtrlNewBanHui_RL.XuanZhanRank_RivalGuildName:SetText( nRivalGuildName ); 
	g_CtrlNewBanHui_RL.XuanZhanRank_RivalKillNum:SetText( nRivalKillNum );  
	 
end


local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;


local BieYePersonnelManage_ctrlTexts = {}

local BieYePersonnelManage_ctrlPlayerFlash = {}


local BieYePersonnelManage_ItemIndex_Select = {} 	-- Ñ¡ÖÐµÄÎïÆ·ÏÂ±ê
local BieYePersonnelManage_ItemCount_Select = 0 	-- µ±Ç°Ñ¡ÖÐµÄÎïÆ·Êý

local BieYePersonnelManage_ItemCount_Show = 0 		-- µ±Ç°ÏÔÊ¾µÄÎïÆ·Êý
local BieYePersonnelManage_ItemIndex_Show = {}		-- ÏÔÊ¾µÄÎïÆ·ÏÂ±ê

local g_RefreshListTypeNext = 2

local CurPage = 1

local CurMaxPage = 1

local g_clientNpcId = -1

local g_MenPaiCount = 15;--menpai15 mptodo

--ÃÅÅÉÃû³Æ
local BieYePersonnelManage_sMenPaiNameArry={"Thiªu Lâm","Minh Giáo","Cái Bang","Võ Ðang","Nga Mi","Tinh Túc","Thiên Long","Thiên S½n","Tiêu Dao","Tñ do","Mµ Dung","Ðß¶ng Môn","QuÖ C¯c", "#{XQ_MP_15}", "#{XMPHM_210604_01}","#{GMGameInterface_Script_DataPool_Info_ERenGu}"} --ÌÒ»¨µº menpai15 mptodo

function BieYePersonnelManage_PreLoad()

	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	--Ë¢ÐÂ³ÉÔ±ÐÅÏ¢
	this:RegisterEvent("BIEYE_UPDATE_SCENEPLAYERINFOLIST")
	this:RegisterEvent("UI_COMMAND")			-- ½çÃæ


end

function BieYePersonnelManage_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_Frame_UnifiedXPosition	= BieYePersonnelManage_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition	= BieYePersonnelManage_Frame:GetProperty("UnifiedYPosition");

	BieYePersonnelManage_ctrlTexts =
	{
		[1]  = {BieYePersonnelManage_List1_Text_1,  BieYePersonnelManage_List1_Text_2,  BieYePersonnelManage_List1_Text_3, BieYePersonnelManage_List1_Text_4, },
		[2]  = {BieYePersonnelManage_List2_Text_1,  BieYePersonnelManage_List2_Text_2,  BieYePersonnelManage_List2_Text_3, BieYePersonnelManage_List2_Text_4, },
		[3]  = {BieYePersonnelManage_List3_Text_1,  BieYePersonnelManage_List3_Text_2,  BieYePersonnelManage_List3_Text_3, BieYePersonnelManage_List3_Text_4, },
		[4]  = {BieYePersonnelManage_List4_Text_1,  BieYePersonnelManage_List4_Text_2,  BieYePersonnelManage_List4_Text_3, BieYePersonnelManage_List4_Text_4, },
		[5]  = {BieYePersonnelManage_List5_Text_1,  BieYePersonnelManage_List5_Text_2,  BieYePersonnelManage_List5_Text_3, BieYePersonnelManage_List5_Text_4, },
		[6]  = {BieYePersonnelManage_List6_Text_1,  BieYePersonnelManage_List6_Text_2,  BieYePersonnelManage_List6_Text_3, BieYePersonnelManage_List6_Text_4, },
		[7]  = {BieYePersonnelManage_List7_Text_1,  BieYePersonnelManage_List7_Text_2,  BieYePersonnelManage_List7_Text_3, BieYePersonnelManage_List7_Text_4, },
		[8]  = {BieYePersonnelManage_List8_Text_1,  BieYePersonnelManage_List8_Text_2,  BieYePersonnelManage_List8_Text_3, BieYePersonnelManage_List8_Text_4, },
		[9]  = {BieYePersonnelManage_List9_Text_1,  BieYePersonnelManage_List9_Text_2,  BieYePersonnelManage_List9_Text_3, BieYePersonnelManage_List9_Text_4, },
		[10] = {BieYePersonnelManage_List10_Text_1,  BieYePersonnelManage_List10_Text_2,  BieYePersonnelManage_List10_Text_3, BieYePersonnelManage_List10_Text_4, },

	}

	BieYePersonnelManage_ctrlPlayerFlash =
	{
		BieYePersonnelManage_List1_Flash, BieYePersonnelManage_List2_Flash, BieYePersonnelManage_List3_Flash, BieYePersonnelManage_List4_Flash, BieYePersonnelManage_List5_Flash,
		BieYePersonnelManage_List6_Flash, BieYePersonnelManage_List7_Flash, BieYePersonnelManage_List8_Flash, BieYePersonnelManage_List9_Flash, BieYePersonnelManage_List10_Flash,
	}

	BieYePersonnelManage_ClearPlayerList()

	BieYePersonnelManage_ItemCount_Select = 0
	for i = 1,10 do
		BieYePersonnelManage_ItemIndex_Select[i] = 0
	end


end

function BieYePersonnelManage_OnEvent(event)

	if( event == "ADJEST_UI_POS" ) then
		BieYePersonnelManage_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED") then
		BieYePersonnelManage_ResetPos()
	elseif( event == "HIDE_ON_SCENE_TRANSED" ) then
	--ÇÐ»»³¡¾°¹Ø±Õ½çÃæ£¬Çå³þ¼ÆÊ±Æ÷,Çé¿ö¿Í»§¶ËµÄ³ÇÕ½ÐÅÏ¢

		BieYePersonnelManage_StopCareObject()
		this:Hide()
	elseif (event == "BIEYE_UPDATE_SCENEPLAYERINFOLIST" ) then

		BieYePersonnelManage_RefreshMenberList(tonumber(arg0) , tonumber(arg1))
	--	end
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 891946 ) then  --´ò¿ª½çÃæ
	--	PushDebugMessage("OPen")
		g_clientNpcId = DataPool:GetNPCIDByServerID(Get_XParam_INT(0))
		BieYePersonnelManage_BeginCareObject()
		BieYePersonnelManage_BtnListCtrl_BtnUpPage:Disable()
		BieYePersonnelManage_BtnListCtrl_BtnDownPage:Disable()
		--BieYePersonnelManage_Clear()
		this:Show()

	--	BieYePersonnelManage_Refresh_PlayerList()

	end
end

--================================================
-- Ïë·þÎñÆ÷ÇëÇóÊý¾Ý Ë¢ÐÂ³ÉÔ±ÁÐ±í
--================================================
function BieYePersonnelManage_AskRefresh()
	if (this:IsVisible()) then

	end
end



--================================================
-- Ë¢ÐÂ³ÉÔ±ÁÐ±íÊý¾Ý
--================================================
function BieYePersonnelManage_RefreshMenberList(nPage,MaxPage)
--PushDebugMessage(nPage.."/"..MaxPage)

		BieYePersonnelManage_Clear()
		CurPage = nPage
		CurMaxPage = MaxPage
		local count = 1
		local Num = DataPool:GetBieYeScenePlayerCount();
		if Num > 0 then
			for nIdx=0, Num-1 do
				local playerName,
				nLevel,
				nMenpaiId,
				GuildName= DataPool:GetBieYeScenePlayerInfo(nIdx)		--¹¥»÷·½³ÉÔ±ÐÅÏ¢


				if playerName == nil or playerName == "" then
					break
				end

				local sMenPaiName =""
				if nMenpaiId >= 0 and nMenpaiId <= g_MenPaiCount then
					sMenPaiName = BieYePersonnelManage_sMenPaiNameArry[nMenpaiId + 1]
				end

				if GuildName == nil then
					GuildName = ""
				end

				BieYePersonnelManage_InsertPlayerList(count, playerName, nLevel, sMenPaiName, GuildName)

				BieYePersonnelManage_ItemIndex_Show[count] = 1
				BieYePersonnelManage_ItemCount_Show = BieYePersonnelManage_ItemCount_Show + 1

				count = count+1

			end
		end

		BieYePersonnelManage_BtnListCtrl_TextSplitPage:SetText(nPage.."/"..MaxPage)
		if nPage == 1 then
			BieYePersonnelManage_BtnListCtrl_BtnUpPage:Disable()
		else
			BieYePersonnelManage_BtnListCtrl_BtnUpPage:Enable()
		end
		if nPage == MaxPage then
			BieYePersonnelManage_BtnListCtrl_BtnDownPage:Disable()
		else
			BieYePersonnelManage_BtnListCtrl_BtnDownPage:Enable()
		end


end




--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function BieYePersonnelManage_ResetPos()
	BieYePersonnelManage_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	BieYePersonnelManage_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end

--================================================
-- ¹Ø±Õµ±Ç°½çÃæ-ÐèÒªÇå³þ¼ÆÊ±Æ÷
--================================================
function BieYePersonnelManage_Closed()
--	PushDebugMessage("close")
--	KillTimer("KVKLeague_ChengZhan_AskRefresh()")
--	g_IsTimeropen = 0
	BieYePersonnelManage_StopCareObject()
	this:Hide()
end

-- ²åÈëÍæ¼ÒÐÅÏ¢
function BieYePersonnelManage_InsertPlayerList(line, PlayerName, Level, Menpai, GuildName)
	local i = line
	BieYePersonnelManage_ctrlTexts[i][1]:SetText(PlayerName)
	BieYePersonnelManage_ctrlTexts[i][2]:SetText(Level)
	BieYePersonnelManage_ctrlTexts[i][3]:SetText(Menpai)
	BieYePersonnelManage_ctrlTexts[i][4]:SetText(GuildName)
--	YbMarket_ctrlEquipActions[i]:Show()
end

--Çå³ýÍæ¼ÒÐÅÏ¢
function BieYePersonnelManage_ClearPlayerList()
	local i
	for i = 1, 10 do
		--for j = 1, 4 do
		--	BieYePersonnelManage_ctrlTexts[i][j]:SetText("")
		BieYePersonnelManage_ctrlTexts[i][1]:SetText("")
		BieYePersonnelManage_ctrlTexts[i][2]:SetText("")
		BieYePersonnelManage_ctrlTexts[i][3]:SetText("")
		BieYePersonnelManage_ctrlTexts[i][4]:SetText("")
		--end
	end

	BieYePersonnelManage_ItemCount_Show = 0
	for i = 1,10 do
		BieYePersonnelManage_ItemIndex_Show[i] = 0
	end

	for i = 1, 10 do
		BieYePersonnelManage_ctrlPlayerFlash[i]:Hide()
	end
	--PushDebugMessage("clear")
end

--Ñ¡ÖÐ
function BieYePersonnelManage_PlayerSelect(index)
	if index < 1 or index > 10 then
		return
	end
	if index>BieYePersonnelManage_ItemCount_Show then
		return
	end

	--ÅÐ¶Ïµ±Ç°Ñ¡ÖÐ×´Ì¬
	local bCheck = BieYePersonnelManage_ItemIndex_Select[index]
	if bCheck == 1 then--ÒÑ¾­Ñ¡ÖÐµÄÈ¡ÏûÑ¡ÖÐ
		BieYePersonnelManage_ctrlPlayerFlash[index]:Hide()
		--YbMarket_ctrlItemChecks[index] : SetCheck(0)--È¡ÏûÑ¡ÖÐ
		BieYePersonnelManage_ItemIndex_Select[index] = 0
		BieYePersonnelManage_ItemCount_Select = BieYePersonnelManage_ItemCount_Select - 1--ÊýÁ¿×Ô¼õ
		if BieYePersonnelManage_ItemCount_Select ~= BieYePersonnelManage_ItemCount_Show then--²»Âú×ã¹´Ñ¡ÉÏÏÞ
		--	BieYePersonnelManage_BtnListCtrl_BtnQX:SetCheck(0)--È¡ÏûÈ«Ñ¡
			BieYePersonnelManage_BtnListCtrl_BtnQX:SetText("#{JYGZ_160707_235}")
			BieYePersonnelManage_BtnListCtrl_BtnQX:SetToolTip("#{JYGZ_160809_426}")
		end
	else	--Î´Ñ¡ÖÐµÄ½øÈë¹´Ñ¡Âß¼­
		if BieYePersonnelManage_ItemCount_Select >= 10 then--³¬¹ý¹´Ñ¡ÉÏÏÞ
			PushDebugMessage("#{SHPLGM_150428_01}")--¹´Ñ¡ÒÑ´ïÉÏÏÞ£¬Ã¿´Î×î¶à¿É¹´Ñ¡10ÏîÎïÆ·¡£
			return
		else--¿ÉÒÔÑ¡ÖÐ
			BieYePersonnelManage_ctrlPlayerFlash[index]:Show()
			--YbMarket_ctrlItemChecks[index] : SetCheck(1)--Ñ¡ÖÐ
			BieYePersonnelManage_ItemIndex_Select[index] = 1
			BieYePersonnelManage_ItemCount_Select = BieYePersonnelManage_ItemCount_Select + 1--ÊýÁ¿×ÔÔö
			if BieYePersonnelManage_ItemCount_Select == BieYePersonnelManage_ItemCount_Show then--´ïµ½¹´Ñ¡ÉÏÏÞ
			--	BieYePersonnelManage_BtnListCtrl_BtnQX:SetCheck(1)--Ñ¡ÖÐÈ«Ñ¡
				BieYePersonnelManage_BtnListCtrl_BtnQX:SetText("#{JYGZ_160809_427}")
				BieYePersonnelManage_BtnListCtrl_BtnQX:SetToolTip("#{JYGZ_160809_428}")
			end
		end
	end
end

--È«Ñ¡
function BieYePersonnelManage_PlayerSelectAll()

--	local bCheck = BieYePersonnelManage_BtnListCtrl_BtnQX : GetCheck()
--	PushDebugMessage("bCheck="..bCheck)
--	if bCheck == 1 then--ÒÑ¾­Ñ¡ÖÐµÄÈ¡ÏûÑ¡ÖÐ
	if BieYePersonnelManage_ItemCount_Select == BieYePersonnelManage_ItemCount_Show then
		--YbMarket_DX : SetCheck(0)--È¡ÏûÑ¡ÖÐ
		BieYePersonnelManage_ItemCount_Select = 0--ÊýÁ¿Çå¿Õ
		for i=1,10 do--È«²¿È¡ÏûÑ¡ÖÐ
			if BieYePersonnelManage_ItemIndex_Show[i] == 1 and BieYePersonnelManage_ItemIndex_Select[i] == 1 then
				BieYePersonnelManage_ctrlPlayerFlash[i] : Hide()
			--	YbMarket_ctrlItemChecks[i] : SetCheck(0)--Ñ¡ÖÐ
				BieYePersonnelManage_ItemIndex_Select[i] = 0
			end
		end
		BieYePersonnelManage_BtnListCtrl_BtnQX:SetText("#{JYGZ_160707_235}")
		BieYePersonnelManage_BtnListCtrl_BtnQX:SetToolTip("#{JYGZ_160809_426}")
	else	--Î´Ñ¡ÖÐµÄ½øÈë¹´Ñ¡Âß¼­
		if BieYePersonnelManage_ItemCount_Show > 10 then--³¬¹ý¹´Ñ¡ÉÏÏÞ
			PushDebugMessage("#{SHPLGM_150428_01}")--¹´Ñ¡ÒÑ´ïÉÏÏÞ£¬Ã¿´Î×î¶à¿É¹´Ñ¡10ÏîÎïÆ·¡£
			return
		else--¿ÉÒÔÑ¡ÖÐ
			--YbMarket_DX : SetCheck(1)--Ñ¡ÖÐÈ«Ñ¡
			BieYePersonnelManage_ItemCount_Select = BieYePersonnelManage_ItemCount_Show--ÊýÁ¿ÉèÖÃ
			for i=1,10 do--È«²¿Ñ¡ÖÐ
				if BieYePersonnelManage_ItemIndex_Show[i] == 1 and BieYePersonnelManage_ItemIndex_Select[i] ~= 1 then
					BieYePersonnelManage_ctrlPlayerFlash[i] : Show()
				--	YbMarket_ctrlItemChecks[i] : SetCheck(1)--Ñ¡ÖÐ
					BieYePersonnelManage_ItemIndex_Select[i] = 1
				end
			end
		end
		BieYePersonnelManage_BtnListCtrl_BtnQX:SetText("#{JYGZ_160809_427}")
		BieYePersonnelManage_BtnListCtrl_BtnQX:SetToolTip("#{JYGZ_160809_428}")
	end

end

--Çå³ýÊý¾Ý
function BieYePersonnelManage_Clear()
	BieYePersonnelManage_ClearPlayerList()

	--BieYePersonnelManage_BtnListCtrl_BtnQX:SetCheck(0)
	BieYePersonnelManage_BtnListCtrl_BtnQX:SetText("#{JYGZ_160707_235}")
	BieYePersonnelManage_BtnListCtrl_BtnQX:SetToolTip("#{JYGZ_160809_426}")

	BieYePersonnelManage_ItemCount_Select = 0
	for i = 1,10 do
		BieYePersonnelManage_ItemIndex_Select[i] = 0
	end
end

--Ë¢ÐÂ
function BieYePersonnelManage_Refresh_PlayerList()
--	PushDebugMessage("re")
	local isCanDo = DataPool:IsBieyePlayerListCanRefresh()
	if isCanDo == 0 then
		PushDebugMessage("#{YBSC_100111_40}")
		return
	end

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnRefreshPlayerListByPage")
		Set_XSCRIPT_ScriptID(891946)
		Set_XSCRIPT_Parameter(0,CurPage)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

end

-- ÉÏÒ»Ò³
function BieYePersonnelManage_btnUpPageClicked()
	local isCanDo = DataPool:IsBieyePlayerListCanRefresh()
	if isCanDo == 0 then
		PushDebugMessage("#{YBSC_100111_40}")
		return
	end
	local AskPage = CurPage -1
	if AskPage < 1 then
		AskPage = 1
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnRefreshPlayerListByPage")
		Set_XSCRIPT_ScriptID(891946)
		Set_XSCRIPT_Parameter(0,AskPage)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

-- ÏÂÒ»Ò³
function BieYePersonnelManage_btnDownPageClicked()
	local isCanDo = DataPool:IsBieyePlayerListCanRefresh()
	if isCanDo == 0 then
		PushDebugMessage("#{YBSC_100111_40}")
		return
	end
	local AskPage = CurPage +1
	if AskPage > CurMaxPage then
		AskPage = CurMaxPage
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnRefreshPlayerListByPage")
		Set_XSCRIPT_ScriptID(891946)
		Set_XSCRIPT_Parameter(0,AskPage)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

--ÌßÈË
function BieYePersonnelManage_TickPlayerClicked()
	for i=1,10 do
		DataPool:SetBieYePlayerSelect(i-1, BieYePersonnelManage_ItemIndex_Select[i])
	end
	DataPool:TickBieYeScenePlayer()
end


--¿ªÊ¼¹ØÐÄNPC£¬
--ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨Õâ¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
--Èç¹ûÓÐµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓÐµÄ¡°¹ØÐÄ¡±
--=========================================================
function BieYePersonnelManage_BeginCareObject()
	this:CareObject(g_clientNpcId, 1, "BieYePersonnelManage")
end

--=========================================================
--Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function BieYePersonnelManage_StopCareObject()
	this:CareObject(g_clientNpcId, 0, "BieYePersonnelManage")
end

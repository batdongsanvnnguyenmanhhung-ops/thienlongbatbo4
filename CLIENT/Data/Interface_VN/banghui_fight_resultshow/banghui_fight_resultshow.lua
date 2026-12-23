-- ±ÈÈü½á¹ûUIÏÔÊ¾
--
local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;
local g_MenPaiNameList =
{
	[0]  ={Name="#{XQ_MP_1}"},
	[1]  ={Name="#{XQ_MP_2}"},
	[2]  ={Name="#{XQ_MP_3}"},
	[3]  ={Name="#{XQ_MP_4}"},
	[4]  ={Name="#{XQ_MP_5}"},
	[5]  ={Name="#{XQ_MP_6}"},
	[6]  ={Name="#{XQ_MP_7}"},
	[7]  ={Name="#{XQ_MP_8}"},
	[8]  ={Name="#{XQ_MP_9}"},
	[10] ={Name="#{XQ_MP_10}"},
	[11] ={Name="#{XQ_MP_13}"},
	[12] ={Name="#{XMPGG_160524_02}"},	--¹í¹È
	[13] ={Name="#{XQ_MP_15}"},	--ÌÒ»¨µº
	[14] ={Name="#{XMPHM_210604_01}"},--menpai14
	[15] ={Name="#{BHSD_20240709_1}"},--menpai15
}

local g_Team_KillTimes_Ctrl_List = {};
local g_Team_Icon_Ctrl_List = {};
local g_Team_MenPai_Ctrl_List = {};
local g_Team_Name_Ctrl_List = {};
local g_Team_ShangHai_Ctrl_List ={};

--¾­µä°æÍ¼Æ¬ËØ²Ä
local g_Image_Winner = "set:Ach image:CorpsMatch_ShengLi"
local g_Image_Loser  = "set:Ach image:CorpsMatch_ShiLi"
local g_Image_Draw	 = "set:Ach image:CorpsMatch_DaPing"

function BangHui_Fight_ResultShow_PreLoad()

	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("BHSDZD_SHOW_PK_RESULT")
	this:RegisterEvent("RELIVE_HIDE")
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function BangHui_Fight_ResultShow_CtrlList_InitData()

	for i=1, 12 do
		g_Team_Icon_Ctrl_List[i]:Hide()
		g_Team_Name_Ctrl_List[i]:SetText("")
		g_Team_MenPai_Ctrl_List[i]:SetText("")
		g_Team_KillTimes_Ctrl_List[i]:SetText("")
		g_Team_ShangHai_Ctrl_List[i]:SetText("")
	end

	BangHui_Fight_ResultShow_Team1Name:SetText("")
	BangHui_Fight_ResultShow_ResultShowX1:Hide()
	BangHui_Fight_ResultShow_ScoreX1:SetText("")

	BangHui_Fight_ResultShow_Team2Name:SetText("")
	BangHui_Fight_ResultShow_ResultShowX2:Hide()
	BangHui_Fight_ResultShow_ScoreX2:SetText("")


	BangHui_Fight_ResultShow_Team1FirstKill:Hide()
	BangHui_Fight_ResultShow_Team2FirstKill:Hide()

end


function BangHui_Fight_ResultShow_OnLoad()

	if SystemSetup:IsClassic() == 0 then	--Èô¿Í»§¶ËÊÇÎ¨ÃÀ°æ£¬ÔòÖØĞÂÉèÖÃÍ¼Æ¬ËØ²ÄÎªÎ¨ÃÀ°æ
		g_Image_Winner	= "set:WM_Zhengba image:Win"
		g_Image_Loser	= "set:WM_Zhengba image:Lose"
		g_Image_Draw	= "set:WM_Zhengba image:Draw"
	end

	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_Frame_UnifiedXPosition	= BangHui_Fight_ResultShow_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition	= BangHui_Fight_ResultShow_Frame:GetProperty("UnifiedYPosition");

	--Ë÷Òı1µ½6¹éµÚÒ»Õ½¶Ó£»ÆäËû7-12ÊôÓÚµÚ¶şÕ½¶Ó
	g_Team_Icon_Ctrl_List[1] = BangHui_Fight_ResultShow_Team1_1_Icon;
	g_Team_Icon_Ctrl_List[2] = BangHui_Fight_ResultShow_Team1_2_Icon;
	g_Team_Icon_Ctrl_List[3] = BangHui_Fight_ResultShow_Team1_3_Icon;
	g_Team_Icon_Ctrl_List[4] = BangHui_Fight_ResultShow_Team1_4_Icon;
	g_Team_Icon_Ctrl_List[5] = BangHui_Fight_ResultShow_Team1_5_Icon;
	g_Team_Icon_Ctrl_List[6] = BangHui_Fight_ResultShow_Team1_6_Icon;
	
	g_Team_Icon_Ctrl_List[7] = BangHui_Fight_ResultShow_Team2_1_Icon;
	g_Team_Icon_Ctrl_List[8] = BangHui_Fight_ResultShow_Team2_2_Icon;
	g_Team_Icon_Ctrl_List[9] = BangHui_Fight_ResultShow_Team2_3_Icon;
	g_Team_Icon_Ctrl_List[10]= BangHui_Fight_ResultShow_Team2_4_Icon;
	g_Team_Icon_Ctrl_List[11]= BangHui_Fight_ResultShow_Team2_5_Icon;
	g_Team_Icon_Ctrl_List[12]= BangHui_Fight_ResultShow_Team2_6_Icon;

	g_Team_MenPai_Ctrl_List[1] = BangHui_Fight_ResultShow_Team1_1_Career;
	g_Team_MenPai_Ctrl_List[2] = BangHui_Fight_ResultShow_Team1_2_Career;
	g_Team_MenPai_Ctrl_List[3] = BangHui_Fight_ResultShow_Team1_3_Career;
	g_Team_MenPai_Ctrl_List[4] = BangHui_Fight_ResultShow_Team1_4_Career;
	g_Team_MenPai_Ctrl_List[5] = BangHui_Fight_ResultShow_Team1_5_Career;
	g_Team_MenPai_Ctrl_List[6] = BangHui_Fight_ResultShow_Team1_6_Career;
	
	g_Team_MenPai_Ctrl_List[7] = BangHui_Fight_ResultShow_Team2_1_Career;
	g_Team_MenPai_Ctrl_List[8] = BangHui_Fight_ResultShow_Team2_2_Career;
	g_Team_MenPai_Ctrl_List[9] = BangHui_Fight_ResultShow_Team2_3_Career;
	g_Team_MenPai_Ctrl_List[10]= BangHui_Fight_ResultShow_Team2_4_Career;
	g_Team_MenPai_Ctrl_List[11]= BangHui_Fight_ResultShow_Team2_5_Career;
	g_Team_MenPai_Ctrl_List[12]= BangHui_Fight_ResultShow_Team2_6_Career;

	g_Team_Name_Ctrl_List[1] = BangHui_Fight_ResultShow_Team1_1_name;
	g_Team_Name_Ctrl_List[2] = BangHui_Fight_ResultShow_Team1_2_name;
	g_Team_Name_Ctrl_List[3] = BangHui_Fight_ResultShow_Team1_3_name;
	g_Team_Name_Ctrl_List[4] = BangHui_Fight_ResultShow_Team1_4_name;
	g_Team_Name_Ctrl_List[5] = BangHui_Fight_ResultShow_Team1_5_name;
	g_Team_Name_Ctrl_List[6] = BangHui_Fight_ResultShow_Team1_6_name;
	
	g_Team_Name_Ctrl_List[7] = BangHui_Fight_ResultShow_Team2_1_name;
	g_Team_Name_Ctrl_List[8] = BangHui_Fight_ResultShow_Team2_2_name;
	g_Team_Name_Ctrl_List[9] = BangHui_Fight_ResultShow_Team2_3_name;
	g_Team_Name_Ctrl_List[10]= BangHui_Fight_ResultShow_Team2_4_name;
	g_Team_Name_Ctrl_List[11]= BangHui_Fight_ResultShow_Team2_5_name;
	g_Team_Name_Ctrl_List[12]= BangHui_Fight_ResultShow_Team2_6_name;

	g_Team_KillTimes_Ctrl_List[1] = BangHui_Fight_ResultShow_Team1_1_Jishashu;
	g_Team_KillTimes_Ctrl_List[2] = BangHui_Fight_ResultShow_Team1_2_Jishashu;
	g_Team_KillTimes_Ctrl_List[3] = BangHui_Fight_ResultShow_Team1_3_Jishashu;
	g_Team_KillTimes_Ctrl_List[4] = BangHui_Fight_ResultShow_Team1_4_Jishashu;
	g_Team_KillTimes_Ctrl_List[5] = BangHui_Fight_ResultShow_Team1_5_Jishashu;
	g_Team_KillTimes_Ctrl_List[6] = BangHui_Fight_ResultShow_Team1_6_Jishashu;
	
	g_Team_KillTimes_Ctrl_List[7] = BangHui_Fight_ResultShow_Team2_1_Jishashu;
	g_Team_KillTimes_Ctrl_List[8] = BangHui_Fight_ResultShow_Team2_2_Jishashu;
	g_Team_KillTimes_Ctrl_List[9] = BangHui_Fight_ResultShow_Team2_3_Jishashu;
	g_Team_KillTimes_Ctrl_List[10]= BangHui_Fight_ResultShow_Team2_4_Jishashu;
	g_Team_KillTimes_Ctrl_List[11]= BangHui_Fight_ResultShow_Team2_5_Jishashu;
	g_Team_KillTimes_Ctrl_List[12]= BangHui_Fight_ResultShow_Team2_6_Jishashu;
	
	g_Team_ShangHai_Ctrl_List[1]  = BangHui_Fight_ResultShow_Team1_1_Shanghai;	
	g_Team_ShangHai_Ctrl_List[2]  = BangHui_Fight_ResultShow_Team1_2_Shanghai;	
	g_Team_ShangHai_Ctrl_List[3]  = BangHui_Fight_ResultShow_Team1_3_Shanghai;	
	g_Team_ShangHai_Ctrl_List[4]  = BangHui_Fight_ResultShow_Team1_4_Shanghai;	
	g_Team_ShangHai_Ctrl_List[5]  = BangHui_Fight_ResultShow_Team1_5_Shanghai;	
	g_Team_ShangHai_Ctrl_List[6]  = BangHui_Fight_ResultShow_Team1_6_Shanghai;	

	g_Team_ShangHai_Ctrl_List[7]  = BangHui_Fight_ResultShow_Team2_1_Shanghai;	
	g_Team_ShangHai_Ctrl_List[8]  = BangHui_Fight_ResultShow_Team2_2_Shanghai;	
	g_Team_ShangHai_Ctrl_List[9]  = BangHui_Fight_ResultShow_Team2_3_Shanghai;	
	g_Team_ShangHai_Ctrl_List[10] = BangHui_Fight_ResultShow_Team2_4_Shanghai;	
	g_Team_ShangHai_Ctrl_List[11] = BangHui_Fight_ResultShow_Team2_5_Shanghai;	
	g_Team_ShangHai_Ctrl_List[12] = BangHui_Fight_ResultShow_Team2_6_Shanghai;	
	
	BangHui_Fight_ResultShow_CtrlList_InitData()
end

function BangHui_Fight_ResultShow_OnEvent(event)

	if( event == "ADJEST_UI_POS" ) then
		BangHui_Fight_ResultShow_ResetPos()

	elseif( event == "HIDE_ON_SCENE_TRANSED" ) then
		BangHui_Fight_ResultShow_CtrlList_InitData()
		this:Hide()
	elseif(event == "BHSDZD_SHOW_PK_RESULT")	 then
		BangHui_Fight_ResultShow_CtrlList_InitData()
		BangHui_Fight_ResultShowFrame_FullFill_Data()
		this:Show()
	elseif ( event == "RELIVE_HIDE"	) then
		local nGameOver = GangT:IsBHSDZDGameOver()
		local nCurScene = GetSceneID()
		--Èç¹ûÃ»ÓĞ½áÊø£¬²¢ÇÒ´¦ÓÚÒş²Ø×´Ì¬£¬ÔÙÏÔÊ¾¸øÍæ¼Ò¿´¿´¡£
		--Èç¹ûÓÎÏ·½áÊøÁË£¬Õâ¸öUI¾ÍÃ»ÓĞ±ØÒªÏÔÊ¾ÁË¡£·ñÔò»á³öÏÖ2¸öUI
		if (this:IsVisible() == false and nGameOver == 1 and nCurScene>=654 and nCurScene<=657)  then
			--¶ÁÈ¡Êı¾İÏÔÊ¾¸üĞÂ
			BangHui_Fight_ResultShow_CtrlList_InitData()
			BangHui_Fight_ResultShowFrame_FullFill_Data()
			this:Show()
		end
	end
end
--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function BangHui_Fight_ResultShow_ResetPos()
	BangHui_Fight_ResultShow_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	BangHui_Fight_ResultShow_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end

function BangHui_Fight_ResultShow_Close_Clicked()
	this:Hide()
end

--================================================
-- Ìî³äÊı¾İ
--================================================
function BangHui_Fight_ResultShowFrame_FullFill_Data()

	local nShanghaiA = 0;
	local nShanghaiB = 0;
	for i=1, 12 do
		local nGuid,nHP,nLevel,nMenPai,szName,nKillTimes,nShanghai,nstate = GangT:GetCopyScenePlayerInfoByIdx(i-1)
		--Åöµ½²»ºÏ·¨µÄGUID£¬ËµÃ÷6¸öÈËÃ»Âú¡£
		if nGuid ~= "" then
			--¶Ó³¤±ê¼Ç
			if i == 1 or i==7 then
				g_Team_Icon_Ctrl_List[i]:Show()
			end

			--Ãû×Ö
			g_Team_Name_Ctrl_List[i]:SetText("#c530303"..szName)
			--ÃÅÅÉ
			if g_MenPaiNameList[nMenPai] then
				g_Team_MenPai_Ctrl_List[i]:SetText("#c530303"..g_MenPaiNameList[nMenPai].Name)
			else
				g_Team_MenPai_Ctrl_List[i]:SetText("#c530303".."Tñ do")
			end
			--»÷°ÜÊı
			local nRealKillTimes = math.mod(nKillTimes,10)
			g_Team_KillTimes_Ctrl_List[i]:SetText("#c530303"..tostring(nRealKillTimes))
			--ÉËº¦ÊıÖµ
			g_Team_ShangHai_Ctrl_List[i]:SetText("#c530303"..tostring(nShanghai))
			
			--ÉËº¦ÖµÇóºÍ
			if i>=1 and i<=6 then
				nShanghaiA = nShanghaiA + nShanghai;
			elseif i>=7 and i<=12 then
				nShanghaiB = nShanghaiB + nShanghai;
			end
		end
	end

	local nKillerType = GangT:GetCopySceneFirstKillerType()

	local nResultType = GangT:GetBHSDZDPK_Result_Info()
	if nResultType == 0 then
		BangHui_Fight_ResultShow_ResultShowX1:SetProperty("Image" , g_Image_Draw)
		BangHui_Fight_ResultShow_ResultShowX2:SetProperty("Image" , g_Image_Draw)
	elseif  nResultType == 1 then
			BangHui_Fight_ResultShow_ResultShowX1:SetProperty("Image" , g_Image_Winner)--Ê¤Àû
			BangHui_Fight_ResultShow_ResultShowX2:SetProperty("Image" , g_Image_Loser)--Ê§°Ü
	elseif nResultType == 2 then
			BangHui_Fight_ResultShow_ResultShowX1:SetProperty("Image" , g_Image_Loser)--Ê§°Ü
			BangHui_Fight_ResultShow_ResultShowX2:SetProperty("Image" , g_Image_Winner)--Ê¤Àû
	end

	BangHui_Fight_ResultShow_ScoreX1:SetText("#c530303".."+".. nShanghaiA)
	BangHui_Fight_ResultShow_ScoreX2:SetText("#c530303".."+".. nShanghaiB)

	BangHui_Fight_ResultShow_ResultShowX1:Show()
	BangHui_Fight_ResultShow_ResultShowX2:Show()

	if nKillerType == 1 then
		BangHui_Fight_ResultShow_Team1FirstKill:Show()
		BangHui_Fight_ResultShow_Team2FirstKill:Hide()
	elseif nKillerType == 2 then
		BangHui_Fight_ResultShow_Team1FirstKill:Hide()
		BangHui_Fight_ResultShow_Team2FirstKill:Show()
	else
		BangHui_Fight_ResultShow_Team1FirstKill:Hide()
		BangHui_Fight_ResultShow_Team2FirstKill:Hide()
	end

	local sNameA, sNameB = GangT:GetTwoBHSDZDNameInCopyScene()
	if sNameA == nil then sNameA ="" end
	if sNameB == nil then sNameB = "" end

	BangHui_Fight_ResultShow_Team1Name:SetText("#c530303"..sNameA)
	BangHui_Fight_ResultShow_Team2Name:SetText("#c530303"..sNameB)

end

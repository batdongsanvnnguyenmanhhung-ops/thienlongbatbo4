--by. Fjqh  c¦n cung giäi trí trao ð±i
local SeventhFestivalTopList_FjqhTabOne,SeventhFestivalTopList_FjqhTabTwo,SeventhFestivalTopList_FjqhTabThree,SeventhFestivalTopList_FjqhTabFour
local SeventhFestivalTopList_FjqhCurOnePage,SeventhFestivalTopList_FjqhCurTwoPage = 0,0;
local SeventhFestivalTopList_FjqhMaxPage = 3;
local SeventhFestivalTopList_FjqhInfoOne,SeventhFestivalTopList_FjqhInfoTwo;
local SeventhFestivalTopList_FjqhInfoOneTab,SeventhFestivalTopList_FjqhInfoTwoTab;
local SeventhFestivalTopList_FjqhPosOne,SeventhFestivalTopList_FjqhPosTwo,SeventhFestivalTopList_FjqhPosThree = 15,134,45;
local g_SeventhFestivalTopList_UnifiedPosition
local ActEndTime = 0
local g_SeventhFestivalTopList_CurPage = 4
function SeventhFestivalTopList_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("PLAYER_LEAVE_WORLD");
end
function SeventhFestivalTopList_OnLoad()
	g_SeventhFestivalTopList_UnifiedPosition = SeventhFestivalTopList_Frame:GetProperty("UnifiedPosition")
	SeventhFestivalTopList_FjqhTabOne = {
											{SeventhFestivalTopList_Ranking_Present_List_NumText,
											SeventhFestivalTopList_Ranking_Present_List_NumText1,
											SeventhFestivalTopList_Ranking_Present_List_NumText2,
											SeventhFestivalTopList_Ranking_Present_List_NumText3,
											SeventhFestivalTopList_Ranking_Present_List_NumText4},
											{SeventhFestivalTopList_Ranking_Present_List_NameText,
											SeventhFestivalTopList_Ranking_Present_List_NameText1,
											SeventhFestivalTopList_Ranking_Present_List_NameText2,
											SeventhFestivalTopList_Ranking_Present_List_NameText3,
											SeventhFestivalTopList_Ranking_Present_List_NameText4},
											{SeventhFestivalTopList_Ranking_Present_List_Num,
											SeventhFestivalTopList_Ranking_Present_List_Num1,
											SeventhFestivalTopList_Ranking_Present_List_Num2,
											SeventhFestivalTopList_Ranking_Present_List_Num3,
											SeventhFestivalTopList_Ranking_Present_List_Num4}
										};
	SeventhFestivalTopList_FjqhTabTwo = {
											{SeventhFestivalTopList_Ranking_Receive_List_NumText,
											SeventhFestivalTopList_Ranking_Receive_List_NumText1,
											SeventhFestivalTopList_Ranking_Receive_List_NumText2,
											SeventhFestivalTopList_Ranking_Receive_List_NumText3,
											SeventhFestivalTopList_Ranking_Receive_List_NumText4},
											{SeventhFestivalTopList_Ranking_Receive_List_NameText,
											SeventhFestivalTopList_Ranking_Receive_List_NameText1,
											SeventhFestivalTopList_Ranking_Receive_List_NameText2,
											SeventhFestivalTopList_Ranking_Receive_List_NameText3,
											SeventhFestivalTopList_Ranking_Receive_List_NameText4},
											{SeventhFestivalTopList_Ranking_Receive_List_Num,
											SeventhFestivalTopList_Ranking_Receive_List_Num1,
											SeventhFestivalTopList_Ranking_Receive_List_Num2,
											SeventhFestivalTopList_Ranking_Receive_List_Num3,
											SeventhFestivalTopList_Ranking_Receive_List_Num4}
										};
	SeventhFestivalTopList_FjqhTabThree = {
											SeventhFestivalTopList_FjqhStop1,
											SeventhFestivalTopList_FjqhStop2,
											SeventhFestivalTopList_FjqhStop3
										};
	SeventhFestivalTopList_FjqhTabFour = {
											SeventhFestivalTopList_FjqhGtop1,
											SeventhFestivalTopList_FjqhGtop2,
											SeventhFestivalTopList_FjqhGtop3
										};
end
function SeventhFestivalTopList_OnEvent(event)
	if event == "UI_COMMAND" and tonumber(arg0) == 203202401 then
		SeventhFestivalTopList_FjqhShowUI();
	elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		SeventhFestivalTopList_Frame:SetProperty("UnifiedPosition",g_SeventhFestivalTopList_UnifiedPosition)
	elseif event == "PLAYER_LEAVE_WORLD" then
		SeventhFestivalTopList_Close_Click()
	end
end
function SeventhFestivalTopList_FjqhShowUI()
	if Get_XParam_INT(0) == 203202401 then
		ActEndTime = Get_XParam_INT(3)
		if Get_XParam_INT(1) == 1 then
			SeventhFestivalTopList_FjqhInfoOne = Get_XParam_STR(0);
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("UpdateFestivalTopList");
				Set_XSCRIPT_ScriptID(800660);
				Set_XSCRIPT_Parameter(0, Get_XParam_INT(2));
				Set_XSCRIPT_ParamCount(1);
			Send_XSCRIPT();
			return
		elseif Get_XParam_INT(1) == 2 then
			SeventhFestivalTopList_FjqhInfoTwo = Get_XParam_STR(0);
		elseif Get_XParam_INT(1) == 3 then
			SeventhFestivalTopList_FjqhInfoOne = "";
			SeventhFestivalTopList_FjqhInfoTwo = Get_XParam_STR(0);
		else
			PushDebugMessage("S¯ li®u d¸ thß¶ng!");
			return
		end
		SeventhFestivalTopList_FjqhInfoOneTab,SeventhFestivalTopList_FjqhInfoTwoTab = {},{};
		local Isok = 0;
		if SeventhFestivalTopList_FjqhInfoTwo ~= "" then
			local F1,F2,F3,J1 = 1,1;
			for i = 1,20 do
				F1 = string.find(SeventhFestivalTopList_FjqhInfoTwo,"\t",F2);
				if F1 then
					J1 = string.sub(SeventhFestivalTopList_FjqhInfoTwo,F2,F1 - 1);
					F2 = F1 + 1;
					F1 = string.find(SeventhFestivalTopList_FjqhInfoTwo,"\n",F2);
					if F1 then
						F3 = tonumber(string.sub(SeventhFestivalTopList_FjqhInfoTwo,F2,F1 - 1));
						if F3 then
							F2 = F1 + 1;
							SeventhFestivalTopList_FjqhInfoOneTab[i] = {J1,F3};
						else
							Isok = 1000 + i * 10 + 1;
						end
					else
						Isok = 1000 + i * 10 + 2;
					end
				else
					Isok = 1000 + i * 10 + 3;
				end
			end
		else
			for i = 1,20 do
				SeventhFestivalTopList_FjqhInfoOneTab[i] = {"##",0};
			end
		end
		SeventhFestivalTopList_FjqhInfoTwo = nil;
		if SeventhFestivalTopList_FjqhInfoOne ~= "" then
			local F1,F2,F3,J1 = 1,1;
			for i = 1,20 do
				F1 = string.find(SeventhFestivalTopList_FjqhInfoOne,"\t",F2);
				if F1 then
					J1 = string.sub(SeventhFestivalTopList_FjqhInfoOne,F2,F1 - 1);
					F2 = F1 + 1;
					F1 = string.find(SeventhFestivalTopList_FjqhInfoOne,"\n",F2);
					if F1 then
						F3 = tonumber(string.sub(SeventhFestivalTopList_FjqhInfoOne,F2,F1 - 1));
						if F3 then
							F2 = F1 + 1;
							SeventhFestivalTopList_FjqhInfoTwoTab[i] = {J1,F3};
						else
							Isok = 2000 + i * 10 + 1;
						end
					else
						Isok = 2000 + i * 10 + 2;
					end
				else
					Isok = 2000 + i * 10 + 3;
				end
			end
		else
			for i = 1,20 do
				SeventhFestivalTopList_FjqhInfoTwoTab[i] = {"##",0};
			end
		end
		SeventhFestivalTopList_FjqhInfoOne = nil;
		if Isok > 0 then
			PushDebugMessage("Error!ID:"..Isok);
			return
		end
		SeventhFestivalTopList_FjqhCurOnePage,SeventhFestivalTopList_FjqhCurTwoPage = 0,0;
		SeventhFestivalTopList_FjqhUpdateOnePage()
		SeventhFestivalTopList_FjqhUpdateTwoPage()
		local Myname = Player:GetName();
		for i,j in SeventhFestivalTopList_FjqhInfoOneTab do
			if j[1] == Myname then
				Isok = i;
				break
			end
		end
		SeventhFestivalTopList_Ranking_Present_MeNum:SetText("#W"..Isok)
		Isok = math.floor(DataPool:GetPlayerMission_DataRound(383) / 10);
		SeventhFestivalTopList_Ranking_Present_Rose:SetText("#WLuy kª t£ng hoa: "..Isok);
		Isok = 0;
		for i,j in SeventhFestivalTopList_FjqhInfoTwoTab do
			if j[1] == Myname then
				Isok = i;
				break
			end
		end
		SeventhFestivalTopList_Ranking_Receive_MeNum:SetText("#W"..Isok)
		Isok = math.floor(DataPool:GetPlayerMission_DataRound(382) / 10);
		SeventhFestivalTopList_Ranking_Receive_Rose:SetText("#WLuy kª thu hoa: "..Isok);
		SeventhFestivalTopList_Ranking_Frame:Show()
		if ActEndTime >= 0 then
		SeventhFestivalTopList_CountDown:SetText("#e0066ffkhoäng cách bäng ðan m· thß·ng: "..ActEndTime.." Thiên #e0066ff	");
		else
		SeventhFestivalTopList_CountDown:SetText("#e0066ffhoÕt ðµng ðã kªt thúc! #e0066ff	");
		end
		SeventhFestivalTopList_Exchange_Frame:Hide()
		if not this:IsVisible() then
			SeventhFestivalTopList_Top_TopList1:SetCheck(1)
			this:Show();
		end
	else
		PushDebugMessage("Tiªp thu Servers¯ li®u th¤t bÕi ss!");
	end
end
function SSeventhFestivalTopList_FjqhSpage(Par)
	local nF1 = SeventhFestivalTopList_FjqhCurOnePage + Par;
	if nF1 < 0 or nF1 > SeventhFestivalTopList_FjqhMaxPage then
		return
	end
	SeventhFestivalTopList_FjqhCurOnePage = nF1;
	SeventhFestivalTopList_FjqhUpdateOnePage()
end
function SSeventhFestivalTopList_FjqhGpage(Par)
	local nF1 = SeventhFestivalTopList_FjqhCurTwoPage + Par;
	if nF1 < 0 or nF1 > SeventhFestivalTopList_FjqhMaxPage then
		return
	end
	SeventhFestivalTopList_FjqhCurTwoPage = nF1;
	SeventhFestivalTopList_FjqhUpdateTwoPage()
end
function SeventhFestivalTopList_FjqhUpdateOnePage()
	local nF1 = SeventhFestivalTopList_FjqhCurOnePage * 5;
	local F1,J1
	for i,j in SeventhFestivalTopList_FjqhTabOne[1] do
		F1 = nF1 + i;
		j:SetText("#WÐ® "..F1.."Danh");
	end
	for i,j in SeventhFestivalTopList_FjqhTabOne[2] do
		F1 = nF1 + i;
		J1 = SeventhFestivalTopList_FjqhInfoOneTab[F1][1];
		if J1 == "##" then
			J1 = "#WÐ¬ tr¯ng ch²";
		else
			J1 = "#W"..J1
		end
		j:SetText(J1);
	end
	for i,j in SeventhFestivalTopList_FjqhTabOne[3] do
		F1 = nF1 + i;
		J1 = SeventhFestivalTopList_FjqhInfoOneTab[F1][2];
		if J1 == 0 then
			J1 = "";
		end
		j:SetText("#W"..J1);
	end
	if SeventhFestivalTopList_FjqhCurOnePage == 0 then
		for i,j in SeventhFestivalTopList_FjqhTabThree do
			j:Show();
			SeventhFestivalTopList_FjqhTabOne[1][i]:Hide();
		end
		SSeventhFestivalTopList_FjqhShd:SetProperty("AbsoluteYPosition",SeventhFestivalTopList_FjqhPosOne);
	elseif SeventhFestivalTopList_FjqhCurOnePage == 3 then
		SSeventhFestivalTopList_FjqhShd:SetProperty("AbsoluteYPosition",SeventhFestivalTopList_FjqhPosTwo);
		for i,j in SeventhFestivalTopList_FjqhTabThree do
			j:Hide();
			SeventhFestivalTopList_FjqhTabOne[1][i]:Show();
		end
	else
		for i,j in SeventhFestivalTopList_FjqhTabThree do
			j:Hide();
			SeventhFestivalTopList_FjqhTabOne[1][i]:Show();
		end
		F1 = SeventhFestivalTopList_FjqhCurOnePage * SeventhFestivalTopList_FjqhPosThree - 9;
		SSeventhFestivalTopList_FjqhShd:SetProperty("AbsoluteYPosition",F1);
	end
end
function SeventhFestivalTopList_FjqhUpdateTwoPage()
	local nF1 = SeventhFestivalTopList_FjqhCurTwoPage * 5;
	local F1,J1
	for i,j in SeventhFestivalTopList_FjqhTabTwo[1] do
		F1 = nF1 + i;
		j:SetText("#WÐ® "..F1.."Danh");
	end
	for i,j in SeventhFestivalTopList_FjqhTabTwo[2] do
		F1 = nF1 + i;
		J1 = SeventhFestivalTopList_FjqhInfoTwoTab[F1][1];
		if J1 == "##" then
			J1 = "#WÐ¬ tr¯ng ch²";
		else
			J1 = "#W"..J1
		end
		j:SetText(J1);
	end
	for i,j in SeventhFestivalTopList_FjqhTabTwo[3] do
		F1 = nF1 + i;
		J1 = SeventhFestivalTopList_FjqhInfoTwoTab[F1][2];
		if J1 == 0 then
			J1 = "";
		end
		j:SetText("#W"..J1);
	end
	if SeventhFestivalTopList_FjqhCurTwoPage == 0 then
		SSeventhFestivalTopList_FjqhGhd:SetProperty("AbsoluteYPosition",SeventhFestivalTopList_FjqhPosOne);
		for i,j in SeventhFestivalTopList_FjqhTabFour do
			j:Show();
			SeventhFestivalTopList_FjqhTabTwo[1][i]:Hide();
		end
	elseif SeventhFestivalTopList_FjqhCurTwoPage == 3 then
		for i,j in SeventhFestivalTopList_FjqhTabFour do
			j:Hide();
			SeventhFestivalTopList_FjqhTabTwo[1][i]:Show();
		end
		SSeventhFestivalTopList_FjqhGhd:SetProperty("AbsoluteYPosition",SeventhFestivalTopList_FjqhPosTwo);
	else
		for i,j in SeventhFestivalTopList_FjqhTabFour do
			j:Hide();
			SeventhFestivalTopList_FjqhTabTwo[1][i]:Show();
		end
		F1 = SeventhFestivalTopList_FjqhCurTwoPage * SeventhFestivalTopList_FjqhPosThree - 9;
		SSeventhFestivalTopList_FjqhGhd:SetProperty("AbsoluteYPosition",F1);
	end
end
function SeventhFestivalTopList_RankClick_Refresh()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("UpdateFestivalTopList");
		Set_XSCRIPT_ScriptID(800660);
		Set_XSCRIPT_Parameter(0, 0);
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
	SeventhFestivalTopList_Close_Click()
end
--mua Lam S¡c Yêu C½
function SeventhFestivalTopList_BuyRose()
	ToggleYuanbaoShop() --?????
end
--thß·ng cho dñ lãm
function SeventhFestivalTopList_RankClick_Award()
		Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("FestivalTopListShuoMing");
		Set_XSCRIPT_ScriptID(800660);
		Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
		SeventhFestivalTopList_Close_Click()
end
--t£ng hoa thß·ng cho
function SeventhFestivalTopList_Prize_Present()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("SongHuaFestivalTopList");
		Set_XSCRIPT_ScriptID(800660);
		Set_XSCRIPT_ParamCount(0);
	Send_XSCRIPT();
end
--thu hoa thß·ng cho
function SeventhFestivalTopList_Prize_Receive()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("ShouHuaFestivalTopList");
		Set_XSCRIPT_ScriptID(800660);
		Set_XSCRIPT_ParamCount(0);
	Send_XSCRIPT();
end
--c¡t cái nút
function SeventhFestivalTopList_Page_Click(Par)
	SeventhFestivalTopList_Top_TopList1:SetCheck(1)

end
--trþ giúp cái nút
function SeventhFestivalTopList_HelpClicked()
		Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("FestivalTopListShuoMing");
		Set_XSCRIPT_ScriptID(800660);
		Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
		SeventhFestivalTopList_Close_Click()
end
function SeventhFestivalTopList_Close_Click()
	this:Hide()
end
function SeventhFestivalTopList_Close_ClickIng()
	if this:IsVisible() then
		this:Hide()
		SeventhFestivalTopList_FjqhCurOnePage,SeventhFestivalTopList_FjqhCurTwoPage = 0,0;
		SeventhFestivalTopList_FjqhInfoOne,SeventhFestivalTopList_FjqhInfoTwo = nil,nil;
		SeventhFestivalTopList_FjqhInfoOneTab,SeventhFestivalTopList_FjqhInfoTwoTab = nil,nil;
	end
end


--HerosReturns_Mission.lua
local g_HerosReturns_Mission_Frame_UnifiedPosition

local g_HerosReturns_Mission_FenYe={};
local g_HerosReturns_Mission_RedPoint={};
local g_HerosReturns_Mission_RedPointState = {0,0,0,0}

local g_HerosReturns_Mission_Day_FenYe={};
local g_HerosReturns_Mission_Day_RedPoint={};
local g_HerosReturns_Mission_Day_RedPointState={};
local g_HerosReturns_Mission_LastClickedId = -1;
local g_HerosReturns_Mission_PrizeFlag = -1;
local g_HerosReturns_Mission_Day_FinishNum={};
local g_HerosReturns_Mission_HlLevel = 0

local g_HerosReturns_Mission_ActionButton = {}

local g_HerosReturns_Mission_HlLevelIamge={
	[1] = "#{HLYH_220613_50}",
	[2] = "#{HLYH_220613_51}",
	[3] = "#{HLYH_220613_52}",
}

--dñ thêm täi hàm s¯, có th¬ h½n næa chï có th¬ · trong này ðång kí k¸ch bän g¯c quan tâm chuy®n ki®n
function HerosReturns_Mission_PreLoad()
	this:RegisterEvent("UI_COMMAND");

	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")	--???????
end

--thêm täi cØa s± th¶i ði¬m thuyên chuy¬n hàm s¯, thêm täi cØa s± ði®u hát th¸nh hành dùng mµt l¥n
function HerosReturns_Mission_OnLoad()
	g_HerosReturns_Mission_Frame_UnifiedPosition = HerosReturns_Mission_FrameFull:GetProperty("UnifiedPosition")
	
	g_HerosReturns_Mission_FenYe[1] = HerosReturns_Mission_Buttontab01;
	g_HerosReturns_Mission_FenYe[2] = HerosReturns_Mission_Buttontab02;
	g_HerosReturns_Mission_FenYe[3] = HerosReturns_Mission_Buttontab03;
	g_HerosReturns_Mission_FenYe[4] = HerosReturns_Mission_Buttontab04;
	
	g_HerosReturns_Mission_RedPoint[1] = HerosReturns_Mission_Buttontab01_tips;
	g_HerosReturns_Mission_RedPoint[2] = HerosReturns_Mission_Buttontab02_tips;
	g_HerosReturns_Mission_RedPoint[3] = HerosReturns_Mission_Buttontab03_tips;
	g_HerosReturns_Mission_RedPoint[4] = HerosReturns_Mission_Buttontab04_tips;
	
	g_HerosReturns_Mission_Day_FenYe[1] = HerosReturns_Mission_Day1;
	g_HerosReturns_Mission_Day_FenYe[2] = HerosReturns_Mission_Day2;
	g_HerosReturns_Mission_Day_FenYe[3] = HerosReturns_Mission_Day3;
	g_HerosReturns_Mission_Day_FenYe[4] = HerosReturns_Mission_Day4;
	g_HerosReturns_Mission_Day_FenYe[5] = HerosReturns_Mission_Day5;
	g_HerosReturns_Mission_Day_FenYe[6] = HerosReturns_Mission_Day6;
	g_HerosReturns_Mission_Day_FenYe[7] = HerosReturns_Mission_Day7;
	
	g_HerosReturns_Mission_Day_RedPoint[1] = HerosReturns_Mission_Day1_tips;
	g_HerosReturns_Mission_Day_RedPoint[2] = HerosReturns_Mission_Day2_tips;
	g_HerosReturns_Mission_Day_RedPoint[3] = HerosReturns_Mission_Day3_tips;
	g_HerosReturns_Mission_Day_RedPoint[4] = HerosReturns_Mission_Day4_tips;
	g_HerosReturns_Mission_Day_RedPoint[5] = HerosReturns_Mission_Day5_tips;
	g_HerosReturns_Mission_Day_RedPoint[6] = HerosReturns_Mission_Day6_tips;
	g_HerosReturns_Mission_Day_RedPoint[7] = HerosReturns_Mission_Day7_tips;

end

--hß·ng Ñng sñ ki®n hàm s¯, ðß½ng ðång kí chuy®n ki®n phát sinh tình hình ð£c bi®t lúc ¤y thuyên chuy¬n hàm s¯
function HerosReturns_Mission_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0)== 80811002 ) then
		if(IsWindowShow("YuanbaoShop")) then
			CloseWindow("YuanbaoShop", true)
		end
		
		local nDefaultDay = Get_XParam_INT( 1 )
		local nLeftTime = Get_XParam_INT( 2 )
		local nCurDaibi = Get_XParam_INT( 3 )
		g_HerosReturns_Mission_PrizeFlag = Get_XParam_INT( 4 )
		g_HerosReturns_Mission_HlLevel= Get_XParam_INT( 5 )
		local nCount = Get_XParam_INT( 6 )
		for i=1, nCount do
			g_HerosReturns_Mission_Day_FinishNum[i] = Get_XParam_INT( 6 + i )
		end
		
		HerosReturns_Mission_Open( nDefaultDay, nLeftTime, nCurDaibi )
		HerosReturns_Mission_On_SetLastPos()
		
	elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 80811006 and this:IsVisible() ) then
		HerosReturns_Mission_Close()
				
	elseif ( event == "UI_COMMAND" and tonumber(arg0)== 80811021 and this:IsVisible() ) then
		local nDay = Get_XParam_INT( 0 )
		if nDay <= 0 then
			nDay = g_HerosReturns_Mission_LastClickedId;
		else
			local nLeftTime = Get_XParam_INT( 1 )
			local nCurDaibi = Get_XParam_INT( 2 )
			g_HerosReturns_Mission_PrizeFlag = Get_XParam_INT( 3 )
			local nCount = Get_XParam_INT( 4 )
			for i=1, nCount do
				g_HerosReturns_Mission_Day_FinishNum[i] = Get_XParam_INT( 4 + i )
			end
		
			HerosReturns_Mission_UpdateTimeAndDaibi( nDay, nLeftTime, nCurDaibi )	
		end
		
		HerosReturns_Mission_OnSwitchPage( nDay )
		
		
	elseif (event == "UI_COMMAND" and tonumber( arg0 ) == 80811005 and this:IsVisible()) then
		--ði¬m ðö
		g_HerosReturns_Mission_RedPointState[1] = Get_XParam_INT( 0 )
		g_HerosReturns_Mission_RedPointState[2] = Get_XParam_INT( 1 )
		g_HerosReturns_Mission_RedPointState[3] = Get_XParam_INT( 2 )
		g_HerosReturns_Mission_RedPointState[4] = Get_XParam_INT( 3 )
		for i=1, 7 do
			g_HerosReturns_Mission_Day_RedPointState[i] = Get_XParam_INT( 3 + i )
		end
		HerosReturns_Mission_UpdateRedPoint()	

	elseif (event == "ADJEST_UI_POS" ) then
		HerosReturns_Mission_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		HerosReturns_Mission_Frame_On_ResetPos()
		
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		HerosReturns_Mission_Close()
	end
end

--===============================================
-- Open()
--===============================================
function  HerosReturns_Mission_Open( nDefaultDay, nLeftTime, nCurDaibi )

	-- näy sinh cái m¾i cái nút trÕng thái
	g_HerosReturns_Mission_FenYe[1]:SetProperty("Selected", "False")
	g_HerosReturns_Mission_FenYe[2]:SetProperty("Selected", "True")
	g_HerosReturns_Mission_FenYe[3]:SetProperty("Selected", "False")
	g_HerosReturns_Mission_FenYe[4]:SetProperty("Selected", "False")
	
	if nDefaultDay < 1 then
		nDefaultDay = 1
	end	
	if nDefaultDay > 7 then
		nDefaultDay = 7
	end	
	
	HerosReturns_Mission_UpdateTimeAndDaibi( nDefaultDay, nLeftTime, nCurDaibi )
	HerosReturns_Mission_OnSwitchPage( nDefaultDay )
	
	-- hay không bi¬u hi®n trang ký
	if g_HerosReturns_Mission_HlLevel < 2 then
		HerosReturns_Mission_Buttontab04:Hide();
		HerosReturns_Mission_Buttontab04_tips:Hide();
		HerosReturns_Mission_ButtonLeft_Image5:Hide();
		HerosReturns_Mission_ButtonLeft_Image5_2:Show();
	else
		HerosReturns_Mission_Buttontab04:Show();
		HerosReturns_Mission_Buttontab04_tips:Show();
		HerosReturns_Mission_ButtonLeft_Image5:Show();
		HerosReturns_Mission_ButtonLeft_Image5_2:Hide();
	end
	
	-- bi¬u hi®n ð¬ lan
	if g_HerosReturns_Mission_HlLevel <= 0 then
		HerosReturns_Mission2TextBK:Hide();
		HerosReturns_MissionTextBK:Show();
	else
		HerosReturns_Mission2TextBK:Show();
		HerosReturns_MissionTextBK:Hide();
		
		if g_HerosReturns_Mission_HlLevelIamge[ g_HerosReturns_Mission_HlLevel ] ~= nil then
			HerosReturns_Mission2Text_Image:SetText( g_HerosReturns_Mission_HlLevelIamge[ g_HerosReturns_Mission_HlLevel ] );
		end
	end
	
end

function HerosReturns_Mission_UpdateTimeAndDaibi( nDefaultDay, nLeftTime, nCurDaibi )
	-- còn th×a th¶i gian
	nLeftTime = tonumber(nLeftTime);
	if nLeftTime > 0 then
		local nDay = math.floor(nLeftTime / (3600 * 24));
		local nHour = math.ceil( math.mod( nLeftTime, 3600*24)/ 3600 )
		
		HerosReturns_MissionText2:SetText( ScriptGlobal_Format("#{HJHL_201224_29}", nDay, nHour) );
		HerosReturns_MissionText2:Show();
		HerosReturns_Mission2Text2:SetText( ScriptGlobal_Format("#{HJHL_201224_29}", nDay, nHour) );
		HerosReturns_Mission2Text2:Show();
	end
	
	HerosReturns_Mission_Text2:SetText( ScriptGlobal_Format("#{HJHL_201224_40}", nCurDaibi) );
end

function HerosReturns_Mission_OnSwitchPage( nDay )
	
	-- näy sinh cái m¾i cái nút trÕng thái
	for i=1, 7 do
		if i==nDay then
			g_HerosReturns_Mission_Day_FenYe[i]:SetProperty("Selected", "True")
		else
			g_HerosReturns_Mission_Day_FenYe[i]:SetProperty("Selected", "False")
		end
	end
		
	for i = 1, table.getn(g_HerosReturns_Mission_ActionButton) do
		if g_HerosReturns_Mission_ActionButton[i] ~= nil then
			g_HerosReturns_Mission_ActionButton[i]:SetActionItem(-1)
			g_HerosReturns_Mission_ActionButton[i] = nil
		end
	end
	HerosReturns_Mission_Lace:Clear()
	
	local sortData={};
				
	-- l¤y ra s¯ li®u
	local nCount = GetHerosReturnsRoadCountByDay( nDay-1 )  --?????
	for i=1, nCount do
		
		local nIndex, Desc,TargetNum,BounsNum,Isspecial,Image1,Image2,nType,param0,param1,param2 = GetHerosReturnsRoadInfo(nDay-1, i-1)
		if nIndex < 0 then
			break;
		end
		
		local nFinishNum = g_HerosReturns_Mission_Day_FinishNum[i];
		if nFinishNum == nil or nFinishNum < 0 then
			nFinishNum = 0;
		end
		
		local bGotPrize = HerosReturns_Mission_GetPrizeFlag( i-1 );
		
		sortData[i] = {};
		sortData[i].nDayIdx = i;
		sortData[i].nIndex = nIndex;
		sortData[i].Desc = Desc;
		sortData[i].TargetNum = TargetNum;
		sortData[i].BounsNum = BounsNum;
		sortData[i].Image1 = Image1;
		sortData[i].Image2 = Image2;
		sortData[i].nType = nType;
		sortData[i].nFinishNum = nFinishNum;
		sortData[i].bGotPrize = bGotPrize;
		
	end
	
	-- s¡p xªp tñ
	sortData = HerosReturns_Mission_SortUI( sortData );
	
	-- bi¬u hi®n
	for i=1, nCount do
	
		if sortData[i] == nil then
			break;
		end
		
		--thÑ nh¤t li®t
		local bar1 = HerosReturns_Mission_Lace:AddChild("HerosReturns_Mission_CoinAItem")
		if not bar1 then
    	break
  	end
				
		-- hình änh ð±i m¾i
		bar1:GetSubItem("HerosReturns_Mission_CoinAItem_Icon"):SetProperty("Image", "set:"..sortData[i].Image1.." image:"..sortData[i].Image2);
		
		bar1:GetSubItem("HerosReturns_Mission_CoinAItemText"):SetText( sortData[i].Desc );

		bar1:GetSubItem("HerosReturns_Mission_CoinAItemText2"):SetText( ScriptGlobal_Format("#{HJHL_201224_42}", sortData[i].nFinishNum, sortData[i].TargetNum) );		
		bar1:GetSubItem("HerosReturns_Mission_CoinAItemText3"):SetText( ScriptGlobal_Format("#{HJHL_201224_43}", sortData[i].BounsNum) );
		
		-- hình änh ð±i m¾i
		if sortData[i].nFinishNum >= sortData[i].TargetNum then
			if sortData[i].bGotPrize > 0 then 	-- ???
				bar1:GetSubItem("HerosReturns_Mission_CoinAItemButton"):SetProperty("DisabledImage", "set:XinShouNewBK image:XinShouNew_YLQ");	
				bar1:GetSubItem("HerosReturns_Mission_CoinAItemButton"):Disable();
			else	-- ??
				bar1:GetSubItem("HerosReturns_Mission_CoinAItemButton"):Enable();
			end
			bar1:GetSubItem("HerosReturns_Mission_CoinAItemButton"):SetEvent( "Clicked", string.format("HerosReturns_Mission_GetPrize_Clicked(%d)", sortData[i].nIndex))
			bar1:GetSubItem("HerosReturns_Mission_CoinAItemGoto"):Hide();
			bar1:GetSubItem("HerosReturns_Mission_CoinAItemButton"):Show();
		else
			if sortData[i].nType > 0 then	--??
				bar1:GetSubItem("HerosReturns_Mission_CoinAItemGoto"):SetEvent( "Clicked", string.format("HerosReturns_Mission_GoTo_Clicked(%d,%d)", nDay-1, sortData[i].nDayIdx-1))
				bar1:GetSubItem("HerosReturns_Mission_CoinAItemGoto"):Show();
				bar1:GetSubItem("HerosReturns_Mission_CoinAItemButton"):Hide();
			else	-- ???
				bar1:GetSubItem("HerosReturns_Mission_CoinAItemButton"):SetProperty("DisabledImage", "set:XinShouNewBK image:XinShouNew_WDC");	
				bar1:GetSubItem("HerosReturns_Mission_CoinAItemButton"):SetEvent( "Clicked", string.format("HerosReturns_Mission_GetPrize_Clicked(%d)", sortData[i].nIndex))
				bar1:GetSubItem("HerosReturns_Mission_CoinAItemButton"):Disable();
				bar1:GetSubItem("HerosReturns_Mission_CoinAItemButton"):Show();
				bar1:GetSubItem("HerosReturns_Mission_CoinAItemGoto"):Hide();
			end
		end
		
	end
	
	g_HerosReturns_Mission_LastClickedId = nDay;
	this:Show()
end

function HerosReturns_Mission_GetPrizeFlag( index )
	local nFlag = math.floor( g_HerosReturns_Mission_PrizeFlag / math.pow(10, index) )
	return math.mod( nFlag, 10 )
end

function HerosReturns_Mission_SortUI( sortData )

	local newSortData={};
	local newIndex = 1;
	local nCount = table.getn(sortData)
	-- lînh
	for i=1, nCount do
		if sortData[i] ~= nil and sortData[i].nFinishNum >= sortData[i].TargetNum and sortData[i].bGotPrize <= 0 then
			newSortData[newIndex] = sortData[i];
			newIndex = newIndex + 1;
			sortData[i] = nil;
		end
	end
	
	-- ði trß¾c
	for i=1, nCount do
		if sortData[i] ~= nil and sortData[i].nFinishNum < sortData[i].TargetNum then
			newSortData[newIndex] = sortData[i];
			newIndex = newIndex + 1;
			sortData[i] = nil;
		end
	end
	
	-- ðã hoàn thành
	for i=1, nCount do
		if sortData[i] ~= nil and sortData[i].bGotPrize > 0 then
			newSortData[newIndex] = sortData[i];
			newIndex = newIndex + 1;
			sortData[i] = nil;
		end
	end
	
	return newSortData;
	
end

function HerosReturns_Mission_Day_Clicked( nDay )
	if nDay <1 or nDay > 7 then
		return
	end
	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnAskHeroesRoadInfo");
		Set_XSCRIPT_ScriptID(808110);
		Set_XSCRIPT_Parameter(0,nDay)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
end

function HerosReturns_Mission_GetPrize_Clicked( index )
	
	Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name("OnGetGaoLingPrize")
				Set_XSCRIPT_ScriptID(808110)
				Set_XSCRIPT_Parameter(0,index)
				Set_XSCRIPT_ParamCount(1)
			Send_XSCRIPT()
end

function HerosReturns_Mission_GoTo_Clicked( nDay, nDayIdx )

	-- ki¬m tra chäy tr· v« trÕng thái
	--nêu lên  HJHL_201224_46

	local nIndex, Desc,TargetNum,BounsNum,Isspecial,Image1,Image2,nType,param0,param1,param2 = GetHerosReturnsRoadInfo(nDay, nDayIdx)
	if nIndex < 0 then
		return
	end
	
	--c¯ ð¸nh trß¶ng cänh t÷a ðµ tñ ðµng tìm ðß¶ng
	if nType == 2 then
		AutoRunToTargetEx(param1,param2,param0)
	end
end

--näy sinh cái m¾i ði¬m ðö
function HerosReturns_Mission_UpdateRedPoint()

	for i = 1, 4 do
		if g_HerosReturns_Mission_RedPointState[i] == 1 then
			g_HerosReturns_Mission_RedPoint[i]:Show()
		else
			g_HerosReturns_Mission_RedPoint[i]:Hide()
		end
	end
		
	for i=1, 7 do
		if g_HerosReturns_Mission_Day_RedPointState[i] == 1 then
			g_HerosReturns_Mission_Day_RedPoint[i]:Show()
		else
			g_HerosReturns_Mission_Day_RedPoint[i]:Hide()
		end
	end
	
end

--trang m£t c¡t  1, tr· v« l­ quy  2, giang h° cáo l®nh  3, vinh quy các
function HerosReturns_Mission_FenYe_Clicked(index)
	if index < 1 or index > 4 then
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnOpenUI" ); 		-- ???
		Set_XSCRIPT_ScriptID( 808110 );						-- ????
		Set_XSCRIPT_Parameter(0, index)
		Set_XSCRIPT_ParamCount( 1 );						-- ????
	Send_XSCRIPT()
	
	
	Variable:SetVariable("HerosReturnsUIPos", HerosReturns_Mission_FrameFull:GetProperty("UnifiedPosition"), 1)
end

function HerosReturns_Mission_OnClickHelp()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnShowHelp" ); 		-- ???
		Set_XSCRIPT_ScriptID( 808110 );						-- ????
		Set_XSCRIPT_Parameter(0, 1)
		Set_XSCRIPT_ParamCount( 1 );						-- ????
	Send_XSCRIPT()
end

function HerosReturns_Mission_Close()
	this:Hide()
end

function HerosReturns_Mission_OnHidden()
	for i = 1, table.getn(g_HerosReturns_Mission_ActionButton) do
		if g_HerosReturns_Mission_ActionButton[i] ~= nil then
			g_HerosReturns_Mission_ActionButton[i]:SetActionItem(-1)
			g_HerosReturns_Mission_ActionButton[i] = nil
		end
	end
	HerosReturns_Mission_Lace:Clear()
	g_HerosReturns_Mission_Day_FinishNum = {};
	g_HerosReturns_Mission_LastClickedId = -1;
	Variable:SetVariable("HerosReturnsUIPos", HerosReturns_Mission_FrameFull:GetProperty("UnifiedPosition"), 1)
end

function HerosReturns_Mission_Frame_On_ResetPos()
  HerosReturns_Mission_FrameFull:SetProperty("UnifiedPosition", g_HerosReturns_Mission_Frame_UnifiedPosition);
end

function HerosReturns_Mission_On_SetLastPos()
	local CurUIPos = Variable:GetVariable("HerosReturnsUIPos")
	if( CurUIPos ~= nil) then
	    HerosReturns_Mission_FrameFull:SetProperty("UnifiedPosition", CurUIPos )
	end
end
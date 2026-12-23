local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;

local g_ButtonPos = {
											[1] = {x =0, y = 0, tipx =0, tipy =0},
											[2] = {x =0, y = 0, tipx =0, tipy =0},
											[3] = {x =0, y = 0, tipx =0, tipy =0},
											[4] = {x =0, y = 0, tipx =0, tipy =0},
											[5] = {x =0, y = 0, tipx =0, tipy =0},
											[6] = {x =0, y = 0, tipx =0, tipy =0},
										}
										
local g_Fuli_MonthlySign_DateButton = {};
local g_Fuli_MonthlySign_TodayImage = {};
local g_Fuli_MonthlySign_HideButton = {};
local g_Fuli_MonthlySign_PrizeItemList = {};
local g_Fuli_MonthlySign_Month = {};
local g_Fuli_MonthlySign_Mark = {};
local g_Fuli_MonthlySign_Figure = {};
local g_Fuli_MonthlySign_GiftSign = {};

local g_Fuli_MonthlySign_curDay = 0;
local g_Fuli_MonthlySign_curMonth = 0;
local g_Fuli_MonthlySign_daycount = 0;
local g_Fuli_MonthlySign_SignFlagData = 0;
local g_Fuli_MonthlySign_SignCount = 0;
local g_Fuli_MonthlySign_curDayButton = 1;
local g_Fuli_MonthlySign_GetPrizeFlag={};
local g_Fuli_MonthlySign_Item_Num = {};


local g_Fuli_MonthlySign_ItemInfo = {};
g_Fuli_MonthlySign_ItemInfo[1] =     {{awardid = 38000361, num = 1},{awardid = 20501003, num = 1},{awardid = 20502003, num = 1},{awardid = 38002426, num = 1}}
g_Fuli_MonthlySign_ItemInfo[2] =     {{awardid = 38000361, num = 2},{awardid = 20501003, num = 2},{awardid = 20502003, num = 2},{awardid = 38000571, num = 100}}
g_Fuli_MonthlySign_ItemInfo[3] =     {{awardid = 38000361, num = 3},{awardid = 20501003, num = 3},{awardid = 20502003, num = 3},{awardid = 38000571, num = 150}}
g_Fuli_MonthlySign_ItemInfo[4] =     {{awardid = 38000361, num = 4},{awardid = 20501003, num = 4},{awardid = 20502003, num = 4},{awardid = 38000571, num = 200}}
g_Fuli_MonthlySign_ItemInfo[5] =     {{awardid = 38000361, num = 5},{awardid = 20501003, num = 5},{awardid = 20502003, num = 5},{awardid = 38000571, num = 250}}

local g_Fuli_MonthlySign_SignDay = { 5, 10, 15, 20, 25}

local CreateDate = 904691712
local nQianDaocount = ""
local nCharCreateDate = 0;
local g_bIsNewServerGiftsForLevelUpValid = 0
local TodaySIGNFlag = 0


function Fuli_MonthlySign_PreLoad()
	this:RegisterEvent("UI_COMMAND");
		-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("UPDATE_REDPOINT_IN_UI")
	this:RegisterEvent("OPEN_MONTHLYSIGN")



end

function Fuli_MonthlySign_OnEvent(event)
	--Fuli_MonthlySign_Button5tips : Hide()
	if event == "UI_COMMAND" and tonumber( arg0 ) == 89110601 then
		g_Fuli_MonthlySign_curDay = tonumber(Get_XParam_INT(0))
		g_Fuli_MonthlySign_curMonth = tonumber(Get_XParam_INT(1))
		g_Fuli_MonthlySign_daycount = tonumber(Get_XParam_INT(2))
		--n½i này là cø th¬ là s¯ li®u
		Fuli_MonthlySign_OnShown()
	elseif event == "UI_COMMAND" and tonumber( arg0 ) == 89110602 then
		Fuli_MonthlySign_OnShown()
	elseif event == "UI_COMMAND" and tonumber( arg0 ) == 89110603 then
		Fuli_MonthlySign_OnShown()
		
	elseif( event == "ADJEST_UI_POS" ) then
		Fuli_MonthlySign_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		Fuli_MonthlySign_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide()
	elseif event == "UPDATE_REDPOINT_IN_UI" then
		if this:IsVisible() then
			Fuli_MonthlySign_OnShown()
		end
	elseif event == "OPEN_MONTHLYSIGN" then
		if(tonumber(arg0) == 0) then
			Fuli_MonthlySign_ResetPos()
		else
			Fuli_MonthlySign_SetLastPos()
		end
	--	this:Show()
	elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 8889072 ) then
		nCharCreateDate = Get_XParam_INT( 8 );
		g_bIsNewServerGiftsForLevelUpValid = Get_XParam_INT( 9 );
	end
end
function Fuli_MonthlySign_OnLoad()
	g_Fuli_MonthlySign_Month[1] = "set:Sign image:Signmonth_1";
	g_Fuli_MonthlySign_Month[2] = "set:Sign image:Signmonth_2";
	g_Fuli_MonthlySign_Month[3] = "set:Sign image:Signmonth_3";
	g_Fuli_MonthlySign_Month[4] = "set:Sign image:Signmonth_4";
	g_Fuli_MonthlySign_Month[5] = "set:Sign image:Signmonth_5";
	g_Fuli_MonthlySign_Month[6] = "set:Sign image:Signmonth_6";
	g_Fuli_MonthlySign_Month[7] = "set:Sign image:Signmonth_7";
	g_Fuli_MonthlySign_Month[8] = "set:Sign image:Signmonth_8";
	g_Fuli_MonthlySign_Month[9] = "set:Sign image:Signmonth_9";
	g_Fuli_MonthlySign_Month[10] = "set:Sign image:Signmonth_10";
	g_Fuli_MonthlySign_Month[11] = "set:Sign image:Signmonth_11";
	g_Fuli_MonthlySign_Month[12] = "set:Sign image:Signmonth_12";

	g_Fuli_MonthlySign_Mark[1] = Fuli_MonthlySign_Date_1_Mark;
	g_Fuli_MonthlySign_Mark[2] = Fuli_MonthlySign_Date_2_Mark;
	g_Fuli_MonthlySign_Mark[3] = Fuli_MonthlySign_Date_3_Mark;
	g_Fuli_MonthlySign_Mark[4] = Fuli_MonthlySign_Date_4_Mark;
	g_Fuli_MonthlySign_Mark[5] = Fuli_MonthlySign_Date_5_Mark;
	g_Fuli_MonthlySign_Mark[6] = Fuli_MonthlySign_Date_6_Mark;
	g_Fuli_MonthlySign_Mark[7] = Fuli_MonthlySign_Date_7_Mark;
	g_Fuli_MonthlySign_Mark[8] = Fuli_MonthlySign_Date_8_Mark;
	g_Fuli_MonthlySign_Mark[9] = Fuli_MonthlySign_Date_9_Mark;
	g_Fuli_MonthlySign_Mark[10] = Fuli_MonthlySign_Date_10_Mark;
	g_Fuli_MonthlySign_Mark[11] = Fuli_MonthlySign_Date_11_Mark;
	g_Fuli_MonthlySign_Mark[12] = Fuli_MonthlySign_Date_12_Mark;
	g_Fuli_MonthlySign_Mark[13] = Fuli_MonthlySign_Date_13_Mark;
	g_Fuli_MonthlySign_Mark[14] = Fuli_MonthlySign_Date_14_Mark;
	g_Fuli_MonthlySign_Mark[15] = Fuli_MonthlySign_Date_15_Mark;
	g_Fuli_MonthlySign_Mark[16] = Fuli_MonthlySign_Date_16_Mark;
	g_Fuli_MonthlySign_Mark[17] = Fuli_MonthlySign_Date_17_Mark;
	g_Fuli_MonthlySign_Mark[18] = Fuli_MonthlySign_Date_18_Mark;
	g_Fuli_MonthlySign_Mark[19] = Fuli_MonthlySign_Date_19_Mark;
	g_Fuli_MonthlySign_Mark[20] = Fuli_MonthlySign_Date_20_Mark;
	g_Fuli_MonthlySign_Mark[21] = Fuli_MonthlySign_Date_21_Mark;
	g_Fuli_MonthlySign_Mark[22] = Fuli_MonthlySign_Date_22_Mark;
	g_Fuli_MonthlySign_Mark[23] = Fuli_MonthlySign_Date_23_Mark;
	g_Fuli_MonthlySign_Mark[24] = Fuli_MonthlySign_Date_24_Mark;
	g_Fuli_MonthlySign_Mark[25] = Fuli_MonthlySign_Date_25_Mark;
	g_Fuli_MonthlySign_Mark[26] = Fuli_MonthlySign_Date_26_Mark;
	g_Fuli_MonthlySign_Mark[27] = Fuli_MonthlySign_Date_27_Mark;
	g_Fuli_MonthlySign_Mark[28] = Fuli_MonthlySign_Date_28_Mark;
	g_Fuli_MonthlySign_Mark[29] = Fuli_MonthlySign_Date_29_Mark;
	g_Fuli_MonthlySign_Mark[30] = Fuli_MonthlySign_Date_30_Mark;
	g_Fuli_MonthlySign_Mark[31] = Fuli_MonthlySign_Date_31_Mark;

	g_Fuli_MonthlySign_DateButton[1] = Fuli_MonthlySign_Date_1_ReSign;
	g_Fuli_MonthlySign_DateButton[2] = Fuli_MonthlySign_Date_2_ReSign;
	g_Fuli_MonthlySign_DateButton[3] = Fuli_MonthlySign_Date_3_ReSign;
	g_Fuli_MonthlySign_DateButton[4] = Fuli_MonthlySign_Date_4_ReSign;
	g_Fuli_MonthlySign_DateButton[5] = Fuli_MonthlySign_Date_5_ReSign;
	g_Fuli_MonthlySign_DateButton[6] = Fuli_MonthlySign_Date_6_ReSign;
	g_Fuli_MonthlySign_DateButton[7] = Fuli_MonthlySign_Date_7_ReSign;
	g_Fuli_MonthlySign_DateButton[8] = Fuli_MonthlySign_Date_8_ReSign;
	g_Fuli_MonthlySign_DateButton[9] = Fuli_MonthlySign_Date_9_ReSign;
	g_Fuli_MonthlySign_DateButton[10] = Fuli_MonthlySign_Date_10_ReSign;
	g_Fuli_MonthlySign_DateButton[11] = Fuli_MonthlySign_Date_11_ReSign;
	g_Fuli_MonthlySign_DateButton[12] = Fuli_MonthlySign_Date_12_ReSign;
	g_Fuli_MonthlySign_DateButton[13] = Fuli_MonthlySign_Date_13_ReSign;
	g_Fuli_MonthlySign_DateButton[14] = Fuli_MonthlySign_Date_14_ReSign;
	g_Fuli_MonthlySign_DateButton[15] = Fuli_MonthlySign_Date_15_ReSign;
	g_Fuli_MonthlySign_DateButton[16] = Fuli_MonthlySign_Date_16_ReSign;
	g_Fuli_MonthlySign_DateButton[17] = Fuli_MonthlySign_Date_17_ReSign;
	g_Fuli_MonthlySign_DateButton[18] = Fuli_MonthlySign_Date_18_ReSign;
	g_Fuli_MonthlySign_DateButton[19] = Fuli_MonthlySign_Date_19_ReSign;
	g_Fuli_MonthlySign_DateButton[20] = Fuli_MonthlySign_Date_20_ReSign;
	g_Fuli_MonthlySign_DateButton[21] = Fuli_MonthlySign_Date_21_ReSign;
	g_Fuli_MonthlySign_DateButton[22] = Fuli_MonthlySign_Date_22_ReSign;
	g_Fuli_MonthlySign_DateButton[23] = Fuli_MonthlySign_Date_23_ReSign;
	g_Fuli_MonthlySign_DateButton[24] = Fuli_MonthlySign_Date_24_ReSign;
	g_Fuli_MonthlySign_DateButton[25] = Fuli_MonthlySign_Date_25_ReSign;
	g_Fuli_MonthlySign_DateButton[26] = Fuli_MonthlySign_Date_26_ReSign;
	g_Fuli_MonthlySign_DateButton[27] = Fuli_MonthlySign_Date_27_ReSign;
	g_Fuli_MonthlySign_DateButton[28] = Fuli_MonthlySign_Date_28_ReSign;
	g_Fuli_MonthlySign_DateButton[29] = Fuli_MonthlySign_Date_29_ReSign;
	g_Fuli_MonthlySign_DateButton[30] = Fuli_MonthlySign_Date_30_ReSign;
	g_Fuli_MonthlySign_DateButton[31] = Fuli_MonthlySign_Date_31_ReSign;

	g_Fuli_MonthlySign_TodayImage[1] = Fuli_MonthlySign_Date_1_Today;
	g_Fuli_MonthlySign_TodayImage[2] = Fuli_MonthlySign_Date_2_Today;
	g_Fuli_MonthlySign_TodayImage[3] = Fuli_MonthlySign_Date_3_Today;
	g_Fuli_MonthlySign_TodayImage[4] = Fuli_MonthlySign_Date_4_Today;
	g_Fuli_MonthlySign_TodayImage[5] = Fuli_MonthlySign_Date_5_Today;
	g_Fuli_MonthlySign_TodayImage[6] = Fuli_MonthlySign_Date_6_Today;
	g_Fuli_MonthlySign_TodayImage[7] = Fuli_MonthlySign_Date_7_Today;
	g_Fuli_MonthlySign_TodayImage[8] = Fuli_MonthlySign_Date_8_Today;
	g_Fuli_MonthlySign_TodayImage[9] = Fuli_MonthlySign_Date_9_Today;
	g_Fuli_MonthlySign_TodayImage[10] = Fuli_MonthlySign_Date_10_Today;
	g_Fuli_MonthlySign_TodayImage[11] = Fuli_MonthlySign_Date_11_Today;
	g_Fuli_MonthlySign_TodayImage[12] = Fuli_MonthlySign_Date_12_Today;
	g_Fuli_MonthlySign_TodayImage[13] = Fuli_MonthlySign_Date_13_Today;
	g_Fuli_MonthlySign_TodayImage[14] = Fuli_MonthlySign_Date_14_Today;
	g_Fuli_MonthlySign_TodayImage[15] = Fuli_MonthlySign_Date_15_Today;
	g_Fuli_MonthlySign_TodayImage[16] = Fuli_MonthlySign_Date_16_Today;
	g_Fuli_MonthlySign_TodayImage[17] = Fuli_MonthlySign_Date_17_Today;
	g_Fuli_MonthlySign_TodayImage[18] = Fuli_MonthlySign_Date_18_Today;
	g_Fuli_MonthlySign_TodayImage[19] = Fuli_MonthlySign_Date_19_Today;
	g_Fuli_MonthlySign_TodayImage[20] = Fuli_MonthlySign_Date_20_Today;
	g_Fuli_MonthlySign_TodayImage[21] = Fuli_MonthlySign_Date_21_Today;
	g_Fuli_MonthlySign_TodayImage[22] = Fuli_MonthlySign_Date_22_Today;
	g_Fuli_MonthlySign_TodayImage[23] = Fuli_MonthlySign_Date_23_Today;
	g_Fuli_MonthlySign_TodayImage[24] = Fuli_MonthlySign_Date_24_Today;
	g_Fuli_MonthlySign_TodayImage[25] = Fuli_MonthlySign_Date_25_Today;
	g_Fuli_MonthlySign_TodayImage[26] = Fuli_MonthlySign_Date_26_Today;
	g_Fuli_MonthlySign_TodayImage[27] = Fuli_MonthlySign_Date_27_Today;
	g_Fuli_MonthlySign_TodayImage[28] = Fuli_MonthlySign_Date_28_Today;
	g_Fuli_MonthlySign_TodayImage[29] = Fuli_MonthlySign_Date_29_Today;
	g_Fuli_MonthlySign_TodayImage[30] = Fuli_MonthlySign_Date_30_Today;
	g_Fuli_MonthlySign_TodayImage[31] = Fuli_MonthlySign_Date_31_Today;

	g_Fuli_MonthlySign_HideButton[29] = Fuli_MonthlySign_Date_29;
	g_Fuli_MonthlySign_HideButton[30] = Fuli_MonthlySign_Date_30;
	g_Fuli_MonthlySign_HideButton[31] = Fuli_MonthlySign_Date_31;

	g_Fuli_MonthlySign_Figure[0] = "set:Sign image:Signgreen_0";
	g_Fuli_MonthlySign_Figure[1] = "set:Sign image:Signgreen_1";
	g_Fuli_MonthlySign_Figure[2] = "set:Sign image:Signgreen_2";
	g_Fuli_MonthlySign_Figure[3] = "set:Sign image:Signgreen_3";
	g_Fuli_MonthlySign_Figure[4] = "set:Sign image:Signgreen_4";
	g_Fuli_MonthlySign_Figure[5] = "set:Sign image:Signgreen_5";
	g_Fuli_MonthlySign_Figure[6] = "set:Sign image:Signgreen_6";
	g_Fuli_MonthlySign_Figure[7] = "set:Sign image:Signgreen_7";
	g_Fuli_MonthlySign_Figure[8] = "set:Sign image:Signgreen_8";
	g_Fuli_MonthlySign_Figure[9] = "set:Sign image:Signgreen_9";

	g_Fuli_MonthlySign_GiftSign[1] = Fuli_MonthlySign_Gift_1;
	g_Fuli_MonthlySign_GiftSign[2] = Fuli_MonthlySign_Gift_2;
	g_Fuli_MonthlySign_GiftSign[3] = Fuli_MonthlySign_Gift_3;
	g_Fuli_MonthlySign_GiftSign[4] = Fuli_MonthlySign_Gift_4;
	g_Fuli_MonthlySign_GiftSign[5] = Fuli_MonthlySign_Gift_5;

	g_Fuli_MonthlySign_PrizeItemList[1] = Fuli_MonthlySign_Item1;
	g_Fuli_MonthlySign_PrizeItemList[2] = Fuli_MonthlySign_Item2;
	g_Fuli_MonthlySign_PrizeItemList[3] = Fuli_MonthlySign_Item3;
	g_Fuli_MonthlySign_PrizeItemList[4] = Fuli_MonthlySign_Item4;
	
	g_Fuli_MonthlySign_Item_Num[1] = Fuli_MonthlySign_Item1_Num;
	g_Fuli_MonthlySign_Item_Num[2] = Fuli_MonthlySign_Item2_Num;
	g_Fuli_MonthlySign_Item_Num[3] = Fuli_MonthlySign_Item3_Num;
	g_Fuli_MonthlySign_Item_Num[4] = Fuli_MonthlySign_Item4_Num;

		-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_Frame_UnifiedXPosition	= Fuli_MonthlySign_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition	= Fuli_MonthlySign_Frame:GetProperty("UnifiedYPosition");
	
	g_ButtonPos[1].x	= Fuli_MonthlySign_Button3:GetProperty("UnifiedXPosition");
	g_ButtonPos[1].y	= Fuli_MonthlySign_Button3:GetProperty("UnifiedYPosition");
	g_ButtonPos[1].tipx	= Fuli_MonthlySign_Button3tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[1].tipy	= Fuli_MonthlySign_Button3tips:GetProperty("UnifiedYPosition");
		
	-- g_ButtonPos[2].x	= Fuli_MonthlySign_Button4:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[2].y	= Fuli_MonthlySign_Button4:GetProperty("UnifiedYPosition");
	-- g_ButtonPos[2].tipx	= Fuli_MonthlySign_Button4tips:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[2].tipy	= Fuli_MonthlySign_Button4tips:GetProperty("UnifiedYPosition");
	
	-- g_ButtonPos[3].x	= Fuli_MonthlySign_Button6:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[3].y	= Fuli_MonthlySign_Button6:GetProperty("UnifiedYPosition");
	-- g_ButtonPos[3].tipx	= Fuli_MonthlySign_Button6tips:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[3].tipy	= Fuli_MonthlySign_Button6tips:GetProperty("UnifiedYPosition");
	
	-- g_ButtonPos[4].x	= Fuli_MonthlySign_Button5:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[4].y	= Fuli_MonthlySign_Button5:GetProperty("UnifiedYPosition");
	-- g_ButtonPos[4].tipx	= Fuli_MonthlySign_Button5tips:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[4].tipy	= Fuli_MonthlySign_Button5tips:GetProperty("UnifiedYPosition");
	
	-- g_ButtonPos[5].x	= Fuli_MonthlySign_Button7:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[5].y	= Fuli_MonthlySign_Button7:GetProperty("UnifiedYPosition");
	-- g_ButtonPos[5].tipx	= Fuli_MonthlySign_Button7tips:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[5].tipy	= Fuli_MonthlySign_Button7tips:GetProperty("UnifiedYPosition");
	
	-- g_ButtonPos[6].x	= Fuli_MonthlySign_Button8:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[6].y	= Fuli_MonthlySign_Button8:GetProperty("UnifiedYPosition");
	-- g_ButtonPos[6].tipx	= Fuli_MonthlySign_Button8tips:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[6].tipy	= Fuli_MonthlySign_Button8tips:GetProperty("UnifiedYPosition");
	
	-- g_ButtonPos[7].x	= Fuli_MonthlySign_Button9:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[7].y	= Fuli_MonthlySign_Button9:GetProperty("UnifiedYPosition");
	-- g_ButtonPos[7].tipx	= Fuli_MonthlySign_Button9tips:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[7].tipy	= Fuli_MonthlySign_Button9tips:GetProperty("UnifiedYPosition");
	
	
	Fuli_MonthlySign_YuanbaoCheck:Hide();
	Fuli_MonthlySign_YuanbaoText:Hide();
	Fuli_MonthlySign_Date_ReSign:SetText("Toàn bµ b± ký");

end

function Fuli_MonthlySign_OnShown()
	--näy sinh cái m¾i phøc vø khí th¶i gian
	--AskServerTimeAgain();
	Fuli_MonthlySign_DragTitle:SetText("#gFF0FA0[Tân Thiên Long Bát Bµ Online] ðánh d¤u phúc lþi")
	
	--g_ButtonPos bên trong hß¾ng dçn tra cÑu
	local nJieRi 				= 2
	local nSalaryTask 		 = 3
	local nShaoDang 		= 4
	local nOneDay 			= 5
	local nHuiGui 			= 6
	local nSuperSave		= 7
		
		-- vai di­n sáng tÕo ngày
	if ( nCharCreateDate < CreateDate ) or ( g_bIsNewServerGiftsForLevelUpValid == 1 ) then
		Fuli_MonthlySign_Button3 : Hide();
		
		nJieRi = nJieRi-1
		nSalaryTask = nSalaryTask - 1
		nShaoDang = nShaoDang-1
		nOneDay = nOneDay-1
		nHuiGui   = nHuiGui - 1
		nSuperSave = nSuperSave -1
	--	return
	else
		Fuli_MonthlySign_Button3 : Hide();
			
	end	

	-- local nLevel = Player:GetData("LEVEL")
	-- if ( nLevel < 35 ) then
		-- Fuli_MonthlySign_Button6:Hide()
		-- nSalaryTask = -1
		-- nShaoDang = nShaoDang-1
		-- nOneDay = nOneDay-1
		-- nHuiGui   = nHuiGui - 1
		-- nSuperSave = nSuperSave -1
	-- else
		-- Fuli_MonthlySign_Button6:Show()
	-- end
	
	-- Fuli_MonthlySign_Button5:Show()
	-- if ( nLevel < 60 ) then
		-- Fuli_MonthlySign_Button5:Hide()
		-- nShaoDang = -1
		-- nOneDay = nOneDay-1
		-- nHuiGui   = nHuiGui - 1
		-- nSuperSave = nSuperSave -1
	-- end

	
	-- if DataPool: Lua_GetUpdateTipsFlag(2) == 1 then -- tr· v« hào l­
		-- Fuli_MonthlySign_Button8 : Show()
	-- elseif DataPool:Lua_GetUpdateTipsFlag( 2 ) == 0 then
		-- Fuli_MonthlySign_Button8 : Hide()
		-- nHuiGui   = - 1
		-- nSuperSave = nSuperSave -1
	-- end

	--if DataPool:Lua_GetUpdateTipsFlag( 3 ) == 1 then --
	--	Fuli_MonthlySign_Button9 : Show()
	--elseif DataPool:Lua_GetUpdateTipsFlag( 3 ) == 0 then
		-- Fuli_MonthlySign_Button9 : Hide()
		-- nSuperSaveUp =-1; 
	--end
	
	
	-- Fuli_MonthlySign_Button4:SetProperty("UnifiedXPosition", g_ButtonPos[nJieRi].x);
	-- Fuli_MonthlySign_Button4:SetProperty("UnifiedYPosition", g_ButtonPos[nJieRi].y);
	-- Fuli_MonthlySign_Button4tips:SetProperty("UnifiedXPosition", g_ButtonPos[nJieRi].tipx);
	-- Fuli_MonthlySign_Button4tips:SetProperty("UnifiedYPosition", g_ButtonPos[nJieRi].tipy);
	
	-- if nSalaryTask ~= -1 then
		-- Fuli_MonthlySign_Button6:SetProperty("UnifiedXPosition", g_ButtonPos[nSalaryTask].x);
		-- Fuli_MonthlySign_Button6:SetProperty("UnifiedYPosition", g_ButtonPos[nSalaryTask].y);
		-- Fuli_MonthlySign_Button6tips:SetProperty("UnifiedXPosition", g_ButtonPos[nSalaryTask].tipx);
		-- Fuli_MonthlySign_Button6tips:SetProperty("UnifiedYPosition", g_ButtonPos[nSalaryTask].tipy);
	-- end
	
	-- if nShaoDang ~= -1 then
		-- Fuli_MonthlySign_Button5:SetProperty("UnifiedXPosition", g_ButtonPos[nShaoDang].x);
		-- Fuli_MonthlySign_Button5:SetProperty("UnifiedYPosition", g_ButtonPos[nShaoDang].y);
		-- Fuli_MonthlySign_Button5tips:SetProperty("UnifiedXPosition", g_ButtonPos[nShaoDang].tipx);
		-- Fuli_MonthlySign_Button5tips:SetProperty("UnifiedYPosition", g_ButtonPos[nShaoDang].tipy);
		
	-- end
	
	-- if nOneDay ~= -1 then
		-- Fuli_MonthlySign_Button7:SetProperty("UnifiedXPosition", g_ButtonPos[nOneDay].x);
		-- Fuli_MonthlySign_Button7:SetProperty("UnifiedYPosition", g_ButtonPos[nOneDay].y);
		-- Fuli_MonthlySign_Button7tips:SetProperty("UnifiedXPosition", g_ButtonPos[nOneDay].tipx);
		-- Fuli_MonthlySign_Button7tips:SetProperty("UnifiedYPosition", g_ButtonPos[nOneDay].tipy);
		
	-- end
	
	-- if nHuiGui ~= -1 then
		-- Fuli_MonthlySign_Button8:SetProperty("UnifiedXPosition", g_ButtonPos[nHuiGui].x);
		-- Fuli_MonthlySign_Button8:SetProperty("UnifiedYPosition", g_ButtonPos[nHuiGui].y);
		-- Fuli_MonthlySign_Button8tips:SetProperty("UnifiedXPosition", g_ButtonPos[nHuiGui].tipx);
		-- Fuli_MonthlySign_Button8tips:SetProperty("UnifiedYPosition", g_ButtonPos[nHuiGui].tipy);
	-- end
	
	
	-- if nSuperSave ~= -1 then
		-- Fuli_MonthlySign_Button9:SetProperty("UnifiedXPosition", g_ButtonPos[nSuperSave].x);
		-- Fuli_MonthlySign_Button9:SetProperty("UnifiedYPosition", g_ButtonPos[nSuperSave].y);
		-- Fuli_MonthlySign_Button9tips:SetProperty("UnifiedXPosition", g_ButtonPos[nSuperSave].tipx);
		-- Fuli_MonthlySign_Button9tips:SetProperty("UnifiedYPosition", g_ButtonPos[nSuperSave].tipy);
	-- end
	
	if g_Fuli_MonthlySign_curMonth < 1 or g_Fuli_MonthlySign_curMonth > 12 then
		return
	end

	if g_Fuli_MonthlySign_daycount < 28 or g_Fuli_MonthlySign_daycount > 31 then
		return
	end
	Fuli_MonthlySign_Month_Number:SetProperty("Image", g_Fuli_MonthlySign_Month[g_Fuli_MonthlySign_curMonth]);
	Fuli_MonthlySign_Explain1:SetText("#{MYQD_150513_05}")
	local check  = 1
	if(check>=1)then
		Fuli_MonthlySign_YuanbaoCheck:SetCheck(0);
	else
		Fuli_MonthlySign_YuanbaoCheck:SetCheck(1);
	end

	local curDay = math.mod(g_Fuli_MonthlySign_curDay, 100);
	g_Fuli_MonthlySign_SignCount = 0;

	local canResign = 0;
	for i=1,  g_Fuli_MonthlySign_daycount do
		g_Fuli_MonthlySign_TodayImage[i]:Hide();
		g_Fuli_MonthlySign_Mark[i]:Hide();
		g_Fuli_MonthlySign_DateButton[i]:Hide();
		if i <= curDay then
			if i  == curDay then
				g_Fuli_MonthlySign_TodayImage[i]:Show();
			end
			local signflag = DataPool:Lua_GetBinaryData(i-1 );
			if signflag == 1 then --?????
				g_Fuli_MonthlySign_SignCount=g_Fuli_MonthlySign_SignCount+1;
				g_Fuli_MonthlySign_Mark[i]:Show();
			else  --?????
				if i < curDay then
					canResign = 1;
					g_Fuli_MonthlySign_DateButton[i]:Show();
				end
			end
		end
	end

	for i=g_Fuli_MonthlySign_daycount+1, 31 do
		g_Fuli_MonthlySign_HideButton[i]:Hide();
	end

	local ubit = math.floor( g_Fuli_MonthlySign_SignCount/10);
	local lbit = math.mod(g_Fuli_MonthlySign_SignCount, 10);
	if ubit == 0 then
		Fuli_MonthlySign_Date_Number1:SetProperty("Image", "");
	else
		Fuli_MonthlySign_Date_Number1:SetProperty("Image", g_Fuli_MonthlySign_Figure[ubit] );
	end
	Fuli_MonthlySign_Date_Number2:SetProperty("Image", g_Fuli_MonthlySign_Figure[lbit] );

	--hôm nay ðánh d¤u cái nút
	local todayflag = DataPool:Lua_GetBinaryData( curDay-1 );
	if todayflag == 1 then
	           --cái nút trí bøi
		Fuli_MonthlySign_Date_Sign:Disable();
		--thiªt trí cái nút vån bän"ðã ðánh d¤u"
		Fuli_MonthlySign_Date_Sign:SetText("#{MYQD_150513_06}")
		--hüy bö ðµng bÑc tranh lóe ra
		Fuli_MonthlySign_Date_Sign_Animate:Play(false)
		TodaySIGNFlag = 1
	else
	          --cái nút có sÇn
		Fuli_MonthlySign_Date_Sign:Enable();
		--thiªt trí cái nút vån bän"hôm nay ðánh d¤u"
		Fuli_MonthlySign_Date_Sign:SetText("#{MYQD_150513_09}")
		--bi¬u hi®n ðµng bÑc tranh lóe ra
		Fuli_MonthlySign_Date_Sign_Animate:Play(true)
		TodaySIGNFlag = 0
	end

	--b± ký cái nút
	if canResign == 1 then
		Fuli_MonthlySign_Date_ReSign:Enable();
	else
		Fuli_MonthlySign_Date_ReSign:Disable();
	end

	local PrizeButton = 0;
	for i=1, 5 do
		if g_Fuli_MonthlySign_SignCount >= g_Fuli_MonthlySign_SignDay[i] and DataPool:GetPrizeFlag(i) == 0 then
			PrizeButton = i;
		end
	end
	if PrizeButton ~= 0 then
		g_Fuli_MonthlySign_curDayButton = PrizeButton
	end
	Fuli_MonthlySign_SignCountClicked(g_Fuli_MonthlySign_curDayButton);

	Fuli_MonthlySign_Button1:SetCheck(1)
	Fuli_MonthlySign_Button2:SetCheck(0)
	Fuli_MonthlySign_Button3:SetCheck(0)
	-- Fuli_MonthlySign_Button4:SetCheck(0)
	-- Fuli_MonthlySign_Button5:SetCheck(0)
	-- Fuli_MonthlySign_Button6:SetCheck(0)
	-- Fuli_MonthlySign_Button7:SetCheck(0)
	-- Fuli_MonthlySign_Button8:SetCheck(0)
	-- Fuli_MonthlySign_Button9:SetCheck(0)
	
	Fuli_MonthlySign_Refresh_ButtonTips()
--PushDebugMessage("MonthlySign")
	this:Show();
end

function Fuli_MonthlySign_UpdatePrizeItem(nIndex)
	
	local itemlist = g_Fuli_MonthlySign_ItemInfo[nIndex];
	for i = 1, 4 do
		g_Fuli_MonthlySign_PrizeItemList[i]:SetActionItem(-1)
		g_Fuli_MonthlySign_Item_Num[i]:SetText("")
	end
    local cnt = table.getn(itemlist)
	for i = 1, cnt do
		if i <= cnt then
			local theAction = DataPool:CreateActionItemForShow(itemlist[i].awardid,itemlist[i].num)
			if theAction:GetID() ~= 0 then
				g_Fuli_MonthlySign_PrizeItemList[i]:Show();
				g_Fuli_MonthlySign_PrizeItemList[i]:Enable();
				g_Fuli_MonthlySign_PrizeItemList[i]:SetActionItem(theAction:GetID())
			end
		else
			g_Fuli_MonthlySign_PrizeItemList[i]:Hide();
		end
	end
end
--hôm nay ðánh d¤u cái nút
function Fuli_MonthlySign_DateSignClicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("CheckTodaySign")
		Set_XSCRIPT_ScriptID(891106)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function Fuli_MonthlySign_DateResignClicked(nIndex)
	if nIndex == nil then
		return
	end

	if nIndex < 1 then
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("CheckResign")
		Set_XSCRIPT_ScriptID(891106)
		Set_XSCRIPT_Parameter(0,nIndex)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end
function Fuli_MonthlySign_AutoResign()
	local curDay = g_Fuli_MonthlySign_curDay;
	for i=1, curDay-1 do
		local signflag =  DataPool:Lua_GetBinaryData( i-1 );
		if signflag == 0 then
			Fuli_MonthlySign_DateResignClicked(i)
			break;
		end
	end
end

function Fuli_MonthlySign_SignCountClicked(nIndex)
	if nIndex == nil then
		return
	end

	if nIndex < 1  or nIndex > 5 then
		return
	end

	g_Fuli_MonthlySign_curDayButton = nIndex;

	g_Fuli_MonthlySign_GiftSign[nIndex]:SetProperty("Selected", "True")
	
	if Fuli_MonthlySign_Normal ~= nil then
		if g_Fuli_MonthlySign_SignCount >= g_Fuli_MonthlySign_SignDay[nIndex] then
			if DataPool:GetPrizeFlag(nIndex) == 1 then --???
				Fuli_MonthlySign_Item_Pick:SetProperty("DisabledImage", "set:ServerNewUI2 image:ServerNewUI_LQ_Disable")
				Fuli_MonthlySign_Item_Pick:Disable();
			else
				Fuli_MonthlySign_Item_Pick:Enable();
			end
		else
			Fuli_MonthlySign_Item_Pick:SetProperty("DisabledImage", "set:ServerNewUI2 image:ServerNewUI_LQ_WDC")
			Fuli_MonthlySign_Item_Pick:Disable();
		end
	end
	if Fuli_MonthlySign_Summer ~= nil then
			if g_Fuli_MonthlySign_SignCount >= g_Fuli_MonthlySign_SignDay[nIndex] then
				if DataPool:GetPrizeFlag(nIndex) == 1 then --???
					Fuli_MonthlySign_Item_Pick:SetProperty("DisabledImage", "set:CommonFrame31 image:SignSummerButton_Yilingqu")
					Fuli_MonthlySign_Item_Pick:Disable();
				else
					Fuli_MonthlySign_Item_Pick:Enable();
				end
			else
				Fuli_MonthlySign_Item_Pick:SetProperty("DisabledImage", "set:CommonFrame31 image:SignSummerButton_Weidacheng")
				Fuli_MonthlySign_Item_Pick:Disable();
			end		
	end
	if Fuli_MonthlySign_Red ~= nil then
		 if g_Fuli_MonthlySign_SignCount >= g_Fuli_MonthlySign_SignDay[nIndex] then
			if DataPool:GetPrizeFlag(nIndex) == 1 then --???
				Fuli_MonthlySign_Item_Pick:SetProperty("DisabledImage", "set:Button24 image:SignSPButton_Yilingqu")
				Fuli_MonthlySign_Item_Pick:Disable();
			else
				Fuli_MonthlySign_Item_Pick:Enable();
			end
		else
			Fuli_MonthlySign_Item_Pick:SetProperty("DisabledImage", "set:Button24 image:SignSPButton_Weidacheng")
			Fuli_MonthlySign_Item_Pick:Disable();
		end
	end 
	

	Fuli_MonthlySign_UpdatePrizeItem(nIndex);


end
function Fuli_MonthlySign_YuanbaoConfirm()

end
function Fuli_MonthlySign_GetPrize()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("GetPrize")
		Set_XSCRIPT_ScriptID(891106)
		Set_XSCRIPT_Parameter(0,g_Fuli_MonthlySign_curDayButton)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end
--================================================
-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Fuli_MonthlySign_ResetPos()
	Fuli_MonthlySign_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	Fuli_MonthlySign_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end

function Fuli_MonthlySign_SetLastPos()
	local SelfFuliUnionIPos = Variable:GetVariable("SelfFuliUIPos")
	if( SelfFuliUnionIPos ~= nil) then
	    Fuli_MonthlySign_Frame:SetProperty("UnifiedPosition", SelfFuliUnionIPos )
	end
end

function Fuli_MonthlySign_OnClosed()
	this:Hide();
end

function Lua_OpenFuliPage(nIndex)
	if nIndex == 1 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("XYJCall");
			Set_XSCRIPT_ScriptID(990000);
			Set_XSCRIPT_Parameter(0,3);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	elseif nIndex == 2 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("XYJCall");
			Set_XSCRIPT_ScriptID(990000);
			Set_XSCRIPT_Parameter(0,35);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	elseif nIndex == 3 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("XYJCall");
			Set_XSCRIPT_ScriptID(990000);
			Set_XSCRIPT_Parameter(0,36);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	elseif nIndex == 4 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("AskOpenZhanLin");
			Set_XSCRIPT_ScriptID(790029);
			Set_XSCRIPT_Parameter(0,56);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	elseif nIndex == 5 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("XYJCall");
			Set_XSCRIPT_ScriptID(990000);
			Set_XSCRIPT_Parameter(0,37);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	elseif nIndex == 6 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("XYJCall");
			Set_XSCRIPT_ScriptID(990000);
			Set_XSCRIPT_Parameter(0,38);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	elseif nIndex == 7 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("XYJCall");
			Set_XSCRIPT_ScriptID(990000);
			Set_XSCRIPT_Parameter(0,39);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	elseif nIndex == 8 then	
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("AskOpenZhanLin");
			Set_XSCRIPT_ScriptID(790029);
			Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
	end
end

function Lua_CheckFuliRedPoint(nIndex)
	return 0
end

function Fuli_MonthlySign_Button1_Click()
	-- Lua_OpenFuliPage(1)
end

function Fuli_MonthlySign_Button2_Click()
	local nLevel = Player:GetData("LEVEL")
	if ( nLevel < 15 ) then
		PushDebugMessage("#{FLRK_160608_10}")
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnOpenChaoZhiFanKui" )
		Set_XSCRIPT_ScriptID( 890928)
		Set_XSCRIPT_Parameter( 0, 1 )
		Set_XSCRIPT_ParamCount( 1 )
	Send_XSCRIPT()
	Variable:SetVariable("SelfFuliUIPos", Fuli_MonthlySign_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_MonthlySign_Button3_Click()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "ToUi" )
		Set_XSCRIPT_ScriptID( 890890)
		Set_XSCRIPT_ParamCount( 0 )
	Send_XSCRIPT()
	this:Hide();
	Variable:SetVariable("SelfFuliUIPos", Fuli_MonthlySign_Frame:GetProperty("UnifiedPosition"), 1)
end

-- function Fuli_MonthlySign_Button4_Click()-- ngày hµi phúc lþi
	-- Lua_OpenFuliPage(4)
	-- Variable:SetVariable("SelfFuliUIPos", Fuli_MonthlySign_Frame:GetProperty("UnifiedPosition"), 1)
	-- this:Hide()
-- end

-- function Fuli_MonthlySign_Button5_Click()
	-- local nLevel = Player:GetData("LEVEL");
	-- if ( nLevel < 60 ) then
		-- PushDebugMessage("#{JFRW_170217_4}")
		-- return
	-- end
	
	-- Lua_OpenFuliPage(5)
	-- Variable:SetVariable("SelfFuliUIPos", Fuli_MonthlySign_Frame:GetProperty("UnifiedPosition"), 1) 
-- end

-- function Fuli_MonthlySign_Button6_Click()
	-- local nLevel = Player:GetData("LEVEL")
	-- if ( nLevel < 35 ) then
		-- return
	-- end
	-- Lua_OpenFuliPage(6)
	-- Variable:SetVariable("SelfFuliUIPos", Fuli_MonthlySign_Frame:GetProperty("UnifiedPosition"), 1)
-- end

-- function Fuli_MonthlySign_Button7_Click()
	-- local nLevel = Player:GetData("LEVEL")
	-- if ( nLevel < 15 ) then
		-- PushDebugMessage("#{MRLB_170623_03}")
		-- return
	-- end
    -- Lua_OpenFuliPage(7)
	-- Variable:SetVariable("SelfFuliUIPos", Fuli_MonthlySign_Frame:GetProperty("UnifiedPosition"), 1)
-- end

-- function Fuli_MonthlySign_Button4_Click()
	-- Lua_OpenFuliPage(4)
	-- Variable:SetVariable("SelfFuliUIPos", Fuli_MonthlySign_Frame:GetProperty("UnifiedPosition"), 1)
-- end

-- function Fuli_MonthlySign_Button9_Click()
	-- Lua_OpenFuliPage(9)
	-- Variable:SetVariable("SelfFuliUIPos", Fuli_MonthlySign_Frame:GetProperty("UnifiedPosition"), 1)
-- end
function Fuli_MonthlySign_Refresh_ButtonTips()

	-- ð±i m¾i ti¬u ði¬m ðö
	-- if Lua_CheckFuliRedPoint(7) == 1 then
		-- Fuli_MonthlySign_Button7tips : Show()
	-- else
		-- Fuli_MonthlySign_Button7tips : Hide()
	-- end

	-- tr· v« häo l­
	-- if Lua_CheckFuliRedPoint(4) == 1 then
		-- Fuli_MonthlySign_Button4tips : Show()
	-- else
		-- Fuli_MonthlySign_Button4tips : Hide()
	-- end
	
	if Lua_CheckFuliRedPoint(1) == 1 then
		Fuli_MonthlySign_Button1tips : Show()
    else
		Fuli_MonthlySign_Button1tips : Hide()
	end

	if Lua_CheckFuliRedPoint(2) == 1 then
		Fuli_MonthlySign_Button2tips : Show()
	else
		Fuli_MonthlySign_Button2tips : Hide()
	end

	if Lua_CheckFuliRedPoint(3) == 1 then
		Fuli_MonthlySign_Button3tips : Show()
	else
		Fuli_MonthlySign_Button3tips : Hide()
	end

	
	-- if Lua_CheckFuliRedPoint(4) == 1 then
		-- Fuli_MonthlySign_Button4tips : Show()
	-- else
		-- Fuli_MonthlySign_Button4tips : Hide()
	-- end
	
	-- if Lua_CheckFuliRedPoint(5) == 1 then
		-- Fuli_MonthlySign_Button5tips : Show()
	-- else
		-- Fuli_MonthlySign_Button5tips : Hide()
	-- end
	
	-- Fuli_MonthlySign_Button6tips : Hide()	
	
	-- if Lua_CheckFuliRedPoint(9) == 1 then
		-- Fuli_MonthlySign_Button9tips : Show()
	-- else
		-- Fuli_MonthlySign_Button9tips : Hide()
	-- end
	
end
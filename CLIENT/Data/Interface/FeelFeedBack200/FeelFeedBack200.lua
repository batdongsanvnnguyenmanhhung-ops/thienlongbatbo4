--!!!reloadscript =FeelFeedBack200
local g_FeelFeedBack200_Frame_UnifiedPosition;

local g_FeelFeedBack200_7DayShowTimes =0;
local g_FeelFeedBack200_7DayButtom ={};
local g_FeelFeedBack200_MD_Date = 0
local g_FeelFeedBack200_MF_Date = 0
local g_FeelFeedBack200_MD_LastDay = 0


-- 1	10124270 	Vân Noãn Phß½ng Hoa 15 Thiên
-- 2	30900045 	Thiên Canh Cß¶ng Hóa Lµ
-- 3	10141818 	Thanh lân bÕch trÕch 15 Thiên
-- 4	30503133 	Thiên Tôi Th¥n Ng÷c *3
-- 5	20310168 	Kim Tàm Ti *20
-- 6	30700241 	Xoay chuy¬n tr¶i ð¤t th¥n thÕch *3
-- 7	50313004 	H°ng Bäo ThÕch (C¤p 3)

-- 1	20502003	Bí Ngân C¤p 3
-- 2	30502002	Cao C¤p Cån C¯t Ðan *3
-- 3	20501003	Miên B¯ C¤p 3
-- 4	30008048	Kim Cß½ng Töa
-- 5	20502003	Bí Ngân C¤p 3
-- 6	20310116	Linh Thú Tinh Phách *2
-- 7	20501003	Miên B¯ C¤p 3

local g_FeelFeedBack200_PrizeList =
{
	[1] ={
			[1]={ItemID = 38002218, num = 1, needbind =1,},		-- ?????????3?1,15??	1	38002218
			[2]={ItemID = 30501361, num = 3, needbind =1,},		-- ???	3	30501361?	?
			[3]={ItemID = 38000060, num = 1, needbind =1,},		-- 100????	1	38000060?	?
			},
	[2] ={
			[1]={ItemID = 30900045, num = 1, needbind =1,},		-- ?????	1	30900045?	
			[2]={ItemID = 30502002, num = 3, needbind =1,},		-- ?????	3	30502002?	
			[3]={ItemID = 38000060, num = 1, needbind =1,},		-- 100????	1	38000060?	
			},
	[3] ={
			[1]={ItemID = 38002219, num = 1, needbind =1,},		-- ?????????4?1?	1	38002219?	?
			[2]={ItemID = 30008114, num = 1, needbind =1,},		-- ????	1	30008114?	?
			[3]={ItemID = 38000060, num = 1, needbind =1,},		-- 100????	1	38000060	?
			},
	[4] ={
			[1]={ItemID = 30008048, num = 1, needbind =1,},		-- ???	1	30008048
			[2]={ItemID = 30503133, num = 3, needbind =1,},		-- ????	3	?	30503133
			[3]={ItemID = 38000060, num = 1, needbind =1,},		-- 100????	1	?	38000060?
			},
	[5] ={
			[1]={ItemID = 20310168, num = 20,needbind =1,},		-- ???	20	?	20310168?
			[2]={ItemID = 20310116, num = 2, needbind =1,},		-- ????	2	?	20310116
			[3]={ItemID = 38000060, num = 1, needbind =1,},		-- 100????	1	?	38000060?
			},
	[6] ={
			[1]={ItemID = 20502003, num = 1, needbind =1,},		-- 3???	1	?	20502003?
			[2]={ItemID = 30700241, num = 3, needbind =1,},		-- ????	3	?	30700241
			[3]={ItemID = 38000060, num = 1, needbind =1,},		-- 100????	1	?	38000060
			},
	[7] ={
			-- [1]={ItemID = 38002220, num = 1, needbind =1,},		-- tinh thu¥n tinh thÕch C¤p 3 l­ hÕp (khä lña ch÷n khai ra tinh thu¥n hoàng tinh thÕch C¤p 3, tinh thu¥n lam tinh thÕch C¤p 3, tinh thu¥n h°ng tinh thÕch C¤p 3, tinh thu¥n løc tinh thÕch C¤p 3 trung 1 loÕi)	1	?	38002220
			[1]={ItemID = 50313004, num = 1, needbind =1,},		-- 7	50313004 	????3??
			[2]={ItemID = 20501003, num = 1, needbind =1,},		-- 3???	1	?	20501003?
			[3]={ItemID = 38000060, num = 1, needbind =1,},		-- 100????	1	?	38000060?
			},
};
local g_FeelFeedBack200_PrizeButton = {}
local g_FeelFeedBack200_Click = -1

-- FeelFeedBack200_Left_image	FeelFeedBack200_Right_imageDay	FeelFeedBack200_Right_imageDayItem
-- 1	set:FeelFeedBack03 image:FeelFeedBack_D1Image	set:FeelFeedBack03 image:FeelFeedBack_Number1	set:FeelFeedBack03 image:FeelFeedBack_D1Name
-- 2	set:FeelFeedBack03 image:FeelFeedBack_D2Image	set:FeelFeedBack03 image:FeelFeedBack_Number2	set:FeelFeedBack03 image:FeelFeedBack_D2Name
-- 3	set:FeelFeedBack04 image:FeelFeedBack_D3Image	set:FeelFeedBack04 image:FeelFeedBack_Number3	set:FeelFeedBack04 image:FeelFeedBack_D3Name
-- 4	set:FeelFeedBack04 image:FeelFeedBack_D4Image	set:FeelFeedBack04 image:FeelFeedBack_Number4	set:FeelFeedBack04 image:FeelFeedBack_D4Name
-- 5	set:FeelFeedBack05 image:FeelFeedBack_D5Image	set:FeelFeedBack05 image:FeelFeedBack_Number5	set:FeelFeedBack05 image:FeelFeedBack_D5Name
-- 6	set:FeelFeedBack05 image:FeelFeedBack_D6Image	set:FeelFeedBack05 image:FeelFeedBack_Number6	set:FeelFeedBack05 image:FeelFeedBack_D6Name
-- 7	set:FeelFeedBack06 image:FeelFeedBack_D7Image	set:FeelFeedBack06 image:FeelFeedBack_Number7	set:FeelFeedBack06 image:FeelFeedBack_D7Name

-- con s¯	Tri¬n lãm ð°	Tñ
-- ð® 1 Thiên	XunLong_1	XunLong_Qixi	XunLong_Diewu
-- ð® 2 Thiên	XunLong_2	XunLong_ZhuangbeiBK	XunLong_Zhuangbei
-- ð® 3 Thiên	XunLong_3	XunLong_Mingyu	XunLong_Qianli
-- ð® 4 Thiên	XunLong_4	XunLong_QianghuaBK	XunLong_Qianghua
-- ð® 5 Thiên	XunLong_5	XunLong_Jincansi	XunLong_Diaowen
-- ð® 6 Thiên	XunLong_6	XunLong_Miyin	XunLong_Shougong
-- ð® 7 Thiên	XunLong_7	XunLong_Hongjingshi	XunLong_Baoshi

local g_FeelFeedBack200_7DayImage = {
	[1] ={
				[1]="set:XunLong1 image:XunLong_Qixi",			--FeelFeedBack200_Left_image
				[2]="set:XunLong1 image:XunLong_1",				--FeelFeedBack200_Right_imageDay
				[3]="set:XunLong1 image:XunLong_Diewu",			--FeelFeedBack200_Right_imageDayItem
				[4]="set:Seven image:Seven_day2",
				},
	[2] ={
				[1]="set:XunLong1 image:XunLong_ZhuangbeiBK",
				[2]="set:XunLong1 image:XunLong_2",
				[3]="set:XunLong1 image:XunLong_Zhuangbei",
				[4]="set:Seven image:Seven_day2",				
				},
	[3] ={
				[1]="set:XunLong1 image:XunLong_Mingyu",
				[2]="set:XunLong1 image:XunLong_3",
				[3]="set:XunLong1 image:XunLong_Qianli",
				[4]="set:Seven image:Seven_day3",				
				},
	[4] ={
				[1]="set:XunLong1 image:XunLong_QianghuaBK",
				[2]="set:XunLong1 image:XunLong_4",
				[3]="set:XunLong1 image:XunLong_Qianghua",
				[4]="set:Seven image:Seven_day4",				
				},
	[5] ={
				[1]="set:XunLong1 image:XunLong_Jincansi",
				[2]="set:XunLong1 image:XunLong_5",
				[3]="set:XunLong1 image:XunLong_Diaowen",
				[4]="set:Seven image:Seven_day5",				
				},
	[6] ={
				[1]="set:XunLong1 image:XunLong_Miyin",
				[2]="set:XunLong1 image:XunLong_6",
				[3]="set:XunLong1 image:XunLong_Shougong",
				[4]="set:Seven image:Seven_day6",				
				},
	[7] ={
				[1]="set:XunLong1 image:XunLong_Hongjingshi",
				[2]="set:XunLong1 image:XunLong_7",
				[3]="set:XunLong1 image:XunLong_Baoshi",
				[4]="set:Seven image:Seven_day7",				
				},	
};

--===============================================
-- PreLoad()
--===============================================
function FeelFeedBack200_PreLoad()
	this:RegisterEvent("UI_COMMAND",true)
	this:RegisterEvent("PLAYER_LEAVE_WORLD")		-- ????
	this:RegisterEvent("ADJEST_UI_POS",false)			-- ???????????
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	        -- ??????????
--	this:RegisterEvent("PLAYER_ENTERING_WORLD",true)		-- tiªn vào trò ch½i thª gi¾i
end

--===============================================
-- OnEvent()
--===============================================
function FeelFeedBack200_OnEvent(event)
	if (event == "PLAYER_LEAVE_WORLD") then
		FeelFeedBack200_Close()
	elseif (event == "ADJEST_UI_POS") then
		FeelFeedBack200_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		FeelFeedBack200_On_ResetPos()
--	elseif (event == "PLAYER_ENTERING_WORLD" ) then				-- [Tân phøc sung sß¾ng nguy®t ·thång c¤p t£ng häo l­ &thü hß¾ng siêu giá tr¸ t£ng] mµt l¥n næa thêm täi v§t ph¦m thß·ng cho
--		g_FeelFeedBack200_ShouChong_LoadFirstTime =1;
--		FeelFeedBack200_SheJiaoNew_Request()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 79100502 ) then
		local bShow =  Get_XParam_INT( 0 );
		if bShow == 1 then
			g_FeelFeedBack200_MD_Date =  Get_XParam_INT( 1 );
			g_FeelFeedBack200_MF_Date =  Get_XParam_INT( 2 );
			g_FeelFeedBack200_MD_LastDay = Get_XParam_INT( 3 );
			FeelFeedBack200_7Day_Update()
			local nMDLast = math.mod(g_FeelFeedBack200_MD_LastDay,10000)
			local nMDMonth = math.floor(nMDLast/100)
			local nMDMDay = math.mod(nMDLast,100)
			-- PushDebugMessage(g_FeelFeedBack200_MD_LastDay.." "..nMDMonth.." "..nMDMDay)
			FeelFeedBack200_Text2:SetText( ScriptGlobal_Format("#{XLYXY_210126_53}",nMDMonth,nMDMDay) )
			this:Show()
		elseif this:IsVisible() then
			g_FeelFeedBack200_MD_Date =  Get_XParam_INT( 1 );
			g_FeelFeedBack200_MF_Date =  Get_XParam_INT( 2 );
			FeelFeedBack200_7Day_Update()
		end	
	end
end

--===============================================
-- OnLoad()
--===============================================
function FeelFeedBack200_OnLoad()
	g_FeelFeedBack200_Frame_UnifiedPosition = FeelFeedBack200_Frame:GetProperty("UnifiedPosition")

	g_FeelFeedBack200_7DayButtom[1] ={Button =FeelFeedBack200_Top_day1_Button1 , Done = FeelFeedBack200_Top_day1_done };
	g_FeelFeedBack200_7DayButtom[2] ={Button =FeelFeedBack200_Top_day2_Button1 , Done = FeelFeedBack200_Top_day2_done };
	g_FeelFeedBack200_7DayButtom[3] ={Button =FeelFeedBack200_Top_day3_Button1 , Done = FeelFeedBack200_Top_day3_done };
	g_FeelFeedBack200_7DayButtom[4] ={Button =FeelFeedBack200_Top_day4_Button1 , Done = FeelFeedBack200_Top_day4_done };
	g_FeelFeedBack200_7DayButtom[5] ={Button =FeelFeedBack200_Top_day5_Button1 , Done = FeelFeedBack200_Top_day5_done };
	g_FeelFeedBack200_7DayButtom[6] ={Button =FeelFeedBack200_Top_day6_Button1 , Done = FeelFeedBack200_Top_day6_done };
	g_FeelFeedBack200_7DayButtom[7] ={Button =FeelFeedBack200_Top_day7_Button1 , Done = FeelFeedBack200_Top_day7_done };

	g_FeelFeedBack200_PrizeButton[1] = FeelFeedBack200_Right_ShowA;
	g_FeelFeedBack200_PrizeButton[2] = FeelFeedBack200_Right_ShowB;
	g_FeelFeedBack200_PrizeButton[3] = FeelFeedBack200_Right_ShowC;
end

--===============================================
-- Hide()
--===============================================
function FeelFeedBack200_Hide() 
	FeelFeedBack200_Close()
end

--===============================================
-- Close()
--===============================================
function FeelFeedBack200_Close()
	g_FeelFeedBack200_Click = -1
	for i=1,3 do
		g_FeelFeedBack200_PrizeButton[i]:SetActionItem( -1 );
	end
	this:Hide()
end
--===============================================
-- ResetPos()
--===============================================
function FeelFeedBack200_On_ResetPos()
	FeelFeedBack200_Frame:SetProperty("UnifiedPosition", g_FeelFeedBack200_Frame_UnifiedPosition)
end


--===============================================
-- Mãn Nguy®t cäm ½n H°i quy -begin
--===============================================
function FeelFeedBack200_7Day_Update()
	for i=1,7 do
		g_FeelFeedBack200_7DayButtom[i].Done:Hide()
	end
	local nData1 = g_FeelFeedBack200_MD_Date
	local nData2 = g_FeelFeedBack200_MF_Date
	--vì phòng ng×a 10 bän cû ßu hoá MDcùng MFð°ng bµ, theo serverðoan ð°ng bµ MD
	local nTimes = math.mod(nData1,100)
	for i=1,nTimes do
		g_FeelFeedBack200_7DayButtom[i].Done:Hide()
	end

	local nDate = 1
	for i=1,nTimes do
		if math.mod(nData2,10) == 1 then
			g_FeelFeedBack200_7DayButtom[i].Done:Show()
		end
		nData2 = math.floor(nData2/10)
	end

	if g_FeelFeedBack200_Click == -1 then
		FeelFeedBack200_Click(nTimes)
	else
		FeelFeedBack200_Click(g_FeelFeedBack200_Click)
	end
	
end

function FeelFeedBack200_Click(nIndex)

	if nIndex<1 or nIndex>7 then
		return
	end


	FeelFeedBack200_Left_image:SetProperty( "Image", g_FeelFeedBack200_7DayImage[nIndex][1] )
	FeelFeedBack200_Right_imageDay:SetProperty( "Image", g_FeelFeedBack200_7DayImage[nIndex][2] )
	FeelFeedBack200_Right_imageDayItem:SetProperty( "Image", g_FeelFeedBack200_7DayImage[nIndex][3] )

	for i=1, 7 do
		g_FeelFeedBack200_7DayButtom[i].Button:SetCheck(0)
	end

	g_FeelFeedBack200_Click = nIndex

	--bi¬u hi®n mµt chút thß·ng cho
	for i=1, 3 do
		g_FeelFeedBack200_PrizeButton[i]:SetActionItem( -1 );
	end

	local nCount = table.getn(g_FeelFeedBack200_PrizeList[nIndex])
	for i=1,nCount do
		if 1 == g_FeelFeedBack200_PrizeList[nIndex][i].needbind then
			local theAction = DataPool:CreateBindActionItemForShow(g_FeelFeedBack200_PrizeList[nIndex][i].ItemID, g_FeelFeedBack200_PrizeList[nIndex][i].num)
			if theAction:GetID() ~= 0 then
				g_FeelFeedBack200_PrizeButton[i]:SetActionItem( theAction:GetID() );
			else
				g_FeelFeedBack200_PrizeButton[i]:SetActionItem( -1 );
			end
		else
			local theAction = DataPool:CreateActionItemForShow(g_FeelFeedBack200_PrizeList[nIndex][i].ItemID, g_FeelFeedBack200_PrizeList[nIndex][i].num)
			if theAction:GetID() ~= 0 then
				g_FeelFeedBack200_PrizeButton[i]:SetActionItem( theAction:GetID() );
			else
				g_FeelFeedBack200_PrizeButton[i]:SetActionItem( -1 );
			end
		end

	end

	g_FeelFeedBack200_7DayButtom[nIndex].Button:SetCheck(1)


	--xem mµt chút này trang có phäi hay không có th¬ Tá Khai
	local nData1 = g_FeelFeedBack200_MD_Date
	local nTimes = math.mod(nData1,100)

	if nIndex > nTimes then
		--ð® Xngày khä lînh
		FeelFeedBack200_Right_Button1:Disable()
		FeelFeedBack200_Right_Button1:SetProperty("DisabledImage",g_FeelFeedBack200_7DayImage[nIndex][4])
	else
		--xem có phäi hay không ðã lînh 
		local nData2 = g_FeelFeedBack200_MF_Date
		local nBase = 1
		for i=1,nIndex-1 do
			nBase = nBase * 10
		end

		local nFlag = math.mod(math.floor(nData2/nBase),10)
		if nFlag == 0 then
		--chßa lînh
			FeelFeedBack200_Right_Button1:Enable()
		elseif nFlag == 1 then
		--ðã lînh
			FeelFeedBack200_Right_Button1:Disable()
			FeelFeedBack200_Right_Button1: SetProperty("DisabledImage","set:Seven image:Seven_lingquDis")
		end
	end

end

function FeelFeedBack200_GetPrize()
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("GetPrize");
			Set_XSCRIPT_ScriptID(791005);
			Set_XSCRIPT_Parameter(0,g_FeelFeedBack200_Click)
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
end

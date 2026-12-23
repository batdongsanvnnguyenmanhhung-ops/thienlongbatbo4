--!!!reloadscript =XinShouNew
local g_XinShouNew_Frame_UnifiedPosition;

--các công nång Frame
local g_XinShouNew_Frames =
{
}

--===============================================
-- mµt ðoÕn này là vì ðµng thái bi¬u hi®n Button Tips ---------begin
--===============================================
local g_XinShouNew_Event = {
	[1] = {text="Nhân Ðôi Kinh Nghi®m",  isShow=0,},	 	--?????
	[2] = {text="Quà 7 Ngày",  isShow=0,},	 	--?????
	[3] = {text="Quà 7 Ngày", isShow=0,},  		--?????2023
	[4] = {text="Quà NÕp L¥n Ð¥u", isShow=0,},	 		--?????
	[5] = {text="Quà NÕp L¥n Ð¥u",isShow=0,}, 		--?????2023
	[6] = {text="Quà NÕp Có HÕn", isShow=0,},	 	--??????
	[7] = {text="Thiên Long Hào Hi®p Lµ", isShow=0,},  		--?????
	[8] = {text="NÕp Nh§n Quà L¾n",isShow=0,},  		--?????
	[9] = {text="Tång C¤p Nh§n Quà", isShow=0,},	 		--?????
	[10] = {text="Tång C¤p Nh§n Quà",isShow=0,},		--?????2023
	[11] = {text="Anh Hùng Bách Bäo Nang", isShow=0,},	 		--?????
	[12] = {text="Ngôi Sao May M¡n", isShow=0,},  		--?????
	[13] = {text="Ngôi Sao May M¡n",isShow=0,}, --???????
	[14] = {text="Thiên Long d¡t tay ði",isShow=0,}, 		--?????
	[15] = {text="Thiên Long d¡t tay ði",isShow=0,},		--???????

};

--bên trái Button hþp t§p  thêm này hþp t§p  là b·i vì Vi v« sau bày ra  mu¯n m² cái riêng Button thßþng di
local g_XinShouNew_Button =
{
}
local g_XinShouNew_Tip =
{
}
local g_HaoXialuRed = {}
local g_Button_StateTemp = {1,1,1,1,1,1,1,1,1,1,1,1,1,1,1}  --??? ???  ??
local g_Tips_StateTemp = {0,0,0,0,0,0,0,0,0,0,1}  --??? ???  ??
local g_lastDay = -1
local g_lastMaiDian = -1
--===============================================
-- mµt ðoÕn này là vì ðµng thái bi¬u hi®n Button Tips -----------end
--=============================================== 
local g_EventIndex = -1 --???????
local g_XinShouNew_ButtonCDTime = 1; --??????
local g_XinShouNew_ButtonLastTime = 0;
local g_XinShouNew_LastClickedId = -1; --???????
local g_XinShouNew_EventIndex = -1 --???????
local g_XinShouNew_MD = 1533 			--?????MD ???? YYMMDDHHMM  --MD_XINSHOUCARN_DATE
local g_LevelUp = {551,552,553,554,555,556,557,558,559,560,561,562,563}
local g_SuperSaveUp = {568,569,570,571,572,573,574,575,576,577,578,579,580,581,582,583,584,585,586,587}
local g_BaiBaoBtnState = {605,606,607,608,609,610}
--===============================================
-- thü sung
--===============================================
--thü sung thß·ng cho v§t ph¦m xÑng bi¬u
local g_XinShouNew_ShouChong_Gifts = {
	[1] =   {GiftItemID = 30900132, num = 1,},
	[2] =   {GiftItemID = 38005789, num = 1,},
	[3] =   {GiftItemID = 10155006, num = 1,},
}
--thß·ng cho v§t ph¦m xÑng bi¬u
local g_XinShouNew_ShouChong_GiftsIcons = {

}
local g_XinShouNew_ShouChong_ButtonState =0;
--
local g_XinShouNew_ShouChong_LoadFirstTime =1;

--===============================================
-- thü sung 2023
--===============================================
--thü sung thß·ng cho v§t ph¦m xÑng bi¬u
local g_XinShouNew_ShouChong_Gifts_2023 = {
	[1] = {
		[1] =   {GiftItemID = 30900132, num = 1},
		[2] =   {GiftItemID = 38005789, num = 1},
		[3] =   {GiftItemID = 10155006, num = 1},
	},
	[2] = {
		[1] =   {GiftItemID = 30900132, num = 1},
		[2] =   {GiftItemID = 38005789, num = 1},
		[3] =   {GiftItemID = 38005787, num = 1},
	},
	[3] = {
		[1] =   {GiftItemID = 30900132, num = 1},
		[2] =   {GiftItemID = 38005789, num = 1},
		[3] =   {GiftItemID = 38005787, num = 1},
	},
}
local g_MF_ShouChong_Gifts_2023 = {632,633,634}
local g_XinShouNew_ShouChong_CurGiftLevel_2023 =1;
local g_XinShouNew_ShouChong_CurExch_2023 = 0
--thß·ng cho v§t ph¦m xÑng bi¬u
local g_XinShouNew_ShouChong_GiftsIcons_2023 = {}
local g_XinShouNew_ShouChong_BKImg_2023 = {}
local g_XinShouNew_ShouChong_ButtonState_2023 =0;
--
local g_XinShouNew_ShouChong_LastShow_2023 =0;

--===============================================
-- hÕn khi
--===============================================

--set:ZhizunHaoli","")
local g_XinShouNew_LimitedSaveUp_GiftsImage = {
	[1] = {Set ="ZhizunHaoli" , Image = "ZhizunHaoli_1", },
	[2] = {Set ="ZhizunHaoli" , Image = "ZhizunHaoli_2", },
	[3] = {Set ="ZhizunHaoli" , Image = "ZhizunHaoli_3", },
	[4] = {Set ="ZhizunHaoli" , Image = "ZhizunHaoli_4", },
	[5] = {Set ="ZhizunHaoli" , Image = "ZhizunHaoli_5", },
	[6] = {Set ="ZhizunHaoli" , Image = "ZhizunHaoli_6", },
	[7] = {Set ="ZhizunHaoli" , Image = "ZhizunHaoli_7", },
	[8] = {Set ="ZhizunHaoli" , Image = "ZhizunHaoli_8", },
	[9] = {Set ="XSYNewBK02" , Image = "XSYNewBK_LeiChong_HLicon9", },
	[10] ={Set ="XSYNewBK02" , Image = "XSYNewBK_LeiChong_HLicon10", },
	[11] ={Set ="XSYNewBK02" , Image = "XSYNewBK_LeiChong_HLicon10", },
	[12] ={Set ="XSYNewBK02" , Image = "XSYNewBK_LeiChong_HLicon10", },
	[13] ={Set ="XSYNewBK02" , Image = "XSYNewBK_LeiChong_HLicon10", },
	[14] ={Set ="XSYNewBK02" , Image = "XSYNewBK_LeiChong_HLicon10", },
	[15] ={Set ="XSYNewBK02" , Image = "XSYNewBK_LeiChong_HLicon10", },
	[16] ={Set ="XSYNewBK02" , Image = "XSYNewBK_LeiChong_HLicon10", },
	[17] ={Set ="XSYNewBK02" , Image = "XSYNewBK_LeiChong_HLicon10", },
	[18] ={Set ="XSYNewBK02" , Image = "XSYNewBK_LeiChong_HLicon10", },
	[19] ={Set ="XSYNewBK02" , Image = "XSYNewBK_LeiChong_HLicon10", },
	[20] ={Set ="XSYNewBK02" , Image = "XSYNewBK_LeiChong_HLicon10", },
}
--Button
local g_XinShouNew_LimitedSaveUp_ButtonDone = { 
}
local g_XinShouNew_LimitedSaveUp_GiftsIcons ={
}
local g_XinShouNew_LimitedSaveUp_Button = { 
}
local g_XinShouNew_LimitedSaveUp_Content = {
	[1] ={Content="#{XSJNH_180111_63}",Tips="#{XSJNH_180111_76}",},
	[2] ={Content="#{XSJNH_180111_64}",Tips="#{XSJNH_180111_77}",},
	[3] ={Content="#{XSJNH_180111_65}",Tips="#{XSJNH_180111_78}",},
}
local g_XinShouNew_LimitedSaveUp_ButtonState = {
	[1] =0,
	[2] =0,
	[3] =0,
};
local g_XinShouNew_LimitedSaveUp_GetGiftsCondition =
{
	[1] = { Exch = 40000, Cost = 40000, },
	[2] = { Exch = 80000, Cost = 80000, },
	[3] = { Exch = 200000, Cost = 200000, },
}
local g_XinShouNew_LimitedSaveUp_WDCImage =
{ 
	[2] = {Set ="set:XSYNew01" , Image = "image:XinShouNew_Time_DisabledDay3", },
	[3] = {Set ="set:XSYNew01" , Image = "image:XinShouNew_Time_DisabledDay7", },
}
 
local g_XinShouNew_LimitedSaveUp_Cost =0;
local g_XinShouNew_LimitedSaveUp_Exch =0;
local g_XinShouNew_LimitedSaveUp_RemainTime =0;
local g_XinShouNew_LimitedSaveUp_RemainDay =0;
local g_XinShouNew_LimitedSaveUp_CurSelect =1;
--===============================================
-- sung giá tr¸ siêu giá tr¸ t£ng
--===============================================
local g_XinShouNew_SuperSaveUp_LoadFirstTime = 1
local g_XinShouNew_SuperSaveUp_ScrollbarPosition = 0
--Button
local g_XinShouNew_SuperSaveUp_Buttons = {
}
local g_XinShouNew_SuperSaveUp_ButtonState = {
	[1] =0,
	[2] =0,
	[3] =0,
	[4] =0,
	[5] =0,
	[6] =0,
	[7] =0,
	[8] =0,
	[9] =0,
	[10]=0,
	[11]=0,
	[12]=0,
	[13]=0,
	[14]=0,
	[15]=0,
	[16]=0,
	[17]=0,
	[18]=0,
	[19]=0,
	[20]=0,
};
local g_XinShouNew_SuperSaveUp_GetGiftsCondition =
{
	[1] = { Exch = 0, Cost = 50000, },
	[2] = { Exch = 0, Cost = 250000, },
	[3] = { Exch = 10, Cost = 500000, },
	[4] = { Exch = 30, Cost = 1000000, },
	[5] = { Exch = 50, Cost = 1500000, },
	[6] = { Exch = 70, Cost = 2000000, },
	[7] = { Exch = 100, Cost = 2500000, },
	[8] = { Exch = 700, Cost = 3500000, },
	[9] = { Exch = 1000, Cost = 5000000, },
	[10] ={ Exch = 1300, Cost = 6500000, },
	[11] ={ Exch = 1700, Cost = 8500000, },
	[12] ={ Exch = 2100, Cost = 10500000, },
	[13] ={ Exch = 2500, Cost = 12500000, },
	[14] ={ Exch = 3000, Cost = 15000000, },
	[15] ={ Exch = 3500, Cost = 16500000, },
	[16] ={ Exch = 4000, Cost = 20000000, },
	[17] ={ Exch = 4500, Cost = 22500000, },
	[18] ={ Exch = 5000, Cost = 25000000, },
	[19] ={ Exch = 5500, Cost = 27500000, },
	[20] ={ Exch = 6000, Cost = 30000000, },
}
local g_XinShouNew_SuperSaveUp_Cost =0;
local g_XinShouNew_SuperSaveUp_Exch =0;
local g_XinShouNew_SuperSaveUp_ContentButton = {}
local g_XinShouNew_SuperSaveUp_CurrentSelect = 0;
--

local g_XinShouNew_7DayShowTimes =0;
local g_XinShouNew_7DayButtom ={};
local g_MD_XINSHOU_7DAY_1=534        --?2017Q4?????????7???
local g_MD_XINSHOU_7DAY_2=535        --?2017Q4?????????7???

local g_XinShouNew_7DayPrize_Button = {}
local g_XinShouNew_7DayPrize_Click = 0
local g_XinShouNew_7DayButtonText = {
	[1] = "#{XSJNH_180111_39}",
	[2] = "#{XSJNH_180111_39}",
	[3] = "#{XSJNH_180111_40}",
	[4] = "#{XSJNH_180111_41}",
	[5] = "#{XSJNH_180111_42}",
	[6] = "#{XSJNH_180111_43}",
	[7] = "#{XSJNH_180111_44}",
};
local g_XinShouNew_7DayImage = {
	[1] ={
				[1]="set:XSYNew07 image:XSYNew_7Days_ShowD1",
				[2]="set:XSYNew01 image:XSYNew_7Days_D1",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD1",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay2",
				},
	[2] ={
				[1]="set:XSYNew06 image:XSYNew_7Days_ShowD2",
				[2]="set:XSYNew01 image:XSYNew_7Days_D2",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD2",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay2",				
				},
	[3] ={
				[1]="set:XSYNew06 image:XSYNew_7Days_ShowD3",
				[2]="set:XSYNew01 image:XSYNew_7Days_D3",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD3",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay3",				
				},
	[4] ={
				[1]="set:XSYNew05 image:XSYNew_7Days_ShowD4",
				[2]="set:XSYNew01 image:XSYNew_7Days_D4",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD4",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay4",				
				},
	[5] ={
				[1]="set:XSYNew05 image:XSYNew_7Days_ShowD5",
				[2]="set:XSYNew01 image:XSYNew_7Days_D5",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD5",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay5",				
				},
	[6] ={
				[1]="set:XSYNew04 image:XSYNew_7Days_ShowD6",
				[2]="set:XSYNew01 image:XSYNew_7Days_D6",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD6",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay6",				
				},
	[7] ={
				[1]="set:XSYNew04 image:XSYNew_7Days_ShowD7",
				[2]="set:XSYNew01 image:XSYNew_7Days_D7",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD7",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay7",				
				},	
};


---Tân 7daybegin
local g_XinShouNew_7DayShowTimes_2023 =0;
local g_XinShouNew_7DayButtom_2023 ={};
local g_XinShouNew_7Day_ImgBK_2023 = {}
local g_MD_XINSHOU_7DAY_1_2023=534
local g_MD_XINSHOU_7DAY_2_2023=535
local g_MD_XINSHOU_7DAY_1_2023_Consume1 = 2716
local g_MD_XINSHOU_7DAY_1_2023_Consume2 = 2717
local g_XinShouNew_7Day_CurConsume_2023 = 0
local g_XinShouNew_7Day_CurExch_2023 = 0
local g_MF7DAY_1_2023 = {611,612,613,614,615,616,617}
local g_MF7DAY_2_2023 = {618,619,620,621,622,623,624}
local g_MF7DAY_3_2023 = {625,626,627,628,629,630,631}
local g_XinShouNew_7Day_ConsumeLimit1 = {xf = 40000,dh = 40000}
local g_XinShouNew_7Day_ConsumeLimit2 = {xf = 250000,dh = 250000}

local g_XinShouNew_7DayPrize_Button_2023 = {}
local g_XinShouNew_7DayPrize_Click_2023 = 1
local g_XinShouNew_7DayButtonText_2023 = {
	[1] = "#{XSJNH_180111_39}",
	[2] = "#{XSJNH_180111_39}",
	[3] = "#{XSJNH_180111_40}",
	[4] = "#{XSJNH_180111_41}",
	[5] = "#{XSJNH_180111_42}",
	[6] = "#{XSJNH_180111_43}",
	[7] = "#{XSJNH_180111_44}",
};
local g_XinShouNew_7DayImage_2023 = {
	[1] ={
				[1]="set:XSYNew07 image:XSYNew_7Days_ShowD1",
				[2]="set:XSYNew01 image:XSYNew_7Days_D1",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD1",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay1",
				},
	[2] ={
				[1]="set:XSYNew06 image:XSYNew_7Days_ShowD2",
				[2]="set:XSYNew01 image:XSYNew_7Days_D2",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD2",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay2",				
				},
	[3] ={
				[1]="set:XSYNew06 image:XSYNew_7Days_ShowD3",
				[2]="set:XSYNew01 image:XSYNew_7Days_D3",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD3",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay3",				
				},
	[4] ={
				[1]="set:XSYNew05 image:XSYNew_7Days_ShowD4",
				[2]="set:XSYNew01 image:XSYNew_7Days_D4",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD4",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay4",				
				},
	[5] ={
				[1]="set:XSYNew05 image:XSYNew_7Days_ShowD5",
				[2]="set:XSYNew01 image:XSYNew_7Days_D5",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD5",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay5",				
				},
	[6] ={
				[1]="set:XSYNew04 image:XSYNew_7Days_ShowD6",
				[2]="set:XSYNew01 image:XSYNew_7Days_D6",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD6",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay6",				
				},
	[7] ={
				[1]="set:XSYNew04 image:XSYNew_7Days_ShowD7",
				[2]="set:XSYNew01 image:XSYNew_7Days_D7",
				[3]="set:XSYNew03 image:XSYNew_7Days_ItemD7",
				[4]="set:XSYNew01 image:XinShouNew_Time_DisabledDay7",				
				},	
};

---Tân 7dayend


local g_PlayerLevel = 0
local g_CurConsume = 0
local g_CurExch = 0
--[Tân phøc sung sß¾ng nguy®t ·thång c¤p t£ng häo l­] Begin
local g_XinShouNew_LevelUp_PageIndex = 1;		-- ????????,????:0.???? 1.????
local g_XinShouNew_LevelUp_GetGiftLevel = {		-- ??????
	[1] = 10,[2] = 20,[3] = 30,[4] = 35,[5] = 40,[6] = 45,[7] = 50,[8] = 55,[9] = 60,[10] = 70,[11] = 80,[12] = 90,[13] = 100,[14] = 120,
}

local g_XinShouNew_LevelUpBtnState = {			-- ???????
	[1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 1, [10] = 1, [11] = 1, [12] = 1, [13] = 1,
}

local g_XinShouNew_LevelUpPageState = {			-- ???????
	[1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1, [9] = 2, [10] = 2, [11] = 2, [12] = 2, [13] = 2,
}
--m£t biên thßþng bi¬u hi®n thß·ng cho v§t ph¦m ICONbi¬u
local g_XinShouNew_LevelUp_GiftsIcons = { }
--m£t biên thßþng bi¬u hi®n thß·ng cho v§t ph¦m ICONhæu thßþng s×ng ti¬u ð° tiêu
local g_XinShouNew_LevelUp_GiftsIconsImages = { }

--hay không là l¥n ð¥u tiên thêm täi [thång c¤p t£ng häo l­] m£t biên
local g_XinShouNew_LevelUp_LoadFirstTime = 1

--m£t biên thßþng m²i ðáng thß·ng cho tri¬n lãm khuông
local g_XinShouNew_LevelUp_Frames = { }
--m£t biên [lînh thß·ng cho] cái nút bi¬u
local g_XinShouNew_LevelUp_GetGiftsButtonList = {}
--thß·ng cho v§t ph¦m xÑng bi¬u
local g_XinShouNew_LevelUp_Gifts = {
	[1] = 	{
			{GiftItemID = 30008080, num = 1,},{GiftItemID = 10124178, num = 1,}
		,},
	[2] =	{
			{GiftItemID = 31000006, num = 1,},{GiftItemID = 30607003, num = 1,}
		,},
	[3] =   {
			{GiftItemID = 30008027, num = 1,},{GiftItemID = 30008027, num = 8,},{GiftItemID = 30008027, num = 1,new = 1,}
		,},
	[4] =   {
			{GiftItemID = 30008027, num = 1,},{GiftItemID = 30008027, num = 16,},{GiftItemID = 30008027, num = 2,new = 1,}
		,},
	[5] =   {
			{GiftItemID = 30008027, num = 2,},{GiftItemID = 30008027, num = 1,},{GiftItemID = 30008027, num = 2,new = 1,}
		,},
	[6] =   {
			{GiftItemID = 30008027, num = 1,},{GiftItemID = 30008027, num = 1,},{GiftItemID = 30008027, num = 12,},{GiftItemID = 30008027, num = 2, new = 1,}
		,},
	[7] =	{
			{GiftItemID = 30008027, num = 2,},{GiftItemID = 30008027, num = 24,},{GiftItemID = 30008027, num = 5,new = 1,},
	},
	[8] =	{
			{GiftItemID = 30008027 ,num = 2,},{GiftItemID = 30008027, num = 28,},{GiftItemID = 30008027, num = 2,new = 1,},
	},
	[9] =	{
			{GiftItemID = 30008027 ,num = 2, new = 1,},{GiftItemID = 30008027, num = 2, new = 1,},{GiftItemID = 30008027, num = 5, new = 1,},
	},
	[10] = {
			{GiftItemID = 30008027 ,num = 2, new = 1,},{GiftItemID = 30008027, num = 1, new = 1,},{GiftItemID = 30008027, num = 2, new = 1,},
	},
	[11] = {
			{GiftItemID = 30008027 ,num = 2, new = 1,},{GiftItemID = 30008027, num = 1, new = 1,},{GiftItemID = 30008027, num = 2, new = 1,},
	},
	[12] = {
			{GiftItemID = 30008027 ,num = 2, new = 1,},{GiftItemID = 30008027, num = 1, new = 1,},{GiftItemID = 30008027, num = 1, new = 1,},
	},
	[13] = {
			{GiftItemID = 30008027 ,num = 2, new = 1,},{GiftItemID = 30008027, num = 1, new = 1,},{GiftItemID = 30008027, num = 1, new = 1,},
	},
}
--[Tân phøc sung sß¾ng nguy®t ·thång c¤p t£ng häo l­] End

--2023 Tân [Tân phøc sung sß¾ng nguy®t ·thång c¤p t£ng häo l­] Begin
local g_XinShouNew_LevelUp_TotalEnum_2023 = 13   --???

local g_XinShouNew_LevelUp_LoadFirstTime_2023 = 1
local g_XinShouNew_LevelUp_LoadFirstTime_2025 = 1

local g_XinShouNew_LevelUp_GetGiftLevel_2023 = {		-- ??????/????
	[1] = { level = 10, consume1 = 40000, consume2 = 250000},
	[2] = { level = 20, consume1 = 40000, consume2 = 250000},
	[3] = { level = 30, consume1 = 40000, consume2 = 250000},
	[4] = { level = 35, consume1 = 40000, consume2 = 250000},
	[5] = { level = 40, consume1 = 40000, consume2 = 250000},
	[6] = { level = 45, consume1 = 40000, consume2 = 250000},
	[7] = { level = 50, consume1 = 40000, consume2 = 250000},
	[8] = { level = 55, consume1 = 40000, consume2 = 250000},
	[9] = { level = 60, consume1 = 40000, consume2 = 250000},
	[10] = { level = 70, consume1 = 40000, consume2 = 250000},
	[11] = { level = 80, consume1 = 40000, consume2 = 250000},
	[12] = { level = 90, consume1 = 40000, consume2 = 250000},
	[13] = { level = 100, consume1 = 40000, consume2 = 250000},
	[14] = { level = 999, consume1 = 999999, consume2 = 999999},
}

local g_XinShouNew_LevelUpBtnState_2023 = {			-- ???????
	[1] = { level = 1, consume1 = 1, consume2 = 1},
	[2] = { level = 1, consume1 = 1, consume2 = 1},
	[3] = { level = 1, consume1 = 1, consume2 = 1},
	[4] = { level = 1, consume1 = 1, consume2 = 1},
	[5] = { level = 1, consume1 = 1, consume2 = 1},
	[6] = { level = 1, consume1 = 1, consume2 = 1},
	[7] = { level = 1, consume1 = 1, consume2 = 1},
	[8] = { level = 1, consume1 = 1, consume2 = 1},
	[9] = { level = 1, consume1 = 1, consume2 = 1},
	[10] = { level = 1, consume1 = 1, consume2 = 1},
	[11] = { level = 1, consume1 = 1, consume2 = 1},
	[12] = { level = 1, consume1 = 1, consume2 = 1},
	[13] = { level = 1, consume1 = 1, consume2 = 1},
}
local g_MF_LevelUpBtnState1_2023 = {551,552,553,554,555,556,557,558,559,560,561,562,563}
local g_MF_LevelUpBtnState2_2023 = {635,636,637,638,639,640,641,642,643,644,645,646,647}
local g_MF_LevelUpBtnState3_2023 = {648,649,650,651,652,653,654,655,656,657,658,659,660}
local g_XinShouNew_LevelUp_List_2023 = ""   --superlist name
local g_XinShouNew_LevelUp_List_2025 = ""   --superlist name

local g_XinShouNew_LevelUp_List_Item_2023 = { }

local g_XinShouNew_LevelUp_List_Item_2025 = { }

local g_XinShouNew_LevelUp_ListItemText_2023 = 
{
	[1] = "#{XSJNH_180111_96}",
	[2] = "#{XSJNH_180111_97}",
	[3] = "#{XSJNH_180111_98}",
	[4] = "#{XSJNH_180111_99}",
	[5] = "#{XSJNH_180111_100}",
	[6] = "#{XSJNH_180111_101}",
	[7] = "#{XSJNH_180111_102}",
	[8] = "#{XSJNH_180111_103}",
	[9] = "#{XSJNH_180111_104}",
	[10] = "#{XSJNH_180111_105}",
	[11] = "#{XSJNH_180111_106}",
	[12] = "#{XSJNH_180111_107}",
	[13] = "#{XSJNH_180111_108}",
}

local g_XinShouNew_LevelUp_ListItemText_2025 = 
{
	[1] = "#cfff263H°i Quy T¥ng 1",
	[2] = "#cfff263H°i Quy T¥ng 2",
	[3] = "#cfff263H°i Quy T¥ng 3",
	[4] = "#cfff263H°i Quy T¥ng 4",
	[5] = "#cfff263H°i Quy T¥ng 5",
	[6] = "#cfff263H°i Quy T¥ng 6",
	[7] = "#cfff263H°i Quy T¥ng 7",
	[8] = "#cfff263H°i Quy T¥ng 8",
	[9] = "#cfff263H°i Quy T¥ng 9",
	[10] = "#cfff263H°i Quy T¥ng 10",
	[11] = "#cfff263H°i Quy T¥ng 11",
	[12] = "#cfff263H°i Quy T¥ng 12",
	[13] = "#cfff263H°i Quy T¥ng 13",
	[14] = "#cfff263H°i Quy T¥ng 14",
	[15] = "#cfff263H°i Quy T¥ng 15",
	[16] = "#cfff263H°i Quy T¥ng 16",
	[17] = "#cfff263H°i Quy T¥ng 17",
	[18] = "#cfff263H°i Quy T¥ng 18",
	[19] = "#cfff263H°i Quy T¥ng 19",
	[20] = "#cfff263H°i Quy T¥ng 20",
}
--m£t biên thßþng bi¬u hi®n thß·ng cho v§t ph¦m ICONbi¬u
local g_XinShouNew_LevelUp_GiftsIcons_2023 = 
{
	Normal  = { [1] = "XinShouNew_LevelUp2_Frame3_Bk1_Icon1", [2] = "XinShouNew_LevelUp2_Frame3_Bk1_Icon2", [3] = "XinShouNew_LevelUp2_Frame3_Bk1_Icon3" }, ---, [4] = "XinShouNew_LevelUp2_Frame3_Bk1_Icon4" },
	Consume1 = { [1] = "XinShouNew_LevelUp2_Frame3_Bk2_Icon1" , [2] = "XinShouNew_LevelUp2_Frame3_Bk2_Icon2"},  ---, [3] = "XinShouNew_LevelUp2_Frame3_Bk2_Icon3", [4] = "XinShouNew_LevelUp2_Frame3_Bk2_Icon4" },
	Consume2 = { [1] = "XinShouNew_LevelUp2_Frame3_Bk3_Icon1" , [2] = "XinShouNew_LevelUp2_Frame3_Bk3_Icon2"},  ---, [3] = "XinShouNew_LevelUp2_Frame3_Bk2_Icon3", [4] = "XinShouNew_LevelUp2_Frame3_Bk2_Icon4" },
}

local g_XinShouNew_LevelUp_GiftsIcons_2025 = 
{
	Normal  = { [1] = "XinShouNew_LevelUp3_Frame3_Bk1_Icon1", [2] = "XinShouNew_LevelUp3_Frame3_Bk1_Icon2", [3] = "XinShouNew_LevelUp3_Frame3_Bk1_Icon3" , [4] = "XinShouNew_LevelUp3_Frame3_Bk1_Icon4" },
	
}

	--m£t biên thßþng bi¬u hi®n thß·ng cho v§t ph¦m ICONhæu thßþng s×ng ti¬u ð° tiêu
local g_XinShouNew_LevelUp_GiftsIconsImages_2023 = 
{
	Normal  = { [1] = "XinShouNew_LevelUp2_Frame3_Bk1_Icon1_Xin" , [2] = "XinShouNew_LevelUp2_Frame3_Bk1_Icon2_Xin", [3] = "XinShouNew_LevelUp2_Frame3_Bk1_Icon3_Xin"}, ---[4] = "XinShouNew_LevelUp2_Frame3_Bk1_Icon4_Xin" },
	Consume1 = { [1] = "XinShouNew_LevelUp2_Frame3_Bk2_Icon1_Xin" , [2] = "XinShouNew_LevelUp2_Frame3_Bk2_Icon2_Xin"}, ---[3] = "XinShouNew_LevelUp2_Frame3_Bk2_Icon3_Xin", [4] = "XinShouNew_LevelUp2_Frame3_Bk2_Icon4_Xin" },
	Consume2 = { [1] = "XinShouNew_LevelUp2_Frame3_Bk3_Icon1_Xin" , [2] = "XinShouNew_LevelUp2_Frame3_Bk3_Icon2_Xin"}, ---[3] = "XinShouNew_LevelUp2_Frame3_Bk2_Icon3_Xin", [4] = "XinShouNew_LevelUp2_Frame3_Bk2_Icon4_Xin" },
}

--m£t biên [lînh thß·ng cho] cái nút bi¬u

--thß·ng cho v§t ph¦m xÑng bi¬u
local g_XinShouNew_LevelUp_Gifts_2023 = {
	[1] ={
			Normal = {
				{GiftItemID = 38000361, num = 1},{GiftItemID = 10141372, num = 1},
			},
			Consume1 = {
				{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},
			},
		},
	[2] ={ 
			Normal = {
				{GiftItemID = 38000361, num = 1},{GiftItemID = 10128353, num = 1},
			}, 
			Consume1 = {
				{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},
			}
		},
	[3] ={
			Normal = {
				{GiftItemID = 30900131, num = 1},{GiftItemID = 31000000, num = 1},{GiftItemID = 30008080, num = 10}
			},
			Consume1 = {
				{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},
			}
		},
	[4] ={ 
			Normal = {
				{GiftItemID = 30900131, num = 1},{GiftItemID = 31000001, num = 1},{GiftItemID = 30008080, num = 10}
			},
			Consume1 = {
				{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},
			}
		},
	[5] ={ 
			Normal = {
				{GiftItemID = 30900131, num = 1},{GiftItemID = 20310166, num = 10},{GiftItemID = 30008080, num = 10}
			},
			Consume1 = {
				{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},
			}
		},
	[6] ={ 
			Normal = {
				{GiftItemID = 30900131, num = 1},{GiftItemID = 20310166, num = 10},{GiftItemID = 30008080, num = 10}
			},
			Consume1 = {
				{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},
			}
		},
	[7] ={ 
			Normal = {
				{GiftItemID = 30900131, num = 2},{GiftItemID = 20310166, num = 10},{GiftItemID = 30008080, num = 10},
			},
			Consume1 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			}
		},
	[8] ={ 
			Normal = {
				{GiftItemID = 30900131 ,num = 2},{GiftItemID = 20310166, num = 10},{GiftItemID = 30008080, num = 10},
			},
			Consume1 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			}
		},	
	[9] ={  
			Normal = {
				{GiftItemID = 30900131 ,num = 1},{GiftItemID = 20310166, num = 10},{GiftItemID = 30008080, num = 10},
			},
			Consume1 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			}
		},
	[10] ={ 	
			Normal = {
				{GiftItemID = 30900131 ,num = 1},{GiftItemID = 20310166, num = 10},{GiftItemID = 30008080, num = 10},
			},
			Consume1 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			}
		},
	[11] ={ 
			Normal = {
				{GiftItemID = 30900131 ,num = 1},{GiftItemID = 20310166, num = 10},{GiftItemID = 30008080, num = 10},
			},
			Consume1 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			}
		},
	[12] ={
			Normal = {
				{GiftItemID = 30900131 ,num = 1},{GiftItemID = 20310166, num = 10},{GiftItemID = 30008080, num = 10},
			},
			Consume1 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			}
		},
	[13] ={ 
			Normal = {
				{GiftItemID = 30900131 ,num = 1},{GiftItemID = 20310166, num = 10},{GiftItemID = 30008080, num = 10},
			},
			Consume1 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			},
			Consume2 = {
				{GiftItemID = 20310166, num = 1},{GiftItemID = 20310166, num = 1},
			}
		},
}
--2023 Tân [Tân phøc sung sß¾ng nguy®t ·thång c¤p t£ng häo l­] End

local g_XinShouNew_Heroes_Road_2023 = 0

--giang h° may m¡n tinh begin
local g_LuckyDrawCount 			= 0;
local g_LuckyDrawRemainTime = 0;
local g_LuckyDrawTotalCount =3; 
--tr×u trung ngß¶i nào giäi thß·ng
local g_LuckyDrawIndex = 0
--m£t biên thßþng bi¬u hi®n mua v§t ph¦m ICONbi¬u
local g_XinShouNew_LuckyDraw_GiftsIcons = { }
--m£t biên thßþng bi¬u hi®n mua v§t ph¦m ICONhæu thßþng s×ng ti¬u ð° tiêu
local g_XinShouNew_LuckyDraw_GiftsIconImages = { } 
--m£t biên hay không là l¥n ð¥u tiên thêm täi, nªu ðúng v§y nói, c¥n sáng tÕo v§t ph¦m ð° tiêu
local g_XinShouNew_LuckyDraw_LoadFirstTime = 1 


local g_XinShouNew_LuckyDraw_GiftLightImage =
{	
}

local g_XinShouNew_LuckyDraw_TimerLength = 5000
--giang h° may m¡n tinh end

--===============================================
-- Thiên Long hào hi®p lµ -begin
--===============================================


local g_XinShouNew_Heroes_Road_LastClickedId = -1; --???????

local g_XinShouNew_Heroes_Road_Button =
{
}

--local g_XinShouNew_Heroes_Road_Button_lock =
--{
--}

local g_XinShouNew_Heroes_Road_HX_Value_MD = 1518

local g_XinShouNew_Heroes_ItemBounsId = 39921378

local g_XinShouNew_Heroes_ButtonTextSelected = {
"#{XSJNH_180131_272}",
"#{XSJNH_180131_273}",
"#{XSJNH_180131_274}",
"#{XSJNH_180131_275}",
"#{XSJNH_180131_276}",
"#{XSJNH_180131_277}",
"#{XSJNH_180131_278}",
}

local g_XinShouNew_Heroes_ButtonText = {
"#{XSJNH_180125_260}",
"#{XSJNH_180125_261}",
"#{XSJNH_180125_262}",
"#{XSJNH_180125_263}",
"#{XSJNH_180125_264}",
"#{XSJNH_180125_265}",
"#{XSJNH_180125_266}",
}

--===============================================
-- Thiên Long hào hi®p lµ -end
--===============================================

--anh hùng Bách Bäo Nang begin
local g_XinShouNew_BaiBaoBtnState = {			-- ???????
	[1] = 0, [2] = 0, [3] = 0, [4] = 0, [5] = 0, [6] = 0, 
}
--thß·ng cho khuông
local g_XinShouNew_BaiBao_Bk = {}

--m£t biên thßþng bi¬u hi®n mua v§t ph¦m ICONbi¬u
local g_XinShouNew_BaiBao_GiftsIcons = { }
--m£t biên thßþng bi¬u hi®n mua v§t ph¦m ICONhæu thßþng s×ng ti¬u ð° tiêu
local g_XinShouNew_BaiBao_GiftsIconImages = { }

--m£t biên hay không là l¥n ð¥u tiên thêm täi, nªu ðúng v§y nói, c¥n sáng tÕo v§t ph¦m ð° tiêu
local g_XinShouNew_BaiBao_LoadFirstTime = 1

--m£t biên [lînh mua] cái nút bi¬u
local g_XinShouNew_BaiBao_GetGiftsButtonList = {}
--mua v§t ph¦m xÑng bi¬u
local g_XinShouNew_BaiBao_Gifts =
{
	[1] = 	{
			{GiftItemID = 30008027, num = 2,},{GiftItemID = 30607001, num = 1,}
		,},
	[2] =	{	
			{GiftItemID = 30008027, num = 2,},{GiftItemID = 30900010, num = 2},{GiftItemID = 38005783, num = 1}
		,},
	[3] =   {
			{GiftItemID = 30008027, num = 2,},{GiftItemID = 20310168, num = 10},{GiftItemID = 38000808, num = 3},{GiftItemID = 38000657, num = 2}
		,},
	[4] =   {
			{GiftItemID = 30008027, num = 2,},{GiftItemID = 38005784, num = 1,},{GiftItemID = 30008048, num = 1}
		,},
	[5] =   {
			{GiftItemID = 30008027, num = 2,},{GiftItemID = 30501361, num = 2,},{GiftItemID = 38005785, num = 6}
		,},
	[6] =   {
			{GiftItemID = 30008027, num = 2,},{GiftItemID = 38005782, num = 2,},{GiftItemID = 38000989, num = 4,},{GiftItemID = 38000933, num = 4}
		,},
} 
local g_XinShouNew_BaiBao_GetGiftsCondition = 
{
	[1] = {  Level = 30,Cost = 90,	PriCost = 150,  Discount = "6" },				--?????
	[2] = {  Level = 40,Cost = 394, PriCost = 656, Discount = "6" 	},
	[3] = {  Level = 50,Cost = 576, PriCost = 960, Discount = "6" },
	[4] = {  Level = 60,Cost = 960, PriCost = 1600, Discount = "6" },
	[5] = {  Level = 70,Cost = 1032, PriCost = 1720, Discount = "6" },
	[6] = {  Level = 80,Cost = 1104, PriCost = 1840, Discount = "6" 	},		 
}
 
local g_XinShouNew_HeroBag_NotifyTipsControlList	= { }	--?????????????????Text??,????????????????=...=
local g_XinShouNew_PrizeItemButtonIcon = "set:CommonFrame20 image:Item_New"
local g_XinShouNew_HeroBag_IsShowTips =1;
--anh hùng Bách Bäo Nang end

--xã giao ngß¶i phóng khoáng lÕc quan h¯i
local g_SheJiaoButtons = {}
local g_SheJiaoButtonKongs = {}
local g_SheJiaoButtonDisbles = {}
local g_SheJiaoButtonAima = {}
local g_SheJiaoRewardBtnState = {
[1] = 0, --???????? 0???? 1??? 2???
[2] = 0, --??
[3] = 0, --??
[4] = 0, --??
[5] = 0, --??
}
local g_SheJiaoBtnToolTips = 
{
	[1] ="#{XSJNH_180111_169}",
	[2] ="#{XSJNH_180111_175}",
	[3] ="#{XSJNH_180111_181}",
	[4] ="#{XSJNH_180111_187}",
	[5] ="#{XSJNH_180111_193}",
}
local g_SheJiaoBtnToolTipsDisbles = 
{
	[1] ="#{XSJNH_180111_172}",
	[2] ="#{XSJNH_180111_178}",
	[3] ="#{XSJNH_180111_184}",
	[4] ="#{XSJNH_180111_190}",
	[5] ="#{XSJNH_180111_196}",
}
local g_SheJiaoDaRenGitf =
{
	[1] = 
	{
		{GiftItemID = 39920913,num = 2},{GiftItemID = 39921125,num = 1}
	},
	[2] = 
	{
		{GiftItemID = 39921106,num = 1}
	},
	[3] = 
	{
		{GiftItemID = 39920280,num = 1},{GiftItemID = 39921124,num = 1}
	},
	[4] = 
	{
		{GiftItemID = 39921123,num = 1}
	},
	[5] = 
	{
		{GiftItemID = 39921166,num = 1}
	},
}
local g_SheJiaoSheJiaoDaRenIcons = {}
local g_SheJiaoDeadLine = 0
local g_bInitSheJiao = 0
local g_SheJiaoLastClick = 0
local g_SheJiaoIsFillIcon = 0

--Song l¥n vui ng¤t tr¶i begin
local g_XinShouNew_Double = 
{
	[1] = 0,
	[2] = 0,
}
--Song l¥n vui ng¤t tr¶i end

--Thiên Long d¡t tay ði 2018 Tân hãy
local g_SheJiaoNewPages = {}
local g_SheJiaoNewPageButtons = {}
local g_SheJiaoNewCurPage = 0
local g_SheJiaoNewActionCurAchieveId = 0
--ð¸nh nghîa hoÕt ðµng t¤t cä chuy®n ki®n
local g_SheJiaoNew_EventId2Data = 
{
	[1] = 	{Len=1,Start = 0,MaxValue = 1},   	 --??
	[2] = 	{Len=7,Start = 1,MaxValue = 1},	 --???????
	[3] = 	{Len=1,Start = 8,MaxValue = 1	},	 --????
	[4] = 	{Len=1,Start = 9,MaxValue = 1	},	 --????????
	[5] = 	{Len=1,Start = 10,MaxValue = 1	},	 --????????
	[6] = 	{Len=1,Start = 11,MaxValue = 1	},	 --????????
	[7] = 	{Len=1,Start = 12,MaxValue = 1},	 --?????????
	[8] = 	{Len=12,Start = 13,MaxValue = 900}, --?????
	[9] = 	{Len=1,Start = 25,MaxValue = 1	},	 --????
	[10] = 	{Len=2,Start = 26,MaxValue = 1	},	 --?? 1 ?????
	[11] = 	{Len=1,Start = 28,MaxValue = 1	},	 --?? 1 ???boss??
	[12] = 	{Len=7,Start = 29,MaxValue = 3},   --??????? 3 ???
	[13] = 	{Len=7,Start = 36,MaxValue = 2},   --?? 2 ?????
	[14] = 	{Len=1,Start = 43,MaxValue = 1	},   --?? 1 ?????
	[15] = 	{Len=14,Start = 44,MaxValue = 300}, --???????
	[16] = 	{Len=12,Start = 58,MaxValue = 2500},  --??
	[17] =	{Len=1,Start = 70,MaxValue = 1},	 --??
	[18] =  {Len=1,Start = 71,MaxValue = 1},	 --??
	[19] =  {Len=1,Start = 72,MaxValue = 1},	 --??
	--dß¾i s¯ li®u v¸ dùng cho ngß¶i ch½i cá bi®t s¯ li®u t°n træ, không lên Vi sñ ki®n
	[20] =  {Len=4,Start = 73,MaxValue = 3},    --??????index
	[21] =  {Len=1,Start = 77,MaxValue = 1},	--???????
	[22] =  {Len=4,Start = 78,MaxValue = 7},    --?????????
}
local g_SheJiaoNew_MarryUnkLockDayBit = 22

local g_SheJiaoNew_AhieveIdData = 
{
	[1]  = 	{EventId=1,NeedValue = 1,		RewardList={Id=20005020,Count = 1,bag=1,mat=0},szUnReward="#{TLXS_180427_119}",unlockDic="#{TLXS_180427_133}",szTitleName="#{TLXS_180427_133}",szNameDic="#{TLXS_180427_21}",Desc="#{TLXS_180427_14}",},    	 --??1?
	[2]  = 	{EventId=2,NeedValue = 1,		RewardList={Id=20005020,Count = 40,bag=1,mat=0},szUnReward="#{TLXS_180427_120}",unlockDic="#{TLXS_180427_134}",szTitleName="#{TLXS_180427_134}",szNameDic="#{TLXS_180427_22}",Desc="#{TLXS_180427_15}",},   	 --???????1??
	[3]  = 	{EventId=3,NeedValue = 1,		RewardList={Id=20005020,Count = 2,bag=1,mat=0},szUnReward="#{TLXS_180427_121}",unlockDic="#{TLXS_180427_135}",szTitleName="#{TLXS_180427_135}",szNameDic="#{TLXS_180427_23}",Desc="#{TLXS_180427_16}",},	   	 --???????
	[4]  = 	{EventId=4,NeedValue = 1,		RewardList={Id=20005020,Count = 1,bag=1,mat=0},szUnReward="#{TLXS_180427_122}",unlockDic="#{TLXS_180427_136}",szTitleName="#{TLXS_180427_136}",szNameDic="#{TLXS_180427_24}",Desc="#{TLXS_180427_17}",},    	 --?????????
	[5]  = 	{EventId=5,NeedValue = 1,		RewardList={Id=20005020,Count = 5,bag=1,mat=0},szUnReward="#{TLXS_180427_123}",unlockDic="#{TLXS_180427_137}",szTitleName="#{TLXS_180427_137}",szNameDic="#{TLXS_180427_25}",Desc="#{TLXS_180427_18}",},	   	 --???????????
	[6]  = 	{EventId=6,NeedValue = 1,		RewardList={Id=20005020,Count = 7,bag=1,mat=0},szUnReward="#{TLXS_180427_124}",unlockDic="#{TLXS_180427_138}",szTitleName="#{TLXS_180427_138}",szNameDic="#{TLXS_180427_26}",Desc="#{TLXS_180427_19}",},    	 --???????????
	[7]  = 	{EventId=7,NeedValue = 1,		RewardList={Id=20005020,Count = 1,bag=1,mat=0},szUnReward="#{TLXS_180427_125}",unlockDic="#{TLXS_180427_139}",szTitleName="#{TLXS_180427_139}",szNameDic="#{TLXS_180427_27}",Desc="#{TLXS_180427_20}",},	   	 --?????????
	[8]  = 	{EventId=8,NeedValue = 200,		RewardList={Id=20005020,Count = 4,bag=1,mat=0},szUnReward="#{TLXS_180427_151}",unlockDic="",szNameDic="#{TLXS_180427_94}",Desc="",TrackDesc="",},	 --?????1000
	[9]  = 	{EventId=8,NeedValue = 500,		RewardList={Id=20005020,Count = 4,bag=1,mat=0},szUnReward="#{TLXS_180427_151}",unlockDic="",szNameDic="#{TLXS_180427_94}",Desc="",TrackDesc="",},	 --?????2000
	[10] = 	{EventId=8,NeedValue = 900,		RewardList={Id=20005020,Count = 5,bag=1,mat=0},szUnReward="#{TLXS_180427_151}",unlockDic="",szNameDic="#{TLXS_180427_94}",Desc="",TrackDesc="",},	 --?????3000
	[11] = 	{EventId=9,NeedValue = 1,		RewardList={Id=20005020,Count = 1,bag=1,mat=0},szUnReward="#{TLXS_180427_126}",unlockDic="#{TLXS_180427_38}",szTitleName="#{TLXS_180427_142}",szNameDic="#{TLXS_180427_38}",Desc="#{TLXS_180427_31}",},	     --??????
	[12] = 	{EventId=10,NeedValue = 1,		RewardList={Id=20005020,Count = 1,bag=1,mat=0},szUnReward="#{TLXS_180427_127}",unlockDic="#{TLXS_180427_39}",szTitleName="#{TLXS_180427_143}",szNameDic="#{TLXS_180427_39}",Desc="#{TLXS_180427_32}",},	 --?? 1 ?????
	[13] = 	{EventId=11,NeedValue = 1,		RewardList={Id=20005020,Count = 1,bag=1,mat=0},szUnReward="#{TLXS_180427_128}",unlockDic="#{TLXS_180427_40}",szTitleName="#{TLXS_180427_144}",szNameDic="#{TLXS_180427_40}",Desc="#{TLXS_180427_33}",},	 --?? 1 ???boss??
	[14] = 	{EventId=12,NeedValue = 3,		RewardList={Id=20005020,Count = 2,bag=1,mat=0},szUnReward="#{TLXS_180427_129}",unlockDic="#{TLXS_180427_41}",szTitleName="#{TLXS_180427_145}",szNameDic="#{TLXS_180427_41}",Desc="#{TLXS_180427_34}",},	 --???????3???
	[15] = 	{EventId=13,NeedValue = 2,		RewardList={Id=20005020,Count = 5,bag=1,mat=0},szUnReward="#{TLXS_180427_130}",unlockDic="#{TLXS_180427_42}",szTitleName="#{TLXS_180427_146}",szNameDic="#{TLXS_180427_42}",Desc="#{TLXS_180427_35}",},	 --?? 2 ?????
	[16] = 	{EventId=14,NeedValue = 1,		RewardList={Id=20005020,Count = 50,bag=1,mat=0},szUnReward="#{TLXS_180427_131}",unlockDic="#{TLXS_180427_43}",szTitleName="#{TLXS_180427_147}",szNameDic="#{TLXS_180427_43}",Desc="#{TLXS_180427_36}",},      --?? 1 ?????
	[17] = 	{EventId=15,NeedValue = 300,	RewardList={Id=20005020,Count = 1,bag=1,mat=0},szUnReward="#{TLXS_180427_132}",unlockDic="#{TLXS_180427_44}",szTitleName="#{TLXS_180427_148}",szNameDic="#{TLXS_180427_44}",Desc="#{TLXS_180427_37}",},  --???????10000?
	[18] = 	{EventId=16,NeedValue = 500,	RewardList={Id=20005020,Count = 3,bag=1,mat=0},szUnReward="#{TLXS_180427_150}",unlockDic="",szNameDic="#{TLXS_180427_84}",Desc="",},	 --????500
	[19] = 	{EventId=16,NeedValue = 1000,	RewardList={Id=20005020,Count = 100,bag=1,mat=0},szUnReward="#{TLXS_180427_150}",unlockDic="",szNameDic="#{TLXS_180427_84}",Desc="",},    --????1000
	[20] = 	{EventId=16,NeedValue = 1750,	RewardList={Id=20005020,Count = 20,bag=1,mat=0},szUnReward="#{TLXS_180427_150}",unlockDic="",szNameDic="#{TLXS_180427_84}",Desc="",},    --????1500
	[21] = 	{EventId=16,NeedValue = 2500,	RewardList={Id=20005020,Count = 2,bag=1,mat=0},szUnReward="#{TLXS_180427_150}",unlockDic="",szNameDic="#{TLXS_180427_84}",Desc="",},    --????2000
	[22] = 	{EventId=17,NeedValue = 1,		RewardList={Id=20005020,Count = 1,bag=1,mat=0},szUnReward="#{TLXS_180427_152}",unlockDic="",szNameDic="#{TLXS_180427_95}",Desc="Kªt bái: Kªt nghîa kim lan, lînh chuyên thuµc hÕ l­! (Tñ ði¬n ðây? )",},   --??1?
	[23] = 	{EventId=18,NeedValue = 1,		RewardList={Id=20005020,Count = 1,bag=1,mat=0},szUnReward="#{TLXS_180427_153}",unlockDic="",szNameDic="#{TLXS_180427_97}",Desc="Bái sß: Danh sß cao ð°, lînh chuyên thuµc hÕ l­! (Tñ ði¬n ðây? )",},    --??1?
	[24] = 	{EventId=19,NeedValue = 1,		RewardList={Id=20005020,Count = 1,bag=1,mat=0},szUnReward="#{TLXS_180427_154}",unlockDic="",szNameDic="#{TLXS_180427_96}",Desc="Thu ð° ð®: Ðào lý thiên hÕ, lînh chuyên thuµc hÕ l­! (Tñ ði¬n ðây? )",},   --??1?
}
local g_SheJiaoNew_GiftActions = {}
local g_SheJiaoNew_ProcessList = {}
local g_SheJiaoNew_PageButtonList = {}
local g_SheJiaoNew_PageHasAchieves = 
{
	[1] = {1,2,3,4,5,6,7,8,9,10},
	[2] = {11,12,13,14,15,16,17,18,19,20,21},
	[3] = {22},
	[4] = {23},
	[5] = {24},
}
local g_SheJiaoNew_RandPosTips = 
{
	[1] = "#{TLXS_180427_155}",
	[2] = "#{TLXS_180427_156}",
	[3] = "#{TLXS_180427_157}",
}
local g_SheJiaoNew_AhieveDataPool = {0,0,0}
local g_SheJiaoNew_RewardData = 0
local g_SheJiaoNew_CreateTime = 0
--Thiên Long d¡t tay ði 2018 Tân hãy end

local g_KajiTable_XSJNH = {
	--sung giá tr¸ siêu giá tr¸ t£ng
	[1] = {
		[0] = {
			[1] = 	{
				    {GiftItemID = 10415055, num = 1,},{GiftItemID = 38001095, num = 1,},{GiftItemID = 38000429, num = 2,}
				,},
			[2] =	{
					{GiftItemID = 10422016, num = 1,},{GiftItemID = 38001095, num = 1,},{GiftItemID = 38000429, num = 2,}		 
				,},
			[3] =   {
					{GiftItemID = 10423024, num = 1,},{GiftItemID = 38001095, num = 1,},{GiftItemID = 38000429, num = 2,}	 
				,},
			[4] = 	{
					{GiftItemID = 10422016, num = 1,},{GiftItemID = 38001095, num = 1,},{GiftItemID = 38000429, num = 2,}
				,},
			[5] =	{
					{GiftItemID = 10423024, num = 1,},{GiftItemID = 38001095, num = 1,},{GiftItemID = 38000429, num = 2,}		 
				,},
			[6] =   {
					{GiftItemID = 10413103, num = 1,},{GiftItemID = 38001095, num = 2,},{GiftItemID = 38000429, num = 2,}	 
				,},
			[7] = 	{
					{GiftItemID = 10420088, num = 1,},{GiftItemID = 38001095, num = 2,},{GiftItemID = 38000429, num = 2,}
				,},
			-- [8] =	{
					-- {GiftItemID = 30900132, num = 3,},{GiftItemID = 38000951, num = 5,},{GiftItemID = 38000429, num = 2,},{ GiftItemID = 38005789, num = 50,}	 
				-- ,},
			-- [9] =   {
					-- {GiftItemID = 30900132, num = 3,},{GiftItemID = 38000951, num = 5,},{GiftItemID = 38000429, num = 2,},{GiftItemID = 38000956, num = 50,}	 
				-- ,},
			-- [10] =   {
					-- {GiftItemID = 30900132, num = 3,},{GiftItemID = 38000571, num = 200,},{GiftItemID = 38000429, num = 2,},{GiftItemID = 38005789, num = 50,}	 
				-- ,},
			-- [11] =   {
					-- {GiftItemID = 30900132, num = 3,},{GiftItemID = 20800033, num = 200,},{GiftItemID = 38000429, num = 2,},{GiftItemID = 20800058, num = 50,}	 
				-- ,},
			-- [12] =   {
					-- {GiftItemID = 30900132, num = 4,},{GiftItemID = 20800031, num = 200,},{GiftItemID = 38000429, num = 2,},{GiftItemID = 10415055, num = 1,}	 
				-- ,},
			-- [13] =   {
					-- {GiftItemID = 30900132, num = 4,},{GiftItemID = 20800033, num = 200,},{GiftItemID = 38000429, num = 2,},{GiftItemID = 20800058, num = 50,}	 
				-- ,},
			-- [14] =   {
					-- {GiftItemID = 30900132, num = 4,},{GiftItemID = 20800031, num = 200,},{GiftItemID = 38000429, num = 2,},{GiftItemID = 20800058, num = 50,}	 
				-- ,},
			-- [15] =   {
					-- {GiftItemID = 30900132, num = 4,},{GiftItemID = 38000857, num = 2,},{GiftItemID = 38000429, num = 2,},{GiftItemID = 20800058, num = 50,}	 
				-- ,},
			-- [16] =   {
					-- {GiftItemID = 30900132, num = 4,},{GiftItemID = 38000857, num = 3,},{GiftItemID = 38000429, num = 2,},{GiftItemID = 20800058, num = 50,}	 
				-- ,},
			-- [17] =   {
					-- {GiftItemID = 30900132, num = 4,},{GiftItemID = 38005657, num = 1,},{GiftItemID = 38000429, num = 2,},{GiftItemID = 38005172, num = 1,}	 
				-- ,},
			-- [18] =   {
					-- {GiftItemID = 30900132, num = 5,},{GiftItemID = 38005657, num = 1,},{GiftItemID = 38000429, num = 2,},{GiftItemID = 38005173, num = 1,}	 
				-- ,},
			-- [19] =   {
					-- {GiftItemID = 30900132, num = 5,},{GiftItemID = 38005657, num = 1,},{GiftItemID = 38000429, num = 2,},{GiftItemID = 38004249, num = 1,}	 
				-- ,},
			-- [20] =   {
					-- {GiftItemID = 30900132, num = 5,},{GiftItemID = 38005657, num = 1,},{GiftItemID = 38000429, num = 2,},{GiftItemID = 38000403, num = 1,}	 
				-- ,},
		},
	},
	--7 ngày t£ng häo l­ tri¬n lãm
	[2] = {
		[0] = {
			[1] ={
				[1]={ItemID = 38000362, num = 1,},
				[2]={ItemID = 10141068, num = 1,},
				[3]={ItemID = 10124724, num = 1,},
				},
			[2] ={
				[1]={ItemID = 30505076, num = 1,},
				[2]={ItemID = 30008027, num = 1,},
				[3]={ItemID = 30607005, num = 1,},
				},
			[3] ={
				[1]={ItemID = 30503140, num = 3,},
				[2]={ItemID = 38001595, num = 3,},
				[3]={ItemID = 38001521, num = 2,},
				},
			[4] ={
				[1]={ItemID = 38000948, num = 3,},
				[2]={ItemID = 38000657, num = 5,},
				[3]={ItemID = 38000808, num = 5,},
				},
			[5] ={
				[1]={ItemID = 38000362, num = 1,},
				[2]={ItemID = 38000933, num = 3,},
				[3]={ItemID = 38000571, num = 3,},
				},
			[6] ={
				[1]={ItemID = 20502003, num = 1,},
				[2]={ItemID = 20700063, num = 50,},
				[3]={ItemID = 20700055, num = 25,},
				},
			[7] ={
				[1]={ItemID = 20501003, num = 1,},
				[2]={ItemID = 20700063, num = 50,},
				[3]={ItemID = 20700055, num = 25,},
				},	
		},
	},
	--hÕn khi sung giá tr¸ häo l­
	[3] = {
		[0] = {
			[1] = 	{
				{GiftItemID = 30900132, num = 2,},{GiftItemID = 38005657, num = 6,},{ GiftItemID = 38005657, num = 6,}
			,},
			[2] =	{
				{GiftItemID = 30900132, num = 3,},{GiftItemID = 38005789, num = 2,},{ GiftItemID = 38005788, num = 2,}	 
			,},
			[3] =   {
				{GiftItemID = 30900132, num = 3,},{GiftItemID = 38005789, num = 2,},{GiftItemID = 38005788, num = 2,}	 
			,},
		},
	},
	--thång c¤p t£ng häo l­  c¥n che d¤u thß·ng cho c¤p b§c indexðoÕn
	[4] = {
		[0] = {0,0},
		[1] = {10,13}
	},
	--anh hùng Bách Bäo Nang  thß·ng cho maxindex
	[5] = {
		[0] = 6,
		[1] = 4
	},
	--giang h° may m¡n tinh  tr×u thß·ng tri¬n lãm ðÕo cø
	[6] = {
		[0] = {
			[1] = 	{
					{GiftItemID = 20500001, num = 1,}
			,},
			[2] =	{	
					{GiftItemID = 20501001, num = 1,}
				,},
			[3] =   {
					{GiftItemID = 20502001, num = 1,}
				,},
			[4] =   {
					{GiftItemID = 30103061, num = 1,}
				,},
			[5] =   {
					{GiftItemID = 38000833, num = 1,}
				,},
			[6] =   {
					{GiftItemID = 20310195, num = 1,}
				,},
			[7] =   {
					{GiftItemID = 30503130, num = 1,}
				,},
			[8] =   {
					{GiftItemID = 38000838, num = 1,}
				,},
			[9] =   {
					{GiftItemID = 30503124, num = 1,}
				,},
		},
	},
	--7 ngày t£ng häo l­ tri¬n lãm 2023
	[7] = {
		[0] = {
			[1] ={	{ItemID = 38000362, num = 1},{ItemID = 10141068, num = 1},{ItemID = 10124724, num = 1},{ItemID = 20501005, num = 2},{ItemID = 20502005, num = 2}},
			[2] ={	{ItemID = 30505076, num = 1},{ItemID = 30008027, num = 1},{ItemID = 30607005, num = 1},{ItemID = 38005789, num = 5},{ItemID = 38005789, num = 5}},
			[3] ={	{ItemID = 30503140, num = 3},{ItemID = 38001595, num = 3},{ItemID = 38001521, num = 2},{ItemID = 38005787, num = 5},{ItemID = 38006285, num = 1}},
			[4] ={	{ItemID = 38000948, num = 3},{ItemID = 38000657, num = 5},{ItemID = 38000808, num = 5},{ItemID = 38000571, num = 100},{ItemID = 38000571, num = 100}},
			[5] ={	{ItemID = 38000362, num = 1},{ItemID = 38000933, num = 3},{ItemID = 38000571, num = 3},{ItemID = 38005788, num = 2},{ItemID = 38005788, num = 2}},
			[6] ={	{ItemID = 20502003, num = 1},{ItemID = 20700063, num = 50},{ItemID = 20700055, num = 25},{ItemID = 20800058, num = 100},{ItemID = 20800058, num = 100}},
			[7] ={	{ItemID = 20501003, num = 1},{ItemID = 20700063, num = 50},{ItemID = 20700055, num = 25},{ItemID = 20800058, num = 100},{ItemID = 20800058, num = 100}},
		},
	},
}

--2023 giang h° may m¡n tinh begin
local g_NewLuckyDraw_TodayPoint = 0;
local g_NewLuckyDraw_TodayOnlineTime = 0;
local g_NewLuckyDraw_SignCount = 0;
local g_NewLuckyDraw_Flag = {0,0,0}
local g_NewLuckyDraw_LJ_Flag = {0,0,0,0,0,0,0}

local g_XinShouNew_LuckStar2_Action1 = {}
local g_XinShouNew_LuckStar2_Action1_Image = {}
local g_XinShouNew_LuckStar2_Action1_Xin = {}

local g_XinShouNew_LuckStar2_Action2 = {}
local g_XinShouNew_LuckStar2_Action2_Image = {}
local g_XinShouNew_LuckStar2_Action2_Xin = {}


--· tuyªn khi dài (phút)
local g_NewLuckyDraw_NeedTime = {
	[1] = 30,
	[2] = 60,
	[3] = 120,
}
--ðánh d¤u s¯ l¥n
local g_NewLuckyDraw_TotalCount = {
	[1] = 1,
	[2] = 3,
	[3] = 5,
	[4] = 8,
	[5] = 12,
	[6] = 16,
	[7] = 20,
}
--2023 giang h° may m¡n tinh end

--===============================================
-- PreLoad()
--===============================================
function XinShouNew_PreLoad()
	this:RegisterEvent("UI_COMMAND",true)
	this:RegisterEvent("XINSHOUNEW_OPEN",true)		--
	this:RegisterEvent("PLAYER_LEAVE_WORLD")		-- ????
	this:RegisterEvent("ADJEST_UI_POS",false)			-- ???????????
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	        -- ??????????
	this:RegisterEvent("UNIT_LEVEL",false)			-- ??????·??????????,?????????????
	this:RegisterEvent("PLAYER_ENTERING_WORLD",true)		-- ??????
	this:RegisterEvent("PLAYER_FRESH_HAOXIA_FRAM",false)	
	this:RegisterEvent("TODAY_ACTIVE_POINT",false)
end

--===============================================
-- OnEvent()
--===============================================
function XinShouNew_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 8926771 ) then

		local nIndex = Get_XParam_INT(1)
		if nIndex == 0 then
			if g_XinShouNew_Heroes_Road_LastClickedId >=1 and g_XinShouNew_Heroes_Road_LastClickedId <= 7 then
				for i = 1,  table.getn(g_XinShouNew_Heroes_Road_Button) do
					if i == g_XinShouNew_Heroes_Road_LastClickedId then
						g_XinShouNew_Heroes_Road_Button[i]:SetCheck(1)
					else
						g_XinShouNew_Heroes_Road_Button[i]:SetCheck(0)
					end
				end
			end
		end
		if nIndex >= 1 and nIndex <= 7 then
			local nValue = Get_XParam_INT(2)
			local nDayGap = Get_XParam_INT(3)
			g_XinShouNew_Heroes_Road_2023 = Get_XParam_INT(4)
			XinShouNew_Heroes_Road_OnSwitchPage(nIndex,nValue,nDayGap,g_XinShouNew_Heroes_Road_2023)
		end
		
		if g_XinShouNew_Heroes_Road_2023 == 1 then 
			XinShouNew_Heroes_RoadFrameBk2_New:Show()
			XinShouNew_Heroes_RoadFrameBk2_L:Hide()
			XinShouNew_Heroes_RoadFrameBk2_R:Hide()
		else
			XinShouNew_Heroes_RoadFrameBk2_New:Hide()
			XinShouNew_Heroes_RoadFrameBk2_L:Show()
			XinShouNew_Heroes_RoadFrameBk2_R:Show()
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 8926776 ) then

		local nValue = Get_XParam_INT(1)
		if IsWindowShow("XinShouNew") then
			local strMsg = ScriptGlobal_Format( "#{XSJNH_180120_242}", nValue)
			XinShouNew_Heroes_Road_Detailtips_text:SetText(strMsg)
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 2303226 ) then

		local nValue = Get_XParam_INT(1)
		if IsWindowShow("XinShouNew") then
			local strMsg = ScriptGlobal_Format( "#{XSJNH_230209_76}", nValue)
			XinShouNew_Heroes_Road_Detailtips_text:SetText(strMsg)
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 8889071 ) then
		-- 13/12/2026: tat Chuc Mung Tan Thu (chu server) -- XinShouNew_Open()
	elseif (event == "PLAYER_FRESH_HAOXIA_FRAM") then
		XinShouNew_Heroes_Road_Page_Clicked(g_XinShouNew_Heroes_Road_LastClickedId)	
	elseif (event == "PLAYER_LEAVE_WORLD") then
		XinShouNew_Close()
	elseif (event == "ADJEST_UI_POS") then
		XinShouNew_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		XinShouNew_On_ResetPos()
	elseif (event == "PLAYER_ENTERING_WORLD" ) then				-- ??????·?????&??????????????
		g_XinShouNew_ShouChong_LoadFirstTime = 1;
		g_XinShouNew_ShouChong_LastShow_2023 = 0
		XinShouNew_SheJiaoNew_Request()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 20180118 ) then
		g_XinShouNew_7DayShowTimes =  Get_XParam_INT( 0 );
		if g_XinShouNew_LastClickedId == 2 and this:IsVisible() then
			XinShouNew_7Day_Update()
		end
		
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 99841001 ) then
			XinShouNew_7Day2_Update()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 892675 ) then
		local nLogin=  Get_XParam_INT( 0 );
		if nLogin == 1 then
			for i = 1,7 do
				g_HaoXialuRed[i]:Hide()
			end
		end
		local nDayGap =  Get_XParam_INT( 1 );
		XinShouNew_OnCheckRed(nDayGap)
	elseif (event == "PLAYER_ENTERING_WORLD" ) then				-- ??????·?????&??????????????
		g_XinShouNew_LevelUp_LoadFirstTime 	= 1;
		g_XinShouNew_LevelUp_LoadFirstTime_2023 = 1;
		g_XinShouNew_BaiBao_LoadFirstTime  	= 1;
		g_XinShouNew_LuckyDraw_LoadFirstTime= 1;		
	elseif (event == "UNIT_LEVEL" ) then
		if IsWindowShow("XinShouNew") then				--??????·?????? ????
			g_PlayerLevel = Player : GetLevel()
			XinShouNew_LevelUp_FlushWindow(2)
			XinShouNew_LevelUp2_FlushWindow(2)
		end
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 892684 ) then	--??????·??????
		-- thü tham s¯

		XinShouNew_LevelUp_FlushWindow(2); 	
		
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 99841201 ) then	--??????·??????
		XinShouNew_LevelUp2_FlushWindow(2); 	
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 99841202 ) then	--??????·??????
		-- thü tham s¯
		local uiType = Get_XParam_INT( 0 )
		for i = 1, table.getn(g_XinShouNew_LevelUpBtnState_2023) do
			g_XinShouNew_LevelUpBtnState_2023[i].consume1 = Get_XParam_INT( i-1 )
		end
		g_PlayerLevel = Get_XParam_INT( table.getn(g_XinShouNew_LevelUpBtnState_2023))
		g_CurConsume = Get_XParam_INT( table.getn(g_XinShouNew_LevelUpBtnState_2023)+1)
		g_CurExch = Get_XParam_INT( table.getn(g_XinShouNew_LevelUpBtnState_2023)+2)
		-- ð±i m¾i Btn
		XinShouNew_LevelUp2_FlushWindow(2); 
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 99841203 ) then	--??????·??????
		-- thü tham s¯
		local uiType = Get_XParam_INT( 0 )
		for i = 1, table.getn(g_XinShouNew_LevelUpBtnState_2023) do
			g_XinShouNew_LevelUpBtnState_2023[i].consume2 = Get_XParam_INT( i-1 )
		end
		--PushDebugMessage(g_XinShouNew_LevelUpBtnState_2023[1].consume2)
		g_PlayerLevel = Get_XParam_INT( table.getn(g_XinShouNew_LevelUpBtnState_2023))
		g_CurConsume = Get_XParam_INT( table.getn(g_XinShouNew_LevelUpBtnState_2023)+1)
		g_CurExch = Get_XParam_INT( table.getn(g_XinShouNew_LevelUpBtnState_2023)+2)
		-- ð±i m¾i Btn
		XinShouNew_LevelUp2_FlushWindow(2); 
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 89267601 ) then
		XinShouNew_ShouChong_FlushWindow()		
		return
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 99841101 ) then
		XinShouNew_ShouChong2_UpdateButtonState()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 89268901 ) then
		XinShouNew_LimitedSaveUp_UpdateInfo()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 89269001 ) then
		XinShouNew_SuperSaveUp_UpdateInfo()
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 892685 ) then	--??????·??????
		-- ð±i m¾i Btn
		XinShouNew_BaiBao_FlushWindow(2); 	
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 892686 ) then	--??????·??????
		-- thü tham s¯  
		g_LuckyDrawCount 			= Get_XParam_INT( 0 ); 
 		g_LuckyDrawRemainTime = Get_XParam_INT( 1 );  
		XinShouNew_LuckyDraw_Tick()
 		-- g_LuckyDrawIndex			= 0;
		-- ð±i m¾i Btn
		XinShouNew_LuckyDraw_FlushWindow(2); 
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 8926861 ) then	--??????·?????-???
		-- thü tham s¯  
		g_LuckyDrawIndex 			= Get_XParam_INT( 0 );    
		-- ð±i m¾i Btn
		XinShouNew_LuckyDraw_FlushWindow(2); 			
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 892687) then --	??????·?????-?????
		XinShouNew_SheJiaoDaRen_UpDateDate()
	--elseif(event =="UI_COMMAND" and tonumber(arg0) == 8926871) then -- [Tân phøc sung sß¾ng nguy®t ·xã giao ngß¶i phóng khoáng lÕc quan h¯i -lînh thß·ng cho thành công]
	--	local nIndex = Get_XParam_INT(0)
	--	XinShouNew_SheJiaoDaRen_RetReward(nIndex)
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 89267501) then --?????
		
		for index=1,table.getn(g_XinShouNew_Button)  do
			 local TipsState 					= Get_XParam_INT(index-1) 
			 if index ~= 11 then
			 	g_Tips_StateTemp[index]  = TipsState 
			 elseif index == 11 and g_XinShouNew_HeroBag_IsShowTips == 1  then
			 	g_Tips_StateTemp[index]  = TipsState
			 else
			 	g_Tips_StateTemp[index]  = 0 
			 end 
		end
		

	
		XinShouNew_ShowButtonTips()		
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 2018020101) then --  
		g_XinShouNew_HeroBag_IsShowTips = 1	
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 892753) then --???????????
		XinShouNew_SheJiaoNew_UpdateData()
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 99841301 ) then	--??????·????????
		-- thü tham s¯  
 		g_NewLuckyDraw_TodayOnlineTime 	= Get_XParam_INT( 0 );  
 		g_NewLuckyDraw_SignCount = Get_XParam_INT( 1 ); 
		for i = 1, 3 do
			g_NewLuckyDraw_Flag[i] = Get_XParam_INT( 1+i ); 
		end
		for i = 1, 7 do
			g_NewLuckyDraw_LJ_Flag[i] = Get_XParam_INT( 4+i ); 
		end
		-- ð±i m¾i Btn
		XinShouNew_LuckyDraw2023_FlushWindow(); 
	elseif ( event == "TODAY_ACTIVE_POINT" ) then
		XinShouNew_LuckyDraw2023_FlushWindow() 
	elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 99840103 ) then
		if 1==  Get_XParam_INT(0) then
			XinShouNew_Supe_VIP_Btn_Tips:Show()
		else
			XinShouNew_Supe_VIP_Btn_Tips:Hide()
		end
	end
end

--===============================================
-- OnLoad()
--===============================================
function XinShouNew_OnLoad()
	g_XinShouNew_Frame_UnifiedPosition = XinShouNew_Frame:GetProperty("UnifiedPosition")
	XinShouNew_SetButtonPos()

	g_XinShouNew_7DayButtom[1] ={Button =XinShouNew_SevenDay_Top_day1_Button1 , Done = XinShouNew_SevenDay_Top_day1_done };
	g_XinShouNew_7DayButtom[2] ={Button =XinShouNew_SevenDay_Top_day2_Button1 , Done = XinShouNew_SevenDay_Top_day2_done };
	g_XinShouNew_7DayButtom[3] ={Button =XinShouNew_SevenDay_Top_day3_Button1 , Done = XinShouNew_SevenDay_Top_day3_done };
	g_XinShouNew_7DayButtom[4] ={Button =XinShouNew_SevenDay_Top_day4_Button1 , Done = XinShouNew_SevenDay_Top_day4_done };
	g_XinShouNew_7DayButtom[5] ={Button =XinShouNew_SevenDay_Top_day5_Button1 , Done = XinShouNew_SevenDay_Top_day5_done };
	g_XinShouNew_7DayButtom[6] ={Button =XinShouNew_SevenDay_Top_day6_Button1 , Done = XinShouNew_SevenDay_Top_day6_done };
	g_XinShouNew_7DayButtom[7] ={Button =XinShouNew_SevenDay_Top_day7_Button1 , Done = XinShouNew_SevenDay_Top_day7_done };

	g_XinShouNew_7DayPrize_Button[1] = XinShouNew_SevenDay_Right_ShowA;
	g_XinShouNew_7DayPrize_Button[2] = XinShouNew_SevenDay_Right_ShowB;
	g_XinShouNew_7DayPrize_Button[3] = XinShouNew_SevenDay_Right_ShowC;
	g_XinShouNew_7DayPrize_Button[4] = XinShouNew_SevenDay_Right_ShowD;
	
	
	--Tân 7day2023
	g_XinShouNew_7DayButtom_2023[1] ={Button =XinShouNew_SevenDay2_Top_day1_Button1 , Done = XinShouNew_SevenDay2_Top_day1_done };
	g_XinShouNew_7DayButtom_2023[2] ={Button =XinShouNew_SevenDay2_Top_day2_Button1 , Done = XinShouNew_SevenDay2_Top_day2_done };
	g_XinShouNew_7DayButtom_2023[3] ={Button =XinShouNew_SevenDay2_Top_day3_Button1 , Done = XinShouNew_SevenDay2_Top_day3_done };
	g_XinShouNew_7DayButtom_2023[4] ={Button =XinShouNew_SevenDay2_Top_day4_Button1 , Done = XinShouNew_SevenDay2_Top_day4_done };
	g_XinShouNew_7DayButtom_2023[5] ={Button =XinShouNew_SevenDay2_Top_day5_Button1 , Done = XinShouNew_SevenDay2_Top_day5_done };
	g_XinShouNew_7DayButtom_2023[6] ={Button =XinShouNew_SevenDay2_Top_day6_Button1 , Done = XinShouNew_SevenDay2_Top_day6_done };
	g_XinShouNew_7DayButtom_2023[7] ={Button =XinShouNew_SevenDay2_Top_day7_Button1 , Done = XinShouNew_SevenDay2_Top_day7_done };

	g_XinShouNew_7DayPrize_Button_2023[1] = XinShouNew_SevenDay2_Client1_ShowA;
	g_XinShouNew_7DayPrize_Button_2023[2] = XinShouNew_SevenDay2_Client1_ShowB;
	g_XinShouNew_7DayPrize_Button_2023[3] = XinShouNew_SevenDay2_Client1_ShowC;
	g_XinShouNew_7DayPrize_Button_2023[4] = XinShouNew_SevenDay2_Client2_ShowA;
	g_XinShouNew_7DayPrize_Button_2023[5] = XinShouNew_SevenDay2_Client3_ShowA;
	
	g_XinShouNew_7Day_ImgBK_2023[1] = XinShouNew_SevenDay2_Null1
	g_XinShouNew_7Day_ImgBK_2023[2] = XinShouNew_SevenDay2_Null2
	g_XinShouNew_7Day_ImgBK_2023[3] = XinShouNew_SevenDay2_Null3
	g_XinShouNew_7Day_ImgBK_2023[4] = XinShouNew_SevenDay2_Null4
	g_XinShouNew_7Day_ImgBK_2023[5] = XinShouNew_SevenDay2_Null5
	g_XinShouNew_7Day_ImgBK_2023[6] = XinShouNew_SevenDay2_Null6
	g_XinShouNew_7Day_ImgBK_2023[7] = XinShouNew_SevenDay2_Null7

	--[Tân phøc sung sß¾ng nguy®t ·thång c¤p t£ng häo l­] Begin

	--m£t biên thßþng bi¬u hi®n thß·ng cho v§t ph¦m ICONbi¬u
	g_XinShouNew_LevelUp_GiftsIcons =
	{
	[1] = {XinShouNew_LevelUp_Frame3_Bk1_Icon1, XinShouNew_LevelUp_Frame3_Bk1_Icon2, XinShouNew_LevelUp_Frame3_Bk1_Icon3, XinShouNew_LevelUp_Frame3_Bk1_Icon4, },
	[2] = {XinShouNew_LevelUp_Frame3_Bk2_Icon1, XinShouNew_LevelUp_Frame3_Bk2_Icon2, XinShouNew_LevelUp_Frame3_Bk2_Icon3, XinShouNew_LevelUp_Frame3_Bk2_Icon4, },
	[3] = {XinShouNew_LevelUp_Frame3_Bk3_Icon1, XinShouNew_LevelUp_Frame3_Bk3_Icon2, XinShouNew_LevelUp_Frame3_Bk3_Icon3, XinShouNew_LevelUp_Frame3_Bk3_Icon4, },
	[4] = {XinShouNew_LevelUp_Frame3_Bk4_Icon1, XinShouNew_LevelUp_Frame3_Bk4_Icon2, XinShouNew_LevelUp_Frame3_Bk4_Icon3, XinShouNew_LevelUp_Frame3_Bk4_Icon4, },
	[5] = {XinShouNew_LevelUp_Frame3_Bk5_Icon1, XinShouNew_LevelUp_Frame3_Bk5_Icon2, XinShouNew_LevelUp_Frame3_Bk5_Icon3, XinShouNew_LevelUp_Frame3_Bk5_Icon4, },
	[6] = {XinShouNew_LevelUp_Frame3_Bk6_Icon1, XinShouNew_LevelUp_Frame3_Bk6_Icon2, XinShouNew_LevelUp_Frame3_Bk6_Icon3, XinShouNew_LevelUp_Frame3_Bk6_Icon4, },
	[7] = {XinShouNew_LevelUp_Frame3_Bk7_Icon1, XinShouNew_LevelUp_Frame3_Bk7_Icon2, XinShouNew_LevelUp_Frame3_Bk7_Icon3, XinShouNew_LevelUp_Frame3_Bk7_Icon4, },
	[8] = {XinShouNew_LevelUp_Frame3_Bk8_Icon1, XinShouNew_LevelUp_Frame3_Bk8_Icon2, XinShouNew_LevelUp_Frame3_Bk8_Icon3, XinShouNew_LevelUp_Frame3_Bk8_Icon4, },
	[9] = {XinShouNew_LevelUp_Frame3_Bk9_Icon1, XinShouNew_LevelUp_Frame3_Bk9_Icon2, XinShouNew_LevelUp_Frame3_Bk9_Icon3, XinShouNew_LevelUp_Frame3_Bk9_Icon4, },
	[10] = {XinShouNew_LevelUp_Frame3_Bk10_Icon1, XinShouNew_LevelUp_Frame3_Bk10_Icon2, XinShouNew_LevelUp_Frame3_Bk10_Icon3, XinShouNew_LevelUp_Frame3_Bk10_Icon4, },
	[11] = {XinShouNew_LevelUp_Frame3_Bk11_Icon1, XinShouNew_LevelUp_Frame3_Bk11_Icon2, XinShouNew_LevelUp_Frame3_Bk11_Icon3, XinShouNew_LevelUp_Frame3_Bk11_Icon4, },
	[12] = {XinShouNew_LevelUp_Frame3_Bk12_Icon1, XinShouNew_LevelUp_Frame3_Bk12_Icon2, XinShouNew_LevelUp_Frame3_Bk12_Icon3, XinShouNew_LevelUp_Frame3_Bk12_Icon4, },
	[13] = {XinShouNew_LevelUp_Frame3_Bk13_Icon1, XinShouNew_LevelUp_Frame3_Bk13_Icon2, XinShouNew_LevelUp_Frame3_Bk13_Icon3, XinShouNew_LevelUp_Frame3_Bk13_Icon4, },
	}

	g_XinShouNew_LevelUp_GiftsIconsImages =
	{
	[1] = {XinShouNew_LevelUp_Frame3_Bk1_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk1_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk1_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk1_Icon4_Xin, },
	[2] = {XinShouNew_LevelUp_Frame3_Bk2_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk2_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk2_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk2_Icon4_Xin, },
	[3] = {XinShouNew_LevelUp_Frame3_Bk3_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk3_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk3_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk3_Icon4_Xin, },
	[4] = {XinShouNew_LevelUp_Frame3_Bk4_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk4_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk4_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk4_Icon4_Xin, },
	[5] = {XinShouNew_LevelUp_Frame3_Bk5_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk5_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk5_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk5_Icon4_Xin, },
	[6] = {XinShouNew_LevelUp_Frame3_Bk6_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk6_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk6_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk6_Icon4_Xin, },
	[7] = {XinShouNew_LevelUp_Frame3_Bk7_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk7_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk7_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk7_Icon4_Xin, },
	[8] = {XinShouNew_LevelUp_Frame3_Bk8_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk8_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk8_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk8_Icon4_Xin, },
	[9] = {XinShouNew_LevelUp_Frame3_Bk9_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk9_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk9_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk9_Icon4_Xin, },
	[10] = {XinShouNew_LevelUp_Frame3_Bk10_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk10_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk10_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk10_Icon4_Xin, },
	[11] = {XinShouNew_LevelUp_Frame3_Bk11_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk11_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk11_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk11_Icon4_Xin, },
	[12] = {XinShouNew_LevelUp_Frame3_Bk12_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk12_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk12_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk12_Icon4_Xin, },
	[13] = {XinShouNew_LevelUp_Frame3_Bk13_Icon1_Xin, XinShouNew_LevelUp_Frame3_Bk13_Icon2_Xin, XinShouNew_LevelUp_Frame3_Bk13_Icon3_Xin, XinShouNew_LevelUp_Frame3_Bk13_Icon4_Xin, },
	}
	--m£t biên thßþng m²i ðáng thß·ng cho tri¬n lãm khuông
	g_XinShouNew_LevelUp_Frames =
	{
		[1] = XinShouNew_LevelUp_Frame3_Bk1, [2] = XinShouNew_LevelUp_Frame3_Bk2, [3] = XinShouNew_LevelUp_Frame3_Bk3, [4] = XinShouNew_LevelUp_Frame3_Bk4,
		[5] = XinShouNew_LevelUp_Frame3_Bk5, [6] = XinShouNew_LevelUp_Frame3_Bk6, [7] = XinShouNew_LevelUp_Frame3_Bk7, [8] = XinShouNew_LevelUp_Frame3_Bk8,
		[9] = XinShouNew_LevelUp_Frame3_Bk9, [10] = XinShouNew_LevelUp_Frame3_Bk10, [11] = XinShouNew_LevelUp_Frame3_Bk11, [12] = XinShouNew_LevelUp_Frame3_Bk12,
		[13] = XinShouNew_LevelUp_Frame3_Bk13,
	}
	--m£t biên [lînh thß·ng cho] cái nút bi¬u
	g_XinShouNew_LevelUp_GetGiftsButtonList =
	{
		[1] = XinShouNew_LevelUp_Frame3_Bk1_Button1,
		[2] = XinShouNew_LevelUp_Frame3_Bk2_Button1,
		[3] = XinShouNew_LevelUp_Frame3_Bk3_Button1,
		[4] = XinShouNew_LevelUp_Frame3_Bk4_Button1,
		[5] = XinShouNew_LevelUp_Frame3_Bk5_Button1,
		[6] = XinShouNew_LevelUp_Frame3_Bk6_Button1,
		[7] = XinShouNew_LevelUp_Frame3_Bk7_Button1,
		[8] = XinShouNew_LevelUp_Frame3_Bk8_Button1,
		[9] = XinShouNew_LevelUp_Frame3_Bk9_Button1,
		[10] = XinShouNew_LevelUp_Frame3_Bk10_Button1,
		[11] = XinShouNew_LevelUp_Frame3_Bk11_Button1,
		[12] = XinShouNew_LevelUp_Frame3_Bk12_Button1,
		[13] = XinShouNew_LevelUp_Frame3_Bk13_Button1,
	}
	--[Tân phøc sung sß¾ng nguy®t ·thång c¤p t£ng häo l­] End
	
	--2023 Tân [Tân phøc sung sß¾ng nguy®t ·thång c¤p t£ng häo l­] Begin
	
	g_XinShouNew_LevelUp_List_2023 = XinShouNew_LevelUp2_Frame3_List
	
	g_XinShouNew_LevelUp_List_2025 = XinShouNew_LevelUp3_Frame3_List

	--2023 Tân [Tân phøc sung sß¾ng nguy®t ·thång c¤p t£ng häo l­] End	
	

	-- anh hùng Bách Bäo Nang begin
	g_XinShouNew_BaiBao_Bk = {
		[1] = XinShouNew_BaiBao_Frame3_Bk1,
		[2] = XinShouNew_BaiBao_Frame3_Bk2,
		[3] = XinShouNew_BaiBao_Frame3_Bk3,
		[4] = XinShouNew_BaiBao_Frame3_Bk4,
		[5] = XinShouNew_BaiBao_Frame3_Bk5,
		[6] = XinShouNew_BaiBao_Frame3_Bk6,

	}
	--m£t biên thßþng bi¬u hi®n thß·ng cho v§t ph¦m ICONbi¬u
	g_XinShouNew_BaiBao_GiftsIcons =
	{
	[1] = {XinShouNew_BaiBao_Frame3_Bk1_Icon1, XinShouNew_BaiBao_Frame3_Bk1_Icon2, XinShouNew_BaiBao_Frame3_Bk1_Icon3, XinShouNew_BaiBao_Frame3_Bk1_Icon4, }, 
	[2] = {XinShouNew_BaiBao_Frame3_Bk2_Icon1, XinShouNew_BaiBao_Frame3_Bk2_Icon2, XinShouNew_BaiBao_Frame3_Bk2_Icon3, XinShouNew_BaiBao_Frame3_Bk2_Icon4, }, 
	[3] = {XinShouNew_BaiBao_Frame3_Bk3_Icon1, XinShouNew_BaiBao_Frame3_Bk3_Icon2, XinShouNew_BaiBao_Frame3_Bk3_Icon3, XinShouNew_BaiBao_Frame3_Bk3_Icon4, }, 
	[4] = {XinShouNew_BaiBao_Frame3_Bk4_Icon1, XinShouNew_BaiBao_Frame3_Bk4_Icon2, XinShouNew_BaiBao_Frame3_Bk4_Icon3, XinShouNew_BaiBao_Frame3_Bk4_Icon4, }, 
	[5] = {XinShouNew_BaiBao_Frame3_Bk5_Icon1, XinShouNew_BaiBao_Frame3_Bk5_Icon2, XinShouNew_BaiBao_Frame3_Bk5_Icon3, XinShouNew_BaiBao_Frame3_Bk5_Icon4, }, 
	[6] = {XinShouNew_BaiBao_Frame3_Bk6_Icon1, XinShouNew_BaiBao_Frame3_Bk6_Icon2, XinShouNew_BaiBao_Frame3_Bk6_Icon3, XinShouNew_BaiBao_Frame3_Bk6_Icon4, }, 
	}

	g_XinShouNew_BaiBao_GiftsIconImages =
	{
	[1] = {XinShouNew_BaiBao_Frame3_Bk1_Icon1_Xin, XinShouNew_BaiBao_Frame3_Bk1_Icon2_Xin, XinShouNew_BaiBao_Frame3_Bk1_Icon3_Xin, XinShouNew_BaiBao_Frame3_Bk1_Icon4_Xin, }, 
	[2] = {XinShouNew_BaiBao_Frame3_Bk2_Icon1_Xin, XinShouNew_BaiBao_Frame3_Bk2_Icon2_Xin, XinShouNew_BaiBao_Frame3_Bk2_Icon3_Xin, XinShouNew_BaiBao_Frame3_Bk2_Icon4_Xin, }, 
	[3] = {XinShouNew_BaiBao_Frame3_Bk3_Icon1_Xin, XinShouNew_BaiBao_Frame3_Bk3_Icon2_Xin, XinShouNew_BaiBao_Frame3_Bk3_Icon3_Xin, XinShouNew_BaiBao_Frame3_Bk3_Icon4_Xin, }, 
	[4] = {XinShouNew_BaiBao_Frame3_Bk4_Icon1_Xin, XinShouNew_BaiBao_Frame3_Bk4_Icon2_Xin, XinShouNew_BaiBao_Frame3_Bk4_Icon3_Xin, XinShouNew_BaiBao_Frame3_Bk4_Icon4_Xin, }, 
	[5] = {XinShouNew_BaiBao_Frame3_Bk5_Icon1_Xin, XinShouNew_BaiBao_Frame3_Bk5_Icon2_Xin, XinShouNew_BaiBao_Frame3_Bk5_Icon3_Xin, XinShouNew_BaiBao_Frame3_Bk5_Icon4_Xin, }, 
	[6] = {XinShouNew_BaiBao_Frame3_Bk6_Icon1_Xin, XinShouNew_BaiBao_Frame3_Bk6_Icon2_Xin, XinShouNew_BaiBao_Frame3_Bk6_Icon3_Xin, XinShouNew_BaiBao_Frame3_Bk6_Icon4_Xin, }, 
	}

	--m£t biên [lînh thß·ng cho] cái nút bi¬u
	g_XinShouNew_BaiBao_GetGiftsButtonList =
	{
		[1] = XinShouNew_BaiBao_Frame3_Bk1_Button1,
		[2] = XinShouNew_BaiBao_Frame3_Bk2_Button1,
		[3] = XinShouNew_BaiBao_Frame3_Bk3_Button1,
		[4] = XinShouNew_BaiBao_Frame3_Bk4_Button1,
		[5] = XinShouNew_BaiBao_Frame3_Bk5_Button1,
		[6] = XinShouNew_BaiBao_Frame3_Bk6_Button1,
	}

	--m£t biên lînh ði«u ki®n nêu lên Textkh±ng ki®n bi¬u, bày ra c¥n cån cÑ hoàn thành tình hu¯ng ðµng thái bi¬u hi®n =. . . =
	g_XinShouNew_BaiBao_NotifyTipsControlList = 
	{ 
		[1] = { LevelText =  XinShouNew_BaiBao_Frame3_Bk1_Text1_1, YBText = XinShouNew_BaiBao_Frame3_Bk1_Text1_2, CostYBText = XinShouNew_BaiBao_Frame3_Bk1_Text1_2_1, },
		[2] = { LevelText =  XinShouNew_BaiBao_Frame3_Bk2_Text1_1, YBText = XinShouNew_BaiBao_Frame3_Bk2_Text1_2, CostYBText = XinShouNew_BaiBao_Frame3_Bk2_Text1_2_1, },
		[3] = { LevelText =  XinShouNew_BaiBao_Frame3_Bk3_Text1_1, YBText = XinShouNew_BaiBao_Frame3_Bk3_Text1_2, CostYBText = XinShouNew_BaiBao_Frame3_Bk3_Text1_2_1, },
		[4] = { LevelText =  XinShouNew_BaiBao_Frame3_Bk4_Text1_1, YBText = XinShouNew_BaiBao_Frame3_Bk4_Text1_2, CostYBText = XinShouNew_BaiBao_Frame3_Bk4_Text1_2_1, },
		[5] = { LevelText =  XinShouNew_BaiBao_Frame3_Bk5_Text1_1, YBText = XinShouNew_BaiBao_Frame3_Bk5_Text1_2, CostYBText = XinShouNew_BaiBao_Frame3_Bk5_Text1_2_1, },
		[6] = { LevelText =  XinShouNew_BaiBao_Frame3_Bk6_Text1_1, YBText = XinShouNew_BaiBao_Frame3_Bk6_Text1_2, CostYBText = XinShouNew_BaiBao_Frame3_Bk6_Text1_2_1, },
	}

	-- anh hùng Bách Bäo Nang end

	-- giang h° may m¡n tinh begin
	g_XinShouNew_LuckyDraw_GiftsIcons =
	{
	[1] = {XinShouNew_LuckStar_Frame3_Bk2_Icon1, }, 
	[2] = {XinShouNew_LuckStar_Frame3_Bk2_Icon2, }, 
	[3] = {XinShouNew_LuckStar_Frame3_Bk2_Icon3, }, 
	[4] = {XinShouNew_LuckStar_Frame3_Bk2_Icon4, }, 
	[5] = {XinShouNew_LuckStar_Frame3_Bk2_Icon5, }, 
	[6] = {XinShouNew_LuckStar_Frame3_Bk2_Icon6, }, 
	[7] = {XinShouNew_LuckStar_Frame3_Bk2_Icon7, }, 
	[8] = {XinShouNew_LuckStar_Frame3_Bk2_Icon8, }, 
	[9] = {XinShouNew_LuckStar_Frame3_Bk2_Icon9, }, 
	}

	g_XinShouNew_LuckyDraw_GiftsIconImages =
	{
	[1] = {XinShouNew_LuckStar_Frame3_Bk2_Icon1_Xin, }, 
	[2] = {XinShouNew_LuckStar_Frame3_Bk2_Icon2_Xin, }, 
	[3] = {XinShouNew_LuckStar_Frame3_Bk2_Icon3_Xin, }, 
	[4] = {XinShouNew_LuckStar_Frame3_Bk2_Icon4_Xin, }, 
	[5] = {XinShouNew_LuckStar_Frame3_Bk2_Icon5_Xin, }, 
	[6] = {XinShouNew_LuckStar_Frame3_Bk2_Icon6_Xin, }, 
	[7] = {XinShouNew_LuckStar_Frame3_Bk2_Icon7_Xin, }, 
	[8] = {XinShouNew_LuckStar_Frame3_Bk2_Icon8_Xin, }, 
	[9] = {XinShouNew_LuckStar_Frame3_Bk2_Icon9_Xin, }, 
	}
	
	g_XinShouNew_LuckyDraw_GiftLightImage =
	{
	[1] = XinShouNew_LuckStar_Frame3_Bk2_Icon1_Image,
	[2] = XinShouNew_LuckStar_Frame3_Bk2_Icon2_Image,
	[3] = XinShouNew_LuckStar_Frame3_Bk2_Icon3_Image,
	[4] = XinShouNew_LuckStar_Frame3_Bk2_Icon4_Image, 
	[5] = XinShouNew_LuckStar_Frame3_Bk2_Icon5_Image, 
	[6] = XinShouNew_LuckStar_Frame3_Bk2_Icon6_Image,  
	[7] = XinShouNew_LuckStar_Frame3_Bk2_Icon7_Image, 
	[8] = XinShouNew_LuckStar_Frame3_Bk2_Icon8_Image, 
	[9] = XinShouNew_LuckStar_Frame3_Bk2_Icon9_Image,  
	}
	-- giang h° may m¡n tinh end 


	g_HaoXialuRed[1]  = XinShouNew_Heroes_RoadBK_day1_Button1_tips;
	g_HaoXialuRed[2]  = XinShouNew_Heroes_RoadBK_day2_Button1_tips;
	g_HaoXialuRed[3]  = XinShouNew_Heroes_RoadBK_day3_Button1_tips;
	g_HaoXialuRed[4]  = XinShouNew_Heroes_RoadBK_day4_Button1_tips;
	g_HaoXialuRed[5]  = XinShouNew_Heroes_RoadBK_day5_Button1_tips;
	g_HaoXialuRed[6]  = XinShouNew_Heroes_RoadBK_day6_Button1_tips;	
	g_HaoXialuRed[7]  = XinShouNew_Heroes_RoadBK_day7_Button1_tips;	
	
	XinShouNew_SheJiaoInit()	
	XinShouNew_SheJiaoNew_Init()
	
	XinShouNew_LuckyDraw2023_Init()
end

--===============================================
-- SetButtonPos()
--===============================================
function XinShouNew_SetButtonPos()
	g_XinShouNew_Frames =
	{
		[1] = XinShouNew_DoubleExp_RewardFrame,
		[2] = XinShouNew_Seven_DayFrame,
		[4] = XinShouNew_SaveUp_RewardFrame,
		[6] = XinShouNew_Time_LimitFrame,
		[7] = XinShouNew_Heroes_RoadFrame,
		[8] = XinShouNew_Supe_ValueFrame,
		[9] = XinShouNew_LevelUp_RewardFrame,
		[11] = XinShouNew_BaiBao_RewardFrame,
		[12] = XinShouNew_LuckStar_RewardFrame,
		[14]= XinShouNew_SheJiaoDaRen_RewardFrame,
		[15] = XinShouNew_SheJiaoFrame,
		[3] = XinShouNew_Seven2_DayFrame,
		[5] = XinShouNew_SaveUp2_RewardFrame,
		[10] = XinShouNew_LevelUp2_RewardFrame,
		[13] = XinShouNew_LuckStar2_RewardFrame,
	}
	g_XinShouNew_Button[1] 	= XinShouNew_Button01; --
	g_XinShouNew_Button[2] 	= XinShouNew_Button02; --
	g_XinShouNew_Button[3] 	= XinShouNew_Button03;
	g_XinShouNew_Button[4] 	= XinShouNew_Button04;
	g_XinShouNew_Button[5] 	= XinShouNew_Button05;
	g_XinShouNew_Button[6] 	= XinShouNew_Button06;
	g_XinShouNew_Button[7] 	= XinShouNew_Button07;
	g_XinShouNew_Button[8] 	= XinShouNew_Button08;
	g_XinShouNew_Button[9] 	= XinShouNew_Button09;
	g_XinShouNew_Button[10] = XinShouNew_Button10;
	g_XinShouNew_Button[11] = XinShouNew_Button11;
	
	g_XinShouNew_Button[12] = XinShouNew_Button12;
	g_XinShouNew_Button[13] = XinShouNew_Button13;
	g_XinShouNew_Button[14] = XinShouNew_Button14;
	g_XinShouNew_Button[15] = XinShouNew_Button15;

	g_XinShouNew_Tip[1] 		= XinShouNew_Button01tips;
	g_XinShouNew_Tip[2] 		= XinShouNew_Button02tips;
	g_XinShouNew_Tip[3] 		= XinShouNew_Button03tips;
	g_XinShouNew_Tip[4] 		= XinShouNew_Button04tips;
	g_XinShouNew_Tip[5] 		= XinShouNew_Button05tips;
	g_XinShouNew_Tip[6] 		= XinShouNew_Button06tips;
	g_XinShouNew_Tip[7] 		= XinShouNew_Button07tips;
	g_XinShouNew_Tip[8] 		= XinShouNew_Button08tips;
	g_XinShouNew_Tip[9] 		= XinShouNew_Button09tips;
	g_XinShouNew_Tip[10] 		= XinShouNew_Button10tips;
	g_XinShouNew_Tip[11] 		= XinShouNew_Button11tips;
	g_XinShouNew_Tip[12] 		= XinShouNew_Button12tips;
	g_XinShouNew_Tip[13] 		= XinShouNew_Button13tips;
	g_XinShouNew_Tip[14] 		= XinShouNew_Button14tips;
	g_XinShouNew_Tip[15] 		= XinShouNew_Button15tips;
	--thü sung
	XinShouNew_ShouChong_LoadControl()
	--2023thü sung
	XinShouNew_ShouChong2_LoadControl()
	--hÕn khi sung giá tr¸ t£ng häo l­
	XinShouNew_LimitedSaveUp_LoadControl()
	--hào hi®p lµ
	g_XinShouNew_Heroes_Road_Button[1] = XinShouNew_Heroes_RoadBK_day1_Button1;
	g_XinShouNew_Heroes_Road_Button[2] = XinShouNew_Heroes_RoadBK_day2_Button1;
	g_XinShouNew_Heroes_Road_Button[3] = XinShouNew_Heroes_RoadBK_day3_Button1;
	g_XinShouNew_Heroes_Road_Button[4] = XinShouNew_Heroes_RoadBK_day4_Button1;
	g_XinShouNew_Heroes_Road_Button[5] = XinShouNew_Heroes_RoadBK_day5_Button1;
	g_XinShouNew_Heroes_Road_Button[6] = XinShouNew_Heroes_RoadBK_day6_Button1;
	g_XinShouNew_Heroes_Road_Button[7] = XinShouNew_Heroes_RoadBK_day7_Button1;

--	g_XinShouNew_Heroes_Road_Button_lock[1] = XinShouNew_Heroes_RoadBK_day1_lock;
--	g_XinShouNew_Heroes_Road_Button_lock[2] = XinShouNew_Heroes_RoadBK_day2_lock;
--	g_XinShouNew_Heroes_Road_Button_lock[3] = XinShouNew_Heroes_RoadBK_day3_lock;
--	g_XinShouNew_Heroes_Road_Button_lock[4] = XinShouNew_Heroes_RoadBK_day4_lock;
--	g_XinShouNew_Heroes_Road_Button_lock[5] = XinShouNew_Heroes_RoadBK_day5_lock;
--	g_XinShouNew_Heroes_Road_Button_lock[6] = XinShouNew_Heroes_RoadBK_day6_lock;
--	g_XinShouNew_Heroes_Road_Button_lock[7] = XinShouNew_Heroes_RoadBK_day7_lock;

end
--===============================================
-- Hide()
--===============================================
function XinShouNew_Hide() 
	XinShouNew_Close()
end

--===============================================
-- Close()
--===============================================
function XinShouNew_Close() 
	g_XinShouNew_ShouChong_LoadFirstTime = 1;
	g_XinShouNew_ShouChong_LastShow_2023 = 0;
	g_XinShouNew_LevelUp_LoadFirstTime   = 1;
	g_XinShouNew_LevelUp_LoadFirstTime_2023 = 1;
	g_XinShouNew_LuckyDraw_LoadFirstTime = 1;
	g_XinShouNew_BaiBao_LoadFirstTime 	 = 1;
	g_XinShouNew_SuperSaveUp_LoadFirstTime = 1;
	g_SheJiaoIsFillIcon 					 = 0;
	g_EventIndex = -1
	this:Hide()
	
end
--===============================================
-- ResetPos()
--===============================================
function XinShouNew_On_ResetPos()
	XinShouNew_Frame:SetProperty("UnifiedPosition", g_XinShouNew_Frame_UnifiedPosition)
end

--===============================================
-- Open()
--===============================================
function  XinShouNew_Open()
	for index=1,table.getn(g_XinShouNew_Event) do
		local event = g_XinShouNew_Event[index]
		event.isShow = 0
	end

	for index=1,table.getn(g_XinShouNew_Button) do
		g_XinShouNew_Button[index]:Hide()
		g_XinShouNew_Tip[index]:Hide()
	end
	
	for index=1,table.getn(g_XinShouNew_Button)  do
		local ButtonState,TipsState = 1,0

		g_Button_StateTemp[index] 	 = ButtonState	
		if index == 2 then
			g_Button_StateTemp[index] = 0 --??????
		elseif index == 4 then
		    g_Button_StateTemp[index] = 0 --????
		elseif index == 7 then
		    g_Button_StateTemp[index] = 0 --????
		elseif index == 9 then
		    g_Button_StateTemp[index] = 0 --????		
		elseif index == 12 then
		    g_Button_StateTemp[index] = 0 --????		
		elseif index == 14 then
		    g_Button_StateTemp[index] = 0 --????			
		elseif index == 15 then
		    g_Button_StateTemp[index] = 0 --????		
		end		
	end
	
	local buttonId = 1
	for index=1,table.getn(g_XinShouNew_Event) do
		local isButtonShow = g_Button_StateTemp[index]
		local isTipsShow   = g_Tips_StateTemp[index]
		local event  = g_XinShouNew_Event[index]
		if isButtonShow == 1 then
			g_XinShouNew_Button[buttonId]:SetText(event.text)
			g_XinShouNew_Button[buttonId]:Show()
			if isTipsShow == 1 then
				g_XinShouNew_Tip[buttonId]:Show()
			end
			event.isShow = 1
			buttonId = buttonId+1
		end
	end
	
	XinShouNew_Project_Clicked( 1 )
	this:Show()

end

--===============================================
-- Clicked() tìm ðßþc chân chính hàm s¯
--===============================================
function XinShouNew_Project_Clicked(clickId)
	if(clickId == g_XinShouNew_LastClickedId) then
		return
	end
	local curTime = OSAPI:GetTickCount();
	if ( curTime - g_XinShouNew_ButtonLastTime < g_XinShouNew_ButtonCDTime * 1000) then
   	for index=1,table.getn(g_XinShouNew_Button) do
			if index==g_XinShouNew_LastClickedId then
				g_XinShouNew_Button[index]:SetCheck(1)
			else
				g_XinShouNew_Button[index]:SetCheck(0)
			end
		end
   	PushDebugMessage("#{ZYPT_081127_2}"); --????????????????
		return
	end
	g_XinShouNew_ButtonLastTime = curTime;

	local buttonId = 0
	for index=1,table.getn(g_XinShouNew_Event) do
		local event = g_XinShouNew_Event[index]
		if event.isShow == 1 then
			buttonId = buttonId + 1
			if buttonId == clickId then
				g_EventIndex = index
				break
			end
		end
	end

	for index=1,table.getn(g_XinShouNew_Button) do
		if index==clickId then
			g_XinShouNew_Button[index]:SetCheck(1)
		else
			g_XinShouNew_Button[index]:SetCheck(0)
		end
	end
	g_XinShouNew_LastClickedId = clickId

	for index=1,table.getn(g_XinShouNew_Frames) do
		if index~=g_EventIndex then
			g_XinShouNew_Frames[index]:Hide()
		else
			g_XinShouNew_Frames[index]:Show()
		end
	end
	if g_EventIndex==1 then
		XinShouNew_DoubleExp_Show()	--?????
	elseif g_EventIndex==2 then
		XinShouNew_7Day_Show(0) --7????
	elseif g_EventIndex==4 then
		XinShouNew_ShouChong_Show(1)	--?????
	elseif g_EventIndex==6 then
		XinShouNew_LimitedSaveUp_Show(1)--???????
	elseif g_EventIndex==7 then
		XinShouNew_Heroes_Road_Ask()	--?????
	elseif g_EventIndex == 8 then 
		XinShouNew_SuperSaveUp_Show()  -- ?????
	elseif g_EventIndex == 9 then  --?????
		XinShouNew_LevelUp_OnShow(1)
	elseif g_EventIndex == 11 then  --????? 
		g_XinShouNew_HeroBag_IsShowTips = 0;
		g_Tips_StateTemp[11] = 0
		XinShouNew_BaiBao_OnShow(1)
		XinShouNew_ShowButtonTips()
	elseif g_EventIndex == 12 then  --?????
		XinShouNew_LuckyDraw_Show(1)
	elseif g_EventIndex == 14 then --????
		XinShouNew_SheJiaoDaRen_Show()
	elseif g_EventIndex == 15 then --???????
		XinShouNew_SheJiaoNew_Show()
	elseif g_EventIndex==3 then
		XinShouNew_7Day2_Show(0) --7????2023
	elseif g_EventIndex==5 then
		XinShouNew_ShouChong2_Show(1)	--?????2023
	elseif g_EventIndex==10 then
		XinShouNew_LevelUp2_OnShow(1)  --?????2023
	elseif g_EventIndex == 13 then --???????
		XinShouNew_LuckyDraw2023_Show()
	else
		return
	end
	this:Show()
end
--===============================================
-- thiªt trí Button ti¬u ði¬m ðö
--===============================================
function XinShouNew_ShowButtonTips()   --nIndex,nIsShow
 
	local buttonId = 1
	for index=1,table.getn(g_XinShouNew_Event) do
		local isButtonShow = g_Button_StateTemp[index]
		local isTipsShow   = g_Tips_StateTemp[index] 
		if isButtonShow == 1 then 
			if isTipsShow == 1 then
				g_XinShouNew_Tip[buttonId]:Show() 
			else
				g_XinShouNew_Tip[buttonId]:Hide()
			end 
			buttonId = buttonId+1
		end
	end 
	
	local IsHideMiniMapPoint = 0
	for index=1,table.getn(g_Tips_StateTemp) do
		if g_Tips_StateTemp[index] == 1 then
			IsHideMiniMapPoint = 1
			break
		end
	end 
	PushEvent("UI_COMMAND", 2018013002, IsHideMiniMapPoint)
end
--===============================================
-- Song l¥n vui ng¤t tr¶i  -begin
--===============================================

--Song l¥n vui ng¤t tr¶i begin 
function XinShouNew_DoubleExp_Show( )
	--Song l¥n kinh nghi®m th¶i gian  
	--Song l¥n công lñc giá tr¸ th¶i gian
	local eEndTime = DataPool:GetPlayerMission_DataRound(340)
	local deEndYear = math.floor(eEndTime/1000000)
	local deEndMon = math.mod(math.floor(eEndTime/10000),100)
	local deEndDay = math.mod(math.floor(eEndTime/100),100)
	local deEndHour = math.mod(eEndTime,100)
	local dexpText 		= ScriptGlobal_Format("#{XSJNH_180111_30}", deEndYear,deEndMon,deEndDay,deEndHour)
		
	XinShouNew_DoubleExp_T_Text:SetText(dexpText)

end

--Song l¥n vui ng¤t tr¶i end

--===============================================
-- Song l¥n vui ng¤t tr¶i  -end
--===============================================

--===============================================
-- 7 ngày hiªn häo l­  -begin
--===============================================



--===============================================
-- 7 ngày hiªn häo l­  -end
--===============================================

--===============================================
-- thü sung hß·ng häo l­ -begin
--===============================================
function XinShouNew_ShouChong_LoadControl()
	g_XinShouNew_ShouChong_GiftsIcons[1] = XinShouNew_SaveUp_Right_ShowA;
	g_XinShouNew_ShouChong_GiftsIcons[2] = XinShouNew_SaveUp_Right_ShowB;
	g_XinShouNew_ShouChong_GiftsIcons[3] = XinShouNew_SaveUp_Right_ShowC;
	g_XinShouNew_ShouChong_GiftsIcons[4] = XinShouNew_SaveUp_Right_ShowD;
end

function XinShouNew_ShouChong_Show(ShowTime)
	XinShouNew_ShouChong_FlushWindow()		--??????????,???????,???????
end
function XinShouNew_ShouChong_UpdateButtonReq()
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetSaveUpGiftsButtonState" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 892753 );				-- ????
		Set_XSCRIPT_ParamCount( 0 );				-- ????
	Send_XSCRIPT()
end
function XinShouNew_ShouChong_UpdateButtonState()
	XinShouNew_ShouChong_FlushWindow()
end
function XinShouNew_ShouChong_FlushWindow()
	--nªu là l¥n ð¥u tiên thuyên chuy¬n thØ hàm s¯, c¥n s¨ v§t ph¦m thß·ng cho thêm täi ðªn bi¬u hi®n m£t biên thßþng
	if g_XinShouNew_ShouChong_LoadFirstTime == 1 then
		for i = 1,  table.getn(g_XinShouNew_ShouChong_Gifts) do
			local GiftItemID	=		g_XinShouNew_ShouChong_Gifts[i].GiftItemID
			local GiftItemNum	= 	g_XinShouNew_ShouChong_Gifts[i].num
			local theAction = DataPool:CreateActionItemForShow(GiftItemID, GiftItemNum)
			if theAction:GetID() ~= 0 then
				g_XinShouNew_ShouChong_GiftsIcons[i]:SetActionItem(theAction:GetID());
				g_XinShouNew_ShouChong_GiftsIcons[i]:Show();
			end
		end
		g_XinShouNew_ShouChong_LoadFirstTime = 0
	end
	g_XinShouNew_ShouChong_ButtonState = 0
	local nTimes= DataPool:GetPlayerMission_DataRound(342) 
	if nTimes > 200 then
		g_XinShouNew_ShouChong_ButtonState = 1
	end
	local nPnd = DataPool:LuaFnGetMF(564)
	if nPnd > 0 then
		g_XinShouNew_ShouChong_ButtonState = 2
	end
	
	if g_XinShouNew_ShouChong_ButtonState == 0 then
		XinShouNew_SaveUp_Right_Button1 : SetProperty("NormalImage","set:XSYNew01 image:XSYNew_LKCZ_Normal")
		XinShouNew_SaveUp_Right_Button1 : SetProperty("HoverImage" ,"set:XSYNew01 image:XSYNew_LKCZ_Hover")
		XinShouNew_SaveUp_Right_Button1 : SetProperty("PushedImage","set:XSYNew01 image:XSYNew_LKCZ_Pushed")
		XinShouNew_SaveUp_Right_ConditionText:SetText(ScriptGlobal_Format("#{XSJNH_180111_55}", 0))
		XinShouNew_SaveUp_Right_Button1 : Enable()
	elseif g_XinShouNew_ShouChong_ButtonState == 1 then
		XinShouNew_SaveUp_Right_Button1 : SetProperty("NormalImage","set:XSYNew01 image:XSYNew_LQCZJL_Normal")
		XinShouNew_SaveUp_Right_Button1 : SetProperty("HoverImage" ,"set:XSYNew01 image:XSYNew_LQCZJL_Hover")
		XinShouNew_SaveUp_Right_Button1 : SetProperty("PushedImage","set:XSYNew01 image:XSYNew_LQCZJL_Pushed")
		XinShouNew_SaveUp_Right_Button1 : Show()
		XinShouNew_SaveUp_Right_Button1 : Enable()
		XinShouNew_SaveUp_Right_ConditionText:SetText("#{XSJNH_180111_56}")
	elseif g_XinShouNew_ShouChong_ButtonState == 2 then
		XinShouNew_SaveUp_Right_Button1 : SetProperty("DisabledImage","set:XSYNew01 image:XSYNew_LQCZJL_Disabled")
		XinShouNew_SaveUp_Right_Button1 : Disable()
		XinShouNew_SaveUp_Right_ConditionText:SetText(ScriptGlobal_Format("#{XSJNH_180111_56}", 200))
	end
end
function XinShouNew_ShouChong_GetGiftsForCostYuanBao()
	--ði trß¾c sung giá tr¸
	if g_XinShouNew_ShouChong_ButtonState == 0 then
	  local bflg =YuanbaoExange()
	  if bflg~= 1 then
	   return ;
	  end
		Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("AskOpenDuihuanWindow");
		Set_XSCRIPT_ScriptID(181000);
		--Set_XSCRIPT_Parameter(2,shopB);
		Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForSaveUp" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 892753 );				-- ????
		Set_XSCRIPT_Parameter( 0, 1 );		-- ???
		Set_XSCRIPT_ParamCount( 1 );				-- ????
	Send_XSCRIPT()
end

--===============================================
-- thü sung hß·ng häo l­  -end
--===============================================

--===============================================
-- thü sung hß·ng häo l­ 2023-begin
--===============================================
function XinShouNew_ShouChong2_LoadControl()
	g_XinShouNew_ShouChong_GiftsIcons_2023[1] = XinShouNew_SaveUp2_Right_ShowA;
	g_XinShouNew_ShouChong_GiftsIcons_2023[2] = XinShouNew_SaveUp2_Right_ShowB;
	g_XinShouNew_ShouChong_GiftsIcons_2023[3] = XinShouNew_SaveUp2_Right_ShowC;
	
	g_XinShouNew_ShouChong_BKImg_2023[1] = XinShouNew_SaveUp2BK1
	g_XinShouNew_ShouChong_BKImg_2023[2] = XinShouNew_SaveUp2BK2
	g_XinShouNew_ShouChong_BKImg_2023[3] = XinShouNew_SaveUp2BK3
	
end

function XinShouNew_ShouChong2_Show(ShowTime)
	XinShouNew_ShouChong2_FlushWindow()		--??????????,???????,???????
end
function XinShouNew_ShouChong2_UpdateButtonReq()
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetSaveUpGiftsButtonState_2023" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 998411 );				-- ????
		Set_XSCRIPT_ParamCount( 0 );				-- ????
	Send_XSCRIPT()
end
function XinShouNew_ShouChong2_UpdateButtonState()
	XinShouNew_ShouChong2_FlushWindow()
end

---!!!reloadscript =XinShouNew
function XinShouNew_ShouChong2_FlushWindow()
	g_XinShouNew_ShouChong_CurGiftLevel_2023 = 1
	local nYuanBao = {10000,50000,100000}
	local nTimes= DataPool:GetPlayerMission_DataRound(342) 
	
	g_XinShouNew_ShouChong_CurExch_2023 = nTimes
	local Level1 = DataPool:LuaFnGetMF(g_MF_ShouChong_Gifts_2023[1])
	local Level2 = DataPool:LuaFnGetMF(g_MF_ShouChong_Gifts_2023[2])
	local Level3 = DataPool:LuaFnGetMF(g_MF_ShouChong_Gifts_2023[3])
	if  Level1 == 0  and nTimes >= nYuanBao[1] then
		g_XinShouNew_ShouChong_ButtonState_2023 = 1
	end
	if  Level2 == 0  and nTimes >= nYuanBao[2] then
		g_XinShouNew_ShouChong_ButtonState_2023 = 1
	end
	if  Level3 == 0  and nTimes >= nYuanBao[3] then
		g_XinShouNew_ShouChong_ButtonState_2023 = 1
	end
	if Level1 == 1 then
		g_XinShouNew_ShouChong_CurGiftLevel_2023 = 2
	end
	if Level2 == 1 then
		g_XinShouNew_ShouChong_CurGiftLevel_2023 = 3
	end
	if Level3 == 1 then
		g_XinShouNew_ShouChong_ButtonState_2023 = 2
	end
	
	---XinShouNew_SaveUp2_Right_ConditionText:Hide()
	--nªu là l¥n ð¥u tiên thuyên chuy¬n thØ hàm s¯, c¥n s¨ v§t ph¦m thß·ng cho thêm täi ðªn bi¬u hi®n m£t biên thßþng
	if g_XinShouNew_ShouChong_LastShow_2023 == 0 or g_XinShouNew_ShouChong_LastShow_2023 ~= g_XinShouNew_ShouChong_CurGiftLevel_2023 then
		for i = 1,  table.getn(g_XinShouNew_ShouChong_Gifts_2023[g_XinShouNew_ShouChong_CurGiftLevel_2023]) do
			local GiftItemID	=	g_XinShouNew_ShouChong_Gifts_2023[g_XinShouNew_ShouChong_CurGiftLevel_2023][i].GiftItemID
			local GiftItemNum	= 	g_XinShouNew_ShouChong_Gifts_2023[g_XinShouNew_ShouChong_CurGiftLevel_2023][i].num
			local theAction = DataPool:CreateBindActionItemForShow(GiftItemID, GiftItemNum)
			if theAction:GetID() ~= 0 then
				g_XinShouNew_ShouChong_GiftsIcons_2023[i]:SetActionItem(theAction:GetID());
				g_XinShouNew_ShouChong_GiftsIcons_2023[i]:Show();
			end
		end
		g_XinShouNew_ShouChong_LastShow_2023 = g_XinShouNew_ShouChong_CurGiftLevel_2023
	end
	
	for i = 1,3 do
		g_XinShouNew_ShouChong_BKImg_2023[i]:Hide()	
	end
	g_XinShouNew_ShouChong_BKImg_2023[g_XinShouNew_ShouChong_CurGiftLevel_2023]:Show()	
	
	if g_XinShouNew_ShouChong_ButtonState_2023 == 0 then  --??????
		XinShouNew_SaveUp2_Right_Button1 : SetProperty("NormalImage","set:XSYNew01 image:XSYNew_LKCZ_Normal")
		XinShouNew_SaveUp2_Right_Button1 : SetProperty("HoverImage" ,"set:XSYNew01 image:XSYNew_LKCZ_Hover")
		XinShouNew_SaveUp2_Right_Button1 : SetProperty("PushedImage","set:XSYNew01 image:XSYNew_LKCZ_Pushed")
		if g_XinShouNew_ShouChong_CurGiftLevel_2023 == 1 then
			XinShouNew_SaveUp2_Right_ConditionText:SetText(ScriptGlobal_Format("#{XSJNH_180111_55}", 0))
		elseif g_XinShouNew_ShouChong_CurGiftLevel_2023 == 2 then
			XinShouNew_SaveUp2_Right_ConditionText:SetText(ScriptGlobal_Format("#{XSJNH_230209_07}", g_XinShouNew_ShouChong_CurExch_2023))
		elseif g_XinShouNew_ShouChong_CurGiftLevel_2023 == 3 then
			XinShouNew_SaveUp2_Right_ConditionText:SetText(ScriptGlobal_Format("#{XSJNH_230209_08}", g_XinShouNew_ShouChong_CurExch_2023))
		end

		XinShouNew_SaveUp2_Right_Button1 : Enable()
	elseif g_XinShouNew_ShouChong_ButtonState_2023 == 1 then  --??
		XinShouNew_SaveUp2_Right_Button1 : SetProperty("NormalImage","set:XSYNew01 image:XSYNew_LQCZJL_Normal")
		XinShouNew_SaveUp2_Right_Button1 : SetProperty("HoverImage" ,"set:XSYNew01 image:XSYNew_LQCZJL_Hover")
		XinShouNew_SaveUp2_Right_Button1 : SetProperty("PushedImage","set:XSYNew01 image:XSYNew_LQCZJL_Pushed")
		XinShouNew_SaveUp2_Right_Button1 : Show()
		XinShouNew_SaveUp2_Right_Button1 : Enable()
		if g_XinShouNew_ShouChong_CurGiftLevel_2023 == 1 then
			XinShouNew_SaveUp2_Right_ConditionText:SetText("#{XSJNH_180111_56}")
		elseif g_XinShouNew_ShouChong_CurGiftLevel_2023 == 2 then
			XinShouNew_SaveUp2_Right_ConditionText:SetText("#{XSJNH_230209_09}")
		elseif g_XinShouNew_ShouChong_CurGiftLevel_2023 == 3 then
			XinShouNew_SaveUp2_Right_ConditionText:SetText("#{XSJNH_230209_10}")
		end
	elseif g_XinShouNew_ShouChong_ButtonState_2023 == 2 then  --???
		XinShouNew_SaveUp2_Right_Button1 : SetProperty("DisabledImage","set:XSYNew01 image:XSYNew_LQCZJL_Disabled")
		XinShouNew_SaveUp2_Right_Button1 : Disable()
		if g_XinShouNew_ShouChong_CurGiftLevel_2023 == 1 then
			XinShouNew_SaveUp2_Right_ConditionText:SetText(ScriptGlobal_Format("#{XSJNH_180111_56}", 200))
		elseif g_XinShouNew_ShouChong_CurGiftLevel_2023 == 2 then
			XinShouNew_SaveUp2_Right_ConditionText:SetText(ScriptGlobal_Format("#{XSJNH_230209_07}", 800))
		elseif g_XinShouNew_ShouChong_CurGiftLevel_2023 == 3 then
			XinShouNew_SaveUp2_Right_ConditionText:SetText("#{XSJNH_230209_10}")
		end
	end
	
	
end
function XinShouNew_ShouChong2_GetGiftsForCostYuanBao()
	--ði trß¾c sung giá tr¸
	if g_XinShouNew_ShouChong_ButtonState_2023 == 0 then
		local bflg =YuanbaoExange()
		if bflg~= 1 then
			return ;
		end
		Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("AskOpenDuihuanWindow");
		Set_XSCRIPT_ScriptID(181000);
		--Set_XSCRIPT_Parameter(2,shopB);
		Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
		return
	end
	---PushDebugMessage("XinShouNew_ShouChong2_GetGiftsForCostYuanBao g_XinShouNew_ShouChong_CurGiftLevel_2023 = "..g_XinShouNew_ShouChong_CurGiftLevel_2023)

	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForSaveUp_2023" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 998411 );				-- ????
		Set_XSCRIPT_Parameter( 0, 1 );		-- ???
		Set_XSCRIPT_Parameter( 1, g_XinShouNew_ShouChong_CurGiftLevel_2023 );		-- ??????
		Set_XSCRIPT_ParamCount( 2 );				-- ????
	Send_XSCRIPT()
end

--===============================================
-- thü sung hß·ng häo l­ 2023 -end
--===============================================


--===============================================
-- hÕn khi sung giá tr¸ häo l­ -begin
--===============================================
function XinShouNew_LimitedSaveUp_LoadControl()
	g_XinShouNew_LimitedSaveUp_GiftsIcons[1] = XinShouNew_Time_Mian_ShowA;
	g_XinShouNew_LimitedSaveUp_GiftsIcons[2] = XinShouNew_Time_Mian_ShowB;
	g_XinShouNew_LimitedSaveUp_GiftsIcons[3] = XinShouNew_Time_Mian_ShowC;
	g_XinShouNew_LimitedSaveUp_ButtonDone[1] = XinShouNew_Time_Bottom_day1_done
	g_XinShouNew_LimitedSaveUp_ButtonDone[2] = XinShouNew_Time_Bottom_day3_done
	g_XinShouNew_LimitedSaveUp_ButtonDone[3] = XinShouNew_Time_Bottom_day7_done 
	g_XinShouNew_LimitedSaveUp_Button[1] = XinShouNew_Time_Bottom_day1_Button1
	g_XinShouNew_LimitedSaveUp_Button[2] = XinShouNew_Time_Bottom_day3_Button1
	g_XinShouNew_LimitedSaveUp_Button[3] = XinShouNew_Time_Bottom_day7_Button1
end

function XinShouNew_LimitedSaveUp_Show()
	XinShouNew_LimitedSaveUp_UpdateButtonReq();
	XinShouNew_LimitedSaveUp_FlushWindow(1)		--??????????,???????,???????
end
function XinShouNew_LimitedSaveUp_UpdateButtonReq()
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetLimitedSaveGiftsInfo" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 892689 );				-- ????
		Set_XSCRIPT_ParamCount( 0 );				-- ????
	Send_XSCRIPT()
end
function XinShouNew_LimitedSaveUp_UpdateInfo()
	g_XinShouNew_LimitedSaveUp_RemainDay  = DataPool:GetPlayerMission_DataRound(g_MD_XINSHOU_7DAY_1)
	g_XinShouNew_LimitedSaveUp_RemainTime =  8-g_XinShouNew_LimitedSaveUp_RemainDay
	g_XinShouNew_LimitedSaveUp_Exch 			= DataPool:GetPlayerMission_DataRound(342) 
	g_XinShouNew_LimitedSaveUp_Cost 			= DataPool:GetPlayerMission_DataRound(460)
	for i=1,table.getn(g_XinShouNew_LimitedSaveUp_ButtonState) do
		g_XinShouNew_LimitedSaveUp_ButtonState[i] = Get_XParam_INT(i-1)
	end

	local nFlushIndex = 1;
	for i=1,table.getn(g_XinShouNew_LimitedSaveUp_ButtonState) do
		if g_XinShouNew_LimitedSaveUp_ButtonState[i] ~= 2 then
			nFlushIndex = i;
			break;
		end
	end
	XinShouNew_LimitedSaveUp_FlushWindow(nFlushIndex)
	
end
function XinShouNew_LimitedSaveUp_FlushWindow( Index )
	g_XinShouNew_LimitedSaveUp_CurSelect = 	Index
	local kajiType = 0
	local tableXinShouNew_LimitedSaveUp_Gifts = g_KajiTable_XSJNH[3][kajiType]
	for i = 1,  table.getn(tableXinShouNew_LimitedSaveUp_Gifts[Index]) do
		if g_XinShouNew_LimitedSaveUp_GiftsIcons[i] == nil then
			return
		end
		g_XinShouNew_LimitedSaveUp_GiftsIcons[i]:SetActionItem(-1);
		local GiftItemID	=	tableXinShouNew_LimitedSaveUp_Gifts[Index][i].GiftItemID
		local GiftItemNum	= 	tableXinShouNew_LimitedSaveUp_Gifts[Index][i].num
		local theAction 	= 	DataPool:CreateActionItemForShow(GiftItemID, GiftItemNum)
		if theAction:GetID() ~= 0 then
			g_XinShouNew_LimitedSaveUp_GiftsIcons[i]:SetActionItem(theAction:GetID());
			g_XinShouNew_LimitedSaveUp_GiftsIcons[i]:Show();
		end
	end
	if g_XinShouNew_LimitedSaveUp_ButtonState[Index] == 0 then --???
		XinShouNew_Time_Mian_Button1:Disable()
		XinShouNew_Time_Mian_Info1:SetText(g_XinShouNew_LimitedSaveUp_Content[Index].Content)
		if g_XinShouNew_LimitedSaveUp_RemainTime <= 0 then
			XinShouNew_Time_Mian_Info2:SetText("#{XSJNH_180111_70}")
		else
			if g_XinShouNew_LimitedSaveUp_RemainDay > 0 then
				XinShouNew_Time_Mian_Info2:SetText(ScriptGlobal_Format("#{XSJNH_180111_66}",g_XinShouNew_LimitedSaveUp_RemainDay))
			elseif g_XinShouNew_LimitedSaveUp_RemainDay == 0 and g_XinShouNew_LimitedSaveUp_RemainTime >= 3600 then 
				XinShouNew_Time_Mian_Info2:SetText(ScriptGlobal_Format("#{XSJNH_180111_67}",math.floor(g_XinShouNew_LimitedSaveUp_RemainTime/3600)))
			elseif g_XinShouNew_LimitedSaveUp_RemainTime >= 60 then
				XinShouNew_Time_Mian_Info2:SetText(ScriptGlobal_Format("#{XSJNH_180111_68}",math.floor(g_XinShouNew_LimitedSaveUp_RemainTime/60)))
			elseif g_XinShouNew_LimitedSaveUp_RemainTime < 60 then
				XinShouNew_Time_Mian_Info2:SetText(ScriptGlobal_Format("#{XSJNH_180127_267}",g_XinShouNew_LimitedSaveUp_RemainTime))
			end
		end
			--Exch = 4000, Cost
		if g_XinShouNew_LimitedSaveUp_Exch < g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Exch then
			XinShouNew_Time_Mian_ConditionText1:SetText(ScriptGlobal_Format("#{XSJNH_180111_71}", g_XinShouNew_LimitedSaveUp_Exch,g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Exch))
		else
			XinShouNew_Time_Mian_ConditionText1:SetText(ScriptGlobal_Format("#{XSJNH_180111_73}", g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Exch,g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Exch))
		end
		if g_XinShouNew_LimitedSaveUp_Cost < g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Cost then
			XinShouNew_Time_Mian_ConditionText2:SetText(ScriptGlobal_Format("#{XSJNH_180111_72}", g_XinShouNew_LimitedSaveUp_Cost,g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Cost))
		else
			XinShouNew_Time_Mian_ConditionText2:SetText(ScriptGlobal_Format("#{XSJNH_180111_74}", g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Cost,g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Cost))
		end
		--XinShouNew_Time_Mian_Button1_tips:SetProperty("Tooltip",g_XinShouNew_LimitedSaveUp_Content[Index].Tips)
		XinShouNew_Time_Mian_Button1_tips:SetToolTip(g_XinShouNew_LimitedSaveUp_Content[Index].Tips)
		XinShouNew_Time_Mian_Button1_tips:Show()
		--ti«n tài chßa ðü   thiªt trí hình änh
		if g_XinShouNew_LimitedSaveUp_Exch < g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Exch or g_XinShouNew_LimitedSaveUp_Cost < g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Cost then
			XinShouNew_Time_Mian_Button1:SetProperty("DisabledImage","set:XSYNew02 image:XinShouNew_Time_DisabledWDC")
		else --????
			XinShouNew_Time_Mian_Button1:SetProperty("DisabledImage",g_XinShouNew_LimitedSaveUp_WDCImage[Index].Set.." "..g_XinShouNew_LimitedSaveUp_WDCImage[Index].Image)
		end
	elseif g_XinShouNew_LimitedSaveUp_ButtonState[Index] == 1 then -- ????
		XinShouNew_Time_Mian_Button1:Enable()
		--XinShouNew_Time_Mian_Button1:SetText("#{XSJNH_180111_79}")
		XinShouNew_Time_Mian_Info1:SetText(g_XinShouNew_LimitedSaveUp_Content[Index].Content)
		XinShouNew_Time_Mian_Info2:SetText("#{XSJNH_180111_69}")
		XinShouNew_Time_Mian_ConditionText1:SetText(ScriptGlobal_Format("#{XSJNH_180111_73}", g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Exch,g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Exch))
		XinShouNew_Time_Mian_ConditionText2:SetText(ScriptGlobal_Format("#{XSJNH_180111_74}", g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Cost,g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Cost))
		XinShouNew_Time_Mian_Button1:SetToolTip(g_XinShouNew_LimitedSaveUp_Content[Index].Tips) 
		XinShouNew_Time_Mian_Button1_tips:Hide()
	elseif g_XinShouNew_LimitedSaveUp_ButtonState[Index] == 2 then -- ????
		XinShouNew_Time_Mian_Button1:SetProperty("DisabledImage","set:XSYNew02 image:XinShouNew_Time_DisabledYLQ")
		XinShouNew_Time_Mian_Button1:Disable() 
		XinShouNew_Time_Mian_Info1:SetText(g_XinShouNew_LimitedSaveUp_Content[Index].Content)
		XinShouNew_Time_Mian_Info2:SetText("#{XSJNH_180111_69}")
		XinShouNew_Time_Mian_ConditionText1:SetText(ScriptGlobal_Format("#{XSJNH_180111_73}", g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Exch,g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Exch))
		XinShouNew_Time_Mian_ConditionText2:SetText(ScriptGlobal_Format("#{XSJNH_180111_74}", g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Cost,g_XinShouNew_LimitedSaveUp_GetGiftsCondition[Index].Cost))
		XinShouNew_Time_Mian_Button1_tips:Show()
		XinShouNew_Time_Mian_Button1_tips:SetToolTip(g_XinShouNew_LimitedSaveUp_Content[Index].Tips)
	end
	 
	for i =1 , table.getn(g_XinShouNew_LimitedSaveUp_ButtonDone) do
		if g_XinShouNew_LimitedSaveUp_ButtonState[i] == 2 then
			g_XinShouNew_LimitedSaveUp_ButtonDone[i]:Show()
		else 
			g_XinShouNew_LimitedSaveUp_ButtonDone[i]:Hide()
		end
		if i ~= Index then
			g_XinShouNew_LimitedSaveUp_Button[i]:SetCheck(0)
		else
			g_XinShouNew_LimitedSaveUp_Button[i]:SetCheck(1)
		end
	end 
	
end
function XinShouNew_LimitedSaveUp_GetGiftsForCostYuanBao()
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForLimitedSaveUp" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 892689 );				-- ????
		Set_XSCRIPT_Parameter( 0, tonumber( g_XinShouNew_LimitedSaveUp_CurSelect ) );		-- ???
		Set_XSCRIPT_ParamCount( 1 );				-- ????
	Send_XSCRIPT()
end




--===============================================
-- hÕn khi sung giá tr¸ l­ quy  -end
--===============================================


--===============================================
-- sung giá tr¸ siêu giá tr¸ t£ng -begin
--===============================================
function XinShouNew_SuperSaveUp_LoadControl()
end

function XinShouNew_SuperSaveUp_Show()
	XinShouNew_SuperSaveUp_UpdateButtonReq();
	--XinShouNew_SuperSaveUp_FlushWindow(1)		--· phøc vø khí s¯ li®u phän h°i phía trß¾c, cån cÑ s¯ li®u m¾i b¡t ð¥u giá tr¸, trß¾c bß¾c ð¥u xây dñng m£t biên
	--kh¯ng chª Tân phøc ð£c quy«n cØa hàng cái nút hi¬n ¦n
	XinShouNew_Supe_VIP_Btn:Show()
	--Tân phøc ð£c quy«n ca
	if 1==1  then
		XinShouNew_Supe_ChaKan_Image:Show()
		-- local timel,timeh = Lua_GetTeQuanKaTime("jingtong")
		-- if timeh and timel then
			-- if  timeh > 0  then
				-- --kích hoÕt cao c¤p
				 XinShouNew_Supe_ChaKan_Image:SetProperty("Image","set:Xinfu_Tequan image:zunxiang")
				
				-- local leftdays = math.floor( timeh/1440 )
				-- if leftdays > 0 then
					-- XinShouNew_Supe_ChaKan_Image:SetToolTip( ScriptGlobal_Format("#{XFTQ_230203_91}",leftdays) )
				-- else
					-- XinShouNew_Supe_ChaKan_Image:SetToolTip("#{XFTQ_230203_92}")
				-- end
			-- elseif  timel > 0 then
				-- --kích hoÕt bình thß¶ng
				-- XinShouNew_Supe_ChaKan_Image:SetProperty("Image","set:Xinfu_Tequan image:youxiang")
				-- local leftdays = math.floor( timel/1440 )
				-- if leftdays > 0 then
					-- XinShouNew_Supe_ChaKan_Image:SetToolTip( ScriptGlobal_Format("#{XFTQ_230203_89}",leftdays) )
				-- else
					-- XinShouNew_Supe_ChaKan_Image:SetToolTip("#{XFTQ_230203_90}")
				-- end
			-- else
				-- XinShouNew_Supe_ChaKan_Image:SetProperty("Image","set:Xinfu_Tequan image:weijihuo")
				-- XinShouNew_Supe_ChaKan_Image:SetToolTip("#{XFTQ_230203_93}")
			-- end
		-- end
	else
		XinShouNew_Supe_ChaKan_Image:Hide()
	end
end
function XinShouNew_SuperSaveUp_UpdateButtonReq()
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetSuperSaveUpGiftsInfo" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 892690 );				-- ????
		Set_XSCRIPT_ParamCount( 0 );				-- ????
	Send_XSCRIPT()
end
function ScriptGlobal_MathCilCompute_1_InEx(nData)
	local nTab = {}
	for i = 1,10 do
		nTab[i] = math.mod(math.floor(nData/10 ^ (i - 1)),10)
	end
	return nTab
end
function XinShouNew_SuperSaveUp_UpdateInfo() 

	-- g_XinShouNew_SuperSaveUp_ScrollbarPosition = XinShouNew_Supe_MianList:GetVertScrollbarPosition()
	XinShouNew_SuperSaveUp_FlushWindow()
end

function XinShouNew_SuperSaveUp_FlushWindow()
		
	g_XinShouNew_SuperSaveUp_Exch  = Get_XParam_INT( 0 )
	
	g_XinShouNew_SuperSaveUp_Cost  = Get_XParam_INT( 1 )
	local ButtonState = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	for i = 1,20 do
		if g_XinShouNew_SuperSaveUp_Exch >= g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch  then
			ButtonState[i] = 1
			
		end
		if  DataPool:LuaFnGetMF(g_SuperSaveUp[i]) == 1 then
			ButtonState[i] = 2
		end
	end
	
	--nªu là l¥n ð¥u tiên thuyên chuy¬n thØ hàm s¯, c¥n s¨ v§t ph¦m thß·ng cho thêm täi ðªn bi¬u hi®n m£t biên thßþng

	g_XinShouNew_LevelUp_List_2025:Clear()	
	local tableXinShouNew_SuperSaveUp_Gifts = g_KajiTable_XSJNH[1][0]
	for i = 1,  table.getn(tableXinShouNew_SuperSaveUp_Gifts) do
		local bar = g_XinShouNew_LevelUp_List_2025:AddChild("XinShouNew_LevelUp3_Frame3_Bk")
		if not bar then
		   
		end
		g_XinShouNew_LevelUp_List_Item_2025[i] = bar	
		g_XinShouNew_LevelUp_List_Item_2025[i]:GetSubItem("XinShouNew_LevelUp3_Frame3_Bk1_Button1"):SetEvent("Clicked", string.format("XinShouNew_LevelUp3_Frame3_GetGift1(%d)", i))
		bar:GetSubItem("XinShouNew_LevelUp3_Frame3_Bk1"):Show()
		bar:GetSubItem("XinShouNew_LevelUp3_Frame3_Bk_Text"):SetText(g_XinShouNew_LevelUp_ListItemText_2025[i])
		for a = 1,4 do
			bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2025.Normal[a]):Hide();
		end
		for j = 1,  table.getn(tableXinShouNew_SuperSaveUp_Gifts[i]) do
			local GiftItemID	=		tableXinShouNew_SuperSaveUp_Gifts[i][j].GiftItemID
			local GiftItemNum	= 	tableXinShouNew_SuperSaveUp_Gifts[i][j].num
			local theAction 	= 	DataPool:CreateActionItemForShow(GiftItemID, GiftItemNum)
			if theAction:GetID() ~= 0 then 
				bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2025.Normal[j]):SetActionItem(theAction:GetID());
				bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2025.Normal[j]):Show();
			end
		end
		--chßa ðÕt thành
		if ButtonState[i] == 0 then 
			if g_XinShouNew_SuperSaveUp_Exch < g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch then
				local Text1 = ScriptGlobal_Format("#{XSJNH_180111_73}", g_XinShouNew_SuperSaveUp_Exch,g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch)
				bar:GetSubItem("XinShouNew_LevelUp3_Frame3_Bk1_Text1_1"):SetText(Text1)
			else
				local Text1 = ScriptGlobal_Format("#{XSJNH_180111_73}", g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch,g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch)
				bar:GetSubItem("XinShouNew_LevelUp3_Frame3_Bk1_Text1_1"):SetText(Text1)
			end
			g_XinShouNew_LevelUp_List_Item_2025[i]:GetSubItem("XinShouNew_LevelUp3_Frame3_Bk1_Button1") : SetProperty("DisabledImage","set:XSYNew02 image:XinShouNew_Time_DisabledWDC")
			g_XinShouNew_LevelUp_List_Item_2025[i]:GetSubItem("XinShouNew_LevelUp3_Frame3_Bk1_Button1") : Disable()
		--có th¬ lînh
		elseif ButtonState[i] == 1 then 
			local Text1 = ScriptGlobal_Format("#{XSJNH_180111_73}", g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch,g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch)
			bar:GetSubItem("XinShouNew_LevelUp3_Frame3_Bk1_Text1_1"):SetText(Text1)
			g_XinShouNew_LevelUp_List_Item_2025[i]:GetSubItem("XinShouNew_LevelUp3_Frame3_Bk1_Button1") : Enable()
		--ðã lînh
		elseif ButtonState[i] == 2 then  
			local Text1 = ScriptGlobal_Format("#{XSJNH_180111_73}", g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch,g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch)
			bar:GetSubItem("XinShouNew_LevelUp3_Frame3_Bk1_Text1_1"):SetText(Text1)
			-- g_XinShouNew_LevelUp_List_Item_2025[i]:GetSubItem("XinShouNew_LevelUp3_Frame3_Bk1_Button1") : SetProperty("DisabledImage","set:XSYNew2023 image:YLQ")
			g_XinShouNew_LevelUp_List_Item_2025[i]:GetSubItem("XinShouNew_LevelUp3_Frame3_Bk1_Button1") : Disable()
		end
	end

end
function XinShouNew_SuperSaveUp_FlushWindowddd()
	XinShouNew_SuperSaveUp_CleanActionItemInfo()
	XinShouNew_Supe_MianList:CleanAllElement("XinShouNew") 
	local nCurIndex = 0
	local kajiType = 0
	local tableXinShouNew_SuperSaveUp_Gifts = g_KajiTable_XSJNH[1][kajiType]
	for i = 1,  table.getn(tableXinShouNew_SuperSaveUp_Gifts) do
		local ItemBar = XinShouNew_Supe_MianList:AddItemElement( "SupeValueButton", "LEFT", "XinShouNew","" ,"")
		if ItemBar == nil then
			return
		end
		ItemBar:SetProperty("AchievementBarWindowButtonHover","AchievementHoverSection")
		ItemBar:Setm_newImage(1,g_XinShouNew_LimitedSaveUp_GiftsImage[i].Set, g_XinShouNew_LimitedSaveUp_GiftsImage[i].Image)
		
		for j = 1,  table.getn(tableXinShouNew_SuperSaveUp_Gifts[i]) do
			local itemButton  = 	ItemBar:GetLuaActionButton(j,"XinShouNew")
			local GiftItemID	=		tableXinShouNew_SuperSaveUp_Gifts[i][j].GiftItemID
			local GiftItemNum	= 	tableXinShouNew_SuperSaveUp_Gifts[i][j].num
			local theAction 	= 	DataPool:CreateActionItemForShow(GiftItemID, GiftItemNum)
			if theAction:GetID() ~= 0 then 
				itemButton:SetActionItem(theAction:GetID())
			end
		end
		
		if i == 1 then
			ItemBar:Setm_newImageHide(4)
		end
		--ca C¤p 69 phøc ð® 10ðáng  thß·ng cho chï có 2 cái
		if kajiType == 1 and i == 10 then
			ItemBar:Setm_newImageHide(4)
		end


		--chßa ðÕt thành
		if g_XinShouNew_SuperSaveUp_ButtonState[i] == 0 then 
			--ItemBar:SetButton1Text("#{XSJNH_180111_75}")
			if g_XinShouNew_SuperSaveUp_Exch < g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch then
				local Text1 = ScriptGlobal_Format("#{XSJNH_180111_71}", g_XinShouNew_SuperSaveUp_Exch,g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch)
				ItemBar:Setm_newText(1,Text1)
			else
				local Text1 = ScriptGlobal_Format("#{XSJNH_180111_73}", g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch,g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch)
				ItemBar:Setm_newText(1,Text1)
			end
			if g_XinShouNew_SuperSaveUp_Cost < g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Cost then
				local Text2 = ScriptGlobal_Format("#{XSJNH_180111_72}", g_XinShouNew_SuperSaveUp_Cost,g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Cost)
				ItemBar:Setm_newText(2,Text2)
			else
				local Text2 = ScriptGlobal_Format("#{XSJNH_180111_74}", g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Cost,g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Cost)
				ItemBar:Setm_newText(2,Text2)
			end
			ItemBar:Setm_newImage(7,"CommonFrame34", "SignSummerButton_Weidacheng")
			ItemBar:SetButton1Hide()
			--ItemBar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2023.Consume2[j]):Hide()  
			ItemBar:Setm_newImageShow(7)
		--có th¬ lînh
		elseif g_XinShouNew_SuperSaveUp_ButtonState[i] == 1 then 
			--ItemBar:SetButton1Text("#{XSJNH_180111_79}")
			local Text1 = ScriptGlobal_Format("#{XSJNH_180111_73}", g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch,g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch)
			ItemBar:Setm_newText(1,Text1)
			local Text2 = ScriptGlobal_Format("#{XSJNH_180111_74}", g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Cost,g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Cost)
			ItemBar:Setm_newText(2,Text2)
			--ItemBar:SetButton1Show()
			ItemBar:Setm_newImageHide(7)
			--ðã lînh
			if nCurIndex == 0 then
				nCurIndex = i
			end
		elseif g_XinShouNew_SuperSaveUp_ButtonState[i] == 2 then  
		
			local Text1 = ScriptGlobal_Format("#{XSJNH_180111_73}", g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch,g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Exch)
			ItemBar:Setm_newText(1,Text1)
			local Text2 = ScriptGlobal_Format("#{XSJNH_180111_74}", g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Cost,g_XinShouNew_SuperSaveUp_GetGiftsCondition[i].Cost)
			ItemBar:Setm_newText(2,Text2)
			--ItemBar:SetButton1Hide()
			ItemBar:Setm_newImage(7,"CommonFrame34", "SignSummerButton_Yilingqu")
			ItemBar:Setm_newImageShow(7)
		end
		table.insert(g_XinShouNew_SuperSaveUp_ContentButton, ItemBar) 
	end
	 
	if nCurIndex ~= 0 and g_XinShouNew_SuperSaveUp_LoadFirstTime == 1 then
		g_XinShouNew_SuperSaveUp_LoadFirstTime = 0;
		g_XinShouNew_SuperSaveUp_CurrentSelect = nCurIndex  
		XinShouNew_SuperSaveUp_SetButtonSelected(nCurIndex)
		XinShouNew_Supe_MianList:Flash()
		local curPos = XinShouNew_SuperSaveUp_CalcListScrollPos(g_XinShouNew_SuperSaveUp_CurrentSelect)
		XinShouNew_Supe_MianList:SetVertScrollbarPosition(curPos)
	else
		XinShouNew_Supe_MianList:Flash() 
		XinShouNew_Supe_MianList:SetVertScrollbarPosition(g_XinShouNew_SuperSaveUp_ScrollbarPosition)
	end
end
function XinShouNew_SuperSaveUp_CleanActionItemInfo()
	local nListCount = table.getn(g_XinShouNew_SuperSaveUp_ContentButton)
	if nListCount <= 0 then
		g_XinShouNew_SuperSaveUp_ContentButton = {}
		return
	end
	for i = 1, nListCount do
		if nil ~= g_XinShouNew_SuperSaveUp_ContentButton[i] then
			for j = 1, 3 do
				local itemButton = g_XinShouNew_SuperSaveUp_ContentButton[i]:GetLuaActionButton(j,"XinShouNew")
				if nil ~= itemButton then
					itemButton:SetActionItem(-1)
				end
			end
		end
	end 
	g_XinShouNew_SuperSaveUp_ContentButton = {}
end
function XinShouNew_SuperSaveUp_OnItemClick()
	local sPos,ePos = string.find(arg0, "_auto_element")
	local nIndex = tonumber(string.sub(arg0, ePos + 1, -1))

	if nIndex >= 0 then
		XinShouNew_SuperSaveUp_SetButtonSelected(nIndex + 1)
		XinShouNew_Supe_MianList:Flash()
		g_XinShouNew_SuperSaveUp_CurrentSelect = nIndex 
	end
	  
end

function XinShouNew_SuperSaveUp_OnButton1Click()
	local sPos,ePos = string.find(arg0, "_auto_element")
	local nIndex = tonumber(string.sub(arg0, ePos + 1, -1)) 
	if nIndex >= 0 then 
		XinShouNew_SuperSaveUp_SetButtonSelected(nIndex + 1)
		XinShouNew_Supe_MianList:Flash()
		g_XinShouNew_SuperSaveUp_CurrentSelect = nIndex+1  
		XinShouNew_SuperSaveUp_GetGiftsForCostYuanBao(g_XinShouNew_SuperSaveUp_CurrentSelect)
	end
end
function XinShouNew_LevelUp3_Frame3_GetGift1( Index )
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForSuperSaveUp" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 892690 );				-- ????
		Set_XSCRIPT_Parameter( 0, tonumber(Index) );		-- ???
		Set_XSCRIPT_ParamCount( 1 );					-- ????
	Send_XSCRIPT()
end
function XinShouNew_SuperSaveUp_SetButtonSelected(nIndex)
	for nButtonIndex = 1,table.getn(g_XinShouNew_SuperSaveUp_ContentButton) do
		if nil ~= g_XinShouNew_SuperSaveUp_ContentButton[nButtonIndex] then
			if nButtonIndex ~= nIndex then
				g_XinShouNew_SuperSaveUp_ContentButton[nButtonIndex]:SetBarButtonSelected(false)
			else
				g_XinShouNew_SuperSaveUp_ContentButton[nButtonIndex]:SetBarButtonSelected(true)
			end
		end
	end
end

function XinShouNew_SuperSaveUp_CalcListScrollPos(SelectIdx)
	if	SelectIdx <= 2 then
		return 0
	elseif SelectIdx == 3 then
		return 64
	elseif SelectIdx == 4 then
		return 128
	elseif SelectIdx == 5 then
		return 192
	elseif SelectIdx >= 6 then
		return 270
	end
end
--===============================================
-- sung giá tr¸ siêu giá tr¸ t£ng  -end
--===============================================

--===============================================
-- thång c¤p có häo l­ -begin
--===============================================

--**********************************
-- ð±i m¾i Data
--**********************************
function XinShouNew_LevelUp_OnShow(ShowTime)
	XinShouNew_LevelUp_UpdateButtonReq();
	XinShouNew_LevelUp_FlushWindow(ShowTime)		--??????????,???????,???????
end

--**********************************
-- thïnh c¥u ð±i m¾i BtntrÕng thái
--**********************************
function XinShouNew_LevelUp_UpdateButtonReq()
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateBtnState" ); 		-- ???
		Set_XSCRIPT_ScriptID( 892684 );						-- ????
		Set_XSCRIPT_ParamCount( 0 );						-- ????
	Send_XSCRIPT()

end

function XinShouNew_LevelUp_UpdateRedPoint(ShowTime)
	local nLevel = Player:GetData("LEVEL");--Player : GetLevel();
	local LevelNeed = 0;

	for i = 1,table.getn(g_XinShouNew_LevelUp_GetGiftLevel)  do
		if nLevel >= g_XinShouNew_LevelUp_GetGiftLevel[i] then
			LevelNeed = i
		end
	end

	local flagpage = {[1]=0,[2]=0}

	for i = 1, table.getn(g_XinShouNew_LevelUpBtnState) do
			if LevelNeed < i then
				break
			end
			if g_XinShouNew_LevelUpBtnState[i] ~= 1 then
				if g_XinShouNew_LevelUpPageState[i] == 1 then
					flagpage[1] = 1
				elseif g_XinShouNew_LevelUpPageState[i] == 2 then
					flagpage[2] = 1
				end
			end
	end

	if flagpage[1] == 1 then
		XinShouNew_LevelUp_Client_Button01tips:Show()
	else
		XinShouNew_LevelUp_Client_Button01tips:Hide()
	end
	if flagpage[2] == 1 then
		XinShouNew_LevelUp_Client_Button02tips:Show()
	else
		XinShouNew_LevelUp_Client_Button02tips:Hide()
	end
	--if flagpage[1] ~= 1 and flagpage[2] ~= 1 then
	--	XinShouNew_ShowButtonTips(7,0)
	--else
	--	XinShouNew_ShowButtonTips(7,1)
	--end
end
--**********************************
-- [Tân phøc sung sß¾ng nguy®t ·thång c¤p t£ng häo l­] näy sinh cái m¾i m£t biên
--**********************************
function XinShouNew_LevelUp_FlushWindow(ShowTime)

	--nªu là l¥n ð¥u tiên thuyên chuy¬n thØ hàm s¯, c¥n s¨ v§t ph¦m thß·ng cho thêm täi ðªn bi¬u hi®n m£t biên thßþng
	if g_XinShouNew_LevelUp_LoadFirstTime == 1 then
		for i = 1,  table.getn(g_XinShouNew_LevelUp_GiftsIcons) do
			for j = 1, table.getn(g_XinShouNew_LevelUp_GiftsIcons[i]) do
				local	GiftItemID	=	-1
				local	GiftItemNum	=	0
				if j > table.getn( g_XinShouNew_LevelUp_Gifts[i] ) then
					g_XinShouNew_LevelUp_GiftsIcons[i][j]:Hide();
				else
					GiftItemID	=	g_XinShouNew_LevelUp_Gifts[i][j].GiftItemID
					GiftItemNum	= 	g_XinShouNew_LevelUp_Gifts[i][j].num
					local theAction = DataPool:CreateActionItemForShow(GiftItemID, GiftItemNum)
					if theAction:GetID() ~= 0 then
						if g_XinShouNew_LevelUp_Gifts[i][j].new ~= nil and g_XinShouNew_LevelUp_Gifts[i][j].new == 1 then
							g_XinShouNew_LevelUp_GiftsIconsImages[i][j] : SetProperty("Image",g_XinShouNew_PrizeItemButtonIcon);
						end
						g_XinShouNew_LevelUp_GiftsIcons[i][j]:SetActionItem(theAction:GetID());
						g_XinShouNew_LevelUp_GiftsIcons[i][j]:Show();
					end
				end
			end
		end
		g_XinShouNew_LevelUp_LoadFirstTime = 0
	end

	local nLevel = Player:GetData("LEVEL")

	local LevelGrade = 1;

	for i = 1,table.getn(g_XinShouNew_LevelUp_GetGiftLevel)  do
		if nLevel < g_XinShouNew_LevelUp_GetGiftLevel[i] then
			LevelGrade = i
			break
		end
	end

	--thu hoÕch hoÕt ðµng kh·i chï th¶i gian
	local EndDate = DataPool:GetPlayerMission_DataRound(340)
	
	local deEndYear = math.floor(EndDate/1000000)
	local deEndMon = math.mod(math.floor(EndDate/10000),100)
	local deEndDay = math.mod(math.floor(EndDate/100),100)
	local deEndHour = math.mod(EndDate,100)
	

	

	--thiªt trí [Tân phøc sung sß¾ng nguy®t ·thång c¤p t£ng häo l­] m£t biên nêu lên ngæ
	if g_XinShouNew_LevelUp_PageIndex == 1 then
		XinShouNew_LevelUp_Info : SetText(ScriptGlobal_Format("#{XSJNH_180111_94}", deEndYear,deEndMon , deEndDay , deEndHour) );
	else
		XinShouNew_LevelUp_Info : SetText(ScriptGlobal_Format("#{XSJNH_180111_95}",deEndYear,deEndMon , deEndDay , deEndHour) );
	end
	--trß¾c thiªt trí t¤t cä có th¬ lînh ButtontrÕng thái Vi: "Ðã lînh"ho£c là"chßa lînh"
	for i = 1, LevelGrade - 1 do
		if DataPool:LuaFnGetMF(g_LevelUp[i]) == 1 then
			--thiªt trí cái nút hình änh Vi ðã lînh
			g_XinShouNew_LevelUp_GetGiftsButtonList[i] : SetProperty("DisabledImage","set:ServerNewUI2 image:ServerNewUI_LQ_Disable")
			g_XinShouNew_LevelUp_GetGiftsButtonList[i] : Disable()
		else
			g_XinShouNew_LevelUp_GetGiftsButtonList[i] : Enable()
		end
	end
	for i = LevelGrade, table.getn(g_XinShouNew_LevelUp_GetGiftsButtonList) do
			--thiªt trí chßa ðÕt thành Button
			g_XinShouNew_LevelUp_GetGiftsButtonList[i] : SetProperty("DisabledImage","set:ServerNewUI2 image:ServerNewUI_LQ_WDC")
			g_XinShouNew_LevelUp_GetGiftsButtonList[i] : Disable()
	end

	local		ShowIndexBegin = 0
	local 	ShowIndexEnd   = 0
	local   HideIndexBegin = 0
	local   HideIndexEnd   = 0
	if g_XinShouNew_LevelUp_PageIndex == 1 then
		ShowIndexBegin = 1
		ShowIndexEnd   = 8
		HideIndexBegin = 9
		HideIndexEnd   = 13
	else
		ShowIndexBegin = 9
		ShowIndexEnd   = 13
		HideIndexBegin = 1
		HideIndexEnd   = 8
	end

	--thiªt trí trß¾c m£t trang m£t [cái nút]cùng ð° tiêu Vi có th¬ th¤y ðßþc
	for i = ShowIndexBegin, ShowIndexEnd do
		for j = 1, table.getn(g_XinShouNew_LevelUp_Gifts[i]) do
			g_XinShouNew_LevelUp_GiftsIcons[i][j] : Show();
		end
	end
	for i = ShowIndexBegin, ShowIndexEnd do
		g_XinShouNew_LevelUp_GetGiftsButtonList[i] : Show();
		--g_XinShouNew_LevelUp_Frames[i] : SetProperty("AlwaysOnTop","True")
		g_XinShouNew_LevelUp_Frames[i] : Show()
	end

	--thiªt trí mµt khác trang m£t [cái nút]cùng ð° tiêu Vi không th¬ nh§n ra
	for i = HideIndexBegin, HideIndexEnd do
		for j = 1, table.getn(g_XinShouNew_LevelUp_GiftsIcons[i]) do
			g_XinShouNew_LevelUp_GiftsIcons[i][j] : Hide();
		end
	end
	for i = HideIndexBegin, HideIndexEnd do
		g_XinShouNew_LevelUp_GetGiftsButtonList[i] : Hide();
		--g_XinShouNew_LevelUp_Frames[i] : SetProperty("AlwaysOnTop","False")
		g_XinShouNew_LevelUp_Frames[i] : Hide()
	end

	--thiªt trí thêm vào c¥n che d¤u [cái nút]cùng ð° tiêu Vi không th¬ nh§n ra
	local kajiType = 0
	local extraHideIndexBegin = g_KajiTable_XSJNH[4][kajiType][1]
	local extraHideIndexEnd = g_KajiTable_XSJNH[4][kajiType][2]

	if  extraHideIndexBegin > 0 and extraHideIndexBegin <= extraHideIndexEnd then
		for i = extraHideIndexBegin, extraHideIndexEnd do
			for j = 1, table.getn(g_XinShouNew_LevelUp_GiftsIcons[i]) do
				g_XinShouNew_LevelUp_GiftsIcons[i][j] : Hide();
			end
			g_XinShouNew_LevelUp_GetGiftsButtonList[i] : Hide();
			g_XinShouNew_LevelUp_Frames[i] : Hide()
		end
	end

	-- ð±i m¾i ti¬u ði¬m ðö
	XinShouNew_LevelUp_UpdateRedPoint(ShowTime)

end
--********************************************************************
-- cái nút, hµ khách ðoan m£t biên"lînh thß·ng cho"cái nút ði¬m ðánh hß·ng Ñng sñ ki®n hàm s¯
--********************************************************************
function XinShouNew_LevelUp_Frame3_GetGift( nIndex )
	--hµ khách ðoan tiªn hành bß¾c ð¥u ki¬m tra ðo lß¶ng, ki¬m tra ðo lß¶ng thông qua t× phøc vø khí k¸ch bän g¯c ch¤p hành phát thß·ng ån kh¾p
	--1. Ki¬m tra ðo lß¶ng ngß¶i ch½i c¤p b§c hay không t¾i khä lînh thß·ng c¤p b§c
	local nLevel = Player : GetLevel()
	if nLevel < g_XinShouNew_LevelUp_GetGiftLevel[nIndex] then
		PushDebugMessage("#{SJSHL_140919_24}")					--????????????????????????
		return
	end
	--2. Ngß¶i ch½i hay không chßa lînh nên thß·ng cho
	if nIndex < 1 or nIndex > 13 then
		return
	end
	--3. Phán ðoán ngß¶i ch½i tay nãi v¸ trí s± hay không cûng ðü
--	local nBegin = -1;
	--for i = 1, table.getn( XinShouNew_LevelUpBtnState ) do
		--if ( XinShouNew_LevelUpBtnState[ i ] == 0 ) then
		--	nBegin = i
		--	break
		--end
	--end

	--4. Toàn bµ ki¬m tra ðo lß¶ng thông qua, thuyên chuy¬n phøc vø khí k¸ch bän g¯c lînh thß·ng ån kh¾p
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForLevelUp" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 892684 );				-- ????
		Set_XSCRIPT_Parameter( 0, tonumber( nIndex ) );		-- ???
		Set_XSCRIPT_ParamCount( 1 );				-- ????
	Send_XSCRIPT()

end
--**********************************
-- cái nút [m¾i ra ð¶i] ði¬m ðánh sñ ki®n
--**********************************
function XinShouNew_LevelUp_Click_Button1()
	g_XinShouNew_LevelUp_PageIndex  = 1
	XinShouNew_LevelUp_Client_Button01:Disable();
	XinShouNew_LevelUp_Client_Button02:Enable();
	XinShouNew_LevelUp_FlushWindow(1);
end

--**********************************
-- cái nút [trß¶ng kiªm giang h°] ði¬m ðánh sñ ki®n
--**********************************
function XinShouNew_LevelUp_Click_Button2()
	g_XinShouNew_LevelUp_PageIndex  = 2
	XinShouNew_LevelUp_Client_Button02:Disable();
	XinShouNew_LevelUp_Client_Button01:Enable();
	XinShouNew_LevelUp_FlushWindow(1);
end

--===============================================
-- thång c¤p có häo l­  -end
--===============================================
--===============================================
-- 2023 Tân thång c¤p có häo l­ -begin
--===============================================

--**********************************
-- ð±i m¾i Data
--**********************************
function XinShouNew_LevelUp2_OnShow(ShowTime)
	--XinShouNew_LevelUp2_UpdateButtonReq();
	XinShouNew_LevelUp2_FlushWindow(ShowTime)		--??????????,???????,???????
end

--**********************************
-- thïnh c¥u ð±i m¾i BtntrÕng thái
--**********************************
function XinShouNew_LevelUp2_UpdateButtonReq()
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateBtnState_2023" ); 		-- ???
		Set_XSCRIPT_ScriptID( 998412 );						-- ????
		Set_XSCRIPT_ParamCount( 0 );						-- ????
	Send_XSCRIPT()

end

--**********************************
-- [Tân phøc sung sß¾ng nguy®t ·thång c¤p t£ng häo l­] näy sinh cái m¾i m£t biên
--**********************************
function XinShouNew_LevelUp2_FlushWindow(ShowTime)
		

	--nªu là l¥n ð¥u tiên thuyên chuy¬n thØ hàm s¯, c¥n s¨ v§t ph¦m thß·ng cho thêm täi ðªn bi¬u hi®n m£t biên thßþng
	if g_XinShouNew_LevelUp_LoadFirstTime_2023 == 1 then
			
		
		g_XinShouNew_LevelUp_List_2023:Clear()	
		
		for levelidx = 1,  g_XinShouNew_LevelUp_TotalEnum_2023 do

			local singleGift = g_XinShouNew_LevelUp_Gifts_2023[levelidx]
			if singleGift == nil then
			   break
			end
			
			local bar = g_XinShouNew_LevelUp_List_2023:AddChild("XinShouNew_LevelUp2_Frame3_Bk")
			if not bar then
			   
			end

			g_XinShouNew_LevelUp_List_Item_2023[levelidx] = bar	
			
			local normalBK = 0
			local consume1BK = 0
			local consume2BK = 0
			
			g_XinShouNew_LevelUp_List_Item_2023[levelidx]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk1_Button1"):SetEvent("Clicked", string.format("XinShouNew_LevelUp2_Frame3_GetGift1(%d)", levelidx))
			g_XinShouNew_LevelUp_List_Item_2023[levelidx]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2_Button1"):SetEvent("Clicked", string.format("XinShouNew_LevelUp2_Frame3_GetGift2(%d)", levelidx))  
			g_XinShouNew_LevelUp_List_Item_2023[levelidx]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk3_Button1"):SetEvent("Clicked", string.format("XinShouNew_LevelUp2_Frame3_GetGift3(%d)", levelidx))  

			
			local singleNormal = singleGift.Normal
			if singleNormal ~= nil then
				bar:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk1"):Show()
				bar:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk_Text"):SetText(g_XinShouNew_LevelUp_ListItemText_2023[levelidx])
				normalBK = 1
				for j = 1, 3 do
					---local j = 1
					local	giftItemID	=	-1
					local	giftItemNum	=	0		
					if singleNormal[j] ~= nil then									
						giftItemID	=	singleNormal[j].GiftItemID
						giftItemNum	= 	singleNormal[j].num
						local theAction = DataPool:CreateBindActionItemForShow(giftItemID, giftItemNum)
						if theAction:GetID() ~= 0 then
							bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2023.Normal[j]):SetActionItem(theAction:GetID());
							bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2023.Normal[j]):Show();
							if singleNormal[j].new ~= nil and singleNormal[j].new == 1 then
								bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIconsImages_2023.Normal[j]) : SetProperty("Image", g_XinShouNew_PrizeItemButtonIcon);
							else
								bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIconsImages_2023.Normal[j]) : Hide()
							end
						end					
					else
						bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2023.Normal[j]):Hide()  
						bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIconsImages_2023.Normal[j]):Hide()
					end
				end
			else
				bar:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk1"):Hide()
				normalBK = 0
			end
							
			local singleConsume1 = singleGift.Consume1
			if singleConsume1 ~= nil then
				bar:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2"):Show()
				local bk2Text = ScriptGlobal_Format("#{XSJNH_230209_13}",g_XinShouNew_LevelUp_GetGiftLevel_2023[levelidx].consume1)
				---bar:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2_Text1"):SetText(bk2Text)
				consume1BK = 1
				for j = 1, 2 do
					if singleConsume1[j] ~= nil then		
						giftItemID	=	singleConsume1[j].GiftItemID
						giftItemNum	= 	singleConsume1[j].num
						local theAction = DataPool:CreateBindActionItemForShow(giftItemID, giftItemNum)
						if theAction:GetID() ~= 0 then
							bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2023.Consume1[j]):SetActionItem(theAction:GetID());
							bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2023.Consume1[j]):Show();
							if singleConsume1[j].new ~= nil and singleConsume1[j].new == 1 then
								bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIconsImages_2023.Consume1[j]) : SetProperty("Image", g_XinShouNew_PrizeItemButtonIcon);
							else
								bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIconsImages_2023.Consume1[j]) : Hide()
							end
						end					
					else
						bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2023.Consume1[j]):Hide()  
						bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIconsImages_2023.Consume1[j]):Hide()  
					end	
				end
			else
				bar:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2"):Hide()
				consume1BK = 0				
			end
			
			local singleConsume2 = singleGift.Consume2
			if singleConsume2 ~= nil then
				bar:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2"):Show()
				local bk3Text = ScriptGlobal_Format("#{XSJNH_230209_13}",g_XinShouNew_LevelUp_GetGiftLevel_2023[levelidx].consume2)
				---bar:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk3_Text1"):SetText(bk3Text)
				consume2BK = 1
				for j = 1, 2 do
					if singleConsume2[j] ~= nil then		
						giftItemID	=	singleConsume2[j].GiftItemID
						giftItemNum	= 	singleConsume2[j].num
						local theAction = DataPool:CreateBindActionItemForShow(giftItemID, giftItemNum)
						if theAction:GetID() ~= 0 then
							bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2023.Consume2[j]):SetActionItem(theAction:GetID());
							bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2023.Consume2[j]):Show();
							if singleConsume2[j].new ~= nil and singleConsume2[j].new == 1 then
								bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIconsImages_2023.Consume2[j]) : SetProperty("Image", g_XinShouNew_PrizeItemButtonIcon);
							else
								bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIconsImages_2023.Consume2[j]) : Hide()
							end
						end					
					else
						bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIcons_2023.Consume2[j]):Hide()  
						bar:GetSubItem(g_XinShouNew_LevelUp_GiftsIconsImages_2023.Consume2[j]):Hide()  
					end	
				end
			else
				bar:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk3"):Hide()
				consume2BK = 0				
			end			
			
		end
		
		g_XinShouNew_LevelUp_LoadFirstTime_2023 = 0
	end

	local nLevel = Player:GetData("LEVEL"); --Player : GetLevel();

	local levelGrade = 1;

	for i = 1,table.getn(g_XinShouNew_LevelUp_GetGiftLevel_2023)  do
		if nLevel < g_XinShouNew_LevelUp_GetGiftLevel_2023[i].level then
			levelGrade = i
			break
		end
	end
	
	--PushDebugMessage("levelGrade = "..levelGrade.."  nLevel = "..nLevel)

	--thu hoÕch hoÕt ðµng kh·i chï th¶i gian
	local EndDate = DataPool:GetPlayerMission_DataRound(340)


	
	local deEndYear = math.floor(EndDate/1000000)
	local deEndMon = math.mod(math.floor(EndDate/10000),100)
	local deEndDay = math.mod(math.floor(EndDate/100),100)
	local deEndHour = math.mod(EndDate,100)
	--trß¾c thiªt trí t¤t cä có th¬ lînh ButtontrÕng thái Vi: "Ðã lînh"ho£c là"chßa lînh"
	for i = 1, levelGrade - 1 do

		if DataPool:LuaFnGetMF(g_MF_LevelUpBtnState1_2023[i]) == 1 then
			--thiªt trí cái nút hình änh Vi ðã lînh
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk1_Button1") : SetProperty("DisabledImage","set:XSYNew2023 image:YLQ")
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk1_Button1") : Disable()
		else
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk1_Button1") : Enable()
		end
		
		if DataPool:LuaFnGetMF(g_MF_LevelUpBtnState2_2023[i]) == 1 then
			--thiªt trí cái nút hình änh Vi ðã lînh
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2_Button1") : SetProperty("DisabledImage","set:XSYNew2023 image:YLQ")
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2_Button1") : Disable()
		else
			 g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2_Button1") : Enable()
		end
		
		if DataPool:LuaFnGetMF(g_MF_LevelUpBtnState3_2023[i]) == 1 then
			--thiªt trí cái nút hình änh Vi ðã lînh
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk3_Button1") : SetProperty("DisabledImage","set:XSYNew2023 image:YLQ")
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk3_Button1") : Disable()
		else
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk3_Button1") : Enable()
		end
		
	end

	for i = 1, levelGrade - 1 do
		if DataPool:LuaFnGetMF(571)  == 0 then
			--chßa ðÕt thành
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2_Button1") : SetProperty("DisabledImage","set:Spring24 image:NotReach")
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2_Button1") : Disable()
		else
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2_Button1") : Enable()
		end
		
		if DataPool:LuaFnGetMF(574)  == 0 then
			--chßa ðÕt thành
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk3_Button1") : SetProperty("DisabledImage","set:Spring24 image:NotReach")
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk3_Button1") : Disable()
		else
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk3_Button1") : Enable()
		end
	end
	
	for i = 1, levelGrade - 1 do
		if DataPool:LuaFnGetMF(g_MF_LevelUpBtnState2_2023[i]) == 1 then
			--chßa ðÕt thành
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2_Button1") : SetProperty("DisabledImage","set:XSYNew2023 image:YLQ")
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk2_Button1") : Disable()
		end
		
		if DataPool:LuaFnGetMF(g_MF_LevelUpBtnState3_2023[i]) == 1 then
			--chßa ðÕt thành
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk3_Button1") : SetProperty("DisabledImage","set:XSYNew2023 image:YLQ")
			g_XinShouNew_LevelUp_List_Item_2023[i]:GetSubItem("XinShouNew_LevelUp2_Frame3_Bk3_Button1") : Disable()
		end
	end


	--thiªt trí thêm vào c¥n che d¤u [cái nút]cùng ð° tiêu Vi không th¬ nh§n ra
	local kajiType = 0
	local extraHideIndexBegin = g_KajiTable_XSJNH[4][kajiType][1]
	local extraHideIndexEnd = g_KajiTable_XSJNH[4][kajiType][2]
	local nSpecKaJi89 = Player : GetData("SPECKAJI89") 
	if nSpecKaJi89 == 1 or nSpecKaJi89 == 2 then
		extraHideIndexBegin = 12
		extraHideIndexEnd = 13
	end
	if  extraHideIndexBegin > 0 and extraHideIndexBegin <= extraHideIndexEnd then
		for i = extraHideIndexBegin, extraHideIndexEnd do
	--		g_XinShouNew_LevelUp_List_Item_2023[i] : Hide()
		end
	end

end
--********************************************************************
-- cái nút, hµ khách ðoan m£t biên"lînh thß·ng cho"cái nút ði¬m ðánh hß·ng Ñng sñ ki®n hàm s¯
--********************************************************************
function XinShouNew_LevelUp2_Frame3_GetGift1( nIndex )
	
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForLevelUp_common" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 998412 );				-- ????
		Set_XSCRIPT_Parameter( 0, tonumber( nIndex ) );		-- ???
		Set_XSCRIPT_ParamCount( 1 );				-- ????
	Send_XSCRIPT()

end

function XinShouNew_LevelUp2_Frame3_GetGift2( nIndex )
	
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForLevelUp_ljxf1" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 998412 );				-- ????
		Set_XSCRIPT_Parameter( 0, tonumber( nIndex ) );		-- ???
		Set_XSCRIPT_ParamCount( 1 );				-- ????
	Send_XSCRIPT()

end

function XinShouNew_LevelUp2_Frame3_GetGift3( nIndex )
	
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForLevelUp_ljxf2" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 998412 );				-- ????
		Set_XSCRIPT_Parameter( 0, tonumber( nIndex ) );		-- ???
		Set_XSCRIPT_ParamCount( 1 );				-- ????
	Send_XSCRIPT()

end

--===============================================
-- thång c¤p có häo l­  -end
--===============================================

--===============================================
-- anh hùng Bách Bäo Nang -begin
--===============================================

function XinShouNew_BaiBao_OnShow( ShowTime )					-- ??????????,??????????????
	XinShouNew_BaiBao_FlushWindow(ShowTime)						
end

--**********************************
-- thïnh c¥u ð±i m¾i BtntrÕng thái
--**********************************
function XinShouNew_BaiBao_UpdateButtonReq() 
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateInfo" ); 				-- ???
		Set_XSCRIPT_ScriptID( 892685 );						-- ????
		Set_XSCRIPT_ParamCount( 0 );						-- ????
	Send_XSCRIPT()

end

--function XinShouNew_BaiBao_UpdateRedPoint( ShowTime )
--
--	local redshow = 0
--	for i = 1,table.getn(g_XinShouNew_BaiBaoBtnState)  do
--		if g_XinShouNew_BaiBaoBtnState[i] == 0 then
--			redshow = 1
--			break
--		end
--	end
--	if redshow == 1 then   
--		XinShouNew_ShowButtonTips(8,1)
--	else
--		XinShouNew_ShowButtonTips(8,0)
--	end  
--end

--**********************************
-- ð±i m¾i BtntrÕng thái
--**********************************
function XinShouNew_BaiBao_FlushWindow( ShowTime )  
 if g_XinShouNew_BaiBao_LoadFirstTime == 1 then 
  	--s¨ v§t ph¦m thß·ng cho thêm täi ðªn trang m£t bi¬u hi®n
  	for i = 1,  table.getn(g_XinShouNew_BaiBao_GiftsIcons) do
  		for j = 1, table.getn(g_XinShouNew_BaiBao_GiftsIcons[i]) do
  			local	GiftItemID	=	-1
  			local	GiftItemNum	=	0
  			if j > table.getn( g_XinShouNew_BaiBao_Gifts[i] ) then
  				g_XinShouNew_BaiBao_GiftsIcons[i][j]:Hide(); 
  			else
  				GiftItemID	=	g_XinShouNew_BaiBao_Gifts[i][j].GiftItemID
  				GiftItemNum	= 	g_XinShouNew_BaiBao_Gifts[i][j].num
  				local theAction = DataPool:CreateActionItemForShow(GiftItemID, GiftItemNum)
  				if theAction:GetID() ~= 0 then
  					--if g_XinShouNew_BaiBao_Gifts[i][j].new ~= nil and g_XinShouNew_BaiBao_Gifts[i][j].new == 1 then
  					--	g_XinShouNew_BaiBao_GiftsIconImages[i][j] : SetProperty("Image",g_XinShouNew_PrizeItemButtonIcon);
  					--end
  					g_XinShouNew_BaiBao_GiftsIcons[i][j]:SetActionItem(theAction:GetID());
  					g_XinShouNew_BaiBao_GiftsIcons[i][j]:Show(); 
  				end
  			end
  		end
  	end
  	--thiªt trí lînh cái nút t¤t cä ð«u Vi không th¬ dùng
  	for i = 1, 6 do
  		g_XinShouNew_BaiBao_GetGiftsButtonList[i] : Disable()
  		g_XinShouNew_BaiBao_GetGiftsButtonList[i] : SetProperty("DisabledImage","set:ServerNewUI4 image:XinShouYueUI_GM_Normal") 
  	end
  	g_XinShouNew_BaiBao_LoadFirstTime = 0
  	
  	--XinShouNew_ShowButtonTips(8,0)
 end

---thiªt trí m£t biên thßþng bi¬u hi®n hoÕt ðµng kh·i chï th¶i gian
  
  --thu hoÕch hoÕt ðµng kh·i chï th¶i gian   
	local EndDate = DataPool:GetPlayerMission_DataRound(340)
	local deEndYear = math.floor(EndDate/1000000)
	local deEndMon = math.mod(math.floor(EndDate/10000),100)
	local deEndDay = math.mod(math.floor(EndDate/100),100)
	local deEndHour = math.mod(EndDate,100)
	--thiªt trí thông cáo
 	local InfoText = ScriptGlobal_Format("#{XSJNH_180111_138}",deEndYear,deEndMon,deEndDay,deEndHour)	
	XinShouNew_BaiBao_Info:SetText( InfoText )
	--thông qua c¤p b§c  thiªt trí ði«u ki®n  
	local nLevel = Player:GetData("LEVEL")
	local LevelGrade = 0;
	for i = 1,table.getn(g_XinShouNew_BaiBao_GetGiftsCondition)  do
		if nLevel < g_XinShouNew_BaiBao_GetGiftsCondition[i].Level then
			g_XinShouNew_BaiBao_NotifyTipsControlList[i].LevelText:SetText( ScriptGlobal_Format("#{XSJNH_180111_139}", g_XinShouNew_BaiBao_GetGiftsCondition[i].Level ))
			g_XinShouNew_BaiBao_NotifyTipsControlList[i].YBText:SetText(ScriptGlobal_Format("#{XSJNH_180111_140}", g_XinShouNew_BaiBao_GetGiftsCondition[i].Cost , g_XinShouNew_BaiBao_GetGiftsCondition[i].PriCost  ) )
			if i <= table.getn(g_XinShouNew_BaiBao_GetGiftsButtonList) then	--???
				g_XinShouNew_BaiBao_GetGiftsButtonList[i] : Disable()
				g_XinShouNew_BaiBao_GetGiftsButtonList[i] : SetProperty("DisabledImage","set:ServerNewUI2 image:ServerNewUI_LQ_WDC") 
    	  g_XinShouNew_BaiBao_GetGiftsButtonList[i] : SetToolTip(ScriptGlobal_Format("#{XSJNH_180111_143}", g_XinShouNew_BaiBao_GetGiftsCondition[i].Level ))	
			end
		else
			g_XinShouNew_BaiBao_NotifyTipsControlList[i].LevelText:SetText( ScriptGlobal_Format("#{XSJNH_180111_141}", g_XinShouNew_BaiBao_GetGiftsCondition[i].Level ))
			g_XinShouNew_BaiBao_NotifyTipsControlList[i].YBText:SetText(ScriptGlobal_Format("#{XSJNH_180111_142}", g_XinShouNew_BaiBao_GetGiftsCondition[i].Cost , g_XinShouNew_BaiBao_GetGiftsCondition[i].PriCost  ) )
			if i <= table.getn(g_XinShouNew_BaiBao_GetGiftsButtonList) and  DataPool:LuaFnGetMF(g_BaiBaoBtnState[i]) == 0 then		--????
				g_XinShouNew_BaiBao_GetGiftsButtonList[i] : SetProperty("DisabledImage","set:ServerNewUI4 image:XinShouYueUI_GM_Normal") 
    		g_XinShouNew_BaiBao_GetGiftsButtonList[i] : Enable()  
    		g_XinShouNew_BaiBao_GetGiftsButtonList[i] : SetToolTip(ScriptGlobal_Format("#{XSJNH_180111_144}", g_XinShouNew_BaiBao_GetGiftsCondition[i].Cost ))		 
			end
			if i <= table.getn(g_XinShouNew_BaiBao_GetGiftsButtonList) and  DataPool:LuaFnGetMF(g_BaiBaoBtnState[i]) == 1 then		--???
				g_XinShouNew_BaiBao_GetGiftsButtonList[i] : SetProperty("DisabledImage","set:ServerNewUI4 image:XinShouYueUI_GM_Disable")  	 
    	  g_XinShouNew_BaiBao_GetGiftsButtonList[i] : SetToolTip("#{XSJNH_180111_145}")		
    		g_XinShouNew_BaiBao_GetGiftsButtonList[i] : Disable()
			end
		end
	end
	local kajiType = 0
	local maxShowIndex = g_KajiTable_XSJNH[5][kajiType]
	for i=1,table.getn(g_XinShouNew_BaiBao_Bk) do
		if i <= maxShowIndex then
			g_XinShouNew_BaiBao_Bk[i]:Show()
		else
			g_XinShouNew_BaiBao_Bk[i]:Hide()
		end
	end
	
--trß¾c thiªt trí t¤t cä ButtontrÕng thái Vi: "Ðã mua"ho£c là"mua""
   -- for i = 1, table.getn(g_XinShouNew_BaiBao_GetGiftsButtonList) do  
   -- 	if g_XinShouNew_BaiBaoBtnState[i] == 0 then		--trÕng thái Vi [mua]    
	 --		  g_XinShouNew_BaiBao_GetGiftsButtonList[i] : SetProperty("DisabledImage","set:ServerNewUI4 image:XinShouYueUI_GM_Normal") 
   -- 		g_XinShouNew_BaiBao_GetGiftsButtonList[i] : Enable()  
   -- 	elseif g_XinShouNew_BaiBaoBtnState[i] == 1 then	--trÕng thái Vi [ðã mua]    
   -- 	  g_XinShouNew_BaiBao_GetGiftsButtonList[i] : SetProperty("DisabledImage","set:ServerNewUI4 image:XinShouYueUI_GM_Disable") 
   -- 	  g_XinShouNew_BaiBao_GetGiftsButtonList[i] : SetToolTip("#{XSJNH_180111_159}")		
   -- 		g_XinShouNew_BaiBao_GetGiftsButtonList[i] : Disable()
   -- 	end
   -- end
      
  -- ð±i m¾i ti¬u ði¬m ðö
  --XinShouNew_BaiBao_UpdateRedPoint(ShowTime)
end

--********************************************************************
-- cái nút, hµ khách ðoan m£t biên"lînh thß·ng cho"cái nút ði¬m ðánh hß·ng Ñng sñ ki®n hàm s¯
--********************************************************************
function XinShouNew_BaiBao_Frame3_GetGift( nIndex )
	
	--hµ khách ðoan tiªn hành bß¾c ð¥u ki¬m tra ðo lß¶ng, ki¬m tra ðo lß¶ng thông qua t× phøc vø khí k¸ch bän g¯c ch¤p hành phát thß·ng ån kh¾p
	--1. Ki¬m tra ðo lß¶ng ngß¶i ch½i c¤p b§c hay không t¾i khä lînh thß·ng c¤p b§c
	local nLevel = Player : GetLevel()
	if nLevel < g_XinShouNew_BaiBao_GetGiftsCondition[nIndex].Level then
		PushDebugMessage("#{SJSHL_140919_24}")					--????????????????????????
		return
	end
	--2. Ngß¶i ch½i hay không chßa lînh nên thß·ng cho
	if nIndex < 1 or nIndex > 6 then
		return
	elseif DataPool:LuaFnGetMF(g_BaiBaoBtnState[nIndex]) == 1 then					--???"Chßa th¡p sáng"??,????MF????????????
		PushDebugMessage("#{SJSHL_140919_25}")					--???,?????????,??????
		return
	end
	--3. Phán ðoán ngß¶i ch½i tay nãi v¸ trí s± hay không cûng ðü
--	local nBegin = -1;
	--for i = 1, table.getn( XinShouNew_LevelUpBtnState ) do
		--if ( XinShouNew_LevelUpBtnState[ i ] == 0 ) then
		--	nBegin = i
		--	break
		--end
	--end
	
	--4. Toàn bµ ki¬m tra ðo lß¶ng thông qua, thuyên chuy¬n phøc vø khí k¸ch bän g¯c lînh thß·ng ån kh¾p
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForHeroBag" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 892685 );				-- ????
		Set_XSCRIPT_Parameter( 0, tonumber( nIndex ) );		-- ???
		Set_XSCRIPT_ParamCount( 1 );				-- ????
	Send_XSCRIPT() 
end

--anh hùng Bách Bäo Nang end

--===============================================
-- anh hùng Bách Bäo Nang  -end
--===============================================


--===============================================
-- giang h° may m¡n tinh -begin
--===============================================

--giang h° may m¡n tinh begin
function XinShouNew_LuckyDraw_Show( ShowTime )
	XinShouNew_LuckyDraw_UpdateInfo();
 	XinShouNew_LuckyDraw_FlushWindow(ShowTime);
end
--**********************************
-- thïnh c¥u ð±i m¾i BtntrÕng thái
--**********************************
function XinShouNew_LuckyDraw_UpdateInfo() 
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateLuckyInfo" ); 				-- ???
		Set_XSCRIPT_ScriptID( 892686 );						-- ????
		Set_XSCRIPT_ParamCount( 0 );						-- ????
	Send_XSCRIPT() 
end

--function XinShouNew_LuckyDraw_UpdateRedPoint(ShowTime)
--	if g_LuckyDrawCount < g_LuckyDrawTotalCount and  g_LuckyDrawCount >= 0 and g_LuckyDrawRemainTime == 0 then   
--		XinShouNew_ShowButtonTips(9,1)
--	else
--		XinShouNew_ShowButtonTips(9,0)
--	end  
--end

function XinShouNew_LuckyDraw_FlushWindow( ShowTime ) 
		
	if g_XinShouNew_LuckyDraw_LoadFirstTime == 1 then
	  --s¨ v§t ph¦m thß·ng cho thêm täi ðªn trang m£t bi¬u hi®n
	local kajiType =0
	local tableXinShouNew_LuckyDraw_Gifts = g_KajiTable_XSJNH[6][kajiType]  
	
  	for i = 1,  table.getn(g_XinShouNew_LuckyDraw_GiftsIcons) do
  		for j = 1, table.getn(g_XinShouNew_LuckyDraw_GiftsIcons[i]) do
  			local	GiftItemID	=	-1
  			local	GiftItemNum	=	0
  			if j > table.getn( tableXinShouNew_LuckyDraw_Gifts[i] ) then
  				g_XinShouNew_LuckyDraw_GiftsIcons[i][j]:Hide();
  			else
  				GiftItemID	=	tableXinShouNew_LuckyDraw_Gifts[i][j].GiftItemID
  				GiftItemNum	= 	tableXinShouNew_LuckyDraw_Gifts[i][j].num
  				local theAction = DataPool:CreateActionItemForShow(GiftItemID, GiftItemNum)
  				if theAction:GetID() ~= 0 then
  					--if g_XinShouNew_BaiBao_Gifts[i][j].new ~= nil and g_XinShouNew_BaiBao_Gifts[i][j].new == 1 then
  					--	g_XinShouNew_BaiBao_GiftsIconImages[i][j] : SetProperty("Image",g_XinShouNew_PrizeItemButtonIcon);
  					--end
  					g_XinShouNew_LuckyDraw_GiftsIcons[i][j]:SetActionItem(theAction:GetID());
  					g_XinShouNew_LuckyDraw_GiftsIcons[i][j]:Show();
  				end
  			end
  		end
  	end 
  	g_XinShouNew_LuckyDraw_LoadFirstTime = 0
  end
  
  
	--giang h° may m¡n tinh th¶i gian  
	local eEndTime = DataPool:GetPlayerMission_DataRound(340)
	local deEndYear = math.floor(eEndTime/1000000)
	local deEndMon = math.mod(math.floor(eEndTime/10000),100)
	local deEndDay = math.mod(math.floor(eEndTime/100),100)
	local deEndHour = math.mod(eEndTime,100)

	
  --thiªt trí thông cáo
	local dexpText = ScriptGlobal_Format("#{XSJNH_180111_154}", deEndYear,deEndMon,deEndDay,deEndHour)  
	XinShouNew_LuckStar_Info:SetText(dexpText) 
	
	--thiªt trí th¶i gian kh±ng ki®n  
	XinShouNew_LuckStar_Time_Watch:SetProperty("Timer",tostring(g_LuckyDrawRemainTime) ); 
	XinShouNew_LuckStar_Time_Watch:Show();
	--thiªt trí s¯ l¥n vån tñ
	XinShouNew_LuckStar_Numbertext:SetText( ScriptGlobal_Format("#{XSJNH_180111_158}", g_LuckyDrawCount) )
	
	--phán ðoán hay không là tr×u thß·ng lúc sau  nªu là  t¡c truy«n phát tin ð£c hi®u
	if g_LuckyDrawIndex > 0 and g_LuckyDrawIndex <= table.getn(g_XinShouNew_LuckyDraw_GiftLightImage) then
		SetTimer("XinShouNew","XinShouNew_LuckyDraw_Tick()", g_XinShouNew_LuckyDraw_TimerLength )
		g_XinShouNew_LuckyDraw_GiftLightImage[g_LuckyDrawIndex]:PlayWarning( 1 )
	end
	-- khác nhau ðích tình hu¯ng  bi¬u hi®n khác nhau th§t th¶i trß¾c tñ ði¬n
	--th§t th¶i trß¾c không kªt thúc khi  bi¬u hi®n th§t th¶i trß¾c
	if g_LuckyDrawRemainTime > 0 then
		XinShouNew_LuckStar_Time:SetText( "#{XSJNH_180111_155}" )   --#G??????????
	end 
	--th§t th¶i trß¾c kªt thúc  
	if g_LuckyDrawRemainTime == 0 then
		XinShouNew_LuckStar_Time:SetText( "#{XSJNH_180111_156}" )   --??????????00?00?00
	end
	
	if g_LuckyDrawCount >= g_LuckyDrawTotalCount then
		XinShouNew_LuckStar_Time:SetText( "#{XSJNH_180111_157}" )   --???????????????????//??
	end 
	
	
	XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("DisabledImage","set:ServerNewUI4 image:XinShouYueUI_CJ_Disable")  
	XinShouNew_LuckStar_Frame3_Bk1_Button1 : Disable();
	
	-- nªu có còn th×a s¯ l¥n  th§t th¶i trß¾c kªt thúc  t¡c Button có sÇn
	if g_LuckyDrawCount < g_LuckyDrawTotalCount and  g_LuckyDrawCount >= 0 and g_LuckyDrawRemainTime == 0 then   
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("NormalImage","set:XSHLY03 image:XSHLY_CJ_Normal")
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("PushedImage","set:XSHLY03 image:XSHLY_CJ_Pushed")   
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("HoverImage","set:XSHLY03 image:XSHLY_CJ_Hover")        
		  XinShouNew_LuckStar_Frame3_Bk1_Button1 : Enable(); 
		  XinShouNew_LuckStar_Frame3_Bk1_Button1 : PlayWarning( 0 )
  		XinShouNew_LuckStar_Frame3_Bk1_Button1 : PlayWarning( 1 )
	end  
	
	-- nªu có còn th×a s¯ l¥n  th§t th¶i trß¾c chßa kªt thúc  t¡c Button Disable tång thêm tips
	if g_LuckyDrawCount < g_LuckyDrawTotalCount and  g_LuckyDrawCount >= 0 and g_LuckyDrawRemainTime > 0 then  
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("NormalImage","set:XSHLY03 image:XSHLY_CJ_Disabled")
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("PushedImage","set:XSHLY03 image:XSHLY_CJ_Disabled")   
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("HoverImage","set:XSHLY03 image:XSHLY_CJ_Disabled")  
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : Enable(); 
		  XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetToolTip("#{XSJNH_180111_159}")	
		  XinShouNew_LuckStar_Frame3_Bk1_Button1 : PlayWarning( 0 )	
	end  
	
	-- nªu tr×u thß·ng s¯ l¥n dùng hoàn  tång thêm dùng hoàn tips
	if g_LuckyDrawCount >= g_LuckyDrawTotalCount then   
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("NormalImage","set:XSHLY03 image:XSHLY_CJ_Disabled")
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("PushedImage","set:XSHLY03 image:XSHLY_CJ_Disabled")   
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("HoverImage","set:XSHLY03 image:XSHLY_CJ_Disabled")  
		  XinShouNew_LuckStar_Frame3_Bk1_Button1 : Enable();
		  XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetToolTip("#{XSJNH_180111_160}")	
		  XinShouNew_LuckStar_Frame3_Bk1_Button1 : PlayWarning( 0 )	
	end  	
		
	-- ð±i m¾i ti¬u ði¬m ðö
	--XinShouNew_LuckyDraw_UpdateRedPoint(ShowTime)
end

function XinShouNew_LuckyDraw_Frame3_GetGift( )
	--hµ khách ðoan tiªn hành bß¾c ð¥u ki¬m tra ðo lß¶ng, ki¬m tra ðo lß¶ng thông qua t× phøc vø khí k¸ch bän g¯c ch¤p hành phát thß·ng ån kh¾p
	--1. Ki¬m tra ðo lß¶ng ngß¶i ch½i c¤p b§c hay không t¾i khä lînh thß·ng c¤p b§c  
	
	--2. Ngß¶i ch½i hay không chßa lînh nên thß·ng cho
	if g_LuckyDrawCount >= g_LuckyDrawTotalCount and  g_LuckyDrawCount < 0 then
		PushDebugMessage("#{XSHLY_150522_32}")					--???,?????????,??????
		return 
	end
	--3. Phán ðoán ngß¶i ch½i tay nãi v¸ trí s± hay không cûng ðü
--	local nBegin = -1;
	--for i = 1, table.getn( XinShouNew_LevelUpBtnState ) do
		--if ( XinShouNew_LevelUpBtnState[ i ] == 0 ) then
		--	nBegin = i
		--	break
		--end
	--end 
	--4. Toàn bµ ki¬m tra ðo lß¶ng thông qua, thuyên chuy¬n phøc vø khí k¸ch bän g¯c lînh thß·ng ån kh¾p
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForLuckyDraw" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 892686 );				-- ???? 
		Set_XSCRIPT_ParamCount( 0 );				-- ????
	Send_XSCRIPT()
end
-- 5 giây ð£c hi®u
function XinShouNew_LuckyDraw_Tick()
	if g_XinShouNew_LuckyDraw_GiftLightImage[g_LuckyDrawIndex] ~= nil then
		g_XinShouNew_LuckyDraw_GiftLightImage[g_LuckyDrawIndex]:PlayWarning( 0 )
	end
	KillTimer("XinShouNew_LuckyDraw_Tick()")
	g_LuckyDrawIndex = 0
end

-- ðã ðªn gi¶ ðÕt
function XinShouNew_LuckStar_TimeReach()
	--XinShouNew_LuckStar_Time_Watch:SetProperty("Timer","0") 
	XinShouNew_LuckStar_Time:SetText( "#{XSJNH_180111_156}" )   --??????????00?00?00
	-- nªu có còn th×a s¯ l¥n  th§t th¶i trß¾c kªt thúc  t¡c Button có sÇn
	if g_LuckyDrawCount < g_LuckyDrawTotalCount and  g_LuckyDrawCount >= 0  then   
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("NormalImage","set:XSHLY03 image:XSHLY_CJ_Normal")
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("PushedImage","set:XSHLY03 image:XSHLY_CJ_Pushed")   
			XinShouNew_LuckStar_Frame3_Bk1_Button1 : SetProperty("HoverImage","set:XSHLY03 image:XSHLY_CJ_Hover")        
		  XinShouNew_LuckStar_Frame3_Bk1_Button1 : Enable(); 
	end  
	XinShouNew_LuckStar_Frame3_Bk1_Button1:PlayWarning( 0 )
  XinShouNew_LuckStar_Frame3_Bk1_Button1:PlayWarning( 1 )
	--this:Hide()
end
--giang h° may m¡n tinh end

--===============================================
-- giang h° may m¡n tinh  -end
--===============================================

--===============================================
-- xã giao ngß¶i phóng khoáng lÕc quan h¯i -begin
--===============================================



--===============================================
-- xã giao ngß¶i phóng khoáng lÕc quan h¯i  -end
--===============================================


--===============================================
-- Thiên Long hào hi®p lµ -begin
--===============================================

--ði¬m ðánh cái nút hào hi®p lµ phân trang, hß¾ng phøc vø khí thïnh c¥u Tá Khai
function  XinShouNew_Heroes_Road_Ask()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("AskHeroesRoadInfo");
		Set_XSCRIPT_ScriptID(892677);
		Set_XSCRIPT_Parameter(0,0)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();

end

--hào hi®p lµ bäy ngày phân trang c¡t, phøc vø khí phän h°i, näy sinh cái m¾i m£t biên
function XinShouNew_Heroes_Road_OnSwitchPage(nIndex,nValue,nDayGap,uitype)

	local idx = nIndex-1
	g_nContentButton = {}
	if idx<0 or idx >6 then
		return
	end
	Lua_SortHaoXia()
	XinShouNew_Heroes_RoadList:CleanAllElement("XinShouNew")

	local Num = Lua_GetMaiDianNumByDay(idx)
	for i = 0,Num-1 do
		local MaiDianValue = 0

		local BounsFlag = 0
		local nChangeIndex = Lua_GetHaoXiaIndex(idx,i)
		local nSpecKaJi89 = Player : GetData("SPECKAJI89") 
		BounsFlag = DataPool:Lua_GetHaoXiaRoadFlag(idx,nChangeIndex)
		local Desc,TargetNum,BounsNum,Isspecial,Image1,Image2,nType,param0,param1,param2 = Lua_GetXinShouHeroesRoadInfo(idx,nChangeIndex)
		if idx == 6 and nChangeIndex == 9 and uitype == 1 then
			--donothing
		else
			if idx == 6 and nChangeIndex == 0 and (nSpecKaJi89 == 1 or nSpecKaJi89 == 2) then
				Desc = "#{BJKJ_220701_18}"
				TargetNum = 89 
			end
			local ItemBar = XinShouNew_Heroes_RoadList:AddItemElement( "HeroesRoadButton", "LEFT", "XinShouNew","" ,"")
			ItemBar:SetProperty("SuperBarButtonHover","SuperBarHoverSection")

			if Isspecial == 0 then
				MaiDianValue = DataPool:Lua_GetHaoXiaRoad(idx,nChangeIndex)
			--	MaiDianValue = 1
			--	ItemBar: SetText1("#G". . Desc. . "\n trß¾c m£t tiªn ðµ". . MaiDianValue. . "/". . TargetNum)
			elseif Isspecial == 1 then
				MaiDianValue = Player:GetData("EQUIPSCOREHH");
			--	ItemBar: SetText1("#G". . Desc. . "\n trß¾c m£t tiªn ðµ". . MaiDianValue. . "/". . TargetNum)
			end
			if MaiDianValue >= TargetNum then
				ItemBar:SetText1("#G"..Desc)
				ItemBar:SetText2("#G".."Trß¾c m£t tiªn ðµ "..TargetNum.."/"..TargetNum)
				ItemBar:SetText3( "#G".."Hoàn thành nh§n ðßþc hào hi®p giá tr¸: "..BounsNum )
			else
				ItemBar:SetText1(Desc)
				ItemBar:SetText2("Trß¾c m£t tiªn ðµ "..MaiDianValue.."/"..TargetNum)
				ItemBar:SetText3("Hoàn thành nh§n ðßþc hào hi®p giá tr¸: "..BounsNum )
			end
		--	ItemBar:SetText1()
		--	ItemBar: SetText3("#G". . " Hoàn thành nh§n ðßþc hào hi®p giá tr¸: ". . BounsNum)

		--	ItemBar:SetButton1Show();
		--	ItemBar:SetButton2Show();

			if MaiDianValue < TargetNum then
				ItemBar:SetButton1Show()
				ItemBar:SetButton1Text("Ði trß¾c")
				ItemBar:SetImage2Hide()
			elseif BounsFlag == 0 then
				ItemBar:SetButton1Show()
				ItemBar:SetButton1Text( "#G".."Lînh")
				ItemBar:SetImage2Hide()
			elseif BounsFlag == 1 then
				ItemBar:SetButton1Hide();
				ItemBar:SetImage2Show()
			end

			ItemBar:SetImage1( Image1, Image2 )
			--ItemBar:SetImage1Hide()
			ItemBar:SetImage1Show()

			table.insert(g_nContentButton,ItemBar);
		end
	end

--	XinShouNew_Heroes_Road_Huoyue:SetProgress(tonumber(nValue) , 150)
--	local strMsg = ScriptGlobal_Format( "#{HDRCYH_130118_03}", nValue)
--	XinShouNew_Heroes_Road_Huoyue:SetToolTip(strMsg)
	
	local theAction
	local nSpecKaJi89 = Player : GetData("SPECKAJI89") 
	if nSpecKaJi89 ~= 0 then
		theAction = DataPool:CreateActionItemForShow(38006013, 1)
	else
		theAction = DataPool:CreateActionItemForShow(g_XinShouNew_Heroes_ItemBounsId, 1)
	end 
	
	
		

	local strMsg = ScriptGlobal_Format( "#{XSJNH_180120_242}", nValue)
	if uitype == 1 then
		strMsg = ScriptGlobal_Format( "#{XSJNH_230209_76}", nValue)
		theAction = DataPool:CreateActionItemForShow(39921377, 1)
	end

	XinShouNew_Heroes_Road_Icon1 : SetActionItem(theAction:GetID())

	XinShouNew_Heroes_Road_Detailtips_text:SetText(strMsg)

	XinShouNew_Heroes_RoadList:Flash()

	g_XinShouNew_Heroes_Road_LastClickedId = nIndex


	for i = 1,  table.getn(g_XinShouNew_Heroes_Road_Button) do
		if i == g_XinShouNew_Heroes_Road_LastClickedId then
			g_XinShouNew_Heroes_Road_Button[i]:SetCheck(1)
			g_XinShouNew_Heroes_Road_Button[i]:SetText(g_XinShouNew_Heroes_ButtonTextSelected[i])
		else
			g_XinShouNew_Heroes_Road_Button[i]:SetCheck(0)
			g_XinShouNew_Heroes_Road_Button[i]:SetText(g_XinShouNew_Heroes_ButtonText[i])
		end
	end


--	if nDayGap > 0 then
--		for i = 1,  table.getn(g_XinShouNew_Heroes_Road_Button_lock) do
--			if i <= nDayGap then
--				g_XinShouNew_Heroes_Road_Button_lock[i]:Hide()
--		end
--		end
--	end

		--hào hi®p lµ th¶i gian
	local eEndTime = DataPool:GetPlayerMission_DataRound(340)
	local deEndYear = math.floor(eEndTime/1000000)
	local deEndMon = math.mod(math.floor(eEndTime/10000),100)
	local deEndDay = math.mod(math.floor(eEndTime/100),100)
	local deEndHour = math.mod(eEndTime,100)

  --thiªt trí thông cáo
	local dexpText = ScriptGlobal_Format("#{XSJNH_180112_235}", deEndYear,deEndMon,deEndDay,deEndHour)
	XinShouNew_Heroes_Road_Des1:SetText(dexpText)

--	PushDebugMessage("n="..i)
--		if n==g_XinShouNew_Heroes_Road_LastClickedId then
--			PushDebugMessage(g_XinShouNew_Heroes_Road_Button[i].."1")
--		--	g_XinShouNew_Heroes_Road_Button[i]:SetCheck(1)
--		else
--			PushDebugMessage(g_XinShouNew_Heroes_Road_Button[i].."0")
--		--	g_XinShouNew_Heroes_Road_Button[i]:SetCheck(0)
--		end
--	end
	--XinShouNew_OnCheckMe()
	XinShouNew_OnCheckRed(nDayGap)
end

--ði¬m ðánh hào hi®p lµ bäy ngày phân trang c¡t
function XinShouNew_Heroes_Road_Page_Clicked(nPage)
	if nPage <1 or nPage > 7 then
		return
	end

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("AskHeroesRoadInfo");
		Set_XSCRIPT_ScriptID(892677);
		Set_XSCRIPT_Parameter(0,nPage)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
end

--ði¬m ðánh hào hi®p gi¤y thông hành m¡t
function XinShouNew_Heroes_Road_OnItemClick()
	local sPos,ePos = string.find(arg0, "_auto_element")
	local nIndex = tonumber(string.sub(arg0, ePos+1, -1))
	nIndex = nIndex+1
	for nButtonIndex = 1,table.getn(g_nContentButton) do
		if nil ~= g_nContentButton[nButtonIndex] then
			if nButtonIndex ~= nIndex then
				g_nContentButton[nButtonIndex]:SetBarButtonSelected(false)
			else
				g_nContentButton[nButtonIndex]:SetBarButtonSelected(true)
			end
		end
	end
end

function XinShouNew_Heroes_Road_OnButton2Click()
end

function XinShouNew_Heroes_Road_OnButton1Click()
	local sPos,ePos = string.find(arg0, "_auto_element")
	local nIndex = tonumber(string.sub(arg0, ePos + 1, -1))
	local nDay =g_XinShouNew_Heroes_Road_LastClickedId-1
	local nChangeIndex = Lua_GetHaoXiaIndex(nDay,nIndex)
	local BounsFlag = DataPool:Lua_GetHaoXiaRoadFlag(nDay,nChangeIndex)

	local nSpecKaJi89 = Player : GetData("SPECKAJI89") 
	local Desc,TargetNum,BounsNum,Isspecial,Image1,Image2,nType,param0,param1,param2 = Lua_GetXinShouHeroesRoadInfo(nDay,nChangeIndex)
	if nDay == 6 and nChangeIndex == 0 and (nSpecKaJi89 == 1 or nSpecKaJi89 == 2) then
		Desc = "#{BJKJ_220701_18}"
		TargetNum = 89 
	end
	local MaiDianValue = 0
	if Isspecial == 0 then
		MaiDianValue = DataPool:Lua_GetHaoXiaRoad(nDay,nChangeIndex)
	--	MaiDianValue = 1
	elseif Isspecial == 1 then
		MaiDianValue = Player:GetData("EQUIPSCOREHH");
	end

	if MaiDianValue < TargetNum then
		XinShouNew_Heroes_Road_GoTo(nDay,nChangeIndex,nType,param0,param1,param2)
	elseif BounsFlag == 0 then
		XinShouNew_Heroes_Road_GetBounsValue(nDay,nIndex)
		g_lastMaiDian = nChangeIndex
		g_lastDay = nDay
	end
	
	for nButtonIndex = 1,table.getn(g_nContentButton) do
		if nil ~= g_nContentButton[nButtonIndex] then
			g_nContentButton[nButtonIndex]:SetButton1Normal()
		end
	end

end

function XinShouNew_Heroes_Road_GoTo(nDay,nIndex,nType,param0,param1,param2)
	--Tá Khai m£t biên
	if nType == 1 then
		XinShouNew_Heroes_Road_GoTo_OpenUI(nDay,nIndex,nType,param0,param1,param2)
	--c¯ ð¸nh trß¶ng cänh t÷a ðµ tñ ðµng tìm ðß¶ng
	elseif nType == 2 then
		AutoRunToTargetEx(param1,param2,param0)

	--ð£c thù tñ ðµng tìm ðß¶ng 1, ¤n c¤p b§c phân chia khác nhau tìm ðß¶ng møc tiêu
	elseif nType ==  3 then
		if  Player:GetLevel() < 65  then
			AutoRunToTargetEx(65,92,202)
		else
			AutoRunToTargetEx(281,81,7)
		end
		--ð£c thù tñ ðµng tìm ðß¶ng 1, ¤n môn phái phân chia khác nhau tìm ðß¶ng møc tiêu
	elseif nType ==  4 then
		local menpai = Player : GetData( "MEMPAI" );		--??????ID
		if ( menpai < 0 or menpai > 15 ) then--menpai15
			return
		end
		if(0 == menpai) then
	--		StrName ="Thiªu Lâm";
			AutoRunToTargetEx(91.7971,71.3921,9)
		elseif(1 == menpai) then
	--		StrName ="Minh Giáo";
			AutoRunToTargetEx(109.1598,59.3804,11)
		elseif(2 == menpai) then
	--		StrName ="Cái Bang";
			AutoRunToTargetEx(94.1281,99.142,10)
		elseif(3 == menpai) then
	--		StrName ="Võ Ðang";
			AutoRunToTargetEx(82.8534,84.9902,12)
		elseif(4 == menpai) then
	--		StrName ="Nga Mi";
			AutoRunToTargetEx(98.105,51.7009,15)
		elseif(5 == menpai) then
	--		StrName ="Tinh Túc";
			AutoRunToTargetEx(87.068,70.1534,16)
		elseif(6 == menpai) then
	--		StrName ="Thiên Long";
			AutoRunToTargetEx(97.9375,67.0415,13)
		elseif(7 == menpai) then
	--		StrName ="Thiên S½n";
			AutoRunToTargetEx(88.6175,44.5456,17)
		elseif(8 == menpai) then
	--		StrName ="Tiêu Dao";
			AutoRunToTargetEx(125.1805,142.0748,14)
		elseif(9 == menpai) then
	--		StrName ="không cØa phái";
				PushDebugMessage("#{XY_0110_67}")
		elseif(10== menpai) then
	--		StrName ="Mµ Dung";
			AutoRunToTargetEx(48,134.5865,284)
		elseif(11== menpai) then
	--		StrName ="Ðß¶ng Môn";
			AutoRunToTargetEx(38.4,75.2,615)
		elseif(12== menpai) then
	--		StrName ="QuÖ C¯c";		
			AutoRunToTargetEx(92,55,678)
		elseif(13== menpai) then
			AutoRunToTargetEx(188,79,731) --???
		elseif(14== menpai) then
			AutoRunToTargetEx(245,190,824) --??
		elseif(15== menpai) then
			AutoRunToTargetEx(179.8,120.8,987) --menpai15 ??????????
		end

	end
end
-- Tá Khai ph¤n khích hoÕt ðµng --toàn bµ Thiên hoÕt ðµng
function XinShouNew_Heroes_Road_OpenJCHD()
		-- ðµng thái nêu lên
	if IsInTServer() == 1 then
--		PushDebugMessage("#{BHKF_140909_327}")
		return
	end
	local nLevel = Player:GetLevel();	
	if ( nLevel < 10 ) then		
		PushDebugMessage("#{XSJNH_180112_236}")		
		return	
	end		-- ??UI
	OpenTodayCampaignList();
	PushEvent("UI_COMMAND",2018012302)
end
-- Tá Khai ph¤n khích hoÕt ðµng --cam ch¸u
function XinShouNew_Heroes_Road_OpenJCHD_Default()
		-- ðµng thái nêu lên
	if IsInTServer() == 1 then
--		PushDebugMessage("#{BHKF_140909_327}")
		return
	end
	local nLevel = Player:GetLevel();	
	if ( nLevel < 10 ) then		
		PushDebugMessage("#{XSJNH_180112_236}")		
		return	
	end		-- ??UI
	OpenTodayCampaignList();

end
--Tá Khai võ lâm phong vân løc
function XinShouNew_Heroes_Road_OpenWLFYL(nIndex)
		-- Tá Khai UI
	local menpai = Player : GetData( "MEMPAI" );		--??????ID
	if ( menpai < 0 or menpai > 15 or menpai == 9 ) then--menpai15
		PushDebugMessage( "#{JDZY_120806_875}" );
		return
	end
		-- c¤p b§c	
		local nLevel = Player:GetLevel();	
		if ( nLevel < 30 ) then		
			PushDebugMessage("#{XSJNH_180112_236}")		
			return	
		end	
	Lua_ToggleFengyunlu();
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnClientBnClicked" );	-- ????
		Set_XSCRIPT_ScriptID( 290099 )						-- ??ID
		Set_XSCRIPT_ParamCount( 0 )							-- ????
	Send_XSCRIPT()
	PushEvent("UI_COMMAND",2018012303,nIndex)
end
--Tá Khai môn phái kÛ nång
function XinShouNew_Heroes_Road_OpenMPJN()
		-- Tá Khai UI	
		local menpai = Player : GetData( "MEMPAI" );		
		--thu hoÕch ngß¶i ch½i môn phái ID	
		if ( menpai < 0 or menpai > 15 or menpai == 9 ) then--menpai15
			PushDebugMessage( "Các hÕ còn không có bái nh§p môn phái." );		
			return	
		end	
		DataPool:Lua_SetLastSkill_UI(2)
	ToggleSkillBook();

	local LastSKilltap = GetLastSkill_UI()
	local nProcess = DataPool:GetCurrentFreshManGuideItemValue();
	if nProcess ==22  then
		if LastSKilltap == 1 then
			NotifyPopUITip("CommonSkill", -1, 1)
		elseif LastSKilltap == 2 then
			PushEvent("OPEN_FRESHMAN_NEWNPCCHAT",8)
		end
		DataPool:SetCurrentFreshManGuideItemValue(0);
	end
end

function XinShouNew_Heroes_Road_OpenMZTH()
		local nLevel = Player:GetLevel();
	if ( nLevel < 15 ) then
		PushDebugMessage("#{MRLB_170623_03}")
		return
	end
	local curDay = tonumber(DataPool:GetServerDayTime()); 
end
--Tá Khai trang b¸ cho ði¬m tång lên chï dçn m£t biên
function XinShouNew_Heroes_Road_OpenFightScore()
	if Player:GetLevel() >= 30 then
			PushEvent("OPEN_EQUIP_SCORE_CONDUCT")
	else
		PushDebugMessage("#{PFZY_140613_174}")
	end
end

function XinShouNew_Heroes_Road_GoTo_OpenUI(nDay,nIndex,nType,param0,param1,param2)
	--PushDebugMessage("g_PageNum="..g_PageNum)
	if param0 == 0 then --??????
		DataPool:OpenFriendList();
	elseif param0 == 1 then --??????
		ToggleMission();
	elseif param0 == 2 then --???????? ??????
		XinShouNew_Heroes_Road_OpenJCHD()
	elseif param0 == 3 then --??????? ???????
		XinShouNew_Heroes_Road_OpenWLFYL(1)
	elseif param0 == 4 then --?????-????
		XinShouNew_Project_Clicked(3)
	elseif param0 == 5 then  --??????? ??????
		XinShouNew_Heroes_Road_OpenWLFYL(6)
	elseif param0 == 6 then --????? ???
		TogglePetPage();
	elseif param0 == 7 then --???????? ??????
		XinShouNew_Heroes_Road_OpenJCHD()
	elseif param0 == 8 then -- ?????-????-??????
		XinShouNew_Heroes_Road_OpenMPJN()
	elseif param0 == 9 then -- ??????? ????
		XinShouNew_Heroes_Road_OpenWLFYL(11)
	elseif param0 == 10 then -- ??????
		XinShouNew_Heroes_Road_OpenJCHD_Default()
	elseif param0 == 11 then --??-?????????? ?? ????
		--XinShouNew_Heroes_Road_OpenMZTH()
		OpenZhanLing(0) 
	elseif param0 == 12 then --???-??-??
		OpenShenDingPage();
	elseif param0 == 13 then --???????? ??????
		XinShouNew_Heroes_Road_OpenJCHD()
	elseif param0 == 14 then -- ?????-????-??????
		XinShouNew_Heroes_Road_OpenMPJN()
	elseif param0 == 15 then -- ????????????
		XinShouNew_Heroes_Road_OpenWLFYL(17)
	elseif param0 == 16 then -- ??????
		XinShouNew_Heroes_Road_OpenJCHD_Default()
	elseif param0 == 17 then --????????????
		XinShouNew_Heroes_Road_OpenFightScore()
	elseif param0 == 18 then --???-??-??
		OpenShenDingPage();
	elseif param0 == 19 then --????????????
		XinShouNew_Heroes_Road_OpenFightScore()
	elseif param0 == 20 then -- ??????
		XinShouNew_Heroes_Road_OpenJCHD()
	elseif param0 == 21 then -- ????????????
		XinShouNew_Heroes_Road_OpenWLFYL(25)
	elseif param0 == 22 then --????????????
		XinShouNew_Heroes_Road_OpenFightScore()
	end

end

--lînh hào hi®p giá tr¸
function XinShouNew_Heroes_Road_GetBounsValue(nDay,nIndex)
	local nChangeIndex = Lua_GetHaoXiaIndex(nDay,nIndex)
	local nSpecKaJi89 = Player : GetData("SPECKAJI89") 
	local Desc,TargetNum,BounsNum,Isspecial,Image1,Image2,nType,param0,param1,param2 = Lua_GetXinShouHeroesRoadInfo(nDay,nChangeIndex)
	if nDay == 6 and nChangeIndex == 0 and (nSpecKaJi89 == 1 or nSpecKaJi89 == 2) then 
		TargetNum = 89 
	end
	local MaiDianValue = 0
	if Isspecial == 0 then
		MaiDianValue = DataPool:Lua_GetHaoXiaRoad(nDay,nChangeIndex)
	--	MaiDianValue = 1
	elseif Isspecial == 1 then
		MaiDianValue = Player:GetData("EQUIPSCOREHH");
	end
	local BounsFlag = DataPool:Lua_GetHaoXiaRoadFlag(nDay,nChangeIndex)

	if MaiDianValue >= TargetNum then
		if BounsFlag == 0 then
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name("GiveBounsValue")
				Set_XSCRIPT_ScriptID(892677)
				Set_XSCRIPT_Parameter(0,nDay)
				Set_XSCRIPT_Parameter(1,nChangeIndex)		--??????
				Set_XSCRIPT_Parameter(2,g_XinShouNew_Heroes_Road_LastClickedId)
				Set_XSCRIPT_ParamCount(3)
			Send_XSCRIPT()
		end
	end
end

--lînh thß·ng
function XinShouNew_Heroes_Road_HuoYueHaoLiFunc()

	--Tá Khai lînh thß·ng m£t biên
	local g_IsOpenUI = 1
--	PushEvent("XINSHOUNEW_HEROERROAD_GETBOUNS_OPEN")
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("AskHeroesRoadBounsUI");
		Set_XSCRIPT_ScriptID(892677);
		Set_XSCRIPT_Parameter(0,g_IsOpenUI)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();

end


--===============================================
-- Thiên Long hào hi®p lµ  -end
--===============================================


--===============================================
-- Thiên Long 7 ngày hào l­ -begin
--===============================================

function XinShouNew_7Day_Show(nType)
	for i=1,7 do
		g_XinShouNew_7DayButtom[i].Done:Hide()
	end

	local nTimes= DataPool:GetPlayerMission_DataRound(g_MD_XINSHOU_7DAY_1)
	local nDate2= DataPool:GetPlayerMission_DataRound(g_MD_XINSHOU_7DAY_2)



	for i=1,nTimes do
		g_XinShouNew_7DayButtom[i].Done:Hide()
	end
	local nIndex = 0
	local nDate = 1
	for i=1,nTimes do
		if math.mod(nDate2,10) == 1 then
			g_XinShouNew_7DayButtom[i].Done:Show()
		end
		nDate2 = math.floor(nDate2/10)
	end
	for  i = 1,7 do
		if  DataPool:LuaFnGetMF(g_MF7DAY_1_2023[i]) == 1 then
			nIndex = nIndex + 1
		end
	end
	if nIndex >= 7 then
		nIndex = 7
	end
	XinShouNew_SevenDay_Top_day7_bk:SetProperty( "Image", "set:CircularTaskTool49 image:CircularTaskTool49_5" )		

	
	if nType == 0 then
		XinShouNew_SevenDay_Click(nIndex)
	else
		XinShouNew_SevenDay_Click(g_XinShouNew_7DayPrize_Click)
	end
	
end

function XinShouNew_7Day_Update()
	XinShouNew_7Day_Show(1)
end

function XinShouNew_SevenDay_Click(nIndex)

	if nIndex<1 or nIndex>7 then
		return
	end
	local kajiType = 0


	
	XinShouNew_SevenDay_Right_imageDay:SetProperty( "Image", g_XinShouNew_7DayImage[nIndex][2] )


	XinShouNew_SevenDay_Left_image:SetProperty( "Image", g_XinShouNew_7DayImage[nIndex][1] )
	XinShouNew_SevenDay_Right_imageDayItem:SetProperty( "Image", g_XinShouNew_7DayImage[nIndex][3] )


	for i=1, 7 do
		g_XinShouNew_7DayButtom[i].Button:SetCheck(0)
	end

	g_XinShouNew_7DayPrize_Click = nIndex

	--bi¬u hi®n mµt chút thß·ng cho
	for i=1, 4 do
		g_XinShouNew_7DayPrize_Button[i]:SetActionItem( -1 );
	end

	local tableXinShouNew_7DayPrize = g_KajiTable_XSJNH[2][kajiType]
	local nCount = table.getn(tableXinShouNew_7DayPrize[nIndex])



	for i=1,nCount do
		local nItemID = tableXinShouNew_7DayPrize[nIndex][i].ItemID
		local nNum = tableXinShouNew_7DayPrize[nIndex][i].num
		local theAction = DataPool:CreateActionItemForShow(nItemID,nNum)
		if theAction:GetID() ~= 0 then
			g_XinShouNew_7DayPrize_Button[i]:SetActionItem( theAction:GetID() );
		else
			g_XinShouNew_7DayPrize_Button[i]:SetActionItem( -1 );
		end
	end

	g_XinShouNew_7DayButtom[nIndex].Button:SetCheck(1)


	--xem mµt chút này trang có phäi hay không có th¬ Tá Khai
	local nTimes= DataPool:GetPlayerMission_DataRound(g_MD_XINSHOU_7DAY_1)
	if nIndex > nTimes then
		--ð® Xngày khä lînh
		XinShouNew_SevenDay_Right_Button1:Disable()
		XinShouNew_SevenDay_Right_Button1: SetProperty("DisabledImage",g_XinShouNew_7DayImage[nIndex][4])
	else
		--xem có phäi hay không ðã lînh 
		local nData2 = DataPool:GetPlayerMission_DataRound(g_MD_XINSHOU_7DAY_2)
		local nBase = 1
		for i=1,nIndex-1 do
			nBase = nBase * 10
		end
		local nFlag = math.mod(math.floor(nData2/nBase),10)
		if nFlag == 0 then
		--chßa lînh
			XinShouNew_SevenDay_Right_Button1:Enable()
		elseif nFlag == 1 then
		--ðã lînh
			XinShouNew_SevenDay_Right_Button1:Disable()
			XinShouNew_SevenDay_Right_Button1: SetProperty("DisabledImage","set:XSYNew02 image:XinShouNew_Time_DisabledYLQ")
		end
	end


end

function XinShouNew_SevenDay_GetPrize()
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("Get7DayPrize");
			Set_XSCRIPT_ScriptID(892679);
			Set_XSCRIPT_Parameter(0,g_XinShouNew_7DayPrize_Click)
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
end

--===============================================
-- Thiên Long 7 ngày hào l­  -end
--===============================================


--===============================================
-- Thiên Long 7 ngày hào l­ 2023-begin
--===============================================

function XinShouNew_7Day2_RequestInfo(nType)
	if nType == 0 then
		-- ch¤p hành k¸ch bän g¯c
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "UpdateInfo_2023" ); 	-- ??????
			Set_XSCRIPT_ScriptID( 998410 );				-- ????
			Set_XSCRIPT_ParamCount( 0 );				-- ????
		Send_XSCRIPT()
	end
end

function XinShouNew_7Day2_Show(nType)
	
	for i=1,7 do
		g_XinShouNew_7DayButtom_2023[i].Done:Hide()
		g_XinShouNew_7Day_ImgBK_2023[i]:Hide()
	end

	local nDate1= DataPool:GetPlayerMission_DataRound(g_MD_XINSHOU_7DAY_1_2023)
	local nDate2= DataPool:GetPlayerMission_DataRound(g_MD_XINSHOU_7DAY_2_2023)
	
	local nDate3= DataPool:GetPlayerMission_DataRound(g_MD_XINSHOU_7DAY_1_2023_Consume1)
	local nDate4= DataPool:GetPlayerMission_DataRound(g_MD_XINSHOU_7DAY_1_2023_Consume2)

	local nTimes = nDate1

	local nDate = 1
	for i=1,nTimes do
		if math.mod(nDate2,10) == 1 and math.mod(nDate3,10) == 1 and math.mod(nDate4,10) == 1 then
			g_XinShouNew_7DayButtom_2023[i].Done:Show()
		end
		nDate2 = math.floor(nDate2/10)
		nDate3 = math.floor(nDate3/10)
		nDate4 = math.floor(nDate4/10)
	end
	---local kajiType = KaJi:LuaFnGetKaJiType(10)
	---if kajiType == 1 then
	---	--ca c¤p phøc ð£c tä  m£t trên mµt loÕt cu¯i cùng mµt lan ð° tiêu ð±i thành Miên B¯
	---	XinShouNew_SevenDay_Top_day7_bk:SetProperty( "Image", "set:Ore image:Ore_14" )
	---else
	---	XinShouNew_SevenDay_Top_day7_bk:SetProperty( "Image", "set:CircularTaskTool49 image:CircularTaskTool49_5" )		
	---end
	
	if nType == 0 then
		XinShouNew_SevenDay2_Click(nTimes)
	else
		XinShouNew_SevenDay2_Click(g_XinShouNew_7DayPrize_Click_2023)
	end
	
end

function XinShouNew_7Day2_Update()
	XinShouNew_7Day2_Show(1)
end

function XinShouNew_SevenDay2_Click(nIndex)

	if nIndex<1 or nIndex>7 then
		return
	end

	for i=1,7 do
		if i ~= nIndex then
			g_XinShouNew_7Day_ImgBK_2023[i]:Hide()
		end
	end	
	
	g_XinShouNew_7Day_ImgBK_2023[nIndex]:Show()
	--idtrß¾c tÕm th¶i không thay ð±i
	local kajiType = 0

	XinShouNew_SevenDay_Right_imageDay:SetProperty( "Image", g_XinShouNew_7DayImage_2023[nIndex][2] )

	if kajiType == 1 and nIndex == 7 then
		XinShouNew_SevenDay_Left_image:SetProperty( "Image", g_XinShouNew_7DayImage_2023[6][1] )
		XinShouNew_SevenDay_Right_imageDayItem:SetProperty( "Image", g_XinShouNew_7DayImage_2023[6][3] )
	else
		XinShouNew_SevenDay_Left_image:SetProperty( "Image", g_XinShouNew_7DayImage_2023[nIndex][1] )
		XinShouNew_SevenDay_Right_imageDayItem:SetProperty( "Image", g_XinShouNew_7DayImage_2023[nIndex][3] )
	end

	for i=1, 7 do
		g_XinShouNew_7DayButtom_2023[i].Button:SetCheck(0)
	end

	g_XinShouNew_7DayPrize_Click_2023 = nIndex

	--bi¬u hi®n mµt chút thß·ng cho
	for i=1, 5 do
		g_XinShouNew_7DayPrize_Button_2023[i]:SetActionItem( -1 );
	end

	local tableXinShouNew_7DayPrize = g_KajiTable_XSJNH[7][kajiType]
	local nCount = table.getn(tableXinShouNew_7DayPrize[nIndex])

	for i=1,nCount do
		local nItemID = tableXinShouNew_7DayPrize[nIndex][i].ItemID
		local nNum = tableXinShouNew_7DayPrize[nIndex][i].num
		
		local theAction = DataPool:CreateBindActionItemForShow(nItemID, nNum)
		if theAction:GetID() ~= 0 then
			g_XinShouNew_7DayPrize_Button_2023[i]:SetActionItem( theAction:GetID() );
		else
			g_XinShouNew_7DayPrize_Button_2023[i]:SetActionItem( -1 );
		end
	end


	g_XinShouNew_7DayButtom_2023[nIndex].Button:SetCheck(1)


	--xem mµt chút này trang có phäi hay không có th¬ Tá Khai
	local nDate1= DataPool:GetPlayerMission_DataRound(g_MD_XINSHOU_7DAY_1_2023)
	local nTimes = nDate1
	if nIndex > nTimes then
		--ð® Xngày khä lînh
		XinShouNew_SevenDay2_Client1_Button1:Disable()
		XinShouNew_SevenDay2_Client1_Button1: SetProperty("DisabledImage",g_XinShouNew_7DayImage[nIndex][4])
		XinShouNew_SevenDay2_Client2_Button1:Disable()
		XinShouNew_SevenDay2_Client2_Button1: SetProperty("DisabledImage",g_XinShouNew_7DayImage[nIndex][4])
		XinShouNew_SevenDay2_Client3_Button1:Disable()
		XinShouNew_SevenDay2_Client3_Button1: SetProperty("DisabledImage",g_XinShouNew_7DayImage[nIndex][4])
	else
		--xem có phäi hay không ðã lînh 

		local nFlag = DataPool:LuaFnGetMF(g_MF7DAY_1_2023[nIndex])
		if nFlag == 0 then
		--chßa lînh
			XinShouNew_SevenDay2_Client1_Button1:Enable()
		elseif nFlag == 1 then
		--ðã lînh
			XinShouNew_SevenDay2_Client1_Button1:Disable()
			XinShouNew_SevenDay2_Client1_Button1: SetProperty("DisabledImage","set:XSYNew02 image:XinShouNew_Time_DisabledYLQ")
		end
		
		--xem có phäi hay không ðã lînh 
		XinShouNew_SevenDay2_Client2_Text:SetText("#{XSJNH_230209_74}")
		local nFlag = DataPool:LuaFnGetMF(g_MF7DAY_2_2023[nIndex])
		if nFlag == 0 then
		--chßa lînh
			if g_XinShouNew_7Day_CurConsume_2023 < g_XinShouNew_7Day_ConsumeLimit1.xf or g_XinShouNew_7Day_CurExch_2023 < g_XinShouNew_7Day_ConsumeLimit1.dh then
				XinShouNew_SevenDay2_Client2_Text:SetText("#{XSJNH_230209_43}")
			end
			XinShouNew_SevenDay2_Client2_Button1:Enable()
			
		elseif nFlag == 1 then
			--ðã lînh
			XinShouNew_SevenDay2_Client2_Button1:Disable()
			XinShouNew_SevenDay2_Client2_Button1: SetProperty("DisabledImage","set:XSYNew02 image:XinShouNew_Time_DisabledYLQ")
		end
		
		--xem có phäi hay không ðã lînh 
		XinShouNew_SevenDay2_Client3_Text:SetText("#{XSJNH_230209_75}")
		local nFlag = DataPool:LuaFnGetMF(g_MF7DAY_3_2023[nIndex])
		if nFlag == 0 then
			if g_XinShouNew_7Day_CurConsume_2023 < g_XinShouNew_7Day_ConsumeLimit2.xf or g_XinShouNew_7Day_CurExch_2023 < g_XinShouNew_7Day_ConsumeLimit2.dh then
				XinShouNew_SevenDay2_Client3_Text:SetText("#{XSJNH_230209_44}")
			end	
			XinShouNew_SevenDay2_Client3_Button1:Enable()
		elseif nFlag == 1 then
			--ðã lînh
			XinShouNew_SevenDay2_Client3_Button1:Disable()
			XinShouNew_SevenDay2_Client3_Button1: SetProperty("DisabledImage","set:XSYNew02 image:XinShouNew_Time_DisabledYLQ")
		end
	end


end

--!!!reloadscript =XinShouNew

function XinShouNew_SevenDay2_GetPrize()
	---PushDebugMessage("XinShouNew_SevenDay2_GetPrize")
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("Get7DayPrize_2023");
			Set_XSCRIPT_ScriptID(998410);
			Set_XSCRIPT_Parameter(0,g_XinShouNew_7DayPrize_Click_2023)
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
end

function XinShouNew_SevenDay2_GetPrize_Consume1()
	---PushDebugMessage("XinShouNew_SevenDay2_GetPrize_Consume1")
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("Get7DayPrize_2023_Consume1");
			Set_XSCRIPT_ScriptID(998410);
			Set_XSCRIPT_Parameter(0,g_XinShouNew_7DayPrize_Click_2023)
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
end

function XinShouNew_SevenDay2_GetPrize_Consume2()
	---PushDebugMessage("XinShouNew_SevenDay2_GetPrize_Consume2")
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("Get7DayPrize_2023_Consume2");
			Set_XSCRIPT_ScriptID(998410);
			Set_XSCRIPT_Parameter(0,g_XinShouNew_7DayPrize_Click_2023)
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
end

--===============================================
-- Thiên Long 7 ngày hào l­ 2023 -end
--===============================================


--==========================xã giao ngß¶i phóng khoáng lÕc quan ==========================
--============================================================
--bi¬u hi®n cØa s±
function XinShouNew_SheJiaoDaRen_Show()
	XinShouNew_SheJiaoRequest()
	XinShouNew_SheJiaoDaRen_FreshWindow()
	--XinShouNew_SheJiaoDaRen_UpdateRedPoint()
end
--s¯ li®u näy sinh cái m¾i
function XinShouNew_SheJiaoDaRen_UpDateDate()
	for i = 1,5 do
		g_SheJiaoRewardBtnState[i] = Get_XParam_INT(i - 1)
	end
	--ngß¶i ch½i hoÕt ðµng hªt hÕn ngày
	g_SheJiaoDeadLine = Get_XParam_INT(5)
	if(this:IsVisible()) then
		--näy sinh cái m¾i m£t biên
		XinShouNew_SheJiaoDaRen_FreshWindow()
	end
	--XinShouNew_SheJiaoDaRen_UpdateRedPoint()
end
--näy sinh cái m¾i ti¬u ði¬m ðö ån kh¾p
--function XinShouNew_SheJiaoDaRen_UpdateRedPoint()
--	local show = 0
--	for i = 1,5 do
--		if(g_SheJiaoRewardBtnState[i] == 1) then
--			show = 1
--			break
--		end
--	end
--	if(show == 1) then
--		XinShouNew_ShowButtonTips(10,1)
--	else
--		XinShouNew_ShowButtonTips(10,0)
--	end
--end
--thß·ng cho lînh thành công phän h°i
--function XinShouNew_SheJiaoDaRen_RetReward(nIndex)
--	--XinShouNew_SheJiaoDaRen_UpdateRedPoint()
--end
--näy sinh cái m¾i cØa s± yymmddhhmm
function XinShouNew_SheJiaoDaRen_FreshWindow()
	local year,month,day,hour = XinShouNew_SheJiaoGetTime()
	for i = 1,5 do
		g_SheJiaoButtonAima[i]:Hide()
		local tooltip = ScriptGlobal_Format(g_SheJiaoBtnToolTips[i],year,month,day,hour)
		local tooltipDisble = ScriptGlobal_Format(g_SheJiaoBtnToolTipsDisbles[i],year,month,day,hour)
		g_SheJiaoButtons[i]:SetToolTip(tooltip)
		g_SheJiaoButtonDisbles[i]:SetToolTip(tooltipDisble)
		if(g_SheJiaoRewardBtnState[i] == 1) then
			g_SheJiaoButtons[i]:Show()
			g_SheJiaoButtonKongs[i]:Hide()
			g_SheJiaoButtonDisbles[i]:Hide()
		elseif (g_SheJiaoRewardBtnState[i] == 2) then
			g_SheJiaoButtons[i]:Hide()
			g_SheJiaoButtonKongs[i]:Show()
			g_SheJiaoButtonDisbles[i]:Hide()
		elseif(g_SheJiaoRewardBtnState[i] == 0) then
			g_SheJiaoButtons[i]:Hide()
			g_SheJiaoButtonKongs[i]:Hide()
			g_SheJiaoButtonDisbles[i]:Show()
		else
			g_SheJiaoButtons[i]:Hide()
			g_SheJiaoButtonKongs[i]:Hide()
			g_SheJiaoButtonDisbles[i]:Show()
		end
	end
	XinShouNew_SheJiaoFillGiftIcons()
end
--ðÕo cø thß·ng cho ð«u là không thay ð±i Ðích, l¥n ð¥u tiên Tá Khai th¶i ði¬m bö thêm vào mµt l¥n là ðªn n½i
function XinShouNew_SheJiaoFillGiftIcons()
	if(g_SheJiaoIsFillIcon == 0) then
		g_SheJiaoIsFillIcon = 1
		for i=1,table.getn(g_SheJiaoSheJiaoDaRenIcons) do
			for j = 1,table.getn(g_SheJiaoSheJiaoDaRenIcons[i]) do
				g_SheJiaoSheJiaoDaRenIcons[i][j]:Hide()
			end
		end
		for i=1,table.getn(g_SheJiaoDaRenGitf) do
			for j=1,table.getn(g_SheJiaoDaRenGitf[i]) do
				local theAction = DataPool:CreateActionItemForShow(g_SheJiaoDaRenGitf[i][j].GiftItemID, g_SheJiaoDaRenGitf[i][j].num)
				if theAction:GetID() ~= 0 then
					g_SheJiaoSheJiaoDaRenIcons[i][j]:SetActionItem(theAction:GetID());
					g_SheJiaoSheJiaoDaRenIcons[i][j]:Show();
				end
			end
		end
	end
end
function XinShouNew_SheJiaoInit()
	if(g_bInitSheJiao == 1) then
		return 
	end
	g_bInitSheJiao = 1
	g_SheJiaoButtons[1] = XinShouNew_SheJiaoDaRen_RewardFrame_JieHun_Button
	g_SheJiaoButtons[2] = XinShouNew_SheJiaoDaRen_RewardFrame_JieBai_Button
	g_SheJiaoButtons[3] = XinShouNew_SheJiaoDaRen_RewardFrame_BaiShi_Button
	g_SheJiaoButtons[4] = XinShouNew_SheJiaoDaRen_RewardFrame_ShouTu_Button
	g_SheJiaoButtons[5] = XinShouNew_SheJiaoDaRen_RewardFrame_BangHui_Button
	
	g_SheJiaoButtonKongs[1] = XinShouNew_SheJiaoDaRen_RewardFrame_JieHun_kong
	g_SheJiaoButtonKongs[2] = XinShouNew_SheJiaoDaRen_RewardFrame_JieBai_kong
	g_SheJiaoButtonKongs[3] = XinShouNew_SheJiaoDaRen_RewardFrame_BaiShi_kong
	g_SheJiaoButtonKongs[4] = XinShouNew_SheJiaoDaRen_RewardFrame_ShouTu_kong
	g_SheJiaoButtonKongs[5] = XinShouNew_SheJiaoDaRen_RewardFrame_BangHui_kong

	
	g_SheJiaoButtonDisbles[1] = XinShouNew_SheJiaoDaRen_RewardFrame_JieHun_Disable
	g_SheJiaoButtonDisbles[2] = XinShouNew_SheJiaoDaRen_RewardFrame_JieBai_Disable
	g_SheJiaoButtonDisbles[3] = XinShouNew_SheJiaoDaRen_RewardFrame_BaiShi_Disable
	g_SheJiaoButtonDisbles[4] = XinShouNew_SheJiaoDaRen_RewardFrame_ShouTu_Disable
	g_SheJiaoButtonDisbles[5] = XinShouNew_SheJiaoDaRen_RewardFrame_BangHui_Disable
	
	--thuyªt minh mµt chút này cái nút ðµng bÑc tranh, hi®n tÕi vô ích, phía trß¾c có làm, sau lÕi bày ra công nång c¤p xØ lý, xmlkhông sØa, cho nên c¥n m¾i b¡t ð¥u hoá che d¤u
	g_SheJiaoButtonAima[1] = XinShouNew_SheJiaoDaRen_RewardFrame_JieHun_Ani
	g_SheJiaoButtonAima[2] = XinShouNew_SheJiaoDaRen_RewardFrame_JieBai_Ani
	g_SheJiaoButtonAima[3] = XinShouNew_SheJiaoDaRen_RewardFrame_BaiShi_Ani
	g_SheJiaoButtonAima[4] = XinShouNew_SheJiaoDaRen_RewardFrame_ShouTu_Ani
	g_SheJiaoButtonAima[5] = XinShouNew_SheJiaoDaRen_RewardFrame_BangHui_Ani
	--thß·ng cho ðÕo cø ICON
	g_SheJiaoSheJiaoDaRenIcons = 
	{
		{XinShouNew_SheJiaoDaRen_RewardFrame_JieHun_Icon1,XinShouNew_SheJiaoDaRen_RewardFrame_JieHun_Icon2,XinShouNew_SheJiaoDaRen_RewardFrame_JieHun_Icon3,XinShouNew_SheJiaoDaRen_RewardFrame_JieHun_Icon4},
		{XinShouNew_SheJiaoDaRen_RewardFrame_JieBai_Icon1,XinShouNew_SheJiaoDaRen_RewardFrame_JieBai_Icon2,XinShouNew_SheJiaoDaRen_RewardFrame_JieBai_Icon3,XinShouNew_SheJiaoDaRen_RewardFrame_JieBai_Icon4},
		{XinShouNew_SheJiaoDaRen_RewardFrame_BaiShi_Icon1,XinShouNew_SheJiaoDaRen_RewardFrame_BaiShi_Icon2,XinShouNew_SheJiaoDaRen_RewardFrame_BaiShi_Icon3,XinShouNew_SheJiaoDaRen_RewardFrame_BaiShi_Icon4},
		{XinShouNew_SheJiaoDaRen_RewardFrame_ShouTu_Icon1,XinShouNew_SheJiaoDaRen_RewardFrame_ShouTu_Icon2,XinShouNew_SheJiaoDaRen_RewardFrame_ShouTu_Icon3,XinShouNew_SheJiaoDaRen_RewardFrame_ShouTu_Icon4},
		{XinShouNew_SheJiaoDaRen_RewardFrame_BangHui_Icon1,XinShouNew_SheJiaoDaRen_RewardFrame_BangHui_Icon2,XinShouNew_SheJiaoDaRen_RewardFrame_BangHui_Icon3,XinShouNew_SheJiaoDaRen_RewardFrame_BangHui_Icon4},
	}

end
--lînh thß·ng cái nút ði¬m ðánh  1 kªt hôn   2 kªt bái  3 bái sß  4 thu ð° ð®  5 gia nh§p bang hµi
function XinShouNew_SheJiao_ClickRward(nIndex)
	local curTime = OSAPI:GetTickCount()
	--cái nút ði¬m ðánh t¥n su¤t hÕn chª
	if(curTime - g_SheJiaoLastClick < 1000) then
		return
	end
	g_SheJiaoLastClick = curTime
	Clear_XSCRIPT()
	Set_XSCRIPT_Function_Name("GetReward")
	Set_XSCRIPT_ScriptID(892687)
	Set_XSCRIPT_Parameter(0,nIndex)
	Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

function XinShouNew_OnAnimaOver(nIndex)
	--g_SheJiaoButtons[nIndex]:Hide()
	--g_SheJiaoButtonAima[nIndex]:Hide()
	--g_SheJiaoButtonKongs[nIndex]:Show()
	--local strFun = string.format("XinShouNew_OnAnimaOver(%d)",nIndex)
	--KillTimer(strFun)
end
--hß¾ng phøc vø khí thïnh c¥u s¯ li®u
function XinShouNew_SheJiaoRequest()
	Clear_XSCRIPT()
	Set_XSCRIPT_Function_Name("UpDateInfo")
	Set_XSCRIPT_ScriptID(892687)
	Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
function XinShouNew_SheJiaoGetTime()
	local eEndTime = DataPool:GetPlayerMission_DataRound(340)
	local deEndYear = math.floor(eEndTime/1000000)
	local deEndMon = math.mod(math.floor(eEndTime/10000),100)
	local deEndDay = math.mod(math.floor(eEndTime/100),100)
	local deEndHour = math.mod(eEndTime,100)
	
	return deEndYear,deEndMon,deEndDay,deEndHour
end
function XinShouNew_SheJiaoDaRen_ClickDisble(nIndex)
	local strTips = "#{XSJNH_180111_170}"
	local strTips1 = ""
	local year,month,day,hour = XinShouNew_SheJiaoGetTime()
	if(1 == nIndex) then
		strTips = "#{XSJNH_180111_170}"
		strTips1 = ScriptGlobal_Format("#{XSJNH_180111_171}",year,month,day,hour)
	elseif (2 == nIndex) then
		strTips = "#{XSJNH_180111_176}"
		strTips1 = ScriptGlobal_Format("#{XSJNH_180111_177}",year,month,day,hour)
	elseif (3 == nIndex) then
		strTips = "#{XSJNH_180111_182}"
		strTips1 = ScriptGlobal_Format("#{XSJNH_180111_183}",year,month,day,hour)
	elseif (4 == nIndex) then
		strTips = "#{XSJNH_180111_188}"
		strTips1 = ScriptGlobal_Format("#{XSJNH_180111_189}",year,month,day,hour)
	elseif (5 == nIndex) then
		strTips = "#{XSJNH_180111_194}"
		strTips1 = ScriptGlobal_Format("#{XSJNH_180111_195}",year,month,day,hour)
	end
	PushDebugMessage(strTips)
	PushDebugMessage(strTips1)
end
--============================================================

--=======================Tân hãy Thiên Long d¡t tay ði ========================================
--bi¬u hi®n cØa s±
function XinShouNew_SheJiaoNew_Show()
	XinShouNew_SheJiaoNew_Request()
	g_SheJiaoNewCurPage = 0
	g_SheJiaoNewActionCurAchieveId = 0
	XinShouNew_FreshTopButtonTips()
	XinShouNew_SheJiaoNew_SwitchPage(1)
end

function XinShouNew_SheJiaoNew_Request()
	Clear_XSCRIPT()
	Set_XSCRIPT_Function_Name("UpdateDataClient")
	Set_XSCRIPT_ScriptID(892753)
	Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function XinShouNew_FreshTopButtonTips()
	for i=1,table.getn(g_SheJiaoNewPageButtons) do
		local bShowTips = 0
		for j=1,table.getn(g_SheJiaoNew_PageHasAchieves[i]) do
			
			local nAchieve = g_SheJiaoNew_PageHasAchieves[i][j]
			local bLock = XinShouNew_SheJiaoNew_EventCheck(g_SheJiaoNew_AhieveIdData[nAchieve].EventId)
			if(XinShouNew_SheJiaoNew_GetAhieveState(nAchieve) == 1 and bLock == 1) then
				bShowTips = 1
			end			
		end
		if(bShowTips == 1) then
			g_SheJiaoNewPageButtons[i].btntips:Show()
		else
			g_SheJiaoNewPageButtons[i].btntips:Hide()
		end
	end
end

function XinShouNew_SheJiaoNew_UpdateData()
	local nCount = Get_XParam_INT(0)
	for i=1,nCount do
		g_SheJiaoNew_AhieveDataPool[i] = Get_XParam_INT(i)
	end
	g_SheJiaoNew_RewardData = Get_XParam_INT(nCount + 1)
	g_SheJiaoNew_CreateTime = Get_XParam_INT(nCount + 2)
	-- local nPage = g_SheJiaoNewCurPage
	-- g_SheJiaoNewCurPage = 0
	XinShouNew_FreshTopButtonTips()
	XinShouNew_SheJiaoNew_SwitchPage(g_SheJiaoNewCurPage)
end

function XinShouNew_SheJiaoNew_SwitchPage(nIndex)
	-- if(g_SheJiaoNewCurPage == nIndex) then
		-- return
	-- end
	local nPages = table.getn(g_SheJiaoNewPages)
	if(nIndex >=1 and nIndex <= nPages)then
		for i=1,nPages do
			g_SheJiaoNewPages[i]:Hide()
		end
		g_SheJiaoNewPageButtons[nIndex].btn:SetCheck(1)
		g_SheJiaoNewPages[nIndex]:Show()
		XinShouNew_SheJiaoNew_FreshPage(nIndex)
	end
end

function XinShouNew_SheJiaoNew_FreshPage(nIndex)
	if(g_SheJiaoNewActionCurAchieveId <= 0 or g_SheJiaoNewCurPage ~= nIndex) then
		g_SheJiaoNewActionCurAchieveId = XinShouNew_SheJiaoNew_GetDefaultAhieveId(nIndex)
	end
	if(g_SheJiaoNewActionCurAchieveId == nil or g_SheJiaoNewActionCurAchieveId <= 0) then
		return
	end
	g_SheJiaoNewCurPage = nIndex
	XinShouNew_SheJiaoNew_FreshProcess()
	XinShouNew_SheJiaoNew_SwitchAcieve(g_SheJiaoNewActionCurAchieveId)
end

function XinShouNew_SheJiaoNew_GetDefaultAhieveId(nIndex)
	local nDefault1 = -1
	local nDefault2 = -1
	local nDefault3 = -1
	local nButtonMax = 7
	for i=1,table.getn(g_SheJiaoNew_PageHasAchieves[nIndex]) do
		local nAchieveId = g_SheJiaoNew_PageHasAchieves[nIndex][i]
		local nState = XinShouNew_SheJiaoNew_GetAhieveState(nAchieveId)
		local bLock = XinShouNew_SheJiaoNew_EventCheck(g_SheJiaoNew_AhieveIdData[nAchieveId].EventId)
		if(bLock == 1 and i<= nButtonMax) then
			if(nState == 0 and nDefault1 == -1) then
				nDefault1 = g_SheJiaoNew_PageHasAchieves[nIndex][i]
			end
			if(nState == 1 and nDefault2 == -1 ) then
				nDefault2 = g_SheJiaoNew_PageHasAchieves[nIndex][i]
			end
			nDefault3 = g_SheJiaoNew_PageHasAchieves[nIndex][i]
		end
	end
	if(nDefault1 ~= -1) then
		return nDefault1
	end
	if(nDefault2 ~= -1) then
		return nDefault2
	end
	if(nDefault3 ~= -1) then
		return nDefault3
	end
	return g_SheJiaoNew_PageHasAchieves[nIndex][1]
end

function XinShouNew_SheJiaoNew_FreshButtonList()
	local ButtonList = g_SheJiaoNew_PageButtonList[g_SheJiaoNewCurPage]
	if(ButtonList == nil) then
		return
	end
	for i=1,table.getn(ButtonList) do
		local nAchieveId = ButtonList[i].AchieveId
		local EventId = g_SheJiaoNew_AhieveIdData[nAchieveId].EventId
		local nRet = XinShouNew_SheJiaoNew_EventCheck(EventId)
		if(nRet == 1) then
			if(ButtonList[i].text ~= nil) then
				ButtonList[i].text:SetText(g_SheJiaoNew_AhieveIdData[nAchieveId].szNameDic)
				ButtonList[i].text:Show()
			end
			local state = XinShouNew_SheJiaoNew_GetAhieveState(nAchieveId)
			if(ButtonList[i].Tips ~= nil) then
				if(state == 1) then
					ButtonList[i].Tips:Show()
				else
					ButtonList[i].Tips:Hide()
				end
			end
			if(ButtonList[i].ToolTip ~= nil) then
				ButtonList[i].ToolTip:Hide()
			end
			if(ButtonList[i].rewardbtn ~= nil) then
				if(state == 2) then
					ButtonList[i].rewardbtn:Disable()
					ButtonList[i].rewardbtn:SetText("#{TLXS_180427_181}")
				else
					ButtonList[i].rewardbtn:Enable()
					ButtonList[i].rewardbtn:SetText("#{TLXS_180427_182}")
				end
			end
			if(ButtonList[i].btn ~= nil) then
				ButtonList[i].btn:Enable()
				if(g_SheJiaoNewActionCurAchieveId ~= nAchieveId) then
					ButtonList[i].btn:SetCheck(0)
				else
					ButtonList[i].btn:SetCheck(1)
				end
			end
			if(ButtonList[i].DisbleText ~= nil) then
				ButtonList[i].DisbleText:Hide()
			end
		else
			local szUnlock = g_SheJiaoNew_AhieveIdData[nAchieveId].unlockDic
			if(g_SheJiaoNew_AhieveIdData[nAchieveId].unlockdicparam ~= nil) then
				szUnlock = ScriptGlobal_Format(szUnlock,g_SheJiaoNew_AhieveIdData[nAchieveId].unlockdicparam)
			end
			if(ButtonList[i].text ~= nil) then
				ButtonList[i].text:SetText(szUnlock)
			end
			if(ButtonList[i].Tips ~= nil) then
				ButtonList[i].Tips:Hide()
			end
			if(ButtonList[i].btn ~= nil) then
				ButtonList[i].btn:Disable()
				ButtonList[i].btn:SetCheck(0)
			end
			if(ButtonList[i].DisbleText ~= nil) then
				ButtonList[i].DisbleText:Show()
				if(ButtonList[i].text ~= nil) then
					ButtonList[i].text:Hide()
				end
				ButtonList[i].DisbleText:SetText(g_SheJiaoNew_AhieveIdData[nAchieveId].szNameDic)
			end
			if(ButtonList[i].rewardbtn ~= nil) then
				ButtonList[i].rewardbtn:Enable()
				ButtonList[i].rewardbtn:SetText("#{TLXS_180427_182}")
			end
			if(ButtonList[i].ToolTip ~= nil) then
				ButtonList[i].ToolTip:Show()
			end
		end
	end
end

function XinShouNew_SheJiaoNew_FreshProcess()
	local ProcessList = g_SheJiaoNew_ProcessList[g_SheJiaoNewCurPage]
	if(ProcessList == nil) then
		return
	end
	local EventId = g_SheJiaoNew_ProcessList[g_SheJiaoNewCurPage].EventId
	local nCurValue = XinShouNew_SheJiaoNew_GetEventDataById(EventId)
	g_SheJiaoNew_ProcessList[g_SheJiaoNewCurPage].ValueText:SetText(ScriptGlobal_Format(ProcessList.szDesc,nCurValue))
	for i=1,table.getn(ProcessList.List) do
		local object = ProcessList.List[i]
		local RewardList = g_SheJiaoNew_AhieveIdData[object.AhieveId].RewardList
		local nNeedValue = g_SheJiaoNew_AhieveIdData[object.AhieveId].NeedValue
		if(RewardList ~= nil) then
			local theAction = DataPool:CreateActionItemForShow(RewardList.Id, RewardList.Count)
			if theAction:GetID() ~= 0 then
				object.GiftAction:SetActionItem(theAction:GetID())
			end
		end
		local nState = XinShouNew_SheJiaoNew_GetAhieveState(object.AhieveId)
		if(nState == 2) then
			object.Mark:Show()
		else
			object.Mark:Hide()
		end
		if(nState == 1) then
			object.Tips:Show()
		else
			object.Tips:Hide()
		end
		object.NumText:SetText("#cfff263"..tostring(nNeedValue))
	end
end

function XinShouNew_SheJiaoNew_SwitchAcieve(AchieveID)
	local GiftActions = g_SheJiaoNew_GiftActions[g_SheJiaoNewCurPage]
	if(GiftActions == nil) then
		return
	end
	if(g_SheJiaoNew_AhieveIdData[AchieveID] == nil) then
		return
	end
	if(XinShouNew_SheJiaoNew_EventCheck(g_SheJiaoNew_AhieveIdData[AchieveID].EventId) == 0) then
		return
	end
	local RewardList = g_SheJiaoNew_AhieveIdData[AchieveID].RewardList
	if(RewardList == nil) then
		return
	end
	g_SheJiaoNewActionCurAchieveId = AchieveID
	local nAchieveData = XinShouNew_SheJiaoNew_GetEventDataById(g_SheJiaoNew_AhieveIdData[AchieveID].EventId)
	local nState = XinShouNew_SheJiaoNew_GetAhieveState(AchieveID)
	local szDebug = g_SheJiaoNew_AhieveIdData[AchieveID].Desc
	local szTitle = g_SheJiaoNew_AhieveIdData[AchieveID].szTitleName
	if(AchieveID == 4) then
		local nPos = XinShouNew_SheJiaoNew_GetEventDataById(20)
		if(g_SheJiaoNew_RandPosTips[nPos] ~= nil) then
			szDebug = ScriptGlobal_Format(szDebug,g_SheJiaoNew_RandPosTips[nPos])
		end
	end
	if(GiftActions.Title ~= nil and szTitle ~= nil) then
		GiftActions.Title:SetText(szTitle)
	end
	if(GiftActions.DescText ~= nil) then
		GiftActions.DescText:SetText(szDebug)
	end
	if(GiftActions.ValueText ~= nil) then
		local szColor = "#cff0000"
		if(AchieveID == 3) then
			nAchieveData = 100
			if(nState == 0) then
				nAchieveData = DataPool:GetPlayerMission_DataRound(1229)
			end
			
			if(nAchieveData >= 100) then
				--GiftActions.ValueText:Hide()
				GiftActions.ValueText:SetText("#{TLXS_180427_183}")
			else
				--GiftActions.ValueText:Show()
				GiftActions.ValueText:SetText(szColor..nAchieveData.."#cfff263".."/100")
			end
		else
			
			if(nAchieveData >= g_SheJiaoNew_AhieveIdData[AchieveID].NeedValue) then
				--GiftActions.ValueText:Hide()
				GiftActions.ValueText:SetText("#{TLXS_180427_183}")
			else
				--GiftActions.ValueText:Show()
				GiftActions.ValueText:SetText(szColor..nAchieveData.."#cfff263".."/"..g_SheJiaoNew_AhieveIdData[AchieveID].NeedValue)
			end
		end
	end
	if(GiftActions.helpbtn ~= nil) then
		GiftActions.helpbtn:Show()
	end
	local theAction = DataPool:CreateActionItemForShow(RewardList.Id, RewardList.Count)
	if theAction:GetID() ~= 0 then
		GiftActions.GiftAction:SetActionItem(theAction:GetID())
	end
	if(GiftActions.Mark ~= nil) then
		if(nState == 2) then
			GiftActions.Mark:Show()
		else
			GiftActions.Mark:Hide()
		end
	end
	local nYear,nMonth,nDay,nHour = XinShouNew_SheJiaoGetTime()
	if(GiftActions.TimeTips ~= nil) then
		GiftActions.TimeTips:SetText(ScriptGlobal_Format("#{TLXS_180427_161}",nYear,nMonth,nDay))
	end
	if(GiftActions.TimeToolTips ~= nil and GiftActions.ToolTipValue ~= nil) then
		GiftActions.TimeToolTips:SetToolTip(ScriptGlobal_Format(GiftActions.ToolTipValue,nYear,nMonth,nDay))
	end
	XinShouNew_SheJiaoNew_FreshButtonList()
end
--ði¬m ðánh trúng gian actionlînh thß·ng
function XinShouNew_SheJiaoNew_PageActionClick()
	XinShouNew_SheJiaoNew_ProcessActionClick(g_SheJiaoNewActionCurAchieveId)
end
--ði¬m ðánh phía dß¾i mµt loÕt actionlînh thß·ng
function XinShouNew_SheJiaoNew_ProcessActionClick(AchieveId)
	if(AchieveId == nil or AchieveId <= 0) then
		return
	end
	if(g_SheJiaoNew_AhieveIdData[AchieveId] == nil) then
		return
	end
	local state = XinShouNew_SheJiaoNew_GetAhieveState(AchieveId)
	if(state == 1) then
		--hß¾ng phøc vø khí thïnh c¥u lînh thß·ng
		if (IsInTServer() == 1) then
			PushDebugMessage("#{BHKF_140909_327}")
			return
		end		
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "GetReward" ); 	-- ??????
			Set_XSCRIPT_ScriptID( 892753 );				-- ????
			Set_XSCRIPT_Parameter( 0, AchieveId );		-- ???
			Set_XSCRIPT_ParamCount( 1 );				-- ????
		Send_XSCRIPT()
		return
	elseif(state == 0) then
		local szTips = g_SheJiaoNew_AhieveIdData[AchieveId].szUnReward
		PushDebugMessage(szTips)
	elseif(state == 2) then
		PushDebugMessage("#{TLXS_180427_51}")
	end
end

function XinShouNew_SheJiaoNew_HelpClick(nIndex)
	if(nIndex == 1)then
		PushEvent("SHOW_SHEJAO2018_HELP","#{TLXS_180427_160}")
	else
		PushEvent("SHOW_SHEJAO2018_HELP","#{TLXS_180427_179}")
	end
end

function XinShouNew_SheJiaoNew_Init()
	g_SheJiaoNewPages[1] = XinShouNew_SheJiaoFrame_Page1
	g_SheJiaoNewPages[2] = XinShouNew_SheJiaoFrame_Page2
	g_SheJiaoNewPages[3] = XinShouNew_SheJiaoFrame_Page3
	g_SheJiaoNewPages[4] = XinShouNew_SheJiaoFrame_Page4
	g_SheJiaoNewPages[5] = XinShouNew_SheJiaoFrame_Page5
	
	g_SheJiaoNewPageButtons[1] = {btn=XinShouNew_SheJiaoFrame_Button01,btntips=XinShouNew_SheJiaoFrame_Button01tips}
	g_SheJiaoNewPageButtons[2] = {btn=XinShouNew_SheJiaoFrame_Button02,btntips=XinShouNew_SheJiaoFrame_Button02tips}
	g_SheJiaoNewPageButtons[3] = {btn=XinShouNew_SheJiaoFrame_Button03,btntips=XinShouNew_SheJiaoFrame_Button03tips}
	g_SheJiaoNewPageButtons[4] = {btn=XinShouNew_SheJiaoFrame_Button04,btntips=XinShouNew_SheJiaoFrame_Button04tips}
	g_SheJiaoNewPageButtons[5] = {btn=XinShouNew_SheJiaoFrame_Button05,btntips=XinShouNew_SheJiaoFrame_Button05tips}
	
	g_SheJiaoNew_GiftActions[1] = {TimeTips=XinShouNew_SheJiaoFrame_Page1_EveryMissionInfo2,Mark=XinShouNew_SheJiaoFrame_Page1_MissionGiftMark,GiftAction = XinShouNew_SheJiaoFrame_Page1_MissionGift,Title=XinShouNew_SheJiaoFrame_Page1_EveryMissionText,DescText = XinShouNew_SheJiaoFrame_Page1_EveryMissionInfo,ValueText=XinShouNew_SheJiaoFrame_Page1_EveryMissionTimes,helpbtn=XinShouNew_SheJiaoFrame_Page1_EveryMission_Help}
	g_SheJiaoNew_GiftActions[2] = {TimeTips=XinShouNew_SheJiaoFrame_Page2_EveryMissionInfo2,Mark=XinShouNew_SheJiaoFrame_Page2_EveryMissionGiftMark,GiftAction = XinShouNew_SheJiaoFrame_Page2_EveryMissionGift,Title=XinShouNew_SheJiaoFrame_Page2_EveryMissionText,DescText = XinShouNew_SheJiaoFrame_Page2_EveryMissionInfo,ValueText=XinShouNew_SheJiaoFrame_Page2_EveryMissionTimes,helpbtn=XinShouNew_SheJiaoFrame_Page2_EveryMission_Help,}
	g_SheJiaoNew_GiftActions[3] = {TimeToolTips=XinShouNew_SheJiaoFrame_Page3_EveryMissionButton,ToolTipValue="#{TLXS_180427_47}",GiftAction = XinShouNew_SheJiaoFrame_Page3_EveryMissionGift}
	g_SheJiaoNew_GiftActions[4] = {TimeToolTips=XinShouNew_SheJiaoFrame_Page4_EveryMissionButton,ToolTipValue="#{TLXS_180427_49}",GiftAction = XinShouNew_SheJiaoFrame_Page4_EveryMissionGift}
	g_SheJiaoNew_GiftActions[5] = {TimeToolTips=XinShouNew_SheJiaoFrame_Page5_EveryMissionButton,ToolTipValue="#{TLXS_180427_48}",GiftAction = XinShouNew_SheJiaoFrame_Page5_EveryMissionGift}

	g_SheJiaoNew_PageButtonList[1] = {
										[1] = {btn=XinShouNew_SheJiaoFrame_Page1_Mission1,ToolTip=XinShouNew_SheJiaoFrame_Page1_Mission1Warning,Tips=XinShouNew_SheJiaoFrame_Page1_Mission1tips,text=XinShouNew_SheJiaoFrame_Page1_Mission1Text,AchieveId=1,DisbleText=XinShouNew_SheJiaoFrame_Page1_Mission1Text2,},
										[2] = {btn=XinShouNew_SheJiaoFrame_Page1_Mission2,ToolTip=XinShouNew_SheJiaoFrame_Page1_Mission2Warning,Tips=XinShouNew_SheJiaoFrame_Page1_Mission2tips,text=XinShouNew_SheJiaoFrame_Page1_Mission2Text,AchieveId=2,DisbleText=XinShouNew_SheJiaoFrame_Page1_Mission2Text2,},
										[3] = {btn=XinShouNew_SheJiaoFrame_Page1_Mission3,ToolTip=XinShouNew_SheJiaoFrame_Page1_Mission3Warning,Tips=XinShouNew_SheJiaoFrame_Page1_Mission3tips,text=XinShouNew_SheJiaoFrame_Page1_Mission3Text,AchieveId=3,DisbleText=XinShouNew_SheJiaoFrame_Page1_Mission3Text2,},
										[4] = {btn=XinShouNew_SheJiaoFrame_Page1_Mission4,ToolTip=XinShouNew_SheJiaoFrame_Page1_Mission4Warning,Tips=XinShouNew_SheJiaoFrame_Page1_Mission4tips,text=XinShouNew_SheJiaoFrame_Page1_Mission4Text,AchieveId=4,DisbleText=XinShouNew_SheJiaoFrame_Page1_Mission4Text2,},
										[5] = {btn=XinShouNew_SheJiaoFrame_Page1_Mission5,ToolTip=XinShouNew_SheJiaoFrame_Page1_Mission5Warning,Tips=XinShouNew_SheJiaoFrame_Page1_Mission5tips,text=XinShouNew_SheJiaoFrame_Page1_Mission5Text,AchieveId=5,DisbleText=XinShouNew_SheJiaoFrame_Page1_Mission5Text2,},
										[6] = {btn=XinShouNew_SheJiaoFrame_Page1_Mission6,ToolTip=XinShouNew_SheJiaoFrame_Page1_Mission6Warning,Tips=XinShouNew_SheJiaoFrame_Page1_Mission6tips,text=XinShouNew_SheJiaoFrame_Page1_Mission6Text,AchieveId=6,DisbleText=XinShouNew_SheJiaoFrame_Page1_Mission6Text2,},
										[7] = {btn=XinShouNew_SheJiaoFrame_Page1_Mission7,ToolTip=XinShouNew_SheJiaoFrame_Page1_Mission7Warning,Tips=XinShouNew_SheJiaoFrame_Page1_Mission7tips,text=XinShouNew_SheJiaoFrame_Page1_Mission7Text,AchieveId=7,DisbleText=XinShouNew_SheJiaoFrame_Page1_Mission7Text2,},
									 }
	g_SheJiaoNew_PageButtonList[2] = {
										[1] = {btn=XinShouNew_SheJiaoFrame_Page2_Mission1,ToolTip=XinShouNew_SheJiaoFrame_Page2_Mission1Warning,Tips=XinShouNew_SheJiaoFrame_Page2_Mission1tips,text=XinShouNew_SheJiaoFrame_Page2_Mission1Text,AchieveId=11},
										[2] = {btn=XinShouNew_SheJiaoFrame_Page2_Mission2,ToolTip=XinShouNew_SheJiaoFrame_Page2_Mission2Warning,Tips=XinShouNew_SheJiaoFrame_Page2_Mission2tips,text=XinShouNew_SheJiaoFrame_Page2_Mission2Text,AchieveId=12},
										[3] = {btn=XinShouNew_SheJiaoFrame_Page2_Mission3,ToolTip=XinShouNew_SheJiaoFrame_Page2_Mission3Warning,Tips=XinShouNew_SheJiaoFrame_Page2_Mission3tips,text=XinShouNew_SheJiaoFrame_Page2_Mission3Text,AchieveId=13},
										[4] = {btn=XinShouNew_SheJiaoFrame_Page2_Mission4,ToolTip=XinShouNew_SheJiaoFrame_Page2_Mission4Warning,Tips=XinShouNew_SheJiaoFrame_Page2_Mission4tips,text=XinShouNew_SheJiaoFrame_Page2_Mission4Text,AchieveId=14},
										[5] = {btn=XinShouNew_SheJiaoFrame_Page2_Mission5,ToolTip=XinShouNew_SheJiaoFrame_Page2_Mission5Warning,Tips=XinShouNew_SheJiaoFrame_Page2_Mission5tips,text=XinShouNew_SheJiaoFrame_Page2_Mission5Text,AchieveId=15},
										[6] = {btn=XinShouNew_SheJiaoFrame_Page2_Mission6,ToolTip=XinShouNew_SheJiaoFrame_Page2_Mission6Warning,Tips=XinShouNew_SheJiaoFrame_Page2_Mission6tips,text=XinShouNew_SheJiaoFrame_Page2_Mission6Text,AchieveId=16},
										[7] = {btn=XinShouNew_SheJiaoFrame_Page2_Mission7,ToolTip=XinShouNew_SheJiaoFrame_Page2_Mission7Warning,Tips=XinShouNew_SheJiaoFrame_Page2_Mission7tips,text=XinShouNew_SheJiaoFrame_Page2_Mission7Text,AchieveId=17},
									 }
	g_SheJiaoNew_PageButtonList[3] = {
										[1] = {rewardbtn=XinShouNew_SheJiaoFrame_Page3_EveryMissionButton,AchieveId=22},
									 }
	g_SheJiaoNew_PageButtonList[4] = {
										[1] = {rewardbtn=XinShouNew_SheJiaoFrame_Page4_EveryMissionButton,AchieveId=23},
									 }
	g_SheJiaoNew_PageButtonList[5] = {
										[1] = {rewardbtn=XinShouNew_SheJiaoFrame_Page5_EveryMissionButton,AchieveId=24},
									 }
	
	
	g_SheJiaoNew_ProcessList[1] = {ValueText = XinShouNew_SheJiaoFrame_Page1_TotalNumber,EventId = 8,szDesc="#{TLXS_180427_105}",
									List={
									[1] = {AhieveId=8,GiftAction=XinShouNew_SheJiaoFrame_Page1_Gift1,Mark=XinShouNew_SheJiaoFrame_Page1_Gift1Mark,NumText=XinShouNew_SheJiaoFrame_Page1_Number1,Tips=XinShouNew_SheJiaoFrame_Page1_Gift1tips,},
									[2] = {AhieveId=9,GiftAction=XinShouNew_SheJiaoFrame_Page1_Gift2,Mark=XinShouNew_SheJiaoFrame_Page1_Gift2Mark,NumText=XinShouNew_SheJiaoFrame_Page1_Number2,Tips=XinShouNew_SheJiaoFrame_Page1_Gift2tips,},
									[3] = {AhieveId=10,GiftAction=XinShouNew_SheJiaoFrame_Page1_Gift3,Mark=XinShouNew_SheJiaoFrame_Page1_Gift3Mark,NumText=XinShouNew_SheJiaoFrame_Page1_Number3,Tips=XinShouNew_SheJiaoFrame_Page1_Gift3tips,},
										 }
								  }
	g_SheJiaoNew_ProcessList[2] = {ValueText = XinShouNew_SheJiaoFrame_Page2_TotalNumber,EventId = 16,szDesc="#{TLXS_180427_106}",
									List={
									[1] = {AhieveId=18,GiftAction=XinShouNew_SheJiaoFrame_Page2_Gift1,Mark=XinShouNew_SheJiaoFrame_Page2_Gift1Mark,NumText=XinShouNew_SheJiaoFrame_Page2_Number1,Tips=XinShouNew_SheJiaoFrame_Page2_Gift1tips,},
									[2] = {AhieveId=19,GiftAction=XinShouNew_SheJiaoFrame_Page2_Gift2,Mark=XinShouNew_SheJiaoFrame_Page2_Gift2Mark,NumText=XinShouNew_SheJiaoFrame_Page2_Number2,Tips=XinShouNew_SheJiaoFrame_Page2_Gift2tips,},
									[3] = {AhieveId=20,GiftAction=XinShouNew_SheJiaoFrame_Page2_Gift3,Mark=XinShouNew_SheJiaoFrame_Page2_Gift3Mark,NumText=XinShouNew_SheJiaoFrame_Page2_Number3,Tips=XinShouNew_SheJiaoFrame_Page2_Gift3tips,},
									[4] = {AhieveId=21,GiftAction=XinShouNew_SheJiaoFrame_Page2_Gift4,Mark=XinShouNew_SheJiaoFrame_Page2_Gift4Mark,NumText=XinShouNew_SheJiaoFrame_Page2_Number4,Tips=XinShouNew_SheJiaoFrame_Page2_Gift4tips,},
										 }
								  }
end
--ki¬m tra ðo lß¶ng sñ ki®n hay không giäi khóa 0  chßa giäi khóa  1giäi  khóa
function XinShouNew_SheJiaoNew_EventCheck(EventId)
	--kªt hôn sñ ki®n, mµt ngày giäi khóa mµt cái
	if(EventId >=2 and EventId <= 7) then
		local UnLockDay = XinShouNew_SheJiaoNew_GetEventDataById(g_SheJiaoNew_MarryUnkLockDayBit)
		if(UnLockDay + 1 < EventId) then
			return 0
		end
	end
	-- if(EventId >=1 and EventId <= 8) then
		-- local nRet,_guid = Friend:Lua_GetSpouseGuid()
		-- if(nRet == 0) then
			-- return 2
		-- end
	-- end
	--bang hµi hoàn thành ti«n mµt cái nhi®m vø m¾i có th¬ giäi khóa sau mµt cái
	if(EventId >= 10 and EventId <= 15) then
		local LastEvent = EventId - 1
		local nValue = XinShouNew_SheJiaoNew_GetEventDataById(LastEvent)
		if(nValue < g_SheJiaoNew_EventId2Data[LastEvent].MaxValue) then
			return 0
		end
	end
	-- if(EventId >= 10 and EventId <= 16) then
		-- local guildID, clanID = DataPool:GetGuildClanID()
		-- if(guildID < 0) then
			-- return 2
		-- end
	-- end
	return 1
end
--thu hoÕch thành tñu trÕng thái  0 chßa xong thành  1 ðã hoàn thành  2 ðã lînh thß·ng
function XinShouNew_SheJiaoNew_GetAhieveState(AhieveId)
	local EventId = g_SheJiaoNew_AhieveIdData[AhieveId].EventId
	if(EventId == nil) then
		return 0
	end

	local nCur = XinShouNew_SheJiaoNew_GetEventDataById(EventId)
	if(nCur >= g_SheJiaoNew_AhieveIdData[AhieveId].NeedValue) then
		if(XinShouNew_SheJiaoNew_RewardBitGet(AhieveId) == 1) then
			return 2
		end
		return 1
	end
	return 0
end

--cån cÑ sñ ki®n IDphân tích g£p chuy®n không may ki®n s¯ li®u
function XinShouNew_SheJiaoNew_GetEventDataById(nId)
	if(nId == nil or g_SheJiaoNew_EventId2Data[nId] == nil) then
		return
	end
	local nStart = g_SheJiaoNew_EventId2Data[nId].Start
	local nLen = g_SheJiaoNew_EventId2Data[nId].Len
	local nIndex = math.floor(nStart / 32) + 1
	--xØ lý khoa MDs¯ li®u
	local nNum = math.mod(nStart ,32)
	local nRetValue = 0
	local nRetValueLen = 0
	local nMaxClycle = 99 --???????
	while(1) do
		if(nIndex >= nMaxClycle) then
			return
		end
		if(g_SheJiaoNew_AhieveDataPool[nIndex] == nil) then
			return
		end
		local nEnd = nNum + nLen
		if(nEnd > 32) then
			nEnd = 32
		end
		local nSize = nEnd - nNum
		local nData = g_SheJiaoNew_AhieveDataPool[nIndex]
		local nRet,nValue = GetBitValueInUINT(nData,nNum,nSize)
		nRet,nRetValue = SetBitValueInUINT(nRetValue,nRetValueLen,nSize,nValue)
		nLen = nLen - nSize
		nRetValueLen = nRetValueLen + nSize
		nNum = 0
		nIndex = nIndex + 1
		if(nLen <= 0) then
			return nRetValue
		end
	end
end

--thß·ng cho lînh d¤u hi®u v¸ thu hoÕch hàm s¯
function XinShouNew_SheJiaoNew_RewardBitGet(nBit)
	if(nBit < 1 or nBit > 31) then
		return 0
	end
	local Data = g_SheJiaoNew_RewardData
	local bRet,state = GetBitValueInUINT(Data,nBit,1)
	return state
end

--=============================================================================

function XinShouNew_OnCheckMe()
	if g_lastDay == -1 or  g_lastMaiDian == -1 then
		return
	end

	local nHaoXiaIndex = Lua_GetHaoXiaIndexChange(g_lastDay,g_lastMaiDian);
	local viewPos = 0;

	for i,v in ipairs(g_nContentButton) do

		if (i-1) == nHaoXiaIndex then
			v:SetBarButtonSelected(true)
			viewPos = i - 1
		else
			v:SetBarButtonSelected(false)
		end
	end
	XinShouNew_Heroes_RoadList:SetVertScrollbarPosition(80.0*viewPos)
	g_lastDay = -1
	g_lastMaiDian = -1
end

function XinShouNew_OnCheckRed(nDayGap)

	for idx=0,6 do
		if idx > (nDayGap - 1) then
			continue
		end
		local bCheckRed = 0	
		local Num = Lua_GetMaiDianNumByDay(idx)
		for i = 0,Num-1 do
			local MaiDianValue = 0

			local BounsFlag = 0
			local nChangeIndex = Lua_GetHaoXiaIndex(idx,i)
			BounsFlag = DataPool:Lua_GetHaoXiaRoadFlag(idx,nChangeIndex)
			local nSpecKaJi89 = Player : GetData("SPECKAJI89") 
			local Desc,TargetNum,BounsNum,Isspecial,Image1,Image2,nType,param0,param1,param2 = Lua_GetXinShouHeroesRoadInfo(idx,nChangeIndex)
			if idx == 6 and nChangeIndex == 0 and (nSpecKaJi89 == 1 or nSpecKaJi89 == 2) then
				Desc = "#{BJKJ_220701_18}"
				TargetNum = 89 
			end
			if Isspecial == 0 then
				MaiDianValue = DataPool:Lua_GetHaoXiaRoad(idx,nChangeIndex)
			elseif Isspecial == 1 then
				if g_XinShouNew_Heroes_Road_2023 ~= 1 then 
					MaiDianValue = Player:GetData("EQUIPSCOREHH");
				end
				
			end

			if MaiDianValue < TargetNum then
			elseif BounsFlag == 0 then
				bCheckRed = 1
			elseif BounsFlag == 1 then
			end

		end	
		
		local ii = idx+1
		if bCheckRed == 1 then
			g_HaoXialuRed[ii]:Show()
		else
			g_HaoXialuRed[ii]:Hide()
		end	
	end

	



end


function XinShouNew_Supe_TeQuanShop_Clicked()
	if 1 == 1 then
		return
	end
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenShop" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 998401 );				-- ????
		Set_XSCRIPT_Parameter( 0, 1 );				-- ???
		Set_XSCRIPT_ParamCount( 1 );				-- ????
	Send_XSCRIPT()
end

--**********************************
--giang h° may m¡n tinh begin
--**********************************
function XinShouNew_LuckyDraw2023_Init()
	g_XinShouNew_LuckStar2_Action1[1] = XinShouNew_LuckStar2_Frame3_Bk_Icon1
	g_XinShouNew_LuckStar2_Action1[2] = XinShouNew_LuckStar2_Frame3_Bk_Icon2
	g_XinShouNew_LuckStar2_Action1[3] = XinShouNew_LuckStar2_Frame3_Bk_Icon3
	
	g_XinShouNew_LuckStar2_Action1_Image[1] = XinShouNew_LuckStar2_Frame3_Bk_Icon1Tips
	g_XinShouNew_LuckStar2_Action1_Image[2] = XinShouNew_LuckStar2_Frame3_Bk_Icon2Tips
	g_XinShouNew_LuckStar2_Action1_Image[3] = XinShouNew_LuckStar2_Frame3_Bk_Icon3Tips
	
	g_XinShouNew_LuckStar2_Action1_Xin[1] = XinShouNew_LuckStar2_Frame3_Bk_Icon1_Xin
	g_XinShouNew_LuckStar2_Action1_Xin[2] = XinShouNew_LuckStar2_Frame3_Bk_Icon2_Xin
	g_XinShouNew_LuckStar2_Action1_Xin[3] = XinShouNew_LuckStar2_Frame3_Bk_Icon3_Xin
	
	g_XinShouNew_LuckStar2_Action2[1] = XinShouNew_LuckStar2_Frame3_Bk2_Icon1
	g_XinShouNew_LuckStar2_Action2[2] = XinShouNew_LuckStar2_Frame3_Bk2_Icon2
	g_XinShouNew_LuckStar2_Action2[3] = XinShouNew_LuckStar2_Frame3_Bk2_Icon3
	g_XinShouNew_LuckStar2_Action2[4] = XinShouNew_LuckStar2_Frame3_Bk2_Icon4
	g_XinShouNew_LuckStar2_Action2[5] = XinShouNew_LuckStar2_Frame3_Bk2_Icon5
	g_XinShouNew_LuckStar2_Action2[6] = XinShouNew_LuckStar2_Frame3_Bk2_Icon6
	g_XinShouNew_LuckStar2_Action2[7] = XinShouNew_LuckStar2_Frame3_Bk2_Icon7
	
	g_XinShouNew_LuckStar2_Action2_Image[1] = XinShouNew_LuckStar2_Frame3_Bk2_Icon1Tips
	g_XinShouNew_LuckStar2_Action2_Image[2] = XinShouNew_LuckStar2_Frame3_Bk2_Icon2Tips
	g_XinShouNew_LuckStar2_Action2_Image[3] = XinShouNew_LuckStar2_Frame3_Bk2_Icon3Tips
	g_XinShouNew_LuckStar2_Action2_Image[4] = XinShouNew_LuckStar2_Frame3_Bk2_Icon4Tips
	g_XinShouNew_LuckStar2_Action2_Image[5] = XinShouNew_LuckStar2_Frame3_Bk2_Icon5Tips
	g_XinShouNew_LuckStar2_Action2_Image[6] = XinShouNew_LuckStar2_Frame3_Bk2_Icon6Tips
	g_XinShouNew_LuckStar2_Action2_Image[7] = XinShouNew_LuckStar2_Frame3_Bk2_Icon7Tips
	
	g_XinShouNew_LuckStar2_Action2_Xin[1] = XinShouNew_LuckStar2_Frame3_Bk2_Icon1_Xin
	g_XinShouNew_LuckStar2_Action2_Xin[2] = XinShouNew_LuckStar2_Frame3_Bk2_Icon2_Xin
	g_XinShouNew_LuckStar2_Action2_Xin[3] = XinShouNew_LuckStar2_Frame3_Bk2_Icon3_Xin
	g_XinShouNew_LuckStar2_Action2_Xin[4] = XinShouNew_LuckStar2_Frame3_Bk2_Icon4_Xin
	g_XinShouNew_LuckStar2_Action2_Xin[5] = XinShouNew_LuckStar2_Frame3_Bk2_Icon5_Xin
	g_XinShouNew_LuckStar2_Action2_Xin[6] = XinShouNew_LuckStar2_Frame3_Bk2_Icon6_Xin
	g_XinShouNew_LuckStar2_Action2_Xin[7] = XinShouNew_LuckStar2_Frame3_Bk2_Icon7_Xin
	
end

function XinShouNew_LuckyDraw2023_Show()
	XinShouNew_LuckyDraw2023_UpdateInfo();
 	XinShouNew_LuckyDraw2023_FlushWindow();
end
--**********************************
-- thïnh c¥u ð±i m¾i BtntrÕng thái
--**********************************
function XinShouNew_LuckyDraw2023_UpdateInfo() 
	-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateUI" ); 	
		Set_XSCRIPT_ScriptID( 998413 );				
		Set_XSCRIPT_ParamCount( 0 );		
	Send_XSCRIPT() 
end

function XinShouNew_LuckyDraw2023_FlushWindow() 
	
	--· tuyªn khi dài
	if g_NewLuckyDraw_TodayOnlineTime >= g_NewLuckyDraw_NeedTime[3] and g_NewLuckyDraw_TodayPoint >= 150 then
		XinShouNew_LuckStar2_Time:SetText("#{XSJNH_230209_24}")
	else
		local onlineTime = ""
		local nHour = math.floor(g_NewLuckyDraw_TodayOnlineTime/60)
		local nMinute = math.mod(g_NewLuckyDraw_TodayOnlineTime, 60)
		if nHour > 0 then	
			onlineTime = nHour.." gi¶ "..nMinute.." phút"
		else	
			onlineTime = nMinute.." phút"
		end
		XinShouNew_LuckStar2_Time:SetText(ScriptGlobal_Format( "#{XSJNH_230209_23}", onlineTime))
	end

	g_NewLuckyDraw_TodayPoint = DataPool:GetDataEx("TODAYACTIVEPOINT")
	XinShouNew_LuckStar2_Activitytext:SetText(ScriptGlobal_Format( "#{XSJNH_230209_22}", g_NewLuckyDraw_TodayPoint))
	
	for i = 1, 3 do

		g_XinShouNew_LuckStar2_Action1[i]:Show()
		g_XinShouNew_LuckStar2_Action1_Image[i]:Hide()
		g_XinShouNew_LuckStar2_Action1_Xin[i]:Hide()
		if g_NewLuckyDraw_Flag[i] == 1 then--???
			g_XinShouNew_LuckStar2_Action1[i]:Hide()
			g_XinShouNew_LuckStar2_Action1_Xin[i]:Show()
		else
			--khä lînh
			if g_NewLuckyDraw_TodayPoint >= 150 and g_NewLuckyDraw_TodayOnlineTime >= g_NewLuckyDraw_NeedTime[i] and g_NewLuckyDraw_Flag[i] == 0 then
				g_XinShouNew_LuckStar2_Action1_Image[i]:Show()
			end
		end
	end
	
	--ðánh d¤u s¯ l¥n
	XinShouNew_LuckStar2_Info:SetText(ScriptGlobal_Format( "#{XSJNH_230209_25}", g_NewLuckyDraw_SignCount))
	for i = 1, 7 do
		--local itemAction = DataPool:CreateBindActionItemForShow(g_NewLuckyDraw_LJPrize[i].itemId, g_NewLuckyDraw_LJPrize[i].num)
		--if itemAction:GetID() ~= 0 then
		--	g_XinShouNew_LuckStar2_Action2[i]:SetActionItem(itemAction:GetID())
		--end
		g_XinShouNew_LuckStar2_Action2[i]:Show()
		g_XinShouNew_LuckStar2_Action2_Image[i]:Hide()
		g_XinShouNew_LuckStar2_Action2_Xin[i]:Hide()
		if g_NewLuckyDraw_LJ_Flag[i] == 1 then --???
			g_XinShouNew_LuckStar2_Action2[i]:Hide()
			g_XinShouNew_LuckStar2_Action2_Xin[i]:Show()
		else
			--khä lînh
			if g_NewLuckyDraw_SignCount >= g_NewLuckyDraw_TotalCount[i] and g_NewLuckyDraw_LJ_Flag[i] == 0 then
				g_XinShouNew_LuckStar2_Action2_Image[i]:Show()
			end
		end
	end
end

function XinShouNew_LuckyDraw2023_DoSign(index) 
		-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForLuckyDraw2023" ); 	
		Set_XSCRIPT_ScriptID( 998413 );	
		Set_XSCRIPT_Parameter( 0, index );			
		Set_XSCRIPT_ParamCount( 1 );		
	Send_XSCRIPT() 
end

function XinShouNew_LuckyDraw2023_GetLJPrize(index) 
		-- ch¤p hành k¸ch bän g¯c
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetLJPrize" ); 	
		Set_XSCRIPT_ScriptID( 998413 );	
		Set_XSCRIPT_Parameter( 0, index );			
		Set_XSCRIPT_ParamCount( 1 );		
	Send_XSCRIPT() 
end
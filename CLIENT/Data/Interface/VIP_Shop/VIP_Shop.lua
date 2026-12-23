--VIPð£c quy«n công nång m£t biên

local g_VIP_Shop_Frame_UnifiedPosition

local g_VIP_ShopList = {}		--???????
local g_VIP_ShopNum = 8 --local g_VIP_ShopNum = 7 --test by yuanpeilong

local g_VIP_ShopMaxNum = 20		--???????
local g_VIP_Shop_Check = nil;

local g_VIP_ShopBKWindow = {}
local g_VIP_ShopBKIcon = {}		--????????
local g_VIP_ShopBKList = {}		--????????
local g_VIP_ShopBKId = {		--???????????ID
	0,0,0,0,0,0,0,0,
}

--VIPcu¯i nåm H°i quy trong bäo kh¯ hÕp  Start
local g_VIP_StartDay = 20250101
local g_VIP_EndDay = 20250131
--VIPcu¯i nåm H°i quy trong bäo kh¯ hÕp  End

--VIPNiên trung H°i quy trong bäo kh¯ hÕp  Start
local g_VIP_StartDay_M = 20250801
local g_VIP_EndDay_M = 20250831
--VIPNiên trung H°i quy trong bäo kh¯ hÕp  End

--viplînh thß·ng công nång thiªt kª -2014-YPL
local g_2014_vip_List = {
[1] = 5091,
[2] = 5092,
}

local g_VIP_Start = 20181102
local g_VIP_End = 20181202

local g_2017_vip_show = 0

local g_RPIU = {}
local g_VipFunc_2_RPIU = {

	[3] = 4 ,
	[5] = 5 ,
	[6] = 6 ,
	[12] = 7,
	[4] = 8,
	[17] = 30,
	[22] = 29,

}
local g_VipValue = {
	--n½i này là VIPquy«n hÕn bi¬u, chú ý ð°ng phøc vø ðoan ð°ng bµ
	[0]={1,2,5,10,8,6,7,9,11,4,3},
	[1]={1,2,5,10,8,6,7,9,11,4,3},
	[2]={1,2,5,10,8,6,7,9,11,4,3},
	[3]={1,2,5,10,8,6,7,9,11,4,3},
	[4]={1,2,5,10,8,6,7,9,11,4,3},
	[5]={1,2,5,10,8,6,7,9,11,4,3},
	[6]={1,2,5,10,8,6,7,9,11,4,3},
	[7]={1,2,5,10,8,6,7,9,11,4,3},
	[8]={1,2,5,10,8,6,7,9,11,4,3},
	[9]={1,2,5,10,8,6,7,9,11,4,3},
}																		
local g_Max_Vip_Level = 9
local g_VIP_ShopImageList = {	--???????12?
	"set:TaskTools15 image:TaskTools15_8",		--??????
	"set:TaskTools15 image:TaskTools15_7",		--????
	"set:TaskTools15 image:TaskTools15_12",		--??????
	"set:TaskTools15 image:TaskTools15_14",		--??????
	"set:TaskTools15 image:TaskTools15_11",		--???????
	"set:TaskTools15 image:TaskTools15_4",		--??????
	----------ta là phân cách tuyªn ----------
	"set:TaskTools15 image:TaskTools15_9",					--??????
	"set:CircularTaskTool28 image:CircularTaskTool28_16",	--?????????
	"set:TaskTools15 image:TaskTools15_5",					--??????
	"set:TaskTools15 image:TaskTools15_6",					--????
	"set:CircularTaskTool28 image:CircularTaskTool28_15",	--????????????
	"set:TaskTools15 image:TaskTools15_13",					--???????
	--------------------------------------------
	"set:TaskTools15 image:TaskTools15_16",				--????
	"",													--??????????
	"" ,               								 	--??????????
	"",   --??????
	"set:CircularTaskTool57 image:CircularTaskTool57_2",  --????????
	"set:TaskTools17 image:TaskTools17_2",  --??????
	"set:TaskTools17 image:TaskTools17_4",  --vip??????-2014-YPL
	"set:TaskTools17 image:TaskTools17_13", --???
	"set:TaskTools17 image:TaskTools17_15", --2015 VIP????? By YuanPeiLong --????????????????bug
	"set:CircularTaskTool109 image:CircularTaskTool109_9",  --????????
}

local g_VIP_ShopToolTips = {	--???tooltips
	"M· Ti®m Trân Thú m÷i lúc m÷i n½i ð¬ mua bán ðÕo cø.",
	"M· Ngân Hàng m÷i lúc m÷i n½i ð¬ c¤t giæ v§t ph¦m.",
	"Nh¤p ð¬ nh§n gói bi¬u cäm riêng cüa VIP.",
	"Nh¤p ð¬ nh§n th¶i trang riêng cüa VIP.",
	"Nh¤p ð¬ nh§n ðÕo cø thß·ng h¢ng tu¥n.",
	"Nh¤p ð¬ nh§n ðÕo cø truy«n t¯ng cä nhóm: Thu¤n Änh Phù.",
	----------ta là phân cách tuyªn ----------
	"SØa trang b¸, th¥n khí, võ h°n m÷i lúc m÷i n½i.",--7??VIPTQ_120221_22
	"Tång s¯ l¥n có th¬ sØa cüa trang b¸ m÷i lúc m÷i n½i.",
	"SØa th¥n khí m÷i lúc m÷i n½i.",
	"M· tü qu¥n áo m÷i lúc m÷i n½i.",
	"Ðóng/m· th¶i gian nhân ðôi kinh nghi®m m÷i lúc m÷i n½i.",
	"Nh§n gói ðµng tác ðôi riêng cüa VIP.",
	-------------------------
	"M· Kho Trân Thú m÷i lúc m÷i n½i ð¬ c¤t giæ trân thú.",
	"",
	"",
	"",
	"#{VIPBS_131125_03}",
	"Kéo dài tu±i th÷ võ h°n m÷i lúc m÷i n½i.",
	"#{VLQJL_140910_4}",	--vip??????-2014-YPL
	"Quän lý ngoÕi hình nhân v§t m÷i lúc m÷i n½i.", --???
	"Chuy¬n bäo thÕch, cß¶ng hóa, ðiêu vån, tinh thông và c¤p thång linh sang trang b¸ khác m÷i lúc m÷i n½i.", --2015 VIP????? By YuanPeiLong
	"#{NZHK_200622_04}", -- ??????
}

local g_VIP_ShopInfo = {
	--type: 1, mau l© công nång; 2, ðÕo cø thß·ng cho công nång; 3, trò ch½i công nång
	--flag: Type=1 khi: 1, ¤n s¯ l¥n Ðích; 0, vô hÕn thÑ. Type=2 khi: TÕm th¶i vô døng ðªn, vô tình nghîa. Type=3 khi: 0, vô hÕn thÑ; 1, ¤n s¯ l¥n!
	--[0]  có s¯ l¥n hÕn chª, vô døng hoàn  [1]  vô s¯ l¥n hÕn chª   [2]  có s¯ l¥n hÕn chª, dùng xong r°i  [4]c¦n  dùng cho ðÕo cø lînh, tö vë chßa kích hoÕt

	{type=1,flag=1, [0]="#{VIPTQ_110908_52}"	, [1]="#{VIPTQ_170508_05}"	, [2]="#{VIPTQ_110908_53}"	,[3]="#{XFVIP_120516_03}",[4]="" },	--?????? 1
	{type=1,flag=1, [0]="#{VIPTQ_110908_54}"	, [1]="#{VIPTQ_170509_01}"	, [2]="#{VIPTQ_110908_55}"	,[3]="#{XFVIP_120516_04}",[4]="" },	--???? 2
	{type=2,flag=0, [0]="#{VIPTQ_110908_58}"	, [1]=""				   	, [2]="#{VIPTQ_110908_59}"	,[3]="#{XFVIP_120516_14}",[4]="#{VIPTQ_160630_5}" },	--?????? 3
	{type=2,flag=0, [0]="#{VIPTQ_110908_60}"	, [1]=""				   	, [2]="#{VIPTQ_110908_61}"	,[3]="#{XFVIP_120516_15}",[4]="#{VIPTQ_160630_3}" },	--?????? 4
	{type=2,flag=0, [0]="#{VIPTQ_110908_62}"	, [1]=""				   	, [2]="#{VIPTQ_110908_63}"	,[3]="#{XFVIP_120516_17}",[4]="#{VIPTQ_160630_7}" },	--??????? 5
	{type=2,flag=0, [0]="#{VIPTQ_110908_56}"	, [1]=""			   	   	, [2]="#{VIPTQ_110908_57}"	,[3]="#{XFVIP_120516_13}",[4]="#{VIPTQ_160630_4}" },	--?????? 6
	{type=1,flag=1, [0]="#{VIPTQ3_120517_58}"	, [1]="#{VIPTQ_120221_28}"	, [2]="#{VIPTQ3_120517_59}"	,[3]="#{XFVIP_120516_06}",[4]="" },	--?????? 7
	{type=1,flag=1, [0]="#{VIPTQ3_120517_60}"	, [1]="#{VIPTQ_120221_29}"	, [2]="#{VIPTQ3_120517_61}"	,[3]="#{XFVIP_120516_07}",[4]="" },	--????????? 8
	{type=1,flag=1, [0]="#{VIPTQ_120221_30}"	, [1]="#{VIPTQ_170508_06}"	, [2]="#{VIPTQ_120221_31}"	,[3]="#{XFVIP_120516_05}",[4]="" },	--?????? 9
	{type=1,flag=0, [0]=""					 	, [1]="#{VIPTQ_120221_32}"	, [2]="#{VIPTQ_120221_32}"	,[3]="#{XFVIP_120516_08}",[4]="" },	--???? 10
	{type=1,flag=0, [0]=""					 	, [1]="#{VIPTQ_120221_33}"	, [2]="#{VIPTQ_120221_33}"	,[3]="#{XFVIP_120516_09}",[4]="" },	--???????? 11
	{type=2,flag=0, [0]="#{VIPTQ_120221_34}"	, [1]=""                  	, [2]="#{VIPTQ_120221_35}"	,[3]="#{XFVIP_120516_16}",[4]="#{VIPTQ_160630_6}" },	--??????? 12
	{type=1,flag=1, [0]="#{VIPTQ3_120517_21}"	, [1]="#{VIPTQ3_120517_20}"	, [2]="#{VIPTQ3_120517_43}"	,[3]="#{XFVIP_120516_10}",[4]="" },	--?????? 13
	{type=3,flag=1, [0]="#{VIPTQ3_120517_24}"	, [1]="#{VIPTQ3_120517_23}"	, [2]="#{VIPTQ3_120517_24}"	,[3]="#{XFVIP_120516_19}",[4]="" },	--?????????? 14
	{type=3,flag=0, [0]="#{VIPTQ3_120517_26}"	, [1]="#{VIPTQ3_120517_25}"	, [2]="#{VIPTQ3_120517_26}"	,[3]="#{XFVIP_120516_20}",[4]="" },	--?????????? 15
	{type=1,flag=0, [0]=""	, [1]="#{VIP_FT_121109_05}"	, [2]="#{VIP_FT_121109_05}"	,[3]="#{VIP_FT_121109_06}",[4]="" },	-- ???????? 16
	{type=2,flag=0, [0]=""	, [1]="#{VIP_FT_121109_05}"	, [2]="#{VIP_FT_121109_05}"	,[3]="#{VIP_FT_121109_06}",[4]="" },	-- VIP???? 17
	{type=1,flag=1, [0]="#{VIPWH_140707_06}"	, [1]="#{VIPWH_140707_08}"	, [2]="#{VIPWH_140707_07}"	,[3]="#{VIPWH_140707_09}",[4]="" },	-- ?????? 18
	{type=2,flag=0, [0]=""	, [1]=""	, [2]=""	,[3]="",[4]="" },	--vip??????-2014-YPL
	{type=1,flag=0, [0]=""	, [1]="#{GXHDZ_141121_111}"	, [2]=""	,[3]="#{GXHDZ_141121_112}",[4]="" },	--???
	{type=1,flag=0, [0]=""	, [1]="#{VIPZY_141216_13}"	, [2]=""	,[3]="",[4]="" },	--2015 VIP????? By YuanPeiLong
	{type=2,flag=0, [0]=""	, [1]="#{VIP_FT_121109_05}"	, [2]="#{VIP_FT_121109_05}"	,[3]="#{VIP_FT_121109_06}",[4]="" },	-- VIP???? 22
}

local g_itemtimes = {
	[1] = "", [2] = "", [3] = "", [4] = "",	[5] = "", [6] = "10", [7] = "15", [8] = "20", [9] = "30",
}

local g_VipPrizeTwelve = {	--?????
	[1] = "", [2] = "", [3] = "", [4] = "",	[5] = "", [6] = "", [7] = "7", [8] = "15", [9] = "30",
}
--thiªt trí kinh ði¬n hãy sØ døng VIPð° tiêu t§p hþp
local g_VIP_Image = {	--VIP??
	[0] = "set:CommonFrame19 image:VIPLevel_0",
	[1] = "set:CommonFrame19 image:VIPLevel_1",
	[2] = "set:CommonFrame19 image:VIPLevel_2",
	[3] = "set:CommonFrame19 image:VIPLevel_3",
	[4] = "set:CommonFrame19 image:VIPLevel_4",
	[5] = "set:CommonFrame19 image:VIPLevel_5",
	[6] = "set:CommonFrame19 image:VIPLevel_6",
	[7] = "set:CommonFrame19 image:VIPLevel_7",
	[8] = "set:CommonFrame19 image:VIPLevel_8",
	[9] = "set:CommonFrame19 image:VIPLevel_9",
--	[10] = "set:CommonFrame19 image:VIPLevel_10",
--	[11] = "set:CommonFrame19 image:VIPLevel_11",
--	[12] = "set:CommonFrame19 image:VIPLevel_12",
--	[13] = "set:CommonFrame19 image:VIPLevel_13",
--	[14] = "set:CommonFrame19 image:VIPLevel_14",
--	[15] = "set:CommonFrame19 image:VIPLevel_15",
--	[16] = "set:CommonFrame19 image:VIPLevel_16",
--	[17] = "set:CommonFrame19 image:VIPLevel_17",
--	[18] = "set:CommonFrame19 image:VIPLevel_18",
--	[19] = "set:CommonFrame19 image:VIPLevel_19",
--	[20] = "set:CommonFrame19 image:VIPLevel_20",
}

local g_BnPos = {}

local g_VipText = {
	[1] = "#{VIPTQ3_120517_49}" ,
	[2] = "#{VIPTQ3_120517_50}",
	[3] = "#{VIPTQ3_120517_51}",
	[4] = "#{VIPTQ3_120517_52}",
	[5] = "#{VIPTQ3_120517_53}",
	[6] = "#{VIPTQ3_120517_54}",
	[7] = "#{VIPTQ3_120517_55}",
	[8] = "#{VIPTQ3_120517_56}",
	[9] = "#{VIPTQ3_120517_57}",


}

local g_nContentButton = {} --2015 VIP????? By YuanPeiLong

function VIP_Shop_PreLoad()
	this:RegisterEvent("OPEN_VIP_SHOP")			--????
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--???????
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("OPEN_VIP_NEXTLEVEL")
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_REDPOINT_IN_UI")
	this:RegisterEvent("FRESH_VIP_SHOP")
	this:RegisterEvent("UNIT_LEVEL");				-- ??   
	this:RegisterEvent("UPDATE_VIP_INFO");				--     
end

function VIP_Shop_OnLoad()
	

	g_VIP_Shop_Frame_UnifiedPosition = VIP_Shop_Frame:GetProperty("UnifiedPosition")

	g_VIP_ShopList[1] = VIP_Shop_Button01
	g_VIP_ShopList[2] = VIP_Shop_Button02
	g_VIP_ShopList[3] = VIP_Shop_Button03
	g_VIP_ShopList[4] = VIP_Shop_Button04
	g_VIP_ShopList[5] = VIP_Shop_Button05
	g_VIP_ShopList[6] = VIP_Shop_Button06
	g_VIP_ShopList[7] = VIP_Shop_ButtonOnlineGM
	g_VIP_ShopList[8] = VIP_Shop_ButtonZhuanshuGM --test by yuanpeilong

	for i = 1, table.getn(g_VIP_ShopList) do
		g_VIP_ShopList[i]:SetCheck(0)
	end

	g_VIP_ShopBKWindow[1] = VIP_Shop_BK1
	g_VIP_ShopBKWindow[2] = VIP_Shop_BK2
	g_VIP_ShopBKWindow[3] = VIP_Shop_BK3
	g_VIP_ShopBKWindow[4] = VIP_Shop_BK4
	g_VIP_ShopBKWindow[5] = VIP_Shop_BK5
	g_VIP_ShopBKWindow[6] = VIP_Shop_BK6
	g_VIP_ShopBKWindow[7] = VIP_Shop_BK7
	g_VIP_ShopBKWindow[8] = VIP_Shop_BK8
	g_VIP_ShopBKWindow[9] = VIP_Shop_BK9
	g_VIP_ShopBKWindow[10] = VIP_Shop_BK10
	g_VIP_ShopBKWindow[11] = VIP_Shop_BK11 --2015 VIP????? By YuanPeiLong

	g_VIP_ShopBKIcon[1] = VIP_Shop_BK1_Back
	g_VIP_ShopBKIcon[2] = VIP_Shop_BK2_Back
	g_VIP_ShopBKIcon[3] = VIP_Shop_BK3_Back
	g_VIP_ShopBKIcon[4] = VIP_Shop_BK4_Back
	g_VIP_ShopBKIcon[5] = VIP_Shop_BK5_Back
	g_VIP_ShopBKIcon[6] = VIP_Shop_BK6_Back
	g_VIP_ShopBKIcon[7] = VIP_Shop_BK7_Back
	g_VIP_ShopBKIcon[8] = VIP_Shop_BK8_Back
	g_VIP_ShopBKIcon[9] = VIP_Shop_BK9_Back
	g_VIP_ShopBKIcon[10] = VIP_Shop_BK10_Back
	g_VIP_ShopBKIcon[11] = VIP_Shop_BK11_Back --2015 VIP????? By YuanPeiLong

	g_VIP_ShopBKList[1] = VIP_Shop_BK1_Button
	g_VIP_ShopBKList[2] = VIP_Shop_BK2_Button
	g_VIP_ShopBKList[3] = VIP_Shop_BK3_Button
	g_VIP_ShopBKList[4] = VIP_Shop_BK4_Button
	g_VIP_ShopBKList[5] = VIP_Shop_BK5_Button
	g_VIP_ShopBKList[6] = VIP_Shop_BK6_Button
	g_VIP_ShopBKList[7] = VIP_Shop_BK7_Button
	g_VIP_ShopBKList[8] = VIP_Shop_BK8_Button
	g_VIP_ShopBKList[9] = VIP_Shop_BK9_Button
	g_VIP_ShopBKList[10] = VIP_Shop_BK10_Button
	g_VIP_ShopBKList[11] = VIP_Shop_BK11_Button --2015 VIP????? By YuanPeiLong

	g_BnPos[1] = g_VIP_ShopList[1]:GetProperty("UnifiedPosition")
	g_BnPos[2] = g_VIP_ShopList[2]:GetProperty("UnifiedPosition")
	g_BnPos[3] = g_VIP_ShopList[3]:GetProperty("UnifiedPosition")
	g_BnPos[4] = g_VIP_ShopList[4]:GetProperty("UnifiedPosition")
	g_BnPos[5] = g_VIP_ShopList[5]:GetProperty("UnifiedPosition")
	g_BnPos[6] = g_VIP_ShopList[6]:GetProperty("UnifiedPosition")
	g_BnPos[7] = g_VIP_ShopList[8]:GetProperty("UnifiedPosition") --test by yuanpeilong
	
	g_RPIU[1] = VIP_Shop_BK1_Buttontips
	g_RPIU[2] = VIP_Shop_BK2_Buttontips
	g_RPIU[3] = VIP_Shop_BK3_Buttontips
	g_RPIU[4] = VIP_Shop_BK4_Buttontips
	g_RPIU[5] = VIP_Shop_BK5_Buttontips
	g_RPIU[6] = VIP_Shop_BK6_Buttontips
	g_RPIU[7] = VIP_Shop_BK7_Buttontips
	g_RPIU[8] = VIP_Shop_BK8_Buttontips
	g_RPIU[9] = VIP_Shop_BK9_Buttontips
	g_RPIU[10] = VIP_Shop_BK10_Buttontips
	g_RPIU[11] = VIP_Shop_BK11_Buttontips
	g_RPIU[12] = VIP_Shop_ButtonZhuanshuGM_tips --test by yuanpeilong
end

function VIP_Shop_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 1000000017) then
		--if (KVKInterface:IsInKVKServer() == 1) then
		--	return
		--end
		if ( IsWindowShow( "VIP_Shop" ) == true ) then
			this:Hide();
			return
		end
		
		g_VIP_Shop_Check = nil;
		
		-- --Tá Khai m£t biên th¶i ði¬m, ði thu hoÕch món ð° ch½i hay không có th¬ lînh giang h° nghîa sî túi g¤m
		-- local today = DataPool : GetServerDayTime()
		-- if today >= g_VIP_Start and today <= g_VIP_End then
			-- Clear_XSCRIPT()
				-- Set_XSCRIPT_Function_Name("CheckIsInPrizeList")
				-- Set_XSCRIPT_ScriptID(889644)
				-- Set_XSCRIPT_ParamCount(0)
		  -- Send_XSCRIPT()
		-- end

		if tonumber(arg0) >= 1 then	--?????VIP???
			local nChkIdx = tonumber(arg1);
			if nChkIdx == nil then
				nChkIdx = 1;
			end
			VIP_Shop_Init()
			g_VIP_ShopList[nChkIdx]:SetCheck(1)
			this:Show()
			VIP_Shop_UpdateBnPos()
			VIP_Shop_UpdateShop(nChkIdx)

			if IsWindowShow("Bank") then
				CloseWindow("Bank", true)
			end
			if IsWindowShow("Shop") then
				CloseWindow("Shop", true)
			end
			if IsWindowShow("DressBoxFrame") then
				CloseWindow("DressBoxFrame", true)
			end
			if IsWindowShow("BieYeBank") then
				CloseWindow("BieYeBank", true)
			end
			if IsWindowShow("DuanWu_JiFenShop") then
				CloseWindow("DuanWu_JiFenShop", true)
			end
			if IsWindowShow("BieYeFurnitureBank") then
				PushEvent( "BIEYE_OPEN_MINI" );
			end
		end
		
	elseif ( event == "FRESH_VIP_SHOP" ) then
		local nLastCheck = tonumber(arg0);
		if g_VIP_ShopList[nLastCheck] ~= nil then
			--VIP_Shop_UpdateShop(nLastCheck)
			g_VIP_ShopList[nLastCheck]:SetCheck(1)
		end

	elseif ( event == "OPEN_VIP_NEXTLEVEL" ) then
		if ( IsWindowShow( "VIP_Shop" ) == true ) then
			this:Hide();
			return
		end

		VIP_Shop_Init()
		VIP_Shop_UpdateShop( 5 );

		for i=1, table.getn(g_VIP_ShopList) do --test by yuanpeilong for i = 1, 7 do
			g_VIP_ShopList[ i ] : Hide();
		end
		g_VIP_ShopList[ 5 ] : Show();
		g_VIP_ShopList[ 5 ] : SetCheck( 1 );
		g_VIP_ShopList[ 5 ] : SetProperty( "UnifiedPosition",g_BnPos[ 1 ] );
		this:Show();

	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		VIP_Shop_Frame_On_ResetPos()

	elseif (event == "ADJEST_UI_POS") then
		VIP_Shop_Frame_On_ResetPos()

	elseif ( event == "UI_COMMAND" ) then
		local nRet = tonumber( arg0 )
		if nRet == 20131231 and Get_XParam_INT(0) == 0 then
			this:Hide();
		end

		if nRet == 89105702 then
			this:Hide();
			return
		end
		
		if nRet == 810208171 then
			this:Hide();
			return
		end
		
		if nRet == 20170706 then
			if Get_XParam_INT(0) == 0 then 
				g_2017_vip_show = 0
			else
				g_2017_vip_show = 1
			end
			
		end
	elseif event == "UPDATE_REDPOINT_IN_UI" then
		if this:IsVisible() then
			if VIP_Shop_Button02:GetCheck() == 1 then
				VIP_Shop_UpdateRedPointInUI(2)
			else
				VIP_Shop_UpdateRedPointInUI(-1)
			end
		end
	elseif event == "UNIT_LEVEL" then
		local nLevel = Player:GetLevel();
		if nLevel >= 15 then
			Lua_ShowQuickEnter(2,1)
		end
	elseif event == "UPDATE_VIP_INFO" then
		local nAccVipLevel = GetAccVipLevel();
		if nAccVipLevel >= 1 then
			Lua_ShowQuickEnter(2,1)
		end
	end
end

--m£t biên m¾i b¡t ð¥u hoá
function VIP_Shop_Init()
	local str = ScriptGlobal_Format("#{VIPTQ_110908_09}", tostring(GetAccVipLevel()))
	VIP_Shop_Text:SetText(str.."#{VIPTQ3_120517_02}")

	for i = 1, table.getn(g_VIP_ShopBKIcon) do
		g_VIP_ShopBKIcon[i]:SetProperty("Image", "")
		g_VIP_ShopBKIcon[i]:Hide()
	end
	for i = 1, table.getn(g_VIP_ShopBKList) do
		g_VIP_ShopBKList[i]:SetText("")
		g_VIP_ShopBKList[i]:Disable()
		g_VIP_ShopBKList[i]:Hide()
	end
	for i = 1, table.getn(g_VIP_ShopBKWindow) do
		g_VIP_ShopBKWindow[i]:Hide()
	end
	for i = 1, table.getn(g_RPIU) do
		g_RPIU[i]:Hide()
	end
	
	VIP_Shop_Client4:Hide()

	VIP_Shop_Text1:Hide()
	VIP_Shop_Lace1:Hide()
	VIP_Shop_ClientGM:Hide()
	VIP_Shop_VIP_Nextleveldis:Hide()
	VIP_Shop_VIP_Nextlevel:Hide()
	VIP_Shop_ZhuanshuGM_Text2:Hide() --test by yuanpeilong
	VIP_Shop_ZhuanshuGM:Hide() --test by yuanpeilong
end

--2015 VIP tùy thân di công nång  By YuanPeiLong
function VIP_Shop_YPL_Init()
	--TLBB_VIPShopYPL_Button:Enable()
	TLBB_VIPShopYPL_Button:CleanAllElement("VIP_Shop")
	TLBB_VIPShopYPL_Button:Show()
	VIP_Shop_AddItem()
	
	TLBB_VIPShopYPL_Button:Flash()

	TLBB_VIPShopYPL_Button:SetElementsInView(1)		
	
	--VIP_Shop_AddOneItem()
	--VIP_Shop_YPLButtonShow()
end

--bên trái lan cái nút hß·ng Ñng ån kh¾p
function VIP_Shop_UpdateShop(num)
	if num < 1 or num > g_VIP_ShopNum then
		return
	end
	
	local nLastCheck = g_VIP_Shop_Check;
	g_VIP_Shop_Check = num;

	local strTemp = ""
	local strid = ""
	if num == 1 then	--??????
		VIP_Shop_Init()
		TLBB_VIPShopYPL_Button:Hide()--2015 VIP????? By YuanPeiLong
		local nAccLevel = GetAccVipLevel()
		local idx = 1
		for i = 1, g_VIP_ShopMaxNum do
			local funcId, funcType = DataPool:GetVipInfoByIdx(i-1,nAccLevel)

			if funcType and funcType == 1 and funcId and g_VIP_ShopInfo[funcId] and g_VIP_ShopInfo[funcId].type == 1 then

				g_VIP_ShopBKId[idx] = funcId

				idx = idx + 1
			end
		end

		VIP_Shop_YPL_Init()--2015 VIP????? By YuanPeiLong
		
		VIP_Shop_UpdateRedPointInUI(num)

	elseif num == 2 then	--??????
	
		-- tài khoän vipcó giá tr¸, vai di­n vipkhông th¬ kích hoÕt
		local nVipLevel = GetAccVipLevel();
		if ( nVipLevel == -1 ) then
			-- Tá Khai vipkích hoÕt m£t biên
			PushEvent( "OPEN_VIP_SHOP", -1 );
			return
		end
		if ( nVipLevel < 1 ) then
			PushDebugMessage("#{VIPTQ_160630_1}");
			PushDebugMessage("#{VIPTQ_160630_2}");
			if nLastCheck ~= nil then
				g_VIP_Shop_Check = nLastCheck;
				PushEvent( "FRESH_VIP_SHOP", nLastCheck );
			end
			return
		end
		
		VIP_Shop_Init()
		TLBB_VIPShopYPL_Button:Hide()--2015 VIP????? By YuanPeiLong
		
		local idx = 1
		--viplînh thß·ng công nång thiªt kª -2014-YPL: Start
		local today = DataPool : GetServerDayTime()
		local Show_VipPrize2015 = -1
		if today >= g_VIP_Start and today <= g_VIP_End then
			for i=1, table.getn(g_2014_vip_List) do
				local selfZoneWorldID = DataPool:GetSelfZoneWorldID()
				if selfZoneWorldID == g_2014_vip_List[i] then
					Show_VipPrize2015 = 1
					break
				end
			end
			if g_2017_vip_show == 0 then
				Show_VipPrize2015 = 0
			end
		end

		local Show_NianDiHuiKui2015 = -1;
		if ( today >= g_VIP_StartDay and today <= g_VIP_EndDay ) then
			Show_NianDiHuiKui2015 = 1;
		end

		local Show_NianDiHuiKui2015_M = -1;
		if ( today >= g_VIP_StartDay_M and today <= g_VIP_EndDay_M ) then
			Show_NianDiHuiKui2015_M = 1;
		end
		local nAccLevel = GetAccVipLevel()
		--viplînh thß·ng công nång thiªt kª -2014-YPL: End			
		for i = 1, g_VIP_ShopMaxNum do
			local funcId, funcType = DataPool:GetVipInfoByIdx(i-1,nAccLevel)		
			if funcType and (funcType == 2 or funcType == 3) then
				--viplînh thß·ng công nång thiªt kª -2014-YPL: Start
				if funcId == 19 then
					if Show_VipPrize2015 == 1 then
						g_VIP_ShopBKIcon[idx]:SetProperty("Image", g_VIP_ShopImageList[funcId])
						g_VIP_ShopBKIcon[idx]:Show()
						g_VIP_ShopBKList[idx]:SetText(GetVipFuncName(funcId))
						g_VIP_ShopBKList[idx]:SetToolTip(g_VIP_ShopToolTips[funcId])
						g_VIP_ShopBKList[idx]:Enable()
						g_VIP_ShopBKList[idx]:Show()
						g_VIP_ShopBKId[idx] = funcId
						g_VIP_ShopBKWindow[idx]:Show()
						idx = idx + 1
					end
				elseif ( funcId == 17 ) then
					if ( Show_NianDiHuiKui2015 == 1 ) then
						g_VIP_ShopBKIcon[idx]:SetProperty("Image", g_VIP_ShopImageList[funcId])
						g_VIP_ShopBKIcon[idx]:Show()
						g_VIP_ShopBKList[idx]:SetText(GetVipFuncName(funcId))
						g_VIP_ShopBKList[idx]:SetToolTip(g_VIP_ShopToolTips[funcId])
						g_VIP_ShopBKList[idx]:Enable()
						g_VIP_ShopBKList[idx]:Show()
						g_VIP_ShopBKId[idx] = funcId
						g_VIP_ShopBKWindow[idx]:Show()
						idx = idx + 1
					end
				elseif ( funcId == 22 ) then
					if ( Show_NianDiHuiKui2015_M == 1 ) then
						g_VIP_ShopBKIcon[idx]:SetProperty("Image", g_VIP_ShopImageList[funcId])
						g_VIP_ShopBKIcon[idx]:Show()
						g_VIP_ShopBKList[idx]:SetText(GetVipFuncName(funcId))
						g_VIP_ShopBKList[idx]:SetToolTip(g_VIP_ShopToolTips[funcId])
						g_VIP_ShopBKList[idx]:Enable()
						g_VIP_ShopBKList[idx]:Show()
						g_VIP_ShopBKId[idx] = funcId
						g_VIP_ShopBKWindow[idx]:Show()
						idx = idx + 1
					end
				else
					g_VIP_ShopBKIcon[idx]:SetProperty("Image", g_VIP_ShopImageList[funcId])
					g_VIP_ShopBKIcon[idx]:Show()
					g_VIP_ShopBKList[idx]:SetText(GetVipFuncName(funcId))
					g_VIP_ShopBKList[idx]:SetToolTip(g_VIP_ShopToolTips[funcId])
					g_VIP_ShopBKList[idx]:Enable()
					g_VIP_ShopBKList[idx]:Show()
					g_VIP_ShopBKId[idx] = funcId
					g_VIP_ShopBKWindow[idx]:Show()
					idx = idx + 1
				end
				--viplînh thß·ng công nång thiªt kª -2014-YPL: End
			end
		end
		VIP_Shop_Client4:Show()
		VIP_Shop_UpdateRedPointInUI(num)
		
	elseif num == 3 then    --??????
		VIP_Shop_Init()
		TLBB_VIPShopYPL_Button:Hide()--2015 VIP????? By YuanPeiLong
		VIP_Shop_Text1:ClearAllElement()
		local nAccLevel = GetAccVipLevel()
		local strTemp = "#{VIPTQ3_120517_04}"
		for i = 1, g_VIP_ShopMaxNum do
			local funcId, funcType, funcMaxUseTimes, funcUsedTimes = DataPool:GetVipInfoByIdx(i-1,nAccLevel)
			if funcId and funcId == 15 then   --????
				strTemp = strTemp.."#r#{VIPTQ3_120517_05}"
				break
			end
		end

		for i = 1, g_VIP_ShopMaxNum do
			local funcId, funcType, funcMaxUseTimes, funcUsedTimes = DataPool:GetVipInfoByIdx(i-1,nAccLevel)
			if funcId and funcId == 14 then   --????
				local str = ScriptGlobal_Format("#{VIPTQ3_120517_06}", tostring(funcMaxUseTimes),tostring(funcMaxUseTimes))
				strTemp = strTemp.."#r"..str
				break
			end
		end
		
		--Kim T® hÕn mÑc cao nh¤t
		strTemp = strTemp.."#r#r#{JBSX_20220126_01}#r    #{JBSX_20220126_02}#r    #{JBSX_20220126_03}"

		VIP_Shop_Text1:AddTextElement(strTemp)	
		VIP_Shop_Text1:Show()
		VIP_Shop_Lace1:Show()
		VIP_Shop_UpdateRedPointInUI(num)
	elseif num == 4 then	--??????
		VIP_Shop_Init()
		TLBB_VIPShopYPL_Button:Hide()--2015 VIP????? By YuanPeiLong
		local str = "#{VIPTQ_110908_51}"
		local strTemp1 = "#r#{VIPTQ_120221_36}"
		local strTemp2 = "#r#{VIPTQ_120221_37}"
		local strTemp3 = ""		--????????????????
		local strTemp4 = "#r#{VIPTQ3_120517_22}"
		local strTemp5 = ""
		local type1 = 0
		local type2 = 0
		local type3 = 0
		local nVipLevel = GetAccVipLevel();
 		for i = 1, g_VIP_ShopMaxNum do
			local funcId, funcType, funcMaxUseTimes, funcUsedTimes = DataPool:GetVipInfoByIdx(i-1,nVipLevel)
			if funcId and funcId >= 1 then
				local strTemp = "#r"
				if funcUsedTimes >=  funcMaxUseTimes then
					funcUsedTimes = funcMaxUseTimes;
					if funcMaxUseTimes < 0 then
						strTemp = strTemp..g_VIP_ShopInfo[funcId][1]
					else
						strTemp = strTemp..g_VIP_ShopInfo[funcId][2]
						if g_VIP_ShopInfo[funcId].flag == 1 then
							strTemp = strTemp..(funcMaxUseTimes-funcUsedTimes).."/"..funcMaxUseTimes
						end
					end
				else
					--huy«n trang ð£c tä
					if funcId == 4 and funcUsedTimes >= 1 then
						strTemp = strTemp.."#{VIPTQ_110908_89}".."("..funcUsedTimes.."/"..funcMaxUseTimes..")"
					else
						strTemp = strTemp..g_VIP_ShopInfo[funcId][0]
						if g_VIP_ShopInfo[funcId].flag == 1 then
							if funcUsedTimes > funcMaxUseTimes then
								funcUsedTimes = funcMaxUseTimes;
							end
							strTemp = strTemp..(funcMaxUseTimes-funcUsedTimes).."/"..funcMaxUseTimes
						end
					end
				end

				if g_VIP_ShopInfo[funcId].type == 1 then
					if g_VIP_ShopInfo[funcId].flag == 1 then
						if  funcMaxUseTimes < 0 then
							strTemp3 = strTemp3..strTemp
						else
							strTemp1 = strTemp1..strTemp
						end
					else
						strTemp3 = strTemp3..strTemp
					end
					type1 = type1 + 1
				elseif g_VIP_ShopInfo[funcId].type == 2 then
					if nVipLevel == -1 then	--???
						strTemp2 = strTemp2.."#r"..g_VIP_ShopInfo[funcId][4];
					else
						strTemp2 = strTemp2..strTemp
					end
					type2 = type2 + 1
				elseif g_VIP_ShopInfo[funcId].type == 3 then
					if g_VIP_ShopInfo[funcId].flag == 1 then
						if  funcMaxUseTimes < 0 then
							strTemp5 = strTemp5..strTemp
						else
							strTemp4 = strTemp4..strTemp
						end
					else
						strTemp5 = strTemp5..strTemp
					end
					type3 = type3 + 1
				end
			end
		end

		if type1 > 0 then
			str = str.."#r"..strTemp1..strTemp3
		end

		if type2 > 0 then
			str = str.."#r"..strTemp2
		end

		if type3 > 0 then
			str = str.."#r"..strTemp4..strTemp5
		end
		
		--Kim T® hÕn mÑc cao nh¤t
		local nAccLevel = GetAccVipLevel();
		if nAccLevel >= 4 then
			local result, money = Player:GetLevelMoneyLimit();
			if result and money then
				local szMaxMoney = ScriptGlobal_Format("#{JBSX_20220126_04}", tostring(money))
				str = str.."#r"..szMaxMoney
			end
		end

		--test by yuanpeilong
		if nAccLevel == 9  then
			str = str.."#r".."#r".."#{VIPTQ_150511_5}"
		end
		
		VIP_Shop_Text1:ClearAllElement()
		VIP_Shop_Text1:AddTextElement(str)
		VIP_Shop_Text1:Show()
		VIP_Shop_Lace1:Show()
		VIP_Shop_UpdateRedPointInUI(num)

	elseif num == 5 then  --????
		VIP_Shop_Init()
		TLBB_VIPShopYPL_Button:Hide()--2015 VIP????? By YuanPeiLong
		VIP_Shop_VIP_Nextlevel_Text:ClearAllElement()
		local nCost, nNeedCost= DataPool:GetVipAccProgress()
		local nAccLevel = GetAccVipLevel();
		if nAccLevel < 0 or nAccLevel >= g_Max_Vip_Level  then
			return
		end
		if nNeedCost > 0 then
			VIP_Shop_Textdis_EXP:SetProgress(tonumber(nCost) , nNeedCost)
		else
			VIP_Shop_Textdis_EXP:SetProgress(100,100)
		end
		local strHead = ScriptGlobal_Format("#{VIPTQ3_120517_16}", tostring(nAccLevel + 1))
		nAccLevel = 9
		-- vipc¤p b§c 0c¤p,  không hi®n th¸ này cái nút
		if ( nAccLevel == 0 or nAccLevel >= g_Max_Vip_Level ) then
			VIP_Shop_LianJieButton1 : Hide();
		else
			VIP_Shop_LianJieButton1 : Show();
		end

		local strTemp = ""
		local strTemp1 = "#r#r#{VIPTQ3_120517_17}"  	--????
		local strTemp2 = "#r#r#{VIPTQ3_120517_18}"		--????
		local strTemp3 = "#r#r#{VIPTQ3_120517_22}"	--??????
		local strTemp1_1 = ""
		local strTemp2_1 = ""
		local strTemp3_1 = ""

		for i = 1, table.getn(g_VIP_ShopInfo) do
			local funcType, funcMaxUseTimes = DataPool:GetvipInfoByVipID(nAccLevel+1 , i)
			if funcType and funcMaxUseTimes and i ~= 19 then
				if i == 3 then	--??
					if funcMaxUseTimes > 0 then
						strTemp = ScriptGlobal_Format(g_VIP_ShopInfo[i][3], tostring(funcMaxUseTimes),"30")
					else
						strTemp = ScriptGlobal_Format(g_VIP_ShopInfo[i][3], "Vô hÕn" , "30")
					end
				elseif i == 4 then  --??
					if funcMaxUseTimes > 0 then
						strTemp = ScriptGlobal_Format(g_VIP_ShopInfo[i][3], tostring(funcMaxUseTimes),"15")
					else
						strTemp = ScriptGlobal_Format(g_VIP_ShopInfo[i][3], "Vô hÕn" , "15")
					end
				elseif i == 6 then   --????
					if funcMaxUseTimes > 0 then
						strTemp = ScriptGlobal_Format(g_VIP_ShopInfo[i][3], tostring(funcMaxUseTimes),g_itemtimes[nAccLevel+1])
					else
						strTemp = ScriptGlobal_Format(g_VIP_ShopInfo[i][3], "Vô hÕn" , g_itemtimes[nAccLevel+1])
					end
				elseif i == 12 then  --???
					if funcMaxUseTimes > 0 then
						strTemp = ScriptGlobal_Format(g_VIP_ShopInfo[i][3], tostring(funcMaxUseTimes),g_VipPrizeTwelve[nAccLevel+1])
					else
						strTemp = ScriptGlobal_Format(g_VIP_ShopInfo[i][3], "Vô hÕn" , g_VipPrizeTwelve[nAccLevel+1])
					end
				elseif i == 15 then   --??????
					strTemp = ScriptGlobal_Format(g_VIP_ShopInfo[i][3], "30")
				--2015 VIP tùy thân di công nång  By YuanPeiLong: Start
				elseif i == 21 then
					strTemp = "#{VIPZY_141216_14}"
				--2015 VIP tùy thân di công nång  By YuanPeiLong: End					
				else
					if funcMaxUseTimes > 0 then
						strTemp = ScriptGlobal_Format(g_VIP_ShopInfo[i][3], tostring(funcMaxUseTimes))
					else
						strTemp = ScriptGlobal_Format(g_VIP_ShopInfo[i][3], "Vô hÕn")
					end
				end

				if g_VIP_ShopInfo[i].type == 1 then
					strTemp1_1 = strTemp1_1.."#r"..strTemp
				elseif g_VIP_ShopInfo[i].type == 2 then
					strTemp2_1 = strTemp2_1.."#r"..strTemp
				elseif g_VIP_ShopInfo[i].type == 3 then
					strTemp3_1 = strTemp3_1.."#r"..strTemp
				end
			end
		end

		if strTemp1_1 == "" then
			strTemp1 = ""
		else
			strTemp1 = strTemp1..strTemp1_1
		end
		if strTemp2_1 == "" then
			strTemp2 = ""
		else
			strTemp2 = strTemp2..strTemp2_1
		end
		if strTemp3_1 == "" then
			strTemp3 = ""
		else
			strTemp3 = strTemp3..strTemp3_1
		end
		
		local str = strHead..strTemp1..strTemp2..strTemp3
		
		--Kim T® hÕn mÑc cao nh¤t
		if nAccLevel >= 3 then
			local nMaxMoney = 10000
			if nMaxMoney and nMaxMoney > 0 then
				local szMaxMoney = ScriptGlobal_Format("#{JBSX_20220126_05}", tostring(nMaxMoney))
				str = str.."#r"..szMaxMoney
			end
		end
		
		--test by yuanpeilong
		if nAccLevel == 8 then
			str = str.."#r".."#r".."#{VIPTQ_150511_6}"
		end	
		local leveltips = ScriptGlobal_Format("#{VIPTQ3_120517_13}", tostring(nAccLevel))
		local nextleveltips = ScriptGlobal_Format("#{VIPTQ3_120517_14}", tostring(nNeedCost - nCost) , tostring(nAccLevel+1))
		VIP_Shop_Textdis_VIP1:SetProperty("Image" , g_VIP_Image[nAccLevel])
		VIP_Shop_Textdis_VIP2:SetProperty("Image" , g_VIP_Image[nAccLevel+1])
		VIP_Shop_Textdis_VIP1:SetToolTip(leveltips)
		VIP_Shop_Textdis_VIP2:SetToolTip(nextleveltips)
		VIP_Shop_Textdis_EXP:SetToolTip(nextleveltips)
		VIP_Shop_VIP_Nextlevel_Text:AddTextElement(str)
		VIP_Shop_VIP_Nextleveldis:Show()
		VIP_Shop_VIP_Nextlevel:Show()
		
		VIP_Shop_UpdateRedPointInUI(num)

	elseif num == 6 then	--??VIP??
		VIP_Shop_Init()
		TLBB_VIPShopYPL_Button:Hide()--2015 VIP????? By YuanPeiLong
		VIP_Shop_Text1:ClearAllElement()
		local nAccLevel = GetAccVipLevel()
		if g_VipText[nAccLevel] then
			if nAccLevel >= 4 then
				local nVip0Money = 10000
				local nCurVipMoney = 10000
				if nVip0Money == nil then
					nVip0Money = 0;
				end
				if nCurVipMoney == nil then
					nCurVipMoney = 0;
				end
			
				local szVipText = ScriptGlobal_Format(g_VipText[nAccLevel], tostring(nVip0Money), tostring(nCurVipMoney) )
				VIP_Shop_Text1:AddTextElement(szVipText)
				
			else
				VIP_Shop_Text1:AddTextElement( g_VipText[nAccLevel] )
			end
		end

		VIP_Shop_Text1:Show()
		VIP_Shop_Lace1:Show()
		VIP_Shop_UpdateRedPointInUI(num)
		
	elseif num == 7 then	--????GM
		VIP_Shop_Init()
		TLBB_VIPShopYPL_Button:Hide()--2015 VIP????? By YuanPeiLong
		local nAccLevel = GetAccVipLevel()
		if nAccLevel < g_Max_Vip_Level then
			return
		end
		VIP_Shop_UpdateRedPointInUI(num)
	--test by yuanpeilong : start
	elseif num == 8 then
		VIP_Shop_Init()
		TLBB_VIPShopYPL_Button:Hide()--2015 VIP????? By YuanPeiLong
		
		VIP_Shop_ButtonZhuanshuGM_tips:Hide()
		VIP_Shop_ZhuanshuGM_Text2:ClearAllElement()
		VIP_Shop_ZhuanshuGM_Text2:AddTextElement("#{VIPTQ_150511_4}")		
		VIP_Shop_ZhuanshuGM_Text2:Show()
		VIP_Shop_ZhuanshuGM:Show()		
		this:Show();

		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("VIPZhuanShuGM")
			Set_XSCRIPT_ScriptID(889644)
			Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()		
	--test by yuanpeilong : end	
	end
	
	VIP_Shop_UpdateRedPointInUI(num)
	
end

--công nång cái nút hß·ng Ñng ån kh¾p
function VIP_Shop_Button_Clicked(num)
	--viplînh thß·ng công nång thiªt kª -2014-YPL: Start
	local today = DataPool : GetServerDayTime()

	local Show_VipPrize2015 = -1
	if today >= g_VIP_Start and today <= g_VIP_End then
			Show_VipPrize2015 = 1
	end			

	if Show_VipPrize2015 == -1 and g_VIP_ShopBKId[num] == 19 then
		PushDebugMessage("#{VLQJL_140910_7}")
		this:Hide()
		return
	end
	--viplînh thß·ng công nång thiªt kª -2014-YPL: End
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnUseVIP")
		Set_XSCRIPT_ScriptID(889644)
		Set_XSCRIPT_Parameter(0, g_VIP_ShopBKId[num])
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

function VIP_Shop_Close()
	this:Hide()
end

function VIP_Shop_Frame_On_ResetPos()
	VIP_Shop_Frame:SetProperty("UnifiedPosition", g_VIP_Shop_Frame_UnifiedPosition)
end

function VIP_Shop_ConnectGM()

	local nAccLevel = GetAccVipLevel()
	if nAccLevel < g_Max_Vip_Level then
		PushDebugMessage("#{GMGJTX_111128_02}")
		return
	end

	if GMConnectInfo_IsShow() == 1 then
		if GMConnectInfo_IsConnected() == 0 then
			PushDebugMessage("#{GMGJTX_111128_03}")
		else
			PushDebugMessage("#{GMGJTX_111128_04}")
		end

		return
	elseif  GMChat_IsShow() == 1 then
		if GMChat_IsConnected() == 0 then
			PushDebugMessage("#{GMGJTX_111128_03}")
		else
			PushDebugMessage("#{GMGJTX_111128_04}")
		end

		return
	end

--	DataPool:GMChat_OpenConnect()
end

function VIP_Shop_NextLevelInfo()
	VIP_Shop_Init()
	VIP_Shop_UpdateShop(5)
	g_VIP_ShopList[5]:SetCheck(1)
end

function VIP_Shop_AllVipInfo()
	GameProduceLogin:OpenURL("about:blank")
end

function VIP_Shop_UpdateBnPos()
		local isBn2Show = 0;
		local isBn3Show = 1;
		
		local nAccLevel = 9
		local today = DataPool : GetServerDayTime()
		for i = 1, g_VIP_ShopMaxNum do
			local funcId, funcType, funcMaxUseTimes, funcUsedTimes = DataPool:GetVipInfoByIdx(i-1,nAccLevel)
			if funcId and g_VIP_ShopInfo[funcId].type == 2 then
				if funcId ~= 17 or (today >= g_VIP_StartDay and today <= g_VIP_EndDay) then 
					isBn2Show = 1
					break
				end
			end
		end
		for i = 1, g_VIP_ShopMaxNum do
			local funcId, funcType, funcMaxUseTimes, funcUsedTimes = DataPool:GetVipInfoByIdx(i-1,nAccLevel)
			if funcId and g_VIP_ShopInfo[funcId].type == 3 then
				isBn3Show = 1
				break
			end
		end

		local j = 1
		for i = 1 ,6 do
			if (i == 2 and isBn2Show == 0) or (i == 3 and isBn3Show == 0) or (i == 5 and nAccLevel >= g_Max_Vip_Level) then
				g_VIP_ShopList[i]:Hide()
			else
				g_VIP_ShopList[i]:Show()
				g_VIP_ShopList[i]:SetProperty("UnifiedPosition",g_BnPos[j])
				if i == 6 then
					g_VIP_ShopList[7]:SetProperty("UnifiedPosition",g_BnPos[j])
				end
				j = j + 1
			end
		end

		-- vipc¤p b§c 0c¤p,  không hi®n th¸ này cái nút
		if ( nAccLevel == 0 or nAccLevel >= g_Max_Vip_Level ) then
			VIP_Shop_LianJieButton1 : Hide();
		else
			VIP_Shop_LianJieButton1 : Show();
		end


		g_VIP_ShopList[7]:Hide()
		--test by yuanpeilong
		if nAccLevel == 9 then
			g_VIP_ShopList[ 8 ] : SetProperty( "UnifiedPosition",g_BnPos[ 7 ] );
			g_VIP_ShopList[ 8 ] : Show();
		else
			g_VIP_ShopList[ 8 ] : Hide();			
		end
end

--2015 VIP tùy thân di công nång  By YuanPeiLong: Start
function VIP_Shop_AddItem()
	local nAccLevel = GetAccVipLevel()
	-------------------------------------------------------------------------------------
	local strTemp = ""
	local strid = ""
	local index = 1
	local total = 0
		for i = 1, g_VIP_ShopMaxNum do
			local funcId, funcType = DataPool:GetVipInfoByIdx(i-1,nAccLevel)
			strTemp = strTemp..":"..tostring(funcType)
			strid = strid..":"..tostring(funcId)
			if funcType and funcType == 1 and funcId and g_VIP_ShopInfo[funcId] and g_VIP_ShopInfo[funcId].type == 1 then
				total = total + 1
			end
		end		
		for i = 1, g_VIP_ShopMaxNum do
			local funcId, funcType = DataPool:GetVipInfoByIdx(i-1,nAccLevel)
			strTemp = strTemp..":"..tostring(funcType)
			strid = strid..":"..tostring(funcId)
			if funcType and funcType == 1 and funcId and g_VIP_ShopInfo[funcId] and g_VIP_ShopInfo[funcId].type == 1 then
				local strIcon = g_VIP_ShopImageList[funcId]
				local sTitle = GetVipFuncName(funcId)
				local sSubTitle = g_VIP_ShopToolTips[funcId]
				VIP_Shop_AddOneItem(strIcon, sTitle, sSubTitle, index, total)
				index = index + 1
			end
		end
	-------------------------------------------------------------------------------------		
end
function VIP_Shop_AddOneItem(strIcon, sTitle, sSubTitle, index, total)
	--PushDebugMessage("index="..index)

	-- local ItemBar = TLBB_VIPShopYPL_Button:AddItemElement( "VIPShopYPL", "LEFT", "VIP_Shop","" ,"")
	local ItemBar = nil

	if math.mod(index,2) == 0 then
		ItemBar = TLBB_VIPShopYPL_Button:AddItemElement( "VIPShopYPL", "RIGHT", "VIP_Shop","" ,"")
	else
		if index == total then
			ItemBar = TLBB_VIPShopYPL_Button:AddItemElement( "VIPShopYPL", "LEFT", "VIP_Shop","" ,"")
		else
			ItemBar = TLBB_VIPShopYPL_Button:AddItemElement( "VIPShopYPL", "TWO1", "VIP_Shop","" ,"")
		end
	end
	if ItemBar ~= nil then
		ItemBar:SetProperty("AchievementBarWindowButtonHover","AchievementHoverSection")
	else
		return
	end	

	--local strIcon = "Set:Gem6_2 Image:Gem6_2_2"
	--local sTitle, sSubTitle ="bäo thÕch", "nß¾c MÛ"

	if strIcon ~= nil and strIcon ~= "" then
		local sPos,_ = string.find(strIcon," ");
		local IconImageSet = string.sub(strIcon,5,sPos-1);
		local IconIamge = string.sub(strIcon,sPos+7)
		if nil ~= IconImageSet and nil ~= IconIamge then
			ItemBar:AddBarIconImage(IconImageSet,IconIamge)
		end
	end	
	
	--ItemBar:AddBarText(sTitle)
	--ItemBar:SetBarContentText(sSubTitle)
	ItemBar:SetButton1Text(sTitle)
	
	ItemBar:SetToolTip(sSubTitle)
	
	local ret = 1
	
	if ret == 1 then
		ItemBar:SetAchvGetedShow()
	else
		ItemBar:SetAchvGetedHide()
	end
		ItemBar:SetAchvGetHide()

	table.insert(g_nContentButton,ItemBar);
end
function VIP_Shop_YPLButtonShow()

	TLBB_VIPShopYPL_Button:Flash()

	TLBB_VIPShopYPL_Button:SetElementsInView(1)	
end
function VIP_Shop_YPLButton_Clicked()
	local sPos,ePos = string.find(arg0, "_auto_element")
	local nIndex = tonumber(string.sub(arg0, ePos + 1, -1)) + 1
	
	VIP_Shop_Button_Clicked(nIndex)
end
--2015 VIP tùy thân di công nång  By YuanPeiLong: End

function VIP_Shop_UpdateRedPointInUI(num)
	
	for i = 1, table.getn(g_RPIU) do
		g_RPIU[i]:Hide()
	end
	
	VIP_Shop_Button02tips:Hide()
	VIP_Shop_ButtonZhuanshuGM_tips:Hide();
	
	if num == 2 then
	
		for i = 1 , table.getn(g_VIP_ShopBKId) do
			
			if g_VipFunc_2_RPIU[ g_VIP_ShopBKId [ i ] ] ~= nil then

				-- if DataPool:Lua_IsRedPointInUIShow( g_VipFunc_2_RPIU[ g_VIP_ShopBKId [ i ] ] ) == 1 then

					-- g_RPIU[ i ]:Show()
					
				-- end
			
			end
			
		end
	
	end
	
	-- if VIP_Shop_Button02:IsVisible() then
	
		-- for i = 4 , 8 do
		
			-- if DataPool:Lua_IsRedPointInUIShow( i ) == 1 then
				-- VIP_Shop_Button02tips:Show()
				-- break;
			-- end
		-- end
		
		-- if GetAccVipLevel() == -1 then
			-- VIP_Shop_Button02tips:Show()
		-- end
		
		-- if DataPool:Lua_IsRedPointInUIShow( 29 ) == 1 then
			-- VIP_Shop_Button02tips:Show()
		-- end 
		
		-- if DataPool:Lua_IsRedPointInUIShow( 30 ) == 1 then
			-- VIP_Shop_Button02tips:Show()
		-- end 
	-- end
	
	--test by yuanpeilong
	-- if DataPool:Lua_IsRedPointInUIShow( 9 ) == 1 and GetAccVipLevel() == g_Max_Vip_Level then
		-- VIP_Shop_ButtonZhuanshuGM_tips:Show()
	-- else
		-- VIP_Shop_ButtonZhuanshuGM_tips:Hide()
	-- end

end
function GetVipFuncName(nIndex)
	local Name = {
	[1] = "Ti®m Trân Thú",
	[2] = "Ngân Hàng",
	[3] = "Nh§n Bi¬u Cäm",
	[4] = "Nh§n Th¶i Trang",
	[5] = "Quà Tu¥n",
	[6] = "Thu¤n Änh Phù",
	[7] = "SØa Trang B¸",
	[8] = "Tång L¥n SØa",
	[9] = "SØa Th¥n Khí",
	[10] = "Tü Qu¥n Áo",
	[11] = "Quän Lý Nhân Ðôi",
	[12] = "Ðµng Tác Ðôi",
	[13] = "Kho Trân Thú",
	[14] = "Ngßng Luy®n Cao C¤p",
	[15] = "Rút Ng¡n Sinh Sän",
	[16] = "Ð±i NgoÕi Hình",
	[17] = "Bäo HÕp Cu¯i Nåm",
	[18] = "SØa Võ H°n",
	[19] = "Túi Nghîa Sî",
	[20] = "D¸ch Dung Các",
	[21] = "Càn Khôn Di",
	[22] = "Bäo HÕp Mùa Hè",
	}


	return Name[nIndex]
end
function GetAccVipLevel()
	local VIPPOINT = DataPool:GetPlayerMission_DataRound(460)
    if VIPPOINT >  500000 then
		return 9 
	elseif VIPPOINT >  500000 then
		return 8 
	elseif VIPPOINT >  500000 then
		return 7 
	elseif VIPPOINT >  500000 then
		return 6 
	elseif VIPPOINT >  400000 then
		return 5 
	elseif VIPPOINT >  300000 then
		return 4 
	elseif VIPPOINT >  200000 then
		return 3 
	elseif VIPPOINT >  120000 then
		return 2 
	elseif VIPPOINT >  80000 then
		return 1 
	end
	return 0
end


--test by yuanpeilong
function VIP_Shop_ZhuanshuGMLianJie_Clicked()
	GameProduceLogin:OpenURL("about:blank")
end
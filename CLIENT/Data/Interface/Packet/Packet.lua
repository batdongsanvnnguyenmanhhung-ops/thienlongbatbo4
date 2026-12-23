--------------------------------------------------------------------------------
-- trang bï¿½ cï¿½i nï¿½t sï¿½ liï¿½u ï¿½nh nghï¿½a
--
local  g_Pcaket_BAG;			--??
local  g_Pcaket_BOX;			--??

local nTheTabIndex = 0;
local PACKAGE_BUTTONS_NUM = 60;
local PACKAGE_BUTTONS = {};
local PACKAGE_BUTTON_BACK={};
local PACKAGE_EXTBAG_NUM = 10;
local PACKAGE_EXTBAG = {};
local PACKAGE_TAB = {};
local PACKAGE_TAB_TEXT = {};
local PACKAGE_NUM_PER_LINE = 10;
local Lock_Flag = 0;
local g_MaxLine = 0;
local g_PackageHeight={};
g_PackageHeight["title"] = { 0, 25, };
g_PackageHeight["page"]  = { 25, 20, };
g_PackageHeight["bag"]	 = { 42, 36, };
g_PackageHeight["money"] = { 0, 50,};

-- tay nï¿½i mï¿½t biï¿½n cam chï¿½u vï¿½ trï¿½
local g_Packet_Frame_UnifiedXPosition;
local g_Packet_Frame_UnifiedYPosition;

function Packet_PreLoad()
	this:RegisterEvent("TOGLE_CONTAINER");
	this:RegisterEvent("PACKAGE_ITEM_CHANGED");
	this:RegisterEvent("UNIT_MONEY");
	this:RegisterEvent("OPEN_EXCHANGE_FRAME");
	this:RegisterEvent("TOGLE_BANK");
	this:RegisterEvent("TOGLE_BIGBANK");
	this:RegisterEvent("OPEN_BOOTH");
	this:RegisterEvent("LOCK_WORK_Item");
	this:RegisterEvent("REPLY_MISSION");
	this:RegisterEvent("CLOSE_MISSION_REPLY");	
	this:RegisterEvent("OPEN_STALL_SALE");	
	this:RegisterEvent("OPEN_ITEM_COFFER");	
	this:RegisterEvent("PS_OPEN_MY_SHOP");
	this:RegisterEvent("RESET_EXT_BAG");
	this:RegisterEvent("UPDATE_YUANBAO");
	this:RegisterEvent("UPDATE_BIND_YUANBAO");
	this:RegisterEvent("CITY_SHOW_SHOP");
	--ï¿½i mï¿½i trang bï¿½
	this:RegisterEvent("REFRESH_EQUIP");

	-- bï¿½t ï¿½u sï¿½a sang lï¿½i cï¿½ng kï¿½t thï¿½c sï¿½a sang lï¿½i
	this:RegisterEvent("BEGIN_PACKUP_PACKET");
	this:RegisterEvent("END_PACKUP_PACKET");
	this:RegisterEvent("PLAYER_LEAVE_WORLD");

	this:RegisterEvent("OPEN_RECYCLESHOP_BUYER");
	this:RegisterEvent("MONEYJZ_CHANGE");
	this:RegisterEvent("OPEN_WINDOW")
	
	-- ï¿½ï¿½ng kï¿½ cï¿½p bï¿½c
	this:RegisterEvent("UNIT_LEVEL")
	
	-- kï¿½ch hoï¿½t mï¿½t biï¿½n sï¿½ kiï¿½n
	this:RegisterEvent("UI_COMMAND")
	
	this:RegisterEvent("OPEN_UP_ITEM")

	this:RegisterEvent("YIGUI_OPEN", true)
	
	-- trï¿½ chï¿½i cï¿½a sï¿½ nhï¿½ ï¿½ï¿½ xï¿½y ra biï¿½n hï¿½a
	this:RegisterEvent("ADJEST_UI_POS")

	-- trï¿½ chï¿½i nhï¿½n thï¿½c ï¿½ï¿½ xï¿½y ra biï¿½n hï¿½a
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

end

function Packet_OnLoad()
	g_Pcaket_BAG = Packet_Equip_Bag; --??
	g_Pcaket_BOX = Packet_Equip_Box; --??
	PACKAGE_BUTTONS =	{	
		Packet_Space_Line1_Row1_button,Packet_Space_Line1_Row2_button,Packet_Space_Line1_Row3_button,Packet_Space_Line1_Row4_button,Packet_Space_Line1_Row5_button,
		Packet_Space_Line1_Row6_button,Packet_Space_Line1_Row7_button,Packet_Space_Line1_Row8_button,Packet_Space_Line1_Row9_button,Packet_Space_Line1_Row10_button,
		Packet_Space_Line2_Row1_button,Packet_Space_Line2_Row2_button,Packet_Space_Line2_Row3_button,Packet_Space_Line2_Row4_button,Packet_Space_Line2_Row5_button,
		Packet_Space_Line2_Row6_button,Packet_Space_Line2_Row7_button,Packet_Space_Line2_Row8_button,Packet_Space_Line2_Row9_button,Packet_Space_Line2_Row10_button,
		Packet_Space_Line3_Row1_button,Packet_Space_Line3_Row2_button,Packet_Space_Line3_Row3_button,Packet_Space_Line3_Row4_button,Packet_Space_Line3_Row5_button,
		Packet_Space_Line3_Row6_button,Packet_Space_Line3_Row7_button,Packet_Space_Line3_Row8_button,Packet_Space_Line3_Row9_button,Packet_Space_Line3_Row10_button,
		Packet_Space_Line4_Row1_button,Packet_Space_Line4_Row2_button,Packet_Space_Line4_Row3_button,Packet_Space_Line4_Row4_button,Packet_Space_Line4_Row5_button,
		Packet_Space_Line4_Row6_button,Packet_Space_Line4_Row7_button,Packet_Space_Line4_Row8_button,Packet_Space_Line4_Row9_button,Packet_Space_Line4_Row10_button,
		Packet_Space_Line5_Row1_button,Packet_Space_Line5_Row2_button,Packet_Space_Line5_Row3_button,Packet_Space_Line5_Row4_button,Packet_Space_Line5_Row5_button,
		Packet_Space_Line5_Row6_button,Packet_Space_Line5_Row7_button,Packet_Space_Line5_Row8_button,Packet_Space_Line5_Row9_button,Packet_Space_Line5_Row10_button,
		Packet_Space_Line6_Row1_button,Packet_Space_Line6_Row2_button,Packet_Space_Line6_Row3_button,Packet_Space_Line6_Row4_button,Packet_Space_Line6_Row5_button,
		Packet_Space_Line6_Row6_button,Packet_Space_Line6_Row7_button,Packet_Space_Line6_Row8_button,Packet_Space_Line6_Row9_button,Packet_Space_Line6_Row10_button,
		Packet_Space_Line7_Row1_button,Packet_Space_Line7_Row2_button,Packet_Space_Line7_Row3_button,Packet_Space_Line7_Row4_button,Packet_Space_Line7_Row5_button,
		Packet_Space_Line7_Row6_button,Packet_Space_Line7_Row7_button,Packet_Space_Line7_Row8_button,Packet_Space_Line7_Row9_button,Packet_Space_Line7_Row10_button,
		Packet_Space_Line8_Row1_button,Packet_Space_Line8_Row2_button,Packet_Space_Line8_Row3_button,Packet_Space_Line8_Row4_button,Packet_Space_Line8_Row5_button,
		Packet_Space_Line8_Row6_button,Packet_Space_Line8_Row7_button,Packet_Space_Line8_Row8_button,Packet_Space_Line8_Row9_button,Packet_Space_Line8_Row10_button,
		Packet_Space_Line9_Row1_button,Packet_Space_Line9_Row2_button,Packet_Space_Line9_Row3_button,Packet_Space_Line9_Row4_button,Packet_Space_Line9_Row5_button,
		Packet_Space_Line9_Row6_button,Packet_Space_Line9_Row7_button,Packet_Space_Line9_Row8_button,Packet_Space_Line9_Row9_button,Packet_Space_Line9_Row10_button,
		Packet_Space_Line10_Row1_button,Packet_Space_Line10_Row2_button,Packet_Space_Line10_Row3_button,Packet_Space_Line10_Row4_button,Packet_Space_Line10_Row5_button,
		Packet_Space_Line10_Row6_button,Packet_Space_Line10_Row7_button,Packet_Space_Line10_Row8_button,Packet_Space_Line10_Row9_button,Packet_Space_Line10_Row10_button,
						};
											
	PACKAGE_EXTBAG  = {
						Packet_Space_Line1;
						Packet_Space_Line2;
						Packet_Space_Line3;
						Packet_Space_Line4;
						Packet_Space_Line5;
						Packet_Space_Line6;
						Packet_Space_Line7;
						Packet_Space_Line8;
						Packet_Space_Line9;
						Packet_Space_Line10;
						}
	PACKAGE_TAB_TEXT = {
		[0] = "ÐÕo cø",
		"Tài li®u",
		"Nhi®m vø",
	};
	
	PACKAGE_TAB = {
		[0] = Packet_Material,
		[1] = Packet_Stall,
		[2] = Packet_Mission,		
		};	
	
	Packet_Pet:Enable();
	
	--Packet_Lock:Disable();
	
	-- bï¿½o tï¿½n tay nï¿½i mï¿½t biï¿½n cam chï¿½u tß½ng ï¿½i vï¿½ trï¿½
	g_Packet_Frame_UnifiedXPosition	= Packet_Frame:GetProperty("UnifiedXPosition");
	g_Packet_Frame_UnifiedYPosition	= Packet_Frame:GetProperty("UnifiedYPosition");

end

function Packet_Open()
	Packet_ResetExtBag();
	this:Show();
	--NotifyPacketStatus(1)
end

function Packet_Close()
	this:Hide();
	nTheTabIndex = 0;
	PACKAGE_TAB[nTheTabIndex]:SetCheck(1);
	
	--ï¿½ï¿½ng cï¿½a mï¿½t biï¿½n khi, hß¾ng Serverthï¿½nh cï¿½u tay nï¿½i ï¿½ng bï¿½
	--AskMyBagListhï¿½m sï¿½ thï¿½n mï¿½nh cï¿½ thï¿½i trß¾c khï¿½ng chï¿½
	DataPool:AskMyBagList();
	NotifyPacketStatus(0)
end

function Packet_OnEvent( event )
	if ( event == "TOGLE_CONTAINER" ) then
		if( this:IsVisible() ) then
			Packet_Close();
		else
			Packet_Open();
		end
	elseif ( event == "PS_OPEN_MY_SHOP" )  then
		Packet_Open();
	elseif (event == "UNIT_MONEY" and this:IsVisible()) then
		Packet_Money:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	elseif ( event == "PACKAGE_ITEM_CHANGED" and this:IsVisible()) then
		Packet_ChangeTabIndex(nTheTabIndex);
	elseif ( event == "OPEN_EXCHANGE_FRAME" ) then
		Packet_Open();
	elseif ( event == "TOGLE_BANK" ) then
		Packet_Open();
	elseif ( event == "TOGLE_BIGBANK" ) then
		Packet_Open();
	elseif ( event == "OPEN_BOOTH" ) then
		Packet_Open();
	elseif( event == "REFRESH_EQUIP") then
		Packet_Equip_RefreshEquip1();
	elseif ( event == "OPEN_WINDOW" ) then
		if( arg0 == "Packet") then
			Packet_Open();
		end
	--bï¿½ khï¿½a ï¿½ang ï¿½ thao tï¿½c tay nï¿½i trung vï¿½t phï¿½m
	elseif ( event == "LOCK_PACKET_ITEM" ) then 

	elseif ( event == "REPLY_MISSION" ) then 
		Packet_Open();
	elseif ( event == "CLOSE_MISSION_REPLY" ) then
		Packet_Close();
	elseif ( event == "OPEN_ITEM_COFFER" ) then
		
	elseif ( event == "OPEN_STALL_SALE" )  then
		Packet_Open(); 
	elseif ( event == "CITY_SHOW_SHOP" and arg0 == "open") then
		Packet_Open();		
	elseif ( event == "RESET_EXT_BAG" ) then
		Packet_ResetExtBag();
	elseif (event == "UPDATE_YUANBAO" and this:IsVisible()) then
		Packet_YuanBao2:SetText("Nguyên bäo: "..tostring(Player:GetData("YUANBAO")));
		Packet_Fanquan:SetText("#{YBFQ_XML_1}"..tostring(Player:GetData("BIND_YUANBAO")));
	elseif (event == "UPDATE_BIND_YUANBAO" and this:IsVisible()) then
	
		Packet_BangdingYuanbao:SetText("#{BDYB_090714_01}"..tostring(DataPool:GetPlayerMission_DataRound(334)));
	elseif (event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		Packet_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	
	--bï¿½ khï¿½a'sï¿½a sang lï¿½i cï¿½i nï¿½t'
	elseif ( event == "BEGIN_PACKUP_PACKET" )   then		
		Packet_Classify:Disable()
	
	--Tï¿½ Khai'sï¿½a sang lï¿½i cï¿½i nï¿½t'
	elseif ( event == "END_PACKUP_PACKET" )	    then		
		Packet_Classify:Enable()

	--thï¿½n khï¿½ luyï¿½n hï¿½n
	elseif event == "UI_COMMAND" and tonumber(arg0) == 19831114 then
		Packet_Open()
	--ï¿½m khï¿½ kï¿½ nï¿½ng trï¿½ng tiï¿½n
	elseif event == "UI_COMMAND" and tonumber(arg0) == 800034 then
		Packet_Open()
	--trï¿½ng tiï¿½n vï¿½ hï¿½n kï¿½ nï¿½ng
	elseif event == "UI_COMMAND" and tonumber(arg0) == 20090722 then
		Packet_Open()
	--vï¿½ hï¿½n thay ï¿½i thuï¿½c tï¿½nh
	elseif event == "UI_COMMAND" and tonumber(arg0) == 200907223 then
		Packet_Open()

	-- thï¿½n binh dï¿½ nhiï¿½t nhiï¿½m vï¿½ 3
	elseif event == "UI_COMMAND" and tonumber(arg0) == 79110301 then
		nTheTabIndex = 2
		PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
		Packet_Open()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 2022070303 then
		local bg1 = DataPool:LuaFnGetInFant()
	PushDebugMessage(""..bg1);
	
	elseif(event == "PLAYER_LEAVE_WORLD" and this:IsVisible()) then
		Packet_Close();
	
	elseif(event == "OPEN_RECYCLESHOP_BUYER") then
		Packet_Open();		
	
	-- cï¿½p bï¿½c
	elseif(event == "UNIT_LEVEL" and this:IsVisible()) then 
		local result, money = Player:GetLevelMoneyLimit();
		if result then 
  		Packet_Money:SetToolTip("#{money_tips} " ..  string.format("#{_MONEY%d}", money) );
	  end
	  
	elseif ( event == "UI_COMMAND" and tonumber(arg0)== 920170825 ) then
		nTheTabIndex = 1
		PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
		Packet_Open()
  
  -- bï¿½o thï¿½ch ï¿½ï¿½ï¿½c khï¿½m
  elseif ( event == "UI_COMMAND" and tonumber(arg0)== 19830424 ) then
  	nTheTabIndex = 0
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
  
  -- trang bï¿½ cï¿½c hï¿½n ï¿½ï¿½ï¿½c khï¿½m
  elseif ( event == "UI_COMMAND" and tonumber(arg0)== 751107 ) then
  	nTheTabIndex = 0
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()

  -- trang bï¿½ khoan
  elseif ( event == "UI_COMMAND" and tonumber(arg0) == 25 ) then
  	nTheTabIndex = 0
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
  	
  -- trang bï¿½ khoan cï¿½c hï¿½n
  elseif ( event == "UI_COMMAND" and tonumber(arg0) == 75117 ) then
  	nTheTabIndex = 0
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
  
  -- bï¿½o thï¿½ch bï¿½ ï¿½i
  elseif ( event == "UI_COMMAND" and tonumber(arg0) == 27 ) then
  	nTheTabIndex = 0
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
  	
  -- bï¿½o thï¿½ch cï¿½c hï¿½n bï¿½ ï¿½i
  elseif ( event == "UI_COMMAND" and tonumber(arg0) == 25702 ) then
  	nTheTabIndex = 0
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
  
  -- bï¿½o thï¿½ch tï¿½o hï¿½nh
  elseif ( event == "UI_COMMAND" and tonumber(arg0) == 112236 ) then
  	nTheTabIndex = 1
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
  
  -- bï¿½o thï¿½ch luyï¿½n
  elseif ( event == "UI_COMMAND" and tonumber(arg0) == 112237 ) then
  	nTheTabIndex = 1
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
  	
  -- bï¿½o thï¿½ch hï¿½p thï¿½nh
  elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 23 ) then
  	nTheTabIndex = 1
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
elseif ( event == "UI_COMMAND" and tonumber(arg0)== 20110509 ) then
	nTheTabIndex = 0
	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
	Packet_Open()
  -- tï¿½i liï¿½u hï¿½p thï¿½nh
  elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 19810424 ) then
  	nTheTabIndex = 1
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
  
  -- hï¿½n ngï¿½c hï¿½p thï¿½nh
  elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 86021935 ) then
  	nTheTabIndex = 1
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
  
	-- trang phï¿½c mï¿½t khoan
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 20091027 ) then
  	nTheTabIndex = 0
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
  	
  --trang phï¿½c mï¿½t ï¿½ï¿½ï¿½c khï¿½m
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 20091029 ) then   	
  	nTheTabIndex = 0
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
  	
	--xï¿½ng sï¿½c hï¿½p thï¿½nh
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 19860143 ) then   	
  	nTheTabIndex = 1
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()
  
	--xï¿½ng sï¿½c bï¿½ ï¿½i
	elseif( event == "UI_COMMAND" and tonumber(arg0) == 19851274 ) then   	
  	nTheTabIndex = 0
  	PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
  	Packet_Open()  	  	
	elseif( event == "UI_COMMAND" and tonumber(arg0) == 20210315 ) then
	-- trang phï¿½c mï¿½t nhuï¿½m mï¿½u
		Packet_Open()
	elseif( event == "UI_COMMAND" and tonumber(arg0) == 99850605 ) then
		Packet_Open()
	elseif( event == "UI_COMMAND" and tonumber(arg0) == 89106201 ) then
		--cï¿½n quï¿½t nguyï¿½t ca &ngï¿½y ca
		Packet_Open()
	elseif( event == "UI_COMMAND" and tonumber(arg0) == 89021506 ) then
		
		Packet_Open()
	elseif ( event == "YIGUI_OPEN" ) then
		Packet_Open();
		
	elseif (event == "OPEN_UP_ITEM" ) then
		if this:IsVisible()  then
			return
		end
		nTheTabIndex = 0
		PACKAGE_TAB[nTheTabIndex]:SetCheck(1)
		Packet_Open()

	-- trï¿½ chï¿½i cï¿½a sï¿½ nhï¿½ ï¿½ï¿½ xï¿½y ra biï¿½n hï¿½a
	elseif (event == "ADJEST_UI_POS" ) then
		-- ï¿½i mï¿½i tay nï¿½i mï¿½t biï¿½n vï¿½ trï¿½
		Packet_Frame_On_ResetPos()

	-- trï¿½ chï¿½i nhï¿½n thï¿½c ï¿½ï¿½ xï¿½y ra biï¿½n hï¿½a
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ï¿½i mï¿½i tay nï¿½i mï¿½t biï¿½n vï¿½ trï¿½	
		Packet_Frame_On_ResetPos()
		-- trï¿½ chï¿½i nhï¿½n thï¿½c ï¿½ï¿½ xï¿½y ra biï¿½n hï¿½a
	end
	
end

function Packet_ResetExtBag()
	Packet_OnUpdateShow();
	Packet_UpdateDragAcceptName();
end

function Packet_OnShow()
	Packet_ChangeTabIndex(nTheTabIndex);
end

function Packet_ChangeTabIndex(nTabIndex)
	if( nTabIndex < 0 or nTabIndex >=3) then
		return;
	end
	nTheTabIndex = nTabIndex;
	Packet_OnUpdateShow();
	Packet_UpdateDragAcceptName();
end

function Packet_UpdateBagLine( nMaxLine )
	
	g_MaxLine = nMaxLine;
	local i
	for i = 1, 10 do
		if( i <= g_MaxLine ) then
			PACKAGE_EXTBAG[ i ]:Show();
		else
			PACKAGE_EXTBAG[ i ]:Hide();
		end
	end
	local nWindowHeight;
	nWindowHeight = g_MaxLine * 35 + 277;
	Packet_Frame:SetProperty( "AbsoluteHeight",nWindowHeight );
	
end

function Packet_OnUpdateShow()	
	local i=1;
	local szPacketName = "";
	local CurrNum = 20;
	local BaseNum = 20;
	local MaxNum = 60;
	Lock_Flag = 0;

	if(nTheTabIndex == 0) then
		szPacketName = "base";
		CurrNum = DataPool:GetBaseBag_Num();
		BaseNum = DataPool:GetBaseBag_BaseNum();
		MaxNum = DataPool:GetBaseBag_MaxNum();
	elseif(nTheTabIndex == 1) then
		szPacketName = "material";
		CurrNum = DataPool:GetMatBag_Num();
		BaseNum = DataPool:GetMatBag_BaseNum();
		MaxNum = DataPool:GetMatBag_MaxNum();
	elseif(nTheTabIndex == 2) then
		szPacketName = "quest";
		CurrNum = DataPool:GetTaskBag_Num();
		BaseNum = DataPool:GetTaskBag_BaseNum();
		MaxNum = DataPool:GetTaskBag_MaxNum();
	else 
		return;
	end
	 local nMaxLine = 6
	-- local nMaxLine = math.floor( MaxNum / PACKAGE_NUM_PER_LINE );
	-- --nï¿½u lï¿½ chia hï¿½t 
	-- if( nMaxLine * PACKAGE_NUM_PER_LINE == MaxNum ) then
	-- else
		-- nMaxLine = nMaxLine + 1;
	-- end
	

	--AxTrace(8, 0, " ï¿½ï¿½ cï¿½ bao cï¿½ch sï¿½". . Tostring(CurrNum). . "  Cï¿½n biï¿½u hiï¿½n ï¿½i sï¿½". . Tostring(nMaxLine));
	--nï¿½u vï¿½ï¿½t qua trß¾c mï¿½t biï¿½u hiï¿½n lï¿½n nhï¿½t phï¿½m vi, liï¿½n ï¿½i mï¿½i bao ï¿½i sï¿½
	Packet_UpdateBagLine( nMaxLine );
	local nMaxDisplayNumber = nMaxLine * PACKAGE_NUM_PER_LINE;
	for i=1, nMaxDisplayNumber do
		--nï¿½u lï¿½ cï¿½n biï¿½u hiï¿½n ï¿½ï¿½ch
		if( i <= CurrNum ) then
			local theAction,bLocked = PlayerPackage:EnumItem(szPacketName, i-1);
			PACKAGE_BUTTONS[ i ]:Show();
			PACKAGE_BUTTONS[ i ]:SetProperty( "BackImage", "" )
			if theAction:GetID() ~= 0 then
				PACKAGE_BUTTONS[i]:SetActionItem(theAction:GetID());
			else
				PACKAGE_BUTTONS[i]:SetActionItem(-1);
			end
			if bLocked == 1 then
				PACKAGE_BUTTONS[i]:Disable();
				Lock_Flag = 1
			else
				PACKAGE_BUTTONS[i]:Enable();
			end

		else  --????????
			PACKAGE_BUTTONS[ i ]:SetActionItem( -1 );
			PACKAGE_BUTTONS[ i ]:Show();
			PACKAGE_BUTTONS[ i ]:SetProperty( "BackImage", "set:CommonFrame38 image:ActionLock" )
		end
	end	
	
	if Lock_Flag == 0 then
		Packet_Classify : Enable();
	else
		Packet_Classify : Disable();
	end

	--Money
	local result, money = Player:GetLevelMoneyLimit();
	if result then 
  	Packet_Money:SetToolTip("#{money_tips} " ..  string.format("#{_MONEY%d}", money) );
  end
	Packet_Money:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	--YuanBao
	Packet_YuanBao2:SetText("Nguyên bäo: "..tostring(Player:GetData("YUANBAO")));
	--BindYuanBao
	--Packet_BangdingYuanbao:SetText("#{BDYB_090714_01}"..tostring(Player:GetData("BIND_YUANBAO")));
	Packet_BangdingYuanbao:SetText("#{BDYB_090714_01}"..tostring(DataPool:GetPlayerMission_DataRound(334)));
	--Money_JZ
	Packet_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	--phï¿½n khoï¿½n
	--Packet_Fanquan:SetText("#{YBFQ_XML_1}"..tostring(DataPool:GetPlayerMission_DataRound(334)));
	Packet_Fanquan:SetText("#{YBFQ_XML_1}"..tostring(Player:GetData("BIND_YUANBAO")));
	Packet_Fanquan:SetToolTip("#{FQ_101210_04}")
	
	Packet_Tongbao:SetText("#{LJSD_120508_01}"..tostring(DataPool:GetPlayerMission_DataRound(335)));

	Packet_YuanBao:SetText("T£ng ði¬m: "..tostring(DataPool:GetPlayerMission_DataRound(336)));
end
function Packet_Equip_RefreshEquip1()

	--  thanh Khï¿½ng cï¿½i nï¿½t biï¿½u hiï¿½n ï¿½ tiï¿½u
	g_Pcaket_BAG:SetActionItem(-1);			--??
	g_Pcaket_BOX:SetActionItem(-1);			--??

	
	local ActionBox 		= DataPool:CreateActionItemForShow(10141040,1)

			--bï¿½c hï¿½nh lï¿½
	g_Pcaket_BOX:SetActionItem(ActionBox:GetID());			--??
	
	
	local ActionBag 		= DataPool:CreateActionItemForShow(10141030,1)

	g_Pcaket_BAG:SetActionItem(ActionBag:GetID());	

end
function Packet_UpdateDragAcceptName()
	
	local nStartAcceptIndex = 0;
	
	if(nTheTabIndex == 0) then
		nStartAcceptIndex = 1;
	elseif(nTheTabIndex == 1) then
		nStartAcceptIndex = DataPool:GetBaseBag_MaxNum()+1;
	elseif(nTheTabIndex == 2) then
		nStartAcceptIndex = DataPool:GetBaseBag_MaxNum()+DataPool:GetMatBag_MaxNum()+1;
	else
		return;
	end

	local i=1;
	while i<=PACKAGE_BUTTONS_NUM do
		PACKAGE_BUTTONS[i]:SetProperty("DragAcceptName", "P"..tostring(nStartAcceptIndex));
		
		nStartAcceptIndex = nStartAcceptIndex+1;
		i = i+1;
	end

end

function Packet_ItemBtnClicked( nLine, nRow )

	local nIndex = ( nLine - 1 ) * PACKAGE_NUM_PER_LINE + nRow;
	if(nIndex < 1 or nIndex > PACKAGE_BUTTONS_NUM) then 
		return;
	end
	local nIndex2 = nIndex
	if(nTheTabIndex == 1) then
        nIndex2 = nIndex2 + DataPool:GetBaseBag_MaxNum();
	elseif(nTheTabIndex == 2) then
		nIndex2 = nIndex2 + DataPool:GetBaseBag_MaxNum()+DataPool:GetMatBag_MaxNum();
	end
	local nIsPutItem = 0
	local nExtraLayoutActionButton = {
	"EquipQuickStrengthen","LongwenLevelUp","LongwenExtraPropertyStudy","LongwenPropertyReset","LongwenExtraPropertyStudy2","LongwenExtraPropertyUp","LongwenStarUp","LongwenPropertyResetNEW",
	"EquipEducation_ShengLing","EquipEducation_JinJie2","EquipBaoJian_Transfer","EquipEducation_Temper","EquipEducation_Update","EquipEducation_Transfer","EquipAttributeTransfer",
	"DWRonghe","GemcomupDate","Gemzhuoke","Gemfenli","EquipAttributeChange","CardCompose","CardStrengthen","SuperWeaponUpNEW","SuperWeaponTL","SuperWeaponQH","SuperWeaponJJ","SuperWeapon9_TuPo",
	"SuperWeapon9_ShengJie","SuperWeapon9_ShengXing","ArmorGem_Handle","ArmorGem_Change","ArmorGem_Gilding","ArmorGem_Downstage","ArmorGem_GildingTransfer","AnqiStarUp","AnqiChongxi","AnqiCuidu",
	"AnqiLianDu","AnqiJinjie","IdentifyTwice","EquipBaoshiChange","VIP_EquipBaoshiyi","VIP_EquipBaoJian_Transfer","VIP_EquipDWDivert","VIP_EquipEducation_Transfer","VIP_EquipNewStrengthen",
	"Packet_Temporary","GemChange","YGEquipSJ","CDK1","DuiHuanUI","DressPaint_TB",
	}
	
	
	for i = 1,table.getn(nExtraLayoutActionButton) do
		if IsWindowShow(nExtraLayoutActionButton[i]) then
			PushEvent("UI_COMMAND",201107281,tonumber(nIndex2 - 1));
			nIsPutItem = 1;
			break;
		end
	end
	local nExtraLayoutActionButton_2 = {"SJ_CaiLiaoQiangHua","EquipLingPai_Star","EquipLingPai_Update","EquipLingPai_ShengJie","EquipEducation_Split",
	"DWChaiJie","EquipLingPai_OperatingSJ","EquipLingPai_OperatingXQ","EquipLingPai_SkillQH","EquipLingPai_OperatingJS","EquipLingPai_OperatingZC","EquipEducation_Upstage","EquipEducation_UpstageTransfer","WuhunShuXiangChange"}
	
	for i = 1,table.getn(nExtraLayoutActionButton_2) do
		if IsWindowShow(nExtraLayoutActionButton_2[i]) then
			PushEvent("UI_COMMAND",201401111,tonumber(nIndex2 - 1));
			nIsPutItem = 1;
			break;
		end
	end
	if nIsPutItem == 0 then
		local theAction = EnumAction(nIndex-1, "packageitem")
		if theAction:GetID() ~= 0 then 
			local nPacketItemID = tonumber(theAction:GetDefineID())
			if nPacketItemID >= 30320001 and nPacketItemID <= 30320142 then
				Clear_XSCRIPT();
					Set_XSCRIPT_Function_Name("StudyMenPaiJinJie");
					Set_XSCRIPT_ScriptID(889907);
					Set_XSCRIPT_Parameter(0,nIndex - 1)
					Set_XSCRIPT_Parameter(1,0)
					Set_XSCRIPT_ParamCount(2)
				Send_XSCRIPT();
				return
			end
		end
		Packet_Equip_Up(nIndex,nIndex2)
	end
end
function Packet_Equip_Up(nIndex,nIndex2)

	PACKAGE_BUTTONS[nIndex]:DoAction();
end
function Packet_ItemBtnSubClicked( nLine,nRow )
	local nIndex = ( nLine - 1 ) * PACKAGE_NUM_PER_LINE + nRow;
	if(nIndex < 1 or nIndex > PACKAGE_BUTTONS_NUM) then 
		return;
	end

	PACKAGE_BUTTONS[nIndex]:DoSubAction();
end



--===============================================
-- khï¿½i ï¿½ng bï¿½i quï¿½n mï¿½t biï¿½n (ï¿½ bï¿½i quï¿½n tiï¿½n hï¿½i trß¾c xï¿½c nhï¿½n quï¿½y hï¿½ng phï¿½)
--===============================================
function Packet_Sale_Clicked()
	PlayerPackage:OpenStallSaleFrame();
end

function Packet_PackUp_Clicked()
	PlayerPackage:PackUpPacket(nTheTabIndex);
end


--===============================================
-- ï¿½iï¿½m ï¿½ï¿½nh bï¿½ khï¿½a
--===============================================
function Packet_Lock_Open()
	-- PlayerPackage:OpenLockFrame(nTheTabIndex);
end

-- nhï¿½ cï¿½p mï¿½t mï¿½
function Packet_OpenDlgForErjimima()
	local isSetMinorPwd = IsMinorPwdSetup();
	if(tonumber(isSetMinorPwd) == 1) then		--???
		OpenChangeMinorPasswordDlg();
	else		--???
		OpenSetMinorPasswordDlg();
	end
	
end

--================================================
-- trï¿½ liï¿½u tay nï¿½i mï¿½t biï¿½n cam chï¿½u tß½ng ï¿½i vï¿½ trï¿½
--================================================
function Packet_Frame_On_ResetPos()

	Packet_Frame:SetProperty("UnifiedXPosition", g_Packet_Frame_UnifiedXPosition);
	Packet_Frame:SetProperty("UnifiedYPosition", g_Packet_Frame_UnifiedYPosition);

end
function Packet_Temporary_BtnClick() --?? ??
	PushEvent("UI_COMMAND",201901051)

end
function Packet_OnChongZhi()
	-- local bIsFatigue = Player:GetIsFatigue();
	-- if bIsFatigue ~= nil and bIsFatigue > 0 then
		-- PushDebugMessage("#{CMXT_191210_07}");
		-- return
	-- end
	-- GameProduceLogin:OpenURL(GetWeblink("WEB_LOGON_MAIN"))
	--ï¿½ï¿½i Loan sï¿½a Vi chï¿½nh mï¿½nh sung giï¿½ trï¿½ vï¿½ng chï¿½
	--Chongzhi()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("DuiHuan_GN");
		Set_XSCRIPT_ScriptID(181000);
		Set_XSCRIPT_Parameter(0,2);
		Set_XSCRIPT_ParamCount( 1 );				-- ????
	Send_XSCRIPT() 
end

function Packet_OpenSafeCenter()
	Player:SetSupperPassword();
end
-- bï¿½c hï¿½nh lï¿½ ï¿½iï¿½m ï¿½ï¿½nh sï¿½ kiï¿½n
function Packet_Bag_Click()

	--g_Pcaket_BAG:DoSubAction();	--bï¿½c hï¿½nh lï¿½
end

-- cï¿½ch tß½ng ï¿½iï¿½m ï¿½ï¿½nh sï¿½ kiï¿½n
function Packet_Box_Click()
	--g_Pcaket_BOX:DoSubAction();	--cï¿½ch tß½ng
end
function Packet_OnDuiHuan()
	local bflg =YuanbaoExange()
	if bflg~= 1 then
		return ;
	end
	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("AskOpenDuihuanWindow");
		Set_XSCRIPT_ScriptID(181000);
		Set_XSCRIPT_ParamCount(0);
	Send_XSCRIPT();
end
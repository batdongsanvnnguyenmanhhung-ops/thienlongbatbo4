-----------------------------------------------------------------------------------------------
--ÐÕi cäi mµt l¥n ði. quä thñc không ch¸u n±i r°i.
--
--1 , Bên trái hi®n danh sách ðÕi khu: Máy chü ð« cØ, Tranh Bá Tái, Ði®n Tín, Võng Nång, Song Tuyªn
--2 , Bên phäi hi®n máy chü: Máy chü ð« cØ, Máy chü trôi chäy, Máy chü tìm kiªm, Tranh Bá Tái, Ði®n Tín, Võng Nång, Song Tuyªn

------------------------------------------------------------------------------------------------ Thông tin ðÕi khu --
--Biªn toàn cøc
local g_AreaButtonListImage = "ButtonTuiJian_Normal_L"
local g_AreaButtonListImageSet = "Button16"
local g_nAreaButton = {};				--Nút khu vñc
local g_nAreaButtonInfo = {};		--Khu vñc
local g_nCurSelectListIndex = 0;
local g_nCurSelSubArea = {};
--Dùng ð¬ ðo t¯c ðµ TCP
local lastArea;
local lastServer;
local update_delay=-1;
local selected=0
local SearchOrNormal=-1;
local btnindex=-1;

local ServerName_WillLogin = ""
local ServerDelay_WillLogin = 0

--Biªn liên quan ðªn UI hi¬n th¸ khu vñc máy chü
local g_AreaUI = {
		AreaCtrlCount= 7;
		AreaCtrlInfo = {
			--Must Show: Khi b¢ng 1 thì phäi hi¬n th¸, khi b¢ng 0 thì có th¬ không hi¬n th¸ (phø thuµc vào s¯ lßþng máy chü)
			--Show List: Khi b¢ng 1 thì hi¬n th¸ danh sách khu vñc
			--Cur Show List List: Danh sách khu vñc con cüa khu vñc hi®n tÕi có m· rµng hay không
			--str Name: Tên khu vñc
			[1] = { ctrl = nil, MustShow=1, ShowList=1, CurShowList=0, strName="#e010101#gFF0FA0Khu vñc Vi­n thông", OpenToolTipText="Nh¤p vào ð¬ hi¬n th¸ danh sách khu vñc Ði®n Tín", CloseToolTipText="Nh¤p vào ð¬ ¦n danh sách khu vñc Ði®n Tín" },	--Khu vñc Vi­n thông
			[2] = { ctrl = nil, MustShow=1, ShowList=1, CurShowList=0, strName="#e010101#gFF0FA0Khu vñc MÕng thông", OpenToolTipText="Nh¤p vào ð¬ hi¬n th¸ danh sách khu vñc Võng Thông", CloseToolTipText="Nh¤p vào ð¬ ¦n danh sách khu vñc Võng Thông" },	--Khu vñc MÕng thông
			[3] = { ctrl = nil, MustShow=1, ShowList=1, CurShowList=0, strName="#e010101#gFF0FA0Khu vñc Song tuyªn", OpenToolTipText="Nh¤p vào ð¬ hi¬n th¸ danh sách khu vñc Song Tuyªn", CloseToolTipText="Nh¤p vào ð¬ ¦n danh sách khu vñc Song Tuyªn" },	--Khu vñc Song tuyªn
			};		
				
		CurPage			= 0;		--Khu vñc hi®n tÕi ðang hi¬n th¸
		DefaultPage	= 1;		--Khu vñc m£c ð¸nh hi¬n th¸
		
--Cur Sel Area Index = - 1 ;\t--Khu vñc ðã ch÷n hi®n tÕi
	};	
		
--Thông tin khu vñc máy chü trong Login Server.txt
local g_AreaInfo = {
	iAreaCount = 0;		--S¯ lßþng t±ng khu vñc
	AreaServerInfo = {
		--i Sub Area Count: S¯ lßþng khu vñc con
		--str Area Name: Tên khu vñc con
		--i Area Index: Chï s¯ khu vñc ( 0 ~..)
		--str Area Tip: M©o khu vñc: Hi®n chï dùng ð¬ hi¬n th¸ m©o trong danh sách khu vñc
		--i Recommend Level: C¤p ð« xu¤t, hi®n chï dùng ð¬ hi¬n th¸ "Ð« xu¤t" trong danh sách khu vñc
		[1] = { button={}, iSubAreaCount=0, strAreaName={}, iAreaIndex={}, strAreaTip={}, iRecommendLevel={}, },		--Khu vñc Vi­n thông
		[2] = { button={}, iSubAreaCount=0, strAreaName={}, iAreaIndex={}, strAreaTip={}, iRecommendLevel={}, },		--Khu vñc MÕng thông
		[3] = { button={}, iSubAreaCount=0, strAreaName={}, iAreaIndex={}, strAreaTip={}, iRecommendLevel={}, },		--Khu vñc Song tuyªn
		};
	};
	
----------------------------------------------------------------------------------------------- Thông tin máy chü --
local g_LeftServerButton={};
local g_LeftServerButton_Animate = {};
	
--Nút máy chü
local g_ServerBn = {
	MAX_SERVER_COUNT = 85;    	--S¯ lßþng t¯i ða
	BnServer = {};							--Nút máy chü
	BnServerAnimate = {};				--Mäng nút hi®u Ñng máy chü
	LeftServer={};                     --Nút máy chü khu vñc ADD SUNYAN
	};
		
--Thông tin máy chü
local g_ServerInfo = {
	iServerCount = 0;					--S¯ lßþng máy chü ðßþc ghi
	strServerName = {};				--Tên máy chü
	iServerIndex = {};				--Máy chüIndex
	iServerAreaIndex = {};		--Index khu vñc máy chü
	iLevel = {};							--C¤p ð« xu¤t máy chü
	iServerIsNew = {};				--Máy chü có phäi là máy chü m¾i không?
	iServerStatus = {};				--TrÕng thái máy chü
	};

--1 , Mouse Enter gØi Ping,
--2 , Thay ð±i trang, cái trß¾c ðó phäi vô hi®u
--3 , C¥n biªt trang hi®n tÕi

--D¤u hi®u trang hi¬n th¸ bên phäi hi®n tÕi
local g_iCurShowServer = 0;
local CUR_SHOW_SERVER_RECOMMEND = 1
local CUR_SHOW_SERVER_FLUENCY = 2
local CUR_SHOW_SERVER = 3
local CUR_SHOW_SERVER_SEARCH_BASE = 4 --Nªu là trang thÑ hai, thì BASE+ 1

--Thông tin Ping hi®n tÕi
local g_PingInfo = {
 iShowServer = 0;			--So sánh v¾i g_i Cur Show Server, giá tr¸ có ý nghîa tß½ng tñ
 iAreaIndex = -1;
 iServerIndex = -1;
 };
 
--Thông tin máy chü ðång nh§p g¥n ðây
local g_LastServer = -1;
local g_LastArea   = -1;
local g_LastServerState = -1;
local g_LastServerName = "";

--Khu vñc ðang ch÷n
local g_iCurSelArea = 0;
------------------------------------------------------------------------------
local g_idBackSound = -1;

local g_curSelectArea = -1;
local g_curSelectServer = -1;

--Máy chü ðång nh§p ðang ch÷n
local g_iCurSelLoginServer = -1;

local g_SearchCurPage = 0;				--Trang hi¬n th¸ hi®n tÕi, giá tr¸ b¡t ð¥u t× 1
--Máy chü ðang bäo trì
local StateStop = 4;
--Không hi¬n th¸ trÕng thái
local StatMax = 10;
local g_iNetProvide = -1;		--0 : Ði®n tín
								--1 : MÕng thông
								--2 : Khác
								--3 :M£c Ð¸nh
local g_AllNetProvide = {0,1,2,3}

local g_CriticalSpeed =200;
local g_CriticalSpeed1 =250
local g_CriticalSpeed2 =500
local g_CriticalSpeed3 =1000
--local g_Net Speed ={"#e010101T¯c ðµ mÕng:#c4CFA4CT¯t","#e010101T¯c ðµ mÕng:#cff0000B§n","#e010101T¯c ðµ mÕng:Không xác ð¸nh", "#e010101T¯c ðµ mÕng:#cff0000T¡c ngh¨n" }
local g_NetSpeed ={"#e010101T¯c ðµ mÕng: #c4CFA4CT¯t","#e010101T¯c ðµ mÕng: #cff0000B§n","#e010101T¯c ðµ: Chßa biªt", "#e010101T¯c ðµ mÕng: #cff0000T¡c ngh¨n" }

local g_LastServerPrizeAnimate = --Tài nguyên hi®u Ñng máy chü ðång nh§p l¥n trß¾c
{
	"Server_Last_3",
	"Server_Last_2",
	"Server_Last_1",
	"Server_Last_3",
	"Server_Last_2",
	"Server_Last_1",
	"Server_Last_3", --7
	"Server_Last_2", --8
	"Server_Last_2", --9
	"Server_Last_1", --10
	"Server_Last_1", --11

	"Server_Last_3", --12
	"Server_Last_2", --13
	"Server_Last_1", --14
	"Server_Last_4", --15
}
--end lichengjie

--Ðång ký sñ ki®n on Load
function LoginSelectServer_PreLoad()
	--M· giao di®n ch÷n máy chü
	this:RegisterEvent("GAMELOGIN_OPEN_SELECT_SERVER");
	
	--Ch÷n khu vñc
	this:RegisterEvent("GAMELOGIN_CLOSE_SELECT_SERVER");

	--M· giao di®n ch÷n máy chü
	this:RegisterEvent("GAMELOGIN_SELECT_AREA");

	--Ch÷n ðång nh§p
	this:RegisterEvent("GAMELOGIN_SELECT_LOGINSERVER");

	--Ch÷n có sØ døng proxy không
	this:RegisterEvent("GAMELOGIN_SELECT_USEPROXY");

	--Ðång ký sñ ki®n ch÷n máy chü ðång nh§p
	this:RegisterEvent("GAMELOGIN_SELECT_LOGIN_SERVER");
   
	--Ngß¶i ch½i vào cänh
	this:RegisterEvent("PLAYER_ENTERING_WORLD");
	--Kªt quä ping
	this:RegisterEvent("PING_RESAULT");
	--Máy chü ðång nh§p l¥n trß¾c
	this:RegisterEvent("GAMELOGIN_LASTSELECT_AREA_AND_SERVER");
end

function LoginSelectServer_OnLoad()

	SelectServer_UI_AreaList_Init();		--Kh·i tÕo ði«u khi¬n danh sách khu vñc
	SelectServer_UI_Controls_Init();		--Kh·i tÕo các ði«u khi¬n khu vñc máy chü
	
	--Nh§n thông tin khu vñc và thông tin máy chü ð« xu¤t
	SelectServer_Data_GetAreaInfoAndRecommendServerInfo();
	
	--M· giao di®n
	SelectServer_Frame:SetProperty("AlwaysOnTop", "True");
end

--Có tñ ðµng ð£t s¯ thÑ tñ máy chü ðã ch÷n thành 0 , tránh thay ð±i l¾n trong file .txt
local autoZero = 0;
-- OnEvent
function LoginSelectServer_OnEvent(event)

	if( event == "GAMELOGIN_OPEN_SELECT_SERVER" ) then
		this:Show();
		--Hi¬n th¸ thông tin khu vñc
		SelectServer_AddAllAreaButton();
		--Hi¬n th¸ trang m£c ð¸nh: Máy chü ð« xu¤t
		g_nCurSelectListIndex = g_AreaUI.DefaultPage;
		
		SelectServerEvent_Area_SwitchPage( g_nCurSelectListIndex );
		--Phát nhÕc n«n
		if(g_idBackSound == -1) then
			g_idBackSound = Sound:PlaySound(2110, true);
		end

		return;
	end

	--Vào cänh, d×ng nhÕc n«n
	if(event == "PLAYER_ENTERING_WORLD") then
		if(g_idBackSound ~= -1) then
			Sound:StopSound(g_idBackSound);
			g_idBackSound = -1;
		end
	end

	--Ðóng giao di®n
	if( event == "GAMELOGIN_CLOSE_SELECT_SERVER") then
		this:Hide();
		return;
	end

	--Ch÷n Login Server, ch÷n máy chü ränh r²i nh¤t ðáp Ñng yêu c¥u
	if( event == "GAMELOGIN_SELECT_LOGIN_SERVER") then
		local num = tonumber(arg0);
		for page=2, 7 do
			for index = 1, g_AreaInfo.AreaServerInfo[page].iSubAreaCount do
				if ( num == g_AreaInfo.AreaServerInfo[page].iAreaIndex[index] ) then
					--SelectServer_Area_Show( page, 0 );
					--Xóa t¤t cä trÕng thái
					SelectServer_Area_ClearAllStatus();
					SelectServer_SelectAreaButton( page, index, 1, 0 );
					SelectServer_SelectAreaServer( page, index);
					SelectServerEvent_ServerBn_Clicked(tonumber(arg1),1);
					return;
				end
			end
		end
		return;
	end

	--Ch÷n khu vñc
	if( event == "GAMELOGIN_SELECT_AREA") then
		--Nªu t× giao di®n nh§p tài khoän quay lÕi giao di®n khu vñc
		autoZero = 0;
		local num = tonumber(arg0); --AreaIndex
		for page=2, 7 do
			for index = 1, g_AreaInfo.AreaServerInfo[page].iSubAreaCount do
				if ( num == g_AreaInfo.AreaServerInfo[page].iAreaIndex[index] ) then
					--SelectServer_Area_Show( page, 0 );
					--Xóa t¤t cä trÕng thái
					SelectServer_Area_ClearAllStatus();
					SelectServer_SelectAreaButton( page, index, 1, 0 );
					SelectServer_SelectAreaServer( page, index);
					return;
				end
			end
		end
		
		--Hoàn toàn không cóTìm ,Tài li®u hß¾ng dçn ðã có sñ thay ð±i l¾n
		autoZero = 1;
		--Hi¬n th¸ trang m£c ð¸nh: Máy chü ð« xu¤t
		g_nCurSelectListIndex = g_AreaUI.DefaultPage;
		SelectServerEvent_Area_SwitchPage( g_nCurSelectListIndex );
		return;
	end;

	--Ch÷n ðång nh§p
	if( event == "GAMELOGIN_SELECT_LOGINSERVER") then
		--Nªu t× giao di®n nh§p tài khoän quay lÕi giao di®n khu vñc
		-- if tonumber(arg0) < 0 then
			-- return;
		-- end
		
		if ( g_ServerBn.BnServer[tonumber(arg0)+1]:GetProperty("Disabled")=="False") then
			if(autoZero == 0 )then
				SelectServerEvent_ServerBn_Clicked(tonumber(arg0),0);
			else
				SelectServerEvent_ServerBn_Clicked(0,0);
				autoZero = 0;
			end
		end;
		return;
	end;

	--SØ døng proxy
	if( event == "GAMELOGIN_SELECT_USEPROXY" ) then
		if tonumber(arg0) == 0 then
			g_iNetProvide = 0
			SelectServer_LineSelect:SetCurrentSelect(0)
		elseif tonumber(arg0) == 1 then
			g_iNetProvide = 1
			SelectServer_LineSelect:SetCurrentSelect(1)
		elseif tonumber(arg0) == 2 then
			g_iNetProvide = 2
			SelectServer_LineSelect:SetCurrentSelect(2)
		elseif tonumber(arg0) == 3 then
			g_iNetProvide = 3
			SelectServer_LineSelect:SetCurrentSelect(3)
		end
		return;
	end;


	--Kªt quä ping
	if(event == "PING_RESAULT")then
		local iAreaIndex = tonumber(arg1);
		local iServerIndex = tonumber(arg2);
		local num = tonumber(arg3)
		
		if num == nil or iAreaIndex == nil or iServerIndex == nil then
			return;
		end
		
		--C§p nh§t Tooltips cüa nút máy chü
		SelectServer_Update_Button_Tooltips( iAreaIndex, iServerIndex, num );			
	end

	--Máy chü ðång nh§p l¥n trß¾c
	if( event == "GAMELOGIN_LASTSELECT_AREA_AND_SERVER") then
		local numArea =-1;
		local numServer = -1;
		if(arg0~=nil)then
			numArea = tonumber(arg0);
			g_LastArea = numArea;
		end
		if(arg1~=nil)then
			numServer = tonumber(arg1);
			g_LastServer = numServer;
		end
		if(numArea ~= -1 and numServer~=-1)then
			local have = 0;
			
			for page=2, 7 do
				for index =1, g_AreaInfo.AreaServerInfo[page].iSubAreaCount do
					if ( numArea == g_AreaInfo.AreaServerInfo[page].iAreaIndex[index] ) then
						have = 1;
						break;
					end
				end
				if have == 1 then
					break;
				end
			end			
			if(have == 1)then
				g_LastServerName, g_LastServerState,_,_,_ = GameProduceLogin:GetAreaLoginServerInfo(numArea, numServer);
				SelectServer_Server_Last:SetText(g_LastServerName);
				--Phán ðoán máy chü ðång nh§p l¥n trß¾c có ðang bäo trì không tt 69698
				if (g_LastServerState == StateStop) then
					SelectServer_Server_Last:SetCheck(0);
					SelectServer_Server_Last:Disable();
				else
					SelectServer_Server_Last:Enable();
					--if(g_iCurSelArea == g_LastArea and g_LastServer ==g_iCurSelLoginServer)then
						SelectServer_Server_Last:SetCheck(1);
					--end
				end
				--L¤y khu vñc ðã ch÷n
				--SelectServer_Server_AreaNameShow:SetText(g_iCurSelAreaName);
			else
				SelectServer_Server_Last:SetText("Vô");
				SelectServer_Server_Last:SetCheck(0);
				SelectServer_Server_Last:Disable();
			end
		else
			SelectServer_Server_Last:SetText("Vô");
			SelectServer_Server_Last:SetCheck(0);
			SelectServer_Server_Last:Disable();
			---added by lichengjie
			SelectServer_Server_Last_Animate:SetProperty("Animate", "");
			SelectServer_Server_Last_Animate:SetProperty("Visible", "False");
			---lichengjie
		end
		return;
	end;
end

----------------------------------------------------------------------------------------------- L¤y dæ li®u --
--L¤y thông tin khu vñc và thông tin máy chü ð« xu¤t (ð£t · ðây vì d­ dàng, và b¡t buµc m÷i lúc)
function SelectServer_Data_GetAreaInfoAndRecommendServerInfo()
	g_AreaInfo.iAreaCount = GameProduceLogin:GetServerAreaCount();
	local strAreaName = "Không có máy chü";
	local iLoginServerCount = -1;
	local ServerName;
	local ServerStatus;
	local RecommendLevel;
	local IsNew;	
	--Xóa nµi dung
	for i = 1, 7 do
		g_AreaInfo.AreaServerInfo[i].iSubAreaCount = 0;
	end		
	
	for index = 0, g_AreaInfo.iAreaCount - 1 do			
		local strAreaName = GameProduceLogin:GetServerAreaName(index);

		local iSubAreaCount = g_AreaInfo.AreaServerInfo[1].iSubAreaCount + 1;
		g_AreaInfo.AreaServerInfo[1].iSubAreaCount = iSubAreaCount; 
		g_AreaInfo.AreaServerInfo[1].strAreaName[iSubAreaCount] = strAreaName;
		g_AreaInfo.AreaServerInfo[1].iAreaIndex[iSubAreaCount] = index;
		g_AreaInfo.AreaServerInfo[1].strAreaTip[iSubAreaCount] = GameProduceLogin:GetServerAreaDis(index);
		g_AreaInfo.AreaServerInfo[1].iRecommendLevel[iSubAreaCount] = 0

		--Ð£t tên.
		iLoginServerCount = GameProduceLogin:GetAreaLoginServerCount(index);
		if(iLoginServerCount > g_ServerBn.MAX_SERVER_COUNT) then
			iLoginServerCount=g_ServerBn.MAX_SERVER_COUNT;
		end
	end
end

--Ði«n t¤t cä thông tin khu vñc
function SelectServer_AddAllAreaButton()		
	g_nAreaButton = {};
	g_nAreaButtonInfo = {};
	for BigArea = 1, g_AreaUI.AreaCtrlCount do
		g_AreaUI.AreaCtrlInfo[BigArea].ctrl = nil;
	end
		
	--Hi¬n th¸ khu vñc l¾n
	--for iBigArea=1, g_AreaUI.AreaCtrlCount do	--7	
		--TÕo ði«u khi¬n khu vñc l¾n
		--SelectServer_AddBigArea( iBigArea );
		--SelectServer_AddAreaButtonInfo( 0, iBigArea, -1 );
		--TÕo ði«u khi¬n khu vñc nhö
		for iSubArea=1, g_AreaInfo.AreaServerInfo[1].iSubAreaCount do
			local SubAreaButton = g_ServerBn.LeftServer[iSubArea]
			SubAreaButton:SetText("#e010101#gFF0FA0"..g_AreaInfo.AreaServerInfo[1].strAreaName[iSubArea])
			SubAreaButton:SetToolTip( g_AreaInfo.AreaServerInfo[1].strAreaTip[iSubArea] );
			SubAreaButton:Show()
			g_AreaInfo.AreaServerInfo[1].button[iSubArea] = SubAreaButton;
			table.insert(g_nAreaButton, SubAreaButton)
			SelectServer_AddAreaButtonInfo( 1, 1, iSubArea );
		end							
	--end

	SelectServer_Area_ClearAllBigAreaShowListStatus();
	--SelectServer_Frame2_List:Flash();
end

--L¤y thông tin máy chü cüa khu vñc ðã ch÷n
function SelectServer_Data_GetServerInfo( iAreaIndex )
	
	local iServerCount = GameProduceLogin:GetAreaLoginServerCount(iAreaIndex);
	if(iServerCount > g_ServerBn.MAX_SERVER_COUNT) then
		iServerCount = g_ServerBn.MAX_SERVER_COUNT;
	end
	g_ServerInfo.iServerCount = iServerCount;
	
	for index=0, iServerCount-1 do
		g_ServerInfo.strServerName[index+1]
		,g_ServerInfo.iServerStatus[index+1]
		,g_ServerInfo.iLevel[index+1]
		,g_ServerInfo.iServerIsNew[index+1]
		= GameProduceLogin:GetAreaLoginServerInfo(iAreaIndex, index);
				
		g_ServerInfo.iServerIndex[index+1] = index;
		g_ServerInfo.iServerAreaIndex[index+1] = iAreaIndex;
	end	
end

--L¤y t¤t cä kªt quä tìm kiªm
function SelectServer_Data_GetSearchServerInfo( szSearchName )

	local iServerCount = GameProduceLogin:SetLoginServerKeyword(szSearchName);
	--Tính s¯ trang
	if iServerCount == 85 then
		g_SearchServerPage = 1;
	else
		g_SearchServerPage = math.floor( iServerCount/(g_ServerBn.MAX_SERVER_COUNT-1) );
		if math.mod(iServerCount, (g_ServerBn.MAX_SERVER_COUNT-1)) > 0 then
			g_SearchServerPage = g_SearchServerPage +1;
		end
	end
	
	g_SearchServerInfo.iServerCount = iServerCount;
	
	for index=0, iServerCount-1 do
		g_SearchServerInfo.strServerName[index+1],
		g_SearchServerInfo.iServerStatus[index+1],
		g_SearchServerInfo.iLevel[index+1],
		g_SearchServerInfo.iServerIsNew[index+1],
		_,
		g_SearchServerInfo.iServerAreaIndex[index+1],
		_,
		g_SearchServerInfo.iServerIndex[index+1]
		,g_SearchServerInfo.iServerPrizeLevel[index+1]
		,g_SearchServerInfo.iServerVersion[index+1]
		 = GameProduceLogin:GetKeywordLoginServerInfo(index);
	end
		
end

----------------------------------------------------------------------------------------------- Hi¬n th¸ dæ li®u --
--Hi¬n th¸ thông tin máy chü
function SelectServer_Data_ShowServer()

	for index = 1, g_ServerInfo.iServerCount do
			
		g_ServerBn.BnServer[index]:Enable();
		g_ServerBn.BnServer[index]:Show();
			
		local strName = g_ServerInfo.strServerName[index];
		if(g_ServerInfo.iServerIsNew[index]==1)then
			strName = strName.."(Tân)"; --(Tân)
		end;
		local iServer = g_ServerInfo.iServerStatus[index]
		if(0 == iServer) then
			strName = "#cff0000#e010101"..strName.."#cffffff";
		elseif(1 == iServer) then
			strName = "#cff8a00#e010101"..strName.."#cffffff";
		elseif(2 == iServer) then
			strName = "#cECE58D#e010101"..strName.."#cffffff";
		elseif(3 == iServer) then
			strName = "#c4CFA4C#e010101"..strName.."#cffffff";
		else
			strName = "#c959595#e010101"..strName.."#cffffff";
			g_ServerBn.BnServer[index]:Disable();
		end
		--BÕo mãn Modify 2022 - 5 - 19 00 : 30 : 24
		g_ServerBn.BnServer[index]:SetText(strName);	--SØa màu tiêu ð« trong trß¶ng hþp bình thß¶ng
		--Hi®u Ñng
		if 0 == iServer then	--Máy chü khu vñc bÕo mãn thì hi¬n th¸ hi®u Ñng
			g_ServerBn.BnServerAnimate[index]:SetProperty("Animate", "TuiJianServer");--Ch÷n mµt hi®u Ñng tß½ng Ñng t× 3 hi®u Ñng, mäng hi®u Ñng viªt thª nào?
			g_ServerBn.BnServerAnimate[index]:SetProperty("Visible", "True");--Ð£t hi®u Ñng thành hi¬n th¸
		end

		local strStatus = SelectServer_UI_GetServerStatusString(g_ServerInfo.iServerStatus[index], -1 );
	 	g_ServerBn.BnServer[index]:SetToolTip( strStatus );
	    
	end

end

-----------------------------------------------------------------------------------------------------------------------------------
--C§p nh§t Tooltips cüa nút máy chü
function SelectServer_Update_Button_Tooltips( iAreaIndex, iServerIndex, speed ) 

	if g_iCurShowServer ~= g_PingInfo.iShowServer or 
		g_PingInfo.iAreaIndex ~= iAreaIndex or 
		g_PingInfo.iServerIndex ~= iServerIndex then
		return;
	end
				
	--Hi®n tÕi ðang hi¬n th¸ máy chü thông thß¶ng
	if g_iCurShowServer == CUR_SHOW_SERVER then
		for index =1, g_ServerInfo.iServerCount do
			if iServerIndex == g_ServerInfo.iServerIndex[index] and iAreaIndex == g_ServerInfo.iServerAreaIndex[index] then
				local strStatus = SelectServer_UI_GetServerStatusString(g_ServerInfo.iServerStatus[index], speed );
				g_ServerBn.BnServer[index]:SetToolTip(strStatus);
				return;
			end
		end 
	end	
end
			
--Ch¸u trách nhi®m m· rµng danh sách ðÕi khu (khi có th¬ m· rµng), và thiªt l§p trÕng thái cüa nút ðÕi khu tß½ng Ñng
function SelectServer_SelectAreaButton( iBigArea, iSubArea, selected, flash )
	if iBigArea <= 1 or iBigArea > g_AreaUI.AreaCtrlCount then
		return
	end
	if iSubArea <=0 or iSubArea > g_AreaInfo.AreaServerInfo[iBigArea].iSubAreaCount then
		return
	end
	
	--Xóa trÕng thái nút khu vñc
	SelectServer_Area_ClearAllStatus();
		
	--TrÕng thái cài ð£t Netcom, Telecom, Song tuyªn
	if g_AreaUI.AreaCtrlInfo[iBigArea].ShowList > 0 then
		SelectServer_Area_SubAreaButtonUpdate( iBigArea, iSubArea, flash );
	end
	
	--SelectServer_Frame2_List:Flash();	
	
end

function SelectServerEvent_LastServer_Cliecked()
	if(g_LastArea ~=-1 and g_LastServer ~= -1)then	
		for i=2, 7 do
			
			for index =1, g_AreaInfo.AreaServerInfo[i].iSubAreaCount do
				if ( g_LastArea == g_AreaInfo.AreaServerInfo[i].iAreaIndex[index] ) then
					SelectServer_SelectAreaButton( i, index, 1, 0 );
					SelectServer_SelectAreaServer( i, index);
					SelectServerEvent_ServerBn_Clicked(g_LastServer,1);
					return;
				end
			end
			
		end
	end
	
	return;
end

--Ch÷n mµt khu vñc: bên phäi hi¬n th¸ t¤t cä máy chü cüa khu vñc này page: 1 ~ 6 , index: 1 ~...
function SelectServer_SelectAreaServer(page, index)
	selected = 0;
	SelectServer_Help2_Text:SetText("#cfff263Vui lòng ch÷n máy chü")

	--Ghi lÕi chï møc khu vñc hi®n tÕi ðã ch÷n.
	g_iCurSelArea = g_AreaInfo.AreaServerInfo[page].iAreaIndex[index];
	g_iCurSelLoginServer = -1;

	g_AreaUI.CurPage = page;

	--Ð£t tên cho lña ch÷n
	SelectServer_Server_AreaNameShow:SetText( "#e010101#gFF0FA0"..g_AreaInfo.AreaServerInfo[page].strAreaName[index]);
	
	--Hi¬n th¸ giao di®n máy chü
	SelectServer_UI_ShowServerUI();
	g_iCurShowServer = CUR_SHOW_SERVER;
	
	--†n nút khu vñc.
	SelectServer_HideServerBn();
	--L¤y thông tin máy chü cüa khu vñc ðã ch÷n
	SelectServer_Data_GetServerInfo( g_iCurSelArea );
	--Hi¬n th¸ thông tin máy chü
	SelectServer_Data_ShowServer();
	SelectServer_NotFlashAll();
end

--------------------------------------------------------------------------------------------------------------
--
--Ch÷n mµt máy chü ðång nh§p t× danh sách ð« xu¤t: index( 1 ~ 12 )
function SelectServerEvent_RecommendBn_Cliecked(index)
	
end;

--------------------------------------------------------------------------------------------------------------
--Ch÷n máy chü mßþt: index( 1 ~ 12 )
function SelectServerEvent_FluencyBn_Cliecked(index)

end;

--Ch÷n mµt máy chü index( 0 ~ 84 )
function SelectServerEvent_ServerBn_Clicked(index,flash)
	if(g_ServerBn.BnServer[index+1]:GetProperty("Disabled")=="True") then
		return;
	end
	lastArea=g_iCurSelArea;
	lastServer=g_iCurSelLoginServer;
	selected = 1; 
	btnindex=index
	--GameProduceLogin:PingServer(g_iCurSelArea,index);
	SearchOrNormal=1;
	--Ghi nh¾ máy chü ðång nh§p hi®n tÕi
	g_iCurSelLoginServer = index;

	if(g_LastServer == g_iCurSelLoginServer and g_LastArea == g_iCurSelArea)then
		SelectServer_Server_Last:SetCheck(1);
	else
		SelectServer_Server_Last:SetCheck(0);
	end

	SelectServer_NotFlashAll();
		--Khuyên dùng máy chü proxy
    LoginSelectServer_RecommendNetProvider();

	--Thiªt l§p trÕng thái ch÷n nút b¤m.
	g_ServerBn.BnServer[index+1]:SetCheck(1);
	
	if(lastArea == nil or lastServer == nil) then
		return
	end

	if(lastArea ~= g_iCurSelArea or lastServer~=g_iCurSelLoginServer) then
		-- SelectServer_Help2_Text:SetText("#e010101#H"..g_ServerInfo.strServerName[index+1] )
	end	
end

function SelectServer_NotFlashAll()
	for i=1,g_ServerBn.MAX_SERVER_COUNT do
		--g_ServerBn.BnServer[i]:FlashMe(0);
		g_ServerBn.BnServer[i]:SetCheck(0);
	end
end

--Nh¤p ðúp ð¬ ch÷n máy chü. index( 0 ~ 84 )
function SelectServerEvent_ServerBn_DoubleClicked(index)
	--Ch÷n mµt máy chü ðång nh§p
	SelectServerEvent_ServerBn_Clicked(index,0);

	--Xác nh§n ch÷n máy chü
	SelectServerEvent_SelectOk();

end;

--Nh¤p ðúp ð¬ ch÷n máy chü.
function SelectServerEvent_LastServer_DoubleClick()

	--Ch÷n mµt máy chü ðång nh§p
	SelectServerEvent_LastServer_Cliecked();

	--Xác nh§n ch÷n máy chü
	SelectServerEvent_SelectOk();

end;

--Nh¤p ðúp ð¬ ch÷n máy chü. index( 1 ~ 12 )
function SelectServerEvent_FluencyBn_DoubleClieck(index)
	--Ch÷n mµt máy chü ðång nh§p
	SelectServerEvent_FluencyBn_Cliecked(index);

	--Xác nh§n ch÷n máy chü
	SelectServerEvent_SelectOk();

end;

--Hi¬n th¸ giao di®n máy chü
function SelectServer_UI_ShowServerUI()
	SelectServer_Frame2_Sub4:Hide();
	SelectServer_Frame2_Sub1:Hide();
	SelectServer_Frame2_Sub2:Show();
	--SelectServer_Frame2_Sub2:StartFade(0,1,0.3);
		
end

--Nút tìm kiªm
function SelectServerEvent_Search_OK()
	local szSearchName = SelectServer_Server_SearchName:GetText();
	--LoÕi bö khoäng tr¡ng ð¥u cu¯i chu²i
	szSearchName = string.gsub(szSearchName, "^%s*(.-)%s*$", "%1");
	SelectServer_Server_SearchName:SetText(szSearchName)
	if (szSearchName == "") then
		return;
	end

	--Xóa toàn bµ trÕng thái nút khu vñc
	SelectServer_Area_ClearAllStatus();

	--L¤y t¤t cä kªt quä tìm kiªm
	SelectServer_Data_GetSearchServerInfo( szSearchName );

	--Hi¬n th¸ giao di®n máy chü
	SelectServer_UI_ShowServerUI();

	g_bSearch = 1;
	g_SearchCurPage = 0;
	g_AreaUI.CurPage = 0;		--Ð£t nút chßa ch÷n khu vñc hi®n tÕi

	if ( g_SearchServerInfo.iServerCount == 0) then
		SelectServer_Server_AreaNameShow:SetText("Không Tìm kªt quä phù hþp"); --Không Tìm kªt quä phù hþp
	else
		SelectServer_Server_AreaNameShow:SetText("Kªt quä tìm kiªm");	--Kªt quä tìm kiªm
	end

	--Hi¬n th¸ thông tin máy chü -- hi¬n th¸ trang ð¥u
	SelectServer_Data_ShowSearchServer( 1 );	
end

--M· rµng danh sách khu vñc
function SelectServer_Area_Show( page, mustOpen )

	if page < 1 or page > g_AreaUI.AreaCtrlCount then
		return
	end
	
	--Ð¥u tiên tính toán s¯ lßþng control khu vñc c¥n hi¬n th¸
	local iShowAreaCtrlCount = 0;
	for i=1, g_AreaUI.AreaCtrlCount do
		if g_AreaUI.AreaCtrlInfo[i].MustShow > 0 or g_AreaInfo.AreaServerInfo[i].iSubAreaCount > 0 then
			iShowAreaCtrlCount = iShowAreaCtrlCount + 1;
		end
	end
	
	--S¡p xªp control bên trái: pos là v¸ trí cüa control tiªp theo
	local pos = tonumber( g_AreaUI.PagePosTop );
	local iShowCtrlCount = 0;	--Dùng cho s¯ lßþng control khu vñc ðã hi¬n th¸ trong vòng l£p bên dß¾i
	g_AreaUI.ServerListCtrl : Hide();
			
	for iCtrlIndex=1, g_AreaUI.AreaCtrlCount do
	
		--Xóa trÕng thái n±i b§t nút
		g_AreaUI.AreaCtrlInfo[iCtrlIndex].ctrl:SetCheck(0);
		
		--Ð¥u tiên xác ð¸nh có hi¬n th¸ hay không
		if g_AreaUI.AreaCtrlInfo[iCtrlIndex].MustShow > 0 or g_AreaInfo.AreaServerInfo[iCtrlIndex].iSubAreaCount > 0 then
		
			--Hi¬n th¸ control khu vñc
			g_AreaUI.AreaCtrlInfo[iCtrlIndex].ctrl : SetProperty( "AbsoluteYPosition", tostring(pos) );			
			pos = pos + tonumber( g_AreaUI.StepSize );
			
			--Hi¬n th¸ ði«u khi¬n danh sách, nªu page ðang m· rµng hi®n tÕi thì không m· rµng næa.
			if iCtrlIndex == page and g_AreaUI.AreaCtrlInfo[iCtrlIndex].ShowList > 0 then
				if g_AreaUI.AreaCtrlInfo[iCtrlIndex].CurShowList == 0 or mustOpen == 1 then
					g_AreaUI.ServerListCtrl : Show();
	     			g_AreaUI.ServerListCtrl : SetProperty( "AbsoluteYPosition", tostring( pos ) );
					pos = pos + tonumber( g_AreaUI.ListHeight ) + tonumber( g_AreaUI.StepSize ) * (g_AreaUI.AreaCtrlCount - iShowAreaCtrlCount);
					g_AreaUI.AreaCtrlInfo[iCtrlIndex].CurShowList = 1;
				else
					g_AreaUI.AreaCtrlInfo[iCtrlIndex].CurShowList = 0;						
				end	
			else
				g_AreaUI.AreaCtrlInfo[iCtrlIndex].CurShowList = 0;			
			end
			
			--Hi¬n th¸ tên ðÕi khu
			local strName = "";
			if g_AreaUI.AreaCtrlInfo[iCtrlIndex].ShowList > 0 then	--XØ lý là Ði®n tín, Võng thông, Song tuyªn
				strName = "+";
				g_AreaUI.AreaCtrlInfo[iCtrlIndex].ctrl:SetCheck(0);	--Nªu chßa m· rµng, xác nh§n là trÕng thái chßa ch÷n
				if g_AreaUI.AreaCtrlInfo[iCtrlIndex].CurShowList == 1 then
					strName = "-";
					g_AreaUI.AreaCtrlInfo[iCtrlIndex].ctrl:SetCheck(1);	--Nªu ðã m· rµng, xác nh§n là trÕng thái ðã ch÷n
				end		
			end
			g_AreaUI.AreaCtrlInfo[iCtrlIndex].ctrl : SetText( strName..g_AreaUI.AreaCtrlInfo[iCtrlIndex].strName );
				
			if iCtrlIndex == page and page ~= g_AreaUI.CurPage then
				g_AreaUI.AreaCtrlInfo[iCtrlIndex].ctrl:SetCheck(1);
			end
				
		else
    		g_AreaUI.AreaCtrlInfo[iCtrlIndex].ctrl : Hide();
		end
		
	end	
		
	g_AreaUI.CurPage = page;
	
	--Hi¬n th¸ nµi dung danh sách ti¬u khu
	if g_AreaUI.AreaCtrlInfo[page].ShowList > 0 then
		SelectServerEvent_Area_ShowSubArea( page );
    end
	
end

--†n nút login server
function SelectServer_HideServerBn()

	local index;
	for index = 1, g_ServerBn.MAX_SERVER_COUNT  do
 		g_ServerBn.BnServer[index]:Hide();
		g_ServerBn.BnServer[index]:SetToolTip("");
		g_ServerBn.BnServerAnimate[index]:SetProperty("Animate","");
		g_ServerBn.BnServerAnimate[index]:SetProperty("Visible","False");
 	end
 	
 	SelectServer_UpPage:Hide();
	SelectServer_DownPage:Hide();

end

--Trä v« chu²i:TrÕng thái:xx #r T¯c ðµ mÕng:yy #r Ðµ tr­ mÕng:zz
function SelectServer_UI_GetServerStatusString( iStatus, iNetSpeed )
	
	--TrÕng thái
	local strStatus;
	if(0 == iStatus) then
		strStatus = "#e010101#cff0000Ðông ngh©t#cffffff"	--"#e010101#cff0000Quá täi#cffffff";
	elseif(1 == iStatus) then
		strStatus = "#e010101#c9E5705B§n#cffffff"	--"#e010101#c9E5705B§n#cffffff";
	elseif(2 == iStatus) then
		strStatus = "#e010101#cECE58DT¯t#cffffff"	--"#e010101#cECE58DT¯t#cffffff";
	elseif(3 == iStatus) then
		strStatus = "#e010101#c4CFA4CR¤t t¯t#cffffff"	--"#e010101#c4CFA4CTuy®t häo#cffffff";
	else
		strStatus = "#e010101#c959595Bäo trì#cffffff"	--"#e010101#c959595bäo trì#cffffff";
	end
	--BÕo mãn Modify 2022 - 5 - 19 00 : 30 : 24
	strStatus = "#e010101#cff0000Ðông ngh©t#cffffff"
	--T¯c ðµ mÕng
	local strSpeed = g_NetSpeed[3];
	local strDelay = "Chßa rõ";	--"Chßa biªt";
	if ( iNetSpeed >= 0 ) then
		if ( iNetSpeed <= g_CriticalSpeed ) then
			strSpeed = g_NetSpeed[1];
		elseif ( iNetSpeed <= g_CriticalSpeed2 ) then
			strSpeed = g_NetSpeed[2];
		elseif ( iNetSpeed <= g_CriticalSpeed3 ) then
			strSpeed = g_NetSpeed[4];
		else
			strSpeed = g_NetSpeed[3];
		end
		strDelay = tostring(iNetSpeed);
	end
	
	--TrÕng thái:xxx T¯c ðµ mÕng:yyy Ðµ tr­ mÕng:zzz
	local strRet = "TrÕng thái: "..strStatus;		--.."#r"..strSpeed.."#r#{DLYHQF_12121331}"..strDelay;
	return strRet;
	
end
function Refresh_LeftMenu()

end
function SelectServerEvent_ServerLeft_Clicked(nIndex)
    
end
function SelectServerEvent_ListContentItemClickNew () --Thay ð±i tÕi ðây [ 20180406 ] phß½ng án, sØ døng ði«u khi¬n List Box Menu
	
end
function ServerCompound_Info_LeftLoad()
	
end
function SelectServerEvent_OpenCGWindow()
	local bRet = Lua_CgPreloadCurVideo()
	if bRet > 0 then
		Lua_CgPlayVideo()
	end

end
----------------------------------------------------------------------------------------------- Chuµt Nh¤p chuµt --
function SelectServer_Area_KeepSubAreaStatus( nIndex )
	--Xóa bö t¤t cä trÕng thái ðã ch÷n
	local BigArea = g_nAreaButtonInfo[nIndex].BigArea;
	for SubArea = 1, g_AreaInfo.AreaServerInfo[BigArea].iSubAreaCount do
		if nil ~= g_AreaInfo.AreaServerInfo[BigArea].button[SubArea] then
			g_AreaInfo.AreaServerInfo[BigArea].button[SubArea]:SetProperty("CheckMode", "0");
		end
	end
	
	if g_nCurSelSubArea ~= nil then
		local iBigArea = g_nCurSelSubArea.iBigArea;
		local iSubArea = g_nCurSelSubArea.iSubArea;
		if iBigArea ~= nil and iSubArea ~= nil and g_AreaInfo.AreaServerInfo[iBigArea] ~= nil and g_AreaInfo.AreaServerInfo[iBigArea].button[iSubArea] ~= nil then
			
			g_AreaInfo.AreaServerInfo[iBigArea].button[iSubArea]:SetProperty("CheckMode", "1");
		end
	end

end

--Nh¤p vào vùng ði«u khi¬n
function SelectServerEvent_ListContentItemClick()
	local sPos,ePos = string.find(arg0, "_auto_element")
	local CurClickIndex = tonumber(string.sub(arg0, ePos + 1, -1))
	if CurClickIndex + 1 > 0 then
		g_nCurSelectListIndex =	CurClickIndex + 1
	else
		return
	end
	
	SelectServerEvent_Area_SwitchPage( g_nCurSelectListIndex );
end

--Chuy¬n sang trang chï ð¸nh, n Index có th¬ là ðÕi khu ho£c ti¬u khu
function SelectServerEvent_Area_SwitchPage( nIndex )
	--Xóa t¤t cä trÕng thái
	SelectServer_Area_ClearAllStatus();
	--Làm m¾i trÕng thái nút vùng
	SelectServerEvent_AreaButtonUpdate( nIndex, 0 );
	--Làm m¾i server tß½ng Ñng vùng
	SelectServerEvent_AreaUpdate( nIndex );
	
end

function SelectServerEvent_AreaButtonUpdate( nIndex, flash )
	if nIndex <= 0 or nIndex > table.getn(g_nAreaButton) then
		return
	end
	if nil == g_nAreaButton[nIndex] or nil == g_nAreaButtonInfo[nIndex] then
		return 
	end
	SelectServer_Area_SubAreaButtonUpdate( g_nAreaButtonInfo[nIndex].BigArea, g_nAreaButtonInfo[nIndex].SubArea, flash );
end

--Nh¤p nút ti¬u khu, c§p nh§t trÕng thái nút tØ khu
function SelectServer_Area_SubAreaButtonUpdate( iBigArea, iSubArea, flash )
	if iBigArea <= 0 or iBigArea > g_AreaUI.AreaCtrlCount then
		return
	end
	if iSubArea <=0 or iSubArea > g_AreaInfo.AreaServerInfo[iBigArea].iSubAreaCount then
		return
	end
	
	--Hi¬n th¸ t¤t cä tØ khu thuµc ðÕi khu hi®n tÕi, vì trß¾c ðó ðã ¦n hªt r°i. H×
	for SubArea = 1, g_AreaInfo.AreaServerInfo[iBigArea].iSubAreaCount do
		if nil ~= g_AreaInfo.AreaServerInfo[iBigArea].button[SubArea] then
			g_AreaInfo.AreaServerInfo[iBigArea].button[SubArea]:Show();	--TØ khu hi¬n th¸ t¤t cä
			g_AreaInfo.AreaServerInfo[iBigArea].button[SubArea]:SetProperty("CheckMode", "0");
			if g_AreaInfo.AreaServerInfo[iBigArea].iRecommendLevel[SubArea] > 0 then
				--g_AreaInfo.AreaServerInfo[iBigArea].button[SubArea]:AddTextTextAndImage( "#-50#e010101#gFF0FA0"..g_AreaInfo.AreaServerInfo[iBigArea].strAreaName[SubArea] ,"","");
			else
				--g_AreaInfo.AreaServerInfo[iBigArea].button[SubArea]:AddTextTextAndImage( "    #e010101#gFF0FA0"..g_AreaInfo.AreaServerInfo[iBigArea].strAreaName[SubArea] ,"","");
			end
		end
	end
	
	--Thiªt l§p trÕng thái nút ðÕi khu s· thuµc
	if nil ~= g_AreaUI.AreaCtrlInfo[iBigArea] and nil ~= g_AreaUI.AreaCtrlInfo[iBigArea].ctrl then
		g_AreaUI.AreaCtrlInfo[iBigArea].ctrl:SetProperty("CheckMode", "1");
	end
	
	--Thiªt l§p trÕng thái nút tØ khu
	if nil ~= g_AreaInfo.AreaServerInfo[iBigArea].button[iSubArea] then
		g_AreaInfo.AreaServerInfo[iBigArea].button[iSubArea]:SetProperty("CheckMode", "1");
		g_nCurSelSubArea.iBigArea = iBigArea;
		g_nCurSelSubArea.iSubArea = iSubArea;
		if flash > 0 then
			if g_AreaInfo.AreaServerInfo[iBigArea].iRecommendLevel[iSubArea] > 0 then
				--g_AreaInfo.AreaServerInfo[iBigArea].button[iSubArea]:AddTextTextAndImage( "#b#-50#e010101#gFF0FA0"..g_AreaInfo.AreaServerInfo[iBigArea].strAreaName[iSubArea] ,"","");
			else
				--g_AreaInfo.AreaServerInfo[iBigArea].button[iSubArea]:AddTextTextAndImage( "#b    #e010101#gFF0FA0"..g_AreaInfo.AreaServerInfo[iBigArea].strAreaName[iSubArea] ,"","");
			end
		end
	end
	
end

--Nh¤p nút ðÕi khu, c§p nh§t trÕng thái nút ðÕi khu
function SelectServer_Area_BigAreaButtonUpdate( iBigArea, flash )
	if iBigArea <= 0 or iBigArea > g_AreaUI.AreaCtrlCount then
		return
	end
	
	--Ð£t t¤t cä trÕng thái thành không hi¬n th¸ trß¾c
	local iOldCurShowList = g_AreaUI.AreaCtrlInfo[iBigArea].CurShowList;
	SelectServer_Area_ClearAllBigAreaShowListStatus();
	
	--Các khu vñc khác, nªu ðang m· rµng thì ðóng lÕi; nªu ðang ðóng thì m· rµng
	if g_AreaUI.AreaCtrlInfo[iBigArea].ShowList > 0 then
		if iOldCurShowList > 0 then
			g_AreaUI.AreaCtrlInfo[iBigArea].CurShowList = 0;
			
			--Ð£t thành không ðßþc ch÷n, không nh¤p nháy
			g_AreaUI.AreaCtrlInfo[iBigArea].ctrl:SetProperty("CheckMode", "0");
		
		else			
			g_AreaUI.AreaCtrlInfo[iBigArea].CurShowList = 1;
			g_AreaUI.AreaCtrlInfo[iBigArea].ctrl:SetToolTip( g_AreaUI.AreaCtrlInfo[iBigArea].CloseToolTipText );
			
			g_AreaUI.AreaCtrlInfo[iBigArea].ctrl:SetProperty("CheckMode", "1");
			if flash > 0 then
				--g_AreaUI.AreaCtrlInfo[iBigArea].ctrl:AddTextCatalogTextAndImage("#b"..g_AreaUI.AreaCtrlInfo[iBigArea].strName,g_AreaButtonListImage,g_AreaButtonListImageSet);
			end
			
			--Hi¬n th¸ t¤t cä khu vñc con
			for SubArea = 1, g_AreaInfo.AreaServerInfo[iBigArea].iSubAreaCount do
				if nil ~= g_AreaInfo.AreaServerInfo[iBigArea].button[SubArea] then
					g_AreaInfo.AreaServerInfo[iBigArea].button[SubArea]:Show();	--TØ khu hi¬n th¸ t¤t cä
					g_AreaInfo.AreaServerInfo[iBigArea].button[SubArea]:SetProperty("CheckMode", "0");
						
					if g_AreaInfo.AreaServerInfo[iBigArea].iRecommendLevel[SubArea] > 0 then
						--g_AreaInfo.AreaServerInfo[iBigArea].button[SubArea]:AddTextTextAndImage( "#-50#e010101#gFF0FA0"..g_AreaInfo.AreaServerInfo[iBigArea].strAreaName[SubArea] ,"","");
					else
						--g_AreaInfo.AreaServerInfo[iBigArea].button[SubArea]:AddTextTextAndImage( "    #e010101#gFF0FA0"..g_AreaInfo.AreaServerInfo[iBigArea].strAreaName[SubArea] ,"","");
					end
				end
			end
			
		end
	end	
	
end

--Ðáp Ñng sñ ki®n nút cüa khu vñc ðßþc ch÷n
function SelectServerEvent_AreaUpdate( nIndex )
	--— ðây c¥n xóa trÕng thái nút trß¾c ðó trß¾c, lß¶i tìm quá
	
	for i=1,20 do
		if i ~= tonumber(nIndex) then
		    g_ServerBn.LeftServer[i]:SetCheck(0);
		end
	end
	if nIndex <= 0 or nIndex > table.getn(g_nAreaButton) then
		return
	end
	if nil == g_nAreaButton[nIndex] or nil == g_nAreaButtonInfo[nIndex] then
		return 
	end
	SelectServer_Area_SubAreaUpdate( g_nAreaButtonInfo[nIndex].BigArea, g_nAreaButtonInfo[nIndex].SubArea );	
end

--Nh¤n nút khu vñc nhö, hi¬n th¸ t¤t cä máy chü trong khu vñc hi®n tÕi
function SelectServer_Area_SubAreaUpdate( iBigArea, iSubArea )
	if iBigArea <= 0 or iBigArea > g_AreaUI.AreaCtrlCount then
		return
	end
	if iSubArea <=0 or iSubArea > g_AreaInfo.AreaServerInfo[iBigArea].iSubAreaCount then
		return
	end
	--Bên phäi hi¬n th¸ t¤t cä máy chü trong khu vñc con
	SelectServer_SelectAreaServer( iBigArea, iSubArea );	
end

--Nh¤n nút khu vñc l¾n
function SelectServer_Area_BigAreaUpdate( iBigArea )
	if iBigArea <= 0 or iBigArea > g_AreaUI.AreaCtrlCount then
		return
	end
	selected = 0;
	SelectServer_Help2_Text:SetText("#cfff263Vui lòng ch÷n máy chü")
	
	--TrÕng thái m· rµng hay không ðã ðßþc c§p nh§t. Chï c¥n ki¬m tra xem có c¥n hi¬n th¸ khu vñc con hay không
	if g_AreaUI.AreaCtrlInfo[iBigArea].ShowList > 0 then
		if g_AreaUI.AreaCtrlInfo[iBigArea].CurShowList > 0 then
			--Hi¬n th¸ máy chü phân khu ð¥u tiên, và ch÷n ði«u khi¬n phân khu
			SelectServer_Area_SubAreaButtonUpdate( iBigArea, 1, 0 );
			
			SelectServer_Area_SubAreaUpdate( iBigArea, 1 );
		end
	end
		
end

--Ð£t t¤t cä trÕng thái thành không hi¬n th¸
function SelectServer_Area_ClearAllBigAreaShowListStatus()

	for i=0, g_AreaUI.AreaCtrlCount do
		if g_AreaUI.AreaCtrlInfo[i] ~= nil and g_AreaUI.AreaCtrlInfo[i].ctrl ~= nil then
			g_AreaUI.AreaCtrlInfo[i].CurShowList = 0;
			g_AreaUI.AreaCtrlInfo[i].ctrl:SetToolTip( g_AreaUI.AreaCtrlInfo[i].OpenToolTipText );
		end
	end
end

--Xóa t¤t cä trÕng thái cüa ði«u khi¬n khu vñc
function SelectServer_Area_ClearAllStatus()

	for BigArea = 1, g_AreaUI.AreaCtrlCount do
	
		--Xóa ch÷n và nh¤p nháy cüa khu vñc chính
		if g_AreaUI.AreaCtrlInfo[BigArea].ctrl ~= nil then
			g_AreaUI.AreaCtrlInfo[BigArea].ctrl:SetProperty("CheckMode", "0");
			--g_AreaUI.AreaCtrlInfo[BigArea].ctrl:AddTextCatalogTextAndImage(g_AreaUI.AreaCtrlInfo[BigArea].strName,g_AreaButtonListImage,g_AreaButtonListImageSet);
		end
		
		for SubArea = 1, g_AreaInfo.AreaServerInfo[BigArea].iSubAreaCount do
			--Xóa ch÷n và nh¤p nháy cüa khu vñc phø
			if nil ~= g_AreaInfo.AreaServerInfo[BigArea].button[SubArea] then
				g_AreaInfo.AreaServerInfo[BigArea].button[SubArea]:Hide();	--†n t¤t cä các phân khu
				g_AreaInfo.AreaServerInfo[BigArea].button[SubArea]:SetProperty("CheckMode", "0");
					
				if g_AreaInfo.AreaServerInfo[BigArea].iRecommendLevel[SubArea] > 0 then
					--g_AreaInfo.AreaServerInfo[BigArea].button[SubArea]:AddTextTextAndImage( "#-50#e010101#gFF0FA0"..g_AreaInfo.AreaServerInfo[BigArea].strAreaName[SubArea] ,"","");
				else
					--g_AreaInfo.AreaServerInfo[BigArea].button[SubArea]:AddTextTextAndImage( "    #e010101#gFF0FA0"..g_AreaInfo.AreaServerInfo[BigArea].strAreaName[SubArea] ,"","");
				end				
			end
		end
	end	
	--SelectServer_Frame2_List:Flash();	
end

--Thêm khu vñc chính
function SelectServer_AddBigArea( iAreaIndex )
	local BigAreaButton = g_ServerBn.LeftServer[iAreaIndex]
	g_AreaUI.AreaCtrlInfo[iAreaIndex].ctrl = BigAreaButton;
	table.insert(g_nAreaButton, BigAreaButton)
	
	local tInfoName = g_AreaUI.AreaCtrlInfo[iAreaIndex].strName
	local tInfoTip = g_AreaUI.AreaCtrlInfo[iAreaIndex].OpenToolTipText
	if tInfoName ~= nil then
		g_ServerBn.LeftServer[iAreaIndex]:SetText(tInfoName);
		g_ServerBn.LeftServer[iAreaIndex]:SetToolTip(tInfoTip);
		g_ServerBn.LeftServer[iAreaIndex]:Show();
	end
	table.insert(g_nAreaButton, BigAreaButton)
end


--Thêm khu vñc phø
function SelectServer_AddSubArea(iBigArea, iSubArea)
    
end

--Ghi lÕi thông tin nút khu vñc
function SelectServer_AddAreaButtonInfo( iAreaType, iBigArea, iSubArea )

	local info = {};
	info.AreaType = iAreaType;	--0 là khu vñc chính, 1 là khu vñc phø
	info.BigArea = iBigArea;
	info.SubArea = iSubArea;
	
	table.insert( g_nAreaButtonInfo, info );
end

--Xác nh§n ch÷n mµt máy chü
function SelectServerEvent_SelectOk()
	g_curSelectArea = g_iCurSelArea;
	g_curSelectServer = g_iCurSelLoginServer;

	--Ch÷n máy chü Last SØa b·i Cheng Jiancai 2010 / 03 / 10
	if(g_iCurSelArea == -1 or g_iCurSelLoginServer == -1) and g_LastServerState ~= StateStop then
		GameProduceLogin:SelectLoginServer(g_LastArea, g_LastServer, g_iNetProvide);
		g_curSelectArea = g_LastArea
		g_curSelectServer = g_LastServer
		
	else
		GameProduceLogin:SelectLoginServer(g_iCurSelArea, g_iCurSelLoginServer, g_iNetProvide);
	end
	
	--Lßu træ thông tin máy chü
	local ServerName = GameProduceLogin:GetAreaLoginServerInfo(g_curSelectArea, g_curSelectServer);
    ServerName_WillLogin = ServerName
	ServerDelay_WillLogin = math.random(10,150)
	return;
end

function GetLoginServerName()
    return ServerName_WillLogin,ServerDelay_WillLogin,g_curSelectArea,g_curSelectServer
end

--Thoát game
function SelectServerEvent_Exit()
	QuitApplication("quit");
end

--Nút làm m¾i
function SelectServerEvent_FreshPage()
	if g_bCommendSrvShow == 1 then
		SelectServer_ShowFluencyServer();
		return
	end
	GameProduceLogin:LoadLaunch();
end

--Ðång ký tài khoän
function SelectServerEvent_AccountReg()

end

--NÕp thë tài khoän
function SelectServerEvent_Payment_Clicked()

end

--Tra cÑu nhân v§t
function SelectServerEvent_RoleInquiry()

end

--Tìm kiªm trang máy chü, trang trß¾c
function SelectServerEvent_Search_UpPage()
	SelectServer_Data_ShowSearchServer( g_SearchCurPage - 1 );
end

--Tìm kiªm trang máy chü, trang sau
function SelectServerEvent_Search_DownPage()
	SelectServer_Data_ShowSearchServer( g_SearchCurPage + 1 );
end

function LoginSelectServer_RecommendNetProvider()
	local loginServerNetProvider;
	--L¤y Net Provider cüa login Server hi®n tÕi
	if(g_iCurSelArea == -1 or g_iCurSelLoginServer == -1) and g_LastServerState ~= StateStop then
		_,_,_,_,loginServerNetProvider = GameProduceLogin:GetAreaLoginServerInfo(g_LastArea, g_LastServer);
	else
		_,_,_,_,loginServerNetProvider = GameProduceLogin:GetAreaLoginServerInfo(g_iCurSelArea, g_iCurSelLoginServer);
	end
end

function SelectServerEvent_LineChanged()
	local str , nIndex = SelectServer_LineSelect:GetCurrentSelect()
	if g_AllNetProvide[nIndex] ~= nil then
		g_iNetProvide = g_AllNetProvide[nIndex]
	end
end

--Sñ ki®n chuµt ---------------------------------------------------------------------------------------------

--chuµt vào nút máy chü index( 0 ~ 84 )
function SelectServerEvent_ServerBn_MouseEnter(index)
	g_PingInfo.iShowServer = CUR_SHOW_SERVER;
	g_PingInfo.iAreaIndex = g_ServerInfo.iServerAreaIndex[index+1];
	g_PingInfo.iServerIndex = g_ServerInfo.iServerIndex[index+1];
end

function SelectServerEvent_MouseLeave(index)
    SelectServer_Info:SetText("");
end

--Xác nh§n ch÷n
function SelectServerEvent_Accept_MouseEnter()

end;

----------------------------------------------------------------------------------------------- kh·i tÕo giao di®n --
--Khu vñc danh sách khu vñc bên trái giao di®n -- Nµi dung dß¾i Select Server_Frame 2 _Sub 3
function SelectServer_UI_AreaList_Init()

	--ctrl là ði«u khi¬n, quy t¡c hi¬n th¸: Must Show > 0 ho£c Server Count > 0
	g_AreaUI.CurPage	= 0;		--Khu vñc hi®n tÕi ðang hi¬n th¸
	g_AreaUI.DefaultPage = 1;	--Khu vñc m£c ð¸nh hi¬n th¸
				
end

function SelectServer_UI_Controls_Init()
    
	--Tùy ch÷n khu vñc SUNYAN 20181222 QQ 857904341
	for i = 1,20 do
		g_ServerBn.LeftServer[i] = _G[string.format("SelectServer_Server_Left_%d",i)]
	end
	for i = 1,20 do
		g_LeftServerButton_Animate[i] = _G[string.format("SelectServer_Server1_Animate_Left_%d",i)]
	end
	--Nh§n nút máy chü
	for i = 1,85 do
		g_ServerBn.BnServer[i] = _G[string.format("SelectServer_Server%d",i)]
	end
	--Nh§n nút máy chü hi®u Ñng
	for i = 1,85 do
		g_ServerBn.BnServerAnimate[i] = _G[string.format("SelectServer_Server%d_Animate",i)]
	end
	for i = 1, g_ServerBn.MAX_SERVER_COUNT do
	 	g_ServerBn.BnServer[i]:SetProperty("CheckMode", "1");
	end
	for i = 1, 20 do
	 	g_ServerBn.LeftServer[i]:Hide();
	end
	
	local strNormalColor = "#cFFF263";
	SelectServer_Help_Text1:SetText(strNormalColor.."#e010101#cff0000Ðö: Quá täi#cffffff"); --#e010101#cff0000Màu ðö bi¬u th¸: ðông ðúc#cffffff
	SelectServer_Help_Text2:SetText(strNormalColor.."#e010101#cECE58DNhÕt: T¯t#cffffff" ); --#e010101#cECE58DMàu nhÕt bi¬u th¸: T¯t#cffffff
	SelectServer_Help_Text3:SetText(strNormalColor.."#e010101#c959595Xám: Bäo trì#cffffff" ); --#e010101#c959595Màu xám bi¬u th¸: Bäo trì#cffffff
	SelectServer_Help_Text4:SetText(strNormalColor.."#e010101#cff8a00Cam: B§n#cffffff" ); --#e010101#cff8a00Màu cam bi¬u th¸: B§n#cffffff
	SelectServer_Help_Text5:SetText(strNormalColor.."#e010101#c4CFA4CXanh: Tuy®t#cffffff" ); --#e010101#c4CFA4CMàu xanh løc bi¬u th¸: R¤t t¯t#cffffff

	SelectServer_Server_Last_Animate:SetProperty("Animate", "");
	SelectServer_Server_Last_Animate:SetProperty("Visible", "False");

	SelectServer_LineSelect:AddTextItem("Vi­n thông" ,1)	--Vi­n thông 0
	SelectServer_LineSelect:AddTextItem("Liên Thông (Võng Thông)" ,2)	--Võng Thông 1 1
	SelectServer_LineSelect:AddTextItem("Giáo Døc Võng" ,3)	--Giáo døc võng 2
	SelectServer_LineSelect:AddTextItem("M£c Ð¸nh" ,4)				--M£c ð¸nh 3
	SelectServer_LineSelect:SetCurrentSelect(3)
	SelectServer_shangyibu:Hide();
end

---------------------------------------------------------------------------------------------- Hàm phª bö --
function SelectServerEvent_ReturnAreaSelect_MouseEnter()

end

function IsServerNew(ServerName)
	return 0
end


------------------------------------------------------------------------------------------------------
--
--Vùng biªn toàn cøc
--
--
local g_iYesNoType = -1;	--LoÕi hµp thoÕi yes-no
													--- 1 -- Gþi ý thông tin thông thß¶ng
													--0 - Thoát game
													--1 - Xóa nhân v§t
													--2 - Ð±i tài khoän
													--3 - Ng¡t kªt n¯i mÕng
													--4 - Xác nh§n có xóa ngß¶i ch½i c¤p 10 tr· lên
													--5 - 7 ngày Trong nh¡c nh· xóa 10 ngß¶i ch½i c¤p tr· lên
													--6 - 7 ngày H§u, 14 ngày Trong nh¡c nh· xóa 10 ngß¶i ch½i c¤p tr· lên
													--7 - Có xóa ngß¶i ch½i dß¾i c¤p 10 không
													--8 Xóa ngß¶i ch½i
													--9 Có ðång ký không
													--29 C¤m ðång nh§p
													--30 3 ngày C¤m ðång nh§p
													--31 Ðóng bång tài khoän
													--32 Ngß¶i ch½i ðang online · server khác
													--33 Ngß¶i ch½i ðã online
													--34 Ngß¶i ch½i chßa xác thñc ði®n thoÕi
													--35 C§p nh§t danh sách server
													--36 Sai m§t kh¦u
													--37 HÕn chª ðång nh§p, chßa xác thñc danh tính
													--38 HÕn chª ðång nh§p, hüy tài khoän
													--39 HÕn chª ðång nh§p, sai ð¸nh dÕng xác thñc
													--40 Kích hoÕt
													--41 1009 kích hoÕt
													--42 T±ng hþp hàng loÕt nguyên li®u Tam Tinh
													--43 T±ng hþp hàng loÕt Nhu§n H°n ThÕch
													--44 T±ng hþp Linh Thú Ðan
													--45 Xác nh§n l¥n hai nhuµm th¶i trang
													--46 Xác nh§n l¥n hai nhuµm th¶i trang khóa
													--47 SØ døng kho thông tin ch¯ng nghi®n qu¯c gia và thông tin ch¯ng nghi®n không chính xác
													--48 HÕn chª ðång nh§p, ngß¶i chßa thành niên, chßa ðü 18 tu±i
													--49 HÕn chª ðång nh§p, ngß¶i chßa thành niên, chßa ðü 18 tu±i
													--50 HÕn chª ðång nh§p, ðang th¦m duy®t
													--51 Phong H°n Løc
													--52 Hþp thành s¯ lßþng l¾n H°n Bång Châu
													--53 B¡n pháo hoa Ngû Nh¤t
													--54 H² trþ môn phái m¾i
													--60 Cây Giáng sinh vui nhµn - theo mùa Giáng sinh
local g_strMessageData;

local g_bagIndex = -1
local g_bagIndex2 = -1
local g_item = -1
local g_itemNum = -1
local g_objCared = -1
local g_pos = -1
local g_YanHua_From = -1
local g_YanHua_Param = -1

local CaiLiaoCompound_Data = {0, 0, 0, 0}			--Dæ li®u cache hþp thành s¯ lßþng l¾n nguyên li®u Tam Tinh
local RunHunShiCompound_Data = {0, 0, 0, 0}			--Dæ li®u cache hþp thành s¯ lßþng l¾n Nhu§n H°n ThÕch
local HunBingZhuCompound_Data = {0, 0, 0}			--Dæ li®u cache hþp thành s¯ lßþng l¾n H°n Bång Châu
local LingShouDanCompound_Data = {0, 0, 0, 0}		--Dæ li®u cache hþp thành Linh Thú Ðan
local FengHunLu_Data = {0, 0}						--Dæ li®u cache gói quà Phong H°n Løc
local g_SelecQuest_Data= {0,0,0,0}
local g_ZBS_Data = {-1, -1, -1}

--Ðång ký sñ ki®n on Load
function LoginSelectServerQuest_PreLoad()

	--M· giao di®n
	this:RegisterEvent("GAMELOGIN_SHOW_SYSTEM_INFO");

	--Ðóng giao di®n
	this:RegisterEvent("GAMELOGIN_CLOSE_SYSTEM_INFO");


	--Nh¤n nút xác nh§n ð¬ ðóng mÕng
	this:RegisterEvent("GAMELOGIN_SHOW_SYSTEM_INFO_CLOSE_NET");

	--         
	this:RegisterEvent("GAMELOGIN_SHOW_SYSTEM_INFO_NO_BUTTON");
	--  yes-no  
	this:RegisterEvent("GAMELOGIN_SYSTEM_INFO_YESNO");
	this:RegisterEvent("GAMELOGIN_SYSTEM_INFO_OK");
	this:RegisterEvent("GAMELOGIN_SYSTEM_INFO_CANCEL");
	this:RegisterEvent("GAMELOGIN_SYSTEM_INFO_CLOSE");
	this:RegisterEvent("UI_COMMAND");
	--        
	this:RegisterEvent("PET_EQUIP_DEPART_CONFIRM")
	--               ,       
	this:RegisterEvent("BINDYUANBAO_NOTENOUGH_YESNO")
	this:RegisterEvent("DISPLACEGEM_CONFIRM",true)
	this:RegisterEvent( "DISPLACE_CLOSE_MSGBOX",true )
	--        
	this:RegisterEvent( "DRESSPAINT_SELECTSERVER")
	this:RegisterEvent( "DRESSPAINT_BINDDRESS")
	this:RegisterEvent( "WEGAME_FORCEQUIT")
end

function LoginSelectServerQuest_OnLoad()

	--          
	SelectServerQuest_Frame_sub:SetProperty("AlwaysOnTop", "True");

	--


end
function LoginSelectUpdateRect()
	local nWidth, nHeight = SelectServerQuest_InfoWindow:GetWindowSize();
	local nTitleHeight = 23;
	local nBottomHeight = 25;
	local nWindowHeight = nTitleHeight + nBottomHeight + nHeight;
	SelectServerQuest_Frame_sub:SetProperty( "AbsoluteHeight", tostring( nWindowHeight ) );
	AxTrace( 0,0, "LastWindowSize ="..tostring( nWindowWidth )..","..tostring(nWindowHeight) );
	--SelectServerQuest_Frame_sub:SetWindowSize( nWindowWidth, nWindowHeight );
end

local TimerArg = "";
local g_QuitType = 0;    --   3 ,          0           !
local g_bIsQuitMsgBox = 0;
-- OnEvent
function LoginSelectServerQuest_OnEvent(event)

	--       ,     ,  UI_COMMAND   bug
	if (not this:IsVisible()) then
	
		g_bIsQuitMsgBox = 0;
    SelectServerQuest_Frame_sub:SetProperty( "UnifiedPosition", "{{0.500000,-173.000000},{0.500000,-118.000000}}" )

		--AxTrace( 0,0, "get event");
		SelectServerQuest_Button2:Hide();
		SelectServerQuest_Button1:Hide();
		SelectServerQuest_LostPassword:Hide()
		SelectServerQuest_Time_Text : Hide();
		SelectServerQuest_InfoWindow:Show();
	
	end
	
	if( event == "GAMELOGIN_SHOW_SYSTEM_INFO" ) then

		g_iYesNoType = -1;
		--Ax Trace( 0 , 0 , "      ");
		if( arg1 ~= "WAITFORQUIT" ) then
			SelectServerQuest_InfoWindow:SetText(arg0);
			LoginSelectUpdateRect();
		end
		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button1:SetText("Ðóng");
		SelectServerQuest_Button1:Enable()


		if( arg1 == "USERONLINE" ) then
			g_iYesNoType = 33;
		  SelectServerQuest_LostPassword:Show();
		  SelectServerQuest_LostPassword:SetText("#{WJMM_090427_02}");
			SelectServerQuest_LostPassword:Enable()
		  arg1 = nil;
		elseif (arg1 == "OTHERSEVER_ONLINE") then
			g_iYesNoType = 32;
		  SelectServerQuest_LostPassword:Show();
		  SelectServerQuest_LostPassword:SetText("#{WJMM_090427_02}");
			SelectServerQuest_LostPassword:Enable()
		  arg1 = nil;
		elseif (arg1 == "NO_IPHONE") then
			g_iYesNoType = 34;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{DLLC_180306_130}");
			SelectServerQuest_LostPassword:Enable()
		  arg1 = nil;
		elseif (arg1 == "MUST_STOPTIME") then
			g_iYesNoType = 31;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{WJMM_090427_02}");
			SelectServerQuest_LostPassword:Enable()
		  arg1 = nil;
		elseif (arg1 == "UserId_Password_Err") then
			g_iYesNoType = 36;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{WJMM_090427_02}");
			SelectServerQuest_LostPassword:Enable()
		elseif (arg1 == "NO_SHIMING") then
			g_iYesNoType = 37;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{CMXT_191210_16}");
			SelectServerQuest_LostPassword:Enable()

		elseif (arg1 == "CN_REMOVEACCOUNT") then
			g_iYesNoType = 38;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{CMXT_191210_12}");
			SelectServerQuest_LostPassword:Enable()
			
		elseif (arg1 == "CN_SHIMING_INVALID") then
			g_iYesNoType = 39;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{CMXT_191210_14}");
			SelectServerQuest_LostPassword:Enable()
			
		elseif (arg1 == "OB_REGISTER_LOGIN") then
			g_iYesNoType = 40;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{LSOB_200304_02}");
			SelectServerQuest_LostPassword:Enable()
		elseif (arg1 == "TLBBGREEN_NOT_ACTIVE_TLPH_TG") then
			g_iYesNoType = 41;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{LSOB_200304_02}");
			SelectServerQuest_LostPassword:Enable()
		elseif (arg1 == "LOGIN_FCM_CERTNUM_CHECKERROR") then		--47 SØ døng kho thông tin ch¯ng nghi®n qu¯c gia và thông tin ch¯ng nghi®n không chính xác
			g_iYesNoType = 47;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{CMXT_191210_21}");
			SelectServerQuest_LostPassword:Enable()
		elseif (arg1 == "CN_UNDERAGE_18") then
			g_iYesNoType = 48;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{CMXT_191210_23}");
			SelectServerQuest_LostPassword:Enable()
		elseif (arg1 == "CN_UNDERAGE_18_2021") then
			g_iYesNoType = 49;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{CMXT_191210_25}");
			SelectServerQuest_LostPassword:Enable()
		elseif (arg1 == "CN_UNDERREVIEW_2021") then
			g_iYesNoType = 50;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{CMXT_191210_27}");
			SelectServerQuest_LostPassword:Enable()
		elseif(arg1 == "USERFROMMAINPRO") then
		    SelectServerQuest_Time_Text : SetProperty("Timer",tostring(20));
		    SelectServerQuest_Time_Text : Show()
		    SelectServerQuest_Button1:Hide();
		    SelectServerQuest_Button2:Hide();
		    TimerArg = arg1;
		    arg1 = nil;
		elseif( arg1 == "MIBAOERROR" ) then
		    SelectServerQuest_Time_Text : SetProperty("Timer",tostring(30));
		    SelectServerQuest_Time_Text : Show()
		    SelectServerQuest_Button1:Disable()
		    TimerArg = arg1;
		    arg1 = nil;
		elseif( arg1 == "TURNOVER" ) then
		    SelectServerQuest_Time_Text : SetProperty("Timer",tostring(8));
		    SelectServerQuest_Time_Text : Show()
		    SelectServerQuest_Button1:Disable()
		    TimerArg = arg1;
		    arg1 = nil;
		elseif( arg1 == "WAITFORQUIT" ) then
		    if(arg3~=nil and tonumber(arg3)~=nil)then
			if(tonumber(arg3)>0)then
				SelectServerQuest_Time_Text : SetProperty("Timer",tostring(10));
				SelectServerQuest_InfoWindow:SetText("Sau 10 giây s¨ thoát khöi trò ch½i");
				LoginSelectUpdateRect();

			else
				SelectServerQuest_Time_Text : SetProperty("Timer",tostring(3));
				SelectServerQuest_InfoWindow:SetText("Sau 3 giây s¨ thoát khöi trò ch½i!");
				LoginSelectUpdateRect();
			end
		    else
			 SelectServerQuest_Time_Text : SetProperty("Timer",tostring(3));
			 SelectServerQuest_InfoWindow:SetText("Sau 3 giây s¨ thoát khöi trò ch½i!");
			LoginSelectUpdateRect();
		    end
		    SelectServerQuest_Time_Text : Show()
		    SelectServerQuest_Button1:SetText("Hüy");
		    SelectServerQuest_Button1:Show();
		    SelectServerQuest_Button1:Enable();
		    TimerArg = arg1;
		    g_QuitType = tonumber(arg2);
		    if g_QuitType == 3 then
		    	SelectServerQuest_Button1:Hide();
		    end
		    g_bIsQuitMsgBox = 1;
		    arg1 = nil;
		elseif( arg1 == "LoginCounting" ) then
				local countTime = tonumber(arg2)
				if(countTime >= 0 and countTime <= 20000) then--     arg 2      0   20000    .
					countTime = math.floor(countTime/1000) + 1
					if countTime==21 then
						countTime=20
					end
					SelectServerQuest_Time_Text : SetProperty("Timer",tostring(countTime));
		    	SelectServerQuest_Time_Text : Show()
		    	SelectServerQuest_Button1:Disable()
		    	TimerArg = arg1;
				end
			  arg1 = nil
			  arg2 = nil
		elseif(arg1 == "ThreedAccForbit") then
			g_iYesNoType = 30;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{DLLC_180306_131}");
			SelectServerQuest_LostPassword:Enable()
			TimerArg = nil;
		    arg1 = nil;
		elseif(arg1 == "LOGNR_Forbit") then
			g_iYesNoType = 29;
			SelectServerQuest_LostPassword:Show();
			SelectServerQuest_LostPassword:SetText("#{DLLC_180306_131}");
			SelectServerQuest_LostPassword:Enable()
			TimerArg = nil;
		    arg1 = nil;
		else
		    TimerArg = nil;
		    arg1 = nil;
		    SelectServerQuest_Time_Text : Hide()
		end

		this:Show();
		return;
	end




	if( event == "GAMELOGIN_CLOSE_SYSTEM_INFO") then

		g_iYesNoType = -1;
		this:Hide();
		return;
	end

	--AxTrace( 0,0, "event yes no");
	if( event == "GAMELOGIN_SYSTEM_INFO_YESNO") then

		--Ax Trace( 0 , 0 , "Hi¬n th¸ yes no");
		SelectServerQuest_InfoWindow:SetText(arg0);
		LoginSelectUpdateRect();
		g_iYesNoType = tonumber(arg1);

		if g_iYesNoType == 20 and arg2 ~= nil  and arg3 ~= nil then
			g_objCared = tonumber(arg2)
			g_bagIndex = tonumber(arg3)
		end
		SelectServerQuest_Button1:SetText("Xác nh§n");
		SelectServerQuest_Button2:SetText("Hüy");
		SelectServerQuest_Button2:Show();
		SelectServerQuest_Button1:Show();
		this:Show();
		return;
	end
	if( event == "GAMELOGIN_SHOW_SYSTEM_INFO_NO_BUTTON" ) then

	    if( nil ~= arg1 ) then
	        local strArg = tostring( arg1 )
			if( strArg == "CharSel_EnterGame" ) then
			--if( strArg == "CharSel_EnterGam" ) then
				SelectServerQuest_Frame_sub:SetProperty( "UnifiedPosition", "{{0.500000,-173.000000},{0.900000,-118.000000}}" )
			end
		arg1 = nil;
	    end

		g_iYesNoType = tonumber(arg1);
		SelectServerQuest_InfoWindow:SetText(arg0);
		LoginSelectUpdateRect();
		this:Show();
		SelectServerQuest_Button1:Hide();
		SelectServerQuest_Button2:Hide();
		return;
	end
	if( event == "GAMELOGIN_SYSTEM_INFO_OK" ) then
		AxTrace( 0,0,"GAMELOGIN_SYSTEM_INFO_OK" );
		g_iYesNoType = tonumber(arg1);
		SelectServerQuest_InfoWindow:SetText(arg0);
		LoginSelectUpdateRect();
		if g_iYesNoType == 0 then
			SelectServerQuest_Button1:SetText("Ðóng");
		else
			SelectServerQuest_Button1:SetText("Xác nh§n");
		end
		this:Show();
		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button2:Hide();
		return;
	end
	if( event == "GAMELOGIN_SYSTEM_INFO_CANCEL" ) then

		g_iYesNoType = tonumber(arg1);
		SelectServerQuest_InfoWindow:SetText(arg0);
		LoginSelectUpdateRect();
		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button1:SetText("Hüy");
		this:Show();
		SelectServerQuest_Button2:Hide();
		return;
	end
	if( event == "GAMELOGIN_SYSTEM_INFO_CLOSE" ) then

		g_iYesNoType = tonumber(arg1);
		SelectServerQuest_InfoWindow:SetText(arg0);
		LoginSelectUpdateRect();
		SelectServerQuest_Button1:SetText("Ðóng");
		this:Show();
		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button2:Hide();
		return;
	end



	if( event == "GAMELOGIN_SHOW_SYSTEM_INFO_CLOSE_NET") then

		--Ax Trace( 0 , 0 , "C¥n t¡t mÕng.");
		g_iYesNoType = 3;
		SelectServerQuest_InfoWindow:SetText(arg0);
		LoginSelectUpdateRect();
		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button1:SetText("Ðóng");
		this:Show();
		return;
	end

	--Huyªt døc th¥n binh--Chª tÕo th¥n khí
	if ( event == "UI_COMMAND" and tonumber(arg0) == 13906) then
		g_iYesNoType = -1;
		SelectServerQuest_InfoWindow:SetText("#cFFF263#{XYSB_080925_001}");
		LoginSelectUpdateRect();

		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button1:SetText("Ðóng");
		SelectServerQuest_Button1:Enable()

		this:Show();
	end

	--Huyªt døc th¥n binh--Tái tÕo th¥n khí
	if ( event == "UI_COMMAND" and tonumber(arg0) == 12032203) then
		g_iYesNoType = -1;
		SelectServerQuest_InfoWindow:SetText("#cfff263Sau khi tái luy®n, th¥n khí s¨ b¸ #G tiêu hüy #cfff263, xác nh§n gØi yêu c¥u vui lòng ðóng gþi ý này r°i nh¤n lÕi nút #G Xác ð¸nh #cfff263.");
		LoginSelectUpdateRect();

		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button1:SetText("Ðóng");
		SelectServerQuest_Button1:Enable()

		this:Show();
	end

	if( event == "UI_COMMAND" and tonumber(arg0) == 300077) then
		g_iYesNoType = 12;
		local slzExp = Get_XParam_INT( 0 )
		local levelCanUp = Get_XParam_INT( 1 )
		local petLevel = Get_XParam_INT( 2 )
		local toMaxLevel = Get_XParam_INT( 3 )
		local PetGuidH = Get_XParam_INT( 4 )
		local PetGuidL = Get_XParam_INT( 5 )
		g_bagIndex = Get_XParam_INT( 6 )
		local petClass = Pet:GetPetDBCName(PetGuidH,PetGuidL)

		if levelCanUp == 0 then
			local strText = string.format("#{SLZSDSJ_090915_2}%s#{SLZSDSJ_090915_3}%d#{SLZSDSJ_090915_4}",petClass,slzExp)
			SelectServerQuest_InfoWindow:SetText( strText );
		elseif levelCanUp > 0 then
			--Giao di®n nâng c¤p không · ðây, · trong Pet Shelizi_Msg
			return
		end

		LoginSelectUpdateRect();

		SelectServerQuest_Button1:SetText("Ð°ng ý");
		SelectServerQuest_Button2:SetText("Hüy");
		SelectServerQuest_Button2:Show();
		SelectServerQuest_Button1:Show();
		this:Show();

	end

	--Thiên Nguyên Kim Ðan hzp
	if( event == "UI_COMMAND" and tonumber(arg0) == 332004) then
		g_iYesNoType = 13;
		g_bagIndex = Get_XParam_INT( 0 )
		SelectServerQuest_InfoWindow:SetText("#{TSXF_090408_03}");

		LoginSelectUpdateRect();

		SelectServerQuest_Button1:SetText("Xác nh§n");
		SelectServerQuest_Button2:SetText("Hüy");
		SelectServerQuest_Button2:Show();
		SelectServerQuest_Button1:Show();
		this:Show();

	end

	--Ám khí nâng c¤p
	if( event == "UI_COMMAND" and tonumber(arg0) == 260001) then
		g_iYesNoType = -1;
		g_bagIndex = Get_XParam_INT( 0 );
		g_bagIndex2 = Get_XParam_INT( 1 )
		SelectServerQuest_InfoWindow:SetText("#{AQSJ_090709_10}");

		LoginSelectUpdateRect();

		SelectServerQuest_Button1:SetText("Ð°ng ý");
		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button1:Enable()
		this:Show();

	end

	--Th¥n khí nâng c¤p
	if( event == "UI_COMMAND" and tonumber(arg0) == 500505) then
		g_iYesNoType = -1;
		g_bagIndex = Get_XParam_INT( 0 );
		g_bagIndex2 = Get_XParam_INT( 1 )
		SelectServerQuest_InfoWindow:SetText("#{SQSJ_0708_09}");

		LoginSelectUpdateRect();

		SelectServerQuest_Button1:SetText("Ð°ng ý");
		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button1:Enable()
		this:Show();
	end

	--Ngày 1 / 5 b¡n pháo hoa
	if( event == "UI_COMMAND" and tonumber(arg0) == 89312103) then
		g_iYesNoType = 53;
		g_YanHua_From = Get_XParam_INT( 0 );
		g_YanHua_Param = Get_XParam_INT( 1 );
		SelectServerQuest_InfoWindow:SetText("#{FYH_220407_76}");

		LoginSelectUpdateRect();

		SelectServerQuest_Button1:SetText("Xác nh§n");
		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button1:Enable()
		SelectServerQuest_Button2:SetText("Hüy");
		SelectServerQuest_Button2:Show();
		SelectServerQuest_Button2:Enable()
		this:Show();
	end

	--Tân Xá Lþi TØ add by hzp 09 - 06 - 29
	if( event == "UI_COMMAND" and tonumber(arg0) == 300088) then
		g_iYesNoType = 14;
		local slzExp = Get_XParam_INT( 0 )
		local levelCanUp = Get_XParam_INT( 1 )
		local petLevel = Get_XParam_INT( 2 )
		local toMaxLevel = Get_XParam_INT( 3 )
		local PetGuidH = Get_XParam_INT( 4 )
		local PetGuidL = Get_XParam_INT( 5 )
		g_bagIndex = Get_XParam_INT( 6 )
		local petClass = Pet:GetPetDBCName(PetGuidH,PetGuidL)

		if levelCanUp == 0 then
			local strText = string.format("#{ZSKSSJ_081113_19}%s#{ZSKSSJ_081113_20}%d#{ZSKSSJ_081113_21}%d#{ZSKSSJ_081113_22}",petClass,slzExp ,toMaxLevel)
			SelectServerQuest_InfoWindow:SetText( strText );
		elseif levelCanUp > 0 then
			local strText = string.format("#{ZSKSSJ_081113_19}%s#{ZSKSSJ_081113_20}%d#{ZSKSSJ_081113_28}%d#{ZSKSSJ_081113_29}%d#{ZSKSSJ_081113_30}%d#{ZSKSSJ_081113_22}",petClass,slzExp ,petLevel ,petLevel + levelCanUp ,toMaxLevel)
			SelectServerQuest_InfoWindow:SetText( strText );
		end

		LoginSelectUpdateRect();

		SelectServerQuest_Button1:SetText("Ð°ng ý");
		SelectServerQuest_Button2:SetText("Hüy");
		SelectServerQuest_Button2:Show();
		SelectServerQuest_Button1:Show();
		this:Show();

	end

	if( event == "UI_COMMAND" and tonumber(arg0) == 808147) then
		g_iYesNoType = 24;
		g_objCared = Get_XParam_INT(0)
		g_bagIndex = Get_XParam_INT(1)
		local itemName = Get_XParam_STR(0)
		local strText = string.format("#{MYHK_100128_03}%s#{MYHK_100128_04}",itemName)
		SelectServerQuest_InfoWindow:SetText( strText )

		LoginSelectUpdateRect();

		SelectServerQuest_Button1:SetText("Ð°ng ý");
		SelectServerQuest_Button2:SetText("Hüy");
		SelectServerQuest_Button2:Show();
		SelectServerQuest_Button1:Show();
		this:Show();

	end

	if (event == "PET_EQUIP_DEPART_CONFIRM") then
		local equipname = arg0
		g_iYesNoType = tonumber(arg1)
		SelectServerQuest_InfoWindow:SetText("#{ZSZBSJ_XML_17}" .. equipname .. "#{ZSZBSJ_XML_18}")
		LoginSelectUpdateRect()
		SelectServerQuest_Button1:SetText("Xác nh§n");
		SelectServerQuest_Button2:SetText("Hüy");
		SelectServerQuest_Button2:Show();
		SelectServerQuest_Button1:Show();
		this:Show();
	end

	if (event == "BINDYUANBAO_NOTENOUGH_YESNO" ) then
		PushDebugMessage("Phän cuµn không ðü, vui lòng nÕp ti«n r°i mua");
		--g_iYesNoType = tonumber(arg0)
		--g_item 		 = tonumber(arg1)
		--g_itemNum 	 = tonumber(arg2)
		--local nPriceOne = tonumber(arg3)
		--local nNeedBindYuanbao = nPriceOne * g_itemNum
		--g_pos = tonumber(arg4)
		--local name = arg6
		--local nHaveBindYuanbao = Player : GetData( "BIND_YUANBAO" )
		--local nCostYuanbao = nNeedBindYuanbao - nHaveBindYuanbao
		----Xác nh§n các hÕ có mua v§t ph¦m này .. g_item Num.."#{ZSZBSJ_XML_17}"
		--SelectServerQuest_InfoWindow:SetText("#{BDYB_XML_1}#G" ..name .."#{BDYB_XML_2}#G"..nNeedBindYuanbao.."#{BDYB_XML_3}#G"..nHaveBindYuanbao.."#{BDYB_XML_4}#G"..nCostYuanbao.."#{BDYB_XML_5}")
		--LoginSelectUpdateRect()
		--Select Server Quest_Button 1 :Set Text("Xác nh§n");
		--Select Server Quest_Button 2 :Set Text("Hüy");
		--SelectServerQuest_Button2:Show();
		--SelectServerQuest_Button1:Show();
		--this:Show();
	end

	if (event == "DISPLACEGEM_CONFIRM") then
		g_iYesNoType = tonumber(arg0)
		SelectServerQuest_Frame_sub:SetProperty( "UnifiedSize", "{{0.000000,346.000000},{0.000000,128.000000}}" )
		local infotype = tonumber(arg1);
		if infotype == 1 then
			SelectServerQuest_InfoWindow:SetText("#{CLJY_120813_04}");
		else
			SelectServerQuest_InfoWindow:SetText("#{BSQKY_20110506_22}");
		end
		SelectServerQuest_Button1:SetText("#{INTERFACE_XML_1173}");
		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button1:Enable()
		this:Show();
	end
	if (event == "DISPLACE_CLOSE_MSGBOX") then
		g_iYesNoType = -1
		this:Hide();
	end
	--Xác nh§n l¥n hai cß¶ng hóa nhanh Nguyên bäo
	if( event == "UI_COMMAND" and tonumber(arg0) == 80926201) then
		g_iYesNoType = 30
		g_bagIndex = Get_XParam_INT( 0 )
		local strMsg = Get_XParam_STR(0)
		SelectServerQuest_InfoWindow:SetText(strMsg)

		LoginSelectUpdateRect()

		SelectServerQuest_Button1:SetText("Xác nh§n")
		SelectServerQuest_Button1:Show()
		SelectServerQuest_Button1:Enable()
		SelectServerQuest_Button2:SetText("Hüy")
		SelectServerQuest_Button2:Show()
		SelectServerQuest_Button2:Enable()

		this:Show()
	end

	--T±ng hþp hàng loÕt Tam tinh tài li®u
	if( event == "UI_COMMAND" and tonumber(arg0) == 920170826) then
		g_iYesNoType = 42

		CaiLiaoCompound_Data[1] =  Get_XParam_INT(0)
		CaiLiaoCompound_Data[2] =  Get_XParam_INT(1)
		CaiLiaoCompound_Data[3] =  Get_XParam_INT(2)
		CaiLiaoCompound_Data[4] =  Get_XParam_INT(3)
		local strText 			=  Get_XParam_STR(0)

		SelectServerQuest_InfoWindow:SetText( strText )

		LoginSelectUpdateRect()

		SelectServerQuest_Button1:SetText("Xác nh§n")
		SelectServerQuest_Button1:Show()
		SelectServerQuest_Button1:Enable()

		SelectServerQuest_Button2:SetText("Hüy")
		SelectServerQuest_Button2:Show()
		SelectServerQuest_Button2:Enable()
		
		this:Show()

	end

	--T±ng hþp hàng loÕt Nhu§n H°n ThÕch
	if( event == "UI_COMMAND" and tonumber(arg0) == 2016110702) then
		g_iYesNoType = 43

		RunHunShiCompound_Data[1] =  Get_XParam_INT(0)
		RunHunShiCompound_Data[2] =  Get_XParam_INT(1)
		RunHunShiCompound_Data[3] =  Get_XParam_INT(2)
		RunHunShiCompound_Data[4] =  Get_XParam_INT(3)
		local strText 			=  Get_XParam_STR(0)

		SelectServerQuest_InfoWindow:SetText( strText )

		LoginSelectUpdateRect()

		SelectServerQuest_Button1:SetText("Xác nh§n")
		SelectServerQuest_Button1:Show()
		SelectServerQuest_Button1:Enable()

		SelectServerQuest_Button2:SetText("Hüy")
		SelectServerQuest_Button2:Show()
		SelectServerQuest_Button2:Enable()
		
		this:Show()

	end

	--T±ng hþp hàng loÕt H°n Bång Châu
	if( event == "UI_COMMAND" and tonumber(arg0) == 79007502) then
		g_iYesNoType = 52

		HunBingZhuCompound_Data[1] =  Get_XParam_INT(0)
		HunBingZhuCompound_Data[2] =  Get_XParam_INT(1)
		HunBingZhuCompound_Data[3] =  Get_XParam_INT(2)
		local strText 			=  Get_XParam_STR(0)

		SelectServerQuest_InfoWindow:SetText( strText )

		LoginSelectUpdateRect()

		SelectServerQuest_Button1:SetText("Xác nh§n")
		SelectServerQuest_Button1:Show()
		SelectServerQuest_Button1:Enable()

		SelectServerQuest_Button2:SetText("Hüy")
		SelectServerQuest_Button2:Show()
		SelectServerQuest_Button2:Enable()
		
		this:Show()

	end

	--T±ng hþp Linh Thú Ðan
	if( event == "UI_COMMAND" and tonumber(arg0) == 31111201) then
		g_iYesNoType = 44

		LingShouDanCompound_Data[1] =  Get_XParam_INT(0)
		LingShouDanCompound_Data[2] =  Get_XParam_INT(1)
		local strText 			=  Get_XParam_STR(0)

		SelectServerQuest_InfoWindow:SetText( strText )

		LoginSelectUpdateRect()

		SelectServerQuest_Button1:SetText("Xác nh§n")
		SelectServerQuest_Button1:Show()
		SelectServerQuest_Button1:Enable()

		SelectServerQuest_Button2:SetText("Hüy")
		SelectServerQuest_Button2:Show()
		SelectServerQuest_Button2:Enable()
		
		this:Show()

	end

	if ( event == "DRESSPAINT_SELECTSERVER" ) then
		g_iYesNoType = 45
		local strDressPaint = ScriptGlobal_Format("#{SZRSYH_120912_20}",tostring(arg0))
		SelectServerQuest_InfoWindow:SetText(strDressPaint)
		LoginSelectUpdateRect()
		SelectServerQuest_Button1:SetText("#{SZRSYH_210315_02}")
		this:Show()
		SelectServerQuest_Button1:Show()
		SelectServerQuest_Button2:Hide()
		return;
	end

	if ( event == "DRESSPAINT_BINDDRESS" ) then
		g_iYesNoType = 46
		SelectServerQuest_InfoWindow:SetText("#{YJRS_140613_19}");
		LoginSelectUpdateRect();
		SelectServerQuest_Button1:SetText("#{SZRSYH_210315_04}");
		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button2:SetText("#{SZRSYH_210315_05}");
		SelectServerQuest_Button2:Show();
		this:Show();
		return;
	end
	if ( event == "WEGAME_FORCEQUIT" ) then
		EnterQuitWait(3);
		return
	end

	--L­ bao Phong H°n Løc
	if( event == "UI_COMMAND" and tonumber(arg0) == 79101102) then

		--0 Ðóng, 1 M·, 2 Làm m¾i, 3 Khung xác nh§n l¥n hai
		local nOpType 	= Get_XParam_INT(0)
		if nil == nOpType or 3 ~= nOpType then
			return
		end


		g_iYesNoType = 51

		FengHunLu_Data[1] 	=  Get_XParam_INT(1)
		FengHunLu_Data[2] 	=  Get_XParam_INT(2)
		local strText 		=  Get_XParam_STR(0)

		SelectServerQuest_InfoWindow:SetText( strText )

		LoginSelectUpdateRect()

		SelectServerQuest_Button1:SetText("#{XYSHFC_20211229_160}")
		SelectServerQuest_Button1:Show()
		SelectServerQuest_Button1:Enable()

		SelectServerQuest_Button2:SetText("#{XYSHFC_20211229_161}")
		SelectServerQuest_Button2:Show()
		SelectServerQuest_Button2:Enable()
		
		this:Show()

	end
	
	--L­ bao Phong H°n Løc
	if( event == "UI_COMMAND" and tonumber(arg0) == 88892103) then 

		g_iYesNoType = 54

		g_SelecQuest_Data[1] 	=  Get_XParam_INT(0) 
		local strText 		=  Get_XParam_STR(0)

		SelectServerQuest_InfoWindow:SetText( strText )

		LoginSelectUpdateRect()
 				
		SelectServerQuest_Button1:SetText("#{MPFC_220622_122}")
		SelectServerQuest_Button1:Show()
		SelectServerQuest_Button1:Enable()

		SelectServerQuest_Button2:SetText("#{MPFC_220622_123}")
		SelectServerQuest_Button2:Show()
		SelectServerQuest_Button2:Enable()

		this:Show()

	end

	--M¶i ngß¶i ch½i vào ðµi Tranh Bá Tái
	if (event == "UI_COMMAND" and tonumber(arg0) == 2022090601) then
		g_iYesNoType = 55

		g_ZBS_Data[1] = Get_XParam_INT(0)
		g_ZBS_Data[2] = Get_XParam_INT(1)
		g_ZBS_Data[3] = Get_XParam_INT(2)

		local strText = Get_XParam_STR(0)
		SelectServerQuest_InfoWindow:SetText(strText)

		LoginSelectUpdateRect()

		SelectServerQuest_Button1:SetText("#{WCBZ_180128_124}")
		SelectServerQuest_Button1:Show()
		SelectServerQuest_Button1:Enable()

		SelectServerQuest_Button2:SetText("#{WCBZ_180128_125}")
		SelectServerQuest_Button2:Show()
		SelectServerQuest_Button2:Enable()

		this:Show()
	end
	--Giäi tán chiªn ðµi Tranh Bá Tái
	if (event == "UI_COMMAND" and tonumber(arg0) == 2022090801) then
		g_iYesNoType = 56

		g_ZBS_Data[1] = Get_XParam_INT(0)
		g_ZBS_Data[2] = Get_XParam_INT(1)

		local strText = Get_XParam_STR(0)
		SelectServerQuest_InfoWindow:SetText(strText)

		LoginSelectUpdateRect()

		SelectServerQuest_Button1:SetText("#{WCBZ_180128_306}")
		SelectServerQuest_Button1:Show()
		SelectServerQuest_Button1:Enable()

		SelectServerQuest_Button2:SetText("#{WCBZ_180128_133}")
		SelectServerQuest_Button2:Show()
		SelectServerQuest_Button2:Enable()

		this:Show()
	end
	--Giäi ð¤u thïnh r¶i ðµi ngû
	if (event == "UI_COMMAND" and tonumber(arg0) == 2022091401) then
		g_iYesNoType = 57

		g_ZBS_Data[1] = Get_XParam_INT(0)
		g_ZBS_Data[2] = Get_XParam_INT(1)

		local strText = Get_XParam_STR(0)
		SelectServerQuest_InfoWindow:SetText(strText)

		LoginSelectUpdateRect()

		SelectServerQuest_Button1:SetText("#{WCBZ_180128_306}")
		SelectServerQuest_Button1:Show()
		SelectServerQuest_Button1:Enable()

		SelectServerQuest_Button2:SetText("#{WCBZ_180128_133}")
		SelectServerQuest_Button2:Show()
		SelectServerQuest_Button2:Enable()

		this:Show()
	end
	--Giäi ð¤u thoát ðµi ngû
	if (event == "UI_COMMAND" and tonumber(arg0) == 2022091501) then
		g_iYesNoType = 58

		g_ZBS_Data[1] = Get_XParam_INT(0)
		g_ZBS_Data[2] = Get_XParam_INT(1)

		local strText = Get_XParam_STR(0)
		SelectServerQuest_InfoWindow:SetText(strText)

		LoginSelectUpdateRect()

		SelectServerQuest_Button1:SetText("#{WCBZ_180128_306}")
		SelectServerQuest_Button1:Show()
		SelectServerQuest_Button1:Enable()

		SelectServerQuest_Button2:SetText("#{WCBZ_180128_133}")
		SelectServerQuest_Button2:Show()
		SelectServerQuest_Button2:Enable()

		this:Show()
	end
	if ( event == "UI_COMMAND" and tonumber(arg0) == 89004901) then
		--Giáng sinh Ñng cänh - Cây thông vui nhµn
		g_iYesNoType = 60
		g_bagIndex = Get_XParam_INT(0);
		SelectServerQuest_InfoWindow:SetText("#{QWSD_20221017_35}");
		LoginSelectUpdateRect();
		SelectServerQuest_Button1:SetText("#{QWSD_20221017_36}");
		SelectServerQuest_Button1:Show();
		SelectServerQuest_Button2:SetText("#{QWSD_20221017_37}");
		SelectServerQuest_Button2:Show();
		this:Show();
	end
end

function SelectServerQuest_LostPassWord()
	
	if g_iYesNoType == 29 then
		if GameProduceLogin:IsWeGameClient() <= 0 then
			GameProduceLogin:OpenURL(GetWeblink("WEB_THREEDDAYFORBIT"))
		else
			GameProduceLogin:OpenURL(GetWeblink("WEB_WEGAME_KF"))
		end
	elseif g_iYesNoType == 30 then
		if GameProduceLogin:IsWeGameClient() <= 0 then
			GameProduceLogin:OpenURL(GetWeblink("WEB_THREEDDAYFORBIT"))
		else
			GameProduceLogin:OpenURL(GetWeblink("WEB_WEGAME_KF"))
		end
	elseif g_iYesNoType == 31 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_KEYFOUND"))	
	elseif g_iYesNoType == 32 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_KEYFOUND"))
	elseif g_iYesNoType == 33 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_KEYFOUND"))
	elseif g_iYesNoType == 34 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_INPUTAUTHPHONE"))
	elseif g_iYesNoType == 36 then
		if(Variable:GetVariable("System_CodePage") == "1258") then
			GameProduceLogin:OpenURL(GetWeblink("WEB_KEYFOUND"))
		else
  	  GameProduceLogin:OpenURL(GetWeblink("WEB_KEYFOUND"))
		end
	
	elseif g_iYesNoType == 37 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_FCMXT3"))
		
	elseif g_iYesNoType == 38 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_FCMXT1"))
		
	elseif g_iYesNoType == 39 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_FCMXT2"))	
	elseif g_iYesNoType == 40 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_LSOB"))	
	elseif g_iYesNoType == 41 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_ZHJH"))	
	elseif g_iYesNoType == 47 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_FCMXT4"))	
	elseif g_iYesNoType == 48 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_FCMXT6"))
	elseif g_iYesNoType == 49 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_FCMXT7"))
	elseif g_iYesNoType == 50 then
		GameProduceLogin:OpenURL(GetWeblink("WEB_FCMXT4"))	
	end
	
end

-------------------------------------------------------------
--
--Nút 1 sñ ki®n b¤m
--
function SelectServerQuest_Bn1Click()
--0 - Thoát game
--4 - Xác nh§n có xóa ngß¶i ch½i c¤p 10 tr· lên
--5 - 7 ngày Trong nh¡c nh· xóa 10 ngß¶i ch½i c¤p tr· lên
--6 - 7 ngày H§u, 14 ngày Trong nh¡c nh· xóa 10 ngß¶i ch½i c¤p tr· lên
--7 - Có xóa ngß¶i ch½i dß¾i c¤p 10 không
--8 - Nh¡c nh· khi trên c¤p 10
	if( -1 == g_iYesNoType and 1 == g_bIsQuitMsgBox) then
		CancelQuitWait(); --Hüy bö thoát
	end
	if(0 == g_iYesNoType) then
		QuitApplication("quit");
	elseif(1 == g_iYesNoType) then
	elseif(2==g_iYesNoType) then
		GameProduceLogin:ChangeToAccountInputDlgFromSelectRole();
	elseif( 3 == g_iYesNoType ) then
		GameProduceLogin:CloseNetConnect();
	elseif( 4 == g_iYesNoType ) then
			local strInfo;
		  strInfo ="Nhân v§t cüa các hÕ không th¬ xóa ngay l§p tÑc, 3 Vui lòng 14 ,ngày sau( 268 , 46 )Tìm ( 80 , 136 )Tìm ðång nh§p game trong vòng,.ngày,,t¾i LÕc Dß½ng,,g£p Quan Hán Th÷ ho£c t¾i ÐÕi Lý,.g£p Chu Thß½ng xác nh§n 14 ."
			GameProduceLogin:ShowMessageBox( strInfo, "OK", "8" );
	elseif( 5 == g_iYesNoType ) then
	elseif( 6 == g_iYesNoType ) then
	elseif( 7 == g_iYesNoType ) then
		GameProduceLogin:DelSelRole();
	elseif( 8 == g_iYesNoType ) then
		GameProduceLogin:DelSelRole();
	elseif( 9 == g_iYesNoType ) then
		GameProduceLogin:LoginPlayer( 1 );
	elseif( 10 == g_iYesNoType ) then
		AxTrace( 0,0, "Có kích hoÕt không_ðã nh¤n OK");
	elseif(11 == g_iYesNoType) then
		GameProduceLogin:CheckAccountNoMibao();
	elseif(12 == g_iYesNoType) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "UseShelizi" )
			Set_XSCRIPT_ScriptID( 300077 )
			Set_XSCRIPT_Parameter( 0, g_bagIndex )
			Set_XSCRIPT_Parameter( 1, 0)
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	elseif(13 == g_iYesNoType) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "UseTianYuanJinDan" )
			Set_XSCRIPT_ScriptID( 332004 )
			Set_XSCRIPT_Parameter( 0, g_bagIndex )
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
	elseif(14 == g_iYesNoType) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "UseShelizi" )
			Set_XSCRIPT_ScriptID( 300088 )
			Set_XSCRIPT_Parameter( 0, g_bagIndex )
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
	elseif(15 == g_iYesNoType) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "Anqi2Shenzhen" )
			Set_XSCRIPT_ScriptID( 260001 )
			Set_XSCRIPT_Parameter( 0, g_bagIndex )
			Set_XSCRIPT_Parameter( 1, g_bagIndex2 )
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	elseif (17 == g_iYesNoType) then
		PetEquipSuitDepart:ConfirmDepart()
	elseif (18 == g_iYesNoType) then
		--Khi Nguyên bäo khóa không ðü, xác nh§n
		NpcShop:BindYuanBaoNotEnough(g_itemNum, g_item,g_pos)
	elseif (19 == g_iYesNoType) then
		LifeAbility:ConfirmDiaowenShike(1)
	elseif (20 == g_iYesNoType) then
		if g_objCared ~= -1 and g_bagIndex ~= -1 then
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("DelProtectGoods");
				Set_XSCRIPT_ScriptID(124);
				Set_XSCRIPT_Parameter(0,tonumber(g_objCared));
				Set_XSCRIPT_Parameter(1,tonumber(g_bagIndex));
				Set_XSCRIPT_ParamCount(2);
			Send_XSCRIPT();
		end
	elseif (21 == g_iYesNoType) then
		LifeAbility:ConfirmDiaowenHecheng(1)
	elseif (22 == g_iYesNoType) then
		LifeAbility:ConfirmDiaowenQianghua(1)
	elseif (23 == g_iYesNoType) then
		LifeAbility:ConfirmDiaowenShike(2)
	elseif (24 == g_iYesNoType) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("GivePrize");
			Set_XSCRIPT_ScriptID(808147)
			Set_XSCRIPT_Parameter(0,tonumber(g_objCared))
			Set_XSCRIPT_Parameter(1,tonumber(g_bagIndex))
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
	elseif (25 == g_iYesNoType) then --Hüy c§p nh§t danh sách máy chü
		--Nªu giªt tiªn trình Launch th¤t bÕi, không ¦n
		if (GameProduceLogin:KillLaunchProcess() == 0) then
			return;
		end
	elseif (30 == g_iYesNoType) then
		--Xác nh§n l¥n hai cß¶ng hóa nhanh Nguyên bäo
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("DoQuickQiangHuaByYB")
			Set_XSCRIPT_ScriptID(809262)
			Set_XSCRIPT_Parameter(0, tonumber(g_bagIndex))
			Set_XSCRIPT_Parameter(1, 1)
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	elseif (42 == g_iYesNoType) then
		--T±ng hþp hàng loÕt Tam tinh tài li®u
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "CaiLiaoCompound_New" )
			Set_XSCRIPT_ScriptID(701602)
			Set_XSCRIPT_Parameter(0,CaiLiaoCompound_Data[1])--npcid
			Set_XSCRIPT_Parameter(1,CaiLiaoCompound_Data[2])--1 Nhanh 2 Thß¶ng
			Set_XSCRIPT_Parameter(2,CaiLiaoCompound_Data[3])--LoÕi hình
			Set_XSCRIPT_Parameter(3,CaiLiaoCompound_Data[4])--LoÕi phø
			Set_XSCRIPT_Parameter(4,1)--Xác nh§n l¥n hai
			Set_XSCRIPT_ParamCount(5)
		Send_XSCRIPT()
	elseif (43 == g_iYesNoType) then
		--T±ng hþp hàng loÕt Nhu§n H°n ThÕch
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "RunHunShiCompound_New" )
			Set_XSCRIPT_ScriptID(809270)
			Set_XSCRIPT_Parameter(0,RunHunShiCompound_Data[1])--npcid
			Set_XSCRIPT_Parameter(1,RunHunShiCompound_Data[2])--1 Nhanh 2 Thß¶ng
			Set_XSCRIPT_Parameter(2,RunHunShiCompound_Data[3])--LoÕi hình
			Set_XSCRIPT_Parameter(3,RunHunShiCompound_Data[4])--LoÕi phø
			Set_XSCRIPT_Parameter(4,1)--Xác nh§n l¥n hai
			Set_XSCRIPT_ParamCount(5)
		Send_XSCRIPT()
	elseif (44 == g_iYesNoType) then
		--T±ng hþp Linh Thú Ðan
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "PetMedicineHC_ForCheck" )
			Set_XSCRIPT_ScriptID(311112)
			Set_XSCRIPT_Parameter(0,LingShouDanCompound_Data[1]) -- npcid
			Set_XSCRIPT_Parameter(1,LingShouDanCompound_Data[2]) -- standardStuff
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	elseif(46 == g_iYesNoType) then
		--g_Dress Paint_Tips Bind = 1 -- Nguyên bän c± ði¬n là biªn toàn cøc, hãy ð±i thª tr§n ði
		DressReplaceColor:SetDressPaint_TipsBind(1)
	elseif (51 == g_iYesNoType) then
		--L­ bao Phong H°n Løc
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OnUIClickCallBack" )
			Set_XSCRIPT_ScriptID(791011)
			Set_XSCRIPT_Parameter(0, FengHunLu_Data[1])
			Set_XSCRIPT_Parameter(1, FengHunLu_Data[2]) 
			Set_XSCRIPT_Parameter(2, 1) 
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	elseif (52 == g_iYesNoType) then
		--T±ng hþp hàng loÕt H°n Bång Châu
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OnHunBingZhuCompoundNew" )
			Set_XSCRIPT_ScriptID(790075)
			-- Set_XSCRIPT_Parameter(0, g_nServerObjID)					
			-- Set_XSCRIPT_Parameter(1, g_nCurSelectedPage)					
			-- Set_XSCRIPT_Parameter(2, g_nCurSelectedIndex)		
			Set_XSCRIPT_Parameter(0, HunBingZhuCompound_Data[1])					
			Set_XSCRIPT_Parameter(1, HunBingZhuCompound_Data[2])					
			Set_XSCRIPT_Parameter(2, HunBingZhuCompound_Data[3])			
			Set_XSCRIPT_Parameter(3, 1)	
			Set_XSCRIPT_ParamCount(4)
		Send_XSCRIPT()
	elseif (53 == g_iYesNoType) then
		--Ngày 1 / 5 b¡n pháo hoa
		if g_YanHua_From == 1 then
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name( "OpenUICommand" )
				Set_XSCRIPT_ScriptID(893123)	
				Set_XSCRIPT_Parameter(0, 1)		
				Set_XSCRIPT_Parameter(1, g_YanHua_Param)
				Set_XSCRIPT_ParamCount(2)
			Send_XSCRIPT()
		elseif g_YanHua_From == 2 then
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name( "OnClickFire" )
				Set_XSCRIPT_ScriptID(893124)	
				Set_XSCRIPT_Parameter(0, g_YanHua_Param)	
				Set_XSCRIPT_Parameter(1, 0)
				Set_XSCRIPT_ParamCount(2)
			Send_XSCRIPT()
		else
			--error
		end
	elseif (54 == g_iYesNoType) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "GetPage3Gift" )
			Set_XSCRIPT_ScriptID(888921)	
			Set_XSCRIPT_Parameter(0, g_SelecQuest_Data[1])	
			Set_XSCRIPT_Parameter(1, 1)
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	elseif (55 == g_iYesNoType) then
		--M¶i ngß¶i ch½i vào ðµi Tranh Bá Tái
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("Team_CallBack_InviteConfirm")
			Set_XSCRIPT_ScriptID(889961)	
			Set_XSCRIPT_Parameter(0, g_ZBS_Data[1])
			Set_XSCRIPT_Parameter(1, 1)
			Set_XSCRIPT_Parameter(2, g_ZBS_Data[2])
			Set_XSCRIPT_Parameter(3, g_ZBS_Data[3])
			Set_XSCRIPT_ParamCount(4)
		Send_XSCRIPT()
	elseif (56 == g_iYesNoType) then
		--Giäi tán chiªn ðµi Tranh Bá Tái
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("Team_CallBack_DismissConfirm")
			Set_XSCRIPT_ScriptID(889961)	
			Set_XSCRIPT_Parameter(0, g_ZBS_Data[1])
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
	elseif (57 == g_iYesNoType) then
		--Giäi ð¤u thïnh r¶i ðµi ngû
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("Team_CallBack_DeleteMemberConfirm")
			Set_XSCRIPT_ScriptID(889961)	
			Set_XSCRIPT_Parameter(0, g_ZBS_Data[2])
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
	elseif (58 == g_iYesNoType) then
		--Giäi ð¤u thoát ðµi ngû
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("Team_CallBack_QuitConfirm")
			Set_XSCRIPT_ScriptID(889961)	
			Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()
	elseif (60 == g_iYesNoType) then
		--Giáng sinh Ñng cänh - Cây thông vui nhµn
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("Confim")
			Set_XSCRIPT_ScriptID(890049)
			Set_XSCRIPT_Parameter(0,g_bagIndex);
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
	end

	this:Hide();
end


-------------------------------------------------------------
--
--Sñ ki®n Nh¤p chuµt nút 2
--
function SelectServerQuest_Bn2Click()

	if(3 == g_iYesNoType) then
		GameProduceLogin:CloseNetConnect();
	elseif( 9 == g_iYesNoType ) then
		GameProduceLogin:PassportButNotReg();
	elseif( 10 == g_iYesNoType ) then
		AxTrace( 0,0, "Có kích hoÕt không_ðã nh¤n NO");
	elseif (55 == g_iYesNoType) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("Team_CallBack_InviteConfirm")
			Set_XSCRIPT_ScriptID(889961)	
			Set_XSCRIPT_Parameter(0, g_ZBS_Data[1])
			Set_XSCRIPT_Parameter(1, 0)
			Set_XSCRIPT_Parameter(2, g_ZBS_Data[2])
			Set_XSCRIPT_Parameter(3, g_ZBS_Data[3])
			Set_XSCRIPT_ParamCount(4)
		Send_XSCRIPT()
	end

	this:Hide();
end

function SelectServerQuest_TimeOut()
  if(TimerArg == "MIBAOERROR" ) then
    SelectServerQuest_Button1:Enable()
    TimerArg = nil
  elseif(TimerArg == "USERFROMMAINPRO") then
	this:Hide();
	TimerArg = nil
  elseif(TimerArg == "WAITFORQUIT") then
	if(tonumber(g_QuitType)==0 or tonumber(g_QuitType)==3)then
		QuitApplication("quit");
	else
		AskRet2SelServer();
	end
	this:Hide();
	TimerArg = nil
	g_QuitType = nil
  elseif(TimerArg == "TURNOVER") then
	SelectServerQuest_Button1:Enable()
	TimerArg = nil
	elseif( TimerArg == "LoginCounting" ) then
    SelectServerQuest_Button1:Enable()
    TimerArg = nil
	end
end

function SelectServerQuest_Frame_OnHiden()
	if(IsWindowShow("AntiJDY")) then          --Khi giao di®n loÕi tr× lçn nhau cüa Giän Ð½n Du hi¬n th¸, không kích hoÕt phím t¡t for 69994
		DataPool:SetCanUseHotKey(0);
	else
		DataPool:SetCanUseHotKey(1);
	end
end

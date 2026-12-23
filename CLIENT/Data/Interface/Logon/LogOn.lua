local g_bInitedLoginID = 0;
local currentSoftKeyAim = 0;
local LastSoftKeyAimAfterHardware = 0;
local g_bLogOnMode;
local MiBaoDhCount = 0
local PasswdProctectTels = {"", "", "", "", ""}
local g_servername="";

local g_idBackSound = -1;
--Ðång ký sñ ki®n Pre Load
function LoginLogOn_PreLoad()

	--M· giao di®n
	this:RegisterEvent("GAMELOGIN_OPEN_COUNT_INPUT");
	this:RegisterEvent("UI_COMMAND");
	
	--Ðóng giao di®n
	this:RegisterEvent("GAMELOGIN_CLOSE_COUNT_INPUT");
	
	--Sau khi vào game, xóa tài khoän
	this:RegisterEvent("GAMELOGIN_CLEAR_ACCOUNT");
	
	--Ðång ký passport th¤t bÕi
	this:RegisterEvent("PASSPORTREG_FAILD");
	this:RegisterEvent("LOGIN_MIBAO");
	
	--Thông báo client hi¬n th¸ gþi ý bäo m§t
	this:RegisterEvent("GAMELOGIN_NOTIFY_PASSWDTEL_OPENED");
	this:RegisterEvent("PING_RESAULT")
	this:RegisterEvent("PLAYER_ENTERING_WORLD")
end

--Ðång ký sñ ki®n on Load
function LoginLogOn_OnLoad()
	--Ph¯i hþp t¯i ßu giao di®n chính, tÕm th¶i che ði Sunyan 20180322
	--MiBaoTips_InfoWindow:SetText("#{DHMB_90417_1}");
	LogOn_AntiDetect:Hide()
	LogOn_PassWord_Protect_Check:Hide()
	LogOn_PassWord_Protect_Text:Hide()
	LogOn_mibaoka:Hide() 
end

-- OnEvent

function LoginLogOn_OnEvent(event)
  if( event == "PASSPORTREG_FAILD" ) then
      local FaildInfo = tonumber( arg0 )
      
      if( 1 == FaildInfo ) then  --Ðång ký th¤t bÕi
          LogOn_Enroll1_Frame:Hide();
      end
      if( 2 == FaildInfo ) then  --Ðång ký ðã t°n tÕi
          LogOn_Enroll1_Frame:Hide();
      end
      if( 3 == FaildInfo ) then  --Mµt s¯ thông tin ði«n sai, cho phép ði«n lÕi
          LogOn_Enroll1_Accept:Enable()
      end
  end
    if ( event == "UI_COMMAND" and arg0 == "2023122306" ) then 
		LogOn_ID:SetText(arg1);
	    LogOn_PassWord:SetText(arg2);
		LogOn_CheckAccount()
	end 
	--Vào cänh, d×ng nhÕc n«n
	if( event == "PLAYER_ENTERING_WORLD") then
		if(g_idBackSound ~= -1) then
			Sound:StopSound(g_idBackSound);
			g_idBackSound = -1;
		end
	end
	--M· giao di®n nh§p tài khoän
 	if( event == "GAMELOGIN_OPEN_COUNT_INPUT" ) then
	 
		this:Show();
		LogOn_Enroll1_Frame:Hide();
			
		if( arg0 == "1" ) then
			LogOn_Enroll1_Frame:Show();
			Logon_Enroll_Init();
			LogOn_Enroll1_Accept:Enable()
			g_bLogOnMode = 1;
		else
			g_bLogOnMode = 0;
		end
		--20190528 cäi thi®n hi®u Ñng trang chü, không hi¬n th¸ bàn phím bäo m§t tÕi ðây
		CloseWindow( "SoftKeyBoard" );		
		SetSoftKeyAim( "LogOn_ID" );
		--Hi¬n th¸ thông tin t¯c ðµ
		local strHostName,ndelay,g_curSelectArea,g_curSelectServer = GetLoginServerName()
        GameProduceLogin:SetPingServer(g_curSelectArea,g_curSelectServer);--GET NEW PING
		if(ndelay<1) then
			ndelay=1;
		elseif(ndelay>9999) then
			ndelay=9999;
		end
		local state;
		if (ndelay < 200) then
			state="#e010101#c4CFA4C mßþt";
		elseif (ndelay < 500) then
			state="#e010101#cECE58D thông su¯t";
		elseif (ndelay < 800) then
			state="#e010101#cff8a00 ch§m tr­";
		else
			state="#e010101#cff0000 t¡c ngh¨n";
		end
		
		g_servername=strHostName;
		
		if(ndelay==9999) then
			SeverSituation_InfoWindow:SetText(string.format("#e010101#cfff263Máy Chü: #H%s #cfff263t¯c ðµ kªt n¯i: #Gðang ðo t¯c ðµ...",strHostName))
		else
			SeverSituation_InfoWindow:SetText(string.format("#e010101#cfff263Máy Chü: #H%s",strHostName))	
		end
		
		return;
	end
		
	
	--Ðóng giao di®n nh§p tài khoän
	if( event == "GAMELOGIN_CLOSE_COUNT_INPUT") then
		
		--Xóa m§t kh¦u
		LogOn_PassWord:SetText("");
		LogOn_ID:SetText("");
		CloseWindow( "SoftKeyBoard" );
		this:Hide();
		return;
	end
	
	if(event == "LOGIN_MIBAO" and arg0 == "softkey") then
		if( g_bLogOnMode == 1 ) then
			return;
		end
		if( currentSoftKeyAim == 1 ) then
			LogOn_LogonPassWord_Active();
		else
			LogOn_LogonID_Active();
		end
		return;
	end
	
	--Sau khi vào game, xóa tài khoän
	if( event == "GAMELOGIN_CLEAR_ACCOUNT") then
		LogOn_CheckAccount()
		--Xóa m§t kh¦u
		LogOn_PassWord:SetText("");
		LogOn_ID:SetText("");
		CloseWindow( "SoftKeyBoard" );
		this:Hide();
		return;
	end
	
	if(event == "GAMELOGIN_NOTIFY_PASSWDTEL_OPENED") then
		LogOn_MibaoShowSystemInfo(); 
	end
	
	if (event == "PING_RESAULT") then
	    LogOn_Update_Delay(ndelay)
	end
end

function LogOn_Update_Delay(ndelay)
	if(ndelay~=nil and g_servername~="")then
		if(ndelay<1) then
			ndelay=1;
		elseif(ndelay>9999) then
			ndelay=9999;
		end
		local state;
		if (ndelay < 200) then
			state="#{FWQWL_130822_05}";
		elseif (ndelay < 500) then
			state="#{FWQWL_130822_06}";
		elseif (ndelay < 800) then
			state="#{FWQWL_130822_07}";
		else
			state="#{FWQWL_130822_08}";
		end
		if(ndelay==9999) then
			SeverSituation_InfoWindow:SetText(string.format("#e010101#cfff263Máy Chü: #H%s #cfff263t¯c ðµ kªt n¯i: #Gðang ðo t¯c ðµ...",g_servername))
		else
			SeverSituation_InfoWindow:SetText(string.format("#e010101#cfff263Máy Chü: #H%s",g_servername))
		end
	end
end

-- function PassWordProtectCheckClicked()
    -- local pwCheck = LogOn_PassWord_Protect_Check:GetCheck();
	-- if (pwCheck == 1) then
		-- if( LastSoftKeyAimAfterHardware ~= currentSoftKeyAim ) then
			-- if (LastSoftKeyAimAfterHardware == 1) then
				-- LogOn_LogonPassWord_Active();
			-- else
				-- LogOn_LogonID_Active();
			-- end
		-- end
	-- end
-- end
function LogOn_Show_MibaoPage()
    GameProduceLogin:OpenURL("http://www.baidu.com")
end

function LogOn_Initilize()
	LogOn_ID:Enable();
	LogOn_ID:SetText("");
	LogOn_LogonID_Active();
	
	LogOn_PassWord:Enable();
	LogOn_PassWord:SetText("");
	
	local nAccID,nPassWord = LogOn_GetPassWord()
	if nAccID[1] ~= nil then
		for i = 1,table.getn(nAccID) do
			LogOn_Quit_List:AddTextItem(nAccID[i],i) 
		end
	end

end
----------------------------------------------------------------------------------------------------------
--
--Thoát v« giao di®n ch÷n máy chü
--
function LogOn_ExitToSelectServer()
--Thoát v« giao di®n ch÷n máy chü
	GameProduceLogin:ExitToSelectServer();
	
	--this:Hide();
end


----------------------------------------------------------------------------------------------------------
--
--Xác thñc tên ngß¶i dùng và m§t kh¦u
--
function LogOn_CheckAccount()
      
	--Thoát v« giao di®n ch÷n máy chü
	local strName = LogOn_ID:GetText();
	local strPassword = LogOn_PassWord:GetText();
	

	local strTail = ""--TÕm th¶i sØ døng h§u t¯ này, sau này s¨ bö trong Billing
	local bMiBao = 0;
	local bUseHardwareMiBao = 0;
	local strHardwarePWD = "";
	
	if(Variable:GetVariable("System_CodePage") == "1258") then
		-- Dummy
	else
		-- bMiBao = LogOn_PassWord_Protect_Check:GetCheck();
	end
		

	 
    GameProduceLogin:CheckAccount(strTail, bMiBao, bUseHardwareMiBao,strHardwarePWD);



	if(bMiBao == 0) then
		--Editbox tài khoän m§t kh¦u m¤t tiêu ði¬m nh§p
		LogOn_Frame_OnHiden();
	end
end;

function LogOn_SavePassWord(nAcc,nPass)--Lßu tài khoän ðång nh§p
        local ID,PassWord = LogOn_GetPassWord()		
		local nHave = 0
		if ID[1] ~= nil then
			for i = 1,table.getn(ID) do
		    	if ID[i] == nil then
				    break
				end
				if ID[i] == nAcc then
				    nHave = i
				end
			end
		end
		local nSvaeData = ""
		if nHave ~= 0 then
		    PassWord[nHave] = nPass
		else
		    local nData_leght = table.getn(ID)
            ID[nData_leght+1] = nAcc
            PassWord[nData_leght+1] = nPass
		end
		for i = 1,table.getn(ID) do
		    nSvaeData = nSvaeData..ID[i].."\t"..PassWord[i].."\n"
		end
        local file = io.open("./Plugin_SavePassWord.dll", "wb")
		if file ~= nil and nSvaeData ~= ""then
		    file:write(nSvaeData);
			file:close();
		end
end

function LogOn_GetPassWord()--Ð÷c tài khoän và m§t kh¦u ðång nh§p l¥n trß¾c.
        local file = io.open("./Plugin_SavePassWord.dll", "r")
		local nSavenAccID,nSavenPassd = {},{}
		local i = 1
		if file ~= nil then
            for l in file:lines() do
			    if l == nil then
				    break
				end
				local _,_,nID,nPass = string.find(l,"(.*)\t(.*)")
				nSavenAccID[i] = nID
				nSavenPassd[i] = nPass
				i = i + 1
			end
			file:close()
			return nSavenAccID,nSavenPassd
		end
	return nSavenAccID,nSavenPassd 
end

--Ðång ký tài khoän
function LogOn_AccountReg()

end
----------------------------------------------------------------------------------------------------------
--
--Ô nh§p id m¤t tiêu ði¬m
--
function Logon_ID_TabPressed()

	if( g_bLogOnMode == 0 ) then
		LogOn_LogonPassWord_Active();
	end

end

function Logon_LogOn_ID_Return()

	if(this:IsVisible() and (not IsWindowShow("LoginSelectServerQuest")) and (not IsWindowShow("FangChenMiRefuse"))) then
		LogOn_LogonPassWord_Active();
	end

end
function Logon_Password_TabPressed()
	if( g_bLogOnMode == 0 ) then
		LogOn_LogonID_Active();
	end
end
function Logon_Password_Return()	
	if(this:IsVisible() and (not IsWindowShow("LoginSelectServerQuest")) and (not IsWindowShow("FangChenMiRefuse"))) then
		LogOn_CheckAccount();
	end
end
function LogOn_ID_MouseEnter()
	LogOn_Info:SetText("#{DLJM_XML_44}");     --Thay '  ' b¢ng '  '
end
function LogOn_MouseLeave()
	LogOn_Info:SetText("");
end
function LogOn_PassWord_MouseEnter()
	LogOn_Info:SetText("#{DLJM_XML_45}");
end;
function LogOn_KeyBoard()
	SetSoftKeyAim( "LogOn_PassWord" );	
end
function LogOn_Keyboard_MouseEnter()
	LogOn_Info:SetText("#{DLJM_XML_43}");  --Thay '  ' b¢ng '  '
end
function LogOn_LogOnGame_MouseEnter()
	LogOn_Info:SetText("Nh¤p vào trò ch½i");
end;

function LogOn_Payment_MouseEnter()
	LogOn_Info:SetText("NÕp thë vào tài khoän cüa các hÕ");  --Thay '  ' b¢ng '  '
end

function LogOn_RequisitionID_MouseEnter()
	LogOn_Info:SetText("Ðång ký tài khoän m¾i");	--Thay '  ' b¢ng '  '
end;

function LogOn_Author_MouseEnter()
	LogOn_Info:SetText("Xem thông tin ðµi phát tri¬n game");
end;

function LogOn_Last_MouseEnter()
	LogOn_Info:SetText("Quay lÕi danh sách ch÷n máy chü");
end;

function LogOn_AntiDetect_MouseEnter()
	LogOn_Info:SetText("B¤m ð¬ b¡t ð¥u quét mã ðµc");
end
function LogOn_LogonID_Active()
	SetSoftKeyAim( "LogOn_ID" );	
	LogOn_ID:SetProperty("DefaultEditBox", "True");
	LogOn_PassWord:SetProperty("DefaultEditBox", "False");
	currentSoftKeyAim = 0;
	LastSoftKeyAimAfterHardware = currentSoftKeyAim;
end
function LogOn_LogonPassWord_Active()
	SetSoftKeyAim( "LogOn_PassWord" );	
	LogOn_PassWord:SetProperty("DefaultEditBox", "True");
	LogOn_ID:SetProperty("DefaultEditBox", "False");
	currentSoftKeyAim = 1;
	LastSoftKeyAimAfterHardware = currentSoftKeyAim;
end
function LogOn_Frame_OnHiden()
	LogOn_ID:SetProperty("DefaultEditBox", "False");
	LogOn_PassWord:SetProperty("DefaultEditBox", "False");
end
function Logon_LogOn_Soft_Return()
	if( g_bLogOnMode == 1 ) then
		return;
	end
	if( currentSoftKeyAim == 1 ) then
		LogOn_LogonID_Active();
	else
		LogOn_LogonPassWord_Active();
	end
end
function LogOn_Enroll1_OK(iok)
	local strName 			= LogOn_Enroll1_Name:GetText();
	local strPassword 	= LogOn_Enroll1_Edit1:GetText();
	local strPassEx 		= LogOn_Enroll1_Edit2:GetText();
	local strSupPass  	= LogOn_Enroll1_Edit3:GetText();
	local strSupPassex 	= LogOn_Enroll1_Edit4:GetText();
	local strEmail      = LogOn_Enroll1_Edit6:GetText();
	if(iok == 1) then
		GameProduceLogin:CheckBilling1( strName,strPassword,strPassEx,strSupPass,strSupPassex,1, strEmail );
	elseif (iok == 0) then
		GameProduceLogin:CheckBilling1( strName,strPassword,strPassEx,strSupPass,strSupPassex,0, strEmail );
	end
	LogOn_Enroll1_Accept:Disable()
end
function Logon_Enroll_Init()
	local strName = LogOn_ID:GetText();
	LogOn_Enroll1_Name:SetText( strName );
	LogOn_Enroll1_Edit1:SetText( "");
	LogOn_Enroll1_Edit2:SetText( "" );
	LogOn_Enroll1_Edit3:SetText( "" );
	LogOn_Enroll1_Edit4:SetText( "" );
	LogOn_Enroll1_Edit6:SetText( "" );
	LogOn_PassWord:Disable();
	LogOn_ID:Disable();

end
function LogOn_Enroll1_Cancel()
	g_bLogOnMode = 0;
	LogOn_Enroll1_Frame:Hide();
	LogOn_PassWord:Enable();
	LogOn_ID:Enable();
	--GØi m§t kh¦u m£c ð¸nh
	GameProduceLogin:PassportButNotReg();
end

-- function Logon_LostPassWord()
	-- local PassData = ""
    -- local file = io.open("./Plugin_SavePassWord.dll", "wb")
	-- if file ~= nil then
		-- file:write(PassData);
		-- file:close();
	-- end
	-- LogOn_Initilize()
-- end
function Logon_LostPassWord()
PushEvent("UI_COMMAND",2023122205);
		--local PassData = ""
       -- local file = io.open("./Plugin_SavePassWord.dll", "wb")
		--if file ~= nil then
		--    file:write(PassData);
		--	file:close();
		--end
		--LogOn_Initilize()
		--Log On_Quit_List:Set Text("Ch÷n tài khoän");
end
function LogOn_AccountChongZhi()
	GameProduceLogin:OpenURL("http://www.baidu.com")

end

function Logon_Enroll_PressTable( iIndex )
	
	if( 1 == iIndex ) then
		LogOn_Enroll1_Edit2:SetProperty("DefaultEditBox", "True");
		LogOn_Enroll1_Edit1:SetProperty("DefaultEditBox", "False");
		currentSoftKeyAim = 0;
	end
	
	if( 2 == iIndex ) then
		LogOn_Enroll1_Edit3:SetProperty("DefaultEditBox", "True");
		LogOn_Enroll1_Edit2:SetProperty("DefaultEditBox", "False");
		currentSoftKeyAim = 0;
	end
	
	if( 3 == iIndex ) then
		LogOn_Enroll1_Edit4:SetProperty("DefaultEditBox", "True");
		LogOn_Enroll1_Edit3:SetProperty("DefaultEditBox", "False");
		currentSoftKeyAim = 0;
	end
	
	if( 4 == iIndex ) then
		LogOn_Enroll1_Edit6:SetProperty("DefaultEditBox", "True");
		LogOn_Enroll1_Edit4:SetProperty("DefaultEditBox", "False");
		currentSoftKeyAim = 0;
	end
	
	if( 5 == iIndex ) then
		LogOn_Enroll1_Edit1:SetProperty("DefaultEditBox", "True");
		LogOn_Enroll1_Edit6:SetProperty("DefaultEditBox", "False");
		currentSoftKeyAim = 0;
	end
end



function LogOn_MibaoSetToolTip()
	local strStart = "#{DHMB_081014_001_1}"
	local strCat = "#{WENZI_HUO}"
	local strEnd = "#{DHMB_081014_001_2}"
	local strTmp = strStart
	local strMid = ""
	local i = 0
	for i=1,MiBaoDhCount do
		if ( MiBaoDhCount > 1 and i < MiBaoDhCount) then
			strMid = PasswdProctectTels[i]..","
		elseif ( i == MiBaoDhCount and i ~= 1) then
			strMid = strCat.. PasswdProctectTels[i];
	    else
	        strMid = PasswdProctectTels[i];
		end	
		strTmp = strTmp..strMid;
		
	end
	strTmp = strTmp..strEnd
end
function LogOn_Region_MouseEnter()

end
function LogOn_TieShen_MibaoPage()
         ShowWebLink(1)
end
function LogOn_MibaoShowSystemInfo()
	local strStart = "#{DHMB_081014_003_1}"
	local strCat = "#{WENZI_HUO}"
	local strEnd = "#{DHMB_081014_003_2}"
	local strTmp = strStart
	local strMid = ""
	local i = 0
	for i=1,MiBaoDhCount do
		if ( MiBaoDhCount > 1 and i < MiBaoDhCount) then
			strMid = PasswdProctectTels[i]..","
		elseif ( i == MiBaoDhCount and i ~= 1) then
			strMid = strCat.. PasswdProctectTels[i];
	    else
	        strMid = PasswdProctectTels[i];
		end	
		strTmp = strTmp..strMid;
		
	end
	strTmp = strTmp..strEnd
	GameProduceLogin:GameLoginShowSystemInfo(strTmp);
end

function LogOn_AntiDetect_Begin()
	
end

function Logon_QuitLogin()
    local _name,ComIdx = LogOn_Quit_List:GetCurrentSelect()
    if ComIdx > 0 then
	    local nAccID,nPassWord = LogOn_GetPassWord()
		if nAccID[ComIdx] == nil or nPassWord[ComIdx] == nil or nPassWord[ComIdx] == "" or nAccID[ComIdx] == "" then
		    return
		end
		LogOn_ID:SetText(nAccID[ComIdx]);
	    LogOn_PassWord:SetText(nPassWord[ComIdx]);
		--LogOn_CheckAccount()
	end
end
-- HJ15P direct registration: the local billing creates a new account
-- from the first normal login. Existing accounts still verify passwords.
function LogOn_AccountReg()
 if LogOn_ID:GetText() == "" or LogOn_PassWord:GetText() == "" then
  HJ15P_RegistrationHelp:SetText("Nh§p tài khoän m¾i và m§t kh¦u, sau ðó b¤m Ðång ký ho£c Vào trò ch½i.")
  LogOn_LogonID_Active()
  return
 end
 LogOn_CheckAccount()
end

--∞≤»´÷––ƒ∆ ºΩÁ√Ê(∞≤»´∆¿∑÷ΩÁ√Ê)--Manda 2013-8-1

-- ΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√

local g_SafeCenter_SafeScore_Frame_UnifiedXPosition;

local g_SafeCenter_SafeScore_Frame_UnifiedYPosition;

local Total_Score

local ScoreStr
local g_SafeCenter_SafeScore_SecurityCodeTime = 0;

-----------∏˜∏ˆƒ£øÈµƒµ√∑÷ begin-------

local Zero_Score
local SafePattern_Score
local SafePattern_Score_NoMobilePhone 
local MobilePhone_Score  
local SecondPassword_Score   
local SecondPassword_Score_NoMobilePhone

--’À∫≈√‹±£µ√∑÷
local AccountProtection_Score    

--’À∫≈√‹±£µƒ◊”œÓ
local PhoneMibao_Score  		
local HardMibao_Score    
local PhoneMibao_Score_NoMobilePhone 
local HardMibao_Score_NoMobilePhone 

--------------------------------------

local g_ActionButton = {}

local SafeScore_Mask = {}

local SafeScore_Star = {}

local g_StarStatus = {
						[1] = "set:SafeCenter_01 image:SafeCenter_EmptyStar",
						[2] = "set:SafeCenter_01 image:SafeCenter_OneStar",
						[3] = "set:SafeCenter_01 image:SafeCenter_HalfStar",
																}

local g_SafeScore = {
						[1] = "set:SafeCenter_01 image:SafeCenter_Score0",
						[2] = "set:SafeCenter_01 image:SafeCenter_Score10",
						[3] = "set:SafeCenter_01 image:SafeCenter_Score20",
						[4] = "set:SafeCenter_01 image:SafeCenter_Score30",
						[5] = "set:SafeCenter_01 image:SafeCenter_Score40",
						[6] = "set:SafeCenter_01 image:SafeCenter_Score50",
						[7] = "set:SafeCenter_01 image:SafeCenter_Score60",
						[8] = "set:SafeCenter_01 image:SafeCenter_Score70",
						[9] = "set:SafeCenter_01 image:SafeCenter_Score80",
						[10] = "set:SafeCenter_01 image:SafeCenter_Score90",
						[11] = "set:SafeCenter_01 image:SafeCenter_Score100",											
																}

function SafeCenter_SafeScore_PreLoad()
	--ø™∆ÙΩÁ√Ê
	this:RegisterEvent("OPEN_SAFECENTER_SAFESCORE");

	-- ∞≤»´ƒ£ Ω ◊¥Ã¨∏¸–¬
	this:RegisterEvent("UPDATE_AUTHORIZEDSAFEFLAG")
	-- œÏ”¶À¢–¬∆¿∑÷
 	this:RegisterEvent("UPDATE_ASKSCORE")

 	-- ”Œœ∑ΩÁ√Ê≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	this:RegisterEvent("ADJEST_UI_POS",false);
    -- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("MOBILEAPPROVE_SECURITYCODE",false)
	this:RegisterEvent("MOBILEAPPROVE_APPROVE",false)
	this:RegisterEvent("MOBILEAPPROVE_GETPRIZE",false)
end	

function SafeCenter_SafeScore_OnLoad()

	-- ±£¥ÊΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
	g_SafeCenter_SafeScore_Frame_UnifiedXPosition	= SafeCenter_SafeScore_Frame : GetProperty("UnifiedXPosition");
	g_SafeCenter_SafeScore_Frame_UnifiedYPosition	= SafeCenter_SafeScore_Frame : GetProperty("UnifiedYPosition");

	Total_Score 			 =  0 
	Zero_Score        		 =  0
	SafePattern_Score  		 = 10
	MobilePhone_Score  	     = 40
	SecondPassword_Score     = 10

	SafePattern_Score_NoMobilePhone = 20 
 	SecondPassword_Score_NoMobilePhone = 20	

	-------’À∫≈√‹±£µƒ◊”œÓ--------
	PhoneMibao_Score  		 = 30
	HardMibao_Score          = 40

	PhoneMibao_Score_NoMobilePhone = 50
	HardMibao_Score_NoMobilePhone = 60
	------------------------------

	--’À∫≈√‹±£µ√∑÷
	--º∆À„∑Ω Ω:MIN(40,HardMibao_Score*Ã˘…Ì√‹±£∞Û∂®◊¥Ã¨+PhoneMibao_Score*µÁª∞√‹±£∞Û∂®◊¥Ã¨)
	AccountProtection_Score  =  0 
	--¡ÏΩ±øÚ
	g_ActionButton[0] =  SafeCenter_SafeScore_ActionButton1
	g_ActionButton[1] =  SafeCenter_SafeScore_ActionButton2
	g_ActionButton[2] =  SafeCenter_SafeScore_ActionButton3
	g_ActionButton[3] =  SafeCenter_SafeScore_ActionButton4

	SafeScore_Mask[0] = SafeCenter_SafeScore_Item1_Mask
	SafeScore_Mask[1] = SafeCenter_SafeScore_Item2_Mask
	SafeScore_Mask[2] = SafeCenter_SafeScore_Item3_Mask
	SafeScore_Mask[3] = SafeCenter_SafeScore_Item4_Mask

	--–«–«≥ı ºªØ
	SafeScore_Star[0] = SafeCenter_SafeScore_Star1
	SafeScore_Star[1] = SafeCenter_SafeScore_Star2
	SafeScore_Star[2] = SafeCenter_SafeScore_Star3
	SafeScore_Star[3] = SafeCenter_SafeScore_Star4
	SafeScore_Star[4] = SafeCenter_SafeScore_Star5

end

function SafeCenter_SafeScore_OnEvent(event)

	if ( event == "OPEN_SAFECENTER_SAFESCORE") then
		if( this:IsVisible() ) then
			return
		else
			--Õ¨≤ΩøÕªß∂À ±º‰ for safecheckΩÁ√Ê
			--∂˛º∂√‹¬Î—È÷§µƒ ±∫Úª·”√µΩ 
			AskServerTimeAgain()

			SafeCenter_SafeScore_Open();
		end

	-- À¢–¬∆¿∑÷°¢À¢–¬ΩÁ√Ê∞Û∂®◊¥Ã¨
	elseif( event == "UPDATE_ASKSCORE")then
		Total_Score = tonumber(arg0);
		SafeCenter_SafeScore_UpdateFrame();

	-- À¢–¬¡Ï»°÷‹Ω±¿¯œ‘ æ(µ„ª˜¡Ï»°÷Æ∫Û£¨À¢–¬◊¥Ã¨)
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 890643) then
		SafeCenter_SafeScore_UpdateFrame();
		
	--µ„ª˜∑÷“≥≥©”Œ+ ±∫Úœ‘ æ
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 2014090301) then
		local IsGetAward = tonumber(Get_XParam_INT(0))
		SafeCenter_SafeScore_CYJCONTENT_SHOW(IsGetAward)
	
	--¡Ï»°Ω±¿¯∫ÛÀ¢–¬
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 2014090302) then
		local IsGetAward = tonumber(Get_XParam_INT(0))
		SafeCenter_SafeScore_CYJCONTENT_SHOW(IsGetAward)

	--  ⁄»®ƒ£ Ω ◊¥Ã¨∏¸–¬
	elseif (event == "UPDATE_AUTHORIZEDSAFEFLAG" ) then		
		if (arg0 == "1") then
			SafeCenter_SafeScore_SafePattenSatusIsOpened();
		elseif(arg0 == "0") then
			SafeCenter_SafeScore_SafePattenButtonIsClosed();		
		end
		
	-- ÷ª˙»œ÷§-ªÒ»°—È÷§¬Î
	elseif (event == "MOBILEAPPROVE_SECURITYCODE" ) then
		if ( tonumber(arg0) == 1 ) then
			PushDebugMessage("#{SJRZ_180827_16}");
			SafeCenter_SafeScore_Mobile_Show();
		else
			SafeCenter_SafeScore_SecurityCode_Msg(tonumber(arg1));
		end		
	
	-- ÷ª˙»œ÷§-»œ÷§
	elseif (event == "MOBILEAPPROVE_APPROVE" ) then
		if ( tonumber(arg0) == 1 ) then
			PushDebugMessage("#{SJRZ_180827_24}");
			SafeCenter_SafeScore_Mobile_Show();
		else
			PushDebugMessage("#{SJRZ_180827_18}");
		end
	
	-- ÷ª˙»œ÷§-¡ÏΩ±
	elseif (event == "MOBILEAPPROVE_GETPRIZE" ) then
		if ( tonumber(arg0) == 1 ) then
			SafeCenter_SafeScore_Mobile_Show();
		end

	-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	elseif (event == "ADJEST_UI_POS" ) then
		SafeCenter_SafeScore_Frame_On_ResetPos();
	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ		
	elseif (event == "VIEW_RESOLUTION_CHANGED" ) then
		SafeCenter_SafeScore_Frame_On_ResetPos();
	end
	
end	

--===============================================
-- 					«–ªªΩÁ√Ê
--===============================================
--¥Úø™∆¿∑÷ΩÁ√Ê “≤æÕ «÷˜ΩÁ√Ê--
function SafeCenter_SafeScore_Open()

	if GameProduceLogin:IsWeGameClient() > 0 then
		return
	end

	CloseWindow("SafeCenter_SafeScore", true) 	 
	CloseWindow("SafeCenter_SafePattern", true) 
	CloseWindow("SafeCenter_MobilePhone", true)
	CloseWindow("SafeCenter_SafeTime", true)
	CloseWindow("SafeCenter_AccountProtection", true)
	CloseWindow("SafeCenter_SecondPassword", true)
	CloseWindow("SafeCenter_SafeCheck", true)
	CloseWindow("SafeCenter_LockUnlock", true)	  
	
	if GameProduceLogin:IsWeGameClient() > 0 then
		SafeCenter_SafeScore_WeGame_BackgroundRight_Frame:Show();
		SafeCenter_SafeScore_BackgroundRight_Frame:Hide();
	else
		SafeCenter_SafeScore_WeGame_BackgroundRight_Frame:Hide();
		SafeCenter_SafeScore_BackgroundRight_Frame:Show();
		
		DataPool:Lua_ClearPhoneApproveActionItem();
		if KaJi:LuaFnIsKaJiServer() == 1 and KaJi:LuaFnGetKaJiType(42) > 0 then
			DataPool:Lua_SetPhoneApproveActionItem( 0, 39923668 );
		else
			DataPool:Lua_SetPhoneApproveActionItem( 0, 39921577 );
		end
		DataPool:Lua_UpdatePhoneApproveActionItem();
	end
		
	SafeCenter_SafeScore_RenzhengNum2_2:SetProperty("MaxTextLength", "20")
	SafeCenter_SafeScore_RenzhengNum2_2:SetText("H„y nhßp tin nh°n m„ ki¨m ch—ng.");


	--≈–∂œ «∑Ò «µ«¬Ω∫Ûµ⁄“ª¥Œø™∆Ù »Áπ˚ «‘Ú…Í«Î»œ÷§ ÷ª˙◊¥Ã¨ µ˜”√
    --SafeCenterMessagebox¥∞ø⁄
    local FirstOpenSafeCenterFlag = DataPool:GetFirstOpenSafeCenterFlag()

    if( FirstOpenSafeCenterFlag  == 0 ) then
    	PushEvent("OPEN_SAFECENTER_MESSAGEBOX")
    	return
    end

	AskSafeScore()

    SafeCenter_SafeScore_Update()

	SafeCenter_SafeScore_UpdateFrame() 

    --Add by Manda 2013-12-26 
	--’∆÷–±¶

	local IsApprovePhoneIsOpenFlag = DataPool:GetMobilePhoneConfigFlag()

	if IsApprovePhoneIsOpenFlag == 0 then
	   SafeCenter_SafeScore_BackgroundDown2_Frame:SetProperty("Visible","False")
	   SafeCenter_SafeScore_BackgroundDown2_Frame_NoMobile:SetProperty("Visible","True")
           SafeCenter_SafeScore_BackgroundDown3_Text2:SetText("#{AQZX140304_02}")	   
   	else
	   SafeCenter_SafeScore_BackgroundDown2_Frame:SetProperty("Visible","True")
	   SafeCenter_SafeScore_BackgroundDown2_Frame_NoMobile:SetProperty("Visible","False")	
	   SafeCenter_SafeScore_BackgroundDown3_Text2:SetText("#{AQZX_130812_132}")
	end
	
	--≥ı ºªØµÁª∞√‹±£ -----------------------Modify by s 2014-8-22
	--if(IsPhoneProtectSetup() == 0) then
		SafeCenter_SafeScore_BackgroundDown2_Frame_NoMSafe:SetProperty("Visible","True")
		SafeCenter_SafeScore_BackgroundDown2_Frame:SetProperty("Visible","False")
	--else
	--	SafeCenter_SafeScore_BackgroundDown2_Frame_NoMSafe:SetProperty("Visible","False")
	--	SafeCenter_SafeScore_BackgroundDown2_Frame:SetProperty("Visible","True")
	--end
	
	--≥©”Œ+÷‹Ω±¿¯≥ı ºªØ
	SafeCenter_SafeScore_CYJReward_Flag()
	if ( IsAppWareProtectSetup() ~= 1) then
		SafeCenter_SafeScore_CYJ_GetButton:Disable()
		SafeCenter_SafeScore_CYJ_Text2:SetText("#{CY+ZJ_140820_07}")
	end
	
	this:Show()

end
--¥Úø™∞≤»´ƒ£ ΩΩÁ√Ê--
function SafeCenter_SafeScore_OpenPattern()
	  Variable:SetVariable("SelfUnionPos", SafeCenter_SafeScore_Frame:GetProperty("UnifiedPosition"), 1);
      OpenSafePattern();
end
--¥Úø™ ÷ª˙»œ÷§ΩÁ√Ê--
function SafeCenter_SafeScore_OpenMobilePhone()
	  Variable:SetVariable("SelfUnionPos", SafeCenter_SafeScore_Frame:GetProperty("UnifiedPosition"), 1);
      OpenMobilePhone();
end
--¥Úø™∞≤»´ ±º‰ΩÁ√Ê--
function SafeCenter_SafeScore_OpenSafeTime()
	  Variable:SetVariable("SelfUnionPos", SafeCenter_SafeScore_Frame:GetProperty("UnifiedPosition"), 1);
      OpenSafeTime();
end
function SafeCenter_SafeScore_OpenAccountProtection()
	  Variable:SetVariable("SelfUnionPos", SafeCenter_SafeScore_Frame:GetProperty("UnifiedPosition"), 1);
      OpenAccountProtection();
end
function SafeCenter_SafeScore_OpenSecondPassword()
	  Variable:SetVariable("SelfUnionPos", SafeCenter_SafeScore_Frame:GetProperty("UnifiedPosition"), 1);
      OpenSecondPassword();
end
function SafeCenter_SafeScore_OpenSafeCheck()
	  Variable:SetVariable("SelfUnionPos", SafeCenter_SafeScore_Frame:GetProperty("UnifiedPosition"), 1);
      OpenSafeCheck();
end
function SafeCenter_SafeScore_OpenLockUnlock()
	  Variable:SetVariable("SelfUnionPos", SafeCenter_SafeScore_Frame:GetProperty("UnifiedPosition"), 1);
      OpenLockUnlock();
end
----------------------------------
--∏¸–¬selected∞¥º¸ ‘⁄—°‘Ò∞≤»´∆¿∑÷ΩÁ√Êµƒ ±∫Úµ˜”√--
function SafeCenter_SafeScore_UpdateFrame()

	 SafeCenter_SafeScore_MainButton_SafeScore:SetProperty("Selected", "True");  
	 SafeCenter_SafeScore_MainButton_SafeScore:SetProperty("RiseOnClick", "False");
	 SafeCenter_SafeScore_MainButton_SafePattern:SetProperty("Selected", "False");
	 SafeCenter_SafeScore_MainButton_MobilePhone:SetProperty("Selected", "False");
	 SafeCenter_SafeScore_MainButton_SafeTime:SetProperty("Selected", "False");
	 SafeCenter_SafeScore_MainButton_AccountProtection:SetProperty("Selected", "False");
	 SafeCenter_SafeScore_MainButton_SecondPassword:SetProperty("Selected", "False");
	 SafeCenter_SafeScore_MainButton_SafeCheck:SetProperty("Selected", "False");	 	 
	 SafeCenter_SafeScore_MainButton_LockUnlock:SetProperty("Selected", "False");

	 --…Ë÷√ SafePattern Open/Close_Button ◊¥Ã¨
	 if(GetAuthorizedSafeFlag() == 1) then
	 	SafeCenter_SafeScore_SafePattenSatusIsOpened()
	 elseif(GetAuthorizedSafeFlag() == 0) then
	 	SafeCenter_SafeScore_SafePattenButtonIsClosed()
	 end	 

	--≥ı ºªØ ÷ª˙»œ÷§∞¥≈•…œµƒŒƒ◊÷
  	if(GetApprovedPhoneFlag() == 1) then
    	SafeCenter_SafeScore_ModificationPhoneNumber()
	elseif(GetApprovedPhoneFlag() == 0) then
		SafeCenter_SafeScore_ApprovedPhoneNumber()
	end

	--º∆À„’À∫≈√‹±£µ√∑÷(’À∫≈√‹±£∞¸¿®”≤º˛√‹±£∫ÕµÁª∞√‹±££¨æﬂÃÂº∆À„∑Ω∑®º˚TOP)
	SafeCenter_SafeScore_CalculateProMibaoScore()

	--Add by Manda 2013-12-26 
	--≥ı ºªØ’∆÷–±¶∞¥≈•…œµƒŒƒ◊÷
	if(IsAppWareProtectSetup() == 1) then
		SafeCenter_SafeScore_HaveAppWareProtected()
	else
	    SafeCenter_SafeScore_NotHaveAppWareProtected()
	end

	--≥ı ºªØµÁª∞√‹±£∞¥≈•…œµƒŒƒ◊÷
	--if(IsPhoneProtectSetup() == 0) then
		SafeCenter_SafeScore_BindPhoneMibao()
	--else
	--	SafeCenter_SafeScore_UnlockBindPhoneMibao()		
	--end	

	--≥ı ºªØ∂˛º∂√‹¬Î∞¥≈•…œµƒŒƒ◊÷
    local isSetMinorPwd = IsMinorPwdSetup();

    if(tonumber(isSetMinorPwd) == 1) then
    	SafeCenter_SafeScore_ModifySecondPwd()
	else
        SafeCenter_SafeScore_SettingSecondPwd()
	end

	--A«¯ –«–«…œµƒ–¸ø’tips
	ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_04}", Total_Score)
	SafeCenter_SafeScore_BackgroundDown_Frame1_DefaultWindow1:SetToolTip(ScoreStr)	
	SafeCenter_SafeScore_ScorePhoto:SetToolTip(ScoreStr)	
	SafeCenter_SafeScore_BackgroundDown_ShowScoreTip:SetToolTip(ScoreStr)	
	--–«–«≥ı ºªØ
	for i=0,4 do
		SafeScore_Star[i]:SetProperty("Image",g_StarStatus[1])
	end

	--∑÷ ˝/–«–« œ‘ æ
	if(Total_Score == 0) then
	SafeCenter_SafeScore_ScorePhoto:SetProperty("Image",g_SafeScore[1])
	elseif(Total_Score == 10) then
	SafeCenter_SafeScore_ScorePhoto:SetProperty("Image",g_SafeScore[2])
	SafeCenter_SafeScore_Star1:SetProperty("Image",g_StarStatus[3])
	elseif(Total_Score == 20) then
	SafeCenter_SafeScore_ScorePhoto:SetProperty("Image",g_SafeScore[3])	
	SafeCenter_SafeScore_Star1:SetProperty("Image",g_StarStatus[2])
	elseif(Total_Score == 30) then
	SafeCenter_SafeScore_ScorePhoto:SetProperty("Image",g_SafeScore[4])	
	SafeCenter_SafeScore_Star1:SetProperty("Image",g_StarStatus[2])
	SafeCenter_SafeScore_Star2:SetProperty("Image",g_StarStatus[3])	
	elseif(Total_Score == 40) then
	SafeCenter_SafeScore_ScorePhoto:SetProperty("Image",g_SafeScore[5])	
	SafeCenter_SafeScore_Star1:SetProperty("Image",g_StarStatus[2])
	SafeCenter_SafeScore_Star2:SetProperty("Image",g_StarStatus[2])		
	elseif(Total_Score == 50) then
	SafeCenter_SafeScore_ScorePhoto:SetProperty("Image",g_SafeScore[6])	
	SafeCenter_SafeScore_Star1:SetProperty("Image",g_StarStatus[2])
	SafeCenter_SafeScore_Star2:SetProperty("Image",g_StarStatus[2])	
	SafeCenter_SafeScore_Star3:SetProperty("Image",g_StarStatus[3])		
	elseif(Total_Score == 60) then
	SafeCenter_SafeScore_ScorePhoto:SetProperty("Image",g_SafeScore[7])		
	SafeCenter_SafeScore_Star1:SetProperty("Image",g_StarStatus[2])
	SafeCenter_SafeScore_Star2:SetProperty("Image",g_StarStatus[2])	
	SafeCenter_SafeScore_Star3:SetProperty("Image",g_StarStatus[2])			
	elseif(Total_Score == 70) then
	SafeCenter_SafeScore_ScorePhoto:SetProperty("Image",g_SafeScore[8])	
	SafeCenter_SafeScore_Star1:SetProperty("Image",g_StarStatus[2])
	SafeCenter_SafeScore_Star2:SetProperty("Image",g_StarStatus[2])	
	SafeCenter_SafeScore_Star3:SetProperty("Image",g_StarStatus[2])	
	SafeCenter_SafeScore_Star4:SetProperty("Image",g_StarStatus[3])			
	elseif(Total_Score == 80) then
	SafeCenter_SafeScore_ScorePhoto:SetProperty("Image",g_SafeScore[9])	
	SafeCenter_SafeScore_Star1:SetProperty("Image",g_StarStatus[2])
	SafeCenter_SafeScore_Star2:SetProperty("Image",g_StarStatus[2])	
	SafeCenter_SafeScore_Star3:SetProperty("Image",g_StarStatus[2])	
	SafeCenter_SafeScore_Star4:SetProperty("Image",g_StarStatus[2])		
	elseif(Total_Score == 90) then
	SafeCenter_SafeScore_ScorePhoto:SetProperty("Image",g_SafeScore[10])
	SafeCenter_SafeScore_Star1:SetProperty("Image",g_StarStatus[2])
	SafeCenter_SafeScore_Star2:SetProperty("Image",g_StarStatus[2])	
	SafeCenter_SafeScore_Star3:SetProperty("Image",g_StarStatus[2])	
	SafeCenter_SafeScore_Star4:SetProperty("Image",g_StarStatus[2])	
    SafeCenter_SafeScore_Star5:SetProperty("Image",g_StarStatus[3])	
	elseif(Total_Score == 100)then
	SafeCenter_SafeScore_ScorePhoto:SetProperty("Image",g_SafeScore[11])
	SafeCenter_SafeScore_Star1:SetProperty("Image",g_StarStatus[2])
	SafeCenter_SafeScore_Star2:SetProperty("Image",g_StarStatus[2])	
	SafeCenter_SafeScore_Star3:SetProperty("Image",g_StarStatus[2])	
	SafeCenter_SafeScore_Star4:SetProperty("Image",g_StarStatus[2])	
    SafeCenter_SafeScore_Star5:SetProperty("Image",g_StarStatus[2])			
	end	

	
	SafeCenter_SafeScore_CYJ_Hide()
	SafeCenter_SafeScore_Show()
	SafeCenter_SafeScore_Mobile_Hide();
		
	--¡ÏΩ±ŒÔ∆∑∏¸–¬
	--Ps:¥˙±ÌµƒSafeScore.txt÷–µƒ–– ˝°£æÕ“ª––À˘“‘Œ™0.
	DataPool:Lua_UpdateSafeScoreBonusItem(0)

	for i = 0 , 3 do
		local theAction = EnumAction(i, "safescore_item");
		g_ActionButton[i]:SetActionItem(theAction:GetID());
	end

	-- «∑Ò¡Ïπ˝Ω±∆∑
	local ret = DataPool:Lua_IsHaveGot_SafeScore_BonusItem()
	
	if (ret == 1) then		
		for i=0,3 do
			SafeScore_Mask[i]:SetProperty("Visible","true")	
		end
		SafeCenter_SafeScore_GetButton:Disable()
	else 	
		for i=0,3 do
			SafeScore_Mask[i]:SetProperty("Visible","False")	
		end
		SafeCenter_SafeScore_GetButton:Enable()		
	end
end

--µ√µΩµ±«∞UIŒª÷√
function SafeCenter_SafeScore_Update()
	-- body
	local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	if(selfUnionPos ~= nil) then
		SafeCenter_SafeScore_Frame:SetProperty("UnifiedPosition", selfUnionPos);
	end
end

--∏¸–¬÷˜ΩÁ√ÊŒª÷√
function SafeCenter_SafeScore_Frame_On_ResetPos()

	SafeCenter_SafeScore_Frame : SetProperty("UnifiedXPosition", g_SafeCenter_SafeScore_Frame_UnifiedXPosition);
	SafeCenter_SafeScore_Frame : SetProperty("UnifiedYPosition", g_SafeCenter_SafeScore_Frame_UnifiedYPosition);

end


--===============================================
-- 					∞≤»´∆¿∑÷
--===============================================
--A«¯”Ú(∆¿∑÷«¯”Ú)

function SafeCenter_SafeScore_FreshSafeScore()

	AskMibaoStatus();

end

--B«¯”Ú

-- ⁄»®ƒ£ Ω µ„ª˜ø™∆Ù/πÿ±’∞¥≈•
function SafeCenter_SafeScore_SafePattern_OpenOrClose_Click(  )
    
	--ºÏ≤È’À∫≈∞≤»´◊¥Ã¨
	local g_SafeCheckIsOK = 1

	Variable:SetVariable("SelfUnionPos", SafeCenter_SafeScore_Frame:GetProperty("UnifiedPosition"), 1)

	g_SafeCheckIsOK = CheckPlayerAccountSafety()

	if(g_SafeCheckIsOK == 1) then

		--πÿ±’->ø™∆Ù 
		if(GetAuthorizedSafeFlag() == 0) then
			--µ˜”√∂˛¥Œ»∑»œøÚ
			PushEvent( "ATHORSECFRAME",0)
			return
		end

		--ø™∆Ù->πÿ±’
		if(GetAuthorizedSafeFlag() == 1) then
			SetAuthorizedSafeFlag(0);		
			return
		end

	end
end

-- ∂˛º∂√‹¬Î …Ë÷√/–ﬁ∏ƒ
function SafeCenter_SafeScore_SettingMonitorPassword_Clicked( )
	SafeCenter_SafeScore_OpenSecondPassword()
end

-- ≥¨¡¥ »œ÷§ ÷ª˙
function SafeCenter_SafeScore_ApprovedPhoneNumber_Clicked()
	GameProduceLogin:OpenURL(GetWeblink("WEB_ANQUANZHONGXIN_RZSJ"))
end

-- ≥¨¡¥ µÁª∞√‹±£
function SafeCenter_SafeScore_PhoneNumberMibao_Clicked()
	GameProduceLogin:OpenURL(GetWeblink("WEB_ANQUANZHONGXIN_DHMB"))
end
-- ≥¨¡¥ ∞≤»´÷––ƒπŸÕ¯
function SafeCenter_SafeScore_GW_Clicked()
	GameProduceLogin:OpenURL(GetWeblink("WEB_ANQUANZHONGXIN_GW"))
end

-- ≥¨¡¥ ’À∫≈∆ΩÃ®
function SafeCenter_SafeScore_ZHPT_Clicked()
	GameProduceLogin:OpenURL(GetWeblink("WEB_ANQUANZHONGXIN_ZHPT"))
end

-- ≥¨¡¥ øÕ∑˛÷––ƒ
function SafeCenter_SafeScore_KFZX_Clicked()
	GameProduceLogin:OpenURL(GetWeblink("WEB_ANQUANZHONGXIN_KFZX"))
end

--≥¨¡¥ ’∆÷–±¶
function SafeCenter_SafeScore_ZZB_Clicked()
	GameProduceLogin:OpenURL(GetWeblink("WEB_ANQUANZHONGXIN_ZZB"))
end


--∑÷“≥œ‘ æ∞≤»´∆¿∑÷°¢≥©”Œ+
function SafeCenter_SafeScore_BackgroundDown3Xin_GetClick(nIndex)
	if nIndex == 1 then
		--œ‘ æ∞≤»´∆¿∑÷
		--“˛≤ÿ≥©”Œ+¡ÏΩ±
		--“˛≤ÿ ÷ª˙»œ÷§ΩÁ√Ê
		SafeCenter_SafeScore_CYJ_Hide()
		SafeCenter_SafeScore_Show()
		SafeCenter_SafeScore_Mobile_Hide();
				
		DataPool:Lua_UpdateSafeScoreBonusItem(0)

		for i = 0 , 3 do
			local theAction = EnumAction(i, "safescore_item");
			g_ActionButton[i]:SetActionItem(theAction:GetID());
		end

		-- «∑Ò¡Ïπ˝Ω±∆∑
		local ret = DataPool:Lua_IsHaveGot_SafeScore_BonusItem()
		
		if (ret == 1) then		
			for i=0,3 do
				SafeScore_Mask[i]:SetProperty("Visible","true")	
			end
			SafeCenter_SafeScore_GetButton:Disable()
		else 	
			for i=0,3 do
				SafeScore_Mask[i]:SetProperty("Visible","False")	
			end
			SafeCenter_SafeScore_GetButton:Enable()		
		end
	end
	
	if nIndex == 2 then

		-- «∑Ò¡Ïπ˝Ω±∆∑		
		SafeCenter_SafeScore_Hide()		
		SafeCenter_SafeScore_CYJ_Show()
		SafeCenter_SafeScore_Mobile_Hide();
	end	
	
	if nIndex == 3 then
		SafeCenter_SafeScore_Hide()		
		SafeCenter_SafeScore_CYJ_Hide()
		SafeCenter_SafeScore_Mobile_Show();
	end
end

--C«¯ ¡ÏΩ±
function SafeCenter_SafeScore_GetClick()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SafeScoreGetBonus")  --Ω≈±æΩ”ø⁄
		Set_XSCRIPT_ScriptID(890643) --Ω≈±æ±‡∫≈ g_CurrentSelect
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()

end

--≥©”Œ+¡ÏΩ±
function SafeCenter_SafeScore_CYJ_GetClick()
	if ( IsAppWareProtectSetup() ~= 1) then
		PushDebugMessage("#{CY+ZJ_140820_11}")
	else
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("SafeScoreCyjBonus")  --Ω≈±æΩ”ø⁄
			Set_XSCRIPT_ScriptID(890910) --Ω≈±æ±‡∫≈ g_CurrentSelect
			Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()
	end
end

--≥©”Œ+“—æ≠¡ÏΩ±
function SafeCenter_SafeScore_CYJYiLing_GetClick()
	PushDebugMessage("#{CY+ZJ_140820_10}")
end

--≥©”Œ+ «∑Ò¡ÏΩ±
function SafeCenter_SafeScore_CYJReward_Flag()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("CheckCyjAward")  --Ω≈±æΩ”ø⁄
		Set_XSCRIPT_ScriptID(890910) --Ω≈±æ±‡∫≈ g_CurrentSelect
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

-----∏®÷˙∫Ø ˝£∫À¢–¬∞¥≈•Œƒ◊÷°¢À¢–¬FrameŒƒ◊÷ begin

--πÿ±’∞≤»´ƒ£ Ω
function SafeCenter_SafeScore_SafePattenSatusIsOpened( )

	--»œ÷§ ÷ª˙ø™∆Ùµƒ«Èøˆ
    SafeCenter_SafeScore_Button1:SetText("#{AQZX_130812_139}")
	SafeCenter_SafeScore_Button1_NoMSafe:SetText("#{AQZX_130812_139}")
	SafeCenter_SafeScore_Simpletext1:SetText("#{AQZX_130812_07}")
	SafeCenter_SafeScore_Simpletext1_NoMSafe:SetText("#{AQZX_130812_07}")
	ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_06}", Zero_Score)
	SafeCenter_SafeScore_Text1:SetText(ScoreStr)

	--»œ÷§ ÷ª˙πÿ±’µƒ«Èøˆ
	SafeCenter_SafeScore_Button1_NoMobile:SetText("#{AQZX_130812_139}")
	SafeCenter_SafeScore_Simpletext1_NoMobile:SetText("#{AQZX_130812_164}")
	SafeCenter_SafeScore_Text1_NoMobile:SetText(ScoreStr)

	SafeCenter_SafeScore_Text1_NoMSafe:SetText(ScoreStr)

end

--¥Úø™∞≤»´ƒ£ Ω
function SafeCenter_SafeScore_SafePattenButtonIsClosed( )

    SafeCenter_SafeScore_Button1:SetText("#{AQZX_130812_138}")
	SafeCenter_SafeScore_Button1_NoMSafe:SetText("#{AQZX_130812_138}")
	SafeCenter_SafeScore_Simpletext1:SetText("#{AQZX_130812_08}")
	SafeCenter_SafeScore_Simpletext1_NoMSafe:SetText("#{AQZX_130812_08}")

	local IsApprovePhoneIsOpenFlag = DataPool:GetMobilePhoneConfigFlag()

	--»œ÷§ ÷ª˙∑˛ŒÒπÿ±’
	if IsApprovePhoneIsOpenFlag == 0 then
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_163}", SafePattern_Score_NoMobilePhone)
	else
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_06}", SafePattern_Score)
	end

	SafeCenter_SafeScore_Text1:SetText(ScoreStr)
	SafeCenter_SafeScore_Button1_NoMobile:SetText("#{AQZX_130812_138}")
	SafeCenter_SafeScore_Simpletext1_NoMobile:SetText("#{AQZX_130812_165}")
	SafeCenter_SafeScore_Text1_NoMobile:SetText(ScoreStr)

	SafeCenter_SafeScore_Text1_NoMSafe:SetText(ScoreStr)

end

--“—»œ÷§
function SafeCenter_SafeScore_ApprovedPhoneNumber()

	SafeCenter_SafeScore_Button2:SetText("#{AQZX_130812_140}")
	SafeCenter_SafeScore_Button2_NoMSafe:SetText("#{AQZX_130812_140}")
	SafeCenter_SafeScore_Simpletext2:SetText("#{AQZX_130812_13}")
	SafeCenter_SafeScore_Simpletext2_NoMSafe:SetText("#{AQZX_130812_13}")
	ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_12}", Zero_Score)
	SafeCenter_SafeScore_Text2:SetText(ScoreStr)	

	SafeCenter_SafeScore_Text2_NoMSafe:SetText(ScoreStr)
	

end

--Œ¥»œ÷§
function SafeCenter_SafeScore_ModificationPhoneNumber()

	SafeCenter_SafeScore_Button2:SetText("#{AQZX_130812_141}")
	SafeCenter_SafeScore_Button2_NoMSafe:SetText("#{AQZX_130812_141}")
	SafeCenter_SafeScore_Simpletext2:SetText("#{AQZX_130812_14}")
	SafeCenter_SafeScore_Simpletext2_NoMSafe:SetText("#{AQZX_130812_14}")
	ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_12}", MobilePhone_Score)
	SafeCenter_SafeScore_Text2:SetText(ScoreStr)	

	SafeCenter_SafeScore_Text2_NoMSafe:SetText(ScoreStr)

end



--…Ë÷√∂˛º∂√‹¬Î
function SafeCenter_SafeScore_SettingSecondPwd()

	SafeCenter_SafeScore_Button4:SetText("#{AQZX_130812_142}")
	SafeCenter_SafeScore_Button4_NoMSafe:SetText("#{AQZX_130812_142}")
	SafeCenter_SafeScore_Simpletext5:SetText("#{AQZX_130812_22}")
	SafeCenter_SafeScore_Simpletext5_NoMSafe:SetText("#{AQZX_130812_22}")

	local IsApprovePhoneIsOpenFlag = DataPool:GetMobilePhoneConfigFlag()
	
	if IsApprovePhoneIsOpenFlag == 0 then
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_171}", Zero_Score)
	else
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_20}", Zero_Score)
	end	
	SafeCenter_SafeScore_Text4:SetText(ScoreStr)	

	SafeCenter_SafeScore_Button4_NoMobile:SetText("#{AQZX_130812_142}")	
	SafeCenter_SafeScore_Simpletext5_NoMobile:SetText("#{AQZX_130812_173}")
	SafeCenter_SafeScore_Text4_NoMobile:SetText(ScoreStr)


	SafeCenter_SafeScore_Text4_NoMSafe:SetText(ScoreStr)

end

--–ﬁ∏ƒ∂˛º∂√‹¬Î
function SafeCenter_SafeScore_ModifySecondPwd(  )

	SafeCenter_SafeScore_Button4:SetText("#{AQZX_130812_141}")
	SafeCenter_SafeScore_Button4_NoMSafe:SetText("#{AQZX_130812_141}")
	SafeCenter_SafeScore_Simpletext5:SetText("#{AQZX_130812_21}")
	SafeCenter_SafeScore_Simpletext5_NoMSafe:SetText("#{AQZX_130812_21}")

	local IsApprovePhoneIsOpenFlag = DataPool:GetMobilePhoneConfigFlag()


	--»œ÷§ ÷ª˙∑˛ŒÒπÿ±’
	if IsApprovePhoneIsOpenFlag == 0 then
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_171}", SecondPassword_Score_NoMobilePhone)
	else
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_20}", SecondPassword_Score)
	end	
	
	SafeCenter_SafeScore_Text4:SetText(ScoreStr)	

	SafeCenter_SafeScore_Button4_NoMobile:SetText("#{AQZX_130812_142}")
	SafeCenter_SafeScore_Simpletext5_NoMobile:SetText("#{AQZX_130812_172}")
	SafeCenter_SafeScore_Text4_NoMobile:SetText(ScoreStr)


	SafeCenter_SafeScore_Text4_NoMSafe:SetText(ScoreStr)

end

--“—∞Û∂®’∆÷–±¶
function SafeCenter_SafeScore_HaveAppWareProtected()

	SafeCenter_SafeScore_Button3_Zhangzhongbao:SetText("#{AQZX_130812_144}")
	SafeCenter_SafeScore_Button3_Zhangzhongbao_NoMSafe:SetText("#{AQZX_130812_144}")
	SafeCenter_SafeScore_Simpletext3_Zhangzhongbao:SetText("#{ZZB_131213_01}")
	SafeCenter_SafeScore_Simpletext3_Zhangzhongbao_NoMSafe:SetText("#{ZZB_131213_01}")

	local IsApprovePhoneIsOpenFlag = DataPool:GetMobilePhoneConfigFlag()

    --»œ÷§ ÷ª˙∑˛ŒÒπÿ±’
	if IsApprovePhoneIsOpenFlag == 0 then
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_166}", AccountProtection_Score)
	else
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_15}", AccountProtection_Score)
	end
	SafeCenter_SafeScore_Text3:SetText(ScoreStr)	

	SafeCenter_SafeScore_Button3_Zhangzhongbao_NoMobile:SetText("#{AQZX_130812_144}")
	SafeCenter_SafeScore_Simpletext3_Zhangzhongbao_NoMobile:SetText("#{AQZX_130812_174}")
	SafeCenter_SafeScore_Text3_NoMobile:SetText(ScoreStr)



	SafeCenter_SafeScore_Text3_NoMSafe:SetText(ScoreStr)

end

--Œ¥∞Û∂®∞Û’∆÷–±¶
function SafeCenter_SafeScore_NotHaveAppWareProtected()

	SafeCenter_SafeScore_Button3_Zhangzhongbao:SetText("#{AQZX_130812_143}")
	SafeCenter_SafeScore_Button3_Zhangzhongbao_NoMSafe:SetText("#{AQZX_130812_143}")
	SafeCenter_SafeScore_Simpletext3_Zhangzhongbao:SetText("#{ZZB_131213_02}")
	SafeCenter_SafeScore_Simpletext3_Zhangzhongbao_NoMSafe:SetText("#{ZZB_131213_02}")

	local IsApprovePhoneIsOpenFlag = DataPool:GetMobilePhoneConfigFlag()

    --»œ÷§ ÷ª˙∑˛ŒÒπÿ±’
	if IsApprovePhoneIsOpenFlag == 0 then
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_166}", AccountProtection_Score)
	else
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_15}", AccountProtection_Score)
	end
	SafeCenter_SafeScore_Text3:SetText(ScoreStr)	

	SafeCenter_SafeScore_Button3_Zhangzhongbao_NoMobile:SetText("#{AQZX_130812_143}")
	SafeCenter_SafeScore_Simpletext3_Zhangzhongbao_NoMobile:SetText("#{AQZX_130812_175}")
	SafeCenter_SafeScore_Text3_NoMobile:SetText(ScoreStr)



	SafeCenter_SafeScore_Text3_NoMSafe:SetText(ScoreStr)

end
--∞Û∂®µÁª∞√‹±£
function SafeCenter_SafeScore_BindPhoneMibao()

	SafeCenter_SafeScore_Button3_2:SetText("#{AQZX_130812_143}")
	SafeCenter_SafeScore_Simpletext3_2:SetText("#{AQZX_130812_19}")

	local IsApprovePhoneIsOpenFlag = DataPool:GetMobilePhoneConfigFlag()

    --»œ÷§ ÷ª˙∑˛ŒÒπÿ±’
	if IsApprovePhoneIsOpenFlag == 0 then
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_166}", AccountProtection_Score)
	else
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_15}", AccountProtection_Score)
	end
	SafeCenter_SafeScore_Text3:SetText(ScoreStr)	

	SafeCenter_SafeScore_Button3_2_NoMobile:SetText("#{AQZX_130812_143}")
	SafeCenter_SafeScore_Simpletext3_2_NoMobile:SetText("#{AQZX_140306_02}")	
	SafeCenter_SafeScore_Text3_NoMobile:SetText(ScoreStr)



	SafeCenter_SafeScore_Text3_NoMSafe:SetText(ScoreStr)

end

--Ω‚∞ÛµÁª∞√‹±£
function SafeCenter_SafeScore_UnlockBindPhoneMibao()

	SafeCenter_SafeScore_Button3_2:SetText("#{AQZX_130812_144}")
	SafeCenter_SafeScore_Simpletext3_2:SetText("#{AQZX_130812_18}")

	local IsApprovePhoneIsOpenFlag = DataPool:GetMobilePhoneConfigFlag()

    --»œ÷§ ÷ª˙∑˛ŒÒπÿ±’
	if IsApprovePhoneIsOpenFlag == 0 then
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_166}", AccountProtection_Score)
	else
		ScoreStr = ScriptGlobal_Format( "#{AQZX_130812_15}", AccountProtection_Score)
	end
	SafeCenter_SafeScore_Text3:SetText(ScoreStr)	

	SafeCenter_SafeScore_Button3_2_NoMobile:SetText("#{AQZX_130812_144}")
	SafeCenter_SafeScore_Simpletext3_2_NoMobile:SetText("#{AQZX_140306_01}")	
	SafeCenter_SafeScore_Text3_NoMobile:SetText(ScoreStr)



	SafeCenter_SafeScore_Text3_NoMSafe:SetText(ScoreStr)

end

--º∆À„’À∫≈√‹±£µ√∑÷
function SafeCenter_SafeScore_CalculateProMibaoScore()

	--local bHavePhoneMibao = IsPhoneProtectSetup(); 
	local bHaveAppProtected = IsAppWareProtectSetup();

	local IsApprovePhoneIsOpenFlag = DataPool:GetMobilePhoneConfigFlag()

	--»œ÷§ ÷ª˙∑˛ŒÒπÿ±’
	if IsApprovePhoneIsOpenFlag == 0 then
		if (bHaveAppProtected == 1) then
			AccountProtection_Score =  HardMibao_Score_NoMobilePhone;
		else
			AccountProtection_Score = Zero_Score
			--if(bHavePhoneMibao == 1) then
			--	AccountProtection_Score = PhoneMibao_Score_NoMobilePhone;
			--end
		end	
	else
	--»œ÷§ ÷ª˙∑˛ŒÒø™∆Ù
		if (bHaveAppProtected == 1) then
			AccountProtection_Score =  HardMibao_Score;
		else
			AccountProtection_Score = Zero_Score
			--if(bHavePhoneMibao == 1) then
			--	AccountProtection_Score = PhoneMibao_Score;
			--end
		end	
	end



end
---’À∫≈√‹±£≤ø∑÷--end

--œ‘ æ≥©”Œ+¡ÏΩ±’À∫≈ΩÁ√Ê
function SafeCenter_SafeScore_CYJCONTENT_SHOW( IsGetReward )
	local IsBindCyj = IsAppWareProtectSetup()
	if IsBindCyj ~= 1 then
		--√ª”–∞Û∂®
		SafeCenter_SafeScore_CYJ_Text2:SetText("#{CY+ZJ_140820_07}")
		SafeCenter_SafeScore_CYJ_GetButton:SetProperty("DisabledImage","set:ButtonGemFQ image:ButtonCYJTGLJ_Disabled")
		SafeCenter_SafeScore_CYJ_GetButton:Disable()	
		SafeCenter_SafeScore_ItemYiLing_Mask:SetProperty("Visible","False")
	elseif IsGetReward ~= 1 and IsBindCyj == 1 then
		--∞Û∂®√ª”–¡Ï»°
		SafeCenter_SafeScore_CYJ_Text2:SetText("#{CY+ZJ_140820_04}")
		SafeCenter_SafeScore_CYJ_GetButton:SetProperty("DisabledImage","set:ButtonGemFQ image:ButtonCYJTGLJ_Disabled")
		SafeCenter_SafeScore_CYJ_GetButton:Enable()
		SafeCenter_SafeScore_ItemYiLing_Mask:SetProperty("Visible","False")
		SafeCenter_SafeScore_CYJ_GetButton:SetToolTip("#{CY+ZJ_140820_05}")
	elseif IsGetReward == 1 and IsBindCyj == 1 then
		--∞Û∂®«“¡Ï»°
		SafeCenter_SafeScore_CYJ_Text2:SetText("#{CY+ZJ_140820_08}")
		SafeCenter_SafeScore_CYJ_GetButton:Disable()
		SafeCenter_SafeScore_CYJ_GetButton:SetProperty("DisabledImage","set:ButtonGemFQ image:ButtonCYJTGLJ_LingJiang")
		SafeCenter_SafeScore_ItemYiLing_Mask:SetProperty("Visible","true")
	end
end

--“˛≤ÿ∞≤»´∆¿∑÷ΩÁ√Ê
function SafeCenter_SafeScore_Hide()
	SafeCenter_SafeScore_GetButton:Hide()
	SafeCenter_SafeScore_BackgroundDown3_Frame:SetProperty("Visible","False")
	SafeCenter_SafeScore_BackgroundDown3_Text2:SetProperty("Visible","False")
	SafeCenter_SafeScore_ActionButton1:SetProperty("Visible","False")
	SafeCenter_SafeScore_ActionButton2:SetProperty("Visible","False")
	SafeCenter_SafeScore_ActionButton3:SetProperty("Visible","False")
	SafeCenter_SafeScore_ActionButton4:SetProperty("Visible","False")	
end

--œ‘ æ∞≤»´∆¿∑÷ΩÁ√Ê
function SafeCenter_SafeScore_Show()
	SafeCenter_SafeScore_GetButton:Show()
	SafeCenter_SafeScore_BackgroundDown3_Frame:SetProperty("Visible","true")
	SafeCenter_SafeScore_BackgroundDown3_Text2:SetProperty("Visible","true")
	SafeCenter_SafeScore_ActionButton1:SetProperty("Visible","true")
	SafeCenter_SafeScore_ActionButton2:SetProperty("Visible","true")
	SafeCenter_SafeScore_ActionButton3:SetProperty("Visible","true")
	SafeCenter_SafeScore_ActionButton4:SetProperty("Visible","true")
	
	
end

--“˛≤ÿ≥©”Œ+¡ÏΩ±ΩÁ√Ê
function SafeCenter_SafeScore_CYJ_Hide()
	SafeCenter_SafeScore_CYJ_GetButton:Hide()
	SafeCenter_SafeScore_CYJ_GetButtonYiLing:Hide()
	SafeCenter_SafeScore_CYJ_Frame:SetProperty("Visible","False")
	SafeCenter_SafeScore_CYJ_Text1:SetProperty("Visible","False")
	SafeCenter_SafeScore_CYJ_Frame2:SetProperty("Visible","False")
	SafeCenter_SafeScore_CYJ_Text2:SetProperty("Visible","False")
	SafeCenter_SafeScore_CYJ_Frame3:SetProperty("Visible","False")
	SafeCenter_SafeScore_CYJ_Text3:SetProperty("Visible","False")
end

--œ‘ æ≥©”Œ+¡ÏΩ±ΩÁ√Ê
function SafeCenter_SafeScore_CYJ_Show()
	SafeCenter_SafeScore_CYJ_GetButton:Show()
	SafeCenter_SafeScore_CYJ_Frame:SetProperty("Visible","true")
	SafeCenter_SafeScore_CYJ_Text1:SetProperty("Visible","true")
	SafeCenter_SafeScore_CYJ_Frame2:SetProperty("Visible","true")
	SafeCenter_SafeScore_CYJ_Text2:SetProperty("Visible","true")
	SafeCenter_SafeScore_CYJ_Frame3:SetProperty("Visible","true")
	SafeCenter_SafeScore_CYJ_Text3:SetProperty("Visible","true")
end

--“˛≤ÿ ÷ª˙»œ÷§Ω±¿¯ΩÁ√Ê
function SafeCenter_SafeScore_Mobile_Hide()
	SafeCenter_SafeScore_MobilePhone_Frame1:Hide();
	SafeCenter_SafeScore_MobilePhone_Frame2:Hide();
	SafeCenter_SafeScore_MobilePhone_Frame3:Hide();
end

--œ‘ æ ÷ª˙»œ÷§Ω±¿¯ΩÁ√Ê
function SafeCenter_SafeScore_Mobile_Show()
	SafeCenter_SafeScore_MobilePhone_Frame1:Hide();
	SafeCenter_SafeScore_MobilePhone_Frame2:Hide();
	SafeCenter_SafeScore_MobilePhone_Frame3:Hide();
	
	local theAction = EnumAction(0, "phoneapprove_item");
	
	local nMobileApproveStatus = DataPool:GetMobileApproveStatus();
			
	if nMobileApproveStatus == 0 then		--Œ¥∞Û∂® ÷ª˙
		SafeCenter_SafeScore_MobilePhone_GetButton1:SetActionItem(theAction:GetID());
		SafeCenter_SafeScore_MobilePhone_Frame1:Show();
	elseif nMobileApproveStatus == 1 then	--–Ë“™»œ÷§ ÷ª˙
		local szPhoneNumber = DataPool:GetMobilePhoneNumber();
		SafeCenter_SafeScore_ShouJiHaoNum2_2:SetText(szPhoneNumber);
		SafeCenter_SafeScore_MobilePhone_GetButton2:SetActionItem(theAction:GetID());
		SafeCenter_SafeScore_MobilePhone_Frame2:Show();
		
		local szText = SafeCenter_SafeScore_RenzhengNum2_2:GetText();
		if szText == nil or szText == "" then
			SafeCenter_SafeScore_RenzhengNum2_2:SetProperty("MaxTextLength", "20")
			SafeCenter_SafeScore_RenzhengNum2_2:SetText("H„y nhßp tin nh°n m„ ki¨m ch—ng.");
		end
	
	else  --“—»œ÷§ ÷ª˙
		SafeCenter_SafeScore_MobilePhone_GetButton3:SetActionItem(theAction:GetID());
		SafeCenter_SafeScore_MobilePhone_Frame3:Show();
		if nMobileApproveStatus == 2 then	--ø…¡ÏΩ±
			SafeCenter_SafeScore_Text:SetText("#{SJRZ_180827_25}");
			SafeCenter_SafeScore_MobilePhone_Mask3:Hide();
		else
			SafeCenter_SafeScore_Text:SetText("#{SJRZ_180827_26}");
			SafeCenter_SafeScore_MobilePhone_Mask3:Show();
		end
	end
	
end

-----∏®÷˙∫Ø ˝£∫À¢–¬∞¥≈•Œƒ◊÷°¢À¢–¬FrameŒƒ◊÷ end

--µ√µΩ∂Ã–≈—È÷§¬Î
function SafeCenter_SafeScore_GetPhoneText_Clicked()
	local nMobileApproveStatus = DataPool:GetMobileApproveStatus();
	if nMobileApproveStatus == 0 then   --Œ¥∞Û∂®◊¥Ã¨
		PushDebugMessage("#{SJRZ_180827_13}")
		return
	end
	if nMobileApproveStatus > 1 then 	--“—»œ÷§
		PushDebugMessage("#{SJRZ_180827_14}")
		return
	end

	DataPool:GetMobileApproveSecurityCode()
	
	SafeCenter_SafeScore_RenzhengNum2_2:SetProperty("DefaultEditBox", "True");
	SafeCenter_SafeScore_InputCode_OnActived();
	SafeCenter_SafeScore_MobilePhone_Button2_1:Disable();
	g_SafeCenter_SafeScore_SecurityCodeTime = 60;
	SafeCenter_SafeScore_ApproveTimerProc();
	KillTimer( "SafeCenter_SafeScore_ApproveTimerProc()" );
	SetTimer("SafeCenter_SafeScore","SafeCenter_SafeScore_ApproveTimerProc()", 1000)
end

--»œ÷§
function SafeCenter_SafeScore_RenZheng_Clicked()
	local nMobileApproveStatus = DataPool:GetMobileApproveStatus();
	if nMobileApproveStatus == 0 then   --Œ¥∞Û∂®◊¥Ã¨
		PushDebugMessage("#{SJRZ_180827_13}")
		return
	end
	if nMobileApproveStatus > 1 then 	--“—»œ÷§
		PushDebugMessage("#{SJRZ_180827_14}")
		return
	end
	
	local szText = SafeCenter_SafeScore_RenzhengNum2_2:GetText();
	local nCode = tonumber(szText);
	if nCode == nil then
		PushDebugMessage("#{SJRZ_180827_17}")
		return
	end
	DataPool:DoMobileApprove( tostring(szText) )
end

--¡ÏΩ±
function SafeCenter_SafeScore_Mobile_GetPrize_Clicked()
	local nMobileApproveStatus = DataPool:GetMobileApproveStatus();
	if nMobileApproveStatus == 0 then   --Œ¥∞Û∂®◊¥Ã¨
		PushDebugMessage("#{SJRZ_180827_19}")
		return
	end
	if nMobileApproveStatus == 1 then 	--Œ¥»œ÷§
		PushDebugMessage("#{SJRZ_180827_20}")
		return
	end
	if nMobileApproveStatus == 3 then 	--“—¡ÏΩ±
		PushDebugMessage("#{SJRZ_180827_21}")
		return
	end
	DataPool:GetMobileApprovePrize()
end

function SafeCenter_SafeScore_ApproveTimerProc()
	local strBtnText = ScriptGlobal_Format( "#{SJRZ_180827_08}", g_SafeCenter_SafeScore_SecurityCodeTime )
	g_SafeCenter_SafeScore_SecurityCodeTime = g_SafeCenter_SafeScore_SecurityCodeTime -1;
	if g_SafeCenter_SafeScore_SecurityCodeTime < 0 then
		SafeCenter_SafeScore_MobilePhone_Button2_1:SetText( "#{SJRZ_180827_07}" )
		SafeCenter_SafeScore_MobilePhone_Button2_1:Enable();
		KillTimer( "SafeCenter_SafeScore_ApproveTimerProc()" );
		return
	end
	SafeCenter_SafeScore_MobilePhone_Button2_1:SetText( strBtnText )
end

function SafeCenter_SafeScore_InputCode_OnActived()
	local szText = SafeCenter_SafeScore_RenzhengNum2_2:GetText();
	if tonumber(szText) == nil then
		SafeCenter_SafeScore_RenzhengNum2_2:SetText("");
		SafeCenter_SafeScore_RenzhengNum2_2:SetProperty("MaxTextLength", "6")
	end
end

function SafeCenter_SafeScore_OnHiden()
	KillTimer( "SafeCenter_SafeScore_ApproveTimerProc()" );
end

function SafeCenter_SafeScore_SecurityCode_Msg( nErrCode )

	if nErrCode == 6 then		--“ªÃÏ50¥Œ≥¨œﬁ÷∆
		PushDebugMessage( "#{SJRZ_180827_29}");
	elseif nErrCode == 88 then --∫£Õ‚∂Ã–≈∑¢ÀÕπ¶ƒ‹±ªπÿ±’
		PushDebugMessage( "#{SJRZ_180827_30}")
	elseif nErrCode == 90 then -- ÷ª˙∫≈¥¶”⁄∫⁄√˚µ•
		PushDebugMessage( "#{SJRZ_180827_31}")
	elseif nErrCode == 98 then --∑˛ŒÒ∆˜IP≤ª‘⁄∞◊√˚µ•÷–ªÚ’ﬂ∑¢ÀÕ∂Ã–≈µƒIP ‹œﬁ
		PushDebugMessage( "#{SJRZ_180827_32}")
	else
		local strMsg =	ScriptGlobal_Format( "#{SJRZ_180827_28}", nErrCode)	
		PushDebugMessage(strMsg);
	end
	
end
-------------------------------------------------------
--º“‘∞’‰ ﬁæı–—–¬ΩÁ√Ê by lishilong 2016-9-1
-----------------------------------------------------------

local g_bDebug 					= 0
local MAX_OBJ_DISTANCE	 		= 3.0
local g_nObjCaredID 			= -1
local g_MAX_PETBANK_NUMBER  	= 10 		-- ’‰ ﬁ“¯––»›∆˜µƒ¥Û–°
local g_MAX_PET_NUMBER 			= 10		-- ◊Ó¥Û’‰ ﬁ–Ø¥¯…œœﬁ
local g_MAX_JYSL_LEVEL			= 5			-- ◊Ó¥Ûº“‘∞ ﬁ¿∏µ»º∂
local g_bOpenOutside			= 0			--  «∑Ò‘⁄º“‘∞Õ‚¥Úø™∏√ΩÁ√Ê
local g_nExpOpenOutSide			= 33980		-- º“‘∞Õ‚√Ê¥Úø™∏√ΩÁ√Êµƒæı–—æ≠—È
local g_nCostMoneyOpenOutSide	= 13800		-- º“‘∞Õ‚√Ê¥Úø™∏√ΩÁ√Êµƒæı–—œ˚∫ƒΩ«Æ
local g_tabAwakeInfo 			= 			-- æı–—æ≠—È
								{
									[1] = {nExp = 33980, nCostFood = 80, nCostMoney = 13800},
									[2] = {nExp = 37840, nCostFood = 160, nCostMoney = 15400},
									[3] = {nExp = 41700, nCostFood = 240, nCostMoney = 16900},
									[4] = {nExp = 45560, nCostFood = 320, nCostMoney = 18500},
									[5] = {nExp = 49420, nCostFood = 400, nCostMoney = 20000},
								}
local g_tabLevelMsg 			= 			-- ◊÷µ‰Ã· æ£∫µ⁄xµµ
								{
									[1] = "#{JYSL_160518_117}",
									[2] = "#{JYSL_160518_118}",
									[3] = "#{JYSL_160518_119}",
									[4] = "#{JYSL_160518_120}",
									[5] = "#{JYSL_160518_121}",
								}
local g_tabPetHeadControl 		= {}		-- œ‘ æ’‰ ﬁÕ∑œÒµƒøÿº˛
local g_tabPetHeadFlashControl 	= {}		-- œ‘ æ’‰ ﬁÕ∑œÒ…¡π‚µƒøÿº˛
local g_tabPetHeadFlashTimer 	= {}		-- œ‘ æ’‰ ﬁÕ∑œÒ…¡π‚µƒtimer
local g_tabPetUpInfoControl 	= {}		-- œ‘ æ’‰ ﬁ…˝º∂–≈œ¢µƒøÿº˛
local g_tabPetNameControl 		= {}		-- œ‘ æ’‰ ﬁ√˚◊÷–≈œ¢µƒøÿº˛
local g_tabPetExpControl 		= {}		-- œ‘ æ’‰ ﬁæ≠—È–≈œ¢µƒøÿº˛
local g_tabPetCloseControl 		= {}		-- »°œ˚∏√’‰ ﬁµƒøÿº˛

-- »´æ÷±‰¡ø
--local g_nCurSelectType			= 0			-- 0 «ÀÊ…Ì–Ø¥¯µƒ’‰ ﬁ£ª1 «’‰ ﬁ“¯––
--local g_nCurSelectIndex			= -1		-- µ±«∞—°‘Òµƒ’‰ ﬁindex
local g_nCurSelectIndex0		= -1		-- µ±«∞—°‘Òµƒ’‰ ﬁindex ÀÊ…Ì’‰ ﬁ
local g_nCurSelectIndex1		= -1		-- µ±«∞—°‘Òµƒ’‰ ﬁindex “¯––’‰ ﬁ
local g_nJYSLLevel				= -1		-- º“‘∞ ﬁ¿∏µ»º∂
local g_nOwnJYFood				= 0			-- ”µ”–º“‘∞ ≥≤ƒ ˝¡ø
local g_nCurSLSelectedLevel		= -1		-- —°‘Òµƒ…˝º∂level
local g_bIsAwaked				= 0			-- ÕÊº“ΩÒÃÏ «∑Òæı–—π˝
local g_tabInputedPetInfo 		= 			-- ∑≈»Î’‰ ﬁµƒ–≈œ¢
			{
			[1] = {bPut = 0 , bFlash = 0, nHigh = 0, nLow = 0, strIconName = "", strPetName = ""},
			[2] = {bPut = 0 , bFlash = 0, nHigh = 0, nLow = 0, strIconName = "", strPetName = ""},
			[3] = {bPut = 0 , bFlash = 0, nHigh = 0, nLow = 0, strIconName = "", strPetName = ""},
			[4] = {bPut = 0 , bFlash = 0, nHigh = 0, nLow = 0, strIconName = "", strPetName = ""},
			[5] = {bPut = 0 , bFlash = 0, nHigh = 0, nLow = 0, strIconName = "", strPetName = ""},
			}
			
function BieYePetBar_Awake_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT",false) 
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	
	-- ª•≥‚ΩÁ√Ê
	this:RegisterEvent("TOGLE_PETBANK") 				-- ¥Úø™’‰ ﬁ“¯––ΩÁ√Ê ¬º˛
	this:RegisterEvent("TOGLE_PET_PAGE") 				-- ¥Úø™Ω«…´petΩÁ√Ê
	
	-- Ω«ÆÀ¢–¬
	this:RegisterEvent("MONEY_CHANGE_EX",false)
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false)
	
	-- –Ë“™À¢–¬ ˝æ›µƒœ˚œ¢
	this:RegisterEvent("TOGLE_PETLIST_PETNUM_CHNAGE")	-- ’‰ ﬁ ˝¡ø±‰ªØ
	this:RegisterEvent("DELETE_PET")					-- ’‰ ﬁ…æ≥˝
	this:RegisterEvent("UPDATE_PET_PAGE")				-- ’‰ ﬁ–≈œ¢À¢–¬
	this:RegisterEvent("TOGLE_PETLIST_SELECT_CHNAGE")	-- ’‰ ﬁ“¯––≤Ÿ◊˜
	
end

function BieYePetBar_Awake_OnLoad()
	g_tabPetHeadControl[1] 			= BieYePetBar_Awake_Pet_Tu1
	g_tabPetHeadControl[2] 			= BieYePetBar_Awake_Pet_Tu2
	g_tabPetHeadControl[3] 			= BieYePetBar_Awake_Pet_Tu3
	g_tabPetHeadControl[4] 			= BieYePetBar_Awake_Pet_Tu4
	g_tabPetHeadControl[5] 			= BieYePetBar_Awake_Pet_Tu5
	
	g_tabPetHeadFlashControl[1] 	= BieYePetBar_Awake_Pet_Tu1_Animate
	g_tabPetHeadFlashControl[2] 	= BieYePetBar_Awake_Pet_Tu2_Animate
	g_tabPetHeadFlashControl[3] 	= BieYePetBar_Awake_Pet_Tu3_Animate
	g_tabPetHeadFlashControl[4] 	= BieYePetBar_Awake_Pet_Tu4_Animate
	g_tabPetHeadFlashControl[5] 	= BieYePetBar_Awake_Pet_Tu5_Animate
	
	g_tabPetHeadFlashTimer[1] 		= BieYePetBar_Awake_Pet_Tu1_StopWatch
	g_tabPetHeadFlashTimer[2] 		= BieYePetBar_Awake_Pet_Tu2_StopWatch
	g_tabPetHeadFlashTimer[3] 		= BieYePetBar_Awake_Pet_Tu3_StopWatch
	g_tabPetHeadFlashTimer[4] 		= BieYePetBar_Awake_Pet_Tu4_StopWatch
	g_tabPetHeadFlashTimer[5] 		= BieYePetBar_Awake_Pet_Tu5_StopWatch
	
	g_tabPetNameControl[1]			= BieYePetBar_Awake_Pet_Tu1_text
	g_tabPetNameControl[2]			= BieYePetBar_Awake_Pet_Tu2_text
	g_tabPetNameControl[3]			= BieYePetBar_Awake_Pet_Tu3_text
	g_tabPetNameControl[4]			= BieYePetBar_Awake_Pet_Tu4_text
	g_tabPetNameControl[5]			= BieYePetBar_Awake_Pet_Tu5_text
	
	g_tabPetUpInfoControl[1]		= BieYePetBar_Awake_Pet_Tu1_textID
	g_tabPetUpInfoControl[2]		= BieYePetBar_Awake_Pet_Tu2_textID
	g_tabPetUpInfoControl[3]		= BieYePetBar_Awake_Pet_Tu3_textID
	g_tabPetUpInfoControl[4]		= BieYePetBar_Awake_Pet_Tu4_textID
	g_tabPetUpInfoControl[5]		= BieYePetBar_Awake_Pet_Tu5_textID
	
	g_tabPetExpControl[1]			= BieYePetBar_Awake_Pet_Tu1_EXPLace
	g_tabPetExpControl[2]			= BieYePetBar_Awake_Pet_Tu2_EXPLace
	g_tabPetExpControl[3]			= BieYePetBar_Awake_Pet_Tu3_EXPLace
	g_tabPetExpControl[4]			= BieYePetBar_Awake_Pet_Tu4_EXPLace
	g_tabPetExpControl[5]			= BieYePetBar_Awake_Pet_Tu5_EXPLace
	
	g_tabPetCloseControl[1]			= BieYePetBar_Awake_Pet_Tu1_Close
	g_tabPetCloseControl[2]			= BieYePetBar_Awake_Pet_Tu2_Close
	g_tabPetCloseControl[3]			= BieYePetBar_Awake_Pet_Tu3_Close
	g_tabPetCloseControl[4]			= BieYePetBar_Awake_Pet_Tu4_Close
	g_tabPetCloseControl[5]			= BieYePetBar_Awake_Pet_Tu5_Close
	
end

function BieYePetBar_Awake_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 920160901 ) then
		
		-- ≤Ÿ◊˜¿‡–Õ£¨0πÿ±’ΩÁ√Ê£¨1¥Úø™ΩÁ√Ê£¨2∑≈»Î’‰ ﬁºÏ≤‚∑µªÿ, 3Œ™Ãÿ ‚À¢–¬
		local bOpType = Get_XParam_INT(0)
		if nil == bOpType then
			return
		end
		
		-- πÿ±’ΩÁ√Ê
		if 0 == bOpType then
			BieYePetBar_Awake_Close()
			return
		end
		
		-- ∑≈»Î“ª∏ˆ’‰ ﬁ
		if 2 == bOpType and this:IsVisible() then
			local bRet			= Get_XParam_INT(1)
			local nInputPos 	= Get_XParam_INT(2)
			
			if nil == nInputPos or nil == bRet then
				return
			end
			
			-- ºÏ≤‚≤ªÕ®π˝£¨»°œ˚∑≈»Î
			if 0 == bRet then
				BieYePetBar_Awake_Pet_Tu_RClick(nInputPos)
			end
			
			-- À¢–¬ΩÁ√Ê
			BieYePetBar_Awake_Update()
			return
		end
		
		-- Ãÿ ‚À¢–¬£¨≥…π¶æı–—“‘∫Û£¨÷ª∏¸–¬ ≥ŒÔ ˝¡ø°¢æı–—◊¥Ã¨
		if 3 == bOpType and this:IsVisible() then
			--local nOwnJYFood	= Get_XParam_INT(1)
			
			--if nil == nOwnJYFood then
			--	return
			--end		
			--if nOwnJYFood < 0 then
			--	return
			--end
			--g_nOwnJYFood = nOwnJYFood
			g_bIsAwaked = 1
			-- æı–—≥…π¶∫ÛÀ¢–¬ΩÁ√Ê
			BieYePetBar_Awake_Update_Inside(1)
			return
		end
		
		-- µ»º∂œﬁ÷∆
		if Player:GetLevel() < 75 then
			PushDebugMessage("#{JYSL_160518_284}");
			return 
		end
		
		-- ¥Úø™ΩÁ√Ê
		local targetId = Get_XParam_INT(1)
		local ObjCaredID = DataPool : GetNPCIDByServerID( targetId )
		
		--πÿ◊¢npc
		if nil == ObjCaredID or -1 == ObjCaredID then
			--PushDebugMessage("server¥´π˝¿¥µƒ ˝æ›”–Œ Ã‚°£")
			return
		end
		
		g_nObjCaredID = ObjCaredID
		BeginCareObject_BieYePetBar_Awake()
		
		-- º“‘∞ ﬁ¿∏µ»º∂
		g_nJYSLLevel = Get_XParam_INT(2)
		if nil == g_nJYSLLevel then
			return
		end
		--  ﬁ¿∏µ»º∂0±Ì æ‘⁄º“‘∞Õ‚√Ê¥Úø™ ﬁ¿∏£¨1-5Œ™’˝≥£ ﬁ¿∏µ»º∂
		if g_nJYSLLevel < 0 or g_nJYSLLevel > g_MAX_JYSL_LEVEL then
			return
		end
		
		--  «∑Ò «‘⁄º“‘∞Õ‚√Ê¥Úø™æı–—ΩÁ√Ê
		if 0 == g_nJYSLLevel then
			g_bOpenOutside = 1
		else
			g_bOpenOutside = 0
		end
		
		-- ”µ”–º“‘∞ ≥≤ƒ ˝¡ø ∑œ∆˙
		--g_nOwnJYFood = Get_XParam_INT(3)
		--if nil == g_nOwnJYFood then
		--	return
		--end
		--if g_nOwnJYFood < 0 then
		--	return
		--end
		
		--  «∑Òæı–—π˝
		g_bIsAwaked = Get_XParam_INT(4)
		if nil == g_bIsAwaked then
			return
		end
		if 0 ~= g_bIsAwaked and 1 ~=  g_bIsAwaked then
			return
		end
		
		-- ‘ˆº”ΩÁ√Êª•≥‚πÿ±’¬ﬂº≠
		if(IsWindowShow("TargetPet")) then
			CloseWindow("TargetPet", true)
		end
		
		if(IsWindowShow("TargetPet2")) then
			CloseWindow("TargetPet2", true)
		end
		
		if(IsWindowShow("Pet")) then
			CloseWindow("Pet", true)
		end
		
		if(IsWindowShow("PetBankMain")) then
			CloseWindow("PetBankMain", true)
		end
		
		if(IsWindowShow("BieYePetBar")) then
			CloseWindow("BieYePetBar", true)
		end
	
		if(IsWindowShow("PetXuelizi")) then
			CloseWindow("PetXuelizi", true)
		end
	
		--∏¸–¬ ˝æ›
		BieYePetBar_Awake_Reset()
		BieYePetBar_Awake_Update()
		--œ‘ æΩÁ√Ê
		this:Show()

	elseif ( event == "OBJECT_CARED_EVENT" ) then
		if(tonumber(arg0) ~= g_nObjCaredID) then
			return
		end
		--»Áπ˚∫ÕNPCµƒæ‡¿Î¥Û”⁄“ª∂®æ‡¿ÎªÚ’ﬂ±ª…æ≥˝£¨◊‘∂Øπÿ±’
		if(arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE or arg1=="destroy") then
			--πÿ±’ΩÁ√Ê
			BieYePetBar_Awake_Close()
		end	
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		--πÿ±’ΩÁ√Ê
		BieYePetBar_Awake_Close()
	
	-- ª•≥‚ΩÁ√Ê
	elseif ( event == "TOGLE_PETBANK" or event == "TOGLE_PET_PAGE") then
		--πÿ±’ΩÁ√Ê
		BieYePetBar_Awake_Close()
	
	-- Ω«Æ±‰∏¸
	elseif event == "MONEY_CHANGE_EX" or event == "MONEYJZ_CHANGE_EX" then
		BieYePetBar_Awake_MoneyUpdate()
		
	-- À¢–¬ ˝æ›œ˚œ¢
	elseif ( event == "TOGLE_PETLIST_PETNUM_CHNAGE" or event == "DELETE_PET" 
			or event == "UPDATE_PET_PAGE" or event == "TOGLE_PETLIST_SELECT_CHNAGE") then
		if this:IsVisible() then
			--∏¸–¬ ˝æ›
			BieYePetBar_Awake_Update()			
		end
	end

end

--=========================================================
-- ∏¸–¬ΩÁ√Ê
--=========================================================
function BieYePetBar_Awake_Update()
	BieYePetBar_Awake_Update_Inside(0)
end

--=========================================================
-- ∏¸–¬ΩÁ√Ê(¥¯À¢–¬≤Œ ˝)
--=========================================================
function BieYePetBar_Awake_Update_Inside(bSucess)
	MyDebug("BieYePetBar_Awake_Update")
	-- ’‰ ﬁ—°‘Ò¡–±Ì«Âø’
	--BieYePetBar_Awake_List : ClearListBox()
	BieYePetBar_Awake_List01 : ClearListBox()
	BieYePetBar_Awake_List02 : ClearListBox()
	
	-- À¢–¬Ω«Æ
	BieYePetBar_Awake_MoneyUpdate()
	
	-- µ±«∞∑˛ŒÒ∆˜ÃÏ ˝
	-- ∏–æı”√¥¶≤ª¥Û£¨ªπ «µ˜“ªœ¬∞…
	AskServerTimeAgain()
	local nServerDayTime = tonumber(DataPool:GetServerDayTime())
	local nRealPos = 0
	
	-- ªÒ»°√ø∏ˆ’‰ ﬁø…ªÒµ√µƒæ≠—È∫Õœ˚∫ƒµƒΩ«Æ
	local nPerExp = 0
	local nPerCostMoney = 0
	if 1 == g_bOpenOutside then
		nPerExp = g_nExpOpenOutSide
		nPerCostMoney = g_nCostMoneyOpenOutSide
	else
		if nil == g_nCurSLSelectedLevel then
			return
		end
		if g_nCurSLSelectedLevel < 1 or g_nCurSLSelectedLevel > g_MAX_JYSL_LEVEL then
			return
		end
		nPerExp = g_tabAwakeInfo[g_nCurSLSelectedLevel].nExp
		nPerCostMoney = g_tabAwakeInfo[g_nCurSLSelectedLevel].nCostMoney
	end
	
	-- ’‰ ﬁ¡–±Ì£¨’‚¿Ô¡–±Ì≥ˆ¿¥µƒ «¥Ê‘⁄’‰ ﬁµƒÀ˜“˝º∆ ˝£¨≤¢∑«¥Ê¥¢µƒÀ˜“˝º∆ ˝
	-- ±È¿˙’‰ ﬁ“¯––
	for i=0, g_MAX_PETBANK_NUMBER-1 do
		if 1 == Pet:IsPresent_PetBank(i) then
			local szPetName, nXiedaiLevl, nCurrentLevel, szOn = Pet:GetPetList_Appoint_PetBank(i)
			local nHigh, nLow = Pet:GetPetGUIDByIndex_PetBank(i)
			if nil ~= szPetName and "" ~= szPetName then
				local nTakeLevel = Pet:GetAllPetTakeLevelByGUID(nHigh, nLow)
				local strToolTips = ""
				if nil ~= nTakeLevel and nTakeLevel < 55 then
					-- ª“…´Œﬁ∑®æı–—
					szPetName = "#c808080" .. szPetName .. "#{JYSL_160518_50}"
				else
					local bPuted = IsHaveGUID(nHigh, nLow)
					if 1 == bPuted then
						-- ª“…´œ‘ æ
						--szPetName = "#c808080" .. szPetName
						-- ¬Ã…´œ‘ æ
						szPetName = "#G" .. szPetName
					end
					local nToBeGrade, nToBeLevel, nCurNeedExp, nPetTradeTime, 
						nCurExp, nJinJieGrade, nJinJieLevel = Pet:GetCanBeJinJieInfo(
						nHigh, nLow, nPerExp)
									
					-- œ‘ æ∆£¿Õ◊¥Ã¨
					if nil ~= nPetTradeTime then
						if nPetTradeTime == nServerDayTime then
							szPetName = "#c808080"..szPetName.."#{JYSL_160518_195}"
						else
							-- ‘ˆº”œ‘ æΩ◊º∂				
							if nil ~= nJinJieGrade and nil ~= nJinJieLevel then
								local strEx = ""
								if nJinJieGrade >= 10 then
									strEx = "#{JYSL_160518_179}"
								else
									strEx = ScriptGlobal_Format("#{JYSL_160518_178}", nJinJieGrade, nJinJieLevel)
								end
								szPetName = szPetName..strEx
							end
						end
					end
				end
					
				-- œ‘ æº”À¯◊¥Ã¨
				if (1 == PlayerPackage:IsPetLock(i, 1))  then
					local nUnlockElapsedTime = PlayerPackage:GetPUnlockElapsedTime_Pet(i, 1)
					if( nUnlockElapsedTime == 0 ) then
						szPetName = szPetName.. "#-05"
						strToolTips =  "–„ khÛa"
					else
						szPetName = szPetName.. "#-10"
						local strLeftTime = g_GetUnlockingStr(nUnlockElapsedTime)
						strToolTips =  strLeftTime
					end	
				end
					
				BieYePetBar_Awake_List02 : AddItem(szPetName, nRealPos)
				BieYePetBar_Awake_List02 : SetItemTooltip( nRealPos, strToolTips )
				nRealPos = nRealPos + 1
			end
		end
	end
		
	nRealPos = 0
	-- ±È¿˙ÀÊ…Ì’‰ ﬁ
	for i=0, g_MAX_PET_NUMBER-1 do
		if true == Pet:IsPresent(i) then
			local szPetName,szOn = Pet:GetPetList_Appoint(i)
			local nHigh, nLow = Pet:GetGUID(i)
			if nil ~= szPetName and "" ~= szPetName then
				local nTakeLevel = Pet:GetAllPetTakeLevelByGUID(nHigh, nLow)
				if nil ~= nTakeLevel and nTakeLevel < 55 then
					-- ª“…´Œﬁ∑®æı–—
					szPetName = "#c808080" .. szPetName .. "#{JYSL_160518_50}"
				else
					local bPuted = IsHaveGUID(nHigh, nLow)
					if 1 == bPuted then
						-- ª“…´œ‘ æ
						--szPetName = "#c808080" .. szPetName
						-- ¬Ã…´œ‘ æ
						szPetName = "#G" .. szPetName
					end
					local nToBeGrade, nToBeLevel, nCurNeedExp, nPetTradeTime, 
						nCurExp, nJinJieGrade, nJinJieLevel = Pet:GetCanBeJinJieInfo(
						nHigh, nLow, nPerExp)
									
					-- œ‘ æ∆£¿Õ◊¥Ã¨
					if nil ~= nPetTradeTime then
						if nPetTradeTime == nServerDayTime then
							szPetName = "#c808080"..szPetName.."#{JYSL_160518_195}"
						else
							-- ‘ˆº”œ‘ æΩ◊º∂				
							if nil ~= nJinJieGrade and nil ~= nJinJieLevel then
								local strEx = ""
								if nJinJieGrade >= 10 then
									strEx = "#{JYSL_160518_179}"
								else
									strEx = ScriptGlobal_Format("#{JYSL_160518_178}", nJinJieGrade, nJinJieLevel)
								end
								szPetName = szPetName..strEx
							end
						end
					end		
				end
				
				-- œ‘ æº”À¯◊¥Ã¨
				if (1 == PlayerPackage:IsPetLock(i, 0))  then
					local nUnlockElapsedTime = PlayerPackage:GetPUnlockElapsedTime_Pet(i, 0)
					if( nUnlockElapsedTime == 0 ) then
						szPetName = szPetName.. "#-05"
						strToolTips =  "–„ khÛa"
					else
						szPetName = szPetName.. "#-10"
						local strLeftTime = g_GetUnlockingStr(nUnlockElapsedTime)
						strToolTips =  strLeftTime
					end	
				end
				
				BieYePetBar_Awake_List01 : AddItem(szPetName, nRealPos)
				BieYePetBar_Awake_List01 : SetItemTooltip( nRealPos, strToolTips )
				nRealPos = nRealPos + 1
			end
		end
	end
	
	-- …Ë÷√¡–±Ì—°‘Ò
	BieYePetBar_Awake_List01 : SetItemSelectByItemID(g_nCurSelectIndex0)
	BieYePetBar_Awake_List02 : SetItemSelectByItemID(g_nCurSelectIndex1)
	
	-- À¢–¬æı–—æ≠—È
	--local strMsg = ScriptGlobal_Format("#{JYSL_160518_123}", g_tabAwakeInfo[g_nCurSLSelectedLevel].nExp)
	BieYePetBar_Awake_PetLevel_Get:SetText("#{JYSL_160518_196}")
	local strMsg = ScriptGlobal_Format("#{JYSL_160518_123}", nPerExp)
	BieYePetBar_Awake_PetLevel_Gettext:SetText(strMsg)
	
	-- ∑≈»Î’‰ ﬁ ˝¡ø
	local nInputPetNum = 0
	
	-- À¢–¬“—∑≈»Î’‰ ﬁ–≈œ¢
	for i = 1, table.getn( g_tabInputedPetInfo ) do
		if 1 == g_tabInputedPetInfo[i].bPut then
			-- œ‘ æ’‰ ﬁÕ∑œÒµƒøÿº˛
			g_tabPetHeadControl[i]:SetProperty("Empty", "False")
			g_tabPetHeadControl[i]:SetProperty("NormalImage", tostring(g_tabInputedPetInfo[i].strIconName) )
			
			-- œ‘ æ’‰ ﬁ…˝º∂–≈œ¢µƒøÿº˛
			local nToBeGrade, nToBeLevel, nCurNeedExp, nPetTradeTime, 
				nCurExp, nJinJieGrade, nJinJieLevel  = Pet:GetCanBeJinJieInfo(
				g_tabInputedPetInfo[i].nHigh, 
				g_tabInputedPetInfo[i].nLow, 
				nPerExp)
			local strMsg = ""
			--if nil == nToBeGrade or nil == nToBeLevel then
			--	strMsg = "Error"
			--else
			--	strMsg = "#{JYSL_160518_124}"..tostring(nToBeGrade).."#{JYSL_160518_125}"..tostring(nToBeLevel).."#{JYSL_160518_126}"
			--end
			-- ∏ƒŒ™œ‘ æµ±«∞Ω◊º∂
			if nil == nJinJieGrade or nil == nJinJieLevel then
				strMsg = "Error"
			else
				strMsg = ScriptGlobal_Format("#{JYSL_160518_124}", nJinJieGrade, nJinJieLevel)
			end
			g_tabPetUpInfoControl[i]:SetText(strMsg)
			
			-- œ‘ æ’‰ ﬁ√˚◊÷–≈œ¢µƒøÿº˛
			g_tabPetNameControl[i]:SetText(tostring(g_tabInputedPetInfo[i].strPetName))
			
			-- œ‘ æ’‰ ﬁæ≠—È–≈œ¢µƒøÿº˛
			if nil == nCurExp or nil == nCurNeedExp then
				strMsg = "Error"
			else
				strMsg = ScriptGlobal_Format("#{JYSL_160518_171}", nCurExp, nCurNeedExp)
				g_tabPetExpControl[i]:SetProgress(nCurExp / nCurNeedExp, 1.0)
			end
			g_tabPetExpControl[i]:SetToolTip(strMsg)
			
			-- »°œ˚∏√’‰ ﬁµƒøÿº˛ …Ë÷√Œ™ø…”√
			g_tabPetCloseControl[i]:Enable()
			
			-- ≤•∑≈…˝º∂Ãÿ–ß£¨‘ˆº”…˝º∂Ã· æ
			if 1 == bSucess and 1 == g_tabInputedPetInfo[i].bFlash then
				g_tabPetHeadFlashControl[i] :Play(true)
				g_tabPetHeadFlashTimer[i] : SetProperty("Timer", "1.8")
				g_tabInputedPetInfo[i].bFlash = 0
				
				-- …˝º∂Ã· æ
				--local strMsg = ScriptGlobal_Format("#{JYSL_160518_281}", 
				--	g_tabInputedPetInfo[i].strPetName, nJinJieGrade, nJinJieLevel)
				--PushDebugMessage(strMsg)
			end
			
			nInputPetNum = nInputPetNum + 1
		end
	end
	
	-- À¢–¬œ˚∫ƒ≤ƒ¡œ°¢Ω«Æ
	--local nCostFood = g_tabAwakeInfo[g_nCurSLSelectedLevel].nCostFood * nInputPetNum
	local nCostMoney = nPerCostMoney * nInputPetNum
	
	BieYePetBar_Awake_CostJiaozi_Money : SetProperty( "MoneyNumber", tostring(nCostMoney))
	
	-- À¢–¬”µ”– ≥≤ƒ ˝¡ø
	--if nil == g_nOwnJYFood then
	--	return
	--end
	--if g_nOwnJYFood < 0 then
	--	return
	--end
	
	--local strCostFood = ScriptGlobal_Format("#{JYSL_160518_128}", nCostFood)
	--BieYePetBar_Awake_Consumefood_Text : SetText(strCostFood)
	--local strOwnJYFood = ""
	--if g_nOwnJYFood >= nCostFood then 
	--	strOwnJYFood = ScriptGlobal_Format("#{JYSL_160518_129}", g_nOwnJYFood)
	--else
	--	strOwnJYFood = ScriptGlobal_Format("#{JYSL_160518_176}", g_nOwnJYFood)
	--end
	--BieYePetBar_Awake_Ownfood_Text : SetText(strOwnJYFood)	
	
	-- …Ë÷√æı–—∞¥≈• «∑Òø…”√£¨ΩÈ…‹tips
	if 0 == g_bIsAwaked then
		BieYePetBar_Awake_Pet_Button1 : Enable()
		--BieYePetBar_Awake_Pet_Button1 : PlayWarning( 0 )
		--BieYePetBar_Awake_Pet_Button1 : PlayWarning( 1 )
		BieYePetBar_Awake_Pet_Button1 : SetToolTip("#{JYSL_160518_174}")
		if 1 == g_bOpenOutside then
			BieYePetBar_Awake_Frame_Infotips : SetText("#{JYSL_160518_291}")
		else
			BieYePetBar_Awake_Frame_Infotips : SetText("#{JYSL_160518_173}")
		end	
	elseif 1 == g_bIsAwaked then
		BieYePetBar_Awake_Pet_Button1 : Disable()
		--BieYePetBar_Awake_Pet_Button1 : PlayWarning( 0 )
		BieYePetBar_Awake_Pet_Button1tips : SetToolTip("#{JYSL_160518_175}")
		if 1 == g_bOpenOutside then
			BieYePetBar_Awake_Frame_Infotips : SetText("#{JYSL_160518_290}")
		else
			BieYePetBar_Awake_Frame_Infotips : SetText("#{JYSL_160518_172}")
		end
	end
end

--=========================================================
-- æı–—
--=========================================================
function BieYePetBar_Awake_Promote_Click()
	MyDebug("BieYePetBar_Awake_Promote_Click")
	-- µ˜”√∑˛ŒÒ∆˜Ω≈±æ
	
	-- ªÒ»°æı–—æ≠—È∫Õæı–—µ»º∂
	local nPerExp = 0
	local nAwakeLevel = 0
	if 1 == g_bOpenOutside then
		nPerExp = g_nExpOpenOutSide
		nAwakeLevel = 0
	else
		if nil == g_nCurSLSelectedLevel then
			return
		end
		if g_nCurSLSelectedLevel < 1 or g_nCurSLSelectedLevel > g_MAX_JYSL_LEVEL then
			return
		end
		nPerExp = g_tabAwakeInfo[g_nCurSLSelectedLevel].nExp
		nAwakeLevel = g_nCurSLSelectedLevel
	end
	
	-- ø……˝º∂’‰ ﬁ…¡π‚
	for i = 1, table.getn( g_tabInputedPetInfo ) do
		-- ÷ÿ÷√’‰ ﬁflash–≈œ¢
		g_tabInputedPetInfo[i].bFlash = 0
		if 1 == g_tabInputedPetInfo[i].bPut then
				
			-- œ‘ æ’‰ ﬁ…˝º∂–≈œ¢µƒøÿº˛
			local nToBeGrade, nToBeLevel, nCurNeedExp, nPetTradeTime, 
				nCurExp, nJinJieGrade, nJinJieLevel  = Pet:GetCanBeJinJieInfo(
				g_tabInputedPetInfo[i].nHigh, 
				g_tabInputedPetInfo[i].nLow, 
				nPerExp)
			if nToBeGrade ~= nJinJieGrade or nToBeLevel ~= nJinJieLevel then
				g_tabInputedPetInfo[i].bFlash = 1
				--g_tabPetHeadFlashControl[i] :Play(true)
				--g_tabPetHeadFlashTimer[i] : SetProperty("Timer", "1.8")
			end
		end
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnPetAwake" )
		Set_XSCRIPT_ScriptID( 892305 )
		Set_XSCRIPT_Parameter( 0, nAwakeLevel )
		Set_XSCRIPT_Parameter( 1, g_tabInputedPetInfo[1].nHigh )
		Set_XSCRIPT_Parameter( 2, g_tabInputedPetInfo[1].nLow )
		Set_XSCRIPT_Parameter( 3, g_tabInputedPetInfo[2].nHigh )
		Set_XSCRIPT_Parameter( 4, g_tabInputedPetInfo[2].nLow )
		Set_XSCRIPT_Parameter( 5, g_tabInputedPetInfo[3].nHigh )
		Set_XSCRIPT_Parameter( 6, g_tabInputedPetInfo[3].nLow )
		Set_XSCRIPT_Parameter( 7, g_tabInputedPetInfo[4].nHigh )
		Set_XSCRIPT_Parameter( 8, g_tabInputedPetInfo[4].nLow )
		Set_XSCRIPT_Parameter( 9, g_tabInputedPetInfo[5].nHigh )
		Set_XSCRIPT_Parameter( 10, g_tabInputedPetInfo[5].nLow )
		Set_XSCRIPT_ParamCount( 11 )
	Send_XSCRIPT()
end

--=========================================================
-- —°‘Òæı–—µ»º∂ Û±Í∞¥œ¬µƒ ¬º˛£¨◊ˆÃ· æ”√
--=========================================================
function BieYePetBar_Awake_PetLevel_PreClick()
	-- Õ‚≤ø¥Úø™Œﬁ∑®—°‘Òµ»º∂
	if 1 == g_bOpenOutside then
		PushDebugMessage("#{JYSL_160518_286}")
		PushDebugMessage("#{JYSL_160518_293}")
		return
	end
end

--=========================================================
-- —°‘Òæı–—µ»º∂
--=========================================================
function BieYePetBar_Awake_PetLevel_Select_Click()
	MyDebug("BieYePetBar_Awake_PetLevel_Select_Click")
	
	-- Õ‚≤ø¥Úø™Œﬁ∑®—°‘Òµ»º∂
	if 1 == g_bOpenOutside then
		return
	end
	
	-- ªÒµ√—°÷–µƒµ»º∂
	local strContext, nSelected = BieYePetBar_Awake_PetLevel_Select:GetCurrentSelect()
	if nil == nSelected then
		return
	end
	g_nCurSLSelectedLevel = nSelected + 1
	if g_nCurSLSelectedLevel < 1 or g_nCurSLSelectedLevel > g_MAX_JYSL_LEVEL then
		return
	end
	
	-- —°‘Òæı–—µ»º∂¥Û”⁄ ﬁ¿∏µ»º∂
	if g_nCurSLSelectedLevel > g_nJYSLLevel then
		g_nCurSLSelectedLevel = g_nJYSLLevel
		local strMsg = ScriptGlobal_Format("#{JYSL_160518_122}", 
			g_tabLevelMsg[g_nJYSLLevel], g_tabLevelMsg[g_nJYSLLevel])
		PushDebugMessage(strMsg)
	end
	
	BieYePetBar_Awake_PetLevel_Select:SetCurrentSelect(g_nCurSLSelectedLevel-1)
	BieYePetBar_Awake_Update()
end

--=========================================================
-- ’‰ ﬁ¡–±Ì—°‘Ò ◊Ûº¸
--=========================================================
function BieYePetBar_Awake_List_Selected(bIsPetBank)
	MyDebug("BieYePetBar_Awake_List_Selected")
	if 1 == bIsPetBank then
		g_nCurSelectIndex1 = BieYePetBar_Awake_List02:GetFirstSelectItem()
	else
		g_nCurSelectIndex0 = BieYePetBar_Awake_List01:GetFirstSelectItem()
	end
	
end

--=========================================================
-- ’‰ ﬁ¡–±Ì ”“º¸µ„ª˜’‰ ﬁ
--=========================================================
function BieYePetBar_Awake_List_RClick(bIsPetBank)	
	MyDebug("BieYePetBar_Awake_List_RClick")
	if 1 == bIsPetBank then
		-- ’‰ ﬁ“¯––
		local nRealPos = BieYePetBar_GetRealIndexPetBank(g_nCurSelectIndex1)
		if nRealPos < 0 or nRealPos >= g_MAX_PETBANK_NUMBER then
			return
		end
		if(IsWindowShow("TargetPet")) then
			CloseWindow("TargetPet", true)
		end
		if(IsWindowShow("TargetPet2")) then
		   CloseWindow("TargetPet2", true)
		end
		Pet:ShowTargetPet_PetBank(nRealPos)
	else
		-- ÀÊ…Ì’‰ ﬁ
		local nRealPos = BieYePetBar_GetRealIndexPet(g_nCurSelectIndex0)
		if nRealPos < 0 or nRealPos >= g_MAX_PET_NUMBER then
			return
		end
		if(IsWindowShow("TargetPet")) then
			CloseWindow("TargetPet", true)
		end
		if(IsWindowShow("TargetPet2")) then
		   CloseWindow("TargetPet2", true)
		end
		Pet:ShowBagSelectPet_PetBank(nRealPos)
	end
end

--=========================================================
-- ’‰ ﬁ¡–±Ì À´ª˜µ„ª˜’‰ ﬁ
--=========================================================
function BieYePetBar_Awake_List_DoubleClick(bIsPetBank)
	MyDebug("BieYePetBar_Awake_List_DoubleClick")
	local nHigh = 0
	local nLow = 0
	local strIconName = ""
	local strPetName = ""
	-- µ√µΩ±ª—°‘Ò’‰ ﬁµƒGUID
	if 1 == bIsPetBank then
		if g_nCurSelectIndex1 < 0 then 
			PushDebugMessage("H„y ch˜n 1 Tr‚n Th˙ t◊ danh s·ch Tr‚n Th˙ ThﬂΩng KhØ")
			return 
		end
		-- ’‰ ﬁ“¯––
		local nRealPos = BieYePetBar_GetRealIndexPetBank(g_nCurSelectIndex1)
		if nRealPos < 0 or nRealPos >= g_MAX_PETBANK_NUMBER then
			return
		end
		
		if 1 == Pet:IsPresent_PetBank(nRealPos) then
			strPetName = Pet:GetPetList_Appoint_PetBank(nRealPos)
			nHigh, nLow = Pet:GetPetGUIDByIndex_PetBank(nRealPos)
			strIconName = Pet:GetPetBankPortraitByIndex(nRealPos)
		end
		
	else
		if g_nCurSelectIndex0 < 0 then 
			PushDebugMessage("H„y ch˜n 1 Tr‚n Th˙ t◊ Tr‚n Th˙ mang theo")
			return 
		end
		-- ÀÊ…Ì’‰ ﬁ
		local nRealPos = BieYePetBar_GetRealIndexPet(g_nCurSelectIndex0)
		if nRealPos < 0 or nRealPos >= g_MAX_PET_NUMBER then
			return
		end
		
		if true == Pet:IsPresent(nRealPos) then
			strPetName = Pet:GetPetList_Appoint(nRealPos)
			nHigh, nLow = Pet:GetGUID(nRealPos)
			strIconName = Pet:GetPetPortraitByIndex(nRealPos)
		end		
		
	end
	
	if nil == nHigh or nil == nLow or nil == strIconName or nil == strPetName then
		return
	end
	if 0 == nHigh and 0 == nLow then
		return
	end
	if "" == strIconName then
		return
	end
	if "" == strPetName then
		return
	end
	
	if 1 == IsHaveGUID(nHigh, nLow) then
		-- “—æ≠∑≈»Îπ˝¡À ‘Ú»°œ˚
		BieYePetBar_Awake_PetList_Cancel_Click(bIsPetBank)
	else
		-- Œ¥∑≈»Îπ˝ ‘Ú∑≈»Î
		BieYePetBar_Awake_PetList_Input_Click(bIsPetBank)
	end
end

--=========================================================
-- ∑≈»Î’‰ ﬁ
--=========================================================
function BieYePetBar_Awake_PetList_Input_Click(bIsPetBank)
	MyDebug("BieYePetBar_Awake_PetList_Input_Click")
	local nHigh = 0
	local nLow = 0
	local strIconName = ""
	local strPetName = ""
	-- µ√µΩ±ª—°‘Ò’‰ ﬁµƒGUID
	if 1 == bIsPetBank then
		if g_nCurSelectIndex1 < 0 then 
			PushDebugMessage("H„y ch˜n 1 Tr‚n Th˙ t◊ danh s·ch Tr‚n Th˙ ThﬂΩng KhØ")
			return 
		end
		-- ’‰ ﬁ“¯––
		local nRealPos = BieYePetBar_GetRealIndexPetBank(g_nCurSelectIndex1)
		if nRealPos < 0 or nRealPos >= g_MAX_PETBANK_NUMBER then
			return
		end
		
		if 1 == Pet:IsPresent_PetBank(nRealPos) then
			strPetName = Pet:GetPetList_Appoint_PetBank(nRealPos)
			nHigh, nLow = Pet:GetPetGUIDByIndex_PetBank(nRealPos)
			strIconName = Pet:GetPetBankPortraitByIndex(nRealPos)
		end
		
	else
		if g_nCurSelectIndex0 < 0 then 
			PushDebugMessage("H„y ch˜n 1 Tr‚n Th˙ t◊ Tr‚n Th˙ mang theo")
			return 
		end
		-- ÀÊ…Ì’‰ ﬁ
		local nRealPos = BieYePetBar_GetRealIndexPet(g_nCurSelectIndex0)
		if nRealPos < 0 or nRealPos >= g_MAX_PET_NUMBER then
			return
		end
		
		if true == Pet:IsPresent(nRealPos) then
			strPetName = Pet:GetPetList_Appoint(nRealPos)
			nHigh, nLow = Pet:GetGUID(nRealPos)
			strIconName = Pet:GetPetPortraitByIndex(nRealPos)
		end		
		
	end
	
	if nil == nHigh or nil == nLow or nil == strIconName or nil == strPetName then
		return
	end
	if 0 == nHigh and 0 == nLow then
		return
	end
	if "" == strIconName then
		return
	end
	if "" == strPetName then
		return
	end
	
	-- “—æ≠∑≈»Îπ˝¡À
	if 1 == IsHaveGUID(nHigh, nLow) then
		return
	end
	
	-- ªÒ»°æı–—æ≠—È
	local nPerExp = 0
	if 1 == g_bOpenOutside then
		nPerExp = g_nExpOpenOutSide
	else
		if nil == g_nCurSLSelectedLevel then
			return
		end
		if g_nCurSLSelectedLevel < 1 or g_nCurSLSelectedLevel > g_MAX_JYSL_LEVEL then
			return
		end
		nPerExp = g_tabAwakeInfo[g_nCurSLSelectedLevel].nExp
	end
	
	-- øÕªß∂ÀºÏ≤‚’‰ ﬁø…–Ø¥¯µ»º∂°¢ «∑Ò¬˙Ω◊°¢ «∑Ò∆£¿Õ
	AskServerTimeAgain()
	local nServerDayTime = tonumber(DataPool:GetServerDayTime())
	local nTakeLevel = Pet:GetAllPetTakeLevelByGUID(nHigh, nLow)
	local nToBeGrade, nToBeLevel, nCurNeedExp, nPetTradeTime, 
			nCurExp, nJinJieGrade, nJinJieLevel = Pet:GetCanBeJinJieInfo(
			nHigh, nLow, nPerExp)
	
	-- ø…–Ø¥¯µ»º∂ºÏ≤‚
	if nil == nTakeLevel then
		return
	end
	
	if nTakeLevel < 55 then
		PushDebugMessage("#{JYSL_160518_133}")
		return
	end
	
	-- ¬˙Ω◊ºÏ≤‚
	if nil == nJinJieGrade then
		return
	end
	
	if nJinJieGrade >= 10 then
		PushDebugMessage("#{JYSL_160518_134}")
		return
	end
	
	-- ∆£¿ÕºÏ≤‚
	if nil == nPetTradeTime then
		PushDebugMessage("#{JYSL_160518_277}")
		return
	end
	
	if nPetTradeTime == nServerDayTime then
		PushDebugMessage("#{JYSL_160518_147}")
		return
	end
			
	-- ≤Â»Î
	for i = 1, table.getn( g_tabInputedPetInfo ) do
		if 0 == g_tabInputedPetInfo[i].bPut then
			g_tabInputedPetInfo[i].bPut = 1
			g_tabInputedPetInfo[i].nHigh = nHigh
			g_tabInputedPetInfo[i].nLow = nLow
			g_tabInputedPetInfo[i].strIconName = strIconName
			g_tabInputedPetInfo[i].strPetName = strPetName
			
			-- øÕªß∂À◊‘º∫ºÏ≤‚≤≈”√À¢–¬£¨∑˛ŒÒ∆˜ºÏ≤‚µƒª∞∑˛ŒÒ∆˜∏∫‘À¢–¬
			BieYePetBar_Awake_Update()
			
			-- «Î«Û∑˛ŒÒ∆˜ºÏ≤‚∏√’‰ ﬁ «∑Ò∫œ∑®
			--Clear_XSCRIPT()
			--Set_XSCRIPT_Function_Name( "OnPetInput" )
			--Set_XSCRIPT_ScriptID( 892305 )
			--Set_XSCRIPT_Parameter( 0, nHigh )
			--Set_XSCRIPT_Parameter( 1, nLow )
			--Set_XSCRIPT_Parameter( 2, i )
			--Set_XSCRIPT_ParamCount( 3 )
			--Send_XSCRIPT()
			
			return
		end
	end
	
	-- √ª”–ø…“‘≤Â»ÎµƒŒª÷√£¨Ã· æ£∫’‰ ﬁ“—∑≈¬˙£¨Œﬁ∑®∑≈»Î
	PushDebugMessage("#{JYSL_160518_135}")
	
end

--=========================================================
-- »°œ˚∑≈»Î’‰ ﬁ
--=========================================================
function BieYePetBar_Awake_PetList_Cancel_Click(bIsPetBank)
	MyDebug("BieYePetBar_Awake_PetList_Cancel_Click")
	local nHigh = 0
	local nLow = 0
	
	-- µ√µΩ±ª—°‘Ò’‰ ﬁµƒGUID
	if 1 == bIsPetBank then
		-- ’‰ ﬁ“¯––
		local nRealPos = BieYePetBar_GetRealIndexPetBank(g_nCurSelectIndex1)
		if nRealPos < 0 or nRealPos >= g_MAX_PETBANK_NUMBER then
			return
		end
		
		if 1 == Pet:IsPresent_PetBank(nRealPos) then
			nHigh, nLow = Pet:GetPetGUIDByIndex_PetBank(nRealPos)
		end
	else
		-- ÀÊ…Ì’‰ ﬁ
		local nRealPos = BieYePetBar_GetRealIndexPet(g_nCurSelectIndex0)
		if nRealPos < 0 or nRealPos >= g_MAX_PET_NUMBER then
			return
		end
		
		if true == Pet:IsPresent(nRealPos) then
			nHigh, nLow = Pet:GetGUID(nRealPos)
		end		
	end
	
	if nil == nHigh or nil == nLow then
		return
	end
	if 0 == nHigh and 0 == nLow then
		return
	end
	
	for i = 1, table.getn( g_tabInputedPetInfo ) do
		if 1 == g_tabInputedPetInfo[i].bPut then
			if g_tabInputedPetInfo[i].nHigh == nHigh and g_tabInputedPetInfo[i].nLow == nLow then
				g_tabInputedPetInfo[i].bPut = 0
				g_tabInputedPetInfo[i].bFlash = 0
				g_tabInputedPetInfo[i].nHigh = 0
				g_tabInputedPetInfo[i].nLow = 0
				g_tabInputedPetInfo[i].strIconName = ""
				g_tabInputedPetInfo[i].strPetName = ""
				g_tabPetHeadControl[i]:SetActionItem(-1)
				g_tabPetUpInfoControl[i]:SetText("")
				g_tabPetNameControl[i]:SetText("")
				g_tabPetExpControl[i]:SetProgress(0, 1.0)
				g_tabPetExpControl[i]:SetToolTip("")
				g_tabPetCloseControl[i]:Disable()
				BieYePetBar_Awake_Update()
				return
			end
		end 
	end
end

--=========================================================
-- ◊Ûº¸’‰ ﬁÕ∑œÒ
--=========================================================
function BieYePetBar_Awake_Pet_Tu_Click(nIndex)
	MyDebug("BieYePetBar_Awake_Pet_Tu_Click")
	return
end

--=========================================================
-- ”“º¸’‰ ﬁÕ∑œÒ
--=========================================================
function BieYePetBar_Awake_Pet_Tu_RClick(nIndex)
	MyDebug("BieYePetBar_Awake_Pet_Tu_RClick")
	if nIndex < 1 or nIndex > table.getn( g_tabInputedPetInfo ) then
		return
	end
	g_tabInputedPetInfo[nIndex].bPut = 0
	g_tabInputedPetInfo[nIndex].bFlash = 0
	g_tabInputedPetInfo[nIndex].nHigh = 0
	g_tabInputedPetInfo[nIndex].nLow = 0
	g_tabInputedPetInfo[nIndex].strIconName = ""
	g_tabInputedPetInfo[nIndex].strPetName = ""
	g_tabPetHeadControl[nIndex]:SetActionItem(-1)
	g_tabPetUpInfoControl[nIndex]:SetText("")
	g_tabPetNameControl[nIndex]:SetText("")
	g_tabPetExpControl[nIndex]:SetProgress(0, 1.0)
	g_tabPetExpControl[nIndex]:SetToolTip("")
	g_tabPetCloseControl[nIndex]:Disable()
	BieYePetBar_Awake_Update()
end

--=========================================================
-- “—¥Ê∑≈’‰ ﬁ «∑Ò¥Ê‘⁄∏√GUID
--=========================================================
function IsHaveGUID(nHigh, nLow)
	if nil == nHigh or nil == nLow then
		return
	end
	if 0 == nHigh and 0 == nLow then
		return
	end
	
	for i = 1, table.getn( g_tabInputedPetInfo ) do
		if 1 == g_tabInputedPetInfo[i].bPut then
			if g_tabInputedPetInfo[i].nHigh == nHigh and g_tabInputedPetInfo[i].nLow == nLow then
				return 1
			end
		end 
	end
	return 0
end

function BieYePetBar_Awake_OnTimer(nIndex)
	g_tabPetHeadFlashControl[nIndex] : Play(false)
	g_tabPetHeadFlashTimer[nIndex] : SetProperty("Timer", "-1")
end	

--=========================================================
-- ÷ÿ÷√ ˝æ›
--=========================================================
function BieYePetBar_Awake_Reset()
	MyDebug("BieYePetBar_Awake_Reset")
	-- ’‰ ﬁ¡–±Ì¿‡–Õ°¢—°‘Ò–– ˝
	--g_nCurSelectType		= 0	
	g_nCurSelectIndex0		= -1
	g_nCurSelectIndex1		= -1
	
	-- ’‰ ﬁ—°‘Ò¡–±Ì«Âø’
	BieYePetBar_Awake_List01 : ClearListBox()
	BieYePetBar_Awake_List02 : ClearListBox()
	
	-- «Âø’∑≈»Î’‰ ﬁ ˝æ›–≈œ¢
	for i = 1, table.getn( g_tabInputedPetInfo ) do 
		g_tabInputedPetInfo[i].bPut = 0
		g_tabInputedPetInfo[i].bFlash = 0
		g_tabInputedPetInfo[i].nHigh = 0
		g_tabInputedPetInfo[i].nLow = 0
		g_tabInputedPetInfo[i].strIconName = ""
		g_tabInputedPetInfo[i].strPetName = ""	
	end
	
	-- «Âø’∑≈»Î’‰ ﬁÕ∑œÒ
	for i = 1, table.getn( g_tabPetHeadControl ) do
		g_tabPetHeadControl[i]:SetActionItem(-1)
	end
	
	-- «Âø’∑≈»Î’‰ ﬁÕ∑œÒ∂Øª≠
	for i = 1, table.getn( g_tabPetHeadControl ) do
		g_tabPetHeadFlashControl[i]:Play(false)
	end
	
	-- «Âø’∑≈»Î’‰ ﬁÕ∑œÒ∂Øª≠timer
	for i = 1, table.getn( g_tabPetHeadControl ) do
		g_tabPetHeadFlashTimer[i] : SetProperty("Timer", "-1")
	end
	
	
	-- «Âø’’‰ ﬁ…˝º∂–≈œ¢
	for i = 1, table.getn( g_tabPetUpInfoControl ) do
		g_tabPetUpInfoControl[i]:SetText("")
	end
	
	-- «Âø’’‰ ﬁ√˚◊÷–≈œ¢
	for i = 1, table.getn( g_tabPetNameControl ) do
		g_tabPetNameControl[i]:SetText("")
	end
	
	-- «Âø’’‰ ﬁæ≠—È–≈œ¢
	for i = 1, table.getn( g_tabPetNameControl ) do
		g_tabPetExpControl[i]:SetProgress(0, 1.0)
		g_tabPetExpControl[i]:SetToolTip("")
	end
	
	-- «Âø’’‰ ﬁπÿ±’–≈œ¢
	for i = 1, table.getn( g_tabPetNameControl ) do
		g_tabPetCloseControl[i]:Disable()
	end
	
	-- …Ë÷√æı–—µ»º∂1-5£ª ﬁ¿∏µ»º∂1-5£ªitem0-4
	BieYePetBar_Awake_PetLevel_Select:ResetList()
	if 1 == g_bOpenOutside then
		-- º“‘∞Õ‚¥Úø™ΩÁ√Ê÷ª”–“ª∏ˆµ»º∂
		BieYePetBar_Awake_PetLevel_Select:AddTextItem("#{JYSL_160518_292}", 0)
		g_nCurSLSelectedLevel = -1
		BieYePetBar_Awake_PetLevel_Select:SetCurrentSelect(0)
		-- µ»º∂—°‘Ò≤ªø…”√
		--BieYePetBar_Awake_PetLevel_Select:Disable()
		-- µ»º∂—°‘Ò–¸Õ£tips
	else
		BieYePetBar_Awake_PetLevel_Select:AddTextItem("#{JYSL_160518_112}", 0)
		BieYePetBar_Awake_PetLevel_Select:AddTextItem("#{JYSL_160518_113}", 1)
		BieYePetBar_Awake_PetLevel_Select:AddTextItem("#{JYSL_160518_114}", 2)
		BieYePetBar_Awake_PetLevel_Select:AddTextItem("#{JYSL_160518_115}", 3)
		BieYePetBar_Awake_PetLevel_Select:AddTextItem("#{JYSL_160518_116}", 4)
		g_nCurSLSelectedLevel = g_nJYSLLevel
		BieYePetBar_Awake_PetLevel_Select:SetCurrentSelect(g_nCurSLSelectedLevel-1)
		-- µ»º∂—°‘Òø…”√
		--BieYePetBar_Awake_PetLevel_Select:Enable()
		-- µ»º∂—°‘Ò–¸Õ£tips
	end

	-- æı–—æ≠—È
	BieYePetBar_Awake_PetLevel_Get : SetText("")
	BieYePetBar_Awake_PetLevel_Gettext : SetText("")
	-- œ˚∫ƒ≤ƒ¡œ°¢Ω«Æ
	--BieYePetBar_Awake_Consumefood_Text : SetText("")
	--BieYePetBar_Awake_Ownfood_Text : SetText("")
	BieYePetBar_Awake_CostJiaozi_Money : SetProperty( "MoneyNumber", 0 )
	
	-- ΩÁ√ÊΩÈ…‹Ã· æ
	BieYePetBar_Awake_Frame_Infotips : SetText("")
	
	-- ÷˜ΩÁ√ÊŒƒ◊÷∏˘æ›¥Úø™µÿ∑Ω≤ªÕ¨
	if 1 == g_bOpenOutside then
		BieYePetBar_Awake_Frame_Info : SetText("#{JYSL_160518_289}")
	else
		BieYePetBar_Awake_Frame_Info : SetText("#{JYSL_160518_110}")
	end
	
	-- æı–—∞¥≈•
	BieYePetBar_Awake_Pet_Button1 : Enable()
	--BieYePetBar_Awake_Pet_Button1 : PlayWarning( 0 )
	--BieYePetBar_Awake_Pet_Button1 : PlayWarning( 1 )
	BieYePetBar_Awake_Pet_Button1tips : SetToolTip("")
end

--=========================================================
-- ªÒµ√¥Ê¥¢Œª÷√ ÀÊ…Ì’‰ ﬁ Œﬁ∑«∑® ˝æ›£¨¡Ω∏ˆindex“ª÷¬
--=========================================================
function BieYePetBar_GetRealIndexPet(nSelected)
	MyDebug("BieYePetBar_GetRealIndexPet")
	local nCount = 0
	for i=0, g_MAX_PET_NUMBER-1 do
		if true == Pet:IsPresent(i) then
			if nSelected == nCount then
				return i
			end
			nCount = nCount + 1
		end		
	end
	return -1
end

--=========================================================
-- ªÒµ√¥Ê¥¢Œª÷√ ’‰ ﬁ“¯–– Œﬁ∑«∑® ˝æ›£¨¡Ω∏ˆindex“ª÷¬
--=========================================================
function BieYePetBar_GetRealIndexPetBank(nSelected)
	MyDebug("BieYePetBar_GetRealIndexPetBank")
	local nCount = 0
	for i=0, g_MAX_PETBANK_NUMBER-1 do
		if 1 == Pet:IsPresent_PetBank(i) then
			if nSelected == nCount then
				return i
			end
			nCount = nCount + 1
		end		
	end
	return -1	
end	

--=========================================================
-- µ„ª˜πÿ±’ΩÁ√Ê
--=========================================================
function BieYePetBar_Awake_Close_Click()
	MyDebug("BieYePetBar_Awake_Close_Click")
	BieYePetBar_Awake_Close()
end

--=========================================================
--πÿ±’
--=========================================================
function BieYePetBar_Awake_Close()
	MyDebug("BieYePetBar_Awake_Close")
	this : Hide()
	StopCareObject_BieYePetBar_Awake()
	BieYePetBar_Awake_Reset()
end

--=========================================================
--ΩÁ√Ê“˛≤ÿ
--=========================================================
function BieYePetBar_Awake_OnHiden()
	MyDebug("BieYePetBar_Awake_OnHiden")
	StopCareObject_BieYePetBar_Awake()
	BieYePetBar_Awake_Reset()
end

--=========================================================
--Ω«ÆÀ¢–¬
--=========================================================
function BieYePetBar_Awake_MoneyUpdate()
	MyDebug("BieYePetBar_Awake_MoneyUpdate")
	BieYePetBar_Awake_OwnJiaozi_Money : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )
	BieYePetBar_Awake_OwnJin_Money : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY")) )
end

--=========================================================
--ø™ ºπÿ–ƒNPC£¨
--‘⁄ø™ ºπÿ–ƒ÷Æ«∞–Ë“™œ»»∑∂®’‚∏ˆΩÁ√Ê «≤ª «“—æ≠”–°∞πÿ–ƒ°±µƒNPC£¨
--»Áπ˚”–µƒª∞£¨œ»»°œ˚“—æ≠”–µƒ°∞πÿ–ƒ°±
--=========================================================
function BeginCareObject_BieYePetBar_Awake()
	MyDebug("BeginCareObject_BieYePetBar_Awake")
	this : CareObject( g_nObjCaredID, 1, "BieYePetBar_Awake" )
end

--=========================================================
--Õ£÷π∂‘ƒ≥NPCµƒπÿ–ƒ
--=========================================================
function StopCareObject_BieYePetBar_Awake()
	MyDebug("StopCareObject_BieYePetBar_Awake")
	this : CareObject( g_nObjCaredID, 0, "BieYePetBar_Awake" )
end

--=========================================================
-- µ˜ ‘–≈œ¢
--=========================================================
function MyDebug(strMsg)
	if 1 == g_bDebug then
		PushDebugMessage(strMsg)
	end
end



-------------------------------------------------------
--¼ÒÔ° äÊÞ¾õÐÑÐÂ½çÃæ by lishilong 2016-9-1
-----------------------------------------------------------

local g_bDebug 					= 0
local MAX_OBJ_DISTANCE	 		= 3.0
local g_nObjCaredID 			= -1
local g_MAX_PETBANK_NUMBER  	= 10 		-- ?????????
local g_MAX_PET_NUMBER 			= 10		-- ????????
local g_MAX_JYSL_LEVEL			= 5			-- ????????
local g_bOpenOutside			= 0			-- ???????????
local g_nExpOpenOutSide			= 33980		-- ??????????????
local g_nCostMoneyOpenOutSide	= 13800		-- ????????????????
local g_tabAwakeInfo 			= 			-- ????
								{
									[1] = {nExp = 33980, nCostFood = 80, nCostMoney = 13800},
									[2] = {nExp = 37840, nCostFood = 160, nCostMoney = 15400},
									[3] = {nExp = 41700, nCostFood = 240, nCostMoney = 16900},
									[4] = {nExp = 45560, nCostFood = 320, nCostMoney = 18500},
									[5] = {nExp = 49420, nCostFood = 400, nCostMoney = 20000},
								}
local g_tabLevelMsg 			= 			-- ??????x?
								{
									[1] = "#{JYSL_160518_117}",
									[2] = "#{JYSL_160518_118}",
									[3] = "#{JYSL_160518_119}",
									[4] = "#{JYSL_160518_120}",
									[5] = "#{JYSL_160518_121}",
								}
local g_tabPetHeadControl 		= {}		-- ?????????
local g_tabPetHeadFlashControl 	= {}		-- ???????????
local g_tabPetHeadFlashTimer 	= {}		-- ?????????timer
local g_tabPetUpInfoControl 	= {}		-- ???????????
local g_tabPetNameControl 		= {}		-- ???????????
local g_tabPetExpControl 		= {}		-- ???????????
local g_tabPetCloseControl 		= {}		-- ????????

-- È«¾Ö±äÁ¿
--local g_nCurSelectType			= 0			-- 0ÊÇËæÉíÐ¯´øµÄ äÊÞ£»1ÊÇ äÊÞÒøÐÐ
--local g_nCurSelectIndex			= -1		-- µ±Ç°Ñ¡ÔñµÄ äÊÞindex
local g_nCurSelectIndex0		= -1		-- ???????index ????
local g_nCurSelectIndex1		= -1		-- ???????index ????
local g_nJYSLLevel				= -1		-- ??????
local g_nOwnJYFood				= 0			-- ????????
local g_nCurSLSelectedLevel		= -1		-- ?????level
local g_bIsAwaked				= 0			-- ?????????
local g_tabInputedPetInfo 		= 			-- ???????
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
	
	-- »¥³â½çÃæ
	this:RegisterEvent("TOGLE_PETBANK") 				-- ??????????
	this:RegisterEvent("TOGLE_PET_PAGE") 				-- ????pet??
	
	-- ½ðÇ®Ë¢ÐÂ
	this:RegisterEvent("MONEY_CHANGE_EX",false)
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false)
	
	-- ÐèÒªË¢ÐÂÊý¾ÝµÄÏûÏ¢
	this:RegisterEvent("TOGLE_PETLIST_PETNUM_CHNAGE")	-- ??????
	this:RegisterEvent("DELETE_PET")					-- ????
	this:RegisterEvent("UPDATE_PET_PAGE")				-- ??????
	this:RegisterEvent("TOGLE_PETLIST_SELECT_CHNAGE")	-- ??????
	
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
		
		-- ²Ù×÷ÀàÐÍ£¬0¹Ø± ½çÃæ£¬1´ò¿ª½çÃæ£¬2·ÅÈë äÊÞ¼ì²â·µ»Ø, 3ÎªÌØÊâË¢ÐÂ
		local bOpType = Get_XParam_INT(0)
		if nil == bOpType then
			return
		end
		
		-- ¹Ø± ½çÃæ
		if 0 == bOpType then
			BieYePetBar_Awake_Close()
			return
		end
		
		-- ·ÅÈëÒ»¸ö äÊÞ
		if 2 == bOpType and this:IsVisible() then
			local bRet			= Get_XParam_INT(1)
			local nInputPos 	= Get_XParam_INT(2)
			
			if nil == nInputPos or nil == bRet then
				return
			end
			
			-- ¼ì²â²»Í¨¹ý£¬È¡Ïû·ÅÈë
			if 0 == bRet then
				BieYePetBar_Awake_Pet_Tu_RClick(nInputPos)
			end
			
			-- Ë¢ÐÂ½çÃæ
			BieYePetBar_Awake_Update()
			return
		end
		
		-- ÌØÊâË¢ÐÂ£¬³É¹¦¾õÐÑÒÔºó£¬Ö»¸üÐÂÊ³ÎïÊýÁ¿¡¢¾õÐÑ×´Ì¬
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
			-- ¾õÐÑ³É¹¦ºóË¢ÐÂ½çÃæ
			BieYePetBar_Awake_Update_Inside(1)
			return
		end
		
		-- µÈ¼¶ÏÞÖÆ
		if Player:GetLevel() < 75 then
			PushDebugMessage("#{JYSL_160518_284}");
			return 
		end
		
		-- ´ò¿ª½çÃæ
		local targetId = Get_XParam_INT(1)
		local ObjCaredID = DataPool : GetNPCIDByServerID( targetId )
		
		--¹Ø×¢npc
		if nil == ObjCaredID or -1 == ObjCaredID then
			--PushDebugMessage("server´«¹ýÀ´µÄÊý¾ÝÓÐÎÊÌâ¡£")
			return
		end
		
		g_nObjCaredID = ObjCaredID
		BeginCareObject_BieYePetBar_Awake()
		
		-- ¼ÒÔ°ÊÞÀ¸µÈ¼¶
		g_nJYSLLevel = Get_XParam_INT(2)
		if nil == g_nJYSLLevel then
			return
		end
		-- ÊÞÀ¸µÈ¼¶0±íÊ¾ÔÚ¼ÒÔ°ÍâÃæ´ò¿ªÊÞÀ¸£¬1-5Îª ý³£ÊÞÀ¸µÈ¼¶
		if g_nJYSLLevel < 0 or g_nJYSLLevel > g_MAX_JYSL_LEVEL then
			return
		end
		
		-- ÊÇ·ñÊÇÔÚ¼ÒÔ°ÍâÃæ´ò¿ª¾õÐÑ½çÃæ
		if 0 == g_nJYSLLevel then
			g_bOpenOutside = 1
		else
			g_bOpenOutside = 0
		end
		
		-- ÓµÓÐ¼ÒÔ°Ê³²ÄÊýÁ¿ ·ÏÆú
		--g_nOwnJYFood = Get_XParam_INT(3)
		--if nil == g_nOwnJYFood then
		--	return
		--end
		--if g_nOwnJYFood < 0 then
		--	return
		--end
		
		-- ÊÇ·ñ¾õÐÑ¹ý
		g_bIsAwaked = Get_XParam_INT(4)
		if nil == g_bIsAwaked then
			return
		end
		if 0 ~= g_bIsAwaked and 1 ~=  g_bIsAwaked then
			return
		end
		
		-- Ôö¼Ó½çÃæ»¥³â¹Ø± Âß¼­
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
	
		--¸üÐÂÊý¾Ý
		BieYePetBar_Awake_Reset()
		BieYePetBar_Awake_Update()
		--ÏÔÊ¾½çÃæ
		this:Show()

	elseif ( event == "OBJECT_CARED_EVENT" ) then
		if(tonumber(arg0) ~= g_nObjCaredID) then
			return
		end
		--Èç¹ûºÍNPCµÄ¾àÀë´óÓÚÒ»¶¨¾àÀë»ò ß±»É¾³ý£¬×Ô¶¯¹Ø± 
		if(arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE or arg1=="destroy") then
			--¹Ø± ½çÃæ
			BieYePetBar_Awake_Close()
		end	
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		--¹Ø± ½çÃæ
		BieYePetBar_Awake_Close()
	
	-- »¥³â½çÃæ
	elseif ( event == "TOGLE_PETBANK" or event == "TOGLE_PET_PAGE") then
		--¹Ø± ½çÃæ
		BieYePetBar_Awake_Close()
	
	-- ½ðÇ®±ä¸ü
	elseif event == "MONEY_CHANGE_EX" or event == "MONEYJZ_CHANGE_EX" then
		BieYePetBar_Awake_MoneyUpdate()
		
	-- Ë¢ÐÂÊý¾ÝÏûÏ¢
	elseif ( event == "TOGLE_PETLIST_PETNUM_CHNAGE" or event == "DELETE_PET" 
			or event == "UPDATE_PET_PAGE" or event == "TOGLE_PETLIST_SELECT_CHNAGE") then
		if this:IsVisible() then
			--¸üÐÂÊý¾Ý
			BieYePetBar_Awake_Update()			
		end
	end

end

--=========================================================
-- ¸üÐÂ½çÃæ
--=========================================================
function BieYePetBar_Awake_Update()
	BieYePetBar_Awake_Update_Inside(0)
end

--=========================================================
-- ¸üÐÂ½çÃæ(´øË¢ÐÂ²ÎÊý)
--=========================================================
function BieYePetBar_Awake_Update_Inside(bSucess)
	MyDebug("BieYePetBar_Awake_Update")
	--  äÊÞÑ¡ÔñÁÐ±íÇå¿ 
	--BieYePetBar_Awake_List : ClearListBox()
	BieYePetBar_Awake_List01 : ClearListBox()
	BieYePetBar_Awake_List02 : ClearListBox()
	
	-- Ë¢ÐÂ½ðÇ®
	BieYePetBar_Awake_MoneyUpdate()
	
	-- µ±Ç°·þÎñÆ÷ÌìÊý
	-- ¸Ð¾õÓÃ´¦²»´ó£¬»¹ÊÇµ÷Ò»ÏÂ°É

	local nServerDayTime = tonumber(DataPool:GetServerDayTime())
	local nRealPos = 0
	
	-- »ñÈ¡Ã¿¸ö äÊÞ¿É»ñµÃµÄ¾­ÑéºÍÏûºÄµÄ½ðÇ®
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
	
	--  äÊÞÁÐ±í£¬ âÀïÁÐ±í³öÀ´µÄÊÇ´æÔÚ äÊÞµÄË÷Òý¼ÆÊý£¬²¢·Ç´æ´¢µÄË÷Òý¼ÆÊý
	-- ±éÀú äÊÞÒøÐÐ
	for i=0, g_MAX_PETBANK_NUMBER-1 do
		if 1 == Pet:IsPresent_PetBank(i) then
			local szPetName, nXiedaiLevl, nCurrentLevel, szOn = Pet:GetPetList_Appoint_PetBank(i)
			local nHigh, nLow = Pet:GetPetGUIDByIndex_PetBank(i)
			if nil ~= szPetName and "" ~= szPetName then
				local nTakeLevel = Pet:GetAllPetTakeLevelByGUID(nHigh, nLow)
				local strToolTips = ""
				if nil ~= nTakeLevel and nTakeLevel < 55 then
					-- »ÒÉ«ÎÞ·¨¾õÐÑ
					szPetName = "#c808080" .. szPetName .. "#{JYSL_160518_50}"
				else
					local bPuted = IsHaveGUID(nHigh, nLow)
					if 1 == bPuted then
						-- »ÒÉ«ÏÔÊ¾
						--szPetName = "#c808080" .. szPetName
						-- ÂÌÉ«ÏÔÊ¾
						szPetName = "#G" .. szPetName
					end
					local nToBeGrade, nToBeLevel, nCurNeedExp, nPetTradeTime, 
						nCurExp, nJinJieGrade, nJinJieLevel = DataPool:GetCanBeJinJieInfo(
						nHigh, nLow, nPerExp)
									
					-- ÏÔÊ¾Æ£ÀÍ×´Ì¬
					if nil ~= nPetTradeTime then
						if nPetTradeTime == nServerDayTime then
							szPetName = "#c808080"..szPetName.."#{JYSL_160518_195}"
						else
							-- Ôö¼ÓÏÔÊ¾½×¼¶				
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
					
				-- ÏÔÊ¾¼ÓËø×´Ì¬
				if (1 == PlayerPackage:IsPetLock(i, 1))  then
					local nUnlockElapsedTime = PlayerPackage:GetPUnlockElapsedTime_Pet(i, 1)
					if( nUnlockElapsedTime == 0 ) then
						szPetName = szPetName.. "#-05"
						strToolTips =  "Ðã khóa"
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
	-- ±éÀúËæÉí äÊÞ
	for i=0, g_MAX_PET_NUMBER-1 do
		if true == Pet:IsPresent(i) then
			local szPetName,szOn = Pet:GetPetList_Appoint(i)
			local nHigh, nLow = Pet:GetGUID(i)
			if nil ~= szPetName and "" ~= szPetName then
				local nTakeLevel = Pet:GetTakeLevel(i );
				if nil ~= nTakeLevel and nTakeLevel < 55 then
					-- »ÒÉ«ÎÞ·¨¾õÐÑ
					szPetName = "#c808080" .. szPetName .. "#{JYSL_160518_50}"
				else
					local bPuted = IsHaveGUID(nHigh, nLow)
					if 1 == bPuted then
						-- »ÒÉ«ÏÔÊ¾
						--szPetName = "#c808080" .. szPetName
						-- ÂÌÉ«ÏÔÊ¾
						szPetName = "#G" .. szPetName
					end
					local nToBeGrade, nToBeLevel, nCurNeedExp, nPetTradeTime, nCurExp, nJinJieGrade, nJinJieLevel = DataPool:GetCanBeJinJieInfo(nHigh, nLow, nPerExp)
									
					-- ÏÔÊ¾Æ£ÀÍ×´Ì¬
					if nil ~= nPetTradeTime then
						if nPetTradeTime == nServerDayTime then
							szPetName = "#c808080"..szPetName.."#{JYSL_160518_195}"
						else
							-- Ôö¼ÓÏÔÊ¾½×¼¶				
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
				
				-- ÏÔÊ¾¼ÓËø×´Ì¬
				if (1 == PlayerPackage:IsPetLock(i, 0))  then
					local nUnlockElapsedTime = PlayerPackage:GetPUnlockElapsedTime_Pet(i, 0)
					if( nUnlockElapsedTime == 0 ) then
						szPetName = szPetName.. "#-05"
						strToolTips =  "Ðã khóa"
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
	
	-- ÉèÖÃÁÐ±íÑ¡Ôñ
	BieYePetBar_Awake_List01 : SetItemSelectByItemID(g_nCurSelectIndex0)
	BieYePetBar_Awake_List02 : SetItemSelectByItemID(g_nCurSelectIndex1)
	
	-- Ë¢ÐÂ¾õÐÑ¾­Ñé
	--local strMsg = ScriptGlobal_Format("#{JYSL_160518_123}", g_tabAwakeInfo[g_nCurSLSelectedLevel].nExp)
	BieYePetBar_Awake_PetLevel_Get:SetText("#{JYSL_160518_196}")
	local strMsg = ScriptGlobal_Format("#{JYSL_160518_123}", nPerExp)
	BieYePetBar_Awake_PetLevel_Gettext:SetText(strMsg)
	
	-- ·ÅÈë äÊÞÊýÁ¿
	local nInputPetNum = 0
	
	-- Ë¢ÐÂÒÑ·ÅÈë äÊÞÐÅÏ¢
	for i = 1, table.getn( g_tabInputedPetInfo ) do
		if 1 == g_tabInputedPetInfo[i].bPut then
			-- ÏÔÊ¾ äÊÞÍ·ÏñµÄ¿Ø¼þ
			g_tabPetHeadControl[i]:SetProperty("Empty", "False")
			g_tabPetHeadControl[i]:SetProperty("NormalImage", tostring(g_tabInputedPetInfo[i].strIconName) )
			
			-- ÏÔÊ¾ äÊÞÉý¼¶ÐÅÏ¢µÄ¿Ø¼þ
			local nToBeGrade, nToBeLevel, nCurNeedExp, nPetTradeTime, 
				nCurExp, nJinJieGrade, nJinJieLevel  = DataPool:GetCanBeJinJieInfo(
				g_tabInputedPetInfo[i].nHigh, 
				g_tabInputedPetInfo[i].nLow, 
				nPerExp)
			local strMsg = ""
			--if nil == nToBeGrade or nil == nToBeLevel then
			--	strMsg = "Error"
			--else
			--	strMsg = "#{JYSL_160518_124}"..tostring(nToBeGrade).."#{JYSL_160518_125}"..tostring(nToBeLevel).."#{JYSL_160518_126}"
			--end
			-- ¸ÄÎªÏÔÊ¾µ±Ç°½×¼¶
			if nil == nJinJieGrade or nil == nJinJieLevel then
				strMsg = "Error"
			else
				strMsg = ScriptGlobal_Format("#{JYSL_160518_124}", nJinJieGrade, nJinJieLevel)
			end
			g_tabPetUpInfoControl[i]:SetText(strMsg)
			
			-- ÏÔÊ¾ äÊÞÃû×ÖÐÅÏ¢µÄ¿Ø¼þ
			g_tabPetNameControl[i]:SetText(tostring(g_tabInputedPetInfo[i].strPetName))
			
			-- ÏÔÊ¾ äÊÞ¾­ÑéÐÅÏ¢µÄ¿Ø¼þ
			if nil == nCurExp or nil == nCurNeedExp then
				strMsg = "Error"
			else
				strMsg = ScriptGlobal_Format("#{JYSL_160518_171}", nCurExp, nCurNeedExp)
				g_tabPetExpControl[i]:SetProgress(nCurExp / nCurNeedExp, 1.0)
			end
			g_tabPetExpControl[i]:SetToolTip(strMsg)
			
			-- È¡Ïû¸Ã äÊÞµÄ¿Ø¼þ ÉèÖÃÎª¿ÉÓÃ
			g_tabPetCloseControl[i]:Enable()
			
			-- ²¥·ÅÉý¼¶ÌØÐ§£¬Ôö¼ÓÉý¼¶ÌáÊ¾
			if 1 == bSucess and 1 == g_tabInputedPetInfo[i].bFlash then
				g_tabPetHeadFlashControl[i] :Play(true)
				g_tabPetHeadFlashTimer[i] : SetProperty("Timer", "1.8")
				g_tabInputedPetInfo[i].bFlash = 0
				
				-- Éý¼¶ÌáÊ¾
				--local strMsg = ScriptGlobal_Format("#{JYSL_160518_281}", 
				--	g_tabInputedPetInfo[i].strPetName, nJinJieGrade, nJinJieLevel)
				--PushDebugMessage(strMsg)
			end
			
			nInputPetNum = nInputPetNum + 1
		end
	end
	
	-- Ë¢ÐÂÏûºÄ²ÄÁÏ¡¢½ðÇ®
	--local nCostFood = g_tabAwakeInfo[g_nCurSLSelectedLevel].nCostFood * nInputPetNum
	local nCostMoney = nPerCostMoney * nInputPetNum
	
	BieYePetBar_Awake_CostJiaozi_Money : SetProperty( "MoneyNumber", tostring(nCostMoney))
	
	-- Ë¢ÐÂÓµÓÐÊ³²ÄÊýÁ¿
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
	
	-- ÉèÖÃ¾õÐÑ°´Å¥ÊÇ·ñ¿ÉÓÃ£¬½éÉÜtips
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
-- ¾õÐÑ
--=========================================================
function BieYePetBar_Awake_Promote_Click()
	MyDebug("BieYePetBar_Awake_Promote_Click")
	-- µ÷ÓÃ·þÎñÆ÷½Å±¾
	
	-- »ñÈ¡¾õÐÑ¾­ÑéºÍ¾õÐÑµÈ¼¶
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
	
	-- ¿ÉÉý¼¶ äÊÞÉÁ¹â
	for i = 1, table.getn( g_tabInputedPetInfo ) do
		-- ÖØÖÃ äÊÞflashÐÅÏ¢
		g_tabInputedPetInfo[i].bFlash = 0
		if 1 == g_tabInputedPetInfo[i].bPut then
				
			-- ÏÔÊ¾ äÊÞÉý¼¶ÐÅÏ¢µÄ¿Ø¼þ
			local nToBeGrade, nToBeLevel, nCurNeedExp, nPetTradeTime, 
				nCurExp, nJinJieGrade, nJinJieLevel  = DataPool:GetCanBeJinJieInfo(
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
		Set_XSCRIPT_ScriptID( 900009 )
		Set_XSCRIPT_Parameter( 0, nAwakeLevel )
		Set_XSCRIPT_Parameter( 1, g_tabInputedPetInfo[1].nLow )
		Set_XSCRIPT_Parameter( 2, g_tabInputedPetInfo[2].nLow )
		Set_XSCRIPT_Parameter( 3, g_tabInputedPetInfo[3].nLow )
		Set_XSCRIPT_Parameter( 4, g_tabInputedPetInfo[4].nLow )
		Set_XSCRIPT_Parameter( 5, g_tabInputedPetInfo[5].nLow )
		Set_XSCRIPT_ParamCount( 6 )
	Send_XSCRIPT()
end

--=========================================================
-- Ñ¡Ôñ¾õÐÑµÈ¼¶Êó±ê°´ÏÂµÄÊÂ¼þ£¬×öÌáÊ¾ÓÃ
--=========================================================
function BieYePetBar_Awake_PetLevel_PreClick()
	-- Íâ²¿´ò¿ªÎÞ·¨Ñ¡ÔñµÈ¼¶
	if 1 == g_bOpenOutside then
		PushDebugMessage("#{JYSL_160518_286}")
		PushDebugMessage("#{JYSL_160518_293}")
		return
	end
end

--=========================================================
-- Ñ¡Ôñ¾õÐÑµÈ¼¶
--=========================================================
function BieYePetBar_Awake_PetLevel_Select_Click()
	MyDebug("BieYePetBar_Awake_PetLevel_Select_Click")
	
	-- Íâ²¿´ò¿ªÎÞ·¨Ñ¡ÔñµÈ¼¶
	if 1 == g_bOpenOutside then
		return
	end
	
	-- »ñµÃÑ¡ÖÐµÄµÈ¼¶
	local strContext, nSelected = BieYePetBar_Awake_PetLevel_Select:GetCurrentSelect()
	if nil == nSelected then
		return
	end
	g_nCurSLSelectedLevel = nSelected + 1
	if g_nCurSLSelectedLevel < 1 or g_nCurSLSelectedLevel > g_MAX_JYSL_LEVEL then
		return
	end
	
	-- Ñ¡Ôñ¾õÐÑµÈ¼¶´óÓÚÊÞÀ¸µÈ¼¶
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
--  äÊÞÁÐ±íÑ¡Ôñ ×ó¼ü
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
--  äÊÞÁÐ±í ÓÒ¼üµã»÷ äÊÞ
--=========================================================
function BieYePetBar_Awake_List_RClick(bIsPetBank)	
	MyDebug("BieYePetBar_Awake_List_RClick")
	if 1 == bIsPetBank then
		--  äÊÞÒøÐÐ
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
		-- ËæÉí äÊÞ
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
--  äÊÞÁÐ±í Ë«»÷µã»÷ äÊÞ
--=========================================================
function BieYePetBar_Awake_List_DoubleClick(bIsPetBank)
	MyDebug("BieYePetBar_Awake_List_DoubleClick")
	local nHigh = 0
	local nLow = 0
	local strIconName = ""
	local strPetName = ""
	-- µÃµ½±»Ñ¡Ôñ äÊÞµÄGUID
	if 1 == bIsPetBank then
		if g_nCurSelectIndex1 < 0 then 
			PushDebugMessage("Xin theo trân thú kho hàng li®t bi¬u trúng tuy¬n trÕch mµt cái trân thú")
			return 
		end
		--  äÊÞÒøÐÐ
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
			PushDebugMessage("Xin theo mang theo trân thú li®t bi¬u trúng tuy¬n trÕch mµt cái trân thú")
			return 
		end
		-- ËæÉí äÊÞ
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
		-- ÒÑ¾­·ÅÈë¹ýÁË ÔòÈ¡Ïû
		BieYePetBar_Awake_PetList_Cancel_Click(bIsPetBank)
	else
		-- Î´·ÅÈë¹ý Ôò·ÅÈë
		BieYePetBar_Awake_PetList_Input_Click(bIsPetBank)
	end
end

--=========================================================
-- ·ÅÈë äÊÞ
--=========================================================
function BieYePetBar_Awake_PetList_Input_Click(bIsPetBank)
	MyDebug("BieYePetBar_Awake_PetList_Input_Click")
	local nHigh = 0
	local nLow = 0
	local strIconName = ""
	local strPetName = ""

	if g_nCurSelectIndex0 < 0 then 
		PushDebugMessage("Xin theo mang theo trân thú li®t bi¬u trúng tuy¬n trÕch mµt cái trân thú")
		return 
	end
	-- ËæÉí äÊÞ
	local nRealPos = BieYePetBar_GetRealIndexPet(g_nCurSelectIndex0)
	if nRealPos < 0 or nRealPos >= g_MAX_PET_NUMBER then
		return
	end
	
	if true == Pet:IsPresent(nRealPos) then
		strPetName = Pet:GetPetList_Appoint(nRealPos)
		nHigh, nLow = Pet:GetGUID(nRealPos)
		strIconName = Pet:GetPetPortraitByIndex(nRealPos)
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
	
	-- ÒÑ¾­·ÅÈë¹ýÁË
	if 1 == IsHaveGUID(nHigh, nLow) then
		return
	end
	
	-- »ñÈ¡¾õÐÑ¾­Ñé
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
	
	-- ¿Í»§¶Ë¼ì²â äÊÞ¿ÉÐ¯´øµÈ¼¶¡¢ÊÇ·ñÂú½×¡¢ÊÇ·ñÆ£ÀÍ
	local nServerDayTime = tonumber(DataPool:GetServerDayTime())
	local nTakeLevel = Pet:GetTakeLevel(nRealPos);
	local nToBeGrade, nToBeLevel, nCurNeedExp, nPetTradeTime, 
			nCurExp, nJinJieGrade, nJinJieLevel = DataPool:GetCanBeJinJieInfo(
			nHigh, nLow, nPerExp)
	
	-- ¿ÉÐ¯´øµÈ¼¶¼ì²â
	if nil == nTakeLevel then
		return
	end
	
	if nTakeLevel < 55 then
		PushDebugMessage("#{JYSL_160518_133}")
		return
	end
	
	-- Âú½×¼ì²â
	if nil == nJinJieGrade then
		return
	end
	
	if nJinJieGrade >= 10 then
		PushDebugMessage("#{JYSL_160518_134}")
		return
	end
	
	-- Æ£ÀÍ¼ì²â
	if nil == nPetTradeTime then
		PushDebugMessage("#{JYSL_160518_277}")
		return
	end
	
	if nPetTradeTime == nServerDayTime then
		PushDebugMessage("#{JYSL_160518_147}")
		return
	end
			
	-- ²åÈë
	for i = 1, table.getn( g_tabInputedPetInfo ) do
		if 0 == g_tabInputedPetInfo[i].bPut then
			g_tabInputedPetInfo[i].bPut = 1
			g_tabInputedPetInfo[i].nHigh = nHigh
			g_tabInputedPetInfo[i].nLow = nLow
			g_tabInputedPetInfo[i].strIconName = strIconName
			g_tabInputedPetInfo[i].strPetName = strPetName
			
			-- ¿Í»§¶Ë×Ô¼º¼ì²â²ÅÓÃË¢ÐÂ£¬·þÎñÆ÷¼ì²âµÄ»°·þÎñÆ÷¸ºÔðË¢ÐÂ
			BieYePetBar_Awake_Update()
			
			-- ÇëÇó·þÎñÆ÷¼ì²â¸Ã äÊÞÊÇ·ñºÏ·¨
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
	
	-- Ã»ÓÐ¿ÉÒÔ²åÈëµÄÎ»ÖÃ£¬ÌáÊ¾£º äÊÞÒÑ·ÅÂú£¬ÎÞ·¨·ÅÈë
	PushDebugMessage("#{JYSL_160518_135}")
	
end

--=========================================================
-- È¡Ïû·ÅÈë äÊÞ
--=========================================================
function BieYePetBar_Awake_PetList_Cancel_Click(bIsPetBank)
	MyDebug("BieYePetBar_Awake_PetList_Cancel_Click")
	local nHigh = 0
	local nLow = 0
	
	-- µÃµ½±»Ñ¡Ôñ äÊÞµÄGUID
	if 1 == bIsPetBank then
		--  äÊÞÒøÐÐ
		local nRealPos = BieYePetBar_GetRealIndexPetBank(g_nCurSelectIndex1)
		if nRealPos < 0 or nRealPos >= g_MAX_PETBANK_NUMBER then
			return
		end
		
		if 1 == Pet:IsPresent_PetBank(nRealPos) then
			nHigh, nLow = Pet:GetPetGUIDByIndex_PetBank(nRealPos)
		end
	else
		-- ËæÉí äÊÞ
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
-- ×ó¼ü äÊÞÍ·Ïñ
--=========================================================
function BieYePetBar_Awake_Pet_Tu_Click(nIndex)
	MyDebug("BieYePetBar_Awake_Pet_Tu_Click")
	return
end

--=========================================================
-- ÓÒ¼ü äÊÞÍ·Ïñ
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
-- ÒÑ´æ·Å äÊÞÊÇ·ñ´æÔÚ¸ÃGUID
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
-- ÖØÖÃÊý¾Ý
--=========================================================
function BieYePetBar_Awake_Reset()
	MyDebug("BieYePetBar_Awake_Reset")
	--  äÊÞÁÐ±íÀàÐÍ¡¢Ñ¡ÔñÐÐÊý
	--g_nCurSelectType		= 0	
	g_nCurSelectIndex0		= -1
	g_nCurSelectIndex1		= -1
	
	--  äÊÞÑ¡ÔñÁÐ±íÇå¿ 
	BieYePetBar_Awake_List01 : ClearListBox()
	BieYePetBar_Awake_List02 : ClearListBox()
	
	-- Çå¿ ·ÅÈë äÊÞÊý¾ÝÐÅÏ¢
	for i = 1, table.getn( g_tabInputedPetInfo ) do 
		g_tabInputedPetInfo[i].bPut = 0
		g_tabInputedPetInfo[i].bFlash = 0
		g_tabInputedPetInfo[i].nHigh = 0
		g_tabInputedPetInfo[i].nLow = 0
		g_tabInputedPetInfo[i].strIconName = ""
		g_tabInputedPetInfo[i].strPetName = ""	
	end
	
	-- Çå¿ ·ÅÈë äÊÞÍ·Ïñ
	for i = 1, table.getn( g_tabPetHeadControl ) do
		g_tabPetHeadControl[i]:SetActionItem(-1)
	end
	
	-- Çå¿ ·ÅÈë äÊÞÍ·Ïñ¶¯»­
	for i = 1, table.getn( g_tabPetHeadControl ) do
		g_tabPetHeadFlashControl[i]:Play(false)
	end
	
	-- Çå¿ ·ÅÈë äÊÞÍ·Ïñ¶¯»­timer
	for i = 1, table.getn( g_tabPetHeadControl ) do
		g_tabPetHeadFlashTimer[i] : SetProperty("Timer", "-1")
	end
	
	
	-- Çå¿  äÊÞÉý¼¶ÐÅÏ¢
	for i = 1, table.getn( g_tabPetUpInfoControl ) do
		g_tabPetUpInfoControl[i]:SetText("")
	end
	
	-- Çå¿  äÊÞÃû×ÖÐÅÏ¢
	for i = 1, table.getn( g_tabPetNameControl ) do
		g_tabPetNameControl[i]:SetText("")
	end
	
	-- Çå¿  äÊÞ¾­ÑéÐÅÏ¢
	for i = 1, table.getn( g_tabPetNameControl ) do
		g_tabPetExpControl[i]:SetProgress(0, 1.0)
		g_tabPetExpControl[i]:SetToolTip("")
	end
	
	-- Çå¿  äÊÞ¹Ø± ÐÅÏ¢
	for i = 1, table.getn( g_tabPetNameControl ) do
		g_tabPetCloseControl[i]:Disable()
	end
	
	-- ÉèÖÃ¾õÐÑµÈ¼¶1-5£»ÊÞÀ¸µÈ¼¶1-5£»item0-4
	BieYePetBar_Awake_PetLevel_Select:ResetList()
	if 1 == g_bOpenOutside then
		-- ¼ÒÔ°Íâ´ò¿ª½çÃæÖ»ÓÐÒ»¸öµÈ¼¶
		BieYePetBar_Awake_PetLevel_Select:AddTextItem("#{JYSL_160518_292}", 0)
		g_nCurSLSelectedLevel = -1
		BieYePetBar_Awake_PetLevel_Select:SetCurrentSelect(0)
		-- µÈ¼¶Ñ¡Ôñ²»¿ÉÓÃ
		--BieYePetBar_Awake_PetLevel_Select:Disable()
		-- µÈ¼¶Ñ¡ÔñÐüÍ£tips
	else
		BieYePetBar_Awake_PetLevel_Select:AddTextItem("#{JYSL_160518_112}", 0)
		BieYePetBar_Awake_PetLevel_Select:AddTextItem("#{JYSL_160518_113}", 1)
		BieYePetBar_Awake_PetLevel_Select:AddTextItem("#{JYSL_160518_114}", 2)
		BieYePetBar_Awake_PetLevel_Select:AddTextItem("#{JYSL_160518_115}", 3)
		BieYePetBar_Awake_PetLevel_Select:AddTextItem("#{JYSL_160518_116}", 4)
		g_nCurSLSelectedLevel = g_nJYSLLevel
		BieYePetBar_Awake_PetLevel_Select:SetCurrentSelect(g_nCurSLSelectedLevel-1)
		-- µÈ¼¶Ñ¡Ôñ¿ÉÓÃ
		--BieYePetBar_Awake_PetLevel_Select:Enable()
		-- µÈ¼¶Ñ¡ÔñÐüÍ£tips
	end

	-- ¾õÐÑ¾­Ñé
	BieYePetBar_Awake_PetLevel_Get : SetText("")
	BieYePetBar_Awake_PetLevel_Gettext : SetText("")
	-- ÏûºÄ²ÄÁÏ¡¢½ðÇ®
	--BieYePetBar_Awake_Consumefood_Text : SetText("")
	--BieYePetBar_Awake_Ownfood_Text : SetText("")
	BieYePetBar_Awake_CostJiaozi_Money : SetProperty( "MoneyNumber", 0 )
	
	-- ½çÃæ½éÉÜÌáÊ¾
	BieYePetBar_Awake_Frame_Infotips : SetText("")
	
	-- Ö÷½çÃæÎÄ×Ö¸ù¾Ý´ò¿ªµØ·½²»Í¬
	if 1 == g_bOpenOutside then
		BieYePetBar_Awake_Frame_Info : SetText("#{JYSL_160518_289}")
	else
		BieYePetBar_Awake_Frame_Info : SetText("#{JYSL_160518_110}")
	end
	
	-- ¾õÐÑ°´Å¥
	BieYePetBar_Awake_Pet_Button1 : Enable()
	--BieYePetBar_Awake_Pet_Button1 : PlayWarning( 0 )
	--BieYePetBar_Awake_Pet_Button1 : PlayWarning( 1 )
	BieYePetBar_Awake_Pet_Button1tips : SetToolTip("")
end

--=========================================================
-- »ñµÃ´æ´¢Î»ÖÃ ËæÉí äÊÞ ÎÞ·Ç·¨Êý¾Ý£¬Á½¸öindexÒ»ÖÂ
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
-- »ñµÃ´æ´¢Î»ÖÃ  äÊÞÒøÐÐ ÎÞ·Ç·¨Êý¾Ý£¬Á½¸öindexÒ»ÖÂ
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
-- µã»÷¹Ø± ½çÃæ
--=========================================================
function BieYePetBar_Awake_Close_Click()
	MyDebug("BieYePetBar_Awake_Close_Click")
	BieYePetBar_Awake_Close()
end

--=========================================================
--¹Ø± 
--=========================================================
function BieYePetBar_Awake_Close()
	MyDebug("BieYePetBar_Awake_Close")
	this : Hide()
	StopCareObject_BieYePetBar_Awake()
	BieYePetBar_Awake_Reset()
end

--=========================================================
--½çÃæÒþ²Ø
--=========================================================
function BieYePetBar_Awake_OnHiden()
	MyDebug("BieYePetBar_Awake_OnHiden")
	StopCareObject_BieYePetBar_Awake()
	BieYePetBar_Awake_Reset()
end

--=========================================================
--½ðÇ®Ë¢ÐÂ
--=========================================================
function BieYePetBar_Awake_MoneyUpdate()
	MyDebug("BieYePetBar_Awake_MoneyUpdate")
	BieYePetBar_Awake_OwnJiaozi_Money : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )
	BieYePetBar_Awake_OwnJin_Money : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY")) )
end

--=========================================================
--¿ªÊ¼¹ØÐÄNPC£¬
--ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨ â¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
--Èç¹ûÓÐµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓÐµÄ¡°¹ØÐÄ¡±
--=========================================================
function BeginCareObject_BieYePetBar_Awake()
	MyDebug("BeginCareObject_BieYePetBar_Awake")
	this : CareObject( g_nObjCaredID, 1, "BieYePetBar_Awake" )
end

--=========================================================
--Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function StopCareObject_BieYePetBar_Awake()
	MyDebug("StopCareObject_BieYePetBar_Awake")
	this : CareObject( g_nObjCaredID, 0, "BieYePetBar_Awake" )
end

--=========================================================
-- µ÷ÊÔÐÅÏ¢
--=========================================================
function MyDebug(strMsg)
	if 1 == g_bDebug then
		PushDebugMessage(strMsg)
	end
end


-- ÉñÆ÷Éı¼¶½çÃæ
-- Author: lishilong 2016-6-1
--=========================================================
--³£Á¿¶¨Òå
--=========================================================
local g_nObjCaredID 		= -1
local g_nItemPos 			= -1
local g_bIsReset 			= 1
local g_nAcceptClickedNum 	= 0
local g_bInputed			= 0
local g_ShenqiSJ_Frame_UnifiedPosition

local MAX_OBJ_DISTANCE 		= 3.0
local EQUIP_SHENQI_BEGIN = 10300000
local EQUIP_SHENQI_END = 10399999
local g_DesLevelTable = {
							[1] = 42,
							[2] = 52,
							[3] = 62,
							[4] = 72,
							[5] = 82,
							[6] = 92,
						}

function ShenqiSJ_PreLoad()
	this : RegisterEvent( "UI_COMMAND" )
	this : RegisterEvent( "OBJECT_CARED_EVENT" )
	this : RegisterEvent( "PACKAGE_ITEM_CHANGED" )
	this : RegisterEvent( "MONEY_CHANGE_EX" )
	this : RegisterEvent( "MONEYJZ_CHANGE_EX" )
	this : RegisterEvent( "UPDATE_SHENQI_LEVEL_UP" )
	this : RegisterEvent( "SUPER_ATTR_RECOIN_CONFIRM_OK" )
	this : RegisterEvent("ADJEST_UI_POS")
	this : RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function ShenqiSJ_OnLoad()
	g_ShenqiSJ_Frame_UnifiedPosition = ShenqiSJ_Frame:GetProperty("UnifiedPosition")
	ShenqiSJ_Reset()
end

--=========================================================
--ÊÂ¼şÏìÓ¦
--=========================================================
function ShenqiSJ_OnEvent( event )

	if event == "UI_COMMAND" and tonumber(arg0) == 920160815 then
		local bIsOpen = Get_XParam_INT(0)
		local targetId = Get_XParam_INT(1)
		
		if 0 == bIsOpen then
			-- ¹Ø±Õ½çÃæ
			ShenqiSJ_Close()
			return
		end
		
		ObjCaredID = DataPool : GetNPCIDByServerID( targetId )
		if ObjCaredID == -1 then
			--PushDebugMessage("server´«¹ıÀ´µÄÊı¾İÓĞÎÊÌâ¡£")
			return
		end
		g_nObjCaredID = targetId
		BeginCareObject_ShenqiSJ()
		ShenqiSJ_Reset()
		ShenqiSJ_MoneyUpdate()
		this : Show()

	elseif event == "MONEY_CHANGE_EX" or event == "MONEYJZ_CHANGE_EX" then
		ShenqiSJ_MoneyUpdate()

	elseif event == "OBJECT_CARED_EVENT" then
		if( tonumber(arg0) ~= ObjCaredID ) then
			return
		end
		if( arg1 == "distance" and tonumber( arg2 ) > MAX_OBJ_DISTANCE or arg1=="destroy" ) then
			ShenqiSJ_Close()
		end

	elseif event == "PACKAGE_ITEM_CHANGED" then
		if( arg0~= nil and -1 == tonumber(arg0)) then
			return
		end

		if tonumber(arg0) == g_nItemPos then
			if( this:IsVisible() ) then
				ShenqiSJ_Reset()
			end
		end
	
	-- ÓÒ¼üÎïÆ·»òÕßÍÏ×§µÄÏûÏ¢
	elseif event == "UPDATE_SHENQI_LEVEL_UP" then
		if arg0 ~= nil then
			ShenqiSJ_Reset()
			ShenqiSJ_Update( arg0 )
		end

	-- ¶ş´ÎÈ·ÈÏ¿òÈ·ÈÏ 86¼¶ÉñÆ÷¶ş´ÎÈ·ÈÏ¿ò
	elseif event == "UI_COMMAND" and tonumber(arg0) == 2016092992 then
		g_nAcceptClickedNum = 1
		ShenqiSJ_Buttons_Clicked()
	
	-- ¶ş´ÎÈ·ÈÏ¿òÈ·ÈÏ 42¼¶ÉñÆ÷´ø¿ÌÃú¶ş´ÎÈ·ÈÏ¿ò
	elseif event == "UI_COMMAND" and tonumber(arg0) == 2016092993 then
		g_nAcceptClickedNum = 1
		ShenqiSJ_Buttons_Clicked()
	
	elseif (event == "ADJEST_UI_POS" ) then
		ShenqiSJ_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ShenqiSJ_Frame_On_ResetPos()
		
	end

end

--=========================================================
--È·¶¨°´Å¥
--=========================================================
function ShenqiSJ_Buttons_Clicked()
	
	--ÅĞ¶Ïµç»°ÃÜ±£ºÍ¶ş¼¶ÃÜÂë±£»¤
	--if CheckPhoneMibaoAndMinorPasswordForCYJ() ~= 1 then
	--	return
	--end
	
	-- ÅĞ¶ÏÊÇ·ñÎª°²È«Ê±¼ä
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{XSQSJ_160812_18}")
		return
	end
	
	-- ÅĞ¶ÏÊÇ·ñÒÑ¾­·ÅÈëÁËÉñÆ÷
	if -1 == g_nItemPos then
		PushDebugMessage("#{XSQSJ_160812_27}")
		return
	end
	
	-- ÅĞ¶ÏÎïÆ·ÊÇ·ñ¼ÓËø
	--if 1 == PlayerPackage : IsLock( g_nItemPos ) then
	--	PushDebugMessage("#{XSQSJ_160812_07}")
	--	return
	--end
	
	local nItemID = PlayerPackage : GetItemTableIndex( g_nItemPos )
	--	ÅĞ¶ÏÊÇ·ñÊÇÉñÆ÷
	if nItemID < EQUIP_SHENQI_BEGIN or nItemID > EQUIP_SHENQI_END then
		PushDebugMessage("#{XSQSJ_160812_08}")
		return
	end
	
	local strContext, nIndex = ShenqiSJ_Level:GetCurrentSelect()
	if nIndex < 0 then
		PushDebugMessage("C¤p møc tiêu không hşp l®")
		return
	end 
	
	local nDesLevel = tonumber(strContext)
	if -1 == nDesLevel then
		PushDebugMessage("C¤p møc tiêu không hşp l®")
		return
	end
	
	-- ÅĞ¶ÏÉñÆ÷ÊÇ·ñĞ¡ÓÚ92¼¶
	local nEquipLevel = tonumber(LifeAbility : Get_Equip_Level(g_nItemPos))
	if nEquipLevel >= 92 then
		PushDebugMessage("#{XSQSJ_160812_09}")
		return
	end
	
	-- ÅĞ¶Ï¾ÉÉñÆ÷ÊÇ·ñÔÚÉñÆ÷Éı¼¶±íÀï
	local bRet, nShenqiLevel, nCostMoney, nCostItemID, nCostItemNum = ShenqiUpgrade : GetShenqiLevelUpInfo(nItemID, nDesLevel)
	if 0 == bRet or nil == bRet then
		PushDebugMessage("S¯ li®u tång c¤p Th¥n Khí b¸ l²i, không th¬ thång c¤p tin tÑc")
		return
	end
	
	-- ÉñÆ÷µÈ¼¶ÅäÖÃ´íÎó
	if nEquipLevel ~= nShenqiLevel then
		PushDebugMessage("S¯ li®u tång c¤p Th¥n Khí b¸ l²i, c¤p Th¥n Khí không th¯ng nh¤t")
		return
	end
	
	-- ÏÖÓĞÉñÆ÷µÈ¼¶´óÓÚµÈÓÚÄ¿±êÉñÆ÷µÈ¼¶£¬²ß»®Åä±í´íÎó
	if nShenqiLevel >= nDesLevel then
		PushDebugMessage("S¯ li®u tång c¤p Th¥n Khí b¸ l²i, c¤p møc tiêu th¤p h½n c¤p ban ğ¥u")
		return
	end
	
	-- ÅĞ¶ÏÉñÆ÷ÊÇ·ñÍ¨Áé
	-- ¹ØÓÚÍ¨Áé£¬Í¨ÁéÇ°ÉñÆ÷Æ·ÖÊÎª5»òÕß6¶ÔÓ¦5¡¢6ĞÇ£¨Î´Á¶»ê5ĞÇ£¬Á¶»ê6ĞÇ£©£¬Í¨ÁéºóÎª7ĞÇ0½× Æ·ÖÊ±äÎª70¿ªÊ¼
	--local nByQual = tonumber(PlayerPackage:GetSuperWeaponQual(g_nItemPos))
	--if nByQual > 6 then
	--	PushDebugMessage("#{XSQSJ_160812_19}")
	--	return
	--end
	
	-- ÅĞ¶Ï¶ÔÓ¦µÄÉñ·ûÊÇ·ñ¹»
	local nHaveNum = PlayerPackage:CountAvailableItemByIDTable(nCostItemID)
	if nHaveNum < nCostItemNum then
		local strItemName = PlayerPackage:GetItemName(nCostItemID)
		local strMsg = ScriptGlobal_Format("#{XSQSJ_160812_20}", strItemName)
		PushDebugMessage(strMsg)
		return
	end
	
	-- ÅĞ¶ÏÇ®ÊÇ·ñ¹»ÓÃ
	local nHaveMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	if nCostMoney > nHaveMoney then
		PushDebugMessage("#{XSQSJ_160812_21}")
		return
	end
	
	-- µ÷ÓÃ·şÎñÆ÷½Å±¾
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnShenqiLevelUp" )
		Set_XSCRIPT_ScriptID( 500506 )
		Set_XSCRIPT_Parameter( 0, g_nItemPos )
		Set_XSCRIPT_Parameter( 1, nDesLevel )
		Set_XSCRIPT_Parameter( 2, g_nAcceptClickedNum )
		Set_XSCRIPT_ParamCount( 3 )
	Send_XSCRIPT()
end

--=========================================================
--Ñ¡ÔñÄ¿±êÉñÆ÷µÈ¼¶
--=========================================================
function ShenqiSJ_SelectLevel()
	if 0 == g_bInputed then
		--PushDebugMessage("#{XSQSJ_160812_19}")
		return
	end
	ShenqiSJ_Update( g_nItemPos )
end

--=========================================================
--Ñ¡ÔñÄ¿±êÉñÆ÷µÈ¼¶
--=========================================================
function ShenqiSJ_SelectLevelClick()
	if 0 == g_bInputed then
		PushDebugMessage("#{XSQSJ_160812_19}")
		return
	end
end

--=========================================================
--¸üĞÂ½çÃæ
--=========================================================
function ShenqiSJ_Update( nPacketPos )

	local nBagIndex = tonumber( nPacketPos )
	
	if -1 == nBagIndex then
		return
	end
	
	local theAction = EnumAction( nBagIndex, "packageitem" )

	if 0 == theAction : GetID() then
		return
	end
	
	-- »ñÈ¡ÎïÆ·ID
	local nItemID = PlayerPackage : GetItemTableIndex( nBagIndex )
	if nItemID <= 0 then
		PushDebugMessage("Thao tác không hşp l®")
		return
	end
	
	-- ÅĞ¶ÏÎïÆ·ÊÇ·ñ¼ÓËø
	--if 1 == PlayerPackage : IsLock( nBagIndex ) then
	--	PushDebugMessage("#{XSQSJ_160812_07}")
	--	return
	--end
	
	--	ÅĞ¶ÏÊÇ·ñÊÇÉñÆ÷
	if nItemID < EQUIP_SHENQI_BEGIN or nItemID > EQUIP_SHENQI_END then
		PushDebugMessage("#{XSQSJ_160812_08}")
		return
	end
	
	-- ÅĞ¶ÏÉñÆ÷ÊÇ·ñÍ¨Áé
	-- ¹ØÓÚÍ¨Áé£¬Í¨ÁéÇ°ÉñÆ÷Æ·ÖÊÎª5»òÕß6¶ÔÓ¦5¡¢6ĞÇ£¨Î´Á¶»ê5ĞÇ£¬Á¶»ê6ĞÇ£©£¬Í¨ÁéºóÎª7ĞÇ0½× Æ·ÖÊ±äÎª70¿ªÊ¼
	--local nByQual = tonumber(PlayerPackage:GetSuperWeaponQual(nBagIndex))
	--if nByQual > 6 then
		--PushDebugMessage("#{XSQSJ_160812_19}")
		--return
	--end
	
	-- ÅĞ¶ÏÉñÆ÷ÊÇ·ñĞ¡ÓÚ92¼¶
	local nEquipLevel = tonumber(LifeAbility : Get_Equip_Level(nBagIndex))
	if nEquipLevel >= 92 then
		PushDebugMessage("#{XSQSJ_160812_09}")
		return
	end
	
	-- Ìî³äÄ¿±êlevelÏÂÀ­¿ò
	if 1 == g_bIsReset then
		ShenqiSJ_Level:ResetList()
		
		if 86 == nEquipLevel then
			-- 86¼¶ÉñÆ÷Ö»ÄÜÉı¼¶³ÉÎª96¼¶
			ShenqiSJ_Level:AddTextItem(96, 0)
			ShenqiSJ_Level:SetCurrentSelect(0)
		else
			local nCount = 0 
			for i = 1, table.getn( g_DesLevelTable ) do
				if g_DesLevelTable[i] > nEquipLevel then
					ShenqiSJ_Level:AddTextItem(g_DesLevelTable[i], nCount)
					nCount = nCount + 1 
				end
			end
			if nCount > 0 then
				ShenqiSJ_Level:SetCurrentSelect(0)
			end
		end
			
		g_bIsReset = 0
	end
	
	local strContext, nIndex = ShenqiSJ_Level:GetCurrentSelect()
	if nIndex < 0 then
		return
	end
	local nDesLevel = tonumber(strContext)
	if -1 == nDesLevel then
		return
	end
	
	-- ÅĞ¶Ï¾ÉÉñÆ÷ÊÇ·ñÔÚÉñÆ÷Éı¼¶±íÀï
	local bRet, nShenqiLevel, nCostMoney, nCostItemID, nCostItemNum = ShenqiUpgrade : GetShenqiLevelUpInfo(nItemID, nDesLevel)
	if 0 == bRet or nil == bRet then
		ShenqiSJ_Reset()
		PushDebugMessage("S¯ li®u tång c¤p Th¥n Khí b¸ l²i, không th¬ thång c¤p tin tÑc")
		return
	end
	
	-- ÉñÆ÷µÈ¼¶ÅäÖÃ´íÎó
	if nEquipLevel ~= nShenqiLevel then
		ShenqiSJ_Reset()
		PushDebugMessage("S¯ li®u tång c¤p Th¥n Khí b¸ l²i, c¤p Th¥n Khí không th¯ng nh¤t")
		return
	end
	
	-- ÏÖÓĞÉñÆ÷µÈ¼¶´óÓÚµÈÓÚÄ¿±êÉñÆ÷µÈ¼¶£¬²ß»®Åä±í´íÎó
	if nShenqiLevel >= nDesLevel then
		ShenqiSJ_Reset()
		PushDebugMessage("S¯ li®u tång c¤p Th¥n Khí b¸ l²i, c¤p møc tiêu th¤p h½n c¤p ban ğ¥u")
		return
	end

	-- ¸ü»»ActionButtonËø¶¨µÄ±³°ü¸ñ
	if g_nItemPos ~= -1 then
		LifeAbility : Lock_Packet_Item( g_nItemPos, 0 )
	end
	LifeAbility : Lock_Packet_Item( nBagIndex, 1 )
	g_nItemPos = nBagIndex
	
	-- ÉèÖÃÍ¼±ê
	ShenqiSJ_Wuqi_Button : SetActionItem( theAction : GetID() )
	
	-- ÉèÖÃĞèÒªµÄ½ğÇ®
	ShenqiSJ_Spend_DemandMoney : SetProperty( "MoneyNumber", tostring( nCostMoney ) )
	
	-- ÉèÖÃĞèÒªµÄÎïÆ·
	--local strItemName = PlayerPackage:GetItemName(nCostItemID)
	--local strMsg = ScriptGlobal_Format("#{XSQSJ_160812_15}", strItemName, nCostItemNum)
	--ShenqiSJ_MaterialNeed:SetText(strMsg)
	
	-- ÉèÖÃÓµÓĞµÄÎïÆ·
	-- Î´Ëø¶¨ÎïÆ·µÄÊıÁ¿
	--local nHaveNum = PlayerPackage:CountAvailableItemByIDTable(nCostItemID)
	--if nHaveNum < nCostItemNum then
	--	strMsg = ScriptGlobal_Format("#{XSQSJ_160812_14}", strItemName, nHaveNum)
	--else
	--	strMsg = ScriptGlobal_Format("#{XSQSJ_160812_15}", strItemName, nHaveNum)
	--end
	--ShenqiSJ_Material:SetText(strMsg)
	
	-- ÉèÖÃĞèÒª²ÄÁÏµÄactionbutton
	local theAction = DataPool:CreateActionItemForShow(nCostItemID, 1)
	if nil ~= theAction and nil ~= theAction:GetID() and 0 ~= theAction:GetID() then
		ShenqiSJ_Shenfu_Button:SetActionItem(theAction:GetID())
	end
	
	-- ÉèÖÃÓµÓĞ²ÄÁÏÊıÁ¿
	local nHaveNum = PlayerPackage:CountAvailableItemByIDTable(nCostItemID)
	if nil ~= nHaveNum then
		strMsg = ScriptGlobal_Format("#{XSQSJ_160812_38}", nHaveNum)
		ShenqiSJ_Shenfu_Num:SetText(strMsg)
	end

	-- ÉèÖÃĞèÒª²ÄÁÏµÄÊıÁ¿
	if nil ~= nCostItemNum then
		ShenqiSJ_ShenfuNeed_Num:SetText(tostring( nCostItemNum ))
	end
	
	-- ÉèÖÃÈ·¶¨´ÎÊı
	g_nAcceptClickedNum = 0

	-- È¡ÏûÖÃ»Ò
	ShenqiSJ_OK:Enable()
	--ShenqiSJ_Level:Enable()
	g_bInputed = 1
end

--=========================================================
--ÖØÖÃ½çÃæ
--=========================================================
function ShenqiSJ_Reset()
	g_nAcceptClickedNum =0
	g_bIsReset = 1
	
	ShenqiSJ_Level:ResetList()
	ShenqiSJ_Level:AddTextItem("", 0)
	ShenqiSJ_Level:SetCurrentSelect(0)
	--ShenqiSJ_Level:Disable()
	g_bInputed = 0
	
	-- ¾ÉÉè¼ÆÈ¥³ı ²ÄÁÏ
	--ShenqiSJ_MaterialNeed:SetText("")
	--ShenqiSJ_Material:SetText("")
	
	-- ËùĞè½ğÇ®Çå0
	ShenqiSJ_Spend_DemandMoney : SetProperty( "MoneyNumber", tostring( 0 ) )
	
	-- ĞèÒª²ÄÁÏµÄÍ¼±êºÍÓµÓĞ¡¢ĞèÇóÊıÁ¿Çå¿Õ
	ShenqiSJ_Shenfu_Button : SetActionItem(-1)
	ShenqiSJ_Shenfu_Num : SetText("")
	ShenqiSJ_ShenfuNeed_Num : SetText("")
	
	ShenqiSJ_OK:Disable()
	
	if -1 ~= g_nItemPos then
		ShenqiSJ_Wuqi_Button:SetActionItem(-1)
		LifeAbility:Lock_Packet_Item(g_nItemPos, 0)
		g_nItemPos = -1
	end
end

--=========================================================
--¹Ø±Õ
--=========================================================
function ShenqiSJ_Close()
	this : Hide()
	StopCareObject_ShenqiSJ()
	ShenqiSJ_Reset()
end

--=========================================================
--½çÃæÒş²Ø
--=========================================================
function ShenqiSJ_OnHiden()
	StopCareObject_ShenqiSJ()
	ShenqiSJ_Reset()
end

--=========================================================
--¿ªÊ¼¹ØĞÄNPC£¬
--ÔÚ¿ªÊ¼¹ØĞÄÖ®Ç°ĞèÒªÏÈÈ·¶¨Õâ¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓĞ¡°¹ØĞÄ¡±µÄNPC£¬
--Èç¹ûÓĞµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓĞµÄ¡°¹ØĞÄ¡±
--=========================================================
function BeginCareObject_ShenqiSJ()
	this : CareObject( ObjCaredID, 1, "ShenqiSJ" )
end

--=========================================================
--Í£Ö¹¶ÔÄ³NPCµÄ¹ØĞÄ
--=========================================================
function StopCareObject_ShenqiSJ()
	this : CareObject( ObjCaredID, 0, "ShenqiSJ" )
end

--ÓÒ¼üµã»÷È¡Ïû
function ShenqiSJ_Item_cancel()
	if( this:IsVisible() ) then
		ShenqiSJ_Reset()
	end
end

function ShenqiSJ_MoneyUpdate()
		ShenqiSJ_SelfMoney : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY")) )
		ShenqiSJ_SelfJiaozi : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )
end

function ShenqiSJ_Frame_On_ResetPos()
  ShenqiSJ_Frame:SetProperty("UnifiedPosition", g_ShenqiSJ_Frame_UnifiedPosition)
end

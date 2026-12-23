-- Normalize numeric event arguments before the native purchase function checks their Lua types.
if TLBB_NativeConvenientBuyItem == nil then TLBB_NativeConvenientBuyItem = ConvenientBuyItem end
function ConvenientBuyItem(kind,currency,price,index,serial,unique,count)
    kind=tonumber(kind); currency=tonumber(currency); price=tonumber(price)
    index=tonumber(index); serial=tonumber(serial); unique=tonumber(unique)
    count=tonumber(count) or 1
    if kind == nil or currency == nil or price == nil or index == nil or serial == nil or unique == nil or count < 1 then return 0 end
    return TLBB_NativeConvenientBuyItem(kind,currency,price,index,serial,unique,count)
end
--Create By Vega
local g_FrameInfo = -1				--?????????
local g_FrameInfoEx = -1				--?????????
local FrameInfoList = {
	YBMARKET_UP_ITEM_COMFIRM 			= 1,			--????????
	YBMARKET_UP_PET_COMFIRM 			= 2,			--????????
	YBMARKET_BUY_COMFIRM 				= 3,			--???????
	YBMARKET_TAKE_BACK_COMFIRM 			= 4,			--????
	SELL_ITEM_CONFIRM					= 5,			--zhanglei ????????
	QUICKUP_PET_CONFIRM					= 6,			--??????????
	PET_HUANTONT_CONFIRM				= 7,			--???????? add:lby2015
	PET_LINGXING_CONFIRM 				= 8,	--???????? add:lby2015 
	CONVENIENT_BUY_CONFIRM				= 9, 	--?????????
	BILLINGAWARD_CONFIRM = 10,		--Billing????????
	MATERIALCOMPOUND_CONFIRM = 11,		--????????
	WHWG_GRADEUP_CONFIRM = 12,			--??????
	DRESSPAINT_BINDITEM_CONFIRM = 13,	--????????????
	XIARIDAKA_CONFIRM = 14, --????
	NEW_DAKONG_CONFIRM						= 19,			--???
	NEW_XIANGQIAN_CONFIRM					= 20,			--???
	NEW_ZHAICHU_CONFIRM						= 21,			--???
	EQUIP_TEMPER_QUERENCONFIRM = 22,--????????
	DARK_SKILL_RECOIN_CONFIRM = 38, 	-- ??????????
	SUPER_ATTR_RECOIN_CONFIRM =40,		-- ????????
	WUHUN_SKILL_RECOIN_CONFIRM = 44, 	-- ???????????
	DOUBLE_SECKILL_CONFIRM	= 48,
	YBMARKET_CONFIRM_MULTIBUY	= 49,			--????????????
	SECKILL_GIVEUP_CONFIRM = 79, --??????
	DRESS_TRANSFER_BIND_CONFIRM = 90,
	DRESS_TRANSFER_BUYITEM_CONFIRM = 91,
	CONFIRM_IMMIGRATION  = 94,				 -- ??
	CONFIRM_CANCEL_IMMIGRATION  = 95,				 -- ????
	PETSOUL_EXCHANGE_CONFIRM = 96,
	PETSOUL_XISHUXING_CONFIRM = 97,
	PETSOUL_FUSION_CONFIRMBIND = 98, --???? ????
	PETSOUL_BLOODLEVELUP_CONFIRM = 99, --???? ??
	PETSOUL_XISHUXING_CONFIRMPERFECT = 100,
	PETSOUL_XISHUXING_CHANGECONFIRM = 101,
	PETSOUL_XISHUXING_CONFIRMBIND = 102,
	PETSOUL_LEVELUP_CONFIRM = 103,
	PETSOUL_BLOODLEVELUP_BINDCONFIRM = 104,
	PETSKILL_LEVELUP_CONFIRM = 114, --??????????
	APPLY_SNAKING_NUM_SECOND_CONFIRM = 153, --????????
	LILIANMISSION23_CONFIRM = 154, --???????? ??3 ??????
	DWLEVELUP_BINDCONFIRM = 155,
	DW_CONSUMESURE_EQUIPDWLEVELUP = 156,
	PRIZE_WAITING = 158,
	QINGQIU_BUYCONFIRM = 159, 
	WEEKLYSHOP_BUYCONFIRM = 163,
	XUYUANCHI_ITEM = 164,--2022??? ??? ????
	GONGCANJIAWEI_CONFIRM = 165,--????
	GONGCANJIAWEI_CONFIRMSUBMIT = 166,
	DELETE_COMBOBOOK_CONFIRM = 167,			--??????????
	ZHENGYUAN_CUIJIE_CONFIRM  = 168,	--???? ????
	ZHENGYUAN_CUIJIE_CONFIRM_ALL  = 169,	--?????? ????
	ZHENGYUAN_AUTO_RONGLIAN  = 170,   --????????
	ZHENGYUAN_AUTO_RONGLIAN_QR  = 171,   --????????????
	ZHENGYUAN_CUIJIE_CONFIRM_PARCKET  = 172,	--?????????? ????
	SHENDING_RESET_CONFIRM  = 173,	--???? ????? ????
}
--xác nh§n khuông hoãn t°n lßþng biªn ð±i, dùng cho ði¬m ðánh xác ð¸nh cùng hüy bö khi làm xØ lý, t×ng lßþng biªn ð±i ý nghîa, cån cÑ m£t biên khác nhau các không gi¯ng nhau, xin ngß¶i sØ døng dùng ðªn lúc ðó chính mình chú thích
local g_FrameVar = {
	[1] = 0,
	[2] = 0,
	[3] = 0,
	[4] = 0,
	[5] = 0,
	[6] = 0,
	[7] = 0,
	[8] = 0,
}
function WuhunQuest_PreLoad()
	this:RegisterEvent("GAME_NOTIFY_INFO_OK");
	this:RegisterEvent("GAME_NOTIFY_INFO_CLOSE");
	this:RegisterEvent("GAME_NOTIFY_INFO_YESNO");
	this:RegisterEvent("UI_COMMAND");

	this:RegisterEvent("DARK_SKILL_RECOIN_CONFIRM")
	this:RegisterEvent("SUPER_ATTR_RECOIN_CONFIRM")
	this:RegisterEvent("WUHUN_SKILL_RECOIN_CONFIRM")

	this:RegisterEvent("YBMARKET_UP_ITEM_COMFIRM")
	this:RegisterEvent("YBMARKET_UP_PET_COMFIRM")
	this:RegisterEvent("YBMARKET_BUY_COMFIRM")
	this:RegisterEvent("YBMARKET_TAKE_BACK_COMFIRM")
	this:RegisterEvent("YBMARKET_CONFIRM_MULTIBUY")
		
	this:RegisterEvent("PLAYER_LEAVE_WORLD")

	this:RegisterEvent("ZHOUCHANG_BUY_ITEM_CONFIRM") 
	this:RegisterEvent("SELL_ITEM_CONFIRM") 
	this:RegisterEvent("QUICKUP_PET_CONFIRM")
	this:RegisterEvent("BILLINGAWARD_CONFIRM");
	this:RegisterEvent("SECKILL_GIVEUP_CONFIRM")
	this:RegisterEvent("DOUBLE_SECKILL_CONFIRM")
	this:RegisterEvent("WHWG_GRADEUP_CONFIRM")
	this:RegisterEvent("PETSOUL_EXCHANGE_CONFIRM")
	this:RegisterEvent("PETSOUL_XISHUXING_CONFIRM")
	this:RegisterEvent("PETSOUL_XISHUXING_CHANGECONFIRM")
	this:RegisterEvent("DRESS_TRANSFER_BIND_CONFIRM")
	this:RegisterEvent("DRESS_TRANSFER_BUYITEM_CONFIRM")
	this:RegisterEvent("APPLY_SNAKING_NUM_SECOND_CONFIRM")
	this:RegisterEvent("BINDSURE_EQUIPDWLEVELUP")
	this:RegisterEvent("CONSUMESURE_EQUIPDWLEVELUP")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	
	this:RegisterEvent("QINGQIU_BUY_ITEM_CONFIRM") 
end

function WuhunQuest_OnLoad()
	WuhunQuest_Frame_sub:SetProperty("AlwaysOnTop", "True");
end

function WuhunQuestUpdateRect()
	local nWidth, nHeight = WuhunQuest_InfoWindow:GetWindowSize();
	local nTitleHeight = 23;
	local nBottomHeight = 25;
	nWindowHeight = nTitleHeight + nBottomHeight + nHeight;
	WuhunQuest_Frame_sub:SetProperty( "AbsoluteHeight", tostring( nWindowHeight ) );
end

-- OnEvent
function WuhunQuest_OnEvent(event)
	if event == "PLAYER_LEAVE_WORLD" then	
		if g_FrameInfo == FrameInfoList.LILIANMISSION23_CONFIRM then--???????? ??3 ??????
			if this:IsVisible() then
				this:Hide()
			end
		end
		return
	end
	--******************************
	--ð« ngh¸: XØ lý khác nhau event, xin · ð÷c ra tham s¯ sau, s¨ ån kh¾p chính mình viªt · mµt cái hàm s¯ nµi
	--nhß v§y có th¬ t§n khä nång khiªn OnEventhàm s¯ có th¬ ng¡n g÷n mµt ít không ðªn mÑc gi¯ng MessageBoxm£t biên l¤y mµt
	--chú ý: Nh¤t ð¸nh phäi trß¾c s¨ tham s¯ ð÷c ði ra m¾i truy«n cho chính mình viªt hàm s¯
	--tham khäo: Event =="YBMARKET_UP_ITEM_COMFIRM"
	--*******************************
	if ( event == "GAME_NOTIFY_INFO_OK" ) then
		local str = arg0
		WuhunQuest_Open_Window_OK(str)		--????????????????????????????????
	elseif ( event == "GAME_NOTIFY_INFO_CLOSE") then
		local str = arg0
		WuhunQuest_Open_Window_CLOSE(str)
	elseif ( event == "GAME_NOTIFY_INFO_YESNO") then
		local str = arg0
		WuhunQuest_Open_Window_YESNO(str)
	elseif ( event == "YBMARKET_UP_ITEM_COMFIRM" ) then
		local nIndex = tonumber(arg0)
		local nPrice = tonumber(arg1)
		WuhunQuest_Open_Window_YBM_UpItem(nIndex , nPrice)
	elseif ( event == "YBMARKET_UP_PET_COMFIRM" ) then
		local nIndex = tonumber(arg0)
		local nPrice = tonumber(arg1)
		WuhunQuest_Open_Window_YBM_UpPet(nIndex , nPrice)
	elseif ( event == "YBMARKET_BUY_COMFIRM" ) then
		local nType = tonumber(arg0)
		local nIndex =tonumber(arg1)
		local nPrice = tonumber(arg2)
		WuhunQuest_Open_Window_YBM_Buy(nType ,nIndex ,nPrice)
	elseif ( event == "YBMARKET_CONFIRM_MULTIBUY" ) then
		WuhunQuest_Open_Window_YBM_MultiBuy(arg0, arg1, arg2, arg3)
	elseif ( event == "YBMARKET_TAKE_BACK_COMFIRM" ) then
		local nType = tonumber(arg0)
		local nIndex = tonumber(arg1)
		WuhunQuest_Open_Window_YBM_TakeBack(nType , nIndex)
	elseif ( event == "SELL_ITEM_CONFIRM" ) then
		local nItemPos = tonumber(arg0)
		local opType = tonumber(arg1)
		if opType == 1 then
			WuhunQuest_Open_Window_SellItemConfirm(nItemPos);
		elseif opType == 2 or opType == 3 then
			local equipQual = tonumber(arg2)
			if nil ~= equipQual then
				WuhunQuest_Open_Window_SellItemConfirmQ8(nItemPos,equipQual,opType);
			end
		end
	elseif event == "DARK_SKILL_RECOIN_CONFIRM" then
		local npocketIndex = tonumber(arg0);
		local keepopen = tonumber(arg1);
		WuhunQuest_DarkSkill_confirm(npocketIndex,keepopen)
	elseif event == "SUPER_ATTR_RECOIN_CONFIRM" then
		local npocketIndex = tonumber(arg0);
		local keepopen = tonumber(arg1);
		WuhunQuest_Super_ATTR_confirm(npocketIndex,keepopen)
	elseif event == "WUHUN_SKILL_RECOIN_CONFIRM" then
		local npocketIndex = tonumber(arg0);
		local keepopen = tonumber(arg1);
		WuhunQuest_WuhunSkill_confirm(npocketIndex,keepopen)
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 2015101414 ) then  --add:lby2015??
		local strMsg = Get_XParam_STR(0);
		local notify = Get_XParam_INT(0);
		local nType = Get_XParam_INT(1);
		local nCurrencyUnit = Get_XParam_INT(2);
		local nPrice = Get_XParam_INT(3);
		local nItemIndex = Get_XParam_INT(4);
		local nSerialNum = Get_XParam_INT(5);
		local nUniqueID = Get_XParam_INT(6);
		if notify == 1 then
			WuhunQuest_Open_Window_HuantongConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID );
		else
			ConvenientBuyItem(nType,nCurrencyUnit,nPrice,nItemIndex,nSerialNum,nUniqueID );
		end
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 2015101514 ) then  --add:lby2015??
		local strMsg = Get_XParam_STR(0);
		local notify = Get_XParam_INT(0);
		local nType = Get_XParam_INT(1);
		local nCurrencyUnit = Get_XParam_INT(2);
		local nPrice = Get_XParam_INT(3);
		local nItemIndex = Get_XParam_INT(4);
		local nSerialNum = Get_XParam_INT(5);
		local nUniqueID = Get_XParam_INT(6);
		if notify == 1 then
			WuhunQuest_Open_Window_LingxingConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID );
		else
			ConvenientBuyItem(nType,nCurrencyUnit,nPrice,nItemIndex,nSerialNum,nUniqueID );
		end
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 20120222 ) then
		local strMsg = Get_XParam_STR(0);
		local nType = Get_XParam_INT(0);
		local nCurrencyUnit = Get_XParam_INT(1);
		local nPrice = Get_XParam_INT(2);
		local nItemIndex = Get_XParam_INT(3);
		local nSerialNum = Get_XParam_INT(4);
		local nScriptID = Get_XParam_INT(5);
		local nYuanbaoPay = Get_XParam_INT(6);
		local nUniqueID = Get_XParam_INT(7);
		local nBuyCount = Get_XParam_INT(8);
		
		if nBuyCount == nil or nBuyCount < 1 then
			nBuyCount = 1
		end
		if nYuanbaoPay == nil or nYuanbaoPay ~= 1 then
			ConvenientBuyItem(nType,nCurrencyUnit,nPrice,nItemIndex,nSerialNum,nUniqueID, nBuyCount )
		else
			WuhunQuest_Open_Window_ConvenintBuyConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID, nScriptID, nBuyCount );
		end

	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 2013060604 ) then
		local strMsg = Get_XParam_STR(0);
		local notify = Get_XParam_INT(0);
		local nType = Get_XParam_INT(1);
		local nCurrencyUnit = Get_XParam_INT(2);
		local nPrice = Get_XParam_INT(3);
		local nItemIndex = Get_XParam_INT(4);
		local nSerialNum = Get_XParam_INT(5);
		local nUniqueID = Get_XParam_INT(6);

		-- !!!reloadscript =WuhunQuest
		-- PushDebugMessage("WuhunQuest:"..tonumber(arg0))

		if notify == 1 then
			WuhunQuest_Open_Window_DakongConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID );
		else
			ConvenientBuyItem(nType,nCurrencyUnit,nPrice,nItemIndex,nSerialNum,nUniqueID );
			g_StilettoEx_Material_Buy = 1
		end
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 201121258 ) then
		if arg1 == "PETSKILLLEVELUP_CONFIRM" then
			local hid = tonumber(arg2);
			local lid = tonumber(arg3);
			local selectskill = tonumber(arg4);
			local selectgood = tonumber(arg5);
			local skillID = tonumber(arg6);
			local HighestSkillID = tonumber(arg7);
			local WantHighestYB = tonumber(arg8);
			WuhunQuest_Open_Window_PetSkillLevelupConfirm(hid,lid,selectskill,selectgood,skillID,HighestSkillID,WantHighestYB);
			return
		end
		
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 2013060605 ) then

		local strMsg = Get_XParam_STR(0);
		local notify = Get_XParam_INT(0);
		local nType = Get_XParam_INT(1);
		local nCurrencyUnit = Get_XParam_INT(2);
		local nPrice = Get_XParam_INT(3);
		local nItemIndex = Get_XParam_INT(4);
		local nSerialNum = Get_XParam_INT(5);
		local nUniqueID = Get_XParam_INT(6);
		if notify == 1 then
			WuhunQuest_Open_Window_XiangqianConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID );
		else
			ConvenientBuyItem(nType,nCurrencyUnit,nPrice,nItemIndex,nSerialNum,nUniqueID );
			g_EnchaseEx_Material_Buy = 1
		end

	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 2013060606 ) then
		local strMsg = Get_XParam_STR(0);
		local notify = Get_XParam_INT(0);
		local nType = Get_XParam_INT(1);
		local nCurrencyUnit = Get_XParam_INT(2);
		local nPrice = Get_XParam_INT(3);
		local nItemIndex = Get_XParam_INT(4);
		local nSerialNum = Get_XParam_INT(5);
		local nUniqueID = Get_XParam_INT(6);
		if notify == 1 then
			WuhunQuest_Open_Window_ZhaichuConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID );
		else
			ConvenientBuyItem(nType,nCurrencyUnit,nPrice,nItemIndex,nSerialNum,nUniqueID );
			g_SplitGemEx_Material_Buy = 1
		end

	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 20140917 ) then  
		local strMsg = Get_XParam_STR(0);
		local targetId = Get_XParam_INT(0);
		local standardStuff = Get_XParam_INT(1);

		WuhunQuest_MaterialCompound_Confirm( strMsg, targetId, standardStuff  )
		
	elseif ( event == "QUICKUP_PET_CONFIRM") then
		 local nType = tonumber(arg0); 			--1????2????3?????4????
		 local nCurData --= tonumber(arg1); 	--???????????????
		 if nType == 4 then
		 	 nCurData = tostring(arg1);
		 else
		 	 nCurData = tonumber(arg1);
		 end
		 local nPrice = tonumber(arg2);			--???
		 local nUplimit = tonumber(arg3);		--?????
		 local strMsg = tostring(arg4); 		--????
		 WuhunQuest_QuickUpPet_Confirm(nType,nCurData,nPrice,nUplimit,strMsg);
	elseif (event == "BILLINGAWARD_CONFIRM") then
		local nIndex = tonumber(arg0);
		if nIndex == -1 then
			this:Hide();
		else
			local strText = tostring(arg1)
			WuhunQuest_BillingAward_Confirm( strText, nIndex )
		end
		return
	elseif event == "SECKILL_GIVEUP_CONFIRM" then
		WuhunQuest_SeckillGiveUp_confirm()
	elseif event == "DOUBLE_SECKILL_CONFIRM" then
		local BossIndex = tonumber(arg0)
		local isYuanBao = tonumber(arg1)
		local needYuanBao = tonumber(arg2)
		local needItemID = tonumber(arg3)
		local needItemNum = tonumber(arg4)
		local isMoneySweep = tonumber(arg5)
		WuhunQuest_DoubleSeckill_confirm(BossIndex, isYuanBao, needYuanBao, needItemID, needItemNum,isMoneySweep)
	elseif (event == "WHWG_GRADEUP_CONFIRM") then
		WuhunQuest_WHWGGradeUp_confirm(tonumber(arg0),tostring(arg1))
	elseif (event == "APPLY_SNAKING_NUM_SECOND_CONFIRM") then
		local targetId = tonumber(arg0)
		g_FrameVar[1] = targetId
		--local strMsg = tostring(arg0)
		Apply_Snaking_Num_Second_Confirm()
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 20210315 ) then
		-- trang phøc m¯t nhuµm màu
		local strMsg = Get_XParam_STR(0)
		local nType = Get_XParam_INT(0)
		local nCurrencyUnit = Get_XParam_INT(1)
		local nPrice = Get_XParam_INT(2)
		local nItemIndex = Get_XParam_INT(3)
		local nSerialNum = Get_XParam_INT(4)
		local nScriptID = Get_XParam_INT(5)
		local nYuanbaoPay = Get_XParam_INT(6)
		local nUniqueID = Get_XParam_INT(7)

		if nYuanbaoPay == nil or nYuanbaoPay ~= 1 then
			ConvenientBuyItem(nType,nCurrencyUnit,nPrice,nItemIndex,nSerialNum,nUniqueID )
		else
			-- WuhunQuest_Open_Window_ConvenintBuyConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID, nScriptID, nBuyCount );

			-- n½i này không có s¯ lßþng thiªt trí, giúp tu thành cam ch¸u 1
			WuhunQuest_Open_Window_ConvenintBuyConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID, nScriptID, 1 );
		end
	elseif   event == "UI_COMMAND" and tonumber(arg0) == 83000121  then
		local nType = Get_XParam_INT(0)
		local nDressPos = Get_XParam_INT(1)
		local nParam = Get_XParam_INT(2)
		WuhunQuest_DressPaintBind_confirm(nType,nDressPos,nParam)
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 807012 ) then
		WuhunQuest_Clear_Var()
		
		g_FrameVar[1]  = Get_XParam_INT(0)
		g_FrameVar[2]  = Get_XParam_INT(1)
		g_FrameVar[3]  = Get_XParam_INT(2)
		local targetName = Get_XParam_STR(0);
		local targetServerName = Get_XParam_STR(1)	;		
		local msg =ScriptGlobal_Format( "#{FWQYM_160531_240}", targetName,targetServerName)
		WuhunQuest_InfoWindow:SetText( msg );	-- ????
		g_FrameInfo = FrameInfoList.CONFIRM_IMMIGRATION ;
		WuhunQuest_Button1:Show()
		WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
		WuhunQuest_Button2:Show()
		WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
		WuhunQuestUpdateRect();
		DataPool:SetCanUseHotKey(0)
		this:Show();
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 20160601 ) then
		WuhunQuest_Clear_Var()
		
		g_FrameVar[1]  = Get_XParam_INT(0)
		g_FrameVar[2]  = Get_XParam_INT(1)
		g_FrameVar[3]  = Get_XParam_INT(2)
		g_FrameVar[4]  = Get_XParam_INT(3)
		local targetName = Get_XParam_STR(0);
		local targetServerName = Get_XParam_STR(1)	;		
		local msg =ScriptGlobal_Format( "#{FWQYM_160601_252}", targetName,targetServerName)
		WuhunQuest_InfoWindow:SetText( msg );	-- ????
		g_FrameInfo = FrameInfoList.CONFIRM_CANCEL_IMMIGRATION ;
		WuhunQuest_Button1:Show()
		WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
		WuhunQuest_Button2:Show()
		WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
		WuhunQuestUpdateRect();
		DataPool:SetCanUseHotKey(0)
		this:Show();
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 2022913 ) then
		WuhunQuest_Clear_Var()
		
		g_FrameVar[1]  = Get_XParam_INT(0)
		g_FrameVar[2]  = Get_XParam_INT(1)
		g_FrameVar[3]  = Get_XParam_INT(2)
		g_FrameVar[4]  = Get_XParam_INT(3)
		local targetName = Get_XParam_STR(0);
		local targetServerName = Get_XParam_STR(1)	;		
		local msg =ScriptGlobal_Format( "#{FWQYM_160601_252}", targetName,targetServerName)
		WuhunQuest_InfoWindow:SetText( msg );	-- ????
		g_FrameInfo = FrameInfoList.CONFIRM_CANCEL_IMMIGRATION ;
		WuhunQuest_Button1:Show()
		WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
		WuhunQuest_Button2:Show()
		WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
		WuhunQuestUpdateRect();
		DataPool:SetCanUseHotKey(0)
		this:Show();
	elseif   event == "UI_COMMAND" and tonumber(arg0) == 80702702  then
		local targetId = Get_XParam_INT(0)
		local curCount = Get_XParam_INT(1)
		WuhunQuest_XiaRiDaKa_confirm(targetId,curCount)
	elseif event == "PETSOUL_EXCHANGE_CONFIRM" then
		WuhunQuest_PetSoul_Exchange_confirm(tonumber(arg0),tonumber(arg1),tonumber(arg2))
	elseif event == "PETSOUL_XISHUXING_CONFIRM" then
		WuhunQuest_PetSoul_Xishuxing_confirm(tonumber(arg0),tonumber(arg1))
	elseif event == "PETSOUL_XISHUXING_CHANGECONFIRM" then
		WuhunQuest_PetSoul_Xishuxing_change_confirm(tonumber(arg0))
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 80012707 ) then
		g_FrameVar[1] =Get_XParam_INT(0);
		g_FrameVar[2]= Get_XParam_INT(1);
		g_FrameVar[3]= Get_XParam_INT(2);
		g_FrameVar[4]= Get_XParam_INT(3);
		WuhunQuest_InfoWindow:SetText( "#{SHCX_20211229_48}" );	-- ????
		g_FrameInfo = FrameInfoList.PETSOUL_XISHUXING_CONFIRMPERFECT ;
		WuhunQuest_Button1:Show()
		WuhunQuest_Button1:SetText("#{SHCX_20211229_05}");  --??
		WuhunQuest_Button2:Show()
		WuhunQuest_Button2:SetText("#{SHCX_20211229_06}");  --??
		WuhunQuestUpdateRect();
		DataPool:SetCanUseHotKey(0)
		this:Show();
	elseif (event == "UI_COMMAND" and arg0 == "1000000044") then
		WuhunQuest_EquipTemper_QueRenConfirm(arg1,tonumber(arg2),tonumber(arg3))
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 80012709 ) then
		g_FrameVar[1] =Get_XParam_INT(0);
		g_FrameVar[2]= Get_XParam_INT(1);
		g_FrameVar[3]= Get_XParam_INT(2);
		g_FrameVar[4]= Get_XParam_INT(3);
		WuhunQuest_InfoWindow:SetText( "#{SHCX_20211229_51}" );	-- ????
		g_FrameInfo = FrameInfoList.PETSOUL_XISHUXING_CONFIRMBIND ;
		WuhunQuest_Button1:Show()
		WuhunQuest_Button1:SetText("#{SHCX_20211229_05}");  --??
		WuhunQuest_Button2:Show()
		WuhunQuest_Button2:SetText("#{SHCX_20211229_06}");  --??
		WuhunQuestUpdateRect();
		DataPool:SetCanUseHotKey(0)
		this:Show();
	elseif   event == "UI_COMMAND" and tonumber(arg0) == 80012714  then
		WuhunQuest_PetSoul_Fusion_ConfirmBind()
	elseif   event == "UI_COMMAND" and tonumber(arg0) == 80012711  then
		WuhunQuest_Clear_Var()
		g_FrameVar[1] = Get_XParam_INT(0) --targetId
		g_FrameVar[2] = Get_XParam_INT(1) --BagIndex
		WuhunQuest_PetSoulLevelUp_Confirm()
	elseif   event == "UI_COMMAND" and tonumber(arg0) == 80012712  then
		WuhunQuest_Clear_Var()
		local szText = Get_XParam_STR(0);
		WuhunQuest_PetSoul_BloodLevelUp_Confirm( szText )
	elseif   event == "UI_COMMAND" and tonumber(arg0) == 80012722  then
		WuhunQuest_Clear_Var()
		g_FrameVar[1] = Get_XParam_INT(0) --targetId
		g_FrameVar[2] = Get_XParam_INT(1) --BagIndex
		g_FrameVar[3] = Get_XParam_INT(2) --nMatBagPos
		g_FrameVar[4] = Get_XParam_INT(3) --bConfirm
		WuhunQuest_PetSoulBloodLevelUp_BindConfirm()		
	--võ ðÕo hai t¥ng l¸ch lãm nhi®m vø  nhi®m vø 3  mµt l¥n næa khiêu chiªn xác nh§n
	elseif   event == "UI_COMMAND" and tonumber(arg0) == 89320302  then
		WuhunQuest_LiLianMission23_Confirm()		
	elseif event == "UI_COMMAND" and tonumber(arg0) == 88889901 then
		local bShow = Get_XParam_INT(0)
		if bShow == 1 then --??
			WuhunQuest_PrizeWaiting()
			this:Show();
		else
			this:Hide();
		end
	elseif event == "ZHOUCHANG_BUY_ITEM_CONFIRM" then 
		WuhunQuest_WeeklyShopConfirm()
	elseif event == "DRESS_TRANSFER_BIND_CONFIRM" then
		WuhunQuest_Dress_Transfer_Bind_Confirm()
		return		
	elseif event == "QINGQIU_BUY_ITEM_CONFIRM" then 
		WuhunQuest_QingQiuShopConfirm()
	elseif event == "DRESS_TRANSFER_BUYITEM_CONFIRM" then
		local nUniqueID = tonumber(arg0)
		local nNeedItemNum = tonumber(arg1)
		local nBuyNum = tonumber(arg2)
		local nPrice = tonumber(arg3)
		local nBuyType = tonumber(arg4)
		local nCurrencyUnit = tonumber(arg5)
		local nItemIndex = tonumber(arg6)
		local nSerialNum = tonumber(arg7)
		local bBuyConfirm = tonumber(arg8)
				
		if bBuyConfirm == 1 then
			WuhunQuest_Dress_Transfer_BuyItem_Confirm(nUniqueID,nNeedItemNum,nBuyNum,nPrice,nBuyType,nCurrencyUnit,nItemIndex,nSerialNum)
		else
			ConvenientBulkBuyItem(nBuyType,nCurrencyUnit,nPrice,nItemIndex,nSerialNum,nUniqueID,nBuyNum)
		end
		
		return
	elseif (event=="HIDE_ON_SCENE_TRANSED") then
		if g_FrameInfo == FrameInfoList.DWLEVELUP_BINDCONFIRM or g_FrameInfo == FrameInfoList.DW_CONSUMESURE_EQUIPDWLEVELUP then
			this:Hide()
		end
	elseif (event=="BINDSURE_EQUIPDWLEVELUP" and tonumber(arg0)==0) then
		WuhunQuest_DWLevelUp_BindSure_Confirm()
		return
	elseif (event=="CONSUMESURE_EQUIPDWLEVELUP") then
		WuhunQuest_ConsumeSure_EquipDWLevelup(tonumber(arg0),tonumber(arg1),tonumber(arg2),tonumber(arg3),tonumber(arg4),tonumber(arg5),tonumber(arg6))
		return
	elseif event == "UI_COMMAND" and tonumber(arg0) == 89330301 then
		WuhunQuest_Clear_Var()
		g_FrameInfo = FrameInfoList.XUYUANCHI_ITEM
		g_FrameVar[1] = Get_XParam_INT(0)
		local msg =ScriptGlobal_Format( "#{ZNSC_220624_100}", Get_XParam_INT(1))
		WuhunQuest_InfoWindow:SetText( msg )--Get_XParam_INT(1)
		WuhunQuest_Button1:Show();
		WuhunQuest_Button1:SetText("#{ZNSC_220624_101}");
		WuhunQuest_Button2:Show();
		WuhunQuest_Button2:SetText("#{ZNSC_220624_102}");
		WuhunQuestUpdateRect()
		this:Show()
		
		return
	elseif event == "UI_COMMAND" and tonumber(arg0) == 89005401 then
		WuhunQuest_Clear_Var()
		g_FrameInfo = FrameInfoList.GONGCANJIAWEI_CONFIRM
		g_FrameVar[1] = Get_XParam_INT(0)
		WuhunQuest_InfoWindow:SetText( "#{GCJW_221017_48}" )
		WuhunQuest_Button1:Show();
		WuhunQuest_Button1:SetText("#{GCJW_221017_49}");
		WuhunQuest_Button2:Show();
		WuhunQuest_Button2:SetText("#{GCJW_221017_50}");
		WuhunQuestUpdateRect()
		this:Show()
		return
	elseif event == "UI_COMMAND" and tonumber(arg0) == 89004601 then
		WuhunQuest_Clear_Var()
		g_FrameInfo = FrameInfoList.GONGCANJIAWEI_CONFIRMSUBMIT
		g_FrameVar[1] = Get_XParam_INT(0)
		WuhunQuest_InfoWindow:SetText( "#{GCJW_221017_79}" )
		WuhunQuest_Button1:Show();
		WuhunQuest_Button1:SetText("#{GCJW_221017_91}");
		WuhunQuest_Button2:Show();
		WuhunQuest_Button2:SetText("#{GCJW_221017_92}");
		WuhunQuestUpdateRect()
		this:Show()
		return
	elseif event == "UI_COMMAND" and arg0 == "1000000118" then
		local nParam = tonumber(arg1);
		if nParam >= 0 then
			WuhunQuest_DeleteComboBook_Confirm(nParam);
		end
		return
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 2019040201) then
		WindowText = "    #cfff263các hÕ chính sØ døng mµt ki®n tôi giäi công nång s¨ ngßng nguyên tay nãi trung t¤t cä ðích thñc nguyên tôi giäi Vi nguyên tinh, tôi giäi sau t¤t cä chân nguyên s¨ biªn m¤t. Bän thÑ tôi giäi các hÕ s¨ nh§n ðßþc nguyên tinh #G"..tostring(tonumber(arg1)).."#cfff263ði¬m. #r    Các hÕ xác ð¸nh phäi tôi giäi sao không? Tiªp tøc tôi giäi xin ði¬m ðánh #GXác ð¸nh #cfff263, không tôi giäi xin ði¬m ðánh #Ghüy bö #cfff263."
		Button1 = "#{XLDL_140606_121}"
		Button2 = "#cfff263hüy bö"
		g_FrameInfoEx = FrameInfoList.ZHENGYUAN_CUIJIE_CONFIRM_ALL
		WuhunQuest_InfoWindow:SetText( WindowText )
		WuhunQuest_Button1:Show()
		WuhunQuest_Button1:SetText(Button1);  --??
		WuhunQuest_Button2:Show()
		WuhunQuest_Button2:SetText(Button2);  --??
		WuhunQuest_Clear_Var();
		WuhunQuestUpdateRect();
		this:Show()
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 20190209) then
		local WindowText = ""
		local Button1 = ""
		local Button2 = ""
		local Operation = tonumber(arg1)
		if Operation == 2129 then
		    WindowText = "#{XLDL_140606_150}"
			Button1 = "#{XLDL_140606_121}"
			Button2 = "#{XLDL_140606_151}"
			g_FrameInfoEx = FrameInfoList.SHENDING_RESET_CONFIRM
		elseif Operation == 2130 then
			local ItemNindex = tonumber(arg2)
			local ZhenYuanItemCode = DataPool:GetZhenYuanID(ItemNindex)
			if ZhenYuanItemCode == nil or ZhenYuanItemCode == 0 then
				return
			end
			g_LuaArg0 = tonumber(arg3)
			local nZhenYuanType = math.mod(math.floor(ZhenYuanItemCode/1000),100)
		    WindowText = "#cfff263các hÕ phäi dß¾i chân nguyên tôi giäi Vi nguyên tinh sao không? Tôi giäi sau, nên chân nguyên s¨ #GBiªn m¤t #cfff263. #W#r"..LuaFnGetItemName(ZhenYuanItemCode).."#cfff263(c¤p b§c: #G"..math.mod(ZhenYuanItemCode,10).."#cfff263) #r#W"..Lua_GetPneumaProectory(ItemNindex).."#W#r#cfff263Tôi giäi khä nh§n ðßþc nguyên tinh: #G"..GetPneumaProperty(tonumber(arg2),7).."#cfff263#rTiªp tøc tôi giäi xin ði¬m ðánh #GXác ð¸nh #cfff263, không tôi giäi xin ði¬m ðánh #Ghüy bö #cfff263."
			Button1 = "#{XLDL_140606_121}"
			Button2 = "#cfff263hüy bö"
			g_FrameInfoEx = FrameInfoList.ZHENGYUAN_CUIJIE_CONFIRM
		end
		WuhunQuest_InfoWindow:SetText( WindowText )
		WuhunQuest_Button1:Show()
		WuhunQuest_Button1:SetText(Button1);  --??
		WuhunQuest_Button2:Show()
		WuhunQuest_Button2:SetText(Button2);  --??
		WuhunQuest_Clear_Var();
		WuhunQuestUpdateRect();
		this:Show()
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 2019040202) then
		local nNingYuanSelect = {"#{ZYXT_120528_207}","#{ZYXT_120528_208}","#{ZYXT_120528_209}","#{ZYXT_120528_210}"}
		WindowText = "    #cfff263các hÕ ðã xem ch÷n hÕng'#GMµt ki®n ngßng nguyên khi tñ ðµng tôi giäi dß¾i chân nguyên #cfff263'thiªt trí Vi #G"..nNingYuanSelect[tonumber(arg1)].."#cfff263, nªu các hÕ xác ð¸nh nhß thª thiªt trí, · mµt ki®n ngßng nguyên trong quá trình, s· thiªt trí #GCh÷n hÕng ph¦m ch¤t dß¾i #cfff263ðích thñc nguyên s¨ tñ ðµng tôi giäi Vi nguyên tinh. Các hÕ xác ð¸nh phäi tiªp tøc mµt ki®n ngßng nguyên sao không, nªu tiªp tøc mµt ki®n ngßng nguyên xin ði¬m ðánh #Gxác ð¸nh #cfff263, hüy bö mµt ki®n ngßng nguyên xin ði¬m ðánh #Ghüy bö #cfff263."
		Button1 = "#{XLDL_140606_121}"
		Button2 = "#cfff263hüy bö"
		g_FrameInfoEx = FrameInfoList.ZHENGYUAN_AUTO_RONGLIAN
		WuhunQuest_InfoWindow:SetText( WindowText )
		WuhunQuest_Button1:Show()
		WuhunQuest_Button1:SetText(Button1);  --??
		WuhunQuest_Button2:Show()
		WuhunQuest_Button2:SetText(Button2);  --??
		WuhunQuest_Clear_Var();
		WuhunQuestUpdateRect();
		this:Show()
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 2019040203) then
		local nJYNum = tonumber(arg1)
		WindowText = "    #cfff263các hÕ s¨ tiêu phí #G"..tostring(nJYNum * 20).." Chân nguyên tinh túy #cfff263tiªn hành #GMau l© mµt ki®n ngßng nguyên #cfff263(cùng c¤p vu mµt l¥n hoàn thành #Gthü ðµng #cfff263ði¬m ðánh #G"..nJYNum.." ThÑ ngßng nguyên #cfff263), mau l© mµt ki®n ngßng nguyên sau c¦n hµi giæ lÕi #GMàu cam #cfff263cùng #GMàu tím #cfff263chân nguyên, #GMàu lam #cfff263, #GMàu xanh biªc #cfff263, #GMàu tr¡ng #cfff263chân nguyên s¨ #Gtñ ðµng tôi giäi Vi nguyên tinh #cfff263. #r    Các hÕ xác ð¸nh phäi tiªp tøc mau l© mµt ki®n ngßng nguyên sao không, nªu tiªp tøc xin ði¬m ðánh #Gxác ð¸nh #cfff263, ði¬m ðánh #Ghüy bö #cfff263ðóng cØa m£t biên."
		Button1 = "#{XLDL_140606_121}"
		Button2 = "#cfff263hüy bö"
		g_LuaArg0 = tonumber(arg2)
		g_FrameInfoEx = FrameInfoList.ZHENGYUAN_AUTO_RONGLIAN_QR
		WuhunQuest_InfoWindow:SetText( WindowText )
		WuhunQuest_Button1:Show()
		WuhunQuest_Button1:SetText(Button1);  --??
		WuhunQuest_Button2:Show()
		WuhunQuest_Button2:SetText(Button2);  --??
		WuhunQuest_Clear_Var();
		WuhunQuestUpdateRect();
		this:Show()
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 2019040601) then
		local ItemNindex = tonumber(arg1)
		local ZhenYuanItemCode = Lua_GetZhenYuanID(ItemNindex)
		if ZhenYuanItemCode == nil or ZhenYuanItemCode == 0 then
			return
		end
		g_LuaArg0 = tonumber(arg2)
		local nZhenYuanType = math.mod(math.floor(ZhenYuanItemCode/1000),100)
		if nZhenYuanType < 50 then
			WindowText = "#cfff263các hÕ phäi dß¾i chân nguyên tôi giäi Vi nguyên tinh sao không? Tôi giäi sau, nên chân nguyên s¨ #GBiªn m¤t #cfff263. #W#r"..LuaFnGetItemName(ZhenYuanItemCode).."#cfff263(c¤p b§c: #G"..math.mod(ZhenYuanItemCode,10).."#cfff263) #r#W"..Lua_GetPneumaProectory(ItemNindex).."#W#r#cfff263Tôi giäi khä nh§n ðßþc nguyên tinh: #G"..GetPneumaProperty(g_LuaArg0,7).."#cfff263#rTiªp tøc tôi giäi xin ði¬m ðánh #GXác ð¸nh #cfff263, không tôi giäi xin ði¬m ðánh #Ghüy bö #cfff263."
		else
			WindowText = "#cfff263các hÕ phäi dß¾i h°n nguyên tôi giäi Vi nguyên tinh sao không? Tôi giäi sau, nên h°n nguyên s¨ #GBiªn m¤t #cfff263. Thä #G100%#cfff263nh§n ðßþc #G1#cfff263cái #Gchanh nguyên chú Kim phù #cfff263. #W#r"..LuaFnGetItemName(ZhenYuanItemCode).."#cfff263(c¤p b§c: #G"..math.mod(ZhenYuanItemCode,10).."#cfff263) #r#W"..Lua_GetPneumaProectory(ItemNindex).."#W#r#cfff263Tôi giäi khä nh§n ðßþc nguyên tinh: #G"..GetPneumaProperty(g_LuaArg0,7).."#cfff263#rTiªp tøc tôi giäi xin ði¬m ðánh #GXác ð¸nh #cfff263, không tôi giäi xin ði¬m ðánh #Ghüy bö #cfff263."
		end
		Button1 = "#{XLDL_140606_121}"
		Button2 = "#cfff263hüy bö"
		g_FrameInfoEx = FrameInfoList.ZHENGYUAN_CUIJIE_CONFIRM_PARCKET
		WuhunQuest_InfoWindow:SetText( WindowText )
		WuhunQuest_Button1:Show()
		WuhunQuest_Button1:SetText(Button1);  --??
		WuhunQuest_Button2:Show()
		WuhunQuest_Button2:SetText(Button2);  --??
		WuhunQuest_Clear_Var();
		WuhunQuestUpdateRect();
		this:Show()
	end

end
function WuhunQuest_DeleteComboBook_Confirm(nParam)
	local bookname = DataPool:GetComboBookInfo(nParam, "bookname");
	local bookitemid = DataPool:GetComboBookInfo(nParam, "bookitemId");
	local strText = string.format("#cfff263các hÕ xác ð¸nh phäi quên ði #G%s#cfff263sao không? Quên ði lúc sau, nên bän bí t¸ch cñc kÏ bän ghi chép chiêu thÑc s¨ toàn bµ biªn m¤t, tu vi cûng s¨ có ði«u r½i ch§m lÕi, tu vi r½i ch§m lÕi t¾i nh¤t ð¸nh giá tr¸, tu vi cänh gi¾i cûng tùy theo r½i ch§m lÕi, nhßng dùng cho tång lên nên bän bí t¸ch t¥ng s± s· tiêu hao toàn bµ #GVõ H÷c Tâm Ð¡c #cfff263cùng #GBí T¸ch Tàn Di®p #cfff263s¨ ðü s¯ #Gträ lÕi #cfff263. Nªu xác nh§n quên ði thØ bän bí t¸ch, xin ði¬m ðánh #Gxác ð¸nh #cfff263. Nªu không nghî quên ði bí t¸ch, ði¬m ðánh #Ghüy bö #cfff263có th¬.", bookname )
	if( bookitemid == 30311205 or bookitemid == 30311210 ) then
		strText = strText.."#{WLMJ_130121_77}"
	end
	g_FrameInfo = FrameInfoList.DELETE_COMBOBOOK_CONFIRM
	WuhunQuest_InfoWindow:SetText( strText );
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	this:Show();
end
-- cái nút 1  ði¬m ðánh sñ ki®n
function WuhunQuest_Bn1Click()

	if (g_FrameInfo == FrameInfoList.YBMARKET_UP_ITEM_COMFIRM ) then
		Auction:PacketSend_SellItem(g_FrameVar[1] , tonumber(g_FrameVar[2]) , 1)
	elseif (g_FrameInfo == FrameInfoList.YBMARKET_UP_PET_COMFIRM  ) then
		Auction:PacketSend_SellPet(g_FrameVar[1] , tonumber(g_FrameVar[2]) ,1)
	elseif (g_FrameInfo == FrameInfoList.YBMARKET_BUY_COMFIRM  ) then
		Auction:PacketSend_Buy(g_FrameVar[1] , g_FrameVar[2] , 1)
	elseif (g_FrameInfo == FrameInfoList.YBMARKET_CONFIRM_MULTIBUY  ) then
		Auction:PacketSend_MultiBuy(1)
	elseif (g_FrameInfo == FrameInfoList.YBMARKET_TAKE_BACK_COMFIRM  ) then
		Auction:GetBackWhatOnSale(g_FrameVar[1] , g_FrameVar[2] ,1 )
	elseif (g_FrameInfo == FrameInfoList.SELL_ITEM_CONFIRM) then
		PlayerPackage:SellCurrItem(tonumber(g_FrameVar[1]) )
	elseif (g_FrameInfo == FrameInfoList.PET_HUANTONT_CONFIRM) then--add:lby
		ConvenientBuyItem(g_FrameVar[1],g_FrameVar[2],g_FrameVar[3],g_FrameVar[4],g_FrameVar[5],g_FrameVar[6] );
	elseif (g_FrameInfo == FrameInfoList.PET_LINGXING_CONFIRM) then--add:lby
		ConvenientBuyItem(g_FrameVar[1],g_FrameVar[2],g_FrameVar[3],g_FrameVar[4],g_FrameVar[5],g_FrameVar[6] );
	elseif (g_FrameInfo == FrameInfoList.QUICKUP_PET_CONFIRM) then
		PushEvent("QUICKUP_PET_SENDMSG",g_FrameVar[1])
	elseif (g_FrameInfo == FrameInfoList.CONVENIENT_BUY_CONFIRM) then
		ConvenientBuyItem(g_FrameVar[1],g_FrameVar[2],g_FrameVar[3],g_FrameVar[4],g_FrameVar[5],g_FrameVar[6],g_FrameVar[8] );
	elseif g_FrameInfo == FrameInfoList.DARK_SKILL_RECOIN_CONFIRM then
		PushEvent("DARK_SKILL_RECOIN_CONFIRM_OK",g_FrameVar[1],g_FrameVar[2])
	elseif g_FrameInfo == FrameInfoList.SUPER_ATTR_RECOIN_CONFIRM then
		PushEvent("SUPER_ATTR_RECOIN_CONFIRM_OK",g_FrameVar[1],g_FrameVar[2])
	elseif g_FrameInfo == FrameInfoList.WUHUN_SKILL_RECOIN_CONFIRM then
		PushEvent("WUHUN_SKILL_RECOIN_CONFIRM_OK",g_FrameVar[1],g_FrameVar[2])
	elseif (g_FrameInfo == FrameInfoList.BILLINGAWARD_CONFIRM) then
		PushEvent("BILLINGAWARD_CONFIRM_OK", g_FrameVar[1]);
	elseif (g_FrameInfo == FrameInfoList.MATERIALCOMPOUND_CONFIRM) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("MaterialCompound");
			Set_XSCRIPT_ScriptID(701602);
			Set_XSCRIPT_Parameter(0,g_FrameVar[1]);
			Set_XSCRIPT_Parameter(1,g_FrameVar[2]);
			Set_XSCRIPT_Parameter(2,1);
			Set_XSCRIPT_ParamCount(3);
		Send_XSCRIPT();
	elseif (g_FrameInfo == FrameInfoList.EQUIP_TEMPER_QUERENCONFIRM) then
		PushEvent("UI_COMMAND",1000000045)
	elseif (g_FrameInfo==FrameInfoList.WHWG_GRADEUP_CONFIRM) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("GradeUpWg")
			Set_XSCRIPT_ScriptID(888800)
			Set_XSCRIPT_Parameter(0, g_FrameVar[1])
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
	elseif (g_FrameInfo == FrameInfoList.APPLY_SNAKING_NUM_SECOND_CONFIRM) then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OkApplySnakingNum" )
			Set_XSCRIPT_ScriptID( 250558 )
			Set_XSCRIPT_Parameter(0,g_FrameVar[1]) 
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
	elseif g_FrameInfo == FrameInfoList.SECKILL_GIVEUP_CONFIRM then
		SecKillGiveUpItem()
	elseif g_FrameInfo == FrameInfoList.DOUBLE_SECKILL_CONFIRM then
		PushEvent("SEND_SECKILL", 0, g_FrameVar[1], g_FrameVar[2], g_FrameVar[3])
	elseif g_FrameInfo == FrameInfoList.DRESSPAINT_BINDITEM_CONFIRM then
		if g_FrameVar[1] ~= nil then
			if g_FrameVar[1] == 1 then
				Clear_XSCRIPT()
					Set_XSCRIPT_Function_Name("OnDressPaint")
					Set_XSCRIPT_ScriptID(830001)
					Set_XSCRIPT_Parameter(0, g_FrameVar[2])
					Set_XSCRIPT_Parameter(1, g_FrameVar[3])
					Set_XSCRIPT_ParamCount(2)
				Send_XSCRIPT()
			elseif g_FrameVar[1] == 2 then
				Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name("OnAutoDressPaint")
					Set_XSCRIPT_ScriptID(830001)
					Set_XSCRIPT_Parameter(0, g_FrameVar[2])
					Set_XSCRIPT_Parameter(1, g_FrameVar[3])
					Set_XSCRIPT_ParamCount(2)
				Send_XSCRIPT() 
			end
		end
	elseif ( g_FrameInfo == FrameInfoList.PETSKILL_LEVELUP_CONFIRM) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("PetSkillLevelup");
			Set_XSCRIPT_ScriptID(311112);
			Set_XSCRIPT_Parameter(0,g_FrameVar[1]);
			Set_XSCRIPT_Parameter(1,g_FrameVar[2]);
			Set_XSCRIPT_Parameter(2,g_FrameVar[3]);
			Set_XSCRIPT_Parameter(3,g_FrameVar[4]);
			Set_XSCRIPT_Parameter(4,1);
			Set_XSCRIPT_ParamCount(5);
		Send_XSCRIPT();
	elseif (g_FrameInfo == FrameInfoList.CONFIRM_IMMIGRATION) then
	
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SpouseImmigrationCallBack")
		Set_XSCRIPT_ScriptID(807012)
		Set_XSCRIPT_Parameter(0,g_FrameVar[2])
		Set_XSCRIPT_Parameter(1,g_FrameVar[3])
		Set_XSCRIPT_Parameter(2,1)
		Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	elseif (g_FrameInfo == FrameInfoList.CONFIRM_CANCEL_IMMIGRATION) then
	
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SpuoseCancelImmg_confirm")
		Set_XSCRIPT_ScriptID(807012)
		Set_XSCRIPT_Parameter(0,g_FrameVar[2])
		Set_XSCRIPT_Parameter(1,g_FrameVar[3])
		Set_XSCRIPT_Parameter(2,1)
		Set_XSCRIPT_Parameter(3,g_FrameVar[4])
		Set_XSCRIPT_ParamCount(4)
		Send_XSCRIPT()	

	elseif g_FrameInfo == FrameInfoList.XIARIDAKA_CONFIRM then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("OnFinishClk")
			Set_XSCRIPT_ScriptID(807027);
			Set_XSCRIPT_Parameter(0,g_FrameVar[1]);
			Set_XSCRIPT_Parameter(1,0);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
	elseif g_FrameInfo == FrameInfoList.PETSOUL_EXCHANGE_CONFIRM then
		PushEvent("PETSOUL_EXCHANGE_CONFIRMOK",g_FrameVar[1],g_FrameVar[2])

	elseif g_FrameInfo == FrameInfoList.PETSOUL_XISHUXING_CONFIRM then
		PushEvent("PETSOUL_XISHUXING_CONFIRMOK",g_FrameVar[1],g_FrameVar[2])
	elseif g_FrameInfo == FrameInfoList.PETSOUL_XISHUXING_CHANGECONFIRM then
		Pet:LuaFnSavePetSoulExValue(g_FrameVar[1])
	elseif g_FrameInfo == FrameInfoList.PETSOUL_XISHUXING_CONFIRMPERFECT then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("OnPetSoulXiShuXing")
			Set_XSCRIPT_ScriptID(800127);
			Set_XSCRIPT_Parameter(0,g_FrameVar[1]);
			Set_XSCRIPT_Parameter(1,g_FrameVar[2]);
			Set_XSCRIPT_Parameter(2,g_FrameVar[3]);
			Set_XSCRIPT_Parameter(3,g_FrameVar[4]);
			Set_XSCRIPT_Parameter(4,2);
			Set_XSCRIPT_ParamCount(5);
		Send_XSCRIPT();
	elseif g_FrameInfo == FrameInfoList.PETSOUL_XISHUXING_CONFIRMBIND then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("OnPetSoulXiShuXing")
			Set_XSCRIPT_ScriptID(800127);
			Set_XSCRIPT_Parameter(0,g_FrameVar[1]);
			Set_XSCRIPT_Parameter(1,g_FrameVar[2]);
			Set_XSCRIPT_Parameter(2,g_FrameVar[3]);
			Set_XSCRIPT_Parameter(3,g_FrameVar[4]);
			Set_XSCRIPT_Parameter(4,1);
			Set_XSCRIPT_ParamCount(5);
		Send_XSCRIPT();
	elseif (g_FrameInfo == FrameInfoList.NEW_DAKONG_CONFIRM) then
		ConvenientBuyItem(g_FrameVar[1],g_FrameVar[2],g_FrameVar[3],g_FrameVar[4],g_FrameVar[5],g_FrameVar[6] );
		g_StilettoEx_Material_Buy = 1
	elseif (g_FrameInfo == FrameInfoList.NEW_XIANGQIAN_CONFIRM) then
		ConvenientBuyItem(g_FrameVar[1],g_FrameVar[2],g_FrameVar[3],g_FrameVar[4],g_FrameVar[5],g_FrameVar[6] );
		g_EnchaseEx_Material_Buy = 1
	elseif (g_FrameInfo == FrameInfoList.NEW_ZHAICHU_CONFIRM) then
		ConvenientBuyItem(g_FrameVar[1],g_FrameVar[2],g_FrameVar[3],g_FrameVar[4],g_FrameVar[5],g_FrameVar[6] );
		g_SplitGemEx_Material_Buy = 1
	elseif g_FrameInfo == FrameInfoList.PETSOUL_FUSION_CONFIRMBIND then
		PushEvent("UI_COMMAND", 80012724)
	elseif g_FrameInfo == FrameInfoList.PETSOUL_LEVELUP_CONFIRM then
		PushEvent("PETSOUL_LEVELUP_CONFIRM")
	elseif g_FrameInfo == FrameInfoList.PETSOUL_BLOODLEVELUP_CONFIRM then
		PushEvent("PETSOUL_BLOODLEVELUP_CONFIRM")
	elseif g_FrameInfo == FrameInfoList.PETSOUL_BLOODLEVELUP_BINDCONFIRM then
		PushEvent("PETSOUL_BLOODLEVELUP_BINDCONFIRM")
	elseif g_FrameInfo == FrameInfoList.DRESS_TRANSFER_BUYITEM_CONFIRM then
		ConvenientBulkBuyItem(g_FrameVar[1],g_FrameVar[2],g_FrameVar[3],g_FrameVar[4],g_FrameVar[5],g_FrameVar[7],g_FrameVar[6])
	--võ ðÕo hai t¥ng l¸ch lãm nhi®m vø  nhi®m vø 3  mµt l¥n næa khiêu chiªn xác nh§n
	elseif g_FrameInfo == FrameInfoList.LILIANMISSION23_CONFIRM then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("ConfirmOK")
			Set_XSCRIPT_ScriptID(893202)
			Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()
	elseif g_FrameInfo == FrameInfoList.DWLEVELUP_BINDCONFIRM then
		PushEvent("BINDSURE_EQUIPDWLEVELUP",1)
	elseif g_FrameInfo == FrameInfoList.QINGQIU_BUYCONFIRM then
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("buyitem")
		Set_XSCRIPT_ScriptID( 893060 )
		Set_XSCRIPT_Parameter( 0, g_FrameVar[3] ); 
		Set_XSCRIPT_Parameter( 1, g_FrameVar[4]  ); 
		Set_XSCRIPT_Parameter( 2, g_FrameVar[5]  ); 
		Set_XSCRIPT_ParamCount( 3 ); 
		Send_XSCRIPT()	
	elseif g_FrameInfo == FrameInfoList.JIYUAN_BUYCONFIRM then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("buyitem")
			Set_XSCRIPT_ScriptID( 893113 )
			Set_XSCRIPT_Parameter( 0, g_FrameVar[3] ); 
			Set_XSCRIPT_Parameter( 1, g_FrameVar[1]  );  
			Set_XSCRIPT_ParamCount( 2 ); 
		Send_XSCRIPT()
	elseif g_FrameInfo == FrameInfoList.DW_CONSUMESURE_EQUIPDWLEVELUP then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("DoEquipDWLevelUp")
			Set_XSCRIPT_ScriptID(809272)
			Set_XSCRIPT_Parameter(0, g_FrameVar[1])
			Set_XSCRIPT_Parameter(1, g_FrameVar[2])
			Set_XSCRIPT_Parameter(2, g_FrameVar[3])
			Set_XSCRIPT_Parameter(3, 0)
			Set_XSCRIPT_ParamCount(4)
		Send_XSCRIPT() 
	elseif g_FrameInfo == FrameInfoList.WEEKLYSHOP_BUYCONFIRM then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("buyitem")
			Set_XSCRIPT_ScriptID( 893129 )
			Set_XSCRIPT_Parameter( 0, g_FrameVar[3] ); 
			Set_XSCRIPT_Parameter( 1, g_FrameVar[4] ); 
			Set_XSCRIPT_Parameter( 2, g_FrameVar[1]  );  
			Set_XSCRIPT_ParamCount( 3 ); 
		Send_XSCRIPT()
	elseif g_FrameInfo == FrameInfoList.XUYUANCHI_ITEM then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("UseItem")
			Set_XSCRIPT_ScriptID( 893303 )
			Set_XSCRIPT_Parameter( 0, g_FrameVar[1] ); 
			Set_XSCRIPT_ParamCount( 1 ); 
		Send_XSCRIPT()
	elseif g_FrameInfo == FrameInfoList.GONGCANJIAWEI_CONFIRM then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("UseItem")
			Set_XSCRIPT_ScriptID( 890054 )
			Set_XSCRIPT_Parameter( 0, g_FrameVar[1] ); 
			Set_XSCRIPT_ParamCount( 1 ); 
		Send_XSCRIPT()
	elseif g_FrameInfo == FrameInfoList.GONGCANJIAWEI_CONFIRMSUBMIT then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OnSubmit")
			Set_XSCRIPT_ScriptID( 890046 )
			Set_XSCRIPT_Parameter( 0, g_FrameVar[1] ); 
			Set_XSCRIPT_Parameter( 1, 1 ); 
			Set_XSCRIPT_ParamCount( 2 ); 
		Send_XSCRIPT()
	elseif (g_FrameInfo == FrameInfoList.DELETE_COMBOBOOK_CONFIRM) then
		PushEvent("UI_COMMAND",1000000119)
	elseif (g_FrameInfoEx == FrameInfoList.ZHENGYUAN_AUTO_RONGLIAN) then
		PushEvent("UI_COMMAND",2019040105)
	elseif (g_FrameInfoEx == FrameInfoList.ZHENGYUAN_CUIJIE_CONFIRM_ALL ) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("ZhenYuan");
			Set_XSCRIPT_ScriptID(990020);
			Set_XSCRIPT_Parameter(0, 3);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	elseif (g_FrameInfoEx == FrameInfoList.ZHENGYUAN_CUIJIE_CONFIRM ) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("ZhenYuan");
			Set_XSCRIPT_ScriptID(990020);
			Set_XSCRIPT_Parameter(0, 2);
			Set_XSCRIPT_Parameter(1, g_LuaArg0);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
	elseif (g_FrameInfoEx == FrameInfoList.SHENDING_RESET_CONFIRM ) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("OnLianDanLuQianNengReset");
			Set_XSCRIPT_ScriptID(900019);
			Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();		
	elseif (g_FrameInfoEx == FrameInfoList.ZHENGYUAN_AUTO_RONGLIAN_QR) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("ZhenYuan");
			Set_XSCRIPT_ScriptID(990020);
			Set_XSCRIPT_Parameter(0, 6);
			Set_XSCRIPT_Parameter(1, g_LuaArg0);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
	elseif (g_FrameInfoEx == FrameInfoList.ZHENGYUAN_CUIJIE_CONFIRM_PARCKET) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("ZhenYuan");
			Set_XSCRIPT_ScriptID(990020);
			Set_XSCRIPT_Parameter(0,11);
			Set_XSCRIPT_Parameter(1,g_LuaArg0);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
	end
	this:Hide()

end
-- cái nút 2  ði¬m ðánh sñ ki®n
function WuhunQuest_Bn2Click()
	if (g_FrameInfo == FrameInfoList.CONFIRM_IMMIGRATION) then
		--di dân hüy bö
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("SpouseImmigrationCallBack")
			Set_XSCRIPT_ScriptID(807012)
			Set_XSCRIPT_Parameter(0,g_FrameVar[2] )
			Set_XSCRIPT_Parameter(1,g_FrameVar[3] )
			Set_XSCRIPT_Parameter(2,0)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	elseif (g_FrameInfo == FrameInfoList.CONFIRM_CANCEL_IMMIGRATION) then
		--di dân hüy bö
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("SpuoseCancelImmg_confirm")
			Set_XSCRIPT_ScriptID(807012)
			Set_XSCRIPT_Parameter(0,g_FrameVar[2] )
			Set_XSCRIPT_Parameter(1,g_FrameVar[3] )
			Set_XSCRIPT_Parameter(2,0)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	elseif g_FrameInfo == FrameInfoList.DRESS_TRANSFER_BIND_CONFIRM then
		DressEnchasing:Lua_DressTransferBindConfirmed()
	--võ ðÕo hai t¥ng l¸ch lãm nhi®m vø  nhi®m vø 3  mµt l¥n næa khiêu chiªn hüy bö
	elseif g_FrameInfo == FrameInfoList.LILIANMISSION23_CONFIRM then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("ConfirmCancel")
			Set_XSCRIPT_ScriptID(893202)
			Set_XSCRIPT_ParamCount(0)
		Send_XSCRIPT()
	

	end
	this:Hide()
end



function WuhunQuest_Open_Window_PetSkillLevelupConfirm(hid,lid,selectskill,selectgood,skillID,HighestSkillID,WantHighestYB)
	WuhunQuest_Clear_Var()

	g_FrameVar[1] = tonumber(hid);
	g_FrameVar[2] = tonumber(lid);
	g_FrameVar[3] = tonumber(selectskill);
	g_FrameVar[4] = tonumber(selectgood);

	local skillName = PlayerPackage:GetSkillName(tonumber(skillID))
	local HighestSkillName = PlayerPackage:GetSkillName(tonumber(HighestSkillID))
	local strMsg = ScriptGlobal_Format("#{ZSYH_170111_111}", skillName,HighestSkillName,WantHighestYB)
	WuhunQuest_InfoWindow:SetText( strMsg );

	g_FrameInfo = FrameInfoList.PETSKILL_LEVELUP_CONFIRM;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();

	this:Show();
end

function WuhunQuest_Frame_OnHiden()
	if(IsWindowShow("AntiJDY")) then    --????????????????? for 69994
	else
		DataPool:SetCanUseHotKey(1);
	end
	WuhunQuest_Clear_Var()
end

function WuhunQuest_CleanUp()
	WuhunQuest_Frame_sub:SetProperty( "UnifiedPosition", "{{0.500000,-173.000000},{0.500000,-118.000000}}" )
	WuhunQuest_Button2:Hide();
	WuhunQuest_Button1:Hide();
end

function WuhunQuest_Clear_Var()
	for i = 1,8 do
		g_FrameVar[i] = 0
	end
	g_FrameInfo = -1
end
-- event == "GAME_NOTIFY_INFO_OK"
function WuhunQuest_Open_Window_OK(str)
	WuhunQuest_Clear_Var()
	WuhunQuest_InfoWindow:SetText(str);
	WuhunQuestUpdateRect();
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557)");  --??
	WuhunQuest_Button2:Hide()
	DataPool:SetCanUseHotKey(0)
	this:Show();
end
-- event == "GAME_NOTIFY_INFO_CLOSE"
function WuhunQuest_Open_Window_CLOSE(str)
	WuhunQuest_Clear_Var()
	WuhunQuest_InfoWindow:SetText(arg0);
	WuhunQuestUpdateRect();
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_1173}");  --??
	WuhunQuest_Button2:Hide()
	DataPool:SetCanUseHotKey(0)
	this:Show();
end

function WuhunQuest_DarkSkill_confirm(nIndex,keepopen)
	WuhunQuest_Clear_Var()
	g_FrameVar[1] = tonumber(nIndex)
	g_FrameVar[2] = tonumber(keepopen)
	local strInfo = "#{CXYH_140813_4}"
	if keepopen == 0 then
		strInfo = "#{CXYH_140813_3}"
	elseif keepopen == 1 then
		strInfo = "#{CXYH_140813_4}"
	elseif  keepopen == 2 then
		strInfo = "#{CXYH_140813_2}"
	end

	WuhunQuest_InfoWindow:SetText(strInfo)
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	g_FrameInfo = FrameInfoList.DARK_SKILL_RECOIN_CONFIRM
	this:Show();
end

function WuhunQuest_Super_ATTR_confirm(nIndex,keepopen)
	WuhunQuest_Clear_Var()
	g_FrameVar[1] = tonumber(nIndex)
	g_FrameVar[2] = tonumber(keepopen)
	local strInfo = "#{CXYH_140813_31}"
	if keepopen == 0 then
		strInfo = "#{CXYH_140813_30}"
	elseif keepopen == 1 then
		strInfo = "#{CXYH_140813_31}"
	elseif  keepopen == 2 then
		strInfo = "#{CXYH_140813_29}"
	end

	WuhunQuest_InfoWindow:SetText(strInfo)
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	g_FrameInfo = FrameInfoList.SUPER_ATTR_RECOIN_CONFIRM
	this:Show();
end

function WuhunQuest_EquipTemper_QueRenConfirm(ProName,nCount,nSameCount)
	g_FrameInfo = FrameInfoList.EQUIP_TEMPER_QUERENCONFIRM
	--local strInfo = string. Format("các hÕ trang b¸ ðã t°n tÕi gi¯ng nhau tinh thông thuµc tính: %s, thä không có b¸ b¸ khóa, tiªp tøc rèn luy®n tinh thông thuµc tính s¨ b¸ thay. Nêu lên: Các hÕ có th¬ b¸ khóa c¥n tinh thông thuµc tính sau, Tái tiªp tøc rèn luy®n. Ði¬m ðánh'ðóng cØa'cái nút ðóng cØa bän m£t biên. ", ProName)
	local strInfo = ""
	if(nCount ~= nSameCount) then
		strInfo = string.format("    #YTrß¾c m£t s· rèn luy®n trang b¸ t°n tÕi #G%s ði«u #Ygi¯ng nhau tinh thông thuµc tính: #G%s#Y, Thä trong ðó #G%s#Yði«u chßa b¸ b¸ khóa. Nªu tiªp tøc tiªn hành #Grèn luy®n #YThao tác, #Gchßa b¸ khóa #Y#Gtinh thông thuµc tính #Ycó th¬ s¨ b¸ #Gthay #Y. #r    các hÕ khä · #Gb¸ khóa #Ymu¯n giæ lÕi #Gtinh thông thuµc tính #Ysau, tiªp tøc tiªn hành #Grèn luy®n #Y, ho£c là vÑt bö b¸ khóa trñc tiªp tiªn hành #Grèn luy®n #Y.",nSameCount,ProName,nCount)
	else
		strInfo = string.format("    #YTrß¾c m£t s· #Grèn luy®n #YTrang b¸ t°n tÕi #G%s ði«u #Ygi¯ng nhau tinh thông thuµc tính: #G%s#Y, Thä cùng chßa b¸ b¸ khóa. Nªu tiªp tøc tiªn hành #Grèn luy®n #YThao tác, #Gchßa b¸ khóa #Y#Gtinh thông thuµc tính #Ycó th¬ s¨ b¸ #Gthay #Y. #r    các hÕ khä · #Gb¸ khóa #Ymu¯n giæ lÕi #Gtinh thông thuµc tính #Ysau, tiªp tøc tiªn hành #Grèn luy®n #Y, ho£c là vÑt bö b¸ khóa trñc tiªp tiªn hành #Grèn luy®n #Y.",nSameCount,ProName)
	end
	WuhunQuest_InfoWindow:SetText( strInfo );
	WuhunQuest_Button1:Hide()
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_1173}");  --??
	WuhunQuestUpdateRect();
	this:Show();
end

function WuhunQuest_WuhunSkill_confirm(nIndex,keepopen)
	WuhunQuest_Clear_Var()
	g_FrameVar[1] = tonumber(nIndex)
	g_FrameVar[2] = tonumber(keepopen)
	local strInfo = "#{WHZN_141216_17}"
	-- PushDebugMessage(keepopen)
	if keepopen == 0 then --??
		strInfo = "#{WHZN_141216_5}"
	elseif keepopen == 1 then  --??
		strInfo = "#{WHZN_141216_17}"
	elseif  keepopen == 2 then  --????
		strInfo = "#{WHZN_141216_2}"
	end

	WuhunQuest_InfoWindow:SetText(strInfo)
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	g_FrameInfo = FrameInfoList.WUHUN_SKILL_RECOIN_CONFIRM
	this:Show();
end

-- event == "GAME_NOTIFY_INFO_YESNO"
function WuhunQuest_Open_Window_YESNO(str)
	WuhunQuest_Clear_Var()
	WuhunQuest_InfoWindow:SetText(arg0);
	WuhunQuestUpdateRect();
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	DataPool:SetCanUseHotKey(0)
	this:Show();
end
-- event == "YBMARKET_UP_ITEM_COMFIRM"
function WuhunQuest_Open_Window_YBM_UpItem(nIndex , nPrice)
	WuhunQuest_Clear_Var()
	g_FrameVar[1]  = tonumber(nIndex)
	g_FrameVar[2]  = tonumber(nPrice)
	local itemName = PlayerPackage:GetBagItemName(g_FrameVar[1])
--	local nNum 	= PlayerPackage:GetBagItemNum(g_FrameVar[1])
	local needMoney = Auction:GetNeedMoneyForSell(g_FrameVar[2])
--	local totalPrice = g_FrameVar[2] * nNum
--	local totalNeedMoney = needMoney * nNum
	WuhunQuest_InfoWindow:SetText( "#{YBSC_XML_65}"..itemName.."#{YBSC_XML_66}"..tostring(g_FrameVar[2]).."#{YBSC_XML_67}".."#{_EXCHG"..tostring(needMoney).."}".."#{YBSC_XML_68}");	-- ????
	g_FrameInfo = FrameInfoList.YBMARKET_UP_ITEM_COMFIRM ;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end
-- event == "YBMARKET_CONFIRM_MULTIBUY"
function WuhunQuest_Open_Window_YBM_MultiBuy(arg0, arg1, arg2, arg3)
	local msg = ScriptGlobal_Format( "#{SHPLGM_150428_27}", arg0, arg1, arg2, arg3)
	WuhunQuest_InfoWindow:SetText(msg)
	g_FrameInfo = FrameInfoList.YBMARKET_CONFIRM_MULTIBUY;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end
-- event == "YBMARKET_UP_PET_COMFIRM"
function WuhunQuest_Open_Window_YBM_UpPet(nIndex , nPrice)
	WuhunQuest_Clear_Var()
	g_FrameVar[1] = tonumber(nIndex)
	g_FrameVar[2] = tonumber(nPrice)
	local petName,szOn = Pet:GetPetList_Appoint(g_FrameVar[1]);
	local needMoney = Auction:GetNeedMoneyForSell(g_FrameVar[2])
	WuhunQuest_InfoWindow:SetText( "#{YBSC_XML_69}"..petName.."#{YBSC_XML_70}"..g_FrameVar[2].."#{YBSC_XML_71}".."#{_EXCHG"..tostring(needMoney).."}".."#{YBSC_XML_72}");	-- ????
	g_FrameInfo = FrameInfoList.YBMARKET_UP_PET_COMFIRM ;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end
-- event == "YBMARKET_BUY_COMFIRM"
function WuhunQuest_Open_Window_YBM_Buy(nType ,nIndex ,nPrice)
	g_FrameVar[1] = tonumber(nType)
	g_FrameVar[2] = tonumber(nIndex)
	g_FrameVar[3] = tonumber(nPrice)
	local unitName = ""
	if g_FrameVar[1] == 2 or g_FrameVar[1] == 3 then
		local pName , pSeller ,pCount ,pYB = Auction:GetItemAuctionInfo( g_FrameVar[2] )
		unitName =  pName
		WuhunQuest_InfoWindow:SetText( "#{YBSC_XML_73}"..tostring(pYB).."#{YBSC_XML_74}"..tostring(pCount).."#{YBSC_XML_79}"..unitName.."#{YBSC_XML_75}");	-- ????
	elseif g_FrameVar[1] == 1 then
		local pName , pSeller ,pYB = Auction:GetPetAuctionInfo( g_FrameVar[2] )
		unitName = pName
		WuhunQuest_InfoWindow:SetText( "#{YBSC_XML_73}"..g_FrameVar[3].."#{YBSC_XML_74}"..unitName.."#{YBSC_XML_75}");	-- ????
	end
	g_FrameInfo = FrameInfoList.YBMARKET_BUY_COMFIRM  ;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end

function WuhunQuest_WeeklyShopConfirm()
	g_FrameVar[1] = tonumber(arg0);	
	g_FrameVar[2] = tonumber(arg1);	
	g_FrameVar[3] = tonumber(arg2);	
	g_FrameVar[4] = tonumber(arg3);	  
	CancelLastOp(FrameInfoList.WEEKLYSHOP_BUYCONFIRM);
	g_FrameInfo = FrameInfoList.WEEKLYSHOP_BUYCONFIRM
	local item_name = DataPool:LuaFnGetItemNameByTableIndex(g_FrameVar[1])
	if g_FrameVar[4] == 1 then		
		local str = ScriptGlobal_Format("#{ZCSD_220802_07}", item_name, g_FrameVar[2])
		WuhunQuest_InfoWindow:SetText(str)
	else
		local str = ScriptGlobal_Format("#{ZCSD_220802_31}", item_name, g_FrameVar[2])
		WuhunQuest_InfoWindow:SetText(str)
	end
 
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{ZCSD_220802_08}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{ZCSD_220802_09}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
	
end
-- event == "YBMARKET_TAKE_BACK_COMFIRM"
function WuhunQuest_Open_Window_YBM_TakeBack(nType , nIndex)
	g_FrameVar[1] = tonumber(nType)
	g_FrameVar[2] = tonumber(nIndex)
	local pName = Auction:GetMySellBoxItemName(g_FrameVar[1] , g_FrameVar[2])
	WuhunQuest_InfoWindow:SetText( "#{YBSC_XML_76}"..pName.."#{YBSC_XML_77}");	-- ????
	g_FrameInfo = FrameInfoList.YBMARKET_TAKE_BACK_COMFIRM
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end

function WuhunQuest_QingQiuShopConfirm()
	g_FrameVar[1] = tonumber(arg0);	
	g_FrameVar[2] = tonumber(arg1);	
	g_FrameVar[3] = tonumber(arg2);	
	g_FrameVar[4] = tonumber(arg3);	
	g_FrameVar[5] = tonumber(arg4);	 
	CancelLastOp(FrameInfoList.QINGQIU_BUY_ITEM);
	g_FrameInfo = FrameInfoList.QINGQIU_BUY_ITEM
	local item_name = DataPool:LuaFnGetItemNameByTableIndex(g_FrameVar[1])
	if g_FrameVar[4] == 1 then		
		local str = ScriptGlobal_Format("#{QQSD_220801_6}", item_name, g_FrameVar[2])
		WuhunQuest_InfoWindow:SetText(str)
	else
		local str = ScriptGlobal_Format("#{QQSD_220801_30}", item_name, g_FrameVar[2])
		WuhunQuest_InfoWindow:SetText(str)
	end

	g_FrameInfo = FrameInfoList.QINGQIU_BUYCONFIRM;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{QQSD_220801_7}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{QQSD_220801_8}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
	
end
 


function WuhunQuest_Open_Window_SellItemConfirm(nItemPos)
	g_FrameVar[1] = tonumber(nItemPos)
	WuhunQuest_InfoWindow:SetText("#{ZBBH_100505_1}");	-- ????
	g_FrameInfo = FrameInfoList.SELL_ITEM_CONFIRM;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end

function WuhunQuest_Open_Window_SellItemConfirmQ8(nItemPos,equipQual,opType)
	local equipStar = equipQual
	--nªu không Vi 8tinh  ðã ngoài  vçn là trñc tiªp bán
	PlayerPackage:SellCurrItem( tonumber(nItemPos))

end
function WuhunQuest_Open_Window_HuantongConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID )--add:lby2015??
	WuhunQuest_Clear_Var()

	g_FrameVar[1] = tonumber(nType);
	g_FrameVar[2] = tonumber(nCurrencyUnit);
	g_FrameVar[3] = tonumber(nPrice);
	g_FrameVar[4] = tonumber(nItemIndex);
	g_FrameVar[5] = tonumber(nSerialNum);
	g_FrameVar[6] = nUniqueID;

	WuhunQuest_InfoWindow:SetText( strMsg );

	g_FrameInfo = FrameInfoList.PET_HUANTONT_CONFIRM;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end


function WuhunQuest_QuickUpPet_Confirm(nType,nCurData,nPrice,nUplimit,strMsg)
	WuhunQuest_Clear_Var()
	g_FrameVar[1] = tonumber(nType);

	local strText

	if nType == 1 then
		-- ngµ tính
		strText = ScriptGlobal_Format("#{ZSKJT_130428_5}",strMsg,nCurData,nPrice)
	elseif nType == 2 then
		-- linh tính
		strText = ScriptGlobal_Format("#{ZSKJT_130428_10}",strMsg,nCurData,nPrice);
	elseif nType == 3 then
		-- dung hþp ðµ
		strText = ScriptGlobal_Format("#{ZSKJT_130428_17}",strMsg,nCurData,nPrice);
	elseif nType == 4 then
		-- l¾n d¥n dçn
		strText = string.format("    #G%s #WTï l® trß·ng thành hi®n tÕi: #G%s#W. Hoàn ð°ng hoàn mÛ thành công s¨ ðßa tï l® trß·ng thành lên #G%s#W, t¯n #G%s #WKim Nguyên Bäo.#r    Ð°ng ý thì nh¤p #GÐ°ng ý#W, không thì nh¤p #GHüy#W.#r    #GNh¡c nh·: Gi¾i hÕn tï l® trß·ng thành hoàn mÛ phø thuµc c¤p mang theo cüa Trân Thú. Hoàn ð°ng hoàn mÛ không làm thay ð±i tß ch¤t và ngoÕi hình Trân Thú.", tostring(strMsg), tostring(nCurData), tostring(nUplimit), tostring(nPrice));
	end

	g_FrameInfo = FrameInfoList.QUICKUP_PET_CONFIRM
	WuhunQuest_InfoWindow:SetText( strText );
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	this:Show();
end

function WuhunQuest_Open_Window_LingxingConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID )--add:lby2015??
	WuhunQuest_Clear_Var()

	g_FrameVar[1] = tonumber(nType);
	g_FrameVar[2] = tonumber(nCurrencyUnit);
	g_FrameVar[3] = tonumber(nPrice);
	g_FrameVar[4] = tonumber(nItemIndex);
	g_FrameVar[5] = tonumber(nSerialNum);
	g_FrameVar[6] = nUniqueID;

	WuhunQuest_InfoWindow:SetText( strMsg );

	g_FrameInfo = FrameInfoList.PET_LINGXING_CONFIRM;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end

function WuhunQuest_Open_Window_ConvenintBuyConfirm( strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID, nScriptID, nBuyCount )
	WuhunQuest_Clear_Var()

	g_FrameVar[1] = tonumber(nType);
	g_FrameVar[2] = tonumber(nCurrencyUnit);
	g_FrameVar[3] = tonumber(nPrice);
	g_FrameVar[4] = tonumber(nItemIndex);
	g_FrameVar[5] = tonumber(nSerialNum);
	g_FrameVar[6] = nUniqueID;
	g_FrameVar[7] = tonumber(nScriptID);
	g_FrameVar[8] = tonumber(nBuyCount);

	WuhunQuest_InfoWindow:SetText( strMsg );

	g_FrameInfo = FrameInfoList.CONVENIENT_BUY_CONFIRM;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end

function WuhunQuest_Open_Window_DakongConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID )
	WuhunQuest_Clear_Var()

	g_FrameVar[1] = tonumber(nType);
	g_FrameVar[2] = tonumber(nCurrencyUnit);
	g_FrameVar[3] = tonumber(nPrice);
	g_FrameVar[4] = tonumber(nItemIndex);
	g_FrameVar[5] = tonumber(nSerialNum);
	g_FrameVar[6] = tonumber(nUniqueID);

	WuhunQuest_InfoWindow:SetText( strMsg );

	g_FrameInfo = FrameInfoList.NEW_DAKONG_CONFIRM;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end

function WuhunQuest_Open_Window_XiangqianConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID )
	WuhunQuest_Clear_Var()

	g_FrameVar[1] = tonumber(nType);
	g_FrameVar[2] = tonumber(nCurrencyUnit);
	g_FrameVar[3] = tonumber(nPrice);
	g_FrameVar[4] = tonumber(nItemIndex);
	g_FrameVar[5] = tonumber(nSerialNum);
	g_FrameVar[6] = tonumber(nUniqueID);

	WuhunQuest_InfoWindow:SetText( strMsg );

	g_FrameInfo = FrameInfoList.NEW_XIANGQIAN_CONFIRM;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end

function WuhunQuest_Open_Window_ZhaichuConfirm(strMsg, nType, nCurrencyUnit, nPrice, nItemIndex, nSerialNum, nUniqueID )
	WuhunQuest_Clear_Var()

	g_FrameVar[1] = tonumber(nType);
	g_FrameVar[2] = tonumber(nCurrencyUnit);
	g_FrameVar[3] = tonumber(nPrice);
	g_FrameVar[4] = tonumber(nItemIndex);
	g_FrameVar[5] = tonumber(nSerialNum);
	g_FrameVar[6] = tonumber(nUniqueID);

	WuhunQuest_InfoWindow:SetText( strMsg );

	g_FrameInfo = FrameInfoList.NEW_ZHAICHU_CONFIRM;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end

function WuhunQuest_BillingAward_Confirm( strText, nIndex )
	WuhunQuest_Clear_Var()
	g_FrameVar[1]  = tonumber(nIndex)

	WuhunQuest_InfoWindow:SetText( strText )
	WuhunQuestUpdateRect();
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{LJSJ_160308_10}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{LJSJ_160308_11}");  --??
	g_FrameInfo = FrameInfoList.BILLINGAWARD_CONFIRM
	this:Show();
end

function WuhunQuest_MaterialCompound_Confirm( strMsg, targetId, standardStuff  )
	WuhunQuest_Clear_Var()
	g_FrameVar[1]  = tonumber(targetId)
	g_FrameVar[2]  = tonumber(standardStuff)
	
	WuhunQuest_InfoWindow:SetText( strMsg )
	WuhunQuestUpdateRect();
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{LJSJ_160308_10}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{LJSJ_160308_11}");  --??
	g_FrameInfo = FrameInfoList.MATERIALCOMPOUND_CONFIRM
	this:Show();
end

function WuhunQuest_SeckillGiveUp_confirm()
	WuhunQuest_Clear_Var()

	WuhunQuest_InfoWindow:SetText("#{FBSD_151123_07}")
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{LS78_140819_55}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{LS78_140819_56}");  --??
	WuhunQuestUpdateRect();
	g_FrameInfo = FrameInfoList.SECKILL_GIVEUP_CONFIRM
	this:Show()
end

function WuhunQuest_DoubleSeckill_confirm(BossIndex, isYuanBao, needYuanBao, needItemID, needItemNum,isMoneySweep)
	WuhunQuest_Clear_Var()
	g_FrameVar[1] = BossIndex
	g_FrameVar[2] = isYuanBao
	g_FrameVar[3] = isMoneySweep

	local strInfo = ""
	if isYuanBao == 1 then
		strInfo = ScriptGlobal_Format("#{FMCS_180705_21}", needYuanBao )
	else
		strInfo = ScriptGlobal_Format("#{FBSD_201119_01}", needItemNum )
	end
	WuhunQuest_InfoWindow:SetText(strInfo)
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{LS78_140819_55}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{LS78_140819_56}");  --??
	WuhunQuestUpdateRect();
	g_FrameInfo = FrameInfoList.DOUBLE_SECKILL_CONFIRM
	this:Show()
end

function WuhunQuest_PetSoul_Exchange_confirm(nIdx, destPos,bagPos)
	WuhunQuest_Clear_Var()
	g_FrameVar[1] = destPos
	g_FrameVar[2] = bagPos

	if nIdx == 2 then
		WuhunQuest_InfoWindow:SetText("#{ZSPVP_211231_37}")
	elseif nIdx == 3 then
		WuhunQuest_InfoWindow:SetText("#{ZSPVP_211231_34}")
	end
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{LS78_140819_55}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{LS78_140819_56}");  --??
	WuhunQuestUpdateRect();
	g_FrameInfo = FrameInfoList.PETSOUL_EXCHANGE_CONFIRM
	this:Show()
end

function WuhunQuest_PetSoul_Xishuxing_confirm(nIdx, bagPos)
	WuhunQuest_Clear_Var()
	g_FrameVar[1] = nIdx
	g_FrameVar[2] = bagPos
	if nIdx == 1 then
		WuhunQuest_InfoWindow:SetText("#{SHCX_20211229_04}")
	elseif nIdx == 2 then
		WuhunQuest_InfoWindow:SetText("#{SHCX_20211229_07}")
	elseif nIdx == 3 then
		WuhunQuest_InfoWindow:SetText("#{SHCX_20211229_08}")
	end
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{SHCX_20211229_05}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{SHCX_20211229_06}");  --??
	WuhunQuestUpdateRect();
	g_FrameInfo = FrameInfoList.PETSOUL_XISHUXING_CONFIRM
	this:Show()
end

function WuhunQuest_PetSoul_Xishuxing_change_confirm(bagPos)
	WuhunQuest_Clear_Var()
	g_FrameVar[1] = bagPos
	
	WuhunQuest_InfoWindow:SetText("#{SHCX_20211229_49}")

	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{SHCX_20211229_05}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{SHCX_20211229_06}");  --??
	WuhunQuestUpdateRect();
	g_FrameInfo = FrameInfoList.PETSOUL_XISHUXING_CHANGECONFIRM
	this:Show()
end


function WuhunQuest_WHWGGradeUp_confirm(nCurrentSelWG,strInfo)
	WuhunQuest_Clear_Var()
	g_FrameVar[1] = nCurrentSelWG

	WuhunQuest_InfoWindow:SetText(strInfo)
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{LS78_140819_55}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{LS78_140819_56}");  --??
	WuhunQuestUpdateRect();
	g_FrameInfo = FrameInfoList.WHWG_GRADEUP_CONFIRM
	this:Show()
end

function Apply_Snaking_Num_Second_Confirm()
	--WuhunQuest_Clear_Var()

	WuhunQuest_InfoWindow:SetText( "#{RCYH_180522_53}" );

	g_FrameInfo = FrameInfoList.APPLY_SNAKING_NUM_SECOND_CONFIRM;
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{RCYH_180522_54}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{RCYH_180522_55}");  --??
	WuhunQuestUpdateRect();
	DataPool:SetCanUseHotKey(0)
	this:Show();
end

function WuhunQuest_DressPaintBind_confirm(nType,nDressPos,nParam)
	WuhunQuest_Clear_Var()
	g_FrameVar[1] = nType
	g_FrameVar[2] = nDressPos
	g_FrameVar[3] = nParam

	WuhunQuest_InfoWindow:SetText("#{YJRS_140613_19}")
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{SZRSYH_210315_04}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{SZRSYH_210315_05}");  --??
	WuhunQuestUpdateRect()
	g_FrameInfo = FrameInfoList.DRESSPAINT_BINDITEM_CONFIRM
	this:Show()
end

function WuhunQuest_XiaRiDaKa_confirm(targetId,curNum)
	WuhunQuest_Clear_Var()
	g_FrameVar[1] = targetId
	g_FrameVar[2] = curCount

	local std_GanZePai_Count = {1,2,3}
	local strTemp = ""
	if curNum >= std_GanZePai_Count[2] then
		--ch¤t lßþng thß¶ng
		strTemp = ScriptGlobal_Format("#{SBP_210623_62}", curNum, std_GanZePai_Count[3])
	else
		--loÕi kém
		strTemp = ScriptGlobal_Format("#{SBP_210623_61}", curNum, std_GanZePai_Count[2], std_GanZePai_Count[3])	
	end

	WuhunQuest_InfoWindow:SetText(strTemp)
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{SZRSYH_210315_04}");  --??
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{SZRSYH_210315_05}");  --??
	WuhunQuestUpdateRect()
	g_FrameInfo = FrameInfoList.XIARIDAKA_CONFIRM
	this:Show()
end

function WuhunQuest_PetSoul_Fusion_ConfirmBind()
	WuhunQuest_Clear_Var()	

	WuhunQuest_InfoWindow:SetText("#{SHXT_20211230_215}")
	WuhunQuest_Button1:Show();
	WuhunQuest_Button2:Hide();
	WuhunQuest_Button1:SetText("#{SHXT_20211230_216}");
	WuhunQuestUpdateRect()
	g_FrameInfo = FrameInfoList.PETSOUL_FUSION_CONFIRMBIND
	this:Show()
end

function WuhunQuest_Dress_Transfer_Bind_Confirm()
	
	g_FrameInfo = FrameInfoList.DRESS_TRANSFER_BIND_CONFIRM
	
	WuhunQuest_InfoWindow:SetText("#{SZPSZY_160314_30}")
	WuhunQuest_Button1:Hide()
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_1173}")  --??
	WuhunQuestUpdateRect()
	this:Show()
end

--võ ðÕo hai t¥ng l¸ch lãm nhi®m vø  nhi®m vø 3  mµt l¥n næa khiêu chiªn xác nh§n
function WuhunQuest_LiLianMission23_Confirm()
	
	g_FrameInfo = FrameInfoList.LILIANMISSION23_CONFIRM
	
	WuhunQuest_InfoWindow:SetText("#{XZDZ_220428_123}")
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{XZDZ_220428_124}")  --????
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{XZDZ_220428_125}")  --????
	WuhunQuestUpdateRect()
	DataPool:SetCanUseHotKey(0)
	this:Show()
end

function WuhunQuest_Dress_Transfer_BuyItem_Confirm(nUniqueID, nNeedItemCount, nItemCount, nYB, nBuyType, nCurrencyUnit, nItemIndex, nSerialNum)
	
	g_FrameInfo = FrameInfoList.DRESS_TRANSFER_BUYITEM_CONFIRM
	g_FrameVar[1] = tonumber(nBuyType)
	g_FrameVar[2] = tonumber(nCurrencyUnit)
	g_FrameVar[3] = tonumber(nYB)
	g_FrameVar[4] = tonumber(nItemIndex)
	g_FrameVar[5] = tonumber(nSerialNum)
	g_FrameVar[6] = tonumber(nItemCount)
	g_FrameVar[7] = tonumber(nUniqueID)
	
	local strTemp = ScriptGlobal_Format("#{SZPSZY_160314_19}" ,tostring(nNeedItemCount),tostring(nNeedItemCount-nItemCount),tostring(nItemCount),tostring(nYB))

	WuhunQuest_InfoWindow:SetText(strTemp)
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}") 	--?? 
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}") 	--??
	WuhunQuestUpdateRect()
	this:Show()
end
function WuhunQuest_ConsumeSure_EquipDWLevelup(nBagPos, nLevelUpTo,nLevelUpToEx, requireJCS, UserjcsCnt, UserBYBCnt, UserYBCnt)
	
	g_FrameInfo = FrameInfoList.DW_CONSUMESURE_EQUIPDWLEVELUP
	g_FrameVar[1] = tonumber(nBagPos)
	g_FrameVar[2] = tonumber(nLevelUpTo)
	g_FrameVar[3] = tonumber(nLevelUpToEx)

	--buµc ð¸nh nguyên bäo
	if UserBYBCnt>0 and UserYBCnt==0 then
		--bän thÑ Ðiêu vån thång c¤p c¥n tiêu hao Acái Kim Tàm Ti, các hÕ tay nãi trung hi®n có Bcái chßa b¸ khóa Kim Tàm Ti. Ði¬m ðánh xác ð¸nh cái nút sau, s¨ kh¤u tr× tay nãi nµi toàn bµ chßa b¸ khóa Kim Tàm Ti cùng Cbuµc ð¸nh nguyên bäo (dùng ð¬ b± túc còn th×a Kim Tàm Ti). Ði¬m ðánh hüy bö khi, s¨ vÑt bö bän thÑ thång c¤p.
		local tips = ScriptGlobal_Format("#{DWSJ_141202_37}",requireJCS,UserjcsCnt,UserBYBCnt,UserBYBCnt/150)
		WuhunQuest_InfoWindow:SetText(tips)
	--nguyên bäo
	elseif UserBYBCnt==0 and UserYBCnt>0 then
		--bän thÑ Ðiêu vån thång c¤p cµng nhu Acái Kim Tàm Ti, các hÕ tay nãi trung có Bcái chßa b¸ khóa Kim Tàm Ti. Ði¬m ðánh xác ð¸nh cái nút sau, s¨ kh¤u tr× tay nãi nµi toàn bµ chßa b¸ khóa Kim Tàm Ti cùng Cnguyên bäo (cùng c¤p vu XXcái Kim Tàm Ti) hoàn thành thång c¤p. Ði¬m ðánh hüy bö khi, s¨ vÑt bö bän thÑ thång c¤p thao tác.
		local tips = ScriptGlobal_Format("#{DWSJ_141202_60}",requireJCS,UserjcsCnt,UserYBCnt,UserYBCnt/150)
		WuhunQuest_InfoWindow:SetText(tips)
	--buµc ð¸nh nguyên bäo +nguyên bäo
	else
		local tips = ScriptGlobal_Format("#{DWSJ_141202_38}",requireJCS,UserjcsCnt,UserBYBCnt,UserYBCnt,(UserBYBCnt+UserYBCnt)/150)
		WuhunQuest_InfoWindow:SetText(tips)
	end

	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}") 	--?? 
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}") 	--??
	WuhunQuestUpdateRect()
	this:Show()
end
function WuhunQuest_DWLevelUp_BindSure_Confirm()
	WuhunQuest_Clear_Var()
	g_FrameInfo = FrameInfoList.DWLEVELUP_BINDCONFIRM
	WuhunQuest_InfoWindow:SetText( "#{DWSJ_141202_28}" )
	WuhunQuest_Button1:Show()
	WuhunQuest_Button1:SetText("#{INTERFACE_XML_557}") 	--?? 
	WuhunQuest_Button2:Show()
	WuhunQuest_Button2:SetText("#{INTERFACE_XML_542}") 	--??
	WuhunQuestUpdateRect()
	this:Show()

end
function WuhunQuest_PetSoulLevelUp_Confirm()
	WuhunQuest_Clear_Var()
	WuhunQuest_InfoWindow:SetText( "#{SHXT_20211230_235}" )
	WuhunQuest_Button1:Show();
	WuhunQuest_Button2:Hide();
	WuhunQuest_Button1:SetText("#{SHXT_20211230_216}");
	WuhunQuestUpdateRect()
	g_FrameInfo = FrameInfoList.PETSOUL_LEVELUP_CONFIRM
	this:Show()
end

function WuhunQuest_PetSoul_BloodLevelUp_Confirm( szText )
	WuhunQuest_Clear_Var()
	WuhunQuest_InfoWindow:SetText( szText )
	WuhunQuest_Button1:Show();
	WuhunQuest_Button2:Hide();
	WuhunQuest_Button1:SetText("#{SHXT_20211230_216}");
	WuhunQuestUpdateRect()
	g_FrameInfo = FrameInfoList.PETSOUL_BLOODLEVELUP_CONFIRM
	this:Show()
end

function WuhunQuest_PetSoulBloodLevelUp_BindConfirm()
	WuhunQuest_Clear_Var()
	WuhunQuest_InfoWindow:SetText( "#{SHXT_20211230_234}" )
	WuhunQuest_Button1:Show();
	WuhunQuest_Button2:Hide();
	WuhunQuest_Button1:SetText("#{SHXT_20211230_216}");
	WuhunQuestUpdateRect()
	g_FrameInfo = FrameInfoList.PETSOUL_BLOODLEVELUP_BINDCONFIRM
	this:Show()
end

function WuhunQuest_PrizeWaiting()
	g_FrameInfo = FrameInfoList.PRIZE_WAITING
	WuhunQuest_InfoWindow:SetText( "#{LJSJ_160308_13}" )
	WuhunQuest_Button1:Hide()
	WuhunQuest_Button2:Hide()
	WuhunQuestUpdateRect()
			
	SetTimer("WuhunQuest", "WuhunQuest_ClosePrizeWaitingDownTick()", 10000)
end

function WuhunQuest_ClosePrizeWaitingDownTick()
	if g_FrameInfo == FrameInfoList.PRIZE_WAITING then
		KillTimer("WuhunQuest_ClosePrizeWaitingDownTick()");
		this:Hide();
	end
end

-- Long Vån tång lên hþp thành c¤p b§c m£t biên
-- !!!reloadscript =LongwenLevelUp

local m_UI_NUM = 20110725
local m_ObjCared = -1
local m_Equip_Idx = -1
local m_Equip_Item = -1
local m_Stuff_Item = -1
local zwTabIndex = -1 --????????????ID?????????????????????????????

-- 10157001  Long Vån  buµc ð¸nh
-- 10157002  Long Vån
-- !!createitemnew = 10157001 = 10
-- !!createitemnew = 10157002 = 10
-- !!createitemnew = 38002106 = 250
-- !!createitemnew = 38002107 = 250
-- !!createitemnew = 38000185 = 5
-- !!createitemnew = 38000186 = 5

local ZWTabIndexList=
{
	[38000152] = { item1 = 38000152, item2 = 38000184  },		--????--??
	[38000164] = { item1 = 38000164, item2 = 38000185  },		--????
	[38000165] = { item1 = 38000165, item2 = 38000186  },		--????
	[38000184] = { item1 = 38000152, item2 = 38000184  },		--????
	[38000185] = { item1 = 38000164, item2 = 38000185  },		--????
	[38000186] = { item1 = 38000165, item2 = 38000186  },		--????

}

local UI_TYPE_COMPOUND	= 1

local TYPE_COMPOUND		= 1
local TYPE_STARUP		= 2

local m_UIType = 0

local m_Money_COMPOUND = 10000			--???????1J

local needMoney = 0

local m_needConfirm = 1

--Long Vån tång lên hþp thành c¤p b§c tài li®u
local m_LevelupStuff = {
							[1] = { item = 38000152, num = 5  },		--????--??
							[2] = { item = 38000164, num = 10 },		--????
							[3] = { item = 38000165, num = 20 },		--????
							[4] = { item = 38000184, num = 5  },		--????
							[5] = { item = 38000185, num = 10 },		--????
							[6] = { item = 38000186, num = 20 },		--????
						}

local m_NeedConfirmLevel = 99			--???99???...
local m_MaxStuffNum = 89				--?????

local m_YuLinStuff = {
	[1] = {item = 38002106,num = 1},	--??
	[2] = {item = 38002107,num = 1},	--???
}

local m_YuLinFlag = 0

-- hay không m· ra tñ ðµng ån kh¾p
local m_bOpenAutoLogic 	= 0
-- hay không có th¬ tñ ðµng ch¤p hành
local m_bCanAutoLogic 	= 0
-- tñ ðµng ch¤p hành khoäng cách  ð½n v¸ ms
local m_nTickTime 		= 200

--PreLoad
function LongwenLevelUp_PreLoad()
	this:RegisterEvent("UI_COMMAND",true)
	this:RegisterEvent("UPDATE_LW_LEVELUP")
	this:RegisterEvent("AFTER_UPDATE_LW_LEVELUP_CONFIRM")
	this:RegisterEvent("AFTER_UPDATE_LW_BIND_CONFIRM")
	this:RegisterEvent("MONEY_CHANGE_EX",false);
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false);
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false);
end

--OnLoad
function LongwenLevelUp_OnLoad()
end

--OnEvent
function LongwenLevelUp_OnEvent(event)

	if (event == "UI_COMMAND" and tonumber(arg0) == m_UI_NUM) then

		LongwenLevelUp_BeginCareObj( Get_XParam_INT(0) );
		m_UIType = Get_XParam_INT(1)

		--if m_UIType == UI_TYPE_COMPOUND then
		--end

		LongwenLevelUp_Update(-1)
		LongwenLevelUp_Update_Sub(-1)
		LongwenLevelUp_Update_Stuff(-1)
		LongwenLevelUp_Item_Change(-1)
		this:Show();
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 20150520 and this:IsVisible()) then

		-- näy sinh cái m¾i loÕi hình  1  thành công näy sinh cái m¾i; 2 th¤t bÕi näy sinh cái m¾i
		local nRefreshType = Get_XParam_INT(0)

		-- th¤t bÕi, nªu còn tÕi tñ ðµng thång c¤p, li«n c¤p ðóng
		if 2 == nRefreshType then
			-- ðóng cØa tñ ðµng thång c¤p
			if 1 == m_bOpenAutoLogic then
				LongwenLevelUp_AutoUpClose()
			end		
			return
		end

		-- tñ ðµng bö thêm vào tài li®u ån kh¾p
		local YuLingLW = Get_XParam_INT(1)
		local LWbagIndex = 0
		local YlbagIndex = 0
		if YuLingLW == 1 then			
			--nh§n ðßþc buµc ð¸nh hþp lý tính Long Vån
			LWbagIndex =PlayerPackage:GetValidLwForLevelUp(1)
			if LWbagIndex == -1 then
			--phi buµc ð¸nh hþp lý tính Long Vån
				LWbagIndex =PlayerPackage:GetValidLwForLevelUp(0)
			end
			
			if LWbagIndex == -1 then
				LWbagIndex = PlayerPackage:GetValidZwForLevelUp(m_YuLinStuff[1].item,1)
				if LWbagIndex == -1 then
					LWbagIndex = PlayerPackage:GetValidZwForLevelUp(m_YuLinStuff[2].item,0)
				end
				if LWbagIndex ~= -1 then
					m_YuLinFlag = 1
				end
			end
			
			if LWbagIndex >= 0 then
				local theAction = EnumAction(LWbagIndex, "packageitem");
				LongwenLevelUp_Object2:SetActionItem(theAction:GetID());
				LifeAbility : Lock_Packet_Item(LWbagIndex,1);
				m_Equip_Item = LWbagIndex
			end
		elseif YuLingLW == 2 then	
			if Get_XParam_INT(2) ~= -1 then
				YlbagIndex = Get_XParam_INT(2)
			else		
				YlbagIndex = PlayerPackage:GetValidZwForLevelUp(m_YuLinStuff[1].item,1)
				if YlbagIndex == -1 then
					YlbagIndex = PlayerPackage:GetValidZwForLevelUp(m_YuLinStuff[2].item,0)
				end
				
				if  YlbagIndex == -1 then
					YlbagIndex =PlayerPackage:GetValidLwForLevelUp(1)
					if YlbagIndex == -1 then
					--phi buµc ð¸nh hþp lý tính Long Vån
						YlbagIndex =PlayerPackage:GetValidLwForLevelUp(0)
					end
					if LWbagIndex ~= -1 then
						m_YuLinFlag = 0
					end
				end
			end
			if YlbagIndex >= 0 then
				local theAction = EnumAction(YlbagIndex, "packageitem");
				LongwenLevelUp_Object2:SetActionItem(theAction:GetID());
				LifeAbility : Lock_Packet_Item(YlbagIndex,1);
				m_Equip_Item = YlbagIndex
			end
		end

		if LWbagIndex == -1 and YlbagIndex == -1 then
			LongwenLevelUp_Object2:SetActionItem(-1);
			LifeAbility : Lock_Packet_Item(m_Equip_Item,0);
			m_Equip_Item = -1			
		
			LongwenLevelUp_Object3:SetActionItem(-1);
			LifeAbility : Lock_Packet_Item(m_Stuff_Item,0);
			m_Stuff_Item = -1;
		else
			--nh§n ðßþc buµc ð¸nh hþp lý tính chú vån
			LongwenLevelUp_Update_Stuff(m_Stuff_Item)

			if m_Stuff_Item == -1 then

				local ZwbagIndex = -1
			--	if (ZWTabIndexList[zwTabIndex]==nil) then
			--		PushDebugMessage(zwTabIndex)
			--	end
				if (ZWTabIndexList[zwTabIndex]~=nil) then
					ZwbagIndex =PlayerPackage:GetValidZwForLevelUp(ZWTabIndexList[zwTabIndex].item1,1)
					if ZwbagIndex == -1 then
				--phi buµc ð¸nh hþp lý tính Long Vån
						ZwbagIndex =PlayerPackage:GetValidZwForLevelUp(ZWTabIndexList[zwTabIndex].item2,0)
					end
				end

				if ZwbagIndex == -1 then
			-- chú vån biªn m¤t
					LongwenLevelUp_Object3:SetActionItem(-1);
					LifeAbility : Lock_Packet_Item(m_Stuff_Item,0);
					m_Stuff_Item = -1
				elseif ZwbagIndex >= 0 then
					local theAction = EnumAction(ZwbagIndex, "packageitem");
					LongwenLevelUp_Object3:SetActionItem(theAction:GetID());
					LifeAbility : Lock_Packet_Item(ZwbagIndex,1);
					m_Stuff_Item = ZwbagIndex
				end
			end
		end
		LongwenLevelUp_UICheck()

		-- PushDebugMessage("tñ ðµng bö thêm vào tài li®u ån kh¾p")

		if 1 == m_bOpenAutoLogic and 1 == m_bCanAutoLogic then
			-- PushDebugMessage("1 == m_bOpenAutoLogic and 1 == m_bCanAutoLogic")

			-- ð£c thù tình hu¯ng xØ lý, nªu phía trß¾c chï dùng ð¬ chú vån tài li®u, nhßng là chú vån hao hªt, dß¾i loÕi tình hu¯ng này gián ðoÕn tñ ðµng ån kh¾p
			if zwTabIndex > 0 and m_Stuff_Item < 0 and nil ~= ZWTabIndexList[zwTabIndex] then
				local strItemName = DataPool:Lua_GetItemNameByIndex(ZWTabIndexList[zwTabIndex].item1)
				local strMsg = ScriptGlobal_Format("#{LWDJ_170921_39}", strItemName)
				zwTabIndex = -1
				-- ðóng cØa tñ ðµng thång c¤p
				-- LongwenLevelUp_AutoUpClose()
				MessageBoxSelf3("LongwenLevelUp_OnComfirmedBack", {["Content"] = strMsg,["Type"] = "YesNo", })
				return 
			end

			SetTimer("LongwenLevelUp","LongwenLevelUp_OnTimer()", m_nTickTime)
			
		elseif 1 == m_bOpenAutoLogic and 0 == m_bCanAutoLogic then
			-- ðóng cØa tñ ðµng thång c¤p
			LongwenLevelUp_AutoUpClose()
			-- PushDebugMessage("m_bOpenAutoLogic"..m_bOpenAutoLogic.."m_bCanAutoLogic"..m_bCanAutoLogic)
		else
			-- PushDebugMessage("m_bOpenAutoLogic"..m_bOpenAutoLogic.."m_bCanAutoLogic"..m_bCanAutoLogic)
		end

	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if m_Equip_Idx ~= -1 and m_Equip_Item ~= -1 then
			LongwenLevelUp_Update_Stuff(tonumber(arg1))
		else
			if m_Equip_Idx ~= -1 then
				nLWData_2 = SuperTooltips:GetAuthorInfo()
				LongwenLevelUp_Update_Sub( tonumber(arg1) )
			else
				nLWData_1 = SuperTooltips:GetAuthorInfo()
				LongwenLevelUp_Update( tonumber(arg1) )
			end
		end

	elseif (event == "MONEY_CHANGE_EX" and this:IsVisible()) then
		LongwenLevelUp_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));

	elseif (event == "MONEYJZ_CHANGE_EX" and this:IsVisible()) then
		LongwenLevelUp_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))

	elseif (event == "UI_COMMAND" and tonumber(arg0) == 1000000056 and this:IsVisible()) then
		local nIndex1 = Get_XParam_INT(0)
		local nIndex2 = Get_XParam_INT(1)
		local nIndex3 = Get_XParam_INT(2)
		if nIndex1 ~= nil and tonumber(nIndex1) == m_Equip_Idx then
			LongwenLevelUp_Item_Change(m_Equip_Idx)

		elseif  nIndex2 ~= nil and tonumber(nIndex2) == m_Equip_Item then
			LongwenLevelUp_Update_Sub(m_Equip_Item)

		elseif  nIndex3 ~= nil and tonumber(nIndex3) == m_Stuff_Item then
			LongwenLevelUp_Update_Stuff(m_Stuff_Item)
		end

	elseif (event == "AFTER_UPDATE_LW_BIND_CONFIRM" and this:IsVisible()) then
		LongwenLevelUp_OK_Clicked_Confirm()

	elseif (event == "AFTER_UPDATE_LW_LEVELUP_CONFIRM" and this:IsVisible()) then
		LongwenLevelUp_OK_Clicked_Continue()

	end
end

function LongwenLevelUp_OnTimer()
	LongwenLevelUp_OnLevelUpOnce()
	KillTimer("LongwenLevelUp_OnTimer()")
end

--Update UI
function LongwenLevelUp_Update(itemIdx)

	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then

		if m_UIType == UI_TYPE_COMPOUND then
			
			if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
				PushDebugMessage("#{LW_KVK_110704_07}") -- ?????????
				return
			end
			local main_lv = PlayerPackage:GetBagLWData(itemIdx, "LEVEL")
			if  main_lv ~= nil and main_lv >= 100 then
				PushDebugMessage("#{LW_KVK_110704_08}")  --????????????100?????????
				return
			end

			local sub_lv = PlayerPackage:GetBagLWData(m_Equip_Item, "LEVEL")
			if  main_lv ~= nil and sub_lv ~= nil and main_lv < sub_lv then
				PushDebugMessage("#{LW_KVK_110704_09}") --?????????????????????????????
				return
			end
			
		end

		if m_Equip_Idx ~= -1 then
			LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		end

		LongwenLevelUp_Object1:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(itemIdx,1);
		m_Equip_Idx = itemIdx

	else
		LongwenLevelUp_Object1:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		m_Equip_Idx = -1;
	end
	LongwenLevelUp_UICheck();

	if 1 == m_bOpenAutoLogic then	
		LongwenLevelUp_AutoUpOpen()
	else
		LongwenLevelUp_AutoUpClose()
	end

end

function LongwenLevelUp_Update_Sub(itemIdx)

	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then
		local YuLinFlag = 0

		if m_UIType == UI_TYPE_COMPOUND then
			local nItemIndex = PlayerPackage:GetItemTableIndex( itemIdx )
			for nindex=1, table.getn(m_YuLinStuff) do
				if m_YuLinStuff[nindex].item == nItemIndex then
					YuLinFlag = 1
					break
				end
			end
			
			

			if YuLinFlag == 0 then
				
				if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
					PushDebugMessage("#{LW_KVK_110704_07}") -- ?????????
					return
				end
				local main_lv = PlayerPackage:GetBagLWData(m_Equip_Idx  , "LEVEL")
				local sub_lv = PlayerPackage:GetBagLWData(itemIdx  , "LEVEL")
				if  main_lv ~= nil and sub_lv ~= nil and main_lv < sub_lv then
					PushDebugMessage("#{LW_KVK_110704_11}") --?????????????????????????????
					return
				end
			end
		end

		m_YuLinFlag = YuLinFlag
		if m_Equip_Item ~= -1 then
			LifeAbility : Lock_Packet_Item(m_Equip_Item,0);
		end
		LongwenLevelUp_Object2:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(itemIdx,1);
		m_Equip_Item = itemIdx
	else
		LongwenLevelUp_Object2:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Item,0);
		m_Equip_Item = -1;
	end
	LongwenLevelUp_UICheck()
end

--Update UI
function LongwenLevelUp_Update_Stuff(itemIdx)		--????

	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then

		if m_UIType == UI_TYPE_COMPOUND then

			local nFlag = 0
			local nNum = table.getn(m_LevelupStuff)
			local nItemIndex = PlayerPackage:GetItemTableIndex( itemIdx )
			for nIndex = 1, nNum do
				if nItemIndex == m_LevelupStuff[nIndex].item then
					nFlag = 1
					break
				end
			end

			if nFlag ~= 1 then
				PushDebugMessage("#{LW_KVK_110704_59}") --???????????
				return
			end

			if PlayerPackage:IsLock( itemIdx ) == 1 then
				PushDebugMessage("#{LW_KVK_110704_60}")	--????????????????
				return
			end
		end

		if m_Stuff_Item ~= -1 then
			LifeAbility : Lock_Packet_Item(m_Stuff_Item,0);
		end

		LongwenLevelUp_Object3:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(itemIdx,1);
		m_Stuff_Item = itemIdx

	else
		LongwenLevelUp_Object3:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Stuff_Item,0);
		m_Stuff_Item = -1;
	end
	LongwenLevelUp_UICheck();

end


function LongwenLevelUp_Item_Change(itemIdx)

	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then

		if m_UIType == UI_TYPE_COMPOUND then

			if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
				PushDebugMessage("#{LW_KVK_110704_07}") -- ?????????
				return
			end

			local main_lv = PlayerPackage:GetBagLWData(itemIdx, "LEVEL")

			if  main_lv ~= nil and main_lv >= 100 then
				PushDebugMessage("#{LW_KVK_110704_08}")		--????????????100?????????
				this:Hide()									--????
				return
			end

			local sub_lv = PlayerPackage:GetBagLWData(m_Equip_Item, "LEVEL")
			if  main_lv ~= nil and sub_lv ~= nil and main_lv < sub_lv then
				PushDebugMessage("#{LW_KVK_110704_09}") --?????????????????????????????
				return
			end
		end

		if m_Equip_Idx ~= -1 then
			LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		end

		LongwenLevelUp_Object1:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(itemIdx,1);
		m_Equip_Idx = itemIdx

	else
		LongwenLevelUp_Object1:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		m_Equip_Idx = -1;
	end
	LongwenLevelUp_UICheck();

end

--Care Obj
function LongwenLevelUp_BeginCareObj(obj_id)

	m_ObjCared = DataPool : GetNPCIDByServerID(obj_id);
	this:CareObject(m_ObjCared, 1);
end

--Auto_OK
function LongwenLevelUp_Auto_OK_Clicked(bComfirmed)

	if nil == bComfirmed then
		bComfirmed = 0
	end

	-- nªu ðang · tñ ðµng thång c¤p  t¡t ði
	if 1 == m_bOpenAutoLogic and 1 ~= bComfirmed then
		LongwenLevelUp_AutoUpClose()
		return
	end

	if m_Equip_Idx == -1 then
		PushDebugMessage("#{LWDJ_170921_40}")
		return
	end

	if m_Equip_Item == -1 then
		PushDebugMessage("#{LWDJ_170921_41}")
		return
	end

	local nHaveMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")

	if nHaveMoney < m_Money_COMPOUND then
		PushDebugMessage("#{LW_KVK_110704_13}")  --???????????????????
		return
	end

	LongwenLevelUp_AutoUpOpen()
	
end

-- tñ ðµng thång c¤p kh·i ðµng
function LongwenLevelUp_AutoUpOpen()
	-- hüy bö mau l© tång lên  LWDJ_170921_36
	LongwenLevelUp_QuickLevelUp : SetText("#{LWDJ_170921_36}")
	LongwenLevelUp_QuickLevelUp_Animate : Show()
	m_bOpenAutoLogic = 1	

	LongwenLevelUp_OK:Disable()
	
	SetTimer("LongwenLevelUp","LongwenLevelUp_OK_Clicked_Continue()", 500)
end

-- ðóng cØa tñ ðµng thång c¤p
function LongwenLevelUp_AutoUpClose()
	-- mau l© tång lên  LWDJ_170921_35
	LongwenLevelUp_QuickLevelUp : SetText("#{LWDJ_170921_35}")
	LongwenLevelUp_QuickLevelUp_Animate : Hide()
	m_bOpenAutoLogic = 0
	KillTimer("LongwenLevelUp_OK_Clicked_Continue()")

	LongwenLevelUp_OK:Enable()
end

--=========================================================
-- l¥n thÑ hai xác nh§n khuông H°i ði®u  ["Type"]"Ok"phän h°i giá tr¸ có"Ok"; ["Type"]"YesNo"phän h°i giá tr¸ có "Yes""No"
--=========================================================
function LongwenLevelUp_OnComfirmedBack(strRet)
	if nil == strRet then
		return
	end

	if "Yes" == strRet or "Ok" == strRet then
		LongwenLevelUp_Auto_OK_Clicked(1)
	end

	if "No" == strRet then
		-- ðóng cØa tñ ðµng thång c¤p
		LongwenLevelUp_AutoUpClose()
	end
end

--=========================================================
-- l¥n thÑ hai xác nh§n khuông H°i ði®u  ["Type"]"Ok"phän h°i giá tr¸ có"Ok"; ["Type"]"YesNo"phän h°i giá tr¸ có "Yes""No"
--=========================================================
function LongwenLevelUp_OnBindComfirmedBack(strRet)
	if nil == strRet then
		return
	end

	if "Yes" == strRet or "Ok" == strRet then
		LongwenLevelUp_OK_Clicked_Confirm()
	end

	if "No" == strRet then
		-- ðóng cØa tñ ðµng thång c¤p
		LongwenLevelUp_AutoUpClose()
	end
end

--OnOK
function LongwenLevelUp_OK_Clicked()
	LongwenLevelUp_OnLevelUpOnce()
end

-- ch¤p hành mµt l¥n thång c¤p thao tác
function LongwenLevelUp_OnLevelUpOnce()

	-- PushDebugMessage("LongwenLevelUp_OnLevelUpOnce")

	if m_Equip_Idx == -1 then
		PushDebugMessage("#{LWDJ_170921_40}")
		return 0
	end

	if m_Equip_Item == -1 then
		PushDebugMessage("#{LWDJ_170921_41}")
		return 0
	end

	if m_UIType == UI_TYPE_COMPOUND then

		local main_lv = PlayerPackage:GetBagLWData(m_Equip_Idx  , "LEVEL")
		if m_YuLinFlag == 0 then 
			local sub_lv = PlayerPackage:GetBagLWData(m_Equip_Item  , "LEVEL")

			if main_lv == nil or sub_lv == nil then
				return 0									--???????
			end

			if main_lv < sub_lv then
				PushDebugMessage("#{LW_KVK_110704_12}") --???????????????????????????????
				return 0
			end
		end

		local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")

		if selfMoney < needMoney then
			PushDebugMessage("#{LW_KVK_110704_13}")  --???????????????????

			-- ðóng cØa tñ ðµng thång c¤p
			if 1 == m_bOpenAutoLogic then
				LongwenLevelUp_AutoUpClose()
			end	

			return 0
		end

		--nªu chü Long Vån không buµc ð¸nh, thä tài li®u vùng trung du buµc ð¸nh Ðích, t¡c ðÕn l¥n thÑ hai xác nh§n khuông
		if PlayerPackage:GetItemBindStatusByIndex(m_Equip_Idx) ~= 1 and
			( PlayerPackage:GetItemBindStatusByIndex(m_Equip_Item) == 1 or ( m_Stuff_Item >= 0 and PlayerPackage:GetItemBindStatusByIndex(m_Stuff_Item) == 1 ) ) then
			-- PushEvent("UPDATE_LW_BIND_CONFIRM", "#{LWDJ_170921_26}")

			MessageBoxSelf3("LongwenLevelUp_OnBindComfirmedBack", {["Content"] = "#{LWDJ_170921_26}",["Type"] = "YesNo", })
		else
			LongwenLevelUp_OK_Clicked_Confirm()
		end

	end

	return 1
end

--Confirm
function LongwenLevelUp_OK_Clicked_Confirm()
	if m_Equip_Idx == -1 then
		PushDebugMessage("#{LWDJ_170921_40}")
		return
	end

	if m_Equip_Item == -1 then
		PushDebugMessage("#{LWDJ_170921_41}")
		return
	end

	if m_UIType == UI_TYPE_COMPOUND then

		if m_Stuff_Item >= 0 and main_lv == m_NeedConfirmLevel then

			local stuff_num = PlayerPackage:GetBagLWData(m_Equip_Idx  , "STUFF")

			local nCount = 0
			local nNum = table.getn(m_LevelupStuff)
			local nItemIndex = PlayerPackage:GetItemTableIndex( m_Stuff_Item )
			for nIndex = 1, nNum do
				if nItemIndex == m_LevelupStuff[nIndex].item then
					nCount = m_LevelupStuff[nIndex].num
					break
				end
			end

			if nCount + stuff_num > m_MaxStuffNum then
				PushEvent("UPDATE_LW_LEVELUP_CONFIRM")
			else
				LongwenLevelUp_OK_Clicked_Continue()
			end

		else
			LongwenLevelUp_OK_Clicked_Continue()
		end

	end
end

--OnContinue
function LongwenLevelUp_OK_Clicked_Continue()

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("Lw_Op_Do");
		Set_XSCRIPT_ScriptID(892003);
		Set_XSCRIPT_Parameter(0,TYPE_COMPOUND);
		Set_XSCRIPT_Parameter(1,m_Equip_Idx);
		Set_XSCRIPT_Parameter(2,m_Equip_Item);
		Set_XSCRIPT_Parameter(3,m_Stuff_Item);
		Set_XSCRIPT_ParamCount(4);
	Send_XSCRIPT();

	-- thång c¤p Long Vån vçn ðang giæ lÕi · cØa s± nµi
	local tEquip_Idx = m_Equip_Idx
	local theAction = EnumAction(tEquip_Idx, "packageitem")
	

	if theAction:GetID() ~= 0 then
		LongwenLevelUp_Object1:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(tEquip_Idx,1);
		m_Equip_Idx = tEquip_Idx
	else
		LongwenLevelUp_Object1:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		m_Equip_Idx = -1
	end
	-- tài li®u Long Vån biªn m¤t
	LongwenLevelUp_Object2:SetActionItem(-1);
	LifeAbility : Lock_Packet_Item(m_Equip_Item,0);
	m_Equip_Item = -1
	-- Chú Vån Huyªt Ng÷c biªn m¤t
--	LongwenLevelUp_Object3:SetActionItem(-1);
--	LifeAbility : Lock_Packet_Item(m_Stuff_Item,0);
	zwTabIndex =PlayerPackage:GetItemTableIndex(m_Stuff_Item)
--	m_Stuff_Item_Last =m_Stuff_Item
--	m_Stuff_Item = -1

end


--Right button clicked
function LongwenLevelUp_Resume_Equip()
	if 1 ~= LongwenLevelUp_CheckCanMoveItem() then
		return
	end
	LongwenLevelUp_Update(-1)
end

--Right button clicked
function LongwenLevelUp_Resume_Item()
	if 1 ~= LongwenLevelUp_CheckCanMoveItem() then
		return
	end
	LongwenLevelUp_Update_Sub(-1)
end

--Right button clicked
function LongwenLevelUp_Resume_Stuff()
	if 1 ~= LongwenLevelUp_CheckCanMoveItem() then
		return
	end
	LongwenLevelUp_Update_Stuff(-1)
end

-- hay không có th¬ di ðµng ðÕo cø, tñ ðµng th¶i ði¬m không cho thao tác 
function LongwenLevelUp_CheckCanMoveItem()
	if 1 == m_bOpenAutoLogic then
		-- PushDebugMessage("không cho ðµng")
		return 0
	else
		return 1
	end
end


function LongwenLevelUp_UICheck()
	LongwenLevelUp_SelfMoney:SetProperty("MoneyNumber", Player:GetData("MONEY"));
	LongwenLevelUp_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"));
	LongwenLevelUp_NeedMoney : SetProperty("MoneyNumber", 0)

	-- LongwenLevelUp_OK:Disable()
	-- LongwenLevelUp_QuickLevelUp:Disable()

	m_bCanAutoLogic = 0

	if m_Equip_Idx ~= -1 then
		needMoney = m_Money_COMPOUND
		LongwenLevelUp_NeedMoney : SetProperty("MoneyNumber", needMoney)
	end

	if m_Equip_Idx ~= -1 and m_Equip_Item ~= -1 then
		-- LongwenLevelUp_OK:Enable()
		-- LongwenLevelUp_QuickLevelUp:Enable()
		m_bCanAutoLogic = 1
	end
end

--close & cancel
function LongwenLevelUp_Close()
	this:Hide()
end

function LongwenLevelUp_Cancel_Clicked()
	this:Hide()
end

--handle Hide Event
function LongwenLevelUp_Frame_OnHiden()

	-- PushDebugMessage("LongwenLevelUp_Frame_OnHiden")

	LongwenLevelUp_AutoUpClose()
	
	LongwenLevelUp_Update(-1)
	LongwenLevelUp_Update_Sub(-1)
	LongwenLevelUp_Update_Stuff(-1)
	LongwenLevelUp_Item_Change(-1)
end


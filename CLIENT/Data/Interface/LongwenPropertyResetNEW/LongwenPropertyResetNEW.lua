-- Long Vån trùng ti¬n thuµc tính m£t biên
-- build 2019-7-25 15: 50: 56  Tiêu Dao TØ
local m_UI_NUM = 20110727
local m_ObjCared = -1
local m_Equip_Idx = -1

local UI_TYPE_PRORESET	= 1

local TYPE_COMPOUND		= 1
local TYPE_STARUP		= 2
local TYPE_PRORESET		= 3

local m_UIType = 0

--trùng ti¬n thuµc tính c¥n v§t ph¦m
local m_DepleteItem = 20310180		--??????????????
local m_NeedMoney   = {2000, 4000, 6000, 8000, 10000, 12000, 14000, 14000, 14000, 14000, 14000}	--???????????
local m_NeedItemNum = {1, 2, 3, 4, 5, 6, 7, 7, 7, 7, 7}			--??????????

local g_LongwenIsWashed =0


--PreLoad
function LongwenPropertyResetNEW_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_LW_PRORESET")
	this:RegisterEvent("UNIT_MONEY",false);
	this:RegisterEvent("MONEYJZ_CHANGE",false);
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false);
	this:RegisterEvent("EUQIPATTR_UPDATE_RECOIN")
	this:RegisterEvent("LW_ATTR_RECOIN_CONFIRM_OK");
	this:RegisterEvent("RESUME_ENCHASE_GEM");
end

--OnLoad
function LongwenPropertyResetNEW_OnLoad()
end

--OnEvent
function LongwenPropertyResetNEW_OnEvent(event)

	if (event == "UI_COMMAND" and tonumber(arg0) == m_UI_NUM) then
		LongwenPropertyResetNEW_BeginCareObj( Get_XParam_INT(0) );
		m_UIType = Get_XParam_INT(1)
		LongwenPropertyResetNEW_Clear(1)
		--LongwenPropertyResetNEW_Update(-1)
		this:Show()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if m_UIType == UI_TYPE_PRORESET then
			if arg1 ~= nil then
				LongwenPropertyResetNEW_Update( tonumber(arg1) )
			end
		end
	elseif event == "RESUME_ENCHASE_GEM" then
		if(tonumber(arg0) == 113) then
			LongwenPropertyResetNEW_TryClear()
		end
	elseif (event == "UNIT_MONEY" and this:IsVisible()) then
			LongwenPropertyResetNEW_HaveGoldNum:SetProperty("MoneyNumber", Player:GetData("MONEY"));
	elseif (event == "MONEYJZ_CHANGE" and this:IsVisible()) then

		LongwenPropertyResetNEW_HaveNum:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"));

	elseif (event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible()) then
		if arg0 ~= nil and tonumber(arg0) == m_Equip_Idx then
			LongwenPropertyResetNEW_Update(m_Equip_Idx)
		end
	elseif (event == "UI_COMMAND" and arg0 == "1000000061") then
		LongwenPropertyResetNEW_UpDateRecoin()

	elseif (event =="UI_COMMAND" and arg0 == "1000000060") then
		 LongwenPropertyResetNEW_Red()

	end
end
function LongwenPropertyResetNEW_Red()
	local arg1 = m_Equip_Idx
	LongwenPropertyResetNEW_Update(tonumber(arg1)) --?????~
end
--Update UI
function LongwenPropertyResetNEW_Update(itemIdx)

	local theAction = EnumAction(itemIdx, "packageitem")

	if theAction:GetID() ~= 0 then
		if m_UIType == UI_TYPE_PRORESET then
			if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
				PushDebugMessage("#{CXYH_140813_58}") -- ?????????
				return
			end
		end
		-- nªu Không cách nµi ðã có ð¯i Ñng v§t ph¦m, c¥n ðÕn mµt cái l¥n thÑ hai xác nh§n ……
		if m_Equip_Idx ~= -1 and itemIdx ~= m_Equip_Idx and  g_LongwenIsWashed == 1  then
			LongwenPropertyResetNEW_SendLW_AttrConfirm(itemIdx,1)
			return
		end

		LongwenPropertyResetNEW_Clear(1)
		if m_Equip_Idx ~= -1 then
			LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		end

		LongwenPropertyResetNEW_BeforeIcon:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(itemIdx,1);
		m_Equip_Idx = itemIdx
		LongwenPropertyResetNEW_AfterIcon:SetProperty("Image","set:CircularTaskTool33 image:CircularTaskTool33_6") --?????
		
		local str = DataPool:GetEnumEquipExtAttr(itemIdx)
		LongwenPropertyResetNEW_BeforeAttrFirst:SetText("#cFFCC00"..str)
		LongwenPropertyResetNEW_OK:Enable()

		LongwenPropertyResetNEW_UICheck();
	end
end

--Care Obj
function LongwenPropertyResetNEW_BeginCareObj(obj_id)

	m_ObjCared = DataPool : GetNPCIDByServerID(obj_id);
	this:CareObject(m_ObjCared, 1);
end

--OnOK
function LongwenPropertyResetNEW_OK_Clicked()
	if m_Equip_Idx == -1 then
		return
	end

	-- phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZYXT_120528_16}")
		return
	end
	--phán ðoán, nªu thêm khóa t¡c không th¬ trùng ti¬n
	if PlayerPackage:IsLock(m_Equip_Idx) == 1 then
		PushDebugMessage("#{AQSJ_120608_12}")	-- ??????????????
		return
	end


	if m_UIType == UI_TYPE_PRORESET then
		local main_lv = PlayerPackage:GetBagLWData(m_Equip_Idx  , "LEVEL")
		local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
		local nNeedMoney = m_NeedMoney[math.floor(main_lv / 10) + 1]

		if selfMoney < nNeedMoney then
			PushDebugMessage("#{CXYH_140813_61}")  --???????????????????
			return
		end

		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("Lw_PropertyReset");
			Set_XSCRIPT_ScriptID(892003);
			Set_XSCRIPT_Parameter(0,m_Equip_Idx);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();




		-- thång c¤p Long Vån vçn ðang giæ lÕi · cØa s± nµi
		local tEquip_Idx = m_Equip_Idx
		local theAction = EnumAction(tEquip_Idx, "packageitem")
		if theAction:GetID() ~= 0 then
			LongwenPropertyResetNEW_BeforeIcon:SetActionItem(theAction:GetID());
			LifeAbility : Lock_Packet_Item(tEquip_Idx,1);
			m_Equip_Idx = tEquip_Idx
		else
			LongwenPropertyResetNEW_BeforeIcon:SetActionItem(-1);
			LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
			m_Equip_Idx = -1
		end

	end
end
--giæ lÕi Tân thuµc tính
function LongwenPropertyResetNEW_Tihuan_Clicked(nGiveUp)
--PushDebugMessage(g_LongwenIsWashed)
	if g_LongwenIsWashed ==1 then

 		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("DoRefreshLw_Property");
			Set_XSCRIPT_ScriptID(892003);
			Set_XSCRIPT_Parameter(0,m_Equip_Idx);
			Set_XSCRIPT_Parameter(1,nGiveUp);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
	end

		--thiªt trí trùng ti¬n trÕng thái
	g_LongwenIsWashed =0

	LongwenPropertyResetNEW_Clear(0)
	LongwenPropertyResetNEW_Update(m_Equip_Idx)
end


--Right button clicked
function LongwenPropertyResetNEW_Resume_Equip()
	LongwenPropertyResetNEW_Update(-1)
end


function LongwenPropertyResetNEW_UICheck()
	LongwenPropertyResetNEW_HaveGoldNum:SetProperty("MoneyNumber", Player:GetData("MONEY"));
	LongwenPropertyResetNEW_HaveNum:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"));
	LongwenPropertyResetNEW_WantNum : SetProperty("MoneyNumber", 0)
--	LongwenPropertyResetNEW_CaiLiaoText:SetText("")
	LongwenPropertyResetNEW_OK:Disable()

	needConfirm = 1

	local str = ""		--??????????????%s?
	local costItemNum = 0

	if m_Equip_Idx ~= -1 then

		local main_lv = PlayerPackage:GetBagLWData(m_Equip_Idx  , "LEVEL")
		if main_lv ~= nil and main_lv > 0 and main_lv <= 100 then

			local nNeedMoney = m_NeedMoney[math.floor(main_lv / 10) + 1]
			LongwenPropertyResetNEW_WantNum : SetProperty("MoneyNumber", nNeedMoney)

			costItemNum = m_NeedItemNum[math.floor(main_lv / 10) + 1]
			str = string.format("#cfff263T¸nh Vân ThuÖ #G%s#cfff263cái", tostring(costItemNum))
			LongwenPropertyResetNEW_ShuliangText:SetText(str)
		end

		LongwenPropertyResetNEW_OK:Enable()
	end
end

--close & cancel
function LongwenPropertyResetNEW_Close()

	--ðóng cØa ti«n cûng mu¯n ðªn cái l¥n thÑ hai xác nh§n
	if m_Equip_Idx ~= -1 and g_LongwenIsWashed == 1  then
		LongwenPropertyResetNEW_SendLW_AttrConfirm(m_Equip_Idx,0)
		return
	end
	LongwenPropertyResetNEW_Clear(1);
	this:Hide()
	StopCareObject_Enchase(m_ObjCared)
end

function LongwenPropertyResetNEW_Cancel_Clicked()
	LongwenPropertyResetNEW_Close()
end

--handle Hide Event
function LongwenPropertyResetNEW_Frame_OnHiden()
	LongwenPropertyResetNEW_Update(-1)
end

function LongwenPropertyResetNEW_Clear(cleanaction)

	g_LongwenIsWashed = 0
	g_LongwenPropertyReset_Confirm = -1

--	for i = 0, 6 do
--			local tempTextbefore =LongwenPropertyResetNEW_BeforeAttr..i
--			local tempTextafter =LongwenPropertyResetNEW_AfterAttr..i
--			tempTextbefore:SetText("")
--			tempTextafter:SetText("")
--	end

	LongwenPropertyResetNEW_BeforeAttrFirst:SetText("")
	LongwenPropertyResetNEW_AfterAttrFirst:SetText("")
	LongwenPropertyResetNEW_ShuliangText:SetText("")
	LongwenPropertyResetNEW_OK:Disable()
	LongwenPropertyResetNEW_AfterIcon:SetProperty("Image","")
--	LongwenPropertyResetNEW_Baoliu:Disable()
	LongwenPropertyResetNEW_Tihuan:Disable()
	if cleanaction == 1 then
		if m_Equip_Idx ~= -1 then
			LongwenPropertyResetNEW_BeforeIcon:SetActionItem(-1)
			LifeAbility:Lock_Packet_Item(m_Equip_Idx, 0)
			m_Equip_Idx = -1
		end
	end
end

function LongwenPropertyResetNEW_TryClear()
	if m_Equip_Idx ~= -1 and g_LongwenIsWashed == 1  then
		LongwenPropertyResetNEW_SendLW_AttrConfirm(m_Equip_Idx,2)
		return
	end

	LongwenPropertyResetNEW_Clear(1) --????????

end

function LongwenPropertyResetNEW_UpDateRecoin()

	local str = DataPool:Lua_GetRecoinEnumAttr()
	LongwenPropertyResetNEW_AfterAttrFirst:SetText("#cFFCC00"..str)
--	LongwenPropertyResetNEW_Baoliu:Enable()
	LongwenPropertyResetNEW_Tihuan:Enable()
	g_LongwenIsWashed =1
end


--gæi ði thay Long Vån thuµc tính l¥n thÑ hai xác nh§n
function LongwenPropertyResetNEW_SendLW_AttrConfirm(nIndex,keepopen)
	PushEvent("UI_COMMAND",1000000059,tostring(nIndex),tostring(keepopen))
end


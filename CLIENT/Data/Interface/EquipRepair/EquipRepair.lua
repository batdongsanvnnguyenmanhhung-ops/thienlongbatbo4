
-- [ QUFEI 2007-10-15 15:31 UPDATE BugID 26358 ]

local EQUIP_BUTTONS;
local EQUIP_QUALITY = -1;
local Need_Item = 0
local Need_Money =0
local Need_Item_Count = 0
local Bore_Count=0
local g_objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;
local g_targetId = -1
local g_sel_price = -1
local EQUIP_SHENQI_BEGIN = 10300000
local EQUIP_SHENQI_END = 10399999
local g_SaveEquip = -1

local g_nTotalPrice = 0
local g_nRepairLine = 0

local g_EquipRepair_SuperWeaponStartUpCommandList = 
{
	201208094, 201208093, 201208092, 201208091, 201208098
}

local g_EquipRepair_Frame_UnifiedPosition;
local EQUIP_ACTIONBUTTON ={}
local EQUIP_MASKBUTTON={}
local EQUIP_ANIMATEBTN={}
local g_ValidEquipPos={
1,15,14,3,5,4,6,11,12,13,
0,2,7,21,9,10
}
local g_CurSelect=-1
--	HEQUIP_WEAPON		=0,		//vû khí	WEAPON                    mû   vû khí   Y Phøc   vòng c±   kÜ th×a   trang phøc m¯t
--	HEQUIP_CAP			=1,		//mû	DEFENCE                   Hµ Kiên
--	HEQUIP_ARMOR		=2,		//Y Phøc	DEFENCE                   Hµ Uy­n
--	HEQUIP_CUFF			=3,		//cái bao tay	DEFENCE                   cái bao tay
--	HEQUIP_BOOT			=4,		//hài	DEFENCE                   ðai lßng
--	HEQUIP_SASH			=5,		//ðai lßng	DEFENCE                   hài
--	HEQUIP_RING			=6,		//nhçn	ADORN                     nhçn
--	HEQUIP_NECKLACE		=7,		//vòng c±	ADORN                     nhçn
--	HEQUIP_RIDER		=8,		//kÜ th×a	                          Hµ Phù
--	HEQUIP_BAG			=9,		//b÷c hành lý                             Hµ Phù
--	HEQUIP_BOX			=10,	//tß½ng cách                    
--	HEQUIP_RING_2		=11,	//ngß¶i thÑ hai nhçn	ADORN                   
--	HEQUIP_CHARM		=12,	//Hµ Phù	            ADORN               
--	HEQUIP_CHARM_2		=13,	//ngß¶i thÑ hai Hµ Phù	    ADORN               
--	HEQUIP_WRIST		=14,	//Hµ Uy­n	DEFENCE                   
--	HEQUIP_SHOULDER		=15,	//Hµ Kiên	DEFENCE     
--	HEQUIP_DRESS		=16,	//trang phøc m¯t                    
--	HEQUIP_RESERVE		=17,	//ám khí
--	HEQUIP_RESERVE_2	=18,	//võ h°n  20090702 Vega
--	HEQUIP_NUMBER,				//di­n viên trang b¸ ði¬m t±ng s¯
--	//m· rµng 64 cái trang b¸ ði¬m
--	//0 - 9
--	HEQUIPEX_LONGWEN		=	19,	//áo choàng -Long Vån  [chú ý] · t¤m cØ bên trong, phía trß¾c HEQUIP_NUMBERcùng HEQUIPEX_LONGWENð«u là 19! !
--	HEQUIPEX_RUNE,				//Linh Bài  2014Q2  Tân trang b¸  Vega 
--	HEQUIPEX_HXY,					//tß¾c v¸  hào hi®p ¤n  Vega 20141101
function EquipRepair_PreLoad()

	this:RegisterEvent("UI_COMMAND",true);
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false);
	this:RegisterEvent("UPDATE_EQUIP_REPAIR",true);--??
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false);--??
	this:RegisterEvent("MONEY_CHANGE_EX",false);
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false)
	this:RegisterEvent("REFRESH_EQUIP",false)--????
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--???????
end

function EquipRepair_OnLoad()
	EQUIP_BUTTONS = EquipRepair_Item
	EQUIP_ACTIONBUTTON={
	EquipRepair_1,EquipRepair_2,EquipRepair_3,EquipRepair_4,EquipRepair_5,EquipRepair_6,
	EquipRepair_7,EquipRepair_8,EquipRepair_9,EquipRepair_10,EquipRepair_11,EquipRepair_12,
	EquipRepair_13,EquipRepair_14,EquipRepair_15,EquipRepair_16
	}
	EQUIP_MASKBUTTON={
	EquipRepair_1_Mask,EquipRepair_2_Mask,EquipRepair_3_Mask,EquipRepair_4_Mask,EquipRepair_5_Mask,
	EquipRepair_6_Mask,EquipRepair_7_Mask,EquipRepair_8_Mask,EquipRepair_9_Mask,EquipRepair_10_Mask,
	EquipRepair_11_Mask,EquipRepair_12_Mask,EquipRepair_13_Mask,EquipRepair_14_Mask,EquipRepair_15_Mask,
	EquipRepair_16_Mask
	}
	EQUIP_ANIMATEBTN={
	EquipRepair_1_Animate,EquipRepair_2_Animate,EquipRepair_3_Animate,EquipRepair_4_Animate,EquipRepair_5_Animate,
	EquipRepair_6_Animate,EquipRepair_7_Animate,EquipRepair_8_Animate,EquipRepair_9_Animate,EquipRepair_10_Animate,
	EquipRepair_11_Animate,EquipRepair_12_Animate,EquipRepair_13_Animate,EquipRepair_14_Animate,EquipRepair_15_Animate,
	EquipRepair_16_Animate
	}
	g_EquipRepair_Frame_UnifiedPosition=EquipRepair_Frame:GetProperty("UnifiedPosition");
end

function EquipRepair_OnEvent(event)
--PushDebugMessage(event)
	--g_Npc_Name =	Target:GetDialogNpcName();
--	Th¥n khí thång tinh bài xích nhau
	if ( event == "UI_COMMAND" ) then
		if tonumber(arg0) == 19810313 then
			g_targetId = Get_XParam_INT(0)
			g_sel_price = Get_XParam_INT(1)

			EquipRepair_UpdateRepairLine(Get_XParam_INT(2), Get_XParam_INT(3))
			
			g_SaveEquip = -1
			if  g_sel_price == -1 then
				EquipRepair_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
				EquipRepair_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))

				if g_targetId == -1 then
					EquipRepair_DragTitle:SetText("#{VIPTQ_120221_17}")
				else
					EquipRepair_DragTitle:SetText("#{INTERFACE_XML_92}")
					g_objCared = DataPool : GetNPCIDByServerID(g_targetId);
					if g_objCared == -1 then
						PushDebugMessage("Dæ li®u máy chü có v¤n ð«");
						return;
					end
					BeginCareObject_EquipRepair()
				end
				EquipRepair_InitShowInEquip()
				this:Show();
			else
				if this:IsVisible() then
					--bi¬u hi®n giá
					EquipRepair_DemandMoney:SetProperty("MoneyNumber", g_sel_price)
--					g_sel_price = -1
				end
			end
		elseif 80502701 == tonumber(arg0) then
			-- Tân tång näy sinh cái m¾i
			if this:IsVisible() then
				if -1 ~= Get_XParam_INT(1) then
					g_sel_price = Get_XParam_INT(1)
					EquipRepair_DemandMoney:SetProperty("MoneyNumber", g_sel_price)
				end

				EquipRepair_UpdateRepairLine(Get_XParam_INT(2), Get_XParam_INT(3))
			end

		else
			for i, tempValue in g_EquipRepair_SuperWeaponStartUpCommandList do
				if tonumber(arg0) == tempValue then					
					EquipRepair_Close();
					return;
				end
			end
		end
	elseif ( event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible() ) then
		if arg0==nil or tonumber(arg0)==-1 then
			return
		end

		if g_SaveEquip ~= -1 and g_SaveEquip == tonumber(arg0) then
			g_CurSelect=EquipRepair_UpdateFail()
			g_SaveEquip = -1
		end
		if (g_CurSelect == tonumber(arg0) ) then
--		EquipRepair_Clear()
			EquipRepair_UpdateInBag(tonumber(arg0))
		end

	elseif( event == "UPDATE_EQUIP_REPAIR") then
		if arg0 ~= nil then
--			EquipRepair_Clear()
			EquipRepair_UpdateInBag(tonumber(arg0));
		end
	elseif( event == "RESUME_ENCHASE_GEM_EX" and this:IsVisible() ) then
		if (arg0~=nil and tonumber(arg0) == 33) then
			EquipRepair_Clear()
		end
	elseif (event == "ADJEST_UI_POS" ) then
		EquipRepair_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		EquipRepair_Frame_On_ResetPos()

	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide()
	elseif	( event == "MONEY_CHANGE_EX" and this:IsVisible()) then
		EquipRepair_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	elseif (event == "MONEYJZ_CHANGE_EX" and this:IsVisible()) then
		EquipRepair_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
	end
	if (event=="REFRESH_EQUIP" and this:IsVisible()) then
		if g_CurSelect>100 then
			EquipRepair_Clear()
		end
		EquipRepair_InitShowInEquip()
		if g_SaveEquip ~= -1 then
			local retSel=EquipRepair_UpdateFail()
			g_SaveEquip=-1
			if retSel>100 then
				EquipRepair_ActionButton_Clk(math.mod(retSel,100))
			end
		end
	end
end

--=========================================================
-- näy sinh cái m¾i trang b¸ sØa chæa tuyªn cùng mµt ki®n sØa chæa ti­n s±
--=========================================================
function EquipRepair_UpdateRepairLine(nTotalPrice, nRepairLine)

	if g_nRepairLine ~= nRepairLine then
		g_nRepairLine = nRepairLine
	end

	EquipRepair_Number : SetText(g_nRepairLine)

	if g_nTotalPrice ~= nTotalPrice then
		g_nTotalPrice = nTotalPrice
	end

	local nGold, nSilver, nCopper = Bank:TransformCoin(g_nTotalPrice);

	local strMoney = ""

	if 0 ~= nGold then
		strMoney = tostring(nGold).."#-14"
	end

	if 0 ~= nSilver then
		strMoney = strMoney..tostring(nSilver).."#-15"
	end

	strMoney = strMoney..tostring(nCopper).."#-16"

	EquipRepair_YijianXiuli : SetToolTip( ScriptGlobal_Format("#{YJXLZB_20220818_04}", strMoney) )
end

--=========================================================
-- sØa chæa tuyªn thay ð±i
--=========================================================
function EquipRepair_OnRepairLineChanged()
	local nCurRepairLine = tonumber(EquipRepair_Number : GetText())
	if nil == nCurRepairLine or nCurRepairLine < 0 then
		nCurRepairLine = 0
	end

	if nCurRepairLine ~= g_nRepairLine then
		-- x805027_SetEquipRepairLine( sceneId, selfId, nValue, targetId, bCurSelectedEquipIsEquiped, nCurSelectedEquipPos )
		-- ui-fixes-20261121: the server has no SetEquipRepairLine (a call that is not allowed drops the player): kept client side
		g_nRepairLine = nCurRepairLine
	end
end

--=========================================================
-- r¤t nhanh mµt ki®n sØa chæa
--=========================================================
function EquipRepair_OnQuickRepair()
	-- ch¤p hành mµt ki®n sØa chæa  nOpType 1, bình thß¶ng mµt ki®n sØa chæa  2, VIPmµt ki®n sØa chæa
	-- nComfirmForShenQi 0  chßa l¥n thÑ hai xác nh§n  1  xác nh§n sØ døng Th¥n H°n d¸ch  2  xác nh§n không ð¬ døng th¥n h°n d¸ch
	-- x805027_DoQuickRepairAllEquip( sceneId, selfId, targetId, nOpType, nYuanBaoPayFlag, nComfirmForShenQi )

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("DoQuickRepairAllEquip")
		Set_XSCRIPT_ScriptID(805027)
		Set_XSCRIPT_Parameter(0, g_targetId)
		Set_XSCRIPT_Parameter(1, 1)
		Set_XSCRIPT_Parameter(2, 1)
		Set_XSCRIPT_Parameter(3, 0)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()	
end

function EquipRepair_UpdateFail()
	local ActionEquip=nil
	if g_SaveEquip>100 then
		--trang b¸ v¸
		if g_ValidEquipPos[g_SaveEquip-100]==nil then
			return -1
		end
		ActionEquip=EnumAction(g_ValidEquipPos[g_SaveEquip-100], "equip")
	elseif g_SaveEquip>=0 then
		--tay nãi v¸
		ActionEquip = EnumAction(g_SaveEquip, "packageitem")
	end
	if ActionEquip==nil then
		return -1
	end
	if ActionEquip:GetID() == 0 then
		return -1
	end

	local nDur = ActionEquip : GetEquipDur()
	if nDur < 1.0 then
		if g_CurSelect == -1 then
			local nTimes = PlayerPackage : GetRemainRepairCount(g_ValidEquipPos[g_SaveEquip-100])
			if nTimes ~= 0 then
				return g_SaveEquip
			else
				PushDebugMessage("#{CZDYH_161122_11}")	--#H????????0????????????????	
			end
		end
	end
	return -1
end
function EquipRepair_InitShowInEquip()
	for i=1,16 do
		local ActionEquip=EnumAction(g_ValidEquipPos[i], "equip")
		
		if g_ValidEquipPos[i] == 21 then
			ActionEquip = DataPool:UnEnumActionEx(0,"equip")
		end
		if ActionEquip:GetID()~=0 then
			EQUIP_ACTIONBUTTON[i]:SetActionItem(ActionEquip:GetID())
			if ActionEquip:GetEquipDur()<0.1 then
				EQUIP_MASKBUTTON[i]:Show()
			else
				EQUIP_MASKBUTTON[i]:Hide()
			end
		else
			EQUIP_MASKBUTTON[i]:Hide()
		end
		EQUIP_ANIMATEBTN[i]:Hide()
	end

	-- EquipRepair_Number : SetProperty("DefaultEditBox", "True")
end

function EquipRepair_OnShown()
	EquipRepair_Clear()
end

function EquipRepair_Clear()
	if g_CurSelect>=0 then
		EQUIP_BUTTONS : SetActionItem(-1);
		if g_CurSelect>100 then
			EQUIP_ANIMATEBTN[g_CurSelect-100]:Hide()
		elseif g_CurSelect>=0 then
			LifeAbility : Lock_Packet_Item(g_CurSelect,0);
		end
		g_CurSelect=-1
	end

	EquipRepair_DemandMoney : SetProperty("MoneyNumber", 0);
	EquipRepair_Endurance_Num:SetText("")
end

function EquipRepair_UpdateInBag(pos0)
	local pos_packet = tonumber(pos0);
	local theAction = EnumAction(pos_packet, "packageitem");
	local ItemID = PlayerPackage : GetItemTableIndex(pos_packet)

	if theAction:GetID() ~= 0 then
		local EquipPoint = LifeAbility:Get_Equip_Point(pos_packet)
		if EquipPoint == -1 or EquipPoint == 8 
			or PlayerPackage:IsBagItemKFS(pos_packet) ==1 then --?????
			if EquipPoint ~= -1 then
				PushDebugMessage("V§t ph¦m này không c¥n sØa.")
			end
			return
		end
		if EquipPoint==16 then
			PushDebugMessage("#{XHRYH_170614_51}")
			return
		end

		local nEquipID = PlayerPackage : GetItemTableIndex(pos_packet)
		-- if nEquipID >= EQUIP_SHENQI_BEGIN and nEquipID <= EQUIP_SHENQI_END then
			-- --SetNotifyTip("#{XLSQ_20101209_01}")
			-- PushDebugMessage("#{XHRYH_170614_52}")
			-- return
		-- end
		--khä sØa chæa s¯ l¥n hay không Vi 0
		-- local nTimes = theAction : GetRemainRepairCount()
		-- if nTimes==0 then
			-- PushDebugMessage("#{XHRYH_170614_53}")
			-- return
		-- end
		local curDur,MaxDur= theAction:GetEquipDurValue()
		if curDur>=MaxDur then
			PushDebugMessage("#{XHRYH_170614_54}")
			return
		end
		EquipRepair_Clear()
		EQUIP_BUTTONS:SetActionItem(theAction:GetID());
		--làm cho phía trß¾c gì ðó biªn lßþng
		g_CurSelect = pos_packet
		LifeAbility : Lock_Packet_Item(pos_packet,1);
		if curDur<=10 then
			curDur="#cff0000"..curDur
		end
		local nValueText = ScriptGlobal_Format( "#{XHRYH_170608_16}", curDur, MaxDur )
		EquipRepair_Endurance_Num:SetText(nValueText)
		if ItemID < EQUIP_SHENQI_BEGIN or ItemID > EQUIP_SHENQI_END then
			-- Clear_XSCRIPT();
			-- 	Set_XSCRIPT_Function_Name("CalRepairPrice");
			-- 	Set_XSCRIPT_ScriptID(805027);
			-- 	Set_XSCRIPT_Parameter(0,math.floor(g_CurSelect/100));
			-- 	Set_XSCRIPT_Parameter(1,g_CurSelect);
			-- 	Set_XSCRIPT_Parameter(2,g_targetId);
			-- 	Set_XSCRIPT_ParamCount(3);
			-- Send_XSCRIPT();

			-- Clear_XSCRIPT()
				-- Set_XSCRIPT_Function_Name("AskRefreshCommonEquipRepairUI")
				-- Set_XSCRIPT_ScriptID(805027)
				-- Set_XSCRIPT_Parameter(0, g_targetId)
				-- Set_XSCRIPT_Parameter(1, math.floor(g_CurSelect/100))
				-- Set_XSCRIPT_Parameter(2, g_CurSelect)
				-- Set_XSCRIPT_ParamCount(3)
			-- Send_XSCRIPT()
		end
		g_SaveEquip=-1
	else

		EQUIP_BUTTONS:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(g_CurSelect,0);
		g_CurSelect = -1;
	end

end

function EquipRepair_OK_InEquip()
	
	--khä sØa chæa s¯ l¥n
	local ActionEquip=EnumAction(g_ValidEquipPos[g_CurSelect-100], "equip")
	if ActionEquip:GetID()==0 then
		PushDebugMessage("#{XHRYH_170608_24}")
		return
	end
	local nTimes = PlayerPackage : GetRemainRepairCount(g_ValidEquipPos[g_CurSelect-100])
	if nTimes<=0 then
		PushDebugMessage("#{XHRYH_170608_26}")
		return
	end
	local curDur,MaxDur= ActionEquip:GetEquipDurValue()
	
end

function EquipRepair_Buttons_Clicked()
	if g_CurSelect==-1 then
		PushDebugMessage("#{XHRYH_170608_24}")
		return
	end
	if g_CurSelect>100 then
		if g_ValidEquipPos[g_CurSelect-100]==nil then
			PushDebugMessage("#{XHRYH_170608_24}")
			return
		end
	end
	local ActionEquip=nil
	if g_CurSelect>100 then
		ActionEquip=EnumAction(g_ValidEquipPos[g_CurSelect-100], "equip")
	else
		ActionEquip=EnumAction(g_CurSelect, "packageitem")
	end
	--hæu hi®u phü
	if ActionEquip:GetID()==0 then
		PushDebugMessage("#{XHRYH_170608_24}")
		return
	end
	--th¥n khí?
	-- local nEquipID=0
	-- if g_CurSelect>100 then
		-- nEquipID= ActionEquip:GetItemTableIndex()
	-- else
		-- nEquipID = PlayerPackage: GetItemTableIndex(g_CurSelect)--có th¬ xác nh§p
	-- end
	-- if nEquipID >= EQUIP_SHENQI_BEGIN and nEquipID <= EQUIP_SHENQI_END then
		-- PushDebugMessage("#{XLSQ_20101209_01}")
		-- return
	-- end
	--khä sØa chæa s¯ l¥n?
	-- local nTimes = PlayerPackage : GetRemainRepairCount(g_ValidEquipPos[g_CurSelect-100])
	-- if nTimes<=0 then
		-- PushDebugMessage("#{XHRYH_170608_26}")
		-- return
	-- end
	--ti­n ðü không?
	local playerMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	if playerMoney<g_sel_price then
		local ValueTip = ScriptGlobal_Format( "#{XHRYH_170614_56}", g_sel_price )
		PushDebugMessage(ValueTip)
		return
	end
	
	-- local enterID = 2;
	-- if targetId ~= -1 then enterID = 0; end
	-- m£t trên này targetIdbình thß¶ng không t°n tÕi, là cái nil, n½i này l· bút, vì không thay ð±i biªn ngoÕi võng trÕng hu¯ng, trñc tiªp phú giá tr¸ 0
	
	local enterID = 0

	if g_CurSelect>100 then
		-- Clear_XSCRIPT();
		-- 	Set_XSCRIPT_Function_Name("OnEquipRepairofEquip");
		-- 	Set_XSCRIPT_ScriptID(805027);
		-- 	Set_XSCRIPT_Parameter(0,enterID);
		-- 	Set_XSCRIPT_Parameter(1,g_targetId);
		-- 	Set_XSCRIPT_Parameter(2,g_ValidEquipPos[g_CurSelect-100]);
		-- 	Set_XSCRIPT_ParamCount(3);
		-- Send_XSCRIPT();

		-- x805027_OnEquipRepairNew(sceneId, selfId, targetId, bEquipedEquip, nRepairEquipPos, nCaiLiaoPos, nYuanBaoPayFlag, nEnterID)
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OnEquipRepairNew")
			Set_XSCRIPT_ScriptID(805027)
			Set_XSCRIPT_Parameter(0, g_targetId)
			Set_XSCRIPT_Parameter(1, 1)
			Set_XSCRIPT_Parameter(2, g_ValidEquipPos[g_CurSelect-100])
			Set_XSCRIPT_Parameter(3, -1)
			Set_XSCRIPT_Parameter(4, 1)
			Set_XSCRIPT_Parameter(5, enterID)
			Set_XSCRIPT_ParamCount(6)
		Send_XSCRIPT()

		g_SaveEquip = g_CurSelect
		EquipRepair_Clear();
	else
		-- Clear_XSCRIPT();
		-- 	Set_XSCRIPT_Function_Name("OnEquipRepair");
		-- 	Set_XSCRIPT_ScriptID(805027);
		-- 	Set_XSCRIPT_Parameter(0,enterID);
		-- 	Set_XSCRIPT_Parameter(1,g_targetId);
		-- 	Set_XSCRIPT_Parameter(2,g_CurSelect);
		-- 	Set_XSCRIPT_ParamCount(3);
		-- Send_XSCRIPT();

		-- x805027_OnEquipRepairNew(sceneId, selfId, targetId, bEquipedEquip, nRepairEquipPos, nCaiLiaoPos, nYuanBaoPayFlag, nEnterID)
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OnEquipRepairNew")
			Set_XSCRIPT_ScriptID(805027)
			Set_XSCRIPT_Parameter(0, g_targetId)
			Set_XSCRIPT_Parameter(1, 0)
			Set_XSCRIPT_Parameter(2, g_CurSelect)
			Set_XSCRIPT_Parameter(3, -1)
			Set_XSCRIPT_Parameter(4, 1)
			Set_XSCRIPT_Parameter(5, enterID)
			Set_XSCRIPT_ParamCount(6)
		Send_XSCRIPT()
		g_SaveEquip = g_CurSelect
		EquipRepair_Clear();
	end
end

function EquipRepair_Close()
	EquipRepair_Clear();
	StopCareObject_EquipRepair()
	this:Hide()
end

function EquipRepair_Cancel_Clicked()
	EquipRepair_Close();
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject_EquipRepair()
	this:CareObject(g_objCared, 1, "EquipRepair");
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_EquipRepair(g_objCaredId)

	this:CareObject(g_objCared, 0, "EquipRepair");
	g_objCared = -1;

end

function EquipRepair_Frame_On_ResetPos()
  EquipRepair_Frame:SetProperty("UnifiedPosition", g_EquipRepair_Frame_UnifiedPosition);
end

--ðãi sØa chæa trang b¸ rØa sÕch
function EquipRepair_Item_RClick()
	EquipRepair_Clear()
end

function EquipRepair_ActionButton_Clk(index)
	if g_ValidEquipPos[index]==nil then
		return
	end
--	g_CurSelect=-1
	--ðßþc tuy¬n ==ti«n ch÷n  phän h°i
	if g_CurSelect==100+index then
		return
	end

	--trß¾c m£t lña ch÷n chính là phü hþp yêu c¥u
	--m£c
	local ActionEquip=EnumAction(g_ValidEquipPos[index], "equip")
	if ActionEquip:GetID()~=0 then
	else
		PushDebugMessage("#{XHRYH_170608_25}")
		return
	end

	--th¥n khí phü
	local nEquipID= ActionEquip:GetItemTableIndex()
	-- if nEquipID >= EQUIP_SHENQI_BEGIN and nEquipID <= EQUIP_SHENQI_END then
		-- PushDebugMessage("#{XHRYH_170614_52}")
		-- return
	-- end
	--khä sØa chæa s¯ l¥n hay không Vi 0
	local nTimes = PlayerPackage : GetRemainRepairCount(g_ValidEquipPos[index])
	if nTimes==0 then
		PushDebugMessage("#{XHRYH_170614_53}")
		return
	end
	--b«n ðµ ð¥y phü
	local curDur,MaxDur= ActionEquip:GetEquipDurValue()
	if curDur>=MaxDur then
		PushDebugMessage("#{XHRYH_170608_27}")
		return
	end

	--có th¬ ð¬ vào, rØa sÕch bän ghi chép
	if g_CurSelect>100 then
		EQUIP_ANIMATEBTN[g_CurSelect-100]:Hide()
	elseif g_CurSelect>=0 then
		--trang b¸ v¸ hüy bö
		LifeAbility : Lock_Packet_Item(g_CurSelect,0);
	end

	--ð¬ vào ån kh¾p
	g_CurSelect = index+100;
	EQUIP_ANIMATEBTN[index]:Show()
	EQUIP_BUTTONS:SetActionItem(ActionEquip:GetID());
	if curDur<=10 then
		curDur="#cff0000"..curDur
	end
	local nValueText = ScriptGlobal_Format( "#{XHRYH_170608_16}", curDur, MaxDur )
	EquipRepair_Endurance_Num:SetText(nValueText)

	--thïnh c¥u tiêu phí
	-- Clear_XSCRIPT();
	-- 	Set_XSCRIPT_Function_Name("CalRepairPrice");
	-- 	Set_XSCRIPT_ScriptID(805027);
	-- 	Set_XSCRIPT_Parameter(0, math. Floor(g_CurSelect/100)); --1 tö vë trang b¸ v¸; 0 tö vë tay nãi v¸
	-- 	Set_XSCRIPT_Parameter(1,g_ValidEquipPos[index]);
	-- 	Set_XSCRIPT_Parameter(2,g_targetId);
	-- 	Set_XSCRIPT_ParamCount(3);
	-- Send_XSCRIPT();

	-- Clear_XSCRIPT()
		-- Set_XSCRIPT_Function_Name("AskRefreshCommonEquipRepairUI")
		-- Set_XSCRIPT_ScriptID(805027)
		-- Set_XSCRIPT_Parameter(0, g_targetId)
		-- Set_XSCRIPT_Parameter(1, math.floor(g_CurSelect/100))
		-- Set_XSCRIPT_Parameter(2, g_ValidEquipPos[index])
		-- Set_XSCRIPT_ParamCount(3)
	-- Send_XSCRIPT()

	g_SaveEquip=-1
end
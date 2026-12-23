-- Long Vån m· rµng thuµc tính thång c¤p m£t biên
-- build 2019-7-24 20: 32: 25  Tiêu Dao TØ
local m_UI_NUM = 20110730
local m_ObjCared = -1
local m_Equip_Idx = -1
local m_LWInfo = ""

--m· rµng thuµc tính thång c¤p loÕi hình
local UI_TYPE_ATTRLEVELUP_HP		= 0		--???
local UI_TYPE_ATTRLEVELUP_RESIST	= 1		--??
local UI_TYPE_ATTRLEVELUP_BUFF		= 2		--????

--c¤p phøc vø khí truy«n t¯ng tham s¯
local TYPE_COMPOUND				= 1
local TYPE_STARUP				= 2
local TYPE_PRORESET				= 3
local TYPE_ATTRSTUDY_HP			= 4
local TYPE_ATTRSTUDY_BUFF		= 5
local TYPE_ATTRSTUDY_RESIST		= 6
local TYPE_ATTRLEVELUP_HP		= 7
local TYPE_ATTRLEVELUP_BUFF		= 8
local TYPE_ATTRLEVELUP_RESIST	= 9

--cái khác
local m_UIType = -1
local m_needMoney = 0
local m_needConfirm = 1
local m_DefaultHight = 400	--??????
local m_FrameHight = 440	--????
local m_FrameHight2 = 460

local m_DepleteItemHp		= { 20310181, 20310189 }	--???·?
local m_DepleteItemResist	= { 20310182, 20310190 }	--???·?
local m_DepleteItemBuff		= { 20310183, 20310191 }	--???·?
local m_DepleteItemNum      = {20,30,50,70,90,120,150,180,200}


--PreLoad-LongwenExtraPropertyUp.lua
function LongwenExtraPropertyUp_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UNIT_MONEY");
	this:RegisterEvent("MONEYJZ_CHANGE");
	this:RegisterEvent("PACKAGE_ITEM_CHANGED");
	this:RegisterEvent("AFTER_UPDATE_LW_BIND_CONFIRM")
end

--OnLoad
function LongwenExtraPropertyUp_OnLoad()
end

--OnEvent
function LongwenExtraPropertyUp_OnEvent(event)

	if (event == "UI_COMMAND" and tonumber(arg0) == m_UI_NUM) then
		
		LongwenExtraPropertyUp_BeginCareObj( Get_XParam_INT(0) );
		m_UIType = Get_XParam_INT(1)
		
		LongwenExtraPropertyUp_Update(-1)
		LongwenExtraPropertyUp_Item_Change(-1)
		LongwenExtraPropertyUp_UICheck()
		this:Show();

	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if m_UIType == UI_TYPE_ATTRLEVELUP_HP then					--?????
			
			if arg1 ~= nil then
				LongwenExtraPropertyUp_Update( tonumber(arg1) )
			end
			
		elseif m_UIType == UI_TYPE_ATTRLEVELUP_RESIST then			--??????
			
			if arg1 ~= nil then
				LongwenExtraPropertyUp_Update( tonumber(arg1) )
			end
			
		elseif m_UIType == UI_TYPE_ATTRLEVELUP_BUFF then			--??BUFF??
			
			if arg1 ~= nil then
				LongwenExtraPropertyUp_Update( tonumber(arg1) )
			end
			
		end
	elseif (event == "UNIT_MONEY" and this:IsVisible()) then
		LongwenExtraPropertyUp_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));

	elseif (event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		LongwenExtraPropertyUp_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))

	elseif (event == "PACKAGE_ITEM_CHANGED" and this:IsVisible()) then
		if arg0 ~= nil and tonumber(arg0) == m_Equip_Idx then
			LongwenExtraPropertyUp_Item_Change(m_Equip_Idx)
		end
		
	elseif (event == "UI_COMMAND" and arg0 == "1000000056" and this:IsVisible()) then
		LongwenExtraPropertyUp_OK_Clicked_Continue()
		
	end
end

--Update UI
function LongwenExtraPropertyUp_Update(itemIdx)
	
	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then
		
		if m_UIType == UI_TYPE_ATTRLEVELUP_HP or m_UIType == UI_TYPE_ATTRLEVELUP_RESIST or m_UIType == UI_TYPE_ATTRLEVELUP_BUFF then
			if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
				PushDebugMessage("#{LW_KVK_110704_07}")				--?????????
				return
			end
		end
		m_LWInfo = SuperTooltips:GetAuthorInfo();		
		if m_UIType == UI_TYPE_ATTRLEVELUP_HP then					--?????
			local nId = PlayerPackage:LuaGetBagLWData(itemIdx,1)
			PushDebugMessage(""..nId)
			if nId ~= nil and nId > 0 then
				if nId ~= nil and nId >= 10 then
					PushDebugMessage("#{LW_KVK_110704_36}")			--????????????????????10?????????
					return
				end
			else
				PushDebugMessage("#{LW_KVK_110704_55}")				--?????????????
				return
			end
			
		elseif m_UIType == UI_TYPE_ATTRLEVELUP_RESIST then			--??????
			local nId = PlayerPackage:LuaGetBagLWData(itemIdx,2)
			if nId ~= nil and nId > 0 then
				if nId ~= nil and nId >= 10 then
					PushDebugMessage("#{LW_KVK_110704_38}")			--????????????????????10?????????
					return
				end
			else
				PushDebugMessage("#{LW_KVK_110704_55}")				--?????????????
				return
			end
			
		elseif m_UIType == UI_TYPE_ATTRLEVELUP_BUFF then			--??BUFF??
			local nId = PlayerPackage:LuaGetBagLWData(itemIdx,3)
			if nId ~= nil and nId > 0 then
				if nId ~= nil and nId >= 10 then
					PushDebugMessage("#{LW_KVK_110704_40}")			--????????????????????10?????????
					return
				end
			else
				PushDebugMessage("#{LW_KVK_110704_55}")				--?????????????
				return
			end
			
		end
		
		if m_Equip_Idx ~= -1 then
			LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		end

		LongwenExtraPropertyUp_Object:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(itemIdx,1);
		m_Equip_Idx = itemIdx

	else
		LongwenExtraPropertyUp_Object:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		m_Equip_Idx = -1;
	end
	
	LongwenExtraPropertyUp_UICheck();
end


function LongwenExtraPropertyUp_Item_Change(itemIdx)

	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then
		
		if m_UIType == UI_TYPE_ATTRLEVELUP_HP or m_UIType == UI_TYPE_ATTRLEVELUP_RESIST or m_UIType == UI_TYPE_ATTRLEVELUP_BUFF then
			if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
				PushDebugMessage("#{LW_KVK_110704_07}")				--?????????
				return
			end
		end
		
		if m_UIType == UI_TYPE_ATTRLEVELUP_HP then					--?????
			local nId = PlayerPackage:LuaGetBagLWData(itemIdx,1)
			if nId ~= nil and nId > 0 then
			else
				this:Hide()
				return
			end
			
		elseif m_UIType == UI_TYPE_ATTRLEVELUP_RESIST then			--??????
			local nId = PlayerPackage:LuaGetBagLWData(itemIdx,2)
			if nId ~= nil and nId > 0 then
			else
				this:Hide()
				return
			end
			
		elseif m_UIType == UI_TYPE_ATTRLEVELUP_BUFF then			--??BUFF??
			local nId = PlayerPackage:LuaGetBagLWData(itemIdx,3)
			if nId ~= nil and nId > 0 then
			else
				this:Hide()
				return
			end
			
		end
		
		if m_Equip_Idx ~= -1 then
			LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		end
		
		LongwenExtraPropertyUp_Object:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(itemIdx,1);
		m_Equip_Idx = itemIdx
		
	else
		LongwenExtraPropertyUp_Object:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		m_Equip_Idx = -1;
	end
	LongwenExtraPropertyUp_UICheck();
	
end

--Care Obj
function LongwenExtraPropertyUp_BeginCareObj(obj_id)

	m_ObjCared = DataPool : GetNPCIDByServerID(obj_id);
	this:CareObject(m_ObjCared, 1);
end

--OnOK [xác nh§n cái nút]
function LongwenExtraPropertyUp_OK_Clicked()
	if m_Equip_Idx == -1 then
		return
	end

	if m_UIType == UI_TYPE_ATTRLEVELUP_HP or m_UIType == UI_TYPE_ATTRLEVELUP_RESIST or m_UIType == UI_TYPE_ATTRLEVELUP_BUFF then
		
		-- phán ðoán ngß¶i ch½i tài li®u hay không cûng ðü
		
		local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
		if selfMoney < m_needMoney then
			PushDebugMessage("#{LW_KVK_110704_13}")  --???????????????????
			return
		end
		
		if m_UIType == UI_TYPE_ATTRLEVELUP_HP then
			-- ki¬m tra buµc ðính ß¾c hu¯ng
			local nBindState = PlayerPackage:GetItemBindStatusByIndex(m_Equip_Idx)
			local isNeedConfirm = 0
			if nBindState ~= 1 then
				for i, tbIndex in ipairs(m_DepleteItemHp) do
					local index, bindState = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(tbIndex))
					if bindState == 1 then
						isNeedConfirm = 1
						break
					end
				end
			end
			if isNeedConfirm == 1 then
				PushEvent("UI_COMMAND",1000000055, "#{LW_KVK_110704_88}")
			else
				LongwenExtraPropertyUp_OK_Clicked_Continue()
			end
		elseif m_UIType == UI_TYPE_ATTRLEVELUP_RESIST then
			-- ki¬m tra buµc ðính ß¾c hu¯ng
			local nBindState = PlayerPackage:GetItemBindStatusByIndex(m_Equip_Idx)
			local isNeedConfirm = 0
			if nBindState ~= 1 then
				for i, tbIndex in ipairs(m_DepleteItemResist) do
					local index, bindState = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(tbIndex))
					if bindState == 1 then
						isNeedConfirm = 1
						break
					end
				end
			end
			
			if isNeedConfirm == 1 then
				PushEvent("UI_COMMAND",1000000055, "#{LW_KVK_110704_89}")
			else
				LongwenExtraPropertyUp_OK_Clicked_Continue()
			end
			
		elseif m_UIType == UI_TYPE_ATTRLEVELUP_BUFF then
			-- ki¬m tra buµc ðính ß¾c hu¯ng
			local nBindState = PlayerPackage:GetItemBindStatusByIndex(m_Equip_Idx)
			local isNeedConfirm = 0
			if nBindState ~= 1 then
				for i, tbIndex in ipairs(m_DepleteItemBuff) do
					local index, bindState = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(tbIndex))
					if bindState == 1 then
						isNeedConfirm = 1
						break
					end
				end
			end
			
			if isNeedConfirm == 1 then
				PushEvent("UI_COMMAND",1000000055,"#{LW_KVK_110704_90}")
			else
				LongwenExtraPropertyUp_OK_Clicked_Continue()
			end
		end
		
	end
end

--OnOK
function LongwenExtraPropertyUp_OK_Clicked_Continue()
	if m_Equip_Idx == -1 then
		return
	end

	if m_UIType == UI_TYPE_ATTRLEVELUP_HP or m_UIType == UI_TYPE_ATTRLEVELUP_RESIST or m_UIType == UI_TYPE_ATTRLEVELUP_BUFF then
		
		if m_UIType == UI_TYPE_ATTRLEVELUP_HP then
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("Lw_Op_Do");
				Set_XSCRIPT_ScriptID(892003);
				Set_XSCRIPT_Parameter(0,7);
				Set_XSCRIPT_Parameter(1,0);
				Set_XSCRIPT_Parameter(2,m_Equip_Idx);
				Set_XSCRIPT_ParamCount(3);
			Send_XSCRIPT();
		elseif m_UIType == UI_TYPE_ATTRLEVELUP_RESIST then
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("Lw_Op_Do");
				Set_XSCRIPT_ScriptID(892003);
				Set_XSCRIPT_Parameter(0,7);
				Set_XSCRIPT_Parameter(1,1);
				Set_XSCRIPT_Parameter(2,m_Equip_Idx);
				Set_XSCRIPT_ParamCount(3);
			Send_XSCRIPT();
		elseif m_UIType == UI_TYPE_ATTRLEVELUP_BUFF then
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("Lw_Op_Do");
				Set_XSCRIPT_ScriptID(892003);
				Set_XSCRIPT_Parameter(0,7);
				Set_XSCRIPT_Parameter(1,2);
				Set_XSCRIPT_Parameter(2,m_Equip_Idx);
				Set_XSCRIPT_ParamCount(3);
			Send_XSCRIPT();
		end
	end
end


--Right button clicked
function LongwenExtraPropertyUp_Resume_Equip()
	LongwenExtraPropertyUp_Update(-1)
end


function LongwenExtraPropertyUp_UICheck()
	LongwenExtraPropertyUp_SelfMoney:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	LongwenExtraPropertyUp_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
	LongwenExtraPropertyUp_NeedMoney : SetProperty("MoneyNumber", 0)
	LongwenExtraPropertyUp_OK:Disable()
	LongwenExtraPropertyUp_Text2:SetText("")
	LongwenExtraPropertyUp_Info:SetText("")
	LongwenExtraPropertyUp_Frame:SetProperty("AbsoluteHeight", m_DefaultHight)
	
	if m_UIType == UI_TYPE_ATTRLEVELUP_HP then						--?????
		LongwenExtraPropertyUp_Info:SetText("#{LW_KVK_XML_26}")
	elseif m_UIType == UI_TYPE_ATTRLEVELUP_RESIST then				--??????
		LongwenExtraPropertyUp_Frame:SetProperty("AbsoluteHeight", m_FrameHight)
		LongwenExtraPropertyUp_Info:SetText("#{LW_KVK_XML_30}")
	elseif m_UIType == UI_TYPE_ATTRLEVELUP_BUFF then				--??BUFF??
		LongwenExtraPropertyUp_Frame:SetProperty("AbsoluteHeight", m_FrameHight)
		LongwenExtraPropertyUp_Info:SetText("#{LW_KVK_XML_32}")
	end
	
	if m_Equip_Idx ~= -1 then
		
		local needMoney = 0
		local needItemNum = 0
		m_needMoney = 0
		
		if m_UIType == UI_TYPE_ATTRLEVELUP_HP then					--?????
		
			local nId = PlayerPackage:LuaGetBagLWData(m_Equip_Idx,1)
			if nId ~= nil and nId > 0 then
				needMoney = 10000
				if needMoney ~= nil and needMoney >=0 then
					LongwenExtraPropertyUp_NeedMoney : SetProperty("MoneyNumber", needMoney)
					m_needMoney = needMoney
				end
				
				needItemNum = m_DepleteItemNum[nId]
				if needItemNum ~= nil and needItemNum > 0 then
					local str = string.format("#{LW_KVK_XML_27}#cff0000%s#{LW_KVK_XML_39}#{LW_KVK_XML_41}", tostring(needItemNum))
					LongwenExtraPropertyUp_Text2:SetText(str)
				end
			end
			
		elseif m_UIType == UI_TYPE_ATTRLEVELUP_RESIST then			--??????
			local nId = PlayerPackage:LuaGetBagLWData(m_Equip_Idx,2)
			if nId ~= nil and nId > 0 then
				needMoney = 10000
				if needMoney ~= nil and needMoney >=0 then
					LongwenExtraPropertyUp_NeedMoney : SetProperty("MoneyNumber", needMoney)
					m_needMoney = needMoney
				end
				
				needItemNum = m_DepleteItemNum[nId]
				if needItemNum ~= nil and needItemNum > 0 then
					local str = string.format("#{LW_KVK_XML_31}#cff0000%s#{LW_KVK_XML_39}#{LW_KVK_XML_41}", tostring(needItemNum))
					LongwenExtraPropertyUp_Text2:SetText(str)
				end
			end
			
		elseif m_UIType == UI_TYPE_ATTRLEVELUP_BUFF then			--??BUFF??
			local nId = PlayerPackage:LuaGetBagLWData(m_Equip_Idx,3)
			if nId ~= nil and nId > 0 then
				needMoney = 10000
				if needMoney ~= nil and needMoney >=0 then
					LongwenExtraPropertyUp_NeedMoney : SetProperty("MoneyNumber", needMoney)
					m_needMoney = needMoney
				end
				
				needItemNum = m_DepleteItemNum[nId]
				if needItemNum ~= nil and needItemNum > 0 then
					local str = string.format("#{LW_KVK_XML_33}#cff0000%s#{LW_KVK_XML_39}#{LW_KVK_XML_41}", tostring(needItemNum))
					LongwenExtraPropertyUp_Text2:SetText(str)
				end
			end
			
		end
		
		LongwenExtraPropertyUp_OK:Enable()
	end
end


--CleanUp
function LongwenExtraPropertyUp_CleanUp()
end

--close & cancel
function LongwenExtraPropertyUp_Close()
	this:Hide()
end

function LongwenExtraPropertyUp_Cancel_Clicked()
	this:Hide()
end

--handle Hide Event
function LongwenExtraPropertyUp_Frame_OnHiden()
	LongwenExtraPropertyUp_Update(-1)
	LongwenExtraPropertyUp_Item_Change(-1)
end

function Lua_GetLWProtery(nAttrData,nQual,nGrowLevel)
	local nLWProtery = ""
	local nLwProAttrSign = {
		[1] = {"equip_attr_maxhp",19594},
		[2] = {"equip_attr_attack_cold",303},
		[3] = {"equip_attr_attack_fire",303},
		[4] = {"equip_attr_attack_light",303},
		[5] = {"equip_attr_attack_poison",303},
		[6] = {"equip_attr_hit",1912},
		[7] = {"equip_attr_2attack",25},
		[8] = {"equip_attr_str",179},
		[9] = {"equip_attr_spr",179},
		[10] = {"equip_attr_con",179},
		[11] = {"equip_attr_int",179},
		[12] = {"equip_attr_dex",179},
	}
	local nLWProEx = {["A"]=1,["B"]=2,["C"]=3,["D"]=4,["E"]=5,["F"]=6,["G"]=7,["H"]=8,["I"]=9,["J"]=10,["K"]=11,["L"]=12}
--	local nLwProData = {}
	local Attribute = {}
	if nAttrData ~= nil and nQual ~= nil and nGrowLevel ~= nil then
		local nData = {}
		for i = 1,7 do
			nData[i] = string.sub(nAttrData,i,i)
			if nData[i] ~= "0" then
				-- local nFinalAdd = math.ceil(math.ceil(nLwProAttrSign[nData[i]][2] * (nGrowLevel/100)) * (1 + ((nQual - 1)/30)))
				-- if nData[i] =="A" then --2019-9-10 16: 35: 54  Tiêu Dao TØ  bi¬u hi®n s¡p xªp tñ
					-- nLWProtery = "#{"..nLwProAttrSign[nData[i]][1].."}".." +"..nFinalAdd.."\n"..nLWProtery
				-- else
					-- nLWProtery = nLWProtery.."#{"..nLwProAttrSign[nData[i]][1].."}".." +"..nFinalAdd.."\n"
				-- end
				Attribute[i] = nLWProEx[nData[i]]
			end
		end
	    for i = 1,table.getn(Attribute) do
	        for j =  1,i do
	            if Attribute[i] < Attribute[j] then
		    	    local temp = Attribute[i]
		    		Attribute[i] = Attribute[j]
		    		Attribute[j] = temp
		    	end
		    end
	    end			
	end
	for i = 1,table.getn(Attribute) do
	    if nLwProAttrSign[Attribute[i]] ~= nil then
		    local nFinalAdd = math.ceil(math.ceil(nLwProAttrSign[Attribute[i]][2] * (nGrowLevel/100)) * (1 + ((nQual - 1)/30)))
			nLWProtery = nLWProtery.."#{"..nLwProAttrSign[Attribute[i]][1].."}".." +"..nFinalAdd.."\n"
		end
	end
	return "#cFFCC00"..nLWProtery
end


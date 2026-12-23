--**********************************
--Linh Bài h® th¯ng
--Author: Tiêu Dao TØ
--QQ:857904341
--**********************************
local m_Equip_Idx = -1

local g_ObjCared = -1
local g_UI_Command = 201405042

local g_ResetExAttr_NeedMoney = {20000,40000,60000}

local g_EquipLingPai_Update_Frame_UnifiedPosition

local g_LockList = {}

local g_NeedItemNum = { 1 ,2 ,3 }

--kh±ng ki®n thành viên
local m_StaticText_NeedMoney
local m_StaticText_HaveJZ
local m_StaticText_HaveMoney

local m_StaticText_Attr = {}
local m_CheckRadio = {}
local m_CheckRadioText = {}

local g_QuickPurchaseCheck = 1

function EquipLingPai_Update_PreLoad()

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("RL_UPDATE_PUTIN")
	this:RegisterEvent("UNIT_MONEY",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)
	
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED",false)

	this:RegisterEvent("GAMELOGIN_OPEN_SELECT_CHARACTOR")
end

function EquipLingPai_Update_OnLoad()

	g_EquipLingPai_Update_Frame_UnifiedPosition = EquipLingPai_Update_Frame:GetProperty( "UnifiedPosition" )
	
	m_StaticText_NeedMoney = EquipLingPai_Update_Money
	m_StaticText_HaveJZ = EquipLingPai_Update_Jiaozi
	m_StaticText_HaveMoney = EquipLingPai_Update_SelfMoney
	
	m_StaticText_Attr[1] = EquipLingPai_Update_AttrFirst
	m_StaticText_Attr[2] = EquipLingPai_Update_AttrSecond
	m_StaticText_Attr[3] = EquipLingPai_Update_AttrThird
	
	m_CheckRadio[1] = EquipLingPai_Update_SuoFirst
	m_CheckRadio[2] = EquipLingPai_Update_SuoSecond
	m_CheckRadio[3] = EquipLingPai_Update_SuoThird
	
	m_CheckRadioText[1] = EquipLingPai_Update_SuoFirstText
	m_CheckRadioText[2] = EquipLingPai_Update_SuoSecondText
	m_CheckRadioText[3] = EquipLingPai_Update_SuoThirdText
	
	g_LockList[1] = 0
	g_LockList[2] = 0
	g_LockList[3] = 0
	
end

function EquipLingPai_Update_OnEvent(event)

	if ( event == "UI_COMMAND" ) and tonumber( arg0 ) == g_UI_Command then
		EquipLingPai_Update_Reset()
		this:Show()
		g_ObjCared = -1
		local xx = Get_XParam_INT( 0 )
		g_ObjCared = DataPool : GetNPCIDByServerID( xx )
		if g_ObjCared == -1 then
			return
		end
		this:CareObject( g_ObjCared, 1)
		return
	end
	
	if (event == "UI_COMMAND" and tonumber(arg0) == 201401111 and this:IsVisible()) then
		if arg1 ~= nil then
			EquipLingPai_Update_Update( tonumber(arg1) )
		end
		return
	end

	if (event == "PACKAGE_ITEM_CHANGED" and this:IsVisible()) then
		if arg0 ~= nil and tonumber(arg0) == m_Equip_Idx then
			EquipLingPai_Update_Update(m_Equip_Idx)
		end 
		return
	end
	
	if (event == "UI_COMMAND" and tonumber(arg0) == 2019050802 and this:IsVisible() ) then
		EquipLingPai_Update_AfterLevelup()
	elseif (event == "ADJEST_UI_POS" ) then
		EquipLingPai_Update_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		EquipLingPai_Update_On_ResetPos()
	end
	
	if (event == "UNIT_MONEY") then
		m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
		return
	end
	
	if (event == "MONEYJZ_CHANGE") then
		m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
		return
	end
	
	if (event == "GAMELOGIN_OPEN_SELECT_CHARACTOR" ) then
		g_QuickPurchaseCheck = 1
		return
	end
end

function EquipLingPai_Update_AfterLevelup()
	local itemIdx = m_Equip_Idx
	EquipLingPai_Update_Update(m_Equip_Idx)
end

function EquipLingPai_Update_Reset()
	
	LifeAbility : Lock_Packet_Item(m_Equip_Idx,0)
	m_Equip_Idx = -1
	g_ObjCared = -1
	EquipLingPai_Update_OK:Disable()
	EquipLingPai_Update_InputIcon:SetActionItem(-1)
	
	for i = 1, 3 do
		m_StaticText_Attr[i]:SetText("")
		m_CheckRadio[i]:SetCheck(0)
		m_CheckRadio[i]:Hide()
		m_CheckRadioText[i]:Hide()
		g_LockList[i] = 0
	end
	
	EquipLingPai_Update_Amount:SetText("")
	
	m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
	m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
	
	if g_QuickPurchaseCheck == 1 then
		EquipLingPai_Update_ZidongCheckButton:SetProperty("Selected", "True")
	else
		EquipLingPai_Update_ZidongCheckButton:SetProperty("Selected", "False")
	end
end

function EquipLingPai_Update_OnClosed()
	
	EquipLingPai_Update_Reset()
	this:Hide()

	end

function EquipLingPai_Update_OnHiden()
	
	EquipLingPai_Update_Reset()
	
end

function Lua_GetBagRlExAttr(nLevel,nData,nIndex)
	nIndex = nIndex + 1
	local nExAttrID = -1
	if nIndex == nil or nIndex > 3 or nIndex < 0 then
		return nExAttrID,""
	end
	local nLPExAttr = {--????
		["A"]= {5070,5710,6350,6990,7630,8270,8910,9550,10190,"#c009933Huyªt Thßþng HÕn"},
		["B"]= {4196,4846,5496,6146,6796,7446,8096,8746,9396,"#c009933khí hÕn mÑc cao nh¤t"},
		["C"]= {18,22,26,20,24,28,32,36,40,"#c009933xem nh© møc tiêu Kháng Bång"},
		["D"]= {18,22,26,20,24,28,32,36,40,"#c009933xem nh© møc tiêu Kháng Höa"},
		["E"]= {18,22,26,20,24,28,32,36,40,"#c009933xem nh© møc tiêu Kháng Huy«n"},
		["F"]= {18,22,26,20,24,28,32,36,40,"#c009933xem nh© møc tiêu Kháng Ðµc"},
		["G"]= {10,14,18,22,26,30,34,38,42,"#c009933t¤t cä thuµc tính"},
		["H"]= {2,3,4,5,6,8,10,11,12,"#c009933hi¬u ý công kích"},
		["I"]= {2,3,4,5,6,7,8,9,10,"#c009933hi¬u ý phòng ngñ"},
		["J"]= {2,3,4,5,6,7,8,9,10,"#c009933trø cµt ngoÕi công công kích"},
		["K"]= {2,3,4,5,6,7,8,9,10,"#c009933trø cµt nµi công công kích"},
		}
	local sDeferetShow = {"#{BHZB_140521_152}","#{BHZB_140521_154}","#{BHZB_140521_156}"}
	local sNoGemShow = {"#{BHZB_140521_151}","#{BHZB_140521_153}","#{BHZB_140521_155}"}
	if nData == nil or nData == "" then
		return nExAttrID,sDeferetShow[nIndex]
	end
	for i = 1,nLevel - 1 do --????????????
		sDeferetShow[i] = sNoGemShow[i]
	end
	local nLP_Pos1,nLP_Pos2,nStarNum,nGemData,nExAttr,nSkill = string.find(nData,"&LP(%w)(%w%w%w%w%w%w%w%w%w%w%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 ~= nil and nLP_Pos2 ~= nil then
		local nExAttrType,nExAttrData = {},{}
		local nExAttrNum = 0
		for i = 1,3 do
			nExAttrType[i] = string.sub(nExAttr, (i*2) - 1,(i*2) - 1);
			if nExAttrType[i] ~= "0" then
				nExAttrNum = nExAttrNum + 1
			end
			nExAttrData[i] = tonumber(string.sub(nExAttr, i*2,i*2));
		end
		if nExAttrType[nIndex] ~= "0" and nLPExAttr[nExAttrType[nIndex]] ~= nil then
		   if nExAttrType[nIndex] == "J" or nExAttrType[nIndex] == "K" then 
			sDeferetShow[nIndex] = nLPExAttr[nExAttrType[nIndex]][10].." +"..nLPExAttr[nExAttrType[nIndex]][nExAttrData[nIndex]].."%"		   
		   else 
			sDeferetShow[nIndex] = nLPExAttr[nExAttrType[nIndex]][10].." +"..nLPExAttr[nExAttrType[nIndex]][nExAttrData[nIndex]]
		   end 
			nExAttrID = nIndex
		end
		return nExAttrID,sDeferetShow[nIndex]
	else
		return nExAttrID,""
	end
end

function EquipLingPai_Update_Update(itemIdx)

	local theAction = EnumAction(itemIdx, "packageitem")
	if theAction:GetID() ~= 0 then
		
		if LifeAbility:Get_Equip_Point(itemIdx) ~= 10 then
			PushDebugMessage("#{BHZB_140521_109}")	
			return
		end
		
		if PlayerPackage:IsLock( itemIdx ) == 1 then
			PushDebugMessage("#{BSZK_121012_17}")	--?????
			return
		end
		
		local EquipData =  PlayerPackage:GetAuthorInfoCreator(itemIdx)
		local nGrade = math.mod(PlayerPackage:GetItemTableIndex(itemIdx),10)
		local iAllUnActive = 1
		for i  = 1 , 3 do
			local nExAttrID , nExAttrStr = Lua_GetBagRlExAttr(nGrade,EquipData , i - 1)
			if nExAttrID ~= -1 then
				iAllUnActive = 0
				break
			end	
		end
		if iAllUnActive == 1 then
			PushDebugMessage("#{BHZB_140521_253}")	--?????????
			return
		end
		
		if m_Equip_Idx ~= -1 then
			LifeAbility : Lock_Packet_Item(m_Equip_Idx,0)
		end
		
		EquipLingPai_Update_InputIcon:SetActionItem(theAction:GetID())
		LifeAbility : Lock_Packet_Item(itemIdx,1)
		
		local bUpdateCheckRadio = 0
		if m_Equip_Idx ~= itemIdx then
			m_Equip_Idx = itemIdx
			bUpdateCheckRadio = 1
		end

		for i = 1 , 3 do
			local nExAttrID , nExAttrStr = Lua_GetBagRlExAttr(nGrade,EquipData , i - 1)
			m_StaticText_Attr[i]:SetText(tostring(nExAttrStr))	
			if bUpdateCheckRadio == 1 then
				if nExAttrID == -1 then
					m_CheckRadio[i]:SetCheck(0)
					g_LockList[i] = 0
					m_CheckRadio[i]:Hide()
					m_CheckRadioText[i]:Hide()
				else
					m_CheckRadio[i]:SetCheck(0)
					g_LockList[i] = 0
					m_CheckRadio[i]:Show()
					m_CheckRadioText[i]:Show()
				end
			end
		end
		
		local nLockNum = 0
		for i =1 , 3 do
			if g_LockList[i] == 1 then
				nLockNum = nLockNum + 1
			end
		end
		
		if nLockNum == 3 then
			m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
			EquipLingPai_Update_Amount:SetText("")
		else
			local strText = string.format("Bän thÑ ðúc lÕi c¥n: #YThiên hoang tinh thÕch #W*#G%s#Wcái" ,tostring(nLockNum + 1))
			EquipLingPai_Update_Amount:SetText(strText)
			m_StaticText_NeedMoney:SetProperty("MoneyNumber", tostring(g_ResetExAttr_NeedMoney[nLockNum + 1]))		
		end
		EquipLingPai_Update_OK:Enable()
	else
		EquipLingPai_Update_Reset()
	end
end

function EquipLingPai_Update_OnOK()
	-- phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	if m_Equip_Idx == -1 then
		PushDebugMessage("#{BHZB_140521_111}")
		return
	end
	
	if PlayerPackage:IsLock( m_Equip_Idx ) == 1 then
		PushDebugMessage("#{LDCL_100508_09}")	--?????
		return
	end
	
	local nGrade = math.mod(PlayerPackage:GetItemTableIndex(m_Equip_Idx),10)
	local EquipData =  PlayerPackage:GetAuthorInfoCreator(m_Equip_Idx)
	local iAllLock = 1
	for i  = 1 , 3 do
		local nExAttrID , nExAttrStr = Lua_GetBagRlExAttr(nGrade,EquipData , i - 1)
		if nExAttrID ~= -1 and m_CheckRadio[i]:IsVisible() and m_CheckRadio[i]:GetCheck() == 0 then
			iAllLock = 0
			break
		end	
	end
	
	if iAllLock == 1 then
		PushDebugMessage("#{BHZB_140521_255}")
		return
	end

	-- Clear_XSCRIPT();
		-- Set_XSCRIPT_Function_Name( "XYJCall" );
		-- Set_XSCRIPT_ScriptID( 990000 );
		-- Set_XSCRIPT_Parameter( 0, 1042);
		-- Set_XSCRIPT_Parameter(1, m_Equip_Idx);          ---  v§t ph¦m tay nãi hß¾ng dçn tra cÑu
		-- Set_XSCRIPT_Parameter(2, m_CheckRadio[1]: GetCheck());          ---  v§t ph¦m tay nãi hß¾ng dçn tra cÑu
		-- Set_XSCRIPT_Parameter(3, m_CheckRadio[2]: GetCheck());          ---  v§t ph¦m tay nãi hß¾ng dçn tra cÑu
		-- Set_XSCRIPT_Parameter(4, m_CheckRadio[3]: GetCheck());          ---  v§t ph¦m tay nãi hß¾ng dçn tra cÑu
		-- Set_XSCRIPT_Parameter(5, g_QuickPurchaseCheck);          ---  tñ ðµng mua xác nh§n
		-- Set_XSCRIPT_ParamCount( 6 );
	-- Send_XSCRIPT();	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name( "RlResetExAttr" );
		Set_XSCRIPT_ScriptID( 880010 );
		Set_XSCRIPT_Parameter( 0, m_Equip_Idx);          --- ??????
		Set_XSCRIPT_Parameter( 1, m_CheckRadio[1]:GetCheck());    --- ??????
		Set_XSCRIPT_Parameter( 2, m_CheckRadio[2]:GetCheck());    --- ??????
		Set_XSCRIPT_Parameter( 3, m_CheckRadio[3]:GetCheck());    --- ??????
		Set_XSCRIPT_Parameter( 4, g_QuickPurchaseCheck);          --- ??????
		Set_XSCRIPT_ParamCount( 5 );
	Send_XSCRIPT();	
end

function EquipLingPai_Update_Resume_Equip()
	EquipLingPai_Update_Reset()
end

function EquipLingPai_Update_Clicked(idx)
	
	if idx < 1 or idx > 3 then
		return
	end
	if g_LockList[idx] == 1 then
		g_LockList[idx]  = 0
	else
		g_LockList[idx]  = 1
	end
	
	local nLockNum = 0
	for i =1 , 3 do
		if g_LockList[i] == 1 then
			nLockNum = nLockNum + 1
		end
	end
	
	if nLockNum == 3 then
		m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
		EquipLingPai_Update_Amount:SetText("")
	else
		local strText = string.format("Bän thÑ ðúc lÕi c¥n: #YThiên hoang tinh thÕch #W*#G%s#Wcái" ,tostring(nLockNum + 1))
		EquipLingPai_Update_Amount:SetText(strText)
		m_StaticText_NeedMoney:SetProperty("MoneyNumber", tostring(g_ResetExAttr_NeedMoney[nLockNum + 1]))		
	end	
end

function EquipLingPai_Update_On_ResetPos()
    EquipLingPai_Update_Frame:SetProperty( "UnifiedPosition", g_EquipLingPai_Update_Frame_UnifiedPosition )
end

--tñ ðµng mua
function EquipLingPai_Update_ZidongCheck_Clicked()

	if g_QuickPurchaseCheck == 1 then
		g_QuickPurchaseCheck = 0
		EquipLingPai_Update_ZidongCheckButton:SetProperty("Selected", "False")
	else
		g_QuickPurchaseCheck = 1
		EquipLingPai_Update_ZidongCheckButton:SetProperty("Selected", "True")
	end

end
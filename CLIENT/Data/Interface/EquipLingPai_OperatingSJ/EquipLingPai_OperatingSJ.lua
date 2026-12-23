--**********************************
--ÁîÅÆÏµÍ³
--Author£ºåÐÒ£×Ó
--QQ:857904341
--**********************************
local m_EquipBagIndex = -1
local m_CurSel_Rs = -1
local m_Rs_Idx = {}

local g_ObjCared = -1
local g_UI_Command = 201405043

local g_RS_UnActived_Image  = "set:CommonFrame25 image:EquipLingPai_Feng"    --- ???
local g_RS_EquipData = ""

local g_MainFram_UnifiedPosition

local g_RsLevelUp_NeedItem = 38000931
local g_RsLevelUp_NeedItem_Num = {
6,6,6,7,7,7,9,9,9,12,12,12,16,16,16,21,21,21,27,27,27,34,34,34,42,42,42,
51,51,51,61,61,61,72,72,72,84,84,84,97,97,97,111,111,111,126,126,126,126
}
local g_nRS_Data = {
	 {20800101,1,21000,2069,"A"},
	 {20800102,1,200,20,"B"},
	 {20800103,1,200,20,"C"},
	 {20800104,1,200,20,"D"},
	 {20800105,1,200,20,"E"},
	 {20800106,1,200,20,"F"},
	 {20800107,2,300,25,"G"},
	 {20800108,2,300,25,"H"},
	 {20800109,2,300,25,"I"},
	 {20800110,2,300,25,"J"},
	 {20800111,3,100,4,"K"},
	 {20800112,3,100,4,"L"},
	 {20800113,3,100,4,"M"},
	 {20800114,3,100,4,"N"},
	 {20800115,4,2400,148,"O"},
	 {20800116,4,2400,148,"P"},
	 {20800117,4,2800,162,"Q"},
	 {20800118,4,2800,162,"R"},
	 {20800119,4,2600,155,"S"},
	 {20800120,4,1000,42,"T"},
	}

local g_UnActived_tip = {"" , "#{BHZB_140521_169}" , "#{BHZB_140521_170}" , "#{BHZB_140521_171}"}
local g_SJ_NeedMoney = 50000
--¿Ø¼þ±äÁ¿
local m_MainFram
local m_ActionButton_Equip
local m_ActionButton_Rs = {}
local m_Text_RsLevel = {}
local m_Image_NoMove = {}
local m_Button_OK
local m_Text_CurLevel
local m_Text_NeedItem
local m_Text_NeedNum
local m_CheckButton_Page = {}

local m_StaticText_NeedMoney
local m_StaticText_HaveJZ
local m_StaticText_HaveMoney
-- baochau-knb 11/12: nut "Tu dong (KNB)"
local m_Button_Auto
local g_AutoSJ = 0        -- 1 = dang tu dong
local g_AutoSJ_Rs = -1    -- o bao chau dang tu dong
local g_AutoSJ_Ready = 0  -- 1 = server da tra loi, gui lan tiep

function EquipLingPai_OperatingSJ_PreLoad( )

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("RL_OPSJ_PUTIN_EQUIP")
	this:RegisterEvent("RL_OPSJ_PACKET_RCLICK")
	this:RegisterEvent("RL_OPSJ_REMOVE_EQUIP")
	this:RegisterEvent("OPEN_RLOPPAGE")
	this:RegisterEvent("UNIT_MONEY",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)
--	this:RegisterEvent("PACKAGE_ITEM_CHANGED",false)

	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	
end

function EquipLingPai_OperatingSJ_OnLoad( )

	g_RS_UnActived_Image  = "set:WM_MainFrame09 image:EquipLingPai_Feng"    --- ???
	
	m_MainFram = EquipLingPai_OperatingSJ_Frame
	m_ActionButton_Equip = EquipLingPai_OperatingSJ_InputIcon
	m_Button_OK = EquipLingPai_OperatingSJ_OK
	m_Button_Auto = EquipLingPai_OperatingSJ_Auto
	m_Button_Auto:SetText("Tñ ðµng (KNB)")
	m_Button_Auto:SetToolTip("Tñ ðµng tång c¤p liên tøc Bäo Châu ðang ch÷n. Thiªu Phï Thúy Tâm Tinh s¨ tñ mua b¢ng Kim Nguyên Bäo (100 KNB/viên). B¤m l¥n næa ð¬ d×ng.")
	
	m_ActionButton_Rs[1] = EquipLingPai_OperatingSJ_FirstGem
	m_ActionButton_Rs[2] = EquipLingPai_OperatingSJ_SecondGem
	m_ActionButton_Rs[3] = EquipLingPai_OperatingSJ_ThirdGem
	m_ActionButton_Rs[4] = EquipLingPai_OperatingSJ_FourthGem
	
	m_Text_RsLevel[1] = EquipLingPai_OperatingSJ_FirstGrade
	m_Text_RsLevel[2] = EquipLingPai_OperatingSJ_SecondGrade
	m_Text_RsLevel[3] = EquipLingPai_OperatingSJ_ThirdGrade
	m_Text_RsLevel[4] = EquipLingPai_OperatingSJ_FourthGrade
	
	m_Image_NoMove[1] = EquipLingPai_OperatingSJ_FirstTuCeng
	m_Image_NoMove[2] = EquipLingPai_OperatingSJ_SecondTuCeng
	m_Image_NoMove[3] = EquipLingPai_OperatingSJ_ThirdTuCeng
	m_Image_NoMove[4] = EquipLingPai_OperatingSJ_FourthTuCeng
	
	m_Text_CurLevel = EquipLingPai_OperatingSJ_Text
	m_Text_NeedItem = EquipLingPai_OperatingSJ_Text1
	m_Text_NeedNum = EquipLingPai_OperatingSJ_Text2
	
	m_CheckButton_Page[1] = EquipLingPai_OperatingSJ_Page1
	m_CheckButton_Page[2] = EquipLingPai_OperatingSJ_Page2
	m_CheckButton_Page[3] = EquipLingPai_OperatingSJ_Page3
	
	m_StaticText_NeedMoney =  EquipLingPai_OperatingSJ_WantNum
	m_StaticText_HaveJZ =  EquipLingPai_OperatingSJ_HaveNum
	m_StaticText_HaveMoney =  EquipLingPai_OperatingSJ_HaveGoldNum

	g_MainFram_UnifiedPosition = m_MainFram:GetProperty( "UnifiedPosition" )

end

function EquipLingPai_OperatingSJ_OnEvent( event )
	
	if event == "UI_COMMAND" and  tonumber( arg0 ) == 201905091 then
		
		local nPos = Variable:GetVariable("RL_OP_Pos");
		if(nPos ~= nil) then
			m_MainFram:SetProperty("UnifiedPosition", nPos);
		end
		
		EquipLingPai_OperatingSJ_Init()
		this:Show()
		g_ObjCared = tonumber( arg1 )
		if g_ObjCared == -1 then
			return
		end
		this:CareObject( g_ObjCared, 1)
		return
	
	end
	
	if ( event == "UI_COMMAND" ) and tonumber( arg0 ) == g_UI_Command then
		EquipLingPai_OperatingSJ_Init()
		this:Show()
		g_ObjCared = -1
		local nServerID = Get_XParam_INT( 0 )
		g_ObjCared = DataPool : GetNPCIDByServerID( nServerID )
		if g_ObjCared == -1 then
			return
		end
		this:CareObject( g_ObjCared, 1)
		return
	end
	
	if (event == "UI_COMMAND" and tonumber(arg0) == 201401111 and this:IsVisible()) then
		if arg1 ~= nil then
			EquipLingPai_OperatingSJ_OnItemDragedDropFromBag( tonumber(arg1)  )
		end
		return
	end
	
	if (event == "RL_OPSJ_PACKET_RCLICK"  and this:IsVisible()) then
		if arg0 ~= nil  then
			EquipLingPai_OperatingSJ_OnBagItemRClicked( tonumber(arg0)  )
		end
		return
	end 
	
	if (event == "RL_OPSJ_REMOVE_EQUIP"  and this:IsVisible()) then
		EquipLingPai_OperatingSJ_OnItemDragedDropAway()
		return
	end 

	if event == "HIDE_ON_SCENE_TRANSED"  then
		EquipLingPai_OperatingSJ_Auto_Stop()
        EquipLingPai_OperatingSJ_CleanUp()
		this:Hide()
	end
	
	if (event == "ADJEST_UI_POS" ) then
		EquipLingPai_OperatingSJ_On_ResetPos()
		return
	end
	
	if (event == "VIEW_RESOLUTION_CHANGED") then
		EquipLingPai_OperatingSJ_On_ResetPos()
		return
	end
	
	if (event == "UNIT_MONEY") then
		m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
		return
	end
	
	if (event == "MONEYJZ_CHANGE") then
		m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
		return
	end
	
	if (event == "UI_COMMAND" and tonumber(arg0) == 2019050802 and this:IsVisible()) then
			EquipLingPai_OperatingSJ_Update_AfterLevelup()	
		if g_AutoSJ == 1 then
			if Get_XParam_INT(0) == 1 then
				g_AutoSJ_Ready = 1
				EquipLingPai_OperatingSJ_Auto_Check()
			else
				EquipLingPai_OperatingSJ_Auto_Stop()
			end
		end
		return
	end
	
end

--WindowÇå¿ 
function EquipLingPai_OperatingSJ_CleanUp()
	
	m_ActionButton_Equip:SetActionItem(-1)
	
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end

	m_EquipBagIndex = -1
		
	for i=1,4 do
	
		m_ActionButton_Rs[i]:SetActionItem(-1)
		m_ActionButton_Rs[i]:SetProperty( "BackImage", "" )
		m_ActionButton_Rs[i]:SetToolTip( "" )

		m_Text_RsLevel[i]:SetText("")
		m_Image_NoMove[i]:Hide()
	end
	
	m_Rs_Idx = {}
	
	m_CurSel_Rs = -1
	m_Button_OK:Disable()
	if g_AutoSJ ~= 1 then
		m_Button_Auto:Disable()
	end
	
	
	m_Text_CurLevel:SetText("#{BHZB_140521_172}")
	m_Text_NeedItem:SetText("#{BHZB_140521_174}")
	m_Text_NeedNum:SetText("#{BHZB_140521_175}")
	
	m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")

end

--Window»Ö¸´Ä¬ÈÏ×´Ì¬
function EquipLingPai_OperatingSJ_Init()
	
	EquipLingPai_OperatingSJ_CleanUp()
	m_CheckButton_Page[1]:SetCheck(1)
	m_CheckButton_Page[2]:SetCheck(0)
	m_CheckButton_Page[3]:SetCheck(0)
	
	m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))

end

function Lua_GetBagItemRsColor(nPos)
	local nRS_Color = 0
	local nIndex = PlayerPackage:GetItemTableIndex(nPos)
	for i = 1,table.getn(g_nRS_Data) do
		if g_nRS_Data[i][1] == nIndex then
			nRS_Color = g_nRS_Data[i][2]
		end
	end
	return nRS_Color
end

function Lua_GetBagItemRl_Rs(nGrade,nData,nIndex)
	nIndex = nIndex + 1
	local nDefRsTable = {-2,-2,-2,-2} --???????
	local uLevel,nRS_ID,nRS_Color = 0,0,0
	local nRS_Index = ""
	for i = 1,nGrade do --????????
		nDefRsTable[i] = 0
	end
	
	if nData ~= nil and nData ~= "" then
		local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr_Skill = string.find(nData,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w%w)")
		if nLP_Pos1 ~= nil and nLP_Pos2 ~= nil then
			--Êä³öµÈ¼¶
			if nIndex == 1 then
				uLevel = tonumber(nGemData_1)
				nRS_Index = nGemType_1
			elseif nIndex == 2 then
				uLevel = tonumber(nGemData_2)
				nRS_Index = nGemType_2
			elseif nIndex == 3 then
				uLevel = tonumber(nGemData_3)
				nRS_Index = nGemType_3
			elseif nIndex == 4 then
				uLevel = tonumber(nGemData_4)
				nRS_Index = nGemType_4
			end
			if nRS_Index ~= "0" then
				for i = 1,table.getn(g_nRS_Data) do --????
					if g_nRS_Data[i][5] == nRS_Index then
						nRS_ID = g_nRS_Data[i][1]
						nRS_Color = g_nRS_Data[i][2]
						nDefRsTable[nIndex] = nRS_ID
					end
				end
			end
		end
	end
	return nDefRsTable[nIndex],uLevel,nRS_ID,nRS_Color
end

--Ë¢ÐÂ½çÃæ
function EquipLingPai_OperatingSJ_Refresh()
	
	if m_EquipBagIndex == -1 then
		EquipLingPai_OperatingSJ_Init()
		return
	end
	
	local theAction = EnumAction(m_EquipBagIndex, "packageitem")
	if theAction:GetID() == 0 then
		EquipLingPai_OperatingSJ_Init()
		return
	end
	
	m_ActionButton_Equip:SetActionItem(theAction:GetID())
	LifeAbility : Lock_Packet_Item(m_EquipBagIndex,1)
	g_RS_EquipData = PlayerPackage:GetAuthorInfoCreator(m_EquipBagIndex)
	local nGrade = math.mod(PlayerPackage:GetItemTableIndex(m_EquipBagIndex),10)
	
	for i=1,4 do
		m_ActionButton_Rs[i]:SetPushed(0)
		local nRsID,uLevel,nRS_ID = Lua_GetBagItemRl_Rs(nGrade,g_RS_EquipData, i-1)
			
		if nRsID == -2 then
		
			m_Rs_Idx[i] = nRsID
			m_ActionButton_Rs[i]:SetActionItem(-1)
			m_ActionButton_Rs[i]:SetProperty( "BackImage", g_RS_UnActived_Image )
			m_ActionButton_Rs[i]:SetToolTip( g_UnActived_tip[i] )
			m_Text_RsLevel[i]:SetText("#{BHZB_140521_59}") --???
			m_Image_NoMove[i]:Hide()
			
		elseif nRsID <= 0 then
				
			m_Rs_Idx[i] = -1
			m_ActionButton_Rs[i]:SetActionItem(-1)
			m_ActionButton_Rs[i]:SetProperty( "BackImage", "" )
			m_Text_RsLevel[i]:SetText("#{BHZB_140521_58}") --???
			m_Image_NoMove[i]:Hide()
				
		else
			
			m_Rs_Idx[i] = -3
			m_ActionButton_Rs[i]:SetProperty( "BackImage", "" )
			local strText = string.format("#cfff263c¤p b§c: %s" ,tostring(uLevel))
			m_Text_RsLevel[i]:SetText(strText)
			m_Image_NoMove[i]:Show()
			
			if nRS_ID ~= 0 then
				local nAction = PlayerPackage:GetLingPaiEquip(uLevel,nRS_ID)
				if nAction:GetID() ~= 0 then
					m_ActionButton_Rs[i]:SetActionItem( nAction:GetID() )
				end
			end
		end

	end
	
end

--´Ó±³°üÍÏ×§µ½UI
function EquipLingPai_OperatingSJ_OnItemDragedDropFromBag( iBagIndex )
	EquipLingPai_OperatingSJ_Auto_Stop()
	
	--Èç¹ûÊÇ±¦Öé £¬ÌáÊ¾È¥ÏâÇ¶Ò³Ãæ
	if PlayerPackage:GetItemTableIndex(iBagIndex) >= 20800101 and PlayerPackage:GetItemTableIndex(iBagIndex) <= 20800120 then
		PushDebugMessage("#{BHZB_140521_259}")	--???????
		return
	end
	
	--ÊÇ·ñÊÇÁîÅÆ
	if LifeAbility:Get_Equip_Point(iBagIndex) ~= 10 then
		PushDebugMessage("#{BHZB_140521_69}")	
		return
	end
	
	--ÊÍ·ÅÔ­À´µÄ×°±¸
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end
	
	EquipLingPai_OperatingSJ_Init()
	m_EquipBagIndex = iBagIndex
	--Ë¢ÐÂ½çÃæ
	EquipLingPai_OperatingSJ_Refresh()
	
end

--´Ó±³°üÄÚÓÒ¼üµã»÷
function EquipLingPai_OperatingSJ_OnBagItemRClicked( iBagIndex )
	EquipLingPai_OperatingSJ_Auto_Stop()
	
	--Èç¹ûÊÇ±¦Öé £¬ÌáÊ¾È¥ÏâÇ¶Ò³Ãæ
	if PlayerPackage:GetItemTableIndex(iBagIndex) >= 20800101 and PlayerPackage:GetItemTableIndex(iBagIndex) <= 20800120 then
		PushDebugMessage("#{BHZB_140521_259}")	--???????
		return
	end
	
	--ÊÇ·ñÊÇÁîÅÆ
	if LifeAbility:Get_Equip_Point(iBagIndex) ~= 10 then
		PushDebugMessage("#{BHZB_140521_69}")	
		return
	end
	
	--ÊÍ·ÅÔ­À´µÄ×°±¸
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end
	
	EquipLingPai_OperatingSJ_Init()
	m_EquipBagIndex = iBagIndex
	--Ë¢ÐÂ½çÃæ
	EquipLingPai_OperatingSJ_Refresh()

end

--´ÓActionItemÍÏ×§µ½WindowÖ®Íâ
function EquipLingPai_OperatingSJ_OnItemDragedDropAway(  )
	EquipLingPai_OperatingSJ_Auto_Stop()
	
	EquipLingPai_OperatingSJ_CleanUp()
	EquipLingPai_OperatingSJ_Init()

end

--ÓÒ¼üµ¥»÷ActionItem
function EquipLingPai_OperatingSJ_OnActionItemRClicked(  )
	EquipLingPai_OperatingSJ_Auto_Stop()
	
	EquipLingPai_OperatingSJ_CleanUp()
	EquipLingPai_OperatingSJ_Init()

end

--×ó¼üµ¥»÷ActionItem
function EquipLingPai_OperatingSJ_OnActionItemLClicked( nIndex )

	if m_Rs_Idx[nIndex] ~= nil and m_Rs_Idx[nIndex] == -3 then
		if m_ActionButton_Rs[m_CurSel_Rs] ~= nil then
			m_ActionButton_Rs[m_CurSel_Rs]:SetPushed(0)
		end
		
		if g_AutoSJ == 1 and nIndex ~= g_AutoSJ_Rs then
			EquipLingPai_OperatingSJ_Auto_Stop()
		end
		m_CurSel_Rs = nIndex
		m_ActionButton_Rs[m_CurSel_Rs]:SetPushed(1)
		if g_AutoSJ == 1 then
			m_Button_OK:Disable()
		else
			m_Button_OK:Enable()
		end
		m_Button_Auto:Enable()
		
		local nGrade = math.mod(PlayerPackage:GetItemTableIndex(m_EquipBagIndex),10)
		local _,uLevel = Lua_GetBagItemRl_Rs(nGrade,g_RS_EquipData, nIndex - 1)
		
		--³ÐÌìÓêÂ¶ÊýÁ¿ÅÐ¶Ï

		if uLevel >= 50  then
			local strText = string.format("#cfff263%s c¤p" ,tostring(uLevel))
			m_Text_CurLevel:SetText("#{BHZB_140521_172}"..strText)
			m_Text_NeedItem:SetText("#{BHZB_140521_174}")
			m_Text_NeedNum:SetText("#{BHZB_140521_175}")
			return
		end
		
		local uNeedItemNum = g_RsLevelUp_NeedItem_Num[uLevel]
		local strItemName = PlayerPackage:GetItemName(g_RsLevelUp_NeedItem)
		
		local strText = string.format("#cfff263%s c¤p" ,tostring(uLevel))
		m_Text_CurLevel:SetText("#{BHZB_140521_172}"..strText)
		m_Text_NeedItem:SetText("#{BHZB_140521_174}"..strItemName)
		strText = string.format( "#cfff263%s cái", tostring(uNeedItemNum))
		m_Text_NeedNum:SetText("#{BHZB_140521_175}"..strText)
		
		m_StaticText_NeedMoney:SetProperty("MoneyNumber", tostring(g_SJ_NeedMoney))
		
	end
	
end

--µã»÷·ÖÒ³
function EquipLingPai_OperatingSJ_OnPageButtonClicked(nIndex)
	EquipLingPai_OperatingSJ_Auto_Stop()
	
	Variable:SetVariable("RL_OP_Pos", m_MainFram:GetProperty("UnifiedPosition"), 1)

	if nIndex == 2 then
		if g_ObjCared ~= -1 then
			Lua_OpenRlOpPage(2 ,g_ObjCared )
			EquipLingPai_OperatingSJ_CleanUp()
			this:Hide()
		end
		return
	end
	
	if nIndex == 3 then
		if g_ObjCared ~= -1 then
			Lua_OpenRlOpPage(3 ,g_ObjCared )
			EquipLingPai_OperatingSJ_CleanUp()
			this:Hide()
		end
		return
	end

	if nIndex == 4 then
		if ( g_ObjCared ~= -1 ) then
			Lua_OpenRlOpPage( 4, g_ObjCared );
			EquipLingPai_OperatingSJ_CleanUp()
		end
		return
	end

end
function Lua_OpenRlOpPage(nIndex,objID)
	if nIndex == 1 then
		PushEvent("UI_COMMAND",201905091,objID)
		return
	end
	if nIndex == 2 then
		PushEvent("UI_COMMAND",201905092,objID)
		return
	end
	if nIndex == 3 then
		PushEvent("UI_COMMAND",201905093,objID)
		return
	end
	if nIndex == 4 then
		PushEvent("UI_COMMAND",201905094,objID)
		return
	end
end
--µã»÷OK
function EquipLingPai_OperatingSJ_OnOkClicked(  )

	if m_CurSel_Rs  == -1 then
		return
	end
	
	if m_EquipBagIndex == -1 then
		return
	end
	
	if m_Rs_Idx[m_CurSel_Rs] == -3 then  --????????
	
		-- Clear_XSCRIPT();
			-- Set_XSCRIPT_Function_Name( "XYJCall" );
			-- Set_XSCRIPT_ScriptID( 990000 );
			-- Set_XSCRIPT_Parameter( 0, 1038); 
			-- Set_XSCRIPT_Parameter( 1, m_EquipBagIndex     );    -- ×°±¸±³°üË÷Òý
			-- Set_XSCRIPT_Parameter( 2, m_CurSel_Rs  - 1   );     -- ÏâÇ¶µÄ·ûÊ¯Ë÷Òý
			-- Set_XSCRIPT_ParamCount( 3 );
		-- Send_XSCRIPT();	
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name( "RsLevelUp_RL" );
			Set_XSCRIPT_ScriptID( 880010 );
			Set_XSCRIPT_Parameter( 0, m_EquipBagIndex     );    -- ??????
			Set_XSCRIPT_Parameter( 1, m_CurSel_Rs  - 1   );     -- ???????
			Set_XSCRIPT_ParamCount( 2 );
		Send_XSCRIPT();	
		return
	end
end

--µã»÷Cancel
function EquipLingPai_OperatingSJ_OnCancelClicked(  )
	EquipLingPai_OperatingSJ_Auto_Stop()

	EquipLingPai_OperatingSJ_CleanUp()
	this:Hide()

end

--µã»÷"X"
function EquipLingPai_OperatingSJ_OnCloseClicked(  )
	EquipLingPai_OperatingSJ_Auto_Stop()

	EquipLingPai_OperatingSJ_CleanUp()
	this:Hide()
	
end

function EquipLingPai_OperatingSJ_OnHiden(  )
	EquipLingPai_OperatingSJ_Auto_Stop()

	EquipLingPai_OperatingSJ_CleanUp()
	
end

function EquipLingPai_OperatingSJ_On_ResetPos()

	m_MainFram:SetProperty( "UnifiedPosition", g_MainFram_UnifiedPosition )
	
end

function EquipLingPai_OperatingSJ_Update_AfterLevelup()
	
	local nEquipBagIndex = m_EquipBagIndex
	local nCurSel_Rs = m_CurSel_Rs
	EquipLingPai_OperatingSJ_Init()
	
	m_EquipBagIndex = nEquipBagIndex
	EquipLingPai_OperatingSJ_Refresh()
	EquipLingPai_OperatingSJ_OnActionItemLClicked( nCurSel_Rs )
	
end

-- baochau-knb 11/12: tu dong tang cap lien tuc, thieu Phi Thuy Tam Tinh thi server mua bu bang KNB (880010 RsLevelUp_RL IsBuy=1)
function EquipLingPai_OperatingSJ_Auto_Clicked()
	if g_AutoSJ == 1 then
		EquipLingPai_OperatingSJ_Auto_Stop()
		PushDebugMessage("Ðã d×ng tñ ðµng tång c¤p Bäo Châu.")
		return
	end
	if m_EquipBagIndex == -1 or m_CurSel_Rs == -1 or m_Rs_Idx[m_CurSel_Rs] ~= -3 then
		PushDebugMessage("Hãy ð£t L®nh Bài vào và ch÷n 1 Bäo Châu ð¬ tång c¤p.")
		return
	end
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end
	g_AutoSJ = 1
	g_AutoSJ_Rs = m_CurSel_Rs
	g_AutoSJ_Ready = 1
	if EquipLingPai_OperatingSJ_Auto_Check() == 0 then
		return
	end
	m_Button_Auto:SetText("D×ng")
	m_Button_OK:Disable()
	PushDebugMessage("B¡t ð¥u tñ ðµng tång c¤p Bäo Châu, thiªu Phï Thúy Tâm Tinh s¨ mua b¢ng KNB.")
	EquipLingPai_OperatingSJ_Auto_Timeproc()
	SetTimer("EquipLingPai_OperatingSJ", "EquipLingPai_OperatingSJ_Auto_Timeproc()", 400)
end

-- 0 = da dung (cap toi da / thieu tien / mat lenh bai)
function EquipLingPai_OperatingSJ_Auto_Check()
	if g_AutoSJ ~= 1 then
		return 0
	end
	if m_EquipBagIndex == -1 or g_AutoSJ_Rs == -1 or m_Rs_Idx[g_AutoSJ_Rs] ~= -3 then
		EquipLingPai_OperatingSJ_Auto_Stop()
		return 0
	end
	local nGrade = math.mod(PlayerPackage:GetItemTableIndex(m_EquipBagIndex),10)
	local _,uLevel = Lua_GetBagItemRl_Rs(nGrade, g_RS_EquipData, g_AutoSJ_Rs - 1)
	if uLevel >= 50 then
		EquipLingPai_OperatingSJ_Auto_Stop()
		PushDebugMessage("Bäo Châu ðã ðÕt c¤p t¯i ða 50.")
		return 0
	end
	if Player:GetData("MONEY") + Player:GetData("MONEY_JZ") < g_SJ_NeedMoney then
		EquipLingPai_OperatingSJ_Auto_Stop()
		PushDebugMessage("Không ðü ti«n: m²i l¥n tång c¤p c¥n 5 vàng.")
		return 0
	end
	return 1
end

function EquipLingPai_OperatingSJ_Auto_Timeproc()
	if g_AutoSJ ~= 1 then
		EquipLingPai_OperatingSJ_Auto_Stop()
		return
	end
	if this:IsVisible() == false then
		EquipLingPai_OperatingSJ_Auto_Stop()
		return
	end
	if g_AutoSJ_Ready ~= 1 then
		return
	end
	g_AutoSJ_Ready = 0
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name( "RsLevelUp_RL" );
		Set_XSCRIPT_ScriptID( 880010 );
		Set_XSCRIPT_Parameter( 0, m_EquipBagIndex );
		Set_XSCRIPT_Parameter( 1, g_AutoSJ_Rs - 1 );
		Set_XSCRIPT_Parameter( 2, 1 );
		Set_XSCRIPT_ParamCount( 3 );
	Send_XSCRIPT();
end

function EquipLingPai_OperatingSJ_Auto_Stop()
	if g_AutoSJ == 1 then
		KillTimer("EquipLingPai_OperatingSJ_Auto_Timeproc()")
	end
	g_AutoSJ = 0
	g_AutoSJ_Rs = -1
	g_AutoSJ_Ready = 0
	m_Button_Auto:SetText("Tñ ðµng (KNB)")
	if m_CurSel_Rs ~= -1 and m_Rs_Idx[m_CurSel_Rs] == -3 then
		m_Button_OK:Enable()
	end
end

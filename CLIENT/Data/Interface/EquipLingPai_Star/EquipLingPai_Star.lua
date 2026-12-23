--**********************************
--Linh Bài h® th¯ng
--Author: Tiêu Dao TØ
--QQ:857904341
--**********************************
local m_EquipBagIndex = -1

local g_ObjCared = -1
local g_UI_Command = 201406285

local g_MainFram_UnifiedPosition

local g_NeedMoney = 20000
local g_StarNum = 0
local g_LeveUpFailNum = 0

--kh±ng ki®n lßþng biªn ð±i
local m_MainFram
local m_ActionButton_Equip
local m_Button_OK
local m_Text_StarInfo
local m_Text_NextStarInfo
local m_Text_Success
local m_Text_MustSuccessNum

local m_Text_CurLevel
local m_Text_NeedItem
local m_Text_NeedNum
local m_CheckButton_Page = {}

local m_StaticText_NeedMoney
local m_StaticText_HaveJZ
local m_StaticText_HaveMoney

local g_QuickPurchaseCheck = 1
local g_AutoRiseStar = 0

function EquipLingPai_Star_PreLoad( )

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("RL_STAR_PUTIN_EQUIP")	
	this:RegisterEvent("RL_STAR_PACKET_RCLICK")	
	this:RegisterEvent("RL_STAR_REMOVE_EQUIP")
	this:RegisterEvent("UNIT_MONEY",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)
	
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED",false)
	
	this:RegisterEvent("GAMELOGIN_OPEN_SELECT_CHARACTOR")
end

function EquipLingPai_Star_OnLoad( )
	
	m_MainFram = EquipLingPai_Star_Frame
	m_ActionButton_Equip = EquipLingPai_Star_Object
	m_Button_OK = EquipLingPai_Star_OK
	
	m_Text_StarInfo = EquipLingPai_Star_ZhanShi1_Text
	m_Text_NextStarInfo = EquipLingPai_Star_ZhanShi2_Text
	m_Text_Success = EquipLingPai_Star_Info4
	m_Text_MustSuccessNum = EquipLingPai_Star_Info6
	
	m_StaticText_NeedMoney =  EquipLingPai_Star_NeedMoney
	m_StaticText_HaveJZ =  EquipLingPai_Star_SelfJiaozi
	m_StaticText_HaveMoney =  EquipLingPai_Star_SelfMoney
	
	g_MainFram_UnifiedPosition = EquipLingPai_Star_Frame:GetProperty( "UnifiedPosition" )

end

function EquipLingPai_Star_OnEvent( event )

	if ( event == "UI_COMMAND" ) and tonumber( arg0 ) == g_UI_Command then
		EquipLingPai_Star_Init()
		this:Show()
		g_ObjCared = -1
		local xx = Get_XParam_INT( 0 )
		g_ObjCared = DataPool : GetNPCIDByServerID( xx )
		if g_ObjCared == -1 then
			return
		end
		this:CareObject( g_ObjCared, 1)
		g_AutoRiseStar = 0
		EquipLingPai_Star_Zidong:SetText("#{LPZDSX_161107_3}")
		return
	end
	
	if ( event == "UI_COMMAND" ) and tonumber( arg0 ) == 20161110 then
		EquipLingPai_Star_Auto_Stop()
		return
	end
	
	if (event == "UI_COMMAND" and tonumber(arg0) == 201401111 and this:IsVisible()) then
		if arg1 ~= nil then
			EquipLingPai_Star_OnItemDragedDropFromBag( tonumber(arg1)  )
		end
		return
	end
	
	if (event == "UI_COMMAND" and tonumber(arg0) == 2019050801 and this:IsVisible() ) then
		g_StarNum = Get_XParam_INT(0)
		g_LeveUpFailNum = Get_XParam_INT(1)
		local  _,_,nMustSuccessTry,_ , _,strSuccessNum = Lua_GetBagItemRl_StarInfo(g_StarNum)
		local nMustSuccessTry_Server = Get_XParam_INT(2)
		m_Text_MustSuccessNum:SetText(tostring(nMustSuccessTry_Server))
--		PushDebugMessage("nMustSuccessTry_Server "..nMustSuccessTry_Server.." g_LeveUpFailNum "..g_LeveUpFailNum )
		local t_Success = ""
		if nMustSuccessTry_Server == 0 then
			t_Success = "#W100%"
		else
			t_Success = "#W"..tostring(strSuccessNum).."%#H(+"..tostring(math.ceil((g_LeveUpFailNum * 3)/100)).."%)"
		end
		m_Text_Success:SetText(t_Success)
		return
	end
	
	if (event == "RL_STAR_PACKET_RCLICK"  and this:IsVisible()) then
		if arg0 ~= nil  then
			EquipLingPai_Star_OnBagItemRClicked( tonumber(arg0)  )
		end
		return
	end
	
	if (event == "RL_STAR_REMOVE_EQUIP"  and this:IsVisible()) then
		EquipLingPai_Star_OnItemDragedDropAway()
		return
	end 
	
	if event == "HIDE_ON_SCENE_TRANSED"  then
        EquipLingPai_Star_CleanUp()
		this:Hide()
		if g_AutoRiseStar == 1 then
			EquipLingPai_Star_Auto_Stop()
		end
		return
	end
	
	if (event == "ADJEST_UI_POS" ) then
		EquipLingPai_Star_On_ResetPos()
		return
	end
	
	if (event == "VIEW_RESOLUTION_CHANGED") then
		EquipLingPai_Star_On_ResetPos()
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
	
	if (event == "UI_COMMAND" and tonumber(arg0) == 2019050802 and this:IsVisible() ) then
			EquipLingPai_Star_Refresh()
		return
	end

	if (event == "GAMELOGIN_OPEN_SELECT_CHARACTOR" ) then
		g_QuickPurchaseCheck = 1
		return
	end
end

--Windowthanh Không
function EquipLingPai_Star_CleanUp()
	
	m_ActionButton_Equip:SetActionItem(-1)
	
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end

	m_EquipBagIndex = -1
		
	m_Button_OK:Disable()

	m_Text_StarInfo:SetText("")
	m_Text_NextStarInfo:SetText("")
	m_Text_Success:SetText("")
	m_Text_MustSuccessNum:SetText("")
	
	m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
	
	if g_QuickPurchaseCheck == 1 then
		EquipLingPai_Star_ZidongCheckButton:SetProperty("Selected", "True")
	else
		EquipLingPai_Star_ZidongCheckButton:SetProperty("Selected", "False")
	end	
	
	EquipLingPai_Star_Zidong:Disable()
	EquipLingPai_Star_Zidong_Animate:Play(false)
end

--Windowtr¸ li®u cam ch¸u trÕng thái
function EquipLingPai_Star_Init()

	EquipLingPai_Star_CleanUp()
	m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
	
end

function Lua_GetBagItemRl_StarInfo(nStarLevel)
	local nStarEffect , strSuccess , nMustSuccessTry ,nNextStarLevel , nNextStarEffect = 0,0,0,0
	local nStarLevelData = {{10,50000,1000,5},{14,20000,500,20},{20,10000,100,40},{28,2000,100,100},{40,1000,50,200},{55,500,10,200},{75,100,5,200},{100,0,0,0},{130,0,0,0}}
	if nStarLevelData[nStarLevel] ~= nil then
		nStarEffect = nStarLevelData[nStarLevel][1]
		nMustSuccessTry = nStarLevelData[nStarLevel][4]
		strSuccessNum = nStarLevelData[nStarLevel][3]/10
		strSuccess = "#W"..tostring(nStarLevelData[nStarLevel][3]/10).."%#H(+"..tostring(math.ceil((g_LeveUpFailNum * 3)/100)).."%)"
		nNextStarLevel = nStarLevel + 1
		nNextStarEffect = nStarLevelData[nNextStarLevel][1]
	end
	return nStarEffect , strSuccess , nMustSuccessTry ,nNextStarLevel , nNextStarEffect,strSuccessNum
end

function EquipLingPai_Star_Refresh()

	if m_EquipBagIndex == -1 then
	
		EquipLingPai_Star_Init()
		return
		
	end
	
	local theAction = EnumAction(m_EquipBagIndex, "packageitem")
	if theAction:GetID() == 0 then
		EquipLingPai_Star_Init()
		return
	end
	local nLingPaiGrade = theAction:GetDefineID()
	nLingPaiGrade = math.mod(nLingPaiGrade,10);
	
	m_ActionButton_Equip:SetActionItem(theAction:GetID())
	LifeAbility : Lock_Packet_Item(m_EquipBagIndex,1)
	local nStarLevel =  PlayerPackage:GetItemQual(m_EquipBagIndex)
	local  nStarEffect , strSuccess , nMustSuccessTry ,nNextStarLevel , nNextStarEffect  = Lua_GetBagItemRl_StarInfo(nStarLevel)
	
	if nStarLevel and nStarLevel > 0 then
	
		m_Text_StarInfo:SetText("#{BHZB_140521_234}#G"..tostring(nStarLevel).."#r#{BHZB_140521_236}#G"..tostring(nStarEffect).."%#r#{BHZB_140521_237}#G"..tostring(nStarEffect).."%")
		if nStarLevel < 8 then
			m_Text_Success:SetText(strSuccess)
			m_Text_MustSuccessNum:SetText(tostring(nMustSuccessTry - g_LeveUpFailNum))
			m_Text_NextStarInfo:SetText("#{BHZB_140521_234}#G"..tostring(nNextStarLevel).."#r#{BHZB_140521_236}#G"..tostring(nNextStarEffect).."%#r#{BHZB_140521_237}#G"..tostring(nNextStarEffect).."%")
			m_Button_OK:Enable()
			m_StaticText_NeedMoney:SetProperty("MoneyNumber", tostring(g_NeedMoney))
			EquipLingPai_Star_Zidong:Enable()
			EquipLingPai_Star_Zidong_Animate:Play(true)
		else
			m_Text_Success:SetText("")
			m_Text_MustSuccessNum:SetText("")
			m_Text_NextStarInfo:SetText("#{BHZB_140521_234}#{BHZB_140521_250}#r#{BHZB_140521_236}#{BHZB_140521_250}#r#{BHZB_140521_237}#{BHZB_140521_250}")
			m_Button_OK:Disable()
			m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
			EquipLingPai_Star_Zidong:Disable()
			EquipLingPai_Star_Zidong_Animate:Play(false)
		end

	end
	
end

--theo tay nãi tha túm ðªn UI
function EquipLingPai_Star_OnItemDragedDropFromBag( iBagIndex )
	if g_AutoRiseStar == 1 then
		PushDebugMessage("#{LPZDSX_161107_11}") 
		return 
	end
	
	--hay không nªu nhß bài
	if LifeAbility:Get_Equip_Point(iBagIndex) ~= 10 then
		PushDebugMessage("#{BHZB_140521_109}")	
		return
	end
	
	--phóng thích nguyên lai trang b¸
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end
	
	EquipLingPai_Star_Init()
	m_EquipBagIndex = iBagIndex
	--näy sinh cái m¾i m£t biên
	EquipLingPai_Star_Refresh()
end

--theo tay nãi nµi hæu ki®n ði¬m ðánh
function EquipLingPai_Star_OnBagItemRClicked( iBagIndex )
	
	if g_AutoRiseStar == 1 then
		PushDebugMessage("#{LPZDSX_161107_11}") 
		return 
	end
	
	--hay không nªu nhß bài
	if LifeAbility:Get_Equip_Point(iBagIndex) ~= 10 then
		PushDebugMessage("#{BHZB_140521_109}")	
		return
	end
	
	--phóng thích nguyên lai trang b¸
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end
	
	EquipLingPai_Star_Init()
	m_EquipBagIndex = iBagIndex
	--näy sinh cái m¾i m£t biên
	EquipLingPai_Star_Refresh()	

end

--theo ActionItemtha túm ðªn Window· ngoài
function EquipLingPai_Star_OnItemDragedDropAway(  )
	if g_AutoRiseStar == 1 then
		PushDebugMessage("#{LPZDSX_161107_11}") 
		return 
	end
	
	EquipLingPai_Star_CleanUp()
	EquipLingPai_Star_Init()

end

--hæu ki®n ðan ðánh ActionItem
function EquipLingPai_Star_OnActionItemRClicked(  )
	
	if g_AutoRiseStar == 1 then
		PushDebugMessage("#{LPZDSX_161107_11}") 
		return 
	end
	
	EquipLingPai_Star_CleanUp()
	EquipLingPai_Star_Init()

end

--tä ki®n ðan ðánh ActionItem
function EquipLingPai_Star_OnActionItemLClicked(  )


end

--ði¬m ðánh OK
function EquipLingPai_Star_OnOkClicked(  )
	
	if g_AutoRiseStar == 1 then
		PushDebugMessage("#{LPZDSX_161107_11}") 
		return 
	end
	
	if m_EquipBagIndex == -1 then
		return
	end
	

	-- Clear_XSCRIPT();
		-- Set_XSCRIPT_Function_Name( "XYJCall" );
		-- Set_XSCRIPT_ScriptID( 990000 );
		-- Set_XSCRIPT_Parameter( 0, 1036 );
		-- Set_XSCRIPT_Parameter(1, m_EquipBagIndex    );         ---  trang b¸ tay nãi hß¾ng dçn tra cÑu
		-- Set_XSCRIPT_Parameter(2, g_QuickPurchaseCheck    );         --- tñ ðµng mua xác nh§n
		-- Set_XSCRIPT_ParamCount( 3 );
	-- Send_XSCRIPT();	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name( "LP_LeveUpStar" );
		Set_XSCRIPT_ScriptID( 880010 );
		Set_XSCRIPT_Parameter( 0, m_EquipBagIndex     );        -- ??????
		Set_XSCRIPT_Parameter( 1, g_QuickPurchaseCheck     );   --??????
		Set_XSCRIPT_ParamCount( 2 );
	Send_XSCRIPT();	

end

--ði¬m ðánh Cancel
function EquipLingPai_Star_OnCancelClicked(  )

	EquipLingPai_Star_CleanUp()
	this:Hide()

	if g_AutoRiseStar == 1 then
		EquipLingPai_Star_Auto_Stop()
		PushDebugMessage("#{LPZDSX_161107_17}")
	end
end

--ði¬m ðánh"X"
function EquipLingPai_Star_OnCloseClicked(  )

	EquipLingPai_Star_CleanUp()
	this:Hide()
	
	if g_AutoRiseStar == 1 then
		EquipLingPai_Star_Auto_Stop()
		PushDebugMessage("#{LPZDSX_161107_17}")
	end
end

function EquipLingPai_Star_OnHiden(  )

	EquipLingPai_Star_CleanUp()
	
	if g_AutoRiseStar == 1 then
		EquipLingPai_Star_Auto_Stop()
		PushDebugMessage("#{LPZDSX_161107_17}")
	end
end

function EquipLingPai_Star_On_ResetPos()

	m_MainFram:SetProperty( "UnifiedPosition", g_MainFram_UnifiedPosition )
	
end

--tñ ðµng mua
function EquipLingPai_Star_ZidongCheck_Clicked()

	if g_QuickPurchaseCheck == 1 then
		g_QuickPurchaseCheck = 0
		EquipLingPai_Star_ZidongCheckButton:SetProperty("Selected", "False")
	else
		g_QuickPurchaseCheck = 1
		EquipLingPai_Star_ZidongCheckButton:SetProperty("Selected", "True")
	end

end

--tñ ðµng thång tinh
function EquipLingPai_Star_Zidong_Clicked()

	if g_AutoRiseStar == 0 then
		--b¡t ð¥u mµt ki®n thång tinh
		g_AutoRiseStar = 1
		EquipLingPai_Star_Zidong:SetText("#{LPZDSX_161107_4}")
		SetTimer("EquipLingPai_Star","EquipLingPai_Star_Auto_Timeproc()", 300)
    
	elseif g_AutoRiseStar == 1 then
		--ðình chï mµt ki®n thång tinh
		EquipLingPai_Star_Auto_Stop()
		PushDebugMessage("#{LPZDSX_161107_17}")
	end

end

function EquipLingPai_Star_Auto_Rising()
	if this:IsVisible() == false then 
		return 0
	end
	
	if g_AutoRiseStar ~= 1 then
		return 0
	end

	if m_EquipBagIndex == -1 then
		PushDebugMessage("#{ZBQH_130521_14}")
		return 0
	end
	
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return 0
	end 
	
	if g_StarNum >= 8 then
		PushDebugMessage("#{LPZDSX_161107_16}")
		return 0
	end

	local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	if selfMoney < g_NeedMoney then
		PushDebugMessage("#{LPZDSX_161107_12}")
		return 0
	end 
		
	-- Clear_XSCRIPT()
		-- Set_XSCRIPT_Function_Name( "XYJCall" );
		-- Set_XSCRIPT_ScriptID( 990000 );
		-- Set_XSCRIPT_Parameter( 0, 1037     );
		-- Set_XSCRIPT_Parameter(1, m_EquipBagIndex    );         ---  trang b¸ tay nãi hß¾ng dçn tra cÑu
		-- Set_XSCRIPT_ParamCount( 2 );
	-- Send_XSCRIPT()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "RL_StarLevelup_Auto" );
		Set_XSCRIPT_ScriptID( 880010 );
		Set_XSCRIPT_Parameter( 0, m_EquipBagIndex     );         --- ??????
		Set_XSCRIPT_Parameter( 1, g_QuickPurchaseCheck ); -- ui-fixes-20261121: the KNB checkbox
		Set_XSCRIPT_ParamCount( 2 );
	Send_XSCRIPT()
	return 1
end

function EquipLingPai_Star_Auto_Timeproc()

	local ret = EquipLingPai_Star_Auto_Rising()
	if ret == 0 then
		EquipLingPai_Star_Auto_Stop()
	end

end

function EquipLingPai_Star_Auto_Stop()

	g_AutoRiseStar = 0
	EquipLingPai_Star_Zidong:SetText("#{LPZDSX_161107_3}")
	EquipLingPai_Star_OK:Enable()
	KillTimer("EquipLingPai_Star_Auto_Timeproc()")

end
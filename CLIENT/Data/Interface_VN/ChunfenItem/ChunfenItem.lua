--´ºÖ®¼Æ»®-ÃüÔË×ªÅÌ½Å±¾(¿Í»§¶Ë)

--//
--¿Ø¼þÁÐ±í
local m_Controls = {} 				--¿Ø¼þÁÐ±í
local g_rolltype = 1				--ÃüÔË×ªÅÌÀàÐÍ				
local g_ItemInd = 0					--³éÈ¡ÎïÆ·Ë÷Òý
local g_MaxRollCount = 0			--×î´ó³éÈ¡´ÎÊý
local g_levRollCount = 0			--Ê£Óà³éÈ¡´ÎÊý

local g_Frame_UnifiedPosition
local g_targetID = -1
local g_objCared = -1
local MAX_OBJ_DISTANCE = 3.0

--×ªÅÌ¿ØÖÆ
local g_Lightindex = 8	--Æô¶¯ÆðÊ¼Î»ÖÃ
local g_Step = 1		--Æô¶¯ÆðÊ¼²½Êý
local g_MaxStep = 4		--×î´ó²½Êý
local g_SumStep = 0		--²½ÊýÀÛ¼Ó
local g_RollStep = 1	--³é½±²½Öè(1:¿É³éÈ¡ 2:×ª¶¯ÖÐ 3:¿ÉÁìÈ¡)
local m_Lights = {}		--ÉÁ¹âµÆ¿Ø¼þÁÐ±í
local m_Steps = {}		--²½ÊýÁÐ±í
local m_Rates = {}		--ÆµÂÊÁÐ±í
local g_AddStep = 0	--ÐèÒªÔö¼ÓµÄ²½Êý

local g_GiftBox = {}
local g_ItemID = {}
local g_ActionItemID = {}

function ChunfenItem_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("SPRINTPLAN_TICKET_UPDATE")
end

function ChunfenItem_OnLoad()
	m_Controls = {
		m_RollButton = ChunfenItem_Open,
		m_GetButton = ChunfenItem_Get,
		--m_Note = ChunfenItem_Note,
		m_Frame = ChunfenItem_Frame,
	}
	
	m_Lights = {
		ChunfenItem_Image1,
		ChunfenItem_Image2,
		ChunfenItem_Image3,
		ChunfenItem_Image4,
		ChunfenItem_Image5,
		ChunfenItem_Image6,
		ChunfenItem_Image7,
		ChunfenItem_Image8,
		
	}
	
	--m_Lights[1]:Hide()
	--m_Lights[2]:Hide()
	--m_Lights[3]:Hide()
	--m_Lights[4]:Hide()
	--m_Lights[5]:Hide()
	--m_Lights[6]:Hide()
	--m_Lights[7]:Hide()
	--m_Lights[8]:Hide()
	
	g_GiftBox = {
		ChunfenItem_1,
		ChunfenItem_2,
		ChunfenItem_3,
		ChunfenItem_4,
		ChunfenItem_5,
		ChunfenItem_6,
		ChunfenItem_7,
		ChunfenItem_8,
	}
	
	g_ItemID =
	{
		--[1] = {itemid = 39920172, count = 1, name = "ÌìÁéµ¤"},
		--30504324
		[1] = {itemid = 20700063, count = 5, name = "Ly Höa"},
		[2] = {itemid = 38000656, count = 1, name = "Ngµ Linh Châu"},
		[3] = {itemid = 30008127, count = 1, name = "Ti¬u Huy«n Linh Ðan"},
		[4] = {itemid = 38000807, count = 1, name = "Ði¬n T¸ch Chú Giäi"},
		[5] = {itemid = 30008034, count = 1, name = "Kim Cß½ng Töa"},
		[6] = {itemid = 30505217, count = 1, name = "Càn Khôn H°"},
		[7] = {itemid = 10126049, count = 1, name = "Thøy HÕc T§p (15 Ngày)"},
		[8] = {itemid = 10141561, count = 1, name = "Thú cßÞi: Tß¶ng Vân HÕc (15 Ngày)"},
	}
	
	--local theActionI = DataPool:CreateActionItemForShow(g_Rosebang_Qingrenjie_Bonus[i].itemid, 1)
	
	--local theAction = DataPool:CreateActionItemForShow(g_Rosebang_Qingrenjie_Bonus[i].itemid, g_Rosebang_Qingrenjie_Bonus[i].count)
	--	if theAction:GetID() ~= 0 then
	--		Rosebang_Exchange_Qingrenjie_Action[i]:SetActionItem(theAction:GetID())
	--	end
	
	m_Steps = {
		4,
		25,
		8,
		4
	}
	m_Rates = {
		200,
		50,
		200,
		500
	}
	g_Frame_UnifiedPosition=m_Controls.m_Frame:GetProperty("UnifiedPosition")
	
end

function ChunfenItem_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 891027 ) then
		local operate = Get_XParam_INT(0)	
		if operate == g_rolltype then
			--´ò¿ªÃüÔËÖ®ÂÖ
			--local g_MaxRollCount = 0			--×î´ó³éÈ¡´ÎÊý
			--local g_levRollCount = 0			--Ê£Óà³éÈ¡´ÎÊý
			g_levRollCount = Get_XParam_INT(1)		--Ê£Óà³é½±´ÎÊý
			g_MaxRollCount = Get_XParam_INT(2)		--×î´ó³é½±´ÎÊý
			g_targetID = Get_XParam_INT(3)		
			g_ItemInd = Get_XParam_INT(4)			--½±Æ·Ë÷Òý
			
			if g_ItemInd > 0 and g_RollStep ~= 2 then
				g_RollStep = 3						--ÓÐÎïÆ·ÓÖÃ»ÓÐÔÚRollµÄ²½ÖèÔòÖ±½Ó×ßÁìÈ¡Á÷³Ì
			end
			
			g_objCared = DataPool : GetNPCIDByServerID(g_targetID)
			
			if g_objCared == -1 then
				PushDebugMessage("Dæ li®u máy chü có v¤n ð«")
				return
			end
			ChunfenItem_OpenFateRoll(g_levRollCount, g_MaxRollCount, g_ItemInd)
		elseif operate == 3 then
			--¿ªÊ¼³é½±
			local rolltype = Get_XParam_INT(1)
			if rolltype == g_rolltype then
				local itemIndex = Get_XParam_INT(2)
				ChunfenItem_TimerBegin(itemIndex)
			end
		elseif operate == 4 then
			--Áì½±½áÊøÍ¨Öª¿ÉÒÔÔÙ´ÎÁì½±
			local rolltype = Get_XParam_INT(1)
			if rolltype == g_rolltype then
				ChunfenItem_GainEnd()
			end
		end
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ChunfenItem_Frame_On_ResetPos()
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= g_objCared) then
			return
		end
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			ChunfenItem_CloseRoll()
		end	
	elseif (event == "SPRINTPLAN_TICKET_UPDATE" and this:IsVisible()) then
		--Ë¢ÐÂUI¶Ô»°
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "NotifyBack" )
			Set_XSCRIPT_ScriptID( 891027 )
			Set_XSCRIPT_Parameter( 0, g_targetID )
			Set_XSCRIPT_Parameter( 1, g_rolltype )
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	end
end

function ChunfenItem_OpenFateRoll(tLvCount, tMaxCount, tItemInd)
	if g_objCared ~= -1 then
		this:CareObject(g_objCared, 0, "ChunfenItem")
		this:CareObject(g_objCared, 1, "ChunfenItem")
	else
		return
	end
	
	--msgStr = ScriptGlobal_Format("#{YNZJ_141225_24}",tLvCount,tMaxCount)

	--m_Controls.m_Note:SetText(msgStr)
	
	if tItemInd > 0 then
		if g_RollStep ~= 2 then
			m_Controls.m_RollButton:SetProperty( "Visible", "False" )
			m_Controls.m_GetButton:SetProperty( "Visible", "True" )
			g_RollStep = 3
		end
	else
		m_Controls.m_RollButton:SetProperty( "Visible", "True" )
		m_Controls.m_GetButton:SetProperty( "Visible", "False" )
		g_RollStep = 1
	end
	
	local theAction1 = DataPool:CreateActionItemForShow(g_ItemID[1].itemid, g_ItemID[1].count)
	local theAction2 = DataPool:CreateActionItemForShow(g_ItemID[2].itemid, g_ItemID[2].count)
	local theAction3 = DataPool:CreateActionItemForShow(g_ItemID[3].itemid, g_ItemID[3].count)
	local theAction4 = DataPool:CreateActionItemForShow(g_ItemID[4].itemid, g_ItemID[4].count)
	local theAction5 = DataPool:CreateActionItemForShow(g_ItemID[5].itemid, g_ItemID[5].count)
	local theAction6 = DataPool:CreateActionItemForShow(g_ItemID[6].itemid, g_ItemID[6].count)
	local theAction7 = DataPool:CreateActionItemForShow(g_ItemID[7].itemid, g_ItemID[7].count)
	local theAction8 = DataPool:CreateActionItemForShow(g_ItemID[8].itemid, g_ItemID[8].count)
	
	g_ActionItemID[1] = theAction1:GetID()
	g_ActionItemID[2] = theAction2:GetID()
	g_ActionItemID[3] = theAction3:GetID()
	g_ActionItemID[4] = theAction4:GetID()
	g_ActionItemID[5] = theAction5:GetID()
	g_ActionItemID[6] = theAction6:GetID()
	g_ActionItemID[7] = theAction7:GetID()
	g_ActionItemID[8] = theAction8:GetID()
	
	g_GiftBox[1]:SetActionItem(g_ActionItemID[1])
	g_GiftBox[2]:SetActionItem(g_ActionItemID[2])
	g_GiftBox[3]:SetActionItem(g_ActionItemID[3])
	g_GiftBox[4]:SetActionItem(g_ActionItemID[4])
	g_GiftBox[5]:SetActionItem(g_ActionItemID[5])
	g_GiftBox[6]:SetActionItem(g_ActionItemID[6])
	g_GiftBox[7]:SetActionItem(g_ActionItemID[7])
	g_GiftBox[8]:SetActionItem(g_ActionItemID[8])
		
	this:Show()
end

function ChunfenItem_CloseRoll()
	if g_objCared ~= -1 then
		this:CareObject(g_objCared, 0, "ChunfenItem")
		g_objCared = -1
	end
	
	this:Hide()
end

function ChunfenItem_Frame_On_ResetPos()
	 m_Controls.m_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
end

function ChunfenItem_Roll_Effect()	
	-- Õý³£×ª¶¯
	local lightnow = g_Lightindex
	local lightnext = g_Lightindex + 1
	if lightnext == 9 then
		lightnext = 1
	end
	
	m_Lights[lightnow] : PlayWarning( 0 )
	m_Lights[lightnext] : PlayWarning( 1 )
	
	g_Lightindex = lightnext
	
	-- ×ª¶¯¿ØÖÆ
	g_SumStep = g_SumStep + 1
	local maxStep = m_Steps[g_Step]
	if g_Step == 2 then
		maxStep = m_Steps[g_Step] + g_AddStep
	end
	if g_SumStep >= maxStep then
		g_Step = g_Step + 1
		g_SumStep = 0
		KillTimer("ChunfenItem_Tick()")
		if g_Step <= g_MaxStep then
			SetTimer("ChunfenItem","ChunfenItem_Tick()", m_Rates[g_Step])
		else
			-- ×ª¶¯½áÊø,½±Æ·¿ÉÁìÈ¡×´Ì¬
			g_RollStep = 3
			m_Controls.m_RollButton:SetProperty( "Visible", "False" )
			m_Controls.m_GetButton:SetProperty( "Visible", "True" )
			
			-- Í¨Öª·þÎñÆ÷
			Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "LuckyRollEnd" )
			Set_XSCRIPT_ScriptID( 891027 )
			Set_XSCRIPT_Parameter( 0, g_targetID )
			Set_XSCRIPT_Parameter( 1, g_rolltype )
			Set_XSCRIPT_ParamCount(2)
			Send_XSCRIPT()
			
			if this:IsVisible() then
				Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name( "NotifyBack" )
				Set_XSCRIPT_ScriptID( 891027 )
				Set_XSCRIPT_Parameter( 0, g_targetID )
				Set_XSCRIPT_Parameter( 1, g_rolltype )
				Set_XSCRIPT_ParamCount(2)
				Send_XSCRIPT()
			end
			
		end
		
	end
end

function ChunfenItem_TimerBegin( ind )
	if g_RollStep == 2 then
		PushDebugMessage("#{YNZJ_141225_30}")
		return
	end
	--¸üÐÂ½çÃæ´ÎÊýÏÔÊ¾
	g_levRollCount = g_levRollCount - 1
	--msgStr = ScriptGlobal_Format("#{YNZJ_141225_24}",g_levRollCount,g_MaxRollCount)
	--m_Controls.m_Note:SetText(msgStr)
	
	ChunfenItem_CalcAddStep(ind)
	g_RollStep = 2 --Ò¡½±ÖÐ
	m_Lights[g_Lightindex] : PlayWarning( 0 )
	g_Lightindex = 8
	g_Step = 1
	g_SumStep = 0
	KillTimer("ChunfenItem_Tick()")
	SetTimer("ChunfenItem","ChunfenItem_Tick()", m_Rates[g_Step])
end

function ChunfenItem_GainEnd()
	g_RollStep = 1
	m_Controls.m_RollButton:SetProperty( "Visible", "True" )
	m_Controls.m_GetButton:SetProperty( "Visible", "False" )
end

--Tick
function ChunfenItem_Tick()
	ChunfenItem_Roll_Effect()
end

--Calc
function ChunfenItem_CalcAddStep(Ind)
	local sumStep = 0
	for i, v in m_Steps do
		sumStep = sumStep + v
	end
	local currInd = math.mod(sumStep, 8)
	g_AddStep = math.mod((8 + (Ind - currInd)), 8)
end

--»Øµ÷º¯Êý-¹Ø±Õ
function ChunfenItem_OnClosed()
	ChunfenItem_CloseRoll()
end

--»Øµ÷º¯Êý-Ò¡ÆðÀ´~~
function ChunfenItem_Roll()
	local isInHell = IsInHell()
	if isInHell == 1 then
		return
	end

	if g_RollStep == 2 then
		PushDebugMessage("#{YNZJ_141225_30}")
		return
	end
	
	if g_RollStep == 3 then
		--ÇëÇóÁì½±
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "GivePrize" )
			Set_XSCRIPT_ScriptID( 891027 )
			Set_XSCRIPT_Parameter( 0, g_rolltype )
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
		
	elseif g_RollStep == 1 then
		--ÇëÇóÒ¡½±
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "ChunfenItemRoll" )
			Set_XSCRIPT_ScriptID( 891027 )
			Set_XSCRIPT_Parameter( 0, g_rolltype )
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
	end
end

function FunChunfenItem_Get()
	ChunfenItem_Roll()
end
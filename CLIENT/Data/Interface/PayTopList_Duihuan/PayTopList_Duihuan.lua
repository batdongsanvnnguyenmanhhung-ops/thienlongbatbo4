
local g_PayTopList_Duihuan_UnifiedPosition = nil
local g_CurJifenData = 1057;
local g_TotalJifenData = 1058;
local g_PayTopList_Duihuan_ActionButton = {};


function PayTopList_Duihuan_PreLoad()

	this:RegisterEvent("UI_COMMAND")
		-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("FATIE_SECCONFIRM");	
	this:RegisterEvent("UI_COMMAND");	
end

--===============================================
-- OnLoad()
--===============================================
function PayTopList_Duihuan_OnLoad()
	g_PayTopList_Duihuan_UnifiedPosition = PayTopList_Duihuan_Frame:GetProperty("UnifiedPosition")
	
	g_PayTopList_Duihuan_ActionButton[1] = PayTopList_Duihuan_Exchange1_Icon;
	g_PayTopList_Duihuan_ActionButton[2] = PayTopList_Duihuan_Exchange2_Icon;
	g_PayTopList_Duihuan_ActionButton[3] = PayTopList_Duihuan_Exchange3_Icon;
	g_PayTopList_Duihuan_ActionButton[4] = PayTopList_Duihuan_Exchange4_Icon;
end

--===============================================
-- OnEvent()
--===============================================
function PayTopList_Duihuan_OnEvent(event)
	if (event  == "UI_COMMAND") and (tonumber(arg0) == 20130514) then
		PayTopList_Duihuan_Open()
	elseif(event == "VIEW_RESOLUTION_CHANGED") then
		PayTopList_Duihuan_ResetPos()
	elseif(event == "ADJEST_UI_POS") then
		PayTopList_Duihuan_ResetPos()
	elseif(event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide()
	elseif (event  == "UI_COMMAND") and (tonumber(arg0) == 20160512) then		
		if (this:IsVisible()) then
			PayTopList_Duihuan_Open()
		end
	end
end

function PayTopList_Duihuan_ResetPos()
		PayTopList_Duihuan_Frame:SetProperty("UnifiedPosition",g_PayTopList_Duihuan_UnifiedPosition)
end

function PayTopList_Duihuan_OnHiden()
	this:Hide()
end

function PayTopList_Duihuan_Open()
	PayTopList_Duihuan_Tab1:SetCheck(0)
	PayTopList_Duihuan_Tab3:SetCheck(1)
	
	local time_Start,M1_end,M2_end,time_end = DataPool:GetMingDongTime();
	--b¡t ð¥u th¶i gian
	local StartYear = math.floor(time_Start/10000)
	local StartMon = math.mod(math.floor(time_Start/100),100)
	local StartDay = math.mod(math.floor(time_Start),100)
	--kªt thúc th¶i gian
	local time_endYear = math.floor(time_end/10000)
	local time_endMon = math.mod(math.floor(time_end/100),100)
	local time_endDay = math.mod(math.floor(time_end),100)
	local nTaxe1 = ScriptGlobal_Format("#{MDJH_141014_35}", StartYear,StartMon,StartDay,time_endYear,time_endMon,time_endDay)
	PayTopList_Duihuan_Info:SetText(nTaxe1)
	
	local CurJifenData =  DataPool:GetPCurJifenData()
	local curJifen =  DataPool:GetPlayerMission_DataRound(398);
	local totalJifen =  DataPool:GetPlayerMission_DataRound(CurJifenData);

	local curJifenStr = ScriptGlobal_Format("#{MDJH_130507_41}", curJifen)
	local totalJifenStr = ScriptGlobal_Format("#{MDJH_130507_40}", totalJifen)
	PayTopList_Duihuan_GetNumText:SetText(totalJifenStr)
	PayTopList_Duihuan_AvailNumText:SetText(curJifenStr)

	local nItenm = {38000545,38000546,38000547,20800058}
	for i=1, 4 do
		local theAction = DataPool:CreateActionItemForShow(nItenm[i],1)
		if theAction:GetID() ~= 0 then	
			g_PayTopList_Duihuan_ActionButton[i]:SetActionItem(theAction:GetID())
		end
	end
								
	this:Show()
end

function PayTopList_Duihuan_Benqu()
	Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "ClientAskTopList" )
			Set_XSCRIPT_ScriptID( 890084 )
			Set_XSCRIPT_Parameter(0,0)
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
end

function PayTopList_Duihuan_Zhanqu()
	PushEvent("FATIE_SECCONFIRM","PayTopList_ZhanQu_Open")
end

function PayTopList_Duihuan_Click(index)
	if index<0 or index>4 then
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetPrize" )
		Set_XSCRIPT_ScriptID( 890084 )
		Set_XSCRIPT_Parameter(0,index);
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end
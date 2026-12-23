
local g_PayTopList_Duihuan_UnifiedPosition = nil
local g_CurJifenData = 1057;
local g_TotalJifenData = 1058;
local g_PayTopList_Duihuan_ActionButton = {};


function PayTopList_Duihuan_PreLoad()

	this:RegisterEvent("UI_COMMAND")
		-- 游戏窗口尺寸发生了变化
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- 游戏分辨率发生了变化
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
end

--===============================================
-- OnEvent()
--===============================================
function PayTopList_Duihuan_OnEvent(event)
	if ( event == "FATIE_SECCONFIRM" and arg0 == "PayTopList_DuiHuan_Open") then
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
	
	for i = 1 , 3 do
		g_PayTopList_Duihuan_ActionButton[i]:SetActionItem(-1)
	end
	DataPool:Lua_ClearMingDongDuiHuanActionItem();
end

function PayTopList_Duihuan_Open()
	PayTopList_Duihuan_Tab1:SetCheck(0)
	PayTopList_Duihuan_Tab2:SetCheck(0)
	PayTopList_Duihuan_Tab3:SetCheck(1)

	local curJifen =  DataPool:GetPlayerMission_DataRound(g_CurJifenData);
	local totalJifen =  DataPool:GetPlayerMission_DataRound(g_TotalJifenData);

	local curJifenStr = ScriptGlobal_Format("#{MDJH_130507_41}", curJifen)
	local totalJifenStr = ScriptGlobal_Format("#{MDJH_130507_40}", totalJifen)
	PayTopList_Duihuan_GetNumText:SetText(totalJifenStr)
	PayTopList_Duihuan_AvailNumText:SetText(curJifenStr)

	DataPool:Lua_ClearMingDongDuiHuanActionItem();
		if KaJi:LuaFnIsKaJiServer() == 1 and KaJi:LuaFnGetKaJiType(49) > 0 then  --卡级
			DataPool:Lua_SetMingDongDuiHuanActionItem( 0, 38003013 );
			DataPool:Lua_SetMingDongDuiHuanActionItem( 1, 38003014 );
			DataPool:Lua_SetMingDongDuiHuanActionItem( 2, 38003015 );
		else
			DataPool:Lua_SetMingDongDuiHuanActionItem( 0, 38005645 );
			DataPool:Lua_SetMingDongDuiHuanActionItem( 1, 38005646 );
			DataPool:Lua_SetMingDongDuiHuanActionItem( 2, 38005647 );
		end
	DataPool:Lua_UpdateMingDongDuiHuanActionItem();
				
	for i=1, 3 do
		local theAction = EnumAction(i - 1, "mingdongduihuan")
		if theAction:GetID() ~= 0 then	
			g_PayTopList_Duihuan_ActionButton[i]:SetActionItem(theAction:GetID())
		end
	end
								
	this:Show()
end

function PayTopList_Duihuan_Benqu()
	PushEvent("FATIE_SECCONFIRM","PayTopList_BenQu_Open")
end

function PayTopList_Duihuan_Zhanqu()
	PushEvent("FATIE_SECCONFIRM","PayTopList_ZhanQu_Open")
end

function PayTopList_Duihuan_Click(index)
	if index<0 or index>3 then
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetPrize" )
		Set_XSCRIPT_ScriptID( 890084 )
		Set_XSCRIPT_Parameter(0,index);
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end
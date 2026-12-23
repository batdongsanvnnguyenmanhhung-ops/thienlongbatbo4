-- 2019Q1ÖÜÄêÇì-ÈÎÎñ×Ü½çÃæ

local g_Frame_UnifiedPosition
--»î¶¯°´Å¥Ð¡ºìµã
local g_RedPointInfo = {}
--»î¶¯Ò³Ç©
local g_PageButton = {}

function ZhouNian12_Guide_PreLoad()

	this:RegisterEvent("UI_COMMAND", true)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--½ø³¡¾°¹Ø±Õ½çÃæ
	this:RegisterEvent("ADJEST_UI_POS",false)

end


function ZhouNian12_Guide_OnLoad()

	g_Frame_UnifiedPosition = ZhouNian12_Guide_Frame:GetProperty("UnifiedPosition")

	g_RedPointInfo =
	{
		{ btn = ZhouNian12_Guide_TongziBtn, 		tips = ZhouNian12_Guide_TongziBtn_Tips, 		nScriptID = 790003, 	nUICommandID = 920190319, bShow = 0, },			--Í¯×Ó
		{ btn = ZhouNian12_Guide_HuarongdaoBtn, 	tips = ZhouNian12_Guide_HuarongdaoBtn_Tips, 	nScriptID = 893067, 	nUICommandID = 89306788, bShow = 0, },			--»ªÈÝµÀ
		{ btn = ZhouNian12_Guide_TanbaoBtn, 		tips = ZhouNian12_Guide_TanbaoBtn_Tips, 		nScriptID = 893065, 	nUICommandID = 89306504, bShow = 0, },			--Ì½±¦
		{ btn = ZhouNian12_Guide_XuanchuanBtn, 		tips = ZhouNian12_Guide_XuanchuanBtn_Tips, 		nScriptID = 893075, 	nUICommandID = 89307501, bShow = 0, },			--H5
	}

	ZhouNian12_Guide_InitRedPoint()

end


function ZhouNian12_Guide_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 89306601 then

		ZhouNian12_Guide_Update()

	elseif event == "UI_COMMAND" and tonumber(arg0) == 89306506 then

		ZhouNian12_Guide_FuBen()

	elseif event == "UI_COMMAND" then

		for i = 1, table.getn(g_RedPointInfo) do
			if tonumber( arg0 ) == tonumber(g_RedPointInfo[i].nUICommandID) then
				local nScriptID = Get_XParam_INT(0)
				local bShow = Get_XParam_INT(1)
				if tonumber( nScriptID ) ~= nil and tonumber( nScriptID ) > 0 and tonumber( nScriptID ) == tonumber(g_RedPointInfo[i].nScriptID) then
					g_RedPointInfo[i].bShow = bShow

					--Ë¢ÐÂ½çÃæ
					if this:IsVisible() then
						--¸üÐÂ»î¶¯Ð¡ºìµã
						ZhouNian12_Guide_UpdateRedPoint()
						--¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
						ZhouNian12_Guide_UpdateQuickEnter()
					else
						--¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
						ZhouNian12_Guide_UpdateQuickEnter()
					end
				end
				--Ìø³ö
				break
			end
		end

	elseif event == "VIEW_RESOLUTION_CHANGED" then

		ZhouNian12_Guide_On_ResetPos()

	elseif event == "HIDE_ON_SCENE_TRANSED" then

		ZhouNian12_Guide_Close()

	elseif event == "ADJEST_UI_POS" then

		ZhouNian12_Guide_On_ResetPos()

	end

end

--=========
-- ³õÊ¼»¯»î¶¯Ð¡ºìµã
--=========
function ZhouNian12_Guide_InitRedPoint()

	-- Çå¿ÕÐ¡ºìµã
	for i = 1, table.getn(g_RedPointInfo) do
		g_RedPointInfo[i].bShow = 0
	end

	-- ÇëÇóÈ«²¿»î¶¯Ð¡ºìµã
	if (IsInTServer() == 1) then
		--PushDebugMessage("#{BHKF_140909_327}")
		return
	end	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateAllRedPoint" )
		Set_XSCRIPT_ScriptID( 893066 )
		Set_XSCRIPT_ParamCount( 0 )
	Send_XSCRIPT()

	-- ¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
	ZhouNian12_Guide_UpdateQuickEnter()

end

--=========
-- ¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
--=========
function ZhouNian12_Guide_UpdateQuickEnter()

	local bShow = 0

	for i = 1, table.getn(g_RedPointInfo) do
		if 1 == g_RedPointInfo[i].bShow then
			bShow = 1
			break
		end
	end

	PushEvent("2019Q1ZHOUNIANQING_QUICKENTER", bShow)

end

--=========
-- ´ò¿ª
--=========
function ZhouNian12_Guide_Update()

	-- ÏÔÊ¾
	this:Show()

	--¸üÐÂ»î¶¯Ð¡ºìµã
	ZhouNian12_Guide_UpdateRedPoint()

	--¸üÐÂÖ÷½çÃæ¿ì½Ý°´Å¥Ð¡ºìµã
	ZhouNian12_Guide_UpdateQuickEnter()

end

--=========
-- ¸üÐÂ»î¶¯Ð¡ºìµã
--=========
function ZhouNian12_Guide_UpdateRedPoint()

	--»î¶¯Ð¡ºìµã
	for i = 1, table.getn(g_RedPointInfo) do
		if g_RedPointInfo[i].tips ~= nil then
			g_RedPointInfo[i].tips:Hide()
			if g_RedPointInfo[i].bShow == 1 then
				g_RedPointInfo[i].tips:Show()
			end
		end
	end

end

--=========
-- ¹Ø±Õ
--=========
function ZhouNian12_Guide_Close()


	this:Hide()

end

--=========
-- »ªÈÝµÀ
--=========
function ZhouNian12_Guide_HuarongdaoClicked()

	local curDay = tonumber(DataPool:GetServerDayTime());
	if curDay < 20190418 or curDay > 20190425 then
		PushDebugMessage("#{ZNYR_190316_09}")
		return
	end

	local nLevel = Player:GetLevel();
	if nLevel < 30 then
		PushDebugMessage("#{ZNYR_190316_10}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateTheRedPoint" )
		Set_XSCRIPT_ScriptID( 893066 )
		Set_XSCRIPT_Parameter(0, 893067)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenUI" )
		Set_XSCRIPT_ScriptID( 893066 )
		Set_XSCRIPT_Parameter(0, 893066)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
	PushDebugMessage("#{ZNYR_190316_11}")

end

--=========
-- ÃØ¾³
--=========
function ZhouNian12_Guide_TanbaoClicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateTheRedPoint" )
		Set_XSCRIPT_ScriptID( 893066 )
		Set_XSCRIPT_Parameter(0, 893065)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenUI" )
		Set_XSCRIPT_ScriptID( 893066 )
		Set_XSCRIPT_Parameter(0, 893065)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()


end

--=========
-- Í¯×Ó
--=========
function ZhouNian12_Guide_TongziClicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateTheRedPoint" )
		Set_XSCRIPT_ScriptID( 893066 )
		Set_XSCRIPT_Parameter(0, 790003)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenUI" )
		Set_XSCRIPT_ScriptID( 893066 )
		Set_XSCRIPT_Parameter(0, 790003)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

end

--=========
-- H5³é½±
--=========
function ZhouNian12_Guide_XuanchuanClicked()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "UpdateTheRedPoint" )
		Set_XSCRIPT_ScriptID( 893066 )
		Set_XSCRIPT_Parameter(0, 893075)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenUI" )
		Set_XSCRIPT_ScriptID( 893066 )
		Set_XSCRIPT_Parameter(0, 893075)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

end

--=========
-- ÖØÖÃ
--=========
function ZhouNian12_Guide_On_ResetPos()

	ZhouNian12_Guide_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)

end

--=========
-- °ïÖú
--=========
function ZhouNian12_Guide_Client_HelpClicked()

end

--=========
-- ¹Ø±Õ
--=========
function ZhouNian12_Guide_OnHiden()
	ZhouNian12_Guide_Close()
end

--=========
-- ¸±±¾»Øµ÷ Ñ°Â·
--=========
function ZhouNian12_Guide_FuBen()

    local Posvec = {242,269,0,"HÕc Vû"}

    curSceneID = GetSceneID()
    if g_SameSceneId[ tonumber(Posvec[3]) ] and g_SameSceneId[ tonumber(Posvec[3]) ]  == curSceneID then
    	AutoRunToTarget(tonumber(Posvec[1]),tonumber(Posvec[2]))
    else
    	AutoRunToTargetEx(tonumber(Posvec[1]),tonumber(Posvec[2]),tonumber(Posvec[3]))
    end

    SetAutoRunTargetNPCName(tostring(Posvec[4]))

end

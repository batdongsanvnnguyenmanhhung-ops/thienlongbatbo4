------------------------------------
-- võ ðÕo hai t¥ng l¸ch lãm nhi®m vø
-- hi®p to l¾n ngß¶i
-- nhi®m vø 3
-- th§t th¶i trß¾c m£t biên
------------------------------------

local g_Frame_UnifiedPosition
local g_LeftTime = 0

--================================================
-- PreLoad()
--================================================
function XiaZhiDaZhe_DaoJiShi_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")	
	this:RegisterEvent("PLAYER_LEAVE_WORLD")
end

--================================================
-- OnLoad()
--================================================
function XiaZhiDaZhe_DaoJiShi_OnLoad()
	g_Frame_UnifiedPosition = XiaZhiDaZhe_DaoJiShiFrame:GetProperty("UnifiedPosition")
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function XiaZhiDaZhe_DaoJiShi_ResetPos()
	XiaZhiDaZhe_DaoJiShiFrame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
end

--================================================
-- OnEvent()
--================================================
function XiaZhiDaZhe_DaoJiShi_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 89320301) then
		local bOpen = tonumber(Get_XParam_INT(0))
		g_LeftTime = tonumber(Get_XParam_INT(1))
		--quan m£t biên
		if bOpen == nil or bOpen == 0 then
			if( this:IsVisible() ) then
	      XiaZhiDaZhe_DaoJiShi_OnHiden()
			end
			return
		end
		--khai m£t biên
		if bOpen == 1 then
			this:Show()
			-- che d¤u thêm khi hình änh
			XiaZhiDaZhe_DaoJiShiMiniTitle_SJ:Hide()
			-- bi¬u hi®n th§t th¶i trß¾c
			local min = math.floor(g_LeftTime/60)
			local sec = math.mod(g_LeftTime,60)
			XiaZhiDaZhe_DaoJiShiMiniTitle:SetText( ScriptGlobal_Format("#{XZDZ_220428_115}", min, sec) )
			KillTimer("XiaZhiDaZhe_DaoJiShi_Proc()")
			SetTimer("XiaZhiDaZhe_DaoJiShi","XiaZhiDaZhe_DaoJiShi_Proc()", 1000)
			return
		end
		--loát m£t biên
		if bOpen == 2 then
			if( this:IsVisible() ) then
				-- bi¬u hi®n th§t th¶i trß¾c
				local min = math.floor(g_LeftTime/60)
				local sec = math.mod(g_LeftTime,60)
				XiaZhiDaZhe_DaoJiShiMiniTitle:SetText( ScriptGlobal_Format("#{XZDZ_220428_115}", min, sec) )
				KillTimer("XiaZhiDaZhe_DaoJiShi_Proc()")
				SetTimer("XiaZhiDaZhe_DaoJiShi","XiaZhiDaZhe_DaoJiShi_Proc()", 1000)
				-- bi¬u hi®n thêm khi hình änh
				local bAdd = tonumber(Get_XParam_INT(2))
				if bAdd ~= nil and bAdd == 1 then
					XiaZhiDaZhe_DaoJiShiMiniTitle_SJ:Show()
					KillTimer("XiaZhiDaZhe_AddTime_Proc()")
					SetTimer("XiaZhiDaZhe_DaoJiShi","XiaZhiDaZhe_AddTime_Proc()", 2000)
				end
			end
			return
		end
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		XiaZhiDaZhe_DaoJiShi_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		XiaZhiDaZhe_DaoJiShi_ResetPos()
	elseif (event == "PLAYER_LEAVE_WORLD" and this:IsVisible()) then
		XiaZhiDaZhe_DaoJiShi_OnHiden()
	end
end

--================================================
-- ðóng cØa m£t biên
--================================================
function XiaZhiDaZhe_DaoJiShi_OnHiden()
	KillTimer("XiaZhiDaZhe_DaoJiShi_Proc()")
	KillTimer("XiaZhiDaZhe_AddTime_Proc()")
	this:Hide()
end

--================================================
-- mµt l¥n næa khiêu chiªn
--================================================
function XiaZhiDaZhe_DaoJiShi_Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ConfirmOpen")
		Set_XSCRIPT_ScriptID(893202)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

--================================================
-- th§t th¶i trß¾c ð±i m¾i
--================================================
function XiaZhiDaZhe_DaoJiShi_Proc()	
	if g_LeftTime <= 0 then
		XiaZhiDaZhe_DaoJiShi_Close()
		return
	end	
	g_LeftTime = g_LeftTime -1
	local min = math.floor(g_LeftTime/60)
	local sec = math.mod(g_LeftTime,60)
	XiaZhiDaZhe_DaoJiShiMiniTitle:SetText( ScriptGlobal_Format("#{XZDZ_220428_115}", min, sec) )	
end

--================================================
-- th§t th¶i trß¾c kªt thúc
--================================================
function XiaZhiDaZhe_DaoJiShi_Close()
	KillTimer("XiaZhiDaZhe_DaoJiShi_Proc()")
	--XiaZhiDaZhe_DaoJiShi_OnHiden()	
end

--================================================
-- thêm khi ð±i m¾i
--================================================
function XiaZhiDaZhe_AddTime_Proc()
	XiaZhiDaZhe_DaoJiShiMiniTitle_SJ:Hide()
	KillTimer("XiaZhiDaZhe_AddTime_Proc()")
end
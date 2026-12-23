------------------------------------
-- võ ðÕo hai t¥ng l¸ch lãm nhi®m vø
-- ng÷c ð©p kÏ tr§n
-- nhi®m vø 3
-- bän sao m£t biên
------------------------------------

local g_Frame_UnifiedPosition

local g_IconCtrl = {}

local g_Stage = -1--???
local g_MaxStage = 5--???
local g_LeftTime = 0--????????
local g_MaxIcon = 6--??????

--================================================
-- PreLoad()
--================================================
function Wudaoqizhen_Pozhenjifen_PreLoad()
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
function Wudaoqizhen_Pozhenjifen_OnLoad()
	g_Frame_UnifiedPosition = Wudaoqizhen_Pozhenjifen_Frame:GetProperty("UnifiedPosition")		
	g_IconCtrl[1] = Wudaoqizhen_Pozhenjifen_Item1
	g_IconCtrl[2] = Wudaoqizhen_Pozhenjifen_Item2
	g_IconCtrl[3] = Wudaoqizhen_Pozhenjifen_Item3
	g_IconCtrl[4] = Wudaoqizhen_Pozhenjifen_Item4
	g_IconCtrl[5] = Wudaoqizhen_Pozhenjifen_Item5
	g_IconCtrl[6] = Wudaoqizhen_Pozhenjifen_Item6
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Wudaoqizhen_Pozhenjifen_ResetPos()
	Wudaoqizhen_Pozhenjifen_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
end

--================================================
-- OnEvent()
--================================================
function Wudaoqizhen_Pozhenjifen_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 89321201) then
		g_Stage = tonumber(Get_XParam_INT(0))
		local nRest = tonumber(Get_XParam_INT(1))
		local nTime = tonumber(Get_XParam_INT(2))
		-- trß¾c m£t tiªn ðµ ð® m¤y luân
		if g_Stage < 0 or g_Stage > g_MaxStage then
			Wudaoqizhen_Pozhenjifen_OnHiden()
			return
		end
		-- tiªn ðµ còn chßa b¡t ð¥u
		if g_Stage == 0 then
			-- ðóng cØa bän luân th§t th¶i trß¾c
			Wudaoqizhen_Pozhenjifen_Text2:Hide()
			Wudaoqizhen_Pozhenjifen_Time:Hide()
			--ðóng cØa 10s th§t th¶i trß¾c
			g_LeftTime = 0
			Wudaoqizhen_Pozhenjifen_Text3:Hide()
			KillTimer("Wudaoqizhen_Pozhenjifen_Proc()")
			-- m· ra cam ch¸u bi¬u hi®n
			Wudaoqizhen_Pozhenjifen_Text4:Show()
		-- hay không trung tràng nghï ng½i
		elseif nRest == 1 then
			-- ðóng cØa cam ch¸u bi¬u hi®n
			Wudaoqizhen_Pozhenjifen_Text4:Hide()
			-- ðóng cØa bän luân th§t th¶i trß¾c
			Wudaoqizhen_Pozhenjifen_Text2:Hide()
			Wudaoqizhen_Pozhenjifen_Time:Hide()
			--m· ra 10s th§t th¶i trß¾c
			g_LeftTime = 10
			Wudaoqizhen_Pozhenjifen_Text3:Show()
			Wudaoqizhen_Pozhenjifen_Text3:SetText( ScriptGlobal_Format("#{LNQZ_220429_208}", g_Stage, g_LeftTime) )	
			KillTimer("Wudaoqizhen_Pozhenjifen_Proc()")
			SetTimer("Wudaoqizhen_Pozhenjifen","Wudaoqizhen_Pozhenjifen_Proc()", 1000)
		-- ð® m¤y luân Tiªn Hành Trung
		else
			-- ðóng cØa cam ch¸u bi¬u hi®n
			Wudaoqizhen_Pozhenjifen_Text4:Hide()
			--ðóng cØa 10s th§t th¶i trß¾c
			g_LeftTime = 0
			Wudaoqizhen_Pozhenjifen_Text3:Hide()
			KillTimer("Wudaoqizhen_Pozhenjifen_Proc()")
			--m· ra bän luân th§t th¶i trß¾c
			Wudaoqizhen_Pozhenjifen_Text2:Show()
			Wudaoqizhen_Pozhenjifen_Text2:SetText( ScriptGlobal_Format("#{LNQZ_220429_243}", g_Stage) )
			Wudaoqizhen_Pozhenjifen_Time:Show()
			Wudaoqizhen_Pozhenjifen_Time:SetProperty("Timer",tostring(nTime))
		end
		-- trß¾c m£t ði¬m
		local nScore = tonumber(Get_XParam_INT(3))
		Wudaoqizhen_Pozhenjifen_Text:SetText( ScriptGlobal_Format("#{LNQZ_220429_242}", nScore) )
		-- ðánh chªt ð° tiêu +tên
		for nIndex = 1, g_MaxIcon do
			local nNpcIndex = tonumber(Get_XParam_INT(3+nIndex))
			if nNpcIndex > 0 then
				local szName,szIconName = DataPool:GetMonsterNameAndIcon(nNpcIndex)
				-- ð° tiêu
				g_IconCtrl[nIndex]:SetProperty("Image", szIconName)
				-- tooltip
				local szPlayerName = tostring(Get_XParam_STR(nIndex-1))
				g_IconCtrl[nIndex]:SetToolTip( ScriptGlobal_Format("#{LNQZ_220429_135}", szName, szPlayerName) )
			else
				-- ð° tiêu
				g_IconCtrl[nIndex]:SetProperty("Image", "")
				-- tooltip
				g_IconCtrl[nIndex]:SetToolTip("")
			end
		end
		this:Show()
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		Wudaoqizhen_Pozhenjifen_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Wudaoqizhen_Pozhenjifen_ResetPos()
	elseif (event == "PLAYER_LEAVE_WORLD" and this:IsVisible()) then
		Wudaoqizhen_Pozhenjifen_OnHiden()
	end
end

--================================================
-- ðóng cØa m£t biên
--================================================
function Wudaoqizhen_Pozhenjifen_OnHiden()
	KillTimer("Wudaoqizhen_Pozhenjifen_Proc()")
	g_Stage = -1
	this:Hide()
end

--================================================
-- trung tràng nghï ng½i th§t th¶i trß¾c ð±i m¾i
--================================================
function Wudaoqizhen_Pozhenjifen_Proc()	
	if g_LeftTime <= 0 then
		KillTimer("Wudaoqizhen_Pozhenjifen_Proc()")
		return
	end
	g_LeftTime = g_LeftTime - 1
	Wudaoqizhen_Pozhenjifen_Text3:SetText( ScriptGlobal_Format("#{LNQZ_220429_208}", g_Stage, g_LeftTime) )	
end

--================================================
-- bän luân th§t th¶i trß¾c kªt thúc
--================================================
function Wudaoqizhen_Pozhenjifen_TimeOut()
	--trß¾c m¡t cái gì cûng không làm
end
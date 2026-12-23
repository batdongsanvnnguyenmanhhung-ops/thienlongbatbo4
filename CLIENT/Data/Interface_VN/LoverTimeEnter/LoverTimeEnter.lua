----------------------
-- LoverTimeEnter ---
----------------------

local g_Cooldown = 4*1000		--4s????
local g_InCooldown = 0			--?????

local g_PlayWarning = 10*1000		--10s??????
local g_InPlayWarning = 1			--???????

local g_LevelLimit = 15	--?????????

--===============================================
-- PreLoad()
--===============================================
function LoverTimeEnter_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("HIDE_TLBB_MAIN")
	this:RegisterEvent("HIDE_THIS_UI")
end

--===============================================
-- OnLoad()
--===============================================
function LoverTimeEnter_OnLoad()

end

--===============================================
-- OnEvent()
--===============================================
function LoverTimeEnter_OnEvent(event)
	if (event  == "UI_COMMAND") and (tonumber(arg0) == 89297401) then
		local bFlash = Get_XParam_INT(0)
		LoverTimeEnter_ShowIcon(bFlash)
	end
	
	if ( event == "HIDE_TLBB_MAIN" ) then
		if this:IsVisible() then
			this:Hide()
		end
	end
	
	if event == "HIDE_THIS_UI" then
		if this:IsVisible() then
			this:Hide()
		end
	end
end

--===============================================
-- OnShow()
--===============================================
function LoverTimeEnter_ShowIcon(bFlash)
	if bFlash == nil then
		return
	end
	
	--ðóng cØa m£t biên
	if bFlash == 2 then
		if this:IsVisible() then
			this:Hide()
		end
	elseif bFlash == 0 or bFlash == 1 then--????
		if this:IsVisible() then
			--không xØ lý
		else
			--m£t biên bi¬u hi®n
			this:Show()
				
			--lóe ra th¶i gian phán ðoán
			if bFlash == 1 then
				--ð° tiêu lóe ra			
				LoverTimeEnter_Icon : PlayWarning( 1 )
				LoverTimeEnter_Icon : SetToolTip("")
				--thiªt trí lóe ra th¶i gian phøc h°i
				g_InPlayWarning = 1
				SetTimer("LoverTimeEnter", "LoverTimeEnter_PlayWarning()",g_PlayWarning)
			end
		end
	end
end

--===============================================
-- OnClick()
--===============================================
function LoverTimeEnter_OnClick()
		
	--c¤p b§c phán ðoán
	local nLevel = Player:GetData( "LEVEL" )
	if( nLevel < g_LevelLimit ) then
		PushDebugMessage("#{QRZM_211119_84}")--?????15?????????????
		return
	end
	
	--ð° tiêu lóe ra biªn m¤t			
	LoverTimeEnter_Icon : PlayWarning( 0 )
	--di ðµng tipsbiªn m¤t
	CloseFreshManGuide()
	LoverTimeEnter_Icon : SetToolTip("#{QRZM_211119_276}")
	
	--phán ðoán ðÑng hàng thÑ bäng cØa s± hay không Tá Khai
	if(IsWindowShow("LoverTimeTopList")) then
		CloseWindow("LoverTimeTopList", true)
		return
	end
	
	--phán ðoán th¶i gian phøc h°i
	if g_InCooldown == 0 then--??????
		--thïnh c¥u phøc vø khí s¯ li®u
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "ClientAskQingRenJieTopList" )
			Set_XSCRIPT_ScriptID( 892974 )
			Set_XSCRIPT_Parameter(0,0)
			Set_XSCRIPT_Parameter(1,1)
			Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
		--thiªt trí th¶i gian phøc h°i
		g_InCooldown = 1
		SetTimer("LoverTimeEnter", "LoverTimeEnter_Cooldown()",g_Cooldown)
	else--??????
		PushDebugMessage("#{QRZM_211119_163}")--????????????????
	end
end

--===============================================
-- làm lÕnh th¶i trß¾c kªt thúc ()
--===============================================
function LoverTimeEnter_Cooldown()
	g_InCooldown = 0
	KillTimer("LoverTimeEnter_Cooldown()")
end

--===============================================
-- lóe ra th¶i trß¾c kªt thúc ()
--===============================================
function LoverTimeEnter_PlayWarning()
	--ð° tiêu lóe ra biªn m¤t			
	LoverTimeEnter_Icon : PlayWarning( 0 )
	--di ðµng tipsbiªn m¤t
	CloseFreshManGuide()
	LoverTimeEnter_Icon : SetToolTip("#{QRZM_211119_276}")
	--lóe ra th¶i trß¾c ðình chï
	g_InPlayWarning = 0
	KillTimer("LoverTimeEnter_PlayWarning()")
end
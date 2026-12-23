----------------------
-- SeventhFestivalEnter ---
----------------------

local g_Cooldown = 4*1000		--4s????
local g_InCooldown = 0			--?????

local g_PlayWarning = 10*1000		--10s??????
local g_InPlayWarning = 1			--???????

local g_LevelLimit = 15	--?????????

--===============================================
-- PreLoad()
--===============================================
function SeventhFestivalEnter_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("HIDE_TLBB_MAIN")
	this:RegisterEvent("HIDE_THIS_UI")
end

--===============================================
-- OnLoad()
--===============================================
function SeventhFestivalEnter_OnLoad()

end

--===============================================
-- OnEvent()
--===============================================
function SeventhFestivalEnter_OnEvent(event)
	if (event  == "UI_COMMAND") and (tonumber(arg0) == 89139601) then
		local bFlash = Get_XParam_INT(0)
		SeventhFestivalEnter_ShowIcon(bFlash)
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
function SeventhFestivalEnter_ShowIcon(bFlash)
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
				SeventhFestivalEnter_Icon : PlayWarning( 1 )
				--m· ra tips
				--local fX, fY = this:GetChildOffset("PlayerFrame_SongjincansiButton")
				--OpenFreshManGuide(1, 82, fX + 39, fY + 39, "SeventhFestivalEnter", "northeast")
				SeventhFestivalEnter_Icon : SetToolTip("")
				--thiªt trí lóe ra th¶i gian phøc h°i
				g_InPlayWarning = 1
				SetTimer("SeventhFestivalEnter", "SeventhFestivalEnter_g_PlayWarning()",g_PlayWarning)
			end
		end
	end
end

--===============================================
-- OnClick()
--===============================================
function SeventhFestivalEnter_OnClick()
		
	--c¤p b§c phán ðoán
	local nLevel = Player:GetData( "LEVEL" )
	if( nLevel < g_LevelLimit ) then
		PushDebugMessage("#{QXHB_20210701_84}")--?????15?????????????
		return
	end
	
	--ð° tiêu lóe ra biªn m¤t			
	SeventhFestivalEnter_Icon : PlayWarning( 0 )
	--di ðµng tipsbiªn m¤t
	CloseFreshManGuide()
	SeventhFestivalEnter_Icon : SetToolTip("#{QXLS_150724_03}")
	
	--phán ðoán ðÑng hàng thÑ bäng cØa s± hay không Tá Khai
	if(IsWindowShow("SeventhFestivalTopList")) then
		CloseWindow("SeventhFestivalTopList", true)
		return
	end
	
	--phán ðoán th¶i gian phøc h°i
	if g_InCooldown == 0 then--??????
		--thïnh c¥u phøc vø khí s¯ li®u
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "ClientAskQixiTopList" )
			Set_XSCRIPT_ScriptID( 891396 )--???????891049
			Set_XSCRIPT_Parameter(0,0)
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
		--thiªt trí th¶i gian phøc h°i
		g_InCooldown = 1
		SetTimer("SeventhFestivalEnter", "SeventhFestivalEnter_g_Cooldown()",g_Cooldown)
	else--??????
		PushDebugMessage("#{QXHB_20210701_163}")--????????????????
	end
end

--===============================================
-- làm lÕnh th¶i trß¾c kªt thúc ()
--===============================================
function SeventhFestivalEnter_g_Cooldown()
	g_InCooldown = 0
	KillTimer("SeventhFestivalEnter_g_Cooldown()")
end

--===============================================
-- lóe ra th¶i trß¾c kªt thúc ()
--===============================================
function SeventhFestivalEnter_g_PlayWarning()
	--ð° tiêu lóe ra biªn m¤t			
	SeventhFestivalEnter_Icon : PlayWarning( 0 )
	--di ðµng tipsbiªn m¤t
	CloseFreshManGuide()
	SeventhFestivalEnter_Icon : SetToolTip("#{QXLS_150724_03}")
	--lóe ra th¶i trß¾c ðình chï
	g_InPlayWarning = 0
	KillTimer("SeventhFestivalEnter_g_PlayWarning()")
end
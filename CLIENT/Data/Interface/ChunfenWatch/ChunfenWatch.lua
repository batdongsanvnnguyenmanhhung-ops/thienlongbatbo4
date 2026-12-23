--Xuân chi kª hoÕch -ðîa quay phiªu lînh k¸ch bän g¯c (hµ khách ðoan)

local g_TicketGainCount = 0		--??????
local g_Controls = {} 			--????
local g_Frame_UnifiedPosition = "";

function ChunfenWatch_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("SPRINTPLAN_TICKET_UPDATE")
	this:RegisterEvent("SWITCH_MENU_BUTTON");
	this:RegisterEvent("FRESHMAN_CHANGESTATE");
end

function ChunfenWatch_OnLoad()
	g_Controls = {
					m_Frame = ChunfenWatch_Frame_sub,
					m_DownTickWatch = ChunfenWatch_Time_Text,
					m_DownTickText = ChunfenWatch_Text,
					m_FlashAnimate = ChunfenWatch_BK,
					m_TipText = ChunfenWatch_Remainder,
					m_FinishText = ChunfenWatch_Finish,
					--m_DaoJishi = ChunfenWatch_DaoJiShi,
					
				}	
	g_Frame_UnifiedPosition=g_Controls.m_Frame:GetProperty("UnifiedPosition");
end

function  ChunfenWatch_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 892675 ) then
			local nGainTicketCount = Get_XParam_INT(0)
			local nDownTick = Get_XParam_INT(1)
			local nOperate = Get_XParam_INT(2) --1????? 0??
			g_TicketGainCount = nGainTicketCount
			if nOperate == 2 then
				--cu¯i cùng mµt l¥n lînh thß·ng
				g_Controls.m_DownTickWatch:SetProperty("Timer",tostring(0));
				g_Controls.m_FinishText:Show()
				g_Controls.m_DownTickText:Hide()
				g_Controls.m_FlashAnimate:PlayWarning(0)
				--g_Controls.m_DaoJishi:Hide()
				local strTemp = ScriptGlobal_Format("#{YNZJ_141225_45}",4 - g_TicketGainCount)
				g_Controls.m_TipText:SetText(strTemp)
				this:Show()
				return
			end
			if nOperate == 0 then
				this:Hide();
				g_Controls.m_DownTickWatch:SetProperty("Timer",tostring(0));
				return
			end
			if nOperate == 1 then
				g_Controls.m_DownTickWatch:SetProperty("Timer",tostring(nDownTick));
				if nDownTick <= 0 then
					g_Controls.m_DownTickText:Show()
					g_Controls.m_FlashAnimate:PlayWarning(1)
				else
					g_Controls.m_DownTickText:Hide()
					g_Controls.m_FlashAnimate:PlayWarning(0)
				end
				local strTemp = ScriptGlobal_Format("#{YNZJ_141225_45}",4 - g_TicketGainCount)
				g_Controls.m_TipText:SetText(strTemp)
				g_Controls.m_FinishText:Hide()
				--g_Controls.m_DaoJishi:Show()
				this:Show();
			end	
	elseif (event == "SWITCH_MENU_BUTTON") then
		ChunfenWatch_UpdatePos()
	elseif (event == "FRESHMAN_CHANGESTATE") then
		ChunfenWatch_UpdatePos()
	elseif (event == "SPRINTPLAN_TICKET_UPDATE") then
		--khoa Thiên näy sinh cái m¾i
		--g_TicketGainCount = 0
		--ChunfenWatch_UpdatePos()
		--g_Controls.m_DownTickWatch:SetProperty("Timer",tostring(0));
		--g_Controls.m_DownTickText:Show()
		--g_Controls.m_FlashAnimate:PlayWarning(1)
		--this:Show();
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "ChunfenWatchUpdate" )
			Set_XSCRIPT_ScriptID( 892675 )
		Send_XSCRIPT()
	end
end

function ChunfenWatch_TimeOut()
	--truy«n phát tin cái nút ch¾p ðµng ðµng bÑc tranh
	g_Controls.m_FlashAnimate:PlayWarning(1)
	--ð±i m¾i th¶i trß¾c khí th¶i gian
	g_Controls.m_DownTickText:Show()
end

function ChunfenWatch_TimeOut1()
end

-- lînh ðîa quay phiªu
function  ChunfenWatch_Bn2Click()
  --trên m£t ð¤t trong phü không th¬ lînh
  local isInHell = IsInHell()
  if isInHell == 1 then
    return
  end
  
  --lînh ph¥n thß·ng thïnh c¥u
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GainRollTicket" )
		Set_XSCRIPT_ScriptID( 892675 )
		Set_XSCRIPT_Parameter( 0, g_TicketGainCount )
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

--thØ tiêu tiªn vào
function ChunfenWatch_MouseEnter()
	--bi¬u hi®n nêu lên
	g_Controls.m_FlashAnimate:SetToolTip("#{YNZJ_141225_07}")
end

--thØ tiêu r¶i ði
function ChunfenWatch_MouseLeave()
	
end

function ChunfenWatch_UpdatePos()
	--tÕm th¶i lßu træ
	--if IsWindowShow("FreshmanWatch") == true then																					--con ngß¶i m¾i lînh thß·ng m£t biên ðã Tá Khai
	--	if IsWindowShow("MainMenuBar_4") == true then																				--chü mau l© lan thßþng có hai s¡p xªp mau l© lan
	--		g_Controls.m_Frame:SetProperty("UnifiedPosition", "{{0.500000,-60.000000},{1.000000,-345.000000}}");
	--	elseif IsWindowShow("MainMenuBar_2") == true then																			--chü mau l© lan thßþng có phía trên mau l© lan
	--		g_Controls.m_Frame:SetProperty("UnifiedPosition", "{{0.500000,-60.000000},{1.000000,-309.000000}}");
	--	else 																														--chü mau l© lan thßþng không có mau l© lan
	--		g_Controls.m_Frame:SetProperty("UnifiedPosition", "{{0.500000,-60.000000},{1.000000,-273.000000}}");
	--	end
	--else
	--	if IsWindowShow("MainMenuBar_4") == true then																				--chü mau l© lan thßþng có hai s¡p xªp mau l© lan
	--		g_Controls.m_Frame:SetProperty("UnifiedPosition", "{{0.500000,-60.000000},{1.000000,-228.000000}}");
	--	elseif IsWindowShow("MainMenuBar_2") == true then																			--chü mau l© lan thßþng có phía trên mau l© lan
	--		g_Controls.m_Frame:SetProperty("UnifiedPosition", "{{0.500000,-60.000000},{1.000000,-192.000000}}");
	--	else 																														--chü mau l© lan thßþng không có mau l© lan
	--		g_Controls.m_Frame:SetProperty("UnifiedPosition", "{{0.500000,-60.000000},{1.000000,-156.000000}}");
	--	end
	--end
	g_Controls.m_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
end


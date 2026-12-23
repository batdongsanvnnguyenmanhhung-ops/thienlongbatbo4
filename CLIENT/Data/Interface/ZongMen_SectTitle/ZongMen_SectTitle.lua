--!!!reloadscript =ZongMen_SectTitle
local g_ZongMen_SectTitle_Frame_UnifiedPosition = ""
--lån lµn ði«u v¸ trí
local g_Position_Scroll = 0;

local g_ZongMen_SectTitle_Info = 
{
	[0] = { tips = "#{TXYZ_230710_33}", image = "set:SectTitle image:SectTitle_L0" },
	[1] = { tips = "#{TXYZ_230710_03}", image = "set:SectTitle image:SectTitle_L1" },
	[2] = { tips = "#{TXYZ_230710_04}", image = "set:SectTitle image:SectTitle_L2" },
	[3] = { tips = "#{TXYZ_230710_05}", image = "set:SectTitle image:SectTitle_L3" },
	[4] = { tips = "#{TXYZ_230710_06}", image = "set:SectTitle image:SectTitle_L4" },
	[5] = { tips = "#{TXYZ_230710_07}", image = "set:SectTitle image:SectTitle_L5" },
	[6] = { tips = "#{TXYZ_230710_09}", image = "set:SectTitle image:SectTitle_L6" },
	[7] = { tips = "#{TXYZ_230710_10}", image = "set:SectTitle image:SectTitle_L7" },
	[8] = { tips = "#{TXYZ_230710_11}", image = "set:SectTitle image:SectTitle_L8" },
	[9] = { tips = "#{TXYZ_230710_12}", image = "set:SectTitle image:SectTitle_L9" },
	[10] = { tips = "#{TXYZ_230710_13}", image = "set:SectTitle image:SectTitle_L10" },
	[11] = { tips = "#{TXYZ_230710_23}", image = "set:SectTitle image:SectTitle_L11" },
	[12] = { tips = "#{TXYZ_230710_24}", image = "set:SectTitle image:SectTitle_L12" },
	[13] = { tips = "#{TXYZ_230710_25}", image = "set:SectTitle image:SectTitle_L13" },
	[14] = { tips = "#{TXYZ_230710_26}", image = "set:SectTitle image:SectTitle_L14" },
	[15] = { tips = "#{TXYZ_230710_27}", image = "set:SectTitle image:SectTitle_L15" },
	[16] = { tips = "#{TXYZ_230710_28}", image = "set:SectTitle image:SectTitle_L16" },
	[17] = { tips = "#{TXYZ_230710_29}", image = "set:SectTitle image:SectTitle_L17" },
	[18] = { tips = "#{TXYZ_230710_30}", image = "set:SectTitle image:SectTitle_L18" },
	[19] = { tips = "#{TXYZ_230710_31}", image = "set:SectTitle image:SectTitle_L19" },
	[20] = { tips = "#{TXYZ_230710_32}", image = "set:SectTitle image:SectTitle_L20" },
}

--===============================================
-- PreLoad()
--===============================================
function ZongMen_SectTitle_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)		--????
	this:RegisterEvent("ADJEST_UI_POS",false)				-- ???????????
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	-- ??????????
	this:RegisterEvent("UPDATE_ZONGMENTITLELEVEL",false)	-- ??????????
	this:RegisterEvent("OPEN_SHOWZONGMENTITLELEVEL", true)
end

--===============================================
-- OnEvent()
--===============================================
function ZongMen_SectTitle_OnEvent(event)
	if event == "HIDE_ON_SCENE_TRANSED" then
		ZongMen_SectTitle_OnClose()
	elseif event == "ADJEST_UI_POS" then
		ZongMen_SectTitle_OnResetPos()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		ZongMen_SectTitle_OnResetPos()	
		
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 2023100333) then	--
		ZongMen_SectTitle_OnInit()	
	elseif event == "UPDATE_ZONGMENTITLELEVEL" then
	--	PushDebugMessage("UPDATE_ZONGMENTITLELEVEL")
		ZongMen_SectTitle_OnUpdate()	
	end
	
	if(event == "OPEN_SHOWZONGMENTITLELEVEL" )then
		ZongMen_SectTitle_OnInit()
	end

end



function ZongMen_SectTitle_OnLoad()
	
	g_ZongMen_SectTitle_Frame_UnifiedPosition = ZongMen_SectTitle_Frame:GetProperty("UnifiedPosition")
	
end

function ZongMen_SectTitle_OnUpdate()	
	local sectLevel = tonumber(DataPool:LuaFnGetZongMenData("ZONEMENTITLELEVEL"));
	local sectImg = g_ZongMen_SectTitle_Info[0].image
	local sectTip = g_ZongMen_SectTitle_Info[0].tips
	if g_ZongMen_SectTitle_Info[sectLevel].tips ~= nil then
		sectImg = g_ZongMen_SectTitle_Info[sectLevel].image
		sectTip = g_ZongMen_SectTitle_Info[sectLevel].tips
	end
	ZongMen_SectTitle_Left_Text1:SetText("#cfff263B§c võ h÷c: #GC¤p "..sectTip)
	ZongMen_SectTitle_StageLeft_Image:SetProperty("Image" , sectImg )
	
	local fixRate, expAdd = LuaFnGetCurZongmenTitleInfo()
	
	ZongMen_SectTitle_RightClient_Text2:SetText("#cfff263Bí Bäo Tr¤n Phái thêm: #G"..fixRate.."%")
	ZongMen_SectTitle_Left_Text3:SetText("#cfff263Kinh nghi®m thêm: #G"..expAdd.."%")
	
	local visableCheck = 1 - 1
	if visableCheck ~= nil then
		ZongMen_SectTitle_VisableCheck:SetCheck(visableCheck)	
	else
		ZongMen_SectTitle_VisableCheck:SetCheck(0)	
	end
	
end


function ZongMen_SectTitle_OnInit()	
	ZongMen_SectTitle_OnUpdate()	
	this:Show()
end

function ZongMen_SectTitle_Help_Clicked()
	PushEvent("QUEST_HELP_MSG", "#{TXYZ_230710_15}")
end

--ti¬u ði¬m ðö
function ZongMen_SectTitle_UpdateRedPointUI()

end


function ZongMen_SectTitle_OnHide()

end

function ZongMen_SectTitle_BtnCheck_OnClicked(index)
	PushDebugMessage("Choose "..index)
end

function ZongMen_SectTitle_OnClose()
	this:Hide()
end


function ZongMen_SectTitle_Close_Click()
	ZongMen_SectTitle_OnClose()
	
end

function ZongMen_SectTitle_OnResetPos()
	ZongMen_SectTitle_Frame:SetProperty("UnifiedPosition", g_ZongMen_SectTitle_Frame_UnifiedPosition)
end

--xác nh§n cái nút
function ZongMen_SectTitle_VisableCheck_Clicked()
	local checkState = ZongMen_SectTitle_VisableCheck:GetCheck()
	-- Clear_XSCRIPT()
		-- Set_XSCRIPT_Function_Name( "OnVisableCheck_Clicked" ); 	-- hàm s¯ danh
		-- Set_XSCRIPT_ScriptID( 998879 );						-- k¸ch bän g¯c ðánh s¯
		-- Set_XSCRIPT_Parameter( 0, checkState );			-- tham s¯ mµt
		-- Set_XSCRIPT_ParamCount( 1 );					-- tham s¯ cái s±
	-- Send_XSCRIPT()
end
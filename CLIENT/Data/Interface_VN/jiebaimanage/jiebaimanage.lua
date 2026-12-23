--½­ºþ¹ØÏµ½áÒå¹ÜÀí½çÃæÏÔÊ¾(¿Í»§¶Ë)

--//
--¿Ø¼þÁÐ±í
local m_Controls = {} 				--¿Ø¼þÁÐ±í
local sMenPaiName={"Thiªu Lâm","Minh Giáo","Cái Bang","Võ Ðang","Nga Mi","Tinh Túc","Thiên Long","Thiên S½n","Tiêu Dao","Tñ do","Mµ Dung","Ðß¶ng Môn","QuÖ C¯c","#{XQ_MP_15}", "#{XMPHM_210604_01}","#{GMGameInterface_Script_DataPool_Info_ERenGu}"}--ÌÒ»¨µº menpai15 mptodo
local sPaiHangName={"#{JBLC_150528_193}","#{JBLC_150528_194}","#{JBLC_150528_195}","#{JBLC_150528_196}","#{JBLC_150528_197}","#{JBLC_150528_198}"}

local g_selectIndex = -1

local g_Frame_UnifiedPosition

function JiebaiManage_PreLoad()
	this:RegisterEvent("NEWFRIEND_JIEBAIMANAGER_OPEN")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	--this:RegisterEvent("UI_COMMAND")
end

function JiebaiManage_OnLoad()
	m_Controls = {
		m_Frame = JiebaiManage_Frame,
		m_List = JiebaiManage_PositionList,
		--m_Turn = {JiebaiManage_turn1,JiebaiManage_turn2,JiebaiManage_turn3,JiebaiManage_turn4,JiebaiManage_turn5,JiebaiManage_turn6}
	}
	
	g_Frame_UnifiedPosition=m_Controls.m_Frame:GetProperty("UnifiedPosition")
	
end

function JiebaiManage_OnEvent(event)
	if ( event == "NEWFRIEND_JIEBAIMANAGER_OPEN" ) then
		--ÐÞ¸ÄµÄÊÇÄÄÌõÊý¾Ý
		g_selectIndex = tonumber(arg0)
		JiebaiManage_Open()	
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		JiebaiManage_Frame_On_ResetPos()
	elseif (event == "NEWFRIEND_JIEBAI_UPDATE") then
		JiebaiManage_Update()
	end
end

function JiebaiManage_Open()
	JiebaiManage_Update()
end

function JiebaiManage_Close()
	this:Hide()
end

function JiebaiManage_Frame_On_ResetPos()
	m_Controls.m_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
end

function JiebaiManage_Update()
	--¸üÐÂ½á°ÝÊý¾Ý
	--»ñÈ¡ÅÅÐÐ°ñÊý¾ÝÊýÁ¿
	m_Controls.m_List:ClearListBox()
	local m_DataCount = DataPool:GetBrotherCount()
	if m_DataCount > 6 then
		m_DataCount = 6
	end
	if m_DataCount < 0 then
		m_DataCount = 0
	end
	for ind = 1, m_DataCount do
		m_Controls.m_List:AddItem(sPaiHangName[ind], ind - 1)
	end
	if this:IsVisible() then
	else
		this:Show()
	end		
end

--¹Ø±Õ°´Å¥»Øµ÷
function JiebaiManage_Close_Clicked()
	JiebaiManage_Close()
end

--¹ÜÀí°´Å¥»Øµ÷
function JiebaiManage_OK_Clicked()
	local m_DataCount = DataPool:GetBrotherCount()
	
	local idx = m_Controls.m_List:GetFirstSelectItem()
	if idx < 0 or idx >= m_DataCount then
		PushDebugMessage( "#{JBLC_150528_296}" )
		return
	end
	
	
	if g_selectIndex < 0 or g_selectIndex >= m_DataCount then
		PushDebugMessage( "#{JBLC_150528_217}" )
		--ÇëÏÈÑ¡ÖÐÒ»¸öÍæ¼Ò
		return
	end
	
	local hguid = DataPool:GetBrotherInfoByInd(g_selectIndex, "CharGuidH")
	local lguid = DataPool:GetBrotherInfoByInd(g_selectIndex, "CharGuidL")
	
	--¸ü»»ÅÅÐÐ
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "AskModifyBrotherPos" )
		Set_XSCRIPT_ScriptID( 891126 )
		Set_XSCRIPT_Parameter( 0, hguid )
		Set_XSCRIPT_Parameter( 1, lguid )
		Set_XSCRIPT_Parameter( 2, idx )
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
	JiebaiManage_Close()
end

-- Công cø nµi bµ GM V4 - Trang Chª TÕo

local g_GameTools4_Frame_UnifiedPosition
local WuYi = {"Huyªt Công Tu","Lñc","Linh","Th¬","Ð¸nh","Tu công kích","Phòng Ngñ Tu","Tu m®nh trung","Thi¬m T¸ Tu","Tu cân b¢ng"}
local TianJi = {
	"Thiên C½ I","Thiên C½ II","Thiên C½ III","Thiên C½ IV","Thiên C½ V","Thiên C½ VI","Thiên C½ VII","Thiên C½ VIII","Thiên C½ IX","Thiên C½ X",
	"Thiên Thßþng I","Thiên Thßþng II","Thiên Thßþng III","Thiên Thßþng IV","Thiên Thßþng V","Thiên Thßþng VI","Thiên Thßþng VII","Thiên Thßþng VIII","Thiên Thßþng IX","Thiên Thßþng X",
	"Bäo ThÕch I","Bäo ThÕch II","Bäo ThÕch III","Khác I"
}
local XiuLianTypes = {"Cß¶ng lñc","Nµi lñc","Th¬ lñc","Trí lñc","Thân pháp","NgoÕi Công","Nµi Công","NgoÕi Phòng","Nµi Phòng","Chính xác","Né tránh"}

local XiuLainId = -1
local WuYiId = -1
local TianJiId = -1
local TargetID

function GameTools4_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_NOTIFY")
	this:RegisterEvent("ADJEST_UI_POS", false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED", false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")
	this:RegisterEvent("MAINTARGET_CHANGED")
end

function GameTools4_OnLoad()
	g_GameTools4_Frame_UnifiedPosition = GameTools4_Frame:GetProperty("UnifiedPosition")
end

function GameTools4_OnEvent(event)
	if event == "UI_COMMAND" and arg0 == "202004274" then
		GameTools4_Init()
		GameTools4_FenYe4:SetCheck(1)
		this:Show()
	elseif event == "MAINTARGET_CHANGED" then
		TargetID = tonumber(arg0)
	elseif event == "ADJEST_UI_POS" then
		GameTools4_Frame_On_ResetPos()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		GameTools4_Frame_On_ResetPos()
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		this:Hide()
	end
end

function GameTools4_Init()
	GameTools4_XiuLainEdix:ResetList()
	for i = 1, table.getn(XiuLianTypes) do
		GameTools4_XiuLainEdix:AddTextItem(XiuLianTypes[i], i)
	end

	GameTools4_WuYiEdix:ResetList()
	for i = 1, table.getn(WuYi) do
		GameTools4_WuYiEdix:AddTextItem(WuYi[i], i)
	end

	GameTools4_TianJiEdix:ResetList()
	for i = 1, table.getn(TianJi) do
		GameTools4_TianJiEdix:AddTextItem(TianJi[i], i)
	end
end

function GameTools4_XiuLain_ListBox_Selected()
	local str
	str, XiuLainId = GameTools4_XiuLainEdix:GetCurrentSelect()
end

function GameTools4_WuYi_ListBox_Selected()
	local str
	str, WuYiId = GameTools4_WuYiEdix:GetCurrentSelect()
end

function GameTools4_TianJi_ListBox_Selected()
	local str
	str, TianJiId = GameTools4_TianJiEdix:GetCurrentSelect()
end

-- Thao tác tu luy®n: 1=Toàn mãn 2=Xóa 3=Thiªt l§p ðÆng c¤p bí t¸ch chï ð¸nh
function GameTools4_XiuLain_Fun(index)
	if TargetID == nil then
		PushDebugMessage("Xin hãy ch÷n änh ðÕi di®n møc tiêu trß¾c")
		TargetID = 0
	end
	local nLevel = 0
	if index == 3 then
-- Thiªt l§p c¤p ðµ bí t¸ch chï ð¸nh
		if XiuLainId == nil or XiuLainId < 0 then
			PushDebugMessage("Xin hãy ch÷n bí t¸ch t× hµp thä xu¯ng trß¾c")
			return
		end
		local levelText = GameTools4_XiuLainLevelEdix:GetText()
		if levelText == nil or levelText == "" then
			PushDebugMessage("Vui lòng nh§p ðÆng c¤p c¥n ð£t")
			return
		end
		nLevel = tonumber(levelText)
		if nLevel == nil or nLevel < 0 or nLevel > 150 then
			PushDebugMessage("PhÕm vi c¤p ðµ: 0~150")
			return
		end
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("GMToolTypeThree")
		Set_XSCRIPT_ScriptID(666666)
		Set_XSCRIPT_Parameter(0, 101)
		Set_XSCRIPT_Parameter(1, index)
		Set_XSCRIPT_Parameter(2, tonumber(XiuLainId))
		Set_XSCRIPT_Parameter(3, TargetID)
		Set_XSCRIPT_Parameter(4, nLevel)
		Set_XSCRIPT_ParamCount(5)
	Send_XSCRIPT()
end

-- Ð¥y ðü / Xóa Võ Ý
function GameTools4_WuYi_Fun(index)
	if TargetID == nil then
		PushDebugMessage("Xin hãy ch÷n änh ðÕi di®n møc tiêu trß¾c")
		TargetID = 0
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("GMToolTypeThree")
		Set_XSCRIPT_ScriptID(666666)
		Set_XSCRIPT_Parameter(0, 102)
		Set_XSCRIPT_Parameter(1, index)
		Set_XSCRIPT_Parameter(2, tonumber(WuYiId))
		Set_XSCRIPT_Parameter(3, TargetID)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

-- Xóa Kinh MÕch
function GameTools4_QingKongJingMai()
	if TargetID == nil then
		PushDebugMessage("Xin hãy ch÷n änh ðÕi di®n møc tiêu trß¾c")
		TargetID = 0
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("GMToolTypeThree")
		Set_XSCRIPT_ScriptID(666666)
		Set_XSCRIPT_Parameter(0, 103)
		Set_XSCRIPT_Parameter(1, 1)
		Set_XSCRIPT_Parameter(2, 1)
		Set_XSCRIPT_Parameter(3, TargetID)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

-- Xóa ô / MD / MDEX / FLAG / TrÕng thái
function GameTools4_QingKong(index)
	if TargetID == nil then
		PushDebugMessage("Xin hãy ch÷n änh ðÕi di®n møc tiêu trß¾c")
		TargetID = 0
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("GMToolTypeThree")
		Set_XSCRIPT_ScriptID(666666)
		Set_XSCRIPT_Parameter(0, 104)
		Set_XSCRIPT_Parameter(1, index)
		Set_XSCRIPT_Parameter(2, 1)
		Set_XSCRIPT_Parameter(3, TargetID)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

-- Xóa Thiên C½
function GameTools4_QingKongTianJi()
	if TargetID == nil then
		PushDebugMessage("Xin hãy ch÷n änh ðÕi di®n møc tiêu trß¾c")
		TargetID = 0
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("GMToolTypeThree")
		Set_XSCRIPT_ScriptID(666666)
		Set_XSCRIPT_Parameter(0, 105)
		Set_XSCRIPT_Parameter(1, 1)
		Set_XSCRIPT_Parameter(2, tonumber(TianJiId))
		Set_XSCRIPT_Parameter(3, TargetID)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

function GameTools4_Frame_On_ResetPos()
	GameTools4_Frame:SetProperty("UnifiedPosition", g_GameTools4_Frame_UnifiedPosition)
end

-- Chuy¬n ð±i phân trang TAB
function GameTools4_ChangeTabIndex(nIndex)
	local nUI = 0
	if 1 == nIndex then
		nUI = 20200427
	elseif 2 == nIndex then
		nUI = 202004272
	elseif 3 == nIndex then
		nUI = 202004273
	elseif 4 == nIndex then
		return
	elseif 5 == nIndex then
		nUI = 202004275
	elseif 6 == nIndex then
		nUI = 202004276
	elseif 7 == nIndex then
		nUI = 316022021
	end
	if nUI ~= 0 then
		PushEvent("UI_COMMAND", nUI)
		this:Hide()
	end
end

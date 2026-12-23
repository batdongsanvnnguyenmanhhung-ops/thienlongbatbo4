local g_PetSoul_Daka_Frame_UnifiedPosition	= nil 

local g_PetSoul_Daka_Tick_Time				= 0.5		-- ?????(?)
local g_PetSoul_Daka_ReadyTime				= 5			-- ????
local g_PetSoul_Daka_AnswerTime				= 7.5		-- ????
local g_PetSoul_Daka_QuestionTime			= 7.5		-- ????
local g_PetSoul_Daka_ResultTime				= 8			-- ??????
local g_PetSoul_Daka_QuestionMax			= 16		-- ??16??

local g_PetSoul_Daka_Tick_Logic				= 0			-- ??
local g_PetSoul_Daka_Status					= 0			-- ??
local g_PetSoul_Daka_Tick_Logic_End			= 0			-- ??tick
local g_PetSoul_Daka_Tick_Logic_TimeOut		= g_PetSoul_Daka_ReadyTime + g_PetSoul_Daka_AnswerTime	-- ??
local g_PetSoul_Daka_Ani_Info				= string.format("curve:Liner mode:Once duration:%s startx:0 starty:0 endx:496 endy:0", g_PetSoul_Daka_AnswerTime)
local g_PetSoul_Daka_Ani_Pos				= nil		-- ????
local g_PetSoul_Daka_Subject				= ""
local g_PetSoul_Daka_Key					= ""
local g_PetSoul_Daka_CaredNpc				= -1		-- NpccareID
local g_PetSoul_Daka_MainScript				= 893089
local g_PetSoul_Daka_NpcIdx					= 1
local g_PetSoul_Daka_Icon					= {
	{head = "set:PetSoulDaka image:PetSoulDaka_TextBK_Hu", arrow = "set:PetSoulDaka image:PetSoulDaka_Hu",},
	{head = "set:PetSoulDaka image:PetSoulDaka_TextBK_Long", arrow = "set:PetSoulDaka image:PetSoulDaka_Long",},
	{head = "set:PetSoulDaka image:PetSoulDaka_TextBK_Xuanwu", arrow = "set:PetSoulDaka image:PetSoulDaka_Xuanwu",},
	{head = "set:PetSoulDaka image:PetSoulDaka_TextBK_Hu", arrow = "set:PetSoulDaka image:PetSoulDaka_Hu",},
}
local g_PetSoul_Daka_AnswerIcon = {
	normal = "set:PetSoulDaka image:PetSoulDaka_Level1",
	excellent = "set:PetSoulDaka image:PetSoulDaka_Level2",
	perfect = "set:PetSoulDaka image:PetSoulDaka_Level3",
	fail = "set:PetSoulDaka image:PetSoulDaka_Level0",
}

function PetSoul_Daka_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
end 

function PetSoul_Daka_OnLoad()
	g_PetSoul_Daka_Frame_UnifiedPosition = PetSoul_Daka_Blank:GetProperty("UnifiedPosition")
	g_PetSoul_Daka_Ani_Pos = PetSoul_Daka_Arrow_All:GetProperty("UnifiedPosition")
end

function PetSoul_Daka_OnEvent(event)
	if(event == "ADJEST_UI_POS") then
		PetSoul_Daka_On_ResetPos()
	elseif(event == "VIEW_RESOLUTION_CHANGED") then
		PetSoul_Daka_On_ResetPos()
	elseif(event == "HIDE_ON_SCENE_TRANSED") then
		PetSoul_Daka_OnClose()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 89308901 then
		PetSoul_Daka_OnGameReady()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 89308902 and this:IsVisible() then
		PetSoul_Daka_OnGameStart()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 89308903 and this:IsVisible() then
		PetSoul_Daka_OnResultCalculate()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 89308904 and this:IsVisible() then
		PetSoul_Daka_OnClose()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 89308905 and this:IsVisible() then
		PetSoul_Daka_OnResultUpdate()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 89308906 and this:IsVisible() then
		PetSoul_Daka_OnQuestionShow()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 89308907 and this:IsVisible() then
		PetSoul_Daka_OnAnswerQuestionShow()
	end
end

-- tiªn vào ch¶ ðþi th¶i gian
function PetSoul_Daka_OnGameReady()
	-- quan tâm ID
	local targetId =  Get_XParam_INT(0)
	-- th¶i gian
	local time = Get_XParam_INT(1)
	-- NPChình cái ð¥u hß¾ng dçn tra cÑu
	g_PetSoul_Daka_NpcIdx = Get_XParam_INT(2)
	-- quan h® npc
	PetSoul_Daka_BeginCareObject(targetId)
	-- m¾i b¡t ð¥u hoá ðáp ð« s¯ li®u
	ActQTESignInUI:Lua_Reset()
	-- tiªn hành nµi dung m¾i b¡t ð¥u hoá
	PetSoul_Daka_OnDataInit()
	-- tiªn hành m£t biên bi¬u hi®n
	PetSoul_Daka_OnShow()
end -- PetSoul_Daka_OnGameReady end

-- ðan ngß¶i ðáp ð« hoÕt ðµng b¡t ð¥u
function PetSoul_Daka_OnGameStart()
	-- m¾i b¡t ð¥u hoá ðáp ð« s¯ li®u
	ActQTESignInUI:Lua_Reset()

	PushDebugMessage("#{BBYJ_220104_70}")
	
	-- tiªn vào ðáp ð« hình thÑc
	PetSoul_Daka_OnAnswerQuestionShow()
end -- PetSoul_Daka_OnGameStart end

-- ð¯i s¯ theo tiªn hành m¾i b¡t ð¥u hoá
function PetSoul_Daka_OnDataInit()
	g_PetSoul_Daka_Tick_Logic = 0
	g_PetSoul_Daka_Status = 0
	g_PetSoul_Daka_Tick_Logic_End = 0
end

function PetSoul_Daka_OnShow()
	-- tiªn hành trø cµt nµi dung bi¬u hi®n
	PetSoul_Daka_OnBaseShow()
	-- ð±i m¾i xØ lý
	PetSoul_Daka_OnUpdate()

	-- ðóng cØa NPCð¯i thoÕi m£t biên
	PushEvent("UI_COMMAND", 1000)

	-- che ch¡n NPC
	ActQTESignInUI:Lua_ChangeModelVisible(0)
	ActQTESignInUI:Lua_ChangeCamera(1)
	--PetSoul_Daka_Info:SetText("")
	PetSoul_Daka_Info2:SetText("")

	PetSoul_Daka_IconShow()

	this:Show()
end

-- tiªn hành trø cµt bi¬u hi®n
function PetSoul_Daka_OnBaseShow()
	-- c¤p cái b¡t ð¥u nêu lên
	PushDebugMessage("#{BBYJ_220104_62}")

	-- ßu tiên hoàn nguyên ðµng bÑc tranh v¸ trí
	PetSoul_Daka_AniPosReset(0)
	-- bi¬u hi®n chu¦n b¸ nµi dung
	PetSoul_Daka_OnReadyShow()
end

-- tiªn hành chu¦n b¸ th¶i gian bi¬u hi®n
function PetSoul_Daka_OnReadyShow()
	if g_PetSoul_Daka_ReadyTime - g_PetSoul_Daka_Tick_Logic > 0 then
		PetSoul_Daka_State:Hide()
		local bShow = 0
		for i=1, g_PetSoul_Daka_ReadyTime do
			if i == g_PetSoul_Daka_ReadyTime - g_PetSoul_Daka_Tick_Logic then
				bShow = 1
			end
		end
		if bShow < 1 then
			return
		end
		-- th§t th¶i trß¾c
		local msg = ScriptGlobal_Format("#{BBYJ_220104_68}", math.floor(g_PetSoul_Daka_ReadyTime - g_PetSoul_Daka_Tick_Logic) )
		PushDebugMessage(msg)

		-- bi¬u hi®n nêu lên
		msg = ScriptGlobal_Format("#{BBYJ_220104_69}", math.floor(g_PetSoul_Daka_ReadyTime - g_PetSoul_Daka_Tick_Logic ))
		--msg = tostring(math.floor(g_PetSoul_Daka_ReadyTime - g_PetSoul_Daka_Tick_Logic ))
		PetSoul_Daka_Info:SetText("")

		PetSoul_Daka_Info1:SetText(msg)
		PetSoul_Daka_Info1:Show()
	end
end

function PetSoul_Daka_OnAnswerTipTimeShow()
	local num = math.floor(g_PetSoul_Daka_AnswerTime - g_PetSoul_Daka_Tick_Logic )
	if num > 0 then
		local msg = ScriptGlobal_Format("#{BBYJ_220104_88}", math.floor(g_PetSoul_Daka_AnswerTime - g_PetSoul_Daka_Tick_Logic ))
		PetSoul_Daka_Info:SetText(msg)
	end
end

function PetSoul_Daka_OnResultTipTimeShow()
	local num = math.floor(g_PetSoul_Daka_AnswerTime - g_PetSoul_Daka_Tick_Logic )
	if num > 0 then
		local total = ActQTESignInUI:Lua_GetTotal()
		if total >= g_PetSoul_Daka_QuestionMax -1 then
			PetSoul_Daka_Info:SetText("")
		else
			local msg = ScriptGlobal_Format("#{BBYJ_220104_151}", math.floor(g_PetSoul_Daka_ResultTime - g_PetSoul_Daka_Tick_Logic ))
			PetSoul_Daka_Info:SetText(msg)
		end
	end
end

function PetSoul_Daka_OnResultTipExTimeShow()
	-- local num = math.floor(g_PetSoul_Daka_AnswerTime + g_PetSoul_Daka_ResultTime - g_PetSoul_Daka_Tick_Logic )
	-- if num > 0 then
	-- 	local msg = ScriptGlobal_Format("#{BBYJ_220104_161}", math.floor(g_PetSoul_Daka_AnswerTime + g_PetSoul_Daka_ResultTime - g_PetSoul_Daka_Tick_Logic ))
	-- 	PetSoul_Daka_Info:SetText(msg)
	-- end
	PetSoul_Daka_Info:SetText("#{BBYJ_220104_161}")
end

function PetSoul_Daka_OnQuestionTipTimeShow()
	local num = math.floor(g_PetSoul_Daka_QuestionTime - g_PetSoul_Daka_Tick_Logic )
	if  num > 0 then
		local msg = ScriptGlobal_Format("#{BBYJ_220104_71}", math.floor(g_PetSoul_Daka_QuestionTime - g_PetSoul_Daka_Tick_Logic ))
		PetSoul_Daka_Info:SetText(msg)
	end
end

-- ðáp ð«
function PetSoul_Daka_OnAnswerShow()
	PetSoul_Daka_State:Hide()

	-- bi¬u hi®n ð« møc
	PetSoul_Daka_Info2:SetText(g_PetSoul_Daka_Subject)

	-- truy«n phát tin ti«n c¥n s¨ ðµng bÑc tranh v¸ trí hoàn nguyên
	PetSoul_Daka_AniPosReset(1)
end

-- ðáp ð« ðµng bÑc tranh
function PetSoul_Daka_OnAnswerQuestionShow()

		-- trß¾c nh§n ðßþc chúng ta tham s¯ tr¸ s¯
	local total = Get_XParam_INT(0)
	local question = Get_XParam_INT(1)
	local team = Get_XParam_INT(2)
	g_PetSoul_Daka_Subject = Get_XParam_STR(0)
	ActQTESignInUI:Lua_SetTotal(total)
	ActQTESignInUI:Lua_SetTeamInfo(team)
	ActQTESignInUI:Lua_SetQuestionInfo(total, question)

	g_PetSoul_Daka_Subject = Get_XParam_STR(0)

	-- c¡t trÕng thái
	g_PetSoul_Daka_Status = 4
	g_PetSoul_Daka_Tick_Logic = 0

	PetSoul_Daka_OnUpdate()
	PetSoul_Daka_State:Hide()
	PetSoul_Daka_Info1:Hide()
	-- bi¬u hi®n ð« møc
	PetSoul_Daka_Info2:SetText(g_PetSoul_Daka_Subject)

	PetSoul_Daka_AniPosReset(0)
	PetSoul_Daka_OnQuestionTipTimeShow()
end

-- ðáp ð« ðµng bÑc tranh
function PetSoul_Daka_OnAnswerAniShow()
	-- c¡t trÕng thái
	g_PetSoul_Daka_Status = 1
	g_PetSoul_Daka_Tick_Logic = 0

	PetSoul_Daka_OnUpdate()

	--PushDebugMessage("#{BBYJ_220104_70}")

	-- b¡t ð¥u truy«n phát tin ðµng bÑc tranh
	PetSoul_Daka_OnAnswerShow()
	PetSoul_Daka_OnAnswerTipTimeShow()
end

-- kªt quä bi¬u hi®n
function PetSoul_Daka_OnQuestionShow()
	local total =  Get_XParam_INT(0)
	local question = Get_XParam_INT(1)


	g_PetSoul_Daka_Subject = Get_XParam_STR(0)

	ActQTESignInUI:Lua_SetTotal(total)
	ActQTESignInUI:Lua_SetQuestionInfo(total, question)

	-- bi¬u hi®n cüa ta ðáp ð« tình hu¯ng
	g_PetSoul_Daka_Status = 1
	g_PetSoul_Daka_Tick_Logic = 0

	PetSoul_Daka_OnUpdate()

	PetSoul_Daka_OnAnswerShow()
	PetSoul_Daka_OnAnswerTipTimeShow()
end


-- kªt quä bi¬u hi®n
function PetSoul_Daka_OnResultUpdate()
	local ret = Get_XParam_INT(0)
	local succeed = Get_XParam_INT(1)
	g_PetSoul_Daka_Key = Get_XParam_STR(0)

	local image = g_PetSoul_Daka_AnswerIcon.fail
	if ret == 0 and succeed > 0 then
		--PushDebugMessage("ðáp ð« bình thß¶ng")
		image = g_PetSoul_Daka_AnswerIcon.normal
	elseif ret == 1 and succeed > 0 then
		--PushDebugMessage("ðáp ð« trác tuy®t")
		image = g_PetSoul_Daka_AnswerIcon.excellent
	elseif ret == 2 and succeed > 0 then
		--PushDebugMessage("ðáp ð« vî ðÕi")
		image = g_PetSoul_Daka_AnswerIcon.perfect
	elseif ret == -1 then
		--PushDebugMessage("ðµi hæu ðáp ð« siêu khi")
	elseif ret == -2 then
		--PushDebugMessage("chính mình ðáp ð« siêu khi")
		PushDebugMessage("#{BBYJ_220104_89}")
	end

	if ret == -2 then
		PetSoul_Daka_State:Hide()
	else
		PetSoul_Daka_State:SetProperty("Image", image)
		PetSoul_Daka_State:Show()
	end

	-- v¾i hoÕt kh¯i tiªn hành che d¤u
	PetSoul_Daka_AniPosReset(0)
	-- v¾i kªt quä tiªn hành bi¬u hi®n
	PetSoul_Daka_OnResultShow()

	g_PetSoul_Daka_Status = 3

	PetSoul_Daka_OnUpdate()

	PetSoul_Daka_OnResultTipExTimeShow()
end

-- kªt quä bi¬u hi®n
function PetSoul_Daka_OnResultCalculate()
	local total =  Get_XParam_INT(0)
	local question = Get_XParam_INT(1)
	local ret = Get_XParam_INT(2)
	local succeed = Get_XParam_INT(3)

	g_PetSoul_Daka_Key = Get_XParam_STR(0)

	ActQTESignInUI:Lua_SetTotal(total)
	if ret > -100 then

		local image = g_PetSoul_Daka_AnswerIcon.fail
		if ret == 0 and succeed > 0 then
			--PushDebugMessage("ðáp ð« bình thß¶ng")
			image = g_PetSoul_Daka_AnswerIcon.normal
		elseif ret == 1 and succeed > 0 then
			--PushDebugMessage("ðáp ð« trác tuy®t")
			image = g_PetSoul_Daka_AnswerIcon.excellent
		elseif ret == 2 and succeed > 0 then
			--PushDebugMessage("ðáp ð« vî ðÕi")
			image = g_PetSoul_Daka_AnswerIcon.perfect
		elseif ret == -1 then
			--PushDebugMessage("ðµi hæu ðáp ð« siêu khi")
		elseif ret == -2 then
			--PushDebugMessage("chính mình ðáp ð« siêu khi")
			PushDebugMessage("#{BBYJ_220104_89}")
		end
		
		if ret == -2 then
			PetSoul_Daka_State:Hide()
		else
			PetSoul_Daka_State:SetProperty("Image", image)
			PetSoul_Daka_State:Show()
		end
	end

	-- v¾i hoÕt kh¯i tiªn hành che d¤u
	PetSoul_Daka_AniPosReset(0)
	-- v¾i kªt quä tiªn hành bi¬u hi®n
	PetSoul_Daka_OnResultShow()

	-- bi¬u hi®n cüa ta ðáp ð« tình hu¯ng
	g_PetSoul_Daka_Status = 2
	g_PetSoul_Daka_Tick_Logic = 0
	
	PetSoul_Daka_OnUpdate()

	PetSoul_Daka_OnResultTipTimeShow()
end

function PetSoul_Daka_OnResultShow()
	PetSoul_Daka_Info2:SetText(g_PetSoul_Daka_Key)
end


-- ðµng bÑc tranh truy«n phát tin kªt thúc, tiªn hành H°i ði®u
function PetSoul_Daka_Arrow_OnTweenAniEnd()

end

-- QTEbiªn hóa bi¬u hi®n
function PetSoul_Daka_OnUpdate()
	-- ßu tiên ðóng cØa ðúng gi¶ khí
	KillTimer( "PetSoul_Daka_OnTimer()" )
	-- kh·i ðµng ðúng gi¶ khí
	SetTimer("PetSoul_Daka","PetSoul_Daka_OnTimer()", g_PetSoul_Daka_Tick_Time*1000)
end

function PetSoul_Daka_OnTimer()
	-- th¶i trß¾c th¶i gian ðªm hªt
	g_PetSoul_Daka_Tick_Logic = g_PetSoul_Daka_Tick_Logic + g_PetSoul_Daka_Tick_Time
	-- chu¦n b¸ giai ðoÕn nµi dung bi¬u hi®n
	if g_PetSoul_Daka_Status == 0 and g_PetSoul_Daka_Tick_Logic < g_PetSoul_Daka_ReadyTime then
		-- th§t th¶i trß¾c bi¬u hi®n
		PetSoul_Daka_OnReadyShow()
	elseif g_PetSoul_Daka_Status == 1 then
		PetSoul_Daka_OnAnswerTipTimeShow()
	elseif g_PetSoul_Daka_Status == 2 then
		PetSoul_Daka_OnResultTipTimeShow()
	elseif g_PetSoul_Daka_Status == 3 then
		PetSoul_Daka_OnResultTipExTimeShow()
	elseif g_PetSoul_Daka_Status == 4 then
		PetSoul_Daka_OnQuestionTipTimeShow()
	end
end

-- hoÕt kh¯i · bi¬u hi®n th¶i ði¬m, trùng trí v¸ trí
function PetSoul_Daka_AniPosReset(bShow)
	-- truy«n phát tin ti«n c¥n s¨ ðµng bÑc tranh v¸ trí hoàn nguyên
	PetSoul_Daka_Arrow_All:Tween_Reset("Position",true)
	PetSoul_Daka_Arrow_All:SetProperty("UnifiedPosition", g_PetSoul_Daka_Ani_Pos)
	if bShow > 0 then
		-- b¡t ð¥u truy«n phát tin ðµng bÑc tranh
		PetSoul_Daka_Arrow_All:Tween_SetInfo("Position", g_PetSoul_Daka_Ani_Info)
		PetSoul_Daka_Arrow_All:Tween_Play("Position", true, true)
		PetSoul_Daka_Arrow_All:Show()
	else
		PetSoul_Daka_Arrow_All:Hide()
	end
end

-- ð¯i Ñng NPCbi¬u hi®n
function PetSoul_Daka_IconShow()
	if g_PetSoul_Daka_Icon[g_PetSoul_Daka_NpcIdx] ~= nil then
		PetSoul_Daka_InfoBK:SetProperty("Image", g_PetSoul_Daka_Icon[g_PetSoul_Daka_NpcIdx].head)
		PetSoul_Daka_Arrow:SetProperty("Image", g_PetSoul_Daka_Icon[g_PetSoul_Daka_NpcIdx].arrow)
	else
		PetSoul_Daka_InfoBK:SetProperty("Image", g_PetSoul_Daka_Icon[4].head)
		PetSoul_Daka_Arrow:SetProperty("Image", g_PetSoul_Daka_Icon[4].arrow)
	end
end

function PetSoul_Daka_BeginCareObject(objid)
	local nID = DataPool : GetNPCIDByServerID( objid )
	this:CareObject(nID, 1, "PetSoul_Daka")
	g_PetSoul_Daka_CaredNpc = nID
end

function PetSoul_Daka_On_ResetPos()
	PetSoul_Daka_Blank:SetProperty("UnifiedPosition", g_PetSoul_Daka_Frame_UnifiedPosition)
end

function PetSoul_Daka_Help_Click()
end

function PetSoul_Daka_DetailShow(bshow)

end

function PetSoul_Daka_OnHiden()
	this:CareObject(g_PetSoul_Daka_CaredNpc, 0, "PetSoul_Daka")
	g_PetSoul_Daka_CaredNpc = -1
	-- thông tri, kªt thúc ðáp ð« trÕng thái
	KillTimer( "PetSoul_Daka_OnTimer()" )
	ActQTESignInUI:Lua_Reset()
	ActQTESignInUI:Lua_ChangeModelVisible(1)
	ActQTESignInUI:Lua_ChangeCamera(0)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("GameOver")
		Set_XSCRIPT_ScriptID(g_PetSoul_Daka_MainScript)
		Set_XSCRIPT_Parameter(0,1)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

-- r¶i khöi
function PetSoul_Daka_Throw()
	if this:IsVisible() then
		-- l¥n thÑ hai xác nh§n khuông
		PushEvent("ACT_QTE_SIGNIN_CONFIRM")
	end
end

function PetSoul_Daka_OnClose()
	this:Hide()
end
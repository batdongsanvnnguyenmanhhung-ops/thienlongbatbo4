-- tranh phách TrÕi  t± kiªn chiªn ðµi UI

-- phøc vø khí ðoan H°i ði®u k¸ch bän g¯c ID
local NoDiffMatch_CreateTeam_ServerScriptId = 889961
-- chiªn ðµi tên l¾n nh¤t chi«u dài
local NoDiffMatch_CreateTeam_NameLen_Max = 12
-- NPC id(hoãn t°n mµt chút)
local NoDiffMatch_CreateTeam_TargetId = -1
-- cam ch¸u v¸ trí
local NoDiffMatch_CreateTeam_UnifiedPosition = nil
-- kh±ng ki®n bi¬u
local NoDiffMatch_CreateTeam_CtrlList = nil
-- chú ý NPC
local NoDiffMatch_CreateTeam_CareObjId = -1
local NoDiffMatch_CreateTeam_CareObjSvrId = -1
local NoDiffMatch_CreateTeam_MAX_OBJ_DISTANCE = 5.0

-- môn phái
local NoDiffMatch_CreateTeam_MenPaiName =
{
	[0] = "#{XQ_MP_1}",    	--??
	[1] = "#{XQ_MP_2}",    	--??
	[2] = "#{XQ_MP_3}",    	--??
	[3] = "#{XQ_MP_4}",    	--??
	[4] = "#{XQ_MP_5}",    	--??
	[5] = "#{XQ_MP_6}",    	--??
	[6] = "#{XQ_MP_7}",    	--??
	[7] = "#{XQ_MP_8}",    	--??
	[8] = "#{XQ_MP_9}",    	--??
	[9] = "",         		--???
	[10] = "#{WCBZ_220809_53}",--???? 
} -- end NoDiffMatch_CreateTeam_MenPaiName


function NoDiffMatch_CreateTeam_PreLoad()
	this:RegisterEvent("ZBS_OPENCREATETEAM", true)
	this:RegisterEvent("ZBS_CLOSEUI", true)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED", true)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)     -- ?????????
	this:RegisterEvent("ADJEST_UI_POS",false)               -- ????????
	this:RegisterEvent("OBJECT_CARED_EVENT", false)
end -- end func NoDiffMatch_CreateTeam_PreLoad()

function NoDiffMatch_CreateTeam_OnEvent(event)
	if (event == "ZBS_OPENCREATETEAM") then
		NoDiffMatch_CreateTeam_TargetId = tonumber(arg0)
		NoDiffMatch_CreateTeam_BeginCareObject(arg0, arg1)
		NoDiffMatch_CreateTeam_Show()
		NoDiffMatch_CreateTeam_UpdateTeamInfo()
	elseif (event == "ZBS_CLOSEUI") then
		NoDiffMatch_CreateTeam_Hide()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		NoDiffMatch_CreateTeam_Hide()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		NoDiffMatch_CreateTeam_UnifiedPos()
	elseif (event == "ADJEST_UI_POS") then
		NoDiffMatch_CreateTeam_UnifiedPos()
	elseif (event == "OBJECT_CARED_EVENT") then
		if(NoDiffMatch_CreateTeam_CareObjId < 0 or tonumber(arg0) ~= NoDiffMatch_CreateTeam_CareObjId) then
			return
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if((arg1 == "distance" and tonumber(arg2) > NoDiffMatch_CreateTeam_MAX_OBJ_DISTANCE) or arg1=="destroy") then
			--hüy bö quan tâm
			NoDiffMatch_CreateTeam_Hide()
		end
	end
end -- end func NoDiffMatch_CreateTeam_OnEvent()

function NoDiffMatch_CreateTeam_OnLoad()
	NoDiffMatch_CreateTeam_UnifiedPosition = NoDiffMatch_CreateTeam_Frame:GetProperty("UnifiedPosition")
	NoDiffMatch_CreateTeam_InitCtrlList()
end -- end func NoDiffMatch_CreateTeam_OnLoad()

-- m£t biên cam ch¸u v¸ trí
function NoDiffMatch_CreateTeam_UnifiedPos()
	if (NoDiffMatch_CreateTeam_UnifiedPosition ~= nil) then
		NoDiffMatch_CreateTeam_Frame:SetProperty("UnifiedPosition", NoDiffMatch_CreateTeam_UnifiedPosition)
	end
end -- end func NoDiffMatch_CreateTeam_UnifiedPos()

function NoDiffMatch_CreateTeam_Show()
	this:Show()
end -- end func NoDiffMatch_CreateTeam_Show()

function NoDiffMatch_CreateTeam_Hide()
	NoDiffMatch_CreateTeam_StopCareObject()
	this:Hide()
end -- end func NoDiffMatch_CreateTeam_Hide()

-- m· ra NPCchú ý
function NoDiffMatch_CreateTeam_BeginCareObject(objSvrId, objId)
	NoDiffMatch_CreateTeam_CareObjId = tonumber(objId)
	NoDiffMatch_CreateTeam_CareObjSvrId = tonumber(objSvrId)
	if (NoDiffMatch_CreateTeam_CareObjId >= 0) then
		this:CareObject(NoDiffMatch_CreateTeam_CareObjId, 1, "NoDiffMatch_CreateTeam")
	end
end -- end func NoDiffMatch_CreateTeam_BeginCareObject()

-- hüy bö NPCchú ý
function NoDiffMatch_CreateTeam_StopCareObject(objId)
	if (NoDiffMatch_CreateTeam_CareObjId >= 0) then
		this:CareObject(NoDiffMatch_CreateTeam_CareObjId, 0, "NoDiffMatch_CreateTeam")
		NoDiffMatch_CreateTeam_CareObjId = -1
		NoDiffMatch_CreateTeam_CareObjSvrId = -1
	end
end -- end func NoDiffMatch_CreateTeam_StopCareObject()

-- m¾i b¡t ð¥u hoá kh±ng ki®n bi¬u
function NoDiffMatch_CreateTeam_InitCtrlList()
	NoDiffMatch_CreateTeam_CtrlList = {}

	NoDiffMatch_CreateTeam_CtrlList.member = {}
	NoDiffMatch_CreateTeam_CtrlList.member[1] = {}
	NoDiffMatch_CreateTeam_CtrlList.member[1].leaderflag = NoDiffMatch_CreateTeam_List1_Pic
	NoDiffMatch_CreateTeam_CtrlList.member[1].name = NoDiffMatch_CreateTeam_List1_1
	NoDiffMatch_CreateTeam_CtrlList.member[1].menpai = NoDiffMatch_CreateTeam_List1_2
	NoDiffMatch_CreateTeam_CtrlList.member[1].level = NoDiffMatch_CreateTeam_List1_3
	NoDiffMatch_CreateTeam_CtrlList.member[2] = {}
	NoDiffMatch_CreateTeam_CtrlList.member[2].leaderflag = NoDiffMatch_CreateTeam_List2_Pic
	NoDiffMatch_CreateTeam_CtrlList.member[2].name = NoDiffMatch_CreateTeam_List2_1
	NoDiffMatch_CreateTeam_CtrlList.member[2].menpai = NoDiffMatch_CreateTeam_List2_2
	NoDiffMatch_CreateTeam_CtrlList.member[2].level = NoDiffMatch_CreateTeam_List2_3
	NoDiffMatch_CreateTeam_CtrlList.member[3] = {}
	NoDiffMatch_CreateTeam_CtrlList.member[3].leaderflag = NoDiffMatch_CreateTeam_List3_Pic
	NoDiffMatch_CreateTeam_CtrlList.member[3].name = NoDiffMatch_CreateTeam_List3_1
	NoDiffMatch_CreateTeam_CtrlList.member[3].menpai = NoDiffMatch_CreateTeam_List3_2
	NoDiffMatch_CreateTeam_CtrlList.member[3].level = NoDiffMatch_CreateTeam_List3_3
	NoDiffMatch_CreateTeam_CtrlList.member[4] = {}
	NoDiffMatch_CreateTeam_CtrlList.member[4].leaderflag = NoDiffMatch_CreateTeam_List4_Pic
	NoDiffMatch_CreateTeam_CtrlList.member[4].name = NoDiffMatch_CreateTeam_List4_1
	NoDiffMatch_CreateTeam_CtrlList.member[4].menpai = NoDiffMatch_CreateTeam_List4_2
	NoDiffMatch_CreateTeam_CtrlList.member[4].level = NoDiffMatch_CreateTeam_List4_3
	NoDiffMatch_CreateTeam_CtrlList.member[5] = {}
	NoDiffMatch_CreateTeam_CtrlList.member[5].leaderflag = NoDiffMatch_CreateTeam_List5_Pic
	NoDiffMatch_CreateTeam_CtrlList.member[5].name = NoDiffMatch_CreateTeam_List5_1
	NoDiffMatch_CreateTeam_CtrlList.member[5].menpai = NoDiffMatch_CreateTeam_List5_2
	NoDiffMatch_CreateTeam_CtrlList.member[5].level = NoDiffMatch_CreateTeam_List5_3
	NoDiffMatch_CreateTeam_CtrlList.member[6] = {}
	NoDiffMatch_CreateTeam_CtrlList.member[6].leaderflag = NoDiffMatch_CreateTeam_List6_Pic
	NoDiffMatch_CreateTeam_CtrlList.member[6].name = NoDiffMatch_CreateTeam_List6_1
	NoDiffMatch_CreateTeam_CtrlList.member[6].menpai = NoDiffMatch_CreateTeam_List6_2
	NoDiffMatch_CreateTeam_CtrlList.member[6].level = NoDiffMatch_CreateTeam_List6_3
end -- end func NoDiffMatch_CreateTeam_InitCtrlList()

-- ðóng cØa cái nút sñ ki®n
function NoDiffMatch_CreateTeam_CloseClicked()
	NoDiffMatch_CreateTeam_Hide()
end -- end func NoDiffMatch_CreateTeam_CloseClicked()

-- sáng tÕo chiªn ðµi cái nút sñ ki®n
function NoDiffMatch_CreateTeam_Accept_Clicked()
	local teamName = NoDiffMatch_CreateTeam_Top_NameInput:GetText()
	if (teamName == nil or teamName == "") then
		PushDebugMessage("#{WCBZ_180128_73}")
		return
	end
	if (string.len(teamName) > NoDiffMatch_CreateTeam_NameLen_Max) then
		PushDebugMessage("#{WCBZ_180128_74}")
		return
	end

	ZBS:CreateTeam(NoDiffMatch_CreateTeam_TargetId, teamName)

	NoDiffMatch_CreateTeam_Hide()
end -- end func NoDiffMatch_CreateTeam_Accept_Clicked()

function NoDiffMatch_CreateTeam_Top_NameInputNull_Clicked()
	-- NoDiffMatch_CreateTeam_Top_NameInputNull:Hide()
	-- NoDiffMatch_CreateTeam_Top_NameInput:SetText("")

	-- -- thiªt trí tiêu ði¬m
	-- NoDiffMatch_CreateTeam_Top_NameInput:SetProperty("DefaultEditBox", "True")
end -- end func NoDiffMatch_CreateTeam_Top_NameInputNull_Clicked()

-- trùng trí UIbi¬u hi®n
function NoDiffMatch_CreateTeam_ResetUIInfo()
	if (NoDiffMatch_CreateTeam_CtrlList == nil) then
		NoDiffMatch_CreateTeam_InitCtrlList()
	end

	-- chiªn ðµi tên
	NoDiffMatch_CreateTeam_Top_NameInput:SetText("")
	-- chiªn ðµi nhân s¯
	local numText = ScriptGlobal_Format("#{WCBZ_180128_50}", 0)
	NoDiffMatch_CreateTeam_Top_Text3:SetText(numText)
	-- chiªn ðµi thành viên
	for i=0, 6, 1 do
		if (NoDiffMatch_CreateTeam_CtrlList.member[i] ~= nil) then
			NoDiffMatch_CreateTeam_CtrlList.member[i].leaderflag:Hide()
			NoDiffMatch_CreateTeam_CtrlList.member[i].name:Hide()
			NoDiffMatch_CreateTeam_CtrlList.member[i].menpai:Hide()
			NoDiffMatch_CreateTeam_CtrlList.member[i].level:Hide()
		end
	end -- end for
end -- end func NoDiffMatch_CreateTeam_ResetUIInfo()

-- näy sinh cái m¾i chiªn ðµi tin tÑc
function NoDiffMatch_CreateTeam_UpdateTeamInfo()
	NoDiffMatch_CreateTeam_ResetUIInfo()

	NoDiffMatch_CreateTeam_Top_NameInput:SetText("")
	NoDiffMatch_CreateTeam_Top_NameInputNull:Hide()

	local memCount = 0
	-- näy sinh cái m¾i chiªn ðµi thành viên tin tÑc
	for i=1, 6, 1 do
		local memName, memMenPai, memLevel, memDeadFlag, memLinkFlag, memSex, memZoneWorld = DataPool:GetTeamMemInfoByIndex(i-1)
		local playerName, playerGUID, playerIcon, leaderFlag, isDead = DataPool:GetTeamMemInfoExByIndex(i-1)
		if (NoDiffMatch_CreateTeam_CtrlList.member[i] ~= nil) then
			if (memLevel > 0) then
				if (leaderFlag > 0) then
					NoDiffMatch_CreateTeam_CtrlList.member[i].leaderflag:Show()
				else
					NoDiffMatch_CreateTeam_CtrlList.member[i].leaderflag:Hide()
				end
				NoDiffMatch_CreateTeam_CtrlList.member[i].name:Show()
				NoDiffMatch_CreateTeam_CtrlList.member[i].menpai:Show()
				NoDiffMatch_CreateTeam_CtrlList.member[i].level:Show()

				NoDiffMatch_CreateTeam_CtrlList.member[i].name:SetText(memName)
				if (NoDiffMatch_CreateTeam_MenPaiName[memMenPai] ~= nil) then
					NoDiffMatch_CreateTeam_CtrlList.member[i].menpai:SetText(NoDiffMatch_CreateTeam_MenPaiName[memMenPai])
				else
					NoDiffMatch_CreateTeam_CtrlList.member[i].menpai:SetText(NoDiffMatch_CreateTeam_MenPaiName[9])
				end
				NoDiffMatch_CreateTeam_CtrlList.member[i].level:SetText(tostring(memLevel))

				memCount = memCount + 1
			else
				NoDiffMatch_CreateTeam_CtrlList.member[i].leaderflag:Hide()
				NoDiffMatch_CreateTeam_CtrlList.member[i].name:Hide()
				NoDiffMatch_CreateTeam_CtrlList.member[i].menpai:Hide()
				NoDiffMatch_CreateTeam_CtrlList.member[i].level:Hide()
			end
		end
	end -- end for

	-- chiªn ðµi nhân s¯
	local numText = ScriptGlobal_Format("#{WCBZ_180128_50}", memCount)
	NoDiffMatch_CreateTeam_Top_Text3:SetText(numText)

	-- thiªt trí tiêu ði¬m
	NoDiffMatch_CreateTeam_Top_NameInput:SetProperty("DefaultEditBox", "True")
end -- end func NoDiffMatch_CreateTeam_UpdateTeamInfo()
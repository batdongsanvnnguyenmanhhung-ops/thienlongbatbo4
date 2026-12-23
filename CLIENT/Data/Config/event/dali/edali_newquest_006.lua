--MisDescBegin
--Mã k¸ch bän
x210263_g_ScriptId = 210263
x210263_g_NextScriptId = 210259

--Hoàn thành thuµc tính NPC cüa nhi®m vø
x210263_g_Position_X = 144
x210263_g_Position_Z = 138
x210263_g_SceneID = 2
x210263_g_AccomplishNPC_Name = "Ti«n Long"

--Mã nhi®m vø
x210263_g_MissionId = 1258

--ID nhi®m vø trß¾c
x210263_g_MissionIdPre = 0

--Møc tiêu NPC
x210263_g_Name	="Ti«n Long"

--NPC giao nhi®m vø
x210263_g_AcceptNPC_Name="Tri®u Thiên Sß"

--Phân loÕi nhi®m vø
x210263_g_MissionKind = 13

--C¤p nhi®m vø
x210263_g_MissionLevel = 3

--Là nhi®m vø tinh anh?
x210263_g_IfMissionElite = 0

--Tên nhi®m vø
x210263_g_MissionName="KÛ nång s½ c¤p"
x210263_g_MissionInfo="#{XSRW_100111_12}"
x210263_g_MissionTarget="#{XSRW_100111_86}"
x210263_g_MissionContinue="#{XSRW_100111_94}"
x210263_g_MissionComplete="#{XSRW_100111_13}"
x210263_g_MoneyJZBonus=30
x210263_g_ExpBonus=400
x210263_g_SignPost = {x = 144, z = 138, tip = "Ti«n Long"}

x210263_g_IsMissionOkFail = 0		--V¸ trí thÑ 0 cüa biªn
x210263_g_Custom	= {{id="Gia nh§p môn phái",num=1}}


--MisDescEnd
--**********************************
--Hàm kh·i tÕo nhi®m vø
--**********************************
function x210263_OnDefaultEvent( sceneId, selfId, targetId )
	if IsMissionHaveDone(sceneId,selfId,x210263_g_MissionId) > 0 then
		return
	elseif IsHaveMission(sceneId,selfId,x210263_g_MissionId) > 0 and GetName(sceneId,targetId) == x210263_g_AccomplishNPC_Name then
		BeginEvent(sceneId)
			AddText(sceneId, x210263_g_MissionName)
			AddText(sceneId, x210263_g_MissionContinue)
		EndEvent()
		local bDone = x210263_CheckSubmit(sceneId,selfId)
		DispatchMissionDemandInfo(sceneId,selfId,targetId,x210263_g_ScriptId,x210263_g_MissionId,bDone)
	--Ðã ði«u ki®n nh§n nhi®m vø
  elseif x210263_CheckAccept(sceneId,selfId) > 0 and GetName(sceneId,targetId) == x210263_g_AcceptNPC_Name then
		--Thông tin hi¬n th¸ khi g÷i nhi®m vø ch¤p nh§n
		BeginEvent(sceneId)
			AddText(sceneId,x210263_g_MissionName)
			AddText(sceneId,x210263_g_MissionInfo)
			AddText(sceneId,"#{M_MUBIAO}")
			AddText(sceneId,x210263_g_MissionTarget)
			AddMoneyJZBonus( sceneId, x210263_g_MoneyJZBonus )
		EndEvent()
		DispatchMissionInfo(sceneId,selfId,targetId,x210263_g_ScriptId,x210263_g_MissionId)
	end
end

--**********************************
--Li®t kê sñ ki®n
--**********************************
function x210263_OnEnumerate( sceneId, selfId, targetId )
	--Nªu ngß¶i ch½i ðã hoàn thành nhi®m vø này
	if IsMissionHaveDone(sceneId,selfId,x210263_g_MissionId) > 0 then
		return
	--Nªu ðã nh§n nhi®m vø này
	elseif IsHaveMission(sceneId,selfId,x210263_g_MissionId) > 0 and GetName(sceneId,targetId) == x210263_g_AccomplishNPC_Name then
	    AddNumText(sceneId, x210263_g_ScriptId, x210263_g_MissionName, 2, -1);		
	--Ðã ði«u ki®n nh§n nhi®m vø
	elseif x210263_CheckAccept(sceneId,selfId) > 0 and GetName(sceneId,targetId) == x210263_g_AcceptNPC_Name then
		AddNumText(sceneId, x210263_g_ScriptId, x210263_g_MissionName, 1, -1);
	end
end

--**********************************
--Ki¬m tra ði«u ki®n tiªp nh§n
--**********************************
function x210263_CheckAccept( sceneId, selfId )
	--Yêu c¥u c¤p 1 m¾i có th¬ nh§n
	if GetLevel(sceneId,selfId) >= x210263_g_MissionLevel
	and IsHaveMission(sceneId,selfId,x210263_g_MissionId) <= 0 then
		return 1
	else
		return 0
	end
end

--**********************************
--Ch¤p nh§n
--**********************************
function x210263_OnAccept( sceneId, selfId )
	--Nªu ngß¶i ch½i ðã hoàn thành nhi®m vø này
	if IsMissionHaveDone(sceneId,selfId,x210263_g_MissionId) > 0 then
		return 
	end
	--Thêm nhi®m vø vào danh sách ngß¶i ch½i
	local ret = AddMission( sceneId,selfId, x210263_g_MissionId, x210263_g_ScriptId, 0, 0, 0 )
	if ret <= 0 then
		x210263_NotifyTips(sceneId,selfId,"Nhi®m vø cüa các hµ ðã ð¥y.")
		return
	end
	local misIndex = GetMissionIndexByID(sceneId, selfId, x210263_g_MissionId)
	if GetMenPai(sceneId,selfId) ~= 9 then
		SetMissionByIndex(sceneId,selfId,misIndex,x210263_g_IsMissionOkFail,1)
		SetMissionByIndex(sceneId,selfId,misIndex,1,1)
	else
		SetMissionByIndex(sceneId,selfId,misIndex,x210263_g_IsMissionOkFail,0)
		SetMissionByIndex(sceneId,selfId,misIndex,1,0)
	end
	CallScriptFunction(SCENE_SCRIPT_ID,"AskThePos",sceneId, selfId, sceneId, x210263_g_SignPost.x, x210263_g_SignPost.z, x210263_g_SignPost.tip )
end

--**********************************
--T× bö
--**********************************
function x210263_OnAbandon( sceneId, selfId )
	--Xóa nhi®m vø tß½ng Ñng trong danh sách nhi®m vø cüa ngß¶i ch½i
	DelMission( sceneId, selfId, x210263_g_MissionId )
	--Bö häi ðång
	CallScriptFunction(SCENE_SCRIPT_ID,"DelSignpost",sceneId,selfId,sceneId,x210263_g_SignPost.tip)
end

--**********************************
--Tiªp tøc
--**********************************
function x210263_OnContinue( sceneId, selfId, targetId )
	BeginEvent(sceneId)
		AddText(sceneId,x210263_g_MissionName)
		AddText(sceneId,x210263_g_MissionComplete)
	EndEvent()
	DispatchMissionContinueInfo(sceneId,selfId,targetId,x210263_g_ScriptId,x210263_g_MissionId)
end

--**********************************
--Ki¬m tra xem có th¬ nµp hay không
--**********************************
function x210263_CheckSubmit(sceneId,selfId)
	local misIndex = GetMissionIndexByID(sceneId,selfId,x210263_g_MissionId)
	if GetMenPai(sceneId,selfId) ~= 9 then
		return 1
	end
	return 0
end

--**********************************
--Nµp
--**********************************
function x210263_OnSubmit( sceneId, selfId, targetId, selectRadioId )
	--Ki¬m tra an toàn
	--1 . Ki¬m tra ngß¶i ch½i có nhi®m vø này không
	if IsHaveMission(sceneId,selfId,x210263_g_MissionId) <= 0 then
		return
	end
	--2 . Ki¬m tra tình trÕng hoàn thành nhi®m vø
	if x210263_CheckSubmit(sceneId, selfId) <= 0 then
		return
	end
	if x210263_g_MoneyJZBonus > 0 then
		AddMoneyJZ(sceneId,selfId,x210263_g_MoneyJZBonus)
	end
	if x210263_g_ExpBonus > 0 then
		LuaFnAddExp(sceneId,selfId,x210263_g_ExpBonus)
	end
	DelMission( sceneId,selfId, x210263_g_MissionId)
	--Thiªt l§p nhi®m vø ðã ðßþc hoàn thành qua
	MissionCom( sceneId,selfId, x210263_g_MissionId)
	--Nhi®m vø giai ðoÕn tiªp theo
	CallScriptFunction(x210263_g_NextScriptId,"OnDefaultEvent",sceneId,selfId,targetId)
end

--**********************************
--Giªt quái ho£c ngß¶i ch½i
--**********************************
function x210263_OnKillObject( sceneId, selfId, objdataId ,objId )

end

--**********************************
--Vào sñ ki®n khu vñc
--**********************************
function x210263_OnEnterArea( sceneId, selfId, zoneId )
end

--**********************************
--V§t ph¦m thay ð±i
--**********************************
function x210263_OnItemChanged( sceneId, selfId, itemdataId )
end
--**********************************
--Thông báo giæa màn hình
--**********************************
function x210263_NotifyTips(sceneId,selfId,tips)
	BeginEvent(sceneId)
		AddText(sceneId,tips);
	EndEvent(sceneId)
	DispatchMissionTips(sceneId,selfId)
end

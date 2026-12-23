--H÷c kÛ nång
--Truy«n thø kÛ nång chín môn phái

--MisDescBegin
--Mã k¸ch bän
x210209_g_ScriptId = 210209

--Mã nhi®m vø
x210209_g_MissionId = 449
--B± sung nµi dung h÷c kÛ nång
x210209_g_MissionData = 1405
--Phân loÕi nhi®m vø
x210209_g_MissionKind = 13

--Mã s¯ v§t ph¦m nhi®m vø
x210209_g_ItemId = 40002108

--C¤p nhi®m vø
x210209_g_MissionLevel = 1

--Là nhi®m vø tinh huynh?
x210209_g_IfMissionElite = 0

--Tên nhi®m vø
x210209_g_MissionName="H÷c kÛ nång"
x210209_g_MissionInfo="Hãy ðªn tìm ð® tØ cüa CØu ÐÕi Môn Phái ð¬ h÷c mµt kÛ nång"
x210209_g_MissionTarget="H÷c kÛ nång."
x210209_g_MissionComplete="Ðã có thß tiªn cØ, v§y ta s¨ dÕy cho con mµt kÛ nång tân thü, phäi h÷c th§t t¯t, luy®n t§p nhi«u m¾i ðßþc."
x210209_g_Name_0="Tri®u Thiên Sß"

x210209_g_XinShouJiNeng = {
{name="Tu® D¸",			skill="H÷c NgoÕi Công Hµ Th¬"},
{name="ThÕch Bäo",			skill="H÷c Ph¤n Lñc Ðä Kích"},
{name="Giän Ninh",			skill="H÷c Yªu HÕi Công Kích"},
{name="Trß½ng HoÕch",			skill="H÷c Nµi Kình Công Kích"},
{name="Lµ Tam Nß½ng",		skill="H÷c S½ C¤p Tr¸ Li®u"},
{name="Häi Phong TØ",		skill="H÷c Nµi Công Hµ Th¬"},
{name="Phá Tham",			skill="H÷c Phá Cháy Công Kích"},
{name="Trình Thanh Sß½ng",		skill="H÷c S½ C¤p †n Ðµn"},
{name="Ðàm Ðài TØ Vû",	skill="H÷c Thiêu Ð¯t Bçy"},
{name="Vß½ng Khê Vân",	  skill="H÷c M®nh H°n Hµ Th¬"},
}
--TÕi hÕ mu¯n gia nh§p môn phái
x210209_g_JiaRuMenPai = {
{name="Tu® D¸",	Numtext="#{XSRW_200909_13}",	Desc="#{XSRW_200909_14}"},
{name="ThÕch Bäo",	Numtext="#{XSRW_200909_01}",	Desc="#{XSRW_200909_02}"},
{name="Giän Ninh",	Numtext="#{XSRW_200909_16}",	Desc="#{XSRW_200909_17}"},
{name="Trß½ng HoÕch",	Numtext="#{XSRW_200909_25}",	Desc="#{XSRW_200909_26}"},
{name="Lµ Tam Nß½ng",	Numtext="#{XSRW_200909_19}",	Desc="#{XSRW_200909_20}"},
{name="Häi Phong TØ",	Numtext="#{XSRW_200909_10}",	Desc="#{XSRW_200909_11}"},
{name="Phá Tham",	Numtext="#{XSRW_200909_22}",	Desc="#{XSRW_200909_23}"},
{name="Trình Thanh Sß½ng",	Numtext="#{XSRW_200909_04}",	Desc="#{XSRW_200909_05}"},
{name="Ðàm Ðài TØ Vû",	Numtext="#{XSRW_200909_07}",	Desc="#{XSRW_200909_08}"},
{name="Vß½ng Khê Vân",	Numtext="#{MPXR_220623_07}",	Desc="#{MPXR_220623_36}"},
}
-->>end
--MisDescEnd
--**********************************
--Hàm kh·i tÕo nhi®m vø
--**********************************
function x210209_OnDefaultEvent( sceneId, selfId, targetId )
	local nNumText = GetNumText()
	if nNumText >= 101 and nNumText <= 110 then
		BeginEvent(sceneId);
			AddText(sceneId,x210209_g_JiaRuMenPai[nNumText - 100].Desc)
		EndEvent()
		DispatchEventList(sceneId, selfId, targetId);
		return
	end
	if GetName(sceneId,targetId) ~= x210209_g_Name_0 then
		x210209_OnContinue( sceneId, selfId, targetId )
	end
end

--**********************************
--Li®t kê sñ ki®n
--**********************************
function x210209_OnEnumerate( sceneId, selfId, targetId )
	local nMenPai = GetMenPai(sceneId,selfId)
	local nLevel = GetLevel(sceneId,selfId)
	if GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[1].name then
		if	HaveSkill(  sceneId, selfId, 241)<0	then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[1].skill,6,-1);
		end
		if nMenPai == 9 and nLevel >= 10 then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_JiaRuMenPai[1].Numtext,6,101);
		end
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[2].name	 then
		if	HaveSkill(  sceneId, selfId, 242)<0	then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[2].skill,6,-1);
		end
		if nMenPai == 9 and nLevel >= 10 then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_JiaRuMenPai[2].Numtext,6,102);
		end
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[3].name	 then
		if	HaveSkill(  sceneId, selfId, 243)<0	then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[3].skill,6,-1);
		end
		if nMenPai == 9 and nLevel >= 10 then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_JiaRuMenPai[3].Numtext,6,103);
		end
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[4].name	then
		if	HaveSkill(  sceneId, selfId, 244)<0	then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[4].skill,6,-1);
		end
		if nMenPai == 9 and nLevel >= 10 then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_JiaRuMenPai[4].Numtext,6,104);
		end
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[5].name then
		if	HaveSkill(  sceneId, selfId, 245)<0	then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[5].skill,6,-1);
		end
		if nMenPai == 9 and nLevel >= 10 then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_JiaRuMenPai[5].Numtext,6,105);
		end
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[6].name then
		if	HaveSkill(  sceneId, selfId, 246)<0	then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[6].skill,6,-1);
		end
		if nMenPai == 9 and nLevel >= 10 then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_JiaRuMenPai[6].Numtext,6,106);
		end
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[7].name then
		if	HaveSkill(  sceneId, selfId, 247)<0	then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[7].skill,6,-1);
		end
		if nMenPai == 9 and nLevel >= 10 then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_JiaRuMenPai[7].Numtext,6,107);
		end
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[8].name then
		if	HaveSkill(  sceneId, selfId, 248)<0	then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[8].skill,6,-1);
		end
		if nMenPai == 9 and nLevel >= 10 then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_JiaRuMenPai[8].Numtext,6,108);
		end
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[9].name then
		if	HaveSkill(  sceneId, selfId, 249)<0	then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[9].skill,6,-1);
		end
		if nMenPai == 9 and nLevel >= 10 then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_JiaRuMenPai[9].Numtext,6,109);
		end
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[10].name then
		if	HaveSkill(  sceneId, selfId, 277)<0	then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_XinShouJiNeng[10].skill,6,-1);
		end
		if nMenPai == 9 and nLevel >= 10 then
			AddNumText(sceneId, x210209_g_ScriptId,x210209_g_JiaRuMenPai[10].Numtext,6,110);
		end
	end
	
	if GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[1].name then
		--Thêm gi¾i thi®u môn phái
		AddNumText(sceneId, x210209_g_ScriptId,"Lai l¸ch Thiªu Lâm phái",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c ði¬m chiªn ð¤u cüa Thiªu Lâm phái",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c ði¬m sinh hoÕt cüa Thiªu Lâm phái",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"C± sát Thiªu Lâm",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[2].name	 then
		--Thêm gi¾i thi®u môn phái
		AddNumText(sceneId, x210209_g_ScriptId,"Lai l¸ch Minh giáo",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c ði¬m chiªn ð¤u cüa Minh giáo",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c ði¬m sinh hoÕt cüa Minh giáo",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"ÐÕi Quang Minh Ði®n",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[3].name	 then
		--Thêm gi¾i thi®u môn phái
		AddNumText(sceneId, x210209_g_ScriptId,"Ngu°n g¯c Cái Bang",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c s¡c chiªn ð¤u cüa Cái Bang",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c s¡c sinh hoÕt cüa Cái Bang",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Cái Bang T±ng Ðà",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[4].name	then
		--Thêm gi¾i thi®u môn phái
		AddNumText(sceneId, x210209_g_ScriptId,"Ngu°n g¯c Võ Ðang phái",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c s¡c chiªn ð¤u cüa Võ Ðang phái",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c s¡c sinh hoÕt cüa Võ Ðang phái",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Tiên phong Võ Ðang",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[5].name then
		--Thêm gi¾i thi®u môn phái
		AddNumText(sceneId, x210209_g_ScriptId,"Ngu°n g¯c Nga Mi phái",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c s¡c chiªn ð¤u cüa Nga Mi phái",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c s¡c sinh hoÕt cüa Nga Mi phái",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Nga Mi thiên hÕ tú",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[6].name then
		--Thêm gi¾i thi®u môn phái
		AddNumText(sceneId, x210209_g_ScriptId,"Ngu°n g¯c Tinh Tú phái",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c s¡c chiªn ð¤u cüa Tinh Tú phái",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c s¡c sinh hoÕt cüa Tinh Tú phái",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Xuân thu Tinh Tú",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[7].name then
		--Thêm gi¾i thi®u môn phái
		AddNumText(sceneId, x210209_g_ScriptId,"Ngu°n g¯c Thiên Long phái",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c s¡c chiªn ð¤u cüa Thiên Long phái",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c s¡c sinh hoÕt cüa Thiên Long phái",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Phong tình Thiên Long",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[8].name then
		--Thêm gi¾i thi®u môn phái
		AddNumText(sceneId, x210209_g_ScriptId,"Ngu°n g¯c cüa Thiên S½n phái",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c ði¬m chiªn ð¤u cüa Thiên S½n phái",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c ði¬m sinh hoÕt cüa Thiên S½n phái",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Phiêu Mi¬u Thiên S½n",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[9].name then
		--Thêm gi¾i thi®u môn phái
		AddNumText(sceneId, x210209_g_ScriptId,"Ngu°n g¯c cüa Tiêu Dao phái",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c ði¬m chiªn ð¤u cüa Tiêu Dao phái",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"Ð£c ði¬m sinh hoÕt cüa Tiêu Dao phái",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"Lång Ba Tiêu Dao",11,13);
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[10].name then
		--Thêm gi¾i thi®u môn phái
		AddNumText(sceneId, x210209_g_ScriptId,"#{MPXR_220623_41}",11,10);
		AddNumText(sceneId, x210209_g_ScriptId,"#{MPXR_220623_10}",11,11);
		AddNumText(sceneId, x210209_g_ScriptId,"#{MPXR_220623_11}",11,12);
		AddNumText(sceneId, x210209_g_ScriptId,"#{MPXR_220623_12}",11,13);
	end

end

--**********************************
--Ki¬m tra ði«u ki®n tiªp nh§n
--**********************************
function x210209_CheckAccept( sceneId, selfId )
end

--**********************************
--Ch¤p nh§n
--**********************************
function x210209_OnAccept( sceneId, selfId )
	--Thêm nhi®m vø vào danh sách ngß¶i ch½i
	AddMission( sceneId,selfId, x210209_g_MissionId, x210209_g_ScriptId, 0, 0, 0 )
	Msg2Player(  sceneId, selfId,"#YNh§n nhi®m vø:H÷c kÛ nång",MSG2PLAYER_PARA )
end

--**********************************
--T× bö
--**********************************
function x210209_OnAbandon( sceneId, selfId )
	--Xóa nhi®m vø tß½ng Ñng trong danh sách nhi®m vø cüa ngß¶i ch½i
    DelMission( sceneId, selfId, x210209_g_MissionId )
--	CallScriptFunction( SCENE_SCRIPT_ID, "DelSignpost", sceneId, selfId, sceneId, g_SignPost.tip )
end

--**********************************
--Tiªp tøc
--**********************************
function x210209_OnContinue( sceneId, selfId, targetId )
    --Thông tin hß¾ng dçn khi giao nµp nhi®m vø
    BeginEvent(sceneId)
		AddText(sceneId,"#{XSRW_100111_106}")
    EndEvent( )
    DispatchMissionContinueInfo(sceneId,selfId,targetId,x210209_g_ScriptId,x210209_g_MissionId)
end

--**********************************
--Ki¬m tra xem có th¬ nµp hay không
--**********************************
function x210209_CheckSubmit( sceneId, selfId, selectRadioId )
	if	HaveItemInBag (  sceneId, selfId, x210209_g_ItemId)==1	then
		return 1
	else
		return 0
	end
end

--**********************************
--GØi
--**********************************
function x210209_OnSubmit( sceneId, selfId, targetId, selectRadioId )
	local strText = ""
	if  GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[1].name	then
		--Xác ð¸nh ðã h÷c kÛ nång này chßa, nªu h÷c r°i thì không cho h÷c thêm
		if  HaveSkill(sceneId, selfId, 241) > 0  then
			return
		end
		AddSkill(  sceneId, selfId, 241)
		BeginEvent(sceneId)
			strText = "các hÕ h÷c ðßþc kÛ nång m¾i: KÛ nång tân thü Thiªu Lâm: NgoÕi công hµ th¬"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[2].name	then
		--Xác ð¸nh ðã h÷c kÛ nång này chßa, nªu h÷c r°i thì không cho h÷c thêm
		if  HaveSkill(sceneId, selfId, 242) > 0  then
			return
		end
		AddSkill(  sceneId, selfId, 242)
		BeginEvent(sceneId)
			strText = "các hÕ h÷c ðßþc kÛ nång m¾i: KÛ nång tân thü Minh Giáo: Ph¤n lñc ðä kích"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[3].name	then
		--Xác ð¸nh ðã h÷c kÛ nång này chßa, nªu h÷c r°i thì không cho h÷c thêm
		if  HaveSkill(sceneId, selfId, 243) > 0  then
			return
		end
		AddSkill(  sceneId, selfId, 243)
		BeginEvent(sceneId)
			strText = "các hÕ h÷c ðßþc kÛ nång m¾i: KÛ nång tân thü Cái Bang: Yªu hÕi công kích"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[4].name	then
		--Xác ð¸nh ðã h÷c kÛ nång này chßa, nªu h÷c r°i thì không cho h÷c thêm
		if  HaveSkill(sceneId, selfId, 244) > 0  then
			return
		end
		AddSkill(  sceneId, selfId, 244)
		BeginEvent(sceneId)
			strText = "các hÕ h÷c ðßþc kÛ nång m¾i: KÛ nång tân thü Võ Ðang: Nµi kình công kích"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		if IsHaveMission(sceneId,selfId,x210209_g_MissionData) > 0 then
			local misIndex = GetMissionIndexByID(sceneId,selfId,x210209_g_MissionData)
			local param = GetMissionParam(sceneId,selfId,misIndex,0)
			local param1 = GetMissionParam(sceneId,selfId,misIndex,1)
			local param2 = GetMissionParam(sceneId,selfId,misIndex,2)
			if param == 0 then
				if param1 == 0 then
					SetMissionByIndex(sceneId,selfId,misIndex,1,1) --Ð£t nhi®m vø hoàn thành.
					BeginEvent(sceneId)
						strText = "TÕi Võ Ðang tiªp dçn ðÕo trß·ng xÑ h÷c t§p Nµi kình công kích: 1 / 1"
						AddText(sceneId,strText);
					EndEvent(sceneId)
					DispatchMissionTips(sceneId,selfId)
				end
			end
			--Thiªt l§p trÕng thái hoàn thành nhi®m vø, vì ðã ðªn ðây tÑc là ðã h÷c xong
			if param2 > 0 then
				SetMissionByIndex(sceneId,selfId,misIndex,0,1) --Ð£t nhi®m vø hoàn thành.
			end
		end
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[5].name	then
		--Xác ð¸nh ðã h÷c kÛ nång này chßa, nªu h÷c r°i thì không cho h÷c thêm
		if  HaveSkill(sceneId, selfId, 245) > 0  then
			return
		end
		AddSkill(  sceneId, selfId, 245)
		BeginEvent(sceneId)
			strText = "các hÕ h÷c ðßþc kÛ nång m¾i: KÛ nång tân thü Nga Mi: S½ c¤p tr¸ li®u"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[6].name	then
		--Xác ð¸nh ðã h÷c kÛ nång này chßa, nªu h÷c r°i thì không cho h÷c thêm
		if  HaveSkill(sceneId, selfId, 246) > 0  then
			return
		end
		AddSkill(  sceneId, selfId, 246)
		BeginEvent(sceneId)
			strText = "các hÕ h÷c ðßþc kÛ nång m¾i: KÛ nång tân thü Tinh Tú: Nµi công hµ th¬"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[7].name	then
		--Xác ð¸nh ðã h÷c kÛ nång này chßa, nªu h÷c r°i thì không cho h÷c thêm
		if  HaveSkill(sceneId, selfId, 247) > 0  then
			return
		end
		AddSkill(  sceneId, selfId, 247)
		BeginEvent(sceneId)
			strText = "các hÕ h÷c ðßþc kÛ nång m¾i: KÛ nång tân thü Thiên Long phái: Phá tránh công kích"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[8].name	then
		--Xác ð¸nh ðã h÷c kÛ nång này chßa, nªu h÷c r°i thì không cho h÷c thêm
		if  HaveSkill(sceneId, selfId, 248) > 0  then
			return
		end
		AddSkill(  sceneId, selfId, 248)
		BeginEvent(sceneId)
			strText = "các hÕ h÷c ðßþc kÛ nång m¾i: KÛ nång tân thü Thiên S½n: S½ c¤p ¦n ðµn"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
		if IsHaveMission(sceneId,selfId,x210209_g_MissionData) > 0 then
			local misIndex = GetMissionIndexByID(sceneId,selfId,x210209_g_MissionData)
			local param = GetMissionParam(sceneId,selfId,misIndex,0)
			local param1 = GetMissionParam(sceneId,selfId,misIndex,1)
			local param2 = GetMissionParam(sceneId,selfId,misIndex,2)
			if param == 0 then
				if param2 == 0 then
					SetMissionByIndex(sceneId,selfId,misIndex,2,1) --Ð£t nhi®m vø hoàn thành.
					BeginEvent(sceneId)
						strText = "TÕi Thiên S½n tiªp dçn sÑ xÑ h÷c t§p S½ c¤p ¦n ðµn: 1 / 1"
						AddText(sceneId,strText);
					EndEvent(sceneId)
					DispatchMissionTips(sceneId,selfId)
				end
			end
			--Thiªt l§p trÕng thái hoàn thành nhi®m vø, vì ðã ðªn ðây tÑc là ðã h÷c xong
			if param1 > 0 then
				SetMissionByIndex(sceneId,selfId,misIndex,0,1) --Ð£t nhi®m vø hoàn thành.
			end
		end
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[9].name	then
		--Xác ð¸nh ðã h÷c kÛ nång này chßa, nªu h÷c r°i thì không cho h÷c thêm
		if  HaveSkill(sceneId, selfId, 249) > 0  then
			return
		end
		AddSkill(  sceneId, selfId, 249)
		BeginEvent(sceneId)
			strText = "các hÕ h÷c ðßþc kÛ nång m¾i: KÛ nång tân thü Tiêu Dao: Thiêu ð¯t cÕm bçy"
			AddText(sceneId,strText);
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
	elseif	GetName(sceneId,targetId) == x210209_g_XinShouJiNeng[10].name	then
		--Xác ð¸nh ðã h÷c kÛ nång này chßa, nªu h÷c r°i thì không cho h÷c thêm
		if  HaveSkill(sceneId, selfId, 277) > 0  then
			return
		end
		AddSkill(  sceneId, selfId, 277)
		BeginEvent(sceneId)
			AddText(sceneId,"#{MPXR_220623_38}");
		EndEvent(sceneId)
		DispatchMissionTips(sceneId,selfId)
	end
	--Phát hi®u Ñng khi h÷c thành công
	LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,18,0)
end

--**********************************
--Giªt quái ho£c ngß¶i ch½i
--**********************************
function x210209_OnKillObject( sceneId, selfId, objdataId )
end

--**********************************
--Vào sñ ki®n khu vñc
--**********************************
function x210209_OnEnterZone( sceneId, selfId, zoneId )
end

--**********************************
--V§t ph¦m thay ð±i
--**********************************
function x210209_OnItemChanged( sceneId, selfId, itemdataId )
end

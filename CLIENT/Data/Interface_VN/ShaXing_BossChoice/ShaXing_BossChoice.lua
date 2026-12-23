--******************************************
--Tân Sát tinh bän sao	Boss lña ch÷n m£t biên
--create by  limengyue 
--2022-07-28
--******************************************

local g_ShaXing_BossChoice_Frame_UnifiedPosition;
--quan tâm NPc
local MAX_OBJ_DISTANCE = 3.0
local objCared = -1
local g_Object = -1


local g_ShaXing_BossChoice_Fenye = {}	--??boss????
local g_ShaXing_BossChoice_FenyeOk = {}	--??boss ??????
local g_ShaXing_BossChoice_FenyeAbandon = {}	--??boss ??????
local g_ShaXing_BossChoice_BossModeList = {}	--??boss????
local g_ShaXing_BossChoice_BossCheckGrey = {}	--??boss????????
local g_ShaXing_BossChoice_BossCheckBtn = {}	--??boss??????
local g_ShaXing_BossChoice_BossCheckTxt = {}	--??boss??????
local g_ShaXing_BossChoice_RandomShowBtn = {}	--??????????
local g_ShaXing_BossChoice_RandomShowImg= {}	--??????????
local g_ShaXing_BossChoice_RandomCheckGrey = {}	--??????????
local g_ShaXing_BossChoice_RandomCheckNameTxt = {}	--????????
local g_ShaXing_BossChoice_RandomCheckPointTxt = {}	--????????????
local g_SXBossImg =	--boss??????
{
	[1] = {nName="T¯ng Khß½ng",nEasyPoint=1000,nNormalPoint=1000,nHardPoint=1000,nEasyTips="#{XSX_220705_277}",nNormalTips="#{XSX_220705_278}",nHardTips="#{XSX_220705_279}",nEasyImg="set:ShaXing5 image:ShaXing_sj1",nNormalImg="set:ShaXing5 image:ShaXing_sj2",nHardImg="set:ShaXing5 image:ShaXing_sj3"},
	[2] = {nName="Lß Quân D§t",nEasyPoint=1000,nNormalPoint=1000,nHardPoint=1000,nEasyTips="#{XSX_220705_277}",nNormalTips="#{XSX_220705_278}",nHardTips="#{XSX_220705_279}",nEasyImg="set:ShaXing3 image:ShaXing_ljy1",nNormalImg="set:ShaXing3 image:ShaXing_ljy2",nHardImg="set:ShaXing3 image:ShaXing_ljy3"},
	[3] = {nName="Lý Khôi",nEasyPoint=1000,nNormalPoint=1000,nHardPoint=1000,nEasyTips="#{XSX_220705_277}",nNormalTips="#{XSX_220705_278}",nHardTips="#{XSX_220705_279}",nEasyImg="set:ShaXing3 image:ShaXing_lk1",nNormalImg="set:ShaXing4 image:ShaXing_lk2",nHardImg="set:ShaXing4 image:ShaXing_lk3"},
	[4] = {nName="L² Chí Sinh",nEasyPoint=1000,nNormalPoint=1000,nHardPoint=1000,nEasyTips="#{XSX_220705_277}",nNormalTips="#{XSX_220705_278}",nHardTips="#{XSX_220705_279}",nEasyImg="set:ShaXing4 image:ShaXing_lzs1",nNormalImg="set:ShaXing4 image:ShaXing_lzs2",nHardImg="set:ShaXing5 image:ShaXing_lzs3"},
	[5] = {nName="Quan Th¸nh",nEasyPoint=1000,nNormalPoint=1000,nHardPoint=1000,nEasyTips="#{XSX_220705_277}",nNormalTips="#{XSX_220705_278}",nHardTips="#{XSX_220705_279}",nEasyImg="set:ShaXing1 image:ShaXing_gs1",nNormalImg="set:ShaXing1 image:ShaXing_gs2",nHardImg="set:ShaXing2 image:ShaXing_gs3"},
	[6] = {nName="Ngô Vînh",nEasyPoint=1000,nNormalPoint=1000,nHardPoint=1000,nEasyTips="#{XSX_220705_277}",nNormalTips="#{XSX_220705_278}",nHardTips="#{XSX_220705_279}",nEasyImg="set:ShaXing6 image:ShaXing_wy1",nNormalImg="set:ShaXing6 image:ShaXing_wy2",nHardImg="set:ShaXing6 image:ShaXing_wy3"},
	[7] = {nName="Công Tôn Thánh",nEasyPoint=1000,nNormalPoint=1000,nHardPoint=1000,nEasyTips="#{XSX_220705_277}",nNormalTips="#{XSX_220705_278}",nHardTips="#{XSX_220705_279}",nEasyImg="set:ShaXing2 image:ShaXing_gss1",nNormalImg="set:ShaXing2 image:ShaXing_gss2",nHardImg="set:ShaXing2 image:ShaXing_gss3"},
}
local g_SXBossBuff = --boss????????
{
	[1] = {nName="Không ån phóng ðÕi",nPoint=350,nEnableTips="#{XSX_220705_293}",nDisableTips="#{XSX_220705_294}"},
	[2] = {nName="H¤p Huyªt",nPoint=200,nEnableTips="#{XSX_220705_295}",nDisableTips="#{XSX_220705_296}"},
	[3] = {nName="KÛ nång nhanh h½n",nPoint=350,nEnableTips="#{XSX_220705_297}",nDisableTips="#{XSX_220705_298}"},
	[4] = {nName="Cu°ng bÕo",nPoint=300,nEnableTips="#{XSX_220705_299}",nDisableTips="#{XSX_220705_300}"},
}
local g_SXRandomImg = --????????
{
	[1] = {nwarning="Liên tøc b¦y r§p",nName="#{XSX_220705_262}",nImg="set:FBSkill_2 image:FBSkill_2_6",nPoint=300,Tooltip="XSX_220705_267"},
	[2] = {nwarning="Thêm huyªt Khuyên",nName="#{XSX_220705_263}",nImg="set:FBSkill_2 image:FBSkill_2_8",nPoint=150,Tooltip="XSX_220705_268"},
	[3] = {nwarning="Giäm Tr¸ Li®u",nName="#{XSX_220705_264}",nImg="set:FBSkill_2 image:FBSkill_2_5",nPoint=250,Tooltip="XSX_220705_269"},
	[4] = {nwarning="H¤p lam",nName="#{XSX_220705_265}",nImg="set:FBSkill_2 image:FBSkill_2_9",nPoint=150,Tooltip="XSX_220705_270"},
	[5] = {nwarning="Mê muµi",nName="#{XSX_220705_266}",nImg="set:FBSkill_2 image:FBSkill_2_7",nPoint=250,Tooltip="XSX_220705_271"},
}

local g_ShaXing_CloseTick = 1	--???
local g_ShaXing_FenyeIdx = -1	--?????
local g_ShaXing_FenyeBossIdx = -1	--???????boss??
local g_SXBossCheck = {0,0,0,0,}--??boss??????
local g_SXRandomCheck = {0,0,0,0,}--??????????
local g_SXRandomIdxList = {1,2,3,4,}--???????????????
local g_SXBossAbandon = {0,0,0,0,}--boss????
local g_ShaXing_targetId = -1;
--===============================================
-- OnLoad()
--===============================================
function ShaXing_BossChoice_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	--khoäng cách NPCkhoäng cách
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	
	--thiªt trß¶ng cänh sñ ki®n
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("PLAYER_LEAVE_WORLD");
end

--===============================================
-- OnLoad()
--===============================================
function ShaXing_BossChoice_OnLoad()   
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_ShaXing_BossChoice_Frame_UnifiedPosition = ShaXing_BossChoice_Frame:GetProperty("UnifiedPosition");

	--kh±ng ki®n
	--boss lña ch÷n phân trang
	g_ShaXing_BossChoice_Fenye[1] = ShaXing_BossChoice_Boss1
	g_ShaXing_BossChoice_Fenye[2] = ShaXing_BossChoice_Boss2
	g_ShaXing_BossChoice_Fenye[3] = ShaXing_BossChoice_Boss3
	g_ShaXing_BossChoice_Fenye[4] = ShaXing_BossChoice_Boss4
	--hay không thông quan d¤u hi®u
	g_ShaXing_BossChoice_FenyeOk[1] = ShaXing_BossChoice_Boss1_Ok
	g_ShaXing_BossChoice_FenyeOk[2] = ShaXing_BossChoice_Boss2_Ok
	g_ShaXing_BossChoice_FenyeOk[3] = ShaXing_BossChoice_Boss3_Ok
	g_ShaXing_BossChoice_FenyeOk[4] = ShaXing_BossChoice_Boss4_Ok
	g_ShaXing_BossChoice_FenyeAbandon[1] = ShaXing_BossChoice_Boss1_Abandon
	g_ShaXing_BossChoice_FenyeAbandon[2] = ShaXing_BossChoice_Boss2_Abandon
	g_ShaXing_BossChoice_FenyeAbandon[3] = ShaXing_BossChoice_Boss3_Abandon
	g_ShaXing_BossChoice_FenyeAbandon[4] = ShaXing_BossChoice_Boss4_Abandon	
	--ba boss hình thÑc lña ch÷n
	g_ShaXing_BossChoice_BossModeList[1] = ShaXing_BossChoiceModel_Bind
	g_ShaXing_BossChoice_BossModeList[2] = ShaXing_BossChoiceModel_Bind2
	g_ShaXing_BossChoice_BossModeList[3] = ShaXing_BossChoiceModel_Bind3
	--b¯n boss trÕng thái lña ch÷n cái nút
	g_ShaXing_BossChoice_BossCheckBtn[1] = ShaXing_BossChoice_Add1
	g_ShaXing_BossChoice_BossCheckBtn[2] = ShaXing_BossChoice_Add2
	g_ShaXing_BossChoice_BossCheckBtn[3] = ShaXing_BossChoice_Add3
	g_ShaXing_BossChoice_BossCheckBtn[4] = ShaXing_BossChoice_Add4
	--b¯n boss trÕng thái bi¬u hi®n vån tñ
	g_ShaXing_BossChoice_BossCheckTxt[1] = ShaXing_BossChoice_Add1Num
	g_ShaXing_BossChoice_BossCheckTxt[2] = ShaXing_BossChoice_Add2Num
	g_ShaXing_BossChoice_BossCheckTxt[3] = ShaXing_BossChoice_Add3Num
	g_ShaXing_BossChoice_BossCheckTxt[4] = ShaXing_BossChoice_Add4Num
	--boss trÕng thái lña ch÷n
	g_ShaXing_BossChoice_BossCheckGrey[1] = ShaXing_BossChoice_Add1_Mask
	g_ShaXing_BossChoice_BossCheckGrey[2] = ShaXing_BossChoice_Add2_Mask
	g_ShaXing_BossChoice_BossCheckGrey[3] = ShaXing_BossChoice_Add3_Mask
	g_ShaXing_BossChoice_BossCheckGrey[4] = ShaXing_BossChoice_Add4_Mask
	--n½i sân nguyên t¯ bi¬u hi®n
	g_ShaXing_BossChoice_RandomShowBtn[1] = ShaXing_BossChoice_Place1
	g_ShaXing_BossChoice_RandomShowBtn[2] = ShaXing_BossChoice_Place2
	g_ShaXing_BossChoice_RandomShowBtn[3] = ShaXing_BossChoice_Place3
	g_ShaXing_BossChoice_RandomShowBtn[4] = ShaXing_BossChoice_Place4
	--b¯n n½i sân nguyên t¯ bi¬u hi®n ð° tiêu
	g_ShaXing_BossChoice_RandomShowImg[1] = ShaXing_BossChoice_Place1Image
	g_ShaXing_BossChoice_RandomShowImg[2] = ShaXing_BossChoice_Place2Image
	g_ShaXing_BossChoice_RandomShowImg[3] = ShaXing_BossChoice_Place3Image
	g_ShaXing_BossChoice_RandomShowImg[4] = ShaXing_BossChoice_Place4Image
	--n½i sân nguyên t¯ lña ch÷n
	g_ShaXing_BossChoice_RandomCheckGrey[1] = ShaXing_BossChoice_Place1_Mask
	g_ShaXing_BossChoice_RandomCheckGrey[2] = ShaXing_BossChoice_Place2_Mask
	g_ShaXing_BossChoice_RandomCheckGrey[3] = ShaXing_BossChoice_Place3_Mask
	g_ShaXing_BossChoice_RandomCheckGrey[4] = ShaXing_BossChoice_Place4_Mask
	--b¯n n½i sân nguyên t¯ tên
	g_ShaXing_BossChoice_RandomCheckNameTxt[1] = ShaXing_BossChoice_Place1Text
	g_ShaXing_BossChoice_RandomCheckNameTxt[2] = ShaXing_BossChoice_Place2Text
	g_ShaXing_BossChoice_RandomCheckNameTxt[3] = ShaXing_BossChoice_Place3Text
	g_ShaXing_BossChoice_RandomCheckNameTxt[4] = ShaXing_BossChoice_Place4Text
	--n½i sân vi tích phân bi¬u hi®n
	g_ShaXing_BossChoice_RandomCheckPointTxt[1] = ShaXing_BossChoice_Place1Num
	g_ShaXing_BossChoice_RandomCheckPointTxt[2] = ShaXing_BossChoice_Place2Num
	g_ShaXing_BossChoice_RandomCheckPointTxt[3] = ShaXing_BossChoice_Place3Num
	g_ShaXing_BossChoice_RandomCheckPointTxt[4] = ShaXing_BossChoice_Place4Num
	
end


--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function ShaXing_BossChoice_Frame_On_ResetPos()
	ShaXing_BossChoice_Frame:SetProperty("UnifiedPosition", g_ShaXing_BossChoice_Frame_UnifiedPosition);
end

--===============================================
-- OnEvent()
--===============================================
function ShaXing_BossChoice_OnEvent(event)

    if(event == "UI_COMMAND" and tonumber(arg0) == 89331101) then
		--Tá Khai m£t biên
		if(IsWindowShow("ShaXing_BossChoice")) then
			CloseWindow("ShaXing_BossChoice", true)
		end
		--tång thêm NPCquan tâm  không c¥n
		g_ShaXing_targetId = Get_XParam_INT(0)
		-- if g_ShaXing_targetId >= 0 then
			-- objCared = DataPool : GetNPCIDByServerID(g_ShaXing_targetId);
			-- ShaXing_BossChoice_BeginCareObject(objCared)
		-- end
		if Get_XParam_INT(1) > 0 then --???boss
			ShaXing_BossChoice_Open(Get_XParam_INT(1),Get_XParam_INT(2),Get_XParam_INT(3),Get_XParam_INT(4),Get_XParam_INT(5))
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 89331104 ) then
		--PushDebugMessage("test idx="..Get_XParam_INT(1))
		if Get_XParam_INT(1) > 0 then --???boss
			ShaXing_BossChoice_OpenFenye(Get_XParam_INT(1),Get_XParam_INT(2),Get_XParam_INT(3),Get_XParam_INT(4),Get_XParam_INT(5),Get_XParam_INT(6),Get_XParam_INT(7),Get_XParam_INT(8),Get_XParam_INT(9))
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 89331106 ) then
		--báo trß¾c m£t biên
		--PushDebugMessage("test báo trß¾c m£t biên IDx=". . Get_XParam_INT(1))
		if Get_XParam_INT(0) > 0 then --???boss
			ShaXing_BossChoice_JustShow(Get_XParam_INT(0),Get_XParam_INT(1),Get_XParam_INT(2),Get_XParam_INT(3),Get_XParam_INT(4),Get_XParam_INT(5),Get_XParam_INT(6))
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 89331102 ) then
		--khai quái thành công  ðóng cØa cØa s±
		ShaXing_BossChoice_OnClose()
	end
	if (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= objCared) then
			return
		end

		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			ShaXing_BossChoice_OnClose()
		end
	end
    -- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		ShaXing_BossChoice_Frame_On_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ShaXing_BossChoice_Frame_On_ResetPos()
    elseif (event == "HIDE_ON_SCENE_TRANSED" ) then
       ShaXing_BossChoice_OnClose()
	elseif (event=="PLAYER_LEAVE_WORLD") then
		if( this:IsVisible() ) then
			this:Hide()
		end
    end
         
end

--===============================================
-- ShaXing_BossChoice_OnClose()
--===============================================
function ShaXing_BossChoice_OnClose()
	--ShaXing_BossChoice_StopCareObject()
	KillTimer("ShaXing_BossChoice_CloseWindow()")
	this:Hide()
end

--=========================================================
--b¡t ð¥u quan tâm NPC
--=========================================================
function ShaXing_BossChoice_BeginCareObject(objCaredId)
	-- if g_Object ~= -1 then
		-- this:CareObject(objCaredId, 0, "ShaXing_BossChoice");
	-- end
	-- g_Object = objCaredId
	-- this:CareObject(g_Object, 1, "ShaXing_BossChoice")
end


--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function ShaXing_BossChoice_StopCareObject()
	-- if g_Object ~= -1 then
		-- this:CareObject(g_Object, 0, "ShaXing_BossChoice");
		-- g_Object = -1;
	-- end
end
--=========================================================
--help
--=========================================================
function ShaXing_BossChoice_Help()

end

--=========================================================
--cam ch¸u Tá Khai m£t biên
--nSelectIdx ch÷n ð® m¤y cái boss
--nBossIdx boss hß¾ng dçn tra cÑu
--nRandomListbän ki n½i sân nguyên t¯ li®t bi¬u  c¥n sách phân
--=========================================================
function ShaXing_BossChoice_Open(nSelectIdx,nBossIdx,nBossAbandonList,nRandomList,bLeader)
	if nSelectIdx < 1 or nSelectIdx > 4 then
		return
	end
	--thiªt trí tham s¯
	g_ShaXing_FenyeIdx = nSelectIdx
	g_ShaXing_FenyeBossIdx = nBossIdx
	--lña ch÷n trß¾c m£t boss phân trang
	for index=1,table.getn(g_ShaXing_BossChoice_Fenye)  do
		if index == g_ShaXing_FenyeIdx then
			g_ShaXing_BossChoice_Fenye[index]:SetCheck(1);
		else
			g_ShaXing_BossChoice_Fenye[index]:SetCheck(0);
		end
		if index > g_ShaXing_FenyeIdx then
			g_ShaXing_BossChoice_Fenye[index]:Disable();
		else
			g_ShaXing_BossChoice_Fenye[index]:Enable();
		end
		
	end
	--boss vÑt bö tình hu¯ng
	--PushDebugMessage("test ShaXing_BossChoiceModel_open nBossAbandonList="..nBossAbandonList)
	g_SXBossAbandon[1] = math.mod(nBossAbandonList,10)
	g_SXBossAbandon[2] = math.floor(math.mod(nBossAbandonList,100)/10)  
	g_SXBossAbandon[3] = math.floor(math.mod(nBossAbandonList,1000)/100)  
	g_SXBossAbandon[4] = math.floor(math.mod(nBossAbandonList,10000)/1000) 
	
	--hay không thông quan d¤u hi®u
	for index=1,table.getn(g_ShaXing_BossChoice_FenyeAbandon)  do
		if index <  g_ShaXing_FenyeIdx then
			if g_SXBossAbandon[index] == 1 then
				g_ShaXing_BossChoice_FenyeOk[index]:Hide();
				g_ShaXing_BossChoice_FenyeAbandon[index]:Show();
			else
				g_ShaXing_BossChoice_FenyeOk[index]:Show();
				g_ShaXing_BossChoice_FenyeAbandon[index]:Hide();
			end
		else
			g_ShaXing_BossChoice_FenyeOk[index]:Hide();
			g_ShaXing_BossChoice_FenyeAbandon[index]:Hide();
		end	
		
	end
	
	--boss hình thÑc cam ch¸u ch÷n ð½n giän	
	--tri¬n lãm boss  cam ch¸u tri¬n lãm khó khån 1
	ShaXing_BossChoiceFakeObject:SetProperty( "Image", g_SXBossImg[nBossIdx].nEasyImg )
	for index=1,table.getn(g_ShaXing_BossChoice_BossModeList)  do
		if index == 1 then
			g_ShaXing_BossChoice_BossModeList[index]:SetCheck(1);
		else
			g_ShaXing_BossChoice_BossModeList[index]:SetCheck(0);
		end
	end
	ShaXing_BossChoice_Num1:SetText(g_SXBossImg[nBossIdx].nEasyTips);
	
	--boss trÕng thái cam ch¸u không ch÷n
	for index=1,table.getn(g_ShaXing_BossChoice_BossCheckBtn)  do
		g_SXBossCheck[index] = 0
		g_ShaXing_BossChoice_BossCheckBtn[index]:SetCheck(0)
		g_ShaXing_BossChoice_BossCheckGrey[index]:Hide()
		g_ShaXing_BossChoice_BossCheckTxt[index]:SetText(g_SXBossBuff[index].nDisableTips);
	end

	--n½i sân nguyên t¯ tin tÑc
	--PushDebugMessage("test ShaXing_BossChoiceModel_open nRandomList="..nRandomList)
	g_SXRandomIdxList[1] = math.mod(nRandomList,100)
	g_SXRandomIdxList[2] = math.floor(math.mod(nRandomList,10000)/100)  
	g_SXRandomIdxList[3] = math.floor(math.mod(nRandomList,1000000)/10000)  
	g_SXRandomIdxList[4] = math.floor(math.mod(nRandomList,100000000)/1000000) 
	--m¾i b¡t ð¥u hoá n½i sân nguyên t¯ bi¬u hi®n ð° tiêu
	for index=1,table.getn(g_ShaXing_BossChoice_RandomShowBtn)  do	
		local nCurRandomIdx = g_SXRandomIdxList[index]
		if nCurRandomIdx > 0 and nCurRandomIdx <= 5 then
			g_ShaXing_BossChoice_RandomShowBtn[index]:Enable()
			g_ShaXing_BossChoice_RandomShowImg[index]:SetProperty("Image",g_SXRandomImg[nCurRandomIdx].nImg);
			g_ShaXing_BossChoice_RandomShowBtn[index]:SetToolTip(GetDictionaryString(g_SXRandomImg[nCurRandomIdx].Tooltip));
		else
			g_ShaXing_BossChoice_RandomShowBtn[index]:Disable()
		end
		g_ShaXing_BossChoice_RandomCheckPointTxt[index]:SetText(ScriptGlobal_Format("#{XSX_220705_255}",tostring(g_SXRandomImg[nCurRandomIdx].nPoint)));
		g_ShaXing_BossChoice_RandomCheckNameTxt[index]:SetText(g_SXRandomImg[nCurRandomIdx].nName);
	end
	--n½i sân nguyên t¯ cam ch¸u không ch÷n
	for index=1,table.getn(g_ShaXing_BossChoice_RandomCheckGrey)  do
		g_SXRandomCheck[index] = 0
		g_ShaXing_BossChoice_RandomShowBtn[index]:SetCheck(0)
		g_ShaXing_BossChoice_RandomCheckGrey[index]:Hide()
	end

	--khó khån khä ch÷n
	for index=1,table.getn(g_ShaXing_BossChoice_BossModeList)  do
		g_ShaXing_BossChoice_BossModeList[index]:Enable();
	end
	--thuµc tính khä ch÷n
	for index=1,table.getn(g_ShaXing_BossChoice_BossCheckBtn)  do
		g_ShaXing_BossChoice_BossCheckBtn[index]:Enable();
		g_ShaXing_BossChoice_BossCheckBtn[index]:SetCheck(0)
	end
	--n½i sân nguyên t¯ khä ch÷n
	for index=1,table.getn(g_ShaXing_BossChoice_RandomShowBtn)  do	
		g_ShaXing_BossChoice_RandomShowBtn[index]:Enable();
	end
		
	--ðµi trß·ng bi¬u hi®n
	if bLeader == 1 then
		ShaXing_BossChoice_ActionFrame:Show()
		ShaXing_BossChoice_ActionFrame2:Hide()
	else
		ShaXing_BossChoice_ActionFrame:Hide()
		ShaXing_BossChoice_ActionFrame2:Show()
		ShaXing_BossChoice_ActionFrame2_Text:SetText("#{XSX_220705_360}");
	end
	--mµt l¥n næa tính toán vi tích phân
	ShaXing_BossChoice_Point()
	--ðµng bÑc tranh trùng trí
	KillTimer("ShaXing_BossChoice_CloseWindow()")
	this:Show()
end

--=========================================================
--Tá Khai m£t khác m£t biên
--nSelectIdx ch÷n ð® m¤y cái boss
--nBossIdx boss hß¾ng dçn tra cÑu
--nRandomListbän ki n½i sân nguyên t¯ li®t bi¬u  c¥n sách phân
--=========================================================
function ShaXing_BossChoice_OpenFenye(nKillBossCount,nSelectIdx,nBossIdx,nIsCurBoss,nBossMode,nBossChoiceList,nRandomList,nRandomChoiceList,nBossAbandonList)
	if nSelectIdx < 1 or nSelectIdx > 4 then
		return
	end
	--thiªt trí tham s¯
	g_ShaXing_FenyeIdx = nSelectIdx
	g_ShaXing_FenyeBossIdx = nBossIdx
	local nFenyeMax = g_ShaXing_FenyeIdx
	if nKillBossCount +1  > g_ShaXing_FenyeIdx then
		nFenyeMax = nKillBossCount +1 
	end
	--PushDebugMessage("test  ShaXing_BossChoice_OpenFenye nSelectIdx="..nSelectIdx.." g_ShaXing_FenyeBossIdx="..g_ShaXing_FenyeBossIdx )
	--lña ch÷n trß¾c m£t boss phân trang
	for index=1,table.getn(g_ShaXing_BossChoice_Fenye)  do
		if index == g_ShaXing_FenyeIdx then
			g_ShaXing_BossChoice_Fenye[index]:SetCheck(1);
		else
			g_ShaXing_BossChoice_Fenye[index]:SetCheck(0);
		end
		if index > nFenyeMax  then
			g_ShaXing_BossChoice_Fenye[index]:Disable();
		else
			g_ShaXing_BossChoice_Fenye[index]:Enable();
		end		
	end
	
	--che ch¡n cái nút
	if nIsCurBoss == 0 then
		--xác nh§n ki®n không th¬ ði¬m
		ShaXing_BossChoice_ActionFrame:Hide()
		ShaXing_BossChoice_ActionFrame2:Hide()
		--khó khån không th¬ ch÷n
		for index=1,table.getn(g_ShaXing_BossChoice_BossModeList)  do
			g_ShaXing_BossChoice_BossModeList[index]:Disable();
		end
		--thuµc tính không th¬ ch÷n
		for index=1,table.getn(g_ShaXing_BossChoice_BossCheckBtn)  do
			g_ShaXing_BossChoice_BossCheckBtn[index]:Disable();
		end
		--n½i sân nguyên t¯ không th¬ ch÷n
		for index=1,table.getn(g_ShaXing_BossChoice_RandomShowBtn)  do	
			g_ShaXing_BossChoice_RandomShowBtn[index]:Disable();
		end
	else
		--xác nh§n ki®n khä ði¬m
		ShaXing_BossChoice_ActionFrame:Show()
		ShaXing_BossChoice_ActionFrame2:Hide()
		--khó khån khä ch÷n
		for index=1,table.getn(g_ShaXing_BossChoice_BossModeList)  do
			g_ShaXing_BossChoice_BossModeList[index]:Enable();
		end
		--thuµc tính khä ch÷n
		for index=1,table.getn(g_ShaXing_BossChoice_BossCheckBtn)  do
			g_ShaXing_BossChoice_BossCheckBtn[index]:Enable();
			g_ShaXing_BossChoice_BossCheckBtn[index]:SetCheck(0)
		end
		--n½i sân nguyên t¯ khä ch÷n
		for index=1,table.getn(g_ShaXing_BossChoice_RandomShowBtn)  do	
			g_ShaXing_BossChoice_RandomShowBtn[index]:Enable();
			g_ShaXing_BossChoice_RandomShowBtn[index]:SetCheck(0)
		end
	end
	
	
	--boss vÑt bö tình hu¯ng
	--PushDebugMessage("test fenye nBossAbandonList="..nBossAbandonList.." nKillBossCount="..nKillBossCount)
	g_SXBossAbandon[1] = math.mod(nBossAbandonList,10)
	g_SXBossAbandon[2] = math.floor(math.mod(nBossAbandonList,100)/10)  
	g_SXBossAbandon[3] = math.floor(math.mod(nBossAbandonList,1000)/100)  
	g_SXBossAbandon[4] = math.floor(math.mod(nBossAbandonList,10000)/1000) 
	
	--hay không thông quan d¤u hi®u
	for index=1,table.getn(g_ShaXing_BossChoice_FenyeAbandon)  do
		if index <=  nKillBossCount then
			if g_SXBossAbandon[index] == 1 then
				g_ShaXing_BossChoice_FenyeOk[index]:Hide();
				g_ShaXing_BossChoice_FenyeAbandon[index]:Show();
			else
				g_ShaXing_BossChoice_FenyeOk[index]:Show();
				g_ShaXing_BossChoice_FenyeAbandon[index]:Hide();
			end
		else
			g_ShaXing_BossChoice_FenyeOk[index]:Hide();
			g_ShaXing_BossChoice_FenyeAbandon[index]:Hide();
		end	
	end
	
	if nIsCurBoss == 1 then
		--trß¾c m£t lña ch÷n boss hµ khách ðoan bi¬u hi®n tu chïnh
		nBossMode = 1 
	end
	
	if g_SXBossAbandon[g_ShaXing_FenyeIdx] == 1 then
		--vÑt bö boss hµ khách ðoan bi¬u hi®n tu chïnh
		nBossMode = 0 
	end
	
	--tri¬n lãm boss khó khån
	for index=1,table.getn(g_ShaXing_BossChoice_BossModeList)  do
		if index == nBossMode then
			g_ShaXing_BossChoice_BossModeList[index]:SetCheck(1);
		else
			g_ShaXing_BossChoice_BossModeList[index]:SetCheck(0);
		end
	end
	
	--PushDebugMessage("test  nBossMode="..nBossMode.." nIsCurBoss="..nIsCurBoss)
	ShaXing_BossChoiceFakeObject:SetProperty( "Image", g_SXBossImg[nBossIdx].nEasyImg )
	ShaXing_BossChoice_Num1:SetText(g_SXBossImg[nBossIdx].nEasyTips);
	if nBossMode == 2 then
		ShaXing_BossChoiceFakeObject:SetProperty( "Image", g_SXBossImg[nBossIdx].nNormalImg )
		ShaXing_BossChoice_Num1:SetText(g_SXBossImg[nBossIdx].nNormalTips);
	elseif nBossMode == 3 then
		ShaXing_BossChoiceFakeObject:SetProperty( "Image", g_SXBossImg[nBossIdx].nHardImg )
		ShaXing_BossChoice_Num1:SetText(g_SXBossImg[nBossIdx].nHardTips);
	end
	
	--boss thêm thành lña ch÷n
	--PushDebugMessage("test  nBossChoiceList="..nBossChoiceList)
	local g_BossChoiceList = {0,0,0,0}
	g_BossChoiceList[1] = math.mod(nBossChoiceList,10)
	g_BossChoiceList[2] = math.floor(math.mod(nBossChoiceList,100)/10)  
	g_BossChoiceList[3] = math.floor(math.mod(nBossChoiceList,1000)/100) - 1 --??????? 12
	g_BossChoiceList[4] = math.floor(math.mod(nBossChoiceList,10000)/1000) 
	for index=1,table.getn(g_ShaXing_BossChoice_BossCheckBtn)  do
		if nIsCurBoss == 1 or g_SXBossAbandon[g_ShaXing_FenyeIdx] == 1 then
			g_SXBossCheck[index] = 0
			g_ShaXing_BossChoice_BossCheckBtn[index]:SetCheck(0);
			g_ShaXing_BossChoice_BossCheckTxt[index]:SetText(g_SXBossBuff[index].nDisableTips);	
		else
			if g_BossChoiceList[index] > 0 then
				g_SXBossCheck[index] = 1
				g_ShaXing_BossChoice_BossCheckBtn[index]:SetCheck(1);
				g_ShaXing_BossChoice_BossCheckTxt[index]:SetText(g_SXBossBuff[index].nEnableTips);
			else
				g_SXBossCheck[index] = 0
				g_ShaXing_BossChoice_BossCheckBtn[index]:SetCheck(0);
				g_ShaXing_BossChoice_BossCheckTxt[index]:SetText(g_SXBossBuff[index].nDisableTips);
			end
		end		
		g_ShaXing_BossChoice_BossCheckGrey[index]:Hide()
	end

	
	--n½i sân nguyên t¯ tin tÑc
	--PushDebugMessage("test fenye nRandomList="..nRandomList)
	g_SXRandomIdxList[1] = math.mod(nRandomList,100)
	g_SXRandomIdxList[2] = math.floor(math.mod(nRandomList,10000)/100)  
	g_SXRandomIdxList[3] = math.floor(math.mod(nRandomList,1000000)/10000)  
	g_SXRandomIdxList[4] = math.floor(math.mod(nRandomList,100000000)/1000000) 
	--m¾i b¡t ð¥u hoá n½i sân nguyên t¯ bi¬u hi®n ð° tiêu
	for index=1,table.getn(g_ShaXing_BossChoice_RandomShowBtn)  do	
		local nCurRandomIdx = g_SXRandomIdxList[index]
		if nCurRandomIdx > 0 and nCurRandomIdx <= 5 then
			g_ShaXing_BossChoice_RandomShowImg[index]:SetProperty("Image",g_SXRandomImg[nCurRandomIdx].nImg);
			g_ShaXing_BossChoice_RandomShowBtn[index]:SetToolTip(GetDictionaryString(g_SXRandomImg[nCurRandomIdx].Tooltip));
		end
		g_ShaXing_BossChoice_RandomCheckPointTxt[index]:SetText(ScriptGlobal_Format("#{XSX_220705_255}",tostring(g_SXRandomImg[nCurRandomIdx].nPoint)));
		g_ShaXing_BossChoice_RandomCheckNameTxt[index]:SetText(g_SXRandomImg[nCurRandomIdx].nName);
	end
	--n½i sân nguyên t¯ lña ch÷n
	local g_RandomChoiceList = {0,0,0,0}
	--PushDebugMessage("test  g_RandomChoiceList="..nRandomChoiceList)
	g_RandomChoiceList[1] = math.mod(nRandomChoiceList,10)
	g_RandomChoiceList[2] = math.floor(math.mod(nRandomChoiceList,100)/10)  
	g_RandomChoiceList[3] = math.floor(math.mod(nRandomChoiceList,1000)/100)  
	g_RandomChoiceList[4] = math.floor(math.mod(nRandomChoiceList,10000)/1000) 
	for index=1,table.getn(g_ShaXing_BossChoice_RandomShowBtn)  do
		local nCurRandomIdx = g_SXRandomIdxList[index]
		if nIsCurBoss == 1 or g_SXBossAbandon[g_ShaXing_FenyeIdx] == 1 then
			g_SXRandomCheck[index] = 0
			g_ShaXing_BossChoice_RandomShowBtn[index]:SetCheck(0)
			g_ShaXing_BossChoice_RandomCheckPointTxt[index]:SetText(ScriptGlobal_Format("#{XSX_220705_255}",tostring(g_SXRandomImg[nCurRandomIdx].nPoint)));
		else
			if g_RandomChoiceList[index] > 0 then
				g_SXRandomCheck[index] = 1
				g_ShaXing_BossChoice_RandomShowBtn[index]:SetCheck(1)
				g_ShaXing_BossChoice_RandomCheckPointTxt[index]:SetText(ScriptGlobal_Format("#{XSX_220705_254}",tostring(g_SXRandomImg[nCurRandomIdx].nPoint)));
			else
				g_SXRandomCheck[index] = 0
				g_ShaXing_BossChoice_RandomShowBtn[index]:SetCheck(0)
				g_ShaXing_BossChoice_RandomCheckPointTxt[index]:SetText(ScriptGlobal_Format("#{XSX_220705_255}",tostring(g_SXRandomImg[nCurRandomIdx].nPoint)));
			end
		end		
		g_ShaXing_BossChoice_RandomCheckGrey[index]:Hide()
	end
	
	--mµt l¥n næa tính toán vi tích phân
	ShaXing_BossChoice_Point()
	--ðµng bÑc tranh trùng trí
	KillTimer("ShaXing_BossChoice_CloseWindow()")
	this:Show()
end

--=========================================================
--boss hình thÑc lña ch÷n lña ch÷n
--=========================================================
function ShaXing_BossChoiceModel_ModeClicked(nIndex)
	--tham s¯ ki¬m tra
	if nIndex < 1 or nIndex > 3 then
		return
	end
	for index=1,table.getn(g_ShaXing_BossChoice_BossModeList)  do
		if nIndex == index then
			g_ShaXing_BossChoice_BossModeList[index]:SetCheck(1);
		else
			g_ShaXing_BossChoice_BossModeList[index]:SetCheck(0);
		end
	end

	--tri¬n lãm hình änh cùng vi tích phân
	if nIndex == 1 then
		--PushDebugMessage("test  ModeClicked nBossIdx="..g_ShaXing_FenyeBossIdx.." img"..g_SXBossImg[g_ShaXing_FenyeBossIdx].nEasyImg)
		ShaXing_BossChoiceFakeObject:SetProperty( "Image", g_SXBossImg[g_ShaXing_FenyeBossIdx].nEasyImg )
		ShaXing_BossChoice_Num1:SetText(g_SXBossImg[g_ShaXing_FenyeBossIdx].nEasyTips);
	elseif nIndex == 2 then
		--PushDebugMessage("test  ModeClicked idx="..nIndex)
		ShaXing_BossChoiceFakeObject:SetProperty( "Image", g_SXBossImg[g_ShaXing_FenyeBossIdx].nNormalImg )	
		ShaXing_BossChoice_Num1:SetText(g_SXBossImg[g_ShaXing_FenyeBossIdx].nNormalTips);
	elseif nIndex == 3 then
		--PushDebugMessage("test  ModeClicked idx="..nIndex)
		ShaXing_BossChoiceFakeObject:SetProperty( "Image", g_SXBossImg[g_ShaXing_FenyeBossIdx].nHardImg )
		ShaXing_BossChoice_Num1:SetText(g_SXBossImg[g_ShaXing_FenyeBossIdx].nHardTips);
	end
	
	--boss trÕng thái ð±i m¾i Vi không ch÷n
	for index=1,table.getn(g_ShaXing_BossChoice_BossCheckBtn)  do
		g_SXBossCheck[index] = 0
		g_ShaXing_BossChoice_BossCheckBtn[index]:SetCheck(0)
		g_ShaXing_BossChoice_BossCheckGrey[index]:Hide()
		g_ShaXing_BossChoice_BossCheckTxt[index]:SetText(g_SXBossBuff[index].nDisableTips);
	end
	
	--mµt l¥n næa tính toán vi tích phân
	ShaXing_BossChoice_Point()
end

--=========================================================
--boss thuµc tính lña ch÷n
--=========================================================
function ShaXing_BossChoice_BossClicked(nIndex)
	--PushDebugMessage("test ShaXing_BossChoice_BossClicked  index="..nIndex)
	if nIndex < 1 or nIndex > 4 then
		return
	end

	--cái nút trÕng thái lña ch÷n
	local  mCurBossCheck = g_SXBossCheck[nIndex]
	if mCurBossCheck == 1 then
		g_SXBossCheck[nIndex] = 0
		g_ShaXing_BossChoice_BossCheckTxt[nIndex]:SetText(g_SXBossBuff[nIndex].nDisableTips);
	else
		g_SXBossCheck[nIndex] = 1
		g_ShaXing_BossChoice_BossCheckTxt[nIndex]:SetText(g_SXBossBuff[nIndex].nEnableTips);
	end
	
	--mµt l¥n næa tính toán vi tích phân
	ShaXing_BossChoice_Point()
end


--=========================================================
--n½i sân nguyên t¯ lña ch÷n
--=========================================================
function ShaXing_BossChoice_RandomClicked(nIndex)
	if nIndex < 1 or nIndex > 4 then
		return
	end
	--cái nút trÕng thái lña ch÷n
	local  mCurRandomCheck = g_SXRandomCheck[nIndex]
	local nCurRandomIdx = g_SXRandomIdxList[nIndex]
	if mCurRandomCheck == 1 then
		g_SXRandomCheck[nIndex] = 0
		g_ShaXing_BossChoice_RandomCheckPointTxt[nIndex]:SetText(ScriptGlobal_Format("#{XSX_220705_255}",tostring(g_SXRandomImg[nCurRandomIdx].nPoint)));
		
	else
		g_SXRandomCheck[nIndex] = 1
		g_ShaXing_BossChoice_RandomCheckPointTxt[nIndex]:SetText(ScriptGlobal_Format("#{XSX_220705_254}",tostring(g_SXRandomImg[nCurRandomIdx].nPoint)));	
	end
	
	--mµt l¥n næa tính toán vi tích phân
	ShaXing_BossChoice_Point()
end


--=========================================================
--n½i sân nguyên t¯ thuyªt minh
--=========================================================
function ShaXing_BossChoice_RandomTips(nIndex)
	if nIndex < 1 or nIndex > 4 then
		return
	end
	
	--PushDebugMessage("test ShaXing_BossChoice_RandomTips")
end

--=========================================================
--phân trang ði¬m ðánh
--=========================================================
function ShaXing_BossChoice_FenyeClicked(nIdex)
	--phân trang
	--PushDebugMessage("test  FenyeClicked nIdex="..nIdex.." g_ShaXing_FenyeIdx="..g_ShaXing_FenyeIdx)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "FenyeClicked" )
		Set_XSCRIPT_ScriptID( 893313)
		Set_XSCRIPT_Parameter( 0 ,g_ShaXing_targetId)
		Set_XSCRIPT_Parameter( 1 ,nIdex)
		Set_XSCRIPT_ParamCount( 2 )
	Send_XSCRIPT()

end


--=========================================================
--boss vi tích phân tính toán
--=========================================================
function ShaXing_BossChoice_Point()
	local  bBossMode = 0
	for index=1,table.getn(g_ShaXing_BossChoice_BossModeList)  do
		local bBossCheck1 = g_ShaXing_BossChoice_BossModeList[index]:GetCheck();
		if bBossCheck1 > 0 then
			bBossMode = index
		end
	end
	local bBossCheck1 = g_SXBossCheck[1] 
	local bBossCheck2 = g_SXBossCheck[2]
	local bBossCheck3 = g_SXBossCheck[3]
	local bBossCheck4 = g_SXBossCheck[4]
	local bRandomCheck1 = g_SXRandomCheck[1]
	local bRandomCheck2 = g_SXRandomCheck[2]
	local bRandomCheck3 = g_SXRandomCheck[3]
	local bRandomCheck4 = g_SXRandomCheck[4]
	local nCurBossPoint = 0
	local modeUp = 1
	if bBossMode == 1 then
		nCurBossPoint = g_SXBossImg[1].nEasyPoint
		modeUp = 1
	elseif bBossMode == 2 then
		nCurBossPoint = g_SXBossImg[1].nNormalPoint
		modeUp = 1+0.7
	elseif bBossMode == 3 then
		nCurBossPoint = g_SXBossImg[1].nHardPoint
		modeUp = 1+1.5
	end

	
	local nBasePoint = nCurBossPoint + bBossCheck1*g_SXBossBuff[1].nPoint + bBossCheck2*g_SXBossBuff[2].nPoint + bBossCheck3*g_SXBossBuff[3].nPoint +bBossCheck4*g_SXBossBuff[4].nPoint+bRandomCheck1*g_SXRandomImg[g_SXRandomIdxList[1]].nPoint+bRandomCheck2*g_SXRandomImg[g_SXRandomIdxList[2]].nPoint+bRandomCheck3*g_SXRandomImg[g_SXRandomIdxList[3]].nPoint+bRandomCheck4*g_SXRandomImg[g_SXRandomIdxList[4]].nPoint
	--PushDebugMessage("test vi tích phân  all=". . NBasePoint*modeUp. . "  ModeUp=". . ModeUp. . " NBasePoint". . NBasePoint)
	if bBossMode == 1 then
		ShaXing_BossChoice_AllNum:SetText(ScriptGlobal_Format("#{XSX_220705_241}",tostring(nBasePoint*modeUp)));
		ShaXing_BossChoice_AllNumFrame:SetProperty( "Image", "set:ShaXing1 image:ShaXing_TextBk1" )
	elseif bBossMode == 2 then
		ShaXing_BossChoice_AllNum:SetText(ScriptGlobal_Format("#{XSX_220705_242}",tostring(nBasePoint*modeUp)));
		ShaXing_BossChoice_AllNumFrame:SetProperty( "Image", "set:ShaXing1 image:ShaXing_TextBk2" )
	elseif bBossMode == 3 then
		ShaXing_BossChoice_AllNum:SetText(ScriptGlobal_Format("#{XSX_220705_243}",tostring(nBasePoint*modeUp)));
		ShaXing_BossChoice_AllNumFrame:SetProperty( "Image", "set:ShaXing1 image:ShaXing_TextBk3" )
	else
		ShaXing_BossChoice_AllNum:SetText(ScriptGlobal_Format("#{XSX_220705_241}",tostring(nBasePoint*modeUp)));
		ShaXing_BossChoice_AllNumFrame:SetProperty( "Image", "set:ShaXing1 image:ShaXing_TextBk1" )
	end
	ShaXing_BossChoice_AllNum:Show();
end

--=========================================================
--vÑt bö bän quan
--=========================================================
function ShaXing_BossChoice_GiveUp()

	--ðÕn cái l¥n thÑ hai xác nh§n
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GiveUpTheBoss" )
		Set_XSCRIPT_ScriptID( 893313)
		Set_XSCRIPT_Parameter( 0 ,g_ShaXing_targetId)
		Set_XSCRIPT_ParamCount( 1 )
	Send_XSCRIPT()
end

--=========================================================
--boss lña ch÷n xác nh§n
--=========================================================
function ShaXing_BossChoice_Confirm()
	--cái nút trÕng thái lña ch÷n
	local  bBossMode = 1
	for index=1,table.getn(g_ShaXing_BossChoice_BossModeList)  do
		local bBossCheck1 = g_ShaXing_BossChoice_BossModeList[index]:GetCheck();
		if bBossCheck1 > 0 then
			bBossMode = index
		end
	end
	
	local bBossCheck1 = g_SXBossCheck[1]
	local bBossCheck2 = g_SXBossCheck[2]
	local bBossCheck3 = g_SXBossCheck[3]
	local bBossCheck4 = g_SXBossCheck[4]
	local bRandomCheck1 = g_SXRandomCheck[1]
	local bRandomCheck2 = g_SXRandomCheck[2]
	local bRandomCheck3 = g_SXRandomCheck[3]
	local bRandomCheck4 = g_SXRandomCheck[4]	
	--PushDebugMessage("test bBossMode="..bBossMode.." Boss1="..bBossCheck1.." Boss2="..bBossCheck2.." Boss3="..bBossCheck3.." Boss4="..bBossCheck4.." Random1="..bRandomCheck1.." Random2="..bRandomCheck2.." Random3="..bRandomCheck3.." Random4="..bRandomCheck4)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "BossChoiceConfirm" )
		Set_XSCRIPT_ScriptID( 893311)	
		Set_XSCRIPT_Parameter( 0 ,g_ShaXing_targetId)
		Set_XSCRIPT_Parameter( 1 ,g_ShaXing_FenyeIdx)
		Set_XSCRIPT_Parameter( 2 ,bBossMode)
		Set_XSCRIPT_Parameter( 3 ,bBossCheck1)
		Set_XSCRIPT_Parameter( 4 ,bBossCheck2)
		Set_XSCRIPT_Parameter( 5 ,bBossCheck3)
		Set_XSCRIPT_Parameter( 6 ,bBossCheck4)
		Set_XSCRIPT_Parameter( 7 ,bRandomCheck1)
		Set_XSCRIPT_Parameter( 8 ,bRandomCheck2)
		Set_XSCRIPT_Parameter( 9 ,bRandomCheck3)
		Set_XSCRIPT_Parameter( 10 ,bRandomCheck4)
		Set_XSCRIPT_ParamCount( 11 )
	Send_XSCRIPT()
end


--=========================================================
--báo trß¾c m£t biên
--nBossIdx boss hß¾ng dçn tra cÑu
--nRandomListbän ki n½i sân nguyên t¯ li®t bi¬u  c¥n sách phân
--=========================================================
function ShaXing_BossChoice_JustShow(nSelectIdx,nBossIdx,nBossMode,nBossChoiceList,nRandomList,nRandomChoiceList,nBossAbandonList)
	if nSelectIdx < 1 or nSelectIdx > 4 then
		return
	end
	--ðµng bÑc tranh trùng trí
	KillTimer("ShaXing_BossChoice_CloseWindow()")
	--PushDebugMessage("test JustShow nSelectIdx="..nSelectIdx.." nBossIdx="..nBossIdx)
	--thiªt trí tham s¯
	g_ShaXing_FenyeIdx = nSelectIdx
	g_ShaXing_FenyeBossIdx = nBossIdx
	--PushDebugMessage("test  ShaXing_BossChoice_OpenFenye g_ShaXing_FenyeBossIdx="..g_ShaXing_FenyeBossIdx )
	--lña ch÷n trß¾c m£t boss phân trang  không th¬ ch÷n
	for index=1,table.getn(g_ShaXing_BossChoice_Fenye)  do
		if index == g_ShaXing_FenyeIdx then
			g_ShaXing_BossChoice_Fenye[index]:SetCheck(1);
		else
			g_ShaXing_BossChoice_Fenye[index]:SetCheck(0);
		end
		g_ShaXing_BossChoice_Fenye[index]:Disable();
	end
	
	--xác nh§n ki®n không th¬ ði¬m
	ShaXing_BossChoice_ActionFrame:Hide()
	ShaXing_BossChoice_ActionFrame2:Hide()
	--khó khån không th¬ ch÷n
	for index=1,table.getn(g_ShaXing_BossChoice_BossModeList)  do
		g_ShaXing_BossChoice_BossModeList[index]:Disable();
	end
	--thuµc tính không th¬ ch÷n
	for index=1,table.getn(g_ShaXing_BossChoice_BossCheckBtn)  do
		g_ShaXing_BossChoice_BossCheckBtn[index]:Disable();
	end
	--n½i sân nguyên t¯ không th¬ ch÷n
	for index=1,table.getn(g_ShaXing_BossChoice_RandomShowBtn)  do	
		g_ShaXing_BossChoice_RandomShowBtn[index]:Disable();
	end
	
	--boss vÑt bö tình hu¯ng
	--PushDebugMessage("test JustShow nBossAbandonList="..nBossAbandonList.." nSelectIdx="..nSelectIdx)
	g_SXBossAbandon[1] = math.mod(nBossAbandonList,10)
	g_SXBossAbandon[2] = math.floor(math.mod(nBossAbandonList,100)/10)  
	g_SXBossAbandon[3] = math.floor(math.mod(nBossAbandonList,1000)/100)  
	g_SXBossAbandon[4] = math.floor(math.mod(nBossAbandonList,10000)/1000) 
	
	--hay không thông quan d¤u hi®u
	for index=1,table.getn(g_ShaXing_BossChoice_FenyeAbandon)  do
		if index <  g_ShaXing_FenyeIdx then
			if g_SXBossAbandon[index] == 1 then
				g_ShaXing_BossChoice_FenyeOk[index]:Hide();
				g_ShaXing_BossChoice_FenyeAbandon[index]:Show();
			else
				g_ShaXing_BossChoice_FenyeOk[index]:Show();
				g_ShaXing_BossChoice_FenyeAbandon[index]:Hide();
			end
		else
			g_ShaXing_BossChoice_FenyeOk[index]:Hide();
			g_ShaXing_BossChoice_FenyeAbandon[index]:Hide();
		end	
	end
	
	--tri¬n lãm boss khó khån
	for index=1,table.getn(g_ShaXing_BossChoice_BossModeList)  do
		if index == nBossMode then
			g_ShaXing_BossChoice_BossModeList[index]:SetCheck(1);
		else
			g_ShaXing_BossChoice_BossModeList[index]:SetCheck(0);
		end
	end
	
	--PushDebugMessage("test  nBossMode="..nBossMode)
	ShaXing_BossChoiceFakeObject:SetProperty( "Image", g_SXBossImg[nBossIdx].nEasyImg )
	ShaXing_BossChoice_Num1:SetText(g_SXBossImg[nBossIdx].nEasyTips);
	if nBossMode == 2 then
		ShaXing_BossChoiceFakeObject:SetProperty( "Image", g_SXBossImg[nBossIdx].nNormalImg )
		ShaXing_BossChoice_Num1:SetText(g_SXBossImg[nBossIdx].nNormalTips);
	elseif nBossMode == 3 then
		ShaXing_BossChoiceFakeObject:SetProperty( "Image", g_SXBossImg[nBossIdx].nHardImg )
		ShaXing_BossChoice_Num1:SetText(g_SXBossImg[nBossIdx].nHardTips);
	end
	
	--boss thêm thành lña ch÷n
	--PushDebugMessage("test  nBossChoiceList="..nBossChoiceList)
	local g_BossChoiceList = {0,0,0,0}
	g_BossChoiceList[1] = math.mod(nBossChoiceList,10)
	g_BossChoiceList[2] = math.floor(math.mod(nBossChoiceList,100)/10)  
	g_BossChoiceList[3] = math.floor(math.mod(nBossChoiceList,1000)/100) - 1 --??????? 12
	g_BossChoiceList[4] = math.floor(math.mod(nBossChoiceList,10000)/1000) 
	for index=1,table.getn(g_ShaXing_BossChoice_BossCheckBtn)  do
		if g_BossChoiceList[index] > 0 then
			g_SXBossCheck[index] = 1
			g_ShaXing_BossChoice_BossCheckBtn[index]:SetCheck(1);
			g_ShaXing_BossChoice_BossCheckGrey[index]:Hide()
			g_ShaXing_BossChoice_BossCheckTxt[index]:SetText(g_SXBossBuff[index].nEnableTips);
		else
			g_SXBossCheck[index] = 0
			g_ShaXing_BossChoice_BossCheckBtn[index]:SetCheck(0);
			g_ShaXing_BossChoice_BossCheckGrey[index]:Show()
			g_ShaXing_BossChoice_BossCheckTxt[index]:SetText(g_SXBossBuff[index].nDisableTips);
		end
	end
	
	--n½i sân nguyên t¯ tin tÑc
	--PushDebugMessage("test JustShow nRandomList="..nRandomList)
	g_SXRandomIdxList[1] = math.mod(nRandomList,100)
	g_SXRandomIdxList[2] = math.floor(math.mod(nRandomList,10000)/100)  
	g_SXRandomIdxList[3] = math.floor(math.mod(nRandomList,1000000)/10000)  
	g_SXRandomIdxList[4] = math.floor(math.mod(nRandomList,100000000)/1000000) 
	--m¾i b¡t ð¥u hoá n½i sân nguyên t¯ bi¬u hi®n ð° tiêu
	for index=1,table.getn(g_ShaXing_BossChoice_RandomShowBtn)  do	
		local nCurRandomIdx = g_SXRandomIdxList[index]
		if nCurRandomIdx > 0 and nCurRandomIdx <= 5 then
			g_ShaXing_BossChoice_RandomShowImg[index]:SetProperty("Image",g_SXRandomImg[nCurRandomIdx].nImg);
			g_ShaXing_BossChoice_RandomShowBtn[index]:SetToolTip(GetDictionaryString(g_SXRandomImg[nCurRandomIdx].Tooltip));
		end
		g_ShaXing_BossChoice_RandomCheckPointTxt[index]:SetText(ScriptGlobal_Format("#{XSX_220705_255}",tostring(g_SXRandomImg[nCurRandomIdx].nPoint)));
		g_ShaXing_BossChoice_RandomCheckNameTxt[index]:SetText(g_SXRandomImg[nCurRandomIdx].nName);
	end
	--n½i sân nguyên t¯ lña ch÷n
	local g_RandomChoiceList = {0,0,0,0}
	--PushDebugMessage("test  g_RandomChoiceList="..nRandomChoiceList)
	g_RandomChoiceList[1] = math.mod(nRandomChoiceList,10)
	g_RandomChoiceList[2] = math.floor(math.mod(nRandomChoiceList,100)/10)  
	g_RandomChoiceList[3] = math.floor(math.mod(nRandomChoiceList,1000)/100)  
	g_RandomChoiceList[4] = math.floor(math.mod(nRandomChoiceList,10000)/1000) 
	for index=1,table.getn(g_ShaXing_BossChoice_RandomShowBtn)  do
		local nCurRandomIdx = g_SXRandomIdxList[index]
		if g_RandomChoiceList[index] > 0 then
			g_SXRandomCheck[index] = 1
			g_ShaXing_BossChoice_RandomShowBtn[index]:SetCheck(1);
			g_ShaXing_BossChoice_RandomCheckGrey[index]:Hide()
			g_ShaXing_BossChoice_RandomCheckPointTxt[index]:SetText(ScriptGlobal_Format("#{XSX_220705_254}",tostring(g_SXRandomImg[nCurRandomIdx].nPoint)));
		else
			g_SXRandomCheck[index] = 0
			g_ShaXing_BossChoice_RandomShowBtn[index]:SetCheck(0);
			g_ShaXing_BossChoice_RandomCheckGrey[index]:Show()
			g_ShaXing_BossChoice_RandomCheckPointTxt[index]:SetText(ScriptGlobal_Format("#{XSX_220705_255}",tostring(g_SXRandomImg[nCurRandomIdx].nPoint)));
		end
	end
	
	--mµt l¥n næa tính toán vi tích phân
	ShaXing_BossChoice_Point()
	--bi¬u hi®n
	ShaXing_BossChoice_ActionFrame:Hide()
	ShaXing_BossChoice_ActionFrame2:Show()

	--th§t th¶i trß¾c
	SetTimer("ShaXing_BossChoice","ShaXing_BossChoice_CloseWindow()", 1000);		--?????5?????
	g_ShaXing_CloseTick = 5
	ShaXing_BossChoice_ActionFrame2_Text:SetText(ScriptGlobal_Format("#{XSX_220705_361}",g_ShaXing_CloseTick));

	this:Show()
end


--================================================
-- th§t th¶i trß¾c m£t biên
--================================================
function ShaXing_BossChoice_CloseWindow()
	KillTimer("ShaXing_BossChoice_CloseWindow()")
	g_ShaXing_CloseTick = g_ShaXing_CloseTick - 1
	ShaXing_BossChoice_ActionFrame2_Text:SetText(ScriptGlobal_Format("#{XSX_220705_361}",g_ShaXing_CloseTick));
	--PushDebugMessage("test  ShaXing_BossChoice_CloseWindow  g_ShaXing_CloseTick="..g_ShaXing_CloseTick)
	if g_ShaXing_CloseTick > 0 then
		SetTimer("ShaXing_BossChoice","ShaXing_BossChoice_CloseWindow()", 1000)
	else
		--ðóng cØa m£t biên
		ShaXing_BossChoice_OnClose()
	end
end


--=========================================================
--các loÕi thuyªt minh
--=========================================================
function ShaXing_BossChoice_Help2Clicked()
	PushEvent("QUEST_HELPINFO", "#{XSX_220705_229}")
end

function ShaXing_BossChoice_Help3Clicked()
	PushEvent("QUEST_HELPINFO", "#{XSX_220705_245}")
end

function ShaXing_BossChoice_Help4Clicked()
	PushEvent("QUEST_HELPINFO", "#{XSX_220705_261}")
end

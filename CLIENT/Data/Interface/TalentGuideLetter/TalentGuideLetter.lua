local g_Frame_UnifiedPosition
local MP_SHAOLIN  = 0
local MP_MINGJIAO = 1
local MP_GAIBANG  = 2
local MP_WUDANG   = 3
local MP_EMEI     = 4
local MP_XINGSU   = 5
local MP_DALI     = 6
local MP_TIANSHAN = 7
local MP_XIAOYAO  = 8
local MP_COUNT    = 9  --?????????????????????????????????????????????
local MP_MANTUO = 10

local g_NPC = {
	[MP_SHAOLIN] = {sceneId=9, name={[1]="Huy«n duy®t",[2]="Huy«n li",}, pos = {[1] = {132, 142}, [2] = {73, 149}}},
	[MP_MINGJIAO] = {sceneId=11, name={ [1]="MÕc tß v«",[2]="Lâm di®m",}, pos = {[1] = {50, 119}, [2] = {131, 138}}},
	[MP_GAIBANG] = {sceneId=10, name={[1]="Ð² ít khang",[2]="Lµ lão ÐÕi",}, pos = {[1] = {129, 112}, [2] = {55, 135}}},
	[MP_WUDANG] = {sceneId=12, name={[1]="Bích LÕc tän ngß¶i", [2]="Trøc lãng tän ngß¶i"}, pos = {[1] = {49, 181}, [2] = {46, 130}}},
	[MP_EMEI] = {sceneId=15, name={[1]="Làng xóm hoa", [2]="Tô qua"}, pos = {[1] = {157, 125}, [2] = {131, 100}}},
	[MP_XINGSU] = {sceneId=16, name={[1]="Khao lai tØ", [2]="Liên chu tØ"}, pos = {[1] = {64, 144}, [2] = {70, 111}}},
	[MP_DALI] = {sceneId=13, name={[1]="Bän hï", [2]="Bän nhiên"}, pos = {[1] = {58, 110}, [2] = {38, 109}}},
	[MP_TIANSHAN] = {sceneId=17, name={[1]="Ngô dày ð£c", [2]="Ngô di¬u di¬u"}, pos = {[1] = {47, 102}, [2] = {53, 118}}},
	[MP_XIAOYAO] = {sceneId=14, name={[1]="Ngäi lÕnh hà", [2]="T¥n yên la"}, pos = {[1] = {110, 151}, [2] = {95, 127}}},
	[MP_MANTUO] = {sceneId=592, name={[1]="Kê linh phong", [2]="Kê phù quang"}, pos = {[1] = {185, 142}, [2] = {183, 132}}}, --??2022
}

local g_FenYe = 0
local g_IsShow = 0
--=========
-- PreLoad()
--=========
function TalentGuideLetter_PreLoad()

	this:RegisterEvent("UI_COMMAND",true)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--???????
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("ADJEST_UI_POS",false)

end

--=========
-- OnLoad()
--=========
function TalentGuideLetter_OnLoad()

	g_Frame_UnifiedPosition = TalentGuideLetter_Frame:GetProperty("UnifiedPosition")
	
end

--=========
-- Event
--=========
function TalentGuideLetter_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 89121801 then
		g_IsShow = 1
		local param = Get_XParam_INT(0)
		if param == 1 then
			--Tá Khai m£t biên
			TalentGuideLetter_ShowFrame(1)
			TalentGuideLetter_Btn2:SetProperty("Disabled", "True");  
			this:Show()
		elseif param == 2 then
			--tñ ðµng tìm ðß¶ng: Tìm npc
			TalentGuideLetter_GoToFindNpc()
		elseif param == 3 then
			--ðóng cØa m£t biên
			TalentGuideLetter_OnHiden()
		end
		

	elseif event == "UI_COMMAND" and tonumber(arg0) == 89324201 then
		local param = Get_XParam_INT(0)
		g_IsShow = 0
		if param == 1 then
			--Tá Khai m£t biên
			TalentGuideLetter_ShowFrame(2)
			TalentGuideLetter_Btn2:SetProperty("Disabled", "False");  
			this:Show()
		elseif param == 2 then
			--tñ ðµng tìm ðß¶ng: Tìm npc
			TalentGuideLetter_GoToFindNpc()
		elseif param == 3 then
			--ðóng cØa m£t biên
			TalentGuideLetter_OnHiden()
		end

	elseif event == "HIDE_ON_SCENE_TRANSED" then

		TalentGuideLetter_OnHiden()

	elseif event == "VIEW_RESOLUTION_CHANGED" then

		TalentGuideLetter_ResetPos()

	elseif event == "ADJEST_UI_POS" then

		TalentGuideLetter_ResetPos()
	
	end

end

function TalentGuideLetter_ShowFrame(idx)
	g_FenYe = idx
	if g_FenYe == 1 then
		TalentGuideLetter_Btn1:SetCheck(1)
		TalentGuideLetter_Btn2:SetCheck(0)
		
		TalentGuideLetter_background1:Show()
		TalentGuideLetter_background2:Hide()
		TalentGuideLetter_QianWang:Show()
		if g_IsShow == 1 then
			TalentGuideLetter_QianWang:Show()
			TalentGuideLetter_QianWang:SetToolTip("#{WDEC_220425_11}")
			TalentGuideLetter_background1_1:SetProperty("Image","set:ZLLetter8 image:ZLLetter_xiuxing")
		else
			TalentGuideLetter_background1_1:SetProperty("Image","set:ZLLetter10 image:ZLLetter_lilian2")
			TalentGuideLetter_QianWang:Hide()
		end
	else
		TalentGuideLetter_Btn1:SetCheck(0)
		TalentGuideLetter_Btn2:SetCheck(1)
		
		TalentGuideLetter_background1:Hide()
		TalentGuideLetter_background2:Show()
		TalentGuideLetter_QianWang:Show()
		TalentGuideLetter_QianWang:SetToolTip("#{WDEC_220425_15}")
	end
end

function TalentGuideLetter_OnFenYeClicked(idx)
	
	TalentGuideLetter_ShowFrame(idx)
end

--ði¬m ðánh: Ði trß¾c serverphán ðoán, hay không có th¬ tìm ðß¶ng tìm npc
function TalentGuideLetter_Clicked()
	if g_FenYe == 1 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("GotoFindNpc");
			Set_XSCRIPT_ScriptID(891218);
		    --Set_XSCRIPT_Parameter(0, 2);
			Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
	else
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("OnAccept");
			Set_XSCRIPT_ScriptID(893242);
			Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
	end
	TalentGuideLetter_OnHiden()
end

--hß·ng Ñng: Thông qua serverphán ðoán, có th¬ tìm ðß¶ng tìm npc
function TalentGuideLetter_GoToFindNpc()

	if g_FenYe == 1 then
		AutoRuntoTargetExWithName(160, 157, 2, "Tri®u Thiên Sß")
	else
		local selfMP = Get_XParam_INT(1)
		local selfLP = Get_XParam_INT(2)
		AutoRuntoTargetExWithName(g_NPC[selfMP].pos[selfLP][1], g_NPC[selfMP].pos[selfLP][2], g_NPC[selfMP].sceneId, g_NPC[selfMP].name[selfLP])
	end
	TalentGuideLetter_OnHiden()
end

--ði«u chïnh: M£t biên v¸ trí
function TalentGuideLetter_ResetPos()

	TalentGuideLetter_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)

end

--ðóng cØa: M£t biên
function TalentGuideLetter_OnHiden()
	g_IsShow = 0
	this:Hide()
end
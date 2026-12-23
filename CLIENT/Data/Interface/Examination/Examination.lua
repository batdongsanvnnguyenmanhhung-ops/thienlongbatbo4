local Current = -1;
local Question = 0;
local Question_Sequence = 0;
local Examination_Buttons = {}
local Button_Answer = {}
local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;
local g_Object = -1;
local HaveClicked = 0

local g_Examination_Frame_UnifiedPosition;

function Examination_PreLoad()
	this:RegisterEvent("UI_COMMAND");	
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function Examination_OnLoad()
	Examination_Buttons[1] = Examination_Button_1;
	Examination_Buttons[2] = Examination_Button_2;
	Examination_Buttons[3] = Examination_Button_3;
	Examination_Buttons[4] = Examination_Button_4;
	Examination_Buttons[5] = Examination_Button_5;

	g_Examination_Frame_UnifiedPosition=Examination_Frame:GetProperty("UnifiedPosition");
end

function Examination_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 28) then
			Examination_OnShown();
	elseif ( event == "OBJECT_CARED_EVENT" ) then
		
		if(tonumber(arg0) ~= objCared) then
			return
		end
		
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			
			--hüy bö quan tâm
			Examination_Cancel_Clicked()
		end
		
	elseif (event == "ADJEST_UI_POS" ) then
		Examination_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Examination_Frame_On_ResetPos()
		
	end
end

function Examination_OnShown()
	--Examination_StopWatch : Hide()
	local UI_ID = Get_XParam_INT(0);
	local need_money = Get_XParam_INT(2);

	if UI_ID == 1 then

			Examination_Text : SetText("#r  Nhß thª nào? Mu¯n t¾i tham gia khoa cØ cuµc thi nha? TÕi ðây cái dùng võ là vi®c chính niên kï ðÕi, chúng ta vån nhân ngày không t¯t qua nha ······quên ði, không nói này ðó, tham gia khoa cØ phäi giao #{_EXCHG"..need_money.."}phí báo danh.");
			Examination_Button_1 : Show();
			Examination_Button_1 : SetText("Ðßþc r°i, n½i này là phí báo danh.")
			Examination_Button_2 : Show();
			Examination_Button_2 : SetText("Ngã còn mu¯n nghî mu¯n ······")
			Examination_Button_3 : Hide();
			Examination_Button_4 : Hide();
			Examination_Button_5 : Hide();
			
			--Examination_StopWatch : Hide()
			Examination_NPCName_Text : Hide()
			Examination_Type_Text : Hide()
			Examination_Number_Text : Hide()
			Examination_Fault_Text : Hide()
			
			Examination_Pageheader : SetText("#gFF0FA0khoa cØ cuµc thi "..Get_XParam_STR(0));
			
			local xx = Get_XParam_INT(1);
			objCared = DataPool : GetNPCIDByServerID(xx);
			if objCared == -1 then
					PushDebugMessage("Servers¯ li®u v¤n ð«!");
					return;
			end
			BeginCareObject_Examination(objCared)
			
			Current = UI_ID;
			this:Show();
	elseif UI_ID == 2 then

			Question = Get_XParam_INT(2)
			Question_Sequence = Get_XParam_INT(1)

			local NPCName =	Target:GetDialogNpcName();
			Examination_NPCName_Text: SetText(NPCName.."(cµng 10 ð«)")
			Examination_NPCName_Text:Show()
			Examination_Pageheader : SetText("#gFF0FA0khoa cØ cuµc thi");
			Examination_Pageheader : Show()
			Examination_Text : SetText("" .. Get_XParam_STR(0) .. "#rChï có mµt ðáp án chính xác, hãy suy nghî kÛ trß¾c khi ch÷n");
			Examination_Text : Show();
			Examination_Type_Text : SetText("LoÕi hình: "..Get_XParam_STR(7))
			Examination_Type_Text : Show();
			Examination_Number_Text : SetText("Câu "..Question_Sequence.."Ð«")
			Examination_Number_Text : Show();
			--Examination_StopWatch : SetProperty("Timer","30");
			--Examination_StopWatch : Show();
			Examination_Fault_Text : SetText("Còn th×a ðáp sai s¯ l¥n      "..Get_XParam_INT(10))
			Examination_Fault_Text : Show()
											
			for i=1,3 do
				local str_temp = Get_XParam_STR(i);
				local answer_position = Get_XParam_INT(2+i)
				if  str_temp~= "#" and str_temp~="" then
					Examination_Buttons[answer_position+1] : Show();
					Examination_Buttons[answer_position+1] : SetText(str_temp)
					Button_Answer[answer_position+1] = i;
				end
			end

			if Get_XParam_INT(11) == 0 then			
				Examination_Buttons[4] : Show();
				Examination_Buttons[4] : SetText("#cFFCC99h¯i lµ giám khäo")
			else
				Examination_Buttons[4] : Hide();
			end

			if Get_XParam_INT(12) == 0 then	
				Examination_Buttons[5] : Show();
				Examination_Buttons[5] : SetText("#cFFCC99dùng cüa ta công phu nói chuy®n")
			else
				Examination_Buttons[5] : Hide();
			end
			HaveClicked = 0
			
			local xx = Get_XParam_INT(13);
			objCared = DataPool : GetNPCIDByServerID(xx);
			if objCared == -1 then
					return;
			end
			BeginCareObject_Examination(objCared)
			Current = UI_ID;
			this:Show();
	elseif UI_ID == 3 then

			Examination_Pageheader : SetText("#gFF0FA0khoa cØ cuµc thi");
			Examination_Text : SetText("Th§t ðáng tiªc, câu trä l¶i cüa các hÕ ðã sai. Thôi ð×ng nän lòng, c¯ g¡ng l¥n sau nhé");
			Question_Sequence = 0;
			Examination_Button_1 : Show();
			Examination_Button_1 : SetText("B¡t ð¥u lÕi");
			Examination_Button_2 : Hide();
			Examination_Button_3 : Hide();
			Examination_Button_4 : Hide();
			Examination_Button_5 : Hide();
			
			--Examination_StopWatch : Hide()
			Examination_NPCName_Text : Hide()
			Examination_Type_Text : Hide()
			Examination_Number_Text : Hide()
			Examination_Fault_Text : Hide()
			
			Current = UI_ID;
			this:Show();
		elseif UI_ID == 4 then

			Examination_Pageheader : SetText("#gFF0FA0khoa cØ cuµc thi");
			Examination_Text : SetText("Chúc m×ng các hÕ trä l¶i ðúng t¤t cä các câu höi!#rL¥n sau ð×ng quên nh¾ tiªp tøc tham gia ^_^");
			Examination_Button_2 : SetText("TÕm bi®t")
			Examination_Button_2 : Show();
			Examination_Button_1 : Hide();
			Examination_Button_3 : Hide();
			Examination_Button_4 : Hide();
			Examination_Button_5 : Hide();
			
			--Examination_StopWatch : Hide()
			Examination_NPCName_Text : Hide()
			Examination_Type_Text : Hide()
			Examination_Number_Text : Hide()
			Examination_Fault_Text : Hide()
			
			Current = UI_ID;
			this:Show();
	end
	Examination_Time_Text : Show();			
	Examination_Time_Text : SetProperty("Timer","1");
	Examination_Button_1:Disable()
	Examination_Button_2:Disable()
	Examination_Button_3:Disable()
end

function Examination_Button_Clicked(nAnswerNumber)

	if nAnswerNumber == 1 and Current == 1 then
		Question_Sequence = 0
		Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("AskQuestion");
				Set_XSCRIPT_ScriptID(801016);
				Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
		return
	end
	
	if nAnswerNumber == 2 and Current == 1 then
		this : Hide()
		return
	end

	if nAnswerNumber == 1 and Current == 3 then
		Question_Sequence = 0
		Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("AskQuestion");
				Set_XSCRIPT_ScriptID(801016);
				Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
		return
	end

	if nAnswerNumber == 2 and Current == 4 then
		Examination_Cancel_Clicked();
		return;
	end
	
	if Question > 0 then
		if nAnswerNumber > 0 and nAnswerNumber < 4 then
			if HaveClicked == 1 then
				return
			end
			HaveClicked = 1
			Examination_Button_1 : Hide();
			Examination_Button_2 : Hide();
			Examination_Button_3 : Hide();
			Examination_Button_4 : Hide();
			Examination_Button_5 : Hide();
			
			--Examination_StopWatch : Hide()
			Examination_NPCName_Text : Hide()
			Examination_Type_Text : Hide()
			Examination_Number_Text : Hide()
			Examination_Fault_Text : Hide()
			
			Clear_XSCRIPT();
					Set_XSCRIPT_Function_Name("AnswerQuestion");
					Set_XSCRIPT_ScriptID(801016);
					Set_XSCRIPT_Parameter(0,Question);
					Set_XSCRIPT_Parameter(1,Button_Answer[nAnswerNumber]);
					Set_XSCRIPT_ParamCount(2);
			Send_XSCRIPT();
			return
		elseif nAnswerNumber == 4 then
			Clear_XSCRIPT();
					Set_XSCRIPT_Function_Name("OnBribe");
					Set_XSCRIPT_ScriptID(801016);
					Set_XSCRIPT_Parameter(0,Question);
					Set_XSCRIPT_ParamCount(1);
			Send_XSCRIPT();
			return
		elseif nAnswerNumber == 5 then
			Clear_XSCRIPT();
					Set_XSCRIPT_Function_Name("OnDefaultEvent");
					Set_XSCRIPT_ScriptID(801018);
					Set_XSCRIPT_ParamCount(0);
			Send_XSCRIPT();
			StopCareObject_Examination(objCared)
			this:Hide();
			return
		end
	end

end

function Examination_Cancel_Clicked()

	if Current == 4 and Question > 0 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("OnOverTime");
			Set_XSCRIPT_ScriptID(801016);
			Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
	end
	
	StopCareObject_Examination(objCared)
	this:Hide();
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject_Examination(objCaredId)
	g_Object = objCaredId;
	this:CareObject(g_Object, 1, "Examination");
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_Examination(objCaredId)
	this:CareObject(objCaredId, 0, "Examination");
	g_Object = -1;

end

--nh¾ khi ðªn 0 sau
function Examination_OverTime()
--	Clear_XSCRIPT();
--			Set_XSCRIPT_Function_Name("OnOverTime");
--			Set_XSCRIPT_ScriptID(801016);
--			Set_XSCRIPT_ParamCount(0);
--	Send_XSCRIPT();
end

--nh¾ khi ðªn 0 sau
function Examination_TimeOut()
		Examination_Button_1:Enable()
		Examination_Button_2:Enable()
		Examination_Button_3:Enable()
		--this:Hide();
end

function Examination_Frame_On_ResetPos()
  Examination_Frame:SetProperty("UnifiedPosition", g_Examination_Frame_UnifiedPosition);
end
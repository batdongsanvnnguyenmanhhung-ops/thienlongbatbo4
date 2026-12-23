--gmbên trong công cø ð® nh¸ bµ v2. 0 tuyªt vû biên soÕn
--tuyªt vû chª tác hòm thß: Hnxq@foxmail. Com 2022-05-26

local g_GameTools2_Frame_UnifiedPosition;
local TargetID
function GameTools2_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("UPDATE_NOTIFY");
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED" ); -- ????
	this:RegisterEvent("MAINTARGET_CHANGED")
end

function GameTools2_OnLoad()
	g_GameTools2_Frame_UnifiedPosition=GameTools2_Frame:GetProperty("UnifiedPosition");
end

function GameTools2_OnEvent(event)
	if(event == "UI_COMMAND" and arg0 == "202004272") then
		GameTools2_FenYe2:SetCheck(1)
		this:Show();
	elseif ( event == "MAINTARGET_CHANGED" ) then
		TargetID = tonumber(arg0)
	elseif (event == "ADJEST_UI_POS" ) then
		GameTools2_Frame_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		GameTools2_Frame_On_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED" ) then
        this:Hide()	
	end
end

--nguyên bäo
function GameTools2_BOSS(index)
    local nID 		= GameTools2_BOSS1Edix:GetText() --??ID
	local nBAI		= GameTools2_BOSS2Edix:GetText() --??AI
	local nEAI 		= GameTools2_BOSS3Edix:GetText() --??AI
	local nScriptID = GameTools2_BOSS4Edix:GetText() --??
	if nID == nil then 
		PushDebugMessage("Xin ðßa vào chính xác ðích quái v§t id!")
	end
	if nBAI == nil then
		nBAI = 0
	end
	if nEAI == nil then
		nEAI = 0
	end
	if nScriptID == nil then
		nScriptID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,25); 
		Set_XSCRIPT_Parameter(1,tonumber(index));
		Set_XSCRIPT_Parameter(2,tonumber(nID)); 
		Set_XSCRIPT_Parameter(3,tonumber(nBAI));
		Set_XSCRIPT_Parameter(4,tonumber(nEAI));
		Set_XSCRIPT_Parameter(5,tonumber(nScriptID));
		Set_XSCRIPT_ParamCount(6);
    Send_XSCRIPT();	
end



--võ h÷c tâm ð¡c
function GameTools2_XinDe(index) 
    local nNum = GameTools2_XinDeEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,28);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end



--khª linh giá tr¸
function GameTools2_QiLing(index) 
    local nNum = GameTools2_QiLingEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,30);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--công huân giá tr¸
function GameTools2_GongXun(index) 
    local nNum = GameTools2_GongXunEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,31);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--chém giªt møc tiêu
function GameTools2_ZhanSha(index) 
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,32);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,0);
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--tu¥n tra cùng thiªt trí getmissiondatagiá tr¸ [tång thêm th¶i gian: 2022-7-19 23: 49: 00 xuewu-qq784055837]
function GameTools2_GetMissionData(index) 
	local nNum = GameTools2_GetMissionDataEdix:GetText() --????
	local SetValue = GameTools2_GetMissionData2Edix:GetText() --???????
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
--con bi¬u hi®n hµ khách quä nhiên giá tr¸(ð£c thù tác døng) phía trß¾c ðßa vào 99999, m£t sau ðßa vào các hÕ phäi tu¥n tra ðích hµ khách quä nhiên giá tr¸ là có th¬ bi¬u hi®n.
	if nNum == 99999 and SetValue ~= nil  then 
		DataValue = DataPool:GetPlayerMission_DataRound(tonumber(SetValue))
		PushDebugMessage("Datapool: Getplayermission_dataround hµ khách ðoan giá tr¸: "..DataValue)
	end
	
	if  index == 1 and nNum == nil then
		PushDebugMessage("Xin ði«n c¥n tu¥n tra ðích lßþng biªn ð±i id.")
	end
	if  index == 1 then
		SetValue = 0
	end
	
	if	index == 2 and SetValue == nil and nNum == nil then
		PushDebugMessage("Ngß¶i thÑ nh¤t cùng ngß¶i thÑ hai biên t§p khuông nµi dung vi không, xin ði«n ð¥y ðü sau m¾i có th¬ sØa chæa nga!")
		return
	elseif index == 2 and SetValue == nil then
		PushDebugMessage("Xin ðßa vào mu¯n sØa chæa giá tr¸, ngß¶i thÑ hai biên t§p khuông nµi dung vi không!")
		return
	elseif index == 2 and nNum == nil then
		PushDebugMessage("Xin ðßa vào phäi sØa chæa ðích lßþng biªn ð±i id, ngß¶i thÑ nh¤t biên t§p khuông nµi dung vi không!")
		return
	end
	if TargetID == nil then
		if index == 1 then 
			PushDebugMessage("Xin trß¾c lña ch÷n møc tiêu hình cái ð¥u, m¾i có th¬ tu¥n tra møc tiêu ngß¶i ch½i ðích getmissiondatagiá tr¸!")
		elseif index == 2 then 
			PushDebugMessage("Xin trß¾c lña ch÷n møc tiêu hình cái ð¥u, m¾i có th¬ thiªt trí møc tiêu ngß¶i ch½i ðích getmissiondatagiá tr¸!")
		end
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,33);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_Parameter(4,tonumber(SetValue)); --?????
		Set_XSCRIPT_ParamCount(5);
    Send_XSCRIPT();	
end

--tu¥n tra cùng thiªt trí getmissiondataexgiá tr¸ [tång thêm th¶i gian: 2022-7-19 23: 49: 00 xuewu-qq784055837]
function GameTools2_GetMissionDataEx(index) 
	local nNum = GameTools2_GetMissionDataExEdix:GetText() --????
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	local SetValue = GameTools2_GetMissionDataEx2Edix:GetText() --???????
	if  index == 1 then
		SetValue = 0
	end
	
	if  index == 1 and nNum == nil then
		PushDebugMessage("Xin ði«n c¥n tu¥n tra ðích lßþng biªn ð±i id.")
		return
	end
	if  index == 2 and SetValue == nil and nNum == nil then
		PushDebugMessage("Ngß¶i thÑ nh¤t cùng ngß¶i thÑ hai biên t§p khuông nµi dung vi không, xin ði«n ð¥y ðü sau m¾i có th¬ sØa chæa nga!")
		return
	elseif index == 2 and SetValue == nil then
		PushDebugMessage("Xin ðßa vào mu¯n sØa chæa giá tr¸, ngß¶i thÑ hai biên t§p khuông nµi dung vi không!")
		return
	elseif index == 2 and nNum == nil then
		PushDebugMessage("Xin ðßa vào phäi sØa chæa ðích lßþng biªn ð±i id, ngß¶i thÑ nh¤t biên t§p khuông nµi dung vi không!")
		return
	end	

	if TargetID == nil then
		if index == 1 then 
			PushDebugMessage("Xin trß¾c lña ch÷n møc tiêu hình cái ð¥u, m¾i có th¬ tu¥n tra møc tiêu ngß¶i ch½i ðích getmissiondataexgiá tr¸!")
		elseif index == 2 then 
			PushDebugMessage("Xin trß¾c lña ch÷n møc tiêu hình cái ð¥u, m¾i có th¬ thiªt trí møc tiêu ngß¶i ch½i ðích getmissiondataexgiá tr¸!")
		end
		TargetID = 0
	end
	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,34);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_Parameter(4,tonumber(SetValue)); --?????
		Set_XSCRIPT_ParamCount(5);
    Send_XSCRIPT();	
end

--tu¥n tra cùng thiªt trí getmissionflaggiá tr¸ [tång thêm th¶i gian: 2022-7-20 15: 43: 08 xuewu]
function GameTools2_GetMissionFlag(index) 
	local nNum = GameTools2_GetMissionFlagEdix:GetText() --????
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	local SetValue = GameTools2_GetMissionFlag2Edix:GetText() --???????

	if  index == 1 then
		SetValue = 0
	end
	
	if  SetValue ~= 1 and SetValue ~= 0 then
		PushDebugMessage("Thiªt trí giá tr¸ chï có th¬ là 0ho£c là 1.")
		return
	end
	
	if  index == 1 and nNum == nil then
		PushDebugMessage("Xin ði«n c¥n tu¥n tra ðích lßþng biªn ð±i id.")
		return
	end
	if  index == 2 and SetValue == nil and nNum == nil then
		PushDebugMessage("Ngß¶i thÑ nh¤t cùng ngß¶i thÑ hai biên t§p khuông nµi dung vi không, xin ði«n ð¥y ðü sau m¾i có th¬ sØa chæa nga!")
		return
	elseif index == 2 and SetValue == nil then
		PushDebugMessage("Xin ðßa vào mu¯n sØa chæa giá tr¸, ngß¶i thÑ hai biên t§p khuông nµi dung vi không!")
		return
	elseif index == 2 and nNum == nil then
		PushDebugMessage("Xin ðßa vào phäi sØa chæa ðích lßþng biªn ð±i id, ngß¶i thÑ nh¤t biên t§p khuông nµi dung vi không!")
		return
	end	

	if TargetID == nil then
		if index == 1 then 
			PushDebugMessage("Xin trß¾c lña ch÷n møc tiêu hình cái ð¥u, m¾i có th¬ tu¥n tra møc tiêu ngß¶i ch½i ðích getmissionflaggiá tr¸!")
		elseif index == 2 then 
			PushDebugMessage("Xin trß¾c lña ch÷n møc tiêu hình cái ð¥u, m¾i có th¬ thiªt trí møc tiêu ngß¶i ch½i ðích getmissionflaggiá tr¸!")
		end
		TargetID = 0
	end
	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,35);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_Parameter(4,tonumber(SetValue)); --?????
		Set_XSCRIPT_ParamCount(5);
    Send_XSCRIPT();	
end

--tu¥n tra cùng thiªt trí luafngetworldglobaldatagiá tr¸ [tång thêm th¶i gian: 2022-7-20 15: 43: 08 xuewu]
function GameTools2_GetWorldGlobalData(index) 
	local nNum = GameTools2_GetWorldGlobalDataEdix:GetText() --????
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	local SetValue = GameTools2_GetWorldGlobalData2Edix:GetText() --???????
	if  index == 1 then
		SetValue = 0
	end
	if  index == 1 and nNum == nil then
		PushDebugMessage("Xin ði«n c¥n tu¥n tra ðích lßþng biªn ð±i id.")
		return
	end
	if  index == 2 and SetValue == nil and nNum == nil then
		PushDebugMessage("Ngß¶i thÑ nh¤t cùng ngß¶i thÑ hai biên t§p khuông nµi dung vi không, xin ði«n ð¥y ðü sau m¾i có th¬ sØa chæa nga!")
		return
	elseif index == 2 and SetValue == nil then
		PushDebugMessage("Xin ðßa vào mu¯n sØa chæa giá tr¸, ngß¶i thÑ hai biên t§p khuông nµi dung vi không!")
		return
	elseif index == 2 and nNum == nil then
		PushDebugMessage("Xin ðßa vào phäi sØa chæa ðích lßþng biªn ð±i id, ngß¶i thÑ nh¤t biên t§p khuông nµi dung vi không!")
		return
	end	
	if TargetID == nil then
		if index == 1 then 
			PushDebugMessage("Xin trß¾c lña ch÷n møc tiêu hình cái ð¥u, m¾i có th¬ tu¥n tra møc tiêu ngß¶i ch½i ðích getworldglobaldatagiá tr¸!")
		elseif index == 2 then 
			PushDebugMessage("Xin trß¾c lña ch÷n møc tiêu hình cái ð¥u, m¾i có th¬ thiªt trí møc tiêu ngß¶i ch½i ðích getworldglobaldatagiá tr¸!")
		end
		TargetID = 0
	end
	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,36);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_Parameter(4,tonumber(SetValue)); --?????
		Set_XSCRIPT_ParamCount(5);
    Send_XSCRIPT();	
end



--võ ý c¤p b§c
function GameTools2_WuYiLevel(index)
    local nNum = GameTools2_WuYiLevelEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,38);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--võ ý giªt quái
function GameTools2_WuYiShaGuai(index)
    local nNum = GameTools2_WuYiShaGuaiEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,39);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--võ ý song l¥n
function GameTools2_WuYiSB(index)
    local nNum = GameTools2_WuYiSBEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,40);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--b°i nguyên ði¬m
function GameTools2_WuYiPY(index)
    local nNum = GameTools2_WuYiPYEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,41);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--th¥n ðïnh dßþc tr¥n
function GameTools2_ZiNvLevel(index)
    local nNum = GameTools2_ZiNvLevelEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,42);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--ðÑa con kinh nghi®m
function GameTools2_ZiNvJY(index)
    local nNum = GameTools2_ZiNvJYEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,43);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--th¥n công giá tr¸
function GameTools2_CZD(index)
    local nNum = GameTools2_CZDEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,44);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end



function GameTools2_Frame_On_ResetPos()
	GameTools2_Frame:SetProperty("UnifiedPosition", g_GameTools2_Frame_UnifiedPosition);
end

--tabm£t biên c¡t
function GameTools2_ChangeTabIndex( nIndex )
 local nUI = 0
	if 1 == nIndex then
		nUI = 20200427
	elseif 2 == nIndex then
		return
		-- nUI = 202004272
	elseif 3 == nIndex then
		nUI = 202004273
	elseif 4 == nIndex then
		nUI = 202004274
	elseif 5 == nIndex then
		nUI = 202004275
	elseif 6 == nIndex then
		nUI = 202004276
	elseif 7 == nIndex then
		nUI = 316022021
	end
	if nUI ~= 0 then
		PushEvent("UI_COMMAND", nUI)
		this:Hide();
	end
end

--tu¥n tra cùng thiªt trí getmissionflagexgiá tr¸
function GameTools2_GetMissionFlagEx(index) 
	local nNum = GameTools2_GetMissionFlagExEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	local SetValue = GameTools2_GetMissionFlagEx2Edix:GetText()
	if  index == 1 then
		SetValue = 0
	end
	if  index == 2 and SetValue ~= "1" and SetValue ~= "0" then
		PushDebugMessage("Thiªt trí giá tr¸ chï có th¬ là 0ho£c là 1.")
		return
	end
	if  index == 2 and (SetValue == nil or SetValue == "") then
		PushDebugMessage("Xin ðßa vào mu¯n sØa chæa giá tr¸, ngß¶i thÑ hai biên t§p khuông nµi dung vi không!")
		return
	end
	if TargetID == nil then
		if index == 1 then 
			PushDebugMessage("Xin trß¾c lña ch÷n møc tiêu hình cái ð¥u, m¾i có th¬ tu¥n tra møc tiêu ngß¶i ch½i ðích getmissionflagexgiá tr¸!")
		elseif index == 2 then 
			PushDebugMessage("Xin trß¾c lña ch÷n møc tiêu hình cái ð¥u, m¾i có th¬ thiªt trí møc tiêu ngß¶i ch½i ðích getmissionflagexgiá tr¸!")
		end
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,46);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_Parameter(4,tonumber(SetValue));
		Set_XSCRIPT_ParamCount(5);
    Send_XSCRIPT();	
end

--gæi ði thông cáo
function GameTools2_GongGao()
	local msg = GameTools2_GongGaoEdix:GetText()
	if msg == nil or msg == "" then
		PushDebugMessage("Xin ðßa vào thông cáo nµi dung!")
		return
	end
	-- Clear_XSCRIPT();
		-- Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		-- Set_XSCRIPT_ScriptID(666666);
		-- Set_XSCRIPT_Parameter(0,47);
		-- Set_XSCRIPT_Parameter(1,1);
		-- Set_XSCRIPT_Parameter(2,0);
		-- Set_XSCRIPT_Parameter(3,0);
		-- Set_XSCRIPT_ParamCount(4);
		-- Set_XSCRIPT_String(0,msg);
    -- Send_XSCRIPT();	
	
	local text = GameTools2_GongGaoEdix:GetText()
	Talk:SendChatMessage("near", 
		string.format("&SYSDATA&,%s,%s,%s",
			("666666"),
			("AddGlobalCountNews"),
			(text)
			)
		);
		
end


--giäi tán bang hµi(ðßa vào guildid)
function GameTools2_DisbandGuild()
	local nGuildID = GameTools2_DisbandGuildEdix:GetText()
	if nGuildID == nil or nGuildID == "" then
		PushDebugMessage("Xin ðßa vào phäi giäi tán ðích bang hµi id!")
		return
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeTwo");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,48);
		Set_XSCRIPT_Parameter(1,1);
		Set_XSCRIPT_Parameter(2,tonumber(nGuildID));
		Set_XSCRIPT_Parameter(3,0);
		Set_XSCRIPT_ParamCount(4);
	Send_XSCRIPT();
end

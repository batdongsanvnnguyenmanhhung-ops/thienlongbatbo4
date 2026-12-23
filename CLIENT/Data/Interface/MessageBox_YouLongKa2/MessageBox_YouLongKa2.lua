local Server_Script_Function = ""
local Server_Script_ID =-1
local Server_Return_1 =-1
local Server_Return_2 =-1
local g_MessageBox_YouLongKa2_MaxNum = 20  --???????
local g_MsgBox_YouLongKa2_FunUseTimes = {} --??????

local g_MessageBox_YouLongKa2_Dict = {		--???????????flag?0?????1??????0?????type?1??????2???????
	{flag=0, [0]="#{GJYLK_120517_123}", [1]="#{GJYLK_120517_123}",type=1},	--??/??????????????
	{flag=1, [0]="#{GJYLK_120517_121}", [1]="#{GJYLK_120517_145}",type=1},	--??????
	{flag=1, [0]="#{GJYLK_120517_120}", [1]="#{GJYLK_120517_143}",type=1},	--????
	{flag=1, [0]="#{GJYLK_120517_121}", [1]="#{GJYLK_120517_144}",type=1},	--??????
	{flag=1, [0]="#{GJYLK_120517_86}", [1]="#{GJYLK_120517_94}",type=1},	--??????
	{flag=1, [0]="#{GJYLK_120517_118}", [1]="#{GJYLK_120517_141}",type=1},	--??????

}

local g_Msg_Confirm_Dict = {		--???????????flag?0?????1??????0?????type?1??????2???????
	{flag=0, [0]="#{GJYLK_120517_129}", type=1},	--??/??????????????
	{flag=1, [0]="#{GJYLK_120517_128}", type=1},	--??????
	{flag=1, [0]="#{GJYLK_120517_127}", type=1},	--????
	{flag=1, [0]="#{GJYLK_120517_138}", type=1},	--??????
	{flag=1, [0]="#{GJYLK_120517_126}", type=1},	--??????
	{flag=1, [0]="#{GJYLK_120517_125}", type=1},	--??????
				 
}


local g_FrameInfo = -1    -- 201205149   ??

local g_Msg_YouLongKa2_CurIndex = 0
local g_Msg_YouLongKa2_ItemIndex_1 = 38000360
local g_Msg_YouLongKa2_ItemIndex_2 = 38000205

local g_Msg_Baibing_LeftTime = 0
local g_Msg_Baishou_LeftTime = 0

function MessageBox_YouLongKa2_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--????????
end

function MessageBox_YouLongKa2_OnLoad()
	 --v¸ trí khä tùy nh§n thÑc biªn hóa
end

function MessageBox_YouLongKa2_OnEvent(event)
	if ( event == "UI_COMMAND" ) then
		if tonumber(arg0) == 201205141 then  --??????  
			g_FrameInfo = 201205141	
			MessageBox_YouLongKa2_UpdateFrame()		
			if g_Msg_YouLongKa2_CurIndex == g_Msg_YouLongKa2_ItemIndex_1 then  --??
		
				MessageBox_YouLongKa2_Frame:SetProperty( "UnifiedSize","{{0.000000,400.000000},{0.000000,205.000000}}");
				MessageBox_YouLongKa2_Text:SetProperty( "MaxWidth", "350" );
				MessageBox_YouLongKa2_Text:SetProperty( "UnifiedPosition", "{{0.000000,5.000000},{0.000000,5.000000}}");
		
			else
				MessageBox_YouLongKa2_UpdateRect()
			
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteWidth", tostring( 400 ) );
				local fh = tonumber(MessageBox_YouLongKa2_Text:GetProperty("AbsoluteHeight"))+90
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteHeight", tostring( fh ) );
				MessageBox_YouLongKa2_Text:SetProperty( "MaxWidth", "350" );
				MessageBox_YouLongKa2_Text:SetProperty( "UnifiedPosition", "{{0.000000,5.000000},{0.000000,5.000000}}");
		
			end
			
		    this:Show();
		end
		if tonumber(arg0) == 201205148 then  --????
			g_FrameInfo = 201205148
			MessageBox_YouLongKa2_UpdateFrame()
			local nWindowHeight = 165
			if SystemSetup:IsClassic() == 1 then
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteHeight", tostring( 165 ) );
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteWidth", tostring( 292 ) );
				MessageBox_YouLongKa2_Text:SetProperty( "MaxWidth", tostring( 277 ) );
				MessageBox_YouLongKa2_Text:SetProperty( "UnifiedPosition", "{{0.000000,0.000000},{0.000000,0.000000}}");
			else
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteWidth", tostring( 400 ) );
				local fh = tonumber(MessageBox_YouLongKa2_Text:GetProperty("AbsoluteHeight"))+90
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteHeight", tostring( fh ) );
				MessageBox_YouLongKa2_Text:SetProperty( "MaxWidth", tostring( 350 ) );
				MessageBox_YouLongKa2_Text:SetProperty( "UnifiedPosition", "{{0.000000,5.000000},{0.000000,5.000000}}");
			end
		    this:Show();
		end
		if tonumber(arg0) == 201205149 then  --??
			g_FrameInfo = 201205149
			MessageBox_YouLongKa2_UpdateFrame()
			MessageBox_YouLongKa2_UpdateRect()
			if SystemSetup:IsClassic() == 1 then
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteWidth", tostring( 350 ) );
				MessageBox_YouLongKa2_Text:SetProperty( "MaxWidth", tostring( 335 ) );
				MessageBox_YouLongKa2_Text:SetProperty( "UnifiedPosition", "{{0.000000,0.000000},{0.000000,0.000000}}");
			else
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteWidth", tostring( 400 ) );
				local fh = tonumber(MessageBox_YouLongKa2_Text:GetProperty("AbsoluteHeight"))+90
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteHeight", tostring( fh ) );
				MessageBox_YouLongKa2_Text:SetProperty( "MaxWidth", tostring( 350 ) );
				MessageBox_YouLongKa2_Text:SetProperty( "UnifiedPosition", "{{0.000000,5.000000},{0.000000,5.000000}}");
			end
		    this:Show();
		end
		if tonumber(arg0) == 201205151 then  --????????
			g_FrameInfo = 201205151
			MessageBox_YouLongKa2_UpdateFrame()
			local nWindowHeight = 165
			if SystemSetup:IsClassic() == 1 then
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteHeight", tostring( 145 ) );
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteWidth", tostring( 260 ) );
				MessageBox_YouLongKa2_Text:SetProperty( "MaxWidth", tostring( 245 ) );
				MessageBox_YouLongKa2_Text:SetProperty( "UnifiedPosition", "{{0.000000,0.000000},{0.000000,0.000000}}");
			else
				local fh = tonumber(MessageBox_YouLongKa2_Text:GetProperty("AbsoluteHeight"))+90
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteHeight", tostring( fh ) );
				MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteWidth", tostring( 400 ) );
				MessageBox_YouLongKa2_Text:SetProperty( "MaxWidth", tostring( 350 ) );
				MessageBox_YouLongKa2_Text:SetProperty( "UnifiedPosition", "{{0.000000,5.000000},{0.000000,5.000000}}");
			end
		    this:Show();
		end
		if (event == "UI_COMMAND") and (arg0 == "201205145") then  --??????????
			local j = 0
			for i = 1, table.getn(g_MessageBox_YouLongKa2_Dict) do
				g_MsgBox_YouLongKa2_FunUseTimes[i] = { FunId = Get_XParam_INT(j), FunUseTimes = Get_XParam_INT(j+1)}
				j = j+2
			end    
		end
		if (event == "UI_COMMAND") and (arg0 == "201205144") then  --???????????????????
			g_Msg_Baibing_LeftTime =  Get_XParam_INT(2)
			g_Msg_Baishou_LeftTime =  Get_XParam_INT(2)
		end
	end
	if (event == "HIDE_ON_SCENE_TRANSED") then
		MessageBox_YouLongKa2_Cancel_Clicked()
	end
end

function MessageBox_YouLongKa2_UpdateFrame()
	if(g_FrameInfo == 201205141) then  --??????  
		Server_Script_Function = Get_XParam_STR(0);
		Server_Script_ID = Get_XParam_INT(0); --??id
		Server_Return_1 = Get_XParam_INT(1);  --????
		g_Msg_YouLongKa2_CurIndex = Get_XParam_INT(2);  --??id
		local nIsService = Get_XParam_INT(3); --??????????
		--PushDebugMessage(tostring(Get_XParam_INT(2))) 
		-- Player:SetMCardIndexShow(Get_XParam_INT(2))
		local str = ""
		local strTemp4 = ""
		local strTemp5 = ""
		local strTemp6 = ""
		local strTemp7 = ""
		if g_Msg_YouLongKa2_CurIndex == g_Msg_YouLongKa2_ItemIndex_1 then  --??
			strTemp4 = "#{GJYLK_120517_08}"
			strTemp6 = "#{GJYLK_120517_132}"
		else
			strTemp4 = "#{GJYLK_120517_05}" 
			strTemp5 = "#{GJYLK_120517_130}" 
			strTemp7 = "#{BSJT_130114_20}" 
			strTemp6 = "#{GJYLK_120517_131}"
		end

		local strTemp1 = ""
		local strTemp2 = ""
		local strTemp3 = ""		--????????????????
		for i = 1, g_MessageBox_YouLongKa2_MaxNum do
			
			local funcId, funcType, funcMaxUseTimes = GetMCardInfoByIdx(i-1)
			--PushDebugMessage("funcId") 
			--PushDebugMessage(funcId)
			if funcId and funcId >= 1 then
				--PushDebugMessage("1111111111111") 
				local strTemp = "#r"
				local strTemp_1 = ""
			
				if g_Msg_Confirm_Dict[funcId].flag == 1 then
					
					strTemp_1 = ScriptGlobal_Format(g_Msg_Confirm_Dict[funcId][0],tostring(funcMaxUseTimes))
				else
					strTemp_1 = g_Msg_Confirm_Dict[funcId][0]
				end
				
				strTemp = strTemp..strTemp_1
				
				if g_Msg_Confirm_Dict[funcId].type == 1 then
					if g_Msg_Confirm_Dict[funcId].flag == 1 then
						strTemp1 = strTemp1..strTemp
					else
						strTemp3 = strTemp3..strTemp
					end
				elseif g_Msg_Confirm_Dict[funcId].type == 2 then
					strTemp2 = strTemp2..strTemp
				end
			end
		end
		if nIsService == 1 then
		    if g_Msg_YouLongKa2_CurIndex == g_Msg_YouLongKa2_ItemIndex_1 then --?? 
				str = strTemp4..strTemp1..strTemp3..strTemp2.."#r"..strTemp6
		    else
				str = strTemp4..strTemp1..strTemp3..strTemp2.."#r"..strTemp5.."#r"..strTemp7.."#r"..strTemp6
		    end
			
		else
			str = strTemp4..strTemp1..strTemp3..strTemp2.."#r"..strTemp5.."#r"..strTemp7
		end
		--PushDebugMessage("strTemp6"..strTemp6)
		MessageBox_YouLongKa2_Text:SetText(str);
		--MessageBox_YouLongKa2_Text:SetText("nnnnnnnnnnnnnnnnn");
		MessageBox_YouLongKa2_DragTitle:SetText("#{GJYLK_120517_149}");
	end
	if(g_FrameInfo == 201205148) then   --????
		
		Server_Script_Function = Get_XParam_STR(0);
		Server_Script_ID = Get_XParam_INT(0); --??id

		MessageBox_YouLongKa2_Text:SetText(Get_XParam_STR(1));
		MessageBox_YouLongKa2_DragTitle:SetText("#{GJYLK_120517_150}");

	end
	if(g_FrameInfo == 201205151) then  --????????
		
		Server_Script_Function = Get_XParam_STR(0);
		Server_Script_ID = Get_XParam_INT(0); --??id
		Server_Return_1 = Get_XParam_INT(1); --targetId
		Server_Return_2 = Get_XParam_INT(2); --nTime

		MessageBox_YouLongKa2_Text:SetText(Get_XParam_STR(1));
		MessageBox_YouLongKa2_DragTitle:SetText("");

	end
	if(g_FrameInfo == 201205149) then  --????
		Server_Script_Function = Get_XParam_STR(0);
		Server_Script_ID = Get_XParam_INT(0); --??id
		
		local str = "#{GJYLK_120517_117}"
		local strTemp1 = ""
		local strTemp2 = ""
		local strTemp3 = ""		--????????????????
		for i = 1, g_MessageBox_YouLongKa2_MaxNum do
			local funcId, funcType, funcMaxUseTimes = GetMCardInfoByIdx(i-1)
			if funcId and funcId >= 1 then
				local strTemp = "#r"
				local funcUsedTimes = -1
				for i = 1, table.getn(g_MessageBox_YouLongKa2_Dict) do
				    if g_MsgBox_YouLongKa2_FunUseTimes[i].FunId == funcId then
					    funcUsedTimes = g_MsgBox_YouLongKa2_FunUseTimes[i].FunUseTimes
					    break
				    end
				end
				if funcUsedTimes >=  funcMaxUseTimes then
					strTemp = strTemp..g_MessageBox_YouLongKa2_Dict[funcId][1]
				else			
					strTemp = strTemp..g_MessageBox_YouLongKa2_Dict[funcId][0]
				end
				if g_MessageBox_YouLongKa2_Dict[funcId].flag == 1 then
					strTemp = strTemp..(funcMaxUseTimes-funcUsedTimes).."/"..funcMaxUseTimes
				end
				
				if g_MessageBox_YouLongKa2_Dict[funcId].type == 1 then
					if g_MessageBox_YouLongKa2_Dict[funcId].flag == 1 then
						strTemp1 = strTemp1..strTemp
					else
						strTemp3 = strTemp3..strTemp
					end
				elseif g_MessageBox_YouLongKa2_Dict[funcId].type == 2 then
					strTemp2 = strTemp2..strTemp
				end
			end
		end
		
		local nBaibingDay = math.floor( g_Msg_Baibing_LeftTime/86400 )
		local nBaibingHour = math.mod(g_Msg_Baibing_LeftTime ,86400)/3600
		nBaibingHour = math.floor(nBaibingHour)
		local nBaishouDay = math.floor( g_Msg_Baishou_LeftTime/86400 )
		local nBaishouHour = math.mod(g_Msg_Baishou_LeftTime ,86400)/3600
		nBaishouHour = math.floor(nBaishouHour)
		local strTemp4 = ScriptGlobal_Format("#{GJYLK_120517_124}",tostring(nBaibingDay), tostring(nBaibingHour))
		local strTemp5 = ScriptGlobal_Format("#{BSJT_130114_02}",tostring(nBaishouDay), tostring(nBaishouHour))
		
		if DataPool:GetIsBaiBing() == 1 then
			str = str.."#r"..strTemp1..strTemp3.."#r"..strTemp2..strTemp4.."#r"
		else
			str = str.."#r"..strTemp1..strTemp3.."#r"..strTemp2
		end
		
		if Pet:GetIsBaiShou() == 1 then
			str = str..strTemp5.."#r"
		end
		
		str = str.."#r".."#{GJYLK_120517_92}"
		
		MessageBox_YouLongKa2_Text:SetText(str);
		MessageBox_YouLongKa2_DragTitle:SetText("#{GJYLK_120517_151}");
	end
end

function GetMCardInfoByIdx(nIndex)
	local funcId, funcType, funcMaxUseTimes = -1,-1,-1
	local nMCardInfo = {
		[38000360]={1,"Lßþng ngân du Long ca",0,0,1,0,-1,6,1,5,3,0,15,-1,-1,-1,-1,-1,-1,-1,-1,-1},
		[38000205]={2,"Tím b¥m du Long ca",1,1,1,0,-1,2,0,25,6,1,12,3,0,25,4,0,25,-1,-1,-1},
	}
	if nIndex <= 5 then
		funcId = nIndex
	end
	funcType = 0
	funcMaxUseTimes = 10
	return funcId, funcType, funcMaxUseTimes
end

function MessageBox_YouLongKa2_OK_Clicked()
	if(g_FrameInfo == 201205141) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("OnUseMonthCard");
			Set_XSCRIPT_ScriptID(892666);
			Set_XSCRIPT_Parameter(0, 1);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();	
	end
	if(g_FrameInfo == 201205148) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name(Server_Script_Function);
			Set_XSCRIPT_ScriptID(Server_Script_ID);
			Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
	end
	if(g_FrameInfo == 201205151) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name(Server_Script_Function);
			Set_XSCRIPT_ScriptID(Server_Script_ID);
			Set_XSCRIPT_Parameter(0,Server_Return_1);
			Set_XSCRIPT_Parameter(1,Server_Return_2);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
	end
	if(g_FrameInfo == 201205149) then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name(Server_Script_Function);
			Set_XSCRIPT_ScriptID(Server_Script_ID);
			Set_XSCRIPT_ParamCount(0);
		Send_XSCRIPT();
	end
    MessageBox_YouLongKa2_Cancel_Clicked()
end

function MessageBox_YouLongKa2_Cancel_Clicked()
    Server_Script_Function = ""
	Server_Script_ID =-1
	Server_Return_1 =-1
--	MessageBox_YouLongKa2_Text:SetText("");
	this:Hide();
end

function  MessageBox_YouLongKa2_UpdateRect()
	--PushDebugMessage("MessageBox_YouLongKa2_UpdateRect") 

	local nWidth, nHeight = MessageBox_YouLongKa2_Text:GetWindowSize();
	--PushDebugMessage("nHeight")
	--PushDebugMessage(nHeight)
	local nTitleHeight = 0;
	local nBottomHeight = 70;
	nWindowHeight = nTitleHeight + nBottomHeight + nHeight;
	MessageBox_YouLongKa2_Frame:SetProperty( "AbsoluteHeight", tostring( nWindowHeight ) );
end
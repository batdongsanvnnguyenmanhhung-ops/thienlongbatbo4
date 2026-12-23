--Create By MD
local g_FrameInfo = -1				--?????????
local g_FrameEvent = -1       --??????????
local g_YIMIN_OBJ_DISTANCE = 3.0
local g_OderYimin_Gain_NPCID = -1
local FrameInfoList = {
	CONFIRM_ODERIMMIGRATION  = 1,				 	 -- ??????
}
--xác nh§n khuông hoãn t°n lßþng biªn ð±i, dùng cho ði¬m ðánh xác ð¸nh cùng hüy bö khi làm xØ lý, t×ng lßþng biªn ð±i ý nghîa, cån cÑ m£t biên khác nhau các không gi¯ng nhau, xin ngß¶i sØ døng dùng ðªn lúc ðó chính mình chú thích
local g_FrameVar = {
	[1] = 0,
	[2] = 0,
	[3] = 0,
	[4] = 0,
	[5] = 0,
	[6] = 0,
	[7] = 0,
	[8] = 0,
}
function OrderYiMin_ReadMe_PreLoad()
	this:RegisterEvent("SCENE_TRANSED");
	this:RegisterEvent("UI_COMMAND");
    this:RegisterEvent("OBJECT_CARED_EVENT",false)
end

function OrderYiMin_ReadMe_OnLoad()
	OrderYiMin_ReadMe_Frame:SetProperty("AlwaysOnTop", "True");
end

function OrderYiMin_ReadMeUpdateRect()
--	local nWidth, nHeight = OrderYiMin_ReadMe_InfoWindow:GetWindowSize();
--	local nTitleHeight = 23;
--	local nBottomHeight = 25;
--	nWindowHeight = nTitleHeight + nBottomHeight + nHeight;
--	OrderYiMin_ReadMe_Frame:SetProperty( "AbsoluteHeight", tostring( nWindowHeight ) );
end

-- OnEvent
function OrderYiMin_ReadMe_OnEvent(event)
	--******************************
	--ð« ngh¸: XØ lý khác nhau event, xin · ð÷c ra tham s¯ sau, s¨ ån kh¾p chính mình viªt · mµt cái hàm s¯ nµi
	--nhß v§y có th¬ t§n khä nång khiªn OnEventhàm s¯ có th¬ ng¡n g÷n mµt ít không ðªn mÑc gi¯ng MessageBoxm£t biên l¤y mµt
	--chú ý: Nh¤t ð¸nh phäi trß¾c s¨ tham s¯ ð÷c ði ra m¾i truy«n cho chính mình viªt hàm s¯
	--tham khäo: Event =="YBMARKET_UP_ITEM_COMFIRM"
	--*******************************
	if event == "SCENE_TRANSED" then
		if this:IsVisible()  then
			this:Hide()
		end
		return
	end
	
	if ( event == "OBJECT_CARED_EVENT" and this : IsVisible() ) then
        if( tonumber(arg0) ~= g_OderYimin_Gain_NPCID ) then
			return
		end
       		 --- nªu cùng NPCkhoäng cách l¾n h½n khoäng cách nh¤t ð¸nh ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2) > g_YIMIN_OBJ_DISTANCE or arg1=="destroy") then
            	OrderYiMin_ReadMe_Close()
		end

	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 202291302 ) then
		OrderYiMin_ReadMe_Clear_Var()		
		local ImmgTime = Get_XParam_STR(0)	;	
		
		------------------------------------------------
		local npcObjID = Get_XParam_INT(0)	;
        	OrderYiMin_ReadMe_BeginCareObject( npcObjID )	
		------------------------------------------------
		
		local msg =ScriptGlobal_Format( "#{DZYM_20220831_109}",ImmgTime)
		OrderYiMin_ReadMe_Info_text:SetText( msg );	-- ????
		OrderYiMin_ReadMeUpdateRect();
		OrderYiMin_ReadMe_BtnOK:SetProperty("Visible","False")
		OrderYiMin_ReadMe_BtnCancel:SetProperty("Visible","False")
		OrderYiMin_ReadMe_BtnQueDing:SetProperty("Visible","True")
		this:Show();
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 202291303 ) then
			OrderYiMin_ReadMe_Clear_Var()
			
			g_FrameVar[1]  = Get_XParam_INT(0) --self
			g_FrameVar[2]  = Get_XParam_INT(1)
			g_FrameVar[3]  = Get_XParam_INT(2)
			g_FrameVar[4]  = Get_XParam_INT(3)
			
			
			------------------------------------------------
			g_FrameVar[5] = Get_XParam_INT(4)	;
			OrderYiMin_ReadMe_BeginCareObject( g_FrameVar[5] )	
			------------------------------------------------
			
			local targetName = Get_XParam_STR(0);
			local targetServerName = Get_XParam_STR(1)	;		
			local ImmgTime = Get_XParam_STR(2)	;		
			local msg =ScriptGlobal_Format( "#{DZYM_20220831_108}", targetServerName,ImmgTime)
			OrderYiMin_ReadMe_DragTitle:SetText("#{DZYM_20220831_107}")
			OrderYiMin_ReadMe_Info_text:SetText( msg );	-- ????
			g_FrameInfo = FrameInfoList.CONFIRM_ODERIMMIGRATION ;
			OrderYiMin_ReadMeUpdateRect();
			DataPool:SetCanUseHotKey(0)
			OrderYiMin_ReadMe_BtnOK:SetProperty("Visible","True")
			OrderYiMin_ReadMe_BtnCancel:SetProperty("Visible","True")
			OrderYiMin_ReadMe_BtnQueDing:SetProperty("Visible","False")
			this:Show();	
	end

end

-- cái nút 1  ði¬m ðánh sñ ki®n
function OrderYiMin_ReadMe_Bn1Click()

	if (g_FrameInfo == FrameInfoList.CONFIRM_ODERIMMIGRATION) then
	
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ImmigrationCallBack_After")
		Set_XSCRIPT_ScriptID(807014)
		Set_XSCRIPT_Parameter(0,g_FrameVar[3])
		Set_XSCRIPT_Parameter(1,g_FrameVar[4]) 
		Set_XSCRIPT_Parameter(2,g_FrameVar[5]) 
		Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()	

	end

	this:Hide()

end
-- cái nút 2  ði¬m ðánh sñ ki®n
function OrderYiMin_ReadMe_Bn2Click()
	--t× phøc vø khí nh¾ công tác th¯ng kê nh§t ký
	this:Hide();
end
function OrderYiMin_ReadMe_Frame_OnHiden()
	if(IsWindowShow("AntiJDY")) then    --????????????????? for 69994
	else
		DataPool:SetCanUseHotKey(1);
	end
	OrderYiMin_ReadMe_Clear_Var()
end



function OrderYiMin_ReadMe_Clear_Var()
	for i = 1,8 do
		g_FrameVar[i] = 0
	end
	g_FrameInfo = -1
end

function OrderYiMin_ReadMe_BeginCareObject( careObjID )
    g_OderYimin_Gain_NPCID = DataPool : GetNPCIDByServerID( careObjID )
    if -1 == g_OderYimin_Gain_NPCID then
        return 
    end
    this:CareObject( g_OderYimin_Gain_NPCID, 1, "OrderYiMin_ReadMe" )
end
function OrderYiMin_ReadMe_EndCareObject( careObjID )
	if g_OderYimin_Gain_NPCID ~= nil and g_OderYimin_Gain_NPCID >= 0 then
        this:CareObject( g_OderYimin_Gain_NPCID, 0, "OrderYiMin_ReadMe" )
    end
    g_OderYimin_Gain_NPCID = -1
end
function OrderYiMin_ReadMe_Close()

    this:Hide()
end
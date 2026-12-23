--báo danh
local g_ZLHeroMeeting_Join_Frame_UnifiedYPosition;
local g_ZLHeroMeeting_Join_Frame_UnifiedYPosition;   
local g_ZLHeroMeeting_Join_TargetID = -1; 
local g_ZLHeroMeeting_Join_NPCID = -1; 
local g_ZLHeroMeeting_Join_Min =  200; 
local g_ZLHeroMeeting_Join_listitem = {}
local g_ZLHeroMeeting_Join_MenPaiList = {
	[0] = "#{GMGameInterface_Script_DataPool_Info_ShaoLin}",    --??
	[1] = "#{GMGameInterface_Script_DataPool_Info_Mingjiao}",    --??
	[2] = "#{GMGameInterface_Script_DataPool_Info_GaiBang}",    --??
	[3] = "#{GMGameInterface_Script_DataPool_Info_WuDang}",    --??
	[4] = "#{GMGameInterface_Script_DataPool_Info_EMei}",    --??
	[5] = "#{GMGameInterface_Script_DataPool_Info_XingXiu}",    --??
	[6] = "#{GMGameInterface_Script_DataPool_Info_DaLi}",    --??
	[7] = "#{GMGameInterface_Script_DataPool_Info_TianShan}",    --??
	[8] = "#{GMGameInterface_Script_DataPool_Info_XiaoYao}" ,    --??
	[9] = "#{GMGameInterface_Script_DataPool_Info_WuMenPai}",     --???
	[10] = "#{GMGameInterface_Script_DataPool_Info_ManTuoShanZhuang}",     --??
}

function ZLHeroMeeting_Join_PreLoad()
	this:RegisterEvent("UI_COMMAND");
		-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED") 
	this:RegisterEvent("OBJECT_CARED_EVENT") 
	this:RegisterEvent("UPDATE_DOUBLE_EXP") 
end

function ZLHeroMeeting_Join_OnEvent(event) 
	if( event == "ADJEST_UI_POS" ) then
		ZLHeroMeeting_Join_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		ZLHeroMeeting_Join_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		ZLHeroMeeting_Join_OnClose()    
	elseif event == "PLAYER_LEAVE_WORLD" then
		ZLHeroMeeting_Join_OnClose()
    elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= g_ZLHeroMeeting_Join_NPCID) then
			return;
		end 
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE or arg1=="destroy" then
			ZLHeroMeeting_Join_OnClose()
		end
    elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 89111904) then	
        ZLHeroMeeting_Join_OnShown()
	elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 89111905 ) then
        ZLHeroMeeting_Join_Update()
	elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 89111906 ) then
        ZLHeroMeeting_Join_OnClose()
    
	end
end

function ZLHeroMeeting_Join_OnLoad()  
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_ZLHeroMeeting_Join_Frame_UnifiedXPosition	= ZLHeroMeeting_Join_Frame:GetProperty("UnifiedXPosition");
    g_ZLHeroMeeting_Join_Frame_UnifiedYPosition	= ZLHeroMeeting_Join_Frame:GetProperty("UnifiedYPosition"); 
    ZLHeroMeeting_Join_List:Clear();   
end 

function ZLHeroMeeting_Join_OnShown()  
    ZLHeroMeeting_Join_Update()
	this:Show();
end 

function ZLHeroMeeting_Join_Update()    
    g_ZLHeroMeeting_Join_TargetID = Get_XParam_INT(0)
    local  g_ZLHeroMeeting_Join_yxz = Get_XParam_INT(1)
	g_ZLHeroMeeting_Join_NPCID = DataPool : GetNPCIDByServerID(g_ZLHeroMeeting_Join_TargetID)
	if g_AwardNpcId == -1 then
		ZLHeroMeeting_Join_OnClose()
		return
	end 
	this : CareObject( g_ZLHeroMeeting_Join_NPCID, 1, "ZLHeroMeeting_Join" )

    for i = 1, table.getn(g_ZLHeroMeeting_Join_listitem) do
		if g_ZLHeroMeeting_Join_listitem[i] ~= nil then
			g_ZLHeroMeeting_Join_listitem[i] = nil
		end
    end
    
	ZLHeroMeeting_Join_List:Clear()
	--ZLHeroMeeting_Join_Join:Hide()
	if g_ZLHeroMeeting_Join_yxz >= g_ZLHeroMeeting_Join_Min then
		ZLHeroMeeting_Join_Tenet_Text:SetText(ScriptGlobal_Format("#{YXDHGN_210222_48}", g_ZLHeroMeeting_Join_yxz)) 
	else
		ZLHeroMeeting_Join_Tenet_Text:SetText(ScriptGlobal_Format("#{YXDHGN_210222_49}", g_ZLHeroMeeting_Join_yxz)) 
	end
	 
	local nCount = GetHeroCompetCount()
	local tblinfo= GetHeroCompetData()
	
	if nCount == 0 then
		ZLHeroMeeting_Join_Info0:Show()
	else		
		ZLHeroMeeting_Join_Info0:Hide()
	end

	if type(tblinfo) ~= "table" and nCount ~= 0 then
		PushDebugMessage("error")
		return
	end 
	for i = 1, nCount do
		--thÑ nh¤t li®t
		local bar1 = ZLHeroMeeting_Join_List:AddChild("ZLHeroMeeting_Join_ListItem1")
		if not bar1 then
    	   break
        end
        local guid 	= tblinfo[i].guid
		local name 	= tblinfo[i].name
		local level = tblinfo[i].level
		local menpai= tblinfo[i].menpai
		local mood  = tblinfo[i].mood
		local portrait = tblinfo[i].portrait
		local yxz   = tblinfo[i].yxz
		local piaoshu = tblinfo[i].piaoshu

		bar1:GetSubItem("ZLHeroMeeting_Join_ListItem1_Rank"):SetText("#G"..i)
		bar1:GetSubItem("ZLHeroMeeting_Join_ListItem1_Name"):SetText("#G"..name)
		bar1:GetSubItem("ZLHeroMeeting_Join_ListItem1_Level"):SetText("#G"..level)
		bar1:GetSubItem("ZLHeroMeeting_Join_ListItem1_Menpai"):SetText("#G"..g_ZLHeroMeeting_Join_MenPaiList[menpai])
		bar1:GetSubItem("ZLHeroMeeting_Join_ListItem1_Count"):SetText("#G"..yxz) 
		g_ZLHeroMeeting_Join_listitem[i] = bar1
	end
	
end 
--================================================
-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function ZLHeroMeeting_Join_ResetPos()
	ZLHeroMeeting_Join_Frame:SetProperty("UnifiedXPosition", g_ZLHeroMeeting_JoinFrame_UnifiedXPosition);
	ZLHeroMeeting_Join_Frame:SetProperty("UnifiedYPosition", g_ZLHeroMeeting_Join_Frame_UnifiedYPosition); 
end 

function ZLHeroMeeting_join_OnHiden()
    ZLHeroMeeting_Join_OnClose();
end
function ZLHeroMeeting_Join_OnClose() 
    this:CareObject(g_ZLHeroMeeting_Join_NPCID, 0, "ZLHeroMeeting_Join")
	g_ZLHeroMeeting_Join_NPCID 		= -1
	g_ZLHeroMeeting_Join_TargetID 	= -1
	this:Hide();
end
 

function ZLHeroMeeting_Join_Click()    
	Clear_XSCRIPT()
	Set_XSCRIPT_Function_Name("Apply")
	Set_XSCRIPT_ScriptID(891119) 
    Set_XSCRIPT_Parameter( 0, g_ZLHeroMeeting_Join_TargetID ); -- ??? 
	Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
 

end
--*************************************
--2021Q4æ´»åŠ¨  å?—ç“œç²¾ç?µé€?å¥½ç¤¼
--lmy 2021-11-01
--d§t ? ? ? ? ? ? tØ ?
--ç¤¼ç›’é?“å…·å››é€‰ä¸€
--*************************************

local g_Thanksgiving_Gift_Frame_UnifiedPosition;
--? hß¾ng tích NPc
local MAX_OBJ_DISTANCE = 3.0
local objCared = -1
local g_Object = -1

local g_Thanksgiving_Gift_Index 	= -1 	--é»˜è®¤ä¸?é€‰ä¸­ä»»ä½•å…‘æ?¢ç‰©å“?
local g_Thanksgiving_Gift_ItemList = {}		--???item
local g_Thanksgiving_Gift_CheckList = {}	--?????????
local g_Thanksgiving_Gift_ItemIDList =
{
	[1] ={id=10141258,num =1},  
	[2] ={id=10124269,num =1},  
	[3] ={id=20310168,num =5}, 
	[4] ={id=30501361,num =1},    
}
--===============================================
-- OnLoad()
--===============================================
function Thanksgiving_Gift_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	--h¤n ? ?NPCh¤n ? ?
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	-- æ¸¸æˆ?çª—å?£å°ºå¯¸å?‘ç”Ÿäº†å?˜åŒ–
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- vî cáo ? ? ô kình ? quýnh ? ? ? giän ? hoa ?
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	
	--åˆ‡åœºæ™¯äº‹ä»¶
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
end

--===============================================
-- OnLoad()
--===============================================
function Thanksgiving_Gift_OnLoad()   
	-- ä¿?å­˜ç•Œé?¢çš„é»˜è®¤ç›¸å¯¹ä½?ç½®
	g_Thanksgiving_Gift_Frame_UnifiedPosition = Thanksgiving_Gift_Frame:GetProperty("UnifiedPosition");

	--khiªt ? phçu lãng kh¤m ?
	g_Thanksgiving_Gift_ItemList[1] = Thanksgiving_Gift_GiftT1_Icon
	g_Thanksgiving_Gift_ItemList[2] = Thanksgiving_Gift_GiftT2_Icon
	g_Thanksgiving_Gift_ItemList[3] = Thanksgiving_Gift_GiftT3_Icon
	g_Thanksgiving_Gift_ItemList[4] = Thanksgiving_Gift_GiftT4_Icon
	--khiªt ? phçu kh±n ? phü khiªt bó ðu¯c ?
	g_Thanksgiving_Gift_CheckList[1] = Thanksgiving_Gift_GiftT1_OKBtnOK
	g_Thanksgiving_Gift_CheckList[2] = Thanksgiving_Gift_GiftT2_OKBtnOK
	g_Thanksgiving_Gift_CheckList[3] = Thanksgiving_Gift_GiftT3_OKBtnOK
	g_Thanksgiving_Gift_CheckList[4] = Thanksgiving_Gift_GiftT4_OKBtnOK
end


--================================================
-- æ?¢å¤?ç•Œé?¢çš„é»˜è®¤ç›¸å¯¹ä½?ç½®
--================================================
function Thanksgiving_Gift_Frame_On_ResetPos()
	Thanksgiving_Gift_Frame : SetProperty("UnifiedPosition", g_Thanksgiving_Gift_Frame_UnifiedPosition);
end

--===============================================
-- OnEvent()
--===============================================
function Thanksgiving_Gift_OnEvent(event)

    if(event == "UI_COMMAND" and tonumber(arg0) == 88875801) then
		--gia kh¤m ? ? ? hµi
		if(IsWindowShow("Thanksgiving_Gift")) then
			CloseWindow("Thanksgiving_Gift", true)
		end
		--ð® h¯i c§t NPC? hß¾ng tích
		if Get_XParam_INT(0) >= 0 then
			objCared = DataPool : GetNPCIDByServerID(Get_XParam_INT(0));
			Thanksgiving_Gift_BeginCareObject(objCared)
		end
		Thanksgiving_Gift_Open()
		this:Show()
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 88875802) then
		Thanksgiving_Gift_Close()
	end
	if (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= objCared) then
			return
		end

		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			Thanksgiving_Gift_Close()
		end
	end
    -- æ¸¸æˆ?çª—å?£å°ºå¯¸å?‘ç”Ÿäº†å?˜åŒ–
	if (event == "ADJEST_UI_POS" ) then
		Thanksgiving_Gift_Frame_On_ResetPos()
	-- vî cáo ? ? ô kình ? quýnh ? ? ? giän ? hoa ?
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Thanksgiving_Gift_Frame_On_ResetPos()
    elseif (event == "HIDE_ON_SCENE_TRANSED" ) then
       Thanksgiving_Gift_Close()
    end
         
end

--===============================================
-- Thanksgiving_Gift_Close()
--===============================================
function Thanksgiving_Gift_Close()
	Thanksgiving_Gift_StopCareObject()
	g_Thanksgiving_Gift_Index 	= -1
	this:Hide()
end


--===============================================
-- ? ? hµi ? tr×u ? ? ? ?
--===============================================
function Thanksgiving_Gift_OnClose()
	g_Thanksgiving_Gift_Index 	= -1
	this:Hide()
end


--=========================================================
--å¼€å§‹å…³å¿ƒNPC
--=========================================================
function Thanksgiving_Gift_BeginCareObject(objCaredId)
	if g_Object ~= -1 then
		this:CareObject(objCaredId, 0, "Thanksgiving_Gift");
	end
	g_Object = objCaredId
	this:CareObject(g_Object, 1, "Thanksgiving_Gift")
end


--=========================================================
--å?œæ­¢å¯¹æŸ?NPCçš„å…³å¿ƒ
--=========================================================
function Thanksgiving_Gift_StopCareObject()
	if g_Object ~= -1 then
		this:CareObject(g_Object, 0, "Thanksgiving_Gift");
		g_Object = -1;
	end
end

--=========================================================
--gia kh¤m ? ? ? hµi
--åˆ?å§‹åŒ–ç•Œé?¢
--=========================================================
function Thanksgiving_Gift_Open()
	--åˆ?å§‹åŒ–å››ä¸ªç‰©å“?æ˜¾ç¤º
	for index=1,table.getn(g_Thanksgiving_Gift_ItemList)  do
		local theAction
		if index>= 2 and index <= 3 then
			theAction = DataPool:CreateActionItemForShow(g_Thanksgiving_Gift_ItemIDList[index].id, g_Thanksgiving_Gift_ItemIDList[index].num)
		else
			theAction = DataPool:CreateBindActionItemForShow(g_Thanksgiving_Gift_ItemIDList[index].id, g_Thanksgiving_Gift_ItemIDList[index].num)
		end
		if theAction:GetID() ~= 0 then
			g_Thanksgiving_Gift_ItemList[index]:SetActionItem(theAction:GetID());
			g_Thanksgiving_Gift_ItemList[index]:Show()
		else
			g_Thanksgiving_Gift_ItemList[index]:Hide()
		end
		g_Thanksgiving_Gift_CheckList[index]:Hide()
	end
	
	--é»˜è®¤èµ‹å€¼
	g_Thanksgiving_Gift_Index = -1
end

--=========================================================
--? ?thiên kh±n ? ?
--=========================================================
function Thanksgiving_Gift_2_Select(nIndex)
	--é€‰ä¸­çŠ¶æ€?åˆ‡æ?¢
	for index=1,table.getn(g_Thanksgiving_Gift_ItemList)  do
		if index == nIndex then
			g_Thanksgiving_Gift_CheckList[index]:Show()
		else
			g_Thanksgiving_Gift_CheckList[index]:Hide()
		end
	end
	g_Thanksgiving_Gift_Index = nIndex
end


--=========================================================
--vân ??? kiªt ?
--=========================================================
function Thanksgiving_Gift_Confirm()
	--æ£€éªŒ
	if g_Thanksgiving_Gift_Index < 0 or g_Thanksgiving_Gift_Index > 4 then
		PushDebugMessage("#{GEWH_211025_78}")
		return
	end
	 
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OpenBoxByIndex")
		Set_XSCRIPT_ScriptID(888758)
		Set_XSCRIPT_Parameter( 0 ,g_Thanksgiving_Gift_Index)
		Set_XSCRIPT_ParamCount( 1 )
	Send_XSCRIPT()
end
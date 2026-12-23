
local g_DuiHuanUI_Frame_UnifiedPosition;


function DuiHuanUI_PreLoad()
	this:RegisterEvent("UI_COMMAND");
		-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS")
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("SCENE_TRANSED")
end


function DuiHuanUI_OnLoad()--??
	DuiHuanUI_Bk_Icon = {
		DuiHuanUI_Bk_Icon1	,
		DuiHuanUI_Bk_Icon2	,
		DuiHuanUI_Bk_Icon3	,
		DuiHuanUI_Bk_Icon4	,
		DuiHuanUI_Bk_Icon5	,
		DuiHuanUI_Bk_Icon6	,
		DuiHuanUI_Bk_Icon7	,
		DuiHuanUI_Bk_Icon8	,
		DuiHuanUI_Bk_Icon9	,
		DuiHuanUI_Bk_Icon10	,
		DuiHuanUI_Bk_Icon11	,
		DuiHuanUI_Bk_Icon12	,
		DuiHuanUI_Bk_Icon13	,
		DuiHuanUI_Bk_Icon14	,
		DuiHuanUI_Bk_Icon15	,
		DuiHuanUI_Bk_Icon16	,
		DuiHuanUI_Bk_Icon17	,
		DuiHuanUI_Bk_Icon18	,
		DuiHuanUI_Bk_Icon19	,
		DuiHuanUI_Bk_Icon20	,
		DuiHuanUI_Bk_Icon21	,
		DuiHuanUI_Bk_Icon22	,
		DuiHuanUI_Bk_Icon23	,
		DuiHuanUI_Bk_Icon24	,
		DuiHuanUI_Bk_Icon25	,
		DuiHuanUI_Bk_Icon26	,
		DuiHuanUI_Bk_Icon27	,
		DuiHuanUI_Bk_Icon28	,
		DuiHuanUI_Bk_Icon29	,
		DuiHuanUI_Bk_Icon30	,
		DuiHuanUI_Bk_Icon31	,
		DuiHuanUI_Bk_Icon32	,
		DuiHuanUI_Bk_Icon33	,
		DuiHuanUI_Bk_Icon34	,
		DuiHuanUI_Bk_Icon35	,
		DuiHuanUI_Bk_Icon36	,
		DuiHuanUI_Bk_Icon37	,
		DuiHuanUI_Bk_Icon38	,
		DuiHuanUI_Bk_Icon39	,
		DuiHuanUI_Bk_Icon40	,
		DuiHuanUI_Bk_Icon41	,
		DuiHuanUI_Bk_Icon42	,
		DuiHuanUI_Bk_Icon43	,
		DuiHuanUI_Bk_Icon44	,
		DuiHuanUI_Bk_Icon45	,
		DuiHuanUI_Bk_Icon46	,
		DuiHuanUI_Bk_Icon47	,
		DuiHuanUI_Bk_Icon48	,
		DuiHuanUI_Bk_Icon49	,
		DuiHuanUI_Bk_Icon50,
		DuiHuanUI_Bk_Icon51,
		DuiHuanUI_Bk_Icon52,
		DuiHuanUI_Bk_Icon53,
		DuiHuanUI_Bk_Icon54,
		DuiHuanUI_Bk_Icon55,
		DuiHuanUI_Bk_Icon56,
		DuiHuanUI_Bk_Icon57,
		DuiHuanUI_Bk_Icon58,
		DuiHuanUI_Bk_Icon59,
		DuiHuanUI_Bk_Icon60,
		DuiHuanUI_Bk_Icon61,
		DuiHuanUI_Bk_Icon62,
		DuiHuanUI_Bk_Icon63,
		DuiHuanUI_Bk_Icon64,
		DuiHuanUI_Bk_Icon65,
		DuiHuanUI_Bk_Icon66,
		DuiHuanUI_Bk_Icon67,
		DuiHuanUI_Bk_Icon68,
		DuiHuanUI_Bk_Icon69,
		DuiHuanUI_Bk_Icon70,
	}
   g_DuiHuanUI_Frame_UnifiedPosition=DuiHuanUI_Frame:GetProperty("UnifiedPosition");
end

function DuiHuanUI_ResetPos()-- ???????????
  DuiHuanUI_Frame:SetProperty("UnifiedPosition", g_DuiHuanUI_Frame_UnifiedPosition);
end
function DuiHuanUI_qingchushuju() --????
	for i=1,table.getn(DuiHuanUI_Bk_Icon) do
		DuiHuanUI_Bk_Icon[i]:Hide()--?????
	end
end

local szSeparator=","
local yixuanzeID = 0 --?????
local fanhuiID = 0 --????ID
local shuzu = {}
local shuzu2 = {}


function DuiHuanUI_Split(szFullString, szSeparator)
	local nFindStartIndex = 1    
	local nSplitIndex = 1    
	local nSplitArray = {}    
	while true do    
		local nFindLastIndex = string.find(szFullString, szSeparator, nFindStartIndex)    
		if not nFindLastIndex then    
			nSplitArray[nSplitIndex] = string.sub(szFullString, nFindStartIndex, string.len(szFullString))    
			break    
		end    
		nSplitArray[nSplitIndex] = string.sub(szFullString, nFindStartIndex, nFindLastIndex - 1)    
		nFindStartIndex = nFindLastIndex + string.len(szSeparator)    
		nSplitIndex = nSplitIndex + 1    
	end
	return nSplitArray
end




function DuiHuanUI_OnEvent(event)
	if event == "UI_COMMAND"  and tonumber(arg0) == 20170204 then   ---????
		fanhuiID = Get_XParam_INT(0)
		DuiHuanUI_qingchushuju() --???????
		
		if Get_XParam_STR(1) ~= nil then
			shuzu = DuiHuanUI_Split(Get_XParam_STR(1), szSeparator) --???????
		end
		--äìÏæ¼ÓÈë
		for i=1,table.getn(shuzu) do
			if shuzu[i]~="" then
				shuzu[i]=tostring(tonumber("0x"..shuzu[i],16))
			end
		end
		for i=1,table.getn(shuzu) do
			if shuzu[i] ~= nil and shuzu[i] ~= "" and tonumber(shuzu[i]) > 10000000 then
				DuiHuanUI_Bk_Icon[i]:Show();
                 local theAction = DataPool:CreateActionItemForShow(tonumber(shuzu[i]),0)
				DuiHuanUI_Bk_Icon[i]:SetActionItem(theAction:GetID()); --????
			end
		end
		
		
		
		DuiHuanUI_DragTitle:SetText("#gFF0FA0"..Get_XParam_STR(0)) --????
		DuiHuanUI_Frame_Texta1:SetText("Chßa lña ch÷n ðÕo cø") --???????
		DuiHuanUI_Frame_Texta2:SetText("") --???????
		DuiHuanUI_Frame_Texta3:SetText("") --???????
		DuiHuanUI_OK:Disable();--????

		
		this:Show();
		
		
	elseif event == "UI_COMMAND"  and tonumber(arg0) == 20170205 then   ---????
		if Get_XParam_STR(0) ~= nil then
			shuzu2 = DuiHuanUI_Split(Get_XParam_STR(0), szSeparator) --???????
		end
		yixuanzeID = Get_XParam_INT(0)
		DuiHuanUI_Clicked2(yixuanzeID) --??
		
	elseif( event == "ADJEST_UI_POS" ) then
		DuiHuanUI_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		DuiHuanUI_ResetPos()
	elseif (event == "SCENE_TRANSED") then
		this:Hide()--?????
	end
end


function DuiHuanUI_Clicked(nIndex) --??
	for i=1,table.getn(DuiHuanUI_Bk_Icon) do
		DuiHuanUI_Bk_Icon[i]:SetPushed(0);--????
	end
	-- Ö´ÐÐ½Å±¾
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForUI" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 889064 );-- ????
		Set_XSCRIPT_Parameter( 0, -131495 );	-- ???
		Set_XSCRIPT_Parameter( 1, tonumber( nIndex ) );	-- ???
		Set_XSCRIPT_Parameter( 2, tonumber(shuzu[nIndex]) );	-- ???
		Set_XSCRIPT_ParamCount( 3 );						-- ????
	Send_XSCRIPT()
end

function DuiHuanUI_Clicked2(nIndex) --??
	DuiHuanUI_Bk_Icon[nIndex]:SetPushed(1);--??
	DuiHuanUI_OK:Enable(); --???
	DuiHuanUI_Frame_Texta1:SetText("#GÐ±i #W["..shuzu2[1].."]") --???????
	DuiHuanUI_Frame_Texta2:SetText("#GC¥n "..shuzu2[2]) --???????
	DuiHuanUI_Frame_Texta3:SetText("") --???????
end

--Ñ¡Ïî
function DuiHuanUI_OK_Clicked(nIndex) --??
	-- Ö´ÐÐ½Å±¾
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "GetGiftsForUI" ); 	-- ??????
		Set_XSCRIPT_ScriptID( 889064 );						-- ????
		Set_XSCRIPT_Parameter( 0, -131494 );	-- ???
		Set_XSCRIPT_Parameter( 1, tonumber( 0 ) );	-- ???
		Set_XSCRIPT_Parameter( 2, tonumber(shuzu[yixuanzeID]) );	-- ???
		Set_XSCRIPT_ParamCount( 3 );						-- ????
	Send_XSCRIPT()
end



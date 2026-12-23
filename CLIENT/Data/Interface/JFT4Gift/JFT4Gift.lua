local g_nSelectIndex = 0;
local g_ActionBtnCtrl1 = {}
local g_TitleCtrl;
local g_TextIntroCtrl;
local g_itemids = {50302002, 50302001, 50302003, 50302004} --??3???
local g_boxType = 0;
local g_BagID = -1;
--===============================================
-- PreLoad()
--===============================================
function JFT4Gift_PreLoad()
	this:RegisterEvent("UI_COMMAND",true)
	this:RegisterEvent("PLAYER_LEAVE_WORLD",false)		-- ????
end

--===============================================
-- OnLoad()
--===============================================
function JFT4Gift_OnLoad()
	
	--actionbutton
	g_ActionBtnCtrl1[1] = {JFT4Gift_Gift1_Icon,JFT4Gift_Gift1_Text}
	g_ActionBtnCtrl1[2] = {JFT4Gift_Gift2_Icon,JFT4Gift_Gift2_Text}
	g_ActionBtnCtrl1[3] = {JFT4Gift_Gift3_Icon,JFT4Gift_Gift3_Text}
	g_ActionBtnCtrl1[4] = {JFT4Gift_Gift4_Icon,JFT4Gift_Gift4_Text}
	
	g_TitleCtrl = JFT4Gift_DragTitle
	g_TextIntroCtrl = JFT4Gift_Info
	
end

function JFT4Gift_UpdateUI()
	g_nSelectIndex = 0
	
	--b¯n ch÷n mµt
	JFT4Gift_Gift:Show()
	for i, v in pairs(g_ActionBtnCtrl1) do
		if g_itemids[i] and  tonumber(g_itemids[i]) and tonumber(g_itemids[i]) >10000000 then
			local theAction = DataPool:CreateActionItemForShow(tonumber(g_itemids[i]),0)-- GemCarve:UpdateProductAction(tonumber(g_itemids[i]))
			if theAction:GetID() ~= 0 then
				v[1]:SetActionItem(theAction:GetID());
				v[1]:Show();
				v[2]:SetText("#c6a3906"..theAction:GetName())
			else
				v[1]:SetActionItem(-1);
				v[1]:Hide()
				v[2]:SetText("")
			end
		else
			v[1]:SetActionItem(-1);
			v[1]:Hide()
			v[2]:SetText("")
		end
	end
	g_TitleCtrl:SetText("#gFF0FA0l­ hÕp")
	g_TextIntroCtrl:SetText("#c6a3906khä t× dß¾i li®t #c0099334#W#c6a3904cái ðÕo cø trúng tuy¬n thü #c0099331#W#c6a3906cái:")
	
	
end

--===============================================
-- OnEvent()
--===============================================
function JFT4Gift_OnEvent(event)
	
	if( event == "UI_COMMAND" and tonumber(arg0) == 202206134 ) then
		local bIsShow = Get_XParam_INT(0);
		g_BagID =  Get_XParam_INT(1);
		if bIsShow == 1 then
		    g_itemids = Split(Get_XParam_STR(0), ",")
			JFT4Gift_UpdateUI()
			this:Show();
		else
			JFT4Gift_OnClose();
		end
	elseif (event == "PLAYER_LEAVE_WORLD") then
		JFT4Gift_OnClose()
	end
	
end
 
function JFT4Gift_Confirm()
	if g_nSelectIndex >0 then
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "ToServer" )
		Set_XSCRIPT_ScriptID( 998197 )
		Set_XSCRIPT_Parameter( 0, 1002 )
		Set_XSCRIPT_Parameter( 1, g_BagID )
		Set_XSCRIPT_Parameter( 2, g_nSelectIndex )
		Set_XSCRIPT_ParamCount( 3 )
		Send_XSCRIPT()
		JFT4Gift_OnClose()
	end
end

function JFT4Gift_1_Select(nIndex)
	
	for i, v in pairs(g_ActionBtnCtrl1) do
		v[1]:SetPushed(0)
	end
	g_ActionBtnCtrl1[nIndex][1]:SetPushed(1)
	g_nSelectIndex = nIndex
	
end

function JFT4Gift_OnClose()
	
	g_nSelectIndex = 0
	this:Hide();
end
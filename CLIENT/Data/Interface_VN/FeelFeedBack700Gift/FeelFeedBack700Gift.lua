--hoàng vân thiên c± Trß¶ng Thành lµ  bän cû 7 ngày ð± bµ l­ bao
--!!!reloadscript =FeelFeedBack700Gift
local g_nSelectIndex = 0;
local g_ActionBtnCtrl2 = {}
local g_ActionBtnCtrl1 = {}

local g_TitleCtrl;
local g_TextIntroCtrl;

local g_ActionBtnMask1 = {}
local g_ActionBtnMask2 = {}


local g_itemids = 
{
	[1] = {10124735,10124736,10124737},
	[2] = {10142002,10141919,10141920,10141987},
}

local g_boxType = 0;
--===============================================
-- PreLoad()
--===============================================
function FeelFeedBack700Gift_PreLoad()
	this:RegisterEvent("UI_COMMAND",true)
	this:RegisterEvent("PLAYER_LEAVE_WORLD",false)		-- ?????
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")	--???????
end

--===============================================
-- OnLoad()
--===============================================
function FeelFeedBack700Gift_OnLoad()
	
	--actionbutton
	g_ActionBtnCtrl1[1] = FeelFeedBack700Gift_Gift1_Icon
	g_ActionBtnCtrl1[2] = FeelFeedBack700Gift_Gift2_Icon
	g_ActionBtnCtrl1[3] = FeelFeedBack700Gift_Gift3_Icon
	g_ActionBtnCtrl2[1] = FeelFeedBack700Gift_GiftT1_Icon
	g_ActionBtnCtrl2[2] = FeelFeedBack700Gift_GiftT2_Icon
	g_ActionBtnCtrl2[3] = FeelFeedBack700Gift_GiftT3_Icon
	g_ActionBtnCtrl2[4] = FeelFeedBack700Gift_GiftT4_Icon

	g_ActionBtnMask1[1] = FeelFeedBack700Gift_Gift1_Icon_Mask
	g_ActionBtnMask1[2] = FeelFeedBack700Gift_Gift2_Icon_Mask
	g_ActionBtnMask1[3] = FeelFeedBack700Gift_Gift3_Icon_Mask
	g_ActionBtnMask2[1] = FeelFeedBack700Gift_GiftT1_Icon_Mask
	g_ActionBtnMask2[2] = FeelFeedBack700Gift_GiftT2_Icon_Mask
	g_ActionBtnMask2[3] = FeelFeedBack700Gift_GiftT3_Icon_Mask
	g_ActionBtnMask2[4] = FeelFeedBack700Gift_GiftT4_Icon_Mask

	g_TitleCtrl = FeelFeedBack700Gift_DragTitle
	g_TextIntroCtrl = FeelFeedBack700Gift_Info

end

function FeelFeedBack700Gift_UpdateUI()
	g_nSelectIndex = 0
	if g_boxType==1 then
		--trang phøc m¯t  ba ch÷n mµt
		FeelFeedBack700Gift_Gift:Show()
		FeelFeedBack700Gift_GiftT:Hide()
		for i, v in pairs(g_ActionBtnCtrl1) do
			local theAction = DataPool:CreateBindActionItemForShow(g_itemids[g_boxType][i], 1)
			if theAction:GetID() ~= 0 then
				v:SetActionItem(theAction:GetID());
				v:Show();
			else
				v:SetActionItem(-1);
				v:Hide()
			end
			g_ActionBtnMask1[i]:Hide()
		end
		g_TitleCtrl:SetText("#{YMDL_20220421_33}")
		g_TextIntroCtrl:SetText("#{YMDL_20220421_34}")
	elseif g_boxType==2 then
		--t÷a kÜ  b¯n ch÷n mµt
		FeelFeedBack700Gift_Gift:Hide()
		FeelFeedBack700Gift_GiftT:Show()
		for i, v in pairs(g_ActionBtnCtrl2) do 
			local theAction = DataPool:CreateBindActionItemForShow(g_itemids[g_boxType][i], 1)
			if theAction:GetID() ~= 0 then
				v:SetActionItem(theAction:GetID());
				v:Show();
			else
				v:SetActionItem(-1);
				v:Hide()
			end
			g_ActionBtnMask2[i]:Hide()
		end
		g_TitleCtrl:SetText("#{YMDL_20220421_41}")
		g_TextIntroCtrl:SetText("#{YMDL_20220421_42}")
	end

end

--===============================================
-- OnEvent()
--===============================================
function FeelFeedBack700Gift_OnEvent(event)

	-- Y Phøc
	if( event == "UI_COMMAND" and tonumber(arg0) == 79201001 ) then
		local bIsShow = Get_XParam_INT(0);
		g_boxType = 1;
		if bIsShow == 1 then
			FeelFeedBack700Gift_UpdateUI()
			this:Show();
		else
			FeelFeedBack700Gift_OnClose();
		end
	end
	
	-- t÷a kÜ
	if( event == "UI_COMMAND" and tonumber(arg0) == 79201101 ) then
		local bIsShow = Get_XParam_INT(0);
		g_boxType = 2;
		if bIsShow == 1 then
			FeelFeedBack700Gift_Gift:Hide()
			FeelFeedBack700Gift_GiftT:Show()
			FeelFeedBack700Gift_UpdateUI()
			this:Show();
		else
			FeelFeedBack700Gift_OnClose();
		end
	end

	if (event == "PLAYER_LEAVE_WORLD") then
		FeelFeedBack700Gift_OnClose()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		FeelFeedBack700Gift_OnClose()
	end
end

function FeelFeedBack700Gift_Confirm()
	if g_boxType == 1 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OnSelectItem" )
			Set_XSCRIPT_ScriptID( 792010 )
			Set_XSCRIPT_Parameter( 0, g_nSelectIndex )
			Set_XSCRIPT_ParamCount( 1 )
		Send_XSCRIPT()
	elseif g_boxType == 2 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OnSelectItem" )
			Set_XSCRIPT_ScriptID( 792011 )
			Set_XSCRIPT_Parameter( 0, g_nSelectIndex )
			Set_XSCRIPT_ParamCount( 1 )
		Send_XSCRIPT()
	end
end
function FeelFeedBack700Gift_1_Select(nIndex)
	if g_boxType == 1 then
		for i, v in pairs(g_ActionBtnCtrl1) do
			v:SetPushed(0)
			g_ActionBtnMask1[i]:Hide()
		end
		g_ActionBtnCtrl1[nIndex]:SetPushed(1)
		g_ActionBtnMask1[nIndex]:Show()
		g_nSelectIndex = nIndex
	end
end
function FeelFeedBack700Gift_2_Select(nIndex)
	if g_boxType == 2 then
		for i, v in pairs(g_ActionBtnCtrl2) do
			v:SetPushed(0)
			g_ActionBtnMask2[i]:Hide()
		end
		g_ActionBtnCtrl2[nIndex]:SetPushed(1)
		g_ActionBtnMask2[nIndex]:Show()
		g_nSelectIndex = nIndex
	end
end

function FeelFeedBack700Gift_Select(nIndex)
--	if checkBox_items[g_nSelectIndex] then 
--		checkBox_items[g_nSelectIndex]:Hide();
--	end
--	g_nSelectIndex = nIndex;
--	if checkBox_items[g_nSelectIndex] then 
--		checkBox_items[g_nSelectIndex]:Show();
--	end
end

function FeelFeedBack700Gift_OnClose()
	g_boxType = 0
	g_nSelectIndex = 0
	this:Hide();
end
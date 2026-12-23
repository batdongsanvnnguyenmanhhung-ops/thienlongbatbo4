
local g_nSelectIndex = 0;
--local checkBox_items = {}
local g_ActionBtnCtrl2 = {}
local g_ActionBtnCtrl1 = {}

local g_TitleCtrl;
local g_TextIntroCtrl;

--cùng tØ ð°ng bào (15 Thiên hi hæu m¥u) tñ chü 3 ch÷n 1	
--ðÕo cø	ID
--cùng tØ ð°ng bào (thanh t¸ch phong cách, 15 Thiên, thu hoÕch buµc ð¸nh)	10124544
--cùng tØ ð°ng bào (chß¾c di®u phong cách, 15 Thiên, thu hoÕch buµc ð¸nh)	10124545
--cùng tØ ð°ng bào (thanh hoa phong cách, 15 Thiên, thu hoÕch buµc ð¸nh)	10124546

--t÷a kÜ l­ bao, tñ chü 4 ch÷n 1	
--ðÕo cø	ID
--t÷a kÜ: Løc hþp dß (15 Thiên, thu hoÕch buµc ð¸nh)	10141965
--t÷a kÜ: Tuyªt vû (15 Thiên, thu hoÕch buµc ð¸nh)	10141919
--ToÕ KÜ: Cñ Viên (15 Thiên, thu hoÕch buµc ð¸nh)	10141920
--ToÕ KÜ: Niên Thú (15 Thiên, thu hoÕch buµc ð¸nh)	10141987


local g_itemids = 
{
	[1] = {10124544,10124545,10124546},
	[2] = {10141965,10141919,10141920,10141987},
}

local g_boxType = 0;
--===============================================
-- PreLoad()
--===============================================
function FeelFeedBack400Gift_PreLoad()
	this:RegisterEvent("UI_COMMAND",true)
	this:RegisterEvent("PLAYER_LEAVE_WORLD",false)		-- ????
end

--===============================================
-- OnLoad()
--===============================================
function FeelFeedBack400Gift_OnLoad()
--	checkBox_items[1] =  FeelFeedBack400Gift_Clinet1_iconAnimate;
--	checkBox_items[2] =  FeelFeedBack400Gift_Clinet2_iconAnimate;
--	checkBox_items[3] =  FeelFeedBack400Gift_Clinet3_iconAnimate;
--	checkBox_items[4] =  FeelFeedBack400Gift_Clinet4_iconAnimate;
	
	--actionbutton
	g_ActionBtnCtrl1[1] = FeelFeedBack400Gift_Gift1_Icon
	g_ActionBtnCtrl1[2] = FeelFeedBack400Gift_Gift2_Icon
	g_ActionBtnCtrl1[3] = FeelFeedBack400Gift_Gift3_Icon
	g_ActionBtnCtrl2[1] = FeelFeedBack400Gift_GiftT1_Icon
	g_ActionBtnCtrl2[2] = FeelFeedBack400Gift_GiftT2_Icon
	g_ActionBtnCtrl2[3] = FeelFeedBack400Gift_GiftT3_Icon
	g_ActionBtnCtrl2[4] = FeelFeedBack400Gift_GiftT4_Icon

	g_TitleCtrl = FeelFeedBack400Gift_DragTitle
	g_TextIntroCtrl = FeelFeedBack400Gift_Info

end

function FeelFeedBack400Gift_UpdateUI()
	g_nSelectIndex = 0
	if g_boxType==1 then
		--trang phøc m¯t  ba ch÷n mµt
		FeelFeedBack400Gift_Gift:Show()
		FeelFeedBack400Gift_GiftT:Hide()
		for i, v in pairs(g_ActionBtnCtrl1) do
			local theAction = DataPool:CreateBindActionItemForShow(g_itemids[g_boxType][i], 1)
			if theAction:GetID() ~= 0 then
				v:SetActionItem(theAction:GetID());
				v:Show();
			else
				v:SetActionItem(-1);
				v:Hide()
			end
		end
		g_TitleCtrl:SetText("#{ZNQQD_210629_51}")
		g_TextIntroCtrl:SetText("#{ZNQQD_210629_37}")
	elseif g_boxType==2 then
		--t÷a kÜ  b¯n ch÷n mµt
		FeelFeedBack400Gift_Gift:Hide()
		FeelFeedBack400Gift_GiftT:Show()
		for i, v in pairs(g_ActionBtnCtrl2) do 
			local theAction = DataPool:CreateBindActionItemForShow(g_itemids[g_boxType][i], 1)
			if theAction:GetID() ~= 0 then
				v:SetActionItem(theAction:GetID());
				v:Show();
			else
				v:SetActionItem(-1);
				v:Hide()
			end
		end
		g_TitleCtrl:SetText("#{ZNQQD_210629_52}")
		g_TextIntroCtrl:SetText("#{ZNQQD_210629_40}")
	end

--	for i, v in pairs(checkBox_items) do 
--		v:Hide()
--	end

end

--===============================================
-- OnEvent()
--===============================================
function FeelFeedBack400Gift_OnEvent(event)

	-- Y Phøc
	if( event == "UI_COMMAND" and tonumber(arg0) == 79200401 ) then
		local bIsShow = Get_XParam_INT(0);
		g_boxType = 1;
		if bIsShow == 1 then
			FeelFeedBack400Gift_UpdateUI()
			this:Show();
		else
			FeelFeedBack400Gift_OnClose();
		end
	end
	
	-- t÷a kÜ
	if( event == "UI_COMMAND" and tonumber(arg0) == 79200501 ) then
		local bIsShow = Get_XParam_INT(0);
		g_boxType = 2;
		if bIsShow == 1 then
			FeelFeedBack400Gift_Gift:Hide()
			FeelFeedBack400Gift_GiftT:Show()
			FeelFeedBack400Gift_UpdateUI()
			this:Show();
		else
			FeelFeedBack400Gift_OnClose();
		end
	end

	if (event == "PLAYER_LEAVE_WORLD") then
		FeelFeedBack400Gift_OnClose()
	end
end

function FeelFeedBack400Gift_Confirm()
	if g_boxType == 1 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OnSelectItem" )
			Set_XSCRIPT_ScriptID( 792004 )
			Set_XSCRIPT_Parameter( 0, g_nSelectIndex )
			Set_XSCRIPT_ParamCount( 1 )
		Send_XSCRIPT()
	elseif g_boxType == 2 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OnSelectItem" )
			Set_XSCRIPT_ScriptID( 792005 )
			Set_XSCRIPT_Parameter( 0, g_nSelectIndex )
			Set_XSCRIPT_ParamCount( 1 )
		Send_XSCRIPT()
	end
end
function FeelFeedBack400Gift_1_Select(nIndex)
	if g_boxType == 1 then
		for i, v in pairs(g_ActionBtnCtrl1) do
			v:SetPushed(0)
		end
		g_ActionBtnCtrl1[nIndex]:SetPushed(1)
		g_nSelectIndex = nIndex
	end
end
function FeelFeedBack400Gift_2_Select(nIndex)
	if g_boxType == 2 then
		for i, v in pairs(g_ActionBtnCtrl2) do
			v:SetPushed(0)
		end
		g_ActionBtnCtrl2[nIndex]:SetPushed(1)
		g_nSelectIndex = nIndex
	end
end

function FeelFeedBack400Gift_Select(nIndex)
--	if checkBox_items[g_nSelectIndex] then 
--		checkBox_items[g_nSelectIndex]:Hide();
--	end
--	g_nSelectIndex = nIndex;
--	if checkBox_items[g_nSelectIndex] then 
--		checkBox_items[g_nSelectIndex]:Show();
--	end
end

function FeelFeedBack400Gift_OnClose()
--	FeelFeedBack400Gift_Select(0)
	g_boxType = 0
	g_nSelectIndex = 0
	this:Hide();
end
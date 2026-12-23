--tß½ng quan C??s¯ hi®u ·'GMGameInterface_Script_Package'trung

local g_nItemSum = 0;

local g_SplitItem_Frame_UnifiedPosition;
--===============================================
-- PreLoad()
--===============================================
function SplitItem_PreLoad()

	this:RegisterEvent("SHOW_SPLIT_ITEM");
	this:RegisterEvent("HIDE_SPLIT_ITEM");
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	
end

--===============================================
-- OnLoad()
--===============================================
function SplitItem_OnLoad()

g_SplitItem_Frame_UnifiedPosition= SplitItem_Frame:GetProperty("UnifiedPosition");
	
end

--===============================================
-- OnEvent()
--===============================================
function SplitItem_OnEvent(event)

	if(event == "SHOW_SPLIT_ITEM") then

		g_nItemSum = PlayerPackage:GetSplitSum();
		SplitItem_Num:SetText("1");
		SplitItem_Num:SetSelected( 0, -1 );
		
		this:Show();
		
		--thiªt trí thiªu tïnh con trö
		SplitItem_Num:SetProperty("DefaultEditBox", "True");
		
		SplitItem_Update();

	elseif( event == "HIDE_SPLIT_ITEM")	 then
		this:Hide();	
		
	elseif (event == "ADJEST_UI_POS" ) then
		SplitItem_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		SplitItem_Frame_On_ResetPos()
			
	end

end

--===============================================
-- Update()
--===============================================
function SplitItem_Update()

	SplitItem_ItemName:SetText(PlayerPackage:GetSplitName());
	
end

--===============================================
-- ði¬m ðánh xác ð¸nh
--===============================================
function SplitItemAccept_Clicked()

	local szTemp = SplitItem_Num:GetText();
	if( szTemp == "" )then 
		this:Hide();
		return ;
	end
	
	local nNum = szTemp + 0;
	PlayerPackage:SplitItem(nNum);
	this:Hide();

end


--===============================================
-- hüy bö
--===============================================
function SplitItemRefuse_Clicked()

	PlayerPackage:CancelSplitItem();
	this:Hide();
	SplitItem_Num:SetProperty("DefaultEditBox", "False");
end


--===============================================
-- ðßa vào thay ð±i
--===============================================
function SplitItem_ChangeNum()

end

--===============================================
-- cái s± thêm 1
--===============================================
function SplitItemAdd_Clicked()
	
	local szNum = SplitItem_Num:GetText();
	if szNum == "" then 
		szNum = "0"
	end
	
	local nNum = szNum + 0;
	
	if( nNum+1 >= g_nItemSum )then
		nNum = g_nItemSum-2
	end
	
	SplitItem_Num:SetText(tostring(nNum+1));
	
end

--===============================================
-- cái s± giäm 1
--===============================================
function SplitItemDecrease_Clicked()
	
	local szNum = SplitItem_Num:GetText();
	if szNum == "" then 
		szNum = "0"
	end
	
	local nNum = szNum + 0;

	if( nNum-1 < 1 )then
		nNum = 2
	end
	
	SplitItem_Num:SetText(tostring(nNum-1));

end

function SplitItem_Frame_On_ResetPos()
  SplitItem_Frame:SetProperty("UnifiedPosition", g_SplitItem_Frame_UnifiedPosition);
end
local ITEMBOX_SLOTS_NUM = 4;
local ITEMBOX_SLOTS = {};
local ITEMBOX_SLOTS_DESCS = {};
local nPageNum = 1;

local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;

local g_LootSlod		= false;

local g_nTotalNum=0;
local g_nTotalPage=0;

local g_LootPacket_Frame_UnifiedXPosition;
local g_LootPacket_Frame_UnifiedYPosition;

--===============================================
-- OnLoad()
--===============================================
function LootPacket_PreLoad()
	this:RegisterEvent("LOOT_OPENED");
	this:RegisterEvent("LOOT_SLOT_CLEARED");
	this:RegisterEvent("LOOT_CLOSED");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("PROGRESSBAR_SHOW");
	this:RegisterEvent("RELIVE_SHOW");
	--cam ðoan r½i xu¯ng bao m£t biên không ra bi¬u hi®n phÕm vi
	this:RegisterEvent("ADJEST_UI_POS");
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED");

end

function LootPacket_OnLoad()

	ITEMBOX_SLOTS[1] = LootPacket_Item1;
	ITEMBOX_SLOTS[2] = LootPacket_Item2;
	ITEMBOX_SLOTS[3] = LootPacket_Item3;
	ITEMBOX_SLOTS[4] = LootPacket_Item4;
	
	ITEMBOX_SLOTS_DESCS[1] = LootPacket_Item1_Text;
	ITEMBOX_SLOTS_DESCS[2] = LootPacket_Item2_Text;
	ITEMBOX_SLOTS_DESCS[3] = LootPacket_Item3_Text;
	ITEMBOX_SLOTS_DESCS[4] = LootPacket_Item4_Text;
	
	--thu hoÕch cØa s± m¾i b¡t ð¥u tß½ng ð¯i t÷a ðµ
	g_LootPacket_Frame_UnifiedXPosition = LootPacket_Frame : GetProperty("UnifiedXPosition");
	g_LootPacket_Frame_UnifiedYPosition = LootPacket_Frame : GetProperty("UnifiedYPosition");

end

--===============================================
-- OnEvent()
--===============================================
function LootPacket_OnEvent(event)

	if(event == "LOOT_OPENED") then
		objCared = tonumber(arg0);
		this:Show();
		--quan tâm ðánh tráo trß¾c
		this:CareObject(objCared, 1, "ItemBox");
		--ð±i m¾i
		LootPacket_Update(1, 1);
		
	elseif(event == "LOOT_SLOT_CLEARED") then
		g_LootSlod  = true;
		LootPacket_Update(nPageNum, 0);
		
	elseif(event == "LOOT_CLOSED") then
		this:Hide();
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "ItemBox");

	elseif (event == "OBJECT_CARED_EVENT") then
		--AxTrace(0, 0, "arg0"..arg0.." arg1"..arg1.." arg2"..arg2);
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			this:Hide();
			
			--hüy bö quan tâm
			this:CareObject(objCared, 0, "ItemBox");
		end
		
	--Tá Khai tiªn ðµ ði«u th¶i ði¬m, ðóng cØa this
	elseif(event == "PROGRESSBAR_SHOW") then
		this:Hide();
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "ItemBox");
		
	--vai di­n tØ vong th¶i ði¬m, ðóng cØa this
	elseif(event == "RELIVE_SHOW") then
		this:Hide();
		
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "ItemBox");
		
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i r½i xu¯ng bao bi¬u hi®n m£t biên v¸ trí
		LootPacket_Frame_On_ResetPos();

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i r½i xu¯ng bao bi¬u hi®n m£t biên v¸ trí	
		LootPacket_Frame_On_ResetPos();
	end
end

--===============================================
-- Update()
--===============================================
function LootPacket_Update(thePage,bOpen)
	local i=1;
	local nActIndex = 0;
	
	if( bOpen == 1 ) then
		g_nTotalPage = 0;
		g_nTotalNum = GetActionNum("lootitem");
		
		if( g_nTotalNum > 0 ) then
			g_nTotalPage = math.floor((g_nTotalNum-1)/ITEMBOX_SLOTS_NUM)+1;
		end		
		if(thePage < 1) then 
			this:Hide();
			return;	
		end

	end

	local bCurPageHaveItem = false;

	nPageNum = thePage;
	local nStartIndex = (thePage-1)*ITEMBOX_SLOTS_NUM;

	local nActIndex = nStartIndex;
	local i=1;
	while i<=ITEMBOX_SLOTS_NUM do
		local theAction
		local theAction = EnumAction(nActIndex, "lootitem");
		nActIndex = nActIndex+1;

		if theAction:GetID() ~= 0 then
			ITEMBOX_SLOTS[i]:SetActionItem(theAction:GetID());
			ITEMBOX_SLOTS[i]:Show();
			ITEMBOX_SLOTS_DESCS[i]:SetText(theAction:GetName());
			ITEMBOX_SLOTS_DESCS[i]:Show();
			bCurPageHaveItem = true;
		else
			ITEMBOX_SLOTS[i]:SetActionItem(-1);
			ITEMBOX_SLOTS[i]:Hide();
			ITEMBOX_SLOTS_DESCS[i]:Hide();
		end
		i = i+1;
	end
	
	LootPacket_CurrentlyPage:SetText( tostring(nPageNum) .. "/" .. tostring(g_nTotalPage));

	--nªu trß¾c m£t trang ðã không có v§t ph¦m, nhß v§y tr· mình khi ðªn mµt t¶
	--nªu ðã không có tiªp theo trang li«n ði phía trß¾c tr· mình trang
	if( bCurPageHaveItem == false ) then
		if( g_LootSlod  == true )	then
			if( thePage+1 <= g_nTotalPage ) then 
				LootPacket_Update(thePage + 1, 0);
			end
		end
	end
	g_LootSlod = false;


	if( g_nTotalPage <= 1 )   then
		LootPacket_PageUp:Hide();
		LootPacket_PageDown:Hide();
		LootPacket_CurrentlyPage:Hide();
	else
		LootPacket_PageUp:Show();
		LootPacket_PageDown:Show();
		LootPacket_CurrentlyPage:Show();

		if( nPageNum > 1) then
			LootPacket_PageUp:Enable();
		else
			LootPacket_PageUp:Disable();
		end
	
		if( nPageNum < g_nTotalPage) then
			LootPacket_PageDown:Enable();
		else
			LootPacket_PageDown:Disable();
		end
		
	end
		
end

--===============================================
-- ði¬m ðánh v§t ph¦m
--===============================================
function LootPacket_Clicked(nIndex)
	if(nIndex < 1 or nIndex > ITEMBOX_SLOTS_NUM) then 
		return;
	end

	--AxTrace(0,0,"LootPacket_Clicked:DoAction");

	ITEMBOX_SLOTS[nIndex]:DoAction();
end

--===============================================
-- thßþng tr· mình trang
--===============================================
function LootPacket_Prev_Clicked()
	LootPacket_Update(nPageNum-1, 0);
end

--===============================================
-- hÕ tr· mình trang
--===============================================
function LootPacket_Next_Clicked()
	LootPacket_Update(nPageNum+1, 0);
end

--===============================================
-- ðóng cØa cØa s±
--===============================================
function LootPacket_Button_Close()

	this:Hide();
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "ItemBox");
	
end

--===============================================
-- toàn bµ nh£t
--===============================================
function LootPacket_Collect_Clicked()
	PlayerPackage:PickAllItem();

end

--======================================================
-- m£t biên t÷a ðµ ði«u chïnh  tránh cho cØa s± l¾n nh¤t hoá ho£c nhö nh¤t hoá sau làm cho r½i xu¯ng bao bi¬u hi®n m£t biên tìm không th¤y
--=======================================================
function LootPacket_Frame_On_ResetPos() 
	LootPacket_Frame : SetProperty("UnifiedXPosition", g_LootPacket_Frame_UnifiedXPosition);
	LootPacket_Frame : SetProperty("UnifiedYPosition", g_LootPacket_Frame_UnifiedYPosition);	
end
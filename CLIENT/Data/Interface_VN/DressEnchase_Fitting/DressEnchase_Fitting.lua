-- trang phøc m¯t ðßþc khäm thí y gian

local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0

local g_DressEnchase_Fitting_Frame_UnifiedPosition;

function DressEnchase_Fitting_PreLoad()
	this:RegisterEvent("PLAYER_ENTERING_WORLD");
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("OPEN_DRESS_ENCHASE_FITTING");
	this:RegisterEvent("CLOSE_DRESS_ENCHASE_FITTING");	
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("OPEN_STALL_SALE");
	this:RegisterEvent("PROGRESSBAR_SHOW");	
	this:RegisterEvent("OPEN_EQUIP");
	this:RegisterEvent("SEX_CHANGED");
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("YIGUI_OPEN",false)
end

function DressEnchase_Fitting_OnLoad()
	g_DressEnchase_Fitting_Frame_UnifiedPosition=DressEnchase_Fitting_Frame:GetProperty("UnifiedPosition");
end

function DressEnchase_Fitting_OnEvent(event)
	
	-- r¶i ði trò ch½i thª gi¾i
	if ( event == "PLAYER_ENTERING_WORLD" ) then
		if this:IsVisible() then
			DressEnchase_Fitting_OnHiden();
		end
	end
	
	-- ðßþc khäm thành công, nªu thí y gian m· ra, trß¾c hªt ðóng cØa
	if event == "UI_COMMAND" and tonumber(arg0) == 09111602 then		
		if this:IsVisible() then
			DressEnchase_Fitting_OnHiden();										-- ??“????”?????????????????????????“????”??
		end
	end
	
	-- ðóng cØa thí y gian
	if (event == "CLOSE_DRESS_ENCHASE_FITTING") then		
		if this:IsVisible() then
			DressEnchase_Fitting_OnHiden();										-- ?????????????????????????????“????”??
		end
	end
	
	-- b¡t ð¥u bãi quán
	if ( event == "OPEN_STALL_SALE" ) then
		if (this:IsVisible()) then
			DressEnchase_Fitting_OnClosed();										-- ??“????”????????“????”??
		end
	end
	
	-- ð÷c tiªn ðµ ði«u trung
	if ( event == "PROGRESSBAR_SHOW" ) then
		if (this:IsVisible()) then
			DressEnchase_Fitting_OnClosed();									-- ??“????”????????“????”??
		end
	end
	
	-- thí y th¶i ði¬m không th¬ ðánh khai vai di­n tß li®u cØa s±
	if ( event == "OPEN_EQUIP" ) then
		if (this:IsVisible()) then
			DressEnchase_Fitting_OnClosed();									-- ??“????”????????“????”??
		end
	end
	
	-- thí y th¶i ði¬m không th¬ ðánh khai tü qu¥n áo cØa s±
	if ( event == "YIGUI_OPEN" ) then
		if (this:IsVisible()) then
			DressEnchase_Fitting_OnClosed();									-- ??“????”????????“????”??
		end
	end
	
	-- Tá Khai thí y gian
	if(event == "OPEN_DRESS_ENCHASE_FITTING") then
		
		-- mµt l¥n næa kích hoÕt'ðßþc khäm dñ lãm'cái nút
		if (IsWindowShow("Dress_Enchase")) then
			DressEnchasing : EnableDressEnchasePreview()
		end

		-- thí y
		local nDressBagPos	= tonumber(arg0)
		local nGemBagPos		= tonumber(arg1)
		DressEnchasing : FittingOnDress (nDressBagPos, nGemBagPos)
		this:Show();
		
		-- thiªt trí sØ døng ngß¶i nào mô hình
		DressEnchase_Fitting_FakeObject : SetFakeObject("");	
		DressEnchase_Fitting_FakeObject : SetFakeObject("DressEnchase_Player");
				
		-- b¡t ð¥u quan tâm NPC
		local npcID = Get_XParam_INT(0);
		local objCared = DataPool : GetNPCIDByServerID(npcID);
		if objCared == -1 then
			return;
		end		
		this:CareObject(objCared, 1, "DressEnchase_Fitting");
	end	
	
	-- quan tâm NPC
	if (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		
		--nªu cùng thß½ng nhân khoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			if this:IsVisible() then
				DressEnchase_Fitting_OnHiden();								-- ??“????”????????NPC??????????????????????“????”????
			end
		end
	end
	
	-- biªn tính
	if event == "SEX_CHANGED" and  this:IsVisible() then
		DressEnchase_Fitting_FakeObject : Hide();
		DressEnchase_Fitting_FakeObject : Show();
		DressEnchase_Fitting_FakeObject : SetFakeObject("DressEnchase_Player")
		
	elseif (event == "ADJEST_UI_POS" ) then
		DressEnchase_Fitting_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		DressEnchase_Fitting_Frame_On_ResetPos()
	end

end

--*******************************************************************************
-- chú ý! ! !
-- OnHiden() hàm s¯ ðóng cØa m£t biên th¶i ði¬m, s¨ không lÕi kích hoÕt'ðßþc khäm dñ lãm'cái nút
-- OnClosed() hàm s¯ ðóng cØa m£t biên th¶i ði¬m, hµi lÕi kích hoÕt'ðßþc khäm dñ lãm'cái nút
-- này hai cái hàm s¯ không th¬ thông døng ~~
--*******************************************************************************

----------------------------------------------------------------------------------
--
-- che d¤u
--
function DressEnchase_Fitting_OnHiden()
	SetDefaultMouse();

	-- tr¸ li®u thí y ti«n trang b¸ tham s¯
	DressEnchasing : RestoreDressEnchaseFitting()
	DressEnchase_Fitting_FakeObject:SetFakeObject("")
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "DressEnchase_Fitting");
	objCared = -1

	this:Hide();
end

----------------------------------------------------------------------------------
--
-- ðóng cØa
--
function DressEnchase_Fitting_OnClosed()
	
	-- tr¸ li®u thí y ti«n trang b¸ tham s¯
	DressEnchasing : RestoreDressEnchaseFitting()	
	
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "DressEnchase_Fitting");
	objCared = -1

	-- mµt l¥n næa kích hoÕt'ðßþc khäm dñ lãm'cái nút
	if (IsWindowShow("Dress_Enchase")) then
		DressEnchasing : EnableDressEnchasePreview()
	end
	
	this:Hide();

end

----------------------------------------------------------------------------------
--
-- xoay tròn nhân v§t hình cái ð¥u mô hình (hß¾ng tä)
--
function DressEnchase_Fitting_TurnLeft(start)
	local mouse_button = CEArg:GetValue("MouseButton");
	if(mouse_button == "LeftButton") then	
		--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n b¡t ð¥u
		if(start == 1) then
			DressEnchase_Fitting_FakeObject:RotateBegin(-0.3);
		--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n kªt thúc
		else
			DressEnchase_Fitting_FakeObject:RotateEnd();
		end
	end
end

----------------------------------------------------------------------------------
--
--xoay tròn nhân v§t hình cái ð¥u mô hình (hß¾ng hæu)
--
function DressEnchase_Fitting_TurnRight(start)
	local mouse_button = CEArg:GetValue("MouseButton");
	if(mouse_button == "LeftButton") then	
		--hß¾ng hæu xoay tròn b¡t ð¥u
		if(start == 1) then
			DressEnchase_Fitting_FakeObject:RotateBegin(0.3);
		--hß¾ng hæu xoay tròn kªt thúc
		else
			DressEnchase_Fitting_FakeObject:RotateEnd();
		end
	end
end

function DressEnchase_Fitting_Frame_On_ResetPos()
  DressEnchase_Fitting_Frame:SetProperty("UnifiedPosition", g_DressEnchase_Fitting_Frame_UnifiedPosition);
end
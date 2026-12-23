-- trang phøc m¯t nhuµm màu thí y gian

local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0

local g_DressPaint_Fitting_Frame_UnifiedPosition;

function DressPaint_Fitting_PreLoad()
	this:RegisterEvent("PLAYER_ENTERING_WORLD");
	this:RegisterEvent("UI_COMMAND");
	--this:RegisterEvent("OPEN_DRESS_PAINT_FITTING");
	this:RegisterEvent("CLOSE_DRESS_PAINT_FITTING");	
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("PROGRESSBAR_SHOW");
	this:RegisterEvent("OPEN_STALL_SALE");
	this:RegisterEvent("OPEN_EQUIP");
	this:RegisterEvent("SEX_CHANGED");
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("YIGUI_OPEN",false)
end

function DressPaint_Fitting_OnLoad()
	g_DressPaint_Fitting_Frame_UnifiedPosition=DressPaint_Fitting_Frame:GetProperty("UnifiedPosition");
end

function DressPaint_Fitting_OnEvent(event)

	-- r¶i ði trò ch½i thª gi¾i
	if ( event == "PLAYER_ENTERING_WORLD" ) then
		DressPaint_Fitting_OnHiden();
		return
	end

	-- ðóng cØa thí y gian
	if (event == "CLOSE_DRESS_PAINT_FITTING") then
		if (this:IsVisible()) then		
			DressPaint_Fitting_OnHiden();									-- ?????????????????????????????“????”??
		end
	end

	-- nhuµm màu thành công, nªu thí y gian m· ra, trß¾c hªt ðóng cØa
	if event == "UI_COMMAND" and tonumber(arg0) == 091111 then		
		if (this:IsVisible()) then
			DressPaint_Fitting_OnClosed();								-- ??“????”??????????????????????????“????”??
		end
	end
	
	-- b¡t ð¥u bãi quán, không th¬ vào ði thí y
	if ( event == "OPEN_STALL_SALE" ) then
		if (this:IsVisible()) then
			DressPaint_Fitting_OnClosed();									-- ??“????”????????“????”??
		end
	end

	-- ð÷c tiªn ðµ ði«u trung, không th¬ vào ði thí y
	if ( event == "PROGRESSBAR_SHOW" ) then
		if (this:IsVisible()) then
			DressPaint_Fitting_OnClosed();								-- ??“????”????????“????”??
		end
	end

	-- thí y th¶i ði¬m không th¬ ðánh khai vai di­n tß li®u cØa s±
	if ( event == "OPEN_EQUIP" ) then
		if (this:IsVisible()) then
			DressPaint_Fitting_OnClosed();								-- ??“????”????????“????”??
		end
	end
	
	-- thí y th¶i ði¬m không th¬ ðánh khai tü qu¥n áo
	if ( event == "YIGUI_OPEN" ) then
		if (this:IsVisible()) then
			DressPaint_Fitting_OnClosed();								-- ??“????”????????“????”??
		end
	end
	
	-- Tá Khai thí y gian
	if(event == "OPEN_DRESS_PAINT_FITTING") then
			
		-- thí y
		local nDressBagPos = tonumber(arg0)
		DressReplaceColor : FittingOnDress(nDressBagPos)
		this:Show()
		
		-- thiªt trí sØ døng ngß¶i nào mô hình
		DressPaint_Fitting_FakeObject : SetFakeObject("");	
		DressPaint_Fitting_FakeObject : SetFakeObject("DressPaint_Player");
				
		-- b¡t ð¥u quan tâm NPC
		local npcID = Get_XParam_INT(0);
		local objCared = DataPool:GetNPCIDByServerID(npcID);
		if objCared == -1 then
			return;
		end		
		this:CareObject(objCared, 1, "DressPaint_Fitting");
	end
	
	-- quan tâm NPC
	if (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		
		--nªu cùng thß½ng nhân khoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			DressPaint_Fitting_OnHiden();								-- ??“????”????????NPC??????????????????????“????”????
		end
	end
	
	-- biªn tính
	if event == "SEX_CHANGED" and  this:IsVisible() then
		DressPaint_Fitting_FakeObject : Hide();
		DressPaint_Fitting_FakeObject : Show();
		DressPaint_Fitting_FakeObject : SetFakeObject("DressPaint_Player");
		
	elseif (event == "ADJEST_UI_POS" ) then
		DressPaint_Fitting_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		DressPaint_Fitting_Frame_On_ResetPos()
	end

end

--*******************************************************************************
-- chú ý! ! !
-- OnHiden() hàm s¯ ðóng cØa m£t biên th¶i ði¬m, s¨ không lÕi kích hoÕt'nhuµm màu truy tung'cái nút
-- OnClosed() hàm s¯ ðóng cØa m£t biên th¶i ði¬m, hµi lÕi kích hoÕt'nhuµm màu truy tung'cái nút
-- này hai cái hàm s¯ không th¬ thông døng ~~
--*******************************************************************************

----------------------------------------------------------------------------------
--
-- che d¤u
--
function DressPaint_Fitting_OnHiden()
	SetDefaultMouse();

	-- tr¸ li®u thí y ti«n trang b¸ tham s¯
	DressReplaceColor:RestoreDressPaintFitting()
	
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "DressPaint_Fitting");
	objCared = -1

	this:Hide();
end

----------------------------------------------------------------------------------
--
-- ðóng cØa
--
function DressPaint_Fitting_OnClosed()
	
	-- tr¸ li®u thí y ti«n trang b¸ tham s¯
	DressReplaceColor:RestoreDressPaintFitting()
	
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "DressPaint_Fitting");
	objCared = -1
	
	this:Hide()

end

----------------------------------------------------------------------------------
--
-- xoay tròn nhân v§t hình cái ð¥u mô hình (hß¾ng tä)
--
function DressPaint_Fitting_TurnLeft(start)
	local mouse_button = CEArg:GetValue("MouseButton");
	if(mouse_button == "LeftButton") then	
		--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n b¡t ð¥u
		if(start == 1) then
			DressPaint_Fitting_FakeObject:RotateBegin(-0.3);
		--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n kªt thúc
		else
			DressPaint_Fitting_FakeObject:RotateEnd();
		end
	end
end

----------------------------------------------------------------------------------
--
--xoay tròn nhân v§t hình cái ð¥u mô hình (hß¾ng hæu)
--
function DressPaint_Fitting_TurnRight(start)
	local mouse_button = CEArg:GetValue("MouseButton");
	if(mouse_button == "LeftButton") then	
		--hß¾ng hæu xoay tròn b¡t ð¥u
		if(start == 1) then
			DressPaint_Fitting_FakeObject:RotateBegin(0.3);
		--hß¾ng hæu xoay tròn kªt thúc
		else
			DressPaint_Fitting_FakeObject:RotateEnd();
		end
	end
end

function DressPaint_Fitting_Frame_On_ResetPos()
  DressPaint_Fitting_Frame:SetProperty("UnifiedPosition", g_DressPaint_Fitting_Frame_UnifiedPosition);
end
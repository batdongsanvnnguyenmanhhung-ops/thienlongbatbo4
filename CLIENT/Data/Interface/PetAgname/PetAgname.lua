local g_petNum = -1;

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_PetAgname_Frame_UnifiedXPosition;
local g_PetAgname_Frame_UnifiedYPosition;

function PetAgname_PreLoad()
	this:RegisterEvent("OPEN_PET_AGNAME");
	this:RegisterEvent("CLOSE_PET_AGNAME");
	this:RegisterEvent("PET_CHANGE");

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function PetAgname_OnLoad()
	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_PetAgname_Frame_UnifiedXPosition	= PetAgname_Frame : GetProperty("UnifiedXPosition");
	g_PetAgname_Frame_UnifiedYPosition	= PetAgname_Frame : GetProperty("UnifiedYPosition");
end

-- OnEvent
function PetAgname_OnEvent(event)
	if ( event == "OPEN_PET_AGNAME" ) then
		g_petNum = tonumber(arg0);
		if(g_petNum<0)then
			return
		end
		this:TogleShow();
		PetAgname_UpdateFrame();
	end
	
	if ( event == "CLOSE_PET_AGNAME" ) then
		this:Hide();
	end

	if ( event == "PET_CHANGE" and this:IsVisible()) then
		if(g_petNum ~= tonumber(arg0)) then
			g_petNum = tonumber(arg0)
			if(g_petNum<0)then
				this:Hide();
				return
			end
			PetAgname_UpdateFrame();
		end
	end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		PetAgname_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí	
		PetAgname_Frame_On_ResetPos()
	end

end

function PetAgname_UpdateFrame()
	--thanh Không
	PetAgname_Listbox:ClearListBox();

	--gia nh§p t¤t cä danh hi®u danh
	local nAgnameNum = Pet:GetTitleNum(g_petNum);
	
	local i;
	for i=1, nAgnameNum do
		local szAgnameName = Pet:EnumTitleByIdx(g_petNum, i-1,"name");
		PetAgname_Listbox:AddItem(szAgnameName, i);	
	end
	
	--trß¾c m£t bi¬u hi®n danh hi®u
	PetAgname_Currently:SetText( "" .. Pet:GetCurrentTitle(g_petNum,"name") );
	PetAgname_Explain:SetText( "".. Pet:GetCurrentTitle(g_petNum,"desc"));
end


function PetAgnameListBox_Selected()
	local nSelIndex = PetAgname_Listbox:GetFirstSelectItem();
	local nAgnameNum = Pet:GetTitleNum(g_petNum);
	
	if(nSelIndex-1 < 0 or nSelIndex-1 >= nAgnameNum) then 
		return;
	end
	
	--thiªt trí trß¾c m£t danh hi®u giäi thích
	PetAgname_Explain:SetText( Pet:EnumTitleByIdx(g_petNum,nSelIndex-1,"desc"));

end

function PetAgname_ChangeBtn_Clicked()
	local nSelIndex = PetAgname_Listbox:GetFirstSelectItem();
	local nAgnameNum = Pet:GetTitleNum(g_petNum);
	
	if(nSelIndex-1 < 0 or nSelIndex-1 >= nAgnameNum) then 
		return;
	end

	Pet:PetAskChangeCurrentTitle(g_petNum,nSelIndex-1);
	this:Hide();
end

function PetAgname_HideTitle_Clicked()

	PetAgname_Currently:SetText( "");
	Pet:SetNullCurTitle(g_petNum);
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function PetAgname_Frame_On_ResetPos()

	PetAgname_Frame : SetProperty("UnifiedXPosition", g_PetAgname_Frame_UnifiedXPosition);
	PetAgname_Frame : SetProperty("UnifiedYPosition", g_PetAgname_Frame_UnifiedYPosition);

end
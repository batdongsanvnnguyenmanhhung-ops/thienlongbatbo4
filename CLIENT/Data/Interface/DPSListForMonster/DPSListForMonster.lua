-- !!!reloadscript =DPSListForMonster
local g_DPSListForMonster_Frame_UnifiedPosition

function DPSListForMonster_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("ADJEST_UI_POS" )
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED" )
	this:RegisterEvent("SCENE_TRANSED", true)
end

function DPSListForMonster_OnLoad()
	g_DPSListForMonster_Frame_UnifiedPosition=DPSListForMonster_Frame:GetProperty("UnifiedPosition")
	--´°¿Ú¼ÓÔØÊ±¶¯Ì¬µÄ²åÈëÁÐ....Ö±½ÓÔÚxmlÀïÅäÖÃÁÐµÄ»°ÎÞ·¨ÒýÓÃ×Öµä....
	DPSListForMonster_List:AddColumn( "V¸ thÑ", 0, 0.1 );
	DPSListForMonster_List:AddColumn( "Tên", 1, 0.3 );
	DPSListForMonster_List:AddColumn( "C¤p b§c", 2, 0.1 );
	DPSListForMonster_List:AddColumn( "Môn phái", 3, 0.2 );
	DPSListForMonster_List:AddColumn( "Thß½ng t±n lßþng", 4, 0.3 );
	
	DPSListForMonster_List:SetProperty( "ColumnsSizable", "False" );
	DPSListForMonster_List:SetProperty( "ColumnsAdjust", "True" );
	DPSListForMonster_List:SetProperty( "ColumnsMovable", "False" );
end

function DPSListForMonster_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0)== 2023110701 then
		-- if this:IsVisible() then
		-- else
			
		-- end
		DPSListForMonster_Update();
	elseif event == "UI_COMMAND" and tonumber(arg0)== 2023110702 then
		this:Hide();
	elseif event == "SCENE_TRANSED" then
		this:Hide();
	elseif event == "ADJEST_UI_POS" then
		DPSListForMonster_Frame_On_ResetPos()
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		DPSListForMonster_Frame_On_ResetPos()
	end

end

function DPSListForMonster_Update()
	this:Show()
	-- local szMonsterName = DataPool:DSPMonster_BasicInfo();
	DPSListForMonster_Title:SetText("#gFF0FA0Trß¶ng Cänh Quái v§t DPSm£t bän");
	local nCurRank,nCurDamage = DataPool:DSPMonster_GetSelfRank()
	if nCurRank <= 0 then
		DPSListForMonster_Info1:SetText("#YThñc lñc không ðü, không thßþng bäng")
	else
		DPSListForMonster_Info1:SetText(string.format("Trß¾c m£t v¸ thÑ: #G%d  trß¾c m£t thß½ng t±n lßþng: #G%d",nCurRank,nCurDamage))
	end
	--Çå¿ List¿Ø¼þÖÐµÄÄÚÈÝ....
	DPSListForMonster_List:RemoveAllItem();
	local nCount = DataPool:DSPMonster_GetCount();
	if nCount <= 0 then
		return
	end
	local nRank = 1;
	for i = 1,nCount do
		local isValid,szName,nDamage,nLevel,nMenPai = DataPool:DSPMonster_GetData(i - 1)
		if isValid == 1 then
			DPSListForMonster_List:AddNewItem( "#cffcc00"..tostring(nRank), 0, i-1 );
			DPSListForMonster_List:AddNewItem( "#B"..szName, 1, i-1 );
			DPSListForMonster_List:AddNewItem( "#B"..tostring(nLevel), 2, i-1 );
			DPSListForMonster_List:AddNewItem( "#B"..DPSListForMonster_GetMenPaiText(nMenPai), 3, i-1 );
			DPSListForMonster_List:AddNewItem( "#Y"..tostring(nDamage), 4, i-1 );
			
			nRank = nRank + 1
		end
	end
end

function DPSListForMonster_OnDoubleClick()
	local nSelIndex = DPSListForMonster_List:GetSelectItem();
	if nSelIndex >= 0 then
		local isValid,szName,nDamage,nLevel,nMenPai = DataPool:DSPMonster_GetData(nSelIndex)
		if isValid == 1 then
			DataPool:ShowChatInfo( szName );
		end
	end
end


function DPSListForMonster_GetMenPaiText(nMenPai)
	-- µÃµ½ÃÅÅÉÃû³Æ.
	local strName = "Tñ do"
	if(0 == nMenPai) then
		strName = "Thiªu Lâm";

	elseif(1 == nMenPai) then
		strName = "Minh Giáo";

	elseif(2 == nMenPai) then
		strName = "Cái Bang";

	elseif(3 == nMenPai) then
		strName = "Võ Ðang";

	elseif(4 == nMenPai) then
		strName = "Nga Mi";

	elseif(5 == nMenPai) then
		strName = "Tinh Túc";

	elseif(6 == nMenPai) then
		strName = "Thiên Long";

	elseif(7 == nMenPai) then
		strName = "Thiên S½n";

	elseif(8 == nMenPai) then
		strName = "Tiêu Dao";

	elseif(9 == nMenPai) then
		strName = "Tñ do";

	elseif(10== nMenPai) then
		strName = "Mµ Dung";
		
	elseif(11== nMenPai) then
		strName = "Ðß¶ng Môn";
		
	elseif(12== nMenPai) then
		strName = "QuÖ C¯c";
		
	elseif(13== nMenPai) then
		strName = "Ðào Hoa Ðäo";
		
	elseif(14== nMenPai) then
		strName = "Tuy®t tình c¯c";
	elseif(15== nMenPai) then
		strName = "Ác nhân c¯c";		
	end
	return strName
end
function DPSListForMonster_UpdataInfo()
	local nCurRank,nCurDamage = DataPool:DSPMonster_GetSelfRank()
	if nCurRank <= 0 then
		PushDebugMessage("Không · bäng ðan thßþng không th¬ lînh thß·ng cho")
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("AskPrize")
		Set_XSCRIPT_ScriptID(900120)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
function DPSListForMonster_OnHidden()
	this:Hide();
end

function DPSListForMonster_Frame_On_ResetPos()
	DPSListForMonster_Frame:SetProperty("UnifiedPosition", g_DPSListForMonster_Frame_UnifiedPosition)
end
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
	--¥∞ø⁄º”‘ÿ ±∂ØÃ¨µƒ≤Â»Î¡–....÷±Ω”‘⁄xml¿Ô≈‰÷√¡–µƒª∞Œﬁ∑®“˝”√◊÷µ‰....
	DPSListForMonster_List:AddColumn( "V∏ th—", 0, 0.1 );
	DPSListForMonster_List:AddColumn( "TÍn", 1, 0.3 );
	DPSListForMonster_List:AddColumn( "C§p bßc", 2, 0.1 );
	DPSListForMonster_List:AddColumn( "MÙn ph·i", 3, 0.2 );
	DPSListForMonster_List:AddColumn( "ThﬂΩng t±n lﬂ˛ng", 4, 0.3 );
	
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
	DPSListForMonster_Title:SetText("#gFF0FA0Trﬂ∂ng C‰nh Qu·i vßt DPSm£t b‰n");
	local nCurRank,nCurDamage = DataPool:DSPMonster_GetSelfRank()
	if nCurRank <= 0 then
		DPSListForMonster_Info1:SetText("#YThÒc lÒc khÙng ¸, khÙng thﬂ˛ng b‰ng")
	else
		DPSListForMonster_Info1:SetText(string.format("Trﬂæc m£t v∏ th—: #G%d  trﬂæc m£t thﬂΩng t±n lﬂ˛ng: #G%d",nCurRank,nCurDamage))
	end
	--«Âø†Listøÿº˛÷–µƒƒ⁄»›....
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
	-- µ√µΩ√≈≈…√˚≥∆.
	local strName = "TÒ do"
	if(0 == nMenPai) then
		strName = "Thi™u L‚m";

	elseif(1 == nMenPai) then
		strName = "Minh Gi·o";

	elseif(2 == nMenPai) then
		strName = "C·i Bang";

	elseif(3 == nMenPai) then
		strName = "Vı –ang";

	elseif(4 == nMenPai) then
		strName = "∂Î·“";

	elseif(5 == nMenPai) then
		strName = "Tinh T˙c";

	elseif(6 == nMenPai) then
		strName = "ThiÍn Long";

	elseif(7 == nMenPai) then
		strName = "ThiÍn SΩn";

	elseif(8 == nMenPai) then
		strName = "TiÍu Dao";

	elseif(9 == nMenPai) then
		strName = "TÒ do";

	elseif(10== nMenPai) then
		strName = "Mµ Dung";
		
	elseif(11== nMenPai) then
		strName = "–ﬂ∂ng MÙn";
		
	elseif(12== nMenPai) then
		strName = "Qu÷ CØc";
		
	elseif(13== nMenPai) then
		strName = "–‡o Hoa –‰o";
		
	elseif(14== nMenPai) then
		strName = "TuyÆt tÏnh cØc";
	elseif(15== nMenPai) then
		strName = "¡c nh‚n cØc";		
	end
	return strName
end
function DPSListForMonster_UpdataInfo()
	local nCurRank,nCurDamage = DataPool:DSPMonster_GetSelfRank()
	if nCurRank <= 0 then
		PushDebugMessage("KhÙng ∑ b‰ng an thﬂ˛ng khÙng th¨ lÓnh thﬂ∑ng cho")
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
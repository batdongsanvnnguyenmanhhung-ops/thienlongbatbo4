--»ªÉ½ÂÛ½£¸öÈËÈü»ı·Ö½çÃæ´¦Àí½Å±¾
--×÷Õß£ºÂíÁÁ
--Ê±¼ä£º2010-1-19

local g_MenPaiCount = 15; --´ÓÈĞ menpai15 mptodo
--===============================================
-- OnLoad()
--===============================================
function HuaShanGRMatchMulti_PreLoad()
	this:RegisterEvent("REFRESH_HUASHANGRMATCH_SCORE");
	this:RegisterEvent("SHOW_HUASHANGRMATCH_SCORE_M");
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
end

function HuaShanGRMatchMulti_OnLoad()
	HuaShanGRMatchMulti_List:SetProperty( "ColumnsSizable", "False" );
	HuaShanGRMatchMulti_List:SetProperty( "ColumnsAdjust", "True" );
	HuaShanGRMatchMulti_List:SetProperty( "ColumnsMovable", "False" );
end

function HuaShanGRMatchMulti_OnHiden()
    Match:CloseHuaShanGRMatchScoreMultiTable();
end
--===============================================
-- OnEvent()
--===============================================
function HuaShanGRMatchMulti_OnEvent(event)
	
	if( event == "SHOW_HUASHANGRMATCH_SCORE_M" ) then
		if arg0 == "0" and this:IsVisible() then
			this:Hide();
		elseif arg0 == "0" and this:IsVisible() == false then
			--do nothing
		else
			this:Show();
			HuaShanGRMatchMulti_GetData();
		end
	elseif ( event == "REFRESH_PHOENIXPLAINWAR_SCORE" and this:IsVisible() ) then
		HuaShanGRMatchMulti_GetData();
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then

			this:Hide();

	end
end
--===============================================
-- ¹Ø±Õ¸´ºÏ´°¿Ú
--===============================================
function HuaShanGRMatchMulti_Close()
	Match:CloseHuaShanGRMatchScoreMultiTable();
end
--===============================================
--»ñÈ¡¸´ºÏ´°¿ÚµÄ³É¼¨
--===============================================
function HuaShanGRMatchMulti_GetData()
	HuaShanGRMatchMulti_List:RemoveAllItem();
	for i = 0, 9 do
		local ret,szName,nLevel,nMenPai,nScore,nKillCount,nDieCount = Match:GetHuaShanGRMatchScore(i);
		if ret == 1 and szName ~= "" and nMenPai ~= 9 and nMenPai >= 0 and nMenPai <= g_MenPaiCount then
			local szMenPai = HuaShanGRMatchMulti_Id2MenPai(nMenPai)
			HuaShanGRMatchMulti_SetInterface( i, szName, nLevel, szMenPai, nScore, nKillCount,nDieCount)
		end
	end
end
--===============================================
--ID×ªÃÅÅÉ
--===============================================
function HuaShanGRMatchMulti_Id2MenPai(nMenpaiId)
	local szMenpai = "Môn phái có v¤n ğ«"
	if nMenpaiId == 0  then
		szMenpai = "Thiªu Lâm"
	elseif nMenpaiId == 1  then
		szMenpai = "Minh Giáo"
	elseif nMenpaiId == 2  then
		szMenpai = "Cái Bang"
	elseif nMenpaiId == 3  then
		szMenpai = "Võ Ğang"
	elseif nMenpaiId == 4  then
		szMenpai = "Nga Mi"
	elseif nMenpaiId == 5  then
		szMenpai = "Tinh Túc"
	elseif nMenpaiId == 6  then
		szMenpai = "Thiên Long"
	elseif nMenpaiId == 7  then
		szMenpai = "Thiên S½n"
	elseif nMenpaiId == 8  then
		szMenpai = "Tiêu Dao"
	elseif nMenpaiId == 9 then 
		szMenpai = "Tñ do"
	elseif nMenpaiId == 10 then 
		szMenpai = "Mµ Dung Thª Gia"
	elseif nMenpaiId == 11 then
		szMenpai = "Ğß¶ng Môn"
	elseif nMenpaiId == 12 then
		szMenpai = "QuÖ C¯c"
	elseif nMenpaiId == 13 then
		szMenpai = "Ğào Hoa Ğäo" --ÌÒ»¨µº
	elseif nMenpaiId == 14 then
		szMenpai = "Tuy®t Tình" 
	elseif nMenpaiId == 15 then
		szMenpai = "Ác Nhân C¯c" 
	end	
	return szMenpai	
end
--===============================================
--Éè¶¨½çÃæµÄÏÔÊ¾
--===============================================
function HuaShanGRMatchMulti_SetInterface(index, szName, nLevel, szMenPai, nScore, nKillCount,nDieCount)

	HuaShanGRMatchMulti_List:AddNewItem( "#Y"..index+1, 0, index );
	HuaShanGRMatchMulti_List:AddNewItem( szMenPai, 1, index );	
	HuaShanGRMatchMulti_List:AddNewItem( nLevel, 2, index );
	HuaShanGRMatchMulti_List:AddNewItem( szName, 3, index );
	HuaShanGRMatchMulti_List:AddNewItem( nScore, 4, index );
	HuaShanGRMatchMulti_List:AddNewItem( nKillCount, 5, index );
	HuaShanGRMatchMulti_List:AddNewItem( nDieCount, 6, index );
end


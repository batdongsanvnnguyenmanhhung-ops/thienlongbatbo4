--******************************************
--Tân Sát tinh bän sao	Ngß¶i ch½i vi tích phân m£t biên
--create by  limengyue 
--2022-07-29
--******************************************

local g_ShaXing_Tips_Frame_UnifiedXPosition;
local g_ShaXing_Tips_Frame_UnifiedYPosition;


--phøc vø khí b¤t truy«n tñ ði¬n  trñc tiªp truy«n ðánh s¯ nêu lên
local g_ShaXing_Tips_BossIdxList = 
{
	[1] = {tips="#{XSX_220705_357}"},--??????????“????”??????????????????
	[2] = {tips="#{XSX_220705_358}"},--??????????????????????????? 
	[3] = {tips="#{XSX_220705_359}"},--?????????????????????????????????? 
	[4] = {tips="#{XSX_220705_364}"},--#W????????#R????#W????????????#G????#W?
}


--=========================================================
--PreLoad
--=========================================================
function ShaXing_Tips_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	--khoäng cách NPCkhoäng cách
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	
	--thiªt trß¶ng cänh sñ ki®n
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("SCENE_TRANSED");
	this:RegisterEvent("PLAYER_LEAVE_WORLD");
end

--=========================================================
--OnLoad
--=========================================================
function ShaXing_Tips_OnLoad()
	g_ShaXing_Tips_Frame_UnifiedXPosition	= ShaXing_Tips : GetProperty("UnifiedXPosition");
	g_ShaXing_Tips_Frame_UnifiedYPosition	= ShaXing_Tips : GetProperty("UnifiedYPosition");
end

--=========================================================
--tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--=========================================================
function ShaXing_Tips_On_ResetPos()

	
	ShaXing_Tips : SetProperty("UnifiedXPosition", g_ShaXing_Tips_Frame_UnifiedXPosition);
	ShaXing_Tips : SetProperty("UnifiedYPosition", g_ShaXing_Tips_Frame_UnifiedYPosition);

end

--=========================================================
--OnEvent
--=========================================================
function ShaXing_Tips_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 89331105 ) then
		--Tá Khai m£t biên
		if(IsWindowShow("ShaXing_Tips")) then
			CloseWindow("ShaXing_Tips", true)
		end
		ShaXing_Tips_Open(Get_XParam_INT(0))
	end
	-- cØa s± biªn hóa
	if (event=="PLAYER_LEAVE_WORLD") then
		if( this:IsVisible() ) then
			this:Hide()
		end
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		ShaXing_Tips_On_ResetPos();
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED" ) then	
		ShaXing_Tips_On_ResetPos();
    elseif (event == "HIDE_ON_SCENE_TRANSED" ) then
       ShaXing_Tips_Close()
	elseif (event=="PLAYER_LEAVE_WORLD") then
		if( this:IsVisible() ) then
			this:Hide()
		end
    end	
end

--=========================================================
--Tá Khai m£t biên
--=========================================================
function ShaXing_Tips_Open(nTipsIdx)
	if nTipsIdx < 0 then
		--ðóng cØa m£t biên
		ShaXing_Tips_Close()
	else
		if g_ShaXing_Tips_BossIdxList[nTipsIdx] then
			ShaXing_Tips_Text:SetText(g_ShaXing_Tips_BossIdxList[nTipsIdx].tips)
			this:Show()
		end
	end

end
--=========================================================
--ðóng cØa m£t biên
--=========================================================
function ShaXing_Tips_Close()
	this:Hide()
end
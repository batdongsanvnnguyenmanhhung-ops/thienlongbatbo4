--******************************************
--Tân Sát tinh bän sao	Ngß¶i ch½i vi tích phân m£t biên
--create by  limengyue 
--2022-07-29
--******************************************

local g_ShaXingDaojishi_Frame_UnifiedXPosition;
local g_ShaXingDaojishi_Frame_UnifiedYPosition;

--vi tích phân MDgiá tr¸
local g_ShaXingDaojishi_MD = 769
local g_ShaXingDaojishi_SelectBossIdx = -1	--??boss??
--ghi chú xem   cûng không trích dçn
local g_ShaXingDaojishi_BossIdxList = 
{
	[1] = {nName="T¯ng Khß½ng"},
	[2] = {nName="Lß Quân D§t"},
	[3] = {nName="Lý Khôi"},
	[4] = {nName="L² Chí Sinh"},
	[5] = {nName="Quan Th¸nh"},
	[6] = {nName="Ngô Vînh"},
	[7] = {nName="Công Tôn Thánh"},
}
local g_ShaXingDaojishi_RandomList = 
{
	[1] = {nwarning="Liên tøc b¦y r§p",nName="#{XSX_220705_262}"},
	[2] = {nwarning="Thêm huyªt Khuyên",nName="#{XSX_220705_263}"},
	[3] = {nwarning="Giäm Tr¸ Li®u",nName="#{XSX_220705_264}"},
	[4] = {nwarning="H¤p lam",nName="#{XSX_220705_265}"},
	[5] = {nwarning="Mê muµi",nName="#{XSX_220705_266}"},
}


--=========================================================
--PreLoad
--=========================================================
function ShaXingDaojishi_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("XINSHAXING_MINI");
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
function ShaXingDaojishi_OnLoad()
	g_ShaXingDaojishi_Frame_UnifiedXPosition	= ShaXingDaojishi : GetProperty("UnifiedXPosition");
	g_ShaXingDaojishi_Frame_UnifiedYPosition	= ShaXingDaojishi : GetProperty("UnifiedYPosition");
end

--=========================================================
--tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--=========================================================
function ShaXingDaojishi_On_ResetPos()

	
	ShaXingDaojishi : SetProperty("UnifiedXPosition", g_ShaXingDaojishi_Frame_UnifiedXPosition);
	ShaXingDaojishi : SetProperty("UnifiedYPosition", g_ShaXingDaojishi_Frame_UnifiedYPosition);

end

--=========================================================
--OnEvent
--=========================================================
function ShaXingDaojishi_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 89331103 ) then
		--Tá Khai m£t biên
		if(IsWindowShow("ShaXingDaojishi")) then
			CloseWindow("ShaXingDaojishi", true)
		end
		if Get_XParam_INT(0) >= 0 then --???boss
			ShaXingDaojishi_Open(Get_XParam_INT(0),Get_XParam_INT(1),Get_XParam_INT(2),Get_XParam_INT(3),Get_XParam_INT(4),Get_XParam_INT(5),Get_XParam_INT(6),Get_XParam_INT(7))
		end
	end
	-- cØa s± biªn hóa
	if (event == "XINSHAXING_MINI" ) then
		if arg0=="1" then
			ShaXingDaojishi_Mini_Show(tonumber(arg1))
		end
	end
	if (event=="PLAYER_LEAVE_WORLD") then
		if( this:IsVisible() ) then
			this:Hide()
		end
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		ShaXingDaojishi_On_ResetPos();
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED" ) then	
		ShaXingDaojishi_On_ResetPos();
    elseif (event == "HIDE_ON_SCENE_TRANSED" ) then
       ShaXingDaojishi_Close()
	elseif (event=="PLAYER_LEAVE_WORLD") then
		if( this:IsVisible() ) then
			this:Hide()
		end
    end	
end

--=========================================================
--Tá Khai m£t biên
--=========================================================
function ShaXingDaojishi_Open(nSelectBossIdx,nBossIdx,nPoint,nRandomList,bRandom1,bRandom2,bRandom3,bRandom4)
	g_ShaXingDaojishi_SelectBossIdx = nSelectBossIdx
	--trÕm ki¬m soát tin tÑc
	local nGuanqia = "Mµt"
	if nSelectBossIdx == 2 then
		nGuanqia = "Hai"
	elseif nSelectBossIdx == 3 then
		nGuanqia = "Ba"
	elseif nSelectBossIdx == 4 then
		nGuanqia = "B¯n"
	end
	ShaXingDaojishi_DragTitle:SetText(ScriptGlobal_Format("#{XSX_220705_111}",nGuanqia));
	
	--trß¾c m£t luy kª vi tích phân
	local nMDPoint = DataPool:GetPlayerMission_DataRound(g_ShaXingDaojishi_MD)
	ShaXingDaojishi_Score:SetText(ScriptGlobal_Format("#{XSX_220705_119}",tostring(nMDPoint)));
	--møc tiêu
	ShaXingDaojishi_Text:SetText(ScriptGlobal_Format("#{XSX_220705_112}",g_ShaXingDaojishi_BossIdxList[nBossIdx].nName));
	--thông quan thß·ng cho
	ShaXingDaojishi_Text2:SetText(ScriptGlobal_Format("#{XSX_220705_117}",tostring(nPoint)));
	--n½i sân tin tÑc
	local g_ShaXing_RandomIdxList={1,2,3,4}
	g_ShaXing_RandomIdxList[1] = math.mod(nRandomList,100)
	g_ShaXing_RandomIdxList[2] = math.floor(math.mod(nRandomList,10000)/100)  
	g_ShaXing_RandomIdxList[3] = math.floor(math.mod(nRandomList,1000000)/10000)  
	g_ShaXing_RandomIdxList[4] = math.floor(math.mod(nRandomList,100000000)/1000000) 
	local nRandomMSg = ""
	if bRandom1 > 0 then
		nRandomMSg=nRandomMSg..g_ShaXingDaojishi_RandomList[g_ShaXing_RandomIdxList[1]].nName.." "
	end
	if bRandom2 > 0 then
		nRandomMSg=nRandomMSg..g_ShaXingDaojishi_RandomList[g_ShaXing_RandomIdxList[2]].nName.." "
	end
	if bRandom3 > 0 then
		nRandomMSg=nRandomMSg..g_ShaXingDaojishi_RandomList[g_ShaXing_RandomIdxList[3]].nName.." "
	end
	if bRandom4 > 0 then
		nRandomMSg=nRandomMSg..g_ShaXingDaojishi_RandomList[g_ShaXing_RandomIdxList[4]].nName.." "
	end	
	--PushDebugMessage("test name="..nRandomMSg);
	--tên Vi Không th¶i ði¬m bi¬u hi®n tÕm vô
	if nRandomMSg == "" then
		nRandomMSg = "#{XSX_220705_281}"
	end
	
	ShaXingDaojishi_Text4:SetText(nRandomMSg);
	this:Show()
end
--=========================================================
--ðóng cØa m£t biên
--=========================================================
function ShaXingDaojishi_Close()

end
--=========================================================
--c¡t ðªn mini
--=========================================================
function ShaXingDaojishi_OpenMini()

	this:Hide()
	PushEvent("XINSHAXING_MINI",0,g_ShaXingDaojishi_SelectBossIdx)
end
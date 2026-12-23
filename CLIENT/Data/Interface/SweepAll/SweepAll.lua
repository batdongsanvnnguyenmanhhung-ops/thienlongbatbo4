-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_SweepAll_Frame_UnifiedXPosition;
local g_SweepAll_Frame_UnifiedYPosition;

local g_nContentButton = {}

--dña theo càn quét c¤p b§c tiªn hành s¡p xªp tñ
local g_SweepAll_Index = {}

local g_SweepAll_DoubleStartTime = 20201105
local g_SweepAll_DoubleEndTime   = 20201220

local g_SweepAll_GaoXiaofbid = 0
local g_SweepAll_GaoXiao_idx = {1,2,4,7,9}
local g_SweepAll_GaoXiao_tips = {"#{GXB_220725_21}","#{GXB_220725_15}","#{GXB_220725_18}","#{GXB_220725_19}","#{GXB_220725_20}"}
function SweepAll_PreLoad()
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);

	this:RegisterEvent("SHOW_SECKILL_LIST")
	this:RegisterEvent("OPEN_SECKILL_LIST")
end

function SweepAll_OnLoad()
	g_SweepAll_Frame_UnifiedXPosition	= SweepAll_Frame : GetProperty("UnifiedXPosition");
	g_SweepAll_Frame_UnifiedYPosition	= SweepAll_Frame : GetProperty("UnifiedYPosition");
end

-- OnEvent
function SweepAll_OnEvent(event)
	if (event == "OPEN_SECKILL_LIST" ) then
		if not this:IsVisible() then
			SendSecKillDataMsg()
		end

	elseif(event == "SHOW_SECKILL_LIST" ) then
		if not this:IsVisible() then
			this:Show()
			SweepAll_On_Open()
		end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		SweepAll_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		SweepAll_Frame_On_ResetPos()
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		SweepAll_OnClosed()
	end
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function SweepAll_Frame_On_ResetPos()
	SweepAll_Frame : SetProperty("UnifiedXPosition", g_SweepAll_Frame_UnifiedXPosition);
	SweepAll_Frame : SetProperty("UnifiedYPosition", g_SweepAll_Frame_UnifiedYPosition);
end

--=================================================
--Tá Khai càn quét m£t biên
--==================================================
function SweepAll_On_Open()
	local isInSecKill,FubenID,BossIndex,DoubleExp = GetSecKillData()
	local SecKillFubenCount = GetSecKillFuBenCount()

	SweepAll_List:CleanAllElement("SweepAll")
	g_nContentButton = {}
	local nPint = 0
	for a = 0, SecKillFubenCount - 1 do
		local Id, IconName,FubenName,needLevel,LowSecKillNum,HightSecKillNum,SecKillNeedNumType,SecKillNeedNum,CanDoubleExp, numYuanbao, ActionID, fubenIndexID, gaoxiaofbid = EnumSecKillTable(a)
		nPint = nPint +HightSecKillNum
	end
	for i = 0, SecKillFubenCount - 1 do
		local Id, IconName,FubenName,needLevel,LowSecKillNum,HightSecKillNum,SecKillNeedNumType,SecKillNeedNum,CanDoubleExp, numYuanbao, ActionID, fubenIndexID, gaoxiaofbid = EnumSecKillTable(i)
		
		
		local ItemBar = SweepAll_List:AddItemElement( "SweepButton", "LEFT", "SweepAll","" ,"")
		ItemBar:SetProperty("SuperBarButtonHover","SuperBarHoverSection")

		--set:hdrc_02 image:hdrc_02_chuju
		if IconName ~= nil and IconName ~= "" then
			local sPos,_ = string.find(IconName," ");
			local IconImageSet = string.sub(IconName,5,sPos-1);
			local IconIamge = string.sub(IconName,sPos+7)
			if nil ~= IconImageSet and nil ~= IconIamge then
				ItemBar:SetImage1(IconImageSet,IconIamge)
				ItemBar:SetImage1Show()
			end
		end

		ItemBar:SetImage2Hide()

		ItemBar:SetText1( "#G"..FubenName )
		ItemBar:SetText2( "#G"..needLevel )

		ItemBar:SetImage2Hide()
		
		-- if fubenIndexID == gaoxiaofbid then
			-- ItemBar:SetImage3Show() 
			-- SweepAll_Currency_Text3:SetText(ScriptGlobal_Format("#{GXB_220725_09}",FubenName)) 
		-- end

		-- if gaoxiaofbid > 0 then
			-- SweepAll_Explain:SetText("#{GXB_220725_08}")	
			-- g_SweepAll_GaoXiaofbid = gaoxiaofbid
			-- local tblidx = 0
			-- for i = 1, table.getn(g_SweepAll_GaoXiao_idx) do
				-- if(1 == DataPool:GetPlayerMission_DataBinary(1525,g_SweepAll_GaoXiao_idx[i])) then
					-- tblidx = i
				-- end
				-- if(1 == DataPool:GetPlayerMission_DataBinary(1546,g_SweepAll_GaoXiao_idx[i])) then
					-- tblidx = i
			   	-- end 
			-- end	
			-- if tblidx > 0  then
				-- SweepAll_Currency_Text3:SetToolTip(g_SweepAll_GaoXiao_tips[tblidx])	
			-- else
				-- SweepAll_Currency_Text3:SetToolTip("")	
			-- end
		-- else
			SweepAll_Explain:SetText("#{FBSD_150126_11}")	
			SweepAll_Currency_Text3:SetText("")		
			SweepAll_Currency_Text3:SetToolTip("")	

		-- end
		if SecKillNeedNumType == 2 then
			-- ItemBar:SetImage3("GuiShi_Clue_1","ClueType5")
			-- ItemBar:SetImage3Show()
			local str = ScriptGlobal_Format("#{SDXG_20210624_28}", SecKillNeedNum)
			if nPint < SecKillNeedNum then
				ItemBar:SetText3( "#cff0000"..str)
			else
				ItemBar:SetText3( "#G"..str)
			end
		else
			-- ItemBar:SetImage3("GuiShi_Clue_1","ClueType1")
			-- ItemBar:SetImage3Show()
			local str = ScriptGlobal_Format("#{SDXG_20210624_27}", SecKillNeedNum)
			if nPint < SecKillNeedNum then
				ItemBar:SetText3( "#cff0000"..str )
			else
				ItemBar:SetText3( "#G"..str)
			end
		end

		local Number = fubenIndexID
		local Micount = Number - GetCampaignCountNum( Id )
		if Micount == 0 then
			ItemBar:SetText4( "#cff0000"..tostring(Micount).."/"..tostring(Number) )
		else
			ItemBar:SetText4( "#G"..tostring(Micount).."/"..tostring(Number) )
		end

		ItemBar:SetText5("")
		ItemBar:SetCheckButton1Hide()

		ItemBar:SetButton1Show()
		ItemBar:SetButton1Text("#{FBSD_150126_66}")
		ItemBar:SetButton1Tips("#{FBSD_150126_19}")
	--	if Micount == 0 then
	--		ItemBar:SetButton1State(false)
	--	end

		table.insert(g_nContentButton,ItemBar);
	end
	SweepAll_Currency_Text1:SetText(ScriptGlobal_Format("#{SDXG_20210624_15}", nPint))
	SweepAll_Currency_Text2:SetText(ScriptGlobal_Format("#{SDXG_20210624_26}", nPint))
	local Index = SecKillGetIndex(FubenID)

	if isInSecKill == 1 and Index ~= -1 and Index < table.getn(g_nContentButton) then
	--	g_nContentButton[Index+1]:SetButton1State(true)
		if DoubleExp == 1 then
			g_nContentButton[Index+1]:SetButton1Text("#{FBSD_150126_68}")
			g_nContentButton[Index+1]:SetButton1Tips("#{FBSD_150126_21}")
		elseif DoubleExp == 2 then
			g_nContentButton[Index+1]:SetButton1Text("#{FBSD_220704_09}")
			g_nContentButton[Index+1]:SetButton1Tips("#{FBSD_220704_10}")
		else
			g_nContentButton[Index+1]:SetButton1Text("#{FBSD_150126_67}")
			g_nContentButton[Index+1]:SetButton1Tips("#{FBSD_150126_20}")
		end

		local IconName,FubenName,needLevel,LowSecKillNum,HightSecKillNum,SecKillNeedNumType,SecKillNeedNum,CanDoubleExp = GetSecKillInfoByIndex(FubenID)
		local strTemp
		if SweepAll_CheckHuoDongTime() > 0 then
			strTemp = ScriptGlobal_Format("#{FBSD_200805_03}",FubenName)
		else
			strTemp = ScriptGlobal_Format("#{FBSD_150126_73}",FubenName)
		end

		SweepAll_Explain1:SetText(strTemp)
	else
		if SweepAll_CheckHuoDongTime() > 0 then
			SweepAll_Explain1:SetText("#{FBSD_200805_02}")
		else
			SweepAll_Explain1:SetText("#{FBSD_150126_72}")
		end
	end
	
	SweepAll_List:Flash()
end

--ði¬m ðánh càn quét cái nút
function SweepAll_OnButtonClick()
	local isInSecKill,FubenID,BossIndex,DoubleExp ,MoneySweep= GetSecKillData()
	local sPos,ePos = string.find(arg0, "_auto_element")
	local nIndex = tonumber(string.sub(arg0, ePos + 1, -1))

	local fubenIndexID = SecKillGetFuBenId(nIndex)

	if fubenIndexId ~= -1 then
		OpenSecKillPage(fubenIndexID,0)
	end
end

function SweepAll_OnCheckClick()
end

function SweepAll_OnClosed()
	this:Hide();
end

function SweepAll_OnItemClick()
	local sPos,ePos = string.find(arg0, "_auto_element")
	local nIndex = tonumber(string.sub(arg0, ePos + 1, -1))

	if nIndex >= 0 then
		SweepAll_SetButtonSelected(nIndex + 1)
		SweepAll_List:Flash()
	end
end

function SweepAll_SetButtonSelected(nIndex)
	for nButtonIndex = 1,table.getn(g_nContentButton) do
		if nil ~= g_nContentButton[nButtonIndex] then
			if nButtonIndex ~= nIndex then
				g_nContentButton[nButtonIndex]:SetBarButtonSelected(false)
			else
				g_nContentButton[nButtonIndex]:SetBarButtonSelected(true)
			end
		end
	end
end

function SweepAll_CheckHuoDongTime()
	--ki¬m tra hay không hoÕt ðµng th¶i gian
	local myDayTime = tonumber(GetTime2Day())
	if (myDayTime < g_SweepAll_DoubleStartTime or myDayTime > g_SweepAll_DoubleEndTime) then
		return 0
	end

	return 1
end

function SweepAll_ExplainHelp_Clicked()
	PushEvent("OPEN_SWEEPPAGE_QUEST", "SweepAll_ExplainHelp", g_SweepAll_GaoXiaofbid) 
end














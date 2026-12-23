local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;
local g_UI_NoClose = 0

local g_Acitvity_Desc = ""

--µ±Ç°ÊÇ»î¶¯¼¸
local g_CurActivity =1

local g_CurValue =0

local g_ActivityImage = {
"set:BieYeQiYu01 image:BieYeQiYu_1",
"set:BieYeQiYu01 image:BieYeQiYu_2",
"set:BieYeQiYu02 image:BieYeQiYu_3",
"set:BieYeQiYu02 image:BieYeQiYu_4",
}



function BieYe_QiYu_PreLoad()

	--ÇÐ»»³¡¾°
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

	this:RegisterEvent("UI_COMMAND")				-- ½çÃæ

	this:RegisterEvent("BIEYE_ACITVITY1_UI_OPEN")

	this:RegisterEvent("BIEYE_ACITVITY2_UI_OPEN")

	this:RegisterEvent("BIEYE_ACITVITY3_UI_OPEN")

	this:RegisterEvent("BIEYE_ACITVITY4_UI_OPEN")

	--¹Ø±Õ

end

function BieYe_QiYu_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_Frame_UnifiedXPosition	= BieYe_QiYu_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition	= BieYe_QiYu_Frame:GetProperty("UnifiedYPosition");

end

function BieYe_QiYu_OnEvent(event)
	if( event == "ADJEST_UI_POS" ) then
		BieYe_QiYu_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED") then
		BieYe_QiYu_ResetPos()
	elseif( event == "HIDE_ON_SCENE_TRANSED" ) then

		local ret =BieYeUI:IsBieYeScene()
		if ( ret == false ) then
			this:Hide()
		end
	--»î¶¯1
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 892273) then
		local CommandType = Get_XParam_INT(0)
		g_CurValue = Get_XParam_INT(1)
		local leftTime = Get_XParam_INT(2)
		g_Acitvity_Desc = Get_XParam_STR(0)
		g_CurActivity = 1

		if CommandType == 1 then
		--´ò¿ª½çÃæ
			BieYe_QiYu_OpenUI_Activity1(leftTime,g_CurValue)

		end
		if CommandType == 2 then
		--¹Ø±Õ½çÃæ
			if (this:IsVisible()) then
				this:Hide()
			end
		end
		if CommandType == 3 then
		--¸üÐÂ½çÃæ
			BieYe_QiYu_RefreshData_Activity1(leftTime,g_CurValue)
		end
	--»î¶¯3
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 892294) then
		local CommandType = Get_XParam_INT(0)
		g_CurValue = Get_XParam_INT(1)
		local leftTime = Get_XParam_INT(2)
		g_Acitvity_Desc = Get_XParam_STR(0)
		g_CurActivity = 3

		if CommandType == 1 then
		--´ò¿ª½çÃæ
			BieYe_QiYu_OpenUI_Activity3(leftTime,g_CurValue)

		end
		if CommandType == 2 then
		--¹Ø±Õ½çÃæ
			if (this:IsVisible()) then
				this:Hide()
			end
		end
		if CommandType == 3 then
		--¸üÐÂ½çÃæ
			BieYe_QiYu_RefreshData_Activity3(leftTime,g_CurValue)
		end
		--»î¶¯4
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 892280) then
		local CommandType = Get_XParam_INT(0)
		g_CurValue = Get_XParam_INT(1)
		local leftTime = Get_XParam_INT(2)
		g_Acitvity_Desc = Get_XParam_STR(0)
		g_CurActivity = 4

		if CommandType == 1 then
		--´ò¿ª½çÃæ
			BieYe_QiYu_OpenUI_Activity4(leftTime,g_CurValue)

		end
		if CommandType == 2 then
		--¹Ø±Õ½çÃæ
			if (this:IsVisible()) then
				this:Hide()
			end
		end
		if CommandType == 3 then
		--¸üÐÂ½çÃæ
			BieYe_QiYu_RefreshData_Activity4(leftTime,g_CurValue)
		end
	elseif( event == "BIEYE_ACITVITY1_UI_OPEN" ) then
		local leftTime= tonumber(arg0)
		local CurValue= tonumber(arg1)
		BieYe_QiYu_OpenUI_Activity1(leftTime,CurValue)
	elseif( event == "BIEYE_ACITVITY2_UI_OPEN" ) then
	--	local leftTime= tonumber(arg0)
	--	local CurValue= tonumber(arg1)
	--	BieYe_QiYu_OpenUI_Activity1(leftTime,CurValue)
	elseif( event == "BIEYE_ACITVITY3_UI_OPEN" ) then
		local leftTime= tonumber(arg0)
		local CurValue= tonumber(arg1)
		BieYe_QiYu_OpenUI_Activity3(leftTime,CurValue)
	elseif( event == "BIEYE_ACITVITY4_UI_OPEN" ) then
		local leftTime= tonumber(arg0)
		local CurValue= tonumber(arg1)
	--	PushDebugMessage("CurValue="..CurValue)
		BieYe_QiYu_OpenUI_Activity4(leftTime,CurValue)

	end
end

--»î¶¯Ò»
function BieYe_QiYu_OpenUI_Activity1(leftTime,CurValue)
	this:Show()
--	PushDebugMessage("#{JYQY_160810_46}")


	BieYe_QiYu_RefreshData_Activity1(leftTime,CurValue)
end

function BieYe_QiYu_RefreshData_Activity1(leftTime,CurValue)
--this:Show()
	BieYe_QiYu_DragTitle : SetText("#{JYQY_160810_46}")
	BieYe_QiYu_Image:SetProperty("Image" , g_ActivityImage[ g_CurActivity ])
	BieYe_QiYu_Text1:SetText( "Tài nguyên hi®n tÕi: ")
	BieYe_QiYu_Text2:SetText( CurValue.."/100")
	BieYe_QiYu_Info2:SetText( g_Acitvity_Desc)
	BieYe_QiYu_StopWatch:SetProperty("Timer", tostring(leftTime))
	if leftTime == 0 then
		BieYe_QiYu_StopWatchText:SetText("")
	else
		BieYe_QiYu_StopWatchText:SetText("#{JYQY_160810_52}")
	end

end
--»î¶¯Èý
function BieYe_QiYu_OpenUI_Activity3(leftTime,CurValue)
	this:Show()
	BieYe_QiYu_RefreshData_Activity3(leftTime,CurValue)
end

function BieYe_QiYu_RefreshData_Activity3(leftTime,CurValue)
--this:Show()
	BieYe_QiYu_DragTitle : SetText("#{JYQY_160810_199}")
	BieYe_QiYu_Image:SetProperty("Image" , g_ActivityImage[ g_CurActivity ])
	BieYe_QiYu_Text1:SetText( "Thu¥n thøc Vû KÛ: ")
	BieYe_QiYu_Text2:SetText( CurValue.."/100")
	BieYe_QiYu_Info2:SetText( g_Acitvity_Desc)
	BieYe_QiYu_StopWatch:SetProperty("Timer", tostring(leftTime))
	if leftTime == 0 then
		BieYe_QiYu_StopWatchText:SetText("")
	else
		BieYe_QiYu_StopWatchText:SetText("#{JYQY_160810_52}")
	end

end

--»î¶¯ËÄ
function BieYe_QiYu_OpenUI_Activity4(leftTime,CurValue)
	this:Show()
	BieYe_QiYu_RefreshData_Activity4(leftTime,CurValue)
end

function BieYe_QiYu_RefreshData_Activity4(leftTime,CurValue)
--this:Show()
	BieYe_QiYu_DragTitle : SetText("#{JYQY_160810_234}")
	BieYe_QiYu_Image:SetProperty("Image" , g_ActivityImage[ g_CurActivity ])
--	BieYe_QiYu_Text1:SetText( "µ±Ç°Î÷¹Ï³ÉÊì¶È£º")
	BieYe_QiYu_Text1:SetText( "#{JYQY_160810_235}")
	BieYe_QiYu_Text2:SetText( CurValue.."/100")
	BieYe_QiYu_Info2:SetText( g_Acitvity_Desc)
	BieYe_QiYu_StopWatch:SetProperty("Timer", tostring(leftTime))
	if leftTime == 0 then
		BieYe_QiYu_StopWatchText:SetText("")
	else
		BieYe_QiYu_StopWatchText:SetText("#{JYQY_160810_52}")
	end

end

--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function BieYe_QiYu_ResetPos()
	BieYe_QiYu_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	BieYe_QiYu_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end

--================================================
-- ´ò¿ª»î¶¯×·×Ùmini½çÃæ
--================================================
function BieYe_QiYu_Open_MiniUI_Clicked()
	local timer = BieYe_QiYu_StopWatch:GetProperty("Timer")
	--PushDebugMessage("CurValue="..g_CurValue.."g_CurActivity="..g_CurActivity)
	if g_CurActivity == 1 then
		PushEvent("BIEYE_ACITVITY1_UI_MINI_OPEN",timer,g_CurValue)
	elseif g_CurActivity == 2 then
		PushEvent("BIEYE_ACITVITY2_UI_MINI_OPEN",timer,g_CurValue)
	elseif g_CurActivity == 3 then
		PushEvent("BIEYE_ACITVITY3_UI_MINI_OPEN",timer,g_CurValue)
	elseif g_CurActivity == 4 then
		PushEvent("BIEYE_ACITVITY4_UI_MINI_OPEN",timer,g_CurValue)
	end
	this:Hide()
end


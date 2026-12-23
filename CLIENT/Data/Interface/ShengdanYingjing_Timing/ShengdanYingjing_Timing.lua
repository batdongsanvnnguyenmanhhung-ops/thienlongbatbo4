--******************************
--ngày sinh Kh±ng TØ hþp v¾i tình hình -Thánh Ðän Thø th§t th¶i trß¾c
--******************************
local ShengdanYingjing_Timing_Frame_UnifiedPosition;

function ShengdanYingjing_Timing_PreLoad()
    this:RegisterEvent("UI_COMMAND",true)
    --ngß¶i ch½i thiªt trß¶ng cänh
    this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
end

function ShengdanYingjing_Timing_OnLoad()
    ShengdanYingjing_Timing_Frame_UnifiedPosition = ShengdanYingjing_Timing_Frame:GetProperty("UnifiedPosition");
end

function ShengdanYingjing_Timing_OnEvent(event)

    --ngày sinh Kh±ng TØ hþp v¾i tình hình : 5 giây th§t th¶i trß¾c	
    if ( event == "UI_COMMAND" and tonumber(arg0) == 89004902) then
        if Get_XParam_INT(0) == 1 then
            ShengdanYingjing_Timing_Animate:Show()
            ShengdanYingjing_Timing_Animate:Play(true)
            SetTimer("ShengdanYingjing_Timing","ShengdanYingjing_Timing_Animate_Close()", 5*1000)
            this:Show()	
        end
    elseif event== "HIDE_ON_SCENE_TRANSED"  then
        ShengdanYingjing_Timing_CloseUI()

    -- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	elseif (event == "ADJEST_UI_POS" ) then
		ShengdanYingjing_Timing_Frame_On_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		ShengdanYingjing_Timing_Frame_On_ResetPos()
    end

end

function ShengdanYingjing_Timing_Animate_Close()
     KillTimer("ShengdanYingjing_Timing_Animate_Close()")
    --ðình chï th§t th¶i trß¾c ðµng bÑc tranh
    ShengdanYingjing_Timing_Animate:Play(false)
end

function ShengdanYingjing_Timing_CloseUI()
    this:Hide()
end
--=========================================================
--m£t biên che d¤u
--=========================================================
function ShengdanYingjing_Timing_OnHiden()
    this:Hide()
end

function ShengdanYingjing_Timing_Frame_On_ResetPos()
    ShengdanYingjing_Timing_Frame:SetProperty("UnifiedPosition", ShengdanYingjing_Timing_Frame_UnifiedPosition);
end
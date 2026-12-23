
function Evaluate_PreLoad()
    this:RegisterEvent("OPEN_EVALUATE")
end

function Evaluate_OnLoad()
end

--=========================================================
-- sñ ki®n xØ lý
--=========================================================
function Evaluate_OnEvent(event)
    
    --Player:GetData( "LEVEL" )
    
    local strMasterName = GetMasterName()
--WorldReference_PageHeader:SetText("#{INTERFACE_XML_39}")
    Evaluate_DragTitle:SetText( "#{UI_EVALUATE_TEXT000}" )
    Evaluate_WarningText:SetText( "#{UI_EVALUATE_TEXT001}".."#G"..strMasterName.."#Y#{UI_EVALUATE_TEXT002}" )
    Evaluate_Answer1:SetText( "#{UI_EVALUATE_TEXT003}" )
    Evaluate_Answer2:SetText( "#{UI_EVALUATE_TEXT004}" )
    Evaluate_Answer3:SetText( "#{UI_EVALUATE_TEXT005}" )
    
    if 	"OPEN_EVALUATE" == event then
        this:Show()
    end
    
end

--=========================================================
-- ðóng cØa tß½ng Ñng
--=========================================================
function Evaluate_Close()
end

--=========================================================
-- bi¬u hi®n nhi®m vø li®t bi¬u
--=========================================================
function Evaluate_EventListUpdate()
end

--=========================================================
-- bi¬u hi®n nhi®m vø tin tÑc
--=========================================================
function Evaluate_EvaluateInfoUpdate()
end

--=========================================================
--Continuenhi®m vø ð¯i thoÕi khuông
--=========================================================
function Evaluate_MissionContinueUpdate(bDone)
end

--=========================================================
--thu thß·ng cho v§t ph¦m ð¯i thoÕi khuông
--=========================================================
function Evaluate_MissionRewardUpdate()
end

--=========================================================
-- lña ch÷n mµt cái nhi®m vø
--=========================================================
function EvaluateOption_Clicked()
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject_Evaluate(objCaredId)
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_Evaluate(objCaredId)
end

function Evaluate_Answer1_OnClicked()
    AskLevelUp( 1 )
    this:Hide()
end
function Evaluate_Answer2_OnClicked()
    AskLevelUp( 2 )
    this:Hide()
end
function Evaluate_Answer3_OnClicked()
    AskLevelUp( 3 )
    this:Hide()
end
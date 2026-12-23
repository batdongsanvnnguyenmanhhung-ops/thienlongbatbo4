--===========================================
--CampaignTrack
--Author: Vi vû
--Q 857904341
--===========================================
local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;
local g_strWndName = "CampaignTrack";
local g_CampaignTrack_TimerSys = 1
local g_dlgctrls = {};              --????, noused
local g_LockState = 0;              --0:????1????

local g_campaign_today = 0	--??????


--dùng cho giæ lÕi m£t biên nguyên thüy nhö cùng v¸ trí tin tÑc
local g_CampaignTrack_Frame_UnifiedSize;
local g_CampaignTrack_Frame_UnifiedXPosition;
local g_CampaignTrack_Frame_UnifiedYPosition;
local g_CampaignTrack__Frame_AbsolutePosition;
local g_CampaignTrack__Frame_AbsoluteSize;
local g_CampaignTrack_Function_Frame_AbsolutePosition;
local g_CampaignTrack_DragTitle_AbsolutePosition;
local g_CampaignTrack_Close_AbsolutePosition;
local g_CampaignTrack__CheckBox_Frame_AbsolutePosition;
local g_CampaignTrack_Lock_AbsolutePosition;
local g_CampaignTrack_UnLock_AbsolutePosition;


function CampaignTrack_PreLoad()
	this:RegisterEvent("UI_COMMAND");
		-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
 	this:RegisterEvent("ADJEST_UI_POS")
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("SCENE_TRANSED")
	--r¶i ði trß¶ng cänh, tñ ðµng ðóng cØa
	this:RegisterEvent("PLAYER_LEAVE_WORLD");
	this:RegisterEvent("UNIT_LEVEL");
end

function CampaignTrack_OnLoad()
	CampaignTrack_UnLock:Hide();
	CampaignTrack_Lock:Show();

	g_CampaignTrack_Frame_UnifiedSize = CampaignTrack_Frame:GetProperty("UnifiedSize");
	g_Frame_UnifiedXPosition = CampaignTrack_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition = CampaignTrack_Frame:GetProperty("UnifiedYPosition");
	
	g_CampaignTrack__Frame_AbsolutePosition = CampaignTrack__Frame:GetProperty("AbsolutePosition");
	g_CampaignTrack__Frame_AbsoluteSize = CampaignTrack__Frame:GetProperty("AbsoluteSize");

	g_CampaignTrack_Function_Frame_AbsolutePosition = CampaignTrack_Function_Frame:GetProperty("AbsolutePosition");

	g_CampaignTrack_DragTitle_AbsolutePosition = CampaignTrack_DragTitle:GetProperty("AbsolutePosition");
	g_CampaignTrack_Close_AbsolutePosition = CampaignTrack_Close:GetProperty("AbsolutePosition");
	g_CampaignTrack__CheckBox_Frame_AbsolutePosition = CampaignTrack__CheckBox_Frame:GetProperty("AbsolutePosition");
	g_CampaignTrack_Lock_AbsolutePosition = CampaignTrack_Lock:GetProperty("AbsolutePosition");
	g_CampaignTrack_UnLock_AbsolutePosition = CampaignTrack_UnLock:GetProperty("AbsolutePosition");
end

function CampaignTrack_OnEvent(event)
	if event == "UI_COMMAND"  and tonumber(arg0) == 201805212 then
		if Player:GetData("LEVEL") < 11 then --11??????????
		    return
		end
        CampaignTrack_ListBoxTransparent : ClearAllElement();
	    this:Show();
		CampaignTrack_ListBox:SetProperty("Alpha","0.5");
        SetTimer("CampaignTrack","CampaignTrack_TimerProc()", 4000)
        CampaignTrack_UpdateList();
        CampaignTrack_ShowORHideFunc(0)
		CampaignTrackFrame_MouseEnter() --?????
		CampaignTrackFrame_MouseLeave()
	    return;
    end
	if event == "UI_COMMAND"  and tonumber(arg0) == 201805214 then
		this:Hide();
	end

	if( event == "VIEW_RESOLUTION_CHANGED" ) then
	    CampaignTrack_Frame:SetProperty( "UnifiedPosition", "{{1.0,-266},{0,435}}" );
	    return;
    end
	if (event == "UNIT_LEVEL") then
		if not this:IsVisible() then
		    if 11 == Player:GetData("LEVEL") then  --??11?,??????
		        this:Show();
    			CampaignTrack_ShowORHideFunc(0);
    			CampaignTrack_UpdateList();
    	    end
			return;
		end
		CampaignTrack_UpdateList();
	end
	if (event == "ADJEST_UI_POS") then
		local nCurX = CampaignTrack_Frame:GetProperty("AbsoluteXPosition")
		local nCurY = CampaignTrack_Frame:GetProperty("AbsoluteYPosition")
		local nCurWidht	= CampaignTrack_Frame:GetProperty("AbsoluteWidth")
		local nCurHeigh	= CampaignTrack_Frame:GetProperty("AbsoluteHeight")
		local xmax, ymax = GetCurClientSize()
		local nScreenMaxWidht = tonumber(xmax)
		local nScreenMaxHeigh = tonumber(ymax)
		if (nCurX+nCurWidht > nScreenMaxWidht or nCurY+nCurHeigh > nScreenMaxHeigh) then
			CampaignTrack_Reset_Func()
		end
	end
end

function CampaignTrack_OnHiden()
	this:Hide();
end

function CampaignTrackFrame_MouseEnter()

end

function CampaignTrackFrame_MouseLeave()

end

function CampaignTrack_OnMoved()

end
function CampaignTrack_OnHidden()
	this:Hide();
    KillTimer("CampaignTrack_TimerProc()")
end

function CampaignTrack_TimerProc() 
    g_CampaignTrack_TimerSys = g_CampaignTrack_TimerSys+1
    local Timer1 = math.mod(g_CampaignTrack_TimerSys,4)
    if Timer1 == 0 then
        CampaignTrack_UpdateList()
    end
end


function CampaignTrack_UpdateList()
	local nNum = GetCampaignCount(tonumber(g_campaign_today));
    local CampaignTrackMsg = ""
	for i=0 , nNum-1 do
		local strTime = "";
		local strEnd = EnumCampaign(tonumber(g_campaign_today),i,"endtime");
		if(strEnd ~= -1) then
			strTime = EnumCampaign(tonumber(g_campaign_today),i,"starttime").."--"..strEnd;
		else
			strTime = EnumCampaign(tonumber(g_campaign_today),i,"starttime");
		end
		---tên time_slice
		local strHuodong = EnumCampaign(tonumber(g_campaign_today),i,"name");
		
		--gi¾i thi®u
		local strDesc = EnumCampaign(tonumber(g_campaign_today),i,"desc");
		local ends = EnumCampaign(tonumber(g_campaign_today),i,"addtiondesc");

		local isCur  =  EnumCampaign(tonumber(g_campaign_today),i,"iscurcampaign");
		if(tonumber(isCur) == 1)then
            CampaignTrackMsg = CampaignTrackMsg.."#Y  ".."#e010101"..strTime.."  ".."#e010101"..strHuodong.."#r    #W".."#e010101"..strDesc.."#r"
        end
    end
	CampaignTrack_ListBoxTransparent : ClearAllElement();
	CampaignTrack_ListBoxTransparent : AddTextElement(CampaignTrackMsg) 
end


function CampaignTrack_Lock_Func()
    if (g_LockState == 0) then   --??
		g_LockState = 1;
		CampaignTrack_UnLock:Show();
		CampaignTrack_Lock:Hide();
		CampaignTrack_Close:SetProperty("MouseHollow", "True");
		CampaignTrack_Frame:SetProperty("MouseHollow", "True");
		CampaignTrack_DragTitle:SetProperty("MouseHollow", "True");
		CampaignTrack_Function_Frame:SetProperty("MouseHollow", "True");
		CampaignTrack_Reduce:SetProperty("MouseHollow", "True");
		CampaignTrack_Extend:SetProperty("MouseHollow", "True");
		CampaignTrack_Add:SetProperty("MouseHollow", "True");
		CampaignTrack_Sub:SetProperty("MouseHollow", "True");
		CampaignTrack_Reset:SetProperty("MouseHollow", "True");
	else               --??
		g_LockState = 0;
		CampaignTrack_Lock:Show();
		CampaignTrack_UnLock:Hide();
		CampaignTrack_Close:SetProperty("MouseHollow", "False");
		CampaignTrack_Frame:SetProperty("MouseHollow", "False");
		CampaignTrack_DragTitle:SetProperty("MouseHollow", "False");
		CampaignTrack_Function_Frame:SetProperty("MouseHollow", "False");
		CampaignTrack_Reduce:SetProperty("MouseHollow", "False");
		CampaignTrack_Extend:SetProperty("MouseHollow", "False");
		CampaignTrack_Add:SetProperty("MouseHollow", "False");
		CampaignTrack_Sub:SetProperty("MouseHollow", "False");
		CampaignTrack_Reset:SetProperty("MouseHollow", "False");
	end
	CampaignTrack_ShowORHideFunc(0);
end

--  thØ tiêu tiªn vào, bi¬u hi®n m£t biên nhö kh¯ng chª ði«u
function CampaignTrack_Func_MouseEnter()
    CampaignTrack_ShowORHideFunc(1);
end

--  thØ tiêu r¶i ði, che d¤u m£t biên nhö kh¯ng chª ði«u
function CampaignTrack_Func_MouseLeave()
    CampaignTrack_ShowORHideFunc(0);
end

--  che d¤u ho£c bi¬u hi®n m£t biên nhö kh¯ng chª ði«u
function CampaignTrack_ShowORHideFunc( nShow )
    if (nShow >= 1 and g_LockState == 0) then
		CampaignTrack_Reduce:Show();
		CampaignTrack_Extend:Show();
		CampaignTrack_Add:Show();
		CampaignTrack_Sub:Show();
		CampaignTrack_Reset:Show();
		CampaignTrack_Function_FrameBK:Show();
	else
		CampaignTrack_Reduce:Hide();
		CampaignTrack_Extend:Hide();
		CampaignTrack_Add:Hide();
		CampaignTrack_Sub:Hide();
		CampaignTrack_Reset:Hide();
		CampaignTrack_Function_FrameBK:Hide();
	end
end

function CampaignTrack_Height_Reduce()
	local nHeightOld = CampaignTrack_Frame:GetProperty("AbsoluteHeight");
	local nListTopOld = CampaignTrack__Frame:GetProperty("AbsoluteYPosition");
	local nHeightOld2 = CampaignTrack__Frame:GetProperty("AbsoluteHeight");
	local nFunctionTopOld = CampaignTrack_Function_Frame:GetProperty("AbsoluteYPosition");
	if (tonumber(nHeightOld) > 123) then
		CampaignTrack_Frame:SetProperty("AbsoluteHeight", nHeightOld-17);	
		CampaignTrack__Frame:SetProperty("AbsoluteYPosition", nListTopOld);	
		CampaignTrack__Frame:SetProperty("AbsoluteHeight", nHeightOld2-17);	
		CampaignTrack_Function_Frame:SetProperty("AbsoluteYPosition", nFunctionTopOld);	
	end
end

function CampaignTrack_Height_Add()
	local nHeightOld = CampaignTrack_Frame:GetProperty("AbsoluteHeight");
	local nListTopOld = CampaignTrack__Frame:GetProperty("AbsoluteYPosition");
	local nHeightOld2 = CampaignTrack__Frame:GetProperty("AbsoluteHeight");
	local nFunctionTopOld = CampaignTrack_Function_Frame:GetProperty("AbsoluteYPosition");
	if (tonumber(nHeightOld) < 225) then
		CampaignTrack_Frame:SetProperty("AbsoluteHeight", nHeightOld+17);	
		CampaignTrack__Frame:SetProperty("AbsoluteHeight", nHeightOld2+17);
		CampaignTrack__Frame:SetProperty("AbsoluteYPosition", nListTopOld);	
		CampaignTrack_Function_Frame:SetProperty("AbsoluteYPosition", nFunctionTopOld);	
	end
end

function CampaignTrack_Width_Add()
	local nWidthOld = CampaignTrack_Frame:GetProperty("AbsoluteWidth");
	local nFrameLeftOld = CampaignTrack_Frame:GetProperty("AbsoluteXPosition");
	local nCheckBoxX = CampaignTrack__CheckBox_Frame:GetProperty("AbsoluteXPosition");
	local nDragX = CampaignTrack_DragTitle:GetProperty("AbsoluteXPosition");
	local nCloseX = CampaignTrack_Close:GetProperty("AbsoluteXPosition");
	local nWidthOld2 = CampaignTrack__Frame:GetProperty("AbsoluteWidth");
	local nFuncLeft = CampaignTrack_Function_Frame:GetProperty("AbsoluteXPosition");
	local nLockX = CampaignTrack_Lock:GetProperty("AbsoluteXPosition");
	if (tonumber(nWidthOld) < 310) then
		CampaignTrack_Frame:SetProperty("AbsoluteWidth", nWidthOld + 10);
		CampaignTrack_Frame:SetProperty("AbsoluteXPosition", nFrameLeftOld-10);
		CampaignTrack__CheckBox_Frame:SetProperty("AbsoluteXPosition", nCheckBoxX + 10);
		CampaignTrack_DragTitle:SetProperty("AbsoluteXPosition", nDragX + 10);
		CampaignTrack_Close:SetProperty("AbsoluteXPosition", nCloseX + 10);
		CampaignTrack__Frame:SetProperty("AbsoluteWidth", nWidthOld2 + 10);
		CampaignTrack_Function_Frame:SetProperty("AbsoluteXPosition", nFuncLeft + 10);
		CampaignTrack_Lock:SetProperty("AbsoluteXPosition", nLockX + 10);
		CampaignTrack_UnLock:SetProperty("AbsoluteXPosition", nLockX + 10);
	end
end

function CampaignTrack_Width_Reduce()
	local nWidthOld = CampaignTrack_Frame:GetProperty("AbsoluteWidth");
	local nFrameLeftOld = CampaignTrack_Frame:GetProperty("AbsoluteXPosition");
	local nCheckBoxX = CampaignTrack__CheckBox_Frame:GetProperty("AbsoluteXPosition");
	local nDragX = CampaignTrack_DragTitle:GetProperty("AbsoluteXPosition");
	local nCloseX = CampaignTrack_Close:GetProperty("AbsoluteXPosition");
	local nWidthOld2 = CampaignTrack__Frame:GetProperty("AbsoluteWidth");
	local nFuncLeft = CampaignTrack_Function_Frame:GetProperty("AbsoluteXPosition");
	local nLockX = CampaignTrack_Lock:GetProperty("AbsoluteXPosition");
	if (tonumber(nWidthOld) > 230) then
		CampaignTrack_Frame:SetProperty("AbsoluteWidth", nWidthOld - 10);
		CampaignTrack_Frame:SetProperty("AbsoluteXPosition", nFrameLeftOld+10);
		CampaignTrack__CheckBox_Frame:SetProperty("AbsoluteXPosition", nCheckBoxX - 10);
		CampaignTrack_DragTitle:SetProperty("AbsoluteXPosition", nDragX - 10);
		CampaignTrack_Close:SetProperty("AbsoluteXPosition", nCloseX - 10);
		CampaignTrack__Frame:SetProperty("AbsoluteWidth", nWidthOld2 - 10);
		CampaignTrack_Function_Frame:SetProperty("AbsoluteXPosition", nFuncLeft - 10);
		CampaignTrack_Lock:SetProperty("AbsoluteXPosition", nLockX - 10);
		CampaignTrack_UnLock:SetProperty("AbsoluteXPosition", nLockX - 10);
	end
end

function CampaignTrack_Reset_Func()
	CampaignTrack_Frame:SetProperty("UnifiedSize", g_CampaignTrack_Frame_UnifiedSize);
	CampaignTrack_Frame:SetProperty("UnifiedXPosition", g_CampaignTrack_Frame_UnifiedXPosition);
	CampaignTrack_Frame:SetProperty("UnifiedYPosition", g_CampaignTrack_Frame_UnifiedYPosition);

	CampaignTrack__Frame:SetProperty("AbsolutePosition", g_CampaignTrack__Frame_AbsolutePosition);
	CampaignTrack__Frame:SetProperty("AbsoluteSize", g_CampaignTrack__Frame_AbsoluteSize);

	CampaignTrack_Function_Frame:SetProperty("AbsolutePosition", g_CampaignTrack_Function_Frame_AbsolutePosition);

	CampaignTrack_DragTitle:SetProperty("AbsolutePosition", g_CampaignTrack_DragTitle_AbsolutePosition);
	CampaignTrack_Close:SetProperty("AbsolutePosition", g_CampaignTrack_Close_AbsolutePosition);
	CampaignTrack__CheckBox_Frame:SetProperty("AbsolutePosition", g_CampaignTrack__CheckBox_Frame_AbsolutePosition);
	CampaignTrack_Lock:SetProperty("AbsolutePosition", g_CampaignTrack_Lock_AbsolutePosition);
	CampaignTrack_UnLock:SetProperty("AbsolutePosition", g_CampaignTrack_UnLock_AbsolutePosition);
end

function CampaignTrack_CloseFunc()
    this:Hide();
    KillTimer("CampaignTrack_TimerProc()")
end
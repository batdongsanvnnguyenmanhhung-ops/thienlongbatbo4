--=========================================================
-- ½õÀð°ñ
--=========================================================
--¿Ø¼þÁÐ±í
local m_Controls = {} 				--¿Ø¼þÁÐ±í
local g_Frame_UnifiedPosition
-- local g_BarList = {}

--¹ö¶¯ÌõµÄÎ»ÖÃ
local g_Position_Scroll = 0;

local g_LuckyCarp_Event = 
{
    -- 1 ÂåÑô
    [1] = {begtime=20210422, endtime =20210512, level =30,},
    -- 2 ËÕÖÝ
    [2] = {begtime=20210422, endtime =20210512, level =30,},
    -- 3 ´óÀí
    [3] = {begtime=20210422, endtime =20210512, level =30,},

};

-- NPCÑ°Â·ÐÅÏ¢
local g_infoNPCGoto     = 
{
    [1] = {nSceneID = 0, nPosX = 295, nPosY = 259},--0 = ÂåÑô AËÍ»¨µÆ 
    [2] = {nSceneID = 2, nPosX = 134, nPosY = 244},--2 = ´óÀí BÓ½»¨´Ê
    [3] = {nSceneID = 1, nPosX = 298, nPosY = 283},--1 = ËÕÖÝ CÉÍ´ººì
}

local jlb_image = 
{  
    [1] = "SongHuaDeng_Title",--AËÍ»¨µÆ
    [2] = "ShangChunHong_Title",--CÉÍ´ººì
    [3] = "YongHuaCi_Title",--BÓ½»¨´Ê 
    [4] = "DengRuZhou_Title",--DÐíµÆÔ¸
}

function LuckyCarp_PreLoad()

    this:RegisterEvent("UI_COMMAND")
    this:RegisterEvent("ADJEST_UI_POS",false)           -- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
    this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
    this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)		    -- Àë¿ª³¡¾°
    this:RegisterEvent("UPDATE_LUCKYCARP_NAME",false )

end

function LuckyCarp_OnLoad()

    m_Controls = 
    {
		m_Frame = LuckyCarp_Frame,
    }
    
    g_Frame_UnifiedPosition=m_Controls.m_Frame:GetProperty("UnifiedPosition")

end

function LuckyCarp_OnEvent(event)

    if ( event == "UI_COMMAND" and tonumber(arg0) == 88839001 ) then
        local isOn = Get_XParam_INT(0) --ÊÇ·ñ²¥·ÅÑÌ»¨
        if isOn == 1 then
            LuckyCarp_AmiateBig:Play(true)
            LuckyCarp_AmiateBig2:Play(true)
            LuckyCarp_AmiateBig3:Play(true)
            LuckyCarp_AmiateSmall:Play(true)
            LuckyCarp_AmiateSmall2:Play(true)
            LuckyCarp_AmiateSmall3:Play(true)
            LuckyCarp_Show()
            this:Show()
        else
            LuckyCarp_AmiateBig:Play(false)
            LuckyCarp_AmiateBig2:Play(false)
            LuckyCarp_AmiateBig3:Play(false)
            LuckyCarp_AmiateSmall:Play(false)
            LuckyCarp_AmiateSmall2:Play(false)
            LuckyCarp_AmiateSmall3:Play(false)
            LuckyCarp_Show()
            this:Show()
        end
    elseif (event == "ADJEST_UI_POS") then
		LuckyCarp_Frame_On_ResetPos()    
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
        LuckyCarp_Frame_On_ResetPos()
    elseif (event == "HIDE_ON_SCENE_TRANSED") then
        LuckyCarp_OnClosed()
    elseif(event == "UPDATE_LUCKYCARP_NAME") then
        local jlb_data   = 
        { 
            [1] = {arg0,arg2,arg4,arg6,arg8,arg10,arg12,arg14,arg16,arg18},
            [2] = {arg1,arg3,arg5,arg7,arg9,arg11,arg13,arg15,arg17,arg19},
        }
        LuckyCarp_NAME_Update(jlb_data)
    end
    
end

function LuckyCarp_Frame_On_ResetPos()
    m_Controls.m_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
end

--===============================================
-- Close()
--===============================================
function LuckyCarp_OnClosed()
	
	this:Hide()
end

function LuckyCarp_Help()
    Clear_XSCRIPT()
        Set_XSCRIPT_Function_Name("ShowHelpText")
        Set_XSCRIPT_ScriptID( 888388 )
        Set_XSCRIPT_ParamCount(0)
    Send_XSCRIPT()
end

function LuckyCarp_OnHiden()
    this:Hide()
end
--===============================================
-- Ñ°Â·
--===============================================
function LuckyCarp_Clicked( clickId )
    --clickId 1 = 2 = 3 = µã»÷Ñ°Â·

    local subEvent  = g_LuckyCarp_Event[clickId]
    if nil == subEvent then
        PushDebugMessage("Nh¤n nút không hþp l®")
        return
    end

    local nCurDay = DataPool:GetServerDayTime()
    if nCurDay < subEvent.begtime or nCurDay > subEvent.endtime then
            if clickId == 1 then
                PushDebugMessage("#{JLB_210311_13}")--AËÍ»¨µÆ
            elseif clickId == 2 then
                PushDebugMessage("#{JLB_210311_25}")--BÓ½»¨´Ê
            elseif clickId == 3 then
                PushDebugMessage("#{JLB_210311_26}")--CÉÍ´ººì
            end  
        return
    end

    local nLevel = Player:GetLevel();
    if nLevel < 30 then
        PushDebugMessage("#{JLB_210311_14}")
        return
    end

    local bRet = AutoRunToTargetEx(g_infoNPCGoto[clickId].nPosX, g_infoNPCGoto[clickId].nPosY, g_infoNPCGoto[clickId].nSceneID)

    if 0 == bRet then
        PushDebugMessage("Không th¬ tñ tìm ðß¶ng")
        return
    end

    --PushDebugMessage("#{JSCE_200729_34}")
    --LuckyCarp_OnClosed() 

	return
end

function LuckyCarp_Show()
    DataPool:Lua_AskLuckyCarpRankName()
end

--===============================================
-- ÏÔÊ¾»ñ½±Ãûµ¥
--===============================================
function LuckyCarp_NAME_Update(jlb_data)
    local num_tick = 0;
    LuckyCarp_Lace:Clear()

    if jlb_data[1][10] == "" then --µÆÈçÖçÎ´ÉÏ°ñÊ±
        for i = 1, 10 do
            local bar = LuckyCarp_Lace:AddChild("LuckyCarp_Item1")
            if jlb_data[1][i] == "" then --µ±Ç°¶ÎÎ»ÎÞÈËÉÏ°ñ
                bar:GetSubItem("LuckyCarp_PicLucky"):Hide();--ÉÏ°ñºì»¨
                bar:GetSubItem("LuckyCarp_Item1_Name"):Hide();--ÓÃ»§Ãû
                bar:GetSubItem("LuckyCarp_Item1_NameNO"):Show();--ÐéÎ»ÒÔ´ý
                bar:GetSubItem("LuckyCarp_PicBang"):Hide();--ÊÂ¼þÎ²±ê
                bar:GetSubItem("LuckyCarp_AmiateBK"):Play(false);--¿òÌåÌØÐ§¶¯»­
                -- g_BarList[i] = bar	
            else
                bar:GetSubItem("LuckyCarp_PicLucky"):Show();--ÉÏ°ñºì»¨
                bar:GetSubItem("LuckyCarp_Item1_Name"):SetText("#L"..tostring(jlb_data[1][i]))
                bar:GetSubItem("LuckyCarp_Item1_Name"):Show();--ÓÃ»§Ãû
                bar:GetSubItem("LuckyCarp_Item1_NameNO"):Hide();--ÐéÎ»ÒÔ´ý
                bar:GetSubItem("LuckyCarp_PicBang"):SetImage("LuckyCarp",jlb_image[jlb_data[2][i]+1])
                bar:GetSubItem("LuckyCarp_PicBang"):Show();--ÊÂ¼þÎ²±ê
                bar:GetSubItem("LuckyCarp_AmiateBK"):Play(false);--¿òÌåÌØÐ§¶¯»­
                if Player:GetName() == tostring(jlb_data[1][i]) then
                    bar:GetSubItem("LuckyCarp_AmiateBK"):Play(true);--¿òÌåÌØÐ§¶¯»­
                end
                num_tick = num_tick + 1;
                -- g_BarList[i] = bar	
            end
        end
    else
        local bar = LuckyCarp_Lace:AddChild("LuckyCarp_Item1")
        bar:GetSubItem("LuckyCarp_PicLucky"):Show();--ÉÏ°ñºì»¨
        bar:GetSubItem("LuckyCarp_Item1_Name"):SetText("#L"..tostring(jlb_data[1][10]))
        bar:GetSubItem("LuckyCarp_Item1_Name"):Show();--ÓÃ»§Ãû
        bar:GetSubItem("LuckyCarp_Item1_NameNO"):Hide();--ÐéÎ»ÒÔ´ý
        bar:GetSubItem("LuckyCarp_PicBang"):SetImage("LuckyCarp",jlb_image[4])
        bar:GetSubItem("LuckyCarp_PicBang"):Show();--ÊÂ¼þÎ²±ê
        bar:GetSubItem("LuckyCarp_AmiateBK"):Play(false);--¿òÌåÌØÐ§¶¯»­
        if Player:GetName() == tostring(jlb_data[1][10]) then
            bar:GetSubItem("LuckyCarp_AmiateBK"):Play(true);--¿òÌåÌØÐ§¶¯»­
        end
        num_tick = num_tick + 1;
    for i = 1, 9 do
            local bar = LuckyCarp_Lace:AddChild("LuckyCarp_Item1")
            if jlb_data[1][i] == "" then
                bar:GetSubItem("LuckyCarp_PicLucky"):Hide();--ÉÏ°ñºì»¨
                bar:GetSubItem("LuckyCarp_Item1_Name"):Hide();--ÓÃ»§Ãû
                bar:GetSubItem("LuckyCarp_Item1_NameNO"):Show();--ÐéÎ»ÒÔ´ý
                bar:GetSubItem("LuckyCarp_PicBang"):Hide();--ÊÂ¼þÎ²±ê
                bar:GetSubItem("LuckyCarp_AmiateBK"):Play(false);--¿òÌåÌØÐ§¶¯»­
                -- g_BarList[i] = bar	
            else
                bar:GetSubItem("LuckyCarp_PicLucky"):Show();--ÉÏ°ñºì»¨
                bar:GetSubItem("LuckyCarp_Item1_Name"):SetText("#L"..tostring(jlb_data[1][i]))
                bar:GetSubItem("LuckyCarp_Item1_Name"):Show();--ÓÃ»§Ãû
                bar:GetSubItem("LuckyCarp_Item1_NameNO"):Hide();--ÐéÎ»ÒÔ´ý
                bar:GetSubItem("LuckyCarp_PicBang"):SetImage("LuckyCarp",jlb_image[jlb_data[2][i]+1])
                bar:GetSubItem("LuckyCarp_PicBang"):Show();--ÊÂ¼þÎ²±ê
                bar:GetSubItem("LuckyCarp_AmiateBK"):Play(false);--¿òÌåÌØÐ§¶¯»­
                if Player:GetName() == tostring(jlb_data[1][i]) then
                    bar:GetSubItem("LuckyCarp_AmiateBK"):Play(true);--¿òÌåÌØÐ§¶¯»­
                end
                num_tick = num_tick + 1;
                -- g_BarList[i] = bar	
            end
        end
    end

    LuckyCarp_TextLeftNum:SetText( ScriptGlobal_Format("#{JLB_210311_24}", num_tick))

    --ÉèÖÃ¹ö¶¯ÌõÎ»ÖÃ
    for i = 1, 9 do
        if Player:GetName() == tostring(jlb_data[1][i]) then
            if i >= 5 and i < 8 then
                g_Position_Scroll = 4
                LuckyCarp_Lace:SetScrollPosition4Index(g_Position_Scroll)
            elseif i >= 8 then
                g_Position_Scroll = 5
                LuckyCarp_Lace:SetScrollPosition4Index(g_Position_Scroll)
            end
        end
    end

end

--===============================================
-- Tips
--===============================================
-- function LuckyCarp_Tips(jlb_data)
--     g_Anniversary_Guide_Button[index]:SetToolTip(event.btntips[i])
--     g_Anniversary_Guide_Button[index]:SetToolTip(event.btntips[i])
--     g_Anniversary_Guide_Button[index]:SetToolTip(event.btntips[i])
-- end
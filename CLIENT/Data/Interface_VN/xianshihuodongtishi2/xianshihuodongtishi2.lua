--ÏÞÊ±»î¶¯ÌáÐÑ½çÃæ2

g_XianShiHuoDongTiShi2_CurIndex = -1
g_XianShiHuoDongTiShi2_TableIndex = -1
g_XianShiHuoDongTiShi2_XinFan_Num = 6
g_XianShiHuoDongTiShi2_Msg={}
local g_XianShiHuoDongTiShi2_Frame_UnifiedXPosition
local g_XianShiHuoDongTiShi2_Frame_UnifiedYPosition
local g_XianShiHuoDongTiShi2_NewCamPaignID = -1;
function XianShiHuoDongTiShi2_PreLoad()

	this:RegisterEvent("OPEN_NOWHOLEDAY_CAMPAIGN")
	--Àë¿ª³¡¾°£¬×Ô¶¯¹Ø±Õ
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function XianShiHuoDongTiShi2_OnLoad()
	g_XianShiHuoDongTiShi2_Msg[1] = XianShiHuoDongTiShi2_Text1_2  --»î¶¯Ãû³Æ
    g_XianShiHuoDongTiShi2_Msg[2] = XianShiHuoDongTiShi2_Text2_2  --»î¶¯ÒªÇó
    g_XianShiHuoDongTiShi2_Msg[3] = XianShiHuoDongTiShi2_Text3_2  --»î¶¯×´Ì¬
    g_XianShiHuoDongTiShi2_Msg[4] = XianShiHuoDongTiShi2_Text4_2  --²Î¼ÓÊ±¼ä
    g_XianShiHuoDongTiShi2_Msg[5] = XianShiHuoDongTiShi2_Text5_2  --²Î¼ÓµØµã

	g_XianShiHuoDongTiShi2_Frame_UnifiedXPosition	= XianShiHuoDongTiShi2_Frame : GetProperty("UnifiedXPosition");
	g_XianShiHuoDongTiShi2_Frame_UnifiedYPosition	= XianShiHuoDongTiShi2_Frame : GetProperty("UnifiedYPosition");
end

-- OnEvent
function XianShiHuoDongTiShi2_OnEvent(event)
    if event == "OPEN_NOWHOLEDAY_CAMPAIGN" then

		local nCampaignIndex = tonumber(arg0)
		if nCampaignIndex == nil then
			return
		end

	    local nTempID = EnumNoWholedayCampaign( nCampaignIndex , "id")
		if this:IsVisible() and g_XianShiHuoDongTiShi2_TableIndex == tonumber(nTempID) then
			this:Hide()
			return
		end

		XianShiHuoDongTiShi2_Update(nCampaignIndex)
		this:Show()
	end

	if event == "HIDE_ON_SCENE_TRANSED" then
		this:Hide()
  end
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	if (event == "ADJEST_UI_POS" ) then
		-- ¸üÐÂ±³°ü½çÃæÎ»ÖÃ
		XianShiHuoDongTiShi2_ResetPos()

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ¸üÐÂ±³°ü½çÃæÎ»ÖÃ
		XianShiHuoDongTiShi2_ResetPos()
	end

	return
end

function XianShiHuoDongTiShi2_OnShow()

end

function XianShiHuoDongTiShi2_Clear()
	XianShiHuoDongTiShi2_Text1_1:SetText("")
	XianShiHuoDongTiShi2_Text2_1:SetText("")
	XianShiHuoDongTiShi2_Text3_1:SetText("")
	XianShiHuoDongTiShi2_Text4_1:SetText("")
	XianShiHuoDongTiShi2_Text5_1:SetText("")

	XianShiHuoDongTiShi2_Text1_2:SetText("")
	XianShiHuoDongTiShi2_Text2_2:SetText("")
	XianShiHuoDongTiShi2_Text3_2:SetText("")
	XianShiHuoDongTiShi2_Text4_2:SetText("")
    XianShiHuoDongTiShi2_Text5_2:SetText("")

	XianShiHuoDongTiShi2_Icon:SetImage("")
end

function XianShiHuoDongTiShi2_Update( nIndex)
	XianShiHuoDongTiShi2_Clear()

	local Name = EnumNoWholedayCampaign( tonumber(nIndex) , "name")
	local SkillLevel = EnumNoWholedayCampaign( tonumber(nIndex) ,"skilllevel")
	local Status = "S¡p m·!"
	local StartTime = EnumNoWholedayCampaign(tonumber(nIndex),"starttime").."--"..EnumNoWholedayCampaign(tonumber(nIndex),"endtime")
	local Site = EnumNoWholedayCampaign( tonumber(nIndex), "descNew")
	local Icon = EnumNoWholedayCampaign( tonumber(nIndex), "icon")
	local minlevel = "Ðªn #G"..tostring(EnumNoWholedayCampaign(tonumber(nIndex), "minlevel")).." c¤p"
	local IsCanDoActivty = 0

    ---ÐÄ·¨ÅÐ¶Ï
    for i = 1, g_XianShiHuoDongTiShi2_XinFan_Num do
        local  theAction = EnumAction( i - 1, "xinfa" )
        if theAction:GetID() ~= 0 then
            local nXinfaId = LifeAbility:GetLifeAbility_Number( theAction:GetID() )
			local nXinfa_level = Player:GetXinfaInfo(nXinfaId,"level")
            if nXinfa_level >= SkillLevel then
				IsCanDoActivty = IsCanDoActivty + 1
            end
        end
    end

	local SkillLevelStr = "C¤p cüa 6 Tâm Pháp ð¥u tiên ðÕt "
	if IsCanDoActivty == 6 then
		SkillLevelStr = SkillLevelStr.."#G"..tostring(SkillLevel)
	else
		SkillLevelStr = SkillLevelStr.."#cff0000"..tostring(SkillLevel)
	end

	g_XianShiHuoDongTiShi2_CurIndex = nIndex
	local nTempID = EnumNoWholedayCampaign( tonumber(nIndex) , "id")
	g_XianShiHuoDongTiShi2_NewCamPaignID = EnumNoWholedayCampaign( tonumber(nIndex) , "NewID")
	g_XianShiHuoDongTiShi2_TableIndex = tonumber(nTempID)

    XianShiHuoDongTiShi2_Icon:SetProperty("Image",tostring(Icon))
	XianShiHuoDongTiShi2_Text1_1:SetText("#cfff263HoÕt ðµng:#G")
	XianShiHuoDongTiShi2_Text1_2:SetText("#G"..Name)
	XianShiHuoDongTiShi2_Text7_1:SetText("#cfff263Yêu c¥u c¤p:#W")
    XianShiHuoDongTiShi2_Text7_2:SetText(minlevel)
	XianShiHuoDongTiShi2_Text3_1:SetText("#cfff263TrÕng thái:#W")
	XianShiHuoDongTiShi2_Text3_2:SetText(Status)
	XianShiHuoDongTiShi2_Text4_1:SetText("#cfff263Th¶i gian: #W")
	XianShiHuoDongTiShi2_Text4_2:SetText(StartTime)
	XianShiHuoDongTiShi2_Text5_1:SetText("#cfff263Ð¸a ði¬m: #W")
	XianShiHuoDongTiShi2_Text5_2:SetText(Site)


	if tonumber(SkillLevel) == 0 then
		XianShiHuoDongTiShi2_Text3_1:SetProperty("AbsoluteYPosition",26)  --66
		XianShiHuoDongTiShi2_Text3_2:SetProperty("AbsoluteYPosition",26)

		XianShiHuoDongTiShi2_Text4_1:SetProperty("AbsoluteYPosition",46 )
		XianShiHuoDongTiShi2_Text4_2:SetProperty("AbsoluteYPosition",46)


        XianShiHuoDongTiShi2_Text5_1:SetProperty("AbsoluteYPosition",66 )
        XianShiHuoDongTiShi2_Text5_2:SetProperty("AbsoluteYPosition",68 )
		return
	elseif IsCanDoActivty == 6 then
		XianShiHuoDongTiShi2_Text2_1:SetText("#cfff263Tâm Pháp c¥n:#W")
		XianShiHuoDongTiShi2_Text2_2:SetText(SkillLevelStr)

		XianShiHuoDongTiShi2_Text3_1:SetProperty("AbsoluteYPosition",46)  --66
		XianShiHuoDongTiShi2_Text3_2:SetProperty("AbsoluteYPosition",46)

		XianShiHuoDongTiShi2_Text4_1:SetProperty("AbsoluteYPosition",66 )
		XianShiHuoDongTiShi2_Text4_2:SetProperty("AbsoluteYPosition",66 )

        XianShiHuoDongTiShi2_Text5_1:SetProperty("AbsoluteYPosition",86 )
        XianShiHuoDongTiShi2_Text5_2:SetProperty("AbsoluteYPosition",88 )
		return
	elseif IsCanDoActivty < 6 then
		XianShiHuoDongTiShi2_Text2_1:SetText("#cfff263Tâm Pháp c¥n:#W")
		SkillLevelStr = SkillLevelStr.."#r#G".."#{XSHD_130116_08}"
		XianShiHuoDongTiShi2_Text2_2:SetText(SkillLevelStr)

		XianShiHuoDongTiShi2_Text3_1:SetProperty("AbsoluteYPosition",66)  --66
		XianShiHuoDongTiShi2_Text3_2:SetProperty("AbsoluteYPosition",66)

		XianShiHuoDongTiShi2_Text4_1:SetProperty("AbsoluteYPosition",86 )
		XianShiHuoDongTiShi2_Text4_2:SetProperty("AbsoluteYPosition",86 )

        XianShiHuoDongTiShi2_Text5_1:SetProperty("AbsoluteYPosition",106 )
        XianShiHuoDongTiShi2_Text5_2:SetProperty("AbsoluteYPosition",108 )
		return
	end
end

function XianShiHuoDongTiShi2_OnClickHide()
	this:Hide()
	if g_XianShiHuoDongTiShi2_CurIndex ~= -1 then
		PushEvent("HIDE_CAMPAIGN_BTN",g_XianShiHuoDongTiShi2_CurIndex)
	end
end

function XianShiHuoDongTiShi2_OnCheckCampaignBtn()
    if g_XianShiHuoDongTiShi2_TableIndex ~= nil and g_XianShiHuoDongTiShi2_TableIndex ~= -1 and g_XianShiHuoDongTiShi2_NewCamPaignID ~= -1 then
			--OnOpenCampaign(tonumber(g_XianShiHuoDongTiShi2_NewCamPaignID))
			PushEvent("OPEN_CAMPAINLISTNEW",g_XianShiHuoDongTiShi2_NewCamPaignID )
	    this:Hide()
	end
end
--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function XianShiHuoDongTiShi2_ResetPos()
	XianShiHuoDongTiShi2_Frame : SetProperty("UnifiedXPosition", g_XianShiHuoDongTiShi2_Frame_UnifiedXPosition)
	XianShiHuoDongTiShi2_Frame : SetProperty("UnifiedYPosition", g_XianShiHuoDongTiShi2_Frame_UnifiedYPosition)
end




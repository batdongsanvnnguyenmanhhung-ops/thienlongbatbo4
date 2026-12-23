-- ½çÃæµÄÄ¬ÈÏÎ»ÖÃ
local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;

local g_MenPaiNameList =
{
	[0]  ="#{WCBZ_180128_59}",	--ÉÙÁÖ
	[1]  ="#{WCBZ_180128_65}",	--Ã÷½Ì
	[2]  ="#{WCBZ_180128_67}",	--Ø¤°ï
	[3]  ="#{WCBZ_180128_61}",	--Îäµ±
	[4]  ="#{WCBZ_180128_68}",	--¶ëáÒ
	[5]  ="#{WCBZ_180128_66}",	--ÐÇËÞ
	[6]  ="#{WCBZ_180128_60}",	--ÌìÁú
	[7]  ="#{WCBZ_180128_63}",	--ÌìÉ½
	[8]  ="#{WCBZ_180128_64}",	--åÐÒ£
	[9]  ="#{WCBZ_180128_57}",	--ÎÞÃÅÅÉ
	[10] ="#{WCBZ_180128_62}",	--Ä½ÈÝ
	[11] ="#{WCBZ_180128_69}",	--ÌÆÃÅ
	[12] ="#{WCBZ_180128_70}",	--¹í¹È
	[13] ="#{WCBZ_180516_646}",	--ÌÒ»¨µº
	[14] ="#{XMPHM_210604_01}",
	[15] ="#{GMGameInterface_Script_DataPool_Info_ERenGu}", --menpai15 mptodo
}

local g_TarGuid = ""
local g_TarMenpai = 9
local g_TarName = ""

function NoDiffMatch_JoinChoseMP_PreLoad()
	--this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
    this:RegisterEvent("CORPS_INVITE_MEM_AGREE_2018")
	--Õ½¶ÓÏà¹ØµÄUI¶¼Òª¹Ø±Õ
	this:RegisterEvent("CORPS_ALL_UI_CLOSED_2018")
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)
	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function NoDiffMatch_JoinChoseMP_OnLoad()
	
end

function NoDiffMatch_JoinChoseMP_OnEvent(event)

	if event == "CORPS_INVITE_MEM_AGREE_2018" then
		NoDiffMatch_JoinChoseMP_Show()
		
	elseif( event == "ADJEST_UI_POS" ) then
		NoDiffMatch_JoinChoseMP_ResetPos()

	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		NoDiffMatch_JoinChoseMP_ResetPos()
	end

end

function NoDiffMatch_JoinChoseMP_Show()
		g_TarName = tostring(arg0)
		g_TarGuid = tostring(arg1)
		g_TarMenpai = 9
		
		local toptext = ScriptGlobal_Format("#{WCBZ_180128_135}" , g_TarName );
		NoDiffMatch_JoinChoseMP_TopText:SetText(toptext)
		
		local maintext = ScriptGlobal_Format("#{WCBZ_180128_136}" , g_TarName );
		NoDiffMatch_JoinChoseMP_MainText:SetText(maintext)
		
		
		NoDiffMatch_JoinChoseMP_Choice:ResetList();
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Hãy ch÷n phái tham ð¤u", -1 );
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Thiªu Lâm", 0 );
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Minh Giáo", 1 );
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Cái Bang", 2 );
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Võ Ðang", 3 );
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Nga Mi", 4 );
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Tinh Túc", 5 );
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Thiên Long", 6 );
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Thiên S½n", 7 );
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Tiêu Dao", 8 );
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Mµ Dung", 10);
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Ðß¶ng Môn", 11);
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("QuÖ C¯c", 12);
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Ðào Hoa Ðäo", 13);
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Tuy®t Tình", 14);
		NoDiffMatch_JoinChoseMP_Choice:ComboBoxAddItem("Ác Nhân C¯c", 15);--menpai15 mptodo
		NoDiffMatch_JoinChoseMP_Choice:SetText("#{WCBZ_180128_137}")
		NoDiffMatch_JoinChoseMP_Choice:SetCurrentSelect( 0 );
			
		this:Show()
end

function NoDiffMatch_JoinChoseMP_Choice_Clicked()
	
	local _name,ComIdx = NoDiffMatch_JoinChoseMP_Choice:GetCurrentSelect()
	
	if ComIdx >= 0 and ComIdx <= 15 then --menpai15 mptodo
		NoDiffMatch_JoinChoseMP_Choice:SetText(g_MenPaiNameList[ComIdx])
		g_TarMenpai = ComIdx
	end
	
end

function NoDiffMatch_JoinChoseMP_OK_Clicked()
	
	if g_TarMenpai < 0 or g_TarMenpai > 15 or g_TarMenpai == 9 then--menpai15 mptodo
		local tips = ScriptGlobal_Format("#{WCBZ_180128_138}" , g_TarName );
		PushDebugMessage(tips)
		return
	end
	
	local nRet = CorpsUI_2018:CorpsOper_InviteCorps(2, g_TarMenpai)

	if nRet == nil then
		this:Hide()
		return
	end
	--0¡¢Ã»¶ÓÎé
	if nRet == 0 then
		PushDebugMessage("#{WCBZ_180128_115}")
		this:Hide()
		return
	end
	--1¡¢Ö»ÓÐÕ½¶ÓµÄ¶Ó³¤»ò¸±¶Ó³¤×÷Îª¶Ó³¤Ê±£¬²Å¿ÉÑûÇë¶ÓÔ±¼ÓÈëÕ½¶Ó
	if nRet == 1 then
		PushDebugMessage("#{WCBZ_180128_115}")
		this:Hide()
		return
	end
	-- Ö»ÓÐÕ½¶ÓµÄ¶Ó³¤»ò¸±¶Ó³¤×÷Îª¶Ó³¤Ê±£¬²Å¿ÉÑûÇë¶ÓÔ±¼ÓÈëÕ½¶Ó
	if nRet == 2 then
		PushDebugMessage("#{WCBZ_180128_115}")
		this:Hide()
		return
	end
	
	if nRet == 3 then
		PushDebugMessage("#{WCBZ_180128_116}")
		this:Hide()
		return
	end
	
	-- ²»×ã2ÈË
	if nRet == 4 then
		PushDebugMessage("#{WCBZ_180128_118}")
		this:Hide()
		return
	end
	
	if nRet == 5 then
		PushDebugMessage("#{WCBZ_180128_139}")
		return
	end
	
	--µ÷ÓÃ½Ó¿Ú
	this:Hide()
end

function NoDiffMatch_JoinChoseMP_Close_Clicked()
	PushEvent("CORPS_INVITE_CANCLECHOOSEMP_2018", g_TarName)
end

--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function NoDiffMatch_JoinChoseMP_ResetPos()
	NoDiffMatch_JoinChoseMP_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	NoDiffMatch_JoinChoseMP_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end

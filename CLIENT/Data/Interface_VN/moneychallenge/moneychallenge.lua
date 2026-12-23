local g_MoneyChallengeSide = -1;

local g_MChallenge_MsgSize = 27
local g_MChallenge_ErrorMsg =
{
[1] = "#{SJBW_130823_02}";			--²»ÔÚÐ£³¡
[2] = "#{SJBW_130823_03}";			--¶Ô·½²»ÔÚÐ£³¡
[3] = "#{SJBW_130823_04}";				--µÈ¼¶²»×ã15
[4] = "#{SJBW_130823_05}";				--¶Ô·½µÈ¼¶²»×ã15
[5] = "#{SJBW_130823_06}";				--ÉÍ½ð³ØÓÐÇ®Î´Áì
[6] = "#{SJBW_130823_07}";				--¶Ô·½ÉÍ½ð³ØÓÐÇ®Î´Áì
[7] = "#{SJBW_130823_08}";				--ÒÉËÆ±»µÁ,¶ÌÐÅÑéÖ¤
[8] = "#{SJBW_130823_09}";				--½ûÖ¹½»Ò×
[9] = "#{ZYXT_120528_16}";				--°²È«Ê±¼ä
[10] = "#{SJBW_130823_10}";				--ÌùÉíÓ²¼þÃÜ±£
[11] = "";				--µç»°ÃÜ±£(Õâ¸öÓÐÌáÊ¾ÁË)
[12] = "#{SJBW_130823_13}";				--×Ô¼ºÓÐÐ¡¶Ó
[13] = "#{SJBW_130823_14}";				--¶Ô·½ÓÐÐ¡¶Ó
[14] = "#{SJBW_130823_15}";				--×Ô¼ºÓÐÍÅ¶Ó
[15] = "#{SJBW_130823_16}";				--¶Ô·½ÓÐÍÅ¶Ó
[16] = "";				--×Ô¼ºÓÐÈ·ÈÏ¿ò
[17] = "#{SJBW_130823_17}";				--¶Ô·½ÓÐÈ·ÈÏ¿ò
[18] = "#{SJBW_130823_24}";				--×Ô¼º¾Ü¾ø
[19] = "#{SJBW_130823_25}";				--¶Ô·½¾Ü¾ø
[20] = "#{SJBW_130823_24}";				--×Ô¼ºÈ¡Ïû
[21] = "#{SJBW_130823_25}";				--¶Ô·½È¡Ïû
[22] = "#{SJBW_130823_29}";				--Ç®Êý²»¶Ô
[23] = "#{SJBW_130823_30}";				--Ç®²»¹»
[24] = "#{SJBW_130823_34}";				--Ç®²»¹»
[25] = "#{SJBW_130823_33}";				--ÌôÕ½·½Ç®²»¹»
[26] = "#{SJBW_130823_35}";				--¶Ô·½²»ÔÚÈ·ÈÏ×´Ì¬
[27] = "#{SJBW_130823_64}";				--ÉÍ½ð±ÈÎäÃ»ÓÐ¿ª·Å
}
function MoneyChallenge_PreLoad()

	-- ´ò¿ª½çÃæ
	this:RegisterEvent("MONEY_CHALLENGE_OPEN");

	this:RegisterEvent("MONEY_CHALLENGE_CLOSE");
	this:RegisterEvent("MONEY_CHALLENGE_UPDATE");
	this:RegisterEvent("MONEY_CHALLENGE_MESSAGE");

end

-- ×¢²áonLoadÊÂ¼þ
function MoneyChallenge_OnLoad()

end

-- OnEvent
function MoneyChallenge_OnEvent(event)

	-- ´ò¿ª½çÃæÊÂ¼þ.
	--
	
	if ( event == "MONEY_CHALLENGE_OPEN" ) then
		g_MoneyChallengeSide = tonumber(arg0);
		if g_MoneyChallengeSide ~= 0 and g_MoneyChallengeSide ~= 1 then
			MoneyChallenge_CloseAll()
			return
		end
		MoneyChallenge_Open(arg1)
		this:Show()
		DataPool:SetCanUseHotKey(0);
		return
	end;

	if ( event == "MONEY_CHALLENGE_CLOSE" ) then
		g_MoneyChallengeSide = -1
		this:Hide()
		return
	end;

	if ( event == "MONEY_CHALLENGE_UPDATE" ) then
		local nMoney = arg0
		MoneyChallenge_MoneyEditorText:Hide()
		MoneyChallenge_MoneySimpleText:SetText(nMoney)
		MoneyChallenge_MoneyLace:Show()
		MoneyChallenge_InviteButton:Disable()
		MoneyChallenge_AcceptButton:Hide()
		MoneyChallenge_RefuseButton:Hide()
		MoneyChallenge_WaitText:Show()
		return;
	end;

	--if(event == "HIDE_ON_SCENE_TRANSED" and this:IsVisible()) then
	--	this:Hide();
	--end
	if ( event == "MONEY_CHALLENGE_MESSAGE" ) then
		local errID = tonumber(arg0)
		if errID < 1 or errID > g_MChallenge_MsgSize then
			return
		end
		PushDebugMessage(g_MChallenge_ErrorMsg[errID])
	end
	
end

function MoneyChallenge_Open(nMoney)
		MoneyChallenge_FakeObject1:SetFakeObject("")--ÏÈÇå¿ÕÒÑ¾­ÏÔÊ¾µÄÄ£ÐÍ,·ñÔò¿ÉÄÜ»á³öcrash
		MoneyChallenge_FakeObject2:SetFakeObject("")--Ò»¸öÄ£ÐÍ±»¶à¸ö´°¿Ú»æÖÆ,±Ø±À
	if g_MoneyChallengeSide == 0 then
	
		--×Ô¼ºÊÇÖ÷ÌôÕ½·½,×Ô¼ºÔÚ×ó±ß,¶Ô·½ÔÚÓÒ±ß
		local strModelName, strCharName, nlevel, menpai = DataPool:MoneyChallengeGetInfo(0)
		--local strCharName =  Player:GetName();
		--local menpai = Player:GetData("MEMPAI");
		--local nlevel = Player:GetData("LEVEL")
		MoneyChallenge_Name1:SetText(strCharName)
		MoneyChallenge_menpai1:SetText(MoneyChallenge_GetMenpaiName(menpai))
		MoneyChallenge_level1:SetText(tostring(nlevel))
		MoneyChallenge_FakeObject1:SetFakeObject(strModelName);
		
		strModelName, strCharName, nlevel, menpai = DataPool:MoneyChallengeGetInfo(1)
		MoneyChallenge_Name2:SetText(strCharName)
		MoneyChallenge_menpai2:SetText(MoneyChallenge_GetMenpaiName(menpai))
		MoneyChallenge_level2:SetText(tostring(nlevel))
		MoneyChallenge_FakeObject2:SetFakeObject(strModelName)
		
		MoneyChallenge_MoneyEditorText:Show()
		MoneyChallenge_MoneyEditorText:SetText(nMoney)
		MoneyChallenge_MoneyLace:Hide()
		MoneyChallenge_InviteButton:Show()
		MoneyChallenge_InviteButton:Enable()
		MoneyChallenge_AcceptButton:Hide()
		MoneyChallenge_RefuseButton:Hide()
		MoneyChallenge_WaitText:Hide()
		
		this:Show();
		
	elseif g_MoneyChallengeSide == 1 then
		--×Ô¼ºÊÇ±»ÌôÕ½·½,×Ô¼ºÔÚÓÒ±ß,¶Ô·½ÔÚ×ó±ß
		local strModelName, strCharName, nlevel, menpai = DataPool:MoneyChallengeGetInfo(0)
		--local strCharName =  Player:GetName();
		--local menpai = Player:GetData("MEMPAI");
		--local nlevel = Player:GetData("LEVEL")
		MoneyChallenge_Name2:SetText(strCharName)
		MoneyChallenge_menpai2:SetText(MoneyChallenge_GetMenpaiName(menpai))
		MoneyChallenge_level2:SetText(tostring(nlevel))
		MoneyChallenge_FakeObject2:SetFakeObject(strModelName);
		
		local strModelName = ""
		strModelName, strCharName, nlevel, menpai = DataPool:MoneyChallengeGetInfo(1)
		MoneyChallenge_Name1:SetText(strCharName)
		MoneyChallenge_menpai1:SetText(MoneyChallenge_GetMenpaiName(menpai))
		MoneyChallenge_level1:SetText(tostring(nlevel))
		MoneyChallenge_FakeObject1:SetFakeObject(strModelName)
		
		MoneyChallenge_MoneyEditorText:Hide()
		MoneyChallenge_MoneySimpleText:SetText(nMoney)
		MoneyChallenge_MoneyLace:Show()
		MoneyChallenge_InviteButton:Hide()
		MoneyChallenge_AcceptButton:Show()
		MoneyChallenge_RefuseButton:Show()
		MoneyChallenge_WaitText:Hide()
		this:Show();
	else
		this:Hide();
	end
end
function MoneyChallenge_CloseAll()
	g_MoneyChallengeSide = -1
	this:Hide();
end

function MoneyChallenge_OnInviteButtonClick()
	if g_MoneyChallengeSide ~= 0 then
		return
	end
	local nMoney = tonumber(MoneyChallenge_MoneyEditorText:GetText());
	if nMoney == nil or nMoney < 1 or nMoney > 100 then
		PushDebugMessage("#{SJBW_130823_26}");
		return
	end
	DataPool:MoneyChallengeInvite2(nMoney)
end

function MoneyChallenge_OnAcceptButtonClick()
	if g_MoneyChallengeSide ~= 1 then
		return
	end
	DataPool:MoneyChallengeAccept()
end

function MoneyChallenge_MoneyEditorText_Change()
	local nMoney = tonumber(MoneyChallenge_MoneyEditorText:GetText());
	if nMoney == nil or nMoney < 1 then
		MoneyChallenge_MoneyEditorText:SetText("1")
		--PushDebugMessage("#{SJBW_130823_26}");
		return
	end
	if nMoney > 100 then
		MoneyChallenge_MoneyEditorText:SetText("100")
		PushDebugMessage("#{SJBW_130823_26}");
		return
	end
end

--===============================================
-- ´°¿Ú¹Ø±ÕÖ´ÐÐµÄ   Hidden
--===============================================
function MoneyChallenge_Cancel()

	DataPool:MoneyChallengeClose(g_MoneyChallengeSide)
	
	DataPool:SetCanUseHotKey(1);

end



function MoneyChallenge_GetMenpaiName(menpai)
		local strMenPai = ""
		if(0 == menpai) then
			strMenPai = "Thiªu Lâm";
		elseif(1 == menpai) then
			strMenPai = "Minh Giáo";
		elseif(2 == menpai) then
			strMenPai = "Cái Bang";
		elseif(3 == menpai) then
			strMenPai = "Võ Ðang";
		elseif(4 == menpai) then
			strMenPai = "Nga Mi";
		elseif(5 == menpai) then
			strMenPai = "Tinh Túc";
		elseif(6 == menpai) then
			strMenPai = "Thiên Long";
		elseif(7 == menpai) then
			strMenPai = "Thiên S½n";
		elseif(8 == menpai) then
			strMenPai = "Tiêu Dao";
		elseif(10 == menpai) then
			strMenPai = "Mµ Dung";
		elseif(11 == menpai) then
			strMenPai = "Ðß¶ng Môn";
		elseif(12 == menpai) then
			strMenPai = "QuÖ C¯c";
		elseif(13 == menpai) then
			strMenPai = "#{XQ_MP_15}"; --ÌÒ»¨µº
		elseif(14 == menpai) then
			strMenPai = "#{XMPHM_210604_01}"; 
		elseif(15 == menpai) then--menpai15 mptodo
			strMenPai = "#{GMGameInterface_Script_DataPool_Info_ERenGu}"; 
		else
			strMenPai = "Tñ do";
		end
		return strMenPai
end
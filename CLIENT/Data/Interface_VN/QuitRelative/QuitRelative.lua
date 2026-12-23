
-- 1-ÕýÔÚÍË³öÓÎÏ·...
-- 2-ºÍ·þÎñÆ÷µÄÁ¬½Ó±»¶Ï¿ª£¬ÊÇ·ñ³¢ÊÔÖØÐÂÁ´½Ó?
-- 3-ÕýÔÚÖØÐÂÁ¬½Ó·þÎñÆ÷...
-- 4-Á¬½Ó³É¹¦£¬ÕýÔÚÖØÐÂ½øÈë³¡¾°...
-- 5-Á¬½ÓÊ§°Ü
local QuitRelative_Status = 0;


--===============================================
-- OnLoad()
--===============================================
function QuitRelative_PreLoad()
	this:RegisterEvent("QUIT_RELATIVE",true);
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
end

function QuitRelative_OnLoad()

end


--===============================================
-- OnEvent()
--===============================================
function QuitRelative_OnEvent(event)
	if(event == "QUIT_RELATIVE") then
	   QuitRelative_Xunyou_Button:Hide()
		if(arg0 == "QuitGaming...") then

			this:Show();
			QuitRelative_OK_Button:Hide();
			QuitRelative_Cancel_Button:Hide();
			QuitRelative_Text:SetText("Ðang thoát...");
			QuitRelativeSelectUpdateRect();
			QuitRelative_Status=1;
		elseif(arg0 == "AskReconnect") then
			if(IsWindowShow("ChangyigeZigeCheck")) then
				CloseWindow("ChangyigeZigeCheck", true);
			end
			Lua_CloseHuiTianDanMsg();
			PushEvent("CHIXUEQYD_CLOSE")
			--Çå¿Õ×î½ü¹ºÂòÔª±¦ÉÌµê
			ClearRecentBuyYuanbaoShop();
			ClearRecentBuyYuanbaoShop_Bind();
			ClearRecentBuyGiftTokenShop();
			ClearRecentBuyVipShop();
            ClearRecentBuyLiJinShop();
			this:Show();
			QuitRelative_Time_Text:SetProperty("Timer", tostring(30));
	    		QuitRelative_Time_Text:Show();
			QuitRelative_OK_Button:Show();
			QuitRelative_OK_Button:Enable();
			QuitRelative_Cancel_Button:Show();
			QuitRelative_Cancel_Button:Enable();
			QuitRelative_Text:SetText("M¤t kªt n¯i v¾i máy chü, có kªt n¯i lÕi bình thß¶ng không?");
		--	QuitRelative_Xunyou_Button:Show()
			QuitRelative_Xunyou_Button:Hide()
			QuitRelativeSelectUpdateRect();
			QuitRelative_Status=2;
			Lua_DroppedStatistics(); 
			--¿Í»§¶Ë¶ÏÁ¬£ºÒ»¶¨»á´ò¿ªÕâ¸öaskReconnect ¾ÍÔÚÕâÀï¹Ø±ÕÂ¼ÖÆ
			StopTLBBRecorder();
		elseif(arg0 == "EnterScene") then
			if(this:IsVisible()) then
				QuitRelative_Text:SetText("Kªt n¯i thành công, b¡t ð¥u vào trò ch½i...");
				QuitRelative_Status=4;
			end
		elseif(arg0 == "ConnFailed") then
			this:Show();
			QuitRelative_OK_Button:Disable();
			QuitRelative_Cancel_Button:Enable();
			QuitRelative_Text:SetText("Kªt n¯i th¤t bÕi, l²i: #r" .. arg1);
			QuitRelative_Status=5;
		end

	elseif(event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide();
	end
end

function QuitRelative_OK_Clicked()
	if(QuitRelative_Status == 2) then
		--½øÈë¶ÏÏßÖØÁ¬
		QuitRelative_OK_Button:Hide();
		QuitRelative_Time_Text:Hide();
		QuitRelative_Cancel_Button:Enable();
		QuitRelative_Text:SetText("Ðang kªt n¯i máy chü...");
		QuitRelativeSelectUpdateRect();
		QuitRelative_Status=3;
		EnterReconnect(true);
	end
end

function QuitRelative_Cancel_Clicked()
	--ÕýÔÚÑ¯ÎÊÊÇ·ñÖØÁ¬»òÕßÕýÔÚÖØÁ¬
	if(QuitRelative_Status == 2 or QuitRelative_Status == 3) then
		--·ÅÆúÖØÁ¬£¬Ö±½ÓÍË³ö
		EnterReconnect(false);
	elseif(QuitRelative_Status == 5) then
		QuitApplication("quit");
	end
end


function QuitRelativeSelectUpdateRect()
	local nWidth, nHeight = QuitRelative_Text:GetWindowSize();
	local nTitleHeight = 0;
	local nBottomHeight = 25;
	if SystemSetup:IsClassic() == 0 then
		nTitleHeight = 14;
		nBottomHeight = 30;
	end
	nWindowHeight = nTitleHeight + nBottomHeight + nHeight;
	QuitRelative_Frame:SetProperty( "AbsoluteHeight", tostring( nWindowHeight ) );
end

function QuitRelative_xunyou_Clicked()
	--if IsInStallXunYou() == 1 then
	--	RunXunYou()
	--else
		--PushEvent("XUNYOU_INSTALL_SURE")
	--end
end

--bãi quán tin tÑc

--(quán chü) gæi ði Tân thiªp vçn là h°i phøc bài post
local NEW_MESSAGE   = 0;
local REPLY_MESSAGE = 1;
local g_NewOrReply  = NEW_MESSAGE;

--quán chü ho£c là ngß¶i mua d¤u hi®u	=1 tö vë quán chü   =0 tö vë ngß¶i mua
local SALESMAN = 1;
local BUYER  = 0;
local g_nSalesman = -1;

-- sØa chæa quäng cáo ngæ cái nút lßÞng chüng trÕng thái'tuyên b¯', 'sØa ð±i'
local AD_ISSUE		=0  
local AD_REJIGGER =1  
local g_AdState		= AD_REJIGGER;

--h°i phøc cái nút ð¯i Ñng tin tÑc ID
local g_nMessageId = -1;

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_StallMessage_Frame_UnifiedXPosition;
local g_StallMessage_Frame_UnifiedYPosition;

--===============================================
-- OnLoad()
--===============================================
function StallMessage_PreLoad()

	this:RegisterEvent("OPEN_STALL_MESSAGE");
	this:RegisterEvent("CLOSE_STALL_MESSAGE");
	
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS")

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

end

function StallMessage_OnLoad()

	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_StallMessage_Frame_UnifiedXPosition	= StallMessage_Frame : GetProperty("UnifiedXPosition");
	g_StallMessage_Frame_UnifiedYPosition	= StallMessage_Frame : GetProperty("UnifiedYPosition");

end

--===============================================
-- OnEvent()
--===============================================
function StallMessage_OnEvent(event)

	if(event == "OPEN_STALL_MESSAGE") then

		--quán chü Tá Khai BBS
		if(arg0 == "sale") then
			g_nSalesman = SALESMAN;
			StallMessage_Checkbox_Locked:Disable();
			StallMessage_Checkbox_Locked:SetCheck(0);

			if(g_AdState == AD_ISSUE) then
				StallMessage_Ad:SetText("GØi");
				StallMessage_EditText:Show();
				StallMessage_StaticText:Hide();
			else
				StallMessage_Ad:SetText("Ð±i ");
				StallMessage_EditText:Hide();
				StallMessage_StaticText:Show();
				StallMessage_StaticText:SetText("#c9CCF00".. StallSale:GetAdvertise(0));
				StallMessage_EditText:SetText(StallSale:GetAdvertise(1));
			end

			--chï c¥n là quán chü Tá Khai, thüy chung c¥n bi¬u hi®n này cái nút			
			StallMessage_Ad:Show();
			StallMessage_ClearMessage:Show()

		elseif(arg0 == "buy") then
			g_nSalesman = BUYER;
			StallMessage_Ad:Hide();
			StallMessage_ClearMessage:Hide()
		end
		
		this:Show();
		g_nMessageId = -1;
		StallMessage_UpdateFrame();
		
	elseif(event == "CLOSE_STALL_MESSAGE") then
		this:Hide();
	end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i tay nãi m£t biên v¸ trí
		StallMessage_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i tay nãi m£t biên v¸ trí	
		StallMessage_Frame_On_ResetPos()
	end

end

--===============================================
-- OnEvent()
--===============================================
--c¤p AddChatBoardElementhàm s¯ thêm cái tham s¯, truy«n vào indextö vë là ð® m¤y ði«u tin tÑc,
--chính mình bãi quán trung indexVi  -2  ðªn  -21 , ngß¶i khác bãi quán trung indexVi  -22  ðªn  -41
--· trên m£t ði¬m ðánh hæu ki®n khi có th¬ thông qua này IDnh§n ðßþc lên tiªng nµi dung, dùng cho cØ báo.
--by wangdw 2008.05.22
function StallMessage_UpdateFrame(event)

	StallMessage_Desc:ClearAllElement();
		
	local nMsgId;
	local szAuthorName;
	local szTime;
	local szMessage;
	local bReply;
	local szReplyMsg;
	
	--ð¯i v¾i quán chü
	if(g_nSalesman == SALESMAN) then
	
		StallMessage_EditText:Hide();
		StallMessage_StaticText:Show();
		
		g_AdState = AD_REJIGGER;
		StallMessage_Ad:SetText("Ð±i ");

		local nMessageNum = StallBbs:GetMessageNum("sale");
		for i=1, nMessageNum do
			
			nMsgId,szAuthorName,szTime,szMessage,bReply,szReplyMsg = StallBbs:EnumMessage(i-1,"sale");
			
			--1, ð¯i l§p tên cùng IDt± hþp, nªu là chính mình,
			if(szAuthorName == "#{_INFOUSR"..Player:GetName().."}("..StallSale:GetGuid()..")" )then
				StallMessage_Desc:AddChatBoardElement(szAuthorName);
				--StallMessage_Desc:AddChatBoardElement(szTime);
				StallMessage_Desc:AddChatBoardElement(szTime..":#c9CCF00"..szMessage);
				
			elseif(szAuthorName == "_SYSTEM")  then
				StallMessage_Desc:AddChatBoardElement("Mua bän ghi chép: "..szTime);
				--StallMessage_Desc:AddChatBoardElement(szTime);
				StallMessage_Desc:AddChatBoardElement("#R"..szMessage,i-1);
			
			--2, nªu không phäi chính mình
			else
				StallMessage_Desc:AddChatBoardElement(szAuthorName,i-1);
				--StallMessage_Desc:AddChatBoardElement(szTime);
				StallMessage_Desc:AddChatBoardElement(szTime..":#c9CCF00"..szMessage);
				--nªu ðã có h°i phøc tin tÑc
				if(bReply == true) then
					StallMessage_Desc:AddChatBoardElement("  Quán chü h°i phøc: "..szReplyMsg);
				else
					--h°i phøc cái nút
					--StallMessage_Desc: AddOptionElement("h°i phøc". . Tostring(nMsgId));
					StallMessage_Desc:AddOptionElement("H°i phøc &".. nMsgId ..",0$-1");
				end
			
			end
		end
	
	--ð¯i v¾i ngß¶i mua
	elseif(g_nSalesman == BUYER) then
		StallMessage_StaticText:SetText("#c9CCF00"..StallBuy:GetAdvertise());

		nMessageNum = StallBbs:GetMessageNum("buy");
		
		--không th¬ h°i phøc
		StallMessage_Checkbox_Locked:SetCheck(0);
		StallMessage_Checkbox_Locked:Disable();

		
		for i=1, nMessageNum do
			
			nMsgId,szAuthorName,szTime,szMessage,bReply,szReplyMsg = StallBbs:EnumMessage(i-1,"buy");
			
			if(szAuthorName == "_SYSTEM")  then
				
				StallMessage_Desc:AddChatBoardElement("Mua bän ghi chép: "..szTime);
				--StallMessage_Desc:AddChatBoardElement(szTime);
				StallMessage_Desc:AddChatBoardElement("#R"..szMessage,i-1+20);

			else
				StallMessage_Desc:AddChatBoardElement(szAuthorName,i-1+20);
				--StallMessage_Desc:AddChatBoardElement(szTime);
				StallMessage_Desc:AddChatBoardElement(szTime..":#c9CCF00"..szMessage);
				if(bReply == true) then
					StallMessage_Desc:AddChatBoardElement("  Quán chü h°i phøc: "..szReplyMsg);
				end
			
			end
			
		end
	end
	StallMessage_Desc:PageEnd();
end

--===============================================
-- OnEvent()
--===============================================
function StallMessage_FrameUpdate()
	
end

--===============================================
-- tuyên b¯  & h°i phøc, có hai cái trÕng thái (chï có · quán chü m£t biên thßþng hæu hi®u)
--     trÕng thái 1. 'tuyên b¯'
--     trÕng thái 2. 'h°i phøc'
--===============================================
function StallMessage_SendMessage_Clicked()

	--ð¯i v¾i quán chü
	if(g_nSalesman == SALESMAN) then
	
		if(g_NewOrReply == NEW_MESSAGE) then
			--phát Tân tin tÑc
			StallBbs:AddMessage(StallMessage_EditInfoText:GetText(),"sale");
			
		else
			--h°i phøc
			StallBbs:ReplyMessage(g_nMessageId+0,StallMessage_EditInfoText:GetText());
			g_NewOrReply = NEW_MESSAGE;
			StallMessage_Checkbox_Text:SetText("");
					
		end
		
	-- ð¯i v¾i ngß¶i mua	(không có h°i phøc trÕng thái)
	elseif(g_nSalesman == BUYER)  then

			StallBbs:AddMessage(StallMessage_EditInfoText:GetText(),"buy");
		
	end
	
	
	StallMessage_EditInfoText:SetText("");

end


--===============================================
-- rõ ràng nh¡n lÕi
--===============================================
function StallMessage_ClearMessage_Clicked()

	local nMessageNum = StallBbs:GetMessageNum("sale");
	if(nMessageNum <= 0) then
	   return
	end
	
	StallMessage_Desc:ClearAllElement();
	StallBbs:DeleteMessageByID(-1)
	StallMessage_Desc:PageEnd();

end

--===============================================
-- quäng cáo xác ð¸nh cái nút, có hai cái trÕng thái (chï có · quán chü m£t biên thßþng hæu hi®u)
--     trÕng thái 1. 'tuyên b¯'
--     trÕng thái 2. 'sØa ð±i'
--===============================================
function StallMessage_Ad_Clicked()

	if(g_AdState == AD_ISSUE) then
	
		local ret , uiString = StallSale:ApplyAd(StallMessage_EditText:GetText())
		if ret == 0  then
			return;
		end

		StallMessage_StaticText:SetText("#B"..uiString);
		StallMessage_EditText:Hide();
		StallMessage_StaticText:Show();
		
		g_AdState = AD_REJIGGER;
		StallMessage_Ad:SetText("Ð±i ");
		
		
		StallMessage_EditText:SetProperty("DefaultEditBox", "False");
	
	else

		StallMessage_EditText:Show();
		StallMessage_StaticText:Hide();
		g_AdState = AD_ISSUE;
		StallMessage_Ad:SetText("GØi");
		StallMessage_EditText:SetProperty("DefaultEditBox", "True");

	end

end

--===============================================
-- ði¬m ðánh mµt cái h°i phøc cái nút thao tác  
--===============================================
function StallMessageOption_Clicked()

	pos1,pos2 = string.find(arg0,"#");
	pos3,pos4 = string.find(arg0,",");
	
	AxTrace(0,0, pos1 .. pos2 .. pos3 .. pos4 );
	
	-- bän ghi chép ði¬m ðánh tin tÑc ID	
	g_nMessageId = string.sub(arg0, pos2+1,pos3-1 );
	
	-- tß½ng Ñng m£t biên thay ð±i
	StallMessage_Checkbox_Locked:SetCheck(1);
	StallMessage_Checkbox_Locked:Enable();
	
	StallMessage_Checkbox_Text:SetText("Trä l¶i tin nh¡n");
	
	StallMessage_EditInfoText:SetProperty("DefaultEditBox", "True");
	
	g_NewOrReply = REPLY_MESSAGE;

end

--===============================================
-- (ði¬m ðánh CheckBox) hüy bö h°i phøc trÕng thái  
--===============================================
function StallMessage_ReplyCheck_Clicked()

	-- tß½ng Ñng m£t biên thay ð±i
	StallMessage_Checkbox_Locked:SetCheck(0);
	StallMessage_Checkbox_Locked:Disable();
	StallMessage_Checkbox_Text:SetText("");
	
	g_NewOrReply = NEW_MESSAGE;

end

function StallMessage_Frame_OnHiden()
	StallMessage_EditInfoText:SetProperty("DefaultEditBox", "False");
	StallMessage_EditText:SetProperty("DefaultEditBox", "False");
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function StallMessage_Frame_On_ResetPos()

	StallMessage_Frame : SetProperty("UnifiedXPosition", g_StallMessage_Frame_UnifiedXPosition);
	StallMessage_Frame : SetProperty("UnifiedYPosition", g_StallMessage_Frame_UnifiedYPosition);

end
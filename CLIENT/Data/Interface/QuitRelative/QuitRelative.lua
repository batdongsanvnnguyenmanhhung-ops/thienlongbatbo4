
--1 -Ðang thoát game...
--2 -Kªt n¯i v¾i máy chü b¸ ng¡t, có mu¯n thØ kªt n¯i lÕi?
--3 -Ðang kªt n¯i lÕi máy chü...
--4 -Kªt n¯i thành công, ðang vào lÕi cänh...
--5 -Kªt n¯i th¤t bÕi
local QuitRelative_Status = 0;


--===============================================
-- OnLoad()
--===============================================
function QuitRelative_PreLoad()
	this:RegisterEvent("QUIT_RELATIVE");
	this:RegisterEvent("PLAYER_ENTERING_WORLD");
end

function QuitRelative_OnLoad()

end


--===============================================
-- OnEvent()
--===============================================
function QuitRelative_OnEvent(event)
	if(event == "QUIT_RELATIVE") then
		if(arg0 == "QuitGaming...") then
			
			this:Show();
			QuitRelative_OK_Button:Hide();
			QuitRelative_Cancel_Button:Hide();
			QuitRelative_Text:SetText("Ðang thoát game...");
			QuitRelativeSelectUpdateRect();
			QuitRelative_Status=1;
		elseif(arg0 == "AskReconnect") then
			--Xóa cØa hàng Nguyên bäo ðã mua g¥n ðây
			ClearRecentBuyYuanbaoShop();

			this:Show();
			QuitRelative_OK_Button:Show();
			QuitRelative_OK_Button:Enable();
			QuitRelative_Cancel_Button:Show();
			QuitRelative_Cancel_Button:Enable();
			QuitRelative_Text:SetText("Kªt n¯i v¾i máy chü b¸ ng¡t, có mu¯n thØ kªt n¯i lÕi không?");
			QuitRelativeSelectUpdateRect();
			QuitRelative_Status=2;
		elseif(arg0 == "EnterScene") then
			if(this:IsVisible()) then
				QuitRelative_Text:SetText("Kªt n¯i thành công, ðang vào lÕi cänh...");
				QuitRelative_Status=4;
			end
		elseif(arg0 == "ConnFailed") then
			this:Show();
			QuitRelative_OK_Button:Disable();
			QuitRelative_Cancel_Button:Enable();
			QuitRelative_Text:SetText("Kªt n¯i th¤t bÕi, l²i: #r" .. arg1);
			QuitRelative_Status=5;
		end
		
	elseif(event == "PLAYER_ENTERING_WORLD") then
		this:Hide();
	end
end

function QuitRelative_OK_Clicked()
	if(QuitRelative_Status == 2) then
		--Vào chª ðµ ng¡t kªt n¯i và kªt n¯i lÕi
		QuitRelative_OK_Button:Hide();
		QuitRelative_Cancel_Button:Enable();
		QuitRelative_Text:SetText("Ðang kªt n¯i lÕi máy chü...");
		QuitRelativeSelectUpdateRect();
		QuitRelative_Status=3;
		EnterReconnect(true);
	end
end

function QuitRelative_Cancel_Clicked()
	--Ðang höi có kªt n¯i lÕi ho£c ðang kªt n¯i lÕi
	if(QuitRelative_Status == 2 or QuitRelative_Status == 3) then
		--Bö qua kªt n¯i lÕi, thoát trñc tiªp
		EnterReconnect(false);
	elseif(QuitRelative_Status == 5) then
		QuitApplication("quit");
	end
end


function QuitRelativeSelectUpdateRect()
	local nWidth, nHeight = QuitRelative_Text:GetWindowSize();
	local nTitleHeight = 0;
	local nBottomHeight = 25;
	nWindowHeight = nTitleHeight + nBottomHeight + nHeight;
	QuitRelative_Frame:SetProperty( "AbsoluteHeight", tostring( nWindowHeight ) );
end
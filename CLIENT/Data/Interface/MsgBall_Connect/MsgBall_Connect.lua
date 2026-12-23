

--dñ thêm täi hàm s¯, có th¬ h½n næa chï có th¬ · trong này ðång kí k¸ch bän g¯c quan tâm chuy®n ki®n
function MsgBall_Connect_PreLoad()
	this:RegisterEvent("BAD_NET_STATUS");
	this:RegisterEvent("PLAYER_ENTERING_WORLD");
end

--thêm täi cØa s± th¶i ði¬m thuyên chuy¬n hàm s¯, thêm täi cØa s± ði®u hát th¸nh hành dùng mµt l¥n
function MsgBall_Connect_OnLoad()

end

--hß·ng Ñng sñ ki®n hàm s¯, ðß½ng ðång kí chuy®n ki®n phát sinh tình hình ð£c bi®t lúc ¤y thuyên chuy¬n hàm s¯
function MsgBall_Connect_OnEvent(event)
	if ( event == "BAD_NET_STATUS" ) then
		if this:IsVisible() then
			return;
		end
		this:Show();
	end
end

--dß¾i chï dùng ð¬ hµ tñ ð¸nh nghîa hàm s¯

function MsgBall_Connect_Action_Click()
	Open_Reconnect_Msg()
	this:Hide()
end
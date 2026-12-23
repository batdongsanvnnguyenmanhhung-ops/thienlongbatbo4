

--dñ thêm täi hàm s¯, có th¬ h½n næa chï có th¬ · trong này ðång kí k¸ch bän g¯c quan tâm chuy®n ki®n
function MsgBall_Connect_Msg_PreLoad()
	this:RegisterEvent("OPENT_MSG_RECONNECT");
end

--thêm täi cØa s± th¶i ði¬m thuyên chuy¬n hàm s¯, thêm täi cØa s± ði®u hát th¸nh hành dùng mµt l¥n
function MsgBall_Connect_Msg_OnLoad()

end

--hß·ng Ñng sñ ki®n hàm s¯, ðß½ng ðång kí chuy®n ki®n phát sinh tình hình ð£c bi®t lúc ¤y thuyên chuy¬n hàm s¯
function MsgBall_Connect_Msg_OnEvent(event)
	if ( event == "OPENT_MSG_RECONNECT" ) then
		this:Show();
	end
end

--dß¾i chï dùng ð¬ hµ tñ ð¸nh nghîa hàm s¯

function MsgBall_Connect_Msg_Bn1Click()
	this:Hide()
	Delay_Connect();
	DataPool:ReConnect()
end


function MsgBall_Connect_Msg_Bn2Click()
	this:Hide()
end

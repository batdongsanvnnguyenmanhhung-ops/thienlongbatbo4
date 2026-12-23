	
-----------------------------------------------------------------------------------------------------------------
--
--Vùng biªn toàn cøc
--

--Tên
local g_RoleName = {};

--Môn phái
local g_iMenPai = {};

--C¤p ðµ
local g_iLevel = {};

--Th¶i gian xóa còn lÕi
local g_iDelTime = {};

--Tên tài nguyên avatar
local g_FaceImg = {};

--TrÕng thái bán nhân v§t
local g_iCYGSate = {};

--Mô hình UI hi¬n th¸ trên giao di®n
local g_UIModel = {};

--Nút ch÷n
local g_BnSelCheck = {};

--Nhân v§t ðang ch÷n
local g_iCurSelRole = 0;

--S¯ lßþng nhân v§t hi®n tÕi
local g_iCurRoleCount = 0;

--Nªu là sau khi tÕo thành công thì làm m¾i giao di®n, phäi ch÷n nhân v§t ðßþc tÕo cu¯i cùng.
--
--0 -- TÕo nhân v§t th¤t bÕi.
--1 -- TÕo nhân v§t thành công.
local g_bCreateSuccess = 0;

--Tài nguyên giao di®n UI
local g_RolName_Text	= {};
local g_MenPai_Text	= {};
local g_Level_Text	= {};
local g_Delete_Text	= {};
local g_RolFace_Icon	= {};
local g_CYGState_Text = {};
local g_HighLightBack	= {};
local g_CreateInfo_Text = {};

------------------------------------------------------------------------------------------------------------------
--
--Khu vñc hàm s¯
--

--Ðång ký sñ ki®n on Load
function LoginSelectRole_PreLoad()
	--M· giao di®n
	this:RegisterEvent("GAMELOGIN_OPEN_SELECT_CHARACTOR");

	--Ðóng giao di®n
	this:RegisterEvent("GAMELOGIN_CLOSE_SELECT_CHARACTOR");

	--Làm m¾i thông tin nhân v§t
	this:RegisterEvent("GAMELOGIN_REFRESH_ROLE_SELECT_CHARACTOR");

	--TÕo nhân v§t thành công.
	this:RegisterEvent("GAMELOGIN_CREATE_ROLE_OK");

	this:RegisterEvent("ENTER_GAME");

	this:RegisterEvent("GAMELOGIN_SELECTCHARACTER");

	this:RegisterEvent("GAMELOGIN_BACKTO_SELECTCHAR_FROM_CREATECHAR")
	

end

--Ðång ký sñ ki®n on Load
function LoginSelectRole_OnLoad()

	--Tên nhân v§t
	--g_RoleName[1] = SelectRole_Role1_Name;
	--g_RoleName[2] = SelectRole_Role2_Name;
	--g_RoleName[3] = SelectRole_Role3_Name;

	g_RoleName[1] = ""
	g_RoleName[2] = ""
	g_RoleName[3] = ""

	--Môn phái nhân v§t
	g_iMenPai[1] = 0;
	g_iMenPai[2] = 0;
	g_iMenPai[3] = 0;

	--C¤p ðµ nhân v§t
	g_iLevel[1] = 0;
	g_iLevel[2] = 0;
	g_iLevel[3] = 0;

	g_iDelTime[1] = 0;
	g_iDelTime[2] = 0;
	g_iDelTime[3] = 0;

	--Thông tin hình ðÕi di®n nhân v§t
	g_FaceImg[1] = ""
	g_FaceImg[2] = ""
	g_FaceImg[3] = ""
	
	g_iCYGSate[1] = 0;
	g_iCYGSate[2] = 0;
	g_iCYGSate[3] = 0;

	--Nút ch÷n nhân v§t
	--g_BnSelCheck[1] = SelectRole_Role1;
	--g_BnSelCheck[2] = SelectRole_Role2;
	--g_BnSelCheck[3] = SelectRole_Role3;

	--Nút ch÷n
	--g_BnSelCheck[1]:SetProperty("CheckMode", "1");
	--g_BnSelCheck[2]:SetProperty("CheckMode", "1");
	--g_BnSelCheck[3]:SetProperty("CheckMode", "1");

	--g_BnSelCheck[1]:SetCheck( 0 );
	--g_BnSelCheck[2]:SetCheck( 0 );
	--g_BnSelCheck[3]:SetCheck( 0 );
	--Tên mô hình UI
	--g_UIModel[1] = SelectRole_Role1_Model;
	--g_UIModel[2] = SelectRole_Role2_Model;
	--g_UIModel[3] = SelectRole_Role3_Model;

	--SelectRole_Role1_Model:SetProperty("MouseHollow", "True");
	--SelectRole_Role2_Model:SetProperty("MouseHollow", "True");
	--SelectRole_Role3_Model:SetProperty("MouseHollow", "True");

	g_RolName_Text[1] = SelectRole_TargetInfo_Name_Text;
	g_RolName_Text[2] = SelectRole_TargetInfo_Name_Text2;
	g_RolName_Text[3] = SelectRole_TargetInfo_Name_Text3;

	g_MenPai_Text[1] = SelectRole_TargetInfo_Menpai_Text;
	g_MenPai_Text[2] = SelectRole_TargetInfo_Menpai_Text2;
	g_MenPai_Text[3] = SelectRole_TargetInfo_Menpai_Text3;

	g_Level_Text[1] = SelectRole_TargetInfo_Level_Text;
	g_Level_Text[2] = SelectRole_TargetInfo_Level_Text2;
	g_Level_Text[3] = SelectRole_TargetInfo_Level_Text3;

	g_Delete_Text[1] = SelectRole_TargetInfo_Delete;
	g_Delete_Text[2] = SelectRole_TargetInfo_Delete2;
	g_Delete_Text[3] = SelectRole_TargetInfo_Delete3;

	g_RolFace_Icon[1] = SelectRole_Icon;
	g_RolFace_Icon[2] = SelectRole_Icon2;
	g_RolFace_Icon[3] = SelectRole_Icon3;
	
	g_CYGState_Text[1] = SelectRole_TargetInfo_Sell;
	g_CYGState_Text[2] = SelectRole_TargetInfo_Sell2;
	g_CYGState_Text[3] = SelectRole_TargetInfo_Sell3;

	g_HighLightBack[1] = SelectRole_TargetInfo_Gaoliang1;
	g_HighLightBack[2] = SelectRole_TargetInfo_Gaoliang2;
	g_HighLightBack[3] = SelectRole_TargetInfo_Gaoliang3;

	g_CreateInfo_Text[1] = SelectRole_TargetInfo_Create;
	g_CreateInfo_Text[2] = SelectRole_TargetInfo_Create2;
	g_CreateInfo_Text[3] = SelectRole_TargetInfo_Create3;

	for i = 1, 3 do
		g_RolName_Text[i]:SetText("");
		g_MenPai_Text[i]:SetText("");
		g_Level_Text[i]:SetText("");
		g_Delete_Text[i]:SetText("");
		g_RolFace_Icon[i]:SetProperty("NormalImage", "")
		g_RolFace_Icon[i]:SetProperty("HoverImage", "")
		g_CYGState_Text[i]:SetText("");
		g_CYGState_Text[i]:Hide();
		g_HighLightBack[i]:Hide();
		g_CreateInfo_Text[i]:Show();
	end	
end

-- OnEvent
function LoginSelectRole_OnEvent(event)

	if( event == "GAMELOGIN_OPEN_SELECT_CHARACTOR" ) then

	    local CurSelIndex = GameProduceLogin:GetCurSelectRole();

		--M£c ð¸nh ch÷n nhân v§t ð¥u tiên.
		g_iCurSelRole = CurSelIndex + 1  --1;



		SelectRole_ClearInfo();
		SelectRole_RefreshRoleInfo();
		this:Show();
		return;
	end


	if( event == "GAMELOGIN_CLOSE_SELECT_CHARACTOR" ) then

		--Xóa dæ li®u
		SelectRole_ClearInfo();
		this:Hide();
		return;
	end


	--Làm m¾i nhân v§t
	if( event == "GAMELOGIN_REFRESH_ROLE_SELECT_CHARACTOR") then
		SelectRole_RefreshRoleInfo();
		return;
	end


	--TÕo nhân v§t thành công.
	if( event == "GAMELOGIN_CREATE_ROLE_OK") then

		g_bCreateSuccess = 1;
		return;
	end

	if( event == "ENTER_GAME" ) then
		GameProduceLogin:SendEnterGameMsg(g_iCurSelRole - 1);
		return;
	end

	if( event == "GAMELOGIN_SELECTCHARACTER" ) then
	   local CurSel = tonumber( arg0 )

	   if( 0 == CurSel ) then
	     SelectRole_SelectRole1()
	   end

	   if( 1 == CurSel ) then
	     SelectRole_SelectRole2()
	   end

	   if( 2 == CurSel ) then
	     SelectRole_SelectRole3()
	   end

	end

end



---------------------------------------------------------------------------------------------
--
--Vào game
--
function SelectRole_EnterGame()

	--GØi tin nh¡n vào game
	GameProduceLogin:SendEnterGameMsg(g_iCurSelRole - 1);
	--D÷n d©p dæ li®u tÕm th¶i trong b¬ dæ li®u
	DataPool:ClearLoaclCache()
end

--
--Vào game
--
function SelectRole_EnterGame_New()

	--GØi tin nh¡n vào game
	GameProduceLogin:SendEnterGameMsg_New(g_iCurSelRole - 1);
end
---------------------------------------------------------------------------------------------
--
--TÕo nhân v§t
--
function SelectRole_CreateRole()

	--TÕo nhân v§t
	DataPool:AskCreateChar();
		
	--— ðây không chuy¬n trñc tiªp t× giao di®n ch÷n nhân v§t sang giao di®n tÕo nhân v§t...
	--GØi yêu c¥u ðªn Login ð¬ l¤y thông tin xác thñc hình änh tÕo nhân v§t... Khi thông tin xác thñc ðªn, giao di®n xác thñc s¨ m·... Sau khi xác thñc thành công, giao di®n xác thñc s¨ chuy¬n sang quy trình tÕo nhân v§t...
	--DataPool:AskCreateCharCode();

end



---------------------------------------------------------------------------------------------
--
--Xóa nhân v§t
--
function SelectRole_DelRole()

	GameProduceLogin:SetCurSelect( g_iCurSelRole - 1 );
	--Chuy¬n t× giao di®n ch÷n nhân v§t sang giao di®n tÕo nhân v§t.
		local strName;
	local iMenPai;
	local iLevel;
	local iDelTime;
	local strInfo;
	local strImgName;
	strName
	,iMenPai
	,iLevel
	,iDelTime
	,strImgName
	= GameProduceLogin:GetRoleInfo(g_iCurSelRole-1);
	if( iLevel == 0 ) then --Giäi thích không có nhân v§t
		strInfo="Chßa ch÷n nhân v§t";
			GameProduceLogin:ShowMessageBox( strInfo, "OK", "6" );
		return;
	end
	if( iLevel >= 1 ) then --Nªu trên c¤p 10
		if (iLevel >= 80) and (iDelTime >= 4) then
			strInfo="#{SCJS_110613_2}"..tostring( 14 - iDelTime ).."#{SCJS_110613_3}";
			GameProduceLogin:ShowMessageBox( strInfo, "OK", "6" );
		elseif (iLevel < 80) and ( iDelTime >= 11 ) then--Cho th¤y chßa th¬ xóa, hi®n hµp thoÕi nh¡c nh·
			strInfo="Ð½n xóa ðã ðßþc gØi "..tostring( 14 - iDelTime ).." Tr¶i ½i, Vui lòng sau khi xóa nhân v§t 3 ngày sau, 14 trong vòng ngày ðång nh§p game, ðªn LÕc Dß½ng( 268 , 46 )Tìm Quan Hán Th÷ ho£c ðªn ÐÕi Lý( 80 , 136 )Tìm Chu Thß½ng xác nh§n.";
			GameProduceLogin:ShowMessageBox( strInfo, "OK", "6" );
		elseif( iDelTime > 0 ) then		--Cho th¤y có th¬ xóa, hi®n hµp thoÕi nh¡c nh·
			strInfo="Vui lòng ðång nh§p game, ðªn LÕc Dß½ng( 268 , 46 )Tìm Quan Hán Th÷ ho£c ðªn ÐÕi Lý( 80 , 136 )Tìm Chu Thß½ng xác nh§n, thì có th¬ xóa vînh vi­n. Phäi không có bang hµi, kªt hôn, m· ti®m, kªt bái, quan h® sß ð° m¾i có th¬ xóa.";
			GameProduceLogin:ShowMessageBox( strInfo, "OK", "5" );
		else --Cho th¤y s¡p xóa, xu¤t hi®n hµp thoÕi nh¡c nh·
			strInfo = "Các hÕ xác ð¸nh "..strName.." nhân v§t c¤p #c00ff00"..tostring( iLevel ).."#cffffff xóa";
			if iLevel >= 80 then
				GameProduceLogin:ShowMessageBox( strInfo, "YesNo", "27" );
			else
				GameProduceLogin:ShowMessageBox( strInfo, "YesNo", "4" );
			end
		end
	else --Hi®n thông báo trñc tiªp: có xóa không?
		strInfo = "Các hÕ xác ð¸nh "..strName.." nhân v§t c¤p #c00ff00"..tostring( iLevel ).."#cffffff xóa?";
		GameProduceLogin:ShowMessageBox( strInfo, "YesNo", "7" );
	end


end


---------------------------------------------------------------------------------------------
--
--Tr· v« bß¾c trß¾c
--
function SelectRole_Return()
	GameProduceLogin:ExitToAccountInput_YesNo();
end


---------------------------------------------------------------------------------------------------------------
--
--Làm m¾i thông tin nhân v§t
--
function SelectRole_RefreshRoleInfo()

	--Xóa giao di®n.
	SelectRole_ClearInfo();

	g_iCurRoleCount = GameProduceLogin:GetRoleCount();
	--L¤y s¯ lßþng nhân v§t


	if(0 == g_iCurRoleCount) then
		return;
	end;

	for index =0 , g_iCurRoleCount-1 do
		SelectRole_GetRoleInfo(index);
	end

	--Ch÷n nhân v§t
	if(1 == g_bCreateSuccess) then
			--Sau khi tÕo thành công
			g_iCurSelRole = g_iCurRoleCount;
			g_bCreateSuccess = 0;
	end

	for index =1 , g_iCurRoleCount do
		SelectRole_ShowSelRoleInfo(index);
	end

	SelectRole_HighLight();
end


---------------------------------------------------------------------------------------------------------------
--
--Làm m¾i thông tin nhân v§t
--
function SelectRole_GetRoleInfo(index)

	local strName;
	local iMenPai;
	local iLevel;
	local iDelTime;
	local strFaceImgName;

	strName
	,iMenPai
	,iLevel
	,iDelTime
	,strFaceImgName
	= GameProduceLogin:GetRoleInfo(index);
	
	--TÕo mµt hình ðÕi di®n
	
	local kind = math.random(24)
    if string.find(strName,"@") ~= nil then
	    _,_,strName = string.find(strName,"(.-)@")
	end
	--Ð£t tên.
	g_RoleName[index+1] = strName;
	g_iMenPai[index+1] = iMenPai;
	g_iLevel[index+1]  = iLevel;
	g_iDelTime[index+1] = iDelTime;
	------g_FaceImg[index+1] = Lua_GetCharacterImage(strName)
	g_FaceImg[index+1] = strFaceImgName;
end

---------------------------------------------------------------------------------------------------------------
--
--Xóa thông tin nhân v§t.
--
function SelectRole_ClearInfo()
	for i = 1, 3 do
		g_RolName_Text[i]:SetText("");
		g_MenPai_Text[i]:SetText("");
		g_Level_Text[i]:SetText("");
		g_Delete_Text[i]:Hide();
		g_RolFace_Icon[i]:SetProperty("NormalImage", "")
		g_RolFace_Icon[i]:SetProperty("HoverImage", "")
		g_CYGState_Text[i]:SetText("");
		g_CYGState_Text[i]:Hide();
		g_HighLightBack[i]:Hide();
		g_CreateInfo_Text[i]:Show();
	end
end


---------------------------------------------------------------------------------------------------------------
--
--Ch÷n nhân v§t 1 .
--
function SelectRole_SelectRole1()


	g_iCurSelRole = 1;
	if(g_iCurRoleCount < g_iCurSelRole) then


		SelectRole_TargetInfo_Name_Text:SetText("");
		SelectRole_TargetInfo_Menpai_Text:SetText("");
		SelectRole_TargetInfo_Level_Text:SetText("");
		return;
	end

	SelectRole_ShowSelRoleInfo(g_iCurSelRole);

end

---------------------------------------------------------------------------------------------------------------
--
--Ch÷n nhân v§t 2 .
--
function SelectRole_SelectRole2()


	g_iCurSelRole = 2;
	if(g_iCurRoleCount < g_iCurSelRole) then

		SelectRole_TargetInfo_Name_Text:SetText("");
		SelectRole_TargetInfo_Menpai_Text:SetText("");
		SelectRole_TargetInfo_Level_Text:SetText("");
		return;
	end

	SelectRole_ShowSelRoleInfo(g_iCurSelRole);

end


---------------------------------------------------------------------------------------------------------------
--
--Ch÷n nhân v§t 3 .
--
function SelectRole_SelectRole3()


	g_iCurSelRole = 3;
	if(g_iCurRoleCount < g_iCurSelRole) then

		SelectRole_TargetInfo_Name_Text:SetText("");
		SelectRole_TargetInfo_Menpai_Text:SetText("");
		SelectRole_TargetInfo_Level_Text:SetText("");
		return;
	end

	SelectRole_ShowSelRoleInfo(g_iCurSelRole);

end


---------------------------------------------------------------------------------------------------------------
--
--Thông qua chï møc, ch÷n nhân v§t
--
function SelectRole_ShowSelRoleInfo(index)

	if(g_iCurRoleCount < index or 0 >= index ) then
		return;
	end

	if(index < 1)	then
		return;
	end;

	--Hi¬n th¸ tên

	--SelectRole_TargetInfo_Name_Text:SetText(g_RoleName[index]:GetText());
	--added by dun.liu 2008-04-18
	g_RolName_Text[index]:SetText( ""..g_RoleName[index] );


	--Hi¬n th¸ môn phái
	local strName = "Vô môn phái";
	local Family  = g_iMenPai[index];

	--L¤y tên môn phái.
	if(0 == Family) then
		strName = "Thiªu Lâm";

	elseif(1 == Family) then
		strName = "Minh giáo";

	elseif(2 == Family) then
		strName = "Cái Bang";

	elseif(3 == Family) then
		strName = "Võ Ðang";

	elseif(4 == Family) then
		strName = "Nga Mi";

	elseif(5 == Family) then
		strName = "Tinh Tú";

	elseif(6 == Family) then
		strName = "Thiên Long";

	elseif(7 == Family) then
		strName = "Thiên S½n";

	elseif(8 == Family) then
		strName = "Tiêu Dao";

	elseif(9 == Family) then
		strName = "Vô môn phái";

	elseif(10== Family) then
		strName = "#{GMGameInterface_Script_DataPool_Info_GuSu}";
	--Ðß¶ng Môn
	elseif(11== Family) then
		strName = "#{XMPTM_130123_02}";
		
	elseif(12== Family) then
		strName = "QuÖ C¯c";
		
	elseif(13== Family) then
		strName = "Ðào Hoa Ðäo";	
		
	elseif(14== Family) then
		strName = "Tuy®t Tình C¯c";	
	elseif(15== Family) then
		strName = "Ác Nhân C¯c";	
	end
	g_MenPai_Text[index]:SetText("#c00ff00Phái: #cffffff"..strName);
	--Hi¬n th¸ c¤p ðµ
	g_Level_Text[index]:SetText("#c00ff00C¤p:#cffffff"..tostring(g_iLevel[index]));

	if(tonumber(g_iDelTime[index])>0)then
		if (g_iLevel[index] >= 80) and (g_iDelTime[index] >= 4) then
			g_Delete_Text[index]:SetText("#c00ff00"..(10-(14-g_iDelTime[index])).."#{SCJS_110613_4}");
		elseif (g_iLevel[index] < 80) and (g_iDelTime[index] >= 11) then
			g_Delete_Text[index]:SetText("#c00ff00"..(3-(14-g_iDelTime[index])).."#{SCJS_110613_4}");
		else
			g_Delete_Text[index]:SetText("#c00ff00 ðã có th¬ xóa nhân v§t");
		end

		g_Delete_Text[index]:Show();
	else
		g_Delete_Text[index]:SetText("#{JSCJYH_121224_01}");
		g_Delete_Text[index]:Show();
	end
	--Ð£t trÕng thái ch÷n
	--g_BnSelCheck[index]:SetCheck(1);
	--g_RolFace_Icon[index]:SetProperty("Image", g_FaceImg[index]);
    
	--Hi¬n th¸ hình ðÕi di®n
	------local IconFile = GetIconFullName(g_FaceImg[index])
	if g_FaceImg[index] ~= nil then
		------g_RolFace_Icon[index]:SetProperty("Image", IconFile);
		g_RolFace_Icon[index]:SetProperty("NormalImage", g_FaceImg[index])--"set:HJ_Logon03 image:HJ_PlayerHeadBK_Hover");--HoverImage
		g_RolFace_Icon[index]:SetProperty("HoverImage", g_FaceImg[index])
	end
	g_CreateInfo_Text[index]:Hide();
	--Ki¬m tra khóa tài khoän SUNYAN 20181213
    SelectRole_Play:Enable()
	if g_iLevel[index] == 0 then
		g_Level_Text[index]:SetText("#cFF0000nhân v§t này ðã b¸ ðóng bång!");
		g_MenPai_Text[index]:SetText("#cFF0000t°n tÕi dæ li®u b¤t hþp pháp");
		SelectRole_Play:Disable()
		strInfo="Tài khoän cüa các hÕ vì sØ døng #c00ff00 ph¥n m«m b¤t hþp pháp ho£c can thi®p vào client #cffffff dçn ðªn nhân v§t có dæ li®u b¤t hþp pháp, hi®n tÕi nhân v§t này ðã b¸ #c00ff00 ðóng bång #cffffff!#r#G Xin hãy ch½i game lành mÕnh, không sØ døng ph¥n m«m b¤t hþp pháp! Nªu có th¡c m¡c, hãy liên h® ðµi ngû v§n hành Thiên Long Bát Bµ!#r#G Lßu ý: Tài khoän cüa các hÕ vçn có th¬ sØ døng, hãy tÕo nhân v§t m¾i ð¬ ch½i game!";
		GameProduceLogin:ShowMessageBox( strInfo, "OK", "5" );
		g_Delete_Text[index]:Hide()
	end
end


function SelectRole_SelRole_MouseEnter(index)

	SelectRole_Info:SetText("Ch÷n nhân v§t ðång nh§p hi®n tÕi");
end

function SelectRole_MouseLeave()

	SelectRole_Info:SetText("");
end

function SelectRole_Play_MouseEnter()

	SelectRole_Info:SetText("Vào trò ch½i");
end

function SelectRole_Create_MouseEnter()

	SelectRole_Info:SetText("TÕo nhân v§t");
end

function SelectRole_Delete_MouseEnter()

	SelectRole_Info:SetText("Xóa nhân v§t");
end

function SelectRole_Last_MouseEnter()

	SelectRole_Info:SetText("V« giao di®n ðång nh§p");	--Tài khoän to Tài khoän
end;


function SelectRole_Role_Modle_TurnRightBegin(index)

	if(1 == index) then

		SelectRole_Role1_Model:RotateBegin(0.3);

	elseif(2 == index) then

		SelectRole_Role2_Model:RotateBegin(0.3);

	elseif(3 == index) then

		SelectRole_Role3_Model:RotateBegin(0.3);

	end;

end;


function SelectRole_Role_Modle_TurnRightEnd(index)

	if(1 == index) then

		SelectRole_Role1_Model:RotateEnd();

	elseif(2 == index) then

		SelectRole_Role2_Model:RotateEnd();

	elseif(3 == index) then

		SelectRole_Role3_Model:RotateEnd();

	end;

end;

function SelectRole_Role_Modle_TurnLeftBegin(index)

	if(1 == index) then

		SelectRole_Role1_Model:RotateBegin(-0.3);

	elseif(2 == index) then

		SelectRole_Role2_Model:RotateBegin(-0.3);

	elseif(3 == index) then

		SelectRole_Role3_Model:RotateBegin(-0.3);

	end;

end;


function SelectRole_Role_Modle_TurnLeftEnd(index)

	if(1 == index) then

		SelectRole_Role1_Model:RotateEnd();

	elseif(2 == index) then

		SelectRole_Role2_Model:RotateEnd();

	elseif(3 == index) then

		SelectRole_Role3_Model:RotateEnd();

	end;

end;





function SelectRole_Role_Modle_TurnRight( start )
	--B¡t ð¥u xoay phäi
	if(start == 1) then
        --GameProduceLogin:ModelRotBegin(0.3)
            GameProduceLogin:ModelRotBegin(1.0)   --M²i giây mµt vòng
	--Kªt thúc xoay phäi
	else
        GameProduceLogin:ModelRotEnd( 0.0 )
	end

end

function SelectRole_Role_Modle_TurnLeft( start )
	if(start == 1) then
            --GameProduceLogin:ModelRotBegin(-0.3)
            GameProduceLogin:ModelRotBegin(-1.0)   --M²i giây - 1 vòng
	else
        GameProduceLogin:ModelRotEnd( 0.0 )
	end

end

function SelectRole_Modle_ZoomOut( start )
	if(start == 1) then
	    GameProduceLogin:ModelZoom( -1.0 )
	else
	    GameProduceLogin:ModelZoom( 0.0 )
	end

end

function SelectRole_Modle_ZoomIn( start )
    if(start == 1) then
         GameProduceLogin:ModelZoom( 1.0 )
	else
	     GameProduceLogin:ModelZoom( 0.0 )
	end

end

function SelectRole_Clicked( index )
	if(g_iCurRoleCount <= index or 0 > index ) then
		return;
	end

	--GameProduceLogin:MoveToCharacter(index);
	g_iCurSelRole = index + 1;
	SelectRole_HighLight();
end

function SelectRole_HighLight()
	if(g_iCurRoleCount < g_iCurSelRole or 0 >= g_iCurSelRole ) then
		return;
	end

	for i = 1, 3 do
		g_HighLightBack[i]:Hide();
	end
	g_HighLightBack[g_iCurSelRole]:Show();
	for i = 1, g_iCurRoleCount do
		g_RolFace_Icon[i]:SetProperty("NormalImage", g_FaceImg[i])--"set:HJ_Logon03 image:HJ_PlayerHeadBK_Hover");--HoverImage
		g_RolFace_Icon[i]:SetProperty("HoverImage", g_FaceImg[i])--"set:HJ_Logon03 image:HJ_PlayerHeadBK_Hover");
	end
	g_RolFace_Icon[g_iCurSelRole]:SetProperty("NormalImage", g_FaceImg[i])--"set:HJ_Logon03 image:HJ_PlayerHeadBK_Hover2");
	--Làm m¾i chæ trên nút
	------if g_iDelTime[g_iCurSelRole] > 0 then
	------	SelectRole_Delete:SetProperty("NormalImage","set:MainFrameLuo06 image:CancelDelete_Normal");
	------	SelectRole_Delete:SetProperty("PushedImage","set:MainFrameLuo06 image:CancelDelete_Pushed");
	------	SelectRole_Delete:SetProperty("HoverImage","set:MainFrameLuo06 image:CancelDelete_Hover");
	------else
	------	SelectRole_Delete:SetProperty("NormalImage","set:WM_Logon03 image:SelectRole_Button_Shanchujuese_Normal");
	------	SelectRole_Delete:SetProperty("PushedImage","set:WM_Logon03 image:SelectRole_Button_Shanchujuese_Pushed");
	------	SelectRole_Delete:SetProperty("HoverImage","set:WM_Logon03 image:SelectRole_Button_Shanchujuese_Hover");
	------end

end

function SelectRole_DoubleClicked( index )
	local strName;
	local iMenPai;
	local iLevel;
	local iDelTime;
	local strInfo;
	local strImgName;
	strName
	,iMenPai
	,iLevel
	,iDelTime
	,strImgName
	= GameProduceLogin:GetRoleInfo(index);
	if( iLevel == 0 ) then --Giäi thích không có nhân v§t
		SelectRole_CreateRole();
	else
		if(g_iCurRoleCount <= index or 0 > index) then
			return;
		end

		if (g_iCurSelRole ~= index + 1) then
			g_iCurSelRole = index + 1;
			GameProduceLogin:MoveToCharacter(index);
			SelectRole_HighLight();
		end
		if iLevel == 0 then
			strInfo="Tài khoän cüa các hÕ vì sØ døng #c00ff00 ph¥n m«m b¤t hþp pháp ho£c can thi®p vào client #cffffff dçn ðªn nhân v§t có dæ li®u b¤t hþp pháp, hi®n tÕi nhân v§t này ðã b¸ #c00ff00 ðóng bång #cffffff!#r#G Xin hãy ch½i game lành mÕnh, không sØ døng ph¥n m«m b¤t hþp pháp! Nªu có th¡c m¡c, hãy liên h® ðµi ngû v§n hành Thiên Long Bát Bµ!#r#G Lßu ý: Tài khoän cüa các hÕ vçn có th¬ sØ døng, hãy tÕo nhân v§t m¾i ð¬ ch½i game!";
			GameProduceLogin:ShowMessageBox( strInfo, "OK", "5" );
		else
			SelectRole_EnterGame();
		end
		
	end
end

function SelectRole_MouseEnterCharArea(index)
	local strName;
	local iMenPai;
	local iLevel;
	local iDelTime;
	local strInfo;
	local strImgName;
	strName
	,iMenPai
	,iLevel
	,iDelTime
	,strImgName
	= GameProduceLogin:GetRoleInfo(index);
	if( iLevel == 0 ) then --Giäi thích không có nhân v§t
		SelectRole_Info:SetText("#{DLJM_XML_5}");
	else
		if iDelTime > 0 then
			local nDelayTime = 3
			if iLevel >= 80 and iDelTime < 4 or iDelTime < 11 then 
				SelectRole_Info:SetText("#{SCTZ_160111_3}")	
			else
				if iLevel >= 80 then
					nDelayTime = 10
				end
				local haveTime = 14 - iDelTime
				SelectRole_Info:SetText("#cfff263 Yêu c¥u xóa ðã ðßþc gØi "..haveTime.." Tr¶i, vui lòng gØi yêu c¥u "..nDelayTime.." Sau ... ngày, 14 ngàyðång nh§p trong vòng, thñc hi®n thao tác xóa.")
			end
		else
			SelectRole_Info:SetText("#{DLJM_XML_6}");
		end
	end
end

--///////////////////////////// Ðång nh§p h® th¯ng lßu træ dæ li®u nhân v§t
function Lua_SetCharacterImage(nName,image)
	if nName == nil or nName == "" or image == nil or image == "" then
	    return
	end
	local handle = io.open("./Data_Character.cfg", "r");
	local nNowCharData = {};
	if handle ~= nil then
		for l in handle:lines() do
			local nPos_1,nPos_2,nCharName,nCharImage = string.find( l,"(.*)\t(.*)");
			if nPos_1 ~= nil and nPos_2 ~= nil then
				table.insert(nNowCharData,{nCharName,nCharImage});
			end
		end
		handle:close();
	end
	local nIsInsertNew = 0;
	for i=1,table.getn(nNowCharData) do
		if nNowCharData[i][1] == nName then
			nNowCharData[i][2] = image;
			nIsInsertNew = 1;
			break;
		end
	end
	if nIsInsertNew == 0 then
		table.insert(nNowCharData,{nName,image});
	end
	local nFinalData = "";
	for i=1,table.getn(nNowCharData) do
		nFinalData = nFinalData..nNowCharData[i][1].."\t"..nNowCharData[i][2].."\n";
	end
	handle = io.open("./Data_Character.cfg","w");
	handle:write(nFinalData);
	handle:close();
end

--Ð÷c thông tin änh ðÕi di®n nhân v§t
--2019 - 09 - 20 07 : 23 : 55 Tiêu Dao TØ
--2020 - 06 - 20 01 : 33 : 51 Tín Thü Träm Long (Nguyên Cñc Trí)
function Lua_GetCharacterImage(nName)
	local nDefaultCharImage = "set:GirlProtagonist image:GirlProtagonist_1";
	if nName == nil or nName == "" then
	    return nDefaultCharImage 
	end
	local handle = io.open("./Data_Character.cfg", "r")
	local nFinalData
	if handle ~= nil then
		for l in handle:lines() do
		    if l ~= nil then
				local nPos_1,nPos_2,nCharName,nImage = string.find( l,"(.*)\t(.*)");
				if nPos_1 ~= nil and nPos_2 ~= nil then
					if nCharName ~= nil and nCharName == nName then
						nFinalData = nImage;
						break
					end
				end
			end
		end
		handle:close()
		if nFinalData ~= nil then
		    return nFinalData
		else
			return nDefaultCharImage
		end
	else
		return nDefaultCharImage
	end
end

--///////////////////////////// Ðång nh§p h® th¯ng lßu træ dæ li®u nhân v§t

function SelectRole_CancelDelChar(index)
	--Hüy bö xóa nhân v§t
	GameProduceLogin:ShowMessageBox( "#{SCTZ_160111_7}", "YesNo", "61" );
end

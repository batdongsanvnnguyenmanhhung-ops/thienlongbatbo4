--by.Fjqh For Entertainment or Communication Only
local FjqhUIPos0;
local FjqhGmTool_CurName,FjqhGmTool_CurGuid = "","";
local FjqhGmTool_SelectObject = 1;
local FjqhGmTool_SelectProjectIdx,FjqhGmTool_SelectProjectInfo = -1,"";
local FjqhGmTool_SelfTab = {}
local FjqhGmTool_TarTab = {}
local FjqhGmTool_AllTab = {}
local FjqhGmTool_EditBoxTab = {}
local FjqhGmTool_EditBoxTabRed = {}
local FjqhGmTool_Info = {};
function FjqhGmTool_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("NEW_DEBUGMESSAGE")
	this:RegisterEvent("MAINTARGET_CHANGED")
	this:RegisterEvent("CHAT_SHOWUSERINFO");
	this:RegisterEvent("ADJEST_UI_POS");
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED");
end

function FjqhGmTool_OnLoad()
	FjqhGmTool_EditBoxTab = {FjqhGmTool_BoxPar1,FjqhGmTool_BoxPar2,FjqhGmTool_BoxPar3};
	FjqhGmTool_EditBoxTabRed = {FjqhGmTool_BoxPar1_Background,FjqhGmTool_BoxPar2_Background,FjqhGmTool_BoxPar3_Background};
	--SØa ð±i n½i này nh¾ phäi ð°ng bµ quy«n GM cüa server
	FjqhGmTool_AllTab[1] = {"ID quái v§t","V¸ trí cänh","Script khóa","ID quái v§t=P 1 ,ID bäng quái v§t\\nHß¾ng quái v§t=P 2 , nªu m£c ð¸nh nh§p - 1 \\nScript khóa=P 3 s¯ script, nªu không có script nh§p - 1","TÕo quái v§t (quái v§t)"};
	FjqhGmTool_AllTab[2] = {"ID quái v§t","V¸ trí cänh","Script khóa","ID quái v§t=P 1 ,ID bäng quái v§t\\nHß¾ng quái v§t=P 2 , nªu m£c ð¸nh nh§p - 1 \\nScript khóa=P 3 s¯ script, nªu không có script nh§p - 1","TÕo quái v§t (NPC)"};
	FjqhGmTool_AllTab[3] = {"ID quái v§t","Vô hi®u","Vô hi®u","ID quái v§t=ID bäng quái v§t\\nD÷n d©p t¤t cä quái v§t ho£c NPC ðßþc tÕo có ID ðó trên cänh hi®n tÕi","Xóa quái"};
	FjqhGmTool_AllTab[4] = {"Xªp hÕng","Vô hi®u","Vô hi®u","ID quái v§t=ID bäng quái v§t\\nD÷n d©p xªp hÕng bäng xªp hÕng\\nXªp hÕng b¡t ð¥u t× 0","Xóa bäng xªp hÕng danh v÷ng"};
	FjqhGmTool_AllTab[5] = {"Mã script","Vô hi®u","Vô hi®u","Nh§p mã script","Täi lÕi script"}; --Không ðßþc, sØa không xong
	
	--SØa ð±i n½i này nh¾ phäi ð°ng bµ quy«n GM cüa server
	FjqhGmTool_TarTab[1] = {"Vô hi®u","Vô hi®u","Vô hi®u","Xem tài sän cüa nhân v§t møc tiêu","Xem tài sän"};
	FjqhGmTool_TarTab[2] = {"ID v§t ph¦m #G hþp l®","S¯ lßþng #G ðßþc phát","Vô hi®u","Phát mµt l¥n P2   P1 cho nhân v§t møc tiêu","Phát v§t ph¦m"};
	FjqhGmTool_TarTab[3] = {"S¯ lßþng phát","Vô hi®u","Vô hi®u","Phát cho møc tiêu P 1 Vàng","Phát vàng"};
	FjqhGmTool_TarTab[4] = {"S¯ lßþng phát","Vô hi®u","Vô hi®u","Phát cho møc tiêu P 1 Giao tØ","Phát Giao tØ"};
	FjqhGmTool_TarTab[5] = {"S¯ lßþng phát","Vô hi®u","Vô hi®u","Phát cho møc tiêu P 1 Nguyên bäo","Phát Nguyên bäo"};
	FjqhGmTool_TarTab[6] = {"S¯ lßþng phát","Vô hi®u","Vô hi®u","Phát cho møc tiêu P 1 Nguyên bäo khóa","Phát Nguyên bäo khóa"};
	FjqhGmTool_TarTab[7] = {"MDMã s¯ [ 0 - 991 ]","Vô hi®u","Vô hi®u","Tra MD cüa møc tiêu P 1","Tra MD"};
	FjqhGmTool_TarTab[8] = {"EXMã s¯ [ 0 - 1024 ]","Vô hi®u","Vô hi®u","Tra EX cüa møc tiêu P 1","Tra EX"};
	FjqhGmTool_TarTab[9] = {"FLAGMã s¯ [ 0 - 319 ]","Vô hi®u","Vô hi®u","Tra cÑu giá tr¸ FLAG cüa møc tiêu nhân v§t P 1","Tra FLAG"};
	FjqhGmTool_TarTab[10] = {"MDMã s¯ [ 0 - 991 ]","Giá tr¸ thiªt l§p","Vô hi®u","Thiªt l§p giá tr¸ MD cüa møc tiêu nhân v§t P 1","Thiªt l§p MD"};
	FjqhGmTool_TarTab[11] = {"EXMã s¯ [ 0 - 1024 ]","Giá tr¸ thiªt l§p","Vô hi®u","Thiªt l§p giá tr¸ EX cüa møc tiêu nhân v§t P 1","Thiªt l§p EX"};
	FjqhGmTool_TarTab[12] = {"FLAGMã s¯ [ 0 - 319 ]","Giá tr¸ thiªt l§p [ 0 - 1 ]","Vô hi®u","Thiªt l§p giá tr¸ FLAG cüa møc tiêu nhân v§t P 1","Ð£t FLAG"};
	FjqhGmTool_TarTab[13] = {"Vô hi®u","Vô hi®u","Vô hi®u","Sau khi thiªt l§p thuµc tính MD cho nhân v§t møc tiêu, b¤m møc này","Thuµc tính có hi®u lñc"};
	FjqhGmTool_TarTab[14] = {"S¯ hi®u c¤p ðµ [ 1 - 119 ]","Vô hi®u","Vô hi®u","GØi c¤p ðµ P 1 cho nhân v§t møc tiêu","Thiªt l§p c¤p ðµ møc tiêu"};
	FjqhGmTool_TarTab[15] = {"S¯ hi®u c¤p ðµ tâm pháp [ 1 - 119 ]","Vô hi®u","Vô hi®u","GØi tâm pháp P 1 cho nhân v§t møc tiêu","Thiªt l§p tâm pháp møc tiêu"};
	FjqhGmTool_TarTab[16] = {"Nh§p ID danh hi®u chính xác","Vô hi®u","Vô hi®u","GØi danh hi®u P 1 cho nhân v§t møc tiêu","Phát xßng hào cho møc tiêu"};
	FjqhGmTool_TarTab[17] = {"Nh§p BUFFID chính xác","Vô hi®u","Vô hi®u","Phát buff P 1 cho nhân v§t møc tiêu","Phát buff møc tiêu"};

	--SØa ð±i n½i này nh¾ phäi ð°ng bµ quy«n GM cüa server
	FjqhGmTool_SelfTab[1] = {"ID v§t ph¦m #G hþp l®","S¯ lßþng #G nh§n ðßþc","Vô hi®u","Nh§n mµt l¥n P2  P1","Nh§n v§t ph¦m"};
	FjqhGmTool_SelfTab[2] = {"Thiªt l§p xßng hào #G[ID bäng ki¬m tra]","Vô hi®u","Vô hi®u","Cài ð£t danh hi®u","Cài ð£t danh hi®u"};
	FjqhGmTool_SelfTab[3] = {"Ô b¡t ð¥u #G[ 0 - 89 ]","Ô kªt thúc #G[ 0 - 89 ]","Vô hi®u","D÷n d©p v§t ph¦m · ô P 1 -P 2 trong túi ð°","Xóa túi ð°"};
	FjqhGmTool_SelfTab[4] = {"Nh§n s¯ lßþng","Vô hi®u","Vô hi®u","Nh§n s¯ Vàng = P 1","Nh§n vàng"};
	FjqhGmTool_SelfTab[5] = {"Tr× s¯ lßþng","Vô hi®u","Vô hi®u","Tr× s¯ Vàng = P 1 , nªu Vàng hi®n có nhö h½n P 1 thì tr× toàn bµ Vàng hi®n có","Tr× vàng"};
	FjqhGmTool_SelfTab[6] = {"Nh§n s¯ lßþng","Vô hi®u","Vô hi®u","Nh§n s¯ Giao tØ = P 1","Nh§n giao tØ"};
	FjqhGmTool_SelfTab[7] = {"Tr× s¯ lßþng","Vô hi®u","Vô hi®u","Tr× s¯ Giao tØ = P 1 , nªu Giao tØ hi®n có nhö h½n P 1 thì tr× toàn bµ Giao tØ hi®n có","Tr× giao tØ"};
	FjqhGmTool_SelfTab[8] = {"Nh§n s¯ lßþng","Vô hi®u","Vô hi®u","Nh§n s¯ Nguyên bäo = P 1","Nh§n nguyên bäo"};
	FjqhGmTool_SelfTab[9] = {"Tr× s¯ lßþng","Vô hi®u","Vô hi®u","Tr× s¯ Nguyên bäo = P 1 , nªu Nguyên bäo hi®n có nhö h½n P 1 thì tr× toàn bµ Nguyên bäo hi®n có","Tr× Nguyên bäo"};
	FjqhGmTool_SelfTab[10] = {"Nh§n s¯ lßþng","Vô hi®u","Vô hi®u","Nh§n s¯ Nguyên bäo khóa = P 1","Nh§n khóa nguyên"};
	FjqhGmTool_SelfTab[11] = {"Tr× s¯ lßþng","Vô hi®u","Vô hi®u","Tr× s¯ khóa nguyên=P 1 , khi khóa nguyên trên ngß¶i nhö h½n P 1 thì tr× hªt khóa nguyên trên ngß¶i","Tr× khóa nguyên"};
	FjqhGmTool_SelfTab[12] = {"Nh§n s¯ lßþng","Vô hi®u","Vô hi®u","Lînh s¯ EXP=P 1","Lînh EXP"};
	FjqhGmTool_SelfTab[13] = {"Tr× s¯ lßþng","Vô hi®u","Vô hi®u","Tr× s¯ EXP=P 1 , khi EXP trên ngß¶i nhö h½n P 1 thì tr× hªt EXP trên ngß¶i","Tr× EXP"};
	FjqhGmTool_SelfTab[14] = {"S¯ c¤p [ 1 - 119 ]","Vô hi®u","Vô hi®u","C¤p ðµ=P 1","Thiªt l§p c¤p"};
	FjqhGmTool_SelfTab[15] = {"S¯ môn phái [ 0 - 8 ]","Vô hi®u","Vô hi®u","Không môn phái thì gia nh§p môn phái=P 1","Gia nh§p môn phái"};
	FjqhGmTool_SelfTab[16] = {"Vô hi®u","Vô hi®u","Vô hi®u","H÷c tâm pháp môn phái chßa h÷c","H÷c Tâm pháp"};
	FjqhGmTool_SelfTab[17] = {"C¤p tâm pháp [ 1 - 119 ]","Vô hi®u","Vô hi®u","Ð£t c¤p tâm pháp ðã h÷c cüa môn phái = P 1","Thiªt l§p c¤p tâm pháp"};
	FjqhGmTool_SelfTab[18] = {"Vô hi®u","Vô hi®u","Vô hi®u","Tra cÑu t¤t cä BUFF trên ngß¶i","Tra BUFF"};
	FjqhGmTool_SelfTab[19] = {"MDMã s¯ [ 0 - 511 ]","Vô hi®u","Vô hi®u","Tra giá tr¸ MD cüa P 1","Tra MD"};
	FjqhGmTool_SelfTab[20] = {"EXMã s¯ [ 0 - 1535 ]","Vô hi®u","Vô hi®u","Tra giá tr¸ EX cüa P 1","Tra EX"};
	FjqhGmTool_SelfTab[21] = {"FLAGMã s¯ [ 0 - 319 ]","Vô hi®u","Vô hi®u","Tra giá tr¸ FLAG cüa P 1","Tra FLAG"};
	FjqhGmTool_SelfTab[22] = {"WORLDMã s¯ [ 1 - 100 ]","Vô hi®u","Vô hi®u","Tra giá tr¸ WORLD cüa P 1","Tra WORLD"};
	--Quy«n root không ðßþc phân ph¯i lung tung vào quy«n GM khác
	FjqhGmTool_SelfTab[23] = {"S¯ hi®u kÛ nång","Vô hi®u","Vô hi®u","H÷c kÛ nång s¯ hi®u=P 1","H÷c kÛ nång"};
	FjqhGmTool_SelfTab[24] = {"S¯ hi®u kÛ nång","Vô hi®u","Vô hi®u","Xóa kÛ nång s¯ hi®u=P 1","Xóa kÛ nång"};
	FjqhGmTool_SelfTab[25] = {"BUFFID","Vô hi®u","Vô hi®u","Ban BUFF=P 1","Thêm BUFF"};
	FjqhGmTool_SelfTab[26] = {"BUFFID","Vô hi®u","Vô hi®u","Xóa BUFF=P 1","Xóa BUFF"};
	FjqhGmTool_SelfTab[27] = {"Vô hi®u","Vô hi®u","Vô hi®u","Dæ li®u cänh hi®n tÕi","Tra dæ li®u cänh"};
	FjqhGmTool_SelfTab[28] = {"Trß¶ng Cänh ID","V¸ trí X","V¸ trí Z","D¸ch chuy¬n ðªn v¸ trí cänh P 1 [P 2 ,P 3 ]","Ð±i cänh"};
	FjqhGmTool_SelfTab[29] = {"MDMã s¯ [ 0 - 511 ]","Giá tr¸ thiªt l§p","Vô hi®u","Ð£t giá tr¸ MD cüa P 1","Thiªt l§p MD"};
	FjqhGmTool_SelfTab[30] = {"EXMã s¯ [ 0 - 1535 ]","Giá tr¸ thiªt l§p","Vô hi®u","Ð£t giá tr¸ EX cüa P 1","Thiªt l§p EX"};
	FjqhGmTool_SelfTab[31] = {"FLAGMã s¯ [ 0 - 319 ]","Giá tr¸ thiªt l§p [ 0 - 1 ]","Vô hi®u","Ð£t giá tr¸ FLAG cüa P 1","Ð£t FLAG"};
	FjqhGmTool_SelfTab[32] = {"WORLDMã s¯ [ 1 - 100 ]","Giá tr¸ thiªt l§p","Vô hi®u","Ð£t giá tr¸ WORLD cüa P 1","Ð£t WORLD"};
	FjqhGmTool_SelfTab[33] = {"Vô hi®u","Vô hi®u","Vô hi®u","Sau khi ð£t thuµc tính MD, b¤m vào møc này","Thuµc tính có hi®u lñc"};
	FjqhGmTool_SelfTab[34] = {"Vô hi®u","Vô hi®u","Vô hi®u","Sau khi ch÷n, b¤m xác nh§n","Kích hoÕt trÕng thái GM"};
	FjqhGmTool_SelfTab[35] = {"Vô hi®u","Vô hi®u","Vô hi®u","Sau khi ch÷n, b¤m xác nh§n","Công t¡c ði¬m sôi"};
	FjqhGmTool_SelfTab[36] = {"Vô hi®u","Vô hi®u","Vô hi®u","C¥n tñ sØa th¶i gian Danh Ðµng và mã MD trong Top List Info.ini","Thiªt l§p lÕi Danh Ðµng"};
	FjqhUIPos0 = FjqhGmTool_Frame:GetProperty("UnifiedPosition")
end
function FjqhGmTool_OnEvent(event)
	if event == "UI_COMMAND" then
		local int1 = tonumber(arg0);
		if int1 == 316022021 then
			if not this:IsVisible() then
				-- FjqhGmTool_SetToolSize(500);
				FjqhGmTool_Select_Clicked(1);
				this:Show();
				if FjqhGmTool_SelectShowServer:GetCheck() == 1 then
					FjqhGmTool_SelectShowServer:SetCheck(0);
				end
				FjqhGmTool_SelectShowServer_Clicked()
			end
		elseif int1 == 316022022 then
			if this:IsVisible() then
				if Get_XParam_INT(0) == int1 then
					FjqhGmTool_CurName,FjqhGmTool_CurGuid = Get_XParam_STR(0),Get_XParam_STR(1);
					FjqhGmTool_SetCheck(2);
				end
			end
		elseif int1 == 707022021 then
			if this:IsVisible() then
				if FjqhGmTool_SelectObject == 2 then
					if FjqhGmTool_CurGuid == "" then
						return
					end
				end
				if arg1 == arg0 then
					FjqhGmTool_EditBoxTab[1]:SetText(arg2);
					FjqhGmTool_EditBoxTab[2]:SetText(arg3);
				end
			end
		end
	elseif event == "NEW_DEBUGMESSAGE" then
		if this:IsVisible() then
			FjqhGmTool_GetInfo()
		end
	elseif event == "MAINTARGET_CHANGED" then
		if this:IsVisible() and FjqhGmTool_SelectObject == 2 then
			if Target:IsPresent() then
				local int1 = tonumber(arg0);
				if int1 and int1 >= 15000 then
					int2 = GetTargetPlayerGUID();
					if int2 and int2 > 1000000000 then
						local str1 = Target:GetName();
						local str2 = string.format("%.8X",int2);
						FjqhGmTool_EditBoxTab[1]:SetText(str1);
						FjqhGmTool_EditBoxTab[2]:SetText(str2);
					end
				end
			end
		end
	elseif event == "CHAT_SHOWUSERINFO" then
		if this:IsVisible() and FjqhGmTool_SelectObject == 2 then
			local str1 = tostring( DataPool:GetFriend( "chat", "ID_TEXT" ) );
			if str1 and str1 ~= "" then
				local int1 = tonumber(str1,16);
				if int1 and int1 > 1000000000 then
					FjqhGmTool_EditBoxTab[1]:SetText(DataPool:GetFriend( "chat", "NAME"  ));
					FjqhGmTool_EditBoxTab[2]:SetText(str1);
				end
			end
		end
	elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		FjqhGmTool_Frame:SetProperty("UnifiedPosition", FjqhUIPos0)
	end
end
-- function FjqhGmTool_SetToolSize(Height)
	-- FjqhGmTool_Frame:SetProperty("AbsoluteHeight",Height);
	-- if Height == 500 then
		-- FjqhGmTool_MaxTool:Hide();
		-- FjqhGmTool_MinTool:Show();
	-- else
		-- FjqhGmTool_MaxTool:Show();
		-- FjqhGmTool_MinTool:Hide();
	-- end
-- end
function FjqhGmTool_Loadini_Clicked()
	PushEvent("UI_COMMAND",707022022);
end
function FjqhGmTool_Close_Clicked()
	FjqhGmTool_CurName,FjqhGmTool_CurGuid = "","";
	FjqhGmTool_SelectObject = 1;
	FjqhGmTool_SelectProjectIdx,FjqhGmTool_SelectProjectInfo = -1,"";
	this:Hide();
end

function FjqhGmTool_SelectShowServer_Clicked()
	if FjqhGmTool_SelectShowServer:GetCheck() == 0 then
		FjqhGmTool_CallBk:Hide();
		FjqhGmTool_Frame:SetProperty("AbsoluteHeight",612);
	else
		FjqhGmTool_CallBk:Show();
		FjqhGmTool_Frame:SetProperty("AbsoluteHeight",680);
	end
end
-- function FjqhGmTool_OnSelect_Clicked(Par)
	-- if Par == 1 then
		-- FjqhGmTool_OnTip:SetCheck(0);
		-- FjqhGmTool_OnSelect:SetCheck(1);
		-- FjqhGmTool_SelectBox:Show();
		-- FjqhGmTool_TipBox:Hide();
	-- else
		-- FjqhGmTool_OnTip:SetCheck(1);
		-- FjqhGmTool_OnSelect:SetCheck(0);
		-- FjqhGmTool_SelectBox:Hide();
		-- FjqhGmTool_TipBox:Show();
	-- end
-- end
function FjqhGmTool_ServerCallOne()
	FjqhGmTool_Oncd:Show();
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("FjqhGmTool_ServerCallOne")
		Set_XSCRIPT_ScriptID(999998)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
function FjqhGmTool_ServerCallTwo()
	FjqhGmTool_Oncd:Show();
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("FjqhGmTool_ServerCallTwo")
		Set_XSCRIPT_ScriptID(999998)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
function FjqhGmTool_ClientCallOne()
		-- Pet:SetSelectPetIdx(0);
	PushDebugMessage("M· khi sØa ð±i møc này")
end
function FjqhGmTool_ClientCallTwo()
	-- PushEvent("UI_COMMAND",426022021);
	PushDebugMessage("M· khi sØa ð±i møc này")
end
function FjqhGmTool_Use_Clicked()
	if FjqhGmTool_SelectProjectIdx < 1 then
		PushDebugMessage("Vui lòng ch÷n møc thao tác")
		return
	end
	local tab1;
	local str1 = "FjqhGmTool_AllUse"
	if FjqhGmTool_SelectObject == 1 then
		str1 = "FjqhGmTool_SelfUse"
		tab1 = FjqhGmTool_SelfTab[FjqhGmTool_SelectProjectIdx];
	elseif FjqhGmTool_SelectObject == 2 then
		str1 = "FjqhGmTool_TarUse"
		tab1 = FjqhGmTool_TarTab[FjqhGmTool_SelectProjectIdx];
	else
		tab1 = FjqhGmTool_AllTab[FjqhGmTool_SelectProjectIdx];
	end
	local tab2 = {0,0,0};
	local int1
	for i,j in FjqhGmTool_EditBoxTab do
		j:SetProperty("DefaultEditBox","False");
		if tab1[i] ~= "Vô hi®u" then
			int1 = tonumber(j:GetText());
			if not int1 then
				msg = "P"..i.." Nh§p không chính xác, xin ki¬m tra."
				PushDebugMessage(msg)
				j:SetProperty("DefaultEditBox","True");
				return
			end
			tab2[i] = int1;
		end
	end
	FjqhGmTool_Oncd:Show();
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name(str1)
		Set_XSCRIPT_ScriptID(999998)
		Set_XSCRIPT_Parameter(0,FjqhGmTool_SelectProjectIdx )
		for i = 1,3 do
			Set_XSCRIPT_Parameter(i,tab2[i] );
		end
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end
function FjqhGmTool_AddTar_Clicked()
	if FjqhGmTool_SelectObject == 2 then
		local str1 = FjqhGmTool_EditBoxTab[1]:GetText();
		local str2 = FjqhGmTool_EditBoxTab[2]:GetText();
		local int1 = string.len(str1);
		local int2 = string.len(str2);
		if int1 == 0 then
			PushDebugMessage("Vui lòng nh§p tên nhân v§t")
			return
		elseif int1 > 12 then
			PushDebugMessage("Tên nhân v§t này không hþp l®, nªu møc tiêu xác nh§n là tên ðó, xin nhanh chóng dùng khu vñc thñc thi mã ð¬ khóa tài khoän")
			return
		elseif int2 ~= 8 then
			PushDebugMessage("Vui lòng nh§p GUID th§p løc phân");
			return
		end
		local str3 = str2..str1;
		FjqhGmTool_Oncd:Show();
		NewUserCard(str3,-1,0);
	end
end
function FjqhGmTool_Select_Clicked(Par)
	FjqhGmTool_SelectObject = Par;
	if Par == 1 then
		FjqhGmTool_SelectSelf:SetCheck(1);
		FjqhGmTool_SelectTar:SetCheck(0);
		FjqhGmTool_SelectAll:SetCheck(0);
		FjqhGmTool_CurName = Player:GetName();
		FjqhGmTool_CurGuid = string.format("%.8X",Player:GetGUID());
		FjqhGmTool_SetCheck(1)
	elseif Par == 2 then
		FjqhGmTool_SelectSelf:SetCheck(0);
		FjqhGmTool_SelectTar:SetCheck(1);
		FjqhGmTool_SelectAll:SetCheck(0);
		FjqhGmTool_SetCheck(0)
	else
		FjqhGmTool_SelectSelf:SetCheck(0);
		FjqhGmTool_SelectTar:SetCheck(0);
		FjqhGmTool_SelectAll:SetCheck(1);
		FjqhGmTool_CurName = "T¤t cä nhân v§t trñc tuyªn";
		FjqhGmTool_CurGuid = "";
		FjqhGmTool_SetCheck(1)
	end
end
function FjqhGmTool_SetCheck(Par)
	local str0 = "";
	if Par > 0 then
		--Fjqh Gm Tool_Use Tip:Set Text("#cff0000Xin m¶i ch÷n hÕng møc thao tác tÕi khu vñc tùy ch÷n")
		FjqhGmTool_Use:Enable();
		if Par == 1 then
			FjqhGmTool_AddTar:Disable();
		else
			str0 = string.format("#B Thêm møc tiêu thành công. \\n Tên vai trò [%s] \\n GUID [%s] \\n Sau khi xác nh§n không sai, có th¬ ch÷n hÕng møc ð¬ thao tác v¾i møc tiêu này.",FjqhGmTool_CurName,FjqhGmTool_CurGuid)
			FjqhGmTool_AddTar:Enable();
		end
		FjqhGmTool_Server1:Enable();
		FjqhGmTool_Server2:Enable();
		FjqhGmTool_Client1:Enable();
		FjqhGmTool_Client2:Enable();
		for i,j in FjqhGmTool_EditBoxTab do
			j:SetProperty("DefaultEditBox","False");
			j:SetText("");
			j:Disable();
			FjqhGmTool_EditBoxTabRed[i]:Show();
		end
		local tab1 = FjqhGmTool_SelfTab;
		if FjqhGmTool_SelectObject == 2 then
			tab1 = FjqhGmTool_TarTab;
		elseif FjqhGmTool_SelectObject == 3 then
			tab1 = FjqhGmTool_AllTab;
		end
		FjqhGmTool_SelectBox:SetText("Ch÷n hÕng møc c¥n thao tác")
		FjqhGmTool_SelectBox:ResetList();
		for i,j in tab1 do
			if i < 10 then
				FjqhGmTool_SelectBox:AddTextItem("["..i.."]           ["..j[5].."]",i);
			elseif i < 100 then
				FjqhGmTool_SelectBox:AddTextItem("["..i.."]          ["..j[5].."]",i);
			else
				FjqhGmTool_SelectBox:AddTextItem("["..i.."]         ["..j[5].."]",i);
			end
		end
	else
		str0 = "#B Tñ ðµng l¤y thông tin: Ch÷n møc tiêu (nªu không tñ ði«n thì chuy¬n møc tiêu) ho£c xem tß li®u nhân v§t ngß¶i khác trong khung chat có th¬ tñ ðµng ði«n. \\n Nh§p thông tin: P 1 nh§p tên vai trò, P 2 nh§p GUID cüa vai trò."
		FjqhGmTool_CurName = "";
		FjqhGmTool_CurGuid = "";
		--Fjqh Gm Tool_Use Tip:Set Text("#cff0000Thao tác ngß¶i khác xin hãy thêm møc tiêu trß¾c")
		FjqhGmTool_Use:Disable();
		FjqhGmTool_Server1:Disable();
		FjqhGmTool_Server2:Disable();
		FjqhGmTool_Client1:Disable();
		FjqhGmTool_Client2:Disable();
		FjqhGmTool_AddTar:Enable();
		for i,j in FjqhGmTool_EditBoxTab do
			j:SetText("");
			j:SetProperty("DefaultEditBox","False");
			if i ~= 3 then
				j:Enable();
				FjqhGmTool_EditBoxTabRed[i]:Hide();
			else
				j:Disable();
				FjqhGmTool_EditBoxTabRed[i]:Show();
			end
		end
		FjqhGmTool_SelectBox:SetText("Hãy thêm møc tiêu trß¾c")
		FjqhGmTool_SelectBox:ResetList();
	end
	FjqhGmTool_SelectProjectIdx,FjqhGmTool_SelectProjectInfo = -1,"";
	local str1 = FjqhGmTool_CurName ~= "" and "#G"..FjqhGmTool_CurName or "#cff0000 Chßa thêm møc tiêu";
	local str2 = "#cFF00FF Møc tiêu: "..str1;
	local str3 = FjqhGmTool_CurGuid ~= "" and str2.."|"..FjqhGmTool_CurGuid.."#cff0000 (Quan tr÷ng)" or str2.."#cff0000 (Quan tr÷ng)";
	FjqhGmTool_SelectTip:SetText(str3);
	FjqhGmTool_SetTipBox(str0);
end

function FjqhGmTool_SetTipBox(Par)
	FjqhGmTool_TipBox:SetText(Par);
	-- if Par ~= "" then
		-- FjqhGmTool_OnSelect_Clicked(2);
	-- else
		-- FjqhGmTool_OnSelect_Clicked(1);
	-- end
end
function FjqhGmTool_GetInfo()
	if arg0 == "FJQHGM" then
		FjqhGmTool_Info = {};
	elseif arg0 == "FJQHTOOL" then
		local str1 = table.concat(FjqhGmTool_Info);
		FjqhGmTool_SetTipBox(FjqhGmTool_SelectProjectInfo.."\\n ===== Kªt quä thao tác ===== \\n "..str1);
		FjqhGmTool_Info = {};
	elseif string.sub(arg0,1,6) == "FJQHGM" then
		local str1 = string.sub(arg0,7,-1)
		table.insert(FjqhGmTool_Info,str1)
	end
end
function FjqhGmTool_SelectBox_Clicked()
	local _,int1 = FjqhGmTool_SelectBox:GetCurrentSelect();
	if int1 < 1 or int1 == FjqhGmTool_SelectProjectIdx then
		return
	end
	local tab1;
	if FjqhGmTool_SelectObject == 1 then
		tab1 = FjqhGmTool_SelfTab[int1];
	elseif FjqhGmTool_SelectObject == 2 then
		if FjqhGmTool_CurGuid == "" then
			return
		end
		tab1 = FjqhGmTool_TarTab[int1];
	else
		tab1 = FjqhGmTool_AllTab[int1];
	end
	if not tab1 then
		return
	end
	FjqhGmTool_SelectProjectIdx = int1;
	FjqhGmTool_SelectProjectInfo = "#W Ð¯i v¾i møc tiêu: #G ["..FjqhGmTool_CurName.."]#W \n #B ["..tab1[5].."#B]\n";
	for i,j in FjqhGmTool_EditBoxTab do
		j:SetProperty("DefaultEditBox","False");
		FjqhGmTool_SelectProjectInfo = FjqhGmTool_SelectProjectInfo.."#cfff263P"..i
		if tab1[i] == "Vô hi®u" then
			j:SetText("Vô hi®u");
			j:Disable();
			FjqhGmTool_EditBoxTabRed[i]:Show();
			FjqhGmTool_SelectProjectInfo = FjqhGmTool_SelectProjectInfo.."#cFF0000vô hi®u\n";
		else
			j:SetText("");
			j:Enable();
			FjqhGmTool_EditBoxTabRed[i]:Hide();
			FjqhGmTool_SelectProjectInfo = FjqhGmTool_SelectProjectInfo.."#W"..tab1[i].."\n";
		end
	end
	FjqhGmTool_SelectProjectInfo = FjqhGmTool_SelectProjectInfo.."#B"..tab1[4];
	--Fjqh Gm Tool_Use Tip:Set Text(tab 1 [ 5 ].."#GChi tiªt xem khu vñc nh¡c nh·")
	FjqhGmTool_SetTipBox(FjqhGmTool_SelectProjectInfo)
end
function FjqhGmTool_FrameClose()
	FjqhGmTool_SelectBox:ResetList();
	FjqhGmTool_CurName,FjqhGmTool_CurGuid = "","";
	FjqhGmTool_SelectObject = 1;
	FjqhGmTool_SelectProjectIdx,FjqhGmTool_SelectProjectInfo = -1,"";
	FjqhGmTool_Info = {};
end
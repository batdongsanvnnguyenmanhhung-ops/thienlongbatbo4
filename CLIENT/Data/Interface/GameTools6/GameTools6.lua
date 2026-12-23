--trò ch½i quän lý công nhân ðü chü m£t biên
--by.Fjqh For Entertainment or Communication Only
--By.Fjqh The computer To Write!!!
local g_UIPos;
local GameTools6_CurName,GameTools6_CurGuid = "","";
local GameTools6_SelectObject = 1;
local GameTools6_SelectProjectIdx,GameTools6_SelectProjectInfo = -1,"";
local GameTools6_SelfTab = {}
local GameTools6_TarTab = {}
local GameTools6_AllTab = {}
local GameTools6_EditBoxTab = {}
local GameTools6_EditBoxTabRed = {}
local GameTools6_Info = {};

--===============================================
-- OnLoad()
--===============================================
function GameTools6_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("NEW_DEBUGMESSAGE")
	this:RegisterEvent("MAINTARGET_CHANGED")
	this:RegisterEvent("CHAT_SHOWUSERINFO");
	this:RegisterEvent("ADJEST_UI_POS");
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED");
end

--===============================================
-- OnLoad()
--===============================================
function GameTools6_OnLoad()
	GameTools6_EditBoxTab = {GameTools6_BoxPar1,GameTools6_BoxPar2,GameTools6_BoxPar3};
	GameTools6_EditBoxTabRed = {GameTools6_BoxPar1_Background,GameTools6_BoxPar2_Background,GameTools6_BoxPar3_Background};
	
--==========nhi«u ngß¶i b¡t ð¥u ==========
	GameTools6_AllTab[1] = {"Quái v§t id","Trß¶ng cänh v¸ trí","Buµc ð¸nh k¸ch bän g¯c","Quái v§t id=p1, quái v§t bi¬u id\\nQuái v§t phß½ng hß¾ng =p2, nhß cam ch¸u t¡c ðßa vào-1\\nBuµc ð¸nh k¸ch bän g¯c =p3k¸ch bän g¯c hào, nhß vô k¸ch bän g¯c t¡c ðßa vào-1","Sáng tÕo quái v§t(quái v§t)"};
	GameTools6_AllTab[2] = {"Quái v§t id","Trß¶ng cänh v¸ trí","Buµc ð¸nh k¸ch bän g¯c","Quái v§t id=p1, quái v§t bi¬u id\\nQuái v§t phß½ng hß¾ng =p2, nhß cam ch¸u t¡c ðßa vào-1\\nBuµc ð¸nh k¸ch bän g¯c =p3k¸ch bän g¯c hào, nhß vô k¸ch bän g¯c t¡c ðßa vào-1","Sáng tÕo quái v§t(npc)"};
	GameTools6_AllTab[3] = {"Quái v§t id","Không có hi®u quä","Không có hi®u quä","Quái v§t id=quái v§t bi¬u id\\nRØa sÕch trß¾c m£t trß¶ng cänh thßþng t¤t cä nên idðích sáng tÕo quái v§t ho£c npc","Xóa bö quái v§t"};
	GameTools6_AllTab[4] = {"K¸ch bän g¯c id","Không có hi®u quä","Không có hi®u quä","K¸ch bän g¯c id=sáu v¸ s± id\\nTrùng täi ý luak¸ch bän g¯c","Trùng täi luak¸ch bän g¯c"};
	GameTools6_AllTab[5] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi toàn cøc k¸ch bän g¯c scriptglobal. Lua, sØa chæa ðích hàm s¯ cùng k¸ch bän g¯c l§p tÑc có hi®u lñc","Trùng täi toàn cøc k¸ch bän g¯c"};
	GameTools6_AllTab[6] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi cØa hàng txtvån ki®n\\nMµt l¥n næa thêm täi vån ki®n, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi cØa hàng"};
	GameTools6_AllTab[7] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi bµc dçn txtvån ki®n\\nMµt l¥n næa thêm täi vån ki®n, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi bµc dçn"};
	GameTools6_AllTab[8] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi quái v§t txtvån ki®n\\nMµt l¥n næa thêm täi vån ki®n, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi quái v§t vån ki®n"};
	GameTools6_AllTab[9] = {"Hay không m· ra","Không có hi®u quä","Không có hi®u quä","Ti¬u lÕt bát hay không m· ra sØ døng\\nM· ra vi 0, ðóng cØa vi 1","Ti¬u lÕt bát hay không m· ra sØ døng"};
	GameTools6_AllTab[10] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi r½i xu¯ng thông cáo vån bän dropnotify. Txt, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi r½i xu¯ng thông cáo vån bän"};
	GameTools6_AllTab[11] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi equipbase. Txt, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi trang b¸ vån ki®n"};
	GameTools6_AllTab[12] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi thü công ph¦m ch¤t phân b¯ bi¬u/lúc ð¥u tr¸ s¯ ðoÕn ð¯i Ñng vån ki®n itemsegaffect. Txt itemsegvalue. Txt, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi trang b¸ thuµc tính vån ki®n"};
	GameTools6_AllTab[13] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi allowablescriptfunc. Txt, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi k¸ch bän g¯c cho ði bi¬u"};
	GameTools6_AllTab[14] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi commonitem. Txt, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi v§t ph¦m bi¬u"};
	GameTools6_AllTab[15] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi geminfo. Txt, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi bäo thÕch bi¬u"};
	GameTools6_AllTab[16] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi petattrtable. Txt, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi trân thú bi¬u"};
	GameTools6_AllTab[17] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi monsterattrextable. Txt, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi quái v§t bi¬u"};
	GameTools6_AllTab[18] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi petlingxing. Txt, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi linh tính bi¬u"};
	GameTools6_AllTab[19] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trùng täi pethuanhuatable. Txt, v¾i vån ki®n ðích sØa chæa l§p tÑc có hi®u lñc","Trùng täi biªn äo bi¬u"};
--==========nhi«u ngß¶i b¡t ð¥u ==========
	
--==========ngß¶i khác b¡t ð¥u ==========
	GameTools6_TarTab[1] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Xem xét møc tiêu ðích vai di­n ðích tài phú","Xem xét tài phú"};
	GameTools6_TarTab[2] = {"Hæu hi®u ðích#gv§t ph¦m id","Cho vay ðích#gs¯ lßþng","Không có hi®u quä","C¤p møc tiêu vai di­n duy nh¤t cho vay p2 cái p1","Cho vay v§t ph¦m"};
	GameTools6_TarTab[3] = {"Cho vay s¯ lßþng","Không có hi®u quä","Không có hi®u quä","C¤p møc tiêu vai di­n phát p1kim t®","Phát kim t®"};
	GameTools6_TarTab[4] = {"Cho vay s¯ lßþng","Không có hi®u quä","Không có hi®u quä","C¤p møc tiêu vai di­n phát p1giao tØ","Phát giao tØ"};
	GameTools6_TarTab[5] = {"Cho vay s¯ lßþng","Không có hi®u quä","Không có hi®u quä","C¤p møc tiêu vai di­n phát p1nguyên bäo","Phát nguyên bäo"};
	GameTools6_TarTab[6] = {"Cho vay s¯ lßþng","Không có hi®u quä","Không có hi®u quä","C¤p møc tiêu vai di­n phát p1buµc nguyên","Phát buµc nguyên"};
	GameTools6_TarTab[7] = {"Mdðánh s¯ [0-511]","Không có hi®u quä","Không có hi®u quä","Tu¥n tra møc tiêu vai di­n p1ðích mdgiá tr¸","Tra md"};
	GameTools6_TarTab[8] = {"Exðánh s¯ [0-1535]","Không có hi®u quä","Không có hi®u quä","Tu¥n tra møc tiêu vai di­n p1ðích exgiá tr¸","Tra ex"};
	GameTools6_TarTab[9] = {"Flagðánh s¯ [0-319]","Không có hi®u quä","Không có hi®u quä","Tu¥n tra møc tiêu vai di­n p1ðích flaggiá tr¸","Tra flag"};
	GameTools6_TarTab[10] = {"Mdðánh s¯ [0-511]","Thiªt trí giá tr¸","Không có hi®u quä","Thiªt trí møc tiêu vai di­n p1ðích mdgiá tr¸","Thiªt md"};
	GameTools6_TarTab[11] = {"Exðánh s¯ [0-1535]","Thiªt trí giá tr¸","Không có hi®u quä","Thiªt trí møc tiêu vai di­n p1ðích exgiá tr¸","Thiªt ex"};
	GameTools6_TarTab[12] = {"Flagðánh s¯ [0-319]","Thiªt trí giá tr¸ [0-1]","Không có hi®u quä","Thiªt trí møc tiêu vai di­n p1ðích flaggiá tr¸","Thiªt flag"};
	GameTools6_TarTab[13] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Thiªt trí ngß¶i ch½i có ðßþc siêu c¤p btthuµc tính","Gmsiêu c¤p thuµc tính"};
	GameTools6_TarTab[14] = {"P1trân thú id","P2 nåm duy tß ch¤t","P3l¾n d¥n dçn","Lña ch÷n sau ði¬m ðánh xác ð¸nh","Lînh süng v§t"};
	GameTools6_TarTab[15] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Tu¥n tra trên ngß¶i t¤t cä buff","Tra buff"};
	GameTools6_TarTab[16] = {"P1tång lên c¤p b§c","Không có hi®u quä","Không có hi®u quä","Tång lên ngß¶i ch½i c¤p b§c(chï có th¬ tång lên, không th¬ r½i ch§m lÕi)","Tång lên c¤p b§c"};
--==========ngß¶i khác kªt thúc ==========
	
--==========chính mình b¡t ð¥u ==========
	GameTools6_SelfTab[1] = {"Hæu hi®u ðích#gv§t ph¦m id","Lînh ðích#gs¯ lßþng","Không có hi®u quä","Duy nh¤t lînh p2 cái p1","Lînh v§t ph¦m"};
	GameTools6_SelfTab[2] = {"Tay nãi ho£c trang b¸ cách v¸#g[0-59]","Không có hi®u quä","Không có hi®u quä","Tu¥n tra p1v¸ trí thßþng ðích tñ phù tin tÑc","Tra v§t ph¦m tñ phù tin tÑc"};
	GameTools6_SelfTab[3] = {"Lúc ð¥u cách v¸#g[0-89]","Kªt thúc cách v¸#g[0-89]","Không có hi®u quä","RØa sÕch tay nãi p1-p2cách v¸ thßþng ðích v§t ph¦m","Thanh tay nãi"};
	GameTools6_SelfTab[4] = {"Lînh s¯ lßþng","Không có hi®u quä","Không có hi®u quä","Lînh kim t® s± =p1","Lînh kim t®"};
	GameTools6_SelfTab[5] = {"Kh¤u tr× s¯ lßþng","Không có hi®u quä","Không có hi®u quä","Kh¤u tr× kim t® s± =p1, ðß½ng trên ngß¶i kim t® nhö p1khi t¡c ðem trên ngß¶i kim t® toàn bµ kh¤u tr×","Kh¤u kim t®"};
	GameTools6_SelfTab[6] = {"Lînh s¯ lßþng","Không có hi®u quä","Không có hi®u quä","Lînh giao tØ s± =p1","Lînh giao tØ"};
	GameTools6_SelfTab[7] = {"Kh¤u tr× s¯ lßþng","Không có hi®u quä","Không có hi®u quä","Kh¤u tr× giao tØ s± =p1, ðß½ng trên ngß¶i giao tØ nhö p1khi t¡c ðem trên ngß¶i giao tØ toàn bµ kh¤u tr×","Kh¤u giao tØ"};
	GameTools6_SelfTab[8] = {"Lînh s¯ lßþng","Không có hi®u quä","Không có hi®u quä","Lînh nguyên bäo s± =p1","Lînh nguyên bäo"};
	GameTools6_SelfTab[9] = {"Kh¤u tr× s¯ lßþng","Không có hi®u quä","Không có hi®u quä","Kh¤u tr× nguyên bäo s± =p1, ðß½ng trên ngß¶i nguyên bäo nhö p1khi t¡c ðem trên ngß¶i nguyên bäo toàn bµ kh¤u tr×","Kh¤u nguyên bäo"};
	GameTools6_SelfTab[10] = {"Lînh s¯ lßþng","Không có hi®u quä","Không có hi®u quä","Lînh buµc nguyên s± =p1","Lînh buµc nguyên"};
	GameTools6_SelfTab[11] = {"Kh¤u tr× s¯ lßþng","Không có hi®u quä","Không có hi®u quä","Kh¤u tr× buµc nguyên s± =p1, ðß½ng trên ngß¶i buµc nguyên nhö p1khi t¡c ðem trên ngß¶i buµc nguyên toàn bµ kh¤u tr×","Kh¤u buµc nguyên"};
	GameTools6_SelfTab[12] = {"Lînh s¯ lßþng","Không có hi®u quä","Không có hi®u quä","Lînh kinh nghi®m s± =p1","Lînh kinh nghi®m"};
	GameTools6_SelfTab[13] = {"Kh¤u tr× s¯ lßþng","Không có hi®u quä","Không có hi®u quä","Kh¤u tr× kinh nghi®m s± =p1, ðß½ng trên ngß¶i kinh nghi®m nhö p1khi t¡c ðem trên ngß¶i kinh nghi®m toàn bµ kh¤u tr×","Kh¤u kinh nghi®m"};
	GameTools6_SelfTab[14] = {"C¤p b§c s± [1-119]","Không có hi®u quä","Không có hi®u quä","C¤p b§c =p1","Thiªt trí c¤p b§c"};
	GameTools6_SelfTab[15] = {"Môn phái hào [0-8]","Không có hi®u quä","Không có hi®u quä","Không cØa phái khi gia nh§p môn phái =p1","Gia nh§p môn phái"};
	GameTools6_SelfTab[16] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","S¨ b±n môn phái chßa h÷c ðích tâm pháp h÷c t§p","H÷c tâm pháp"};
	GameTools6_SelfTab[17] = {"Tâm pháp c¤p b§c [1-119]","Không có hi®u quä","Không có hi®u quä","S¨ b±n môn phái ðã h÷c ðßþc ðích tâm pháp c¤p b§c =p1","Thiªt trí tâm pháp c¤p b§c"};
	GameTools6_SelfTab[18] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Tu¥n tra trên ngß¶i t¤t cä buff","Tra buff"};
	GameTools6_SelfTab[19] = {"Mdðánh s¯ [0-511]","Không có hi®u quä","Không có hi®u quä","Tu¥n tra p1ðích mdgiá tr¸","Tra md"};
	GameTools6_SelfTab[20] = {"Exðánh s¯ [0-1535]","Không có hi®u quä","Không có hi®u quä","Tu¥n tra p1ðích exgiá tr¸","Tra ex"};
	GameTools6_SelfTab[21] = {"Flagðánh s¯ [0-319]","Không có hi®u quä","Không có hi®u quä","Tu¥n tra p1ðích flaggiá tr¸","Tra flag"};
	GameTools6_SelfTab[22] = {"Worldðánh s¯ [1-100]","Không có hi®u quä","Không có hi®u quä","Tu¥n tra p1ðích worldgiá tr¸","Tra world"};
	GameTools6_SelfTab[23] = {"KÛ nång ðánh s¯","Không có hi®u quä","Không có hi®u quä","H÷c t§p kÛ nång ðánh s¯ =p1","KÛ nång h÷c t§p"};
	GameTools6_SelfTab[24] = {"KÛ nång ðánh s¯","Không có hi®u quä","Không có hi®u quä","Xóa bö kÛ nång ðánh s¯ =p1","Xóa bö kÛ nång"};
	GameTools6_SelfTab[25] = {"BUFFID","Không có hi®u quä","Không có hi®u quä","Giao cho buff=p1","Thêm buff"};
	GameTools6_SelfTab[26] = {"BUFFID","Không có hi®u quä","Không có hi®u quä","Xóa bö buff=p1","San buff"};
	GameTools6_SelfTab[27] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Trß¾c m£t trß¶ng cänh s¯ li®u","Tra trß¶ng cänh s¯ li®u"};
	GameTools6_SelfTab[28] = {"Trß¶ng cänh id","V¸ trí x","V¸ trí z","Truy«n t¯ng trình di®n cänh p1[p2, p3] v¸ trí ch²","Ð±i trß¶ng cänh"};
	GameTools6_SelfTab[29] = {"Mdðánh s¯ [0-511]","Thiªt trí giá tr¸","Không có hi®u quä","Thiªt trí p1ðích mdgiá tr¸","Thiªt md"};
	GameTools6_SelfTab[30] = {"Exðánh s¯ [0-1535]","Thiªt trí giá tr¸","Không có hi®u quä","Thiªt trí p1ðích exgiá tr¸","Thiªt ex"};
	GameTools6_SelfTab[31] = {"Flagðánh s¯ [0-319]","Thiªt trí giá tr¸ [0-1]","Không có hi®u quä","Thiªt trí p1ðích flaggiá tr¸","Thiªt flag"};
	GameTools6_SelfTab[32] = {"Worldðánh s¯ [1-100]","Thiªt trí giá tr¸","Không có hi®u quä","Thiªt trí p1ðích worldgiá tr¸","Thiªt world"};
	GameTools6_SelfTab[33] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Thiªt trí ngß¶i ch½i có ðßþc siêu c¤p btthuµc tính","Gmsiêu c¤p thuµc tính"};
	GameTools6_SelfTab[34] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Lña ch÷n sau ði¬m ðánh xác ð¸nh","Thu hoÕch gmtrÕng thái"};
	GameTools6_SelfTab[35] = {"P1trân thú id","P2 nåm duy tß ch¤t","P3l¾n d¥n dçn","Lña ch÷n sau ði¬m ðánh xác ð¸nh","Lînh süng v§t"};
	GameTools6_SelfTab[36] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Lña ch÷n sau ði¬m ðánh xác ð¸nh","Tr¸ li®u huyªt lam khí gi§n"};
	GameTools6_SelfTab[37] = {"Không có hi®u quä","Không có hi®u quä","Không có hi®u quä","Lña ch÷n sau ði¬m ðánh xác ð¸nh","Thanh không vai di­n toàn bµ kÛ nång làm lÕnh"};
--==========chính mình kªt thúc ==========
	
	g_UIPos = GameTools6_Frame:GetProperty("UnifiedPosition")
end

--===============================================
-- OnEvent()
--===============================================
function GameTools6_OnEvent(event)
	if event == "UI_COMMAND" then
		local UIID = tonumber(arg0);
		if UIID == 316022021 then
			if not this:IsVisible() then
				GameTools6_Select_Clicked(1);
				this:Show();
				if GameTools6_SelectShowServer:GetCheck() == 1 then
					GameTools6_SelectShowServer:SetCheck(0);
				end
				GameTools6_SelectShowServer_Clicked()
			end
		elseif UIID == 316022022 then
			if this:IsVisible() then
				if Get_XParam_INT(0) == UIID then
					GameTools6_CurName,GameTools6_CurGuid = Get_XParam_STR(0),Get_XParam_STR(1);
					GameTools6_SetCheck(2);
				end
			end
		elseif UIID == 707022021 then
			if this:IsVisible() then
				if GameTools6_SelectObject == 2 then
					if GameTools6_CurGuid == "" then
						return
					end
				end
				if arg1 == arg0 then
					GameTools6_EditBoxTab[1]:SetText(arg2);
					GameTools6_EditBoxTab[2]:SetText(arg3);
				elseif tonumber(arg1) == 881122334 then
					GameTools6_EditBoxTab[1]:SetText(arg2);
				end
			end
		end
	elseif event == "NEW_DEBUGMESSAGE" then
		if this:IsVisible() then
			GameTools6_GetInfo()
		end
	elseif event == "MAINTARGET_CHANGED" then
		if this:IsVisible() and GameTools6_SelectObject == 2 then
			if Target:IsPresent() then
				local int1 = tonumber(arg0);
				if int1 and int1 >= 15000 then
					int2 = GetTargetPlayerGUID();
					if int2 and int2 > 100000000 then
						local str1 = Target:GetName();
						local str2 = string.format("%.7X",int2);
						GameTools6_EditBoxTab[1]:SetText(str1);
						GameTools6_EditBoxTab[2]:SetText(str2);
					end
				end
			end
		end
	elseif event == "CHAT_SHOWUSERINFO" then
		if this:IsVisible() and GameTools6_SelectObject == 2 then
			local str1 = tostring( DataPool:GetFriend( "chat", "ID_TEXT" ) );
			if str1 and str1 ~= "" then
				local int1 = tonumber(str1,16);
				if int1 and int1 > 100000000 then
					GameTools6_EditBoxTab[1]:SetText(DataPool:GetFriend( "chat", "NAME"  ));
					GameTools6_EditBoxTab[2]:SetText(str1);
				end
			end
		end
	elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		GameTools6_Frame:SetProperty("UnifiedPosition", g_UIPos)
	end
end

--===============================================
--tá khai v§t ph¦m tìm tòi m£t biên
--===============================================
function GameTools6_Loadini_Clicked()
	-- PushEvent("UI_COMMAND",707022022);
	
	local yPos = GameTools6_Frame:GetProperty("AbsoluteYPosition")
	local xPos = GameTools6_Frame:GetProperty("AbsoluteXPosition")
	local nWidth = GameTools6_Frame:GetProperty("AbsoluteWidth")
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenGameMasterControl_ItemSearch" );
		Set_XSCRIPT_ScriptID(199998);	
		Set_XSCRIPT_Parameter(0,tonumber(xPos)-tonumber(nWidth));
		Set_XSCRIPT_Parameter(1,tonumber(yPos));
		Set_XSCRIPT_ParamCount(2);	
	Send_XSCRIPT()
	
end
function GameTools6_Close_Clicked()
	GameTools6_CurName,GameTools6_CurGuid = "","";
	GameTools6_SelectObject = 1;
	GameTools6_SelectProjectIdx,GameTools6_SelectProjectInfo = -1,"";
	this:Hide();
end

function GameTools6_SelectShowServer_Clicked()
	if GameTools6_SelectShowServer:GetCheck() == 0 then
		GameTools6_CallBk:Hide();
		GameTools6_Frame:SetProperty("AbsoluteHeight",612);
	else
		GameTools6_CallBk:Show();
		GameTools6_Frame:SetProperty("AbsoluteHeight",680);
	end
end

function GameTools6_ServerCallOne()
	GameTools6_Oncd:Show();
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("GameMasterControl_ServerCallOne")
		Set_XSCRIPT_ScriptID(199998)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function GameTools6_ServerCallTwo()
	GameTools6_Oncd:Show();
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("GameMasterControl_ServerCallTwo")
		Set_XSCRIPT_ScriptID(199998)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function GameTools6_ClientCallOne()
	PushDebugMessage("ThØ hÕng møc sØa chæa khi m· ra ðích")
end

function GameTools6_ClientCallTwo()
	-- PushEvent("UI_COMMAND",426022021);
	PushDebugMessage("ThØ hÕng møc sØa chæa khi m· ra ðích")
end

function GameTools6_Use_Clicked()
	if GameTools6_SelectProjectIdx < 1 then
		PushDebugMessage("Xin lña ch÷n thao tác hÕng møc")
		return
	end
	local tab1;
	local str1 = "GameMasterControl_AllUse"
	if GameTools6_SelectObject == 1 then
		str1 = "GameMasterControl_SelfUse"
		tab1 = GameTools6_SelfTab[GameTools6_SelectProjectIdx];
	elseif GameTools6_SelectObject == 2 then
		str1 = "GameMasterControl_TarUse"
		tab1 = GameTools6_TarTab[GameTools6_SelectProjectIdx];
	else
		tab1 = GameTools6_AllTab[GameTools6_SelectProjectIdx];
	end
	local tab2 = {0,0,0};
	local int1
	for i,j in GameTools6_EditBoxTab do
		j:SetProperty("DefaultEditBox","False");
		if tab1[i] ~= "Không có hi®u quä" then
			int1 = tonumber(j:GetText());
			if not int1 then
				msg = "P"..i.." Ðßa vào b¤t chính xác thñc, xin ki¬m tra."
				PushDebugMessage(msg)
				j:SetProperty("DefaultEditBox","True");
				return
			end
			tab2[i] = int1;
		end
	end
	GameTools6_Oncd:Show();
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name(str1)
		Set_XSCRIPT_ScriptID(199998)
		Set_XSCRIPT_Parameter(0,GameTools6_SelectProjectIdx )
		for i = 1,3 do
			Set_XSCRIPT_Parameter(i,tab2[i] );
		end
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

function GameTools6_AddTar_Clicked()
	if GameTools6_SelectObject == 2 then
		local str1 = GameTools6_EditBoxTab[1]:GetText();
		local str2 = GameTools6_EditBoxTab[2]:GetText();
		local int1 = string.len(str1);
		local int2 = string.len(str2);
		if int1 == 0 then
			PushDebugMessage("Xin ðßa vào vai di­n danh")
			return
		elseif int1 > 12 then
			PushDebugMessage("Nên vai di­n danh phi pháp, nhß møc tiêu xác nh§n là nên tên cüa, xin mau chóng dùng s¯ hi®u ch¤p hành âu tiªn hành phong hào")
			return
		elseif int2 ~= 7 then
			PushDebugMessage("Xin ðßa vào 16tiªn guid");
			return
		end
		local str3 = str2..str1;
		GameTools6_Oncd:Show();
		NewUserCard(str3,-1,0);
	end
end

function GameTools6_Select_Clicked(Par)
	GameTools6_SelectObject = Par;
	if Par == 1 then
		GameTools6_SelectSelf:SetCheck(1);
		GameTools6_SelectTar:SetCheck(0);
		GameTools6_SelectAll:SetCheck(0);
		GameTools6_CurName = Player:GetName();
		GameTools6_CurGuid = string.format("%.8X",Player:GetGUID());
		GameTools6_SetCheck(1)
	elseif Par == 2 then
		GameTools6_SelectSelf:SetCheck(0);
		GameTools6_SelectTar:SetCheck(1);
		GameTools6_SelectAll:SetCheck(0);
		GameTools6_SetCheck(0)
	else
		GameTools6_SelectSelf:SetCheck(0);
		GameTools6_SelectTar:SetCheck(0);
		GameTools6_SelectAll:SetCheck(1);
		GameTools6_CurName = "T¤t cä · tuyªn vai di­n";
		GameTools6_CurGuid = "";
		GameTools6_SetCheck(1)
	end
end

function GameTools6_SetCheck(Par)
	local str0 = "";
	if Par > 0 then
		GameTools6_Use:Enable();
		if Par == 1 then
			GameTools6_AddTar:Disable();
		else
			str0 = string.format("#btång thêm møc tiêu thành công. \\nvai di­n danh [%s]\\nguid [%s]\\nxác nh§n không có l¥m sau khä lña ch÷n hÕng møc v¾i nên møc tiêu tiªn hành thao tác.",GameTools6_CurName,GameTools6_CurGuid)
			GameTools6_AddTar:Enable();
		end
		GameTools6_Server1:Enable();
		GameTools6_Server2:Enable();
		GameTools6_Client1:Enable();
		GameTools6_Client2:Enable();
		for i,j in GameTools6_EditBoxTab do
			j:SetProperty("DefaultEditBox","False");
			j:SetText("");
			j:Disable();
			GameTools6_EditBoxTabRed[i]:Show();
		end
		local tab1 = GameTools6_SelfTab;
		if GameTools6_SelectObject == 2 then
			tab1 = GameTools6_TarTab;
		elseif GameTools6_SelectObject == 3 then
			tab1 = GameTools6_AllTab;
		end
		GameTools6_SelectBox:SetText("Lña ch÷n s¡p sØa thao tác ðích hÕng møc")
		GameTools6_SelectBox:ResetList();
		for i,j in tab1 do
			if i < 10 then
				GameTools6_SelectBox:AddTextItem("["..i.."] ["..j[5].."]",i);
			elseif i < 100 then
				GameTools6_SelectBox:AddTextItem("["..i.."] ["..j[5].."]",i);
			else
				GameTools6_SelectBox:AddTextItem("["..i.."] ["..j[5].."]",i);
			end
		end
	else
		str0 = "#btñ ðµng thu hoÕch tin tÑc: Lña ch÷n møc tiêu(không có tñ ðµng bö thêm vào trong l¶i nói c¡t hÕ møc tiêu có th¬)ho£c ðàm ðÕo song xem xét ngß¶i khác vai di­n tß li®u khä tñ ðµng bö thêm vào ðßa vào\\nÐßa vào tin tÑc: P1ðßa vào vai di­n danh, p2ðßa vào vai di­n ðích guid"
		GameTools6_CurName = "";
		GameTools6_CurGuid = "";
		GameTools6_Use:Disable();
		GameTools6_Server1:Disable();
		GameTools6_Server2:Disable();
		GameTools6_Client1:Disable();
		GameTools6_Client2:Disable();
		GameTools6_AddTar:Enable();
		for i,j in GameTools6_EditBoxTab do
			j:SetText("");
			j:SetProperty("DefaultEditBox","False");
			if i ~= 3 then
				j:Enable();
				GameTools6_EditBoxTabRed[i]:Hide();
			else
				j:Disable();
				GameTools6_EditBoxTabRed[i]:Show();
			end
		end
		GameTools6_SelectBox:SetText("Xin trß¾c tång thêm møc tiêu")
		GameTools6_SelectBox:ResetList();
	end
	GameTools6_SelectProjectIdx,GameTools6_SelectProjectInfo = -1,"";
	local str1 = GameTools6_CurName ~= "" and "#G"..GameTools6_CurName or "#cff0000chßa tång thêm møc tiêu";
	local str2 = "#cff00ffmøc tiêu: "..str1;
	local str3 = GameTools6_CurGuid ~= "" and str2.."|"..GameTools6_CurGuid.."#cff0000(tr÷ng yªu)" or str2.."#cff0000(tr÷ng yªu)";
	GameTools6_SelectTip:SetText(str3);
	GameTools6_SetTipBox(str0);
end

function GameTools6_SetTipBox(Par)
	GameTools6_TipBox:SetText(Par);
end

function GameTools6_GetInfo()
	if arg0 == "FJQHGM" then
		GameTools6_Info = {};
	elseif arg0 == "FJQHTOOL" then
		local str1 = table.concat(GameTools6_Info);
		GameTools6_SetTipBox(GameTools6_SelectProjectInfo.."\\n=====thao tác kªt quä =====\\n "..str1);
		GameTools6_Info = {};
	elseif string.sub(arg0,1,6) == "FJQHGM" then
		local str1 = string.sub(arg0,7,-1)
		table.insert(GameTools6_Info,str1)
	end
end

function GameTools6_SelectBox_Clicked()
	local _,int1 = GameTools6_SelectBox:GetCurrentSelect();
	if int1 < 1 or int1 == GameTools6_SelectProjectIdx then
		return
	end
	local tab1;
	if GameTools6_SelectObject == 1 then
		tab1 = GameTools6_SelfTab[int1];
	elseif GameTools6_SelectObject == 2 then
		if GameTools6_CurGuid == "" then
			return
		end
		tab1 = GameTools6_TarTab[int1];
	else
		tab1 = GameTools6_AllTab[int1];
	end
	if not tab1 then
		return
	end
	GameTools6_SelectProjectIdx = int1;
	GameTools6_SelectProjectInfo = "#wv¾i møc tiêu: #g["..GameTools6_CurName.."]#wtiªn hành\\n#b["..tab1[5].."#b]\\n";
	for i,j in GameTools6_EditBoxTab do
		j:SetProperty("DefaultEditBox","False");
		GameTools6_SelectProjectInfo = GameTools6_SelectProjectInfo.."#cfff263P"..i
		if tab1[i] == "Không có hi®u quä" then
			j:SetText("Không có hi®u quä");
			j:Disable();
			GameTools6_EditBoxTabRed[i]:Show();
			GameTools6_SelectProjectInfo = GameTools6_SelectProjectInfo.."#cff0000không có hi®u quä\\n";
		else
			j:SetText("");
			j:Enable();
			GameTools6_EditBoxTabRed[i]:Hide();
			GameTools6_SelectProjectInfo = GameTools6_SelectProjectInfo.."#W"..tab1[i].."\n";
		end
	end
	GameTools6_SelectProjectInfo = GameTools6_SelectProjectInfo.."#B"..tab1[4];
	GameTools6_SetTipBox(GameTools6_SelectProjectInfo)
end

function GameTools6_FrameClose()
	GameTools6_SelectBox:ResetList();
	GameTools6_CurName,GameTools6_CurGuid = "","";
	GameTools6_SelectObject = 1;
	GameTools6_SelectProjectIdx,GameTools6_SelectProjectInfo = -1,"";
	GameTools6_Info = {};
end

--±¾ÎÄ¼şÓÉäìÏæ½âÃÜQQ1400003003
--±¾ÎÄ¼şÓÉäìÏæ½âÃÜQQ1400003003
--±¾ÎÄ¼şÓÉäìÏæ½âÃÜQQ1400003003
--**--**--**--**--**--**--**--**--
local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;
local sceninfog={}
local sceninfo1={}
local sceninfo2={}
local sceninfo3={}
local sceninfo4={}
local sceninfo5={}
local axiaocs = 1
local SHIJIAN1 = 0
local SHIJIAN2 = 0
local SHIJIAN3 = 0
function Agname_Kong_PreLoad()
this:RegisterEvent("UI_COMMAND");
this:RegisterEvent("ADJEST_UI_POS")
this:RegisterEvent("PLAYER_LEAVE_WORLD");
end
function Agname_Kong_OnEvent(event)
if (event == "UI_COMMAND" and tonumber(arg0) == 20170503) then
SHIJIAN1 = Get_XParam_INT(0)
SHIJIAN2 = Get_XParam_INT(1)
SHIJIAN3 = Get_XParam_INT(2)

this:Show()
Agname_Kong_Clickea(1)

end
if( event == "PLAYER_LEAVE_WORLD") then
this:Hide();
elseif (event == "ADJEST_UI_POS" ) then	
Agname_Kong_ResetPos()	
end	
end
function Agname_Kong_OnLoad()
sceninfo1 = {

        {str="#WLÕc Dß½ng",Num=Agname_Kong_goto1},
        {str="#WTô Châu thiªt kiªn phô",Num=Agname_Kong_goto2},
        {str="#WĞÕi Lı",Num=Agname_Kong_goto3},
        {str="#WThúc Hà C± Tr¤n",Num=Agname_Kong_goto4},
        {str="#WPhøng Minh Tr¤n",Num=Agname_Kong_goto5},
        {str="#WTuy®t tình c¯c",Num=Agname_Kong_goto6},
		{str="#WĞào Hoa Ğäo",Num=Agname_Kong_goto7},
        {str="#WTinh Túc",Num=Agname_Kong_goto8},
        {str="#WTiêu Dao",Num=Agname_Kong_goto9},
        {str="#WThiªu Lâm",Num=Agname_Kong_goto10},
        {str="#WThiên S½n",Num=Agname_Kong_goto11},
        {str="#WThiên Long",Num=Agname_Kong_goto12},
        {str="#WNga mi",Num=Agname_Kong_goto13},
        {str="#WVõ Ğang",Num=Agname_Kong_goto14},
        {str="#WMinh Giáo",Num=Agname_Kong_goto15},
        {str="#WCái Bang",Num=Agname_Kong_goto16},
        {str="#WMµ Dung",Num=Agname_Kong_goto17},
        {str="#WĞß¶ng Môn",Num=Agname_Kong_goto18},
        {str="#WQuÖ C¯c",Num=Agname_Kong_goto19},
		{str="#WÁc nhân c¯c",Num=Agname_Kong_goto20},





}
sceninfo2 = {
        {str="#GThü công H÷c",Num=Agname_Kong_goto1},
        {str="#GChân nguyên h® th¯ng",Num=Agname_Kong_goto2},
        {str="#GBäo thÕch ğßşc khäm",Num=Agname_Kong_goto3},
        {str="#GTrang b¸ tinh thông",Num=Agname_Kong_goto4},
        {str="#GTrang b¸ Ğiêu vån",Num=Agname_Kong_goto5},
        {str="#GTh¥n khí ğúc",Num=Agname_Kong_goto6},
        {str="#GTrùng Lâu thång c¤p",Num=Agname_Kong_goto7},
        {str="#GTrang b¸ cß¶ng hóa",Num=Agname_Kong_goto8},
        {str="#GTu luy®n công nång",Num=Agname_Kong_goto9},
        {str="#GTrong bäo kh¯ giám công nång",Num=Agname_Kong_goto10},
        {str="#GVõ h°n công nång",Num=Agname_Kong_goto11},
        {str="#GThiên ğÕo vß½ng quy«n",Num=Agname_Kong_goto12},
        {str="#GÁm khí công nång",Num=Agname_Kong_goto13},
        {str="#GLong Vån công nång",Num=Agname_Kong_goto14},
        {str="#GNh§n nuôi ğÑa con",Num=Agname_Kong_goto15},
        {str="#GBí t¸ch công nång",Num=Agname_Kong_goto16},
        {str="#GVô tñ phä",Num=Agname_Kong_goto17},
        {str="#GKªt bái tr§n pháp",Num=Agname_Kong_goto18},
        {str="#GTh¥n khí Bát tinh",Num=Agname_Kong_goto19},
        {str="#GTh¥n khí chín tinh",Num=Agname_Kong_goto20},	
        {str="#GThiên tinh bàn",Num=Agname_Kong_goto21},	

}

sceninfo3 = {
        {str="#KYên Vß½ng C± MÕc T¥ng 1",Num=Agname_Kong_goto1},
        {str="#KYên Vß½ng C± MÕc T¥ng 2",Num=Agname_Kong_goto2},
        {str="#KYên Vß½ng C± MÕc T¥ng 3",Num=Agname_Kong_goto3},
        {str="#KYên Vß½ng C± MÕc T¥ng 4",Num=Agname_Kong_goto4},
        {str="#KYên Vß½ng C± MÕc T¥ng 5",Num=Agname_Kong_goto5},
        {str="#KYên Vß½ng C± MÕc T¥ng 7",Num=Agname_Kong_goto6},
        {str="#KYên Vß½ng C± MÕc T¥ng 8",Num=Agname_Kong_goto7},        
		{str="#KLâm Häi Khê C¯c",Num=Agname_Kong_goto8},
        {str="#KKính H°",Num=Agname_Kong_goto9},
        {str="#KThánh Thú S½n",Num=Agname_Kong_goto10},
        {str="#KVõ Di Bång Yêu",Num=Agname_Kong_goto11},
        {str="#KHuy«n Võ cóc",Num=Agname_Kong_goto12},
        {str="#KThß½ng S½n kim cß½ng",Num=Agname_Kong_goto13},
        {str="#KThäo Nguyên Ti¬u BÕch",Num=Agname_Kong_goto14},
        {str="#KKính H° con r¡n",Num=Agname_Kong_goto15},
        {str="#KLâm Häi Khê C¯c",Num=Agname_Kong_goto16},
		{str="#KThiên KÏ nam hoài",Num=Agname_Kong_goto17},
		{str="#KVong xuyên Hoa Häi",Num=Agname_Kong_goto18},
		{str="#KMÕc Nam thanh nguyên",Num=Agname_Kong_goto19},
		{str="#KThuÖ Nguy®t ğµng thiên",Num=Agname_Kong_goto20},
		{str="#KHuy«n Häi",Num=Agname_Kong_goto21},
		{str="#KĞÕi Côn di hài",Num=Agname_Kong_goto22},
		{str="#KThúc Hà C± Tr¤n",Num=Agname_Kong_goto23},
		{str="#KThánh thú Long Quân",Num=Agname_Kong_goto24},	
		

}
sceninfo4 = {
        {str="#c66ffffTam Tài hi®p c¯c",Num=Agname_Kong_goto1},
        {str="#c66ffffĞÕi chiªn TÑ Tuy®t",Num=Agname_Kong_goto2},
        {str="#c66ffffPhiêu Mi­u Phong",Num=Agname_Kong_goto3},
        {str="#c66ffffThiªu Th¤t S½n Trang",Num=Agname_Kong_goto4},
        {str="#c66ffffTam Th¥n Huy­n Cänh",Num=Agname_Kong_goto5},
        {str="#c66ffffphßşng minh vß½ng lång",Num=Agname_Kong_goto6},
        {str="#c66fffflang hoàn Phúc Ğ¸a",Num=Agname_Kong_goto7},
        {str="#c66ffffBinh Thánh kÏ tr§n",Num=Agname_Kong_goto8},
        {str="#c66ffffThái H° Yên TØ",Num=Agname_Kong_goto9},
}
sceninfo5 = {
        {str="#cff99ffma nhai ğµng",Num=Agname_Kong_goto1},
        {str="#cff99ffyên vß½ng C± MÕc Nh¤t",Num=Agname_Kong_goto2},
        {str="#cff99ffyên vß½ng C± MÕc Tam",Num=Agname_Kong_goto3},
        {str="#cff99ffyên vß½ng C± MÕc Ngû",Num=Agname_Kong_goto4},
        {str="#cff99ffyên vß½ng C± MÕc Bát",Num=Agname_Kong_goto5},
        {str="#cff99ffĞ¸a Cung TÑ t¥ng",Num=Agname_Kong_goto6},
        {str="#cff99ffTát Mã ngß½i hãn",Num=Agname_Kong_goto7},	
        {str="#cff99ffCôn Lôn Phúc Ğ¸a",Num=Agname_Kong_goto8},	
        {str="#cff99ffĞáp Kh¡c LÕp Mã Can",Num=Agname_Kong_goto9},	
        {str="#cff99ffHoä Di®m C¯c",Num=Agname_Kong_goto10},	
		{str="#cff99ffHãn Huyªt Lînh",Num=Agname_Kong_goto11},
        {str="#cff99ffCao Xß½ng Mê Cung",Num=Agname_Kong_goto12},	
        {str="#cff99ffThánh Hoä Cung",Num=Agname_Kong_goto13},		

}
sceninfog[1] = Agname_Kong_goto1
sceninfog[2] = Agname_Kong_goto2
sceninfog[3] = Agname_Kong_goto3
sceninfog[4] = Agname_Kong_goto4
sceninfog[5] = Agname_Kong_goto5
sceninfog[6] = Agname_Kong_goto6
sceninfog[7] = Agname_Kong_goto7
sceninfog[8] = Agname_Kong_goto8
sceninfog[9] = Agname_Kong_goto9
sceninfog[10] = Agname_Kong_goto10
sceninfog[11] = Agname_Kong_goto11
sceninfog[12] = Agname_Kong_goto12
sceninfog[13] = Agname_Kong_goto13
sceninfog[14] = Agname_Kong_goto14
sceninfog[15] = Agname_Kong_goto15
sceninfog[16] = Agname_Kong_goto16
sceninfog[17] = Agname_Kong_goto17
sceninfog[18] = Agname_Kong_goto18
sceninfog[19] = Agname_Kong_goto19
sceninfog[20] = Agname_Kong_goto20
sceninfog[21] = Agname_Kong_goto21
sceninfog[22] = Agname_Kong_goto22
sceninfog[23] = Agname_Kong_goto23
sceninfog[24] = Agname_Kong_goto24
sceninfog[25] = Agname_Kong_goto25
sceninfog[26] = Agname_Kong_goto26
sceninfog[27] = Agname_Kong_goto27
sceninfog[28] = Agname_Kong_goto28
sceninfog[29] = Agname_Kong_goto29
sceninfog[30] = Agname_Kong_goto30
sceninfog[31] = Agname_Kong_goto31
sceninfog[32] = Agname_Kong_goto32
sceninfog[33] = Agname_Kong_goto33
sceninfog[34] = Agname_Kong_goto34
sceninfog[35] = Agname_Kong_goto35
sceninfog[36] = Agname_Kong_goto36
sceninfog[37] = Agname_Kong_goto37
sceninfog[38] = Agname_Kong_goto38
sceninfog[39] = Agname_Kong_goto39
sceninfog[40] = Agname_Kong_goto40
sceninfog[41] = Agname_Kong_goto41
sceninfog[42] = Agname_Kong_goto42
sceninfog[43] = Agname_Kong_goto43
sceninfog[44] = Agname_Kong_goto44
sceninfog[45] = Agname_Kong_goto45
sceninfog[46] = Agname_Kong_goto46
sceninfog[47] = Agname_Kong_goto47
sceninfog[48] = Agname_Kong_goto48
sceninfog[49] = Agname_Kong_goto49
sceninfog[50] = Agname_Kong_goto50
sceninfog[51] = Agname_Kong_goto51
sceninfog[52] = Agname_Kong_goto52
sceninfog[53] = Agname_Kong_goto53
sceninfog[54] = Agname_Kong_goto54
sceninfog[55] = Agname_Kong_goto55
sceninfog[56] = Agname_Kong_goto56
sceninfog[57] = Agname_Kong_goto57
sceninfog[58] = Agname_Kong_goto58
sceninfog[59] = Agname_Kong_goto59
sceninfog[60] = Agname_Kong_goto60

g_Frame_UnifiedXPosition	= Agname_Kong_Frame:GetProperty("UnifiedXPosition");
g_Frame_UnifiedYPosition	= Agname_Kong_Frame:GetProperty("UnifiedYPosition");
end
function Agname_Kong_Close()
this:Hide();
end
function Agname_Kong_ResetPos()
Agname_Kong_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
Agname_Kong_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end
function Agname_Kong_Clicked(index)
sceninfog[index]:SetCheck(0);
if index > 60 and index < 1 then
	return
end

Clear_XSCRIPT()
Set_XSCRIPT_Function_Name("ClientCall"); 	
Set_XSCRIPT_ScriptID(100010);
Set_XSCRIPT_Parameter(0,9996);
Set_XSCRIPT_Parameter(1,tonumber(axiaocs));
Set_XSCRIPT_Parameter(2,tonumber(index));
Set_XSCRIPT_ParamCount(3);
Send_XSCRIPT()

Agname_Kong_Close()
end
function Agname_Kong_Clickea(index)

		
if index < 6 and index > 0 then
axiaocs = index
local nchuansong = 0
-- for i=1,60 do
	-- sceninfog[i]:SetCheck(0);
-- end
if index == 1 then
for i=1,60 do
	sceninfog[i]:Hide();
end
-- Agname_Kong_sceneXY:SetText("#G¼¯ºÏÒ»Ìå´«ËÍ¹¦ÄÜÈ¥µôÏŞÖÆÌí¼ÓËæÉí´«ËÍËæÊ±ËæµØÏë´«ËÍ¾Í´«ËÍ")
-- Agname_Kong_gotoinfo:SetText("#GÖ÷³ÇºÍÃÅÅÉºÍÌì»Ä¹Å¾µÌìÍâµØÍ¼ËæÉí´«ËÍ")
for i,j in ipairs(sceninfo1) do
j.Num:Show()
j.Num:SetText(j.str)
nchuansong = nchuansong + 1
end
elseif index == 2 then
for i=1,60 do
	sceninfog[i]:Hide();
end
-- Agname_Kong_sceneXY:SetText ("#H20·ÖÖÓËæ»úÒ»¸ö³¡¾°Ë¢ĞÂ                   30·ÖÖÓËæ»úÒ»¸ö³¡¾°Ë¢ĞÂ                 30·ÖÖÓËæ»úÒ»¸ö³¡¾°Ë¢ĞÂ")
-- Agname_Kong_gotoinfo:SetText("  "..BOSSMC1.."                       "..BOSSMC2.."                       "..BOSSMC3.."")
for i,j in ipairs(sceninfo2) do
j.Num:Show()
j.Num:SetText(j.str)
nchuansong = nchuansong + 1
end
return
elseif index == 3 then
for i=1,60 do
	sceninfog[i]:Hide();
end
-- Agname_Kong_sceneXY:SetText("#G¼¯ºÏÒ»Ìå´«ËÍ¹¦ÄÜÈ¥µôÏŞÖÆÌí¼ÓËæÉí´«ËÍËæÊ±ËæµØÏë´«ËÍ¾Í´«ËÍ")
-- Agname_Kong_gotoinfo:SetText("#GÒ°ÍâµØÍ¼")
for i,j in ipairs(sceninfo3) do
j.Num:Show()
j.Num:SetText(j.str)
nchuansong = nchuansong + 1
end

elseif index == 4 then
for i=1,60 do
	sceninfog[i]:Hide();
end
-- Agname_Kong_sceneXY:SetText("#G¼¯ºÏÒ»Ìå´«ËÍ¹¦ÄÜÈ¥µôÏŞÖÆÌí¼ÓËæÉí´«ËÍËæÊ±ËæµØÏë´«ËÍ¾Í´«ËÍ")
-- Agname_Kong_gotoinfo:SetText("#GÒ°ÍâBOSS")
for i,j in ipairs(sceninfo4) do
j.Num:Show()
j.Num:SetText(j.str)
nchuansong = nchuansong + 1
end
return
elseif index == 5 then
for i=1,60 do
	sceninfog[i]:Hide();
end
-- Agname_Kong_sceneXY:SetText("#G¼¯ºÏÒ»Ìå´«ËÍ¹¦ÄÜÈ¥µôÏŞÖÆÌí¼ÓËæÉí´«ËÍËæÊ±ËæµØÏë´«ËÍ¾Í´«ËÍ")
-- Agname_Kong_gotoinfo:SetText("#G¸±±¾´«ËÍ")
for i,j in ipairs(sceninfo5) do
j.Num:Show()
j.Num:SetText(j.str)
nchuansong = nchuansong + 1
end
end
end

end
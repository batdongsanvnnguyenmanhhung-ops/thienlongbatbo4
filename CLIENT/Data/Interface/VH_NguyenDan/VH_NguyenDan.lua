







local VHND_SCRIPT = 892950
local VHND_UI_DATA = 201811191
local VHND_UI_MO = 201811192
local VHND_SO_O = 35
local VHND_CAP_NGUOI = 60
local VHND_CAP_THU = 60

local VHND_NGDT = {1, 2, 3, 4, 5}
local VHND_CUNGLOAI = {1, 1, 2, 2, 3}
local VHND_MOHUYET = {4, 7, 10, 4, 7, 10, 4}
local VHND_LOAIO = {0, 0, 0, 1, 1, 1, 2}
local VHND_MU8 = {1, 256, 65536}
local VHND_MU10 = {1, 1024, 1048576}
local VHND_ANH_CAP = {"set:PetNeidan image:Item1", "set:PetNeidan image:Item2", "set:PetNeidan image:Item3",
	"set:PetNeidan image:Item4", "set:PetNeidan image:Item5"}
local VHND_TEN_LOAI = {[0] = "#cffcc88Tång Ích Nguyên Ðan", [1] = "#cffcc88Hµ Th¬ Nguyên Ðan", [2] = "#cffcc88Chª Th¡ng Nguyên Ðan"}
local VHND_PHAM = {[0] = "#BPh¦m ch¤t Tinh", [1] = "#cbe38ffTrân Ph¦m", [2] = "#cfff965Ph¦m ch¤t Th¥n"}
local VHND_TEN_PHAM = {[0] = "Tinh", [1] = "Trân", [2] = "Th¥n"}
local VHND_O_TIP = {
	[0] = "#YCó th¬ ð£t #GTång Ích Nguyên Ðan#Y bên phäi vào huy®t v¸.",
	[1] = "#YCó th¬ ð£t #GHµ Th¬ Nguyên Ðan#Y bên phäi vào trong huy®t v¸ này.",
	[2] = "#YCó th¬ ð£t #GChª Th¡ng Nguyên Ðan#Y bên phäi vào huy®t v¸."}
local VHND_HQ_TEN = {"Giäm sát thß½ng", "Giäm sát thß½ng chí mÕng", "TÖ l® né tránh", "Sát thß½ng tång", "TÖ l® chí mÕng", "TÖ l® chính xác"}
local VHND_HQ_TIP = {
	"#YGiäm tÖ l® sát thß½ng phäi ch¸u. Chï hi®u lñc v¾i Trân Thú xu¤t chiªn này.",
	"#YGiäm tÖ l® sát thß½ng chí mÕng phäi ch¸u. Chï hi®u lñc v¾i Trân Thú xu¤t chiªn này.",
	"#YTång tÖ l® né tránh khi b¸ t¤n công. Chï hi®u lñc v¾i Trân Thú xu¤t chiªn này.",
	"#YSát thß½ng gây ra khi công kích tång ph¥n tråm. Chï hi®u lñc v¾i Trân Thú xu¤t chiªn này.",
	"#YTÖ l® chí mÕng khi công kích tång ph¥n tråm. Chï hi®u lñc v¾i Trân Thú xu¤t chiªn này.#r#cff0000(Máy chü hi®n chßa áp ph¥n % chí mÕng, chï áp ði¬m Chí mÕng.)",
	"#YTÖ l® chính xác khi công kích tång ph¥n tråm. Chï hi®u lñc v¾i Trân Thú xu¤t chiªn này."}


VHND_T = {}
VHND_T[1] = {"Hòa Quang-Tinh", 0, 0, 1, 2, 0, 0, 0, 0}
VHND_T[2] = {"Hòa Quang-Trân", 1, 0, 1, 2, 0, 0, 0, 0}
VHND_T[3] = {"Hòa Quang-Th¥n", 2, 0, 1, 2, 0, 0, 0, 0}
VHND_T[4] = {"Hµ Hñu-Tinh", 0, 0, 2, 2, 0, 0, 0, 0}
VHND_T[5] = {"Hµ Hñu-Trân", 1, 0, 2, 2, 0, 0, 0, 0}
VHND_T[6] = {"Hµ Hñu-Th¥n", 2, 0, 2, 2, 0, 0, 0, 0}
VHND_T[7] = {"TÜ Phong-Tinh", 0, 0, 3, 2, 0, 0, 0, 0}
VHND_T[8] = {"TÜ Phong-Trân", 1, 0, 3, 2, 0, 0, 0, 0}
VHND_T[9] = {"TÜ Phong-Th¥n", 2, 0, 3, 2, 0, 0, 0, 0}
VHND_T[10] = {"ÐoÕn Nguy®t-Tinh", 0, 0, 4, 2, 0, 0, 0, 0}
VHND_T[11] = {"ÐoÕn Nguy®t-Trân", 1, 0, 4, 2, 0, 0, 0, 0}
VHND_T[12] = {"ÐoÕn Nguy®t-Th¥n", 2, 0, 4, 2, 0, 0, 0, 0}
VHND_T[13] = {"Toái Nhçn-Tinh", 0, 0, 5, 1, 0, 0, 0, 0}
VHND_T[14] = {"Toái Nhçn-Trân", 1, 0, 5, 1, 0, 0, 0, 0}
VHND_T[15] = {"Toái Nhçn-Th¥n", 2, 0, 5, 1, 0, 0, 0, 0}
VHND_T[16] = {"Xuyên Dß½ng-Tinh", 0, 0, 6, 2, 0, 0, 0, 0}
VHND_T[17] = {"Xuyên Dß½ng-Trân", 1, 0, 6, 2, 0, 0, 0, 0}
VHND_T[18] = {"Xuyên Dß½ng-Th¥n", 2, 0, 6, 2, 0, 0, 0, 0}
VHND_T[19] = {"Bång Tinh-H± CÑ", 1, 1, 7, 0, 652, 652, 0, 0}
VHND_T[20] = {"Höa Linh-H± CÑ", 1, 1, 8, 0, 653, 653, 0, 0}
VHND_T[21] = {"Ðµc C±-H± CÑ", 1, 1, 9, 0, 654, 654, 0, 0}
VHND_T[22] = {"Huy«n Thú-H± CÑ", 1, 1, 10, 0, 655, 655, 0, 0}
VHND_T[23] = {"Bång Canh-Phø H°n", 0, 1, 11, 2, 1161, 1169, 0, 0}
VHND_T[24] = {"Höa Canh-Phø H°n", 0, 1, 12, 2, 1170, 1178, 0, 0}
VHND_T[25] = {"Ðµc Canh-Phø H°n", 0, 1, 13, 2, 1179, 1187, 0, 0}
VHND_T[26] = {"Huy«n Canh-Phø H°n", 0, 1, 14, 2, 1188, 1196, 0, 0}
VHND_T[27] = {"ÐÕi Trí Nhßþc Nhu-Ki®n Th¬", 0, 1, 15, 2, 1197, 1205, 0, 0}
VHND_T[28] = {"ÐÕi Trí Nhßþc Nhu-Cß¶ng Phách", 1, 1, 15, 1, 1197, 1205, 0, 0}
VHND_T[29] = {"C± Linh Tinh Quái-Kiªn Änh", 0, 1, 16, 2, 1206, 1214, 0, 0}
VHND_T[30] = {"C± Linh Tinh Quái-Lßþc Änh", 1, 1, 16, 1, 1206, 1214, 0, 0}
VHND_T[31] = {"Thô Trung Hæu Tª-Hµ Tâm", 0, 1, 17, 2, 1215, 1223, 0, 0}
VHND_T[32] = {"Thô Trung Hæu Tª-Hñu Tâm", 1, 1, 17, 1, 1215, 1223, 0, 0}
VHND_T[33] = {"Bính TØ Tß½ng Bác-Quy Li®t", 0, 1, 18, 0, 1224, 1232, 0, 0}
VHND_T[34] = {"Bính TØ Tß½ng Bác-Kích Dß½ng", 1, 1, 18, 0, 1224, 1232, 0, 0}
VHND_T[35] = {"Th¥n Du TÑ Häi-¿ng Kích", 0, 1, 19, 2, 1233, 1241, 0, 0}
VHND_T[36] = {"Th¥n Du TÑ Häi-Phá Quân", 1, 1, 19, 1, 1233, 1241, 0, 0}
VHND_T[37] = {"Lñc BÕt S½n Hà-Thích H¥u", 0, 1, 20, 2, 1242, 1250, 0, 0}
VHND_T[38] = {"Lñc BÕt S½n Hà-ÐÕp Quân", 1, 1, 20, 1, 1242, 1250, 0, 0}
VHND_T[39] = {"Siêu C¤p Th¯ng Kích-HÕc L®", 0, 1, 21, 0, 1251, 1259, 0, 0}
VHND_T[40] = {"Cñc Bång Chú-Minh Kính", 0, 1, 22, 0, 1269, 1277, 0, 0}
VHND_T[41] = {"Cñc Bång Chú-Dæ Ð°ng", 1, 1, 22, 0, 1269, 1277, 0, 0}
VHND_T[42] = {"Cñc Bång Chú-Hám Giang", 2, 1, 22, 0, 1269, 1277, 0, 0}
VHND_T[43] = {"Minh Höa Chú-Minh Kính", 0, 1, 23, 0, 1278, 1286, 0, 0}
VHND_T[44] = {"Minh Höa Chú-Dæ Ð°ng", 1, 1, 23, 0, 1278, 1286, 0, 0}
VHND_T[45] = {"Minh Höa Chú-Hám Giang", 2, 1, 23, 0, 1278, 1286, 0, 0}
VHND_T[46] = {"Th¸ Ðµc Chú-Minh Kính", 0, 1, 24, 0, 1296, 1304, 0, 0}
VHND_T[47] = {"Th¸ Ðµc Chú-Dæ Ð°ng", 1, 1, 24, 0, 1296, 1304, 0, 0}
VHND_T[48] = {"Th¸ Ðµc Chú-Hám Giang", 2, 1, 24, 0, 1296, 1304, 0, 0}
VHND_T[49] = {"Thiên Lôi Chú-Minh Kính", 0, 1, 25, 0, 1287, 1295, 0, 0}
VHND_T[50] = {"Thiên Lôi Chú-Dæ Ð°ng", 1, 1, 25, 0, 1287, 1295, 0, 0}
VHND_T[51] = {"Thiên Lôi Chú-Hám Giang", 2, 1, 25, 0, 1287, 1295, 0, 0}
VHND_T[52] = {"Cao Phän Kích-Ph® Phän", 0, 1, 26, 0, 707, 707, 0, 0}
VHND_T[53] = {"Cao Phän Kích-Nµ Hóa", 1, 1, 26, 0, 707, 707, 0, 0}
VHND_T[54] = {"Cao C¤p V§t Ngã-Chª Xiªt", 1, 1, 27, 0, 735, 735, 0, 0}
VHND_T[55] = {"Cao C¤p V§t Ngã-H°n Ð¸nh", 2, 1, 27, 0, 735, 735, 0, 0}
VHND_T[56] = {"Cao Liên Kích-Toàn C¯t", 0, 1, 28, 0, 727, 727, 0, 0}
VHND_T[57] = {"Cao Liên Kích-Ði®t T¤u", 2, 1, 28, 0, 727, 727, 0, 0}
VHND_T[58] = {"Siêu C¤p Mãnh Kích-Phi MÛ", 0, 1, 29, 0, 1260, 1268, 0, 0}
VHND_T[59] = {"Cao H¤p Khí-Phóng Khß¾c", 2, 1, 30, 0, 715, 715, 0, 0}
VHND_T[60] = {"Cao Ðä Nµ-Tînh M£c", 2, 1, 31, 0, 717, 717, 0, 0}
VHND_T[61] = {"Cao C¤p Hß Nhßþc-Ch¤n Häi", 0, 1, 32, 0, 731, 731, 0, 0}
VHND_T[62] = {"Cao C¤p Hß Nhßþc-Hß Phát", 1, 1, 32, 0, 731, 731, 0, 0}
VHND_T[63] = {"Cao C¤p Phá Tri«n-C¯ S½n", 0, 1, 33, 0, 733, 733, 0, 0}
VHND_T[64] = {"Cao C¤p Phá Tri«n-Chï Thüy", 1, 1, 33, 0, 733, 733, 0, 0}
VHND_T[65] = {"Cao C¤p Trung Tâm-Tri«u Nguyên", 2, 1, 34, 0, 719, 719, 0, 0}
VHND_T[66] = {"Cao Linh Khí-Th¥n Chú", 2, 1, 35, 0, 721, 721, 0, 0}
VHND_T[67] = {"Cao Huyªt BÕo-†m Huyªt", 1, 2, 36, 0, 677, 677, 0, 0}
VHND_T[68] = {"Bång Thiên Tuyªt Ð¸a-Qu¥n Ngñ", 1, 2, 37, 0, 672, 672, 742, 742}
VHND_T[69] = {"Bång Thiên Tuyªt Ð¸a-Hàn Túc", 2, 2, 37, 0, 672, 672, 742, 742}
VHND_T[70] = {"Li®t Höa Liêu Nguyên-Qu¥n Ngñ", 1, 2, 38, 0, 673, 673, 743, 743}
VHND_T[71] = {"Li®t Höa Liêu Nguyên-Thñc Huyªt", 2, 2, 38, 0, 673, 673, 743, 743}
VHND_T[72] = {"Huyªt Ðµc VÕn Lý-Qu¥n Ngñ", 1, 2, 39, 0, 674, 674, 744, 744}
VHND_T[73] = {"Huyªt Ðµc VÕn Lý-Ách H¥u", 2, 2, 39, 0, 674, 674, 744, 744}
VHND_T[74] = {"Ngû Lôi Hoành Ðïnh-Qu¥n Ngñ", 1, 2, 40, 0, 675, 675, 745, 745}
VHND_T[75] = {"Ngû Lôi Hoành Ðïnh-Møc ÐoÕn", 2, 2, 40, 0, 675, 675, 745, 745}
VHND_T[76] = {"Cao Bång BÕo-Bång Phong", 2, 2, 41, 0, 681, 681, 0, 0}
VHND_T[77] = {"Cao Phø Thân-Vô C¤m", 2, 2, 42, 0, 701, 701, 0, 0}
VHND_T[78] = {"G¥m Thét-Tranh Minh", 1, 2, 43, 0, 747, 747, 0, 0}
VHND_T[79] = {"G¥m Thét-Quy Linh", 2, 2, 43, 0, 747, 747, 0, 0}
VHND_T[80] = {"Cao Cµng Sinh-H°i Quang", 0, 2, 44, 0, 687, 687, 0, 0}
VHND_T[81] = {"Cao Cµng Sinh-Hoàn Chiªu", 1, 2, 44, 0, 687, 687, 0, 0}
VHND_T[82] = {"Cao Nhøc Tß¶ng-Th×a Thß½ng", 1, 2, 45, 0, 691, 691, 0, 0}
VHND_T[83] = {"Cao Nhøc Tß¶ng-Tí Hµ", 2, 2, 45, 0, 691, 691, 0, 0}
VHND_T[84] = {"Cao Huyªt Tª-Hoàn Thanh", 0, 2, 46, 0, 697, 697, 0, 0}
VHND_T[85] = {"Cao Huyªt Tª-Tr÷ng Hi", 1, 2, 46, 0, 697, 697, 0, 0}
VHND_T[86] = {"Cao Th¥n Hñu-Giäi PhÕt", 1, 2, 47, 0, 693, 693, 0, 0}
VHND_T[87] = {"Cao Th¥n Hñu-T« Thiên", 2, 2, 47, 0, 693, 693, 0, 0}
VHND_T[88] = {"Cao Trùng Sinh-Doanh Ích", 0, 2, 48, 0, 685, 685, 0, 0}
VHND_T[89] = {"Cao Trùng Sinh-Thanh Nang", 1, 2, 48, 0, 685, 685, 0, 0}
VHND_T[90] = {"Cao Tînh Hóa-Truy vân", 1, 2, 49, 0, 683, 683, 0, 0}
VHND_T[91] = {"Cao Tînh Hóa-Trøc Nh§t", 2, 2, 49, 0, 683, 683, 0, 0}
VHND_T[92] = {"Giäi Huy®t-Hóa Hi¬m", 1, 2, 50, 0, 736, 736, 0, 0}
VHND_T[93] = {"Giäi Huy®t-Thông Lþi", 2, 2, 50, 0, 736, 736, 0, 0}
VHND_T[94] = {"Thanh Tïnh-Mi­n TÜ", 1, 2, 51, 0, 737, 737, 0, 0}
VHND_T[95] = {"Thanh Tïnh-Trß¶ng Trú", 2, 2, 51, 0, 737, 737, 0, 0}
VHND_T[96] = {"Minh Møc-An Nhiên", 1, 2, 52, 0, 738, 738, 0, 0}
VHND_T[97] = {"Minh Møc-Thanh Lãng", 2, 2, 52, 0, 738, 738, 0, 0}
VHND_T[98] = {"Kinh Linh-Chï ¿u", 1, 2, 53, 0, 739, 739, 0, 0}
VHND_T[99] = {"Kinh Linh-Thoát Th¯", 2, 2, 53, 0, 739, 739, 0, 0}
VHND_T[100] = {"C¯ Nguyên-Bình Nan", 1, 2, 54, 0, 740, 740, 0, 0}
VHND_T[101] = {"C¯ Nguyên-Hµ Bän", 2, 2, 54, 0, 740, 740, 0, 0}
VHND_T[102] = {"Giäi Thoát-Vô DÕng", 1, 2, 55, 0, 741, 741, 0, 0}
VHND_T[103] = {"Giäi Thoát-Vô Câu", 2, 2, 55, 0, 741, 741, 0, 0}
VHND_T[104] = {"Cao Ngøy Trang-Tàng Mang", 0, 2, 56, 0, 699, 699, 0, 0}
VHND_T[105] = {"Bång Tinh-Thiêm Dñc", 2, 1, 7, 1, 652, 652, 0, 0}
VHND_T[106] = {"Höa Linh-Thiêm Dñc", 2, 1, 8, 1, 653, 653, 0, 0}
VHND_T[107] = {"Ðµc C±-Thiêm Dñc", 2, 1, 9, 1, 654, 654, 0, 0}
VHND_T[108] = {"Huy«n Thú-Thiêm Dñc", 2, 1, 10, 1, 655, 655, 0, 0}
VHND_T[109] = {"ÐÕi Trí Nhßþc Nhu-Thú Th¥n", 2, 1, 15, 1, 1197, 1205, 0, 0}
VHND_T[110] = {"Cao Huyªt Tª-V¸ Chï", 2, 2, 46, 0, 697, 697, 0, 0}



do
	local du = {19, 20, 21, 22, 28, 30, 32, 36, 38, 39, 52, 53, 54, 58, 61, 63, 67, 68, 70, 72, 74, 80, 81, 82, 83, 84, 85, 105, 106, 107, 108, 109, 110}
	for i = 1, table.getn(du) do VHND_T[du[i]][5] = 2 end
	VHND_T[34][5] = 1
end




do
	local du2 = {55, 59, 69, 73, 75, 76, 79, 86, 87, 88, 89}
	for i = 1, table.getn(du2) do VHND_T[du2[i]][5] = 2 end
	VHND_T[91][5] = 1
end

local g_tt = -1
local g_ds = {}
local g_D = nil
local g_KN = {}
local g_loc = 1
local g_dogiam = 0
local g_trang = 1
local g_chon = 0
local g_tui = {}
local g_mh = 0
local g_O, g_OKhoa, g_OCap, g_OVo = {}, {}, {}, {}
local g_KNO, g_KNDau = {}, {}
local g_TTTen, g_TTSo = {}, {}
local g_DS, g_DSCap, g_DSXam = {}, {}, {}

local function VHND_Chuan(v)
	if v == nil then return 0 end
	if v >= 2147483648 then return v - 4294967296 end
	return v
end

local function VHND_MaVP(id, g)
	if g == 0 then return 38007100 + id end
	if id <= 18 then return 38007410 + (id - 1) * 5 + g end
	return 38010500 + (id - 19) * 5 + g
end

local function VHND_Tip(s)
	PushDebugMessage(s)
end

local function VHND_PhanTram(v)
	if math.mod(v, 10) == 0 then return tostring(v / 10) .. "%" end
	return string.format("%.1f%%", v / 10)
end

local VHND_MU2 = {}
do
	local x = 1
	for b = 0, 30 do
		VHND_MU2[b] = x
		x = x * 2
	end
end

local function VHND_Bit(v, b)
	return math.mod(math.floor(v / VHND_MU2[b]), 2)
end


local function VHND_O(k)
	local d = g_D
	if d == nil then return 0 end
	if k <= 3 then return math.mod(math.floor(d[3] / VHND_MU8[k]), 256) end
	if k <= 6 then return math.mod(math.floor(d[4] / VHND_MU10[k - 3]), 1024) end
	return d[5]
end

local function VHND_MoO(k)
	if VHND_XEM ~= nil then
		if g_D == nil then return 0 end
		local mo = math.mod(g_D[6], 10)
		if k == 7 then
			if mo >= 1 then return 1 end
			return 0
		end
		if k >= 4 then
			if mo >= k - 3 then return 1 end
			return 0
		end
		if mo >= k then return 1 end
		return 0
	end
	if g_tt < 0 or not Pet:IsPresent(g_tt) then return 0 end
	local nt = Pet:GetSavvy(g_tt)
	local lt = Pet:GetLixing(g_tt)
	if nt == nil or lt == nil then return 0 end
	if nt >= VHND_MOHUYET[k] and lt >= VHND_MOHUYET[k] then return 1 end
	return 0
end

local function VHND_CoKN(id)
	local t = VHND_T[id]
	if t == nil or t[3] == 0 then return 1 end
	for j = 0, 12 do
		local sk = g_KN[j]
		if sk ~= nil and sk > 0 then
			if sk >= t[6] and sk <= t[7] then return 1 end
			if t[8] > 0 and sk >= t[8] and sk <= t[9] then return 1 end
		end
	end
	return 0
end

local function VHND_GuiXS(fn, a)
	if VHND_XEM ~= nil then
		VHND_Tip("#HÐang xem Nguyên Ðan cüa ngß¶i khác, không thao tác ðßþc.")
		return
	end
	if g_tt < 0 or not Pet:IsPresent(g_tt) then
		VHND_Tip("#HHãy ch÷n 1 Trân Thú.")
		return
	end
	local h, l = Pet:GetGUID(g_tt)
	Clear_XSCRIPT()
	Set_XSCRIPT_Function_Name(fn)
	Set_XSCRIPT_ScriptID(VHND_SCRIPT)
	Set_XSCRIPT_Parameter(0, VHND_Chuan(h))
	Set_XSCRIPT_Parameter(1, VHND_Chuan(l))
	if a ~= nil then
		Set_XSCRIPT_Parameter(2, a)
		Set_XSCRIPT_ParamCount(3)
	else
		Set_XSCRIPT_ParamCount(2)
	end
	Send_XSCRIPT()
end

local function VHND_HoiMayChu()
	if g_tt >= 0 and Pet:IsPresent(g_tt) then
		VHND_GuiXS("NguyenDan_Mo")
	else
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("NguyenDan_Mo")
		Set_XSCRIPT_ScriptID(VHND_SCRIPT)
		Set_XSCRIPT_Parameter(0, -1)
		Set_XSCRIPT_Parameter(1, -1)
		Set_XSCRIPT_ParamCount(2)
		Send_XSCRIPT()
	end
end

local function VHND_DatIcon(btn, ma, n)
	if btn == nil then return end
	if ma == nil or ma <= 0 then
		btn:SetActionItem(-1)
		return
	end
	local act = DataPool:CreateActionItemForShow(ma, n or 1)
	if act ~= nil and act:GetID() ~= 0 then
		btn:SetActionItem(act:GetID())
	else
		btn:SetActionItem(-1)
	end
end

function VH_NguyenDan_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_PET_PAGE")
	this:RegisterEvent("DELETE_PET")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")
	this:RegisterEvent("PLAYER_LEAVE_WORLD")
end

function VH_NguyenDan_OnLoad()
	for k = 1, 7 do
		g_O[k] = _G["VH_NguyenDan_O" .. k]
		g_OKhoa[k] = _G["VH_NguyenDan_O" .. k .. "_Khoa"]
		g_OCap[k] = _G["VH_NguyenDan_O" .. k .. "_Cap"]
		g_OVo[k] = _G["VH_NguyenDan_O" .. k .. "_VoHieu"]
	end
	for i = 1, 12 do
		g_KNO[i] = _G["VH_NguyenDan_KN" .. i]
		g_KNDau[i] = _G["VH_NguyenDan_KN" .. i .. "_Dau"]
	end
	for i = 1, 6 do
		g_TTTen[i] = _G["VH_NguyenDan_TT" .. i .. "_Ten"]
		g_TTSo[i] = _G["VH_NguyenDan_TT" .. i .. "_So"]
	end
	for n = 1, VHND_SO_O do
		g_DS[n] = _G["VH_NguyenDan_DS" .. n]
		g_DSCap[n] = _G["VH_NguyenDan_DS" .. n .. "_Cap"]
		g_DSXam[n] = _G["VH_NguyenDan_DS" .. n .. "_Xam"]
	end
	VH_NguyenDan_Loc:AddTextItem("Hi¬n th¸ T¤t Cä Nguyên Ðan", 1)
	VH_NguyenDan_Loc:AddTextItem("Hi¬n th¸ Chª Th¡ng Nguyên Ðan", 2)
	VH_NguyenDan_Loc:AddTextItem("Hi¬n th¸ Hµ Th¬ Nguyên Ðan", 3)
	VH_NguyenDan_Loc:AddTextItem("Hi¬n th¸ Tång Ích Nguyên Ðan", 4)
	VH_NguyenDan_Loc:SetText("Hi¬n th¸ T¤t Cä Nguyên Ðan")
	VH_NguyenDan_Tab4:SetCheck(1)
	VHND_W_FO = VH_NguyenDan_FakeObject
	VHND_W_FRAME = VH_NguyenDan_Frame
end


local function VHND_DSTT()
	VH_NguyenDan_ChonTT:ResetList()
	g_ds = {}
	if VHND_XEM ~= nil then
		VH_NguyenDan_ChonTT:AddTextItem(VHND_XEM.ten or "", g_tt)
		VH_NguyenDan_ChonTT:SetText(VHND_XEM.ten or "")
		return
	end
	local dau = -1
	local co = 0
	for i = 0, 9 do
		if Pet:IsPresent(i) then
			local s = Pet:GetPetList_Appoint(i)
			if s == nil then s = "" end
			local cap = Pet:GetLevel(i) or 0
			if cap < VHND_CAP_THU then
				s = "#c808080" .. s
			elseif Pet:GetIsFighting(i) then
				s = "#c0A9605" .. s
			elseif Pet:GetIsPossession(i) then
				s = "#c996699" .. s
			end
			VH_NguyenDan_ChonTT:AddTextItem(s, i)
			table.insert(g_ds, {i = i, s = s})
			if dau < 0 and cap >= VHND_CAP_THU then dau = i end
			if i == g_tt then co = 1 end
		end
	end
	if co == 0 then g_tt = dau end
	if g_tt >= 0 then
		local s = Pet:GetPetList_Appoint(g_tt)
		if s == nil then s = "" end
		if Pet:GetIsFighting(g_tt) then s = "#c0A9605" .. s elseif Pet:GetIsPossession(g_tt) then s = "#c996699" .. s end
		VH_NguyenDan_ChonTT:SetText(s)
	else
		VH_NguyenDan_ChonTT:SetText("")
	end
end















VHND_MH_BAT = 1
VHND_ML = 0
VHND_MLH = 0
VHND_MLL = 0
VHND_MH_MA = 0
VHND_MH_CHO = 0
VHND_W_FO = nil
VHND_W_FRAME = nil
VHND_GIU = {{"PlayerQuicklyEnter", "DauThu_Tran_ModelA"}, {"PlayerQuicklyEnter", "DauThu_Tran_ModelB"},
	{"FeedYuTu", "FeedYuTu_FakeObject"}, {"VH_HuyenLinh", "VH_HuyenLinh_FakeObject"}, {"PetJian", "PetJian_FakeObject"}}


function VHND_DK(cs, ten)
	local w = nil
	local e = _G[cs .. "_Env"]
	if type(e) == "table" then w = e[ten] end
	if w == nil then w = _G[ten] end
	if w == nil or type(w) == "function" or type(w) == "number" or type(w) == "string" or type(w) == "boolean" then return nil end
	return w
end

function VHND_Hien(w)
	local v = false
	if w ~= nil then pcall(function() v = w:IsVisible() end) end
	if v then return 1 end
	return 0
end



function VHND_VuongMH()
	if VHND_Hien(VHND_DK("PlayerQuicklyEnter", "DauThu_Tran_Frame")) == 1 then return 1 end
	if type(g_DauThu_DaGan) == "table" and (g_DauThu_DaGan[1] == 1 or g_DauThu_DaGan[2] == 1) then return 1 end
	if IsWindowShow("FeedYuTu") or IsWindowShow("VH_HuyenLinh") or IsWindowShow("PetJian") then return 1 end
	if g_VH_HL_MH == 1 and IsWindowShow("Pet") then return 1 end
	return 0
end


function VHND_NhaKhac()
	for i = 1, table.getn(VHND_GIU) do
		local w = VHND_DK(VHND_GIU[i][1], VHND_GIU[i][2])
		if w ~= nil then pcall(function() w:SetFakeObject("") end) end
	end
	if g_VH_HL_MH == 1 then
		local w = VHND_DK("Pet", "Pet_FakeObject")
		if w ~= nil then
			pcall(function() w:SetFakeObject("") end)
			g_VH_HL_MH = 0
		end
	end
end


function VHND_DongKhac()
	if VHND_XEM ~= nil then return end
	local p = nil
	local ds = {{"Pet", "Pet_Frame"}, {"VH_HuyenLinh", "VH_HuyenLinh_Frame"}}
	for i = 1, 2 do
		if IsWindowShow(ds[i][1]) then
			local f = VHND_DK(ds[i][1], ds[i][2])
			if f ~= nil and p == nil then pcall(function() p = f:GetProperty("UnifiedPosition") end) end
			CloseWindow(ds[i][1], true)
		end
	end
	if IsWindowShow("PetJian") then CloseWindow("PetJian", true) end
	if p ~= nil and p ~= "" then Variable:SetVariable("SelfUnionPos", p, 1) end
end

local function VHND_GoMH()
	local w = VHND_W_FO
	if w == nil then w = VHND_DK("VH_NguyenDan", "VH_NguyenDan_FakeObject") end
	if w ~= nil then pcall(function() w:SetFakeObject("") end) end
	g_mh = 0
	VHND_MH_MA = 0
end


function VHND_MaHinh()
	if g_tt < 0 or not Pet:IsPresent(g_tt) then return 0 end
	local h, l = Pet:GetGUID(g_tt)
	if VHND_Chuan(h) ~= VHND_MLH or VHND_Chuan(l) ~= VHND_MLL then return 0 end
	local ma = VHND_ML or 0
	if VH_HL_KieuTT ~= nil and VH_HL_PET ~= nil then
		local k = -1
		pcall(function() k = VH_HL_KieuTT(g_tt) end)
		local t = VH_HL_PET[k]
		if t ~= nil and t[1] ~= nil and t[1] > 0 then ma = t[1] end
	end
	return ma
end

local function VHND_VeMH()
	VHND_GoMH()
	if VHND_XEM ~= nil then
		VH_NguyenDan_FakeObject:Hide()
		return
	end
	VHND_MH_CHO = 0
	if VHND_MH_BAT ~= 1 or DataPool.SetRabbitModel == nil then
		VH_NguyenDan_FakeObject:Hide()
		return
	end
	local ma = VHND_MaHinh()
	if ma <= 0 then
		VH_NguyenDan_FakeObject:Hide()
		return
	end
	if VHND_VuongMH() == 1 then
		VHND_MH_CHO = 1
		VH_NguyenDan_FakeObject:Hide()
		return
	end
	VHND_NhaKhac()
	VH_NguyenDan_FakeObject:Show()
	-- HJ (setup/nguyendan_install.py): SetRabbitModel(CharModelEx id) + FakeObject "Rabbit" (CY dung ban 3 tham so cua hook dinput8)
	local ok = pcall(function() DataPool:SetRabbitModel(ma) end)
	if ok then ok = pcall(function() VH_NguyenDan_FakeObject:SetFakeObject("Rabbit") end) end
	if ok then
		g_mh = 1
		VHND_MH_MA = ma
		pcall(function() FakeObj_SetCamera("Rabbit", 1, 1.0) FakeObj_SetCamera("Rabbit", 2, 5.0) end)
	else
		VH_NguyenDan_FakeObject:Hide()
	end
end


function VHND_CapNhatMH()
	if VHND_XEM == nil and g_mh == 1 and VHND_MH_MA > 0 and VHND_MaHinh() == VHND_MH_MA and VHND_VuongMH() == 0 then return end
	VHND_VeMH()
end

function VHND_BatNhip()
	KillTimer("VH_NguyenDan_Nhip()")
	SetTimer("VH_NguyenDan", "VH_NguyenDan_Nhip()", 300)
end

function VH_NguyenDan_Nhip()
	local f = VHND_W_FRAME
	if f == nil then f = VHND_DK("VH_NguyenDan", "VH_NguyenDan_Frame") end
	if VHND_Hien(f) ~= 1 then
		KillTimer("VH_NguyenDan_Nhip()")
		return
	end
	if VHND_XEM ~= nil then return end
	if VHND_VuongMH() == 1 then
		if g_mh == 1 then
			VHND_GoMH()
			VHND_MH_CHO = 1
			if VHND_W_FO ~= nil then pcall(function() VHND_W_FO:Hide() end) end
		end
	elseif VHND_MH_CHO == 1 then
		VHND_VeMH()
	end
end


function VH_NguyenDan_NhaMoHinh()
	local co = g_mh
	VHND_GoMH()
	if co == 1 then
		VHND_MH_CHO = 1
		if VHND_W_FO ~= nil then pcall(function() VHND_W_FO:Hide() end) end
	end
end

function VH_NguyenDan_GiuMoHinh()
	return g_mh
end


local function VHND_VeTuChat()
	VH_NguyenDan_Kieu:SetText("")
	VH_NguyenDan_TuChat2:SetText("")
	if g_tt < 0 or (VHND_XEM == nil and not Pet:IsPresent(g_tt)) then return end
	local t
	if VHND_XEM ~= nil and VHND_XEM.tc ~= nil then
		t = VHND_XEM.tc
	elseif VHND_XEM ~= nil then
		t = {{g_D[7], "cao nh¤t"}, {0, ""}, {0, ""}, {0, ""}, {0, ""}}
	else
		t = {{Pet:GetStrAptitude(g_tt), "Cß¶ng lñc"}, {Pet:GetIntAptitude(g_tt), "Nµi lñc"}, {Pet:GetPFAptitude(g_tt), "Th¬ lñc"},
		{Pet:GetStaAptitude(g_tt), "Trí lñc"}, {Pet:GetDexAptitude(g_tt), "Thân pháp"}}
	end
	local m = 1
	for i = 2, 5 do
		if (t[i][1] or 0) > (t[m][1] or 0) then m = i end
	end
	VH_NguyenDan_TuChat2:SetText("#cfff263Tß ch¤t " .. t[m][2] .. ": #G" .. tostring(t[m][1] or 0))
	if g_D ~= nil then
		local kieu = math.mod(math.floor(g_D[6] / 100), 100)
		if kieu == 11 then
			VH_NguyenDan_Kieu:SetText("#cfff263LoÕi ngoÕi công")
		elseif kieu == 12 then
			VH_NguyenDan_Kieu:SetText("#cfff263LoÕi nµi công")
		elseif kieu == 13 then
			VH_NguyenDan_Kieu:SetText("#cfff263LoÕi t¤n công cân b¢ng")
		end
	end
end

local function VHND_VeKyNang()
	for i = 1, 12 do
		g_KNO[i]:SetActionItem(-1)
		g_KNDau[i]:Hide()
	end
	if g_tt < 0 or (VHND_XEM == nil and not Pet:IsPresent(g_tt)) then return end
	local k = 1
	local nTT = g_tt
	if VHND_XEM ~= nil then nTT = 1000 + g_tt end
	for i = 1, 12 do
		local a = Pet:EnumPetSkill(nTT, i - 1, "petskill")
		if a ~= nil and a:GetID() ~= 0 and g_KNO[k] ~= nil then
			g_KNO[k]:SetActionItem(a:GetID())
			if g_D ~= nil and VHND_Bit(g_D[14], 7 + i - 1) == 1 then g_KNDau[k]:Show() end
			k = k + 1
		end
	end
end

local function VHND_VeHuyet()
	for k = 1, 7 do
		local o = g_O[k]
		o:SetActionItem(-1)
		o:SetToolTip("")
		o:SetPushed(0)
		g_OKhoa[k]:Hide()
		g_OCap[k]:Hide()
		g_OVo[k]:Hide()
		if g_tt >= 0 and g_D ~= nil then
			local s = VHND_O(k)
			if s > 0 then
				local id = math.floor(s / 8)
				local g = math.mod(s, 8)
				VHND_DatIcon(o, VHND_MaVP(id, g), 1)
				if g >= 1 and g <= 5 then
					g_OCap[k]:SetProperty("Image", VHND_ANH_CAP[g])
					g_OCap[k]:Show()
				end
				local t = VHND_T[id]
				if VHND_Bit(g_D[14], k - 1) ~= 1 then
					g_OVo[k]:SetText("#cff4040Vô hi®u")
					g_OVo[k]:Show()
				elseif t ~= nil and t[5] == 0 then
					g_OVo[k]:SetText("#cA0A0A0Chßa có")
					g_OVo[k]:Show()
				end
			elseif VHND_MoO(k) ~= 1 then
				o:SetToolTip("#Y#GNgµ tính#Y, #GLinh tính#Y cüa Trân Thú chßa ðÕt #G" .. VHND_MOHUYET[k] .. "#Y, chßa m· khóa ô Nguyên Ðan.")
				g_OKhoa[k]:Show()
			elseif VHND_XEM ~= nil then
				o:SetToolTip("#YHuy®t v¸ này chßa ð£t Nguyên Ðan.")
			else
				o:SetToolTip(VHND_O_TIP[VHND_LOAIO[k]])
			end
			if k == g_chon then o:SetPushed(1) end
		end
	end
end

local function VHND_VeThuocTinh()
	for i = 1, 6 do
		g_TTTen[i]:SetText(VHND_HQ_TEN[i])
		g_TTTen[i]:SetToolTip(VHND_HQ_TIP[i])
		if g_D ~= nil and g_tt >= 0 then
			g_TTSo[i]:SetText(VHND_PhanTram(g_D[7 + i]) .. " ")
		else
			g_TTSo[i]:SetText("")
		end
	end
end

local function VHND_QuetTui()
	g_tui = {}
	local thu = {{2, 67, 104}, {2, 110, 110}, {1, 19, 66}, {1, 105, 109}, {0, 1, 18}}
	for q = 1, table.getn(thu) do
		local loai = thu[q][1]
		local hien = (g_loc == 1) or (g_loc == 2 and loai == 2) or (g_loc == 3 and loai == 1) or (g_loc == 4 and loai == 0)
		if hien then
			for id = thu[q][2], thu[q][3] do
				for g = 0, 5 do
					local ma = VHND_MaVP(id, g)
					local n = 1
					if g_dogiam == 0 then
						n = PlayerPackage:CountAvailableItemByIDTable(ma)
					elseif g > 0 then
						n = 0
					end
					if n ~= nil and n > 0 then
						table.insert(g_tui, {ma = ma, id = id, g = g, n = n})
					end
				end
			end
		end
	end
end

local function VHND_VeDS()
	if VHND_XEM ~= nil then
		VH_NguyenDan_Phai:Hide()
		return
	end
	VH_NguyenDan_Phai:Show()
	VHND_QuetTui()
	local tong = table.getn(g_tui)
	local so_trang = math.max(1, math.floor((tong + VHND_SO_O - 1) / VHND_SO_O))
	if g_trang > so_trang then g_trang = so_trang end
	if g_trang < 1 then g_trang = 1 end
	VH_NguyenDan_DS_Trang:SetText(g_trang .. "/" .. so_trang)
	for n = 1, VHND_SO_O do
		local it = g_tui[(g_trang - 1) * VHND_SO_O + n]
		g_DSCap[n]:Hide()
		g_DSXam[n]:Hide()
		if it ~= nil then
			VHND_DatIcon(g_DS[n], it.ma, it.n)
			if it.g >= 1 then
				g_DSCap[n]:SetProperty("Image", VHND_ANH_CAP[it.g])
				g_DSCap[n]:Show()
			end
			if g_tt >= 0 and VHND_CoKN(it.id) ~= 1 then g_DSXam[n]:Show() end
		else
			VHND_DatIcon(g_DS[n], -1)
		end
	end
	if g_dogiam == 1 then
		VH_NguyenDan_DS_Rong:SetText("")
		VH_NguyenDan_DoGiam:SetText("Túi Nguyên Ðan")
	else
		VH_NguyenDan_DoGiam:SetText("Ð° Giám")
		if tong == 0 then
			VH_NguyenDan_DS_Rong:SetText("#cA0A0A0Trong túi chßa có Nguyên Ðan loÕi này.")
		else
			VH_NguyenDan_DS_Rong:SetText("")
		end
	end
end


local function VHND_VeNangCap()
	if VHND_XEM ~= nil then return end
	for q = 0, 2 do
		local n = PlayerPackage:CountAvailableItemByIDTable(38007501 + q) or 0
		_G["VH_NguyenDan_NC_Da" .. q .. "_So"]:SetText(tostring(n))
	end
	VH_NguyenDan_NC_Nang:Disable()
	VH_NguyenDan_NC_Ha:Disable()
	VH_NguyenDan_NC_Go:Disable()
	if g_chon < 1 or g_D == nil or g_tt < 0 then
		VH_NguyenDan_NC_Ten:SetText("#cfff263Nh¤p vào huy®t v¸ ðã ð£t Nguyên Ðan · bên trái ð¬ nâng c¤p, hÕ c¤p ho£c l¤y ra.")
		VH_NguyenDan_NC_Can:SetText("")
		return
	end
	local s = VHND_O(g_chon)
	if s <= 0 then
		VH_NguyenDan_NC_Ten:SetText("#cfff263Huy®t v¸ này chßa ð£t Nguyên Ðan.")
		VH_NguyenDan_NC_Can:SetText("")
		return
	end
	local id = math.floor(s / 8)
	local g = math.mod(s, 8)
	local t = VHND_T[id]
	local gmax = math.mod(math.floor(g_D[6] / 10), 10)
	VH_NguyenDan_NC_Ten:SetText("#YNguyên Ðan: " .. t[1] .. " #cfff263(C¤p " .. g .. ", Trân Thú này t¯i ða c¤p " .. gmax .. ")")
	VH_NguyenDan_NC_Go:Enable()
	if g > 0 then VH_NguyenDan_NC_Ha:Enable() end
	if g >= 5 then
		VH_NguyenDan_NC_Can:SetText("#cfff263Nguyên Ðan ðã ðÕt c¤p cao nh¤t.")
		return
	end
	local q = t[2]
	local cl = VHND_MaVP(id, 0)
	local co_da = PlayerPackage:CountAvailableItemByIDTable(38007501 + q) or 0
	local co_cl = PlayerPackage:CountAvailableItemByIDTable(cl) or 0
	local c1 = (co_da >= VHND_NGDT[g + 1]) and "#G" or "#cff0000"
	local c2 = (co_cl >= VHND_CUNGLOAI[g + 1]) and "#G" or "#cff0000"
	VH_NguyenDan_NC_Can:SetText("#cfff263Lên c¤p " .. (g + 1) .. " c¥n: " .. c1 .. VHND_NGDT[g + 1] .. "#cfff263 Ngßng Ðan ThÕch-" .. VHND_TEN_PHAM[q] ..
		" (có " .. co_da .. ") và " .. c2 .. VHND_CUNGLOAI[g + 1] .. "#cfff263 viên " .. t[1] .. " c¤p 0 (có " .. co_cl .. ")")
	if g + 1 <= gmax then VH_NguyenDan_NC_Nang:Enable() end
end

local function VHND_VeTatCa()
	VHND_VeTuChat()
	VHND_VeKyNang()
	VHND_VeHuyet()
	VHND_VeThuocTinh()
	VHND_VeDS()
	VHND_VeNangCap()
end

local function VHND_TimIdx(h, l)
	for i = 0, 9 do
		if Pet:IsPresent(i) then
			local a, b = Pet:GetGUID(i)
			if VHND_Chuan(a) == VHND_Chuan(h) and VHND_Chuan(b) == VHND_Chuan(l) then return i end
		end
	end
	return -1
end

function VH_NguyenDan_OnEvent(event)
	if event == "UI_COMMAND" then
		local cmd = tonumber(arg0)
		if cmd == VHND_UI_MO then
			VHND_XEM = nil
			local chon = nil
			if arg1 ~= nil then chon = tonumber(arg1) end
			if chon ~= nil and chon >= 0 and chon <= 9 and Pet:IsPresent(chon) then g_tt = chon end
			if g_tt < 0 or not Pet:IsPresent(g_tt) then
				g_tt = -1
				for i = 0, 9 do
					if Pet:IsPresent(i) and Pet:GetIsFighting(i) then g_tt = i end
				end
			end
			VHND_HoiMayChu()
		elseif cmd == VHND_UI_DATA then
			local d = {}
			for i = 0, 14 do d[i + 1] = Get_XParam_INT(i) or 0 end
			g_KN = {}
			local s = Get_XParam_STR(0)
			if s ~= nil then
				local j = 0
				for a in string.gfind(s, "(%-?%d+);") do
					g_KN[j] = tonumber(a)
					j = j + 1
				end
			end
			VHND_ML = tonumber(Get_XParam_STR(1)) or 0
			VHND_MLH = VHND_Chuan(d[1])
			VHND_MLL = VHND_Chuan(d[2])
			local cu = g_tt
			if d[15] == 1 then
				local x = VH_XEMTHU
				if x == nil or d[1] ~= x.h or d[2] ~= x.l then
					VHND_Tip("#HKhông tìm th¤y trân thú này cüa ð¯i phß½ng (ð¯i phß½ng ðã c¤t ho£c ð±i trân thú).")
					return
				end
				VHND_XEM = {idx = x.idx}
				pcall(VHND_XemTen, x.idx)
				g_D = d
				g_tt = x.idx
			else
				VHND_XEM = nil
				g_D = d
				if d[1] == 0 and d[2] == 0 then
					g_tt = -1
				else
					g_tt = VHND_TimIdx(d[1], d[2])
				end
			end
			if g_tt ~= cu then g_chon = 0 end
			if not this:IsVisible() then
				VHND_DongKhac()
				local p = Variable:GetVariable("SelfUnionPos")
				if VHND_XEM ~= nil then p = Variable:GetVariable("OtherUnionPos") end
				if p ~= nil then VH_NguyenDan_Frame:SetProperty("UnifiedPosition", p) end
				this:Show()
			end
			VH_NguyenDan_Tab4:SetCheck(1)
			VHND_DSTT()
			VHND_VeTatCa()
			VHND_CapNhatMH()
			VHND_BatNhip()
		end
		return
	end
	if (event == "UPDATE_PET_PAGE" or event == "DELETE_PET") and this:IsVisible() then
		VHND_DSTT()
		VHND_VeTatCa()
		VHND_CapNhatMH()
		return
	end
	if event == "HIDE_ON_SCENE_TRANSED" or event == "PLAYER_LEAVE_WORLD" then
		this:Hide()
	end
end

function VH_NguyenDan_OnChonTT()
	if VHND_XEM ~= nil then return end

	local txt, i = VH_NguyenDan_ChonTT:GetCurrentSelect()
	local moi = -1
	i = tonumber(i)
	if i ~= nil and i >= 0 and i <= 9 and Pet:IsPresent(i) then moi = i end
	if moi < 0 and txt ~= nil then
		for k = 1, table.getn(g_ds) do
			if g_ds[k].s == txt then moi = g_ds[k].i end
		end
	end
	if moi < 0 then return end
	local myLevel = Player:GetData("LEVEL") or 0
	if myLevel < VHND_CAP_NGUOI then
		VHND_Tip("#HChßa ðÕt c¤p 60, không th¬ m· tính nång này.")
		return
	end
	if (Pet:GetLevel(moi) or 0) < VHND_CAP_THU then
		VHND_Tip("#HTrân Thú chßa ðü c¤p 60, không th¬ m· tính nång này.")
		local s = Pet:GetPetList_Appoint(g_tt)
		if g_tt >= 0 and s ~= nil then VH_NguyenDan_ChonTT:SetText(s) end
		return
	end
	if moi ~= g_tt then
		g_tt = moi
		g_chon = 0
		local s = Pet:GetPetList_Appoint(g_tt)
		if s == nil then s = "" end
		VH_NguyenDan_ChonTT:SetText(s)
		VHND_GuiXS("NguyenDan_Mo")
	end
end

function VH_NguyenDan_OnLoc()
	local _, n = VH_NguyenDan_Loc:GetCurrentSelect()
	n = tonumber(n)
	if n == nil or n < 1 or n > 4 or n == g_loc then return end
	g_loc = n
	g_trang = 1
	VHND_VeDS()
end

function VH_NguyenDan_DoGiam_Click()
	if g_dogiam == 1 then g_dogiam = 0 else g_dogiam = 1 end
	g_trang = 1
	VHND_VeDS()
end

function VH_NguyenDan_LatTrang(d)
	g_trang = g_trang + d
	VHND_VeDS()
end


function VH_NguyenDan_DS_Dat(n)
	if VHND_XEM ~= nil then return end
	local it = g_tui[(g_trang - 1) * VHND_SO_O + n]
	if it == nil then return end
	if g_dogiam == 1 then
		VHND_Tip("#HÐ° Giám chï ð¬ xem hi®u quä Nguyên Ðan. B¤m nút Túi Nguyên Ðan ð¬ tr· lÕi.")
		return
	end
	local myLevel = Player:GetData("LEVEL") or 0
	if myLevel < VHND_CAP_NGUOI then
		VHND_Tip("#HChßa ðÕt c¤p 60, không th¬ m· tính nång này.")
		return
	end
	if g_tt < 0 or not Pet:IsPresent(g_tt) then
		VHND_Tip("#HHãy ch÷n 1 Trân Thú.")
		return
	end
	if (Pet:GetLevel(g_tt) or 0) < VHND_CAP_THU then
		VHND_Tip("#HTrân Thú chßa ðü c¤p 60, không th¬ m· tính nång này.")
		return
	end
	if Pet:GetIsFighting(g_tt) then
		VHND_Tip("#HTrân Thú ðang · trÕng thái xu¤t chiªn, không th¬ ð£t vào Nguyên Ðan.")
		return
	end
	VHND_GuiXS("NguyenDan_Dat", it.ma)
end

function VH_NguyenDan_DS_Nhap(n)
	if VHND_XEM ~= nil then return end
	local it = g_tui[(g_trang - 1) * VHND_SO_O + n]
	if it == nil then return end
	if g_dogiam == 0 then VHND_Tip("#HNh¤p chuµt phäi vào Nguyên Ðan ð¬ ð£t vào huy®t v¸ cüa Trân Thú ðang ch÷n.") end
end


function VH_NguyenDan_O_Chon(k)
	g_chon = k
	VHND_VeHuyet()
	VHND_VeNangCap()
end

function VH_NguyenDan_O_Go(k)
	if VHND_XEM ~= nil then return end
	if g_D == nil or VHND_O(k) <= 0 then return end
	if g_tt >= 0 and Pet:GetIsFighting(g_tt) then
		VHND_Tip("#HTrân Thú ðang · trÕng thái xu¤t chiªn, không th¬ l¤y Nguyên Ðan ra.")
		return
	end
	VHND_GuiXS("NguyenDan_Go", k)
end

function VH_NguyenDan_NC_Nang_Click()
	if VHND_XEM ~= nil then return end
	if g_chon < 1 then return end
	if g_tt >= 0 and Pet:GetIsFighting(g_tt) then
		VHND_Tip("#HTrân Thú ðang · trÕng thái xu¤t chiªn, hãy thu h°i r°i m¾i nâng c¤p Nguyên Ðan.")
		return
	end
	VHND_GuiXS("NguyenDan_NangGiai", g_chon)
end

function VH_NguyenDan_NC_Ha_Click()
	if VHND_XEM ~= nil then return end
	if g_chon < 1 then return end
	if g_tt >= 0 and Pet:GetIsFighting(g_tt) then
		VHND_Tip("#HTrân Thú ðang · trÕng thái xu¤t chiªn, hãy thu h°i r°i m¾i hÕ c¤p Nguyên Ðan.")
		return
	end
	VHND_GuiXS("NguyenDan_HaGiai", g_chon)
end

function VH_NguyenDan_NC_Go_Click()
	if VHND_XEM ~= nil then return end
	if g_chon < 1 then return end
	VH_NguyenDan_O_Go(g_chon)
end

function VH_NguyenDan_KN_Nhap(i)
	if VHND_XEM ~= nil then return end
	if g_tt < 0 or not Pet:IsPresent(g_tt) then return end
	local bd = 1
	pcall(function() bd = Pet:GetSkillPassive(g_tt, i - 1) end)
	if bd == 0 then
		VHND_Tip("Kéo kÛ nång này vào ô phím t¡t kÛ nång.")
	end
end

function VH_NguyenDan_TabThu()
	if VHND_XEM ~= nil and VH_XemThu_VeThu ~= nil then
		Variable:SetVariable("OtherUnionPos", VH_NguyenDan_Frame:GetProperty("UnifiedPosition"), 1)
		VH_XemThu_VeThu()
		return
	end
	Variable:SetVariable("SelfUnionPos", VH_NguyenDan_Frame:GetProperty("UnifiedPosition"), 1)
	this:Hide()
	TogglePetPage()
end

function VH_NguyenDan_TabNguThu()
	if VHND_XEM ~= nil and VH_XemThu_VeThu ~= nil then
		Variable:SetVariable("SelfUnionPos", VH_NguyenDan_Frame:GetProperty("UnifiedPosition"), 1)
		VH_XemThu_NguThu()
		return
	end
	Variable:SetVariable("SelfUnionPos", VH_NguyenDan_Frame:GetProperty("UnifiedPosition"), 1)
	this:Hide()
	PushEvent("UI_COMMAND", 201803041)
end

function VH_NguyenDan_TabHuyenLinh()
	if VHND_XEM ~= nil and VH_XemThu_VeThu ~= nil then
		Variable:SetVariable("OtherUnionPos", VH_NguyenDan_Frame:GetProperty("UnifiedPosition"), 1)
		VH_XemThu_Gui(7)
		return
	end

	VH_NguyenDan_Tab3:SetCheck(0)
	Variable:SetVariable("SelfUnionPos", VH_NguyenDan_Frame:GetProperty("UnifiedPosition"), 1)
	this:Hide()
	PushEvent("UI_COMMAND", 201811181, -9)
end

function VH_NguyenDan_Dong()
	this:Hide()
end

function VH_NguyenDan_OnHidden()
	VHND_GoMH()
	VHND_XEM = nil
	g_chon = 0
	g_dogiam = 0
	for k = 1, 7 do g_O[k]:SetActionItem(-1) end
	for n = 1, VHND_SO_O do g_DS[n]:SetActionItem(-1) end
	for i = 1, 12 do g_KNO[i]:SetActionItem(-1) end
	KillTimer("VH_NguyenDan_Nhip()")
end





VHND_XEM = nil
function VHND_XemTen(idx)
	if VHND_XEM == nil then return end
	local s = nil
	pcall(function() s = Pet:Other_GetPetList_Appoint(idx) end)
	if s == nil or s == "" then pcall(function() s = Pet:Other_GetName(idx) end) end
	VHND_XEM.ten = s or ""
	local function lay(ten)
		local v = 0
		pcall(function() v = Pet[ten](Pet, idx) end)
		return tonumber(v) or 0
	end
	VHND_XEM.tc = {{lay("Other_GetStrAptitude"), "Cß¶ng lñc"}, {lay("Other_GetIntAptitude"), "Nµi lñc"}, {lay("Other_GetPFAptitude"), "Th¬ lñc"},
		{lay("Other_GetStaAptitude"), "Trí lñc"}, {lay("Other_GetDexAptitude"), "Thân pháp"}}
end

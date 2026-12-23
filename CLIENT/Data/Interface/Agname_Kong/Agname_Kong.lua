-- TrÕm D¸ch Chuy¬n Tùy Thân (nút "C±ng" · bän ð° nhö). Sinh b·i setup/tele-station-20261206/build.py - ð×ng sØa tay.
-- B¤m nút -> 100010 ClientCall(9996, nhóm, s¯) -> 900003 TransPort (t÷a ðµ n¢m · server).
local g_Frame_UnifiedXPosition;
local g_Frame_UnifiedYPosition;
local g_Tab = 1
local g_Btn = {}
local g_TabBtn = {}
local g_Tabs = {}
g_Tabs[1] = { name="Thành Th¸", desc="Ðßa các hÕ t¾i trÕm d¸ch các thành th¸, môn phái và ti«n trang. Lâu Lan c¥n c¤p #G75#W, Phßþng Minh Tr¤n c¥n c¤p #G85#W.", tip="Nh¡c Nh·: Thúc Hà C± Tr¤n không tång sát khí khi PK, hãy c¦n th§n!", items={
  { "LÕc Dß½ng", "LÕc Dß½ng - Chü D¸ch TrÕm Ngô ÐÑc Xß½ng" },
  { "LÕc Dß½ng 2", "LÕc Dß½ng - CØu Châu Thß½ng Hµi" },
  { "Tô Châu", "Tô Châu - Chü D¸ch TrÕm Lý Th×a Phong" },
  { "Tô Châu 2", "Tô Châu - Thiªt Tßþng Ph¯" },
  { "ÐÕi Lý", "ÐÕi Lý - Chü D¸ch TrÕm Thôi Phùng CØu" },
  { "ÐÕi Lý 2", "ÐÕi Lý - Các sÑ giä tiªp dçn môn phái" },
  { "Lâu Lan", "Lâu Lan - c¥n c¤p 75" },
  { "Bi®n Kinh", "Bi®n Kinh - Chü D¸ch TrÕm Kim Duy®t Lâu" },
  { "Thúc Hà", "Thúc Hà C± Tr¤n - khu vñc PK không tång sát khí" },
  { "Phßþng Minh Tr¤n", "Phßþng Minh Tr¤n - c¥n c¤p 85" },
  { "Ti«n Trang", "Ti«n Trang" },
  { "Thiªu Lâm", "Môn phái Thiªu Lâm" },
  { "Minh Giáo", "Môn phái Minh Giáo" },
  { "Cái Bang", "Môn phái Cái Bang" },
  { "Võ Ðang", "Môn phái Võ Ðang" },
  { "Nga Mi", "Môn phái Nga Mi" },
  { "Tinh Túc", "Môn phái Tinh Túc" },
  { "Thiên Long", "Môn phái Thiên Long" },
  { "Thiên S½n", "Môn phái Thiên S½n" },
  { "Tiêu Dao", "Môn phái Tiêu Dao" },
  { "Mµ Dung", "Môn phái Mµ Dung" },
  { "Ðß¶ng Môn", "Môn phái Ðß¶ng Môn" },
  { "QuÖ C¯c", "Môn phái QuÖ C¯c" },
  { "Ðào Hoa Ðäo", "Môn phái Ðào Hoa Ðäo" },
  { "Tuy®t Tình C¯c", "Môn phái Tuy®t Tình C¯c" },
  { "Ác Nhân C¯c", "Môn phái Ác Nhân C¯c" },
  { "Côn Lôn", "Môn phái Côn Lôn - Côn Lôn Hàn Xuyên" },
} }
g_Tabs[2] = { name="ChÑc Nång", desc="Ðßa các hÕ t¾i ngay trß¾c NPC chÑc nång: ti«n trang, bäo thÕch, th¥n khí, võ h°n, trân thú, bang hµi...", tip="Nh¡c Nh·: T¾i n½i hãy b¤m vào NPC trß¾c m£t ð¬ dùng chÑc nång.", items={
  { "Ti«n Trang LD", "LÕc Dß½ng - VÕn Kim Ti«n Trang (Dß½ng Hy Bình)" },
  { "Ti«n Trang TC", "Tô Châu - Ti«n Trang" },
  { "Ti«n Trang ÐL", "ÐÕi Lý - Ti«n Trang (Vß½ng Dînh)" },
  { "Khäm Bäo ThÕch", "LÕc Dß½ng - Bäo ThÕch Công Tßþng Bành Hoài Ng÷c" },
  { "Chuy¬n Bäo ThÕch", "LÕc Dß½ng - Chuy¬n d¶i bäo thÕch Bäo Th¶i D§t" },
  { "Ðiêu Vån", "LÕc Dß½ng - Ðiêu Vån ÐÕi Sß Trß½ng Hàng Long" },
  { "Ám Khí", "LÕc Dß½ng - Ám Khí ÐÕi Sß Yªn Thanh" },
  { "Kim Sí Linh Vû", "LÕc Dß½ng - Vu Tinh Vû" },
  { "Tr÷ng Lâu", "LÕc Dß½ng - Tr÷ng Lâu tiªn giai / Rút thß·ng / Ð±i thß·ng" },
  { "Th¶i Trang", "LÕc Dß½ng - Vû khí huy­n sÑc Trang Vû Thi" },
  { "Th¦m MÛ", "LÕc Dß½ng - Thþ th¦m mÛ, làm tóc, nhuµm tóc" },
  { "Bang Hµi", "LÕc Dß½ng - Quän lý bang hµi PhÕm Thu¥n Nhân" },
  { "Kªt Bái", "LÕc Dß½ng - Danh xßng kªt bái Tr¥n Phu Chi" },
  { "Ð±i Tên", "LÕc Dß½ng - SÑ giä ð±i tên PhÕm Di Thành" },
  { "Nguy®t Lão", "LÕc Dß½ng - Ðång nh§p kªt hôn" },
  { "Con Cái", "LÕc Dß½ng - Hài TØ Quän Lý Viên" },
  { "Nh§n x2 KN", "LÕc Dß½ng - Nh§n kinh nghi®m x2 Lßu Ki®n Minh" },
  { "Huy«n Vû Ðäo", "LÕc Dß½ng - Ngß¶i v§n chuy¬n Huy«n Vû Ðäo" },
  { "Thí Kiªm", "LÕc Dß½ng - Thí Kiªm Thiên HÕ Chu Bá Hành" },
  { "Tào V§n", "LÕc Dß½ng - Tào V§n SÑ Tri®u Minh Thành" },
  { "Chân Nguyên", "Tô Châu - Chân Nguyên Thiên Sß Trß½ng Sî Nguyên" },
  { "Tinh Thông TB", "Tô Châu - Tinh Thông Trang B¸ Mµ BÕch" },
  { "Luy®n H°n TK", "Tô Châu - Th¥n khí luy®n h°n" },
  { "SØa Trang B¸", "Tô Châu - Thþ sØa trang b¸ cao c¤p Tiªt Phi" },
  { "Chª TÕo", "Tô Châu - Chª tÕo Tông sß Chu Phong" },
  { "Công Ngh®", "Tô Châu - Công Ngh® ÐÕi Sß Tång Tam Tïnh" },
  { "Thú H°n Phø Th¬", "Tô Châu - Vân TÑ Hþp" },
  { "Truy«n Th×a", "Tô Châu - Trân Thú Truy«n Th×a Vân Ð°ng Ð°ng" },
  { "Hàn Ng÷c C¯c", "Tô Châu - Hàn Ng÷c C¯c d¸ch chuy¬n sÑ Lâm Tri«u Hùng" },
  { "Lu§n Kiªm", "Tô Châu - SÑ Giä Hoa S½n Lu§n Kiªm" },
  { "Thanh Sát Khí", "Tô Châu - Thanh tr× sát khí Tuyªt Trúc Liên" },
  { "Võ H°n", "ÐÕi Lý - Võ H°n Vô Nhai TØ" },
  { "Tu Luy®n", "ÐÕi Lý - Täo Ð¸a Th¥n Tång" },
  { "Tu Tiên", "ÐÕi Lý - Tu Tiên Cänh Gi¾i ÐÕi TØu Tª" },
  { "Ð±i Môn Phái", "ÐÕi Lý - Chuy¬n Ð±i Môn Phái A TØ" },
  { "Vô Tñ Phä", "ÐÕi Lý - Quan S½n Häi Tr¥m Minh Lâu" },
  { "Long Vån", "Phßþng Minh Tr¤n - Long Vån Hµi Chª Sß Tiêu ¿ng (c¤p 85)" },
  { "Th¥n Khí", "Phßþng Minh Tr¤n - Th¥n Khí Tông Sß Âu Dã Thanh (c¤p 85)" },
  { "Thái C± Th¥n Khí", "Phßþng Minh Tr¤n - Tiêu Dao TØ (c¤p 85)" },
  { "Võ H°n Tông Sß", "Phßþng Minh Tr¤n - Võ D§t (c¤p 85)" },
  { "Ngû Hành", "Phßþng Minh Tr¤n - Ngû Hành Ph¦m Bäo Giám (c¤p 85)" },
  { "Thiên Tinh Bàn", "Phßþng Minh Tr¤n - Tinh Tr§n / Tinh Thì SÑ Giä (c¤p 85)" },
  { "Vß½ng Quy«n", "Phßþng Minh Tr¤n - Vß½ng Quy«n Hành Giä (c¤p 85)" },
  { "Võ Ý", "Phßþng Minh Tr¤n - Võ Ý Tung Hoành LÕc Hà Phong (c¤p 85)" },
} }
g_Tabs[3] = { name="Phó Bän", desc="Ðßa các hÕ t¾i ngay ch² NPC m· phó bän. Nh¾ l§p ðµi và chu¦n b¸ ð¥y ðü trß¾c khi vào.", tip="Nh¡c Nh·: Phó bän có gi¾i hÕn s¯ l¥n m²i ngày, hãy xem kÛ trß¾c khi nh§n.", items={
  { "Trân Lung KÏ Cuµc", "LÕc Dß½ng - Ngß¶i Tiªp Dçn kÏ cuµc Vß½ng Tích Tân" },
  { "Thüy Lao", "LÕc Dß½ng - LÕc Dß½ng bµ ð¥u Dß½ng Tranh" },
  { "Hàn Bång C¯c", "LÕc Dß½ng - Ác chiªn Hàn Bång C¯c Chu Ðan Th¥n" },
  { "Binh Thánh KÏ Tr§n", "LÕc Dß½ng - Binh Thánh KÏ Tr§n Cao Dß½ng" },
  { "TÑ Tuy®t Trang", "Tô Châu - Quyªt Chiªn TÑ Tuy®t Trang Phan Thanh Thanh" },
  { "Liên Hoàn (Hoa)", "Tô Châu - Nhi®m vø phó bän liên hoàn Hoa Kiªm Vû" },
  { "Liên Hoàn (Ti«n)", "Tô Châu - Nhi®m vø phó bän liên hoàn Ti«n Hoành Vû" },
  { "Thüy Lao Tô Châu", "Tô Châu - Nhi®m vø Thüy lao Hô Diên Báo" },
  { "Thái H° Yªn TØ", "Thái H° - Thüy Quân Giám Quân Lý Cß½ng" },
  { "Thiªu Th¤t S½n", "ÐÕi Lý - Quyªt chiªn Thiªu Th¤t S½n Chu Ðan Th¥n" },
  { "Lang Hoàn Phúc Ð¸a", "ÐÕi Lý - Lang Hoàn Phúc Ð¸a Lý Thanh La" },
  { "Th§p Nh¸ Sát Tinh", "ÐÕi Lý - Th§p Nh¸ Sát Tinh Khô Vinh ÐÕi Sß" },
  { "Phiêu Mi­u Phong", "Lâu Lan - Truy«n T¯ng SÑ Phiêu Mi­u Phong Trình Thanh Sß½ng (c¤p 75)" },
  { "T¥m Bäo Lâu Lan", "Lâu Lan - T¥m Bäo Hi®u Úy Kim CØu Linh (c¤p 75)" },
  { "Vß½ng Lång", "Phßþng Minh Tr¤n - Vß½ng Lång Thü V® Tiêu Lång (c¤p 85)" },
  { "Tam Th¥n Huy­n", "Phßþng Minh Tr¤n - Tª Tñ Tam Th¥n Huy­n Cänh Bích LÕc (c¤p 85)" },
  { "PB Tuy®t Tình C¯c", "Tuy®t Tình C¯c - Ngß¶i truy«n t¯ng phó bän Ðan Anh" },
  { "PB Ðào Hoa Ðäo", "Ðào Hoa Ðäo - Ngß¶i truy«n t¯ng phó bän Ðào Ðào" },
  { "Løc Lâm Kính H°", "Kính H° - Thiên hÕ Løc Lâm Minh Chü T« Sát Vân" },
  { "Ð¤u Trß¶ng", "Thúc Hà C± Tr¤n - Ð¤u Trß¶ng Vß½ng Tiêu" },
  { "Phøng Hoàng Thành", "Thúc Hà C± Tr¤n - Lý Dã" },
  { "Bäo Tàng Ðµng", "Bäo Tàng Ðµng t¥ng 1 - l¯i vào" },
  { "Yªn Vß½ng C± Mµ", "Yªn Vß½ng C± Mµ t¥ng 1 - l¯i vào" },
  { "TL Huy­n Cänh", "Thiên Long Huy­n Cänh - Lâu Lan, Huy­n Cänh Tiªp Dçn SÑ Phù Sinh (c¤p 75)" },
  { "Phøng Hoàng LM", "Phøng Hoàng Lång Mµ - Thúc Hà C± Tr¤n, MÕc Kim Hi®u Úy" },
  { "Trân Thú C¤m Ð¸a", "Tô Châu - Vân Lan Châu" },
} }
g_Tabs[4] = { name="Luy®n C¤p", desc="Ðßa các hÕ vào giæa bãi quái ðông nh¤t cüa m²i bän ð°. Rê chuµt lên nút ð¬ xem c¤p quái.", tip="Nh¡c Nh·: N½i luy®n c¤p nhi«u quái, hãy ki¬m tra máu và thu¯c trß¾c khi ðªn!", items={
  { "Bªn Tàu S½n Ðµng", "C¤p quái 21-26 - Thüy QuÖ" },
  { "Ôn Tuy«n Ðµng", "C¤p quái 26-31 - Xích Cß¾c Dã Nhân" },
  { "Ma Nhai Ðµng", "C¤p quái 32-40 - T¥n Gia TrÕi" },
  { "Kiªm Gia", "C¤p quái 36-41 - Hoang dã kiªm khách" },
  { "Dã Nhân Câu", "C¤p quái 40-46 - Lang Tµc" },
  { "Thäo Li®u Trß¶ng", "C¤p quái 46-50 - T¥n Gia TrÕi Th± Phï" },
  { "Hoàng Long Ðµng", "C¤p quái 51-56 - S½n Vi®n" },
  { "Võ Di", "C¤p quái 54 - Thâm C¯c BÕch Viên" },
  { "Thiên Khanh Ðµng", "C¤p quái 56-60 - Hoa Cß½ng ThÕch Sß" },
  { "Thanh Nguyên Ðµng", "C¤p quái 60 - C¦m Y Kh¤t Cái" },
  { "T¥n Hoàng ÐC 1", "T¥n Hoàng Ð¸a Cung t¥ng 1 - c¤p quái 65-72" },
  { "Mai Lînh", "C¤p quái 68 - B¢ng Dân" },
  { "T¥n Hoàng ÐC 2", "T¥n Hoàng Ð¸a Cung t¥ng 2 - c¤p quái 71-77" },
  { "Ng÷c Khê", "C¤p quái 73 - Vân Mçu ThÕch Nhân" },
  { "T¥n Hoàng ÐC 3", "T¥n Hoàng Ð¸a Cung t¥ng 3 - c¤p quái 76-82" },
  { "Tiên Vß½ng Ph¥n", "C¤p quái 76-81 - Hµ Mµ Mãng Cái" },
  { "Liêu Tây", "C¤p quái 80 - BÕch Lang" },
  { "Häi T£c Ðµng", "C¤p quái 81-85 - NgÕc Ngß Bang" },
  { "Nam Vñc", "C¤p quái 83 - ThÕch Lão Nhân" },
  { "Nam Chiêu", "C¤p quái 86 - Ð¢ng Giáp T£c" },
  { "Trß¶ng BÕch S½n", "C¤p quái 88-89 - Tuyªt Nhân" },
  { "Höa Di®m S½n", "C¤p quái 91-95 - Hoang Nguyên Yªt" },
  { "Höa Di®m C¯c", "C¤p quái 91-95 - B¡c Phß½ng ÐÕo T£c (x3 EXP)" },
  { "QuÏnh Châu", "C¤p quái 93 - Nam Vñc ÐÕo Th¥n" },
  { "Lâm Häi Khê C¯c", "C¤p quái 94-95 - Hµ Tñ Võ Tång / La Hán (x3 EXP)" },
  { "Thông Thiên ÐC", "Thông Thiên Tháp - Ð¸a Cung - c¤p quái 94-96 (x3 EXP)" },
  { "Thông Thiên T1", "Thông Thiên Tháp - T¥ng 1 - c¤p quái 97-99 (x3 EXP)" },
  { "Cao Xß½ng", "C¤p quái 95-100 - Tây Vñc Kiªp Phï" },
  { "Cao Xß½ng Mê Cung", "C¤p quái 95-100 - Khô Lâu Binh (x3 EXP)" },
  { "Thông Thiên T2", "Thông Thiên Tháp - T¥ng 2 - c¤p quái 100-102 (x3 EXP)" },
  { "Miêu Cß½ng", "C¤p quái 100-101 - Chi¬u TrÕch NgÕc Ngß" },
  { "Tuyªt Lang H°", "C¤p quái 101-105 - Tuyªt S½n Mãng Cái" },
  { "Tháp Lý Mµc", "C¤p quái 101-105 - Sa MÕc Dã Nhân" },
  { "Tháp Kh¡c LMC", "Tháp Kh¡c LÕp Mã Can - c¤p quái 101-105" },
  { "Tát Mã Nhî Hãn", "C¤p quái 101-105 - Höa Di®m Võ Sî" },
  { "Thánh Höa Cung", "C¤p quái 101-105 - Höa Tinh Linh" },
  { "Hoàng Long Phü", "C¤p quái 104-105 - Tr÷ng Giáp Mãng Cái" },
  { "Thông Thiên T3", "Thông Thiên Tháp - T¥ng 3 - c¤p quái 104-106 (x3 EXP)" },
  { "ÐÕi Uy¬n", "C¤p quái 105-110 - Liêu Qu¯c Chiªn Sî" },
  { "Hãn Huyªt Lînh", "C¤p quái 106-110 - Tu¥n Mã Sß" },
  { "Huy«n Häi", "C¤p quái 109-110 - Thâm Häi „u Sa / Huy«n Quy (x3 EXP)" },
  { "Thüy Kính H°", "Quái theo c¤p ngß¶i ch½i" },
  { "Ðào Hoa Nguyên", "Quái theo c¤p ngß¶i ch½i" },
  { "T¥n Hoàng ÐC 4", "T¥n Hoàng Ð¸a Cung t¥ng 4 - quái theo c¤p ngß¶i ch½i" },
  { "Côn Lôn Phúc Ð¸a", "Quái theo c¤p ngß¶i ch½i (x3 EXP)" },
  { "Ngân Ngai Tuyªt", "Quái theo c¤p ngß¶i ch½i" },
  { "Diêm H°", "Quái theo c¤p ngß¶i ch½i" },
} }
g_Tabs[5] = { name="BOSS", desc="Ðßa các hÕ t¾i ch² BOSS xu¤t hi®n. BOSS có th¶i gian h°i sinh, có th¬ ðã b¸ ngß¶i khác ðánh.", tip="Nh¡c Nh·: BOSS r¤t mÕnh, nên l§p ðµi trß¾c khi khiêu chiªn!", items={
  { "QuÖ Kiªm", "Yªn Vß½ng C± Mµ t¥ng 1 (108,91) - h°i 60 phút" },
  { "Nham Ma", "Yªn Vß½ng C± Mµ t¥ng 2 (110,33) - h°i 90 phút" },
  { "Tri Thù Vß½ng", "Yªn Vß½ng C± Mµ t¥ng 3 - Ðµc Ty / Tri«n T½ Tri Thù Vß½ng" },
  { "Th§p Tam Nß½ng", "Yªn Vß½ng C± Mµ t¥ng 4 (53,37)" },
  { "Phøc Ð¸a Ma", "Yªn Vß½ng C± Mµ t¥ng 5 (105,39)" },
  { "BÕch Ðª", "Yªn Vß½ng C± Mµ t¥ng 6 - BÕch Ðª / BÕch Ðª Âm Änh" },
  { "Minh Tß¾ng", "Yªn Vß½ng C± Mµ t¥ng 7 (102,85)" },
  { "Huyªt †m Cu°ng Ðao", "Yªn Vß½ng C± Mµ t¥ng 8 (92,17)" },
  { "Xích Tiêu", "Yªn Vß½ng C± Mµ t¥ng 9 - Xích Tiêu / Xích Tiêu Höa H°n" },
  { "Hµ Bäo Th¥n Thú 1", "Bäo Tàng Ðµng t¥ng 1 (33,228)" },
  { "Hµ Bäo Th¥n Thú 2", "Bäo Tàng Ðµng t¥ng 2 (42,198)" },
  { "Hµ Bäo Th¥n Thú 3", "Bäo Tàng Ðµng t¥ng 3 (206,49)" },
  { "Hµ Bäo Th¥n Thú 4", "Bäo Tàng Ðµng t¥ng 4 (235,165)" },
  { "Mµc Dûng Bá", "Bäo Tàng Ðµng t¥ng 5 (128,26)" },
  { "U C¤m Thü V®", "T¥n Hoàng Ð¸a Cung t¥ng 1 (57,208)" },
  { "U Linh Tª Tñ", "T¥n Hoàng Ð¸a Cung t¥ng 2 (169,156)" },
  { "T¥n Hoàng Phách", "T¥n Hoàng Ð¸a Cung t¥ng 3 (131,85)" },
  { "Ðª H§u", "T¥n Hoàng Ð¸a Cung t¥ng 4 (77,204)" },
  { "T¥n Bá Chiêu", "NhÕn Nam S½n Ðµng (85,40)" },
  { "Tiêu Thiên Ngû", "NhÕn B¡c S½n Ðµng (85,40)" },
  { "Vß½ng Trñc", "Tây H° S½n Ðµng (85,40)" },
  { "Tát LÕp Phu", "Thß½ng S½n S½n Ðµng (85,40)" },
  { "Công H°n Änh Tßþng", "Ma Nhai Ðµng (216,176) - h°i 3 gi¶" },
  { "Tung S½n Thú Vß½ng", "Tung S½n (54,183)" },
  { "Sa MÕc Thú Vß½ng", "Ðôn Hoàng (72,142)" },
  { "Xí Nga Vß½ng", "Ngân Ngai Tuyªt Nguyên (84,38)" },
  { "Linh Kiªm Sî", "Côn Lôn S½n (84,38)" },
  { "Chu Cáp Vß½ng", "Huy«n Vû Ðäo - Mãng C± Chu Cáp Vß½ng (181,39) - h°i 3 gi¶" },
  { "Bái Höa Tª Tß", "Thánh Höa Cung (71,54)" },
  { "Thüy T£c Kính H°", "Kính H° - H²n Giang Long / Xu¤t Ðµng Giao / Phiên Giang Th¥n" },
  { "Sß½ng Änh", "Thúc Hà C± Tr¤n - Thü v® Tr÷ng Lâu Sß½ng Änh" },
  { "Ðª Thích Thiên", "Thông Thiên Tháp - Ðïnh Tháp (255,244) - cùng 4 Vß½ng t¥ng dß¾i" },
} }
g_Tabs[6] = { name="Dã NgoÕi", desc="Ðßa các hÕ t¾i cØa vào các bän ð° dã ngoÕi.", tip="Nh¡c Nh·: Dã NgoÕi Nguy Hi¬m, Hãy C¦n Th§n Khi Ðªn!", items={
  { "Tung S½n", "Tung S½n" },
  { "Thái H°", "Thái H°" },
  { "Kính H°", "Kính H°" },
  { "Vô Lßþng S½n", "Vô Lßþng S½n" },
  { "Kiªm Các", "Kiªm Các" },
  { "Ðôn Hoàng", "Ðôn Hoàng" },
  { "NhÕn Nam", "NhÕn Nam" },
  { "NhÕn B¡c", "NhÕn B¡c" },
  { "Thäo Nguyên", "Thäo Nguyên" },
  { "Liêu Tây", "Liêu Tây" },
  { "Trß¶ng BÕch S½n", "Trß¶ng BÕch S½n" },
  { "Hoàng Long Phü", "Hoàng Long Phü" },
  { "Nhî Häi", "Nhî Häi" },
  { "Thß½ng S½n", "Thß½ng S½n" },
  { "ThÕch Lâm", "ThÕch Lâm" },
  { "Ng÷c Khê", "Ng÷c Khê" },
  { "Nam Chiêu", "Nam Chiêu" },
  { "Miêu Cß½ng", "Miêu Cß½ng" },
  { "Tây H°", "Tây H°" },
  { "Long Tuy«n", "Long Tuy«n" },
  { "Võ Di", "Võ Di" },
  { "Mai Lînh", "Mai Lînh" },
  { "Nam Vñc", "Nam Vñc" },
  { "QuÏnh Châu", "QuÏnh Châu" },
  { "Huy«n Vû Ðäo", "Huy«n Vû Ðäo" },
  { "Thánh Thú S½n", "Thánh Thú S½n" },
  { "Ngân Ngai Tuyªt", "Ngân Ngai Tuyªt" },
  { "Côn Lôn S½n", "Côn Lôn S½n" },
  { "Côn Lôn Phúc Ð¸a", "Côn Lôn Phúc Ð¸a" },
  { "Diêm H°", "Diêm H°" },
  { "Thanh Nguyên", "Thanh Nguyên" },
  { "Höa Di®m S½n", "Höa Di®m S½n" },
  { "Cao Xß½ng", "Cao Xß½ng" },
  { "Tháp Lý Mµc", "Tháp Lý Mµc" },
  { "ÐÕi Uy¬n", "ÐÕi Uy¬n" },
  { "BÕch Sa Diêm Khanh", "BÕch Sa Diêm Khanh" },
  { "Lâm Häi Khê C¯c", "Lâm Häi Khê C¯c" },
  { "MÕc Nam", "MÕc Nam" },
  { "Vong Xuyên Hoa Häi", "Vong Xuyên Hoa Häi" },
  { "Thiên KÏ Nam Hoài", "Thiên KÏ Nam Hoài" },
  { "Thüy Nguy®t Ðµng", "Thüy Nguy®t Ðµng" },
  { "Huy«n Häi", "Huy«n Häi" },
  { "ÐÕi Côn Di Hài", "ÐÕi Côn Di Hài" },
  { "Thông Thiên Tháp", "Thông Thiên Tháp - Ð¸a Cung, c±ng lên các t¥ng" },
} }

function Agname_Kong_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("ADJEST_UI_POS");
	this:RegisterEvent("PLAYER_LEAVE_WORLD");
end

function Agname_Kong_OnLoad()
	g_Btn[1] = Agname_Kong_goto1
	g_Btn[2] = Agname_Kong_goto2
	g_Btn[3] = Agname_Kong_goto3
	g_Btn[4] = Agname_Kong_goto4
	g_Btn[5] = Agname_Kong_goto5
	g_Btn[6] = Agname_Kong_goto6
	g_Btn[7] = Agname_Kong_goto7
	g_Btn[8] = Agname_Kong_goto8
	g_Btn[9] = Agname_Kong_goto9
	g_Btn[10] = Agname_Kong_goto10
	g_Btn[11] = Agname_Kong_goto11
	g_Btn[12] = Agname_Kong_goto12
	g_Btn[13] = Agname_Kong_goto13
	g_Btn[14] = Agname_Kong_goto14
	g_Btn[15] = Agname_Kong_goto15
	g_Btn[16] = Agname_Kong_goto16
	g_Btn[17] = Agname_Kong_goto17
	g_Btn[18] = Agname_Kong_goto18
	g_Btn[19] = Agname_Kong_goto19
	g_Btn[20] = Agname_Kong_goto20
	g_Btn[21] = Agname_Kong_goto21
	g_Btn[22] = Agname_Kong_goto22
	g_Btn[23] = Agname_Kong_goto23
	g_Btn[24] = Agname_Kong_goto24
	g_Btn[25] = Agname_Kong_goto25
	g_Btn[26] = Agname_Kong_goto26
	g_Btn[27] = Agname_Kong_goto27
	g_Btn[28] = Agname_Kong_goto28
	g_Btn[29] = Agname_Kong_goto29
	g_Btn[30] = Agname_Kong_goto30
	g_Btn[31] = Agname_Kong_goto31
	g_Btn[32] = Agname_Kong_goto32
	g_Btn[33] = Agname_Kong_goto33
	g_Btn[34] = Agname_Kong_goto34
	g_Btn[35] = Agname_Kong_goto35
	g_Btn[36] = Agname_Kong_goto36
	g_Btn[37] = Agname_Kong_goto37
	g_Btn[38] = Agname_Kong_goto38
	g_Btn[39] = Agname_Kong_goto39
	g_Btn[40] = Agname_Kong_goto40
	g_Btn[41] = Agname_Kong_goto41
	g_Btn[42] = Agname_Kong_goto42
	g_Btn[43] = Agname_Kong_goto43
	g_Btn[44] = Agname_Kong_goto44
	g_Btn[45] = Agname_Kong_goto45
	g_Btn[46] = Agname_Kong_goto46
	g_Btn[47] = Agname_Kong_goto47
	g_Btn[48] = Agname_Kong_goto48
	g_Btn[49] = Agname_Kong_goto49
	g_Btn[50] = Agname_Kong_goto50
	g_Btn[51] = Agname_Kong_goto51
	g_Btn[52] = Agname_Kong_goto52
	g_Btn[53] = Agname_Kong_goto53
	g_Btn[54] = Agname_Kong_goto54
	g_Btn[55] = Agname_Kong_goto55
	g_Btn[56] = Agname_Kong_goto56
	g_Btn[57] = Agname_Kong_goto57
	g_Btn[58] = Agname_Kong_goto58
	g_Btn[59] = Agname_Kong_goto59
	g_Btn[60] = Agname_Kong_goto60
	g_TabBtn[1] = Agname_Kong_Tab1
	g_TabBtn[2] = Agname_Kong_Tab2
	g_TabBtn[3] = Agname_Kong_Tab3
	g_TabBtn[4] = Agname_Kong_Tab4
	g_TabBtn[5] = Agname_Kong_Tab5
	g_TabBtn[6] = Agname_Kong_Tab6
	g_Frame_UnifiedXPosition = Agname_Kong_Frame:GetProperty("UnifiedXPosition");
	g_Frame_UnifiedYPosition = Agname_Kong_Frame:GetProperty("UnifiedYPosition");
end

function Agname_Kong_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 20170503) then
		this:Show()
		Agname_Kong_Clickea(g_Tab)
	elseif (event == "PLAYER_LEAVE_WORLD") then
		this:Hide()
	elseif (event == "ADJEST_UI_POS") then
		Agname_Kong_ResetPos()
	end
end

function Agname_Kong_Close()
	this:Hide()
end

function Agname_Kong_ResetPos()
	Agname_Kong_Frame:SetProperty("UnifiedXPosition", g_Frame_UnifiedXPosition);
	Agname_Kong_Frame:SetProperty("UnifiedYPosition", g_Frame_UnifiedYPosition);
end

-- ch÷n nhóm (tab bên trái)
function Agname_Kong_Clickea(index)
	local t = g_Tabs[index]
	if t == nil then
		return
	end
	g_Tab = index
	for i = 1, table.getn(g_TabBtn) do
		if i == index then
			g_TabBtn[i]:SetText("#Y" .. g_Tabs[i].name)
		else
			g_TabBtn[i]:SetText("#W" .. g_Tabs[i].name)
		end
	end
	Agname_Kong_Desc:SetText("#W    " .. t.desc)
	Agname_Kong_Tip:SetText("#Y" .. t.tip)
	for i = 1, table.getn(g_Btn) do
		local it = t.items[i]
		if it ~= nil then
			g_Btn[i]:SetText(it[1])
			g_Btn[i]:SetToolTip(it[2])
			g_Btn[i]:Show()
		else
			g_Btn[i]:Hide()
		end
	end
end

-- b¤m ði¬m ðªn
function Agname_Kong_Clicked(index)
	local t = g_Tabs[g_Tab]
	if t == nil or t.items[index] == nil then
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ClientCall");
		Set_XSCRIPT_ScriptID(100010);
		Set_XSCRIPT_Parameter(0, 9996);
		Set_XSCRIPT_Parameter(1, g_Tab);
		Set_XSCRIPT_Parameter(2, index);
		Set_XSCRIPT_ParamCount(3);
	Send_XSCRIPT()
	this:Hide()
end

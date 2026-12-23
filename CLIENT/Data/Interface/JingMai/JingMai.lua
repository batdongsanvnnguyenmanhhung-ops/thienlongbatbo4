-- kinh mÕch h® th¯ng
-- Tiêu Dao TØ  FOR XYJ
-- NPC
-- QQ 857904341
--**********************************
local XUEWEI_LIST = {}
local XUEWEI_LIST_NAN = {}

local XUEWEI_ANIMATE = {}
local XUEWEI_ANIMATE_NAN = {}
local XUEWEI_MASK = {}

--ðánh thßþng bí pháp ðµng bÑc tranh
local XUEWEI_ANIMATE_ENHANSE = {}
local XUEWEI_ANIMATE_NAN_ENHANSE = {}
local XUEWEI_MASK_MAN = {}
local XUEWEI_SELECT = -1; --??????

--vai di­n tính
local g_SEX = 0
local g_IsLearnSkill = 0;

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_XueWei_Frame_UnifiedXPosition;
local g_XueWei_Frame_UnifiedYPosition;

--huy®t v¸ không có bí pháp khi ð° tiêu (nhßng kích hoÕt)
local g_XueWei_Image_NoMifa_wm =  "set:JingMaiUI image:JingMai_Anniu_Jihuo"
local g_XueWei_Image_NoMifa_Select_wm =  "set:JingMaiUI image:JingMai_Anniu_Jihuo1" --??
--huy®t v¸ không có bí pháp khi ð° tiêu (không kích hoÕt)
local g_XueWei_Image_NoActive_wm = "set:JingMaiUI image:JingMai_Anniu_Weijihuo"
local g_XueWei_Image_NoActive_Select_wm = "set:JingMaiUI image:JingMai_Anniu_Weijihuo1"--??
--huy®t v¸ có bí pháp ð¯i Ñng ð° tiêu
local g_XueWei_Image_Set_wm = {
                              [0] = "set:JingMaiUI image:JingMai_Anniu_Huang",--??
							  [1] = "set:JingMaiUI image:JingMai_Anniu_Huang",--??
							  [2] = "set:JingMaiUI image:JingMai_Anniu_Lan",--??
							  [3] = "set:JingMaiUI image:JingMai_Anniu_Lan",--??
							  [4] = "set:JingMaiUI image:JingMai_Anniu_Hong",--??
							  [5] = "set:JingMaiUI image:JingMai_Anniu_Lv",--??
							  [6] = "set:JingMaiUI image:JingMai_Anniu_Lv",--??
}
SkillJinJie = {
	[801] = {"Phøc H± Quy«n ·Phát Kình","Phøc H± Quy«n-Phát Kình C¤p 1","Phøc H± Quy«n ·Phát Kình C¤p 2","Phøc H± Quy«n ·Phát Kình C¤p 3","Phøc H± Quy«n ·Phát Kình C¤p 4","Tång h® ngoÕi công #GPhøc H± Quy«n#W.#rBí Pháp tång h® ngoÕi công #GPhøc H± Quy«n#W, Hi®u quä ch¸u änh hß·ng cüa #Gðánh giá tiªn c¤p#W.","set:FightSkillShaoLin1 image:FightSkillShaoLin1_1",0},
	[802] = {"ÐÕi Lñc Kim Cß½ng Chß·ng ·Phø","ÐÕi Lñc Kim Cang Chß·ng Phø C¤p 1","ÐÕi Lñc Kim Cß½ng Chß·ng ·Phø C¤p 2","ÐÕi Lñc Kim Cß½ng Chß·ng ·Phø C¤p 3","ÐÕi Lñc Kim Cß½ng Chß·ng ·Phø C¤p 4","Tång Huy«n công do #GÐÕi Lñc Kim Cang Chß·ng#W cµng thêm.#rBí pháp tång Huy«n công do #GÐÕi Lñc Kim Cang Chß·ng#Wcµng thêm, hi®u quä ch¸u änh hß·ng cüa #Gði¬m tiªn c¤p#W.","set:FightSkillShaoLin1 image:FightSkillShaoLin1_3",0},
	[803] = {"L­ Kính Nhß Lai ·Thiên Canh","L­ Kính Nhß Lai Thiên Canh C¤p 1","L­ Kính Nhß Lai ·Thiên Canh C¤p 2","L­ Kính Nhß Lai ·Thiên Canh C¤p 3","L­ Kính Nhß Lai ·Thiên Canh C¤p 4","Tång sát thß½ng phän ðòn #GL­ Kính Nhß Lai#W.#rBí pháp tång sát thß½ng phän ðòn #GL­ Kính Nhß Lai#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillShaoLin1 image:FightSkillShaoLin1_9",0},
	[804] = {"Kim Cß½ng Phøc Ma Khuyên ·Chï","Kim Cang Phøc Ma Khuyên Chï C¤p 1","Kim Cß½ng Phøc Ma Khuyên ·Chï C¤p 2","Kim Cß½ng Phøc Ma Khuyên ·Chï C¤p 3","Kim Cß½ng Phøc Ma Khuyên ·Chï C¤p 4","Tång th¶i gian Ð¸nh Thân cüa #GKim Cang Phøc Ma Khuyên#W.#rBí pháp tång th¶i gian Ð¸nh Thân #GKim Cang Phøc Ma Khuyên#W, Hi®u quä ch¸u änh hß·ng cüa #Gði¬m tiªn c¤p#W.","set:FightSkillShaoLin1 image:FightSkillShaoLin1_2",0},
	[805] = {"Nh¤t Phách Lßþng Tän ·Ph÷c ThuÖ","Nh¤t Phách LßÞng Tán Ph÷c Thüy C¤p 1","Nh¤t Phách Lßþng Tän ·Ph÷c ThuÖ C¤p 2","Nh¤t Phách Lßþng Tän ·Ph÷c ThuÖ C¤p 3","Nh¤t Phách Lßþng Tän ·Ph÷c ThuÖ C¤p 4","Tång tï l® giäm t¯c cüa #GNh¤t Phách LßÞng Tán#Wlên.#rBí Pháp tång tï l® giäm t¯c cüa #GNh¤t Phách LßÞng Tán#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillShaoLin1 image:FightSkillShaoLin1_15",0},
	[806] = {"ÐÕi Lñc Kim Cß½ng Chß·ng ·biªt","ÐÕi Lñc Kim Cang Chß·ng Tri C¤p 1","ÐÕi Lñc Kim Cß½ng Chß·ng ·biªt C¤p 2","ÐÕi Lñc Kim Cß½ng Chß·ng ·biªt C¤p 3","ÐÕi Lñc Kim Cß½ng Chß·ng ·biªt C¤p 4","Giäm sát thß½ng Huy«n công do #GÐÕi Lñc Kim Cang Chß·ng#W tång thêm.#rBí Pháp giäm sát thß½ng Huy«n Công do #GÐÕi Lñc Kim Cang Chß·ng#W tång thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillShaoLin1 image:FightSkillShaoLin1_3",0},
	[807] = {"L­ Kính Nhß Lai ·T§t Thi¬m","L­ Kính Nhß Lai T§t Thi¬m C¤p 1","L­ Kính Nhß Lai ·T§t Thi¬m C¤p 2","L­ Kính Nhß Lai ·T§t Thi¬m C¤p 3","L­ Kính Nhß Lai ·T§t Thi¬m C¤p 4","Giäm toàn sát thß½ng phän ðòn #GL­ Kính Nhß Lai#W.#rBí Pháp giäm sát thß½ng phän ðòn #GL­ Kính Nhß Lai#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillShaoLin1 image:FightSkillShaoLin1_9",0},
	[808] = {"Kim Cß½ng Phøc Ma Khuyên ·t§t","Kim Cang Phøc Ma Khuyên T§t C¤p 1","Kim Cß½ng Phøc Ma Khuyên ·t§t C¤p 2","Kim Cß½ng Phøc Ma Khuyên ·t§t C¤p 3","Kim Cß½ng Phøc Ma Khuyên ·t§t C¤p 4","Giäm th¶i gian ð¸nh thân cüa #GKim Cang Phøc Ma Khuyên#W.#rBí Pháp giúp giäm th¶i gian ð¸nh thân do #GKim Cang Phøc Ma Khuyên#W, Hi®u quä ch¸u änh hß·ng cüa #Gði¬m tiªn c¤p#W.","set:FightSkillShaoLin1 image:FightSkillShaoLin1_2",0},
	[809] = {"Nh¤t Phách Lßþng Tän ·cß½ng quyªt","Nh¤t Phách LßÞng Tán Phong Hành C¤p 1","Nh¤t Phách Lßþng Tän ·cß½ng quyªt C¤p 2","Nh¤t Phách Lßþng Tän ·cß½ng quyªt C¤p 3","Nh¤t Phách Lßþng Tän ·cß½ng quyªt C¤p 4","Giäm tï l® giäm t¯c do #GNh¤t Phách LßÞng Tán#W.#rBí Pháp giäm tï l® giäm t¯c do #GNh¤t Phách LßÞng Tán#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillShaoLin1 image:FightSkillShaoLin1_15",0},
	
	[810] = {"Thôi Tâm Chß·ng ·Phát Kình","Thôi Tâm Chß·ng-Phát Kình C¤p 1","Thôi Tâm Chß·ng ·Phát Kình C¤p 2","Thôi Tâm Chß·ng ·Phát Kình C¤p 3","Thôi Tâm Chß·ng ·Phát Kình C¤p 4","Tång ngoÕi công #GThôi Tâm Chß·ng#W.#rBí Pháp tång ngoÕi công #GThôi Tâm Chß·ng#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMingJiao image:FightSkillMingJiao_1",1},
	[811] = {"Viêm Long Vô Song ·Phø","Viêm Long Vô Song Phø C¤p 1","Viêm Long Vô Song ·Phø C¤p 2","Viêm Long Vô Song ·Phø C¤p 3","Viêm Long Vô Song ·Phø C¤p 4","Gia tång #GViêm Long Vô Song #Wphø gia Hoä Công thß½ng t±n. #rGia tång #GViêm Long Vô Song #Wphø gia Hoä Công thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillMingJiao image:FightSkillMingJiao_3",1},
	[812] = {"Hoä Thiêu Xích Bích ·Phø","Höa Thiêu Xích Bích Phø C¤p 1","Hoä Thiêu Xích Bích ·Phø C¤p 2","Hoä Thiêu Xích Bích ·Phø C¤p 3","Hoä Thiêu Xích Bích ·Phø C¤p 4","Gia tång #GHoä Thiêu Xích Bích #WkÛ nång phø gia Chß¾c Thiêu thß½ng t±n. #rGia tång #GHoä Thiêu Xích Bích #WkÛ nång phø gia Chß¾c Thiêu thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillMingJiao image:FightSkillMingJiao_15",1},
	[813] = {"Quy Hoa Ði¬m Huy®t Thü ·Toä","QuÏ Hoa Ði¬m Huy®t Thü Töa C¤p 1","Quy Hoa Ði¬m Huy®t Thü ·Toä C¤p 2","Quy Hoa Ði¬m Huy®t Thü ·Toä C¤p 3","Quy Hoa Ði¬m Huy®t Thü ·Toä C¤p 4","Gia tång #GQuy Hoa Ði¬m Huy®t Thü #WPhong Huy®t th¶i gian. #rGia tång #GQuy Hoa Ði¬m Huy®t Thü #WPhong Huy®t th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillMingJiao image:FightSkillMingJiao_5",1},
	[814] = {"Phong Hoä Liên Thành ·ðµn thu§t","Phong Höa Liên Thành Ðµn Thu§t C¤p 1","Phong Hoä Liên Thành ·ðµn thu§t C¤p 2","Phong Hoä Liên Thành ·ðµn thu§t C¤p 3","Phong Hoä Liên Thành ·ðµn thu§t C¤p 4","Tång th¶i gian choáng do #GPhong Höa Liên Thành#W, Và giäm th¶i gian ch¶ cüa kÛ nång.#rBí Pháp tång th¶i gian choáng #GPhong Höa Liên Thành#W, Và giäm th¶i gian ch¶ cüa kÛ nång, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMingJiao1 image:FightSkillMingJiao1_8",1},
	[815] = {"Viêm Long Vô Song ·biªt","Viêm Long Vô Song Tri C¤p 1","Viêm Long Vô Song ·biªt C¤p 2","Viêm Long Vô Song ·biªt C¤p 3","Viêm Long Vô Song ·biªt C¤p 4","Giäm b¸ sát thß½ng höa công do #GViêm Long Vô Song#W cµng thêm.#rBí Pháp giäm sát thß½ng höa công #GViêm Long Vô Song#Wcµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMingJiao image:FightSkillMingJiao_3",1},
	[816] = {"Hoä Thiêu Xích Bích ·biªt","Höa Thiêu Xích Bích Tri C¤p 1","Hoä Thiêu Xích Bích ·biªt C¤p 2","Hoä Thiêu Xích Bích ·biªt C¤p 3","Hoä Thiêu Xích Bích ·biªt C¤p 4","Giäm sát thß½ng höa công do #GHöa Thiêu Xích Bích#Wcµng thêm.#rBí Pháp giäm sát thß½ng höa công #GHöa Thiêu Xích Bích#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMingJiao image:FightSkillMingJiao_15",1},
	[817] = {"Quy Hoa Ði¬m Huy®t Thü ·giäi","QuÏ Hoa Ði¬m Huy®t Thü Giäi C¤p 1","Quy Hoa Ði¬m Huy®t Thü ·giäi C¤p 2","Quy Hoa Ði¬m Huy®t Thü ·giäi C¤p 3","Quy Hoa Ði¬m Huy®t Thü ·giäi C¤p 4","Giäm th¶i gian b¸ #GQuÏ Hoa Ði¬m Huy®t Thü#W ði¬m huy®t.#rBí Pháp giäm th¶i gian b¸ #GQuÏ Hoa Ði¬m Huy®t Thü#W ði¬m huy®t, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMingJiao image:FightSkillMingJiao_5",1},
	[818] = {"Phong Hoä Liên Thành ·m¾i v×a thân","Phong Höa Liên Thành Cß½ng Thân C¤p 1","Phong Hoä Liên Thành ·m¾i v×a thân C¤p 2","Phong Hoä Liên Thành ·m¾i v×a thân C¤p 3","Phong Hoä Liên Thành ·m¾i v×a thân C¤p 4","Giäm th¶i gian b¸ choáng #GPhong Höa Liên Thành#W.#rBí Pháp giäm th¶i gian choáng do #GPhong Höa Liên Thành#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMingJiao1 image:FightSkillMingJiao1_8",1},
	[819] = {"Nµ Hoä Liên Träm ·Tuy®t Sát","Nµ Höa Liên Träm Tuy®t Sát C¤p 1","Nµ Hoä Liên Träm ·Tuy®t Sát C¤p 2","Nµ Hoä Liên Träm ·Tuy®t Sát C¤p 3","Nµ Hoä Liên Träm ·Tuy®t Sát C¤p 4","Tång s¯ ðao cüa #GNµ Höa Liên Träm#W.#rBí Pháp tång s¯ ðao #GNµ Höa Liên Träm#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMingJiao1 image:FightSkillMingJiao1_9",1},
	
	[820] = {"Bàn Long Kích ·Phát Kình","Bàn Long Kích-Phát Kình C¤p 1","Bàn Long Kích ·Phát Kình C¤p 2","Bàn Long Kích ·Phát Kình C¤p 3","Bàn Long Kích ·Phát Kình C¤p 4","Tång ngoÕi công #GBàn Long Kích#W.#rBí Pháp tång ngoÕi công #GBàn Long Kích#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillGaiBang1 image:FightSkillGaiBang1_1",2},
	[821] = {"Thiên HÕ Vô C¦u ·Phø","Thiên HÕ Vô C¦uphø C¤p 1","Thiên HÕ Vô C¦u ·Phø C¤p 2","Thiên HÕ Vô C¦u ·Phø C¤p 3","Thiên HÕ Vô C¦u ·Phø C¤p 4","Gia tång #GThiên HÕ Vô C¦u #Wphø gia thß½ng t±n. #rGia tång #GThiên HÕ Vô C¦u #Wphø gia thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillGaiBang image:FightSkillGaiBang_5",2},
	[822] = {"Hoành Täo Ki«n Khôn ·Phø","Hoành Täo Càn Khôn Phø C¤p 1","Hoành Täo Ki«n Khôn ·Phø C¤p 2","Hoành Täo Ki«n Khôn ·Phø C¤p 3","Hoành Täo Ki«n Khôn ·Phø C¤p 4","Giäm b¾t #GHoành Täo Ki«n Khôn #WkÛ nång th¶i gian phøc h°i. #rGiäm b¾t #GHoành Täo Ki«n Khôn #WkÛ nång th¶i gian phøc h°i bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillGaiBang image:FightSkillGaiBang_10",2},
	[823] = {"Tuyªt Nê H°ng Träo ·Ngh¸ch MÕch","Tuyªt Nê H°ng Träo Ngh¸ch MÕch C¤p 1","Tuyªt Nê H°ng Träo ·Ngh¸ch MÕch C¤p 2","Tuyªt Nê H°ng Träo ·Ngh¸ch MÕch C¤p 3","Tuyªt Nê H°ng Träo ·Ngh¸ch MÕch C¤p 4","Gia tång #GTuyªt Nê H°ng Träo #Wtän công th¶i gian. #rGia tång #GTuyªt Nê H°ng Träo #Wtän công th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillGaiBang1 image:FightSkillGaiBang1_5",2},
	[824] = {"B±ng Tá C¦u Ð¥u ·Toä","B±ng Ðä C¦u Ð¥u Töa C¤p 1","B±ng Tá C¦u Ð¥u ·Toä C¤p 2","B±ng Tá C¦u Ð¥u ·Toä C¤p 3","B±ng Tá C¦u Ð¥u ·Toä C¤p 4","Gia tång #GB±ng Tá C¦u Ð¥u #Wcông kích thß½ng t±n. #rGia tång #GB±ng Tá C¦u Ð¥u #Wcông kích thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillGaiBang image:FightSkillGaiBang_9",2},
	[825] = {"Thiên HÕ Vô C¦u ·biªt","Thiên HÕ Vô C¦u Tri C¤p 1","Thiên HÕ Vô C¦u ·biªt C¤p 2","Thiên HÕ Vô C¦u ·biªt C¤p 3","Thiên HÕ Vô C¦u ·biªt C¤p 4","Giäm sát thß½ng #GThiên HÕ Vô C¦u#W.#rBí Pháp giäm sát thß½ng #GThiên HÕ Vô C¦u#Wgây ra, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillGaiBang image:FightSkillGaiBang_5",2},
	[826] = {"Hoành Täo Ki«n Khôn ·biªt","Hoành Täo Càn Khôn Tri C¤p 1","Hoành Täo Ki«n Khôn ·biªt C¤p 2","Hoành Täo Ki«n Khôn ·biªt C¤p 3","Hoành Täo Ki«n Khôn ·biªt C¤p 4","Giäm sát thß½ng ðµc công #GHoành Täo Càn Khôn#W cµng thêm.#rBí Pháp giäm sát thß½ng ðµc công #GHoành Täo Càn Khôn#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillGaiBang image:FightSkillGaiBang_10",2},
	[827] = {"Tuyªt Nê H°ng Träo ·ði«u tÑc","Tuyªt Nê H°ng Träo Ði«u TÑc C¤p 1","Tuyªt Nê H°ng Träo ·ði«u tÑc C¤p 2","Tuyªt Nê H°ng Träo ·ði«u tÑc C¤p 3","Tuyªt Nê H°ng Träo ·ði«u tÑc C¤p 4","Giäm th¶i gian tán công #GTuyªt Nê H°ng Träo#W.#rBí Pháp giäm th¶i gian tän công do #GTuyªt Nê H°ng Träo#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillGaiBang1 image:FightSkillGaiBang1_5",2},
	[828] = {"B±ng Tá C¦u Ð¥u ·giäi","B±ng Ðä C¦u Ð¥u Giäi C¤p 1","B±ng Tá C¦u Ð¥u ·giäi C¤p 2","B±ng Tá C¦u Ð¥u ·giäi C¤p 3","B±ng Tá C¦u Ð¥u ·giäi C¤p 4","Giäm th¶i gian ði¬m huy®t và th¶i gian giäm t¯c do #GB±ng Ðä C¦u Ð¥u#W.#rBí Pháp giäm th¶i gian ði¬m huy®t và th¶i gian giäm t¯c ch¸u cüa #GB±ng Ðä C¦u Ð¥u#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillGaiBang image:FightSkillGaiBang_9",2},
	
	[829] = {"Bát Quái Chß·ng ·Phát Kình","Bát Quái Chß·ng-Phát Kình C¤p 1","Bát Quái Chß·ng ·Phát Kình C¤p 2","Bát Quái Chß·ng ·Phát Kình C¤p 3","Bát Quái Chß·ng ·Phát Kình C¤p 4","Tång nµi công #GBát Quái Chß·ng#W.#rBí Pháp tång nµi công #GBát Quái Chß·ng#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillWuDang1 image:FightSkillWuDang1_1",3},
	[830] = {"Tiên Nhân Chï Lµ ·Phø","Tiên Nhân Chï Lµ Phø C¤p 1","Tiên Nhân Chï Lµ ·Phø C¤p 2","Tiên Nhân Chï Lµ ·Phø C¤p 3","Tiên Nhân Chï Lµ ·Phø C¤p 4","Gia tång #GTiên Nhân Chï Lµ #Wphø gia thß½ng t±n. #rGia tång #GTiên Nhân Chï Lµ #Wphø gia thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillWuDang1 image:FightSkillWuDang1_11",3},
	[831] = {"Thiên Mã Phi Bµc ·Phø","Thiên Mã Phi BÕo Phø C¤p 1","Thiên Mã Phi Bµc ·Phø C¤p 2","Thiên Mã Phi Bµc ·Phø C¤p 3","Thiên Mã Phi Bµc ·Phø C¤p 4","Gia tång #GThiên Mã Phi Bµc #Wphø gia Huy«n Công ðánh. #rGia tång #GThiên Mã Phi Bµc #Wphø gia Huy«n Công ðánh bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillWuDang1 image:FightSkillWuDang1_7",3},
	[832] = {"Th¤t Tinh Tø Thü ·Th¤t H°n","Th¤t Tinh Tø Thü Th¤t H°n C¤p 1","Th¤t Tinh Tø Thü ·Th¤t H°n C¤p 2","Th¤t Tinh Tø Thü ·Th¤t H°n C¤p 3","Th¤t Tinh Tø Thü ·Th¤t H°n C¤p 4","Tång th¶i gian tê li®t #GTh¤t Tinh Tø Thü#W.#rBí Pháp tång th¶i gian tê li®t #GTh¤t Tinh Tø Thü#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillWuDang2 image:FightSkillWuDang2_9",3},
	[833] = {"Thiên NgoÕi Phi Tiên ·Th¤t H°n","Thiên NgoÕi Phi Tiên Th¤t H°n C¤p 1","Thiên NgoÕi Phi Tiên ·Th¤t H°n C¤p 2","Thiên NgoÕi Phi Tiên ·Th¤t H°n C¤p 3","Thiên NgoÕi Phi Tiên ·Th¤t H°n C¤p 4","Gia tång #GThiên NgoÕi Phi Tiên #WM®nh Trung dçn. #rGia tång #GThiên NgoÕi Phi Tiên #WkÛ nång M®nh Trung dçn bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillWuDang2 image:FightSkillWuDang2_5",3},
	[834] = {"Tiên Nhân Chï Lµ ·biªt","Tiên Nhân Chï Lµ Tri C¤p 1","Tiên Nhân Chï Lµ ·biªt C¤p 2","Tiên Nhân Chï Lµ ·biªt C¤p 3","Tiên Nhân Chï Lµ ·biªt C¤p 4","Giäm sát thß½ng nµi công do #GTiên Nhân Chï Lµ#W cµng thêm.#rBí Pháp Giäm sát thß½ng nµi công do #GTiên Nhân Chï Lµ#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillWuDang1 image:FightSkillWuDang1_11",3},
	[835] = {"Thiên Mã Phi Bµc ·biªt","Thiên Mã Phi BÕo Tri C¤p 1","Thiên Mã Phi Bµc ·biªt C¤p 2","Thiên Mã Phi Bµc ·biªt C¤p 3","Thiên Mã Phi Bµc ·biªt C¤p 4","Giäm b¸ sát thß½ng huy«n công #GThiên Mã Phi BÕo#W cµng thêm.#rBí Pháp giäm sát thß½ng huy«n công #GThiên Mã Phi BÕo#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillWuDang1 image:FightSkillWuDang1_7",3},
	[836] = {"Th¤t Tinh Tø Thü ·hµ th¬","Th¤t Tinh Tø Thü Hµ Th¬ C¤p 1","Th¤t Tinh Tø Thü ·hµ th¬ C¤p 2","Th¤t Tinh Tø Thü ·hµ th¬ C¤p 3","Th¤t Tinh Tø Thü ·hµ th¬ C¤p 4","Giäm th¶i gian tê li®t do #GTh¤t Tinh Tø Thü#Wgây tê li®t.#rBí Pháp giäm th¶i gian tê li®t do #GTh¤t Tinh Tø Thü#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillWuDang2 image:FightSkillWuDang2_9",3},
	[837] = {"Thiên NgoÕi Phi Tiên ·hµ th¬","Thiên NgoÕi Phi Tiên Hµ Th¬ C¤p 1","Thiên NgoÕi Phi Tiên ·hµ th¬ C¤p 2","Thiên NgoÕi Phi Tiên ·hµ th¬ C¤p 3","Thiên NgoÕi Phi Tiên ·hµ th¬ C¤p 4","Giäm th¶i gian tê li®t do #GThiên NgoÕi Phi Tiên#W.#rBí Pháp giäm th¶i gian tê li®t #GThiên NgoÕi Phi Tiên#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillWuDang2 image:FightSkillWuDang2_5",3},
	
	[838] = {"Ðiêu Thi«n Bái Nguy®t ·Phát Kình","Ðiêu Thuy«n Bái Nguy®t-Phát Kình C¤p 1","Ðiêu Thi«n Bái Nguy®t ·Phát Kình C¤p 2","Ðiêu Thi«n Bái Nguy®t ·Phát Kình C¤p 3","Ðiêu Thi«n Bái Nguy®t ·Phát Kình C¤p 4","Tång nµi công cüa #GÐiêu Thuy«n Bái Nguy®t#W.#rBí Pháp tång nµi công #GÐiêu Thuy«n Bái Nguy®t#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillEMei1 image:FightSkillEMei1_1",4},
	[839] = {"Tây TØ B±ng Tâm ·Phø","Tây TØ B±ng Tâm Phø C¤p 1","Tây TØ B±ng Tâm ·Phø C¤p 2","Tây TØ B±ng Tâm ·Phø C¤p 3","Tây TØ B±ng Tâm ·Phø C¤p 4","Gia tång #GTây TØ B±ng Tâm #Wphø gia Bång Công ðánh. #rGia tång #GTây TØ B±ng Tâm #Wphø gia Bång Công ðánh bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillEMei1 image:FightSkillEMei1_3",4},
	[840] = {"CØu Âm Th¥n Träo ·Phø","CØu Âm Th¥n Träo Phø C¤p 1","CØu Âm Th¥n Träo ·Phø C¤p 2","CØu Âm Th¥n Träo ·Phø C¤p 3","CØu Âm Th¥n Träo ·Phø C¤p 4","Gia tång #GCØu Âm Th¥n Träo #Wphø gia thß½ng t±n. #rGia tång #GCØu Âm Th¥n Träo #Wphø gia thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillEMei2 image:FightSkillEMei2_5",4},
	[841] = {"Nguy®t LÕc Tây S½n ·Mang","Nguy®t LÕc Tây S½n Mang C¤p 1","Nguy®t LÕc Tây S½n ·Mang C¤p 2","Nguy®t LÕc Tây S½n ·Mang C¤p 3","Nguy®t LÕc Tây S½n ·Mang C¤p 4","Gia tång #GNguy®t LÕc Tây S½n #WTh¤t Minh th¶i gian. #rGia tång #GNguy®t LÕc Tây S½n #WkÛ nång Th¤t Minh th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillEMei1 image:FightSkillEMei1_5",4},
	[842] = {"Chß¾ng Nhãn Pháp ·M¸ Ho£c","Chß¾ng Nhãn Pháp M¸ Ho£c C¤p 1","Chß¾ng Nhãn Pháp ·M¸ Ho£c C¤p 2","Chß¾ng Nhãn Pháp ·M¸ Ho£c C¤p 3","Chß¾ng Nhãn Pháp ·M¸ Ho£c C¤p 4","Tång xác su¤t Th¤t Minh do #GChß¾ng Nhãn Pháp#W.#rBí Pháp tång xác su¤t Th¤t Minh do #GChß¾ng Nhãn Pháp#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillEMei1 image:FightSkillEMei1_15",4},
	[843] = {"Tây TØ B±ng Tâm ·biªt","Tây TØ B±ng Tâm Tri C¤p 1","Tây TØ B±ng Tâm ·biªt C¤p 2","Tây TØ B±ng Tâm ·biªt C¤p 3","Tây TØ B±ng Tâm ·biªt C¤p 4","Giäm sát thß½ng bång công do #GTây TØ B±ng Tâm#W cµng thêm.#rBí Pháp giäm sát thß½ng bång công do #GTây TØ B±ng Tâm#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillEMei1 image:FightSkillEMei1_3",4},
	[844] = {"CØu Âm Th¥n Träo ·biªt","CØu Âm Th¥n Träo Tri C¤p 1","CØu Âm Th¥n Träo ·biªt C¤p 2","CØu Âm Th¥n Träo ·biªt C¤p 3","CØu Âm Th¥n Träo ·biªt C¤p 4","Giäm b¸ sát thß½ng #GCØu Âm Th¥n Träo#W.#rBí Pháp giäm sát thß½ng #GCØu Âm Th¥n Träo#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillEMei2 image:FightSkillEMei2_5",4},
	[845] = {"Nguy®t LÕc Tây S½n ·minh","Nguy®t LÕc Tây S½n Minh C¤p 1","Nguy®t LÕc Tây S½n ·minh C¤p 2","Nguy®t LÕc Tây S½n ·minh C¤p 3","Nguy®t LÕc Tây S½n ·minh C¤p 4","Giäm th¶i gian Th¤t Minh cüa #GNguy®t LÕc Tây S½n#W.#rBí Pháp giäm th¶i gian Th¤t Minh #GNguy®t LÕc Tây S½n#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillEMei1 image:FightSkillEMei1_5",4},
	[846] = {"Chß¾ng Nhãn Pháp ·xem tâm","Chß¾ng Nhãn Pháp Quan Tâm C¤p 1","Chß¾ng Nhãn Pháp ·xem tâm C¤p 2","Chß¾ng Nhãn Pháp ·xem tâm C¤p 3","Chß¾ng Nhãn Pháp ·xem tâm C¤p 4","Giäm xác su¤t Th¤t Minh do #GChß¾ng Nhãn Pháp#W.#rBí Pháp giäm xác su¤t Th¤t Minh #GChß¾ng Nhãn Pháp#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillEMei1 image:FightSkillEMei1_15",4},
	[847] = {"Lam Sa Thü ·Phát Kình","Lam Sa Thü-Phát Kình C¤p 1","Lam Sa Thü ·Phát Kình C¤p 2","Lam Sa Thü ·Phát Kình C¤p 3","Lam Sa Thü ·Phát Kình C¤p 4","Tång cho #GLam Sa Thü#W mµt lßþng nµi công.#rBí Pháp tång nµi công cho #GLam Sa Thü#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillXinXiu1 image:FightSkillXinXiu1_1",5},
	[848] = {"Thiên Ð¸a Ð°ng Th÷ ·Trùng Kích","Thiên Ð¸a Ð°ng Th÷ Tr÷ng Kích C¤p 1","Thiên Ð¸a Ð°ng Th÷ ·Trùng Kích C¤p 2","Thiên Ð¸a Ð°ng Th÷ ·Trùng Kích C¤p 3","Thiên Ð¸a Ð°ng Th÷ ·Trùng Kích C¤p 4","Gia tång #GThiên Ð¸a Ð°ng Th÷ #Wcông kích hi®u quä. #rGia tång #GThiên Ð¸a Ð°ng Th÷ #WkÛ nång công kích hi®u quä bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillXinXiu2 image:FightSkillXinXiu2_4",5},
	[849] = {"Liên Châu Hü Thi Ðµc ·Phø","Liên Châu Hü Thi Ðµc Phø C¤p 1","Liên Châu Hü Thi Ðµc ·Phø C¤p 2","Liên Châu Hü Thi Ðµc ·Phø C¤p 3","Liên Châu Hü Thi Ðµc ·Phø C¤p 4","Gia tång #GLiên Châu Hü Thi Ðµc #Wphø gia ðµc thuµc tính thß½ng t±n. #rGia tång #GLiên Châu Hü Thi Ðµc #Wphø gia ðµc thuµc tính thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillXinXiu1 image:FightSkillXinXiu1_2",5},
	[850] = {"Hàm Tiªu Bán Bµ Ðiên ·ÐoÕn","Hàm Tiªu Bán Bµ Ðiên ÐoÕn C¤p 1","Hàm Tiªu Bán Bµ Ðiên ·ÐoÕn C¤p 2","Hàm Tiªu Bán Bµ Ðiên ·ÐoÕn C¤p 3","Hàm Tiªu Bán Bµ Ðiên ·ÐoÕn C¤p 4","Gia tång #GHàm Tiªu Bán Bµ Ðiên #WTh¤t Minh th¶i gian. #rGia tång #GHàm Tiªu Bán Bµ Ðiên #WTh¤t Minh th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillXinXiu2 image:FightSkillXinXiu2_8",5},
	[851] = {"Nh¤t Nh§t Tang M®nh Tän ·Mang","Nh¤t Nh§t Tang M®nh Tán Mang C¤p 1","Nh¤t Nh§t Tang M®nh Tän ·Mang C¤p 2","Nh¤t Nh§t Tang M®nh Tän ·Mang C¤p 3","Nh¤t Nh§t Tang M®nh Tän ·Mang C¤p 4","Gia tång #GNh¤t Nh§t Tang M®nh Tän #Wv¾i chung quanh møc tiêu thß½ng t±n. #rGia tång #GNh¤t Nh§t Tang M®nh Tän #Wv¾i chung quanh møc tiêu thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillXinXiu2 image:FightSkillXinXiu2_9",5},
	[852] = {"Thiên Ð¸a Ð°ng Th÷ ·ý thü","Thiên Ð¸a Ð°ng Th÷ Ý Thü C¤p 1","Thiên Ð¸a Ð°ng Th÷ ·ý thü C¤p 2","Thiên Ð¸a Ð°ng Th÷ ·ý thü C¤p 3","Thiên Ð¸a Ð°ng Th÷ ·ý thü C¤p 4","Giäm xác xu¤t ngoÕi công do #GThiên Ð¸a Ð°ng Th÷#W cµng thêm.#rBí Pháp giäm xác xu¤t ngoÕi công do #GThiên Ð¸a Ð°ng Th÷#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillXinXiu2 image:FightSkillXinXiu2_4",5},
	[853] = {"Liên Châu Hü Thi Ðµc ·biªt","Liên Châu Hü Thi Ðµc Tri C¤p 1","Liên Châu Hü Thi Ðµc ·biªt C¤p 2","Liên Châu Hü Thi Ðµc ·biªt C¤p 3","Liên Châu Hü Thi Ðµc ·biªt C¤p 4","Giäm sát thß½ng nµi công do #GLiên Châu Hü Thi Ðµc#W cµng thêm.#rBí Pháp Giäm sát thß½ng nµi công do #GLiên Châu Hü Thi Ðµc#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillXinXiu1 image:FightSkillXinXiu1_2",5},
	[854] = {"Hàm Tiªu Bán Bµ Ðiên ·giäi","Hàm Tiªu Bán Bµ Ðiên Giäi C¤p 1","Hàm Tiªu Bán Bµ Ðiên ·giäi C¤p 2","Hàm Tiªu Bán Bµ Ðiên ·giäi C¤p 3","Hàm Tiªu Bán Bµ Ðiên ·giäi C¤p 4","Giäm th¶i gian duy trì do #GHàm Tiªu Bán Bµ Ðiên#W.#rBí Pháp giäm th¶i gian duy trì do #GHàm Tiªu Bán Bµ Ðiên#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillXinXiu2 image:FightSkillXinXiu2_8",5},
	[855] = {"Nh¤t Nh§t Tang M®nh Tän ·minh","Nh¤t Nh§t Tang M®nh Tán Minh C¤p 1","Nh¤t Nh§t Tang M®nh Tän ·minh C¤p 2","Nh¤t Nh§t Tang M®nh Tän ·minh C¤p 3","Nh¤t Nh§t Tang M®nh Tän ·minh C¤p 4","Giäm th¶i gian Th¤t Minh do #GNh¤t Nh§t Tang M®nh Tán#W.#rBí Pháp giäm th¶i gian Th¤t Minh do #GNh¤t Nh§t Tang M®nh Tán#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillXinXiu2 image:FightSkillXinXiu2_9",5},
	[856] = {"Chính Dß½ng Thü ·Phát Kình","Chính Dß½ng Thü-Phát Kình C¤p 1","Chính Dß½ng Thü ·Phát Kình C¤p 2","Chính Dß½ng Thü ·Phát Kình C¤p 3","Chính Dß½ng Thü ·Phát Kình C¤p 4","Tång nµi ngoÕi công cho #GChính Dß½ng Thü#W.#rBí Pháp tång nµi ngoÕi công cho #GChính Dß½ng Thü#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillDaLi image:FightSkillDaLi_1",6},
	[857] = {"Trung Xung Kiªm ·Vô Trþ","Trung Xung Kiªm Vô Trþ C¤p 1","Trung Xung Kiªm ·Vô Trþ C¤p 2","Trung Xung Kiªm ·Vô Trþ C¤p 3","Trung Xung Kiªm ·Vô Trþ C¤p 4","Tång cß¶ng #GTrung Xung Kiªm #WPhá Ði®n trÕng thái. #rTång cß¶ng #GTrung Xung Kiªm #WPhá Ði®n trÕng thái bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillDaLi2 image:FightSkillDaLi2_1",6},
	[858] = {"Tam Dß½ng Khai Thái ·Phø","Tam Dß½ng Khai Thái Phø C¤p 1","Tam Dß½ng Khai Thái ·Phø C¤p 2","Tam Dß½ng Khai Thái ·Phø C¤p 3","Tam Dß½ng Khai Thái ·Phø C¤p 4","Gia tång #GTam Dß½ng Khai Thái #Wtrong ngoài công thß½ng t±n. #rGia tång #GTam Dß½ng Khai Thái #Wtrong ngoài công thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillDaLi image:FightSkillDaLi_2",6},
	[859] = {"Bát Môn Kim Toä ·C¯ Bµ","Bát Môn Kim Töa C¯ Bµ C¤p 1","Bát Môn Kim Toä ·C¯ Bµ C¤p 2","Bát Môn Kim Toä ·C¯ Bµ C¤p 3","Bát Môn Kim Toä ·C¯ Bµ C¤p 4","Gia tång #GBát Môn Kim Toä #Wð¸nh thân th¶i gian. #rGia tång #GBát Môn Kim Toä #WkÛ nång ð¸nh thân th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillDaLi image:FightSkillDaLi_5",6},
	[860] = {"Tuyªt œng Lam Quan ·Xuyên Si","Tuyªt œng Lam Quan Xuyên Thích C¤p 1","Tuyªt œng Lam Quan ·Xuyên Si C¤p 2","Tuyªt œng Lam Quan ·Xuyên Si C¤p 3","Tuyªt œng Lam Quan ·Xuyên Si C¤p 4","Gia tång #GTuyªt œng Lam Quan #WPhong Huy®t tÖ l®. #rGia tång #GTuyªt œng Lam Quan #WPhong Huy®t tÖ l® bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillDaLi image:FightSkillDaLi_15",6},
	[861] = {"Trung Xung Kiªm ·tß¶ng ¯p","Trung Xung Kiªm-Hµ Bích C¤p 1","Trung Xung Kiªm ·tß¶ng ¯p C¤p 2","Trung Xung Kiªm ·tß¶ng ¯p C¤p 3","Trung Xung Kiªm ·tß¶ng ¯p C¤p 4","Khi b¸ #GTrung Xung Kiªm#W ðánh trúng, có xác su¤t tång kháng tính bän thân.#rKhi b¸ #GTrung Xung Kiªm#W ðánh trúng, Bí Pháp giúp tång kháng tính bän thân, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillDaLi2 image:FightSkillDaLi2_1",6},
	[862] = {"Tam Dß½ng Khai Thái ·biªt","Tam Dß½ng Khai Thái Tri C¤p 1","Tam Dß½ng Khai Thái ·biªt C¤p 2","Tam Dß½ng Khai Thái ·biªt C¤p 3","Tam Dß½ng Khai Thái ·biªt C¤p 4","Giäm sát thß½ng nµi ngoÕi công do #GTam Dß½ng Khai Thái#W cµng thêm.#rBí Pháp giäm sát thß½ng nµi ngoÕi công do #GTam Dß½ng Khai Thái#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillDaLi image:FightSkillDaLi_2",6},
	[863] = {"Bát Môn Kim Toä ·phá tr§n","Bát Môn Kim Töa Phá Tr§n C¤p 1","Bát Môn Kim Toä ·phá tr§n C¤p 2","Bát Môn Kim Toä ·phá tr§n C¤p 3","Bát Môn Kim Toä ·phá tr§n C¤p 4","Giäm th¶i gian phong ¤n do #GBát Môn Kim Töa#W.#rBí Pháp giäm th¶i gian phong ¤n do #GBát Môn Kim Töa#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillDaLi image:FightSkillDaLi_5",6},
	[864] = {"Tuyªt œng Lam Quan ·di huy®t","Tuyªt œng Lam Quan Di Huy®t C¤p 1","Tuyªt œng Lam Quan ·di huy®t C¤p 2","Tuyªt œng Lam Quan ·di huy®t C¤p 3","Tuyªt œng Lam Quan ·di huy®t C¤p 4","Giäm xác su¤t b¸ #GTuyªt œng Lam Quan#W Phong Huy®t.#rBí Pháp giäm xác su¤t b¸ #GTuyªt œng Lam Quan#W Phong Huy®t, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillDaLi image:FightSkillDaLi_15",6},
	[865] = {"NhÕn Nam Phi ·Phát Kình","NhÕn Nam Phi-Phát Kình C¤p 1","NhÕn Nam Phi ·Phát Kình C¤p 2","NhÕn Nam Phi ·Phát Kình C¤p 3","NhÕn Nam Phi ·Phát Kình C¤p 4","Tång cho #GNhÕn Nam Phi#W mµt lßþng ngoÕi công.#rBí Pháp tång ngoÕi công cho #GNhÕn Nam Phi#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillTianShan image:FightSkillTianShan_1",7},
	[866] = {"Phøng Vû CØu Thiên ·Phø","Phøng Vû CØu Thiên Phø C¤p 1","Phøng Vû CØu Thiên ·Phø C¤p 2","Phøng Vû CØu Thiên ·Phø C¤p 3","Phøng Vû CØu Thiên ·Phø C¤p 4","Gia tång #GPhøng Vû CØu Thiên #Wphø gia Bång Công ðánh. #rGia tång #GPhøng Vû CØu Thiên #Wphø gia Bång Công ðánh bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillTianShan image:FightSkillTianShan_3",7},
	[867] = {"¿ng Kích Trß¶ng Không ·Phø","¿ng Kích Trß¶ng Không Phø C¤p 1","¿ng Kích Trß¶ng Không ·Phø C¤p 2","¿ng Kích Trß¶ng Không ·Phø C¤p 3","¿ng Kích Trß¶ng Không ·Phø C¤p 4","Gia tång #G¿ng Kích Trß¶ng Không #WngoÕi công thß½ng t±n. #rGia tång #G¿ng Kích Trß¶ng Không #WngoÕi công thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillTianShan image:FightSkillTianShan_2",7},
	[868] = {"Ð°ng Sinh Cµng TØ ·Toä","Ð°ng Sinh Cùng TØ Töa C¤p 1","Ð°ng Sinh Cµng TØ ·Toä C¤p 2","Ð°ng Sinh Cµng TØ ·Toä C¤p 3","Ð°ng Sinh Cµng TØ ·Toä C¤p 4","Gia tång #GÐ°ng Sinh Cµng TØ #Wthß½ng t±n hi®u quä. #rGia tång #GÐ°ng Sinh Cµng TØ #Wthß½ng t±n hi®u quä bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillTianShan1 image:FightSkillTianShan1_5",7},
	[869] = {"Lan Hoa Ði¬m Huy®t Thü ·Toä","Lan Hoa Ði¬m Huy®t Thü Töa C¤p 1","Lan Hoa Ði¬m Huy®t Thü ·Toä C¤p 2","Lan Hoa Ði¬m Huy®t Thü ·Toä C¤p 3","Lan Hoa Ði¬m Huy®t Thü ·Toä C¤p 4","Gia tång #GLan Hoa Ði¬m Huy®t Thü #WPhong Huy®t th¶i gian. #rGia tång #GLan Hoa Ði¬m Huy®t Thü #WkÛ nång Phong Huy®t th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillTianShan image:FightSkillTianShan_9",7},
	[870] = {"Phøng Vû CØu Thiên ·biªt","Phøng Vû CØu Thiên Tri C¤p 1","Phøng Vû CØu Thiên ·biªt C¤p 2","Phøng Vû CØu Thiên ·biªt C¤p 3","Phøng Vû CØu Thiên ·biªt C¤p 4","Giäm sát thß½ng bång công do #GPhøng Vû CØu Thiên #Wcµng thêm.#rBí Pháp giäm sát thß½ng bång công do #GPhøng Vû CØu Thiên#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillTianShan image:FightSkillTianShan_3",7},
	[871] = {"¿ng Kích Trß¶ng Không ·biªt","¿ng Kích Trß¶ng Không-Tri C¤p 1","¿ng Kích Trß¶ng Không ·biªt C¤p 2","¿ng Kích Trß¶ng Không ·biªt C¤p 3","¿ng Kích Trß¶ng Không ·biªt C¤p 4","Giäm b¸ sát thß½ng bång công do #G¿ng Kích Trß¶ng Không#W cµng thêm.#rBí Pháp giäm sát thß½ng bång công do #G¿ng Kích Trß¶ng Không#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillTianShan image:FightSkillTianShan_2",7},
	[872] = {"Ð°ng Sinh Cµng TØ ·giäi","Ð°ng Sinh Cùng TØ Giäi C¤p 1","Ð°ng Sinh Cµng TØ ·giäi C¤p 2","Ð°ng Sinh Cµng TØ ·giäi C¤p 3","Ð°ng Sinh Cµng TØ ·giäi C¤p 4","Giäm th¶i gian ði¬m huy®t do #GÐ°ng Sinh Cµng TØ#W.#rBí Pháp th¶i gian ði¬m huy®t do #GÐ°ng Sinh Cµng TØ#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillTianShan1 image:FightSkillTianShan1_5",7},
	[873] = {"Lan Hoa Ði¬m Huy®t Thü ·giäi","Lan Hoa Ði¬m Huy®t Thü Giäi C¤p 1","Lan Hoa Ði¬m Huy®t Thü ·giäi C¤p 2","Lan Hoa Ði¬m Huy®t Thü ·giäi C¤p 3","Lan Hoa Ði¬m Huy®t Thü ·giäi C¤p 4","Giäm  th¶i gian ði¬m huy®t do #GLan Hoa Ði¬m Huy®t Thü#W.#rBí Pháp th¶i gian ði¬m huy®t do #GLan Hoa Ði¬m Huy®t Thü#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillTianShan image:FightSkillTianShan_9",7},
	[874] = {"LÕc Anh Kiªm ·Phát Kình","LÕc Anh Kiªm-Phát Kình C¤p 1","LÕc Anh Kiªm ·Phát Kình C¤p 2","LÕc Anh Kiªm ·Phát Kình C¤p 3","LÕc Anh Kiªm ·Phát Kình C¤p 4","Tång nµi công cho #GLÕc Các HÕ Kiªm#W.#rBí Pháp tång nµi công cho #GLÕc Các HÕ Kiªm#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillXiaoYao image:FightSkillXiaoYao_1",8},
	[875] = {"ÐÕn Chï Th¥n Công ·Phø","ÐÕn Chï Th¥n Công Phø C¤p 1","ÐÕn Chï Th¥n Công ·Phø C¤p 2","ÐÕn Chï Th¥n Công ·Phø C¤p 3","ÐÕn Chï Th¥n Công ·Phø C¤p 4","Gia tång #GÐÕn Chï Th¥n Công #Whoä thuµc tính thß½ng t±n. #rGia tång #GÐÕn Chï Th¥n Công #Whoä thuµc tính thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillXiaoYao image:FightSkillXiaoYao_3",8},
	[876] = {"Khê S½n Hành Læ ·Tinh Chu¦n","Khê S½n Hành Læ Tinh Chu¦n C¤p 1","Khê S½n Hành Læ ·Tinh Chu¦n C¤p 2","Khê S½n Hành Læ ·Tinh Chu¦n C¤p 3","Khê S½n Hành Læ ·Tinh Chu¦n C¤p 4","Gia tång #GKhê S½n Hành Læ #Wphóng ðÕi tÖ l®. #rGia tång #GKhê S½n Hành Læ #WkÛ nång phóng ðÕi tÖ l® bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillXiaoYao image:FightSkillXiaoYao_15",8},
	[877] = {"Bát Tr§n Ð° ·Ngh¸ch MÕch","Bát Tr§n Ð° Ngh¸ch MÕch C¤p 1","Bát Tr§n Ð° ·Ngh¸ch MÕch C¤p 2","Bát Tr§n Ð° ·Ngh¸ch MÕch C¤p 3","Bát Tr§n Ð° ·Ngh¸ch MÕch C¤p 4","Tång th¶i gian tän công cho #GBát Tr§n Ð°#W.#rBí Pháp tång th¶i gian tän công cho #GBát Tr§n Ð°#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillXiaoYao image:FightSkillXiaoYao_7",8},
	[878] = {"Chu Tiên Tr§n ·Mang","Chu Tiên Tr§n Mang C¤p 1","Chu Tiên Tr§n ·Mang C¤p 2","Chu Tiên Tr§n ·Mang C¤p 3","Chu Tiên Tr§n ·Mang C¤p 4","Tång cß¶ng #GChu Tiên Tr§n #WTh¤t Minh hi®u quä. #rTång cß¶ng #GChu Tiên Tr§n #WTh¤t Minh hi®u quä bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillXiaoYao image:FightSkillXiaoYao_9",8},
	[879] = {"ÐÕn Chï Th¥n Công ·biªt","ÐÕn Chï Th¥n Công Tri C¤p 1","ÐÕn Chï Th¥n Công ·biªt C¤p 2","ÐÕn Chï Th¥n Công ·biªt C¤p 3","ÐÕn Chï Th¥n Công ·biªt C¤p 4","Giäm sát thß½ng höa công do #GÐÕn Chï Th¥n Công#W cµng thêm.#rBí Pháp giäm sát thß½ng höa công do #GÐÕn Chï Th¥n Công#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillXiaoYao image:FightSkillXiaoYao_3",8},
	[880] = {"Khê S½n Hành Læ ·hóa giäi","Khê S½n Hành Læ Hóa Giäi C¤p 1","Khê S½n Hành Læ ·hóa giäi C¤p 2","Khê S½n Hành Læ ·hóa giäi C¤p 3","Khê S½n Hành Læ ·hóa giäi C¤p 4","Giäm xác su¤t khuªch ðÕi do #GKhê S½n Hành Læ#W.#rBí Pháp giäm xác su¤t khuªch ðÕi do #GKhê S½n Hành Læ#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillXiaoYao image:FightSkillXiaoYao_15",8},
	[881] = {"Bát Tr§n Ð° ·ði«u tÑc","Bát Tr§n Ð° Ði«u TÑc C¤p 1","Bát Tr§n Ð° ·ði«u tÑc C¤p 2","Bát Tr§n Ð° ·ði«u tÑc C¤p 3","Bát Tr§n Ð° ·ði«u tÑc C¤p 4","Giäm th¶i gian tän công do #GBát Tr§n Ð°#W.#rBí Pháp giäm th¶i gian tän công do #GBát Tr§n Ð° do #W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillXiaoYao image:FightSkillXiaoYao_7",8},
	[882] = {"Chu Tiên Tr§n ·minh","Chu Tiên Tr§nminh C¤p 1","Chu Tiên Tr§n ·minh C¤p 2","Chu Tiên Tr§n ·minh C¤p 3","Chu Tiên Tr§n ·minh C¤p 4","Giäm th¶i gian Th¤t Minh do #GTru Tiên Tr§n#W.#rBí Pháp giäm th¶i gian Th¤t Minh do #GTru Tiên Tr§n#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillXiaoYao image:FightSkillXiaoYao_9",8},
	[883] = {"Li­u Ph¤t Y ·Phát Kình","Li­u Ph¤t Y-Phát Kình C¤p 1","Li­u Ph¤t Y ·Phát Kình C¤p 2","Li­u Ph¤t Y ·Phát Kình C¤p 3","Li­u Ph¤t Y ·Phát Kình C¤p 4","Tång nµi công cho #GLi­u Ph¤t Y#W.#rBí Pháp tång nµi công cho #GLi­u Ph¤t Y#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMurong1 image:FightSkillMurong1_3",10},
	[884] = {"Tinh Hà H°ng H¤p ·phø","Tinh Hà H°ng H¤p Phø C¤p 1","Tinh Hà H°ng H¤p ·phø C¤p 2","Tinh Hà H°ng H¤p ·phø C¤p 3","Tinh Hà H°ng H¤p ·phø C¤p 4","Tång sát thß½ng trñc tiªp cµng thêm cho #GTinh Hà H°ng H¤p#W.#rBí Pháp tång sát thß½ng trñc tiªp cµng thêm cho #GTinh Hà H°ng H¤p#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMurong image:FightSkillMurong_1",10},
	[885] = {"Tinh Hà H°ng H¤p ·Chï","Tinh Hà H°ng H¤p-Chï C¤p 1","Tinh Hà H°ng H¤p ·Chï C¤p 2","Tinh Hà H°ng H¤p ·Chï C¤p 3","Tinh Hà H°ng H¤p ·Chï C¤p 4","Tång cß¶ng #GTinh Hà H°ng H¤p #Wð¸nh thân hi®u quä. #rTång cß¶ng #GTinh Hà H°ng H¤p #Wð¸nh thân hi®u quä bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillMurong image:FightSkillMurong_10",10},
	[886] = {"Thám Dinh Thü Tß¾ng ·Toä","Thám Doanh Tß¾ng Thü Töa C¤p 1","Thám Dinh Thü Tß¾ng ·Toä C¤p 2","Thám Dinh Thü Tß¾ng ·Toä C¤p 3","Thám Dinh Thü Tß¾ng ·Toä C¤p 4","Gia tång #GThám Dinh Thü Tß¾ng #WPhong Huy®t th¶i gian. #rGia tång #GThám Dinh Thü Tß¾ng #WkÛ nång Phong Huy®t th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillMurong image:FightSkillMurong_12",10},
	[887] = {"Tinh Hà H°ng H¤p ·biªt","Tinh Hà H°ng H¤p-Tri C¤p 1","Tinh Hà H°ng H¤p ·biªt C¤p 2","Tinh Hà H°ng H¤p ·biªt C¤p 3","Tinh Hà H°ng H¤p ·biªt C¤p 4","Giäm sát thß½ng trñc tiªp cµng thêm do #GTinh Hà H°ng H¤p#W.#rBí Pháp giäm sát thß½ng trñc tiªp cµng thêm do #GTinh Hà H°ng H¤p#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMurong image:FightSkillMurong_10",10},
	[888] = {"Tinh Hà H°ng H¤p ·t§t","Tinh Hà H°ng H¤p-T§t C¤p 1","Tinh Hà H°ng H¤p ·t§t C¤p 2","Tinh Hà H°ng H¤p ·t§t C¤p 3","Tinh Hà H°ng H¤p ·t§t C¤p 4","Giäm th¶i gian Ð¸nh Thân do #GTinh Hà H°ng H¤p#W.#rBí Pháp giäm th¶i gian Ð¸nh Thân do #GTinh Hà H°ng H¤p#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMurong2 image:FightSkillMurong2_7",10},
	[889] = {"Thám Dinh Thü Tß¾ng ·giäi","Thám Doanh Tß¾ng Thü Giäi C¤p 1","Thám Dinh Thü Tß¾ng ·giäi C¤p 2","Thám Dinh Thü Tß¾ng ·giäi C¤p 3","Thám Dinh Thü Tß¾ng ·giäi C¤p 4","Giäm th¶i gian ði¬m huy®t do #GThám Doanh Tß¾ng Thü#W.#rBí Pháp giäm th¶i gian ði¬m huy®t do #GThám Doanh Tß¾ng Thü#W, Hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMurong image:FightSkillMurong_12",11},
	[890] = {"Hoành Kiªm Cß½ng Trß¶ng ·Phø","Hoành Kiªm Cß½ng Trß¶ng Phø C¤p 1","Hoành Kiªm Cß½ng Trß¶ng ·Phø C¤p 2","Hoành Kiªm Cß½ng Trß¶ng ·Phø C¤p 3","Hoành Kiªm Cß½ng Trß¶ng ·Phø C¤p 4","Tång huy«n công do #GHoành Kiªm Cß½ng Trß¶ng#W cµng thêm.#rBí Pháp tång huy«n công do #GHoành Kiªm Cß½ng Trß¶ng#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMurong1 image:FightSkillMurong1_7",10},
	[891] = {"Hoành Kiªm Cß½ng Trß¶ng ·biªt","Hoành Kiªm Cß½ng Trß¶ng Tri C¤p 1","Hoành Kiªm Cß½ng Trß¶ng ·biªt C¤p 2","Hoành Kiªm Cß½ng Trß¶ng ·biªt C¤p 3","Hoành Kiªm Cß½ng Trß¶ng ·biªt C¤p 4","Giäm sát thß½ng huy«n công do #GHoành Kiªm Cß½ng Trß¶ng#W cµng thêm.#rBí Pháp giäm sát thß½ng huy«n công do #GHoành Kiªm Cß½ng Trß¶ng#W cµng thêm, hi®u quä ch¸u änh hß·ng cüa #GÐi¬m tiªn c¤p#W.","set:FightSkillMurong image:FightSkillMurong_1",11},
	[892] = {"Lßu Vân Thï ·Phát Kình","Lßu Vân Thï-Phát Kình C¤p 1","Lßu Vân Thï ·Phát Kình C¤p 2","Lßu Vân Thï ·Phát Kình C¤p 3","Lßu Vân Thï ·Phát Kình C¤p 4","Tång nµi công #GLßu Vân Thï#W.#rTång bí pháp nµi công #GLßu Vân Thï#W, Hi®u quä b¸ änh hß·ng cüa #Gði¬m tiªn c¤p#W.","set:FightSkillTangMen image:FightSkillTangMen_13",11},
	[893] = {"CØu Thiên Lãm Nguy®t ·Phø","CØu Thiên Lãm Nguy®t-Phø C¤p 1","CØu Thiên Lãm Nguy®t ·Phø C¤p 2","CØu Thiên Lãm Nguy®t ·Phø C¤p 3","CØu Thiên Lãm Nguy®t ·Phø C¤p 4","Gia tång #GCØu Thiên Lãm Nguy®t #Wðµc thuµc tính thß½ng t±n. #rGia tång #GCØu Thiên Lãm Nguy®t #Wðµc thuµc tính thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillTangMen image:FightSkillTangMen_9",11},
	[894] = {"BÕo Vû Lê Hoa Châm ·C¯ Bµ","BÕo Vû Lê Hoa Châm-C¯ Bµ C¤p 1","BÕo Vû Lê Hoa Châm ·C¯ Bµ C¤p 2","BÕo Vû Lê Hoa Châm ·C¯ Bµ C¤p 3","BÕo Vû Lê Hoa Châm ·C¯ Bµ C¤p 4","Gia tång #GBÕo Vû Lê Hoa Châm #Wphong ¤n th¶i gian. #rGia tång #GBÕo Vû Lê Hoa Châm #WkÛ nång phong ¤n th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillTangMen image:FightSkillTangMen_1",11},
	[895] = {"Nh¤t Hi®p Chß¾ng Møc ·M¸ Ho£c","Nh¤t Di®p Chß¾ng Møc-M¸ Cäm Ho£c C¤p 1","Nh¤t Hi®p Chß¾ng Møc ·M¸ Ho£c C¤p 2","Nh¤t Hi®p Chß¾ng Møc ·M¸ Ho£c C¤p 3","Nh¤t Hi®p Chß¾ng Møc ·M¸ Ho£c C¤p 4","Gia tång #GNh¤t Hi®p Chß¾ng Møc #WTh¤t Minh tÖ l®. #rTång cß¶ng #GNh¤t Hi®p Chß¾ng Møc #WTh¤t Minh tÖ l® bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillTangMen image:FightSkillTangMen_14",11},
	[896] = {"M£c Ti­n T« Phát ·Phø","VÕn Ti­n T« Phát-Phø C¤p 1","M£c Ti­n T« Phát ·Phø C¤p 2","M£c Ti­n T« Phát ·Phø C¤p 3","M£c Ti­n T« Phát ·Phø C¤p 4","Gia tång #GM£c Ti­n T« Phát #Wphø gia thß½ng t±n. #rGia tång #GM£c Ti­n T« Phát #Wphø gia thß½ng t±n bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillTangMen1 image:FightSkillTangMen1_6",11},
	[897] = {"CØu Thiên Lãm Nguy®t ·biªt","CØu Thiên Lãm Nguy®t-Tri C¤p 1","CØu Thiên Lãm Nguy®t ·biªt C¤p 2","CØu Thiên Lãm Nguy®t ·biªt C¤p 3","CØu Thiên Lãm Nguy®t ·biªt C¤p 4","Giäm sát thß½ng ðµc công kèm theo cüa #GCØu Thiên Lãm Nguy®t #Wphäi ch¸u.#rBí pháp giäm sát thß½ng ðµc công kèm theo cüa #GCØu Thiên Lãm Nguy®t #Wphäi ch¸u, ch¸u änh hß·ng cüa #Gði¬m tiªn c¤p#W.","set:FightSkillTangMen image:FightSkillTangMen_9",11},
	[898] = {"BÕo Vû Lê Hoa Châm ·phá tr§n","BÕo Vû Lê Hoa Châm-Phá Tr§n C¤p 1","BÕo Vû Lê Hoa Châm ·phá tr§n C¤p 2","BÕo Vû Lê Hoa Châm ·phá tr§n C¤p 3","BÕo Vû Lê Hoa Châm ·phá tr§n C¤p 4","Giäm th¶i gian phong ¤n cüa #GBÕo Vû Lê Hoa Châm#W.#rBí pháp giäm th¶i gian phong ¤n cüa #GBÕo Vû Lê Hoa Châm#W, Ch¸u änh hß·ng cüa #Gði¬m tiªn c¤p#W.","set:FightSkillTangMen image:FightSkillTangMen_1",11},
	[899] = {"Nh¤t Hi®p Chß¾ng Møc ·xem tâm","Nh¤t Di®p Chß¾ng Møc-Quan Tâm C¤p 1","Nh¤t Hi®p Chß¾ng Møc ·xem tâm C¤p 2","Nh¤t Hi®p Chß¾ng Møc ·xem tâm C¤p 3","Nh¤t Hi®p Chß¾ng Møc ·xem tâm C¤p 4","Giäm xác su¤t Th¤t Minh cüa #GNh¤t Di®p Chß¾ng Møc#W.#rBí pháp giäm xác su¤t Th¤t Minh cüa #GNh¤t Di®p Chß¾ng Møc#W, Ch¸u änh hß·ng cüa #Gði¬m tiªn c¤p#W.","set:FightSkillTangMen image:FightSkillTangMen_14",10},
	[900] = {"M£c Ti­n T« Phát ·biªt","VÕn Ti­n T« Phát-Tri C¤p 1","M£c Ti­n T« Phát ·biªt C¤p 2","M£c Ti­n T« Phát ·biªt C¤p 3","M£c Ti­n T« Phát ·biªt C¤p 4","Giäm sát thß½ng nµi công kèm theo cüa #GVÕn Ti­n T« Phát #Wphäi ch¸u.#rBí pháp giäm sát thß½ng nµi công kèm theo cüa #GVÕn Ti­n T« Phát #Wphäi ch¸u, ch¸u änh hß·ng cüa #Gði¬m tiªn c¤p#W.","set:FightSkillTangMen1 image:FightSkillTangMen1_6",10},
	[901] = {"Ki«n Khôn Dçn ·phát kình","Càn Khôn Dçn-Phát Kình C¤p 1","Ki«n Khôn Dçn ·phát kình C¤p 2","Ki«n Khôn Dçn ·phát kình C¤p 3","Ki«n Khôn Dçn ·phát kình C¤p 4","Tång nµi công cüa #GCàn Khôn Dçn#W.#rTång bí pháp nµi công cüa #GCàn Khôn Dçn#W, Kªt quä ch¸u änh hß·ng #Gðánh giá tiªn c¤p#W.","set:FightSkillGuiGu1 image:FightSkillGuiGu1_1",12},
	[902] = {"Thái Thßþng Vong Tình ·Phø","Thái Thßþng Vong Tình-Phø C¤p 1","Thái Thßþng Vong Tình ·Phø C¤p 2","Thái Thßþng Vong Tình ·Phø C¤p 3","Thái Thßþng Vong Tình ·Phø C¤p 4","Gia tång #GThái Thßþng Vong Tình #WkÛ nång nµi công công kích. #rGia tång #GThái Thßþng Vong Tình #WkÛ nång nµi công công kích bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillGuiGu1 image:FightSkillGuiGu1_2",12},
	[903] = {"Nh¤t Khí Tam Thanh ·Phø","Nh¤t Khí Tam Thanh-Phø C¤p 1","Nh¤t Khí Tam Thanh ·Phø C¤p 2","Nh¤t Khí Tam Thanh ·Phø C¤p 3","Nh¤t Khí Tam Thanh ·Phø C¤p 4","Tång huy«n công cüa kÛ nång #GNh¤t Khí Tam Thanh#W.#rTång bí pháp huy«n công cüa kÛ nång #GNh¤t Khí Tam Thanh#W, Kªt quä ch¸u änh hß·ng #Gðánh giá tiªn c¤p#W.","set:FightSkillGuiGu1 image:FightSkillGuiGu1_8",12},
	[904] = {"Ðào Nhiên Nh¤t Tuý ·Th¤t H°n","Ðào Nhiên Nh¤t Túy-Th¤t H°n C¤p 1","Ðào Nhiên Nh¤t Tuý ·Th¤t H°n C¤p 2","Ðào Nhiên Nh¤t Tuý ·Th¤t H°n C¤p 3","Ðào Nhiên Nh¤t Tuý ·Th¤t H°n C¤p 4","Tång th¶i gian tê li®t cüa #GÐào Nhiên Nh¤t Túy#W.#rTång bí pháp th¶i gian tê li®t cüa #GÐào Nhiên Nh¤t Túy#W, Kªt quä ch¸u änh hß·ng #Gðánh giá tiªn c¤p#W.","set:FightSkillGuiGu1 image:FightSkillGuiGu1_3",12},
	[905] = {"Phong Vân Phän Phúc ·KÛ Cùng","Phong Vân Phän Phúc-KÛ Cùng C¤p 1","Phong Vân Phän Phúc ·KÛ Cùng C¤p 2","Phong Vân Phän Phúc ·KÛ Cùng C¤p 3","Phong Vân Phän Phúc ·KÛ Cùng C¤p 4","Gia tång #GPhong Vân Phän Phúc #Wtän công tÖ l®. #rGia tång #GPhong Vân Phän Phúc #Wtän công tÖ l® bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillGuiGu1 image:FightSkillGuiGu1_16",12},
	[906] = {"Thái Thßþng Vong Tình ·biªt","Thái Thßþng Vong Tình-Tri C¤p 1","Thái Thßþng Vong Tình ·biªt C¤p 2","Thái Thßþng Vong Tình ·biªt C¤p 3","Thái Thßþng Vong Tình ·biªt C¤p 4","Giäm nµi công cüa kÛ nång #GThái Thßþng Vong Tình#W.#rGiäm bí pháp nµi công cüa #GThái Thßþng Vong Tình#W, Kªt quä ch¸u änh hß·ng #Gðánh giá tiªn c¤p#W.","set:FightSkillGuiGu1 image:FightSkillGuiGu1_2",12},
	[907] = {"Nh¤t Khí Tam Thanh ·biªt","Nh¤t Khí Tam Thanh-Tri C¤p 1","Nh¤t Khí Tam Thanh ·biªt C¤p 2","Nh¤t Khí Tam Thanh ·biªt C¤p 3","Nh¤t Khí Tam Thanh ·biªt C¤p 4","Giäm huy«n công cüa kÛ nång #GNh¤t Khí Tam Thanh#W.#rGiäm bí pháp huy«n công cüa kÛ nång #GNh¤t Khí Tam Thanh#W, Kªt quä ch¸u änh hß·ng #Gðánh giá tiªn c¤p#W.","set:FightSkillGuiGu1 image:FightSkillGuiGu1_8",12},
	[908] = {"Ðào Nhiên Nh¤t Tuý ·hµ th¬","Ðào Nhiên Nh¤t Túy-Hµ Th¬ C¤p 1","Ðào Nhiên Nh¤t Tuý ·hµ th¬ C¤p 2","Ðào Nhiên Nh¤t Tuý ·hµ th¬ C¤p 3","Ðào Nhiên Nh¤t Tuý ·hµ th¬ C¤p 4","Giäm th¶i gian tê li®t cüa #GÐào Nhiên Nh¤t Túy#W.#rGiäm bí pháp th¶i gian tê li®t cüa #GÐào Nhiên Nh¤t Túy#W, Kªt quä ch¸u änh hß·ng #Gðánh giá tiªn c¤p#W.","set:FightSkillGuiGu1 image:FightSkillGuiGu1_3",12},
	[909] = {"Phong Vân Phän Phúc ·c¯ bän","Phong Vân Phän Phúc-C¯ Bän C¤p 1","Phong Vân Phän Phúc ·c¯ bän C¤p 2","Phong Vân Phän Phúc ·c¯ bän C¤p 3","Phong Vân Phän Phúc ·c¯ bän C¤p 4","Giäm tï l® tän công cüa #GPhong Vân Phän Phúc#W.#rGiäm bí pháp tï l® tän công cüa #GPhong Vân Phän Phúc#W, Kªt quä ch¸u änh hß·ng #Gðánh giá tiªn c¤p#W.","set:FightSkillGuiGu1 image:FightSkillGuiGu1_16",12},
	[910] = {"Nha Tøng Chi Âm ·phát kình","Nhã Tøng Chi Âm-Phát Kình C¤p 1","Nha Tøng Chi Âm ·phát kình C¤p 2","Nha Tøng Chi Âm ·phát kình C¤p 3","Nha Tøng Chi Âm ·phát kình C¤p 4","Tång ngoÕi công cüa #GNhã Tøng Chi Âm#W.#rBí Pháp tång ngoÕi công #GNhã Tøng Chi Âm#W, Hi®u quä ch¸u änh hß·ng cüa #Gði¬m tiªn c¤p#W.","set:FightSkillTaoHuaDao image:FightSkillTaoHuaDao_6",13},
	[911] = {"Mßu Ðµng Can Qua ·phø","Mßu Ðµng Can Qua-Phø C¤p 1","Mßu Ðµng Can Qua ·phø C¤p 2","Mßu Ðµng Can Qua ·phø C¤p 3","Mßu Ðµng Can Qua ·phø C¤p 4","Tång bång công #GMßu Ðµng Can Qua#W.#rBí pháp tång bång công cho kÛ nång #GMßu Ðµng Can Qua#W, Hi®u quä ch¸u änh hß·ng cüa #Gði¬m tiªn c¤p#W.","set:FightSkillTaoHuaDao2 image:FightSkillTaoHuaDao2_2",13},
	[912] = {"Nhân Chi Khä Chu ·phø","Nhân Chi Khä Tru-Phø C¤p 1","Nhân Chi Khä Chu ·phø C¤p 2","Nhân Chi Khä Chu ·phø C¤p 3","Nhân Chi Khä Chu ·phø C¤p 4","Tång bång công kÛ nång #GNhân Chi Khä Tru#W.#rBí pháp tång bång công kÛ nång #GNhân Chi Khä Tru#W, Ch¸u änh hß·ng cüa #Gðánh giá tiªn c¤p#W","set:FightSkillTaoHuaDao2 image:FightSkillTaoHuaDao2_5",13},
	[913] = {"KhÑ Trí KhÑ C¯ ·th¤t h°n","KhÑ Trí KhÑ C¯-Th¤t H°n C¤p 1","KhÑ Trí KhÑ C¯ ·th¤t h°n C¤p 2","KhÑ Trí KhÑ C¯ ·th¤t h°n C¤p 3","KhÑ Trí KhÑ C¯ ·th¤t h°n C¤p 4","Tång th¶i gian tän công cüa #GKhÑ Trí KhÑ C¯#W.#rBí pháp tång th¶i gian tän công #GKhÑ Trí KhÑ C¯#W, Ch¸u änh hß·ng cüa #Gðánh giá tiªn c¤p#W","set:FightSkillTaoHuaDao image:FightSkillTaoHuaDao_11",13},
	[914] = {"Tµi Nhân B¤t Oán ·kÛ cùng","Tµi Nhân B¤t Oán-KÛ Cùng C¤p 1","Tµi Nhân B¤t Oán ·kÛ cùng C¤p 2","Tµi Nhân B¤t Oán ·kÛ cùng C¤p 3","Tµi Nhân B¤t Oán ·kÛ cùng C¤p 4","Gia tång #GTµi Nhân B¤t Oán #WTê Li®t tÖ l®. #rGia tång #GTµi Nhân B¤t Oán #WTê Li®t tÖ l® bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillTaoHuaDao2 image:FightSkillTaoHuaDao2_12",13},
	[915] = {"Mßu Ðµng Can Qua ·biªt","Mßu Ðµng Can Qua-Tri C¤p 1","Mßu Ðµng Can Qua ·biªt C¤p 2","Mßu Ðµng Can Qua ·biªt C¤p 3","Mßu Ðµng Can Qua ·biªt C¤p 4","Giäm bång công kÛ nång #GMßu Ðµng Can Qua#W.#rGiäm bí pháp bång công kÛ nång #GMßu Ðµng Can Qua#W, Hi®u quä ch¸u änh hß·ng #Gðánh giá tiªn c¤p#W.","set:FightSkillTaoHuaDao2 image:FightSkillTaoHuaDao2_2",13},
	[916] = {"Nhân Chi Khä Chu ·biªt","Nhân Chi Khä Tru-Tri C¤p 1","Nhân Chi Khä Chu ·biªt C¤p 2","Nhân Chi Khä Chu ·biªt C¤p 3","Nhân Chi Khä Chu ·biªt C¤p 4","Giäm bång công cüa kÛ nång #GNhân Chi Khä Tru#W.#rGiäm bí pháp bång công cüa kÛ nång #GNhân Chi Khä Tru#W, Hi®u quä ch¸u änh hß·ng #Gðánh giá tiªn c¤p#W.","set:FightSkillTaoHuaDao2 image:FightSkillTaoHuaDao2_5",13},
	[917] = {"KhÑ Trí KhÑ C¯ ·hµ th¬","KhÑ Trí KhÑ C¯-Hµ th¬ c¤p 1","KhÑ Trí KhÑ C¯ ·hµ th¬ C¤p 2","KhÑ Trí KhÑ C¯ ·hµ th¬ C¤p 3","KhÑ Trí KhÑ C¯ ·hµ th¬ C¤p 4","Giäm th¶i gian tän công #GKhÑ Trí KhÑ C¯#W.#rGiäm bí pháp th¶i gian tän công #GKhÑ Trí KhÑ C¯#W, Hi®u quä ch¸u änh hß·ng #Gðánh giá tiªn c¤p#W.","set:FightSkillTaoHuaDao image:FightSkillTaoHuaDao_11",13},
	[918] = {"Tµi Nhân B¤t Oán ·c¯ bän","Tµi Nhân B¤t Oán-C¯ Bän C¤p 1","Tµi Nhân B¤t Oán ·c¯ bän C¤p 2","Tµi Nhân B¤t Oán ·c¯ bän C¤p 3","Tµi Nhân B¤t Oán ·c¯ bän C¤p 4","Giäm b¾t #GTµi Nhân B¤t Oán #WTê Li®t tÖ l®. #rGiäm b¾t #GTµi Nhân B¤t Oán #WTê Li®t tÖ l® bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillTaoHuaDao2 image:FightSkillTaoHuaDao2_12",13},
	[919] = {"Nhçn ðánh ngàn d§m ·phát kình","Nhçn ðánh ngàn d§m ·phát kình C¤p 1","Nhçn ðánh ngàn d§m ·phát kình C¤p 2","Nhçn ðánh ngàn d§m ·phát kình C¤p 3","Nhçn ðánh ngàn d§m ·phát kình C¤p 4","Gia tång #GNhçn ðánh ngàn d§m #WngoÕi công công kích. #rGia tång #GNhçn ðánh ngàn d§m #WngoÕi công công kích bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillCongRen2 image:FightSkillCongRen2_10",14},
	[920] = {"Li®t Hoä li®u tình ·phø","Li®t Hoä li®u tình ·phø C¤p 1","Li®t Hoä li®u tình ·phø C¤p 2","Li®t Hoä li®u tình ·phø C¤p 3","Li®t Hoä li®u tình ·phø C¤p 4","Gia tång #GLi®t Hoä li®u tình #WkÛ nång phø gia Hoä Công ðánh. #rGia tång #GLi®t Hoä li®u tình #WkÛ nång phø gia Hoä Công ðánh bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillCongRen2 image:FightSkillCongRen2_15",14},
	[921] = {"Chï trích phß½ng tù ·phø","Chï trích phß½ng tù ·phø C¤p 1","Chï trích phß½ng tù ·phø C¤p 2","Chï trích phß½ng tù ·phø C¤p 3","Chï trích phß½ng tù ·phø C¤p 4","Gia tång #GChï trích phß½ng tù #WkÛ nång phø gia Hoä Công ðánh. #rGia tång #GChï trích phß½ng tù #WkÛ nång phø gia Hoä Công ðánh bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillCongRen1 image:FightSkillCongRen1_10",14},
	[922] = {"Huy nhçn phong h¥u ·th¤t h°n","Huy nhçn phong h¥u ·th¤t h°n C¤p 1","Huy nhçn phong h¥u ·th¤t h°n C¤p 2","Huy nhçn phong h¥u ·th¤t h°n C¤p 3","Huy nhçn phong h¥u ·th¤t h°n C¤p 4","Gia tång #GHuy nhçn phong h¥u #WngÕnh thÆng th¶i gian. #rGia tång #GHuy nhçn phong h¥u #WngÕnh thÆng th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillCongRen1 image:FightSkillCongRen1_13",14},
	[923] = {"Ð¸nh thß½ng sinh linh ·kÛ cùng","Ð¸nh thß½ng sinh linh ·kÛ cùng C¤p 1","Ð¸nh thß½ng sinh linh ·kÛ cùng C¤p 2","Ð¸nh thß½ng sinh linh ·kÛ cùng C¤p 3","Ð¸nh thß½ng sinh linh ·kÛ cùng C¤p 4","Gia tång #GÐ¸nh thß½ng sinh linh #WngÕnh thÆng th¶i gian. #rGia tång #GÐ¸nh thß½ng sinh linh #WngÕnh thÆng th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillCongRen1 image:FightSkillCongRen1_3",14},
	[924] = {"Li®t Hoä li®u tình ·biªt","Li®t Hoä li®u tình ·biªt C¤p 1","Li®t Hoä li®u tình ·biªt C¤p 2","Li®t Hoä li®u tình ·biªt C¤p 3","Li®t Hoä li®u tình ·biªt C¤p 4","Giäm b¾t #GLi®t Hoä li®u tình #WkÛ nång phø gia Hoä Công ðánh. #rGiäm b¾t #GLi®t Hoä li®u tình #WkÛ nång phø gia Hoä Công ðánh bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillCongRen2 image:FightSkillCongRen2_15",14},
	[925] = {"Chï trích phß½ng tù ·biªt","Chï trích phß½ng tù ·biªt C¤p 1","Chï trích phß½ng tù ·biªt C¤p 2","Chï trích phß½ng tù ·biªt C¤p 3","Chï trích phß½ng tù ·biªt C¤p 4","Giäm b¾t #GChï trích phß½ng tù #WkÛ nång phø gia Hoä Công ðánh. #rGiäm b¾t #GChï trích phß½ng tù #WkÛ nång phø gia Hoä Công ðánh bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillCongRen1 image:FightSkillCongRen1_10",14},
	[926] = {"Huy nhçn phong h¥u ·hµ th¬","Huy nhçn phong h¥u ·hµ th¬ C¤p 1","Huy nhçn phong h¥u ·hµ th¬ C¤p 2","Huy nhçn phong h¥u ·hµ th¬ C¤p 3","Huy nhçn phong h¥u ·hµ th¬ C¤p 4","Giäm b¾t #GHuy nhçn phong h¥u #WngÕnh thÆng th¶i gian. #rGiäm b¾t #GHuy nhçn phong h¥u #WngÕnh thÆng th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillCongRen1 image:FightSkillCongRen1_13",14},
	[927] = {"Ð¸nh thß½ng sinh linh ·c¯ bän","Ð¸nh thß½ng sinh linh ·c¯ bän C¤p 1","Ð¸nh thß½ng sinh linh ·c¯ bän C¤p 2","Ð¸nh thß½ng sinh linh ·c¯ bän C¤p 3","Ð¸nh thß½ng sinh linh ·c¯ bän C¤p 4","Giäm b¾t #GÐ¸nh thß½ng sinh linh #WngÕnh thÆng th¶i gian. #rGiäm b¾t #GÐ¸nh thß½ng sinh linh #WngÕnh thÆng th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillCongRen1 image:FightSkillCongRen1_3",14},
	[928] = {"Oän tâm liêm ·phát kình","Oän tâm liêm ·phát kình C¤p 1","Oän tâm liêm ·phát kình C¤p 2","Oän tâm liêm ·phát kình C¤p 3","Oän tâm liêm ·phát kình C¤p 4","Gia tång #GOän tâm liêm #WngoÕi công công kích. #rGia tång #GOän tâm liêm #WngoÕi công công kích bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillERenGu2 image:FightSkillERenGu2_6",14},
    [929] = {"Thôi h°n ð¸nh phách ·phø","Thôi h°n ð¸nh phách ·phø C¤p 1","Thôi h°n ð¸nh phách ·phø C¤p 2","Thôi h°n ð¸nh phách ·phø C¤p 3","Thôi h°n ð¸nh phách ·phø C¤p 4","Gia tång #GThôi h°n ð¸nh phách #WkÛ nång phø gia Hoä Công ðánh. #rGia tång #GThôi h°n ð¸nh phách #WkÛ nång phø gia Hoä Công ðánh bí pháp, hi®u quä ch¸u #GTiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillCongRen2 image:FightSkillCongRen2_15",14},
    [930] = {"Câu h°n ·Ð¸a ·phø","Câu h°n ·Ð¸a ·phø C¤p 1","Câu h°n ·Ð¸a ·phø C¤p 2","Câu h°n ·Ð¸a ·phø C¤p 3","Câu h°n ·Ð¸a ·phø C¤p 4","Gia tång #GCâu h°n ·Ð¸a #WkÛ nång phø gia Hoä Công ðánh. #rGia tång #GCâu h°n ·Ð¸a #WkÛ nång phø gia Hoä Công ðánh bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillERenGu1 image:FightSkillERenGu1_8",14},
    [931] = {"Khóa h°n träm ·th¤t h°n","Khóa h°n träm ·th¤t h°n C¤p 1","Khóa h°n träm ·th¤t h°n C¤p 2","Khóa h°n träm ·th¤t h°n C¤p 3","Khóa h°n träm ·th¤t h°n C¤p 4","Gia tång #GKhóa h°n träm #WngÕnh thÆng th¶i gian. #rGia tång #GKhóa h°n träm #WngÕnh thÆng th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillERenGu2 image:FightSkillERenGu2_2",14},
    [932] = {"Lô thßþng khói nh© ·kÛ cùng","Lô thßþng khói nh© ·kÛ cùng C¤p 1","Lô thßþng khói nh© ·kÛ cùng C¤p 2","Lô thßþng khói nh© ·kÛ cùng C¤p 3","Lô thßþng khói nh© ·kÛ cùng C¤p 4","Gia tång #GLô thßþng khói nh© #WngÕnh thÆng th¶i gian. #rGia tång #GLô thßþng khói nh© #WngÕnh thÆng th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillERenGu1 image:FightSkillERenGu1_15",14},
    [933] = {"Thôi h°n ð¸nh phách ·biªt","Thôi h°n ð¸nh phách ·biªt C¤p 1","Thôi h°n ð¸nh phách ·biªt C¤p 2","Thôi h°n ð¸nh phách ·biªt C¤p 3","Thôi h°n ð¸nh phách ·biªt C¤p 4","Giäm b¾t #GThôi h°n ð¸nh phách #WkÛ nång phø gia Hoä Công ðánh. #rGiäm b¾t #GThôi h°n ð¸nh phách #WkÛ nång phø gia Hoä Công ðánh bí pháp, hi®u quä ch¸u #GTiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillERenGu1 image:FightSkillERenGu1_2",14},
    [934] = {"Câu h°n ·Ð¸a ·biªt","Câu h°n ·Ð¸a ·biªt C¤p 1","Câu h°n ·Ð¸a ·biªt C¤p 2","Câu h°n ·Ð¸a ·biªt C¤p 3","Câu h°n ·Ð¸a ·biªt C¤p 4","Giäm b¾t #GCâu h°n ·Ð¸a #WkÛ nång phø gia Ðµc Công ðánh. #rGiäm b¾t #GCâu h°n ·Ð¸a #WkÛ nång phø gia Ðµc Công ðánh bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillERenGu1 image:FightSkillERenGu1_8",14},
    [935] = {"Khóa h°n träm ·hµ th¬","Khóa h°n träm ·hµ th¬ C¤p 1","Khóa h°n träm ·hµ th¬ C¤p 2","Khóa h°n träm ·hµ th¬ C¤p 3","Khóa h°n träm ·hµ th¬ C¤p 4","Giäm b¾t #GKhóa h°n träm #WngÕnh thÆng th¶i gian. #rGiäm b¾t #GKhóa h°n träm #WngÕnh thÆng th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillERenGu2 image:FightSkillERenGu2_2",14},
    [936] = {"Lô thßþng khói nh© ·c¯ bän","Lô thßþng khói nh© ·c¯ bän C¤p 1","Lô thßþng khói nh© ·c¯ bän C¤p 2","Lô thßþng khói nh© ·c¯ bän C¤p 3","Lô thßþng khói nh© ·c¯ bän C¤p 4","Giäm b¾t #GLô thßþng khói nh© #WngÕnh thÆng th¶i gian. #rGiäm b¾t #GLô thßþng khói nh© #WngÕnh thÆng th¶i gian bí pháp, hi®u quä ch¸u #Gtiªn giai cho ði¬m #Wänh hß·ng.","set:FightSkillERenGu1 image:FightSkillERenGu1_15",14},

}
function SelfJingMai_PreLoad()

	-- Tá Khai m£t biên
	this:RegisterEvent("OPEN_JINGMAI_PAGE");

	--r¶i ði trß¶ng cänh, tñ ðµng ðóng cØa
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("XUEWEI_UPDATE");

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("EQUIPGEM_JINJIE_SCORE_CHANGE");

	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK");		--??

	this:RegisterEvent("TOGGLE_UPDATE_INFANT"); --????? ??????

	this:RegisterEvent("FINISH_MISSION");
	
	this:RegisterEvent("MARTIAL_UPDATE",false)
	
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)
	this:RegisterEvent("SWITCHMENPAI",false)

end

function SelfJingMai_OnLoad()
	XUEWEI_ANIMATE[0] = SelfJingMai_TianJingAnimate
	XUEWEI_ANIMATE[1] = SelfJingMai_YangChiAnimate
	XUEWEI_ANIMATE[2] = SelfJingMai_XueHaiAnimate
	XUEWEI_ANIMATE[3] = SelfJingMai_QiMenAnimate
	XUEWEI_ANIMATE[4] = SelfJingMai_TanZhongAnimate
	XUEWEI_ANIMATE[5] = SelfJingMai_ShenTingAnimate
	XUEWEI_ANIMATE[6] = SelfJingMai_RenZhongAnimate

	XUEWEI_MASK[0] = SelfJingMai_TianJing_Mask
	XUEWEI_MASK[1] = SelfJingMai_YangChi_Mask
	XUEWEI_MASK[2] = nil
	XUEWEI_MASK[3] = nil
	XUEWEI_MASK[4] = SelfJingMai_TanZhong_Mask
	XUEWEI_MASK[5] = nil
	XUEWEI_MASK[6] = nil

	XUEWEI_MASK_MAN[0] = SelfJingMai_Man_TianJing_Mask
	XUEWEI_MASK_MAN[1] = SelfJingMai_Man_YangChi_Mask
	XUEWEI_MASK_MAN[2] = nil
	XUEWEI_MASK_MAN[3] = nil
	XUEWEI_MASK_MAN[4] = SelfJingMai_Man_TanZhong_Mask
	XUEWEI_MASK_MAN[5] = nil
	XUEWEI_MASK_MAN[6] = nil

	XUEWEI_ANIMATE_ENHANSE[0] = SelfJingMai_TianJingAnimate1
	XUEWEI_ANIMATE_ENHANSE[1] = SelfJingMai_YangChiAnimate1
	XUEWEI_ANIMATE_ENHANSE[2] = SelfJingMai_XueHaiAnimate1
	XUEWEI_ANIMATE_ENHANSE[3] = SelfJingMai_QiMenAnimate1
	XUEWEI_ANIMATE_ENHANSE[4] = SelfJingMai_TanZhongAnimate1
	XUEWEI_ANIMATE_ENHANSE[5] = SelfJingMai_ShenTingAnimate1
	XUEWEI_ANIMATE_ENHANSE[6] = SelfJingMai_RenZhongAnimate1

	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_XueWei_Frame_UnifiedXPosition	= SelfJingMai_Frame : GetProperty("UnifiedXPosition");
	g_XueWei_Frame_UnifiedYPosition	= SelfJingMai_Frame : GetProperty("UnifiedYPosition");

end

-- OnEvent
function SelfJingMai_OnEvent(event)

	if ( event == "UPDATE_WILLGET_MISSION_TRACK" ) or (event=="TOGGLE_UPDATE_INFANT")  or (event == "FINISH_MISSION")  then
		local nLevel =Player:GetData("LEVEL")
		SelfJingMai_Refresh_Page_Button(nLevel)
	end
	
	if ( event == "SWITCHMENPAI" ) then
		Animate_Update()
	end
	
	if ( event == "UI_COMMAND" and tonumber(arg0) == 201808020 ) then
		local is_dontclose = 1
	    if(this:IsVisible()) then
			if(is_dontclose == 1) then
			else
				this:Hide();
				return;
			end
		end
		g_IsLearnSkill =1

		if XUEWEI_LIST_NAN[0] == nil then
			XUEWEI_LIST_NAN[0] = SelfJingMai_NAN_TianJing --??
			XUEWEI_LIST_NAN[1] = SelfJingMai_NAN_YangChi --??
			XUEWEI_LIST_NAN[2] = SelfJingMai_NAN_XueHai --??
			XUEWEI_LIST_NAN[3] = SelfJingMai_NAN_QiMen --??
			XUEWEI_LIST_NAN[4] = SelfJingMai_NAN_TanZhong --??(??????)
			XUEWEI_LIST_NAN[5] = SelfJingMai_NAN_ShenTing --??
			XUEWEI_LIST_NAN[6] = SelfJingMai_NAN_RenZhong --??(??????)

			XUEWEI_ANIMATE_NAN[0] = SelfJingMai_NAN_TianJingAnimate
			XUEWEI_ANIMATE_NAN[1] = SelfJingMai_NAN_YangChiAnimate
			XUEWEI_ANIMATE_NAN[2] = SelfJingMai_NAN_XueHaiAnimate
			XUEWEI_ANIMATE_NAN[3] = SelfJingMai_NAN_QiMenAnimate
			XUEWEI_ANIMATE_NAN[4] = SelfJingMai_NAN_TanZhongAnimate
			XUEWEI_ANIMATE_NAN[5] = SelfJingMai_NAN_ShenTingAnimate
			XUEWEI_ANIMATE_NAN[6] = SelfJingMai_NAN_RenZhongAnimate

			XUEWEI_ANIMATE_NAN_ENHANSE[0] = SelfJingMai_NAN_TianJingAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[1] = SelfJingMai_NAN_YangChiAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[2] = SelfJingMai_NAN_XueHaiAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[3] = SelfJingMai_NAN_QiMenAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[4] = SelfJingMai_NAN_TanZhongAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[5] = SelfJingMai_NAN_ShenTingAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[6] = SelfJingMai_NAN_RenZhongAnimate1
		end
		if XUEWEI_LIST[0] == nil then
			XUEWEI_LIST[0] = SelfJingMai_TianJing --??
			XUEWEI_LIST[1] = SelfJingMai_YangChi --??
			XUEWEI_LIST[2] = SelfJingMai_XueHai --??
			XUEWEI_LIST[3] = SelfJingMai_QiMen --??
			XUEWEI_LIST[4] = SelfJingMai_TanZhong --??(??????)
			XUEWEI_LIST[5] = SelfJingMai_ShenTing --??
			XUEWEI_LIST[6] = SelfJingMai_RenZhong --??(??????)

			XUEWEI_ANIMATE[0] = SelfJingMai_TianJingAnimate
			XUEWEI_ANIMATE[1] = SelfJingMai_YangChiAnimate
			XUEWEI_ANIMATE[2] = SelfJingMai_XueHaiAnimate
			XUEWEI_ANIMATE[3] = SelfJingMai_QiMenAnimate
			XUEWEI_ANIMATE[4] = SelfJingMai_TanZhongAnimate
			XUEWEI_ANIMATE[5] = SelfJingMai_ShenTingAnimate
			XUEWEI_ANIMATE[6] = SelfJingMai_RenZhongAnimate

			XUEWEI_ANIMATE_ENHANSE[0] = SelfJingMai_TianJingAnimate1
			XUEWEI_ANIMATE_ENHANSE[1] = SelfJingMai_YangChiAnimate1
			XUEWEI_ANIMATE_ENHANSE[2] = SelfJingMai_XueHaiAnimate1
			XUEWEI_ANIMATE_ENHANSE[3] = SelfJingMai_QiMenAnimate1
			XUEWEI_ANIMATE_ENHANSE[4] = SelfJingMai_TanZhongAnimate1
			XUEWEI_ANIMATE_ENHANSE[5] = SelfJingMai_ShenTingAnimate1
			XUEWEI_ANIMATE_ENHANSE[6] = SelfJingMai_RenZhongAnimate1
		end

		--änh gi¤u t¤t cä ðµng bÑc tranh
		for jj=0,6 do
			XUEWEI_ANIMATE[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_NAN[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_ENHANSE[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_NAN_ENHANSE[jj]:SetProperty("Visible", "False")
			if XUEWEI_MASK_MAN[jj] ~= nil then

				XUEWEI_MASK_MAN[jj]:SetProperty("Visible", "False")
			end
			
			if XUEWEI_MASK[jj] ~= nil then
				XUEWEI_MASK[jj]:SetProperty("Visible", "False")
			end
		end

		local iSexy = Player:GetMySex()
		if iSexy == 1 then
			SelfJingMai_NAN_BEIJING1:Show();
			SelfJingMai_BEIJING1:Hide()
			SelfJingMai_NV_Head:Hide()
			SelfJingMai_NAN_Head:Show()

			for i=0,6 do
				XUEWEI_LIST[i]:Hide()
				XUEWEI_LIST_NAN[i]:Show()
			end
		else
			SelfJingMai_NAN_BEIJING1:Hide();
			SelfJingMai_BEIJING1:Show()
			SelfJingMai_NV_Head:Show()
			SelfJingMai_NAN_Head:Hide()

			for i=0,6 do
				XUEWEI_LIST[i]:Show()
				XUEWEI_LIST_NAN[i]:Hide()
			end
		end

	    local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	    if(selfUnionPos ~= nil) then
			if is_dontclose == 1 then
				Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
			else
				SelfJingMai_Frame:SetProperty("UnifiedPosition", selfUnionPos);
			end
    	end

	    XUEWEI_SELECT = -1;
		this:Show();
		XueWei_Update()
		if is_dontclose == 1 then
			-- Animate_Update()
		end
		XueWei_SetSelectState()
		XueWei_SetTabState()

		local nLevel =Player:GetData("LEVEL")
		SelfJingMai_Refresh_Page_Button(nLevel)
	end

	if( event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide();
		return;
	end

	if( event == "UI_COMMAND" and tonumber(arg0) == 2019042102 ) then
		if XUEWEI_LIST_NAN[0] == nil then
			XUEWEI_LIST_NAN[0] = SelfJingMai_NAN_TianJing --??
			XUEWEI_LIST_NAN[1] = SelfJingMai_NAN_YangChi --??
			XUEWEI_LIST_NAN[2] = SelfJingMai_NAN_XueHai --??
			XUEWEI_LIST_NAN[3] = SelfJingMai_NAN_QiMen --??
			XUEWEI_LIST_NAN[4] = SelfJingMai_NAN_TanZhong --??(??????)
			XUEWEI_LIST_NAN[5] = SelfJingMai_NAN_ShenTing --??
			XUEWEI_LIST_NAN[6] = SelfJingMai_NAN_RenZhong --??(??????)

			XUEWEI_ANIMATE_NAN[0] = SelfJingMai_NAN_TianJingAnimate
			XUEWEI_ANIMATE_NAN[1] = SelfJingMai_NAN_YangChiAnimate
			XUEWEI_ANIMATE_NAN[2] = SelfJingMai_NAN_XueHaiAnimate
			XUEWEI_ANIMATE_NAN[3] = SelfJingMai_NAN_QiMenAnimate
			XUEWEI_ANIMATE_NAN[4] = SelfJingMai_NAN_TanZhongAnimate
			XUEWEI_ANIMATE_NAN[5] = SelfJingMai_NAN_ShenTingAnimate
			XUEWEI_ANIMATE_NAN[6] = SelfJingMai_NAN_RenZhongAnimate

			XUEWEI_ANIMATE_NAN_ENHANSE[0] = SelfJingMai_NAN_TianJingAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[1] = SelfJingMai_NAN_YangChiAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[2] = SelfJingMai_NAN_XueHaiAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[3] = SelfJingMai_NAN_QiMenAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[4] = SelfJingMai_NAN_TanZhongAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[5] = SelfJingMai_NAN_ShenTingAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[6] = SelfJingMai_NAN_RenZhongAnimate1
		end
		if XUEWEI_LIST[0] == nil then
			XUEWEI_LIST[0] = SelfJingMai_TianJing --??
			XUEWEI_LIST[1] = SelfJingMai_YangChi --??
			XUEWEI_LIST[2] = SelfJingMai_XueHai --??
			XUEWEI_LIST[3] = SelfJingMai_QiMen --??
			XUEWEI_LIST[4] = SelfJingMai_TanZhong --??(??????)
			XUEWEI_LIST[5] = SelfJingMai_ShenTing --??
			XUEWEI_LIST[6] = SelfJingMai_RenZhong --??(??????)

			XUEWEI_ANIMATE[0] = SelfJingMai_TianJingAnimate
			XUEWEI_ANIMATE[1] = SelfJingMai_YangChiAnimate
			XUEWEI_ANIMATE[2] = SelfJingMai_XueHaiAnimate
			XUEWEI_ANIMATE[3] = SelfJingMai_QiMenAnimate
			XUEWEI_ANIMATE[4] = SelfJingMai_TanZhongAnimate
			XUEWEI_ANIMATE[5] = SelfJingMai_ShenTingAnimate
			XUEWEI_ANIMATE[6] = SelfJingMai_RenZhongAnimate

			XUEWEI_ANIMATE_ENHANSE[0] = SelfJingMai_TianJingAnimate1
			XUEWEI_ANIMATE_ENHANSE[1] = SelfJingMai_YangChiAnimate1
			XUEWEI_ANIMATE_ENHANSE[2] = SelfJingMai_XueHaiAnimate1
			XUEWEI_ANIMATE_ENHANSE[3] = SelfJingMai_QiMenAnimate1
			XUEWEI_ANIMATE_ENHANSE[4] = SelfJingMai_TanZhongAnimate1
			XUEWEI_ANIMATE_ENHANSE[5] = SelfJingMai_ShenTingAnimate1
			XUEWEI_ANIMATE_ENHANSE[6] = SelfJingMai_RenZhongAnimate1
		end

		-- --änh gi¤u t¤t cä ðµng bÑc tranh
		for jj=0,6 do
			XUEWEI_ANIMATE[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_NAN[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_ENHANSE[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_NAN_ENHANSE[jj]:SetProperty("Visible", "False")
		end
		
		local iSexy = Player:GetMySex()
		if iSexy == 1 then
			SelfJingMai_NAN_BEIJING1:Show();
			SelfJingMai_BEIJING1:Hide()
			SelfJingMai_NV_Head:Hide()
			SelfJingMai_NAN_Head:Show()

			for i=0,6 do
				XUEWEI_LIST[i]:Hide()
				XUEWEI_LIST_NAN[i]:Show()
			end
		else
			SelfJingMai_NAN_BEIJING1:Hide();
			SelfJingMai_BEIJING1:Show()
			SelfJingMai_NV_Head:Show()
			SelfJingMai_NAN_Head:Hide()

			for i=0,6 do
				XUEWEI_LIST[i]:Show()
				XUEWEI_LIST_NAN[i]:Hide()
			end
		end


		XueWei_Update()

		--hay không phäi truy«n phát tin ðánh thßþng ðµng bÑc tranh
		local nxueweiindex = tonumber(Get_XParam_INT(1))
		if nxueweiindex ~= -1 then
			if iSexy == 1 then --??
				if XUEWEI_ANIMATE_NAN_ENHANSE[nxueweiindex] ~= nil then
					XUEWEI_ANIMATE_NAN_ENHANSE[nxueweiindex]:SetProperty("Visible", "True")
				end
			else
				if XUEWEI_ANIMATE_ENHANSE[nxueweiindex] ~= nil then
					XUEWEI_ANIMATE_ENHANSE[nxueweiindex]:SetProperty("Visible", "True")
				end
			end
		end
		g_IsLearnSkill = 0;
		XueWei_SetSelectState()
	end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i kinh mÕch m£t biên v¸ trí
		JingMai_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i kinh mÕch m£t biên v¸ trí
		JingMai_Frame_On_ResetPos()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 111008) then
		--Tá Khai cûng gia tång tips
		if XUEWEI_LIST_NAN[0] == nil then
			XUEWEI_LIST_NAN[0] = SelfJingMai_NAN_TianJing --??
			XUEWEI_LIST_NAN[1] = SelfJingMai_NAN_YangChi --??
			XUEWEI_LIST_NAN[2] = SelfJingMai_NAN_XueHai --??
			XUEWEI_LIST_NAN[3] = SelfJingMai_NAN_QiMen --??
			XUEWEI_LIST_NAN[4] = SelfJingMai_NAN_TanZhong --??(??????)
			XUEWEI_LIST_NAN[5] = SelfJingMai_NAN_ShenTing --??
			XUEWEI_LIST_NAN[6] = SelfJingMai_NAN_RenZhong --??(??????)

			XUEWEI_ANIMATE_NAN[0] = SelfJingMai_NAN_TianJingAnimate
			XUEWEI_ANIMATE_NAN[1] = SelfJingMai_NAN_YangChiAnimate
			XUEWEI_ANIMATE_NAN[2] = SelfJingMai_NAN_XueHaiAnimate
			XUEWEI_ANIMATE_NAN[3] = SelfJingMai_NAN_QiMenAnimate
			XUEWEI_ANIMATE_NAN[4] = SelfJingMai_NAN_TanZhongAnimate
			XUEWEI_ANIMATE_NAN[5] = SelfJingMai_NAN_ShenTingAnimate
			XUEWEI_ANIMATE_NAN[6] = SelfJingMai_NAN_RenZhongAnimate

			XUEWEI_ANIMATE_NAN_ENHANSE[0] = SelfJingMai_NAN_TianJingAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[1] = SelfJingMai_NAN_YangChiAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[2] = SelfJingMai_NAN_XueHaiAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[3] = SelfJingMai_NAN_QiMenAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[4] = SelfJingMai_NAN_TanZhongAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[5] = SelfJingMai_NAN_ShenTingAnimate1
			XUEWEI_ANIMATE_NAN_ENHANSE[6] = SelfJingMai_NAN_RenZhongAnimate1
		end
		if XUEWEI_LIST[0] == nil then
			XUEWEI_LIST[0] = SelfJingMai_TianJing --??
			XUEWEI_LIST[1] = SelfJingMai_YangChi --??
			XUEWEI_LIST[2] = SelfJingMai_XueHai --??
			XUEWEI_LIST[3] = SelfJingMai_QiMen --??
			XUEWEI_LIST[4] = SelfJingMai_TanZhong --??(??????)
			XUEWEI_LIST[5] = SelfJingMai_ShenTing --??
			XUEWEI_LIST[6] = SelfJingMai_RenZhong --??(??????)

			XUEWEI_ANIMATE[0] = SelfJingMai_TianJingAnimate
			XUEWEI_ANIMATE[1] = SelfJingMai_YangChiAnimate
			XUEWEI_ANIMATE[2] = SelfJingMai_XueHaiAnimate
			XUEWEI_ANIMATE[3] = SelfJingMai_QiMenAnimate
			XUEWEI_ANIMATE[4] = SelfJingMai_TanZhongAnimate
			XUEWEI_ANIMATE[5] = SelfJingMai_ShenTingAnimate
			XUEWEI_ANIMATE[6] = SelfJingMai_RenZhongAnimate

			XUEWEI_ANIMATE_ENHANSE[0] = SelfJingMai_TianJingAnimate1
			XUEWEI_ANIMATE_ENHANSE[1] = SelfJingMai_YangChiAnimate1
			XUEWEI_ANIMATE_ENHANSE[2] = SelfJingMai_XueHaiAnimate1
			XUEWEI_ANIMATE_ENHANSE[3] = SelfJingMai_QiMenAnimate1
			XUEWEI_ANIMATE_ENHANSE[4] = SelfJingMai_TanZhongAnimate1
			XUEWEI_ANIMATE_ENHANSE[5] = SelfJingMai_ShenTingAnimate1
			XUEWEI_ANIMATE_ENHANSE[6] = SelfJingMai_RenZhongAnimate1
		end

		--änh gi¤u t¤t cä ðµng bÑc tranh
		for jj=0,6 do
			XUEWEI_ANIMATE[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_NAN[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_ENHANSE[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_NAN_ENHANSE[jj]:SetProperty("Visible", "False")
		end

		local iSexy =Player:GetMySex()
		if iSexy == 1 then
			SelfJingMai_NAN_BEIJING1:Show();
			SelfJingMai_BEIJING1:Hide()
			SelfJingMai_NV_Head:Hide()
			SelfJingMai_NAN_Head:Show()

			for i=0,6 do
				XUEWEI_LIST[i]:Hide()
				XUEWEI_LIST_NAN[i]:Show()
			end
		else
			SelfJingMai_NAN_BEIJING1:Hide();
			SelfJingMai_BEIJING1:Show()
			SelfJingMai_NV_Head:Show()
			SelfJingMai_NAN_Head:Hide()

			for i=0,6 do
				XUEWEI_LIST[i]:Show()
				XUEWEI_LIST_NAN[i]:Hide()
			end
		end

	    local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	    if(selfUnionPos ~= nil) then
			SelfJingMai_Frame:SetProperty("UnifiedPosition", selfUnionPos);
    	end

	    XUEWEI_SELECT = -1;
		this:Show();
		XueWei_Update()
		XueWei_SetSelectState()
		XueWei_SetTabState()

	end

	if (event == "EQUIPGEM_JINJIE_SCORE_CHANGE") then
		if this:IsVisible() then
			JingMai_ShowGemScore()
		end
	end
	
	if(event == "MARTIAL_UPDATE"  or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		SelfJingMai_RefreshWuYiTip()
	end

end

function SelfJingMai_OnMoved()

end

function JingMai_SelfEquip_Page_Switch()

	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	OpenEquip(1);
	this:Hide();
end

function JingMai_Pet_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	TogglePetPage();
	this:Hide();
end

--Th¥n Mµc Vß½ng Ðïnh
function JingMai_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

function JingMai_Armor_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end

function JingMai_SelfData_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	SystemSetup:OpenPrivatePage("self");
	this:Hide();
end

function JingMai_Xiulian_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	XiuLianPage();
	this:Hide();
end

function JingMai_SelfJingMai_Page_Switch()
	SelfJingMai_JingMaiInfo:SetCheck(1)
end

function JingMai_OtherInfo_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	OtherInfoPage();
	this:Hide();
end

function JingMai_Wuhun_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
	this:Hide()
end
function JingMai_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		this:Hide()
	else
		PushDebugMessage("Chßa kích hoÕt ðÑa con")
	end
end

function XueWei_SetTabState()
	SelfJingMai_Equip:SetCheck(0)
	SelfJingMai_SelfData:SetCheck(0)
	SelfJingMai_Miji:SetCheck(0)
	SelfJingMai_Pet:SetCheck(0)
	SelfJingMai_Wuhun:SetCheck(0)
	SelfJingMai_Xiulian:SetCheck(0)
	SelfJingMai_Ride:SetCheck(0)
	SelfJingMai_JingMaiInfo:SetCheck(1)
	SelfJingMai_OtherInfo:SetCheck(0)
end


function JingMai_XueWei_Clicked(nIndex)
	--g_IsLearnSkill
	if(nIndex < 7 and nIndex >= 0) then
		--chßa H÷c
		if g_IsLearnSkill == 1 then
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("StudyMenPaiJinJie");
				Set_XSCRIPT_ScriptID(889907);
				Set_XSCRIPT_Parameter(0,nIndex)
				Set_XSCRIPT_Parameter(1,1)
				Set_XSCRIPT_ParamCount(2)
			Send_XSCRIPT();
		end
		XUEWEI_SELECT = nIndex
		XueWei_Update()
		XueWei_SetSelectState()
	end
end


--ðµng bÑc tranh ð±i m¾i
function Animate_Update()
	--thü trß¾c m£t sØ døng bí pháp c¥n kích hoÕt huy®t v¸ ðµng bÑc tranh
	--xét th¤y ta phän h°i bi¬u b¸ phª ði, này hàm s¯ li«n phän h°i t¤t cä huy®t v¸ trÕng thái
	local iSexy = Player:GetMySex()
	for i = 0,6 do
		local nSkillData = DataPool:GetJingMaiMiFaInfo(i + 1)
		if nSkillData ~= 0 then--??
			if iSexy == 1 then
				XUEWEI_ANIMATE_NAN[i]:SetProperty("Visible", "True")
			else
				XUEWEI_ANIMATE[i]:SetProperty("Visible", "True")
			end
		else --???
			if iSexy == 1 then
				XUEWEI_ANIMATE_NAN[i]:SetProperty("Visible", "False")
			else
				XUEWEI_ANIMATE[i]:SetProperty("Visible", "False")
			end
		end
	end
end

function GetMifaInfo(nIndex,DataType)
	if DataType == "MenpaiID" then
		--n½i này tÕm th¶i trß¾c không ð¬ dùng
		local nSkillData = DataPool:GetJingMaiMiFaInfo(nIndex + 1)
		if nSkillData ~= 0 then
			return SkillJinJie[nSkillData][8] --ADD
		else
			return nil
		end
	end
	if DataType == "MifaName" then
		local nSkillData = DataPool:GetJingMaiMiFaInfo(nIndex + 1)
		
		
		local nLevel = DataPool:GetJingMaiMiFaInfoEx()
		if nLevel < 0 or nLevel > 4 then
		   return nil
		end   
		if nSkillData ~= 0 then
			return SkillJinJie[nSkillData][nLevel+1]
		else
			return nil
		end
	end
	if DataType == "bActived" then	
		nIndex = nIndex + 1
		local nSkillData = DataPool:GetJingMaiMiFaInfo(nIndex)
		if nSkillData ~= 0 then
			return 1
		else

			if nIndex == 1 or nIndex == 2 or nIndex == 3 then
				local _,nXiuLianMiJiLevel,_,_,_ = DataPool:GetXiuLianMiJiInfo(1,1)
				if nXiuLianMiJiLevel >= 10 then
					return 1
				else
					return 0
				end
			elseif nIndex == 4 or nIndex == 5 or nIndex == 6 or nIndex == 7 then
				local _,nXiuLianMiJiLevel_11,_,_,_ = DataPool:GetXiuLianMiJiInfo(1,1)
				local _,nXiuLianMiJiLevel_12,_,_,_ = DataPool:GetXiuLianMiJiInfo(2,1)
				
				
				if nXiuLianMiJiLevel_11 >= 20 and nXiuLianMiJiLevel_12 >= 20 then
					return 1
				else
					return 0
				end
			end
		end
	end
	if DataType == "MifaXiaoGuo" then
		local nSkillData = DataPool:GetJingMaiMiFaInfo(nIndex + 1)
		if nSkillData ~= 0 then
			return SkillJinJie[nSkillData][6]
		else
			return nil
		end
	end
	if DataType == "XueWeiShuoMing" then
		local nXueWeiShuoMing = {}
		nXueWeiShuoMing[0] = "#WSân nhà, thü thiªu dß½ng mÕch huy®t v¸. \nThü thiªu dß½ng mÕch, khä tu luy®n công kích loÕi bí pháp." 
		nXueWeiShuoMing[1] = "#WDß½ng trì, thü thiªu dß½ng mÕch huy®t v¸. \nThü thiªu dß½ng mÕch, khä tu luy®n công kích loÕi bí pháp." 
		nXueWeiShuoMing[2] = "#WBi¬n máu, ch×ng m£t trång mÕch huy®t v¸. \nCh×ng m£t trång mÕch, khä tu luy®n giäm mi­n thß½ng t±n loÕi phòng ngñ loÕi bí pháp." 
		nXueWeiShuoMing[3] = "#WKi môn, ch×ng m£t trång mÕch huy®t v¸. \nCh×ng m£t trång mÕch, khä tu luy®n giäm mi­n thß½ng t±n loÕi phòng ngñ loÕi bí pháp." 
		nXueWeiShuoMing[4] = "#WKhí häi, nhâm mÕch huy®t v¸. \nNhâm mÕch, khä tu luy®n kh¯ng chª loÕi bí pháp." 
		nXueWeiShuoMing[5] = "#WTh¥n ðình, ð¯c mÕch huy®t v¸. \nÐ¯c mÕch, khä tu luy®n giäm b¾t kh¯ng chª th¶i gian ho£c tÖ l® phòng ngñ loÕi bí pháp." 
		nXueWeiShuoMing[6] = "#WChí dß½ng, ð¯c mÕch huy®t v¸. \nÐ¯c mÕch, khä tu luy®n giäm b¾t kh¯ng chª th¶i gian ho£c tÖ l® phòng ngñ loÕi bí pháp." 
		return nXueWeiShuoMing[nIndex]
	end
	if DataType == "IconName" then
		local nSkillData = DataPool:GetJingMaiMiFaInfo(nIndex + 1)
		if nSkillData ~= 0 then
			return SkillJinJie[nSkillData][7]
		else
			return nil
		end
	end
end
--===============================================
-- ð±i m¾i
--===============================================
function XueWei_Update()
	local iSexy = Player:GetMySex()
--	for i = 0,6 do
--		XUEWEI_LIST_NAN[i]:Disable()
--	end
	for i = 0, 6 do
		local nSkillData = DataPool:GetJingMaiMiFaInfo(i + 1)
		
		if nSkillData ~= 0 then
			
			if iSexy == 1 then
				 XUEWEI_ANIMATE_NAN_ENHANSE[i]:SetProperty("Visible", "True")
				XUEWEI_LIST_NAN[i]:Enable()
			else
				XUEWEI_ANIMATE_ENHANSE[i]:SetProperty("Visible", "True")
				XUEWEI_LIST[i]:Enable()
			end
		end
		if XUEWEI_MASK[i] ~= nil then
			XUEWEI_MASK[i]:SetProperty("Visible", "False")
		end
		if XUEWEI_MASK_MAN[i] ~= nil then
			XUEWEI_MASK_MAN[i]:SetProperty("Visible", "False")
		end
		if i==0 or i == 1 or i==4 then
			local MifaMenpai = GetMifaInfo(i, "MenpaiID")
			if MifaMenpai ~= nil and MifaMenpai ~= -1 and MifaMenpai ~= Player:GetData("MEMPAI") then
				if iSexy == 1 then
					XUEWEI_MASK_MAN[i]:SetProperty("Visible", "False")
				else
					XUEWEI_MASK[i]:SetProperty("Visible", "False")
				end
			end				
		end
		
		local MifaName = GetMifaInfo(i, "MifaName")
		if nSkillData ~= 0 then
			--thuyªt minh nên huy®t v¸ có bí pháp
			if iSexy == 1 then
			
				XUEWEI_LIST_NAN[i]:SetProperty("NormalImage", g_XueWei_Image_Set_wm[i])
				XUEWEI_LIST_NAN[i]:SetProperty("HoverImage", g_XueWei_Image_Set_wm[i])
				XUEWEI_LIST_NAN[i]:SetProperty("PushedImage", g_XueWei_Image_Set_wm[i])
			else
				XUEWEI_LIST[i]:SetProperty("NormalImage", g_XueWei_Image_Set_wm[i])
				XUEWEI_LIST[i]:SetProperty("HoverImage", g_XueWei_Image_Set_wm[i])
				XUEWEI_LIST[i]:SetProperty("PushedImage", g_XueWei_Image_Set_wm[i])
			end
		else
			local nRet = GetMifaInfo(i, "bActived")
			local lTubiao = nil
			if nRet == 1 then--????
				if i == XUEWEI_SELECT then--??
					lTubiao = g_XueWei_Image_NoMifa_Select_wm
				else
					lTubiao = g_XueWei_Image_NoMifa_wm
				end
			else
				if i == XUEWEI_SELECT then --??
					lTubiao = g_XueWei_Image_NoActive_Select_wm
				else
					lTubiao = g_XueWei_Image_NoActive_wm
				end
			end

			if iSexy == 1 then
				XUEWEI_LIST_NAN[i]:SetProperty("NormalImage", lTubiao)
				XUEWEI_LIST_NAN[i]:SetProperty("HoverImage", lTubiao)
				XUEWEI_LIST_NAN[i]:SetProperty("PushedImage", lTubiao)
			else
				XUEWEI_LIST[i]:SetProperty("NormalImage", lTubiao)
				XUEWEI_LIST[i]:SetProperty("HoverImage", lTubiao)
				XUEWEI_LIST[i]:SetProperty("PushedImage", lTubiao)
			end
		end
	end
    XueWei_Selected_Update()
    --thiªt trí tiªn giai cho ði¬m
	SelfJingMai_Pingfen_Text:SetText("#{MPJJ_XT_XML_15}") --?????
	local nScore = DataPool:GetXiuLianJinJie()
	SelfJingMai_Vigor:SetText(nScore)
	JingMai_ShowGemScore()

end

--===============================================
-- lña ch÷n huy®t v¸ sau näy sinh cái m¾i
--===============================================
function  XueWei_Selected_Update()

	if XUEWEI_SELECT < 0 or XUEWEI_SELECT > 6 then
		SelfJingMai_MifaName:SetText("")
		SelfJingMai_Jinjiexiaoguo:SetText("#{MPJJ_XT_110705_05}")
		SelfJingMai_dis:SetText("#{MPJJ_XT_XML_02}")
		SelfJingMai_Item:SetProperty("Image", "")
		return
	end

	local iSexy = Player:GetMySex()
	local nRet = GetMifaInfo(XUEWEI_SELECT, "bActived")
	local lTubiao = nil
	if nRet == 1 then--????
		lTubiao = g_XueWei_Image_NoMifa_Select_wm
	else
		lTubiao = g_XueWei_Image_NoActive_Select_wm
	end

	--cån cÑ lña ch÷n nh§n ðßþc bí pháp tin tÑc
	local MifaName = GetMifaInfo(XUEWEI_SELECT, "MifaName")
	if MifaName == nil then
		--thuyªt minh nên huy®t v¸ không có bí pháp
		SelfJingMai_MifaName:SetText("")
	else
		--thiªt trí bí pháp tên
		SelfJingMai_MifaName:SetText(MifaName)
		lTubiao = g_XueWei_Image_Set_wm[XUEWEI_SELECT]
	end

	if iSexy == 1 then
		XUEWEI_LIST_NAN[XUEWEI_SELECT]:SetProperty("NormalImage", lTubiao)
		XUEWEI_LIST_NAN[XUEWEI_SELECT]:SetProperty("HoverImage", lTubiao)
		XUEWEI_LIST_NAN[XUEWEI_SELECT]:SetProperty("PushedImage", lTubiao)
	else
		XUEWEI_LIST[XUEWEI_SELECT]:SetProperty("NormalImage", lTubiao)
		XUEWEI_LIST[XUEWEI_SELECT]:SetProperty("HoverImage", lTubiao)
		XUEWEI_LIST[XUEWEI_SELECT]:SetProperty("PushedImage", lTubiao)
	end

	--thiªt trí hi®u quä miêu tä
	local MifaXiaoGuo = GetMifaInfo(XUEWEI_SELECT, "MifaXiaoGuo")
	if MifaXiaoGuo ~= nil then
		SelfJingMai_Jinjiexiaoguo:SetText(MifaXiaoGuo)
	else
		local nActived = GetMifaInfo(XUEWEI_SELECT, "bActived")
		
		if nActived ~= 1 then
			--nªu không kích hoÕt
			if XUEWEI_SELECT == 1 or XUEWEI_SELECT == 2 or XUEWEI_SELECT == 3 then
				SelfJingMai_Jinjiexiaoguo:SetText("#{MPJJ_XT_110705_15}")--???????1?10?
			elseif XUEWEI_SELECT == 4 or XUEWEI_SELECT == 5 or XUEWEI_SELECT == 6 then
				SelfJingMai_Jinjiexiaoguo:SetText("#{MPJJ_XT_110705_16}")--???????1,2??20?
			else
				SelfJingMai_Jinjiexiaoguo:SetText("")--??
			end
		else
			SelfJingMai_Jinjiexiaoguo:SetText("#{MPJJ_XT_110705_05}")
		end
	end

	local ZhengtiMiaosu = GetMifaInfo(XUEWEI_SELECT, "XueWeiShuoMing")
	if ZhengtiMiaosu ~= nil then
		SelfJingMai_dis:SetText(ZhengtiMiaosu)
	else
		SelfJingMai_dis:SetText("#{MPJJ_XT_XML_02}")
	end

	--thiªt trí ð° tiêu
	local IconName = GetMifaInfo(XUEWEI_SELECT, "IconName")
	if IconName == nil then
		--thuyªt minh nên huy®t v¸ không có bí pháp
		SelfJingMai_Item:SetProperty("Image", "")
	else
		--thiªt trí bí pháp kÛ nång ð° tiêu
		SelfJingMai_Item:SetProperty("Image", IconName)
	end

end
--===============================================
-- thiªt trí lña ch÷n trÕng thái
--===============================================
function XueWei_SetSelectState()
--	PushDebugMessage("XUEWEI_SELECT "..XUEWEI_SELECT)
	local iSexy = Player:GetMySex()
  	for i=0, 6 do
		if(i == XUEWEI_SELECT) then
			if iSexy == 1 then
--				XUEWEI_LIST_NAN[i]:SetPushed(1)
			else
--				XUEWEI_LIST[i]:SetPushed(1)
			end
		else
			if iSexy == 1 then
--				XUEWEI_LIST_NAN[i]:SetPushed(0)
			else
--				XUEWEI_LIST[i]:SetPushed(0)
			end
		end
	end
end
--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function JingMai_Frame_On_ResetPos()
	SelfJingMai_Frame : SetProperty("UnifiedXPosition", g_XueWei_Frame_UnifiedXPosition);
	SelfJingMai_Frame : SetProperty("UnifiedYPosition", g_XueWei_Frame_UnifiedYPosition);

end

--===============================================
-- ðóng cØa
--===============================================
function SelfJingMai_CloseUI()
	this:Hide()
end

function JingMai_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

function JingMai_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end


function JingMai_ShowGemScore()

	local nGemScore = DataPool:GetXiuLianBaoShi()
	local nGemScoreNextLevel = 0
	local nGemScoreLevel = 0
	local nGemEffect = "0"
	local nGemEffectNextLevel = "0"
	if nGemScore < 960 then
		nGemScoreLevel = 0
		nGemScoreNextLevel = 960
		nGemEffect = "0"
		nGemEffectNextLevel = "2"
	elseif nGemScore < 1280 then
		nGemScoreLevel = 1
		nGemScoreNextLevel = 1280
		nGemEffect = "2"
		nGemEffectNextLevel = "4"
	elseif nGemScore < 1920 then
		nGemScoreLevel = 2
		nGemScoreNextLevel = 1920
		nGemEffect = "4"
		nGemEffectNextLevel = "7"
	elseif nGemScore < 3200 then
		nGemScoreLevel = 3
		nGemScoreNextLevel = 3200
		nGemEffect = "7"
		nGemEffectNextLevel = "10"
	else
		nGemScoreLevel = 4
		nGemScoreNextLevel = 5120
		nGemEffect = "10"
		nGemEffectNextLevel = "10"
	end
	SelfJingMai_ShuZhi:SetText("#cfff263"..tostring(nGemScore).."/"..tostring(nGemScoreNextLevel))
	SelfJingMai_ShuZhi1:SetText("#cfff263"..tostring(nGemScoreLevel))
	nGemEffectStr = string.format("#cfff263trß¾c m£t bäo thÕch tiªn giai c¤p b§c hi®u quä: Nhi«u nh¤t gia tång tiªn giai kh¯ng chª kÛ nång hi®u quä #G%s giây #cfff263, ðã b¸ ðã tiªn giai phòng ngñ bí pháp ð¯i Ñng kh¯ng chª kÛ nång hi®u quä nhi«u nh¤t giäm b¾t #G%s giây #cfff263.",nGemEffect,nGemEffect)
	SelfJingMai_Effect_Text:SetText(nGemEffectStr)

	SelfJingMai_ShuZhi:SetToolTip("#{BSZJPF_130311_19}");
	if nGemScoreLevel <= 3 then
		local strTemp = string.format("#YBäo thÕch tiªn giai c¤p b§c t× bäo thÕch tiªn giai cho ði¬m quyªt ð¸nh, tång lên t¾i tiªp theo c¤p, còn nhu bäo thÕch tiªn giai cho ði¬m: #G%s#Y.",tostring(nGemScoreNextLevel - nGemScore))
		SelfJingMai_GemJinJieLevel_Text:SetToolTip(strTemp)
		SelfJingMai_ShuZhi1:SetToolTip(strTemp)
		strTemp = string.format("#YTiªp theo c¤p b§c hi®u quä, nhi«u nh¤t gia tång ðã tiªn giai kh¯ng chª kÛ nång hi®u quä #G%s giây #Y, Ðã b¸ ðã tiªn giai phòng ngñ bí pháp ð¯i Ñng kh¯ng chª kÛ nång hi®u quä nhi«u nh¤t giäm b¾t #G%s giây #Y.",nGemEffectNextLevel,nGemEffectNextLevel)
		SelfJingMai_Effect_Text:SetToolTip(strTemp)
	else
		SelfJingMai_GemJinJieLevel_Text:SetToolTip("#{BSZJPF_130311_21}")
		SelfJingMai_ShuZhi1:SetToolTip("#{BSZJPF_130311_21}")
		local strTemp = string.format("#YTrß¾c m£t c¤p b§c hi®u quä ðã ðÕt cao nh¤t, nhi«u nh¤t gia tång ðã tiªn giai kh¯ng chª kÛ nång hi®u quä #G%s giây #Y, Ðã b¸ ðã tiªn giai phòng ngñ bí pháp ð¯i Ñng kh¯ng chª kÛ nång hi®u quä nhi«u nh¤t giäm b¾t #G%s giây #Y.",nGemEffect,nGemEffect)
		SelfJingMai_Effect_Text:SetToolTip(strTemp)
	end
end

function SelfJingMai_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetData("LEVEL") < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();
end

function SelfJingMai_OpenBaoJian()

	local nLevel =Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032701)
	this:Hide();

end

function SelfJingMai_Refresh_Page_Button( nLevel)

	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		SelfJingMai_ShenDing:Disable()
		SelfJingMai_ShenDing_tips:Show()
	--	SelfJingMai_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		SelfJingMai_ShenDing:Enable()
		SelfJingMai_ShenDing_tips:Hide()
	end
	--võ h°n
--	if ( nLevel < 65 ) then
--		SelfJingMai_Wuhun:Disable()
--		SelfJingMai_Wuhun_tips:Show()
	--	SelfJingMai_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		SelfJingMai_Wuhun:Enable()
		SelfJingMai_Wuhun_tips:Hide()
--	end
	--tu luy®n
	if ( nLevel < 70 ) then
		SelfJingMai_Xiulian:Disable()
		SelfJingMai_Xiulian_tips:Show()
	--	SelfJingMai_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		SelfJingMai_Xiulian:Enable()
		SelfJingMai_Xiulian_tips:Hide()
	end
	--bí t¸ch
	if ( nLevel < 75 ) then
		SelfJingMai_Miji:Disable()
		SelfJingMai_Miji_tips:Show()
	--	SelfJingMai_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		SelfJingMai_Miji:Enable()
		SelfJingMai_Miji_tips:Hide()
	end
	--chân nguyên
	if ( nLevel < 80 ) then
		SelfJingMai_ZhenYuan:Disable()
		SelfJingMai_ZhenYuan_tips:Show()
	--	SelfJingMai_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		SelfJingMai_ZhenYuan:Enable()
		SelfJingMai_ZhenYuan_tips:Hide()
	end
	--kinh mÕch
	if ( nLevel < 90 ) then
		SelfJingMai_JingMaiInfo:Disable()
	--	SelfJingMai_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		SelfJingMai_JingMaiInfo:Enable()
	end

	if ( nLevel < 85 ) then
		SelfJingMai_BaoJian:Disable()
		SelfJingMai_BaoJian_tips:Show()
	else
		SelfJingMai_BaoJian:Enable()
		SelfJingMai_BaoJian_tips:Hide()
	end
	--võ ý
	if(nLevel >= 85) then
		SelfJingMai_WuYi:Enable()
		SelfJingMai_WuYi_tips:Hide()
	else
		SelfJingMai_WuYi:Disable()
		SelfJingMai_WuYi_tips:Show()
	end
	SelfJingMai_RefreshWuYiTip()
	--chín tinh th¥n khí DIYkÛ nång
	if(nLevel >= 85) then
		SelfJingMai_ShenQi:Enable()
		SelfJingMai_ShenQi_tips:Hide()
	else
		SelfJingMai_ShenQi:Disable()
		SelfJingMai_ShenQi_tips:Show()
	end
	
	--hi®p ¤n
	if ( nLevel < 85 ) then
		SelfJingMai_JueWei:Disable()
		SelfJingMai_JueWei_tips:Show()
	--	SelfJingMai_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		SelfJingMai_JueWei:Enable()
		SelfJingMai_JueWei_tips:Hide()
	end
end

function SelfJingMai_OpenWuYi()
	local nLevel =Player:GetData("LEVEL")
	if(nLevel < 85) then
		PushDebugMessage("Chßa m· ra võ ý h® th¯ng")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();	
end

-- chín tinh th¥n khí DIYkÛ nång
function SelfJingMai_OpenShenQi()
	local nLevel =Player:GetData("LEVEL")
	if(nLevel < 85) then
		PushDebugMessage("#{JXSQ_170804_85}")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

function SelfJingMai_RefreshWuYiTip()
--	local nMonsterNum,nReward = MaritialSys:GetLastDayMonster()
--	local nLastTip = MaritialSys:GetLastDayMonsterTip()
--	if(MaritialSys:HasFinishWuYiMisson() == 1 and nMonsterNum > 0 and nLastTip == 1) then
--		SelfJingMai_WuYi_Buttontips:Show()
--	else
--		SelfJingMai_WuYi_Buttontips:Hide()
--	end
end